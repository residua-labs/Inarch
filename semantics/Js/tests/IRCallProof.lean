import EsmetaIR.Proofs.Call
import Lean

open EsmetaIR

run_cmd Lean.Elab.Command.liftCoreM do
  for name in [``Proofs.evalICall, ``Proofs.stepICall] do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "expected a theorem for inst.ICall"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo "R15 PROOF inst.ICall EsmetaIR.Proofs.stepICall"
