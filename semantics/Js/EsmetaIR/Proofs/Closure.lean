import EsmetaIR.Eval

namespace EsmetaIR.Proofs

private def capturedBindings (state : IrState) (names : List String) :
    Except EvalError (List (String × Value)) :=
  names.mapM fun name =>
    match state.lookupLocal name with
    | some value => .ok (name, value)
    | none => .error (.unknownVariable name)

private theorem captureEntries_eq (state : IrState) (names : List String) :
    captureEntries state names = capturedBindings state names := by
  induction names with
  | nil => rfl
  | cons name rest ih =>
    simp only [captureEntries, capturedBindings, List.mapM_cons] at ih ⊢
    rw [ih]
    cases state.lookupLocal name <;> rfl

/-- The function lookup precedes the ordered local lookups. A successful
construction inserts the capture map at the next capture ID. -/
def closureTransition (program : Program) (state : IrState) (name : String)
    (captured : List String) : EvalResult := do
  match program.lookupFunc name with
  | none => .error (.missingFunction name)
  | some _ =>
    let bindings ← capturedBindings state captured
    let entries := bindings.foldl (fun env (key, value) => insertBy env key value) []
    let id := state.captureEnvs.nextId
    let environments : CaptureEnvironments := ⟨state.captureEnvs.byId.insert id entries, id + 1⟩
    .ok (.clo name id, { state with captureEnvs := environments })

theorem evalEClo (program : Program) (fuel : Nat) (state : IrState)
    (name : String) (captured : List String) :
    evalExpr program (fuel + 1) state (.clo name captured) =
      closureTransition program state name captured := by
  rw [evalExpr, closureTransition, captureEntries_eq]
  cases program.lookupFunc name with
  | none => rfl
  | some _ =>
    cases capturedBindings state captured <;> rfl

end EsmetaIR.Proofs
