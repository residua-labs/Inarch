import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- Parsing evaluates the source before the rule. A reference interpreter
fault produces a fresh list at the last state reached by either operand. -/
theorem evalParse (program : Program) (fuel : Nat) (state : IrState) (code rule : Expr) :
    evalExpr program (fuel + 1) state (.parse code rule) =
      let operands : Except (EvalError × IrState) (Value × IrState) := do
        let (source, afterCode) ← evalExpr (error := EvalError × IrState) program fuel state code
        let (grammar, afterRule) ← evalExpr (error := EvalError × IrState) program fuel afterCode rule
        (evalParseOperands program afterRule source grammar).mapError (·, afterRule)
      match operands with
      | .ok result => .ok result
      | .error (fault, beforeList) =>
        if isParseBoundary fault then .error fault
        else
          let (address, afterList) := beforeList.alloc (.list [])
          .ok (address, afterList) := by
  rw [evalExpr]
  rfl

theorem parseRetainsSourceEffects (program : Program) (fuel : Nat) (state : IrState) (reason : String) :
    evalExpr program (fuel + 6) state (.parse (.list [.list [], .yet reason]) (.list [])) =
      .ok ((state.alloc (.list [])).2.alloc (.list [])) := by
  rw [evalParse]
  simp [evalExpr, evalExprList, isParseBoundary, isPinnedNotSupported, bind, Except.bind,
    pure, Except.pure, String.toList, List.isPrefixOf]

theorem parseKeepsMissingObservation (program : Program) :
    evalParseOperands { program with parseOracleResults := [] }
        { IrState.empty with parseReplay := some [] } (.str "1") (.grammarSymbol (.mk "NumericLiteral" [])) =
      .error (.hostBoundary "EParse.observation-missing:NumericLiteral") := rfl

end EsmetaIR.Proofs
