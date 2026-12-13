import EsmetaIR.Machine

open EsmetaIR

def fail {α : Type} (message : String) : IO α :=
  throw (IO.userError message)

def assertBool (ok : Bool) (message : String) : IO Unit :=
  if ok then pure () else fail message

def resultMath (ms : MachineState) : Except EvalError MathNumber :=
  match ms.currentContext with
  | some ctx =>
    match ctx.returnValue with
    | some (.math x) => Except.ok x
    | _ => Except.error EvalError.missingReturn
  | none => Except.error (EvalError.infrastructureFailure "missing current context")

def simpleFunc : Func := {
  main := true
  kind := .clo
  name := "machineSimple"
  params := []
  retTy := .surface "Math"
  body := .seq [
    .let_ "x" (.math 4),
    .let_ "y" (.binary .mul (.ref (.var (.name "x"))) (.math 3)),
    .return_ (.binary .add (.ref (.var (.name "y"))) (.math 2))
  ]
}

def machineSimpleTest : IO Unit := do
  let program : Program := { funcs := [simpleFunc], grammar := [] }
  match runMachineFunction 200 100 program "machineSimple" [] with
  | .error err => fail s!"machine simple failed: {repr err}"
  | .ok ms =>
    match resultMath ms with
    | .ok x => assertBool (MathNumber.eq x 14) "machine simple result"
    | .error err => fail s!"machine simple missing result: {repr err}"

def machineBigStepAgreementTest : IO Unit := do
  let program : Program := { funcs := [simpleFunc], grammar := [] }
  let big := evalInst program 200 IrState.empty simpleFunc.body
  match runMachineFunction 200 100 program "machineSimple" [], big with
  | .ok ms, .ok (st, .returned) =>
    match ms.currentContext with
    | some ctx =>
      match ctx.returnValue, st.returnValue with
      | some (.math a), some (.math b) => assertBool (MathNumber.eq a b) "machine/big-step simple agreement"
      | _, _ => fail "machine/big-step result shape mismatch"
    | none => fail "machine current context missing"
  | _, _ => fail "machine/big-step agreement execution failed"

def loopFunc : Func := {
  main := true
  kind := .clo
  name := "machineLoop"
  params := []
  retTy := .surface "Math"
  body := .seq [
    .let_ "x" (.math 0),
    .while_ (.binary .lt (.ref (.var (.name "x"))) (.math 4))
      (.assign (.var (.name "x"))
        (.binary .add (.ref (.var (.name "x"))) (.math 1))),
    .return_ (.ref (.var (.name "x")))
  ]
}

def machineLoopTest : IO Unit := do
  let program : Program := { funcs := [loopFunc], grammar := [] }
  match runMachineFunction 300 100 program "machineLoop" [] with
  | .error err => fail s!"machine loop failed: {repr err}"
  | .ok ms =>
    match resultMath ms with
    | .ok x => assertBool (MathNumber.eq x 4) "machine loop result"
    | .error err => fail s!"machine loop missing result: {repr err}"

def calleeFunc : Func := {
  main := false
  kind := .clo
  name := "machineCallee"
  params := [
    { name := "x", ty := .surface "Math", optional := false },
    { name := "y", ty := .surface "Math", optional := false }
  ]
  retTy := .surface "Math"
  body := .return_ (.binary .sub (.ref (.var (.name "x"))) (.ref (.var (.name "y"))))
}

def callerFunc : Func := {
  main := true
  kind := .clo
  name := "machineCaller"
  params := []
  retTy := .surface "Math"
  body := .seq [
    .let_ "f" (.clo "machineCallee" []),
    .call (.name "y") (.ref (.var (.name "f"))) [.math 19, .math 7],
    .return_ (.ref (.var (.name "y")))
  ]
}

def machineClosureCallTest : IO Unit := do
  let program : Program := { funcs := [calleeFunc, callerFunc], grammar := [] }
  match runMachineFunction 400 100 program "machineCaller" [] with
  | .error err => fail s!"machine closure call failed: {repr err}"
  | .ok ms =>
    match resultMath ms with
    | .ok x => assertBool (MathNumber.eq x 12) "machine closure call argument order"
    | .error err => fail s!"machine closure missing result: {repr err}"

def machineFunctionLookupTest : IO Unit := do
  let replacement := { calleeFunc with body := .return_ (.math 25) }
  let first := FunctionTable.ofList [calleeFunc, replacement, callerFunc]
  let program := { Program.empty with funcs := first }
  let run p := (runMachineFunction 400 100 p callerFunc.name []).bind resultMath
  match run program with
  | .ok result => assertBool (MathNumber.eq result 12) "function lookup selected a later entry"
  | .error error => fail s!"function lookup failed: {repr error}"
  let updated := { program with funcs := [replacement, callerFunc] }
  match run updated with
  | .ok result => assertBool (MathNumber.eq result 25) "function lookup retained a removed entry"
  | .error error => fail s!"function replacement failed: {repr error}"
  assertBool (updated.lookupFunc "absent").isNone "function lookup invented an entry"

def machineClosureCaptureTest : IO Unit := do
  let readCapture : Func := { calleeFunc with
    name := "readCapture", params := [], body := .return_ (.ref (.var (.name "value"))) }
  let useCaptures : Func := { callerFunc with
    name := "useCaptures", body := .seq [
      .let_ "value" (.math 19),
      .let_ "first" (.clo "readCapture" ["value"]),
      .assign (.var (.name "value")) (.math 7),
      .let_ "second" (.clo "readCapture" ["value"]),
      .call (.name "a") (.ref (.var (.name "first"))) [],
      .call (.name "b") (.ref (.var (.name "second"))) [],
      .return_ (.binary .sub (.ref (.var (.name "a"))) (.ref (.var (.name "b"))))
    ] }
  let program : Program := { funcs := [readCapture, useCaptures], grammar := [] }
  match (runMachineFunction 400 100 program "useCaptures" []).bind resultMath with
  | .ok x => assertBool (MathNumber.eq x 12) "machine closure capture identity"
  | .error err => fail s!"machine closure capture failed: {repr err}"

def machineGlobalCallResultTest : IO Unit := do
  let body := Inst.seq [
    .call (.global "machineResult") (.clo "machineCallee" []) [.math 19, .math 7],
    .return_ (.ref (.var (.global "machineResult")))
  ]
  let program : Program := { funcs := [calleeFunc, { callerFunc with body }], grammar := [] }
  match runMachineFunction 400 100 program "machineCaller" [] with
  | .error err => fail s!"machine global call result failed: {repr err}"
  | .ok ms =>
    match resultMath ms, lookupBy ms.globals "machineResult" with
    | .ok result, some (.math stored) =>
      assertBool (MathNumber.eq result 12 && MathNumber.eq stored 12) "machine stored global call result"
    | _, _ => fail "machine global call result missing"

def machineIfConditionEffectsTest : IO Unit := do
  let condition := Expr.binary .equal (.sizeOf (.list [.math 1])) (.math 1)
  let body := Inst.if_ condition (.return_ (.list [.math 2])) (.return_ .undef) false
  let program : Program := { funcs := [{ simpleFunc with body }], grammar := [] }
  match runMachineFunction 200 100 program "machineSimple" [] with
  | .error err => fail s!"machine effectful if failed: {repr err}"
  | .ok ms =>
    match ms.currentContext.bind (·.returnValue), ms.heap.find? 0, ms.heap.find? 1 with
    | some (.addr 1), some (.list [.math x]), some (.list [.math y]) =>
      assertBool (ms.nextAddr == 2 && MathNumber.eq x 1 && MathNumber.eq y 2)
        "machine effectful if must preserve both allocations"
    | _, _, _ => fail "machine if dropped the condition allocation"

def machineDynamicHeapUpdateTest : IO Unit := do
  let count := 150000
  let entries := (List.range count).reverse.map fun addr => (addr, Obj.list [.str "seed"])
  let body := Inst.seq [
    .assign (.field (.var (.name "oldest")) (.math 0)) (.str "updated"),
    .return_ (.list [.str "fresh"])]
  let func := { simpleFunc with body, params := [{ name := "oldest", ty := .surface "List", optional := false }] }
  let program := { Program.empty with funcs := [func] }
  let .ok initial := initialMachine program func.name [.addr 0]
    | fail "dense heap initialization failed"
  let start := { initial with heap := dynamicHeapOf entries, nextAddr := count }
  let .ok done := runMachine 20 100 program start
    | fail "dense heap replay failed"
  let some (.addr fresh) := done.currentContext.bind (·.returnValue)
    | fail "dense heap replay did not return an allocation"
  assertBool (fresh == count && done.nextAddr == count + 1) "dense heap replay changed allocation identities"
  match start.heap.find? 0, done.heap.find? 0, done.heap.find? (count - 1), done.heap.find? fresh with
  | some (.list [.str "seed"]), some (.list [.str "updated"]), some (.list [.str "seed"]),
    some (.list [.str "fresh"]) => pure ()
  | _, _, _, _ => fail "dense heap replay changed the wrong cell"

def machineLexicalSdoFunc : Func := {
  main := false
  kind := .synDirOp
  name := "NumericLiteral[0,0].MV"
  params := [{ name := "this", ty := .surface "AST", optional := false }]
  retTy := .surface "Math"
  body := .return_ (.math 42)
}

def machineLexicalSdoMain : Func := {
  main := true
  kind := .clo
  name := "machineLexicalSdoMain"
  params := []
  retTy := .surface "Math"
  body := .seq [
    .sdoCall (.name "result") (.lexical "NumericLiteral" (.str "1")) "MV" [],
    .return_ (.ref (.var (.name "result")))
  ]
}

def machineSdoLexicalTest : IO Unit := do
  let program : Program := { funcs := [machineLexicalSdoFunc, machineLexicalSdoMain], grammar := [] }
  match runMachineFunction 400 100 program machineLexicalSdoMain.name [] with
  | .error err => fail s!"machine lexical SDO failed: {repr err}"
  | .ok ms =>
    match resultMath ms with
    | .ok x => assertBool (MathNumber.eq x 1) "machine lexical SDO host result"
    | .error err => fail s!"machine lexical SDO missing result: {repr err}"

def machineHostBoundaryTest : IO Unit := do
  let host := { calleeFunc with hostBoundary := true }
  let program : Program := { funcs := [host, callerFunc], grammar := [] }
  let requireBoundary := fun result : Except EvalError MachineState =>
    match result with
    | .error (.hostBoundary name) => assertBool (name == host.name) "machine host boundary name"
    | _ => fail "machine evaluated a function marked as host-defined"
  requireBoundary (runMachineFunction 80 20 program host.name [.math 19, .math 7])
  requireBoundary (runMachineFunction 80 20 program callerFunc.name [])
  let initial ← match initialMachine program callerFunc.name [] with
    | .error err => fail s!"machine host-boundary harness failed: {repr err}"
    | .ok state => pure state
  requireBoundary (invokeMachineCont initial host {locals := [], callStack := []} [.math 19, .math 7])

def machineFuelTest : IO Unit := do
  let program : Program := { funcs := [loopFunc], grammar := [] }
  match runMachineFunction 2 100 program "machineLoop" [] with
  | .error .fuelExhausted => pure ()
  | _ => fail "machine fuel exhaustion was not explicit"

def contTargetFunc : Func := {
  main := false
  kind := .cont
  name := "machineContTarget"
  params := [{ name := "x", ty := .surface "Math", optional := false }]
  retTy := .surface "Math"
  body := .seq [
    .assert (.unary .not (.exists (.var (.temp 0)))),
    .return_ (.ref (.var (.name "x")))
  ]
}

def contMakerFunc : Func := {
  main := false
  kind := .clo
  name := "machineContMaker"
  params := []
  retTy := .surface "Value"
  body := .seq [
    .let_ "x" (.math 37),
    .assign (.var (.temp 0)) (.math 99),
    .return_ (.cont "machineContTarget")
  ]
}

def contMainFunc : Func := {
  main := true
  kind := .clo
  name := "machineContMain"
  params := []
  retTy := .surface "Math"
  body := .seq [
    .let_ "make" (.clo "machineContMaker" []),
    .call (.name "k") (.ref (.var (.name "make"))) [],
    .call (.name "ignored") (.ref (.var (.name "k"))) [.math 41, .math 909],
    .return_ (.ref (.var (.name "k")))
  ]
}

def machineContinuationTest : IO Unit := do
  let program : Program := { funcs := [contTargetFunc, contMakerFunc, contMainFunc], grammar := [] }
  let initial ← match initialMachine program "machineContMain" [] with
    | .ok ms => pure ms
    | .error err => fail s!"machine continuation initialization failed: {repr err}"
  match runMachine 500 100 program initial with
  | .error err => fail s!"machine continuation failed: {repr err}"
  | .ok ms =>
    assertBool (ms.currentContextId != initial.currentContextId) "continuation reuses original caller frame"
    match resultMath ms with
    | .ok x => assertBool (MathNumber.eq x 37) "continuation captured local overrides supplied parameter"
    | .error err => fail s!"machine continuation missing result: {repr err}"
    match (ms.lookupContext initial.currentContextId).bind (fun ctx => lookupBy ctx.locals "k") with
    | some (.cont _ _ _) => pure ()
    | _ => fail "continuation return changed the original caller locals"

def main : IO Unit := do
  let tests : List (IO Unit) := [
    machineSimpleTest,
    machineBigStepAgreementTest,
    machineLoopTest,
    machineClosureCallTest,
    machineFunctionLookupTest,
    machineClosureCaptureTest,
    machineGlobalCallResultTest,
    machineIfConditionEffectsTest,
    machineDynamicHeapUpdateTest,
    machineSdoLexicalTest,
    machineHostBoundaryTest,
    machineFuelTest,
    machineContinuationTest
  ]
  for test in tests do test
  IO.println s!"MACHINE SMOKE PASS: {tests.length}/{tests.length}"
