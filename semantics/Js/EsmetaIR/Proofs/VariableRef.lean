import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- A named local reference reads the current frame and leaves the state intact. -/
theorem evalNameRef (program : Program) (fuel : Nat) (state : IrState) (name : String) :
    evalRef program (fuel + 1) state (.var (.name name)) =
      match lookupBy state.locals name with
      | some value => .ok (value, state)
      | none => .error (.unknownVariable name) := by
  rw [evalRef] <;> rfl

/-- A temporary uses its indexed frame slot. -/
theorem evalTempRef (program : Program) (fuel : Nat) (state : IrState) (index : Nat) :
    evalRef program (fuel + 1) state (.var (.temp index)) =
      match lookupBy state.locals ("%" ++ toString index) with
      | some value => .ok (value, state)
      | none => .error (.unknownVariable ("%" ++ toString index)) := by
  have formatted : s!"%{index}" = "%" ++ toString index := String.append_empty _
  rw [evalRef] <;> (try rw [formatted]) <;> rfl

/-- A global reads only the global store when the replay supplies ambient state. -/
theorem evalGlobalRef (program : Program) (fuel : Nat) (state : IrState) (name : String) :
    evalRef program (fuel + 1) state (.var (.global name)) =
      if program.rejectAmbientGlobals then .error (.unsupportedConstructor "retained.missing-global-state")
      else match lookupBy state.globals name with
        | some value => .ok (value, state)
        | none => .error (.unknownVariable name) := by
  rw [evalRef] <;> rfl

/-- A field reference evaluates the base, then the key, and reads the resulting state. -/
theorem evalFieldRef (program : Program) (fuel : Nat) (state : IrState) (base : Ref) (key : Expr) :
    evalRef program (fuel + 1) state (.field base key) =
      match evalRef program fuel state base with
      | .error error => .error error
      | .ok (baseValue, afterBase) =>
        match evalExpr program fuel afterBase key with
        | .error error => .error error
        | .ok (keyValue, afterKey) =>
          match stateLookupField program afterKey baseValue keyValue with
          | .error error => .error error
          | .ok value => .ok (value, afterKey) := by
  rw [evalRef]
  cases evalRef program fuel state base with
  | error error => rfl
  | ok baseResult =>
    obtain ⟨baseValue, afterBase⟩ := baseResult
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterBase key with
    | error error => rfl
    | ok keyResult =>
      obtain ⟨keyValue, afterKey⟩ := keyResult
      simp only [Prod.fst, Prod.snd]
      cases stateLookupField program afterKey baseValue keyValue <;> rfl

/-- A reference expression forwards both the value and state produced by
    the reference evaluation, or its first error. -/
theorem evalERef (program : Program) (fuel : Nat) (state : IrState) (reference : Ref) :
    evalExpr program (fuel + 1) state (.ref reference) = evalRef program fuel state reference := by
  rw [evalExpr]

end EsmetaIR.Proofs
