import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- An EConvert dispatches the original operator and operand in the current
state, consuming the same expression fuel as the other expression branches. -/
theorem evalEConvert (program : Program) (fuel : Nat) (state : IrState)
    (operator : COp) (operand : Expr) :
    evalExpr program (fuel + 1) state (.convert operator operand) =
      evalConversion program fuel state operator operand := by
  rw [evalExpr]

/-- A failure in the operand precedes the operator's conversion rules,
including any optional radix evaluation. -/
theorem evalEConvertOperandError (program : Program) (fuel : Nat) (state : IrState)
    (operator : COp) (operand : Expr) (error : EvalError)
    (failed : evalExpr program fuel state operand = .error error) :
    evalExpr program (fuel + 1 + 1) state (.convert operator operand) = .error error := by
  rw [evalEConvert, evalConversion, failed]
  rfl

end EsmetaIR.Proofs
