import EsmetaIR.Eval

namespace EsmetaIR.Proofs

private def units (c : Char) : Nat := if c.toNat ≤ 0xffff then 1 else 2

private theorem foldedUnits (chars : List Char) (base : Nat) :
    chars.foldl (fun total c => total + units c) base = base + (chars.map units).sum := by
  induction chars generalizing base with
  | nil => simp
  | cons c rest ih => simp [ih, Nat.add_assoc]

private theorem utf16Size (s : String) : utf16Length s = (s.toList.map units).sum := by
  change s.data.foldl (fun total c => total + units c) 0 = (s.data.map units).sum
  rw [foldedUnits, Nat.zero_add]

private def addressSize (st : IrState) (address : HeapAddress) : Except EvalError MathNumber :=
  match st.lookupAddress address with
  | some (.list values) => .ok (.ofInt (Int.ofNat values.length))
  | some _ => .error (.typeMismatch "ESizeOf expects sized value")
  | none => .error (.infrastructureFailure s!"dangling address {address.label}")

/-- The pinned interpreter measures strings in UTF-16 and syntactic ASTs
by their child slots. Heap sizes are defined for list objects. -/
def sizeTransition (st : IrState) : Value → Except EvalError MathNumber
  | .str s => .ok (.ofInt (Int.ofNat (s.toList.map units).sum))
  | .strUtf16 units => .ok (.ofInt (Int.ofNat units.length))
  | .addr id => addressSize st (.dynamic id)
  | .namedAddr name => addressSize st (.named name)
  | .ast (.syntactic _ _ _ children _ _) => .ok (.ofInt (Int.ofNat children.length))
  | .ast (.lexical _ _ _) => .ok 0
  | _ => .error (.typeMismatch "ESizeOf expects sized value")

private theorem sizeOfValue_eq (st : IrState) (value : Value) :
    sizeOfValue st value = sizeTransition st value := by
  cases value <;> simp [sizeOfValue, sizeTransition, utf16Size, addressSize,
    IrState.lookupHeapValue, Value.heapAddress?]
  case addr id =>
    cases h : st.lookupAddress (.dynamic id) with
    | none => simp [h]
    | some obj => cases obj <;> simp [h]
  case namedAddr name =>
    cases h : st.lookupAddress (.named name) with
    | none => simp [h]
    | some obj => cases obj <;> simp [h]
  case ast ast => cases ast <;> rfl

theorem evalESizeOf (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalExpr program (fuel + 1) state (.sizeOf operand) =
      (evalExpr program fuel state operand).bind (fun (value, next) =>
        (sizeTransition next value).map (fun size => (Value.math size, next))) := by
  rw [evalExpr]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    change (sizeOfValue next value).bind (fun size => .ok (Value.math size, next)) =
      (sizeTransition next value).map (fun size => (Value.math size, next))
    rw [sizeOfValue_eq]
    cases sizeTransition next value <;> rfl

end EsmetaIR.Proofs
