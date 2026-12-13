import EsmetaIR.Eval

namespace EsmetaIR.Proofs

private theorem lookupWrittenSlot (entries : List (String × Value)) (key query : String) (value : Value) :
    lookupBy (insertBy entries key value) query =
      if key = query then some value else lookupBy entries query := by
  induction entries with
  | nil => simp [lookupBy, insertBy, beq_iff_eq]
  | cons head rest ih =>
    obtain ⟨slot, previous⟩ := head
    by_cases same : slot = key
    · subst slot
      by_cases readKey : key = query <;> simp [lookupBy, insertBy, beq_iff_eq, readKey]
    · by_cases first : slot = query
      · subst query
        simp [lookupBy, insertBy, beq_iff_eq, same, Ne.symm same]
      · simp [lookupBy, insertBy, beq_iff_eq, same, first, ih]

/-- A global assignment or result binding changes only that slot of the global store. -/
theorem assignGlobalVariable (program : Program) (fuel : Nat) (state : IrState)
    (key query : String) (value : Value) :
    let updated := { state with globals := insertBy state.globals key value }
    assignRef program fuel state (.var (.global key)) value = .ok updated ∧
      assignVarValue state (.global key) value = updated ∧
      updated.lookupGlobal query = if key = query then some value else state.lookupGlobal query := by
  exact ⟨rfl, rfl, lookupWrittenSlot state.globals key query value⟩

/-- A named variable assignment or result binding changes only its current frame slot. -/
theorem assignNameVariable (program : Program) (fuel : Nat) (state : IrState)
    (key query : String) (value : Value) :
    let updated := { state with locals := insertBy state.locals key value }
    assignRef program fuel state (.var (.name key)) value = .ok updated ∧
      assignVarValue state (.name key) value = updated ∧
      updated.lookupLocal query = if key = query then some value else state.lookupLocal query := by
  exact ⟨rfl, rfl, lookupWrittenSlot state.locals key query value⟩

/-- A temporary assignment or result binding writes its indexed frame slot. -/
theorem assignTempVariable (program : Program) (fuel : Nat) (state : IrState)
    (index : Nat) (query : String) (value : Value) :
    let key := s!"%{index}"
    let updated := { state with locals := insertBy state.locals key value }
    assignRef program fuel state (.var (.temp index)) value = .ok updated ∧
      assignVarValue state (.temp index) value = updated ∧
      updated.lookupLocal query = if key = query then some value else state.lookupLocal query := by
  exact ⟨rfl, rfl, lookupWrittenSlot state.locals (s!"%{index}") query value⟩

end EsmetaIR.Proofs
