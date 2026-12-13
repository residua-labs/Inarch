import EsmetaIR.Eval
import Lean

namespace EsmetaIR.Proofs

private def shortCircuitResult : BOp → Value → Option Value
  | .and, .bool false => some (.bool false)
  | .or, .bool true => some (.bool true)
  | _, _ => none

-- These helpers handle the operator after evaluation of the two operands.
local macro "applyCapturedBinary" : term =>
  pure (Lean.mkIdent (.str (.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR") "binaryOpWithCaptures"))

local macro "exactPower" : term =>
  pure (Lean.mkIdent (.str (.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR") "exactMathPower?"))

local macro "approximatePower" : term =>
  pure (Lean.mkIdent (.str (.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR") "approximateMathPower"))

local macro "numberResult" : term =>
  pure (Lean.mkIdent (.str (.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR") "numberOracleResult"))

private def applyBinary (program : Program) (state : IrState) : BOp → Value → Value → EvalResult
  | .and, left, right => (binaryOp .and left right).map (·, state)
  | .or, left, right => (binaryOp .or left right).map (·, state)
  | .pow, .math base, .math exponent =>
    (match exactPower base exponent with
     | some result => result.map Value.math
     | none => approximatePower program base exponent).map (·, state)
  | op, left, right =>
    match applyCapturedBinary state op left right with
    | .error (.numberOracle request) => numberResult program state request
    | result => result.map (·, state)

/-- Binary expressions propagate the first operand fault. Only Boolean false for
And and Boolean true for Or skip the right operand. All other combinations
evaluate the right expression in the left expression's resulting state and
apply the operator using the final state's capture environments. -/
theorem evalBinaryExpression (program : Program) (fuel : Nat) (state : IrState)
    (op : BOp) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary op left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      match shortCircuitResult op first with
      | some result => pure (result, afterLeft)
      | none => do
        let (second, afterRight) ← evalExpr program fuel afterLeft right
        applyBinary program afterRight op first second) := by
  cases op <;> rw [evalExpr] <;> try rfl
  all_goals try (solve | intro impossible; cases impossible)
  all_goals
    cases evalExpr program fuel state left with
    | error => rfl
    | ok evaluated =>
      rcases evaluated with ⟨first, afterLeft⟩
      cases first <;> try rfl
      all_goals
        first
        | solve | rename_i bit; cases bit <;> rfl
        | simp only [bind, Except.bind, pure, Except.pure, shortCircuitResult]
          cases evalExpr program fuel afterLeft right with
          | error => rfl
          | ok evaluated =>
            rcases evaluated with ⟨second, afterRight⟩
            cases second <;> rfl

end EsmetaIR.Proofs
