import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- The pinned interpreter discards the fractional part of a finite numeric
operand. String parse failure produces undefined, while other kinds refuse. -/
def toBigIntTransition : Value → Except EvalError Value
  | .math value =>
    if value.den == 0 then .error .invalidConversion
    else .ok (.bigint (Int.tdiv value.num value.den))
  | .number value =>
    match mathOfBinary64 value with
    | some exact => .ok (.bigint (Int.tdiv exact.num exact.den))
    | none => .error .invalidConversion
  | .bigint value => .ok (.bigint value)
  | .str text => .ok ((parseStringBigInt text).elim .undef .bigint)
  | .strUtf16 _ => .ok .undef
  | _ => .error .invalidConversion

theorem evalToBigInt (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalConversion program (fuel + 1) state .toBigInt operand = (do
      let (value, next) ← evalExpr program fuel state operand
      (toBigIntTransition value).map (fun result => (result, next))) := by
  rw [evalConversion]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    cases value <;> try rfl
    case math value =>
      change (if value.valid then .ok (.bigint value.truncToInt, next) else .error .invalidConversion) =
        (toBigIntTransition (.math value)).map (fun result => (result, next))
      by_cases h : value.den = 0 <;>
        simp [toBigIntTransition, MathNumber.valid, MathNumber.truncToInt, Except.map, h]
    case number value =>
      change (match mathOfBinary64 value with
        | some exact => .ok (.bigint exact.truncToInt, next)
        | none => .error .invalidConversion) =
        (toBigIntTransition (.number value)).map (fun result => (result, next))
      simp only [toBigIntTransition]
      cases mathOfBinary64 value <;> rfl
    case str text =>
      change (match parseStringBigInt text with
        | some parsed => .ok (.bigint parsed, next)
        | none => .ok (.undef, next)) =
        (toBigIntTransition (.str text)).map (fun result => (result, next))
      simp only [toBigIntTransition]
      cases parseStringBigInt text <;> rfl

end EsmetaIR.Proofs
