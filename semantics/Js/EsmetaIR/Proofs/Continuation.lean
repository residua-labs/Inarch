import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- Construction resolves the target and snapshots the named locals and frame stack.
Only a state with a machine context can save a continuation. -/
def continuationTransition (program : Program) (state : IrState) (name : String) : EvalResult :=
  match program.lookupFunc name with
  | none => .error (.missingFunction name)
  | some _ =>
    if state.captureContinuations then
      let named := state.locals.filter fun (key, _) => !(key.startsWith "%")
      let capture : ContCapture := ⟨named, state.machineCallStack⟩
      let id := state.nextContEnv
      let next := { state with contEnvs := (id, capture) :: state.contEnvs, nextContEnv := id + 1 }
      .ok (.cont name (named.map Prod.fst) id, next)
    else
      .error (.unsupportedConstructor "ECont.big-step-context-unavailable")

theorem evalECont (program : Program) (fuel : Nat) (state : IrState) (name : String) :
    evalExpr program (fuel + 1) state (.cont name) = continuationTransition program state name := by
  rw [evalExpr, continuationTransition]
  cases program.lookupFunc name with
  | none => rfl
  | some _ =>
    cases context : state.captureContinuations <;> simp [context, IrState.allocContCapture] <;> rfl

end EsmetaIR.Proofs
