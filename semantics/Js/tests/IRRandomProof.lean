import EsmetaIR.Proofs.Random
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState) (bits : UInt64)
    (rest : List UInt64) (queue : state.randomReplay = bits :: rest)
    (inRange : bits < 0x3ff0000000000000) :
    evalExpr program (fuel + 1) state .random =
      .ok (.number (binary64Float bits), { state with randomReplay := rest }) := by
  rw [Proofs.evalERandom, queue]
  simp [inRange]

example (program : Program) (fuel : Nat) (state : IrState) (rest : List UInt64)
    (queue : state.randomReplay = 0x3ff0000000000000 :: rest) :
    evalExpr program (fuel + 1) state .random =
      .error (.infrastructureFailure "ERandom observation is outside [0, 1)") := by
  rw [Proofs.evalERandom, queue]
  simp

example (program : Program) (fuel : Nat) (state : IrState) (queue : state.randomReplay = []) :
    evalExpr program (fuel + 1) state .random = .error (.hostBoundary "ERandom") := by
  rw [Proofs.evalERandom, queue]

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalERandom
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ERandom"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ERandom {name}"
