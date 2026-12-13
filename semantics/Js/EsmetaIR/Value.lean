import EsmetaIR.Math

namespace EsmetaIR

structure AstNodeId where
  origin : String
  index : Nat
deriving Repr, BEq, DecidableEq, Hashable

inductive AstValue where
  | syntactic : String -> List Bool -> Nat -> List (Option AstValue) -> Option String -> Option AstNodeId -> AstValue
  | lexical : String -> String -> Option AstNodeId -> AstValue

def AstValue.nodeId : AstValue -> Option AstNodeId
  | .syntactic _ _ _ _ _ nodeId => nodeId
  | .lexical _ _ nodeId => nodeId

inductive GrammarSymbolValue where
  | mk : String -> List Bool -> GrammarSymbolValue
deriving Repr, BEq, DecidableEq

inductive Value where
  | math : MathNumber -> Value
  | infinity : Bool -> Value
  | number : Float -> Value
  | bigint : Int -> Value
  | str : String -> Value
  /-- A Java-style string that contains at least one unpaired surrogate.
  Construct through `ofUtf16String` to preserve the scalar fast path. -/
  | strUtf16 : List UInt16 -> Value
  | bool : Bool -> Value
  | undef : Value
  | null : Value
  | enum : String -> Value
  | codeUnit : Nat -> Value
  | addr : Nat -> Value
  | namedAddr : String -> Value
  | clo : String -> Nat -> Value
  | cont : String -> List String -> Nat -> Value
  | ast : AstValue -> Value
  | grammarSymbol : GrammarSymbolValue -> Value

def utf16UnitsOfCodePoint (code : Nat) : List UInt16 :=
  if code <= 0xffff then [UInt16.ofNat code]
  else
    let offset := code - 0x10000
    [UInt16.ofNat (0xd800 + offset / 0x400), UInt16.ofNat (0xdc00 + offset % 0x400)]

def stringToUtf16 (text : String) : List UInt16 :=
  text.toList.flatMap (fun c => utf16UnitsOfCodePoint c.toNat)

private def decodeUtf16 : List UInt16 → List Char → Option String
  | [], chars => some (String.mk chars.reverse)
  | unit :: rest, chars =>
    let high := unit.toNat
    if high < 0xd800 || high > 0xdfff then
      decodeUtf16 rest (Char.ofNat high :: chars)
    else if high <= 0xdbff then
      match rest with
      | next :: tail =>
        let low := next.toNat
        if 0xdc00 <= low && low <= 0xdfff then
          let code := 0x10000 + (high - 0xd800) * 0x400 + (low - 0xdc00)
          decodeUtf16 tail (Char.ofNat code :: chars)
        else none
      | [] => none
    else none

def Value.ofUtf16String (units : List UInt16) : Value :=
  match decodeUtf16 units [] with
  | some text => .str text
  | none => .strUtf16 units

/-- Text recorded by the interpreter, including non-scalar Java strings. -/
structure IrText where
  units : List UInt16
deriving BEq, Inhabited

def IrText.ofString (text : String) : IrText := ⟨stringToUtf16 text⟩

instance : Coe String IrText := ⟨IrText.ofString⟩
instance : Append IrText := ⟨fun x y => ⟨x.units ++ y.units⟩⟩

def IrText.startsWith (text : IrText) (start : String) : Bool :=
  (stringToUtf16 start).isPrefixOf text.units

def IrText.join (separator : String) (texts : List IrText) : IrText :=
  ⟨(texts.map IrText.units).intersperse (stringToUtf16 separator) |>.flatten⟩

def IrText.quote (text : IrText) : IrText := (("\"" : String) : IrText) ++ text ++ "\""

private def printableUtf16 : List UInt16 → List Char → String
  | [], chars => String.mk chars.reverse
  | unit :: rest, chars => Id.run do
    let code := unit.toNat
    if code < 0xd800 || code > 0xdfff then
      return printableUtf16 rest (Char.ofNat code :: chars)
    if code < 0xdc00 then
      if let next :: tail := rest then
        let low := next.toNat
        if 0xdc00 <= low && low <= 0xdfff then
          let scalar := 0x10000 + (code - 0xd800) * 0x400 + low - 0xdc00
          return printableUtf16 tail (Char.ofNat scalar :: chars)
    return printableUtf16 rest ('?' :: chars)

instance : ToString IrText := ⟨fun text => printableUtf16 text.units []⟩

def Value.isString : Value → Bool
  | .str _ | .strUtf16 _ => true
  | _ => false

inductive Obj where
  | record : String -> List (String × Value) -> Obj
  | map : List (Value × Value) -> Obj
  | list : List Value -> Obj
  | yet : String -> String -> Obj

inductive HeapAddress where
  | dynamic : Nat → HeapAddress
  | named : String → HeapAddress

def Value.heapAddress? : Value → Option HeapAddress
  | .addr n => some (.dynamic n)
  | .namedAddr name => some (.named name)
  | _ => none

def HeapAddress.label : HeapAddress → String
  | .dynamic n => toString n
  | .named name => name

inductive EvalError where
  | unknownVariable : String -> EvalError
  | invalidReferenceBase : EvalError
  | invalidUnaryOperation : EvalError
  | invalidBinaryOperation : EvalError
  | invalidCodeUnitLt (unit : Nat) (numerator denominator : Int) (unitFirst : Bool) : EvalError
  | invalidVariadicOperation : EvalError
  | invalidMathOperation : EvalError
  | invalidConversion : EvalError
  | invalidField : EvalError
  | typeMismatch : String -> EvalError
  | assertionFailure : EvalError
  | fuelExhausted : EvalError
  | unsupportedConstructor : String -> EvalError
  | hostBoundary : String -> EvalError
  | numberOracle : NumberOracleRequest -> EvalError
  | notCallable : EvalError
  | arityMismatch : EvalError
  | missingFunction : String -> EvalError
  | missingReturn : EvalError
  | infrastructureFailure : String -> EvalError
deriving Repr, BEq, DecidableEq

inductive ReturnKind where
  | normal | throw | break | continue | return

structure Completion where
  kind : ReturnKind
  value : Value

def floatNegativeZero (x : Float) : Bool :=
  x == 0.0 && (1.0 / x) < 0.0

def floatPositiveZero (x : Float) : Bool :=
  x == 0.0 && (1.0 / x) > 0.0

-- Use the same NaN canonicalization as java.lang.Double.doubleToLongBits.
def floatBinary64 (x : Float) : UInt64 :=
  if x.isNaN then 0x7ff8000000000000
  else
    let sign : UInt64 := if x < 0.0 || floatNegativeZero x then 0x8000000000000000 else 0
    if x == 0.0 then sign
    else if x.isInf then sign ||| 0x7ff0000000000000
    else
      let (mantissa, exponent) := x.abs.frExp
      if exponent < -1021 then
        sign ||| (mantissa.scaleB (exponent + 1074)).toUInt64
      else
        let biased := UInt64.ofNat (exponent + 1022).toNat
        let fraction := (mantissa.scaleB 53).toUInt64 - 0x10000000000000
        sign ||| (biased <<< 52) ||| fraction

def binary64Float (bits : UInt64) : Float :=
  let word := bits.toNat
  let exponent := word / 0x10000000000000 % 0x800
  let fraction := word % 0x10000000000000
  let magnitude :=
    if exponent == 0 then (Float.ofNat fraction).scaleB (-1074)
    else if exponent == 0x7ff then
      if fraction == 0 then 1.0 / 0.0 else 0.0 / 0.0
    else (Float.ofNat (fraction + 0x10000000000000)).scaleB (Int.ofNat exponent - 1075)
  if word < 0x8000000000000000 then magnitude else -magnitude

def floatDoubleEquals (x y : Float) : Bool :=
  if x.isNaN then y.isNaN
  else if x == 0.0 && y == 0.0 then floatNegativeZero x == floatNegativeZero y
  else x == y

partial def astStructuralValueEq : AstValue -> AstValue -> Bool
  | .lexical n s _, .lexical m t _ => n == m && s == t
  | .syntactic n a r c _ _, .syntactic m b q d _ _ =>
    n == m && a == b && r == q && c.length == d.length &&
      (c.zip d).all fun (x, y) => match x, y with
        | none, none => true
        | some u, some v => astStructuralValueEq u v
        | _, _ => false
  | _, _ => false

def scalarValueEq : Value -> Value -> Bool
  | .math x, .math y => MathNumber.eq x y
  | .infinity x, .infinity y => x == y
  | .number x, .number y => floatDoubleEquals x y
  | .bigint x, .bigint y => x == y
  | .str x, .str y => x == y
  | .strUtf16 x, .strUtf16 y => x == y
  | .strUtf16 units, .str text | .str text, .strUtf16 units => units == stringToUtf16 text
  | .bool x, .bool y => x == y
  | .undef, .undef => true
  | .null, .null => true
  | .enum x, .enum y => x == y
  | .codeUnit x, .codeUnit y => x == y
  | .addr x, .addr y => x == y
  | .namedAddr x, .namedAddr y => x == y
  | .ast x, .ast y => astStructuralValueEq x y
  | .grammarSymbol x, .grammarSymbol y => x == y
  | _, _ => false

def valueEqualitySupported : Value -> Bool
  | .math _ => true
  | .infinity _ => true
  | .number _ => true
  | .bigint _ => true
  | .str _ | .strUtf16 _ => true
  | .bool _ => true
  | .undef => true
  | .null => true
  | .enum _ => true
  | .codeUnit _ => true
  | .addr _ => true
  | .namedAddr _ => true
  | .ast _ => true
  | .grammarSymbol _ => true
  | _ => false

end EsmetaIR
