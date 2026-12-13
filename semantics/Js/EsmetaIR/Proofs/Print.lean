import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- A print evaluates its operand once and appends one entry to the resulting
state's output. An operand or rendering failure propagates. -/
theorem evalPrint (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalInst program (fuel + 1) state (.print operand) = (do
      let (value, next) ← evalExpr program fuel state operand
      let line ← renderPrint next value
      .ok ({ next with stdout := next.stdout ++ [line] }, .normal)) := by
  rw [evalInst]

theorem printStringUnits (state : IrState) (units : List UInt16) :
    renderPrint state (.strUtf16 units) = .ok (IrText.mk units) := rfl

theorem printBoolean (state : IrState) (value : Bool) :
    renderPrint state (.bool value) = renderIrValue state (.bool value) := by
  unfold renderPrint
  cases renderIrValue state (.bool value) <;> rfl

end EsmetaIR.Proofs
