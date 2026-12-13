import EsmetaIR.Proofs.ToNumber
import Lean

open EsmetaIR

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalToNumber
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for cop.ToNumber"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF cop.ToNumber {name}"
