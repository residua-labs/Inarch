import EsmetaIR.Proofs.ToNumber

namespace EsmetaIR.Proofs

/-- Approximation shares binary64 rounding with ToNumber on numeric inputs.
The conversion is undefined for strings. -/
def toApproxNumberTransition (program : Program) : Value → Except EvalError Value
  | .str _ | .strUtf16 _ => .error .invalidConversion
  | value => toNumberTransition program value

theorem evalToApproxNumber (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalConversion program (fuel + 1) state .toApproxNumber operand = (do
      let (value, next) ← evalExpr program fuel state operand
      (toApproxNumberTransition program value).map (fun output => (output, next))) := by
  have number := evalToNumber program fuel state operand
  rw [evalConversion] at number ⊢
  cases evaluated : evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    simp only [evaluated] at number
    cases value <;> first | exact number | rfl

end EsmetaIR.Proofs
