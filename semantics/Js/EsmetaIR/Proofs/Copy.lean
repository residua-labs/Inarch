import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- A shallow copy gives the same object contents a fresh dynamic address. -/
def copyTransition (st : IrState) (value : Value) : EvalResult :=
  match value with
  | .addr id => copyAt (.dynamic id)
  | .namedAddr name => copyAt (.named name)
  | _ => .error (.typeMismatch "ECopy expects address")
where
  copyAt address :=
    match st.lookupAddress address with
    | none => .error (.infrastructureFailure s!"dangling address {address.label}")
    | some obj => .ok (.addr st.nextAddr,
      { st with heap := st.heap.insert st.nextAddr obj, nextAddr := st.nextAddr + 1 })

private theorem copyValue_eq (st : IrState) (value : Value) :
    copyValue st value = copyTransition st value := by
  cases value <;> simp only [copyValue, copyTransition, Value.heapAddress?, copyTransition.copyAt]
  case addr id => cases st.lookupAddress (.dynamic id) <;> rfl
  case namedAddr name => cases st.lookupAddress (.named name) <;> rfl

theorem evalECopy (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalExpr program (fuel + 1) state (.copy operand) =
      (evalExpr program fuel state operand).bind (fun (value, next) => copyTransition next value) := by
  rw [evalExpr]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    exact copyValue_eq next value

end EsmetaIR.Proofs
