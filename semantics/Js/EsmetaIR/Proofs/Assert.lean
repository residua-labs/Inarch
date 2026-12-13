import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- A successful assertion preserves its operand's state. A failure from
ESMeta's NotSupported class is ignored after preserving completed effects.
All other operand faults propagate. -/
theorem evalAssert (program : Program) (fuel : Nat) (before : IrState) (expr : Expr) :
    evalInst program (fuel + 1) before (.assert expr) =
      match evalExpr (error := EvalError × IrState) program fuel before expr with
      | .ok (.bool true, next) => .ok (next, .normal)
      | .ok _ => .error .assertionFailure
      | .error (fault, next) =>
        if isPinnedNotSupported fault then .ok (next, .normal) else .error fault := by
  rw [evalInst]
  cases evalExpr (error := EvalError × IrState) program fuel before expr with
  | error fault => cases fault <;> rfl
  | ok result =>
    obtain ⟨value, next⟩ := result
    cases value <;> try rfl
    rename_i flag
    cases flag <;> rfl

/-- Ignoring a nested unsupported expression keeps earlier allocations and
does not run the remaining list elements. -/
theorem assertPreservesEffectsBeforeUnsupported (program : Program) (fuel : Nat)
    (state : IrState) (reason : String) :
    evalInst program (fuel + 6) state
        (.assert (.list [.list [], .yet reason, .list []])) =
      .ok ((state.alloc (.list [])).2, .normal) := by
  rw [evalAssert]
  simp [evalExpr, evalExprList, isPinnedNotSupported, bind, Except.bind, pure, Except.pure,
    String.toList, List.isPrefixOf]
