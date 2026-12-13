import EsmetaIR.Eval
import Lean

namespace EsmetaIR.Proofs

local macro "roundingResult" : term =>
  pure (Lean.mkIdent (.str (.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR") "numberOracleResult"))

local macro "unfoldRounding" : tactic => do
  let name := Lean.Name.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR"
  let result := Lean.mkIdent (.str name "numberOracleResult")
  let value := Lean.mkIdent (.str name "numberOracleValue")
  `(tactic| unfold $result:ident $value:ident)

private theorem roundingPreservesState (program : Program) (state : IrState) (value : MathNumber) :
    roundingResult program state (mathNumberOracleRequest value) =
      ((match List.lookup (mathNumberOracleRequest value) program.numberOracleResults with
        | none => .error (.numberOracle (mathNumberOracleRequest value))
        | some bits => .ok (.number (binary64Float bits))) : Except EvalError Value).map (·, state) := by
  unfoldRounding
  cases List.lookup (mathNumberOracleRequest value) program.numberOracleResults <;> rfl

private def roundedDecimal (program : Program) (value : MathNumber) : Except EvalError Value :=
  let request := mathNumberOracleRequest value
  match List.lookup request program.numberOracleResults with
  | none => .error (.numberOracle request)
  | some bits => .ok (.number (binary64Float bits))

private def numberInfinity (positive : Bool) : Value :=
  .number (binary64Float (if positive then 0x7ff0000000000000 else 0xfff0000000000000))

private def numberNaN : Value := .number ((0.0 / 0.0) : Float)

private def numericString (program : Program) (parsed : StringNumericParse) : Except EvalError Value :=
  match parsed with
  | .nan => .ok numberNaN
  | .infinity positive => .ok (numberInfinity positive)
  | .exact value negative =>
    let signed := if negative then value.neg else value
    if negative && signed.num == 0 then .ok (.number (binary64Float 0x8000000000000000))
    else roundedDecimal program signed

/-- ToNumber preserves boxed Number values. Mathematical and string values use
the pinned binary64 rounding evidence. String syntax determines NaN, infinity
and negative zero before any rounding lookup. -/
def toNumberTransition (program : Program) : Value → Except EvalError Value
  | .math value =>
    if !value.valid then .error .invalidConversion
    else if value.hasTerminatingDecimal then roundedDecimal program value
    else .error (.unsupportedConstructor "COp.ToNumber.math.non-terminating-decimal")
  | .infinity positive => .ok (numberInfinity positive)
  | .number value => .ok (.number value)
  | .str text => numericString program (parseStringNumericLiteral text)
  | .strUtf16 _ => .ok numberNaN
  | _ => .error .invalidConversion

theorem evalToNumber (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalConversion program (fuel + 1) state .toNumber operand = (do
      let (value, next) ← evalExpr program fuel state operand
      (toNumberTransition program value).map (fun output => (output, next))) := by
  rw [evalConversion]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    cases value <;> try rfl
    case math value =>
      simp only [bind, Except.bind, toNumberTransition]
      split
      · rfl
      · split
        · exact roundingPreservesState program next value
        · rfl
    case str text =>
      simp only [bind, Except.bind, toNumberTransition]
      cases parseStringNumericLiteral text with
      | nan => rfl
      | infinity => rfl
      | exact value negative =>
        let signed := if negative then value.neg else value
        by_cases zero : (negative && signed.num == 0) = true
        · simp only [numericString, zero, if_true]
          rfl
        · simp only [numericString, zero, if_false]
          exact roundingPreservesState program next signed

end EsmetaIR.Proofs
