import EsmetaIR.Proofs.Continuation
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState) (name : String) :
    evalExpr program (fuel + 1) state (.cont name) =
      Proofs.continuationTransition program state name :=
  Proofs.evalECont program fuel state name

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalECont
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ECont"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ECont {name}"
