import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- Evaluates present children in slot order and keeps absent slots in the AST. -/
def syntacticChildren (program : Program) :
    Nat → List (Option Expr) → IrState → Except EvalError (List (Option AstValue) × IrState)
  | 0, _, _ => .error .fuelExhausted
  | _ + 1, [], state => .ok ([], state)
  | fuel + 1, child :: rest, state =>
    let first : Except EvalError (Option AstValue × IrState) := match child with
      | none => .ok (none, state)
      | some operand => (evalExpr program fuel state operand).bind fun
        | (.ast ast, next) => .ok (some ast, next)
        | _ => .error (.typeMismatch "ESyntactic child expects AST")
    first.bind fun (ast, next) =>
      (syntacticChildren program fuel rest next).map fun (children, final) =>
        (ast :: children, final)

private theorem evalAstChildList_eq (program : Program) (fuel : Nat) (state : IrState)
    (children : List (Option Expr)) :
    evalAstChildList program fuel state children = syntacticChildren program fuel children state := by
  induction fuel generalizing state children with
  | zero => simp [evalAstChildList, syntacticChildren]
  | succ fuel ih =>
    cases children with
    | nil => simp [evalAstChildList, syntacticChildren]
    | cons child rest =>
      rw [evalAstChildList.eq_def, syntacticChildren.eq_def]
      have tailEq (ast : Option AstValue) (next : IrState) :
          (evalAstChildList program fuel next rest).bind (fun (tail, final) =>
            .ok (ast :: tail, final)) =
          (syntacticChildren program fuel rest next).map (fun (tail, final) =>
            (ast :: tail, final)) := by
        rw [ih]
        cases syntacticChildren program fuel rest next <;> rfl
      cases child with
      | none => exact tailEq none state
      | some operand =>
        cases outcome : evalExpr program fuel state operand with
        | error => simp [outcome, Bind.bind, Except.bind]
        | ok pair =>
          rcases pair with ⟨value, next⟩
          cases value <;> simp [outcome, Bind.bind, Except.bind]
          case ast ast => simpa only [Except.bind] using tailEq (some ast) next

theorem evalESyntactic (program : Program) (fuel : Nat) (state : IrState) (name : String)
    (params : List Bool) (rhs : Nat) (children : List (Option Expr)) :
    evalExpr program (fuel + 1) state (.syntactic name params rhs children) =
      (syntacticChildren program fuel children state).map (fun (slots, final) =>
        let id : AstNodeId := { origin := "runtime-ast", index := final.nextAstNode }
        (.ast (.syntactic name params rhs slots none (some id)),
          { final with nextAstNode := final.nextAstNode + 1 })) := by
  rw [evalExpr, evalAstChildList_eq]
  cases syntacticChildren program fuel children state <;> rfl

end EsmetaIR.Proofs
