-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f via producer
import EsmetaIRCorpus
import EsmetaIR.Machine
import Lean.Data.Json

open EsmetaIR Lean

private def targets : List (Func × String × Nat) :=
  [(corpusFunc_1984, "72d7d32ed27cd3b72c9615dc70232c63dbeb438ca4a184fd11e8eef0605f2e58", 2),
   (corpusFunc_378, "5fea240e8d57c471b190b3e138066af1dc6a9a884fd5ee746ce2e52b1b593ff7", 2),
   (corpusFunc_1949, "fc47538a70a0123b00008cdf76072df89b503176c12ebb94d468f659ef67ea0a", 2),
   (corpusFunc_781, "8ea9a8b24e7648c34c1ff06587a9383d89da95c97316851c80aa0e333b380392", 2),
   (corpusFunc_2987, "0fa61fa31cf93754f15420c908e38b1909b75c8e195677a06fde598ab79464a5", 14)]

private def sources : List (Func × String) :=
  (targets.map fun (f, sha, _) => (f, sha)) ++
  [(corpusFunc_373, "888a59e309693c1853c2a40692f15929eade7a1354d684b4ce9f90f5b33072ff"),
   (corpusFunc_666, "4f85d0303af44e57562e763134819348e3551ae87e067c5e26d4a80293e91c6e"),
   (corpusFunc_691, "440ec9a92d9bb3dce2d35d677c0441666f554d4560b86214bc121f910130c185"),
   (corpusFunc_1270, "626fb23ac9c12d6e80bd785e80fb50016bbdf4a45cb09521e5da843a5ee507c9"),
   (corpusFunc_1962, "8f7ad03b3bc549ea3a01cc92aa0ec274cf190eb136426dd373be85978b126e96"),
   (corpusFunc_1963, "79060d876da6e742206c9f95075e1a72b89971078c33ddb79af9b538f2c7beba"),
   (corpusFunc_2018, "710d25cd270916bc0388e6decb8fd769e0940ed9d4a45aab37bc0c583ef73675"),
   (corpusFunc_2031, "97f0be6880ce8aee15420ba6c95e235a3d0f7f614d14d3e385b60b8107eb5ad2"),
   (corpusFunc_2216, "a140d0bc49897a9ebc09376fa5eb6e41be6f0170a7b794406ae74f84b73a78b8"),
   (corpusFunc_2827, "2a93f8ecaaa773b6f5e03dc6acb7e5d8d5eab0dd9ea166a5e4c285e969861178"),
   (corpusFunc_2923, "8898ca23e6b91982a3aabd882a13748897db96bcd2cd97556a02397f1fe66182"),
   (corpusFunc_2989, "4cabd9fe68e9c7e21b0d819eb954326ae70e2b2c80daf874bb892dafeb852e37")]

private def program : Program := { funcs := sources.map Prod.fst, grammar := corpusGrammar }

private def aliasTargets : List (Func × String × (Nat × Nat × Nat)) :=
  [(corpusFunc_1936, "1700919125b7aaa47642ab071b0577cc3c6557f92286f2cc660cf536ce1f9383", (1, 1, 0)),
   (corpusFunc_2596, "17c7bfe94760ecf69c2a197e0dcfca67ac0489859e1edb887139e1b1ccfa0c2d", (1, 1, 1)),
   (corpusFunc_2597, "412be6aff4b2336cc5d13907a2d11c1e4021cb81a6c47bf908c15df1e9f000a4", (2, 2, 0)),
   (corpusFunc_2595, "50c17bc95ef42a1f50879e4fa918cd8aa177f6904c8461a96c3b81fd493abf83", (4, 4, 1))]

private def namedTargets : List (Func × String × Nat) :=
  [(corpusFunc_1716, "3265cec3a868b1b215821a20f0a67df05fedbc305b120eab2adebf31abb1cbe0", 1),
   (corpusFunc_1717, "2317b77b4ba38b9a5495aaaa4f749103887a26cc3c5abbad8d41d038ce6f5403", 1),
   (corpusFunc_1820, "c6f43d03181e870e829694c94e97c8beb21762573e578e9a28ca3b814f096931", 1),
   (corpusFunc_2789, "bd6568c6ce3823a3397eb396b399f9341352d9791fe4fa59c6f86a893a682a6f", 1),
   (corpusFunc_2816, "20b5a7a34b548b1043127bf37516beeaad0d4821a16f124f0de440fbb47e7f9e", 3)]

private def field [FromJson α] (json : Json) (key : String) : Except String α :=
  (json.getObjVal? key).bind fromJson?

private partial def readAst (node : Json) : Except String AstValue := do
  let fields ← node.getObjVal? "fields"
  let name ← field fields "name"
  match (← field node "tag" : String) with
  | "Lexical" => return .lexical name (← field fields "str") none
  | "Syntactic" =>
    let slots : List Json ← field fields "children"
    let children ← slots.mapM fun slot => do
      match (← field slot "tag" : String) with
      | "None" => pure none
      | "Some" => some <$> readAst (← slot.getObjVal? "value")
      | _ => throw "invalid AST slot"
    return .syntactic name (← field fields "args") (← field fields "rhsIdx") children none none
  | _ => throw "invalid AST node"

private partial def writeAst : AstValue → Json
  | .lexical name text _ => Json.mkObj [
      ("tag", toJson "Lexical"), ("fields", Json.mkObj [("name", toJson name), ("str", toJson text)])]
  | .syntactic name args rhsIdx children _ _ =>
    let children := children.map fun
      | none => Json.mkObj [("tag", toJson "None")]
      | some ast => Json.mkObj [("tag", toJson "Some"), ("value", writeAst ast)]
    Json.mkObj [("tag", toJson "Syntactic"), ("fields", Json.mkObj [
      ("name", toJson name), ("args", toJson args), ("rhsIdx", toJson rhsIdx), ("children", toJson children)])]

private def fields (json : Json) : Except String (List (String × Json)) := do
  match json with
  | .obj tree => return (tree.fold (fun acc key value => (key, value) :: acc) []).reverse
  | _ => throw "expected JSON object"

private def readValue (json : Json) : Except String Value := do
  match ← fields json with
  | [("ast", ast)] => .ast <$> readAst ast
  | [("addr", v)] => .addr <$> v.getNat?
  | [("namedAddr", v)] => .namedAddr <$> v.getStr?
  | [("str", v)] => .str <$> v.getStr?
  | [("enum", v)] => .enum <$> v.getStr?
  | [("bool", v)] => .bool <$> v.getBool?
  | [("number", v)] => do
    let bits ← v.getNat?
    unless bits < 2^64 do throw "invalid binary64"
    return .number (binary64Float (UInt64.ofNat bits))
  | [("bigint", v)] => .bigint <$> v.getInt?
  | [("math", v)] => do
    let (num, den) ← (fromJson? v : Except String (Int × Int))
    unless den > 0 do throw "invalid math denominator"
    return .math { num, den }
  | [("infinity", v)] => .infinity <$> v.getBool?
  | [("codeUnit", v)] => do
    let n ← v.getNat?
    unless n < 65536 do throw "invalid code unit"
    return .codeUnit n
  | [("undef", .bool true)] => return .undef
  | [("null", .bool true)] => return .null
  | _ => throw "invalid heap value"

private def readObj (json : Json) : Except String Obj := do
  match ← fields json with
  | [("list", .arr vs)] => .list <$> vs.toList.mapM readValue
  | [("fields", entries), ("record", .str name)] =>
    .record name <$> (← fields entries).mapM (fun (key, v) => do return (key, ← readValue v))
  | [("map", .arr pairs)] =>
    .map <$> pairs.toList.mapM (fun pair => do
      let (key, value) ← (fromJson? pair : Except String (Json × Json))
      return (← readValue key, ← readValue value))
  | _ => throw "invalid heap object"

private def writeValue (v : Value) : Except String Json := do
  let entry ← match v with
    | .ast ast => pure ("ast", writeAst ast)
    | .addr n => pure ("addr", toJson n)
    | .namedAddr name => pure ("namedAddr", toJson name)
    | .str s => pure ("str", toJson s)
    | .enum s => pure ("enum", toJson s)
    | .bool b => pure ("bool", toJson b)
    | .undef => pure ("undef", toJson true)
    | .null => pure ("null", toJson true)
    | .number x => pure ("number", toJson (floatBinary64 x).toNat)
    | .bigint n => pure ("bigint", toJson n)
    | .math x =>
      if x.den <= 0 then throw "invalid runtime math denominator"
      else
        let g := Int.ofNat (Int.gcd x.num x.den)
        pure ("math", toJson (x.num / g, x.den / g))
    | .infinity b => pure ("infinity", toJson b)
    | .codeUnit n => pure ("codeUnit", toJson n)
    | _ => throw "unsupported replay output value"
  return Json.mkObj [entry]

private def writeObj (obj : Obj) : Except String Json := do
  match obj with
  | .list vs => return Json.mkObj [("list", toJson (← vs.mapM writeValue))]
  | .record name entries =>
    let fs ← entries.mapM fun (key, v) => do return (key, ← writeValue v)
    return Json.mkObj [("fields", Json.mkObj fs), ("record", toJson name)]
  | .map pairs =>
    let ps ← pairs.mapM fun (key, v) => do return (← writeValue key, ← writeValue v)
    return Json.mkObj [("map", toJson ps)]
  | .yet _ _ => throw "unsupported replay output object"

private def sameValue (actual expected : Value) : Except String Bool := do
  match actual, expected with
  | .ast a, .ast b => return writeAst a == writeAst b
  | _, _ => return scalarValueEq actual expected

private def sameObj (actual expected : Obj) : Except String Bool :=
  (· == ·) <$> writeObj actual <*> writeObj expected

private structure Row where
  fname : String
  args : List Value
  nextAddr : Nat
  afterAddr : Nat
  result : Value
  prior : List (Nat × Obj)
  expected : List (Nat × Json)
  namedPrior : List (String × Obj)
  namedExpected : List (String × Json)

private def objValues : Obj → List Value
  | .record _ entries => entries.map Prod.snd
  | .list vs => vs
  | .map pairs => pairs.flatMap fun (k, v) => [k, v]
  | .yet _ _ => []

private def inside (keys : List Nat) (names : List String) : Value → Bool
  | .addr n => keys.contains n
  | .namedAddr name => names.contains name
  | _ => true

private def readRow (aliases : Bool) (json : Json) (named := false) (snapshot := false) : Except String Row := do
  let fname ← field json "function"
  let args : List Json ← field json "args"
  let args ← args.mapM readValue
  let nextAddr ← field json "nextAddr"
  let afterAddr ← field json "afterAddr"
  let result ← if named then (json.getObjVal? "result").bind readValue
    else if aliases then Value.bool <$> field json "returnedBool"
    else Value.addr <$> field json "returnedAddr"
  let rawPrior : List (Nat × Json) ← field json "before"
  let expected : List (Nat × Json) ← field json "after"
  let prior ← rawPrior.mapM fun (k, obj) => do return (k, ← readObj obj)
  let rawNamed : List (String × Json) ← if named then field json "namedBefore" else pure []
  let namedExpected : List (String × Json) ← if named then field json "namedAfter" else pure []
  let namedPrior ← rawNamed.mapM fun (k, obj) => do return (k, ← readObj obj)
  let names := namedPrior.map Prod.fst
  let keys := prior.map Prod.fst
  let finalKeys := expected.map Prod.fst
  unless keys.length == keys.eraseDups.length && keys.all (· < nextAddr)
      && nextAddr ≤ afterAddr && finalKeys == keys ++ (List.range (afterAddr - nextAddr)).map (nextAddr + ·)
      && names.length == names.eraseDups.length && namedExpected.map Prod.fst == names
      && inside finalKeys names result && (snapshot || if named then !names.isEmpty else !keys.isEmpty) do
    throw "reference heap domain"
  let beforeValues := args ++ prior.flatMap (objValues ∘ Prod.snd) ++ namedPrior.flatMap (objValues ∘ Prod.snd)
  let afterObjs ← ((expected.map Prod.snd) ++ (namedExpected.map Prod.snd)).mapM readObj
  unless beforeValues.all (inside keys names) && (afterObjs.flatMap objValues).all (inside finalKeys names) do
    throw "dangling reference address"
  return ⟨fname, args, nextAddr, afterAddr, result, prior, expected, namedPrior, namedExpected⟩

private abbrev Replay := Program → IrState → Row → Except EvalError (IrState × Value)

private def bigStep : Replay := fun p initial row => do
  let some fn := p.lookupFunc row.fname | throw (.missingFunction row.fname)
  let (st, _) ← invokeFunction p 1000 initial fn [] row.args (.temp 0)
  let some result := st.lookupLocal "%0" | throw .missingReturn
  return (st, result)

private def machine : Replay := fun p initial row => do
  let start ← initialMachine p row.fname row.args
  let end_ ← runMachine 1000 1000 p (start.absorb initial)
  let some ctx := end_.currentContext | throw .missingReturn
  let some result := ctx.returnValue | throw .missingReturn
  return (end_.toIrState ctx, result)

private def check (p : Program) (globals : List (String × Value)) (replay : Replay) (row : Row) :
    Except String Unit := do
  let initial := { IrState.empty with
    globals := globals
    heap := dynamicHeapOf row.prior
    namedHeap := namedHeapOf row.namedPrior
    nextAddr := row.nextAddr }
  let (st, result) ← (replay p initial row).mapError reprStr
  unless ← sameValue result row.result do
    throw (if row.result.heapAddress?.isSome then "returned address" else "returned value")
  unless st.globals.length == globals.length && globals.all (fun (k, v) =>
      (st.lookupGlobal k).any (scalarValueEq v)) && st.stdout.isEmpty do throw "ambient effects"
  unless st.nextAddr == row.afterAddr && st.heapSize == row.expected.length do
    throw "allocation domain"
  for (addr, expected) in row.expected do
    let some obj := st.lookupHeap addr | throw "missing heap cell"
    unless ← sameObj obj (← readObj expected) do throw s!"heap contents at {addr}"
  unless st.namedHeapSize == row.namedExpected.length do throw "named heap domain"
  for (name, expected) in row.namedExpected do
    let some obj := st.lookupAddress (.named name) | throw "missing named cell"
    unless ← sameObj obj (← readObj expected) do throw s!"named heap contents at {name}"

private def requireRefusal (reason : String) (verdict : Except String Unit) : Except String Unit :=
  match verdict with
  | .error why => unless why.startsWith reason do throw s!"expected {reason}, got {why}"
  | .ok _ => throw s!"accepted mutation: {reason}"

private def mutations (globals : List (String × Value)) (rows : List Row) : Except String Unit := do
  let some loop := rows.find? (fun r => r.fname == corpusFunc_781.name &&
    r.prior.any (fun (_, obj) => (objValues obj).any (scalarValueEq (.str "await"))))
    | throw "missing nonempty labels witness"
  let some append := rows.find? (fun r => r.fname == corpusFunc_2987.name &&
    r.prior.any (fun (_, obj) => !(objValues obj).isEmpty))
    | throw "missing nonempty append witness"
  let omitAppend := { program with funcs := program.funcs.entries.map fun fn =>
    if fn.name == corpusFunc_2987.name then { fn with body := .return_ (.ref (.var (.name "to"))) } else fn }
  let emptyLabels := { loop with prior := loop.prior.map (fun (k, _) => (k, .list [])) }
  let some other := append.prior.find? (fun (k, _) => !scalarValueEq (.addr k) append.result)
    | throw "missing distinct input address"
  for replay in [bigStep, machine] do
    requireRefusal "returned address" (check program globals replay emptyLabels)
    requireRefusal "heap contents" (check omitAppend globals replay append)
    requireRefusal "returned address"
      (check program globals replay { append with result := .addr other.1 })

private def run (trace : Json) : Except String (List (String × Nat)) := do
  unless (← field trace "ecma262" : String) == "0248456c758431e4bb8e5d26333ff1865123c9cd"
      && (← field trace "sourceSha" : String) == "11c2df59b7b1568e69cde6684a56cc5f9a5ead8a9a1ed1e90e15b8f75c7c4f78" do
    throw "fixture identity"
  unless (← trace.getObjVal? "functions") == Json.mkObj (sources.map fun (f, sha) => (f.name, toJson sha)) do
    throw "function identity"
  let globals ← (← fields (← trace.getObjVal? "globals")).mapM fun (key, v) =>
    do return (key, ← readValue v)
  unless globals.length == 2 && [("Null", .str "Null"), ("Undefined", .str "Undefined")].all
      (fun (k, v) => (lookupBy globals k).any (scalarValueEq v)) do throw "unexpected type globals"
  let jsonRows : List Json ← field trace "rows"
  let rows ← jsonRows.mapM (readRow false ·)
  let counts ← targets.mapM fun (fn, _, n) => do
    let count := (rows.filter fun row => row.fname == fn.name).length
    if count == n then pure (fn.name, count) else throw s!"call count for {fn.name}"
  unless rows.length == (counts.map Prod.snd).foldl (· + ·) 0 do throw "unexpected function"
  for row in rows do
    for (name, replay) in [("big-step", bigStep), ("machine", machine)] do
      (check program globals replay row).mapError (fun why => s!"{row.fname} #{row.nextAddr} {name}: {why}")
  mutations globals rows
  return counts

private def aliasShape (row : Row) : Except String Nat := do
  let symbol := Json.mkObj [("record", toJson "Symbol"),
    ("fields", Json.mkObj [("Description", Json.mkObj [("undef", toJson true)])])]
  for (_, obj) in row.prior do
    unless (← writeObj obj) == symbol do throw "expected identical symbol contents"
  unless row.nextAddr == row.afterAddr && row.expected.all (fun (_, obj) => obj == symbol) do
    throw "unexpected symbol heap effects"
  match row.args with
  | [.addr a, .addr b] =>
    if a == b && row.prior.length == 1 then return 0
    else if a != b && row.prior.length == 2 then return 1
    else throw "unexpected symbol cell count"
  | [.addr _, .bool true] =>
    if row.prior.length == 1 then return 2 else throw "unexpected symbol cell count"
  | _ => throw "invalid comparison arguments"

private def aliasMutations (p : Program) (witnesses : List (Nat × Row)) : Except String Unit := do
  let some (_, same) := witnesses.find? (fun (s, r) => s == 0 && r.fname == corpusFunc_2596.name)
    | throw "missing SameValue shared address"
  let some (_, distinct) := witnesses.find? (fun (s, r) => s == 1 && r.fname == corpusFunc_2596.name)
    | throw "missing SameValue distinct addresses"
  let some (_, mixed) := witnesses.find? (fun (s, r) => s == 2 && r.fname == corpusFunc_2595.name)
    | throw "missing SameType mixed types"
  let split := { same with args := distinct.args, prior := distinct.prior, expected := distinct.expected }
  let merge := { distinct with args := same.args, prior := same.prior, expected := same.expected }
  let constant := { p with funcs := p.funcs.entries.map fun fn =>
    if fn.name == corpusFunc_2595.name then { fn with body := .return_ (.bool true) } else fn }
  for replay in [bigStep, machine] do
    requireRefusal "returned value" (check p [] replay split)
    requireRefusal "returned value" (check p [] replay merge)
    requireRefusal "returned value" (check constant [] replay mixed)

private def runAlias (trace : Json) : Except String (List (String × Nat)) := do
  unless (← field trace "ecma262" : String) == "0248456c758431e4bb8e5d26333ff1865123c9cd"
      && (← field trace "sourceSha" : String) == "d2a11a9209321a683bc5d1b0f43d3f5e6b40bd39cdb5f64841798abe0c972d36" do
    throw "fixture identity"
  unless (← trace.getObjVal? "functions") == Json.mkObj (aliasTargets.map fun (f, sha, _) => (f.name, toJson sha)) do
    throw "function identity"
  unless (← trace.getObjVal? "globals") == Json.mkObj [] do throw "unexpected type globals"
  let jsonRows : List Json ← field trace "rows"
  let rows ← jsonRows.mapM (readRow true ·)
  let witnesses ← rows.mapM fun row => do return (← aliasShape row, row)
  let counts ← aliasTargets.mapM fun (fn, _, (same, distinct, mixed)) => do
    let seen := (witnesses.filter fun (_, row) => row.fname == fn.name).map Prod.fst
    unless ([0, 1, 2].map fun i => (seen.filter (· == i)).length) == [same, distinct, mixed] do
      throw s!"call shape counts for {fn.name}"
    return (fn.name, seen.length)
  unless rows.length == (counts.map Prod.snd).foldl (· + ·) 0 do throw "unexpected function"
  let p := { Program.empty with funcs := aliasTargets.map (fun (f, _, _) => f) }
  for row in rows do
    for (name, replay) in [("big-step", bigStep), ("machine", machine)] do
      (check p [] replay row).mapError (fun why => s!"{row.fname} #{row.nextAddr} {name}: {why}")
  aliasMutations p witnesses
  return counts

private def namedNames : List String :=
  ["INTRINSICS.Symbol.iterator", "INTRINSICS.Symbol.toStringTag"]

private def namedMutations (p : Program) (rows : List Row) : Except String Unit := do
  let some unwrap := rows.find? (·.fname == corpusFunc_2816.name) | throw "missing unwrap witness"
  let descRows := rows.filter (·.fname == corpusFunc_2789.name)
  let [desc, other] := descRows | throw "missing description witnesses"
  let [(name, _)] := desc.namedPrior | throw "missing named input cell"
  let [(_, otherObj)] := other.namedPrior | throw "missing alternate named input cell"
  let misdirected := { desc with namedPrior := [(name, otherObj)] }
  let dropped : Inst := .seq
    [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))]
  let dropIdentity := { p with funcs := p.funcs.entries.map fun fn =>
    if fn.name == corpusFunc_2816.name then { fn with body := dropped } else fn }
  for replay in [bigStep, machine] do
    requireRefusal "EsmetaIR.EvalError.infrastructureFailure \"typeCheck.dangling-heap-address\""
      (check p [] replay { unwrap with namedPrior := [] })
    requireRefusal "returned value" (check p [] replay misdirected)
    requireRefusal "heap contents" (check dropIdentity [] replay unwrap)

private def runNamed (trace : Json) : Except String (List (String × Nat)) := do
  unless (← field trace "ecma262" : String) == "0248456c758431e4bb8e5d26333ff1865123c9cd"
      && (← field trace "sourceSha" : String) == "7b323077bfc4d22eb71b96ffc9c962c8727819b43ea721d6e04c4e7022a06f0c" do
    throw "fixture identity"
  let expected := (namedTargets.map fun (fn, sha, _) => (fn.name, toJson sha)) ++
    [(corpusFunc_2216.name, toJson "a140d0bc49897a9ebc09376fa5eb6e41be6f0170a7b794406ae74f84b73a78b8")]
  unless (← trace.getObjVal? "functions") == Json.mkObj expected do throw "function identity"
  unless (← trace.getObjVal? "globals") == Json.mkObj [] do throw "unexpected type globals"
  let jsonRows : List Json ← field trace "rows"
  let rows ← jsonRows.mapM (readRow false · true)
  let counts ← namedTargets.mapM fun (fn, _, perName) => do
    for name in namedNames do
      let selected := rows.filter fun r => r.fname == fn.name && r.args.head?.any (scalarValueEq (.namedAddr name))
      unless selected.length == perName && selected.all (fun r => r.namedPrior.map Prod.fst == [name]) do
        throw s!"call counts for {fn.name} with {name}"
    return (fn.name, perName * namedNames.length)
  unless rows.length == (counts.map Prod.snd).foldl (· + ·) 0 do throw "unexpected function or receiver"
  let p := { Program.empty with funcs := corpusFunc_2216 :: namedTargets.map (fun (fn, _, _) => fn) }
  for row in rows do
    for (name, replay) in [("big-step", bigStep), ("machine", machine)] do
      (check p [] replay row).mapError (fun why => s!"{row.fname} #{row.nextAddr} {name}: {why}")
  namedMutations p rows
  return counts

def main (args : List String) : IO Unit := do
  let (path, replay, mode) ← match args with
    | [path] => pure (path, run, "INPUT")
    | [path, "alias"] => pure (path, runAlias, "ALIAS")
    | [path, "named"] => pure (path, runNamed, "NAMED")
    | _ => throw (IO.userError "usage: IRHeapInputReplay <oracle.json> [alias|named]")
  let trace ← IO.FS.readFile path
  match (Json.parse trace).bind replay with
  | .error reason => throw (IO.userError reason)
  | .ok results =>
    for (name, n) in results do IO.println s!"EXECUTABLE {name} big-step={n} machine={n}"
    IO.println s!"HEAP {mode} REPLAY mutants=6/6"
