import EsmetaIR.Proofs.Equality
import Lean

open EsmetaIR

example : Proofs.equalityTransition IrState.empty (.bool true) (.undef) =
    .ok (.bool false) := rfl

example : Proofs.capturedValueEquality .empty 2 (.clo "f" 0) (.clo "g" 1) =
    .ok false := rfl

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalBinaryEq
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for bop.Eq"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF bop.Eq {name}"
