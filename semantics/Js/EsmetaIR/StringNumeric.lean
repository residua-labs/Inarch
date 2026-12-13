-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f ESValueParser.str2number
import EsmetaIR.Math

namespace EsmetaIR

inductive StringNumericParse where
  | nan
  | infinity (positive : Bool)
  | exact (value : MathNumber) (outerNegative : Bool)

def strNumericWhiteSpaceCode (n : Nat) : Bool :=
  n == 0x0009 || n == 0x000b || n == 0x000c || n == 0xfeff ||
  n == 0x000a || n == 0x000d || n == 0x2028 || n == 0x2029 ||
  n == 0x0020 || n == 0x00a0 || n == 0x1680 ||
  (0x2000 <= n && n <= 0x200a) || n == 0x202f || n == 0x205f || n == 0x3000

def strNumericWhiteSpace (c : Char) : Bool :=
  strNumericWhiteSpaceCode c.toNat

def dropStrWS (chars : List Char) : List Char :=
  chars.dropWhile strNumericWhiteSpace

def trimStrNumericWS (s : String) : String :=
  let front := dropStrWS s.toList
  String.mk (dropStrWS front.reverse).reverse

def decimalDigitValue (c : Char) : Option Nat :=
  let n := c.toNat
  if 0x30 <= n && n <= 0x39 then some (n - 0x30) else none

def hexDigitValue (c : Char) : Option Nat :=
  let n := c.toNat
  if 0x30 <= n && n <= 0x39 then some (n - 0x30)
  else if 0x61 <= n && n <= 0x66 then some (n - 0x61 + 10)
  else if 0x41 <= n && n <= 0x46 then some (n - 0x41 + 10)
  else none

def digitValueFor (base : Nat) (c : Char) : Option Nat :=
  match if base == 16 then hexDigitValue c else decimalDigitValue c with
  | some d => if d < base then some d else none
  | none => none

partial def parseBasedDigits (base : Nat) (acc : Int) : List Char -> Option (Int × List Char)
  | c :: cs =>
    match digitValueFor base c with
    | some d => parseBasedDigits base (acc * Int.ofNat base + Int.ofNat d) cs
    | none => some (acc, c :: cs)
  | [] => some (acc, [])

def parseNonDecimalInteger (s : String) : Option Int := do
  let cs := s.toList
  let (base, rest) ← match cs with
    | z :: marker :: rest =>
      if z.toNat == 0x30 && (marker.toNat == 0x62 || marker.toNat == 0x42) then some (2, rest)
      else if z.toNat == 0x30 && (marker.toNat == 0x6f || marker.toNat == 0x4f) then some (8, rest)
      else if z.toNat == 0x30 && (marker.toNat == 0x78 || marker.toNat == 0x58) then some (16, rest)
      else none
    | _ => none
  if rest.isEmpty then none else
  let (value, tail) ← parseBasedDigits base 0 rest
  if tail.isEmpty then some value else none

partial def takeDecimalDigits : List Char -> List Char × List Char
  | c :: cs =>
    if (0x30 <= c.toNat && c.toNat <= 0x39) then
      let (digits, rest) := takeDecimalDigits cs
      (c :: digits, rest)
    else ([], c :: cs)
  | [] => ([], [])

def digitsToIntGo : List Char -> Int -> Int
  | [], acc => acc
  | c :: cs, acc => digitsToIntGo cs (acc * 10 + Int.ofNat (c.toNat - 0x30))

def digitsToInt (ds : List Char) : Int := digitsToIntGo ds 0

def pow10int : Nat -> Int
  | 0 => 1
  | n + 1 => pow10int n * 10

def parseExponent : List Char -> Option Int
  | [] => some 0
  | c :: cs =>
    if c.toNat == 0x65 || c.toNat == 0x45 then
      let (digits, rest) := takeDecimalDigits cs
      if !digits.isEmpty && rest.isEmpty then some (digitsToInt digits) else
      match cs with
      | signc :: afterSign =>
        if signc.toNat == 0x2d || signc.toNat == 0x2b then
          let (sdigits, srest) := takeDecimalDigits afterSign
          if sdigits.isEmpty || !srest.isEmpty then none
          else some ((if signc.toNat == 0x2d then -1 else 1) * digitsToInt sdigits)
        else none
      | [] => none
    else none

/-- Parse the inner producer regex token as a Java BigDecimal-shaped exact decimal.
The producer first accepts the broad character class `[-+.eE0-9]+`; malformed
candidates then fail in BigDecimal construction and become NaN. -/
def parseProducerDecimal (text : String) : Option MathNumber := do
  let cs0 := text.toList
  let (negative, cs1) := match cs0 with
    | c :: rest =>
      if c.toNat == 0x2d then (true, rest)
      else if c.toNat == 0x2b then (false, rest)
      else (false, cs0)
    | [] => (false, [])
  let (beforeDot, afterBefore) := takeDecimalDigits cs1
  let (afterDigits, rest, scale) := match afterBefore with
    | c :: rest =>
      if c.toNat == 0x2e then
        let (frac, tail) := takeDecimalDigits rest
        (frac, tail, frac.length)
      else ([], afterBefore, 0)
    | [] => ([], [], 0)
  if beforeDot.isEmpty && afterDigits.isEmpty then none
  let exponent ← parseExponent rest
  let coefficient := digitsToInt (beforeDot ++ afterDigits)
  let signedCoefficient := if negative then -coefficient else coefficient
  let decimalExponent := exponent - Int.ofNat scale
  if decimalExponent >= 0 then
    some { num := signedCoefficient * pow10int decimalExponent.toNat, den := 1 }
  else
    some { num := signedCoefficient, den := pow10int (-decimalExponent).toNat }

def strNumericTokenChar (c : Char) : Bool :=
  let n := c.toNat
  n == 0x2b || n == 0x2d || n == 0x2e || n == 0x65 || n == 0x45 ||
  (0x30 <= n && n <= 0x39)

/-- Exact port of the pinned producer grammar in `ESValueParser.str2number`:
trim StrWhiteSpace, accept nondecimal integer literals first, then the signed
producer decimal token. Malformed decimal candidates and foreign characters both
collapse to NaN exactly as the producer's `optional` wrapper does. -/
def parseStringNumericLiteral (input : String) : StringNumericParse :=
  let s := trimStrNumericWS input
  if s.isEmpty then .exact (MathNumber.ofInt 0) false
  else match parseNonDecimalInteger s with
    | some integer => .exact (MathNumber.ofInt integer) false
    | none =>
      let (outerNegative, unsigned) := match s.toList with
        | c :: rest =>
          if c.toNat == 0x2d then (true, String.mk rest)
          else if c.toNat == 0x2b then (false, String.mk rest)
          else (false, s)
        | [] => (false, s)
      if unsigned == "Infinity" then .infinity !outerNegative
      else if !unsigned.isEmpty && unsigned.toList.all strNumericTokenChar then
        match parseProducerDecimal unsigned with
        | some value => .exact value outerNegative
        | none => .nan
      else .nan

end EsmetaIR
