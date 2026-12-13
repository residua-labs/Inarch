import EsmetaIR.Proofs.Power
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState) (base exponent : Expr) :
    evalExpr program (fuel + 1) state (.binary .pow base exponent) =
      (evalExpr program fuel state base).bind (fun (left, afterBase) =>
        (evalExpr program fuel afterBase exponent).bind (fun (right, afterExponent) =>
          (Proofs.powerTransition program left right).map (·, afterExponent))) :=
  Proofs.evalBinaryPow program fuel state base exponent

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalBinaryPow
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for bop.Pow"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF bop.Pow {name}"
