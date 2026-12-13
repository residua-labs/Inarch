import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-! The pinned ESMeta Interpreter.eval(Expr) returns these literals without
accessing State. The theorems use the lowered payload and the complete input
state. The string payloads are Lean Unicode scalar strings and the code-unit
payloads represent the reference's UTF-16 code units as natural numbers. -/

theorem evalEBool (program : Program) (fuel : Nat) (state : IrState) (value : Bool) :
    evalExpr program (fuel + 1) state (.bool value) = .ok (.bool value, state) := by
  rw [evalExpr]

theorem evalEUndef (program : Program) (fuel : Nat) (state : IrState) :
    evalExpr program (fuel + 1) state .undef = .ok (.undef, state) := by
  rw [evalExpr]

theorem evalENull (program : Program) (fuel : Nat) (state : IrState) :
    evalExpr program (fuel + 1) state .null = .ok (.null, state) := by
  rw [evalExpr]

theorem evalEBigInt (program : Program) (fuel : Nat) (state : IrState) (value : Int) :
    evalExpr program (fuel + 1) state (.bigint value) = .ok (.bigint value, state) := by
  rw [evalExpr]

theorem evalECodeUnit (program : Program) (fuel : Nat) (state : IrState) (value : Nat) :
    evalExpr program (fuel + 1) state (.codeUnit value) = .ok (.codeUnit value, state) := by
  rw [evalExpr]

theorem evalEEnum (program : Program) (fuel : Nat) (state : IrState) (name : String) :
    evalExpr program (fuel + 1) state (.enum name) = .ok (.enum name, state) := by
  rw [evalExpr]

theorem evalEGrammarSymbol (program : Program) (fuel : Nat) (state : IrState)
    (name : String) (params : List Bool) :
    evalExpr program (fuel + 1) state (.grammarSymbol name params) =
      .ok (.grammarSymbol (.mk name params), state) := by
  rw [evalExpr]

theorem evalEInfinity (program : Program) (fuel : Nat) (state : IrState) (positive : Bool) :
    evalExpr program (fuel + 1) state (.infinity positive) = .ok (.infinity positive, state) := by
  rw [evalExpr]

theorem evalEMath (program : Program) (fuel : Nat) (state : IrState) (value : MathNumber) :
    evalExpr program (fuel + 1) state (.math value) = .ok (.math value, state) := by
  rw [evalExpr]

theorem evalENumber (program : Program) (fuel : Nat) (state : IrState) (value : Float) :
    evalExpr program (fuel + 1) state (.number value) = .ok (.number value, state) := by
  rw [evalExpr]

theorem evalEStr (program : Program) (fuel : Nat) (state : IrState) (value : String) :
    evalExpr program (fuel + 1) state (.str value) = .ok (.str value, state) := by
  rw [evalExpr]

end EsmetaIR.Proofs
