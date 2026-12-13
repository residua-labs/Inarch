import EsmetaIR.Proofs.Convert
import Lean

open EsmetaIR

example (program : Program) (state : IrState) (operator : COp) (operand : Expr) :
    evalExpr program 1 state (.convert operator operand) = .error .fuelExhausted := by
  exact Proofs.evalEConvert program 0 state operator operand

run_cmd Lean.Elab.Command.liftCoreM do
  for name in [``Proofs.evalEConvert, ``Proofs.evalEConvertOperandError] do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "{name} must be a theorem for expr.EConvert"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.EConvert {``Proofs.evalEConvert}"
