import EsmetaIR.Proofs.List

namespace EsmetaIR.Proofs

private def negativeInfinity : Value → Bool
  | .infinity false => true
  | _ => false

private def keepForMinimum : Value → Bool
  | .infinity true => false
  | _ => true

private def asMath : Value → Except EvalError MathNumber
  | .math number => .ok number
  | _ => .error .invalidVariadicOperation

private def smaller (left right : MathNumber) : MathNumber :=
  if right.lt left then right else left

/-- Pinned Min returns negative infinity before attempting any Math cast.
Otherwise it removes positive infinities and reduces the Math operands. -/
def minTransition : List Value → Except EvalError Value
  | [] => .error .invalidVariadicOperation
  | head :: tail =>
    let values := head :: tail
    if values.any negativeInfinity then .ok (.infinity false)
    else ((values.filter keepForMinimum).mapM asMath).bind fun
      | [] => .ok (.infinity true)
      | first :: rest => .ok (.math (rest.foldl smaller first))

private theorem evalFoldMin (values : List Value) (initial : MathNumber) :
    variadicOp.goMin initial values =
      (values.mapM asMath).map (fun numbers => numbers.foldl smaller initial) := by
  induction values generalizing initial with
  | nil => rfl
  | cons value rest ih =>
    cases value <;> try rfl
    case math number =>
      rw [variadicOp.goMin, List.mapM_cons, ih]
      cases rest.mapM asMath <;> rfl

theorem variadicMin (values : List Value) : variadicOp .min values = minTransition values := by
  cases values with
  | nil => rfl
  | cons head tail =>
    change
      (if (head :: tail).any negativeInfinity then .ok (.infinity false)
       else match (head :: tail).filter keepForMinimum with
       | [] => .ok (.infinity true)
       | first :: rest =>
         match first with
         | .math number => (variadicOp.goMin number rest).bind (fun result => .ok (.math result))
         | _ => .error .invalidVariadicOperation) = minTransition (head :: tail)
    rw [minTransition]
    split <;> rename_i condition
    · simp [condition]
    · generalize (head :: tail).filter keepForMinimum = filtered
      cases filtered with
      | nil => rfl
      | cons first rest =>
        cases first <;> try rfl
        case math first =>
          change (variadicOp.goMin first rest).bind (fun result => Except.ok (Value.math result)) = _
          rw [evalFoldMin, List.mapM_cons]
          cases rest.mapM asMath <;> rfl

/-- Min evaluates the operand list before its infinity or Math decisions. -/
theorem evalVariadicMin (program : Program) (fuel : Nat) (state : IrState) (operands : List Expr) :
    evalExpr program (fuel + 1) state (.variadic .min operands) =
      (listOperands program fuel operands state).bind
        (fun (values, next) => (minTransition values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel operands state with
  | error => rfl
  | ok pair =>
    obtain ⟨values, next⟩ := pair
    change (variadicOp .min values).bind (fun value => .ok (value, next)) =
      (minTransition values).map (·, next)
    rw [variadicMin]
    cases minTransition values <;> rfl

private def positiveInfinity : Value → Bool
  | .infinity true => true
  | _ => false

private def keepForMaximum : Value → Bool
  | .infinity false => false
  | _ => true

private def larger (left right : MathNumber) : MathNumber :=
  if left.lt right then right else left

/-- Pinned Max returns positive infinity before attempting any Math cast.
Otherwise it removes negative infinities and reduces the Math operands. -/
def maxTransition : List Value → Except EvalError Value
  | [] => .error .invalidVariadicOperation
  | head :: tail =>
    let values := head :: tail
    if values.any positiveInfinity then .ok (.infinity true)
    else ((values.filter keepForMaximum).mapM asMath).bind fun
      | [] => .ok (.infinity false)
      | first :: rest => .ok (.math (rest.foldl larger first))

private theorem evalFoldMax (values : List Value) (initial : MathNumber) :
    variadicOp.goMax initial values =
      (values.mapM asMath).map (fun numbers => numbers.foldl larger initial) := by
  induction values generalizing initial with
  | nil => rfl
  | cons value rest ih =>
    cases value <;> try rfl
    case math number =>
      rw [variadicOp.goMax, List.mapM_cons, ih]
      cases rest.mapM asMath <;> rfl

theorem variadicMax (values : List Value) : variadicOp .max values = maxTransition values := by
  cases values with
  | nil => rfl
  | cons head tail =>
    change
      (if (head :: tail).any positiveInfinity then .ok (.infinity true)
       else match (head :: tail).filter keepForMaximum with
       | [] => .ok (.infinity false)
       | first :: rest =>
         match first with
         | .math number => (variadicOp.goMax number rest).bind (fun result => .ok (.math result))
         | _ => .error .invalidVariadicOperation) = maxTransition (head :: tail)
    rw [maxTransition]
    split <;> rename_i condition
    · simp [condition]
    · generalize (head :: tail).filter keepForMaximum = filtered
      cases filtered with
      | nil => rfl
      | cons first rest =>
        cases first <;> try rfl
        case math first =>
          change (variadicOp.goMax first rest).bind (fun result => Except.ok (Value.math result)) = _
          rw [evalFoldMax, List.mapM_cons]
          cases rest.mapM asMath <;> rfl

/-- Max evaluates the operand list before its infinity or Math decisions. -/
theorem evalVariadicMax (program : Program) (fuel : Nat) (state : IrState) (operands : List Expr) :
    evalExpr program (fuel + 1) state (.variadic .max operands) =
      (listOperands program fuel operands state).bind
        (fun (values, next) => (maxTransition values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel operands state with
  | error => rfl
  | ok pair =>
    obtain ⟨values, next⟩ := pair
    change (variadicOp .max values).bind (fun value => .ok (value, next)) =
      (maxTransition values).map (·, next)
    rw [variadicMax]
    cases maxTransition values <;> rfl

private def stringOperand : Value → Except EvalError Value
  | .str text => .ok (.str text)
  | .strUtf16 units => .ok (.strUtf16 units)
  | .codeUnit code =>
    if 65536 ≤ code then .error .invalidVariadicOperation
    else .ok (Value.ofUtf16String [UInt16.ofNat code])
  | _ => .error .invalidVariadicOperation

private def appendStringOperands : Value → Value → Except EvalError Value
  | .str left, .str right => .ok (.str (left ++ right))
  | .str left, .strUtf16 right => .ok (Value.ofUtf16String (stringToUtf16 left ++ right))
  | .strUtf16 left, .str right => .ok (Value.ofUtf16String (left ++ stringToUtf16 right))
  | .strUtf16 left, .strUtf16 right => .ok (Value.ofUtf16String (left ++ right))
  | _, _ => .error .invalidVariadicOperation

private def concatOperands : List Value → Except EvalError Value
  | [] => .ok (.str "")
  | head :: tail =>
    (stringOperand head).bind fun left =>
      (concatOperands tail).bind (appendStringOperands left)

/-- Pinned Concat reduces nonempty lists of strings and code units.
UTF-16 concatenation preserves isolated code units and combines adjacent pairs. -/
def concatTransition : List Value → Except EvalError Value
  | [] => .error .invalidVariadicOperation
  | head :: tail => concatOperands (head :: tail)

private theorem evalConcatOperands (values : List Value) :
    variadicOp.goConcat values = concatOperands values := by
  induction values with
  | nil => rfl
  | cons value rest ih =>
    cases value <;> try rfl
    case str text =>
      rw [variadicOp.goConcat, concatOperands, ← ih]
      cases variadicOp.goConcat rest with
      | error _ => rfl
      | ok right => cases right <;> rfl
    case strUtf16 units =>
      rw [variadicOp.goConcat, concatOperands, ← ih]
      cases variadicOp.goConcat rest with
      | error _ => rfl
      | ok right => cases right <;> rfl
    case codeUnit code =>
      rw [variadicOp.goConcat, concatOperands, ← ih]
      by_cases h : 65536 ≤ code
      · simp [stringOperand, h, Except.bind]
      · simp only [stringOperand, h, if_false, Except.bind]
        cases variadicOp.goConcat rest with
        | error _ => rfl
        | ok right =>
          cases Value.ofUtf16String [UInt16.ofNat code] <;> cases right <;> rfl

theorem variadicConcat (values : List Value) : variadicOp .concat values = concatTransition values := by
  cases values with
  | nil => rfl
  | cons head tail => exact evalConcatOperands (head :: tail)

/-- Concat preserves operand order and state before reducing the string values. -/
theorem evalVariadicConcat (program : Program) (fuel : Nat) (state : IrState) (operands : List Expr) :
    evalExpr program (fuel + 1) state (.variadic .concat operands) =
      (listOperands program fuel operands state).bind
        (fun (values, next) => (concatTransition values).map (·, next)) := by
  rw [evalExpr, evalExprList_eq]
  cases listOperands program fuel operands state with
  | error => rfl
  | ok pair =>
    obtain ⟨values, next⟩ := pair
    change (variadicOp .concat values).bind (fun value => .ok (value, next)) =
      (concatTransition values).map (·, next)
    rw [variadicConcat]
    cases concatTransition values <;> rfl

/-- Interpretation of each operator after EVariadic has evaluated its arguments. -/
def variadicTransition : VOp → List Value → Except EvalError Value
  | .min => minTransition
  | .max => maxTransition
  | .concat => concatTransition

theorem evalEVariadic (program : Program) (fuel : Nat) (state : IrState)
    (op : VOp) (operands : List Expr) :
    evalExpr program fuel state (.variadic op operands) =
      match fuel with
      | 0 => .error .fuelExhausted
      | remaining + 1 =>
        (listOperands program remaining operands state).bind
          (fun (values, next) => (variadicTransition op values).map (·, next)) := by
  cases fuel with
  | zero => rfl
  | succ fuel =>
    change evalExpr program (fuel + 1) state (.variadic op operands) =
      (listOperands program fuel operands state).bind
        (fun (values, next) => (variadicTransition op values).map (·, next))
    rw [evalExpr, evalExprList_eq]
    cases listOperands program fuel operands state with
    | error => rfl
    | ok pair =>
      obtain ⟨values, next⟩ := pair
      change (variadicOp op values).bind (fun value => .ok (value, next)) =
        (variadicTransition op values).map (·, next)
      have dispatch : variadicOp op values = variadicTransition op values := by
        cases op
        · exact variadicMin values
        · exact variadicMax values
        · exact variadicConcat values
      rw [dispatch]
      cases variadicTransition op values <;> rfl

end EsmetaIR.Proofs
