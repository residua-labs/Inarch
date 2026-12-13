import EsmetaIR.Proofs.Keys
import Lean

open EsmetaIR



run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalKeys
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.EKeys"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.EKeys {name}"
