import EsmetaIR.Proofs.Contains
import Lean

open EsmetaIR

example : Proofs.containsEntries IrState.empty (.bool false) =
    .error (.typeMismatch "EContains expects list address") := rfl

example : Proofs.containsMember IrState.empty [.bool false, .bool true] (.bool true) =
    .ok true := rfl

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalEContains
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.EContains"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.EContains {name}"
