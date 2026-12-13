import EsmetaIR.Eval

namespace EsmetaIR.Proofs

private def stringRadix (program : Program) (fuel : Nat) (state : IrState) :
    Option Expr → Except EvalError (Int × IrState)
  | none => .ok (10, state)
  | some operand => do
    let (value, next) ← evalExpr program fuel state operand
    match value with
    | .math exact =>
      let integer := exact.truncToInt
      if exact.isInteger && -2147483648 <= integer && integer <= 2147483647 then
        .ok (integer, next)
      else .error .invalidConversion
    | _ => .error .invalidConversion

/-- Strings bypass radix evaluation. Numeric inputs evaluate and validate the
radix in the outgoing operand state. BigInt uses the JVM decimal fallback for
radices outside the printable digit range. -/
def toStrTransition (program : Program) (fuel : Nat) (state : IrState) (radix : Option Expr) :
    Value → EvalResult
  | .str text => .ok (.str text, state)
  | .strUtf16 units => .ok (.strUtf16 units, state)
  | .bigint integer => do
    let (base, next) ← stringRadix program fuel state radix
    let rendered := bigintToRadixString integer (if 2 <= base && base <= 36 then base else 10)
    .ok (.str rendered, next)
  | .number number => do
    let (base, next) ← stringRadix program fuel state radix
    match binary64ToRadixString number base with
    | some text => .ok (.str text, next)
    | none => .error (.unsupportedConstructor "COp.ToStr.number")
  | _ => .error .invalidConversion

theorem evalToStr (program : Program) (fuel : Nat) (state : IrState) (operand : Expr)
    (radix : Option Expr) :
    evalConversion program (fuel + 1) state (.toStr radix) operand = (do
      let (value, next) ← evalExpr program fuel state operand
      toStrTransition program fuel next radix value) := by
  rw [evalConversion]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    cases value <;> rfl

end EsmetaIR.Proofs
