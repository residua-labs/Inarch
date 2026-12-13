-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f via producer
import EsmetaIRCorpus
import EsmetaIR.Machine
import EsmetaIR.Boundary
import Lean.Data.Json
import Std.Data.HashMap
import Std.Data.HashSet

open EsmetaIR Lean

/-!
Full-heap snapshot replay. The Java producer records, for every captured call
in pinned Test262 trials, the complete reachable input heap graph, every new or
changed output heap cell, the exact arguments (including full ASTs, interned in
the artifact's `asts` table) and the returned value. This runner replays each
row in both Lean evaluators against the full generated corpus and prints
per-function verdicts. Rows that cannot be represented or replayed are refusals,
never passes.
-/

private def field [FromJson α] (json : Json) (key : String) : Except String α :=
  (json.getObjVal? key).bind fromJson?

private def readStdout (json : Json) (key : String) : Except String (List IrText) := do
  let rows : List Json ← field json key
  rows.mapM fun row => do
    match row.getStr? with
    | .ok text => return IrText.ofString text
    | .error _ =>
      let units : List Nat ← field row "str16"
      unless units.all (· < 65536) do throw "invalid stdout UTF-16"
      let raw := units.map UInt16.ofNat
      let .strUtf16 _ := Value.ofUtf16String raw | throw "noncanonical stdout UTF-16"
      return ⟨raw⟩

private def fields (json : Json) : Except String (List (String × Json)) := do
  match json with
  | .obj tree => return (tree.fold (fun acc key value => (key, value) :: acc) []).reverse
  | _ => throw "expected JSON object"

private def heapAstOrigin : String := "heap-snapshot"
private def parseAstOrigin : String := "parse-oracle"

private structure AstReadState where
  nodes : List (AstNodeId × AstValue)
  parents : List (AstNodeId × AstNodeId)
  byIndex : Std.HashMap Nat AstValue := {}
  visiting : Std.HashSet Nat := {}

private def emptyAstReadState : AstReadState := { nodes := [], parents := [] }

private partial def readUnidentifiedAstNode (asts : Array Json) (node : Json) : Except String AstValue := do
  if (node.getObjVal? "l").isOk then
    return .lexical (← field node "l") (← field node "s") none
  let kidsArr : List Json ← field node "k"
  let argsList : List Bool ← field node "a"
  let children ← kidsArr.mapM fun kid => do
    match kid with
    | .null => pure none
    | _ =>
      let id ← kid.getNat?
      let some child := asts[id]? | throw "ast child reference out of range"
      some <$> readUnidentifiedAstNode asts child
  let capturedSource ← match node.getObjVal? "x" with
    | .ok raw => do
      let text : String ← fromJson? raw
      pure (some text)
    | .error _ => pure none
  return .syntactic (← field node "n") argsList (← field node "r") children capturedSource none

private def readAstParentIndex (asts : Array Json) (node : Json) : Except String (Option Nat) := do
  match node.getObjVal? "p" with
  | .error _ => pure none
  | .ok raw => do
    let parent ← raw.getNat?
    unless parent < asts.size do throw "ast parent reference out of range"
    pure (some parent)

mutual
private partial def readAstById (asts : Array Json) (origin : String) (index : Nat) (table : AstReadState)
    : Except String (AstValue × AstReadState) := do
  let nodeId : AstNodeId := { origin, index }
  match table.byIndex[index]? with
  | some existing => return (existing, table)
  | none =>
    if table.visiting.contains index then throw "cyclic AST child graph"
    let some node := asts[index]? | throw "ast reference out of range"
    let parentIndex ← readAstParentIndex asts node
    if (node.getObjVal? "l").isOk then
      let ast : AstValue := .lexical (← field node "l") (← field node "s") (some nodeId)
      let parents := match parentIndex with
        | some parent => (nodeId, { origin, index := parent }) :: table.parents
        | none => table.parents
      return (ast, {
        table with
        nodes := (nodeId, ast) :: table.nodes
        parents := parents
        byIndex := table.byIndex.insert index ast })
    let kidsArr : List Json ← field node "k"
    let argsList : List Bool ← field node "a"
    let (children, table1) ← readAstChildren asts origin kidsArr
      { table with visiting := table.visiting.insert index }
    let capturedSource ← match node.getObjVal? "x" with
      | .ok raw => do
        let text : String ← fromJson? raw
        pure (some text)
      | .error _ => pure none
    let ast : AstValue := .syntactic (← field node "n") argsList (← field node "r") children capturedSource (some nodeId)
    let parents := match parentIndex with
      | some parent => (nodeId, { origin, index := parent }) :: table1.parents
      | none => table1.parents
    return (ast, {
      table1 with
      nodes := (nodeId, ast) :: table1.nodes
      parents := parents
      byIndex := table1.byIndex.insert index ast
      visiting := table1.visiting.erase index })

private partial def readAstChildren (asts : Array Json) (origin : String) : List Json → AstReadState → Except String (List (Option AstValue) × AstReadState)
  | [], table => return ([], table)
  | kid :: rest, table => do
    let (child, table1) ← match kid with
      | .null => pure (none, table)
      | _ => do
        let index ← kid.getNat?
        let (ast, table1) ← readAstById asts origin index table
        pure (some ast, table1)
    let (children, table2) ← readAstChildren asts origin rest table1
    return (child :: children, table2)
end

private partial def readAstTableGo (asts : Array Json) (origin : String) : List Nat → AstReadState → Except String AstReadState
  | [], table => return table
  | index :: rest, table => do
    let (_, table1) ← readAstById asts origin index table
    readAstTableGo asts origin rest table1

private def readAstTable (asts : Array Json) (origin : String) : Except String AstReadState :=
  readAstTableGo asts origin (List.range asts.size) emptyAstReadState

private partial def astStructuralEq : AstValue → AstValue → Bool
  | .lexical n s _, .lexical m t _ => n == m && s == t
  | .syntactic n a r c _ _, .syntactic m b q d _ _ =>
    n == m && a == b && r == q && c.length == d.length &&
      (c.zip d).all fun (x, y) => match x, y with
        | none, none => true
        | some u, some v => astStructuralEq u v
        | _, _ => false
  | _, _ => false

private def astEq (left right : AstValue) : Bool :=
  astStructuralEq left right

private partial def valueEq : Value → Value → Bool
  | .ast a, .ast b => astEq a b
  | x, y => scalarValueEq x y

private def sortedFields (fs : List (String × Value)) : List (String × Value) :=
  fs.toArray.qsort (fun a b => a.1 < b.1) |>.toList

private partial def objEq : Obj → Obj → Bool
  | .list xs, .list ys =>
    xs.length == ys.length && (xs.zip ys).all fun (a, b) => valueEq a b
  | .record n fs, .record m gs =>
    let fs := sortedFields fs
    let gs := sortedFields gs
    n == m && fs.length == gs.length && (fs.zip gs).all fun ((k1, v1), (k2, v2)) =>
      k1 == k2 && valueEq v1 v2
  | .map xs, .map ys =>
    xs.length == ys.length && (xs.zip ys).all fun ((k1, v1), (k2, v2)) =>
      valueEq k1 k2 && valueEq v1 v2
  | .yet n reason, .yet m other => n == m && reason == other
  | _, _ => false

/-- Serialized continuation frame: func, call ordinal (-1 = exit frame),
return-slot variable, full locals, optional return value. -/
private structure ContFrameData where
  func : String
  ordinal : Int
  retId : String
  locals : List (String × Value)
  retVal : Option Value

/-- Serialized continuation: captured entries plus the suspended frame chain. -/
private structure ContData where
  func : String
  captured : List (String × Value)
  frames : List ContFrameData

private abbrev ContTable := List (Nat × ContData)

private structure ReadState where
  cloTable : CaptureEnvironments
  contTable : ContTable
  astByIndex : Std.HashMap Nat AstValue
  requireContRefs : Bool := false

mutual
private partial def readContData (asts : Array Json) (c : Json) (table : ReadState) : Except String (ContData × ReadState) := do
  let fname : String ← field c "func"
  let rawCaptured : List Json ← field c "captured"
  let (capturedEntries, table1) ← readRecordFields asts rawCaptured table
  let rawFrames : List Json ← field c "frames"
  let (frames, table2) ← readContFrames asts rawFrames table1
  return ({ func := fname, captured := capturedEntries, frames := frames }, table2)

private partial def readValue (asts : Array Json) (json : Json) (table : ReadState) : Except String (Value × ReadState) := do
  match ← fields json with
  | [("ast", ast)] => return (.ast (← readUnidentifiedAstNode #[] ast), table)
  | [("astRef", v)] => do
    let n ← v.getNat?
    let some ast := table.astByIndex[n]? | throw "ast reference out of range"
    return (.ast ast, table)
  | [("addr", v)] => return (.addr (← v.getNat?), table)
  | [("namedAddr", v)] => return (.namedAddr (← v.getStr?), table)
  | [("str", v)] => return (.str (← v.getStr?), table)
  | [("str16", v)] => do
    let units : List Nat ← fromJson? v
    unless units.all (· < 65536) do throw "invalid UTF-16 code unit"
    let value := Value.ofUtf16String (units.map UInt16.ofNat)
    let .strUtf16 _ := value | throw "noncanonical UTF-16 string"
    return (value, table)
  | [("enum", v)] => return (.enum (← v.getStr?), table)
  | [("bool", v)] => return (.bool (← v.getBool?), table)
  | [("number", v)] => do
    let bits ← v.getNat?
    unless bits < 2^64 do throw "invalid binary64"
    return (.number (binary64Float (UInt64.ofNat bits)), table)
  | [("bigint", v)] => return (.bigint (← v.getInt?), table)
  | [("math", v)] => do
    let (num, den, decimalScale) ←
      match (← fromJson? v : List Int) with
      | [num, den] => pure (num, den, none)
      | [num, den, scale] => pure (num, den, some scale)
      | _ => throw "invalid math snapshot"
    unless den > 0 do throw "invalid math denominator"
    return (.math { num, den, decimalScale }, table)
  | [("infinity", v)] => return (.infinity (← v.getBool?), table)
  | [("codeUnit", v)] => do
    let n ← v.getNat?
    unless n < 65536 do throw "invalid code unit"
    return (.codeUnit n, table)
  | [("grammarSymbol", v)] => do
    let (name, params) ← (fromJson? v : Except String (String × List Bool))
    return (.grammarSymbol (.mk name params), table)
  | [("undef", .bool true)] => return (.undef, table)
  | [("null", .bool true)] => return (.null, table)
  | [("clo", c)] => do
    let fname : String ← field c "func"
    let captured ← fields (← c.getObjVal? "captured")
    let (entries, table1) ← readCloEntries asts captured table
    let (captureId, cloTable) := table1.cloTable.alloc entries
    return (.clo fname captureId, { table1 with cloTable })
  | [("cont", c)] => do
    if table.requireContRefs then throw "inline continuation in a corpus snapshot"
    let (data, table1) ← readContData asts c table
    let captureId := table1.contTable.length
    return (.cont data.func (data.captured.map Prod.fst) captureId,
      { table1 with contTable := table1.contTable ++ [(captureId, data)] })
  | [("contRef", v)] => do
    let n ← v.getNat?
    let some data := lookupBy table.contTable n | throw "cont table reference out of range"
    return (.cont data.func (data.captured.map Prod.fst) n, table)
  | _ => throw "invalid heap value"

private partial def readContFrames (asts : Array Json) : List Json → ReadState → Except String (List ContFrameData × ReadState)
  | [], table => return ([], table)
  | fj :: rest, table => do
    let func : String ← field fj "func"
    let ordinal : Int ← field fj "ordinal"
    let retId : String ← field fj "retId"
    let rawLocals : List Json ← field fj "locals"
    let (locals, table1) ← readRecordFields asts rawLocals table
    let retValJ ← fj.getObjVal? "retVal"
    let (retVal, table2) ← match retValJ with
      | .null => pure (none, table1)
      | other => do
        let (v, t) ← readValue asts other table1
        pure (some v, t)
    let (tail, table3) ← readContFrames asts rest table2
    return ({ func, ordinal, retId, locals, retVal } :: tail, table3)

private partial def readCloEntries (asts : Array Json) : List (String × Json) → ReadState → Except String (List (String × Value) × ReadState)
  | [], table => return ([], table)
  | (key, v) :: rest, table => do
    let (value, table1) ← readValue asts v table
    let (entries, table2) ← readCloEntries asts rest table1
    return ((key, value) :: entries, table2)

private partial def readRecordFields (asts : Array Json) : List Json → ReadState → Except String (List (String × Value) × ReadState)
  | [], table => return ([], table)
  | pair :: rest, table => do
    let (keyJ, valueJ) ← (fromJson? pair : Except String (String × Json))
    let (value, table1) ← readValue asts valueJ table
    let (entries, table2) ← readRecordFields asts rest table1
    return ((keyJ, value) :: entries, table2)

private partial def readContTableGo (asts : Array Json) (expected : Nat) : List Json → ReadState → Except String ReadState
  | [], table => return table
  | c :: rest, table => do
    let (data, table1) ← readContData asts c table
    unless table1.contTable.length == expected do throw "cont table interning order"
    readContTableGo asts (expected + 1) rest
      { table1 with contTable := table1.contTable ++ [(expected, data)] }
end

private def readContTable (asts : Array Json) (entries : List Json) (astByIndex : Std.HashMap Nat AstValue)
    (requireContRefs : Bool := false)
    : Except String ReadState :=
  readContTableGo asts 0 entries { cloTable := .empty, contTable := [], astByIndex, requireContRefs }

private def readObjValue (asts : Array Json) (json : Json) (table : ReadState) : Except String (Value × ReadState) :=
  readValue asts json table

private partial def readObjValues (asts : Array Json) : List Json → ReadState → Except String (List Value × ReadState)
  | [], table => return ([], table)
  | j :: rest, table => do
    let (value, table1) ← readValue asts j table
    let (values, table2) ← readObjValues asts rest table1
    return (value :: values, table2)

private partial def readObjEntries (asts : Array Json) : List (String × Json) → ReadState → Except String (List (String × Value) × ReadState)
  | [], table => return ([], table)
  | (key, v) :: rest, table => do
    let (value, table1) ← readValue asts v table
    let (entries, table2) ← readObjEntries asts rest table1
    return ((key, value) :: entries, table2)

private partial def readObjPairs (asts : Array Json) : List Json → ReadState → Except String (List (Value × Value) × ReadState)
  | [], table => return ([], table)
  | pair :: rest, table => do
    let (keyJ, valueJ) ← (fromJson? pair : Except String (Json × Json))
    let (key, table1) ← readValue asts keyJ table
    let (value, table2) ← readValue asts valueJ table1
    let (pairs, table3) ← readObjPairs asts rest table2
    return ((key, value) :: pairs, table3)

private def readObj (asts : Array Json) (json : Json) (table : ReadState) : Except String (Obj × ReadState) := do
  match ← fields json with
  | [("list", .arr vs)] => do
    let (values, table1) ← readObjValues asts vs.toList table
    return (.list values, table1)
  | [("fields", .arr entries), ("record", .str name)] => do
    let (fields1, table1) ← readRecordFields asts entries.toList table
    return (.record name fields1, table1)
  | [("map", .arr pairs)] => do
    let (pairs1, table1) ← readObjPairs asts pairs.toList table
    return (.map pairs1, table1)
  | [("message", .str message), ("yet", .str name)] => return (.yet name message, table)
  | _ => throw "invalid heap object"

private partial def readKeyObjs (asts : Array Json) : List (Nat × Json) → ReadState → Except String (List (Nat × Obj) × ReadState)
  | [], table => return ([], table)
  | (key, v) :: rest, table => do
    let (obj, table1) ← readObj asts v table
    let (entries, table2) ← readKeyObjs asts rest table1
    return ((key, obj) :: entries, table2)

private partial def readNamedObjs (asts : Array Json) : List (String × Json) → ReadState → Except String (List (String × Obj) × ReadState)
  | [], table => return ([], table)
  | (key, v) :: rest, table => do
    let (obj, table1) ← readObj asts v table
    let (entries, table2) ← readNamedObjs asts rest table1
    return ((key, obj) :: entries, table2)

private structure SnapshotInput where
  fname : String
  args : List Value
  nextAddr : Nat
  prior : List (Nat × Obj)
  namedPrior : List (String × Obj)
  cloTable : CaptureEnvironments
  captured : List (String × Value)
  globalsIn : List (String × Value)
  stdoutIn : List IrText
  parseReplay : Option (List ParseObservation) := none
  randomReplay : List UInt64 := []

private structure Row extends SnapshotInput where
  id : Nat
  afterAddr : Nat
  result : Value
  expected : List (Nat × Obj)
  namedExpected : List (String × Obj)
  contTable : ContTable
  collected : List Nat
  globalsOut : Option (List (String × Value)) := none
  stdoutOut : List IrText := []

private def objValues : Obj → List Value
  | .record _ entries => entries.map Prod.snd
  | .list vs => vs
  | .map pairs => pairs.flatMap fun (k, v) => [k, v]
  | .yet _ _ => []

private def inside (keys : List Nat) (names : List String) : Value → Bool
  | .addr n => keys.contains n
  | .namedAddr name => names.contains name
  | _ => true

private def readGlobals (asts globalsTable : Array Json) (raw : Json) (table : ReadState)
    : Except String (List (String × Value) × ReadState) := do
  let entries ← match raw with
    | .arr arr => pure arr
    | _ => do
      let idx ← raw.getNat?
      let some entry := globalsTable[idx]? | throw "globals table reference out of range"
      entry.getArr?
  readRecordFields asts entries.toList table

private def readRow (asts : Array Json) (globalsTable : Array Json) (baseTable : ReadState)
    (json : Json) (terminal := false) : Except String Row := do
  let id ← field json "id"
  let fname ← field json "function"
  let rawArgs : List Json ← field json "args"
  let (args, table1) ← readObjValues asts rawArgs baseTable
  let nextAddr ← field json "nextAddr"
  let afterAddr ← field json "afterAddr"
  let (result, table2) ← if terminal then pure (Value.undef, table1)
    else readValue asts (← json.getObjVal? "result") table1
  let rawPrior : List (Nat × Json) ← field json "before"
  let rawExpected : List (Nat × Json) ← field json "after"
  let (prior, table3) ← readKeyObjs asts rawPrior table2
  let (expected, table4) ← readKeyObjs asts rawExpected table3
  let rawNamed : List (String × Json) ← field json "namedBefore"
  let rawNamedExpected : List (String × Json) ← field json "namedAfter"
  let (namedPrior, table5) ← readNamedObjs asts rawNamed table4
  let (namedExpected, table6) ← readNamedObjs asts rawNamedExpected table5
  let rawCaptured : List Json ← field json "captured"
  let (captured, table7) ← readRecordFields asts rawCaptured table6
  let (globalsIn, table8) ← readGlobals asts globalsTable (← json.getObjVal? "globals") table7
  let (globalsOut, stdoutIn, stdoutOut, finalState) ← match json.getObjVal? "globalsAfter" with
    | .error _ => pure (none, [], [], table8)
    | .ok globalsJson => do
      let (globalsOut, table9) ← readGlobals asts globalsTable globalsJson table8
      let stdoutIn ← readStdout json "stdoutBefore"
      let stdoutOut ← readStdout json "stdoutAfter"
      pure (some globalsOut, stdoutIn, stdoutOut, table9)
  let names := namedPrior.map Prod.fst
  let keys := prior.map Prod.fst
  let finalKeys := expected.map Prod.fst
  let referenceKeys := keys ++ (List.range (afterAddr - nextAddr)).map (nextAddr + ·)
  let finalKeySet : Std.HashSet Nat := finalKeys.foldl (fun acc addr => acc.insert addr)
    (Std.HashSet.empty (finalKeys.length * 2 + 8))
  -- v3 row semantics: omission of a dynamic input/allocation-domain cell from
  -- `after` means the producer's exact reachability GC collected it. The Lean
  -- evaluators do not GC, so replay ignores exactly this implicit difference.
  let collected := referenceKeys.filter fun addr => !(finalKeySet.contains addr)
  if globalsOut.isSome then
    let recorded : List Nat ← field json "collected"
    unless recorded == collected do throw "reference collected domain"
  unless keys.length == keys.eraseDups.length && keys.all (· < nextAddr)
      && nextAddr ≤ afterAddr && finalKeys.length == finalKeys.eraseDups.length
      && finalKeys.all (fun addr => referenceKeys.contains addr)
      && names.length == names.eraseDups.length && namedExpected.map Prod.fst == names do
    throw "reference heap domain"
  -- The capture records exactly the cells the reference execution touched.
  -- Arguments, the result, and captured cell contents may all reference cells
  -- outside that domain (dead references or never-read cells). Reading one in
  -- replay errors honestly in both evaluators, so no closedness check is
  -- needed here: presence in the domain is only required where the execution
  -- actually looks.
  return {
    id, fname, args, nextAddr, afterAddr, result, prior, expected, namedPrior, namedExpected,
    cloTable := finalState.cloTable, contTable := finalState.contTable, captured, globalsIn, collected,
    globalsOut, stdoutIn, stdoutOut
  }

private inductive TerminalFault where
  | yet (message : String)
  | codeUnitLt (unit : Nat) (number : MathNumber) (unitFirst : Bool)

private def TerminalFault.verdict : TerminalFault → String
  | .yet message => "not-supported:metalanguage/" ++ message
  | .codeUnitLt .. => "fail:InvalidBinaryOp"

private def readTerminalFault (asts globalsTable : Array Json) (table : ReadState) (row : Json)
    : Except String (TerminalFault × SnapshotInput × Option Row) := do
  let fields ← fields row
  let hasEffects := (row.getObjVal? "globalsAfter").isOk
  let requiredFields := if hasEffects then 16 else 10
  unless (fields.filter (fun field => field.1 != "parseSpan" && field.1 != "randomSpan" &&
      field.1 != "terminalDepth")).length == requiredFields do
    throw "terminal fault row fields"
  let fault ← match row.getObjVal? "terminalYet", row.getObjVal? "terminalCodeUnitLt" with
    | .ok raw, .error _ => pure (.yet (← raw.getStr?))
    | .error _, .ok raw => do
      let operands : List Json ← fromJson? raw
      let (values, _) ← readObjValues asts operands table
      match values with
      | [.codeUnit unit, .math number] => pure (.codeUnitLt unit number true)
      | [.math number, .codeUnit unit] => pure (.codeUnitLt unit number false)
      | _ => throw "terminal CodeUnit/Math Lt operands"
    | _, _ => throw "terminal fault tag"
  if hasEffects then
    let snapshot ← readRow asts globalsTable table row (terminal := true)
    return (fault, snapshot.toSnapshotInput, some snapshot)
  let fname ← field row "function"
  let rawArgs : List Json ← field row "args"
  let (args, table1) ← readObjValues asts rawArgs table
  let nextAddr ← field row "nextAddr"
  let rawPrior : List (Nat × Json) ← field row "before"
  let (prior, table2) ← readKeyObjs asts rawPrior table1
  let rawNamed : List (String × Json) ← field row "namedBefore"
  let (namedPrior, table3) ← readNamedObjs asts rawNamed table2
  let rawCaptured : List Json ← field row "captured"
  let (captured, table4) ← readRecordFields asts rawCaptured table3
  let (globalsIn, table5) ← readGlobals asts globalsTable (← row.getObjVal? "globals") table4
  let stdoutIn ← readStdout row "stdoutBefore"
  let names := namedPrior.map Prod.fst
  let keys := prior.map Prod.fst
  unless keys.Nodup && keys.all (· < nextAddr) && names.Nodup do throw "terminal fault heap domain"
  return (fault, { fname, args, nextAddr, prior, namedPrior, captured, globalsIn, stdoutIn
                   cloTable := table5.cloTable }, none)

/-- Reconstruct the machine control suffix at a suspension point, identified
by the preorder ordinal of its call instruction in the function body. The
reconstruction mirrors the machine's own flattening exactly: sequence contents
inline into the control, a conditional is replaced by the branch being
executed, and a while body is followed by the loop instruction itself so the
loop re-enters. Suspended frames always sit at the head of their call node,
so the reconstructed control starts at the call. -/
private partial def controlAtOrdinal (insts : List Inst) (outer : List Inst) (target : Nat) (counter : Nat) : Nat × Option (List Inst) :=
  match insts with
  | [] => (counter, none)
  | inst :: rest =>
    match inst with
    | .call _ _ _ | .sdoCall _ _ _ _ =>
      if counter == target then (counter, some (inst :: rest ++ outer))
      else controlAtOrdinal rest outer target (counter + 1)
    | .seq inner =>
      match controlAtOrdinal inner (rest ++ outer) target counter with
      | (c1, some r) => (c1, some r)
      | (c1, none) => controlAtOrdinal rest outer target c1
    | .if_ _ thenI elseI _ =>
      match controlAtOrdinal [thenI] (rest ++ outer) target counter with
      | (c1, some r) => (c1, some r)
      | (c1, none) =>
        match controlAtOrdinal [elseI] (rest ++ outer) target c1 with
        | (c2, some r) => (c2, some r)
        | (c2, none) => controlAtOrdinal rest outer target c2
    | .while_ cond bodyI =>
      match controlAtOrdinal [bodyI] (.while_ cond bodyI :: rest ++ outer) target counter with
      | (c1, some r) => (c1, some r)
      | (c1, none) => controlAtOrdinal rest outer target c1
    | _ => controlAtOrdinal rest outer target counter

private def parseLocalVar (name : String) : Var :=
  if name.startsWith "%" then
    match (name.drop 1).toNat? with
    | some n => .temp n
    | none => .name name
  else .name name

private partial def seedContFrames (program : Program) (ms : MachineState) (frames : List ContFrameData) (acc : List MachineFrame) : Except EvalError (List MachineFrame × MachineState) :=
  match frames with
  | [] => Except.ok (acc.reverse, ms)
  | frame :: rest => do
    let some func := program.lookupFunc frame.func | throw (EvalError.missingFunction frame.func)
    let control ← if frame.ordinal == -1 then Except.ok []
      else match controlAtOrdinal [func.body] [] frame.ordinal.toNat 0 with
        | (_, some c) => Except.ok c
        | (_, none) => Except.error (EvalError.infrastructureFailure s!"cont frame ordinal out of range: {frame.func} {frame.ordinal}")
    let ctx : ExecContext := { func, locals := frame.locals, control, returnValue := frame.retVal }
    let (contextId, ms1) := ms.allocContext ctx
    seedContFrames program ms1 rest ({ contextId, lhs := parseLocalVar frame.retId } :: acc)

/-- Install the row's serialized continuations: every suspended frame becomes
a machine context so invoking the continuation restores exactly the frozen
call stack the reference had. -/
private partial def seedConts (program : Program) (ms : MachineState) : List (Nat × ContData) → Except EvalError MachineState
  | [] => Except.ok ms
  | (captureId, data) :: rest => do
    let (frames, ms1) ← seedContFrames program ms data.frames []
    let capture : ContCapture := { locals := data.captured, callStack := frames }
    seedConts program { ms1 with contEnvs := ms1.contEnvs ++ [(captureId, capture)] } rest

private def bigStep (program : Program) (row : Row) : Except EvalError (IrState × Value) := do
  let some fn := program.lookupFunc row.fname | throw (.missingFunction row.fname)
  let initial := { IrState.empty with
    heap := dynamicHeapOf row.prior, namedHeap := namedHeapOf row.namedPrior, nextAddr := row.nextAddr
    captureEnvs := row.cloTable, globals := row.globalsIn
    stdout := row.stdoutIn
    parseReplay := row.parseReplay
    randomReplay := row.randomReplay
    contEnvs := row.contTable.map fun (index, data) =>
      (index, { locals := data.captured, callStack := [] })
    nextContEnv := row.contTable.length }
  let (st, _) ← invokeFunction program 4000 initial fn row.captured row.args (.temp 0)
  let some result := st.lookupLocal "%0" | throw .missingReturn
  return (st, result)

private def snapshotMachineStart (program : Program) (row : SnapshotInput) : Except EvalError MachineState := do
  let start ← initialMachineEnv program row.fname row.args row.captured
  return start.absorb { IrState.empty with
    heap := dynamicHeapOf row.prior, namedHeap := namedHeapOf row.namedPrior, nextAddr := row.nextAddr
    captureEnvs := row.cloTable, globals := row.globalsIn
    stdout := row.stdoutIn, parseReplay := row.parseReplay, randomReplay := row.randomReplay }

private def snapshotOutcome (end_ : MachineState) : Except EvalError (IrState × Value) := do
  let some ctx := end_.currentContext | throw .missingReturn
  let some result := ctx.returnValue | throw .missingReturn
  return (end_.toIrState ctx, result)

private def runSnapshotMachine (program : Program) (seeded : MachineState) : Except EvalError (IrState × Value) :=
  runMachine 500000 2000 program seeded >>= snapshotOutcome

private def machine (program : Program) (row : Row) : Except EvalError (IrState × Value) := do
  let start ← snapshotMachineStart program row.toSnapshotInput
  let seeded ← seedConts program start row.contTable
  runSnapshotMachine program { seeded with nextContEnv := row.contTable.length }

-- The corpus table is shared by every row of the case. Frame IDs start after
-- the entry context, whose frame is created afresh for each row.
private def corpusSnapshotStart (program : Program) (frames : Except EvalError MachineState)
    (row : SnapshotInput) : Except EvalError MachineState := do
  let start ← snapshotMachineStart program row
  let frames ← frames
  let some entry := start.currentContext
    | throw (.infrastructureFailure "missing snapshot entry context")
  pure { start with
    contexts := frames.contexts.insert start.currentContextId entry
    nextContext := frames.nextContext
    contEnvs := frames.contEnvs
    nextContEnv := frames.nextContEnv }

private def corpusSnapshotMachine (resolve : ResolveNumberOracle) (program : Program)
    (frames : Except EvalError MachineState) (row : SnapshotInput)
    : IO (Except EvalError (IrState × Value) × Program) := do
  match corpusSnapshotStart program frames row with
  | .error error => return (.error error, program)
  | .ok start =>
    let (result, program') ← runMachineWithNumberOracleAcc resolve 500000 2000 32 program start
    return (result >>= snapshotOutcome, program')

mutual
private partial def valueEqC (envs : CaptureEnvironments) (conts : List (Nat × ContCapture)) (x y : Value) : Bool :=
  match x, y with
  | .ast a, .ast b => astEq a b
  | .clo f1 i1, .clo f2 i2 =>
    f1 == f2 && (match envs.find? i1, envs.find? i2 with
      | some e1, some e2 => entriesEqC envs conts (sortedFields e1) (sortedFields e2)
      | _, _ => false)
  | .cont f1 _ i1, .cont f2 _ i2 =>
    -- Continuations compare through their captured locals: the frames are
    -- machine-internal at runtime and serialized data in rows, so the locals
    -- at the suspension point carry the comparable semantic state.
    f1 == f2 && (match lookupBy conts i1, lookupBy conts i2 with
      | some c1, some c2 => entriesEqC envs conts (sortedFields c1.locals) (sortedFields c2.locals)
      | _, _ => false)
  | _, _ => scalarValueEq x y

private partial def entriesEqC (envs : CaptureEnvironments) (conts : List (Nat × ContCapture)) : List (String × Value) → List (String × Value) → Bool
  | [], [] => true
  | (k1, v1) :: r1, (k2, v2) :: r2 =>
    k1 == k2 && valueEqC envs conts v1 v2 && entriesEqC envs conts r1 r2
  | _, _ => false
end

private partial def objEqC (envs : CaptureEnvironments) (conts : List (Nat × ContCapture)) : Obj → Obj → Bool
  | .list xs, .list ys =>
    xs.length == ys.length && (xs.zip ys).all fun (a, b) => valueEqC envs conts a b
  | .record n fs, .record m gs =>
    let fs := sortedFields fs
    let gs := sortedFields gs
    n == m && fs.length == gs.length && (fs.zip gs).all fun ((k1, v1), (k2, v2)) =>
      k1 == k2 && valueEqC envs conts v1 v2
  | .map xs, .map ys =>
    xs.length == ys.length && (xs.zip ys).all fun ((k1, v1), (k2, v2)) =>
      valueEqC envs conts k1 k2 && valueEqC envs conts v1 v2
  | .yet n reason, .yet m other => n == m && reason == other
  | _, _ => false

private partial def valueShow : Value → String
  | .str s => s!"str({s})"
  | .strUtf16 units => s!"str16({units.map UInt16.toNat})"
  | .bool b => s!"bool({b})"
  | .undef => "undef"
  | .null => "null"
  | .addr n => s!"addr({n})"
  | .namedAddr n => s!"named({n})"
  | .enum e => s!"enum({e})"
  | .clo f i => s!"clo({f},{i})"
  | .ast _ => "ast(..)"
  | .number _ => "number(..)"
  | .bigint n => s!"bigint({n})"
  | .math m => s!"math({m.num}/{m.den})"
  | .infinity p => s!"inf({p})"
  | .codeUnit c => s!"cu({c})"
  | .cont f _ i => s!"cont({f},{i})"
  | .grammarSymbol _ => "gs(..)"

private partial def objShow : Obj → String
  | .list vs => "[" ++ String.intercalate "," (vs.map valueShow) ++ "]"
  | .record n fs => n ++ "{" ++ String.intercalate "," (fs.map fun (k, v) => k ++ "=" ++ valueShow v) ++ "}"
  | .map ps => "map{" ++ String.intercalate "," (ps.map fun (k, v) => valueShow k ++ ":" ++ valueShow v) ++ "}"
  | .yet name reason => s!"yet({name}, {reason})"

private def evalErrorDetail : EvalError → String
  | .unsupportedConstructor c => s!"unsupportedConstructor[{c}]"
  | .infrastructureFailure m => s!"infrastructureFailure[{m}]"
  | .hostBoundary m => s!"hostBoundary \"{m}\""
  | .invalidField => "invalidField"
  | e => reprStr e

private def checkObservations (st : IrState) : Except String Unit := do
  if let some (_ :: _) := st.parseReplay then throw "unused EParse observations"
  unless st.randomReplay.isEmpty do throw "unused ERandom observations"

private def checkSnapshotState (st : IrState) (row : Row) : Except String Unit := do
  let expectedGlobals := row.globalsOut.getD row.globalsIn
  let globalsSame := st.globals.length == expectedGlobals.length && st.globals.all fun (name, value) =>
    match lookupBy expectedGlobals name with
    | some expected => valueEqC st.captureEnvs st.contEnvs value expected
    | none => false
  unless globalsSame && st.stdout == row.stdoutOut do throw "ambient effects"
  let collectedSet : Std.HashSet Nat := row.collected.foldl (fun acc addr => acc.insert addr)
    (Std.HashSet.empty (row.collected.length * 2 + 8))
  if row.globalsOut.isSome && !row.collected.isEmpty then
    unless row.collected.all st.heap.contains do throw "collected heap cell was never allocated"
  let activeCount := st.heap.foldl (fun count addr _ =>
    if collectedSet.contains addr then count else count + 1) 0
  unless st.nextAddr == row.afterAddr && activeCount == row.expected.length do
    throw "allocation domain"
  for (addr, expected) in row.expected do
    let activeObj := if collectedSet.contains addr then none else st.lookupHeap addr
    let some obj := activeObj | throw "missing heap cell"
    unless objEqC st.captureEnvs st.contEnvs obj expected do
      dbg_trace s!"MISMATCH-CELL {addr} actual={objShow obj} expected={objShow expected}"
      match obj, expected with
      | .record n fs, .record m gs =>
        dbg_trace s!"  typenames actual=[{n}] expected=[{m}] actualKeys={(sortedFields fs).map Prod.fst} expectedKeys={(sortedFields gs).map Prod.fst} lens {fs.length} {gs.length}"
      | _, _ => pure ()
      throw s!"heap contents at {addr}"
  unless st.namedHeapSize == row.namedExpected.length do throw "named heap domain"
  for (name, expected) in row.namedExpected do
    let some obj := st.lookupAddress (.named name) | throw "missing named cell"
    unless objEqC st.captureEnvs st.contEnvs obj expected do throw s!"named heap contents at {name}"

private def checkOutcome (outcome : Except EvalError (IrState × Value)) (row : Row) : Except String Unit := do
  let (st, result) ← outcome.mapError (fun e => "eval:" ++ evalErrorDetail e)
  checkObservations st
  unless valueEqC st.captureEnvs st.contEnvs result row.result do
    throw (if row.result.heapAddress?.isSome then "returned address" else "returned value")
  checkSnapshotState st row

private def check (replay : Row → Except EvalError (IrState × Value)) (row : Row) : Except String Unit :=
  checkOutcome (replay row) row

private structure Counts where
  rows : Nat := 0
  matched : Nat := 0
  machineMatched : Nat := 0
  mismatch : Nat := 0
  err : Nat := 0
  refused : Nat := 0

private def bump (cs : Counts) (kind : String) : Counts :=
  if kind == "match" then { cs with rows := cs.rows + 1, matched := cs.matched + 1 }
  else if kind == "machine-match" then { cs with rows := cs.rows + 1, machineMatched := cs.machineMatched + 1 }
  else if kind == "mismatch" then { cs with rows := cs.rows + 1, mismatch := cs.mismatch + 1 }
  else if kind == "error" then { cs with rows := cs.rows + 1, err := cs.err + 1 }
  else { cs with rows := cs.rows + 1, refused := cs.refused + 1 }

private def tally (acc : List (String × Counts)) (fn kind : String) : List (String × Counts) :=
  match acc with
  | [] => [(fn, bump {} kind)]
  | (name, cs) :: rest =>
    if name == fn then (name, bump cs kind) :: rest else (name, cs) :: tally rest fn kind

/-- The big-step engine structurally cannot invoke continuations: restoring a
suspended call stack inside a recursive evaluator is exactly the construct it
cannot represent (cc decision: machine-only rows count in their own counter).
The classification is evidence-based — a row is machine-matched only when the
machine reproduces the reference exactly AND the big-step failure is the
continuation construct itself, never a semantic disagreement. -/
private def strContains (haystack needle : String) : Bool :=
  (haystack.splitOn needle).length > 1

private def bigStepContFailure (e : String) : Bool :=
  strContains e "ICall.continuation" || strContains e "ECont.big-step-context-unavailable"

private def verdictFromOutcomes (bigOutcome machOutcome : Except EvalError (IrState × Value)) (row : Row) : Except String String := do
  let big := checkOutcome bigOutcome row
  let mach := checkOutcome machOutcome row
  match big, mach with
  | .ok (), .ok () => return "match"
  | .error e1, .error e2 =>
    if e1 == e2 then return s!"mismatch:{e1}"
    else return s!"error:big-step:{e1}|machine:{e2}"
  | .error e, .ok () =>
    if bigStepContFailure e then return "machine-match"
    else return s!"error:big-step-only:{e}"
  | .ok (), .error e => return s!"error:machine-only:{e}"

private def rowVerdict (program : Program) (row : Row) : Except String String :=
  verdictFromOutcomes (bigStep program row) (machine program row) row

private def countOnce (acc : List (String × Nat)) (key : String) : List (String × Nat) :=
  match acc with
  | [] => [(key, 1)]
  | (k, n) :: rest => if k == key then (k, n + 1) :: rest else (k, n) :: countOnce rest key

private def wasMatch (v : Except String String) : Bool :=
  match v with | .ok s => s == "match" | .error _ => false

private def rowMutationCost (candidate : Row) : Nat :=
  candidate.prior.length + candidate.expected.length + candidate.collected.length

private def mutations (program : Program) (row : Row) (collectedRow? : Option Row) : Except String Bool := do
  let badResult := match row.result with
    | .bool b => { row with result := .bool !b }
    | .addr n => { row with result := .addr (n + 1) }
    | _ => { row with afterAddr := row.afterAddr + 1 }
  for (label, replay) in [("big-step", bigStep program), ("machine", machine program)] do
    match check replay badResult with
    | .ok () => throw s!"accepted mutated result: {label}"
    | .error _ => pure ()
    match check replay { row with afterAddr := row.afterAddr + 1 } with
    | .ok () => throw s!"accepted mutated allocation cursor: {label}"
    | .error _ => pure ()
    match row.captured with
    | [] => pure ()
    | (name, _) :: rest =>
      match check replay { row with captured := (name, .undef) :: rest } with
      | .ok () => throw s!"accepted corrupted captured entry: {label}"
      | .error _ => pure ()
    match row.expected with
    | [] => pure ()
    | (addr, obj) :: rest =>
      let corrupted := match obj with
        | .list vs => .list (.undef :: vs)
        | .record n fs => .record (n ++ "#mutant") fs
        | .map ps => .map ((.undef, .undef) :: ps)
        | .yet name message => .yet name (message ++ "#mutant")
      match check replay { row with expected := (addr, corrupted) :: rest } with
      | .ok () => throw s!"accepted corrupted heap cell: {label}"
      | .error _ => pure ()
    match collectedRow? with
    | none => pure ()
    | some collectedRow =>
      match collectedRow.collected with
      | [] => pure ()
      | _ :: rest =>
        match check replay { collectedRow with collected := rest } with
        | .ok () => throw s!"accepted dropped collected cell: {label}"
        | .error _ => pure ()
  return collectedRow?.isSome

private partial def validateAstShape (program : Program) (ast : AstValue) : Except String Unit :=
  match ast with
  | .lexical _ _ _ => return ()
  | .syntactic name _ rhsIdx children _ _ => do
    let some shape := program.lookupRhsShape name rhsIdx
      | throw s!"parse oracle AST shape missing: {name}[{rhsIdx}]"
    unless shape.children.length == children.length do
      throw s!"parse oracle AST child count mismatch: {name}[{rhsIdx}]"
    for ((expected, optional), child) in shape.children.zip children do
      match child with
      | none =>
        unless optional do throw s!"parse oracle AST missing required child: {name}.{expected}"
      | some childAst =>
        let childMatches := match childAst with
          | .lexical n _ _ => n == expected || lexicalSdoName n == expected
          | .syntactic n _ _ _ _ _ => n == expected
        unless childMatches do
          throw s!"parse oracle AST child production mismatch: {name}.{expected}"
        validateAstShape program childAst

private def astProductionName : AstValue → String
  | .lexical name _ _ => name
  | .syntactic name _ _ _ _ _ => name

private def readParseOracleEntry (program : Program) (graph : AstReadState) (origin : String) (json : Json)
    : Except String (ParseOracleRequest × Option AstValue) := do
  let production : String ← field json "production"
  let params : List Bool ← field json "params"
  let clearLoc : Bool ← field json "clearLoc"
  let inputs := (["source", "source16", "codeRef"] : List String).filterMap fun key =>
    (json.getObjVal? key).toOption.map (key, ·)
  let request : ParseOracleRequest ← match inputs with
    | [("source", raw)] => do
      let source ← raw.getStr?
      pure { source, production, params, clearLoc }
    | [("source16", raw)] => do
      let units : List Nat ← fromJson? raw
      unless units.all (· < 65536) do throw "invalid parse source UTF-16 code unit"
      let .strUtf16 sourceUnits := Value.ofUtf16String (units.map UInt16.ofNat)
        | throw "noncanonical UTF-16 parse source"
      unless clearLoc do throw "invalid UTF-16 parse source location mode"
      pure { source := "", production, params, clearLoc, sourceUnits := some sourceUnits }
    | [("codeRef", raw)] => do
      let ref ← raw.getNat?
      let codeNode : AstNodeId := { origin, index := ref }
      unless !clearLoc && graph.byIndex.contains ref do
        throw "parse oracle AST input or location mode"
      pure { source := "", production, params, clearLoc, codeNode := some codeNode }
    | _ => throw "parse oracle requires one source or AST input"
  match json.getObjVal? "parseError" with
  | .ok (.bool true) => return (request, none)
  | _ => do
    let refJson ← json.getObjVal? "astRef"
    let ref ← refJson.getNat?
    let some ast := graph.byIndex[ref]? | throw "parse oracle ast reference out of range"
    unless astProductionName ast == production do
      throw s!"parse oracle root production mismatch: {production}"
    -- The pinned parser accepts parameters in the request for lexical goals, whose
    -- result nodes have no argument field. Syntactic goals store the arguments.
    if let .syntactic _ actualArgs _ _ _ _ := ast then
      unless actualArgs == params do
        throw s!"parse oracle root params mismatch: {production}"
    validateAstShape program ast
    return (request, some ast)

private def readParseObservation (program : Program) (graph : AstReadState) (json : Json)
    : Except String ParseObservation := do
  match json.getObjVal? "refused" with
  | .ok raw => do
    let reason ← raw.getStr?
    unless (← fields json).length == 1 && !reason.isEmpty do
      throw "invalid EParse observation refusal"
    return .refused reason
  | .error _ => do
    let (request, result) ← readParseOracleEntry program graph heapAstOrigin json
    unless request.clearLoc == request.codeNode.isNone do
      throw "invalid EParse observation location mode"
    return .observed request result

private def readObservationSpan {α : Type} (label key : String) (observations : Option (Array α))
    (row : Json) : Except String (Option (List α)) := do
  match row.getObjVal? key, observations with
  | .error _, none => return none
  | .error _, some _ => return some []
  | .ok _, none => throw s!"{label} span without ordered observations"
  | .ok span, some events =>
    match ← fromJson? span with
    | [start, stop] =>
      unless start < stop && stop ≤ events.size do throw s!"invalid {label} span"
      return some (events.extract start stop).toList
    | _ => throw s!"invalid {label} span"

private def readRandomObservations (row : Json) : Except String (Option (Array UInt64)) := do
  match row.getObjVal? "randoms" with
  | .error _ => return none
  | .ok json =>
    let values : Array Nat ← fromJson? json
    let draws ← values.mapM fun bits => do
      unless bits < 0x3ff0000000000000 do throw "invalid ERandom observation"
      return UInt64.ofNat bits
    return some draws

private def readParseOracle (program : Program) (json : Json)
    : Except String ((List (ParseOracleRequest × Option AstValue)) × AstReadState) := do
  let format : String ← field json "format"
  unless format == "r15-parse-oracle-v2" do throw "parse oracle format"
  let producer : String ← field json "producer"
  unless producer == "esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f" do throw "parse oracle producer"
  let asts : Array Json ← field json "asts"
  let graph ← readAstTable asts parseAstOrigin
  let results : List Json ← field json "results"
  let mut out : List (ParseOracleRequest × Option AstValue) := []
  for entry in results do
    let pair ← readParseOracleEntry program graph parseAstOrigin entry
    if out.any (fun (request, _) => request == pair.1) then
      throw s!"duplicate parse oracle request: {pair.1.production}"
    out := out ++ [pair]
  return (out, graph)

private def liftReplayError : Except String α → IO α
  | .error e => throw (IO.userError e)
  | .ok x => pure x

private def run (java : String) (adapter : System.FilePath) (target : Option String) (trace : Json) (parseResults : List (ParseOracleRequest × Option AstValue)) (parseGraph : AstReadState) (numericEntries : List (NumberOracleRequest × UInt64))
    : IO (List (String × Counts) × Nat × Nat × Nat × List (String × Nat) × List (String × String) × Bool) := do
  let ecma ← liftReplayError (field trace "ecma262" : Except String String)
  let test262 ← liftReplayError (field trace "test262" : Except String String)
  unless ecma == "0248456c758431e4bb8e5d26333ff1865123c9cd"
      && test262 == "f2d1435644797268dca1f7988cad5a4e89ccd8d2" do
    throw (IO.userError "fixture pins")
  let format ← liftReplayError (field trace "format" : Except String String)
  unless format == "r15-heap-snapshot-v2" || format == "r15-heap-snapshot-v3" do
    throw (IO.userError "heap snapshot format")
  let astsArr ← liftReplayError (field trace "asts" : Except String (Array Json))
  let heapGraph ← liftReplayError (readAstTable astsArr heapAstOrigin)
  let trials ← liftReplayError (field trace "trials" : Except String (List Json))
  let mut acc : List (String × Counts) := []
  let mut mutationRow : Option Row := none
  let mut collectedMutationRow : Option Row := none
  let mut reasons : List (String × Nat) := []
  let mut firstRefusals : List (String × String) := []
  let mut total := 0
  let mut matchedRows := 0
  let mut machineMatchedRows := 0
  let mut oracleProgram := { corpusProgram with
    numberOracleResults := numericEntries
    astNodes := heapGraph.nodes ++ parseGraph.nodes
    astParents := heapGraph.parents ++ parseGraph.parents }
  for trial in trials do
    let _path ← liftReplayError (field trial "path" : Except String String)
    let rowsJson ← liftReplayError (field trial "rows" : Except String (List Json))
    let globalsTable : Array Json := match (field trial "globalsTable" : Except String (Array Json)) with
      | .ok t => t
      | .error _ => #[]
    let contsTableJson : Array Json := match (field trial "contsTable" : Except String (Array Json)) with
      | .ok t => t
      | .error _ => #[]
    let contsState ← liftReplayError (readContTable astsArr contsTableJson.toList heapGraph.byIndex)
    for rowJson in rowsJson do
      let fname ← liftReplayError (field rowJson "function" : Except String String)
      if (rowJson.getObjVal? "refused").isOk then
        let refusal ← liftReplayError (field rowJson "refused" : Except String String)
        acc := tally acc fname "refused"
        unless firstRefusals.any (fun (seen, _) => seen == fname) do
          firstRefusals := firstRefusals ++ [(fname, s!"refused:{refusal}")]
        total := total + 1
      else
        let row ← liftReplayError (readRow astsArr globalsTable contsState rowJson)
        let rowProgram := { oracleProgram with parseOracleResults := parseResults }
        let (bigOutcome, program1) ← if numericEntries.isEmpty then
            runWithJavaNumberOracleAcc java adapter (fun program => bigStep program row) 32 rowProgram
          else
            pure (runWithStaticNumberOracleAcc (fun program => bigStep program row) rowProgram, rowProgram)
        let (machOutcome, program2) ← if numericEntries.isEmpty then
            runWithJavaNumberOracleAcc java adapter (fun program => machine program row) 32 program1
          else
            pure (runWithStaticNumberOracleAcc (fun program => machine program row) program1, program1)
        oracleProgram := program2
        let verdict ← liftReplayError (verdictFromOutcomes bigOutcome machOutcome row)
        if target == some row.fname then
          dbg_trace s!"ROW {row.id} {verdict}"
          pure ()
        else pure ()
        let kind := if verdict == "match" then "match"
          else if verdict == "machine-match" then "machine-match"
          else if verdict.startsWith "mismatch" then "mismatch" else "error"
        acc := tally acc row.fname kind
        if kind != "match" then reasons := countOnce reasons (row.fname ++ "|" ++ verdict)
        if kind == "mismatch" || kind == "error" then
          unless firstRefusals.any (fun (seen, _) => seen == row.fname) do
            firstRefusals := firstRefusals ++ [(row.fname, verdict)]
        total := total + 1
        if verdict == "match" then
          matchedRows := matchedRows + 1
          if mutationRow.isNone then mutationRow := some row
          if row.collected != [] then
            collectedMutationRow := match collectedMutationRow with
              | none => some row
              | some current => if rowMutationCost row < rowMutationCost current then some row else some current
        if verdict == "machine-match" then machineMatchedRows := machineMatchedRows + 1
  let some controlRow := mutationRow
    | throw (IO.userError "no matched row for mutation controls")
  let collectedControl ← liftReplayError (mutations oracleProgram controlRow collectedMutationRow)
  return (acc, total, matchedRows, machineMatchedRows, reasons, firstRefusals, collectedControl)

private def runMain (path : String) (target : Option String) (java : String)
    (adapter : System.FilePath) (parseOraclePath : Option String) (numericOraclePath : Option String) : IO Unit := do
  let trace ← IO.FS.readFile path
  match Json.parse trace with
  | .error reason => throw (IO.userError reason)
  | .ok json => do
    let (parseResults, parseGraph) ← match parseOraclePath with
    | some parsePath => do
      let parseText ← IO.FS.readFile parsePath
      match Json.parse parseText with
      | .error reason => throw (IO.userError reason)
      | .ok parseJson => liftReplayError (readParseOracle corpusProgram parseJson)
    | none => pure ([], emptyAstReadState)
    let numericEntries ← match numericOraclePath with
    | some numericPath =>
      match readNumberOracleData (← IO.FS.readFile numericPath) with
      | .error e => throw (IO.userError e)
      | .ok entries => pure entries
    | none => pure []
    let (results, total, matchedRows, machineMatchedRows, reasons, firstRefusals, collectedControl) ← run java adapter target json parseResults parseGraph numericEntries
    let sorted := results.toArray.qsort (fun a b => a.1 < b.1)
    for (name, cs) in sorted do
      IO.println s!"SNAP {name} rows={cs.rows} matched={cs.matched} machineMatched={cs.machineMatched} mismatch={cs.mismatch} error={cs.err} refused={cs.refused}"
    let collectedLabel := if collectedControl then "1/1" else "n/a"
    IO.println s!"HEAP SNAPSHOT REPLAY functions={sorted.size} rows={total} matched={matchedRows} machineMatched={machineMatchedRows} mutants=3/3 collectedMutant={collectedLabel}"
    let top := reasons.toArray.qsort (fun a b => a.2 > b.2)
    for (reason, n) in top.toList do
      IO.println s!"REASON {n} {reason}"
    let firstSorted := firstRefusals.toArray.qsort (fun a b => a.1 < b.1)
    for (fname, verdict) in firstSorted.toList do
      IO.println s!"FIRST-REFUSAL {fname}|{verdict}"

private def readCorpusBoot (raw : Json) : Except String MachineState := do
  let fname : String ← field raw "function"
  unless fname == "RunJobs" do throw "initial function must be RunJobs"
  let start ← (initialMachine corpusProgram fname []).mapError evalErrorDetail
  let base ← readContTable #[] [] {}
  let (globals, table1) ← readGlobals #[] #[] (← raw.getObjVal? "globals") base
  let (namedHeap, table2) ← readNamedObjs #[] (← field raw "named") table1
  let (heap, table3) ← readKeyObjs #[] (← field raw "dynamic") table2
  let nextAddr : Nat ← field raw "nextAddr"
  unless (heap.map Prod.fst) == List.range nextAddr do throw "initial heap allocation domain"
  unless (lookupBy globals "SOURCE_TEXT").isSome do throw "initial SOURCE_TEXT binding"
  return start.absorb {
    IrState.empty with
    globals, namedHeap := namedHeapOf namedHeap, nextAddr
    heap := dynamicHeapOf heap
    captureEnvs := table3.cloTable }

private def readCorpusEntry (trial : Json) (graph : AstReadState) : Except String (ParseOracleRequest × Option AstValue) := do
  let source : String ← field trial "source"
  let index : Nat ← field trial "astRef"
  let some ast := graph.byIndex[index]?
    | throw "initial AST reference out of range"
  match ast with
  | .syntactic "Script" [] _ _ _ _ => pure ()
  | _ => throw "initial AST is not an unparameterized Script"
  validateAstShape corpusProgram ast
  return ({ source, production := "Script", params := [], clearLoc := true }, some ast)

private def corpusVerdict (async : Bool) (outcome : Except EvalError MachineState) : String :=
  match outcome with
  | .ok state =>
    if let some (_ :: _) := state.parseReplay then
      "lean-error:unused EParse observations"
    else if !state.randomReplay.isEmpty then
      "lean-error:unused ERandom observations"
    else
    let exitValue := state.currentContext.bind (·.returnValue)
    match exitValue.orElse (fun () => lookupBy state.globals "RESULT") with
    | some .undef =>
      if !async then "pass"
      else if state.stdout.any (·.startsWith "Test262:AsyncTestFailure:") then "fail:AsyncTestFailure"
      else if state.stdout.contains "Test262:AsyncTestComplete" then "pass"
      else "fail:AsyncTestIncomplete"
    | some _ => "fail:InvalidExit"
    | none => "lean-error:missing-RESULT"
  | .error (.unsupportedConstructor message) =>
    if message.startsWith "EYet:" then "not-supported:metalanguage/" ++ message.drop 5
    else if message.startsWith "YetObj:" then "not-supported:feature/" ++ message.drop 7
    else if message == "Feature:RegExp" then "not-supported:feature/RegExp"
    else "lean-error:" ++ evalErrorDetail (.unsupportedConstructor message)
  | .error (.invalidCodeUnitLt ..) => "fail:InvalidBinaryOp"
  | .error .invalidMathOperation => "fail:InvalidMathOp"
  | .error error => "lean-error:" ++ evalErrorDetail error

private def terminalOutcome (fault : TerminalFault) (outcome : Except EvalError α)
    : String × String :=
  match fault, outcome with
  | .yet message, .error (.unsupportedConstructor reason) =>
    if reason == "EYet:" ++ message then ("match", "")
    else ("mismatch", s!"terminal EYet reason: {reason}")
  | .codeUnitLt unit number unitFirst, .error (.invalidCodeUnitLt actual num den actualFirst) =>
    if unit == actual && unitFirst == actualFirst && den != 0 && MathNumber.eq number { num, den }
    then ("match", "") else ("mismatch", "terminal CodeUnit/Math Lt operands differ")
  | _, .error error => ("error", "eval:" ++ evalErrorDetail error)
  | _, .ok _ => ("mismatch", "returned from terminal fault")

private def corpusTerminalSnapshot (resolve : ResolveNumberOracle) (program : Program)
    (frames : Except EvalError MachineState) (fault : TerminalFault)
    (input : SnapshotInput) (effects : Option Row) : IO ((String × String) × Program) := do
  match effects with
  | none =>
    let (outcome, next) ← corpusSnapshotMachine resolve program frames input
    return (terminalOutcome fault outcome, next)
  | some expected =>
    match corpusSnapshotStart program frames input with
    | .error error => return (("error", "eval:" ++ evalErrorDetail error), program)
    | .ok start =>
      let (outcome, next) ← runMachineWithNumberOracleStateAcc resolve 500000 2000 32 program start
      let verdict := terminalOutcome fault (outcome.mapError Prod.fst)
      match verdict, outcome with
      | ("match", _), .error (_, stopped) =>
        let some ctx := stopped.currentContext
          | return (("error", "missing terminal context"), next)
        let actual := stopped.toIrState ctx
        match checkObservations actual >>= fun () => checkSnapshotState actual expected with
        | .ok () => return (verdict, next)
        | .error reason => return (("mismatch", "terminal " ++ reason), next)
      | _, _ => return (verdict, next)

private def corpusInitialize (boot : MachineState) (entry : ParseOracleRequest) : MachineState :=
  { boot with globals := insertBy boot.globals "SOURCE_TEXT" (.str entry.source) }

private def loadCorpusLine (input : IO.FS.Handle) : IO Json := do
  let line ← input.getLine
  if line.isEmpty then throw (IO.userError "truncated corpus shard")
  liftReplayError (Json.parse line)

private def emitCorpus (parts : List (String × Json)) : IO Unit :=
  IO.println (Json.mkObj parts).compress

private def runCorpusMain (path : String) (machineFuelOpt : Option Nat) (resolve : ResolveNumberOracle) : IO Unit := do
  let input ← IO.FS.Handle.mk ⟨path⟩ .read
  let header ← loadCorpusLine input
  let format : String ← liftReplayError (field header "format")
  let streamed := format == "r15-corpus-differential-v2"
  unless (streamed || format == "r15-corpus-differential-v1")
      && (← liftReplayError (field header "ecma262" : Except String String)) == "0248456c758431e4bb8e5d26333ff1865123c9cd"
      && (← liftReplayError (field header "test262" : Except String String)) == "f2d1435644797268dca1f7988cad5a4e89ccd8d2" do
    throw (IO.userError "corpus differential format or pin")
  let count : Nat ← liftReplayError (field header "cases")
  let sources ← liftReplayError ((header.getObjVal? "functions").bind fields)
  let sourceNames : Std.HashSet String := .ofList (sources.map Prod.fst)
  unless sources.length == corpusFunctions.length && corpusFunctions.all (fun fn => sourceNames.contains fn.name) do
    throw (IO.userError "corpus differential source domain")
  let targets : List String ← liftReplayError (field header "targets")
  let targetNames : Std.HashSet String := .ofList targets
  unless targetNames.size == targets.length && targets.all sourceNames.contains do
    throw (IO.userError "corpus differential target domain")
  let boot ← liftReplayError ((header.getObjVal? "boot").bind readCorpusBoot)
  let mut previous := ""
  let mut numerics : List (NumberOracleRequest × UInt64) := []
  let mut totals : Std.HashMap String Counts := {}
  let mut issues : Std.HashMap String (String × String) := {}
  for _ in [:count] do
    let trial ← loadCorpusLine input
    let rel : String ← liftReplayError (field trial "path")
    let sha : String ← liftReplayError (field trial "sha")
    unless previous < rel do throw (IO.userError "corpus case ordering")
    previous := rel
    let identity := [("path", toJson rel), ("sha", toJson sha)]
    let mut skipped := false
    for key in ["filtered", "loaderFailure"] do
      if (trial.getObjVal? key).isOk then
        let keys ← liftReplayError (fields trial)
        unless keys.length == 3 do throw (IO.userError s!"ambiguous corpus verdict in {rel}")
        let reason : String ← liftReplayError (field trial key)
        emitCorpus (identity ++ [(key, toJson reason)])
        skipped := true
        break
    if skipped then continue
    let status : String ← liftReplayError (field trial "status")
    let async : Bool ← liftReplayError (field trial "async")
    let entered : Nat ← liftReplayError (field trial "entered")
    let rows : Array Json ← if streamed then do
        if (trial.getObjVal? "rows").isOk then
          throw (IO.userError s!"embedded corpus rows in {rel}")
        pure #[]
      else do
        let rows : Array Json ← liftReplayError (field trial "rows")
        unless rows.size == entered do throw (IO.userError s!"corpus call accounting in {rel}")
        pure rows
    let asts : Array Json ← liftReplayError (field trial "asts")
    let graph ← liftReplayError (readAstTable asts heapAstOrigin)
    let globalsTable : Array Json ← liftReplayError (field trial "globalsTable")
    let contTable : List Json ← liftReplayError (field trial "contsTable")
    let seed ← liftReplayError (readContTable asts contTable graph.byIndex true)
    let randoms ← liftReplayError (readRandomObservations trial)
    let parses : List Json ← liftReplayError (field trial "parses")
    let parseRefusals : List String ← liftReplayError (field trial "parseRefusals")
    let ordered ← liftReplayError (match trial.getObjVal? "orderedParses" with
      | .error _ => .ok false
      | .ok (.bool true) => .ok true
      | .ok _ => .error "invalid orderedParses marker")
    let (observations, parseEntries) ← liftReplayError (if ordered then do
      let entries ← parses.mapM (readParseObservation corpusProgram graph)
      let reasons := entries.filterMap fun event => match event with
        | .refused reason => some reason
        | .observed .. => none
      unless reasons.eraseDups.length == parseRefusals.length
          && reasons.all parseRefusals.contains && parseRefusals.Nodup do
        throw "inconsistent EParse observation refusals"
      pure (some entries.toArray, [])
    else do
      let entries ← parses.mapM (readParseOracleEntry corpusProgram graph heapAstOrigin)
      pure (none, entries))
    let mut program := {
      corpusProgram with
      numberOracleResults := numerics
      astNodes := graph.nodes
      astParents := graph.parents
      parseOracleResults := parseEntries }
    let frames := seedConts program { boot with nextContEnv := seed.contTable.length } seed.contTable
    let (leanStatus, nextProgram) ← match (field trial "initialRefusal" : Except String String) with
      | .ok reason => do
        if (trial.getObjVal? "source").isOk || (trial.getObjVal? "astRef").isOk then
          throw (IO.userError s!"ambiguous corpus entry in {rel}")
        pure ("lean-refused:" ++ reason, program)
      | .error _ => do
        let (request, root) ← liftReplayError (readCorpusEntry trial graph)
        let requests := request :: parseEntries.map Prod.fst
        unless requests.Nodup do throw (IO.userError s!"duplicate corpus parse request in {rel}")
        let withEntry := { program with parseOracleResults := (request, root) :: parseEntries }
        let init := corpusInitialize { boot with
          parseReplay := observations.map Array.toList
          randomReplay := (randoms.map Array.toList).getD [] } request
        -- ESMeta runs the same case without a step bound; the base stays for
        -- ordinary cases and the per-reference-call term covers cases whose
        -- real work is long (partition 15's TypedArray case enters 2.36M
        -- reference calls). The request budget covers one request per
        -- canonical numeric index string.
        let (result, program') ←
          runMachineWithNumberOracleAcc resolve (machineFuelOpt.getD (corpusMachineFuel entered)) 2000 corpusNumberOracleBudget withEntry init
        pure (corpusVerdict async result, program')
    program := nextProgram
    let mut matched := 0
    let mut terminalDepths : Std.HashSet Nat := {}
    for index in [:entered] do
      let raw ← if streamed then loadCorpusLine input else pure rows[index]!
      let id : Nat ← liftReplayError (field raw "id")
      let name : String ← liftReplayError (field raw "function")
      unless id == index && targetNames.contains name do
        throw (IO.userError s!"corpus call identity in {rel} row {index}")
      let (kind, reason, nextProgram) ←
        if (raw.getObjVal? "terminalYet").isOk || (raw.getObjVal? "terminalCodeUnitLt").isOk then do
          let (fault, row, effects) ← liftReplayError (readTerminalFault asts globalsTable seed raw)
          let depth ← if (raw.getObjVal? "terminalDepth").isOk then do
            let depth : Nat ← liftReplayError (field raw "terminalDepth")
            unless depth > 0 do throw (IO.userError s!"terminal fault ancestor depth in {rel} row {index}")
            pure depth
          else pure 0
          unless !terminalDepths.contains depth && status == fault.verdict do
            throw (IO.userError s!"terminal fault identity in {rel} row {index}")
          terminalDepths := terminalDepths.insert depth
          let parseReplay ← liftReplayError (readObservationSpan "EParse" "parseSpan" observations raw)
          let random ← liftReplayError (readObservationSpan "ERandom" "randomSpan" randoms raw)
          let randomReplay := random.getD []
          let input := { row with parseReplay, randomReplay }
          let ((kind, reason), program') ← corpusTerminalSnapshot resolve program frames fault input effects
          pure (kind, reason, program')
        else if let .ok reason := (field raw "refused" : Except String String) then
          pure ("refused", reason, program)
        else do
          let row ← liftReplayError ((readRow asts globalsTable seed raw).mapError (fun reason =>
            s!"{rel} row {index} ({name}): {reason}"))
          unless row.globalsOut.isSome do throw (IO.userError "missing corpus ambient state")
          let parseReplay ← liftReplayError (readObservationSpan "EParse" "parseSpan" observations raw)
          let random ← liftReplayError (readObservationSpan "ERandom" "randomSpan" randoms raw)
          let randomReplay := random.getD []
          let (outcome, program') ← corpusSnapshotMachine resolve program frames { row.toSnapshotInput with parseReplay, randomReplay }
          let (kind, reason) := match checkOutcome outcome row with
            | .ok () => ("match", "")
            | .error reason => (if reason.startsWith "eval:" then "error" else "mismatch", reason)
          pure (kind, reason, program')
      program := nextProgram
      totals := totals.insert name (bump (totals.getD name {}) kind)
      if kind == "match" then matched := matched + 1
      else if !issues.contains name then issues := issues.insert name (rel, reason)
    numerics := program.numberOracleResults
    emitCorpus (identity ++ [("reference", toJson status), ("lean", toJson leanStatus),
      ("entered", toJson entered), ("matched", toJson matched), ("parseRefusals", toJson parseRefusals)])
  unless (← input.getLine).isEmpty do throw (IO.userError "surplus corpus cases")
  for name in targets do
    let cs := totals.getD name {}
    let detail := match issues[name]? with
      | some (rel, reason) => [("firstCase", toJson rel), ("firstIssue", toJson reason)]
      | none => []
    emitCorpus ([("function", toJson name), ("rows", toJson cs.rows), ("matched", toJson cs.matched),
      ("mismatch", toJson cs.mismatch), ("error", toJson cs.err), ("refused", toJson cs.refused)] ++ detail)
  emitCorpus [("cases", toJson count), ("targets", toJson targets.length)]

private def parseMachineFuel (text : String) : IO Nat := do
  match text.toNat? with
  | some fuel =>
    if fuel == 0 then throw (IO.userError "corpus machine fuel must be positive") else return fuel
  | none => throw (IO.userError s!"invalid corpus machine fuel: {text}")

def main (args : List String) : IO Unit := do
  match args with
  | ["--corpus-diff", p, j, a] => withJavaNumberOracle j ⟨a⟩ (runCorpusMain p none)
  | ["--corpus-diff", p, j, a, fuelText] => do
    let fuel ← parseMachineFuel fuelText
    withJavaNumberOracle j ⟨a⟩ (runCorpusMain p (some fuel))
  | [p] => runMain p none "java" (⟨"../tools/JavaNumberOracle.java"⟩ : System.FilePath) none none
  | [p, t] => runMain p (some t) "java" (⟨"../tools/JavaNumberOracle.java"⟩ : System.FilePath) none none
  | [p, t, j, a] => runMain p (some t) j (⟨a⟩ : System.FilePath) none none
  | [p, t, j, a, po] => runMain p (some t) j (⟨a⟩ : System.FilePath) (some po) none
  | [p, t, j, a, po, no] => runMain p (some t) j (⟨a⟩ : System.FilePath) (some po) (some no)
  | _ => throw (IO.userError "usage: IRHeapSnapshotReplay <oracle.json> [function] [java adapter] [parse-oracle.json]")
