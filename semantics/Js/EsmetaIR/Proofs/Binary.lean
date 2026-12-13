import EsmetaIR.Eval

namespace EsmetaIR.Proofs

def andTransition : Value → Value → Except EvalError Value
  | .bool false, .bool _ => .ok (.bool false)
  | .bool true, .bool right => .ok (.bool right)
  | _, _ => .error .invalidBinaryOperation

theorem binaryAnd (left right : Value) :
    binaryOp .and left right = andTransition left right := by
  cases left
  case bool value => cases value <;> cases right <;> rfl
  all_goals cases right <;> rfl

theorem evalBinaryAnd (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .and left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      match first with
      | .bool false => pure (.bool false, afterLeft)
      | _ => do
        let (second, afterRight) ← evalExpr program fuel afterLeft right
        let result ← andTransition first second
        pure (result, afterRight)) := by
  rw [evalExpr]
  simp only [binaryAnd]
  rfl

def orTransition : Value → Value → Except EvalError Value
  | .bool true, .bool _ => .ok (.bool true)
  | .bool false, .bool right => .ok (.bool right)
  | _, _ => .error .invalidBinaryOperation

theorem binaryOr (left right : Value) :
    binaryOp .or left right = orTransition left right := by
  cases left
  case bool value => cases value <;> cases right <;> rfl
  all_goals cases right <;> rfl

theorem evalBinaryOr (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .or left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      match first with
      | .bool true => pure (.bool true, afterLeft)
      | _ => do
        let (second, afterRight) ← evalExpr program fuel afterLeft right
        let result ← orTransition first second
        pure (result, afterRight)) := by
  rw [evalExpr]
  simp only [binaryOr]
  rfl

def xorTransition : Value → Value → Except EvalError Value
  | .bool false, .bool right => .ok (.bool right)
  | .bool true, .bool right => .ok (.bool (!right))
  | _, _ => .error .invalidBinaryOperation

theorem binaryXor (left right : Value) :
    binaryOp .xor left right = xorTransition left right := by
  cases left
  case bool leftBit =>
    cases right
    case bool rightBit => cases leftBit <;> cases rightBit <;> rfl
    all_goals cases leftBit <;> rfl
  all_goals cases right <;> rfl

theorem evalBinaryXor (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .xor left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← xorTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    rcases evaluatedLeft with ⟨first, afterLeft⟩
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      rcases evaluatedRight with ⟨second, afterRight⟩
      cases first
      case bool leftBit =>
        cases second
        case bool rightBit => cases leftBit <;> cases rightBit <;> rfl
        all_goals cases leftBit <;> rfl
      all_goals cases second <;> rfl
  all_goals intro impossible; cases impossible

/-- Numeric equality follows each numeric domain's comparison. Math infinity
is distinct from a finite Math value and other mixed domains are invalid. -/
def equalTransition : Value → Value → Except EvalError Value
  | .math left, .math right => .ok (.bool (MathNumber.eq left right))
  | .number left, .number right => .ok (.bool (left == right))
  | .bigint left, .bigint right => .ok (.bool (left == right))
  | .infinity left, .infinity right => .ok (.bool (left == right))
  | .math _, .infinity _ | .infinity _, .math _ => .ok (.bool false)
  | _, _ => .error .invalidBinaryOperation

theorem binaryEqual (left right : Value) :
    binaryOp .equal left right = equalTransition left right := by
  cases left <;> cases right <;> rfl

/-- Equal evaluates both operands in source order before comparing them. -/
theorem evalBinaryEqual (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .equal left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← equalTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      cases first <;> cases second <;> rfl
  all_goals intro impossible; cases impossible

/-- Addition uses exact Math and BigInt arithmetic and binary64 Number
arithmetic. Signed Math infinity absorbs finite Math and its own sign. -/
def addTransition : Value → Value → Except EvalError Value
  | .math left, .math right => .ok (.math (MathNumber.add left right))
  | .number left, .number right => .ok (.number (left + right))
  | .bigint left, .bigint right => .ok (.bigint (left + right))
  | .infinity sign, .math _ | .math _, .infinity sign => .ok (.infinity sign)
  | .infinity left, .infinity right =>
    if left == right then .ok (.infinity left) else .error .invalidBinaryOperation
  | _, _ => .error .invalidBinaryOperation

theorem binaryAdd (left right : Value) :
    binaryOp .add left right = addTransition left right := by
  cases left
  case math =>
    cases right
    case infinity rightSign => cases rightSign <;> rfl
    all_goals rfl
  case infinity sign =>
    cases sign <;> cases right <;> try rfl
    all_goals rename_i rightSign; cases rightSign <;> rfl
  all_goals cases right <;> rfl

/-- Add evaluates the left and right operands in order and returns the state
produced by the right operand together with the domain-specific sum. -/
theorem evalBinaryAdd (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .add left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← addTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      cases first
      case math =>
        cases second
        case infinity rightSign => cases rightSign <;> rfl
        all_goals rfl
      case infinity sign =>
        cases sign <;> cases second <;> try rfl
        all_goals rename_i rightSign; cases rightSign <;> rfl
      all_goals cases second <;> rfl
  all_goals intro impossible; cases impossible

def subTransition : Value → Value → Except EvalError Value
  | .math l, .math r => .ok (.math (MathNumber.sub l r))
  | .number l, .number r => .ok (.number (l - r))
  | .bigint l, .bigint r => .ok (.bigint (l - r))
  | .infinity sign, .math _ => .ok (.infinity sign)
  | .math _, .infinity sign => .ok (.infinity (!sign))
  | .infinity l, .infinity r =>
    if l == r then .error .invalidBinaryOperation else .ok (.infinity l)
  | _, _ => .error .invalidBinaryOperation

theorem binarySub (left right : Value) :
    binaryOp .sub left right = subTransition left right := by
  cases left
  case math =>
    cases right
    case infinity rightSign => cases rightSign <;> rfl
    all_goals rfl
  case infinity sign =>
    cases sign <;> cases right <;> try rfl
    all_goals rename_i rightSign; cases rightSign <;> rfl
  all_goals cases right <;> rfl

/-- Sub evaluates the left and right operands in order and returns the state
produced by the right operand together with the domain-specific difference. -/
theorem evalBinarySub (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .sub left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← subTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      cases first
      case math =>
        cases second
        case infinity rightSign => cases rightSign <;> rfl
        all_goals rfl
      case infinity sign =>
        cases sign <;> cases second <;> try rfl
        all_goals rename_i rightSign; cases rightSign <;> rfl
      all_goals cases second <;> rfl
  all_goals intro impossible; cases impossible

private def infinityProduct (sign : Bool) (finite : MathNumber) : Except EvalError Value :=
  if MathNumber.isZero finite then .error .invalidBinaryOperation
  else .ok (.infinity (sign == MathNumber.lt 0 finite))

/-- Math and BigInt products are exact. Number multiplication uses binary64.
An extended Math product has the product sign, and zero times infinity is invalid. -/
def mulTransition : Value → Value → Except EvalError Value
  | .math left, .math right => .ok (.math (MathNumber.mul left right))
  | .number left, .number right => .ok (.number (left * right))
  | .bigint left, .bigint right => .ok (.bigint (left * right))
  | .infinity sign, .math finite | .math finite, .infinity sign => infinityProduct sign finite
  | .infinity left, .infinity right => .ok (.infinity (left == right))
  | _, _ => .error .invalidBinaryOperation

theorem binaryMul (left right : Value) :
    binaryOp .mul left right = mulTransition left right := by
  cases left <;> cases right <;> try rfl
  all_goals
    rename_i a b
    first
    | cases hzero : MathNumber.isZero a <;> cases hsign : MathNumber.lt 0 a <;>
        cases b <;> simp [binaryOp, infinityBinaryOp, mulTransition, infinityProduct, hzero, hsign]
    | cases hzero : MathNumber.isZero b <;> cases hsign : MathNumber.lt 0 b <;>
        cases a <;> simp [binaryOp, infinityBinaryOp, mulTransition, infinityProduct, hzero, hsign]

/-- Mul evaluates the operands in source order, propagates the first fault,
and uses the state produced by the right operand. -/
theorem evalBinaryMul (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .mul left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← mulTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      change (match binaryOp .mul first second with
        | .error (.numberOracle _) => _
        | result => result.map (·, afterRight)) = _
      rw [binaryMul]
      cases first <;> cases second <;> try rfl
      all_goals
        rename_i a b
        first
        | cases hzero : MathNumber.isZero a <;> simp [mulTransition, infinityProduct, hzero] <;> rfl
        | cases hzero : MathNumber.isZero b <;> simp [mulTransition, infinityProduct, hzero] <;> rfl
  all_goals intro impossible; cases impossible

/-- Math forms an exact decimal quotient when possible and uses DECIMAL128
otherwise. Number uses binary64 division and BigInt truncates toward zero. -/
def divTransition : Value → Value → Except EvalError Value
  | .math left, .math right =>
    if right.isZero || !left.valid || !right.valid then .error .invalidBinaryOperation
    else .ok (.math (MathNumber.divWithDecimal128 left right))
  | .number left, .number right => .ok (.number (left / right))
  | .bigint left, .bigint right =>
    if right == 0 then .error .invalidBinaryOperation else .ok (.bigint (Int.tdiv left right))
  | _, _ => .error .invalidBinaryOperation

theorem binaryDiv (left right : Value) :
    binaryOp .div left right = divTransition left right := by
  cases left <;> cases right <;> rfl

theorem binaryDivExactMath (left right : MathNumber)
    (hleft : left.valid = true) (hright : right.valid = true) (hnonzero : right.isZero = false)
    (hterminating : (left.div right).hasTerminatingDecimal = true) :
    ∃ quotient, binaryOp .div (.math left) (.math right) = .ok (.math quotient) ∧
      quotient.num = (left.div right).num ∧ quotient.den = (left.div right).den := by
  rw [binaryDiv]
  simp only [divTransition, hleft, hright, hnonzero, Bool.not_true,
    Bool.false_or, Bool.or_false, Bool.false_eq_true, ↓reduceIte,
    MathNumber.divWithDecimal128, hterminating]
  split
  · exact ⟨_, rfl, rfl, rfl⟩
  · split <;> (first | exact ⟨_, rfl, rfl, rfl⟩ | split <;> exact ⟨_, rfl, rfl, rfl⟩)

/-- Div propagates the first operand fault and returns the state produced by
the right operand together with the quotient. -/
theorem evalBinaryDiv (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .div left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← divTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      change (match binaryOp .div first second with
        | .error (.numberOracle _) => _
        | result => result.map (·, afterRight)) = _
      rw [binaryDiv]
      cases first <;> cases second <;> try rfl
      case math.math left right =>
        cases h : (right.isZero || !left.valid || !right.valid) <;> simp [divTransition, h] <;> rfl
      case bigint.bigint left right =>
        cases h : (right == 0) <;> simp [divTransition, h] <;> rfl
  all_goals intro impossible; cases impossible

/-- Lt orders each numeric domain separately and treats negative binary64
zero as less than positive zero, matching the pinned interpreter. -/
def ltTransition : Value → Value → Except EvalError Value
  | .math left, .math right => .ok (.bool (left.lt right))
  | .number left, .number right =>
    if floatNegativeZero left && floatPositiveZero right then .ok (.bool true)
    else .ok (.bool (left < right))
  | .bigint left, .bigint right => .ok (.bool (left < right))
  | .infinity sign, .math _ => .ok (.bool (!sign))
  | .math _, .infinity sign => .ok (.bool sign)
  | .infinity left, .infinity right => .ok (.bool (!left && right))
  | .codeUnit unit, .math value => .error (.invalidCodeUnitLt unit value.num value.den true)
  | .math value, .codeUnit unit => .error (.invalidCodeUnitLt unit value.num value.den false)
  | _, _ => .error .invalidBinaryOperation

theorem binaryLt (left right : Value) :
    binaryOp .lt left right = ltTransition left right := by
  cases left
  case infinity sign =>
    cases sign <;> cases right <;> try rfl
    all_goals rename_i rightSign; cases rightSign <;> rfl
  case math =>
    cases right
    case infinity rightSign => cases rightSign <;> rfl
    all_goals rfl
  all_goals cases right <;> rfl

/-- Lt evaluates both operands in order with the state produced so far. -/
theorem evalBinaryLt (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .lt left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← ltTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      change (match binaryOp .lt first second with
        | .error (.numberOracle _) => _
        | result => result.map (·, afterRight)) = _
      rw [binaryLt]
      cases first <;> cases second <;> try rfl
      case number.number left right =>
        cases h : (floatNegativeZero left && floatPositiveZero right) <;> simp [ltTransition, h] <;> rfl
  all_goals intro impossible; cases impossible

private def binary64Remainder (left right : Float) : Float :=
  if left.isNaN || right.isNaN || left.isInf || right == 0.0 then 0.0 / 0.0
  else if left.abs < right.abs then left
  else
    let (leftFraction, leftExponent) := left.abs.frExp
    let (rightFraction, rightExponent) := right.abs.frExp
    let dividend := (leftFraction.scaleB 53).toUInt64.toNat <<< (leftExponent - rightExponent).toNat
    let divisor := (rightFraction.scaleB 53).toUInt64.toNat
    let magnitude := (Float.ofNat (dividend % divisor)).scaleB (rightExponent - 53)
    if left < 0.0 then -magnitude else magnitude

/-- Mod adjusts a truncating remainder when its product with the divisor is
negative. The Number product is rounded to binary64 before this comparison. -/
def modTransition : Value → Value → Except EvalError Value
  | .math left, .math right =>
    if right.isZero then .error .invalidBinaryOperation
    else
      let remainder := left.remTrunc right
      .ok (.math (if (remainder.mul right).lt 0 then remainder.add right else remainder))
  | .number left, .number right =>
    let remainder := binary64Remainder left right
    .ok (.number (if remainder * right < 0.0 then remainder + right else remainder))
  | .bigint left, .bigint right =>
    if right == 0 then .error .invalidBinaryOperation
    else
      let remainder := Int.tmod left right
      .ok (.bigint (if remainder * right < 0 then remainder + right else remainder))
  | _, _ => .error .invalidBinaryOperation

theorem binaryMod (left right : Value) :
    binaryOp .mod left right = modTransition left right := by
  cases left <;> cases right <;> try rfl
  case bigint.bigint left right =>
    change (do
      let result ← bigIntMod left right
      .ok (.bigint result)) = modTransition (.bigint left) (.bigint right)
    cases h : (right == 0) <;> simp only [bigIntMod, modTransition, h] <;> rfl

/-- Mod evaluates each operand once, preserves the first fault and carries the
state from the right operand into any successful result. -/
theorem evalBinaryMod (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .mod left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← modTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      change (match binaryOp .mod first second with
        | .error (.numberOracle _) => _
        | result => result.map (·, afterRight)) = _
      rw [binaryMod]
      cases first <;> cases second <;> try rfl
      case math.math left right =>
        cases h : right.isZero <;> simp [modTransition, h] <;> rfl
      case bigint.bigint left right =>
        cases h : (right == 0) <;> simp [modTransition, h] <;> rfl
  all_goals intro impossible; cases impossible

/-- Scala BigInt bitwise operations extend the signed operands before applying
the bitwise kernel. Math operands first truncate their decimals toward zero. -/
def bandTransition : Value → Value → Except EvalError Value
  | .math left, .math right =>
    .ok (.math (.ofInt (intBitwise Nat.land left.truncToInt right.truncToInt)))
  | .bigint left, .bigint right => .ok (.bigint (intBitwise Nat.land left right))
  | _, _ => .error (.unsupportedConstructor "bop.BAnd")

theorem binaryBAnd (left right : Value) :
    binaryOp .band left right = bandTransition left right := by
  cases left <;> cases right <;> rfl

theorem evalBinaryBAnd (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .band left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← bandTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      cases first <;> cases second <;> rfl
  all_goals intro impossible; cases impossible

/-- Scala BigInt bitwise operations extend the signed operands before applying
the bitwise kernel. Math operands first truncate their decimals toward zero. -/
def borTransition : Value → Value → Except EvalError Value
  | .math left, .math right =>
    .ok (.math (.ofInt (intBitwise Nat.lor left.truncToInt right.truncToInt)))
  | .bigint left, .bigint right => .ok (.bigint (intBitwise Nat.lor left right))
  | _, _ => .error (.unsupportedConstructor "bop.BOr")

theorem binaryBOr (left right : Value) :
    binaryOp .bor left right = borTransition left right := by
  cases left <;> cases right <;> rfl

theorem evalBinaryBOr (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .bor left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← borTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      cases first <;> cases second <;> rfl
  all_goals intro impossible; cases impossible

/-- Scala BigInt bitwise operations extend the signed operands before applying
the bitwise kernel. Math operands first truncate their decimals toward zero. -/
def bxorTransition : Value → Value → Except EvalError Value
  | .math left, .math right =>
    .ok (.math (.ofInt (intBitwise Nat.xor left.truncToInt right.truncToInt)))
  | .bigint left, .bigint right => .ok (.bigint (intBitwise Nat.xor left right))
  | _, _ => .error (.unsupportedConstructor "bop.BXOr")

theorem binaryBXOr (left right : Value) :
    binaryOp .bxor left right = bxorTransition left right := by
  cases left <;> cases right <;> rfl

theorem evalBinaryBXOr (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .bxor left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← bxorTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      cases first <;> cases second <;> rfl
  all_goals intro impossible; cases impossible

/-- ESMeta performs a signed BigInt shift after converting the count to
a signed 32-bit integer. Its Math operands first truncate toward zero. -/
def lshiftTransition : Value → Value → Except EvalError Value
  | .math left, .math right =>
    .ok (.math (.ofInt (intShift left.truncToInt right.truncToInt true)))
  | .bigint left, .bigint right => .ok (.bigint (intShift left right true))
  | _, _ => .error (.unsupportedConstructor "bop.LShift")

theorem binaryLShift (left right : Value) :
    binaryOp .lshift left right = lshiftTransition left right := by
  cases left <;> cases right <;> rfl

theorem evalBinaryLShift (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .lshift left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← lshiftTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      cases first <;> cases second <;> rfl
  all_goals intro impossible; cases impossible

/-- ESMeta performs a signed BigInt shift after converting the count to
a signed 32-bit integer. Its Math operands first truncate toward zero. -/
def rshiftTransition : Value → Value → Except EvalError Value
  | .math left, .math right =>
    .ok (.math (.ofInt (intShift left.truncToInt right.truncToInt false)))
  | .bigint left, .bigint right => .ok (.bigint (intShift left right false))
  | _, _ => .error (.unsupportedConstructor "bop.RShift")

theorem binaryRShift (left right : Value) :
    binaryOp .rshift left right = rshiftTransition left right := by
  cases left <;> cases right <;> rfl

theorem evalBinaryRShift (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .rshift left right) = (do
      let (first, afterLeft) ← evalExpr program fuel state left
      let (second, afterRight) ← evalExpr program fuel afterLeft right
      let result ← rshiftTransition first second
      pure (result, afterRight)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluatedLeft =>
    obtain ⟨first, afterLeft⟩ := evaluatedLeft
    simp only [bind, Except.bind]
    cases evalExpr program fuel afterLeft right with
    | error => rfl
    | ok evaluatedRight =>
      obtain ⟨second, afterRight⟩ := evaluatedRight
      cases first <;> cases second <;> rfl
  all_goals intro impossible; cases impossible

end EsmetaIR.Proofs
