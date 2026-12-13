import EsmetaIR.Proofs.ToCodeUnit
import Lean

open EsmetaIR

example : Proofs.toCodeUnitTransition (.math { num := -15, den := 8 }) = .ok (.codeUnit 65535) := rfl

example : Proofs.toCodeUnitTransition (.math { num := 7, den := 0 }) = .error .invalidConversion := rfl

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalToCodeUnit
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for cop.ToCodeUnit"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF cop.ToCodeUnit {name}"
