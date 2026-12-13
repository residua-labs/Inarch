import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- Pinned `EDebug` evaluates its operand and returns that value with the
operand's state. ESMeta's `debug` only writes a diagnostic line to stderr,
which is outside the modeled IR state; the returned value and state are the
operand's, and an operand fault propagates unchanged. -/
theorem evalEDebug (program : Program) (fuel : Nat) (state : IrState) (sub : Expr) :
    evalExpr program (fuel + 1) state (.debug sub) = evalExpr program fuel state sub := by
  rw [evalExpr]

end EsmetaIR.Proofs
