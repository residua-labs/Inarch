import EsmetaIR.Proofs.Closure
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState)
    (name : String) (captured : List String) :
    evalExpr program (fuel + 1) state (.clo name captured) =
      Proofs.closureTransition program state name captured :=
  Proofs.evalEClo program fuel state name captured

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalEClo
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.EClo"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.EClo {name}"
