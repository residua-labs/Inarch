import ByteReader
import Ndjson
import ShapeCheck

-- provenance: semantics/Rsx/FromDedukti/{HolLight,HolShape,HolSample}.lean@HEAD
-- driver paths via import+port: ByteArray interned reader -> catalogue
-- replacement -> closure with optional external statement-cut premises ->
-- Kahn min-heap topoOrder + ranked Cut_r And-tree emission (zero user axioms) ->
-- HolRewrites.checkHolShape on every proof record -> NDJSON 3.1.0 stream +
-- statement/verdict/premise tables + acyclic table join (`--join`).

namespace Rsx.FromDedukti.Batch

open Rsx.FromDedukti (Term Command elaborateLayer elaborateLayerTheory)
open Rsx.FromDedukti.Layer (Entry Theory)
open Rsx.FromDedukti.HolSourceSignature (localName)
open Rsx (Expr Level)

/-! ## Premise-cut entries, input rows, and O((V + E) log V) min-heap topoOrder -/

instance : Inhabited SelectionUse := ⟨.none⟩

structure PremiseEntry where
  id : Nat
  q : String
  sel : SelectionUse
  dag : String
  term : Layer.Term
  deriving Inhabited

structure Row where
  name : String
  isTheorem : Bool
  ty : Option Term
  body : Option Term
  fromCatalogue : Bool := false
  cut? : Option PremiseEntry := none
  deriving Inhabited

/-- `termDependencies` over a declaration's annotation and body (or cut statement). -/
def rowDeps (r : Row) : Std.HashSet String :=
  let d := (r.ty.toList ++ r.body.toList).foldl (termDependencies []) {}
  match r.cut? with
  | none => d
  | some pe => collectLayerConsts pe.term d

/-- Read a dk file into rows, sharing the TermTable across files so repeated
    subterms are interned once while read. -/
def readRowsWith (tt : TermTable) (path : System.FilePath) :
    IO (Except String (TermTable × Array Row × Nat × Nat)) := do
  let ba ← IO.FS.readBinFile path
  let isCat := path.toString.endsWith "catalogue.dk"
  match readBytesWith tt ba with
  | .error reason => return .error s!"{path}: {reason}"
  | .ok (tt', commands) =>
    let mut rows := #[]
    let mut skipped := 0
    for command in commands do
      match command with
      | .decl name isTheorem ty body =>
        rows := rows.push { name, isTheorem, ty, body, fromCatalogue := isCat }
      | _ => skipped := skipped + 1
    return .ok (tt', rows, skipped, ba.size)

/-- Merge rows with catalogue semantics: a later same-name decl replaces an
    earlier bodyless one when types agree; any other duplicate is an error. -/
def mergeRows (acc : Array Row) (byName : Std.HashMap String Nat) (add : Array Row) :
    Except String (Array Row × Std.HashMap String Nat) := do
  let mut acc := acc
  let mut byName := byName
  for row in add do
    match byName[row.name]? with
    | none =>
      byName := byName.insert row.name acc.size
      acc := acc.push row
    | some i =>
      let old := acc[i]!
      if old.body.isNone && old.ty == row.ty then
        acc := acc.set! i row
      else if row.body.isNone && old.ty == row.ty then
        pure ()
      else
        throw s!"dk_duplicate_declaration {row.name}"
  return (acc, byName)

/-- Mechanically realize any remaining bodyless HOL definitional axiom of shape
    `Π (A_1 : Set) ... (A_k : Set), Prf (eq eqTy (c A_1 ... A_k) rhs)`
    where `c` is an uninterpreted bodyless constant not occurring in `rhs`,
    supplying `c := λ A_1..A_k => rhs` and `ax := λ A_1..A_k => REFL eqTy rhs`
    (the exact definitional schema of `definitions.dk`, covering renamed
    operators such as `hol2dk` `valid_name "," = "pair"` / `{|,_def|}`). -/
def realizeDefinitionalAxioms (rows : Array Row) (byName : Std.HashMap String Nat) : Array Row := Id.run do
  let rec peelSetPis (acc : List String) : Term → List String × Term
    | .pi (some v) (.name "Set") body => peelSetPis (v :: acc) body
    | rest => (acc.reverse, rest)
  let rec matchConstSpine (vars : List String) : Term → Option String
    | t =>
      let rec go (revArgs : List String) : Term → Option String
        | .app f (.name a) => go (a :: revArgs) f
        | .name c => if revArgs == vars then some c else none
        | _ => none
      go [] t
  let wrapSetLams (vars : List String) (inner : Term) : Term :=
    vars.foldr (fun v b => .lam v (some (.name "Set")) b) inner
  let mut out := rows
  for axIdx in [:out.size] do
    let axRow := out[axIdx]!
    if axRow.body.isNone && (partitionRealization axRow.name).isNone then
      if let some axTy := axRow.ty then
        let (vars, core) := peelSetPis [] axTy
        match core with
        | .app (.name "Prf") (.app (.app (.app (.name "eq") eqTy) lhs) rhs) =>
          if let some cName := matchConstSpine vars lhs then
            if let some cIdx := byName[cName]? then
              let cRow := out[cIdx]!
              if cRow.body.isNone && !cRow.isTheorem && (partitionRealization cName).isNone then
                let rhsDeps := termDependencies vars {} rhs
                if !rhsDeps.contains cName then
                  let cBody := wrapSetLams vars rhs
                  let reflTerm := Term.app (.app (.name "REFL") eqTy) rhs
                  let axBody := wrapSetLams vars reflTerm
                  out := out.set! cIdx { cRow with body := some cBody, fromCatalogue := true }
                  out := out.set! axIdx { axRow with isTheorem := true, body := some axBody, fromCatalogue := true }
        | _ => pure ()
  return out

/-- Root-name normalisation: a bare id means `lem<id>`. -/
def rootName (line : String) : String :=
  let line := line.trim
  if !line.isEmpty && line.all Char.isDigit then s!"lem{line}" else line

private partial def loadPremisesLoop (path : @& System.FilePath) (h : @& IO.FS.Handle)
    (lineNo : Nat) (m : Std.HashMap Nat PremiseEntry) :
    IO (Except String (Std.HashMap Nat PremiseEntry)) := do
  let line ← h.getLine
  if line.isEmpty then
    return .ok m
  else
    let lineNo := lineNo + 1
    let trimmed := line.trimRight
    if trimmed.isEmpty || (lineNo == 1 && trimmed.startsWith "record_id\t") then
      loadPremisesLoop path h lineNo m
    else
      let parts := trimmed.splitOn "\t"
      let [idStr, q, selStr, dag] := parts
        | return .error s!"{path}:{lineNo}: premise_bad_columns"
      let some id := idStr.toNat?
        | return .error s!"{path}:{lineNo}: premise_bad_id {idStr}"
      let some sel := SelectionUse.ofLabel selStr
        | return .error s!"{path}:{lineNo}: premise_bad_selection {selStr}"
      match decodeLayerDag dag with
      | .error e => return .error s!"{path}:{lineNo}: {e}"
      | .ok term =>
        let (checkQ, _) := computeStatementQ sel term
        if checkQ != q then
          return .error s!"{path}:{lineNo}: premise_corrupt_q expected={checkQ} got={q}"
        else if m.contains id then
          return .error s!"{path}:{lineNo}: premise_duplicate_id {id}"
        else
          loadPremisesLoop path h lineNo (m.insert id { id, q, sel, dag, term })

/-- Load external premise statements (`record_id \t statement_q \t selection \t canon_dag`). -/
def loadPremises (path : System.FilePath) : IO (Except String (Std.HashMap Nat PremiseEntry)) := do
  let h ← IO.FS.Handle.mk path .read
  loadPremisesLoop path h 0 {}

/-! ### Binary min-heap of Nat for O((V + E) log V) deterministic topoOrder -/

private partial def siftUp (h : Array Nat) (i : Nat) : Array Nat :=
  if i == 0 then h
  else
    let p := (i - 1) / 2
    if h[p]! <= h[i]! then h
    else
      let tmp := h[p]!
      let h := h.set! p h[i]!
      let h := h.set! i tmp
      siftUp h p

private def heapPush (h : Array Nat) (x : Nat) : Array Nat :=
  let h := h.push x
  siftUp h (h.size - 1)

private partial def siftDown (h : Array Nat) (n i : Nat) : Array Nat :=
  let l := 2 * i + 1
  let r := 2 * i + 2
  let s1 := if l < n && h[l]! < h[i]! then l else i
  let smallest := if r < n && h[r]! < h[s1]! then r else s1
  if smallest == i then h
  else
    let tmp := h[i]!
    let h := h.set! i h[smallest]!
    let h := h.set! smallest tmp
    siftDown h n smallest

private def heapPop (h : Array Nat) : Nat × Array Nat :=
  let top := h[0]!
  let last := h[h.size - 1]!
  let h := h.pop
  if h.size == 0 then (top, h)
  else
    let h := h.set! 0 last
    (top, siftDown h h.size 0)

private partial def kahnDecay (revList : @& Array Nat) (idx : Nat)
    (inDeg : Array Nat) (heap : Array Nat) : Array Nat × Array Nat :=
  if idx >= revList.size then (inDeg, heap)
  else
    let v := revList[idx]!
    let deg' := inDeg[v]! - 1
    let inDeg := inDeg.set! v deg'
    let heap := if deg' == 0 then heapPush heap v else heap
    kahnDecay revList (idx + 1) inDeg heap

private partial def kahnLoop (revDeps : @& Array (Array Nat))
    (inDeg : Array Nat) (heap : Array Nat) (order : Array Nat) : Array Nat :=
  if heap.size == 0 then order
  else
    let (u, heap) := heapPop heap
    let order := order.push u
    let (inDeg, heap) := kahnDecay revDeps[u]! 0 inDeg heap
    kahnLoop revDeps inDeg heap order

/-- `selectPartition`'s exact order via Kahn's algorithm + binary min-heap:
    at every step releases the smallest-input-index row whose selected
    dependencies are already emitted, in O((V + E) log V). -/
def topoOrder (numRows : Nat) (deps : Array (List Nat)) (selected : Std.HashSet Nat) :
    Except String (Array Nat) := do
  let mut inDeg : Array Nat := mkArray numRows 0
  let mut revDeps : Array (Array Nat) := mkArray numRows #[]
  for i in selected do
    let mut deg := 0
    let mut seen : Std.HashSet Nat := {}
    for d in deps[i]! do
      if selected.contains d && !seen.contains d then
        seen := seen.insert d
        deg := deg + 1
        revDeps := revDeps.modify d (·.push i)
    inDeg := inDeg.set! i deg
  let mut heap : Array Nat := #[]
  for i in selected do
    if inDeg[i]! == 0 then heap := heapPush heap i
  let order := kahnLoop revDeps inDeg heap #[]
  if order.size != selected.size then throw "dk_partition_cycle"
  return order

/-! ## O(1)-indexed λΠ-modulo type inference for untyped hol2dk abbreviations -/

structure FastTheory where
  consts : Std.HashMap String Layer.Term := {}
  rules  : Std.HashMap String (Array Layer.Rule) := {}
  deriving Inhabited

def FastTheory.addEntry (ft : FastTheory) : Entry → FastTheory
  | .constant name ty =>
    if ft.consts.contains name then ft
    else { ft with consts := ft.consts.insert name ty }
  | .rewrite rule =>
    match rule.lhs.head with
    | .const h =>
      let arr := ft.rules.getD h #[]
      { ft with rules := ft.rules.insert h (arr.push rule) }
    | _ => ft

def FastTheory.ofTheory (th : Theory) : FastTheory :=
  th.foldl FastTheory.addEntry {}

@[inline] def FastTheory.pushConst (ft : FastTheory) (name : String) (ty : Layer.Term) : FastTheory :=
  let ⟨c, r⟩ := ft
  ⟨c.insert name ty, r⟩

@[inline] def FastTheory.pushRule (ft : FastTheory) (rule : Layer.Rule) : FastTheory :=
  match rule.lhs.head with
  | .const h =>
    let ⟨c, r⟩ := ft
    let arr := r.getD h #[]
    let r := r.erase h
    ⟨c, r.insert h (arr.push rule)⟩
  | _ => ft

private def fastRemoveBinders (removed localDepth : Nat) : Layer.Term → Option Layer.Term
  | .bvar i =>
    if i < localDepth then some (.bvar i)
    else if i < localDepth + removed then none
    else some (.bvar (i - removed))
  | .sort s => some (.sort s)
  | .const name => some (.const name)
  | .app fn arg => return .app (← fastRemoveBinders removed localDepth fn) (← fastRemoveBinders removed localDepth arg)
  | .lam domain body => do
    return .lam (← fastRemoveBinders removed localDepth domain) (← fastRemoveBinders removed (localDepth + 1) body)
  | .pi domain body => do
    return .pi (← fastRemoveBinders removed localDepth domain) (← fastRemoveBinders removed (localDepth + 1) body)

private def fastMatchLhs (depth : Nat) (pattern subject : Layer.Term)
    (found : List (Nat × Layer.Term)) : Option (List (Nat × Layer.Term)) :=
  match pattern, subject with
  | .bvar index, t => do
    if index < depth then
      if t == .bvar index then some found else none
    else
      let i := index - depth
      let value ← fastRemoveBinders depth 0 t
      match found.lookup i with
      | some previous => if previous == value then some found else none
      | none => some ((i, value) :: found)
  | .sort s, .sort t => if s == t then some found else none
  | .const name, .const other => if name == other then some found else none
  | .app f x, .app g y => do
    fastMatchLhs depth x y (← fastMatchLhs depth f g found)
  | .lam a b, .lam c d | .pi a b, .pi c d => do
    fastMatchLhs (depth + 1) b d (← fastMatchLhs depth a c found)
  | _, _ => none

private def fastAtRoot (ft : FastTheory) (term : Layer.Term) : Option Layer.Term :=
  match term with
  | .app (.lam _ body) arg => some (body.instantiate arg)
  | other =>
    match other.head with
    | .const h =>
      match ft.rules[h]? with
      | none => none
      | some arr => Id.run do
        for rule in arr do
          if let some found := fastMatchLhs 0 rule.lhs other [] then
            if let some values := (List.range rule.variables).mapM found.lookup then
              if values.length == rule.variables && Layer.Rule.instantiate values rule.lhs == other then
                return some (Layer.Rule.instantiate values rule.rhs)
        return none
    | _ => none

private def fastOneStep (ft : FastTheory) (term : Layer.Term) : Option Layer.Term :=
  match fastAtRoot ft term with
  | some next => some next
  | none =>
    match term with
    | .sort _ | .bvar _ | .const _ => none
    | .app fn arg =>
      match fastOneStep ft fn with
      | some next => some (.app next arg)
      | none => (fastOneStep ft arg).map (.app fn ·)
    | .lam domain body =>
      match fastOneStep ft domain with
      | some next => some (.lam next body)
      | none => (fastOneStep ft body).map (.lam domain ·)
    | .pi domain body =>
      match fastOneStep ft domain with
      | some next => some (.pi next body)
      | none => (fastOneStep ft body).map (.pi domain ·)

private partial def fastNormalizeLoop (ft : @& FastTheory) (gas : Nat) (cur : Layer.Term) :
    Except Layer.Reference.Error Layer.Term :=
  match fastOneStep ft cur with
  | none => .ok cur
  | some next =>
    if gas == 0 then .error .reductionFuel
    else fastNormalizeLoop ft (gas - 1) next

private def fastNormalize (ft : @& FastTheory) (fuel : Nat) (term : Layer.Term) :
    Except Layer.Reference.Error Layer.Term :=
  fastNormalizeLoop ft fuel term

private def spineGo (acc : List Layer.Term) : Layer.Term → Layer.Term × List Layer.Term
  | .app f a => spineGo (a :: acc) f
  | e => (e, acc)

def spine (e : Layer.Term) : Layer.Term × List Layer.Term := spineGo [] e

private def rebuildSpine : Layer.Term → List Layer.Term → Layer.Term
  | f, [] => f
  | f, a :: rest => rebuildSpine (.app f a) rest

/-- Weak-head normalization for λΠ-modulo (`theory_hol.dk` + local `typeN_`/`termN_` rules):
    stops as soon as `.pi`, `.lam`, `.sort`, or a rigid head is exposed without
    normalizing inside binder domains/codomains. -/
private partial def fastWhnf (ft : @& FastTheory) (gas : Nat) (term : Layer.Term) :
    Except Layer.Reference.Error Layer.Term := do
  if gas == 0 then throw .reductionFuel
  let (hd, args) := spine term
  match hd, args with
  | .lam _ body, a0 :: rest =>
    fastWhnf ft (gas - 1) (rebuildSpine (body.instantiate a0) rest)
  | .const h, _ =>
    if (h == "El" || h == "Prf") && args.length == 1 then
      let a0' ← fastWhnf ft (gas - 1) args[0]!
      let cand := Layer.Term.app (.const h) a0'
      match fastAtRoot ft cand with
      | some next => fastWhnf ft (gas - 1) next
      | none => return cand
    else
      match ft.rules[h]? with
      | none => return term
      | some arr =>
        let mut fired? : Option Layer.Term := none
        for rule in arr do
          if fired?.isNone && rule.variables <= args.length then
            let pref := rebuildSpine (.const h) (args.take rule.variables)
            if let some found := fastMatchLhs 0 rule.lhs pref [] then
              if let some values := (List.range rule.variables).mapM found.lookup then
                if values.length == rule.variables && Layer.Rule.instantiate values rule.lhs == pref then
                  let rhs := Layer.Rule.instantiate values rule.rhs
                  fired? := some (rebuildSpine rhs (args.drop rule.variables))
        match fired? with
        | some next => fastWhnf ft (gas - 1) next
        | none => return term
  | _, _ => return term

private def fastCompare (ft : @& FastTheory) (fuel : Nat) (left right : Layer.Term) :
    Except Layer.Reference.Error Unit := do
  if left == right then return ()
  let lw ← fastWhnf ft fuel left
  let rw ← fastWhnf ft fuel right
  if lw == rw then return ()
  let l ← fastNormalize ft fuel lw
  let r ← fastNormalize ft fuel rw
  if l == r then return () else throw (.distinctNormalForms l r)

partial def fastInfer (ft : @& FastTheory) (fuel : Nat) (ctx : Layer.Context) (term : Layer.Term) :
    Except Layer.Reference.Error Layer.Term := do
  if fuel == 0 then throw .typingFuel
  let n := fuel - 1
  match term with
  | .sort .type => return .sort .kind
  | .sort .kind => throw .untypedKind
  | .bvar i =>
    match ctx.lookup i with
    | some ty => return ty
    | none => throw (.unboundVariable i)
  | .const name =>
    match ft.consts[name]? with
    | some ty => return ty
    | none => throw (.unknownConstant name)
  | .pi dom body =>
    let domTy ← fastInfer ft n ctx dom
    let .sort .type := domTy | throw (.expectedSort domTy)
    let bodyTy ← fastInfer ft n (dom :: ctx) body
    let .sort s := bodyTy | throw (.expectedSort bodyTy)
    return .sort s
  | .lam dom body =>
    let domTy ← fastInfer ft n ctx dom
    let .sort .type := domTy | throw (.expectedSort domTy)
    let ty ← fastInfer ft n (dom :: ctx) body
    if ty == .sort .kind then throw .kindBody
    return .pi dom ty
  | .app fn arg =>
    let fnTy0 ← fastInfer ft n ctx fn
    let (dom, body) ← match fnTy0 with
      | .pi d b => pure (d, b)
      | other =>
        let norm ← fastWhnf ft n other
        let .pi d b := norm | throw (.expectedProduct norm)
        pure (d, b)
    let argTy ← fastInfer ft n ctx arg
    if argTy != dom then
      fastCompare ft n argTy dom
    return body.instantiate arg

/-! ## Emission state -/

structure St where
  pool : Pool := {}
  uses : UseState := {}
  defined : Std.HashSet String := {}
  cutRanks : Std.HashMap String Nat := {}
  premiseProjs : Std.HashMap String (Nat × Nat) := {}
  fastTheory : FastTheory := {}
  refTheory : Theory := []
  verifyInfer : Bool := false
  heights : Std.HashMap String Nat := {}
  namePaths : Std.HashMap Nat String := {}
  emittedNames : Nat := 0
  emittedLevels : Nat := 0
  emittedExprs : Nat := 0
  prfId : Nat := 0
  impId : Nat := 0

@[inline] def St.registerUse (st : St) (name : String) (use : SelectionUse) : St :=
  let u := st.uses.uses
  let st := { st with uses := {} }
  { st with uses := { uses := u.insert name use } }

@[inline] def St.insertDefined (st : St) (name : String) : St :=
  let d := st.defined
  let st := { st with defined := {} }
  { st with defined := d.insert name }

@[inline] def St.insertCutRank (st : St) (name : String) (rk : Nat) : St :=
  let c := st.cutRanks
  let st := { st with cutRanks := {} }
  { st with cutRanks := c.insert name rk }

@[inline] def St.insertHeight (st : St) (path : String) (h : Nat) : St :=
  let hs := st.heights
  let st := { st with heights := {} }
  { st with heights := hs.insert path h }

@[inline] def St.pushConst (st : St) (name : String) (lt : Layer.Term) : St :=
  let ft := st.fastTheory
  let st := { st with fastTheory := {} }
  { st with fastTheory := ft.pushConst name lt }

@[inline] def St.pushRule (st : St) (dr : Layer.Rule) : St :=
  let ft := st.fastTheory
  let st := { st with fastTheory := {} }
  { st with fastTheory := ft.pushRule dr }

private partial def flushNames (pool : @& Pool) (base : Nat) (out : IO.FS.Stream)
    (namePaths : Std.HashMap Nat String) (i : Nat) : IO (Std.HashMap Nat String × Nat) := do
  if i < pool.nameRec.size then
    let (parent, comp) := pool.nameRec[i]!
    let pp := namePaths.getD parent ""
    let path := if parent == 0 then comp else pp ++ "." ++ comp
    let idx := base + i + 1
    let namePaths := namePaths.insert idx path
    out.putStrLn (emitNameRec parent comp idx)
    flushNames pool base out namePaths (i + 1)
  else
    return (namePaths, i)

private partial def flushLevels (pool : @& Pool) (base : Nat) (out : IO.FS.Stream)
    (i : Nat) : IO Nat := do
  if i < pool.levels.size then
    out.putStrLn (emitLevelRec pool.levels[i]! (base + i + 1))
    flushLevels pool base out (i + 1)
  else
    return i

private partial def flushExprs (pool : @& Pool) (base : Nat) (out : IO.FS.Stream)
    (i : Nat) : IO Nat := do
  if i < pool.exprs.size then
    out.putStrLn (emitExprRec pool.exprs[i]! (base + i))
    flushExprs pool base out (i + 1)
  else
    return i

/-- Flush pool records appended since the last flush (strictly linear `namePaths`). -/
def St.flush (st : St) (out : IO.FS.Stream) : IO St := do
  let np0 := st.namePaths
  let st := { st with namePaths := {} }
  let (np1, en) ← flushNames st.pool st.pool.nameBase out np0 st.emittedNames
  let el ← flushLevels st.pool st.pool.levelBase out st.emittedLevels
  let ee ← flushExprs st.pool st.pool.exprBase out st.emittedExprs
  return { st with namePaths := np1, emittedNames := en, emittedLevels := el, emittedExprs := ee }

/-- Maximum regular-hint height of constants appearing in `e`. -/
def maxHeight (heights : Std.HashMap String Nat) (namePaths : Std.HashMap Nat String)
    (e : Expr Nat) : Nat :=
  match e with
  | .const n _ => heights.getD (namePaths.getD n "") 0
  | .app f a => max (maxHeight heights namePaths f) (maxHeight heights namePaths a)
  | .lam d b | .pi d b =>
    max (maxHeight heights namePaths d) (maxHeight heights namePaths b)
  | .letE t v b => max (max (maxHeight heights namePaths t)
    (maxHeight heights namePaths v)) (maxHeight heights namePaths b)
  | _ => 0

/-- `residua_typedef_*_point`: untyped `point A P x h` spine under lam binders.
    The emitted type is `Π doms, Subtype P` (`Pool × Except String (Expr Nat)`, `RC(p) == 1`). -/
def pointType (p : Pool) (res : String → Option Resolved) (selBinders callerRank : Nat)
    (value : Layer.Term) : Pool × Except String (Expr Nat) := Id.run do
  let rec peel (doms : List Layer.Term) : Layer.Term → List Layer.Term × Layer.Term
    | .lam d b => peel (d :: doms) b
    | body => (doms.reverse, body)
  let (doms, body) := peel [] value
  let (_, args) := spine body
  let some aArg := args[0]? | return (p, .error "dk_point_arity")
  let some pArg := args[1]? | return (p, .error "dk_point_arity")
  let mut q := p
  let mut core : Expr Nat → Expr Nat := id
  let mut depth := 0
  for d in doms do
    let (p', rde) := termWithCuts q res selBinders callerRank depth d
    q := p'
    match rde with
    | .error e => return (q, .error e)
    | .ok de =>
      let prev := core
      core := fun inner => prev (.pi de inner)
      depth := depth + 1
  let (q1, rae) := termWithCuts q res selBinders callerRank depth aArg
  match rae with
  | .error e => return (q1, .error e)
  | .ok ae =>
    let (q2, rpe) := termWithCuts q1 res selBinders callerRank depth pArg
    match rpe with
    | .error e => return (q2, .error e)
    | .ok pe =>
      let (q3, elNi) := q2.internName (inhabitedTarget "El")
      let (q4, ni) := q3.internName "Subtype"
      return (q4, .ok (core (.app (.app (.const ni [.succ .zero]) (.app (.const elNi []) ae)) pe)))

/-- Reference.Error → refusal tag. -/
def errorTag : Layer.Reference.Error → String
  | .typingFuel => "fuel_typing"
  | .reductionFuel => "fuel_reduction"
  | .unboundVariable i => s!"unbound_{i}"
  | .unknownConstant n => "unknown_" ++ n
  | .untypedKind => "untyped_kind"
  | .expectedSort _ => "expected_sort"
  | .expectedProduct _ => "expected_product"
  | .kindBody => "kind_body"
  | .distinctNormalForms _ _ => "distinct_nf"
  | .duplicateConstant n => "dup_" ++ n

/-! ## `hol_typedef.*` theory seed -/

def typedefSeed : List Layer.Entry :=
  let c : String → Layer.Term := .const
  let apps (f : Layer.Term) (args : List Layer.Term) : Layer.Term :=
    args.foldl .app f
  let el := fun x => .app (c "El") x
  let funn := fun a b => apps (c "fun") [a, b]
  let prf := fun x => .app (c "Prf") x
  let eq := fun a x y => apps (c "eq") [a, x, y]
  let setT := c "Set"
  let boolT := c "bool"
  let typeT : Layer.Term := .sort .type
  let mk := fun a p t => apps (c "hol_typedef.make") [a, p, t]
  let point : Layer.Term := .pi setT (.pi (el (funn (.bvar 0) boolT))
    (.pi (el (.bvar 1)) (.pi (prf (.app (.bvar 1) (.bvar 0))) typeT)))
  let make : Layer.Term := .pi setT (.pi (el (funn (.bvar 0) boolT))
    (.pi typeT setT))
  let rep : Layer.Term := .pi setT (.pi (el (funn (.bvar 0) boolT))
    (.pi typeT (el (funn (mk (.bvar 2) (.bvar 1) (.bvar 0)) (.bvar 2)))))
  let abs : Layer.Term := .pi setT (.pi (el (funn (.bvar 0) boolT))
    (.pi typeT (el (funn (.bvar 2) (mk (.bvar 2) (.bvar 1) (.bvar 0))))))
  let absRep : Layer.Term := .pi setT (.pi (el (funn (.bvar 0) boolT))
    (.pi typeT (.pi (el (mk (.bvar 2) (.bvar 1) (.bvar 0)))
      (prf (eq (mk (.bvar 3) (.bvar 2) (.bvar 1))
        (apps (c "hol_typedef.abs") [.bvar 3, .bvar 2, .bvar 1,
          apps (c "hol_typedef.rep") [.bvar 3, .bvar 2, .bvar 1, .bvar 0]])
        (.bvar 0))))))
  let repAbs : Layer.Term := .pi setT (.pi (el (funn (.bvar 0) boolT))
    (.pi typeT (.pi (el (.bvar 2))
      (prf (eq boolT (.app (.bvar 2) (.bvar 0))
        (eq (.bvar 3)
          (apps (c "hol_typedef.rep") [.bvar 3, .bvar 2, .bvar 1,
            apps (c "hol_typedef.abs") [.bvar 3, .bvar 2, .bvar 1, .bvar 0]])
          (.bvar 0)))))))
  [.constant "hol_typedef.point" point, .constant "hol_typedef.make" make,
   .constant "hol_typedef.rep" rep, .constant "hol_typedef.abs" abs,
   .constant "hol_typedef.absRep" absRep,
   .constant "hol_typedef.repAbs" repAbs]

/-- Delta rule for an emitted declaration: `name v0…v(n-1) --> body`. -/
def deltaRule (name : String) (value : Layer.Term) : Layer.Rule :=
  let rec count (n : Nat) : Layer.Term → Nat × Layer.Term
    | .lam _ b => count (n + 1) b
    | body => (n, body)
  let (n, body) := count 0 value
  let lhs := (List.range n).foldl (fun t i => .app t (.bvar i)) (.const name)
  { variables := n, lhs,
    rhs := body.rename fun i => if i < n then n - 1 - i else i }

/-! ## Ranked `Cut_r` `And`-tree builder for zero-axiom statement cuts -/

inductive CutTree where
  | leaf (idx : Nat) (tyIe : Nat)
  | node (left right : CutTree) (tyIe : Nat)
  deriving Inhabited

def CutTree.tyIe : CutTree → Nat
  | .leaf _ t => t
  | .node _ _ t => t

def CutTree.depth : CutTree → Nat
  | .leaf _ _ => 0
  | .node l r _ => 1 + max l.depth r.depth

partial def buildCutTree (p : Pool) (andConstIe : Nat)
    (leaves : Array (PremiseEntry × Nat × Nat)) (lo hi : Nat) : Pool × CutTree :=
  if hi - lo <= 1 then
    (p, .leaf lo leaves[lo]!.2.1)
  else
    let mid := lo + (hi - lo) / 2
    let (p, l) := buildCutTree p andConstIe leaves lo mid
    let (p, r) := buildCutTree p andConstIe leaves mid hi
    let (p, a1) := p.internExpr (.app andConstIe l.tyIe)
    let (p, tyIe) := p.internExpr (.app a1 r.tyIe)
    (p, .node l r tyIe)

@[inline] private def mkApp3 (p : Pool) (f a b c : Nat) : Pool × Nat :=
  let (p, f1) := p.internExpr (.app f a)
  let (p, f2) := p.internExpr (.app f1 b)
  p.internExpr (.app f2 c)

/-- Emit `def Premise.Cut_<r> : Prop`, lift helpers `Premise.lift_<r>_<j>`, and
    projection theorems `Premise.proj_lem<id> : Cut_<r> -> ClosedS_<id>` for all
    statement cuts of provide-rank `r` (`stmtRank = r - 1`). -/
partial def emitCutBundle (st : St) (stream : IO.FS.Stream) (r : Nat)
    (entries : Array PremiseEntry) : Except String (IO (St × Nat)) := do
  let p0 := st.pool
  let st := { st with pool := {} }
  let defined := fun name => st.defined.contains name
  let cutRankOf := fun sym => st.cutRanks.getD sym 0
  let projOf := fun sym => st.premiseProjs[sym]?
  let res := fun sym => resolve defined st.uses.select sym cutRankOf projOf
  let stmtRank := r - 1
  let mut p := p0
  let mut leaves : Array (PremiseEntry × Nat × Nat) := #[]
  for pe in entries do
    let (p1, re) := termWithCuts p res pe.sel.binders stmtRank 0 (exposeCarriers defined pe.term)
    let e ← match re with | .ok x => pure x | .error err => throw err
    let tex := expose st.prfId st.impId e
    let (p2, tyFinal) := wrapOuterPi p1 pe.sel stmtRank tex
    let hLeaf := maxHeight st.heights st.namePaths tyFinal
    let (p3, tyIe) := internE p2 (outerNames pe.sel.binders (stmtRank > 0)) 0 tyFinal
    p := p3
    leaves := leaves.push (pe, tyIe, hLeaf)
  let (p1, andNi) := p.internName (target "and")
  let (p2, andIe) := p1.internExpr (.const andNi [])
  let (p3, elim1Ni) := p2.internName (target "and_elim1")
  let (p4, elim1Ie) := p3.internExpr (.const elim1Ni [])
  let (p5, elim2Ni) := p4.internName (target "and_elim2")
  let (p6, elim2Ie) := p5.internExpr (.const elim2Ni [])
  let (p7, propIe) := p6.internExpr (.sort 0)
  let (p8, hNi) := p7.internName "dkCuts"
  let (p9, b0Ie) := p8.internExpr (.bvar 0)
  let (p10, tree) := buildCutTree p9 andIe leaves 0 leaves.size
  let cutPath := s!"{partitionNamespace}.Premise.Cut_{r}"
  let (p11, cutNi) := p10.internName cutPath
  let (p12, cutConstIe) := p11.internExpr (.const cutNi [])
  let prevPath := s!"{partitionNamespace}.Premise.Cut_{r - 1}"
  let (p13, prevConstIe, rhsIe) :=
    if r == 1 then (p12, 0, tree.tyIe)
    else
      let (pa, prevNi) := p12.internName prevPath
      let (pb, prevIe) := pa.internExpr (.const prevNi [])
      let (pc, a1) := pb.internExpr (.app andIe prevIe)
      let (pd, rhs) := pc.internExpr (.app a1 tree.tyIe)
      (pd, prevIe, rhs)
  let maxLeafH := leaves.foldl (fun m (_, _, h) => max m h) 0
  let prevH := if r == 1 then 0 else st.heights.getD prevPath 0
  let cutH := max (max maxLeafH prevH) 1 + tree.depth + 2
  let cutDefLine := emitDef rhsIe propIe cutNi ("{\"regular\":" ++ toString cutH ++ "}")
  -- Build lift theorems `lift_<r>_<j>` for `1 <= j < r`
  let mut pCur := p13
  let mut helperLines : Array String := #[]
  if r >= 2 then
    -- direct `lift_<r>_<r-1> : Cut_<r> -> Cut_<r-1>`
    let (pa, step1Body) := mkApp3 pCur elim1Ie prevConstIe tree.tyIe b0Ie
    let (pb, step1Val) := pa.internExpr (.lam cutConstIe hNi step1Body)
    let (pc, step1Ty) := pb.internExpr (.pi cutConstIe hNi prevConstIe)
    let liftDirectPath := s!"{partitionNamespace}.Premise.lift_{r}_{r - 1}"
    let (pd, liftDirectNi) := pc.internName liftDirectPath
    let (pe', liftDirectConst) := pd.internExpr (.const liftDirectNi [])
    pCur := pe'
    helperLines := helperLines.push (emitThm step1Val step1Ty liftDirectNi)
    if r >= 3 then
      for j in [1 : r - 1] do
        let prevLiftPath := s!"{partitionNamespace}.Premise.lift_{r - 1}_{j}"
        let (q1, prevLiftNi) := pCur.internName prevLiftPath
        let (q2, prevLiftConst) := q1.internExpr (.const prevLiftNi [])
        let (q3, appStep1) := q2.internExpr (.app liftDirectConst b0Ie)
        let (q4, bodyJ) := q3.internExpr (.app prevLiftConst appStep1)
        let targetCutPath := s!"{partitionNamespace}.Premise.Cut_{j}"
        let (q5, targetCutNi) := q4.internName targetCutPath
        let (q6, targetCutConst) := q5.internExpr (.const targetCutNi [])
        let (q7, valJ) := q6.internExpr (.lam cutConstIe hNi bodyJ)
        let (q8, tyJ) := q7.internExpr (.pi cutConstIe hNi targetCutConst)
        let liftJPath := s!"{partitionNamespace}.Premise.lift_{r}_{j}"
        let (q9, liftJNi) := q8.internName liftJPath
        pCur := q9
        helperLines := helperLines.push (emitThm valJ tyJ liftJNi)
  -- Build leaf projection theorems `proj_lem<id> : Cut_<r> -> ClosedS_<id>`
  let (pRoot, rootPrfIe) :=
    if r == 1 then (pCur, b0Ie)
    else mkApp3 pCur elim2Ie prevConstIe tree.tyIe b0Ie
  pCur := pRoot
  let mut work : Array (CutTree × Nat) := #[(tree, rootPrfIe)]
  let mut projThms : Array (String × String) := #[]
  while work.size > 0 do
    let (sub, prfIe) := work[work.size - 1]!
    work := work.pop
    match sub with
    | .leaf idx leafTyIe =>
      let pe := leaves[idx]!.1
      let sym := s!"lem{pe.id}"
      let projPath := s!"{partitionNamespace}.Premise.proj_{localName sym}"
      let (q1, projNi) := pCur.internName projPath
      let (q2, valIe) := q1.internExpr (.lam cutConstIe hNi prfIe)
      let (q3, tyIe) := q2.internExpr (.pi cutConstIe hNi leafTyIe)
      pCur := q3
      projThms := projThms.push (sym, emitThm valIe tyIe projNi)
    | .node l subR _ =>
      let (q1, lPrf) := mkApp3 pCur elim1Ie l.tyIe subR.tyIe prfIe
      let (q2, rPrf) := mkApp3 q1 elim2Ie l.tyIe subR.tyIe prfIe
      pCur := q2
      work := work.push (subR, rPrf)
      work := work.push (l, lPrf)
  let mut projsMap := st.premiseProjs
  let mut ft := st.fastTheory
  for pe in entries do
    let sym := s!"lem{pe.id}"
    projsMap := projsMap.insert sym (r, stmtRank)
    ft := ft.pushConst sym pe.term
  let stOut : St := { st with
    pool := pCur,
    heights := st.heights.insert cutPath cutH,
    premiseProjs := projsMap,
    fastTheory := ft
  }
  return do
    let stFlushed ← stOut.flush stream
    stream.putStrLn cutDefLine
    for hl in helperLines do stream.putStrLn hl
    for (_, pl) in projThms do stream.putStrLn pl
    return (stFlushed, 1 + helperLines.size + projThms.size)

@[inline] private def tryPoolLinear (f : Pool → Pool × Except String α) :
    ExceptT String (StateM Pool) (Except String α) := fun p =>
  let (p', r) := f p
  (.ok r, p')

@[inline] private def liftPoolLinear (f : Pool → Pool × Except String α) :
    ExceptT String (StateM Pool) α := fun p =>
  let (p', r) := f p
  (r, p')

@[inline] private def liftPoolPure (f : Pool → Pool × α) :
    ExceptT String (StateM Pool) α := fun p =>
  let (p', a) := f p
  (.ok a, p')

private def emitDeclM (st : @& St) (row : @& Row) (use : SelectionUse) (callerRank : Nat)
    (preTy? preVal? : @& Option Layer.Term) (hasPremises needCoverage : Bool) :
    ExceptT String (StateM Pool)
      (String × Option Layer.Term × Option Layer.Term × Nat × Std.HashSet String × Std.HashSet String × Option (String × Nat)) := do
  let defined := fun name => st.defined.contains name
  let cutRankOf := fun sym => st.cutRanks.getD sym 0
  let projOf := fun sym => st.premiseProjs[sym]?
  let res : String → Option Resolved := fun sym =>
    match resolve defined st.uses.select sym cutRankOf projOf with
    | some r => some r
    | none => none
  let lowerTerm (t : Term) (pre? : Option Layer.Term) :
      ExceptT String (StateM Pool) (Expr Nat × Layer.Term) := do
    let lt ← match pre? with
      | some l => pure l
      | none =>
        match elaborateLayer [] t with
        | .ok l => pure l
        | .error e => throw e
    let r ← tryPoolLinear (fun p => termWithCuts p res use.binders callerRank 0 (exposeCarriers defined lt))
    let e ← match r with
      | .ok okE => pure okE
      | .error msg =>
        if hasPremises && msg.startsWith "dk_uninterpreted_symbol lem" then
          let sym := msg.drop ("dk_uninterpreted_symbol ".length)
          if (proofRecordId sym).isSome then throw s!"dk_missing_premise {sym}"
          else throw msg
        else throw msg
    return (e, lt)
  -- value
  let (vex, layerValue) ← match row.body with
    | some body =>
      let (e, lt) ← lowerTerm body preVal?
      pure (e, some lt)
    | none =>
      let some (path, k) := partitionRealization row.name
        | throw s!"dk_uninterpreted_declaration {row.name}"
      let ni ← liftPoolPure (fun p => p.internName path)
      let totalOuter := use.binders + (if callerRank > 0 then 1 else 0)
      pure (appList (.const ni []) (useArgs totalOuter 0 k), none)
  -- type
  let (tex, layerTy) ← match row.ty with
    | some ty =>
      let (e, lt) ← lowerTerm ty preTy?
      pure (e, some lt)
    | none =>
      match layerValue with
      | none => throw s!"dk_untyped_realization {row.name}"
      | some value =>
        if row.name.startsWith "residua_typedef_" && row.name.endsWith "_point" then
          let e ← liftPoolLinear (fun p => pointType p res use.binders callerRank value)
          pure (e, some (.sort .type))
        else
          match fastInfer st.fastTheory 4000 [] value with
          | .error reason =>
            throw ("dk_untyped_realization " ++ row.name ++ " " ++ errorTag reason)
          | .ok inferredTy =>
            if st.verifyInfer then
              match Layer.Reference.infer st.refTheory 400 [] value with
              | .error reason =>
                throw ("dk_infer_divergence " ++ row.name ++ " " ++ errorTag reason)
              | .ok refInferred =>
                if refInferred.val != inferredTy then
                  throw ("dk_infer_mismatch " ++ row.name)
            let e ← liftPoolLinear (fun p =>
              termWithCuts p res use.binders callerRank 0 (exposeCarriers defined inferredTy))
            pure (e, some inferredTy)
  let tex := expose st.prfId st.impId tex
  let vex := expose st.prfId st.impId vex
  let tyFinal ← liftPoolPure (fun p => wrapOuterPi p use callerRank tex)
  let valFinal ← liftPoolPure (fun p => wrapOuterLam p use callerRank vex)
  let nameFn := outerNames use.binders (callerRank > 0)
  let tyIdx ← liftPoolPure (fun p => internE p nameFn 0 tyFinal)
  let valIdx ← liftPoolPure (fun p => internE p nameFn 0 valFinal)
  let declPath := s!"{partitionNamespace}.{localName row.name}"
  let nameIdx ← liftPoolPure (fun p => p.internName declPath)
  let mut stmtTags : Std.HashSet String := {}
  let mut declTags : Std.HashSet String := {}
  if needCoverage then
    match layerTy with
    | some lt => stmtTags := stmtForms defined st.uses.select (exposeCarriers defined lt) stmtTags
    | none => pure ()
    match use with
    | .operator => stmtTags := stmtTags.insert "localize:operator"
    | .law => stmtTags := stmtTags.insert "localize:law"
    | .none => pure ()
    if let some kind := abbrevKind row.name then
      stmtTags := stmtTags.insert ("abbrev:" ++ kind)
    if row.body.isNone then
      match partitionRow row.name with
      | some pr => stmtTags := stmtTags.insert ("partition:" ++ pr)
      | none => pure ()
    declTags := stmtTags
    match layerValue with
    | some lv => declTags := stmtForms defined st.uses.select (exposeCarriers defined lv) declTags
    | none => pure ()
  if row.isTheorem then
    return (emitThm valIdx tyIdx nameIdx, layerTy, layerValue, tyIdx, stmtTags, declTags, none)
  else
    let height := maxHeight st.heights st.namePaths valFinal + 1
    let hints := "{\"regular\":" ++ toString height ++ "}"
    return (emitDef valIdx tyIdx nameIdx hints, layerTy, layerValue, tyIdx, stmtTags, declTags, some (declPath, height))

/-- The declaration pipeline for one row (strictly linear `st` and `st.pool`: `RC == 1` in both `.ok` and `.error`). -/
def emitDecl (st : St) (row : @& Row) (use : SelectionUse) (callerRank : Nat)
    (preTy? preVal? : @& Option Layer.Term) (hasPremises needCoverage : Bool) :
    St × Except String (String × Option Layer.Term × Option Layer.Term × Nat × Std.HashSet String × Std.HashSet String) :=
  let p0 := st.pool
  let st := { st with pool := {} }
  let (res, pOut) := (emitDeclM st row use callerRank preTy? preVal? hasPremises needCoverage).run p0
  match res with
  | .error e => ({ st with pool := pOut }, .error e)
  | .ok (line, layerTy, layerValue, tyIdx, stmtTags, declTags, hOpt) =>
    let stBase := ({ st with pool := pOut }).insertCutRank row.name callerRank
    let stFinal := match hOpt with
      | none => stBase
      | some (declPath, height) => stBase.insertHeight declPath height
    (stFinal, .ok (line, layerTy, layerValue, tyIdx, stmtTags, declTags))

/-! ## Acyclic Table Join (`--join`) -/

structure JoinPartSpec where
  partId : Nat
  verdictsFile : System.FilePath
  usedPremisesFile : System.FilePath
  checkerVerdict : String

structure VerdictRow where
  recordId : Nat
  partId : Nat
  q : String
  sel : String
  shape : String
  lower : String
  checker : String
  deriving Inhabited

private partial def readJoinVerdictsLoop (sp : @& JoinPartSpec) (h : @& IO.FS.Handle)
    (lineNo : Nat) (byId : Std.HashMap Nat VerdictRow) : IO (Std.HashMap Nat VerdictRow) := do
  let line ← h.getLine
  if line.isEmpty then
    return byId
  else
    let lineNo := lineNo + 1
    let t := line.trimRight
    if t.isEmpty || (lineNo == 1 && t.startsWith "record_id\t") then
      readJoinVerdictsLoop sp h lineNo byId
    else
      let cols := t.splitOn "\t"
      let idStr :: partStr :: q :: sel :: shape :: lower :: _ := cols
        | throw (IO.userError s!"{sp.verdictsFile}:{lineNo}: join_bad_verdict_columns")
      let some rid := idStr.toNat?
        | throw (IO.userError s!"{sp.verdictsFile}:{lineNo}: join_bad_record_id {idStr}")
      let some pid := partStr.toNat?
        | throw (IO.userError s!"{sp.verdictsFile}:{lineNo}: join_bad_part_id {partStr}")
      if pid != sp.partId then
        throw (IO.userError s!"{sp.verdictsFile}:{lineNo}: join_part_id_mismatch expected={sp.partId} got={pid}")
      if shape != "ok" then
        throw (IO.userError s!"{sp.verdictsFile}:{lineNo}: join_shape_refused record={rid} {shape}")
      if lower != "emitted" then
        throw (IO.userError s!"{sp.verdictsFile}:{lineNo}: join_lower_refused record={rid} {lower}")
      if byId.contains rid then
        throw (IO.userError s!"{sp.verdictsFile}:{lineNo}: join_duplicate_record_id {rid}")
      let byId := byId.insert rid {
        recordId := rid, partId := pid, q, sel, shape, lower, checker := sp.checkerVerdict
      }
      readJoinVerdictsLoop sp h lineNo byId

private partial def readJoinEdgesLoop (sp : @& JoinPartSpec) (h : @& IO.FS.Handle)
    (byId : @& Std.HashMap Nat VerdictRow) (lineNo totalEdges : Nat)
    (distinctPremises : Std.HashSet Nat) (callerCutCounts : Std.HashMap Nat Nat) :
    IO (Nat × Std.HashSet Nat × Std.HashMap Nat Nat) := do
  let line ← h.getLine
  if line.isEmpty then
    return (totalEdges, distinctPremises, callerCutCounts)
  else
    let lineNo := lineNo + 1
    let t := line.trimRight
    if t.isEmpty || (lineNo == 1 && t.startsWith "part\t") then
      readJoinEdgesLoop sp h byId lineNo totalEdges distinctPremises callerCutCounts
    else
      let [pStr, callerStr, premStr, premQ, premSel] := t.splitOn "\t"
        | throw (IO.userError s!"{sp.usedPremisesFile}:{lineNo}: join_bad_premise_columns")
      let some pId := pStr.toNat?
        | throw (IO.userError s!"{sp.usedPremisesFile}:{lineNo}: join_bad_part {pStr}")
      let some callerId := callerStr.toNat?
        | throw (IO.userError s!"{sp.usedPremisesFile}:{lineNo}: join_bad_caller {callerStr}")
      let some premId := premStr.toNat?
        | throw (IO.userError s!"{sp.usedPremisesFile}:{lineNo}: join_bad_premise {premStr}")
      if pId != sp.partId then
        throw (IO.userError s!"{sp.usedPremisesFile}:{lineNo}: join_edge_part_mismatch")
      unless premId < callerId do
        throw (IO.userError s!"join_cyclic_premise caller={callerId} premise={premId}")
      let some callerRow := byId[callerId]?
        | throw (IO.userError s!"join_unknown_caller caller={callerId}")
      if callerRow.partId != sp.partId then
        throw (IO.userError s!"join_caller_wrong_part caller={callerId}")
      let some prodRow := byId[premId]?
        | throw (IO.userError s!"join_missing_premise caller={callerId} premise={premId}")
      if prodRow.partId == callerRow.partId then
        throw (IO.userError s!"join_internal_premise caller={callerId} premise={premId}")
      if prodRow.q != premQ || prodRow.sel != premSel then
        throw (IO.userError s!"join_statement_q_mismatch premise={premId} producer_q={prodRow.q}:{prodRow.sel} consumer_q={premQ}:{premSel}")
      let totalEdges := totalEdges + 1
      let distinctPremises := distinctPremises.insert premId
      let callerCutCounts := callerCutCounts.insert callerId ((callerCutCounts.getD callerId 0) + 1)
      readJoinEdgesLoop sp h byId lineNo totalEdges distinctPremises callerCutCounts

private partial def writeJoinRowsLoop (outS : IO.FS.Stream) (sortedIds : @& Array Nat)
    (byId : @& Std.HashMap Nat VerdictRow) (callerCutCounts : @& Std.HashMap Nat Nat)
    (idx : Nat) : IO Unit := do
  if idx >= sortedIds.size then
    return ()
  else
    let rid := sortedIds[idx]!
    let r := byId[rid]!
    let edges := callerCutCounts.getD rid 0
    outS.putStrLn s!"{r.recordId}\t{r.partId}\t{r.q}\t{r.sel}\t{r.shape}\t{r.lower}\t{r.checker}\t{edges}"
    writeJoinRowsLoop outS sortedIds byId callerCutCounts (idx + 1)

def runJoin (outFile : System.FilePath) (specs : Array JoinPartSpec) : IO UInt32 := do
  if specs.isEmpty then
    throw (IO.userError "join_empty_parts")
  let mut byId : Std.HashMap Nat VerdictRow := {}
  let mut seenParts : Std.HashSet Nat := {}
  for sp in specs do
    if seenParts.contains sp.partId then
      throw (IO.userError s!"join_duplicate_part {sp.partId}")
    seenParts := seenParts.insert sp.partId
    if sp.checkerVerdict != "accept" then
      throw (IO.userError s!"join_part_checker_refused part={sp.partId} verdict={sp.checkerVerdict}")
    let h ← IO.FS.Handle.mk sp.verdictsFile .read
    byId ← readJoinVerdictsLoop sp h 0 byId
  -- Verify every cross-part premise edge: acyclicity (premise_id < caller_id), existence, and exact q + sel match
  let mut totalEdges := 0
  let mut distinctPremises : Std.HashSet Nat := {}
  let mut callerCutCounts : Std.HashMap Nat Nat := {}
  for sp in specs do
    let h ← IO.FS.Handle.mk sp.usedPremisesFile .read
    let (te, dp, cc) ← readJoinEdgesLoop sp h byId 0 totalEdges distinctPremises callerCutCounts
    totalEdges := te
    distinctPremises := dp
    callerCutCounts := cc
  let sortedIds := (byId.fold (fun acc k _ => acc.push k) #[]).qsort (· < ·)
  let outH ← IO.FS.Handle.mk outFile .write
  let outS := IO.FS.Stream.ofHandle outH
  outS.putStrLn "record_id\tpart\tstatement_q\tselection\tshape\tlower\tchecker\tdischarged_edges"
  writeJoinRowsLoop outS sortedIds byId callerCutCounts 0
  outS.flush
  IO.println ("JOIN parts=" ++ toString specs.size ++
    " records=" ++ toString sortedIds.size ++
    " edges_discharged=" ++ toString totalEdges ++
    " distinct_premises=" ++ toString distinctPremises.size ++
    " acyclic=1 status=accepted")
  return 0

/-! ## Driver -/

def usage : String :=
  "usage: batch OUT.ndjson --theory theory.dk [--prefix P.ndjson] [--roots R.txt] [--sig-dk S.dk]... [--premises IN.tsv] [--export-stmts S.tsv] [--verdicts V.tsv] [--used-premises U.tsv] [--part-id N] [--refusals F.tsv] [--coverage C.tsv] [--verify-infer] [--cone C.ndjson]... IN.dk...\n   or: batch --join OUT.tsv --part ID VERDICTS.tsv USED_PREMISES.tsv CHECKER_VERDICT ..."

structure Args where
  output : System.FilePath
  theory : System.FilePath
  pfx : Option System.FilePath := none
  roots : Option System.FilePath := none
  sigDks : Array System.FilePath := #[]
  premises : Option System.FilePath := none
  exportStmts : Option System.FilePath := none
  verdicts : Option System.FilePath := none
  usedPremises : Option System.FilePath := none
  partId : Nat := 0
  refusals : Option System.FilePath := none
  coverage : Option System.FilePath := none
  verifyInfer : Bool := false
  cones : Array System.FilePath := #[]
  inputs : Array System.FilePath

inductive Mode where
  | batch (args : Args)
  | join (out : System.FilePath) (specs : Array JoinPartSpec)

def parseMode (argv : List String) : Except String Mode := do
  match argv with
  | "--join" :: out :: rest =>
    let mut specs : Array JoinPartSpec := #[]
    let mut cur := rest
    while !cur.isEmpty do
      match cur with
      | "--part" :: idStr :: vFile :: uFile :: cVerdict :: r =>
        let some pid := idStr.toNat? | throw s!"bad --part id: {idStr}"
        specs := specs.push { partId := pid, verdictsFile := vFile, usedPremisesFile := uFile, checkerVerdict := cVerdict }
        cur := r
      | _ => throw usage
    if specs.isEmpty then throw usage
    return .join out specs
  | _ =>
    let mut outPath : Option System.FilePath := none
    let mut theory : Option System.FilePath := none
    let mut pfx : Option System.FilePath := none
    let mut roots : Option System.FilePath := none
    let mut sigDks : Array System.FilePath := #[]
    let mut premises : Option System.FilePath := none
    let mut exportStmts : Option System.FilePath := none
    let mut verdicts : Option System.FilePath := none
    let mut usedPremises : Option System.FilePath := none
    let mut partId : Nat := 0
    let mut refusals : Option System.FilePath := none
    let mut coverage : Option System.FilePath := none
    let mut verifyInfer : Bool := false
    let mut cones : Array System.FilePath := #[]
    let mut inputs : Array System.FilePath := #[]
    let mut rest := argv
    while true do
      match rest with
      | [] => break
      | "--prefix" :: p :: r => pfx := some p; rest := r
      | "--theory" :: p :: r => theory := some p; rest := r
      | "--roots" :: p :: r => roots := some p; rest := r
      | "--sig-dk" :: p :: r => sigDks := sigDks.push p; rest := r
      | "--premises" :: p :: r => premises := some p; rest := r
      | "--export-stmts" :: p :: r => exportStmts := some p; rest := r
      | "--verdicts" :: p :: r => verdicts := some p; rest := r
      | "--used-premises" :: p :: r => usedPremises := some p; rest := r
      | "--part-id" :: n :: r =>
        let some pid := n.toNat? | throw s!"bad --part-id: {n}"
        partId := pid; rest := r
      | "--refusals" :: p :: r => refusals := some p; rest := r
      | "--coverage" :: p :: r => coverage := some p; rest := r
      | "--verify-infer" :: r => verifyInfer := true; rest := r
      | "--cone" :: p :: r => cones := cones.push p; rest := r
      | a :: r =>
        if outPath.isNone then outPath := some a else inputs := inputs.push a
        rest := r
    let some o := outPath | throw usage
    let some th := theory | throw usage
    if inputs.isEmpty then throw usage
    return .batch {
      output := o, theory := th, pfx, roots, sigDks, premises,
      exportStmts, verdicts, usedPremises, partId, refusals, coverage,
      verifyInfer, cones, inputs
    }

def leafOf (path : String) : String :=
  (path.split (· == '.') |>.getLast?).getD path

def coneStmts (o : OldPool) : Except String (Std.HashMap String (Nat × List Nat × String)) := do
  let mut m : Std.HashMap String (Nat × List Nat × String) := {}
  for line in o.decls do
    let j ← parseJson line
    let some d := j.get? "thm" |>.orElse (fun _ => j.get? "def") | continue
    let some t := (d.get? "type").bind J.nat? | throw "cone_decl_type"
    let some n := (d.get? "name").bind J.nat? | throw "cone_decl_name"
    let lp := ((d.get? "levelParams").bind J.arr?).map
      (fun a => a.toList.filterMap J.nat?) |>.getD []
    let path ← o.namePath n
    m := m.insert (leafOf path) (t, lp, path)
  return m

def oldToNd : OldNd → Option Nd
  | .bvar i => some (.bvar i)
  | .sort l => some (.sort l)
  | .const n us => some (.const n us)
  | .app f a => some (.app f a)
  | .lam d n b => some (.lam d n b)
  | .pi d n b => some (.pi d n b)
  | .letE t v n b => some (.letE t v n b)
  | .lit n => some (.lit n)
  | _ => none

def declHeights (o : OldPool) : IO (Std.HashMap String Nat) := do
  let mut h : Std.HashMap String Nat := {}
  for line in o.decls do
    match parseJson line with
    | .ok j =>
      if let some r := j.get? "def" then
        let some ni := (r.get? "name").bind J.nat? | continue
        match o.namePath ni with
        | .ok path =>
          let height := match r.get? "hints" with
            | some (.obj kvs) =>
              match kvs.lookup "regular" with
              | some (.num n) => n
              | _ => 0
            | _ => 0
          h := h.insert path height
        | _ => pure ()
    | _ => pure ()
  return h

private partial def selectDepsStep (premMap : @& Std.HashMap Nat PremiseEntry)
    (hasPremises : Bool) (callerName : @& String) (callerIsCut : Bool) (callerPid? : Option Nat)
    (syms : List String)
    (rows : Array Row) (byName : Std.HashMap String Nat) (selected : @& Std.HashSet Nat)
    (stack : Array Nat) (cyclicRefusals : Std.HashMap String String)
    (directUsedEdges : Array (Nat × PremiseEntry)) :
    Array Row × Std.HashMap String Nat × Array Nat × Std.HashMap String String × Array (Nat × PremiseEntry) :=
  match syms with
  | [] => (rows, byName, stack, cyclicRefusals, directUsedEdges)
  | sym :: rest =>
    match byName[sym]? with
    | some d =>
      let (cyclicRefusals, directUsedEdges) :=
        match rows[d]!.cut?, callerPid? with
        | some pe, some cid =>
          if pe.id >= cid then (cyclicRefusals.insert callerName s!"dk_cyclic_premise {sym}", directUsedEdges)
          else if !callerIsCut then (cyclicRefusals, directUsedEdges.push (cid, pe))
          else (cyclicRefusals, directUsedEdges)
        | _, _ => (cyclicRefusals, directUsedEdges)
      let stack := if !selected.contains d then stack.push d else stack
      selectDepsStep premMap hasPremises callerName callerIsCut callerPid? rest
        rows byName selected stack cyclicRefusals directUsedEdges
    | none =>
      if !hasPremises then
        selectDepsStep premMap hasPremises callerName callerIsCut callerPid? rest
          rows byName selected stack cyclicRefusals directUsedEdges
      else
        match proofRecordId sym with
        | none =>
          selectDepsStep premMap hasPremises callerName callerIsCut callerPid? rest
            rows byName selected stack cyclicRefusals directUsedEdges
        | some pid =>
          match premMap[pid]? with
          | none =>
            selectDepsStep premMap hasPremises callerName callerIsCut callerPid? rest
              rows byName selected stack cyclicRefusals directUsedEdges
          | some pe =>
            let (isCyclic, cyclicRefusals, directUsedEdges) :=
              match callerPid? with
              | some cid =>
                if pid >= cid then (true, cyclicRefusals.insert callerName s!"dk_cyclic_premise {sym}", directUsedEdges)
                else if !callerIsCut then (false, cyclicRefusals, directUsedEdges.push (cid, pe))
                else (false, cyclicRefusals, directUsedEdges)
              | none => (false, cyclicRefusals, directUsedEdges)
            if isCyclic then
              selectDepsStep premMap hasPremises callerName callerIsCut callerPid? rest
                rows byName selected stack cyclicRefusals directUsedEdges
            else
              let newIdx := rows.size
              let rows := rows.push { name := sym, isTheorem := false, ty := none, body := none, cut? := some pe }
              let byName := byName.insert sym newIdx
              let stack := stack.push newIdx
              selectDepsStep premMap hasPremises callerName callerIsCut callerPid? rest
                rows byName selected stack cyclicRefusals directUsedEdges

private partial def selectClosureLoop (premMap : @& Std.HashMap Nat PremiseEntry)
    (hasPremises : Bool) (rows : Array Row) (byName : Std.HashMap String Nat)
    (selected : Std.HashSet Nat) (stack : Array Nat)
    (cyclicRefusals : Std.HashMap String String)
    (directUsedEdges : Array (Nat × PremiseEntry)) :
    Array Row × Std.HashMap String Nat × Std.HashSet Nat × Std.HashMap String String × Array (Nat × PremiseEntry) :=
  if stack.size == 0 then
    (rows, byName, selected, cyclicRefusals, directUsedEdges)
  else
    let i := stack[stack.size - 1]!
    let stack := stack.pop
    if selected.contains i then
      selectClosureLoop premMap hasPremises rows byName selected stack cyclicRefusals directUsedEdges
    else
      let selected := selected.insert i
      let r := rows[i]!
      let callerPid? := match r.cut? with
        | some pe => some pe.id
        | none => proofRecordId r.name
      let syms := (rowDeps r).toList
      let (rows, byName, stack, cyclicRefusals, directUsedEdges) :=
        selectDepsStep premMap hasPremises r.name r.cut?.isSome callerPid? syms
          rows byName selected stack cyclicRefusals directUsedEdges
      selectClosureLoop premMap hasPremises rows byName selected stack cyclicRefusals directUsedEdges

private def selectAndRank (premMap : @& Std.HashMap Nat PremiseEntry)
    (hasPremises needUsedPremises : Bool)
    (rows : Array Row) (byName : Std.HashMap String Nat) (initQueue : Array Nat) :
    Except String (Array Row × Std.HashSet Nat × Array Nat × Array Nat × Nat ×
      Std.HashMap String String × Array (Nat × PremiseEntry)) := do
  let (rows, byName, selected, cyclicRefusals0, directUsedEdges0) :=
    selectClosureLoop premMap hasPremises rows byName {} initQueue {} #[]
  let deps : Array (List Nat) := rows.map fun row =>
    rowDeps row |>.toList.filterMap fun n => byName[n]?
  let order ← topoOrder rows.size deps selected
  let mut cutRankArr : Array Nat := mkArray rows.size 0
  let mut maxCutRank : Nat := 0
  for i in order do
    let rDeps := deps[i]!.foldl (fun m d => max m cutRankArr[d]!) 0
    let rk := if rows[i]!.cut?.isSome then rDeps + 1 else rDeps
    cutRankArr := cutRankArr.set! i rk
    if rk > maxCutRank then maxCutRank := rk
  let mut cyclicRefusals := cyclicRefusals0
  let mut directUsedEdges := directUsedEdges0
  if needUsedPremises && maxCutRank > 0 then
    let mut recordedPids : Std.HashSet Nat := {}
    for (_, pe) in directUsedEdges do
      recordedPids := recordedPids.insert pe.id
    let mut minCallerForRank : Std.HashMap Nat Nat := {}
    for i in order do
      let r := rows[i]!
      if r.cut?.isNone then
        if let some cid := proofRecordId r.name then
          let rk := cutRankArr[i]!
          if rk > 0 then
            for subRk in [1 : rk + 1] do
              match minCallerForRank[subRk]? with
              | some prev => if cid < prev then minCallerForRank := minCallerForRank.insert subRk cid
              | none => minCallerForRank := minCallerForRank.insert subRk cid
    for i in order do
      if let some pe := rows[i]!.cut? then
        if !recordedPids.contains pe.id then
          let rk := cutRankArr[i]!
          if let some cid := minCallerForRank[rk]? then
            if pe.id < cid then
              directUsedEdges := directUsedEdges.push (cid, pe)
              recordedPids := recordedPids.insert pe.id
            else
              cyclicRefusals := cyclicRefusals.insert s!"lem{cid}" s!"dk_cyclic_premise lem{pe.id}"
  return (rows, selected, order, cutRankArr, maxCutRank, cyclicRefusals, directUsedEdges)

private partial def writeStmtRowsLoop (s : IO.FS.Stream)
    (sorted : @& Array (Nat × String × String × String)) (idx : Nat) : IO Unit := do
  if idx >= sorted.size then return ()
  else
    let (pid, q, sel, dag) := sorted[idx]!
    s.putStrLn s!"{pid}\t{q}\t{sel}\t{dag}"
    writeStmtRowsLoop s sorted (idx + 1)

private partial def writeVerdictRowsLoop (s : IO.FS.Stream) (partId : Nat)
    (sorted : @& Array (Nat × String × String × String × String × String × Nat)) (idx : Nat) : IO Unit := do
  if idx >= sorted.size then return ()
  else
    let (pid, q, sel, sh, lw, dpath, rk) := sorted[idx]!
    s.putStrLn s!"{pid}\t{partId}\t{q}\t{sel}\t{sh}\t{lw}\t{dpath}\t{rk}"
    writeVerdictRowsLoop s partId sorted (idx + 1)

private partial def writeUsedEdgesLoop (s : IO.FS.Stream) (partId : Nat)
    (sorted : @& Array (Nat × PremiseEntry)) (idx : Nat) : IO Unit := do
  if idx >= sorted.size then return ()
  else
    let (cid, pe) := sorted[idx]!
    s.putStrLn s!"{partId}\t{cid}\t{pe.id}\t{pe.q}\t{pe.sel.label}"
    writeUsedEdgesLoop s partId sorted (idx + 1)

private partial def writeLinesLoop (s : IO.FS.Stream) (lines : @& Array String) (idx : Nat) : IO Unit := do
  if idx >= lines.size then return ()
  else
    s.putStrLn lines[idx]!
    writeLinesLoop s lines (idx + 1)

structure EmitLoopState where
  st : St := {}
  shapeAliases : Std.HashMap String Layer.Term := {}
  lemShapeStmts : Std.HashMap String Layer.Term := {}
  refusals : Array (String × String) := #[]
  shapeChecked : Nat := 0
  shapeRefused : Nat := 0
  emitted : Nat := 0
  cutHelperDecls : Nat := 0
  emittedDecls : Array (String × Nat × Std.HashSet String) := #[]
  formStmtMin : Std.HashMap String (Nat × String) := {}
  formDeclMin : Std.HashMap String (Nat × String) := {}
  admittedCounts : Std.HashMap String Nat := {}
  exportedStmtRows : Array (Nat × String × String × String) := #[]
  verdictRows : Array (Nat × String × String × String × String × String × Nat) := #[]

instance : Inhabited EmitLoopState := ⟨{}⟩

/-- Pure, closure-free single-row step so every map and array in `EmitLoopState`
    keeps `RC == 1` with zero `do`-continuation closure allocations. -/
private def stepRowPure (ls : EmitLoopState) (args : @& Args)
    (shapeEnv? : @& Option ShapeEnv) (cyclicRefusals : @& Std.HashMap String String)
    (row : @& Row) (rowIdx rk : Nat) : EmitLoopState × Option String :=
  if row.cut?.isSome || ls.st.defined.contains row.name then
    (ls, none)
  else
    let ⟨st, shapeAliases, lemShapeStmts, refusals, shapeChecked, shapeRefused,
         emitted, cutHelperDecls, emittedDecls, formStmtMin, formDeclMin,
         admittedCounts, exportedStmtRows, verdictRows⟩ := ls
    let needCoverage := args.coverage.isSome
    let needCones := !args.cones.isEmpty
    let needCanonStmt := shapeEnv?.isSome || args.exportStmts.isSome || args.verdicts.isSome
    let hasPremises := args.premises.isSome
    let refs := rowDeps row
    let direct := if row.name == "axiom_1" && row.body.isNone
      then SelectionUse.law else SelectionUse.none
    let use := st.uses.declUse refs direct
    let st := st.registerUse row.name use
    let preTy? : Option Layer.Term :=
      match row.ty with
      | some t => match elaborateLayer [] t with | .ok v => some v | .error _ => none
      | none => none
    let preVal? : Option Layer.Term :=
      match row.body with
      | some b => match elaborateLayer [] b with | .ok v => some v | .error _ => none
      | none => none
    let shapeAliases :=
      if needCanonStmt && (abbrevKind row.name).isSome then
        match preVal? with
        | some lv => shapeAliases.insert row.name (exposeAbbrevs shapeAliases lv).1
        | none => shapeAliases
      else shapeAliases
    let isProofRec := (proofRecordId row.name).isSome
    let isShapeTarget := !row.fromCatalogue &&
      (isProofRec || (row.isTheorem && row.body.isSome) || (row.ty == some .type && row.body.isSome))
    let (lemShapeStmts, refusals, shapeChecked, shapeRefused, stmtQ, stmtDag, shapeStatus) :=
      if needCanonStmt && (isProofRec || isShapeTarget) then
        match preTy? with
        | none => (lemShapeStmts, refusals, shapeChecked, shapeRefused, "", "", "ok")
        | some lt =>
          let A0 := (exposeAbbrevs shapeAliases lt).1
          let (q, dag) :=
            if args.exportStmts.isSome || args.verdicts.isSome then computeStatementQ use A0
            else ("", "")
          let (refusals, shapeChecked, shapeRefused, shSt) :=
            match shapeEnv?, isShapeTarget, preVal? with
            | some senv, true, some lv =>
              let t0 := (exposeAbbrevs shapeAliases lv).1
              match checkRecordHolShape senv lemShapeStmts t0 A0 with
              | .ok () => (refusals, shapeChecked + 1, shapeRefused, "ok")
              | .error (true, sreason) =>
                (refusals.push (row.name, sreason), shapeChecked, shapeRefused + 1, sreason)
              | .error (false, _) => (refusals, shapeChecked, shapeRefused, "ok")
            | _, _, _ => (refusals, shapeChecked, shapeRefused, "ok")
          let lemShapeStmts := if isProofRec then lemShapeStmts.insert row.name A0 else lemShapeStmts
          (lemShapeStmts, refusals, shapeChecked, shapeRefused, q, dag, shSt)
      else (lemShapeStmts, refusals, shapeChecked, shapeRefused, "", "", "ok")
    match cyclicRefusals[row.name]? with
    | some cycReason =>
      let refusals := refusals.push (row.name, cycReason)
      let verdictRows := match proofRecordId row.name, args.verdicts.isSome with
        | some pid, true => verdictRows.push (pid, stmtQ, use.label, shapeStatus, cycReason, "", rk)
        | _, _ => verdictRows
      (⟨st, shapeAliases, lemShapeStmts, refusals, shapeChecked, shapeRefused,
        emitted, cutHelperDecls, emittedDecls, formStmtMin, formDeclMin,
        admittedCounts, exportedStmtRows, verdictRows⟩, none)
    | none =>
      if shapeStatus != "ok" then
        let verdictRows := match proofRecordId row.name, args.verdicts.isSome with
          | some pid, true => verdictRows.push (pid, stmtQ, use.label, shapeStatus, "skipped_shape", "", rk)
          | _, _ => verdictRows
        (⟨st, shapeAliases, lemShapeStmts, refusals, shapeChecked, shapeRefused,
          emitted, cutHelperDecls, emittedDecls, formStmtMin, formDeclMin,
          admittedCounts, exportedStmtRows, verdictRows⟩, none)
      else
        let (st', declRes) := emitDecl st row use rk preTy? preVal? hasPremises needCoverage
        match declRes with
        | .error reason =>
          let refusals := refusals.push (row.name, reason)
          let verdictRows := match proofRecordId row.name, args.verdicts.isSome with
            | some pid, true => verdictRows.push (pid, stmtQ, use.label, shapeStatus, reason, "", rk)
            | _, _ => verdictRows
          (⟨st', shapeAliases, lemShapeStmts, refusals, shapeChecked, shapeRefused,
            emitted, cutHelperDecls, emittedDecls, formStmtMin, formDeclMin,
            admittedCounts, exportedStmtRows, verdictRows⟩, none)
        | .ok (line, layerTy, layerValue, tyIdx, stmtTags, declTags) =>
          let st1 := st'.insertDefined row.name
          let st2 := match layerTy with
            | some lt =>
              let s := st1.pushConst row.name lt
              if s.verifyInfer then { s with refTheory := .constant row.name lt :: s.refTheory } else s
            | none => st1
          let st3 := if !row.isTheorem && (abbrevKind row.name).isSome then
              match layerValue with
              | some lv =>
                let dr := deltaRule row.name lv
                let s := st2.pushRule dr
                if s.verifyInfer then { s with refTheory := .rewrite dr :: s.refTheory } else s
              | none => st2
            else st2
          let emitted := emitted + 1
          let (exportedStmtRows, verdictRows) := match proofRecordId row.name with
            | some pid =>
              let declPath := s!"{partitionNamespace}.{localName row.name}"
              let es := if args.exportStmts.isSome && !stmtDag.isEmpty
                then exportedStmtRows.push (pid, stmtQ, use.label, stmtDag) else exportedStmtRows
              let vr := if args.verdicts.isSome
                then verdictRows.push (pid, stmtQ, use.label, shapeStatus, "emitted", declPath, rk) else verdictRows
              (es, vr)
            | none => (exportedStmtRows, verdictRows)
          let emittedDecls := if needCones || needCoverage
            then emittedDecls.push (localName row.name, tyIdx, stmtTags) else emittedDecls
          let (formStmtMin, formDeclMin, admittedCounts) :=
            if !needCoverage then (formStmtMin, formDeclMin, admittedCounts)
            else Id.run do
              let rid := (proofRecordId row.name).getD (100000000 + rowIdx)
              let mut fsm := formStmtMin
              let mut fdm := formDeclMin
              let mut ac := admittedCounts
              for tag in stmtTags do
                match fsm[tag]? with
                | some (rid', _) => if rid < rid' then fsm := fsm.insert tag (rid, row.name)
                | none => fsm := fsm.insert tag (rid, row.name)
              for tag in declTags do
                ac := ac.insert tag ((ac.getD tag 0) + 1)
                match fdm[tag]? with
                | some (rid', _) => if rid < rid' then fdm := fdm.insert tag (rid, row.name)
                | none => fdm := fdm.insert tag (rid, row.name)
              return (fsm, fdm, ac)
          (⟨st3, shapeAliases, lemShapeStmts, refusals, shapeChecked, shapeRefused,
            emitted, cutHelperDecls, emittedDecls, formStmtMin, formDeclMin,
            admittedCounts, exportedStmtRows, verdictRows⟩, some line)

private partial def emitRowsAtRank (stream : IO.FS.Stream) (args : @& Args)
    (shapeEnv? : @& Option ShapeEnv) (cyclicRefusals : @& Std.HashMap String String)
    (rows : @& Array Row) (order : @& Array Nat) (cutRankArr : @& Array Nat)
    (rk idx : Nat) (ls : EmitLoopState) : IO EmitLoopState := do
  if idx >= order.size then
    return ls
  else
    let i := order[idx]!
    if cutRankArr[i]! != rk then
      emitRowsAtRank stream args shapeEnv? cyclicRefusals rows order cutRankArr rk (idx + 1) ls
    else
      let (ls1, line?) := stepRowPure ls args shapeEnv? cyclicRefusals rows[i]! i rk
      match line? with
      | none =>
        emitRowsAtRank stream args shapeEnv? cyclicRefusals rows order cutRankArr rk (idx + 1) ls1
      | some line =>
        let st0 := ls1.st
        let ls2 := { ls1 with st := {} }
        let stFlushed ← st0.flush stream
        stream.putStrLn line
        emitRowsAtRank stream args shapeEnv? cyclicRefusals rows order cutRankArr rk (idx + 1)
          { ls2 with st := stFlushed }

private def maxKeyOf (m : Std.HashMap Nat β) : Nat :=
  m.fold (fun a k _ => max a k) 0

def seedPool (o : OldPool) : IO (Pool × Std.HashMap Nat String × Std.HashMap String Nat) := do
  let exprCap := if o.exprs.isEmpty then 0 else maxKeyOf o.exprs + 1
  let mut p : Pool := {
    nameBase := maxKeyOf o.names,
    levelBase := maxKeyOf o.levels,
    exprBase := exprCap,
    tags := mkArray exprCap 0,
    child0 := mkArray exprCap 0,
    child1 := mkArray exprCap 0,
    child2 := mkArray exprCap 0,
    looseRange := mkArray exprCap 0,
    nodeLevel := mkArray exprCap 0
  }
  let mut namePaths : Std.HashMap Nat String := {}
  for (i, _) in o.names.toList do
    match o.namePath i with
    | .ok path =>
      p := { p with nameId := p.nameId.insert path i }
      namePaths := namePaths.insert i path
    | .error _ => throw (IO.userError s!"prefix_bad_name {i}")
  for (i, lv) in o.levels.toList do
    p := { p with levelId := p.levelId.insert lv i }
  for i in [:exprCap] do
    if let some oldNd := o.exprs[i]? then
      if let some nd := oldToNd oldNd then
        let (tg, c0, c1, c2, lr, lv) := p.nodeCols nd
        p := { p with
          exprId := p.exprId.insert nd i,
          tags := p.tags.set! i tg,
          child0 := p.child0.set! i c0,
          child1 := p.child1.set! i c1,
          child2 := p.child2.set! i c2,
          looseRange := p.looseRange.set! i lr,
          nodeLevel := p.nodeLevel.set! i lv,
          maxNodeLevel := if lv >= p.maxNodeLevel then lv else p.maxNodeLevel }
  return (p, namePaths, ← declHeights o)

def run (args : Args) : IO UInt32 := do
  let t0 ← IO.monoNanosNow
  -- theory seed (decl types + rules for infer; never emitted)
  let ba ← IO.FS.readBinFile args.theory
  let mut termTab : TermTable := {}
  let (termTab', commands) ← match readBytesWith termTab ba with
    | .error reason => throw (IO.userError s!"{args.theory}: {reason}")
    | .ok res => pure res
  termTab := termTab'
  let seed := commands.filter fun c => !(c matches .require _)
  let theory ← match elaborateLayerTheory seed with
    | .error reason => throw (IO.userError s!"{args.theory}: {reason}")
    | .ok theory => pure theory
  -- optional ShapeEnv (`--sig-dk`)
  let mut sigEntries : List Entry := []
  for sigFile in args.sigDks do
    let sba ← IO.FS.readBinFile sigFile
    let (tt', scmds) ← match readBytesWith termTab sba with
      | .error reason => throw (IO.userError s!"{sigFile}: {reason}")
      | .ok res => pure res
    termTab := tt'
    for sc in scmds do
      match sc with
      | .decl name _ (some ty) _ =>
        match elaborateLayer [] ty with
        | .ok lty => sigEntries := sigEntries ++ [.constant name lty]
        | .error e => throw (IO.userError s!"{sigFile}:{name}: {e}")
      | .require _ => pure ()
      | _ => throw (IO.userError s!"{sigFile}: unexpected_sig_command")
  let shapeEnv? : Option ShapeEnv ←
    if args.sigDks.isEmpty then pure none
    else match ShapeEnv.build theory sigEntries with
      | .ok env => pure (some env)
      | .error e => throw (IO.userError s!"shape_env: {e}")
  -- optional external premises (`--premises`)
  let premMap ← match args.premises with
    | none => pure ({} : Std.HashMap Nat PremiseEntry)
    | some pFile =>
      match ← loadPremises pFile with
      | .ok m => pure m
      | .error e => throw (IO.userError e)
  let hasPremises := args.premises.isSome
  -- inputs -> rows (+ catalogue replacement), sharing termTab across files
  let mut rows : Array Row := #[]
  let mut byName : Std.HashMap String Nat := {}
  let mut skipped := 0
  let mut totalBytes := ba.size
  for input in args.inputs do
    match ← readRowsWith termTab input with
    | .error reason => throw (IO.userError reason)
    | .ok (tt', add, skip, bsz) =>
      termTab := tt'
      skipped := skipped + skip
      totalBytes := totalBytes + bsz
      match mergeRows rows byName add with
      | .error reason => throw (IO.userError s!"{input}: {reason}")
      | .ok (rows', byName') => rows := rows'; byName := byName'
  rows := realizeDefinitionalAxioms rows byName
  let tRead ← IO.monoNanosNow
  -- Selection + dynamic external premise-cut injection & acyclicity check
  let initQueue : Array Nat ← match args.roots with
    | none => pure (List.range rows.size).toArray
    | some rootsFile =>
      let roots := ((← IO.FS.lines rootsFile).toList.map rootName).filter (!·.isEmpty)
      let mut q : Array Nat := #[]
      for root in roots do
        match byName[root]? with
        | some i => q := q.push i
        | none => throw (IO.userError s!"dk_missing_root {root}")
      pure q
  let (rows1, selected, order, cutRankArr, maxCutRank, cyclicRefusals, directUsedEdges) ←
    match selectAndRank premMap hasPremises args.usedPremises.isSome rows byName initQueue with
    | .error reason => throw (IO.userError reason)
    | .ok res => pure res
  rows := rows1
  let tPart ← IO.monoNanosNow
  -- prefix
  let initTheory := typedefSeed ++ theory
  let mut st : St := {
    fastTheory := FastTheory.ofTheory initTheory,
    refTheory := if args.verifyInfer then initTheory else [],
    verifyInfer := args.verifyInfer
  }
  let mut prefixDecls : Array String := #[]
  match args.pfx with
  | none => pure ()
  | some prefixFile =>
    match ← OldPool.load prefixFile with
    | .error reason => throw (IO.userError s!"{prefixFile}: {reason}")
    | .ok old =>
      let (pool, namePaths, heights) ← seedPool old
      st := { st with pool, namePaths, heights }
      prefixDecls := old.lines
      let (pool', prfId) := st.pool.internName (inhabitedTarget "Prf")
      let (pool'', impId) := pool'.internName (target "imp")
      st := { st with pool := pool'', prfId, impId }
  if st.prfId == 0 then
    let (p1, prfId) := st.pool.internName (inhabitedTarget "Prf")
    let (p2, impId) := p1.internName (target "imp")
    st := { st with pool := p2, prfId, impId }
  let dkDefined : Std.HashSet String := (({} : Std.HashSet String).insert "TRANS").insert "SYM"
  let dkUses : Std.HashMap String SelectionUse := (({} : Std.HashMap String SelectionUse).insert "TRANS" .law).insert "SYM" .law
  st := { st with defined := dkDefined, uses := { uses := dkUses } }
  -- Pre-seed `lemShapeStmts` with external cut premises
  let mut shapeAliases : Std.HashMap String Layer.Term := {}
  let mut lemShapeStmts : Std.HashMap String Layer.Term := {}
  for i in order do
    if let some pe := rows[i]!.cut? then
      let sym := s!"lem{pe.id}"
      lemShapeStmts := lemShapeStmts.insert sym pe.term
      st := { st with uses := st.uses.register sym pe.sel }
  let tPrefix ← IO.monoNanosNow
  -- emission + integrated HolShape check (grouped by `cutRank` phase `0 .. maxCutRank`,
  -- preserving exact `topoOrder` within each phase; when `maxCutRank == 0` there is a single phase `0`).
  let h ← IO.FS.Handle.mk args.output .write
  let stream := IO.FS.Stream.ofHandle h
  stream.putStrLn emitMeta
  writeLinesLoop stream prefixDecls 0
  let mut ls : EmitLoopState := { st, shapeAliases, lemShapeStmts }
  for rk in [:maxCutRank + 1] do
    if rk > 0 then
      let mut cutsAtRk : Array PremiseEntry := #[]
      for i in order do
        if cutRankArr[i]! == rk then
          if let some pe := rows[i]!.cut? then
            cutsAtRk := cutsAtRk.push pe
      let cutsSorted := cutsAtRk.qsort (fun a b => a.id < b.id)
      if !cutsSorted.isEmpty then
        let st0 := ls.st
        ls := { ls with st := {} }
        match emitCutBundle st0 stream rk cutsSorted with
        | .error reason => throw (IO.userError s!"cut_bundle_{rk}: {reason}")
        | .ok ioAct =>
          let (st', nAdded) ← ioAct
          ls := { ls with st := st', cutHelperDecls := ls.cutHelperDecls + nAdded }
    ls ← emitRowsAtRank stream args shapeEnv? cyclicRefusals rows order cutRankArr rk 0 ls
  let ⟨st_final, _, _, refusals, shapeChecked, shapeRefused,
       emitted, cutHelperDecls, emittedDecls, formStmtMin, formDeclMin,
       admittedCounts, exportedStmtRows, verdictRows⟩ := ls
  st := st_final
  let shapeNanos : Nat := 0
  let tLower ← IO.monoNanosNow
  -- same-statement cones
  let mut checks := 0
  let mut checkSkips := 0
  let mut skipReasons : Std.HashMap String Nat := {}
  let mut coverCounts : Std.HashMap String Nat := {}
  let mut checkedLeaves : Std.HashSet String := {}
  let mut coneIdx := 0
  for coneFile in args.cones do
    coneIdx := coneIdx + 1
    match ← OldPool.load coneFile with
    | .error reason => throw (IO.userError s!"{coneFile}: {reason}")
    | .ok cone =>
      let stmts ← match coneStmts cone with
        | .error reason => throw (IO.userError s!"{coneFile}: {reason}")
        | .ok s => pure s
      let mut sp : Splice := { pool := st.pool }
      for (leaf, myTy, tags) in emittedDecls do
        let some (coneIe, lp, cpath) := stmts[leaf]? | continue
        if !(cpath.startsWith (partitionNamespace ++ ".")) then
          checkSkips := checkSkips + 1
          skipReasons := skipReasons.insert "cone_namespace"
            ((skipReasons.getD "cone_namespace" 0) + 1)
          continue
        match spliceExpr cone sp coneIe with
        | .error r =>
          checkSkips := checkSkips + 1
          let tag := ((r.split (· == ' ')).getD 0 r)
          skipReasons := skipReasons.insert tag ((skipReasons.getD tag 0) + 1)
        | .ok sp' =>
          sp := sp'
          let some coneTy := sp.exprs[coneIe]? | do
            checkSkips := checkSkips + 1
            skipReasons := skipReasons.insert "ndjson_splice_root"
              ((skipReasons.getD "ndjson_splice_root" 0) + 1)
            continue
          let mut p0 := sp.pool
          let mut lpNis : List Nat := []
          let mut lpBad := false
          for u in lp do
            match cone.namePath u with
            | .error r =>
              lpBad := true
              let tag := ((r.split (· == ' ')).getD 0 r)
              skipReasons := skipReasons.insert tag ((skipReasons.getD tag 0) + 1)
            | .ok upath =>
              let (p', ni) := p0.internName upath
              p0 := p'; lpNis := lpNis ++ [ni]
          if lpBad then checkSkips := checkSkips + 1 else
          let (p1, hNi) := p0.internName "h"
          let (p2, tyI) := p1.internExpr (.pi coneTy hNi myTy)
          let (p3, b0) := p2.internExpr (.bvar 0)
          let (p4, vI) := p3.internExpr (.lam coneTy hNi b0)
          let (p5, cNi) := p4.internName s!"{partitionNamespace}.chk{coneIdx}_{leaf}"
          sp := { sp with pool := p5 }
          st := { st with pool := sp.pool }
          st ← st.flush stream
          stream.putStrLn (emitDef vI tyI cNi "\"opaque\"" lpNis)
          checks := checks + 1
          if !checkedLeaves.contains leaf then
            checkedLeaves := checkedLeaves.insert leaf
            for tag in tags do
              coverCounts := coverCounts.insert tag ((coverCounts.getD tag 0) + 1)
  stream.flush
  let tDone ← IO.monoNanosNow
  match args.refusals with
  | none => pure ()
  | some refusalsFile =>
    IO.FS.writeFile refusalsFile
      (refusals.foldl (fun acc (n, r) => acc ++ s!"{n}\t{r}\n") "")
  match args.exportStmts with
  | none => pure ()
  | some stmtsFile =>
    let sorted := exportedStmtRows.qsort (fun a b => a.1 < b.1)
    let stmtsH ← IO.FS.Handle.mk stmtsFile .write
    let stmtsS := IO.FS.Stream.ofHandle stmtsH
    stmtsS.putStrLn "record_id\tstatement_q\tselection\tcanon_dag"
    writeStmtRowsLoop stmtsS sorted 0
    stmtsS.flush
  match args.verdicts with
  | none => pure ()
  | some vFile =>
    let sorted := verdictRows.qsort (fun a b => a.1 < b.1)
    let vH ← IO.FS.Handle.mk vFile .write
    let vS := IO.FS.Stream.ofHandle vH
    vS.putStrLn "record_id\tpart\tstatement_q\tselection\tshape\tlower\tdecl_name\tcut_rank"
    writeVerdictRowsLoop vS args.partId sorted 0
    vS.flush
  match args.usedPremises with
  | none => pure ()
  | some uFile =>
    let dedup := Id.run do
      let mut seenEdge : Std.HashSet (Nat × Nat) := {}
      let mut out : Array (Nat × PremiseEntry) := #[]
      for (cid, pe) in directUsedEdges do
        if !seenEdge.contains (cid, pe.id) then
          seenEdge := seenEdge.insert (cid, pe.id)
          out := out.push (cid, pe)
      return out.qsort (fun a b => if a.1 != b.1 then a.1 < b.1 else a.2.id < b.2.id)
    let uH ← IO.FS.Handle.mk uFile .write
    let uS := IO.FS.Stream.ofHandle uH
    uS.putStrLn "part\tcaller_id\tpremise_id\tpremise_q\tpremise_selection"
    writeUsedEdgesLoop uS args.partId dedup 0
    uS.flush
  match args.coverage with
  | none => pure ()
  | some coverageFile =>
    let mut text : String := "form\tchecked\tadmitted\tsmallest_record\n"
    for row in coverageRows do
      let cnt := coverCounts.getD row 0
      let adm := admittedCounts.getD row 0
      let first := (formStmtMin[row]?.orElse (fun _ => formDeclMin[row]?)).map (·.2) |>.getD ""
      text := text ++ s!"{row}\t{cnt}\t{adm}\t{first}\n"
    IO.FS.writeFile coverageFile text
  let readMs := (tRead - t0) / 1000000
  let partMs := (tPart - tRead) / 1000000
  let pfxMs := (tPrefix - tPart) / 1000000
  let shapeMs := shapeNanos / 1000000
  let lowerTotalUs := (tLower - tPrefix) / 1000
  let lowerOnlyUs := (tLower - tPrefix - shapeNanos) / 1000
  let lowerMs := lowerTotalUs / 1000
  let coneMs := (tDone - tLower) / 1000000
  let totalMs := (tDone - t0) / 1000000
  let usPerRec := if emitted == 0 then 0 else lowerOnlyUs / emitted
  let usShape := if shapeChecked + shapeRefused == 0 then 0 else (shapeNanos / 1000) / (shapeChecked + shapeRefused)
  IO.println ("BATCH rows=" ++ toString rows.size ++ " selected=" ++
    toString selected.size ++ " emitted=" ++ toString emitted ++
    " cutDecls=" ++ toString cutHelperDecls ++
    " maxCutRank=" ++ toString maxCutRank ++
    " shape_checked=" ++ toString shapeChecked ++
    " shape_refused=" ++ toString shapeRefused ++
    " refused=" ++ toString refusals.size ++ " skipped=" ++ toString skipped ++
    " checks=" ++ toString checks ++ " checkSkips=" ++ toString checkSkips ++
    " skipReasons=" ++ toString skipReasons.toList)
  IO.println ("STAGES bytes=" ++ toString totalBytes ++
    " dkTerms=" ++ toString termTab.terms.size ++
    " read_ms=" ++ toString readMs ++ " part_ms=" ++ toString partMs ++
    " prefix_ms=" ++ toString pfxMs ++ " shape_ms=" ++ toString shapeMs ++
    " lower_plus_shape_ms=" ++ toString lowerMs ++
    " cone_ms=" ++ toString coneMs ++ " total_ms=" ++ toString totalMs ++
    " us_shape=" ++ toString usShape ++
    " us_lower=" ++ toString usPerRec ++
    " pool_exprs=" ++ toString (st.pool.exprBase + st.pool.exprs.size) ++
    " max_level=" ++ toString st.pool.maxNodeLevel)
  return (0 : UInt32)

def main (argv : List String) : IO UInt32 := do
  match parseMode argv with
  | .error reason => IO.eprintln reason; return (1 : UInt32)
  | .ok (.batch args) =>
    try run args
    catch e => IO.eprintln s!"{e}"; return (1 : UInt32)
  | .ok (.join out specs) =>
    try runJoin out specs
    catch e => IO.eprintln s!"{e}"; return (1 : UInt32)

end Rsx.FromDedukti.Batch

def main := Rsx.FromDedukti.Batch.main
