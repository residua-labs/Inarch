import EsmetaIR.Eval

namespace EsmetaIR.Proofs

private def allocateKeyList (state : IrState) (keys : List Value) : EvalResult :=
  .ok (state.alloc (.list keys))

private def sortedMapKeys (program : Program) (state : IrState) (pairs : List (Value × Value)) :
    EvalResult := do
  let (entries, next) ← collectIntKeys program state pairs
  allocateKeyList next ((sortIntKeys entries).map fun entry => .str entry.1)

/-- Record keys are field names. Map keys preserve insertion order unless the
instruction requests the integer-sorted subset. Either result is a fresh list. -/
def keysTransition (program : Program) (state : IrState) (target : Value) (sort : Bool) :
    EvalResult := do
  let some address := target.heapAddress? | throw (.typeMismatch "EKeys expects address")
  match state.lookupAddress address with
  | some (.record _ fields) => allocateKeyList state (fields.map fun field => .str field.1)
  | some (.map entries) =>
    if sort then sortedMapKeys program state entries
    else allocateKeyList state (entries.map Prod.fst)
  | some _ => throw (.typeMismatch "EKeys expects record or map")
  | none => throw (.infrastructureFailure s!"dangling address {address.label}")

theorem evalKeys (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) (sort : Bool) :
    evalExpr program (fuel + 1) state (.keys operand sort) = (do
      let (target, next) ← evalExpr program fuel state operand
      keysTransition program next target sort) := by
  rw [evalExpr]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨target, next⟩
    change keysOfValue program next target sort = keysTransition program next target sort
    cases addressOf : target.heapAddress? with
    | none => simp [keysOfValue, keysTransition, addressOf] <;> rfl
    | some address =>
      cases lookup : next.lookupAddress address with
      | none => simp [keysOfValue, keysTransition, addressOf, lookup] <;> rfl
      | some object =>
        cases object <;> cases sort <;>
          simp [keysOfValue, keysTransition, addressOf, lookup, allocateKeyList, sortedMapKeys] <;> rfl

end EsmetaIR.Proofs
