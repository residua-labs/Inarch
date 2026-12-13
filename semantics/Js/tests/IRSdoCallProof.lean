import EsmetaIR.Proofs.SdoCall
import Lean

open EsmetaIR

run_cmd Lean.Elab.Command.liftCoreM do
  for name in [``Proofs.evalISdoCall, ``Proofs.stepISdoCall] do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "expected an ISdoCall theorem for {name}"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF inst.ISdoCall {``Proofs.stepISdoCall}"
