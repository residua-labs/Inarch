import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- The pinned interpreter evaluates the operand once, then removes the
maximal whitespace prefix or suffix from its string value. -/
theorem evalETrim (program : Program) (fuel : Nat) (state : IrState)
    (operand : Expr) (starting : Bool) :
    evalExpr program (fuel + 1) state (.trim operand starting) =
      (evalExpr program fuel state operand).bind (fun
        | (.str text, next) =>
          let chars := text.toList
          let kept := if starting then chars.dropWhile strNumericWhiteSpace
            else (chars.reverse.dropWhile strNumericWhiteSpace).reverse
          .ok (.str (String.mk kept), next)
        | (.strUtf16 units, next) =>
          let whitespace := fun (unit : UInt16) => strNumericWhiteSpaceCode unit.toNat
          let kept := if starting then units.dropWhile whitespace
            else (units.reverse.dropWhile whitespace).reverse
          .ok (Value.ofUtf16String kept, next)
        | _ => .error (.typeMismatch "ETrim expects String")) := by
  rw [evalExpr]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    cases value <;> rfl

end EsmetaIR.Proofs
