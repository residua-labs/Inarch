import EsmetaIR.Boundary

open EsmetaIR

private def require (ok : Bool) (message : String) : IO Unit :=
  unless ok do throw (IO.userError message)

private def prefixAndTwoRequests : Func := {
  main := true, kind := .clo, name := "prefixAndTwoRequests", params := []
  retTy := .surface "Number"
  body := .seq [
    .print (.str "start"),
    .let_ "saved" (.list [.str "saved"]),
    .let_ "first" (.binary .pow (.number 2.0) (.number 3.0)),
    .return_ (.binary .pow (.ref (.var (.name "first"))) (.number 2.0))]
}

private def atomicRequests : Func := {
  main := false, kind := .clo, name := "atomicRequests", params := []
  retTy := .surface "Number"
  body := .return_ (.binary .pow
    (.convert .toNumber (.sizeOf (.list [.str "A", .str "B"])))
    (.convert .toNumber (.sizeOf (.list [.str "C", .str "D", .str "E"]))))
}

private def checkReturn (result : Except EvalError MachineState) (expected : Float)
    (allocations : Nat) (stdout : List IrText) : IO Unit := do
  match result with
  | .ok state =>
    require (state.nextAddr == allocations && state.stdout == stdout) "effects changed"
    match state.currentContext.bind (·.returnValue) with
    | some (.number n) => require (floatBinary64 n == floatBinary64 expected) "return changed"
    | _ => throw (IO.userError "missing Number return")
  | .error error => throw (IO.userError s!"unexpected replay error: {repr error}")

private def checks (resolve : ResolveNumberOracle) : IO Unit := do
  let program := { Program.empty with funcs := [prefixAndTwoRequests, atomicRequests] }
  let .ok first := initialMachine program prefixAndTwoRequests.name []
    | throw (IO.userError "could not initialize prefix test")
  let run budget fuel := runMachineWithNumberOracleAcc resolve fuel 20 budget program first
  let (result, receipts) ← run 2 6
  checkReturn result 64.0 1 ["start"]
  require (receipts.numberOracleResults.length == 2) "successful run must retain two replies"
  let (short, shortReceipts) ← run 2 5
  match short with
  | .error .fuelExhausted =>
    require (shortReceipts.numberOracleResults == receipts.numberOracleResults) "fuel failure lost a reply"
  | _ => throw (IO.userError "fuel budget changed")
  let (limited, limitedReceipts) ← run 1 6
  match limited with
  | .error (.numberOracle (.pow l r)) =>
    require (l == floatBinary64 8.0 && r == floatBinary64 2.0
      && limitedReceipts.numberOracleResults.length == 1) "oracle budget changed"
  | _ => throw (IO.userError "expected the second numeric request")
  let (missing, missingReceipts) ← runMachineWithNumberOracleAcc
    (fun _ => pure (.error (.infrastructureFailure "test numeric transport"))) 6 20 2 program first
  match missing with
  | .error (.infrastructureFailure _) =>
    require missingReceipts.numberOracleResults.isEmpty "missing adapter forged a receipt"
  | _ => throw (IO.userError "expected a named JVM failure")
  let .ok atomic := initialMachine program atomicRequests.name []
    | throw (IO.userError "could not initialize atomicity test")
  let (lastResult, lastReceipts) ← runMachineWithNumberOracleAcc resolve 2 20 3 program atomic
  checkReturn lastResult 8.0 2 []
  require (lastReceipts.numberOracleResults.length == 3) "one instruction lost a numeric reply"
  IO.println "NUMERIC MACHINE RESUME PASS: 5/5"

def main (args : List String) : IO Unit := do
  let [path] := args | throw (IO.userError "expected numeric adapter")
  withJavaNumberOracle "java" ⟨path⟩ checks
