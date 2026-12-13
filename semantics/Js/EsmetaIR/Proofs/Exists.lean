import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- Existence reads variable presence or probes a field after its base and key have run. -/
theorem evalEExists (program : Program) (fuel : Nat) (state : IrState) (reference : Ref) :
    evalExpr program (fuel + 2) state (.exists reference) =
      match reference with
      | .var (.name name) => .ok (.bool (lookupBy state.locals name).isSome, state)
      | .var (.temp index) => .ok (.bool (lookupBy state.locals s!"%{index}").isSome, state)
      | .var (.global name) =>
        if program.rejectAmbientGlobals then .error (.unsupportedConstructor "retained.missing-global-state")
        else .ok (.bool (lookupBy state.globals name).isSome, state)
      | .field base key =>
        match evalRef program fuel state base with
        | .error error => .error error
        | .ok (baseValue, afterBase) =>
          match evalExpr program fuel afterBase key with
          | .error error => .error error
          | .ok (keyValue, afterKey) =>
            match stateFieldExists program afterKey baseValue keyValue with
            | .error error => .error error
            | .ok present => .ok (.bool present, afterKey) := by
  rw [evalExpr]
  cases reference with
  | var slot =>
    cases slot with
    | name => rw [refExists] <;> rfl
    | temp => rw [refExists] <;> rfl
    | global =>
      rw [refExists]
      cases denied : program.rejectAmbientGlobals <;>
        simp [denied, bind, Except.bind, IrState.lookupGlobal, unsupportedAt]
  | field base key =>
    rw [refExists]
    simp only [bind, Except.bind]
    cases evalRef program fuel state base with
    | error => rfl
    | ok baseResult =>
      obtain ⟨baseValue, afterBase⟩ := baseResult
      dsimp only
      cases evalExpr program fuel afterBase key with
      | error => rfl
      | ok keyResult =>
        obtain ⟨keyValue, afterKey⟩ := keyResult
        dsimp only
        cases stateFieldExists program afterKey baseValue keyValue <;> rfl

end EsmetaIR.Proofs
