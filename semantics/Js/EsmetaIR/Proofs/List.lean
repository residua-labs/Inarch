import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- Evaluates each list item from left to right, carrying the preceding item's
state and returning the first fault. The explicit budget is Lean's IR fuel. -/
def listOperands (program : Program) :
    Nat → List Expr → IrState → Except EvalError (List Value × IrState)
  | 0, _, _ => .error .fuelExhausted
  | _ + 1, [], state => .ok ([], state)
  | fuel + 1, operand :: rest, state =>
    (evalExpr program fuel state operand).bind fun (item, next) =>
      (listOperands program fuel rest next).map fun (items, final) =>
        (item :: items, final)

theorem evalExprList_eq (program : Program) (fuel : Nat) (args : List Expr)
    (state : IrState) : evalExprList program fuel state args = listOperands program fuel args state := by
  induction fuel generalizing args state with
  | zero => simp [evalExprList, listOperands]
  | succ fuel ih =>
    cases args with
    | nil => simp [evalExprList, listOperands]
    | cons operand rest =>
      rw [evalExprList, listOperands]
      cases evalExpr program fuel state operand with
      | error => rfl
      | ok pair =>
        rcases pair with ⟨item, next⟩
        change (evalExprList program fuel next rest).bind (fun (items, final) =>
          .ok (item :: items, final)) = (listOperands program fuel rest next).map (fun (items, final) =>
          (item :: items, final))
        rw [ih]
        cases listOperands program fuel rest next <;> rfl

theorem evalEList (program : Program) (fuel : Nat) (state : IrState) (operands : List Expr) :
    evalExpr program (fuel + 1) state (.list operands) =
      (listOperands program fuel operands state).map (fun (values, final) =>
        (Value.addr final.nextAddr, { final with
          heap := final.heap.insert final.nextAddr (.list values), nextAddr := final.nextAddr + 1 })) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel operands state <;> rfl

end EsmetaIR.Proofs
