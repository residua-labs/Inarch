import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- A lexical AST wraps the evaluated string in a fresh node of the requested production. -/
theorem evalELexical (program : Program) (fuel : Nat) (state : IrState)
    (production : String) (operand : Expr) :
    evalExpr program (fuel + 1) state (.lexical production operand) =
      (evalExpr program fuel state operand).bind (fun
        | (.str text, next) =>
          let id : AstNodeId := { origin := "runtime-ast", index := next.nextAstNode }
          .ok (.ast (.lexical production text (some id)), { next with nextAstNode := next.nextAstNode + 1 })
        | _ => .error (.typeMismatch "ELexical expects String")) := by
  rw [evalExpr]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    cases value <;> rfl

end EsmetaIR.Proofs
