import EsmetaIR.Eval

namespace EsmetaIR.Proofs

private def numberReply (program : Program) (request : NumberOracleRequest) : Except EvalError Float :=
  match List.lookup request program.numberOracleResults with
  | some word => .ok (binary64Float word)
  | none => .error (.numberOracle request)

private def roundedPower (program : Program) (base exponent : MathNumber) : Except EvalError Value := do
  unless base.hasTerminatingDecimal && exponent.hasTerminatingDecimal do
    throw (.unsupportedConstructor "bop.Pow.non-terminating-decimal")
  let baseBits ← numberReply program (mathNumberOracleRequest base)
  let exponentBits ← numberReply program (mathNumberOracleRequest exponent)
  let result ← numberReply program (.pow (floatBinary64 baseBits) (floatBinary64 exponentBits))
  if result.isInf then return .infinity (result > 0.0)
  match mathOfBinary64 result with
  | some value => .ok (.math value)
  | none => .error .invalidBinaryOperation

private def decimalPower (base exponent : MathNumber) : Option (Except EvalError MathNumber) :=
  if !base.valid || !exponent.valid then some (.error .invalidBinaryOperation)
  else
    let n := exponent.truncToInt
    if exponent.isInteger && 0 ≤ n && n ≤ 2147483647 then
      some (if n > 999999999 then .error (.infrastructureFailure "bop.Pow.decimal-exponent-out-of-range")
            else .ok (base.powNat n.natAbs))
    else none

/-- The pinned power operation distinguishes Number, Math and BigInt operands.
Number and general-exponent Math use binary64 oracle replies. Nonnegative
32-bit Math exponents use decimal power, and BigInt narrows its exponent. -/
def powerTransition (program : Program) : Value → Value → Except EvalError Value
  | .number left, .number right =>
    (numberReply program (.pow (floatBinary64 left) (floatBinary64 right))).map Value.number
  | .math base, .math exponent =>
    match decimalPower base exponent with
    | some result => result.map Value.math
    | none => roundedPower program base exponent
  | .bigint base, .bigint exponent =>
    let narrowed := int32OfInt exponent
    if narrowed < 0 then .error .invalidBinaryOperation
    else .ok (.bigint (base ^ narrowed.natAbs))
  | _, _ => .error .invalidBinaryOperation

/-- Power evaluates the base first, then the exponent in the resulting state.
It preserves the exponent's state on success and propagates the first fault. -/
theorem evalBinaryPow (program : Program) (fuel : Nat) (state : IrState) (base exponent : Expr) :
    evalExpr program (fuel + 1) state (.binary .pow base exponent) =
      (evalExpr program fuel state base).bind (fun (left, afterBase) =>
        (evalExpr program fuel afterBase exponent).bind (fun (right, afterExponent) =>
          (powerTransition program left right).map (·, afterExponent))) := by
  rw [evalExpr]
  cases evalExpr program fuel state base with
  | error => rfl
  | ok first =>
    obtain ⟨left, next⟩ := first
    simp only [bind, Except.bind]
    cases evalExpr program fuel next exponent with
    | error => rfl
    | ok second =>
      obtain ⟨right, final⟩ := second
      cases left <;> cases right <;> try rfl
      case number.number left right =>
        let request := NumberOracleRequest.pow (floatBinary64 left) (floatBinary64 right)
        change (numberReply program request).map (fun result => (Value.number result, final)) =
          ((numberReply program request).map Value.number).map (·, final)
        cases h : List.lookup request program.numberOracleResults <;> simp [numberReply, h] <;> rfl
      case bigint.bigint left right =>
        change (match (bigIntPow left right).map Value.bigint with
          | .error (.numberOracle _) => _
          | result => result.map (·, final)) = _
        by_cases h : int32OfInt right < 0 <;> simp [powerTransition, bigIntPow, h] <;> rfl
  all_goals intro impossible; cases impossible

end EsmetaIR.Proofs
