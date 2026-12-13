import EsmetaIR.Proofs.TypeCheck
import Lean

open EsmetaIR

example (program : Program) (state : IrState) (operand : Expr) (ty : IrType) :
    evalExpr program 0 state (.typeCheck operand ty) = .error .fuelExhausted := by
  rw [evalExpr] <;> rfl

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalETypeCheck
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ETypeCheck"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ETypeCheck {name}"

def check (label : String) (operand : Expr) (ty : IrType) (expected : Bool) (allocations : Nat) : IO Unit := do
  let .ok (.bool actual, next) := evalExpr (error := EvalError) Program.empty 50 IrState.empty (.typeCheck operand ty)
    | throw (IO.userError s!"{label} did not return a Boolean")
  unless actual == expected && next.nextAddr == allocations do
    throw (IO.userError s!"{label} membership or allocation differs")
  if allocations == 1 then
    let some (.record "R" [("Value", .str "ready")]) := next.lookupHeap 0
      | throw (IO.userError s!"{label} lost the allocated record")
  IO.println s!"ETypeCheck\t{label}\t{actual}\t{allocations}"

def checkFault (label : String) (operand : Expr) (ty : IrType) (expected normalized : String) : IO Unit := do
  let .error (.unsupportedConstructor actual) := evalExpr (error := EvalError) Program.empty 50 IrState.empty (.typeCheck operand ty)
    | throw (IO.userError s!"{label} did not refuse the type check")
  unless actual == expected do
    throw (IO.userError s!"{label} expected {expected}, got {actual}")
  IO.println s!"ETypeCheck\t{label}\t{normalized}"

def main : IO Unit := do
  let stringTy := tyValueElem (str := .inf)
  let recordTy := tyValueElem (record := .elem [("R", .mk [("Value", .mk stringTy false)])])
  let wrongTy := tyValueElem (record := .elem [("R", .mk [("Value", .mk (tyValueElem (bool := { set := [true, false] })) false)])])
  let allocRecord : Expr := .record "R" [("Value", .str "ready")]
  let unknown : IrType := .esmeta (.unknown (some "type check probe")) ""
  check "scalar" (.str "ready") (.surface "String") true 0
  check "nonmember" (.bool false) (.surface "String") false 0
  check "allocated-record" allocRecord (.esmeta (.value recordTy) "") true 1
  check "allocated-nonmember" allocRecord (.esmeta (.value wrongTy) "") false 1
  checkFault "unknown" (.str "ready") unknown "typeCheck.UnknownTy:type check probe" "unknown-type"
  checkFault "operand-fault" (.yet "operand fault") unknown "EYet:operand fault" "operand-fault"
