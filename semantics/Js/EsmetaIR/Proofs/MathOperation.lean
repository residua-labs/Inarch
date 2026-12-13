import EsmetaIR.Proofs.List

namespace EsmetaIR.Proofs

private def mathArguments : MOp → List Value → Except EvalError (List MathNumber)
  | .atan2, [.math first, .math second] => .ok [first, second]
  | .atan2, _ => .error .invalidMathOperation
  | _, [.math operand] => .ok [operand]
  | _, _ => .error .invalidMathOperation

private def numericReply (program : Program) (request : NumberOracleRequest) : Except EvalError Float :=
  match List.lookup request program.numberOracleResults with
  | some bits => .ok (binary64Float bits)
  | none => .error (.numberOracle request)

private def roundMathArgument (program : Program) (value : MathNumber) : Except EvalError UInt64 := do
  unless value.hasTerminatingDecimal do
    throw (.unsupportedConstructor "EMathOp.non-terminating-decimal")
  let rounded ← numericReply program (mathNumberOracleRequest value)
  return floatBinary64 rounded

private def mathResult (program : Program) (op : MOp) (operands : List MathNumber) : Except EvalError Value := do
  let words ← operands.mapM (roundMathArgument program)
  let result ← numericReply program (.mathOp op words)
  if result.isInf then return .infinity (result > 0.0)
  match mathOfBinary64 result with
  | some value => return .math value
  | none => throw .invalidMathOperation

/-- A mathematical operation accepts Math operands of the declared arity. The
pinned interpreter refuses the three unfinished inverse hyperbolic operations.
The numeric oracle supplies the decimal-to-binary64 rounding and operation reply. -/
def mathOperationTransition (program : Program) (op : MOp) (values : List Value) : Except EvalError Value :=
  (mathArguments op values).bind fun operands =>
    match op with
    | .acosh => .error (.unsupportedConstructor "EYet:acosh")
    | .asinh => .error (.unsupportedConstructor "EYet:asinh")
    | .atanh => .error (.unsupportedConstructor "EYet:atanh")
    | _ => mathResult program op operands

/-- Mathematical expressions evaluate all arguments in order before operation
dispatch, propagate the first fault, and retain the resulting state. -/
theorem evalEMathOp (program : Program) (fuel : Nat) (state : IrState) (op : MOp)
    (operands : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp op operands) =
      (listOperands program fuel operands state).bind (fun (values, next) =>
        (mathOperationTransition program op values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel operands state with
  | error => rfl
  | ok values =>
    obtain ⟨args, next⟩ := values
    match args with
    | [] => cases op <;> rfl
    | [a] => cases a <;> cases op <;> rfl
    | [a, b] => cases op <;> (first | rfl | cases a <;> (first | rfl | cases b <;> rfl))
    | a :: b :: _ :: _ => cases op <;> cases a <;> (first | rfl | cases b <;> rfl)

/-- Applies a pinned unary Math operation after confirming its argument kind. -/
def unaryMathTransition (program : Program) (op : MOp) : List Value → Except EvalError Value
  | [.math operand] => mathResult program op [operand]
  | _ => .error .invalidMathOperation

theorem evalMathAcos (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .acos args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .acos values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

/-- The pinned interpreter refuses the unfinished operation after its Math cast. -/
def refusedUnaryMathTransition (reason : String) : List Value → Except EvalError Value
  | [.math _] => .error (.unsupportedConstructor reason)
  | _ => .error .invalidMathOperation

theorem evalMathAcosh (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .acosh args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (refusedUnaryMathTransition "EYet:acosh" values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathAsin (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .asin args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .asin values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathAsinh (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .asinh args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (refusedUnaryMathTransition "EYet:asinh" values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathAtan (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .atan args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .atan values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

/-- Atan2 rounds its Math operands and supplies them in the order y, x. -/
def atan2Transition (program : Program) : List Value → Except EvalError Value
  | [.math y, .math x] => mathResult program .atan2 [y, x]
  | _ => .error .invalidMathOperation

theorem evalMathAtan2 (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .atan2 args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (atan2Transition program values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [] => rfl
    | [a] => cases a <;> rfl
    | [a, b] => cases a <;> (first | rfl | cases b <;> rfl)
    | a :: b :: _ :: _ => cases a <;> (first | rfl | cases b <;> rfl)

theorem evalMathAtanh (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .atanh args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (refusedUnaryMathTransition "EYet:atanh" values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathCbrt (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .cbrt args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .cbrt values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathCos (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .cos args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .cos values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathCosh (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .cosh args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .cosh values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathExp (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .exp args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .exp values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathExpm1 (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .expm1 args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .expm1 values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathLog (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .log args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .log values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathLog10 (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .log10 args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .log10 values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathLog2 (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .log2 args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .log2 values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathSin (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .sin args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .sin values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathSinh (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .sinh args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .sinh values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathSqrt (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .sqrt args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .sqrt values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathTan (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .tan args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .tan values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

theorem evalMathTanh (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .tanh args) =
      (listOperands program fuel args state).bind (fun (values, next) =>
        (unaryMathTransition program .tanh values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel args state with
  | error => rfl
  | ok values =>
    obtain ⟨operands, next⟩ := values
    match operands with
    | [operand] => cases operand <;> rfl
    | [] => rfl
    | first :: _ :: _ => cases first <;> rfl

end EsmetaIR.Proofs
