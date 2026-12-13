import EsmetaIR.Proofs.Substring
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState)
    (text start : Expr) (ending : Option Expr) :
    Proofs.substringResultAgrees
      (evalExpr program (fuel + 1) state (.substring text start ending))
      (Proofs.substringReference program fuel state text start ending) :=
  Proofs.evalESubstring program fuel state text start ending

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalESubstring
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ESubstring"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ESubstring {name}"
