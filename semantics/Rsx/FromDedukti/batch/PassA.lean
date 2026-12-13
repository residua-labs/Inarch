import ByteReader
import HolTables
import Sha256
import ShapeCheck

-- provenance: semantics/Rsx/FromDedukti/batch/{BatchMain,HolTables,ShapeCheck}.lean@HEAD
-- Two-stage statement-cut premise materializer (`DEDUKTI-BATCH-1` Item 6):
--   1. `dkpass_a extract`: per-part independent pass reading `.dk` inputs once,
--      computing reachable intra-part SelectionUse + exact external `lem<id>`
--      reachability bitsets (`Array UInt64`) + local abbreviation unfolding
--      (`exposeAbbrevs`) + canonical `Layer.Term` statement DAGs (`encodeLayerDag`)
--      for cross-part export candidates, without lowering proof bodies.
--   2. `dkpass_a resolve`: lightweight topological pass over parts `1 .. P`
--      resolving global `SelectionUse` and `statement_q = sha256(sel ++ "\t" ++ dag)`
--      and writing per-part referenced `--premises` TSVs (`O(referenced)` rows).

set_option autoImplicit false

namespace Rsx.FromDedukti.Batch.PassA

open Rsx.FromDedukti (Term Command elaborateLayer)
open Rsx.FromDedukti.Batch

instance : Inhabited SelectionUse := ⟨.none⟩

structure PRow where
  name : String
  isTheorem : Bool
  ty : Option Term
  body : Option Term
  fromCatalogue : Bool := false
  deriving Inhabited

def pRowDeps (r : PRow) : Std.HashSet String :=
  (r.ty.toList ++ r.body.toList).foldl (termDependencies []) {}

def readPRowsWith (tt : TermTable) (path : System.FilePath) :
    IO (Except String (TermTable × Array PRow × Nat)) := do
  let ba ← IO.FS.readBinFile path
  let isCat := path.toString.endsWith "catalogue.dk"
  match readBytesWith tt ba with
  | .error reason => return .error s!"{path}: {reason}"
  | .ok (tt', commands) =>
    let mut rows : Array PRow := #[]
    for command in commands do
      match command with
      | .decl name isTheorem ty body =>
        rows := rows.push { name, isTheorem, ty, body, fromCatalogue := isCat }
      | _ => pure ()
    return .ok (tt', rows, ba.size)

def mergePRows (acc : Array PRow) (byName : Std.HashMap String Nat) (add : Array PRow) :
    Except String (Array PRow × Std.HashMap String Nat) := do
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

def realizeDefAxioms (rows : Array PRow) (byName : Std.HashMap String Nat) : Array PRow := Id.run do
  let rec peelSetPis (acc : List String) : Term → List String × Term
    | .pi (some v) (.name "Set") body => peelSetPis (v :: acc) body
    | rest => (acc.reverse, rest)
  let matchConstSpine (vars : List String) (t : Term) : Option String :=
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

/-- The 19 HOL Light `new_basic_type_definition` witness IDs referenced in `catalogue.dk`. -/
def catalogueWitnessIds : List Nat :=
  [15720, 44531, 71366, 1108598, 1116656, 1119082, 1120645, 1289540,
   1312006, 1366982, 1386731, 2316973, 7541697, 7553055, 7569539,
   7611224, 7857821, 7863331, 7866650]

/-! ### Binary min-heap Kahn topological order -/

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

def localTopoOrder (numRows : Nat) (deps : Array (List Nat)) (selected : Std.HashSet Nat) :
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
  if order.size != selected.size then throw "pass_a_local_cycle"
  return order

/-! ### Local closure + external premise collection -/

private partial def closureDepsStep (lo : Nat) (byName : @& Std.HashMap String Nat)
    (selected : @& Std.HashSet Nat) (syms : List String)
    (stack : Array Nat) (extSet : Std.HashSet Nat) : Except String (Array Nat × Std.HashSet Nat) :=
  match syms with
  | [] => .ok (stack, extSet)
  | sym :: rest =>
    match byName[sym]? with
    | some d =>
      let stack := if !selected.contains d then stack.push d else stack
      closureDepsStep lo byName selected rest stack extSet
    | none =>
      match proofRecordId sym with
      | none => closureDepsStep lo byName selected rest stack extSet
      | some pid =>
        if pid >= lo then
          .error s!"pass_a_missing_non_prior_lem {sym} (lo={lo})"
        else
          closureDepsStep lo byName selected rest stack (extSet.insert pid)

private partial def closureLoop (lo : Nat) (rows : @& Array PRow)
    (byName : @& Std.HashMap String Nat) (rowRefs : @& Array (List String))
    (selected : Std.HashSet Nat) (stack : Array Nat) (extSet : Std.HashSet Nat) :
    Except String (Std.HashSet Nat × Std.HashSet Nat) :=
  if stack.size == 0 then
    .ok (selected, extSet)
  else
    let i := stack[stack.size - 1]!
    let stack := stack.pop
    if selected.contains i then
      closureLoop lo rows byName rowRefs selected stack extSet
    else
      let selected := selected.insert i
      match closureDepsStep lo byName selected rowRefs[i]! stack extSet with
      | .error e => .error e
      | .ok (stack', extSet') =>
        closureLoop lo rows byName rowRefs selected stack' extSet'

/-! ### Bitset helpers (`Array UInt64`) for exact intra-part external reachability -/

private def setBit (words : Array UInt64) (bit : Nat) : Array UInt64 :=
  let wIdx := bit / 64
  let bOff := (bit % 64).toUInt64
  let cur := words[wIdx]!
  words.set! wIdx (cur ||| ((1 : UInt64) <<< bOff))

private partial def orWordsLoop (dst : Array UInt64) (src : @& Array UInt64) (idx : Nat) : Array UInt64 :=
  if idx >= src.size then dst
  else
    let dst := dst.set! idx (dst[idx]! ||| src[idx]!)
    orWordsLoop dst src (idx + 1)

private def orWords (nWords : Nat) (dst : Array UInt64) (src : @& Array UInt64) : Array UInt64 :=
  if src.isEmpty then dst
  else
    let dst := if dst.isEmpty then mkArray nWords 0 else dst
    orWordsLoop dst src 0

private def extractSetExtIds (words : @& Array UInt64) (extArr : @& Array Nat) : Array Nat := Id.run do
  if words.isEmpty then return #[]
  let mut out : Array Nat := #[]
  for wIdx in [:words.size] do
    let w := words[wIdx]!
    if w != 0 then
      let base := wIdx * 64
      for b in [:64] do
        if base + b < extArr.size then
          if (w &&& ((1 : UInt64) <<< b.toUInt64)) != 0 then
            out := out.push extArr[base + b]!
  return out

private def selToU8 : SelectionUse → UInt8
  | .none => 0
  | .operator => 1
  | .law => 2

private def u8ToSel (x : UInt8) : SelectionUse :=
  if x >= 2 then .law else if x == 1 then .operator else .none

/-! ### File IO helpers (tail-recursive) -/

private partial def readNatLinesLoop (h : @& IO.FS.Handle) (acc : Array Nat) : IO (Array Nat) := do
  let line ← h.getLine
  if line.isEmpty then return acc
  else
    let t := line.trim
    if t.isEmpty then readNatLinesLoop h acc
    else
      let clean := if t.startsWith "lem" then t.drop 3 else t
      match clean.toNat? with
      | some n => readNatLinesLoop h (acc.push n)
      | none => throw (IO.userError s!"pass_a_bad_id_line: {t}")

def readNatLines (p : System.FilePath) : IO (Array Nat) := do
  let h ← IO.FS.Handle.mk p .read
  readNatLinesLoop h #[]

private partial def writeNatLinesLoop (s : IO.FS.Stream) (arr : @& Array Nat) (idx : Nat) : IO Unit := do
  if idx >= arr.size then return ()
  else
    s.putStrLn (toString arr[idx]!)
    writeNatLinesLoop s arr (idx + 1)

private partial def writeDagRowsLoop (s : IO.FS.Stream)
    (arr : @& Array (Nat × String × String × String)) (idx : Nat) : IO Unit := do
  if idx >= arr.size then return ()
  else
    let (pid, selLbl, extCsv, dag) := arr[idx]!
    s.putStrLn s!"{pid}\t{selLbl}\t{extCsv}\t{dag}"
    writeDagRowsLoop s arr (idx + 1)

/-! ### `extract` command -/

structure ExtractState where
  defined : Std.HashSet String := {}
  localSel : Array UInt8
  extBits : Array (Array UInt64)
  shapeAliases : Std.HashMap String Layer.Term := {}
  outRows : Array (Nat × String × String × String) := #[]

private partial def walkOrderLoop (rows : @& Array PRow) (rowRefs : @& Array (List String))
    (byName : @& Std.HashMap String Nat) (extIdx : @& Std.HashMap Nat Nat)
    (extArr : @& Array Nat) (exportSet : @& Std.HashSet Nat)
    (order : @& Array Nat) (nWords idx : Nat) (es : ExtractState) :
    Except String ExtractState :=
  if idx >= order.size then
    .ok es
  else
    let i := order[idx]!
    let row := rows[i]!
    let ⟨defined, localSel, extBits, shapeAliases, outRows⟩ := es
    if defined.contains row.name then
      walkOrderLoop rows rowRefs byName extIdx extArr exportSet order nWords (idx + 1)
        ⟨defined, localSel, extBits, shapeAliases, outRows⟩
    else
      let direct : UInt8 :=
        if row.name == "axiom_1" && row.body.isNone then 2 else 0
      let (selU8, bitsI) := Id.run do
        let mut s : UInt8 := direct
        let mut b : Array UInt64 := #[]
        for sym in rowRefs[i]! do
          if sym == "TRANS" || sym == "SYM" then
            s := 2
          else if defined.contains sym then
            if let some dIdx := byName[sym]? then
              let ds := localSel[dIdx]!
              if ds > s then s := ds
              if s < 2 then
                b := orWords nWords b extBits[dIdx]!
          else
            match byName[sym]? with
            | some _ =>
              let ps := selToU8 (primitiveSelectionUse sym)
              if ps > s then s := ps
            | none =>
              match proofRecordId sym with
              | some pid =>
                if s < 2 then
                  if let some bit := extIdx[pid]? then
                    let b0 := if b.isEmpty then mkArray nWords 0 else b
                    b := setBit b0 bit
              | none =>
                let ps := selToU8 (primitiveSelectionUse sym)
                if ps > s then s := ps
        if s >= 2 then b := #[]
        return (s, b)
      let localSel := localSel.set! i selU8
      let extBits := extBits.set! i bitsI
      let defined := defined.insert row.name
      let shapeAliasesRes : Except String (Std.HashMap String Layer.Term) :=
        if (abbrevKind row.name).isSome then
          match row.body with
          | some bodyTerm =>
            match elaborateLayer [] bodyTerm with
            | .ok lv => .ok (shapeAliases.insert row.name (exposeAbbrevs shapeAliases lv).1)
            | .error e => .error s!"{row.name}: {e}"
          | none => .ok shapeAliases
        else .ok shapeAliases
      match shapeAliasesRes with
      | .error e => .error e
      | .ok shapeAliases =>
        let outRowsRes : Except String (Array (Nat × String × String × String)) :=
          match proofRecordId row.name with
          | some pid =>
            if exportSet.contains pid then
              match row.ty with
              | none => .error s!"{row.name}: missing_thm_type"
              | some tyTerm =>
                match elaborateLayer [] tyTerm with
                | .error e => .error s!"{row.name}: {e}"
                | .ok lt =>
                  let A0 := (exposeAbbrevs shapeAliases lt).1
                  let dag := encodeLayerDag A0
                  let selLbl := (u8ToSel selU8).label
                  let extCsv :=
                    if selU8 >= 2 then ""
                    else
                      let ids := extractSetExtIds bitsI extArr
                      String.intercalate "," (ids.toList.map toString)
                  .ok (outRows.push (pid, selLbl, extCsv, dag))
            else .ok outRows
          | none => .ok outRows
        match outRowsRes with
        | .error e => .error e
        | .ok outRows =>
          walkOrderLoop rows rowRefs byName extIdx extArr exportSet order nWords (idx + 1)
            ⟨defined, localSel, extBits, shapeAliases, outRows⟩

def runExtract (partId lo hi : Nat) (rootsFile exportIdsFile outDagsTsv outNeededTxt theoryFile : System.FilePath)
    (inputs : Array System.FilePath) : IO UInt32 := do
  let t0 ← IO.monoNanosNow
  let tba ← IO.FS.readBinFile theoryFile
  let mut termTab : TermTable := {}
  let (tt0, _) ← match readBytesWith termTab tba with
    | .error e => throw (IO.userError s!"{theoryFile}: {e}")
    | .ok r => pure r
  termTab := tt0
  let mut rows : Array PRow := #[]
  let mut byName : Std.HashMap String Nat := {}
  let mut totalBytes := tba.size
  for inp in inputs do
    match ← readPRowsWith termTab inp with
    | .error e => throw (IO.userError e)
    | .ok (tt', add, bsz) =>
      termTab := tt'
      totalBytes := totalBytes + bsz
      match mergePRows rows byName add with
      | .error e => throw (IO.userError s!"{inp}: {e}")
      | .ok (r', b') => rows := r'; byName := b'
  rows := realizeDefAxioms rows byName
  let rootIds ← readNatLines rootsFile
  let exportIds ← readNatLines exportIdsFile
  let mut exportSet : Std.HashSet Nat := {}
  for eid in exportIds do exportSet := exportSet.insert eid
  let mut initQueue : Array Nat := #[]
  for rid in rootIds do
    let nm := s!"lem{rid}"
    match byName[nm]? with
    | some idx => initQueue := initQueue.push idx
    | none => throw (IO.userError s!"pass_a_missing_root {nm}")
  let rowRefs : Array (List String) := rows.map fun r => (pRowDeps r).toList
  let (selected, extSet0) ← match closureLoop lo rows byName rowRefs {} initQueue {} with
    | .error e => throw (IO.userError e)
    | .ok r => pure r
  let mut extSet := extSet0
  for w in catalogueWitnessIds do
    if w < lo then extSet := extSet.insert w
  let extArr := (extSet.fold (fun acc k => acc.push k) #[]).qsort (· < ·)
  let mut extIdx : Std.HashMap Nat Nat := {}
  for k in [:extArr.size] do
    extIdx := extIdx.insert extArr[k]! k
  let nWords := (extArr.size + 63) / 64
  let localDeps : Array (List Nat) := rowRefs.map fun syms =>
    syms.filterMap fun s => byName[s]?
  let order ← match localTopoOrder rows.size localDeps selected with
    | .error e => throw (IO.userError e)
    | .ok o => pure o
  let initDefined : Std.HashSet String := (({} : Std.HashSet String).insert "TRANS").insert "SYM"
  let initState : ExtractState := {
    defined := initDefined,
    localSel := mkArray rows.size 0,
    extBits := mkArray rows.size #[]
  }
  let finalState ← match walkOrderLoop rows rowRefs byName extIdx extArr exportSet order nWords 0 initState with
    | .error e => throw (IO.userError e)
    | .ok s => pure s
  let sortedDags := finalState.outRows.qsort (fun a b => a.1 < b.1)
  let dH ← IO.FS.Handle.mk outDagsTsv .write
  let dS := IO.FS.Stream.ofHandle dH
  writeDagRowsLoop dS sortedDags 0
  dS.flush
  let nH ← IO.FS.Handle.mk outNeededTxt .write
  let nS := IO.FS.Stream.ofHandle nH
  writeNatLinesLoop nS extArr 0
  nS.flush
  let t1 ← IO.monoNanosNow
  IO.println s!"PASS_A_EXTRACT part={partId} lo={lo} hi={hi} bytes={totalBytes} selected={selected.size} ext_needed={extArr.size} exported={sortedDags.size} ms={(t1 - t0) / 1000000}"
  return 0

/-! ### `resolve` command -/

structure ResolvedStmt where
  q : String
  sel : SelectionUse
  dag : String
  deriving Inhabited

private partial def writePremiseRowsLoop (s : IO.FS.Stream) (extIds : @& Array Nat)
    (globalMap : @& Std.HashMap Nat ResolvedStmt) (partId idx : Nat) : IO Unit := do
  if idx >= extIds.size then return ()
  else
    let pid := extIds[idx]!
    match globalMap[pid]? with
    | none => throw (IO.userError s!"pass_a_resolve_missing_premise part={partId} premise={pid}")
    | some rs =>
      s.putStrLn s!"{pid}\t{rs.q}\t{rs.sel.label}\t{rs.dag}"
      writePremiseRowsLoop s extIds globalMap partId (idx + 1)

private partial def resolvePartDagsLoop (h : @& IO.FS.Handle) (partId lineNo : Nat)
    (globalMap : Std.HashMap Nat ResolvedStmt) (resolvedOut? : Option IO.FS.Stream) :
    IO (Std.HashMap Nat ResolvedStmt × Nat) := do
  let line ← h.getLine
  if line.isEmpty then return (globalMap, lineNo)
  else
    let lineNo := lineNo + 1
    let t := line.trimRight
    if t.isEmpty then resolvePartDagsLoop h partId lineNo globalMap resolvedOut?
    else
      let cols := t.splitOn "\t"
      let [pidStr, localSelStr, extCsv, dag] := cols
        | throw (IO.userError s!"part={partId}:{lineNo}: bad_dag_columns")
      let some pid := pidStr.toNat?
        | throw (IO.userError s!"part={partId}:{lineNo}: bad_pid {pidStr}")
      let some baseSel := SelectionUse.ofLabel localSelStr
        | throw (IO.userError s!"part={partId}:{lineNo}: bad_sel {localSelStr}")
      let mut sel := baseSel
      if sel != .law && !extCsv.isEmpty then
        for tok in extCsv.splitOn "," do
          if !tok.isEmpty then
            let some eid := tok.toNat?
              | throw (IO.userError s!"part={partId}:{lineNo}: bad_ext_id {tok}")
            let some extRs := globalMap[eid]?
              | throw (IO.userError s!"part={partId}:{lineNo}: missing_ext_sel premise={eid} for={pid}")
            sel := sel.merge extRs.sel
      let q := sha256Str (sel.label ++ "\t" ++ dag)
      if let some outS := resolvedOut? then
        outS.putStrLn s!"{pid}\t{q}\t{sel.label}\t{dag}"
      let globalMap := globalMap.insert pid { q, sel, dag }
      resolvePartDagsLoop h partId lineNo globalMap resolvedOut?

def runResolve (manifestPath : System.FilePath) : IO UInt32 := do
  let t0 ← IO.monoNanosNow
  let lines ← IO.FS.lines manifestPath
  let mut globalMap : Std.HashMap Nat ResolvedStmt := {}
  let mut partsDone := 0
  let mut totalExported := 0
  let mut totalPremisesWritten := 0
  for rawLine in lines do
    let line := rawLine.trimRight
    if !line.isEmpty && !line.startsWith "#" then
      let cols := line.splitOn "\t"
      let (pStr, dagsPath, neededPath, outPremPath, outResolvedStmts?) ← match cols with
        | [a, b, c, d] => pure (a, System.FilePath.mk b, System.FilePath.mk c, System.FilePath.mk d, none)
        | [a, b, c, d, e] =>
          let opt := if e.isEmpty || e == "-" then none else some (System.FilePath.mk e)
          pure (a, System.FilePath.mk b, System.FilePath.mk c, System.FilePath.mk d, opt)
        | _ => throw (IO.userError s!"bad_manifest_line: {line}")
      let some partId := pStr.toNat?
        | throw (IO.userError s!"bad_part_id: {pStr}")
      let neededIds ← readNatLines neededPath
      let sortedNeeded := neededIds.qsort (· < ·)
      let pH ← IO.FS.Handle.mk outPremPath .write
      let pS := IO.FS.Stream.ofHandle pH
      pS.putStrLn "record_id\tstatement_q\tselection\tcanon_dag"
      writePremiseRowsLoop pS sortedNeeded globalMap partId 0
      pS.flush
      totalPremisesWritten := totalPremisesWritten + sortedNeeded.size
      let resStream? ← match outResolvedStmts? with
        | none => pure none
        | some rp =>
          let rH ← IO.FS.Handle.mk rp .write
          let rS := IO.FS.Stream.ofHandle rH
          rS.putStrLn "record_id\tstatement_q\tselection\tcanon_dag"
          pure (some rS)
      let dH ← IO.FS.Handle.mk dagsPath .read
      let (gm', cnt) ← resolvePartDagsLoop dH partId 0 globalMap resStream?
      if let some rS := resStream? then rS.flush
      globalMap := gm'
      totalExported := totalExported + cnt
      partsDone := partsDone + 1
  let t1 ← IO.monoNanosNow
  IO.println s!"PASS_A_RESOLVE parts={partsDone} exported={totalExported} premises_written={totalPremisesWritten} ms={(t1 - t0) / 1000000}"
  return 0

def passAUsage : String :=
  "usage:\n  dkpass_a extract PART_ID LO HI ROOTS.txt EXPORT_IDS.txt OUT_DAGS.tsv OUT_NEEDED.txt --theory THEORY.dk IN.dk...\n  dkpass_a resolve MANIFEST.tsv"

def main (argv : List String) : IO UInt32 := do
  try
    match argv with
    | "resolve" :: manifest :: [] =>
      runResolve manifest
    | "extract" :: pStr :: loStr :: hiStr :: roots :: expIds :: outDags :: outNeeded :: rest =>
      let some partId := pStr.toNat? | throw (IO.userError passAUsage)
      let some lo := loStr.toNat? | throw (IO.userError passAUsage)
      let some hi := hiStr.toNat? | throw (IO.userError passAUsage)
      let mut theory? : Option System.FilePath := none
      let mut inputs : Array System.FilePath := #[]
      let mut cur := rest
      while !cur.isEmpty do
        match cur with
        | "--theory" :: th :: r => theory? := some th; cur := r
        | inp :: r => inputs := inputs.push inp; cur := r
        | [] => break
      let some th := theory? | throw (IO.userError passAUsage)
      if inputs.isEmpty then throw (IO.userError passAUsage)
      runExtract partId lo hi roots expIds outDags outNeeded th inputs
    | _ =>
      IO.eprintln passAUsage
      return (1 : UInt32)
  catch e =>
    IO.eprintln s!"{e}"
    return (1 : UInt32)

end Rsx.FromDedukti.Batch.PassA

def main := Rsx.FromDedukti.Batch.PassA.main
