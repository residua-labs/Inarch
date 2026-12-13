import EsmetaIR.Proofs.Variable
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState) (key : String) (value : Value) :
    (assignRef program fuel state (.var (.global key)) value).map (·.lookupGlobal key) =
      .ok (some value) := by
  obtain ⟨assign, _, read⟩ := Proofs.assignGlobalVariable program fuel state key key value
  rw [assign]
  simpa [Except.map] using congrArg (fun result => (Except.ok result : Except EvalError (Option Value))) read

run_cmd Lean.Elab.Command.liftCoreM do
  for (name, property) in [(``Proofs.assignGlobalVariable, "var.Global"), (
      ``Proofs.assignNameVariable, "var.Name"), (``Proofs.assignTempVariable, "var.Temp")] do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "expected a theorem for {property}"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
    Lean.logInfo m!"R15 PROOF {property} {name}"
