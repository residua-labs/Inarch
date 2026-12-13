import HolShape
import ByteReader
import HolTables
import Sha256
import Std.Data.HashMap
import Std.Data.HashSet

-- provenance: semantics/Rsx/FromDedukti/{HolShape,HolSample}.lean@HEAD via import
-- (calls HolRewrites.checkHolShape on every proof record after exposing local
--  hol2dk typeN_*/termN_* abbreviations and binding referenced lem<p> premises
--  into the local Context; also provides bijective canonical DAG serialization
--  of unfolded Layer.Term statements for part-independent statement_q cuts).

set_option autoImplicit false

namespace Rsx.FromDedukti.Batch

open Rsx.FromDedukti (Term Command elaborateLayer elaborateLayerTheory)
open Rsx.FromDedukti.Layer (Context Entry Theory)
open Rsx.FromDedukti.HolRewrites

instance : Hashable Layer.SortName where
  hash
    | .type => 11
    | .kind => 17

private def hashLayerTerm : Layer.Term → UInt64
  | .sort s => mixHash 1 (hash s)
  | .bvar i => mixHash 2 (hash i)
  | .const n => mixHash 3 (hash n)
  | .app f a => mixHash 4 (mixHash (hashLayerTerm f) (hashLayerTerm a))
  | .lam d b => mixHash 5 (mixHash (hashLayerTerm d) (hashLayerTerm b))
  | .pi d b => mixHash 6 (mixHash (hashLayerTerm d) (hashLayerTerm b))

instance : Inhabited Layer.Term := ⟨.sort .type⟩
instance : Hashable Layer.Term := ⟨hashLayerTerm⟩

/-- Expose hol2dk's transparent part-local abbreviations (`typeN_*`, `termN_*`)
    identically to `HolSample.exposeAbbreviations`. -/
def exposeAbbrevs (aliases : @& Std.HashMap String Layer.Term) :
    Layer.Term → Layer.Term × Bool
  | .const name =>
    match aliases[name]? with
    | some term => (term, true)
    | none => (.const name, false)
  | .app fn arg =>
    let (fn, exposed) := exposeAbbrevs aliases fn
    let arg := (exposeAbbrevs aliases arg).1
    match exposed, fn with
    | true, .lam _ body => (body.instantiate arg, true)
    | _, _ => (.app fn arg, exposed)
  | .lam domain body =>
    (.lam (exposeAbbrevs aliases domain).1 (exposeAbbrevs aliases body).1, false)
  | .pi domain body =>
    (.pi (exposeAbbrevs aliases domain).1 (exposeAbbrevs aliases body).1, false)
  | term => (term, false)

/-- Bind references to `lem<p>` premises into open context variables,
    identically to `HolSample.bindPremises`. -/
def bindPremiseVars (positions : @& Std.HashMap String Nat) (size depth : Nat) :
    Layer.Term → Layer.Term
  | .const name =>
    match positions[name]? with
    | some index => .bvar (depth + (size - 1 - index))
    | none => .const name
  | .app fn arg =>
    .app (bindPremiseVars positions size depth fn) (bindPremiseVars positions size depth arg)
  | .lam domain body =>
    .lam (bindPremiseVars positions size depth domain) (bindPremiseVars positions size (depth + 1) body)
  | .pi domain body =>
    .pi (bindPremiseVars positions size depth domain) (bindPremiseVars positions size (depth + 1) body)
  | term => term

/-- Collect all `lem<id>` premise IDs referenced in a `Layer.Term`. -/
def collectLemIds (t : Layer.Term) (acc : Std.HashSet Nat := {}) : Std.HashSet Nat :=
  match t with
  | .sort _ | .bvar _ => acc
  | .const name =>
    match proofRecordId name with
    | some id => acc.insert id
    | none => acc
  | .app f a | .lam f a | .pi f a =>
    collectLemIds a (collectLemIds f acc)

/-- Collect all constant names referenced in a `Layer.Term`. -/
def collectLayerConsts (t : Layer.Term) (acc : Std.HashSet String := {}) : Std.HashSet String :=
  match t with
  | .sort _ | .bvar _ => acc
  | .const name => acc.insert name
  | .app f a | .lam f a | .pi f a =>
    collectLayerConsts a (collectLayerConsts f acc)

/-! ## Canonical Bijective DAG Serialization of `Layer.Term`

Serializes any `Layer.Term` in left-to-right post-order with per-term DAG
deduplication (`O(distinct subterms)` bytes, zero tree blowup, zero escaping
ambiguity via length-prefixed `C<len>:<bytes>`). -/

partial def encodeLayerDag (root : Layer.Term) : String := Id.run do
  let mut ids : Std.HashMap Layer.Term Nat := {}
  let mut tokens : Array String := #[]
  let mut stack : Array (Layer.Term × Bool) := #[(root, false)]
  while stack.size > 0 do
    let (cur, expanded) := stack[stack.size - 1]!
    stack := stack.pop
    if ids.contains cur then continue
    if !expanded then
      match cur with
      | .sort _ | .bvar _ | .const _ =>
        let idx := tokens.size
        let tok := match cur with
          | .sort .type => "T"
          | .sort .kind => "K"
          | .bvar i => "B" ++ toString i
          | .const s => "C" ++ toString s.utf8ByteSize ++ ":" ++ s
          | _ => ""
        ids := ids.insert cur idx
        tokens := tokens.push tok
      | .app f a | .lam f a | .pi f a =>
        stack := stack.push (cur, true)
        stack := stack.push (a, false)
        stack := stack.push (f, false)
    else
      let idx := tokens.size
      let tok := match cur with
        | .app f a => "@" ++ toString (ids.getD f 0) ++ "," ++ toString (ids.getD a 0)
        | .lam d b => "L" ++ toString (ids.getD d 0) ++ "," ++ toString (ids.getD b 0)
        | .pi d b => "P" ++ toString (ids.getD d 0) ++ "," ++ toString (ids.getD b 0)
        | _ => ""
      ids := ids.insert cur idx
      tokens := tokens.push tok
  return String.intercalate " " tokens.toList

private def parseNatSlice (ba : ByteArray) (lo hi : Nat) : Option Nat := Id.run do
  if lo >= hi then return none
  let mut acc : Nat := 0
  for p in [lo:hi] do
    let b := ba[p]!
    if b < 48 || b > 57 then return none
    acc := acc * 10 + (b.toNat - 48)
  return some acc

/-- Inverse of `encodeLayerDag`: reconstructs the exact `Layer.Term` DAG in O(tokens). -/
def decodeLayerDag (s : String) : Except String Layer.Term := do
  let ba := s.toUTF8
  let n := ba.size
  let mut nodes : Array Layer.Term := #[]
  let mut pos := 0
  while pos < n do
    if ba[pos]! == 32 then
      pos := pos + 1
    else
      let tag := ba[pos]!
      if tag == 84 then -- 'T'
        nodes := nodes.push (.sort .type)
        pos := pos + 1
      else if tag == 75 then -- 'K'
        nodes := nodes.push (.sort .kind)
        pos := pos + 1
      else if tag == 66 then -- 'B'
        let mut p := pos + 1
        while p < n && ba[p]! != 32 do p := p + 1
        let some idx := parseNatSlice ba (pos + 1) p | throw "dag_bad_bvar"
        nodes := nodes.push (.bvar idx)
        pos := p
      else if tag == 67 then -- 'C'<len>:<utf8>
        let mut colon := pos + 1
        while colon < n && ba[colon]! != 58 do colon := colon + 1
        if colon >= n then throw "dag_bad_const_colon"
        let some byteLen := parseNatSlice ba (pos + 1) colon | throw "dag_bad_const_len"
        let start := colon + 1
        let stop := start + byteLen
        if stop > n then throw "dag_bad_const_eof"
        let sym := String.fromUTF8! (ba.extract start stop)
        nodes := nodes.push (.const sym)
        pos := stop
      else if tag == 64 || tag == 76 || tag == 80 then -- '@', 'L', 'P'
        let mut comma := pos + 1
        while comma < n && ba[comma]! != 44 do comma := comma + 1
        if comma >= n then throw "dag_bad_pair_comma"
        let mut p := comma + 1
        while p < n && ba[p]! != 32 do p := p + 1
        let some i := parseNatSlice ba (pos + 1) comma | throw "dag_bad_left"
        let some j := parseNatSlice ba (comma + 1) p | throw "dag_bad_right"
        if i >= nodes.size || j >= nodes.size then throw "dag_oob_ref"
        let l := nodes[i]!
        let r := nodes[j]!
        let nd := if tag == 64 then Layer.Term.app l r
                  else if tag == 76 then Layer.Term.lam l r
                  else Layer.Term.pi l r
        nodes := nodes.push nd
        pos := p
      else
        throw s!"dag_bad_tag {Char.ofNat tag.toNat}"
  if nodes.isEmpty then throw "dag_empty"
  return nodes[nodes.size - 1]!

/-- Canonical statement_q: SHA-256 over `(selection.label, canonical Layer.Term DAG)`. -/
def computeStatementQ (sel : SelectionUse) (canonStmt : Layer.Term) : String × String :=
  let dag := encodeLayerDag canonStmt
  (sha256Str (sel.label ++ "\t" ++ dag), dag)

/-! ## `HolRewrites.checkHolShape` Environment and Per-Record Driver -/

structure ShapeEnv where
  theory : Theory
  rules : PLift (Exact theory)
  heads : PLift (PrfHeads theory)

def checkPrfHeads (theory : Theory) : Option (PLift (PrfHeads theory)) :=
  if hPrf : theory.lookup "Prf" = some (.pi boolType (.sort .type)) then
    if hBool : theory.lookup "bool" = some (codeType 0) then
      some ⟨⟨hPrf, hBool⟩⟩
    else none
  else none

/-- Build `ShapeEnv` with `theory_hol.dk` entries at the front of `theory`
    (so hot lookups `El`, `Prf`, `Set`, `bool`, `fun`, `eq`, `imp` hit in O(1))
    followed by signature declarations (`dedukti_hol_full_{types,terms,axioms}.dk`). -/
def ShapeEnv.build (baseTheory : Theory) (sigDecls : List Entry) : Except String ShapeEnv := do
  -- `elaborateLayerTheory` reverses command order; put `baseTheory.reverse` first.
  let mut seen : Std.HashSet String := {}
  let mut front : List Entry := []
  for e in baseTheory.reverse do
    match e with
    | .constant nm ty =>
      if !seen.contains nm then
        seen := seen.insert nm
        front := front ++ [.constant nm ty]
    | .rewrite r =>
      front := front ++ [.rewrite r]
  let mut tail : List Entry := []
  for e in sigDecls do
    match e with
    | .constant nm ty =>
      if !seen.contains nm then
        seen := seen.insert nm
        tail := tail ++ [.constant nm ty]
    | .rewrite _ => throw "shape_sig_unexpected_rewrite"
  let full : Theory := front ++ tail
  if hExact : HolRewrites.check full = true then
    match checkPrfHeads full with
    | some heads => return { theory := full, rules := ⟨exact_of_check hExact⟩, heads }
    | none => throw "shape_missing_prf_heads"
  else
    throw "shape_invalid_rewrite_table"

def formatShapeRefusal (r : ShapeRefusal) : String :=
  let siteStr := match r.site with
    | .context idx => s!"context:{idx}"
    | .term => "term"
    | .type => "type"
  let edgeStr (e : ShapeEdge) : String := match e with
    | .fn => "fn" | .arg => "arg" | .domain => "domain" | .body => "body"
  let pathStr := String.intercalate "." (r.path.map edgeStr)
  s!"{r.reason}:{siteStr}:{pathStr}"

/-- Run `HolRewrites.checkHolShape` on a declaration `(t0, A0)` whose local
    `typeN_*`/`termN_*` abbreviations are already unfolded, binding any
    referenced `lem<p>` premises from `lemStmts` into `Γ`.
    Returns `.error (true, reason)` on a genuine `ShapeRefusal` (`not_hol_shaped`),
    or `.error (false, reason)` if an external premise statement was missing. -/
def checkRecordHolShape (env : @& ShapeEnv) (lemStmts : @& Std.HashMap String Layer.Term)
    (t0 A0 : Layer.Term) : Except (Bool × String) Unit := do
  let ids := (collectLemIds A0 (collectLemIds t0 {})).toList.mergeSort (· ≤ ·)
  let mut positions : Std.HashMap String Nat := {}
  let mut ctx : Context := []
  for id in ids do
    let nm := s!"lem{id}"
    let some pTy := lemStmts[nm]? | throw (false, s!"shape_missing_premise:{nm}")
    positions := positions.insert nm ctx.length
    ctx := pTy :: ctx
  let sz := ctx.length
  let A := bindPremiseVars positions sz 0 A0
  let t := bindPremiseVars positions sz 0 t0
  match checkHolShape env.theory env.rules.down env.heads.down ctx t A with
  | .ok _ => return ()
  | .error ref => throw (true, formatShapeRefusal ref)

end Rsx.FromDedukti.Batch
