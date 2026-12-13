import EsmetaIR.Proofs.Print
import Lean

open EsmetaIR

run_cmd Lean.Elab.Command.liftCoreM do
  for name in [``Proofs.evalPrint, ``Proofs.printStringUnits, ``Proofs.printBoolean] do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "expected an IPrint theorem: {name}"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF inst.IPrint {``Proofs.evalPrint}"
