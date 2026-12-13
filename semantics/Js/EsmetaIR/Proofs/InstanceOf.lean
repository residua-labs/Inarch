import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- The empty grammar symbol matches syntactic ASTs. A named symbol compares the root name. -/
def matchesProduction (base target : Value) : Bool :=
  match base, target with
  | .ast (.syntactic _ _ _ _ _ _), .grammarSymbol (.mk "" _) => true
  | .ast (.syntactic name _ _ _ _ _), .grammarSymbol (.mk target _) => name == target
  | .ast (.lexical name _ _), .grammarSymbol (.mk target _) => name == target
  | _, _ => false

theorem evalEInstanceOf (program : Program) (fuel : Nat) (state : IrState) (base target : Expr) :
    evalExpr program (fuel + 1) state (.instanceOf base target) =
      (evalExpr program fuel state base).bind (fun (value, next) =>
        (evalExpr program fuel next target).map (fun (symbol, final) =>
          (.bool (matchesProduction value symbol), final))) := by
  rw [evalExpr]
  cases evalExpr program fuel state base with
  | error => rfl
  | ok first =>
    rcases first with ⟨value, next⟩
    simp only [Bind.bind, Except.bind]
    cases evalExpr program fuel next target with
    | error => rfl
    | ok second =>
      rcases second with ⟨symbol, final⟩
      cases value <;> try rfl
      case ast ast =>
        cases ast <;> cases symbol <;> try rfl
        all_goals cases ‹GrammarSymbolValue› <;> try rfl
        case syntactic.grammarSymbol.mk name params rhs children text id target args =>
          cases target with
          | mk chars => cases chars <;> rfl
        all_goals rfl

end EsmetaIR.Proofs
