import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- A random expression replays the next observed ESMeta Number and consumes
    exactly that draw. Missing and invalid observations report their own faults. -/
theorem evalERandom (program : Program) (fuel : Nat) (state : IrState) :
    evalExpr program (fuel + 1) state .random =
      match state.randomReplay with
      | [] => .error (.hostBoundary "ERandom")
      | bits :: remaining =>
        if bits < 0x3ff0000000000000 then
          .ok (.number (binary64Float bits), { state with randomReplay := remaining })
        else .error (.infrastructureFailure "ERandom observation is outside [0, 1)") := by
  rw [evalExpr] <;> rfl

end EsmetaIR.Proofs
