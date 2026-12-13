import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- ESMeta's EYet branch throws a Metalanguage refusal with the supplied message. -/
theorem evalEYet (program : Program) (fuel : Nat) (state : IrState) (message : String) :
    evalExpr program (fuel + 1) state (.yet message) =
      .error (.unsupportedConstructor ("EYet:" ++ message)) := by
  rw [evalExpr]
  simp [toString]

end EsmetaIR.Proofs
