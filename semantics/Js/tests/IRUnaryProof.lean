import EsmetaIR.Proofs.Unary
import Lean

open EsmetaIR

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (op : UOp) (operand : Expr),
    evalExpr program (fuel + 1) state (.unary op operand) =
      (evalExpr program fuel state operand).bind (fun (value, next) =>
        (Proofs.unaryTransition op value).map (fun result => (result, next))) :=
  Proofs.evalEUnary

run_cmd Lean.Elab.Command.liftCoreM do
  let obligations := [("expr.EUnary", ``Proofs.evalEUnary),
    ("uop.Abs", ``Proofs.unaryAbs), ("uop.Floor", ``Proofs.unaryFloor),
    ("uop.Neg", ``Proofs.unaryNeg), ("uop.Not", ``Proofs.unaryNot),
    ("uop.BNot", ``Proofs.unaryBNot)]
  for (constructor, name) in obligations do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "expected a theorem for {constructor}"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
    Lean.logInfo m!"R15 PROOF {constructor} {name}"

def probeUnary (index : Nat) (op : UOp) (operand : Expr) : IO Unit := do
  let state := { IrState.empty with locals := [("marker", .bool true)], nextAddr := 1 }
  let encode := fun (value : Value) =>
    match value with
    | .math n =>
      let normal := n.normalize
      some s!"Math:{normal.num}/{normal.den}"
    | .number n => some s!"Number:{(floatBinary64 n).toNat}"
    | .bigint n => some s!"BigInt:{n}"
    | .infinity positive => some s!"Infinity:{positive}"
    | .bool b => some s!"Bool:{b}"
    | _ => none
  let result ← match evalExpr (error := EvalError) Program.empty 2 state (.unary op operand) with
    | .ok (value, next) =>
      unless next.nextAddr == 1 && (next.lookupLocal "marker").any (scalarValueEq (.bool true)) do
        throw (IO.userError "unary evaluation changed the probe state")
      match encode value with
      | some result => pure result
      | none => throw (IO.userError "unknown unary probe result")
    | .error .invalidUnaryOperation => pure "invalid-unary"
    | .error error => throw (IO.userError s!"unexpected unary refusal: {repr error}")
  IO.println s!"EUnary\t{index}\t{result}"
