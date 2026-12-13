import EsmetaIR.Proofs.ToMath
import Lean

open EsmetaIR

example : Proofs.toMathTransition (.codeUnit 65535) = .ok (.math { num := 65535, den := 1 }) := rfl
example : Proofs.toMathTransition (.codeUnit 65536) = .error .invalidConversion := rfl

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalToMath
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for cop.ToMath"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF cop.ToMath {name}"
