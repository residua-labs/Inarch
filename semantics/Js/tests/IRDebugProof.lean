import EsmetaIR.Proofs.Debug
import Lean

open EsmetaIR

run_cmd Lean.Elab.Command.liftCoreM do
  for name in [``Proofs.evalEDebug] do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "expected an EDebug theorem: {name}"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.EDebug {``Proofs.evalEDebug}"
