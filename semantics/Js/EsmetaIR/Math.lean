namespace EsmetaIR

structure MathNumber where
  num : Int
  den : Int
  decimalScale : Option Int := none

namespace MathNumber

def ofInt (n : Int) : MathNumber := { num := n, den := 1 }

def valid (x : MathNumber) : Bool := x.den != 0

def normalizeSign (x : MathNumber) : MathNumber :=
  if x.den < 0 then { x with num := -x.num, den := -x.den } else x

/-- Canonicalize a mathematical rational. Arithmetic and equality in this
representation are by value; canonical form keeps exact-oracle keys and big-int
sizes from growing merely because an operation produced a common factor. -/
def normalize (x : MathNumber) : MathNumber :=
  let signed := normalizeSign x
  if signed.num == 0 then { signed with num := 0, den := 1 }
  else
    let gcd := Int.gcd signed.num signed.den
    { signed with num := signed.num / Int.ofNat gcd, den := signed.den / Int.ofNat gcd }

private def leastDecimalScale (den : Nat) (fuel low high : Nat) : Nat :=
  match fuel with
  | 0 => low
  | fuel + 1 =>
    if low >= high then low else
      let mid := (low + high) / 2
      if (10 ^ mid) % den == 0 then leastDecimalScale den fuel low mid
      else leastDecimalScale den fuel (mid + 1) high

def minimalScale? (x : MathNumber) : Option Nat :=
  if x.den == 0 then none
  else if x.num == 0 || x.den == 1 || x.den == -1 then some 0
  else
    let denominator := x.den.natAbs / Int.gcd x.num x.den
    let bound := Nat.log2 denominator
    if (10 ^ bound) % denominator == 0 then
      some (leastDecimalScale denominator (Nat.log2 bound + 2) 0 bound)
    else none

def scale? (x : MathNumber) : Option Int :=
  x.decimalScale.orElse fun _ => x.minimalScale?.map Int.ofNat

private def combinedScale (x y : MathNumber) (combine : Int → Int → Int) : Option Int := do
  if x.den == 1 && y.den == 1 && x.decimalScale.isNone && y.decimalScale.isNone then
    none
  else
    let left ← x.scale?
    let right ← y.scale?
    return combine left right

def add (x y : MathNumber) : MathNumber :=
  normalize {
    num := x.num * y.den + y.num * x.den
    den := x.den * y.den
    decimalScale := combinedScale x y max
  }

def neg (x : MathNumber) : MathNumber := { x with num := -x.num }

def sub (x y : MathNumber) : MathNumber := add x (neg y)

def mul (x y : MathNumber) : MathNumber :=
  normalize { num := x.num * y.num, den := x.den * y.den, decimalScale := combinedScale x y (· + ·) }

def div (x y : MathNumber) : MathNumber :=
  normalize { num := x.num * y.den, den := x.den * y.num }

/-- A reduced denominator has a finite decimal expansion exactly when it divides a
    power of ten. Neither prime exponent of 2 or 5 can exceed its binary logarithm. -/
def hasTerminatingDecimal (x : MathNumber) : Bool :=
  let denominator := x.den.natAbs
  let reduced := denominator / Int.gcd x.num x.den
  reduced != 0 && (10 ^ Nat.log2 reduced) % reduced == 0

private def decimalOrder (numerator denominator : Nat) : Int :=
  let candidate := Int.ofNat (toString numerator).length - Int.ofNat (toString denominator).length
  let reachesCandidate := if candidate < 0 then
      numerator * 10 ^ candidate.natAbs >= denominator
    else numerator >= denominator * 10 ^ candidate.toNat
  if reachesCandidate then candidate else candidate - 1

private def roundDecimal128 (x : MathNumber) : MathNumber :=
  if x.num == 0 then ofInt 0 else
    let x := x.normalizeSign
    let numerator := x.num.natAbs
    let denominator := x.den.natAbs
    let scale := 33 - decimalOrder numerator denominator
    let power : Nat := 10 ^ scale.natAbs
    let scaledNumerator := if scale < 0 then numerator else numerator * power
    let scaledDenominator := if scale < 0 then denominator * power else denominator
    let quotient := scaledNumerator / scaledDenominator
    let doubledRemainder := 2 * (scaledNumerator % scaledDenominator)
    let roundedUp := doubledRemainder > scaledDenominator ||
      (doubledRemainder == scaledDenominator && quotient % 2 == 1)
    let magnitude := Int.ofNat (quotient + if roundedUp then 1 else 0)
    let coefficient := if x.num < 0 then -magnitude else magnitude
    if scale < 0 then
      { num := coefficient * Int.ofNat power, den := 1, decimalScale := some scale }
    else normalize { num := coefficient, den := Int.ofNat power, decimalScale := some scale }

/-- ESMeta's Math division uses the exact finite quotient when possible.
    The fallback rounds both operands and the result to 34 significant digits,
    with ties to even. The returned decimal is exact for subsequent arithmetic. -/
def divWithDecimal128 (x y : MathNumber) : MathNumber :=
  let exact := x.div y
  if exact.hasTerminatingDecimal then
    match combinedScale x y (· - ·) with
    | none => exact
    | some preferred =>
      let power := Int.ofNat (10 ^ preferred.natAbs)
      let keepsPreferred :=
        if preferred >= 0 then (exact.num * power) % exact.den == 0
        else exact.num % (exact.den * power) == 0
      if keepsPreferred then { exact with decimalScale := some preferred }
      else exact
  else roundDecimal128 ((roundDecimal128 x).div (roundDecimal128 y))

def eq (x y : MathNumber) : Bool :=
  x.num * y.den == y.num * x.den

def lt (x y : MathNumber) : Bool :=
  if x.den > 0 && y.den > 0 then x.num * y.den < y.num * x.den else false

def le (x y : MathNumber) : Bool := lt x y || eq x y

def abs (x : MathNumber) : MathNumber := if lt x (ofInt 0) then neg x else x

def isZero (x : MathNumber) : Bool := x.num == 0

def isInteger (x : MathNumber) : Bool := x.den != 0 && x.num % x.den == 0

def floor (x : MathNumber) : MathNumber :=
  if x.den == 0 then x else
    let normalized := normalizeSign x
    ofInt (Int.fdiv normalized.num normalized.den)

def truncToInt (x : MathNumber) : Int :=
  Int.tdiv x.num x.den

def remTrunc (x y : MathNumber) : MathNumber :=
  let quotient := truncToInt (div x y)
  sub x (mul (ofInt quotient) y)

def modPositiveSign (x y : MathNumber) : MathNumber :=
  let remainder := remTrunc x y
  if lt (mul remainder y) (ofInt 0) then add remainder y else remainder

def powNat (base : MathNumber) (exponent : Nat) : MathNumber :=
  if zero : exponent = 0 then ofInt 1
  else
    let half := powNat base (exponent / 2)
    let square := mul half half
    if exponent % 2 == 0 then square else mul square base
termination_by exponent
decreasing_by exact Nat.div_lt_self (Nat.pos_of_ne_zero zero) (by decide)

instance : OfNat MathNumber n where
  ofNat := ofInt n

end MathNumber

inductive MOp where
  | expm1 | log10 | log2 | cos | cbrt | exp | cosh | sinh | tanh
  | acos | acosh | asinh | atanh | asin | atan2 | atan | log | sin | sqrt | tan
deriving Repr, BEq, DecidableEq

def MOp.name : MOp → String
  | .expm1 => "expm1"
  | .log10 => "log10"
  | .log2 => "log2"
  | .cos => "cos"
  | .cbrt => "cbrt"
  | .exp => "exp"
  | .cosh => "cosh"
  | .sinh => "sinh"
  | .tanh => "tanh"
  | .acos => "acos"
  | .acosh => "acosh"
  | .asinh => "asinh"
  | .atanh => "atanh"
  | .asin => "asin"
  | .atan2 => "atan2"
  | .atan => "atan"
  | .log => "log"
  | .sin => "sin"
  | .sqrt => "sqrt"
  | .tan => "tan"

inductive NumberOracleRequest where
  | pow : UInt64 -> UInt64 -> NumberOracleRequest
  | fromMath : Int -> Int -> NumberOracleRequest
  | mathOp : MOp -> List UInt64 -> NumberOracleRequest
deriving Repr, BEq, DecidableEq

end EsmetaIR
