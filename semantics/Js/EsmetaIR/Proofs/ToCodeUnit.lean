import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- ESMeta converts a mathematical value by truncating toward zero and keeping
the low sixteen bits. Other value types have no CodeUnit conversion. -/
def toCodeUnitTransition : Value → Except EvalError Value
  | .math value =>
    if value.den == 0 then .error .invalidConversion
    else .ok (.codeUnit ((Int.tdiv value.num value.den) % 65536).toNat)
  | _ => .error .invalidConversion

theorem evalToCodeUnit (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalConversion program (fuel + 1) state .toCodeUnit operand = (do
      let (value, next) ← evalExpr program fuel state operand
      (toCodeUnitTransition value).map (fun unit => (unit, next))) := by
  rw [evalConversion]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    cases value <;> try rfl
    case math value =>
      change (if value.valid then .ok (.codeUnit (value.truncToInt % 65536).toNat, next)
        else .error .invalidConversion) =
        (toCodeUnitTransition (.math value)).map (fun unit => (unit, next))
      by_cases h : value.den = 0 <;>
        simp [toCodeUnitTransition, MathNumber.valid, MathNumber.truncToInt, Except.map, h]

end EsmetaIR.Proofs
