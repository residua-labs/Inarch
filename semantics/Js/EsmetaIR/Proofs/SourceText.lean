import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- ESMeta's JVM trim removes code points U+0000 through U+0020 from
both ends of the text produced by its grammar stringifier. -/
def sourceTextResult (program : Program) (state : IrState) : Value → EvalResult
  | .ast ast =>
    (astGrammarText 256 program ast).map fun text =>
      let trimChar (c : Char) := c.toNat <= 32
      (.str ((text.toSubstring.dropWhile trimChar).dropRightWhile trimChar).toString, state)
  | _ => .error (.typeMismatch "ESourceText expects AST")

theorem evalSourceText (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalExpr program (fuel + 1) state (.sourceText operand) =
      (evalExpr program fuel state operand).bind fun (value, next) =>
        sourceTextResult program next value := by
  rw [evalExpr]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    cases value <;> rfl

end EsmetaIR.Proofs
