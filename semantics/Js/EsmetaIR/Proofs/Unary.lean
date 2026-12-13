import EsmetaIR.Eval
import Lean.Elab.Tactic.Omega

namespace EsmetaIR.Proofs

private theorem complementEq (x : Int) : ~~~x = -x - 1 := by
  cases x with
  | ofNat n => exact Int.negSucc_eq' n
  | negSucc n =>
    change (n : Int) = -(Int.negSucc n) - 1
    rw [Int.negSucc_eq']
    omega

def absTransition : Value → Except EvalError Value
  | .math n => .ok (.math (MathNumber.abs n))
  | _ => .error .invalidUnaryOperation

theorem unaryAbs (value : Value) :
    unaryOp .abs value = absTransition value := by
  cases value <;> rfl

def floorTransition : Value → Except EvalError Value
  | .math n => .ok (.math (MathNumber.floor n))
  | _ => .error .invalidUnaryOperation

theorem unaryFloor (value : Value) :
    unaryOp .floor value = floorTransition value := by
  cases value <;> rfl

def negTransition : Value → Except EvalError Value
  | .math n => .ok (.math (MathNumber.neg n))
  | .number n => .ok (.number (-n))
  | .bigint n => .ok (.bigint (-n))
  | .infinity positive => .ok (.infinity (!positive))
  | _ => .error .invalidUnaryOperation

theorem unaryNeg (value : Value) :
    unaryOp .neg value = negTransition value := by
  cases value <;> rfl

def notTransition : Value → Except EvalError Value
  | .bool b => .ok (.bool (!b))
  | _ => .error .invalidUnaryOperation

theorem unaryNot (value : Value) :
    unaryOp .not value = notTransition value := by
  cases value <;> rfl

def bnotTransition : Value → Except EvalError Value
  | .math n => .ok (.math (.ofInt (-int32OfInt (MathNumber.truncToInt n) - 1)))
  | .bigint n => .ok (.bigint (-n - 1))
  | .number n =>
    let narrowed :=
      if n.isNaN then 0
      else if n ≤ -2147483648.0 then -2147483648
      else if n ≥ 2147483647.0 then 2147483647
      else
        let magnitude := Int.ofNat n.abs.toUInt32.toNat
        if n < 0.0 then -magnitude else magnitude
    .ok (.number (Float.ofInt (-narrowed - 1)))
  | _ => .error .invalidUnaryOperation

theorem unaryBNot (value : Value) :
    unaryOp .bnot value = bnotTransition value := by
  cases value <;> simp [unaryOp, complementEq, narrowNumberToInt32, bnotTransition]

/-- The pinned interpreter's unary transition. -/
def unaryTransition : UOp → Value → Except EvalError Value
  | .abs => absTransition
  | .floor => floorTransition
  | .neg => negTransition
  | .not => notTransition
  | .bnot => bnotTransition

theorem evalEUnary (program : Program) (fuel : Nat) (state : IrState)
    (op : UOp) (operand : Expr) :
    evalExpr program (fuel + 1) state (.unary op operand) =
      (evalExpr program fuel state operand).bind (fun (value, next) =>
        (unaryTransition op value).map (fun result => (result, next))) := by
  rw [evalExpr]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    change (unaryOp op value).bind (fun result => .ok (result, next)) =
      (unaryTransition op value).map (fun result => (result, next))
    cases op <;> cases value <;> simp [unaryOp, unaryTransition, absTransition,
      floorTransition, negTransition, notTransition, bnotTransition, complementEq,
      narrowNumberToInt32, Except.bind, Except.map]

end EsmetaIR.Proofs
