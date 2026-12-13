import EsmetaIR.Eval

namespace EsmetaIR.Proofs

private def entriesInOrder (state : IrState) :
    List (Value × Value) → List (Value × Value) → Except EvalError (List (Value × Value))
  | [], entries => .ok entries
  | (key, value) :: pairs, entries => do
    let updated ← insertMapLiteralEntry state key value entries
    entriesInOrder state pairs updated

private theorem foldEntries (state : IrState) (pairs entries : List (Value × Value)) :
    pairs.foldlM (fun acc (key, value) => insertMapLiteralEntry state key value acc) entries =
      entriesInOrder state pairs entries := by
  induction pairs generalizing entries with
  | nil => rfl
  | cons pair rest ih =>
    rcases pair with ⟨key, value⟩
    simp only [List.foldlM_cons, entriesInOrder, ih]

private def mapScalarKey : Value → Bool
  | .ast _ => false
  | value => valueEqualitySupported value

theorem insertExistingScalarMapKey (state : IrState) (original duplicate first last : Value)
    (rest : List (Value × Value))
    (isScalar : mapScalarKey original = true)
    (duplicateScalar : mapScalarKey duplicate = true)
    (same : scalarValueEq original duplicate = true) :
    insertMapLiteralEntry state duplicate last ((original, first) :: rest) =
      .ok ((original, last) :: rest) := by
  cases original <;> cases duplicate <;>
    simp_all [mapScalarKey, valueEqualitySupported, insertMapLiteralEntry, mapLiteralKeyEq, mapLiteralKeyEq.compareKeys, bind, Except.bind]

/-- A map literal evaluates its entries left to right and then allocates one
map. A repeated key replaces the value in its original insertion position. -/
theorem evalMap (program : Program) (fuel : Nat) (state : IrState)
    (keyType valueType : IrType) (items : List (Expr × Expr)) :
    evalExpr program (fuel + 1) state (.map keyType valueType items) = (do
      let (pairs, next) ← evalPairExprList program fuel state items
      let entries ← entriesInOrder next pairs []
      .ok (next.alloc (.map entries))) := by
  rw [evalExpr]
  cases evalPairExprList program fuel state items with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨pairs, next⟩
    simp only [bind, Except.bind, exprFailureLift, foldEntries]

end EsmetaIR.Proofs
