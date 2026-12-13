import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- The exact rational represented by a finite binary64, including subnormals.
The Boolean sign applies before normalization and either signed zero gives
mathematical zero. -/
def exactBinary64Math (value : Float) : Option MathNumber :=
  if !value.isFinite then none
  else
    let bits := (floatBinary64 value).toNat
    let exponent := bits / 2^52 % 2^11
    let fraction := bits % 2^52
    let mantissa := if exponent = 0 then fraction else 2^52 + fraction
    let power : Int := if exponent = 0 then -1074 else Int.ofNat exponent - 1075
    let coefficient := if bits < 2^63 then Int.ofNat mantissa else -(Int.ofNat mantissa)
    if mantissa == 0 then some 0
    else if power < 0 then
      some (MathNumber.normalize { num := coefficient, den := Int.ofNat (2 ^ power.natAbs) })
    else
      some (MathNumber.normalize { num := coefficient * Int.ofNat (2 ^ power.natAbs), den := 1 })

private theorem mathOfBinary64Matches (value : Float) :
    mathOfBinary64 value = exactBinary64Math value := by
  unfold mathOfBinary64 exactBinary64Math
  split
  · rfl
  · simp only [Nat.reducePow, beq_iff_eq, Nat.add_comm 4503599627370496,
      ← Nat.not_lt, ← Int.not_lt, ite_not]
    rfl

/-- The pinned conversion embeds mathematical values, BigInts and CodeUnits.
Number conversion is exact and refuses nonfinite IEEE 754 values. -/
def toMathTransition : Value → Except EvalError Value
  | .math value => .ok (.math value)
  | .bigint value => .ok (.math { num := value, den := 1 })
  | .codeUnit value =>
    if value < 2^16 then .ok (.math { num := Int.ofNat value, den := 1 })
    else .error .invalidConversion
  | .number value =>
    match exactBinary64Math value with
    | some result => .ok (.math result)
    | none => .error .invalidConversion
  | _ => .error .invalidConversion

theorem evalToMath (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalConversion program (fuel + 1) state .toMath operand = (do
      let (value, next) ← evalExpr program fuel state operand
      (toMathTransition value).map (fun result => (result, next))) := by
  rw [evalConversion]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    cases value <;> try rfl
    case codeUnit value =>
      change (if value < 65536 then .ok (.math (.ofInt (Int.ofNat value)), next)
        else .error .invalidConversion) =
        (toMathTransition (.codeUnit value)).map (fun result => (result, next))
      by_cases h : value < 65536 <;> simp [toMathTransition, h, MathNumber.ofInt, Except.map]
    case number value =>
      change (match mathOfBinary64 value with
        | some result => .ok (.math result, next)
        | none => .error .invalidConversion) =
        (toMathTransition (.number value)).map (fun result => (result, next))
      simp only [toMathTransition]
      rw [mathOfBinary64Matches]
      cases exactBinary64Math value <;> rfl

end EsmetaIR.Proofs
