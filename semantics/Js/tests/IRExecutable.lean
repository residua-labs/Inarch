-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f via producer
import EsmetaIRCorpus
import EsmetaIR.Machine

open EsmetaIR

private structure Scope where
  rows : List (Func × String)
  interpreterTrials : Nat
  test262Trials : Nat
  floatConversionRefusals : List (String × List Nat) := []
  exhaustiveBinaryDigits : Bool := false

private def baseline : Scope := {
  rows := [
    (corpusFunc_1915, "def6d3c4e983a658ce3842ad862cdcb5c0baa1ae448e481e268e7d32b523d728"),
    (corpusFunc_2230, "a8426d0b8650f316d5a21c8827671ac2748763899557a0d29eadc2b7d53ad830"),
    (corpusFunc_738, "891c8a729c55a23ec59e254af731e048549be4453b1941235df99f70a3ce29e3"),
    (corpusFunc_2820, "c448f7199d5a5b2ce9b030de2e06f594ecab46146eb2751d3e6f2249011ffc8c")]
  interpreterTrials := 46
  test262Trials := 11
}

private def comparisons : Scope := {
  rows := [
    (corpusFunc_287, "2aa7e17d7b4bdfff9ea02815ff0e46cadbc153197212fa5829932ca0072209fc"),
    (corpusFunc_290, "8773a54f9cc655f0dd29a21ec0cbc40d50925273fb2fb57d6fd2849509ac5ee5"),
    (corpusFunc_2224, "068282160051119fd1e23dadc80c8c1e96798eba7f0dfd36a205237394c9a4f9"),
    (corpusFunc_2231, "aceabace4bcf64805ec1a1fbea7b0d711fe336811f59d9347791ad7175e8b7f4")]
  interpreterTrials := 0
  test262Trials := 6
}

private def arithmetic : Scope := {
  rows := [
    (corpusFunc_281, "c134a047d51d38d3125c62af433484bc500f19ade541eebb5e8b277aed86f452"),
    (corpusFunc_283, "121a0a1d57ed9936a39159ae7746f3b8634eeeca9d1e08804b9cac860e628482"),
    (corpusFunc_289, "fa4f64bea60d4bc6ac5f862cb246f6809d37ec2f5a4d365145b2b662844af20d"),
    (corpusFunc_291, "ec49f279f8a02c9cb25669ffa72efad3b0080f03f0cb70cbf46f0d3c9b021524"),
    (corpusFunc_293, "fb0eacda0368234bdb882a6c35979654bff507746d32503b9542711e0a5a8f80"),
    (corpusFunc_294, "d9ae5c77ed3e5d0b8683605da0a4eb02cfbb5074f1f33c4b8c8f8e0ef740e030"),
    (corpusFunc_296, "c58e1a0afa8e6071b0a55d0f118a8745826ac8048cb08e43aba5070a8fcf7494"),
    (corpusFunc_2223, "520343a3948be72f2f3d302fef77bf49239622a2d3750c54123b33b7a8c02095"),
    (corpusFunc_2228, "382666be811ed1139d257ee475df210211a73a8eb1ee43e7738635152c967a46"),
    (corpusFunc_2235, "9bc84a3f7c04f9fbfbb855b2f460fcab4bc1c13f7a7b2cebbf72e468d0e55598")]
  interpreterTrials := 0
  test262Trials := 16
  floatConversionRefusals :=
    [("division/S11.5.2_A4_T2.js", [0, 2, 5, 9]),
     ("division/S11.5.2_A4_T9.js", [0, 2, 3, 5, 7, 9, 10]),
     ("multiplication/S11.5.1_A4_T2.js", [0, 2, 5, 9, 10, 11])].map fun (file, ordinals) =>
      ("tests/test262/test/language/expressions/" ++ file, ordinals)
}

private def binaryDigits : Scope := {
  rows := [
    (corpusFunc_299, "2c281a68ade4ecaeaf19363c7275669899da0f518c4f55c0de04d380cd6d683e"),
    (corpusFunc_300, "bf4281a00fcfda940eca050f443758a81f0ce699faf1b661b8e9fca5996e49ff"),
    (corpusFunc_301, "810a829b589ee0acd7798847b53437c046c596aaa52dd0b1796e0d8214c350b9")]
  interpreterTrials := 0
  test262Trials := 4
  exhaustiveBinaryDigits := true
}

private def pinnedHeader (scope : Scope) : List String :=
  "test262\tf2d1435644797268dca1f7988cad5a4e89ccd8d2" ::
    scope.rows.map (fun (func, sha) => s!"function\t{func.name}\t{sha}")

private structure Call where
  name : String
  arguments : List String
  outcome : String

private structure Trial where
  source : String
  status : String
  calls : List Call

private def parseCalls (names : List String) (source : String) : List String → Nat → Except String (List Call)
  | [], _ => pure []
  | row :: rest, index => do
    let ["call", trial, ordinal, name, args, outcome] := row.splitOn "\t"
      | throw "malformed-call"
    unless trial == source && ordinal == toString index do throw "call-identity"
    unless names.contains name do throw "unknown-function"
    let call : Call := ⟨name, args.splitOn ";", outcome⟩
    return call :: (← parseCalls names source rest (index + 1))

private def parseTrials (names : List String) : Nat → List String → Except String (List Trial)
  | _, [] => pure []
  | 0, _ => throw "trial-count"
  | fuel + 1, row :: rest => do
    let ["trial", source, sha, status, count] := row.splitOn "\t" | throw "malformed-trial"
    unless sha.length == 64 do throw "trial-source-sha"
    let some count := count.toNat? | throw "call-count"
    unless count ≤ rest.length do throw "call-count"
    let calls ← parseCalls names source (rest.take count) 0
    let trials ← parseTrials names fuel (rest.drop count)
    if trials.any (·.source == source) then throw "duplicate-trial"
    return ⟨source, status, calls⟩ :: trials

private def parseTrace (scope : Scope) (rows : List String) : Except String (List Trial) := do
  let header := pinnedHeader scope
  unless rows.take header.length == header do throw "function-source-sha"
  let names := scope.rows.map (·.1.name)
  let trials ← parseTrials names (scope.interpreterTrials + scope.test262Trials) (rows.drop header.length)
  unless (trials.filter (·.source.startsWith "tests/ir/")).length == scope.interpreterTrials &&
      (trials.filter (·.source.startsWith "tests/test262/test/")).length == scope.test262Trials do
    throw "trial-count"
  return trials

private def parseBool : String → Except String Bool
  | "true" => pure true
  | "false" => pure false
  | _ => throw "invalid-bool"

-- Producer codec: ast: then S<len>,<name><rhs>,<argLen>,<bits><childLen>, and N or P,
-- or L<len>,<name><textLen>,<text>. Branch before splitOn ":".
private def astForbidden (c : Char) : Bool :=
  c == ';' || c == '\\' || c == '\n' || c == '\t' || c == '\r' || c.toNat > 127

private def astText (s : String) : Bool :=
  let rec go (fuel : Nat) (rest : String) : Bool :=
    match fuel with
    | 0 => rest.isEmpty
    | fuel + 1 =>
      if rest.isEmpty then true
      else if astForbidden rest.front then false
      else go fuel (rest.drop 1)
  go s.length s

private def parseDecimalComma (s : String) : Except String (Nat × String) :=
  let rec go (fuel : Nat) (rest : String) (acc : Nat) (any : Bool) : Except String (Nat × String) :=
    match fuel with
    | 0 => .error "ast-length"
    | fuel + 1 =>
      if rest.isEmpty then .error "ast-truncated"
      else
        let c := rest.front
        let rest := rest.drop 1
        if c == ',' then
          if any then .ok (acc, rest) else .error "ast-length"
        else if '0' ≤ c && c ≤ '9' then
          go fuel rest (acc * 10 + (c.toNat - '0'.toNat)) true
        else .error "ast-length"
  go 8 s 0 false

private def takeChars (count : Nat) (s : String) : Except String (String × String) :=
  let rec go (left : Nat) (rest : String) (acc : String) : Except String (String × String) :=
    match left with
    | 0 => .ok (acc, rest)
    | left + 1 =>
      if rest.isEmpty then .error "ast-truncated"
      else go left (rest.drop 1) (acc.push rest.front)
  go count s ""

private def parseBits (count : Nat) (s : String) : Except String (List Bool × String) :=
  let rec go (left : Nat) (rest : String) (acc : List Bool) : Except String (List Bool × String) :=
    match left with
    | 0 => .ok (acc.reverse, rest)
    | left + 1 =>
      if rest.isEmpty then .error "ast-truncated"
      else
        match rest.front with
        | '0' => go left (rest.drop 1) (false :: acc)
        | '1' => go left (rest.drop 1) (true :: acc)
        | _ => .error "ast-bit"
  go count s []

mutual
private partial def parseAstNode (s : String) : Except String (Expr × String) := do
  if s.isEmpty then throw "ast-truncated"
  let tag := s.front
  let rest := s.drop 1
  if tag == 'S' then
    let (nameLen, rest) ← parseDecimalComma rest
    let (name, rest) ← takeChars nameLen rest
    let (rhsIdx, rest) ← parseDecimalComma rest
    let (argLen, rest) ← parseDecimalComma rest
    let (bits, rest) ← parseBits argLen rest
    let (childLen, rest) ← parseDecimalComma rest
    let (children, rest) ← parseAstSlots childLen rest
    return (.syntactic name bits rhsIdx children none, rest)
  else if tag == 'L' then
    let (nameLen, rest) ← parseDecimalComma rest
    let (name, rest) ← takeChars nameLen rest
    let (textLen, rest) ← parseDecimalComma rest
    let (text, rest) ← takeChars textLen rest
    return (.lexical name (.str text), rest)
  else throw "ast-tag"

private partial def parseAstSlots (count : Nat) (s : String) :
    Except String (List (Option Expr) × String) := do
  if count = 0 then
    return ([], s)
  else if s.isEmpty then
    throw "ast-truncated"
  else
    let tag := s.front
    if tag == 'N' then
      let (tail, rest) ← parseAstSlots (count - 1) (s.drop 1)
      return (none :: tail, rest)
    else if tag == 'P' then
      let (child, rest) ← parseAstNode (s.drop 1)
      let (tail, rest) ← parseAstSlots (count - 1) rest
      return (some child :: tail, rest)
    else throw "ast-slot"
end

private def argument (encoded : String) : Except String Expr := do
  -- `ast:` payloads contain commas, so this branch has to run before `splitOn ":"`.
  if encoded.startsWith "ast:" then
    unless astText encoded do throw "ast-separator"
    let (expr, rest) ← parseAstNode (encoded.drop 4)
    unless rest.isEmpty do throw "ast-trailer"
    return expr
  else
    match encoded.splitOn ":" with
    | ["number", text] =>
      let some bits := text.toNat? | throw "invalid-binary64"
      unless bits < 2^64 do throw "invalid-binary64"
      return .number (binary64Float (UInt64.ofNat bits))
    | ["bool", text] => return .bool (← parseBool text)
    | ["undefined"] => pure .undef
    | ["null"] => pure .null
    | ["string", text] =>
      if text.isEmpty then return .str ""
      let chars ← (text.splitOn ",").mapM fun code => do
        let some number := code.toNat? | throw "invalid-code-point"
        if number > 0x10ffff || (0xd800 ≤ number && number ≤ 0xdfff) then
          throw "invalid-code-point"
        return Char.ofNat number
      return .str (String.mk chars)
    | ["record", name, hasCall] =>
      return .record name (if ← parseBool hasCall then [("Call", .undef)] else [])
    | [kind, text] =>
      unless kind == "bigint" || kind == "math-int" do throw s!"unsupported-observation {encoded}"
      let digits := if text.startsWith "-" then text.drop 1 else text
      let some magnitude := digits.toNat? | throw s!"invalid-{kind}"
      let value := if text.startsWith "-" then -(Int.ofNat magnitude) else Int.ofNat magnitude
      return if kind == "bigint" then .bigint value else .math (.ofInt value)
    | _ => throw s!"unsupported-observation {encoded}"

private def localRef (name : String) : Expr := .ref (.var (.name name))

private def caller (name : String) (args : List Expr) : Inst :=
  .seq [.call (.name "result") (.clo name []) args, .return_ (localRef "result")]

private def bigStep (program : Program) (body : Inst) : Except EvalError Value := do
  let (state, _) ← evalInst program 1000 IrState.empty body
  let some value := state.returnValue | throw .missingReturn
  return value

private def machine (program : Program) (body : Inst) : Except EvalError Value := do
  let wrapper : Func := {
    main := false, kind := .aux, name := "R15ExecutableReplay", params := [], retTy := .surface "Value",
    body := body }
  let state ← runMachineFunction 1000 1000 { program with funcs := wrapper :: program.funcs.entries }
    wrapper.name []
  let some value := state.currentContext.bind (·.returnValue) | throw .missingReturn
  return value

private def outcome : Except EvalError Value → String
  | .ok (.bool value) => s!"return:bool:{value}"
  | .ok (.bigint value) => s!"return:bigint:{value}"
  | .ok (.number value) => s!"return:number:{floatBinary64 value}"
  | .ok (.math value) =>
    if value.isInteger then s!"return:math-int:{value.truncToInt}" else "unrepresented-return"
  | .ok _ => "unrepresented-return"
  | .error error => s!"lean-error:{repr error}"

private def compareCall (program : Program) (evaluate : Program → Inst → Except EvalError Value)
    (call : Call) : Except String Unit := do
  let args ← call.arguments.mapM argument
  let actual := outcome (evaluate program (caller call.name args))
  unless actual == call.outcome do
    throw s!"outcome {call.name} [{String.intercalate ";" call.arguments}] expected {call.outcome} got {actual}"

private def conversionRefusals (scope : Scope) (trial : Trial) : List Nat :=
  (scope.floatConversionRefusals.lookup trial.source).getD []

private def checkConversionRefusal (program : Program)
    (evaluate : Program → Inst → Except EvalError Value) (call : Call) : Except String Unit := do
  unless (call.name == "Number::divide" || call.name == "Number::multiply") &&
      call.outcome.startsWith "return:number:" do
    throw "unexpected-float-conversion-call"
  let args ← call.arguments.mapM argument
  let result := evaluate program (caller call.name args)
  match result with
  | .error (.unsupportedConstructor "COp.ToMath.from-float") => pure ()
  | _ => throw s!"float-conversion-refusal {call.name} got {outcome result}"

private def checkTrial (program : Program) (scope : Scope) (trial : Trial) : Except String Unit := do
  unless trial.status == "pass" || trial.status.startsWith "not-supported:" ||
      trial.status.startsWith "filtered:" do throw s!"oracle {trial.status}"
  let refused := conversionRefusals scope trial
  unless refused.all (· < trial.calls.length) do throw "missing-float-conversion-call"
  for (ordinal, call) in trial.calls.enum do
    let check := if refused.contains ordinal then checkConversionRefusal else compareCall
    check program bigStep call
    check program machine call

private def checked {α : Type} (result : Except String α) : IO α :=
  match result with
  | .ok value => pure value
  | .error reason => throw (IO.userError reason)

private def requireRefusal {α : Type} (label expectedStart : String) (result : Except String α) : IO Unit := do
  match result with
  | .error reason =>
    unless reason.startsWith expectedStart do throw (IO.userError s!"{label}: unexpected refusal {reason}")
  | .ok _ => throw (IO.userError s!"{label}: mutant accepted")
  IO.println s!"MUTANT REFUSED {label}"

private def changed (program : Program) (name : String) (body : Inst) : Program :=
  { program with funcs := program.funcs.entries.map fun function =>
      if function.name == name then { function with body := body } else function }

private def checkBinaryDigits (candidates : List Func) (calls : List Call) : Except String Unit := do
  let digits := ["math-int:0", "math-int:1"]
  let pairs := digits.flatMap (fun x => digits.map (fun y => [x, y]))
  for candidate in candidates do
    let observed := (calls.filter (·.name == candidate.name)).map (·.arguments)
    unless pairs.all observed.contains && observed.all pairs.contains do
      throw s!"binary-digit-domain {candidate.name}"

private def sdoIdentity (name : String) : Except String (String × Nat) := do
  let [head, method] := name.splitOn "." | throw "sdo-name"
  unless method == "IsFunctionDefinition" do throw "sdo-name"
  let [prod, bracket] := head.splitOn "[" | throw "sdo-name"
  unless bracket.endsWith "]" do throw "sdo-name"
  let [rhsText, subText] := (bracket.dropRight 1).splitOn "," | throw "sdo-name"
  let some rhs := rhsText.toNat? | throw "sdo-name"
  unless subText.toNat?.isSome do throw "sdo-name"
  return (prod, rhs)

def runSdoConstReplay (pinned : List (Func × String)) (file : String) : IO Unit := do
  unless pinned.length == 73 do throw (IO.userError "sdo-cohort")
  let scope : Scope := { rows := pinned, interpreterTrials := 1, test262Trials := 0 }
  let raw ← IO.FS.readFile file
  unless raw.endsWith "\n" do throw (IO.userError "unterminated trace")
  let rows := (raw.dropRight 1).splitOn "\n"
  let trials ← checked (parseTrace scope rows)
  let [trial] := trials | throw (IO.userError "sdo-trials")
  unless trial.source == "tests/ir/sdo-isfunctiondefinition-const.ir" do
    throw (IO.userError "sdo-trial-source")
  unless trial.calls.length == 73 do throw (IO.userError "sdo-calls")
  for call in trial.calls do
    let [encoded] := call.arguments | throw (IO.userError s!"sdo-arity {call.name}")
    let expr ← checked (argument encoded)
    let (prod, rhs) ← checked (sdoIdentity call.name)
    match expr with
    | .syntactic root _ gotRhs _ _ =>
      unless root == prod && gotRhs == rhs do throw (IO.userError s!"ast-root {call.name}")
    | _ => throw (IO.userError s!"ast-root {call.name}")
  let candidates := pinned.map (·.1)
  let program := { Program.empty with funcs := candidates }
  checked (checkTrial program scope trial)
  let calls := trial.calls
  for (func, _) in pinned do
    unless (calls.filter (·.name == func.name)).length == 1 do
      throw (IO.userError s!"sdo-call-count {func.name}")
    IO.println s!"MATCH {func.name} calls=1 big-step=1 machine=1"
  let some first := calls.head? | throw (IO.userError "no observed calls")
  let flipped ← match first.outcome with
    | "return:bool:false" => pure (.return_ (.bool true))
    | "return:bool:true" => pure (.return_ (.bool false))
    | other => throw (IO.userError s!"sdo-outcome {other}")
  let rewritten := changed program first.name flipped
  requireRefusal "wrong-result/big-step" "outcome " (compareCall rewritten bigStep first)
  requireRefusal "wrong-result/machine" "outcome " (compareCall rewritten machine first)
  let withoutFirst := { program with funcs := program.funcs.entries.filter (·.name != first.name) }
  requireRefusal "missing-implementation" "outcome " (compareCall withoutFirst machine first)
  requireRefusal "missing-trial" "trial-count" (parseTrace scope (rows.take (pinnedHeader scope).length))
  requireRefusal "changed-source" "function-source-sha" (parseTrace scope (rows.drop 1))
  IO.println "SDO REPLAY MATCH trials=1 calls=73 engines=2 mutants=5/5"

private def retainedValue : Value → Option String
  | .str s => some ("return:string:" ++ String.intercalate "," (s.toList.map (toString ∘ Char.toNat)))
  | .undef => some "return:undefined"
  | .null => some "return:null"
  | v =>
    let s := outcome (.ok v)
    if s.startsWith "return:" then some s else none

private def retainedBody (name args : String) : Except String Inst := do
  let tokens := if args.isEmpty then [] else args.splitOn ";"
  let values := (tokens.reverse.dropWhile (· == "absent")).reverse
  unless values.all (fun t => !t.startsWith "record:" && !t.startsWith "ast:" && t != "absent") do
    throw "incomplete-input"
  return caller name (← values.mapM argument)

private def retainedBig (p : Program) (body : Inst) : Except EvalError (Value × IrState) := do
  let (state, _) ← evalInst p 1000 IrState.empty body
  let some value := state.returnValue | throw .missingReturn
  return (value, state)

private def retainedMachine (p : Program) (body : Inst) : Except EvalError (Value × IrState) := do
  let wrapper : Func := {
    main := false, kind := .aux, name := "R15ExecutableReplay", params := [], retTy := .surface "Value",
    body := body }
  let state ← runMachineFunction 1000 1000 { p with funcs := wrapper :: p.funcs.entries } wrapper.name []
  let some ctx := state.currentContext | throw .missingReturn
  let some value := ctx.returnValue | throw .missingReturn
  return (value, state.toIrState ctx)

private def retainedResult (result : Except EvalError (Value × IrState)) : String :=
  match result with
  | .error (.unsupportedConstructor "retained.missing-global-state") => "missing-global-state"
  | .error (.unsupportedConstructor detail) => s!"unsupported:{repr detail}"
  | .error (.hostBoundary _) | .error (.numberOracle _) => "host-oracle"
  | .error other => s!"lean-error:{repr other}"
  | .ok (value, state) =>
    if !state.globals.isEmpty || !state.stdout.isEmpty then "unrecorded-ambient-effects"
    else if state.nextAddr != 0 || !state.heap.isEmpty || !state.namedHeap.isEmpty then
      "unrecorded-heap-effects"
    else (retainedValue value).getD "unrepresented-lean-return"

private def retainedCompare (actual expected : String) : String :=
  if actual == expected then "match"
  else if actual.startsWith "return:" then "mismatch:" ++ actual
  else actual

private def retainedControls (p : Program) : IO Unit := do
  for eval in [retainedBig, retainedMachine] do
    let eqFn := "Number::sameValue"
    let body ← checked (retainedBody eqFn "number:0;number:9223372036854775808")
    unless retainedResult (eval p body) == "return:bool:false" do
      throw (IO.userError "retained positive control")
    let mutated := changed p eqFn (.return_ (.bool true))
    unless retainedCompare (retainedResult (eval mutated body)) "return:bool:false" ==
        "mismatch:return:bool:true" do throw (IO.userError "retained wrong result escaped")
    let globalRead := .return_ (.exists (.var (.global "R15_UNRECORDED")))
    unless retainedResult (eval p globalRead) == "missing-global-state" do
      throw (IO.userError "retained global observation escaped")
    let alloc := .seq [(.let_ "cell" (.list [])), (.return_ (.bool true))]
    unless retainedResult (eval p alloc) == "unrecorded-heap-effects" do
      throw (IO.userError "retained hidden allocation escaped")

private def runRetained (path : String) : IO Unit := do
  let p := { corpusProgram with rejectAmbientGlobals := true }
  retainedControls p
  let file ← IO.FS.Handle.mk path .read
  let out ← IO.getStdout
  out.putStrLn "retained-controls\t6"
  let mut last : Option ((String × String) × (String × String)) := none
  let mut done := 0
  repeat
    let line ← file.getLine
    if line.isEmpty then break
    unless line.endsWith "\n" do throw (IO.userError "unterminated retained replay plan")
    let [name, args, expected] := (line.dropRight 1).splitOn "\t"
      | throw (IO.userError "malformed retained replay plan")
    let key := (name, args)
    let result := match last.filter (·.1 == key) with
      | some (_, result) => result
      | none => match retainedBody name args with
        | .error e => ("codec:" ++ e, "codec:" ++ e)
        | .ok body => (retainedResult (retainedBig p body), retainedResult (retainedMachine p body))
    last := some (key, result)
    out.putStrLn s!"{done}\t{retainedCompare result.1 expected}\t{retainedCompare result.2 expected}"
    done := done + 1
  out.putStrLn s!"retained-complete\t{done}"

def main (args : List String) : IO Unit := do
  if let [file, "retained"] := args then return ← runRetained file
  let (file, scope) ← match args with
    | [file] => pure (file, baseline)
    | [file, "numeric-comparisons"] => pure (file, comparisons)
    | [file, "numeric-arithmetic"] => pure (file, arithmetic)
    | [file, "binary-digits"] => pure (file, binaryDigits)
    | _ => throw (IO.userError
        "usage: lean --run IRExecutable.lean <trace.tsv> [numeric-comparisons|numeric-arithmetic|binary-digits]")
  let raw ← IO.FS.readFile file
  unless raw.endsWith "\n" do throw (IO.userError "unterminated trace")
  let rows := (raw.dropRight 1).splitOn "\n"
  let trials ← checked (parseTrace scope rows)
  let candidates := scope.rows.map (·.1)
  let program := { Program.empty with funcs := candidates }
  unless scope.floatConversionRefusals.all (fun (source, _) => trials.any (·.source == source)) do
    throw (IO.userError "missing float conversion trial")
  for trial in trials do
    match checkTrial program scope trial with
    | .ok () => pure ()
    | .error reason => throw (IO.userError s!"{trial.source}: {reason}")

  let observations := trials.flatMap (·.calls)
  let calls := trials.flatMap fun trial =>
    let refused := conversionRefusals scope trial
    (trial.calls.enum.filter (fun (ordinal, _) => !refused.contains ordinal)).map (·.2)
  if scope.exhaustiveBinaryDigits then
    checked (checkBinaryDigits candidates calls)
  for function in candidates do
    let total := (observations.filter (·.name == function.name)).length
    let matchCount := (calls.filter (·.name == function.name)).length
    if total == 0 then
      IO.println s!"REFUSE {function.name} pin-not-reached"
    else if matchCount < total then
      IO.println s!"REFUSE {function.name} COp.ToMath.from-float matched={matchCount} refused={total - matchCount}"
    else
      IO.println s!"MATCH {function.name} calls={matchCount} big-step={matchCount} machine={matchCount}"

  let lhs := localRef "x"
  let rhs := localRef "y"
  let binary (op : BOp) : Inst := .return_ (.binary op lhs rhs)
  let approximate (name : String) : Expr := .convert .toNumber (.convert .toMath (localRef name))
  let mutants : List (String × String × Inst) := ([
    ("IsCallable", "constant-false", .return_ (.bool false)),
    ("IsCallable", "constant-true", .return_ (.bool true)),
    ("Number::sameValue", "number-equality", binary .equal),
    ("Number::equal", "same-value", binary .eq),
    ("Number::sameValueZero", "same-value", binary .eq),
    ("BigInt::equal", "binary64-equality", .return_ (.binary .equal (approximate "x") (approximate "y"))),
    ("BigInt::lessThan", "reversed-operands", .return_ (.binary .lt rhs lhs)),
    ("BigInt::add", "subtract", binary .sub),
    ("BigInt::bitwiseNOT", "omit-minus-one", .return_ (.unary .neg lhs)),
    ("BigInt::leftShift", "right-shift", binary .rshift),
    ("BigInt::multiply", "add", binary .add),
    ("BigInt::signedRightShift", "unnegated-shift", caller "BigInt::leftShift" [lhs, rhs]),
    ("BigInt::subtract", "add", binary .add),
    ("BigInt::unaryMinus", "identity", .return_ lhs),
    ("Number::divide", "reversed-operands", .return_ (.binary .div rhs lhs)),
    ("Number::multiply", "add", binary .add),
    ("Number::unaryMinus", "identity", .return_ lhs),
    ("BinaryAnd", "project-first", .return_ lhs),
    ("BinaryOr", "project-first", .return_ lhs),
    ("BinaryXor", "project-first", .return_ lhs)]
    : List (String × String × Inst)).filter (fun (name, _, _) => candidates.any (·.name == name))
  for (name, mutation, body) in mutants do
    let mutated := changed program name body
    let matching := calls.filter (·.name == name)
    requireRefusal (name ++ "/" ++ mutation ++ "/big-step") "outcome "
      (matching.forM (compareCall mutated bigStep))
    requireRefusal (name ++ "/" ++ mutation ++ "/machine") "outcome "
      (matching.forM (compareCall mutated machine))

  let some first := calls.head? | throw (IO.userError "no observed calls")
  let withoutFirst := { program with funcs := program.funcs.entries.filter (·.name != first.name) }
  requireRefusal "missing-implementation" "outcome " (compareCall withoutFirst machine first)
  requireRefusal "missing-trial" "trial-count" (parseTrace scope (rows.take (pinnedHeader scope).length))
  requireRefusal "changed-source" "function-source-sha" (parseTrace scope (rows.drop 1))
  let mut count := 2 * mutants.length + 3
  if scope.exhaustiveBinaryDigits then
    let missingPair := calls.filter (fun call => call.name != first.name || call.arguments != first.arguments)
    requireRefusal "missing-binary-digit-pair" "binary-digit-domain " (checkBinaryDigits candidates missingPair)
    count := count + 1
  if let (source, ordinal :: _) :: _ := scope.floatConversionRefusals then
    let some trial := trials.find? (·.source == source)
      | throw (IO.userError "missing float conversion control trial")
    let some call := trial.calls[ordinal]?
      | throw (IO.userError "missing float conversion control call")
    let bypass := changed program call.name (binary .div)
    requireRefusal "float-conversion-bypass/big-step" "float-conversion-refusal "
      (checkConversionRefusal bypass bigStep call)
    requireRefusal "float-conversion-bypass/machine" "float-conversion-refusal "
      (checkConversionRefusal bypass machine call)
    count := count + 2
    IO.println s!"IR EXECUTABLE PARTIAL trials={trials.length} matched={calls.length} refused={observations.length - calls.length} engines=2 mutants={count}/{count}"
  else
    IO.println s!"IR EXECUTABLE MATCH trials={trials.length} calls={calls.length} engines=2 mutants={count}/{count}"
