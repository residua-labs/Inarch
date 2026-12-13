import EsmetaIR.Syntax
import EsmetaIR.Value
import EsmetaIR.State
import EsmetaIR.StringNumeric
import EsmetaIR.TypeModel
import EsmetaIR.TypeModelRelations

namespace EsmetaIR

abbrev EvalResult := Except EvalError (Value × IrState)

def unsupportedAt (name : String) : Except EvalError α :=
  Except.error (EvalError.unsupportedConstructor name)

def unsupportedValue (name : String) : EvalResult :=
  Except.error (EvalError.unsupportedConstructor name)

def typeNameOf : Value -> String
  | .math _ => "Math"
  | .infinity _ => "Infinity"
  | .number _ => "Number"
  | .bigint _ => "BigInt"
  | .str _ | .strUtf16 _ => "String"
  | .bool _ => "Boolean"
  | .undef => "Undefined"
  | .null => "Null"
  | .enum _ => "Enum"
  | .codeUnit _ => "CodeUnit"
  | .addr _ | .namedAddr _ => "Addr"
  | .clo _ _ => "Clo"
  | .cont _ _ _ => "Cont"
  | .ast _ => "Ast"
  | .grammarSymbol _ => "GrammarSymbol"

def simpleTypeCheck (value : Value) (surface : String) : Except EvalError Bool :=
  match surface with
  | "Math" => Except.ok (match value with | .math _ => true | _ => false)
  | "Number" => Except.ok (match value with | .number _ => true | _ => false)
  | "BigInt" => Except.ok (match value with | .bigint _ => true | _ => false)
  | "String" => Except.ok value.isString
  | "Boolean" => Except.ok (match value with | .bool _ => true | _ => false)
  | "Undefined" => Except.ok (match value with | .undef => true | _ => false)
  | "Null" => Except.ok (match value with | .null => true | _ => false)
  | _ => Except.error (EvalError.unsupportedConstructor s!"typeCheck:{surface}")

def lookupValue : List (Value × β) -> Value -> Option β
  | [], _ => none
  | (key, value) :: rest, needle =>
    if scalarValueEq key needle then some value else lookupValue rest needle

def insertValue : List (Value × β) -> Value -> β -> List (Value × β)
  | [], key, value => [(key, value)]
  | (key0, value0) :: rest, key, value =>
    if scalarValueEq key0 key then (key, value) :: rest else (key0, value0) :: insertValue rest key value

def deleteValue : List (Value × β) -> Value -> List (Value × β)
  | [], _ => []
  | (key0, value0) :: rest, key =>
    if scalarValueEq key0 key then rest else (key0, value0) :: deleteValue rest key

def mathIndex (x : MathNumber) : Option Nat :=
  if MathNumber.isInteger x then
    let quotient := Int.tdiv x.num x.den
    if quotient >= 0 then some quotient.natAbs else none
  else none

def tySignContainsInt (sg : TySign) (x : Int) : Bool :=
  if x < 0 then sg.neg else if x > 0 then sg.pos else sg.zero

def tySignContainsFloat (sg : TySign) (x : Float) : Bool :=
  if x < 0.0 then sg.neg else if x > 0.0 then sg.pos else sg.zero

def tySignContainsMath (sg : TySign) (x : MathNumber) : Bool :=
  if MathNumber.lt x 0 then sg.neg else if MathNumber.lt 0 x then sg.pos else sg.zero

def tyIntContains : TyInt -> Int -> Bool
  | .set xs, x => xs.any (· == x)
  | .sign sg, x => tySignContainsInt sg x

def tyMathContains (ty : TyMath) (x : MathNumber) : Bool :=
  match ty with
  | .sign sg => tySignContainsMath sg x
  | .int intTy => MathNumber.isInteger x && tyIntContains intTy (MathNumber.truncToInt x)
  | .set xs => xs.any (MathNumber.eq · x)

def binary64ExactInt (x : Float) : Option Int :=
  if !x.isFinite || x.floor != x then none
  else
    let neg := x < 0.0
    let ax := if neg then -x else x
    let (m, e) := ax.frExp
    let mant := (m.scaleB 53).toUInt64.toNat
    let shift := e - 53
    let mag : Nat :=
      if shift >= 0 then mant <<< shift.natAbs
      else mant >>> shift.natAbs
    let signed : Int := if neg then -(Int.ofNat mag) else Int.ofNat mag
    if Float.ofInt signed == x then some signed else none

/-- Exact binary value of a finite binary64 number as a mathematical rational,
matching ESMeta `Math(BigDecimal.exact(Double))`. Nonfinite numbers have no
mathematical value in the reference conversion. -/
def mathOfBinary64 (x : Float) : Option MathNumber :=
  if !x.isFinite then none
  else
    let word := (floatBinary64 x).toNat
    let exponent := word / 0x10000000000000 % 0x800
    let fraction := word % 0x10000000000000
    let mantissa := if exponent == 0 then fraction else fraction + 0x10000000000000
    let scale : Int := if exponent == 0 then -1074 else Int.ofNat exponent - 1075
    let signedMantissa : Int :=
      if word >= 0x8000000000000000 then -(Int.ofNat mantissa) else Int.ofNat mantissa
    if mantissa == 0 then some (.ofInt 0)
    else if scale >= 0 then
      some (MathNumber.normalize { num := signedMantissa * Int.ofNat (2 ^ scale.natAbs), den := 1 })
    else
      some (MathNumber.normalize { num := signedMantissa, den := Int.ofNat (2 ^ scale.natAbs) })


/-- Positive integer power used by the radix conversion. Arguments are positive
at every call site below; the fallback keeps the function total. -/
def positivePowInt (base exp : Int) : Int :=
  if base <= 0 || exp < 0 then 1 else Int.ofNat (base.natAbs ^ exp.natAbs)

def maxInt (a b : Int) : Int := if a < b then b else a

def radixDigitChar (n : Nat) : Char :=
  if n < 10 then Char.ofNat (48 + n) else Char.ofNat (87 + n)

partial def positiveIntToRadixAux (n radix : Int) (acc : String) : String :=
  if n <= 0 then acc
  else
    let digit := (Int.tmod n radix).natAbs
    positiveIntToRadixAux (Int.tdiv n radix) radix (String.mk [radixDigitChar digit] ++ acc)

def positiveIntToRadix (n radix : Int) : String :=
  if n == 0 then "0" else positiveIntToRadixAux n radix ""

structure RadixDigitResult where
  digits : String
  exponent : Int

def radixScales (radix e p : Int) : Int × Int :=
  let a := positivePowInt radix (maxInt (-p) 0) * positivePowInt 2 (maxInt (e - 2) 0)
  let b := positivePowInt radix (maxInt p 0) * positivePowInt 2 (maxInt (2 - e) 0)
  (a, b)

def radixInsideLess (v _hi radix e : Int) (_inclusive : Bool) (p : Int) : Bool :=
  let (a, b) := radixScales radix e p
  v * a < b

partial def adjustRadixExponent (fuel : Nat) (v hi radix e : Int) (inclusive : Bool) (n : Int) : Option Int :=
  match fuel with
  | 0 => none
  | fuel + 1 =>
    if !radixInsideLess v hi radix e inclusive n then
      adjustRadixExponent fuel v hi radix e inclusive (n + 1)
    else if radixInsideLess v hi radix e inclusive (n - 1) then
      adjustRadixExponent fuel v hi radix e inclusive (n - 1)
    else some n

def betterRadixCandidate (va b x y : Int) : Bool :=
  let dx := (x * b - va).natAbs
  let dy := (y * b - va).natAbs
  dx < dy || (dx == dy && Int.tmod x 2 < Int.tmod y 2)

def chooseRadixCandidate (valid : List Int) (va b : Int) : Option Int :=
  match valid with
  | [] => none
  | first :: rest =>
    some (rest.foldl (fun acc candidate => if betterRadixCandidate va b candidate acc then candidate else acc) first)

def radixCandidateAt (v hi lo radix e : Int) (inclusive : Bool) (p : Int) : Option Int :=
  let (a, b) := radixScales radix e p
  let va := v * a
  let q := Int.tdiv va b
  let valid := [q, q + 1].filter fun s =>
    let lowerOk := if inclusive then lo * a <= s * b else lo * a < s * b
    let upperOk := if inclusive then s * b <= hi * a else s * b < hi * a
    lowerOk && upperOk
  chooseRadixCandidate valid va b

partial def findRadixCandidate (fuel : Nat) (v hi lo radix e : Int) (inclusive : Bool) (p : Int) : Option (Int × Int) :=
  match fuel with
  | 0 => none
  | fuel + 1 =>
    match radixCandidateAt v hi lo radix e inclusive p with
    | some s => some (s, p)
    | none => findRadixCandidate fuel v hi lo radix e inclusive (p - 1)

partial def stripRadixZeros (radix s p : Int) : Int × Int :=
  if s != 0 && Int.tmod s radix == 0 then stripRadixZeros radix (Int.tdiv s radix) (p + 1)
  else (s, p)

/-- ESMeta `toStringHelper` shortest-digits search, reconstructed for positive
finite binary64 inputs. The interval boundaries and tie break are the pinned
ESMeta rules, including the even-mantissa inclusive boundary case. -/
def shortestRadixDigits (x : Float) (radix : Int) (jvmDecimal : Bool := false) : Option RadixDigitResult :=
  if !x.isFinite || x <= 0.0 || radix.natAbs < 2 then none
  else
    match binary64ExactInt x with
    | some n =>
      if x < 9007199254740992.0 then
        if jvmDecimal then finish radix n 0
        else if 2 <= radix && radix <= 36 then
          let digits := positiveIntToRadix n radix
          some { digits := digits, exponent := Int.ofNat digits.length }
        else finish radix n 0
      else if radix >= 2 then search x radix else none
    | none => if radix >= 2 then search x radix else none
where
  finish (radix s0 p0 : Int) : Option RadixDigitResult :=
    let (s, p) := stripRadixZeros radix s0 p0
    let digits := if 2 <= radix && radix <= 36 then positiveIntToRadix s radix else toString s
    some { digits := digits, exponent := p + Int.ofNat digits.length }
  search (x : Float) (radix : Int) : Option RadixDigitResult :=
    let word := (floatBinary64 x).toNat
    let exponentBits := word / 0x10000000000000 % 0x800
    let fraction := word % 0x10000000000000
    let mantissa := if exponentBits == 0 then fraction else fraction + 0x10000000000000
    let e : Int := if exponentBits == 0 then -1074 else Int.ofNat exponentBits - 1075
    let v := Int.ofNat mantissa * 4
    let hi := v + 2
    let lo := if fraction == 0 && exponentBits > 1 then v - 1 else v - 2
    let inclusive := mantissa % 2 == 0
    match adjustRadixExponent 4096 v hi radix e inclusive 0 with
    | none => none
    | some n =>
      match findRadixCandidate 4096 v hi lo radix e inclusive (n - 1) with
      | none => none
      | some (s, p) =>
        if jvmDecimal && s <= radix then
          -- Double.toString compares one-digit results against two-digit decimals.
          match radixCandidateAt v hi lo radix e inclusive (p - 1) with
          | some finer => finish radix finer (p - 1)
          | none => finish radix s p
        else finish radix s p

def zeroString (n : Nat) : String := String.mk (List.replicate n '0')

def positionalRadixString (digits : String) (k : Int) : Option String :=
  let dp := digits.length
  if k <= 0 then
    some ("0." ++ zeroString (-k).natAbs ++ digits)
  else if Int.ofNat dp <= k then
    some (digits ++ zeroString (k - Int.ofNat dp).natAbs)
  else if k >= 0 then
    some (digits.take k.natAbs ++ "." ++ digits.drop k.natAbs)
  else none

def exponentialRadixString (digits : String) (k : Int) : String :=
  let mantissa := if digits.length > 1 then digits.take 1 ++ "." ++ digits.drop 1 else digits
  let e := k - 1
  mantissa ++ "e" ++ (if e >= 0 then "+" else "") ++ toString e

/-- Formatting layer of pinned ESMeta `toStringHelper`. Radix 10 uses the
ECMAScript positional and exponential cutovers. The other radices use
positional notation. -/
def formatPositiveBinary64 (x : Float) (radix : Int) : Option String := do
  if x == 0.0 then some "0"
  else
    let result ← shortestRadixDigits x radix
    let k := result.exponent
    if radix == 10 then
      if -6 < k && k <= 21 then positionalRadixString result.digits k
      else some (exponentialRadixString result.digits k)
    else positionalRadixString result.digits k

def binary64ToRadixString (x : Float) (radix : Int) : Option String :=
  if x.isNaN then some "NaN"
  else if !x.isFinite then some (if x < 0.0 then "-Infinity" else "Infinity")
  else if x == 0.0 then some "0"
  else if x < 0.0 then
    match formatPositiveBinary64 (-x) radix with
    | some body => some ("-" ++ body)
    | none => none
  else formatPositiveBinary64 x radix

private def jvmDoubleString (x : Float) : Option String := do
  if x == 0.0 then return if floatNegativeZero x then "-0.0" else "0.0"
  let result ← shortestRadixDigits x.abs 10 true
  let k := result.exponent
  let digits := result.digits
  let body ←
    if -2 <= k && k <= 7 then do
      let decimal ← positionalRadixString digits k
      pure (if decimal.contains '.' then decimal else decimal ++ ".0")
    else
      let tail := if digits.length == 1 then "0" else digits.drop 1
      some (digits.take 1 ++ "." ++ tail ++ "E" ++ toString (k - 1))
  return if x < 0.0 then "-" ++ body else body

def bigintToRadixString (x radix : Int) : String :=
  if x < 0 then "-" ++ positiveIntToRadix (-x) radix else positiveIntToRadix x radix

def tyFinNumberContains (ty : TyFinNumber) (x : Float) : Bool :=
  match ty with
  | .sign sg => tySignContainsFloat sg x
  | .int intTy =>
      match binary64ExactInt x with
      | some i => tyIntContains intTy i
      | none => false
  | .set xs => xs.any (· == x)

def tyInfinityContains (ty : TyInfinity) (positive : Bool) : Bool :=
  ty.pos.any (· == positive)

def tyNumberContains (ty : TyNumber) (x : Float) : Bool :=
  if x.isNaN then ty.nan
  else if x.isInf then tyInfinityContains ty.inf (x > 0.0)
  else tyFinNumberContains ty.finite x

def tyBoolContains (ty : TyBool) (x : Bool) : Bool :=
  ty.set.any (· == x)

def bsetNatContains : BSet Nat -> Nat -> Bool
  | .fin xs, x => xs.any (· == x)
  | .inf, _ => true

def bsetStringContains : BSet String -> String -> Bool
  | .fin xs, x => xs.any (· == x)
  | .inf, _ => true

partial def astHasType (ast : AstValue) (target : String) : Bool :=
  let self := match ast with
    | .syntactic name _ _ _ _ _ => name
    | .lexical name _ _ => name
  if self == target then true
  else
    match ast with
    | .syntactic _ _ _ children _ _ =>
      match children.filterMap id with
      | [child] => astHasType child target
      | _ => false
    | .lexical _ _ _ => false

def tyAstNameContains (ty : TyAst) (name : String) (idx : Nat) (ast : AstValue) : Except EvalError Bool :=
  match ty with
  | .top => Except.ok true
  | .detail n i => Except.ok (name == n && idx == i)
  | .simple names => Except.ok (names.any (astHasType ast ·))

def unsupportedAtType (part : String) : Except EvalError α :=
  Except.error (EvalError.unsupportedConstructor s!"typeCheck.{part}")

def fieldMapMeetSupported : TyFieldMap -> TyFieldMap -> Bool
  | .mk declared, .mk refined =>
    declared.all fun (name, .mk value _) =>
      match value, lookupBy refined name with
      | .top, _ | _, none | _, some (.mk .top _) => true
      | _, _ => false

mutual
partial def tyRecordContains (st : IrState) (ty : TyRecord) (typeName : String) (fieldsList : List (String × Value)) : Except EvalError Bool :=
  match ty with
  | .top => Except.ok true
  | .elem entries =>
      entries.anyM fun (target, refinement) => do
        if typeModelIsStrictSubTy typeName target then pure true
        else if typeName == target then tyFieldMapContains st refinement fieldsList
        else match typeModelDiff? typeName target with
        | none => pure false
        | some diff =>
            if !fieldMapMeetSupported diff refinement then
              unsupportedAtType "record-fieldmap-non-top-overlap"
            else
              -- The generator checks that at most one value constraint is non-top
              -- per shared field. Requiring both maps also intersects absence bits.
              let matchesDiff ← tyFieldMapContains st diff fieldsList
              if matchesDiff then tyFieldMapContains st refinement fieldsList else pure false

partial def tyFieldMapContains (st : IrState) (fm : TyFieldMap) (fieldsList : List (String × Value)) : Except EvalError Bool :=
  match fm with
  | .mk entries =>
      entries.allM fun (name, binding) => tyBindingContains st binding (lookupBy fieldsList name)

partial def tyBindingContains (st : IrState) (binding : TyBinding) (value : Option Value) : Except EvalError Bool :=
  match binding, value with
  | .mk _ _, some .undef => Except.ok true
  | .mk ty _, some v => tyValueContains st ty v
  | .mk _ absent, none => Except.ok absent

partial def tyMapContains (st : IrState) (ty : TyMap) (pairs : List (Value × Value)) : Except EvalError Bool :=
  match ty with
  | .top => Except.ok true
  | .bot => Except.ok false
  | .elem keyTy valueTy =>
      pairs.foldlM (fun acc kv => do
        let k ← tyValueContains st keyTy kv.1
        let v ← tyValueContains st valueTy kv.2
        pure (acc && k && v)) true

partial def tyListContains (st : IrState) (ty : TyList) (values : List Value) : Except EvalError Bool :=
  match ty with
  | .top => Except.ok true
  | .bot => Except.ok false
  | .elem elemTy =>
      values.foldlM (fun acc v => do
        let here ← tyValueContains st elemTy v
        pure (acc && here)) true

partial def tyAstContains (ty : TyAst) (ast : AstValue) : Except EvalError Bool :=
  match ast with
  | .syntactic name _ idx _ _ _ => tyAstNameContains ty name idx ast
  | .lexical name _ _ => tyAstNameContains ty name 0 ast

partial def tyValueContains (st : IrState) (ty : TyValue) (value : Value) : Except EvalError Bool :=
  match ty with
  | .top => Except.ok true
  | .elem clo cont record map list ast grammarSymbol codeUnit enumv math infinity number bigInt str bool undef nullv =>
      match value with
      | .addr _ | .namedAddr _ =>
          match st.lookupHeapValue value with
          | some (.record typeName fieldsList) => tyRecordContains st record typeName fieldsList
          | some (.map pairs) => tyMapContains st map pairs
          | some (.list values) => tyListContains st list values
          | some (.yet _ message) => Except.error (EvalError.unsupportedConstructor s!"YetObj:{message}")
          | none => Except.error (EvalError.infrastructureFailure "typeCheck.dangling-heap-address")
      | .clo fname _ =>
          Except.ok (match clo with
            | .top => true
            | .arrow _ _ => true
            | .set names => names.any (· == fname))
      | .cont _ _ _ =>
          match cont with
          | .inf => Except.ok true
          | .fin [] => Except.ok false
          | .fin _ => unsupportedAtType "continuation-function-id"
      | .ast av => tyAstContains ast av
      | .grammarSymbol (.mk name params) =>
          Except.ok (match grammarSymbol with
            | .inf => true
            | .fin xs => xs.any (fun gs => gs.name == name && gs.params == params))
      | .math x => Except.ok (tyMathContains math x)
      | .infinity positive => Except.ok (tyInfinityContains infinity positive)
      | .enum name => Except.ok (bsetStringContains enumv name)
      | .codeUnit _ => Except.ok codeUnit
      | .number x => Except.ok (tyNumberContains number x)
      | .bigint _ => Except.ok bigInt
      | .str x => Except.ok (bsetStringContains str x)
      | .strUtf16 _ =>
        Except.ok (match str with | .inf => true | .fin _ => false)
      | .bool x => Except.ok (tyBoolContains bool x)
      | .undef => Except.ok undef
      | .null => Except.ok nullv
end

def esmetaTypeCheck (st : IrState) (ty : EsmetaTy) (value : Value) : Except EvalError Bool :=
  match ty with
  | .unknown msg =>
      let detail := match msg with | some m => m | none => "unknown"
      Except.error (EvalError.unsupportedConstructor s!"typeCheck.UnknownTy:{detail}")
  | .value valueTy => tyValueContains st valueTy value

def objectLookup (obj : Obj) (field : Value) : Except EvalError Value :=
  match obj, field with
  | .record _ fields, .str key =>
    match lookupBy fields key with
    | some value => Except.ok value
    | none => Except.error EvalError.invalidField
  | .map pairs, key =>
    if valueEqualitySupported key then
      match lookupValue pairs key with
      | some value => Except.ok value
      | none => Except.error EvalError.invalidField
    else unsupportedAt "map.lookup.composite-key"
  | .list values, .math index =>
    match mathIndex index with
    | some n =>
      match values.get? n with
      | some value => Except.ok value
      | none => Except.error EvalError.invalidField
    | none => Except.error EvalError.invalidField
  | .yet _ reason, _ => Except.error (EvalError.unsupportedConstructor s!"YetObj:{reason}")
  | _, _ => Except.error EvalError.invalidReferenceBase

def objectUpdate (obj : Obj) (field value : Value) : Except EvalError Obj :=
  match obj, field with
  | .record typeName fields, .str key => do
    let fields1 ← insertRecordScala fields key value
    Except.ok (.record typeName fields1)
  | .map pairs, key =>
    if valueEqualitySupported key then Except.ok (.map (insertValue pairs key value))
    else unsupportedAt "map.update.composite-key"
  | .list values, .math index =>
    match mathIndex index with
    | some n =>
      if n < values.length then Except.ok (.list (values.set n value))
      else Except.error EvalError.invalidField
    | none => Except.error EvalError.invalidField
  | .yet _ reason, _ => Except.error (EvalError.unsupportedConstructor s!"YetObj:{reason}")
  | _, _ => Except.error EvalError.invalidReferenceBase

def objectDeleteKey (obj : Obj) (field : Value) : Except EvalError Obj :=
  match obj, field with
  | .map pairs, key =>
    if valueEqualitySupported key then Except.ok (.map (deleteValue pairs key))
    else unsupportedAt "map.delete.composite-key"
  | _, _ => Except.error EvalError.invalidReferenceBase

def utf16Length (s : String) : Nat :=
  s.data.foldl (fun acc c => acc + if c.toNat <= 0xffff then 1 else 2) 0

def substringIndex (value : Value) : Except EvalError Int :=
  if let .math math := value then
    let number := math.truncToInt
    if math.isInteger && number >= -2147483648 && number <= 2147483647 then .ok number
    else .error (.typeMismatch "ESubstring expects Int32 Math")
  else .error (.typeMismatch "ESubstring expects Int32 Math")

def utf16CharOffset : List Char → Nat → Nat → Option Nat
  | _, 0, offset => some offset
  | [], _ + 1, _ => none
  | char :: rest, units + 1, offset =>
    let width := if char.toNat <= 0xffff then 1 else 2
    if width <= units + 1 then utf16CharOffset rest (units + 1 - width) (offset + 1)
    else none

def substringBounds (size : Nat) (start : Int) (endValue : Option Value) :
    Except EvalError (Nat × Nat) := do
  let length := Int.ofNat size
  let stop ← match endValue with
    | none => .ok length
    | some (.math math) =>
      if MathNumber.lt (MathNumber.ofInt length) math.normalizeSign then .ok length
      else substringIndex (.math math)
    | some value => substringIndex value
  if start < 0 || start > stop || stop > length then .error .invalidField
  else .ok (start.toNat, stop.toNat)

def substringValue (value : Value) (start : Int) (endValue : Option Value) :
    Except EvalError Value := do
  match value with
  | .str text =>
    let (start, stop) ← substringBounds (utf16Length text) start endValue
    if start == stop then .ok (.str "")
    else
      let chars := text.toList
      match utf16CharOffset chars start 0, utf16CharOffset chars stop 0 with
      | some first, some last => .ok (.str (String.mk ((chars.drop first).take (last - first))))
      | _, _ => .ok (Value.ofUtf16String (((stringToUtf16 text).drop start).take (stop - start)))
  | .strUtf16 units =>
    let (start, stop) ← substringBounds units.length start endValue
    .ok (Value.ofUtf16String ((units.drop start).take (stop - start)))
  | _ => .error (.typeMismatch "ESubstring expects String")

def findChildIndex (start : Nat) (children : List (String × Bool)) (target : String) : Option Nat :=
  match children with
  | [] => none
  | (name, _) :: rest =>
    if name == target then some start else findChildIndex (start + 1) rest target

def astSubIdx (program : Program) (ast : AstValue) : Except EvalError Nat :=
  match ast with
  | .lexical _ _ _ => Except.ok 0
  | .syntactic name _ rhsIdx children _ _ =>
    match program.lookupRhsShape name rhsIdx with
    | none => Except.error (EvalError.unsupportedConstructor s!"AST.shape-missing:{name}[{rhsIdx}]")
    | some shape =>
      if shape.children.length != children.length then
        Except.error (EvalError.infrastructureFailure s!"AST child count mismatch at {name}[{rhsIdx}]")
      else
        let pairs := shape.children.zip children
        Except.ok (pairs.foldl (fun acc entry =>
          match entry with
          | ((_, optional), child) =>
            if optional then acc * 2 + (if child.isSome then 1 else 0) else acc) 0)

def astArgs : AstValue -> List Bool
  | .lexical _ _ _ => []
  | .syntactic _ args _ _ _ _ => args

private def emptyParseErrorList (st : IrState) : EvalResult :=
  let (addr, st1) := st.alloc (.list [])
  Except.ok (addr, st1)

private def parseOracleValue (program : Program) (st : IrState) (request : ParseOracleRequest) : EvalResult :=
  match List.lookup request program.parseOracleResults with
  | some (some ast) => .ok (.ast ast, st)
  | some none => emptyParseErrorList st
  | none =>
    match st.parseReplay with
    | some (.observed expected result :: rest) =>
      if request == expected then
        let next := { st with parseReplay := some rest }
        match result with
        | some ast => .ok (.ast ast, next)
        | none => emptyParseErrorList next
      else .error (.hostBoundary s!"EParse.request-order:{request.production}")
    | some (.refused reason :: _) => .error (.hostBoundary s!"EParse.observation:{reason}")
    | some [] => .error (.hostBoundary s!"EParse.observation-missing:{request.production}")
    | none => .error (.hostBoundary s!"EParse.oracle:{request.production}")

def astGrammarText (fuel : Nat) (program : Program) (ast : AstValue) : Except EvalError String :=
  match fuel with
  | 0 => Except.error EvalError.fuelExhausted
  | fuel + 1 =>
    match ast with
    | .lexical _ text _ => Except.ok (text ++ " ")
    | .syntactic name _ rhsIdx children capturedSource _ =>
      match capturedSource with
      | some text => Except.ok text
      | none =>
      match program.lookupRhsShape name rhsIdx with
      | none => Except.error (EvalError.unsupportedConstructor s!"AST.shape-missing:{name}[{rhsIdx}]")
      | some shape =>
        if shape.children.length != children.length then
          Except.error (EvalError.infrastructureFailure s!"AST child count mismatch at {name}[{rhsIdx}]")
        else
          let rec go (symbols : List RhsSymbol) (slots : List (Option AstValue)) (acc : String) : Except EvalError String :=
            match symbols with
            | [] => Except.ok acc
            | symbol :: rest =>
              match symbol with
              | .terminal term => go rest slots (acc ++ term ++ " ")
              | .nonterminal _ =>
                match slots with
                | [] => Except.error (EvalError.infrastructureFailure s!"AST symbol count mismatch at {name}[{rhsIdx}]")
                | child :: childRest =>
                  match child with
                  | none => go rest childRest acc
                  | some childAst => do
                    let text ← astGrammarText fuel program childAst
                    go rest childRest (acc ++ text)
          go shape.symbols children ""

def astChain (fuel : Nat) (ast : AstValue) : List AstValue :=
  match fuel with
  | 0 => [ast]
  | fuel + 1 =>
    match ast with
    | .syntactic _ _ _ children _ _ =>
      let present := children.filterMap fun child => child
      match present with
      | [child] => ast :: astChain fuel child
      | _ => [ast]
    | .lexical _ _ _ => [ast]

def lexicalSdoName (name : String) : String :=
  (String.mk (name.data.takeWhile (· != Char.ofNat 92))).trim

def lookupSdoFunc (program : Program) (method exactName : String) : Option Func :=
  match program.lookupFunc exactName with
  | some func => some func
  | none => program.lookupFunc s!"DEFAULT:{method}"

def resolveSdoInChain (program : Program) (method : String) : List AstValue -> Except EvalError (Option (AstValue × Func))
  | [] => Except.ok none
  | ast :: rest => do
    match ast with
    | .syntactic name _ rhsIdx _ _ _ => do
      let subIdx ← astSubIdx program ast
      let exactName := s!"{name}[{rhsIdx},{subIdx}].{method}"
      match lookupSdoFunc program method exactName with
      | some func => Except.ok (some (ast, func))
      | none => resolveSdoInChain program method rest
    | .lexical name _ _ => do
      let exactName := s!"{name}[0,0].{method}"
      match lookupSdoFunc program method exactName with
      | some func => Except.ok (some (ast, func))
      | none => resolveSdoInChain program method rest

def resolveSdo (program : Program) (method : String) (ast : AstValue) : Except EvalError (Option (AstValue × Func)) :=
  resolveSdoInChain program method (astChain 256 ast)

def astParentLookup (program : Program) (ast : AstValue) : Except EvalError Value :=
  match ast.nodeId with
  | none => Except.error EvalError.invalidField
  | some nodeId =>
    match program.astParents.find? nodeId with
    | none => Except.error EvalError.invalidField
    | some parentId =>
      match program.astNodes.find? parentId with
      | some parent => Except.ok (.ast parent)
      | none => Except.error (EvalError.infrastructureFailure s!"AST parent node missing:{parentId.origin}:{parentId.index}")

def astFieldLookup (program : Program) (ast : AstValue) (field : Value) : Except EvalError Value :=
  match field with
  | .str key =>
    if key == "parent" then astParentLookup program ast
    else
      match ast with
      | .syntactic name _ rhsIdx children _ _ =>
        match program.lookupRhsShape name rhsIdx with
        | none => Except.error (EvalError.unsupportedConstructor s!"AST.shape-missing:{name}[{rhsIdx}]")
        | some shape =>
          match findChildIndex 0 shape.children key with
          | none => Except.error EvalError.invalidField
          | some idx =>
            match children.get? idx with
            | some (some child) => Except.ok (.ast child)
            | _ => Except.error EvalError.invalidField
      | .lexical _ _ _ => Except.error EvalError.invalidField
  | .math index =>
    match ast with
    | .syntactic _ _ _ children _ _ =>
      match mathIndex index with
      | none => Except.error EvalError.invalidField
      | some idx =>
        match children.get? idx with
        | some (some child) => Except.ok (.ast child)
        | _ => Except.error EvalError.invalidField
    | .lexical _ _ _ => Except.error EvalError.invalidField
  | _ => Except.error EvalError.invalidField

private def utf16CodeUnitAt : List Char → Nat → Option Nat
  | [], _ => none
  | char :: rest, index =>
    let code := char.toNat
    if code <= 0xffff then
      if index == 0 then some code else utf16CodeUnitAt rest (index - 1)
    else
      let scalar := code - 0x10000
      match index with
      | 0 => some (0xd800 + scalar / 0x400)
      | 1 => some (0xdc00 + scalar % 0x400)
      | index + 2 => utf16CodeUnitAt rest index

private def stringFieldIndex (field : Value) : Except EvalError Nat :=
  match field with
  | .math number =>
    let index := int32Wrap number.truncToInt
    if index < 0 then .error .invalidField else .ok index.toNat
  | _ => .error (.typeMismatch "string field expects Math")

private def stateLookupObject (st : IrState) (base : Value) : Except EvalError Obj :=
  match st.lookupHeapValue base with
  | some obj => .ok obj
  | none => .error (.infrastructureFailure s!"dangling address {base.heapAddress?.map HeapAddress.label |>.getD ""}")

def stateLookupField (program : Program) (st : IrState) (base field : Value) : Except EvalError Value :=
  match base with
  | .addr _ | .namedAddr _ => do
    objectLookup (← stateLookupObject st base) field
  | .str text => do
    let index ← stringFieldIndex field
    match utf16CodeUnitAt text.data index with
    | some unit => .ok (.codeUnit unit)
    | none => .error .invalidField
  | .strUtf16 units => do
    let index ← stringFieldIndex field
    match units[index]? with
    | some unit => .ok (.codeUnit unit.toNat)
    | none => .error .invalidField
  | .ast ast => astFieldLookup program ast field
  | _ => Except.error EvalError.invalidReferenceBase

private def hasLookupValue : Except EvalError Value → Except EvalError Bool
  | .ok _ => .ok true
  | .error .invalidField => .ok false
  | .error error => .error error

def stateFieldExists (program : Program) (st : IrState) (base field : Value) : Except EvalError Bool :=
  match base with
  | .addr _ | .namedAddr _ => do
    match (← stateLookupObject st base), field with
    | .list values, .math number =>
      let index := int32Wrap number.truncToInt
      .ok (index >= 0 && (values.get? index.toNat).isSome)
    | .list _, _ => .ok false
    | .record _ fields, .str key => .ok (lookupBy fields key).isSome
    | .record _ _, _ => .ok false
    | obj, key => hasLookupValue (objectLookup obj key)
  | .ast ast =>
    match ast, field with
    | .syntactic _ _ _ children _ _, .math number =>
      let index := number.truncToInt
      if number.isInteger && int32Wrap index == index then
        if index < 0 then .error .invalidField
        else match children.get? index.toNat with
          | some child => .ok child.isSome
          | none => .error .invalidField
      else .ok false
    | _, _ => hasLookupValue (astFieldLookup program ast field)
  | .str _ | .strUtf16 _ => .error (.typeMismatch "EExists does not accept string fields")
  | _ => .error .invalidReferenceBase

def int32OfInt (x : Int) : Int :=
  let modulus : Int := 4294967296
  let signbit : Int := 2147483648
  let residual := x % modulus
  if residual >= signbit then residual - modulus else residual

def intBitWidth (x : Int) : Nat :=
  Nat.log2 x.natAbs + 2

def intToTwosComplement (x : Int) (width : Nat) : Nat :=
  let modulus := 2 ^ width
  let magnitude := x.natAbs % modulus
  if x >= 0 then magnitude else (modulus - magnitude) % modulus

def intFromTwosComplement (x : Nat) (width : Nat) : Int :=
  let signbit := 2 ^ (width - 1)
  if x >= signbit then Int.ofNat x - Int.ofNat (2 ^ width) else Int.ofNat x

def intBitwise (f : Nat -> Nat -> Nat) (x y : Int) : Int :=
  let width := max (intBitWidth x) (intBitWidth y) + 1
  intFromTwosComplement (f (intToTwosComplement x width) (intToTwosComplement y width)) width

def intShift (x shift : Int) (left : Bool) : Int :=
  let amount := int32OfInt shift
  if amount == 0 then x
  else if left == (amount > 0) then x * Int.ofNat (2 ^ amount.natAbs)
  else Int.shiftRight x amount.natAbs

def bigIntPow (base exponent : Int) : Except EvalError Int :=
  let exponent32 := int32OfInt exponent
  if exponent32 < 0 then Except.error EvalError.invalidBinaryOperation
  else Except.ok (base ^ exponent32.natAbs)

def bigIntMod (x y : Int) : Except EvalError Int :=
  if y == 0 then Except.error EvalError.invalidBinaryOperation
  else
    let remainder := Int.tmod x y
    Except.ok (if remainder * y < 0 then remainder + y else remainder)

-- Scala Double.toInt narrows to the Java signed range and truncates toward zero.
def narrowNumberToInt32 (x : Float) : Int :=
  if x.isNaN then 0
  else if x ≤ -2147483648.0 then -2147483648
  else if x ≥ 2147483647.0 then 2147483647
  else
    let magnitude := Int.ofNat x.abs.toUInt32.toNat
    if x < 0.0 then -magnitude else magnitude

def unaryOp : UOp -> Value -> Except EvalError Value
  | .abs, .math x => Except.ok (.math (MathNumber.abs x))
  | .floor, .math x => Except.ok (.math (MathNumber.floor x))
  | .neg, .math x => Except.ok (.math (MathNumber.neg x))
  | .neg, .number x => Except.ok (.number (-x))
  | .neg, .bigint x => Except.ok (.bigint (-x))
  | .neg, .infinity positive => Except.ok (.infinity (!positive))
  | .not, .bool b => Except.ok (.bool (!b))
  | .bnot, .math x => Except.ok (.math (.ofInt (~~~(int32OfInt (MathNumber.truncToInt x)))))
  | .bnot, .bigint b => Except.ok (.bigint (~~~b))
  | .bnot, .number x => Except.ok (.number (Float.ofInt (~~~(narrowNumberToInt32 x))))
  | _, _ => Except.error EvalError.invalidUnaryOperation

private def exactMathPower? (base exponent : MathNumber) : Option (Except EvalError MathNumber) :=
  if !base.valid || !exponent.valid then some (.error .invalidBinaryOperation)
  else
    let integerExponent := exponent.truncToInt
    if exponent.isInteger && 0 ≤ integerExponent && integerExponent ≤ 2147483647 then
      some (if integerExponent > 999999999 then
        .error (.infrastructureFailure "bop.Pow.decimal-exponent-out-of-range")
      else
        Except.ok (MathNumber.powNat base integerExponent.natAbs))
    else none

def infinityBinaryOp (op : BOp) (left right : Value) : Option (Except EvalError Value) :=
  match op with
  | .add =>
    match left, right with
    | .infinity true, .math _ => some (Except.ok (.infinity true))
    | .math _, .infinity true => some (Except.ok (.infinity true))
    | .infinity true, .infinity true => some (Except.ok (.infinity true))
    | .infinity false, .math _ => some (Except.ok (.infinity false))
    | .math _, .infinity false => some (Except.ok (.infinity false))
    | .infinity false, .infinity false => some (Except.ok (.infinity false))
    | .infinity _, .infinity _ => some (Except.error EvalError.invalidBinaryOperation)
    | _, _ => none
  | .sub =>
    match left, right with
    | .infinity true, .math _ => some (Except.ok (.infinity true))
    | .infinity true, .infinity false => some (Except.ok (.infinity true))
    | .math _, .infinity true => some (Except.ok (.infinity false))
    | .infinity false, .math _ => some (Except.ok (.infinity false))
    | .infinity false, .infinity true => some (Except.ok (.infinity false))
    | .math _, .infinity false => some (Except.ok (.infinity true))
    | .infinity _, .infinity _ => some (Except.error EvalError.invalidBinaryOperation)
    | _, _ => none
  | .mul =>
    match left, right with
    | .infinity positive, .math x =>
      if MathNumber.isZero x then some (Except.error EvalError.invalidBinaryOperation)
      else if MathNumber.lt 0 x then some (Except.ok (.infinity positive))
      else some (Except.ok (.infinity (!positive)))
    | .math x, .infinity positive =>
      if MathNumber.isZero x then some (Except.error EvalError.invalidBinaryOperation)
      else if MathNumber.lt 0 x then some (Except.ok (.infinity positive))
      else some (Except.ok (.infinity (!positive)))
    | .infinity l, .infinity r => some (Except.ok (.infinity (l == r)))
    | _, _ => none
  | .lt =>
    match left, right with
    | .infinity true, .math _ => some (Except.ok (.bool false))
    | .math _, .infinity true => some (Except.ok (.bool true))
    | .infinity false, .math _ => some (Except.ok (.bool true))
    | .math _, .infinity false => some (Except.ok (.bool false))
    | .infinity l, .infinity r => some (Except.ok (.bool (!l && r)))
    | _, _ => none
  | _ => none

private def numberRemainder (left right : Float) : Float :=
  if left.isNaN || right.isNaN || left.isInf || right == 0.0 then 0.0 / 0.0
  else if left.abs < right.abs then left
  else
    -- Align the exact 53-bit significands before taking the integer remainder.
    let (leftFraction, leftExponent) := left.abs.frExp
    let (rightFraction, rightExponent) := right.abs.frExp
    let leftSignificand := (leftFraction.scaleB 53).toUInt64.toNat
    let rightSignificand := (rightFraction.scaleB 53).toUInt64.toNat
    let alignedLeft := leftSignificand <<< (leftExponent - rightExponent).toNat
    let magnitude := (Float.ofNat (alignedLeft % rightSignificand)).scaleB (rightExponent - 53)
    if left < 0.0 then -magnitude else magnitude

private def numberModulo (left right : Float) : Float :=
  let remainder := numberRemainder left right
  -- ESMeta uses a binary64 product here, which can underflow to signed zero.
  if remainder * right < 0.0 then remainder + right else remainder

def binaryOpCore : BOp -> Value -> Value -> Except EvalError Value
  | .add, .math l, .math r => Except.ok (.math (MathNumber.add l r))
  | .sub, .math l, .math r => Except.ok (.math (MathNumber.sub l r))
  | .mul, .math l, .math r => Except.ok (.math (MathNumber.mul l r))
  | .div, .math l, .math r =>
    if MathNumber.isZero r || !l.valid || !r.valid then Except.error EvalError.invalidBinaryOperation
    else .ok (.math (MathNumber.divWithDecimal128 l r))
  | .mod, .math l, .math r =>
    if MathNumber.isZero r then Except.error EvalError.invalidBinaryOperation
    else Except.ok (.math (MathNumber.modPositiveSign l r))
  | .pow, .math l, .math r =>
    match exactMathPower? l r with
    | some result => result.map Value.math
    | none => unsupportedAt "bop.Pow.general-exponent"
  | .lt, .math l, .math r => Except.ok (.bool (MathNumber.lt l r))
  | .lt, .codeUnit u, .math n => .error (.invalidCodeUnitLt u n.num n.den true)
  | .lt, .math n, .codeUnit u => .error (.invalidCodeUnitLt u n.num n.den false)
  | .add, .number l, .number r => Except.ok (.number (l + r))
  | .sub, .number l, .number r => Except.ok (.number (l - r))
  | .mul, .number l, .number r => Except.ok (.number (l * r))
  | .div, .number l, .number r => Except.ok (.number (l / r))
  | .pow, .number l, .number r => .error (.numberOracle (.pow (floatBinary64 l) (floatBinary64 r)))
  | .mod, .number l, .number r => Except.ok (.number (numberModulo l r))
  | .lt, .number l, .number r =>
    if floatNegativeZero l && floatPositiveZero r then Except.ok (.bool true)
    else Except.ok (.bool (l < r))
  | .div, .bigint l, .bigint r =>
    if r == 0 then Except.error EvalError.invalidBinaryOperation else Except.ok (.bigint (Int.tdiv l r))
  | .mod, .bigint l, .bigint r => do
    let z ← bigIntMod l r
    Except.ok (.bigint z)
  | .pow, .bigint l, .bigint r => do
    let z ← bigIntPow l r
    Except.ok (.bigint z)
  | .add, .bigint l, .bigint r => Except.ok (.bigint (l + r))
  | .sub, .bigint l, .bigint r => Except.ok (.bigint (l - r))
  | .mul, .bigint l, .bigint r => Except.ok (.bigint (l * r))
  | .lt, .bigint l, .bigint r => Except.ok (.bool (l < r))
  | .equal, .math l, .math r => Except.ok (.bool (MathNumber.eq l r))
  | .equal, .infinity l, .infinity r => Except.ok (.bool (l == r))
  | .equal, .number l, .number r => Except.ok (.bool (l == r))
  | .equal, .bigint l, .bigint r => Except.ok (.bool (l == r))
  | .equal, .infinity _, .math _ => Except.ok (.bool false)
  | .equal, .math _, .infinity _ => Except.ok (.bool false)
  | .and, .bool l, .bool r => Except.ok (.bool (l && r))
  | .or, .bool l, .bool r => Except.ok (.bool (l || r))
  | .xor, .bool l, .bool r => Except.ok (.bool (l != r))
  | .eq, .ast left, .ast right =>
    match left.nodeId, right.nodeId with
    | some l, some r => .ok (.bool (l == r))
    | _, _ => unsupportedAt "bop.Eq.ast-identity"
  | .eq, l, r =>
    if valueEqualitySupported l && valueEqualitySupported r then Except.ok (.bool (scalarValueEq l r))
    else unsupportedAt "bop.Eq.composite-value"
  | .band, .bigint l, .bigint r => Except.ok (.bigint (intBitwise Nat.land l r))
  | .band, .math l, .math r => Except.ok (.math (.ofInt (intBitwise Nat.land (MathNumber.truncToInt l) (MathNumber.truncToInt r))))
  | .band, _, _ => unsupportedAt "bop.BAnd"
  | .bor, .bigint l, .bigint r => Except.ok (.bigint (intBitwise Nat.lor l r))
  | .bor, .math l, .math r => Except.ok (.math (.ofInt (intBitwise Nat.lor (MathNumber.truncToInt l) (MathNumber.truncToInt r))))
  | .bor, _, _ => unsupportedAt "bop.BOr"
  | .bxor, .bigint l, .bigint r => Except.ok (.bigint (intBitwise Nat.xor l r))
  | .bxor, .math l, .math r => Except.ok (.math (.ofInt (intBitwise Nat.xor (MathNumber.truncToInt l) (MathNumber.truncToInt r))))
  | .bxor, _, _ => unsupportedAt "bop.BXOr"
  | .lshift, .bigint l, .bigint r => Except.ok (.bigint (intShift l r true))
  | .lshift, .math l, .math r => Except.ok (.math (.ofInt (intShift (MathNumber.truncToInt l) (MathNumber.truncToInt r) true)))
  | .lshift, _, _ => unsupportedAt "bop.LShift"
  | .rshift, .bigint l, .bigint r => Except.ok (.bigint (intShift l r false))
  | .rshift, .math l, .math r => Except.ok (.math (.ofInt (intShift (MathNumber.truncToInt l) (MathNumber.truncToInt r) false)))
  | .rshift, _, _ => unsupportedAt "bop.RShift"
  | _, _, _ => Except.error EvalError.invalidBinaryOperation

def binaryOp (op : BOp) (left right : Value) : Except EvalError Value :=
  match infinityBinaryOp op left right with
  | some result => result
  | none => binaryOpCore op left right


private def closureValueEq (envs : CaptureEnvironments) : Nat → Value → Value → Except EvalError Bool
  | 0, _, _ => .error (.infrastructureFailure "bop.Eq.cyclic-capture")
  | depth + 1, .clo leftName leftId, .clo rightName rightId => do
    if leftName != rightName then return false
    let some left := envs.find? leftId | throw (.infrastructureFailure "bop.Eq.missing-capture")
    let some right := envs.find? rightId | throw (.infrastructureFailure "bop.Eq.missing-capture")
    let leftKeys := (left.map Prod.fst).eraseDups
    let rightKeys := (right.map Prod.fst).eraseDups
    if leftKeys.length != rightKeys.length then return false
    leftKeys.allM fun key =>
      match lookupBy left key, lookupBy right key with
      | some a, some b => closureValueEq envs depth a b
      | _, _ => .ok false
  | _ + 1, .clo _ _, _ | _ + 1, _, .clo _ _ => .ok false
  | _ + 1, .cont _ _ _, .cont _ _ _ => unsupportedAt "bop.Eq.composite-value"
  | _ + 1, left, right => .ok (scalarValueEq left right)

def mapLiteralKeyEq (state : IrState) (left right : Value) : Except EvalError Bool :=
  compareKeys (state.captureEnvs.nextId + 1) left right
where
  compareKeys (depth : Nat) (left right : Value) : Except EvalError Bool :=
    match left, right with
    | .cont leftFn leftCapture leftStack, .cont rightFn rightCapture rightStack =>
      if leftFn != rightFn then .ok false
      else if leftCapture == rightCapture && leftStack == rightStack then .ok true
      else unsupportedAt "EMap.continuation-key-equality"
    | .ast lhs, .ast rhs =>
      -- Scala ASTs use identity hashes, including structurally equal nodes.
      match lhs.nodeId, rhs.nodeId with
      | some a, some b => .ok (a == b)
      | _, _ =>
        if astStructuralValueEq lhs rhs then unsupportedAt "EMap.ast-key-identity"
        else .ok false
    | .clo leftName leftId, .clo rightName rightId => do
      if leftName != rightName then return false
      let depth + 1 := depth
        | throw (.infrastructureFailure "EMap.cyclic-capture")
      let some left := state.captureEnvs.find? leftId
        | throw (.infrastructureFailure "EMap.missing-capture")
      let some right := state.captureEnvs.find? rightId
        | throw (.infrastructureFailure "EMap.missing-capture")
      let leftKeys := (left.map Prod.fst).eraseDups
      let rightKeys := (right.map Prod.fst).eraseDups
      if leftKeys.length != rightKeys.length then return false
      leftKeys.allM fun key =>
        match lookupBy left key, lookupBy right key with
        | some a, some b => compareKeys depth a b
        | _, _ => .ok false
    | _, _ => .ok (scalarValueEq left right)

def insertMapLiteralEntry (state : IrState) (key value : Value) :
    List (Value × Value) → Except EvalError (List (Value × Value))
  | [] => .ok [(key, value)]
  | (originalKey, originalValue) :: rest => do
    if ← mapLiteralKeyEq state originalKey key then
      .ok ((originalKey, value) :: rest)
    else
      let tail ← insertMapLiteralEntry state key value rest
      .ok ((originalKey, originalValue) :: tail)

private def binaryOpWithCaptures (st : IrState) (op : BOp) (left right : Value) : Except EvalError Value :=
  match op, left, right with
  | .eq, .clo _ _, _ | .eq, _, .clo _ _ =>
    (closureValueEq st.captureEnvs (st.captureEnvs.nextId + 1) left right).map Value.bool
  | _, _, _ => binaryOp op left right

private def concatStrings (left right : Value) : Except EvalError Value :=
  match left, right with
  | .str a, .str b => .ok (.str (a ++ b))
  | .str a, .strUtf16 b => .ok (Value.ofUtf16String (stringToUtf16 a ++ b))
  | .strUtf16 a, .str b => .ok (Value.ofUtf16String (a ++ stringToUtf16 b))
  | .strUtf16 a, .strUtf16 b => .ok (Value.ofUtf16String (a ++ b))
  | _, _ => .error .invalidVariadicOperation

def variadicOp : VOp -> List Value -> Except EvalError Value
  | .min, values =>
    match values with
    | [] => Except.error EvalError.invalidVariadicOperation
    | _ =>
      if values.any fun value => match value with | .infinity false => true | _ => false then
        Except.ok (.infinity false)
      else
        let finite := values.filter fun value => match value with | .infinity true => false | _ => true
        match finite with
        | [] => Except.ok (.infinity true)
        | first :: rest =>
          match first with
          | .math x =>
            let rec goMin : MathNumber -> List Value -> Except EvalError MathNumber
              | acc, [] => Except.ok acc
              | acc, .math y :: ys => goMin (if MathNumber.lt y acc then y else acc) ys
              | _, _ :: _ => Except.error EvalError.invalidVariadicOperation
            do
              let z ← goMin x rest
              Except.ok (.math z)
          | _ => Except.error EvalError.invalidVariadicOperation
  | .max, values =>
    match values with
    | [] => Except.error EvalError.invalidVariadicOperation
    | _ =>
      if values.any fun value => match value with | .infinity true => true | _ => false then
        Except.ok (.infinity true)
      else
        let finite := values.filter fun value => match value with | .infinity false => false | _ => true
        match finite with
        | [] => Except.ok (.infinity false)
        | first :: rest =>
          match first with
          | .math x =>
            let rec goMax : MathNumber -> List Value -> Except EvalError MathNumber
              | acc, [] => Except.ok acc
              | acc, .math y :: ys => goMax (if MathNumber.lt acc y then y else acc) ys
              | _, _ :: _ => Except.error EvalError.invalidVariadicOperation
            do
              let z ← goMax x rest
              Except.ok (.math z)
          | _ => Except.error EvalError.invalidVariadicOperation
  | .concat, [] => Except.error EvalError.invalidVariadicOperation
  | .concat, values =>
    let rec goConcat : List Value -> Except EvalError Value
      | [] => .ok (.str "")
      | .str text :: rest => (goConcat rest).bind (concatStrings (.str text))
      | .strUtf16 units :: rest => (goConcat rest).bind (concatStrings (.strUtf16 units))
      | .codeUnit cp :: rest =>
        if cp >= 65536 then .error .invalidVariadicOperation
        else (goConcat rest).bind (concatStrings (Value.ofUtf16String [UInt16.ofNat cp]))
      | _ => .error .invalidVariadicOperation
    goConcat values


def sizeOfValue (st : IrState) (value : Value) : Except EvalError MathNumber :=
  match value with
  | .str s => Except.ok (.ofInt (Int.ofNat (utf16Length s)))
  | .strUtf16 units => .ok (.ofInt (Int.ofNat units.length))
  | .addr _ | .namedAddr _ =>
    match st.lookupHeapValue value with
    | some (.list values) => Except.ok (.ofInt (Int.ofNat values.length))
    | some _ => Except.error (EvalError.typeMismatch "ESizeOf expects sized value")
    | none => Except.error (EvalError.infrastructureFailure s!"dangling address {value.heapAddress?.map HeapAddress.label |>.getD ""}")
  | .ast (.syntactic _ _ _ children _ _) => Except.ok (.ofInt (Int.ofNat children.length))
  | .ast (.lexical _ _ _) => Except.ok 0
  | _ => Except.error (EvalError.typeMismatch "ESizeOf expects sized value")

def copyValue (st : IrState) (value : Value) : EvalResult :=
  match value.heapAddress? with
  | some a =>
    match st.lookupAddress a with
    | some obj =>
      let (newAddr, st1) := st.alloc obj
      Except.ok (newAddr, st1)
    | none => Except.error (EvalError.infrastructureFailure s!"dangling address {a.label}")
  | none => Except.error (EvalError.typeMismatch "ECopy expects address")

def mathNumberOracleRequest (x : MathNumber) : NumberOracleRequest :=
  let canonical := MathNumber.normalize x
  .fromMath canonical.num canonical.den

private def numberOracleValue (program : Program) (request : NumberOracleRequest) : Except EvalError Float :=
  match List.lookup request program.numberOracleResults with
  | some bits => .ok (binary64Float bits)
  | none => .error (.numberOracle request)

private def numberOracleResult (program : Program) (st : IrState) (request : NumberOracleRequest) : EvalResult :=
  (numberOracleValue program request).map fun value => (.number value, st)

private def approximateMathPower (program : Program) (base exponent : MathNumber) : Except EvalError Value := do
  unless base.hasTerminatingDecimal && exponent.hasTerminatingDecimal do
    throw (.unsupportedConstructor "bop.Pow.non-terminating-decimal")
  let left ← numberOracleValue program (mathNumberOracleRequest base)
  let right ← numberOracleValue program (mathNumberOracleRequest exponent)
  let result ← numberOracleValue program (.pow (floatBinary64 left) (floatBinary64 right))
  if result.isInf then return .infinity (result > 0.0)
  match mathOfBinary64 result with
  | some value => .ok (.math value)
  | none => .error .invalidBinaryOperation

private def mathOpOperand (program : Program) (value : MathNumber) : Except EvalError UInt64 := do
  unless value.hasTerminatingDecimal do
    throw (.unsupportedConstructor "EMathOp.non-terminating-decimal")
  let rounded ← numberOracleValue program (mathNumberOracleRequest value)
  return floatBinary64 rounded

private def evalMathOp (program : Program) (op : MOp) (values : List Value) : Except EvalError Value := do
  let operands ← match op, values with
    | .atan2, [.math y, .math x] => .ok [y, x]
    | .atan2, _ => .error .invalidMathOperation
    | _, [.math x] => .ok [x]
    | _, _ => .error .invalidMathOperation
  match op with
  | .acosh | .asinh | .atanh => throw (.unsupportedConstructor s!"EYet:{op.name}")
  | _ =>
    let args ← operands.mapM (mathOpOperand program)
    let result ← numberOracleValue program (.mathOp op args)
    if result.isInf then return .infinity (result > 0.0)
    match mathOfBinary64 result with
    | some value => return .math value
    | none => throw .invalidMathOperation

-- JVM Double.toLong saturates. The maximum signed long rounds to 2^63
-- when widened again for ESMeta's equality check.
private def signedLongSortKey (value : Float) : Option Int := do
  let exact ← mathOfBinary64 value
  let integer := exact.truncToInt
  if exact.isInteger && -9223372036854775808 <= integer && integer <= 9223372036854775808 then
    some (min integer 9223372036854775807)
  else none

def canonicalIntKeyOfString (program : Program) (st : IrState) (text : String) : Except EvalError (Option (String × Int) × IrState) := do
  match parseStringNumericLiteral text with
  | .nan => Except.ok (none, st)
  | .infinity _ => Except.ok (none, st)
  | .exact value outerNegative =>
    let signed := if outerNegative then MathNumber.neg value else value
    let (converted, st1) ←
      if signed.num == 0 then
        let bits := if outerNegative then 0x8000000000000000 else 0x0
        Except.ok (Value.number (binary64Float bits), st)
      else numberOracleResult program st (mathNumberOracleRequest signed)
    match converted with
    | .number d =>
      match binary64ToRadixString d 10 with
      | some canonical =>
        if canonical == text then
          .ok ((signedLongSortKey d).map (text, ·), st1)
        else Except.ok (none, st1)
      | none => Except.ok (none, st1)
    | _ => Except.error (EvalError.typeMismatch "EKeys.intSorted numeric conversion")

def collectIntKeys (program : Program) (st : IrState) : List (Value × Value) -> Except EvalError (List (String × Int) × IrState)
  | [] => Except.ok ([], st)
  | (key, _) :: rest => do
    let (head, st1) ← match key with
      | .str text => canonicalIntKeyOfString program st text
      | _ => Except.ok (none, st)
    let (tail, st2) ← collectIntKeys program st1 rest
    match head with
    | some entry => Except.ok (entry :: tail, st2)
    | none => Except.ok (tail, st2)

def insertIntKey (entry : String × Int) : List (String × Int) -> List (String × Int)
  | [] => [entry]
  | head :: rest =>
    if entry.2 < head.2 then entry :: head :: rest else head :: insertIntKey entry rest

def sortIntKeys (entries : List (String × Int)) : List (String × Int) :=
  entries.foldl (fun sorted entry => insertIntKey entry sorted) []

def keysOfValue (program : Program) (st : IrState) (value : Value) (intSorted : Bool) : EvalResult :=
  match value.heapAddress? with
  | some a =>
    match st.lookupAddress a with
    | some (.record _ fields) =>
      let keyValues := fields.map (fun (key, _) => Value.str key)
      let (addr, st1) := st.alloc (.list keyValues)
      Except.ok (addr, st1)
    | some (.map pairs) =>
      if intSorted then do
        let (entries, st1) ← collectIntKeys program st pairs
        let keyValues := (sortIntKeys entries).map fun (key, _) => Value.str key
        let (addr, st2) := st1.alloc (.list keyValues)
        Except.ok (addr, st2)
      else
        let keyValues := pairs.map (fun (key, _) => key)
        let (addr, st1) := st.alloc (.list keyValues)
        Except.ok (addr, st1)
    | some (.list _) | some (.yet _ _) => Except.error (EvalError.typeMismatch "EKeys expects record or map")
    | none => Except.error (EvalError.infrastructureFailure s!"dangling address {a.label}")
  | none => Except.error (EvalError.typeMismatch "EKeys expects address")

private def containsList (st : IrState) (listValue : Value) : Except EvalError (List Value) :=
  match listValue.heapAddress? with
  | none => .error (.typeMismatch "EContains expects list address")
  | some addr =>
    match st.lookupAddress addr with
    | some (.list values) => .ok values
    | some _ => .error (.typeMismatch "EContains expects list")
    | none => .error (.infrastructureFailure s!"dangling address {addr.label}")

private def listContainsValue (st : IrState) (values : List Value) (elem : Value) : Except EvalError Bool :=
  match elem with
  | .clo _ _ =>
    values.anyM fun value => closureValueEq st.captureEnvs (st.captureEnvs.nextId + 1) value elem
  | .cont _ _ _ => unsupportedAt "EContains.composite-element"
  | _ => .ok (values.any fun value => scalarValueEq value elem)

def captureEntries (st : IrState) : List String -> Except EvalError (List (String × Value))
  | [] => Except.ok []
  | name :: rest => do
    let value ← match st.lookupLocal name with
      | some value => Except.ok value
      | none => Except.error (EvalError.unknownVariable name)
    let tail ← captureEntries st rest
    Except.ok ((name, value) :: tail)

def mergeLocalEntries (base overrides : List (String × Value)) : List (String × Value) :=
  overrides.foldl (fun entries (name, value) => insertBy entries name value) base

def bindParams : List Param -> List Value -> Except EvalError (List (String × Value))
  | [], [] => Except.ok []
  | [], _ => Except.error EvalError.arityMismatch
  | param :: restParams, [] =>
    if param.optional then bindParams restParams [] else Except.error EvalError.arityMismatch
  | param :: restParams, arg :: restArgs => do
    let tail ← bindParams restParams restArgs
    Except.ok ((param.name, arg) :: tail)

def assignVarValue (st : IrState) : Var -> Value -> IrState
  | .name name, value => st.assignLocal name value
  | .global name, value => st.assignGlobal name value
  | .temp index, value => st.assignLocal s!"%{index}" value

def hexDigitValue? (c : Char) : Option Nat :=
  let n := c.toNat
  if n >= 48 && n <= 57 then some (n - 48)
  else if n >= 97 && n <= 102 then some (n - 87)
  else if n >= 65 && n <= 70 then some (n - 55)
  else none

def parseDigitsValue : List Char -> Nat -> Int -> Option Int
  | [], _, acc => some acc
  | c :: rest, base, acc =>
    match hexDigitValue? c with
    | some d =>
      if d < base then parseDigitsValue rest base (acc * Int.ofNat base + Int.ofNat d) else none
    | none => none

def splitAtChar (stop : Char) : List Char -> List Char × List Char
  | [] => ([], [])
  | c :: rest =>
    if c == stop then ([], rest)
    else
      let (left, right) := splitAtChar stop rest
      (c :: left, right)

def splitExponent : List Char -> List Char × List Char
  | [] => ([], [])
  | c :: rest =>
    if c == 'e' || c == 'E' then ([], rest)
    else
      let (left, right) := splitExponent rest
      (c :: left, right)

def decimalCharsValue (chars : List Char) : Option Int :=
  match chars with
  | [] => none
  | _ => parseDigitsValue chars 10 0

def parseSignedDecimalChars : List Char -> Option Int
  | '-' :: rest => (- ·) <$> decimalCharsValue rest
  | '+' :: rest => decimalCharsValue rest
  | chars => decimalCharsValue chars

-- ESMeta ESValueParser.StringIntegerLiteral: StringNumeric whitespace,
-- signed decimal or unsigned prefixed integer, with empty input mapping to zero.
def parseStringBigInt (text : String) : Option Int :=
  let trimmed := trimStrNumericWS text
  if trimmed.isEmpty then some 0
  else (parseNonDecimalInteger trimmed).orElse fun _ => parseSignedDecimalChars trimmed.toList

def pow10Int (n : Nat) : Int := Int.ofNat (10 ^ n)

def parseDecimalMath (text : String) : Except EvalError MathNumber := do
  let chars := text.data.filter fun c => c != '_'
  let (mantissa, exponentChars) := splitExponent chars
  let exponent ←
    match exponentChars with
    | [] => Except.ok 0
    | _ =>
      match parseSignedDecimalChars exponentChars with
      | some value => Except.ok value
      | none => unsupportedAt "lexical-decimal-exponent"
  if exponent > 100000 || exponent < -100000 then
    unsupportedAt "lexical-decimal-large-exponent"
  else
    let (intPart, fracPart) := splitAtChar '.' mantissa
    let digits := intPart ++ fracPart
    match decimalCharsValue digits with
    | none => unsupportedAt "lexical-decimal-digits"
    | some digitValue =>
      let scale : Int := Int.ofNat fracPart.length - exponent
      if scale >= 0 then
        Except.ok (MathNumber.normalize { num := digitValue, den := pow10Int scale.natAbs })
      else
        Except.ok (MathNumber.normalize { num := digitValue * pow10Int (-scale).natAbs, den := 1 })

def removeSeparators (text : String) : List Char :=
  text.data.filter fun c => c != '_'

def removeBigIntSuffix (chars : List Char) : List Char :=
  if chars.getLast? == some 'n' then chars.dropLast else chars

def integerDigitBase (chars : List Char) : List Char × Nat :=
  let prefixChars := chars.take 2
  if prefixChars == ['0', 'b'] || prefixChars == ['0', 'B'] then (chars.drop 2, 2)
  else if prefixChars == ['0', 'o'] || prefixChars == ['0', 'O'] then (chars.drop 2, 8)
  else if prefixChars == ['0', 'x'] || prefixChars == ['0', 'X'] then (chars.drop 2, 16)
  else (chars, 10)

def parseIntegerLiteralText (text : String) : Except EvalError Int := do
  let chars := removeBigIntSuffix (removeSeparators text)
  let (digits, base) := integerDigitBase chars
  match digits with
  | [] => unsupportedAt "lexical-integer-empty"
  | _ =>
    match parseDigitsValue digits base 0 with
    | some value => Except.ok value
    | none => unsupportedAt "lexical-integer-digits"

def octalDigitChar (c : Char) : Bool :=
  let n := c.toNat
  n >= 48 && n < 56

def legacyOctalString (chars : List Char) : Bool :=
  match chars with
  | '0' :: _ => chars.all octalDigitChar
  | _ => false

def numericLiteralMath (text : String) : Except EvalError MathNumber := do
  let chars := removeBigIntSuffix (removeSeparators text)
  let prefixChars := chars.take 2
  if prefixChars == ['0', 'b'] || prefixChars == ['0', 'B'] || prefixChars == ['0', 'o'] || prefixChars == ['0', 'O'] ||
      prefixChars == ['0', 'x'] || prefixChars == ['0', 'X'] then do
    let value ← parseIntegerLiteralText text
    Except.ok (MathNumber.ofInt value)
  else if legacyOctalString chars then
    match parseDigitsValue chars 8 0 with
    | some value => Except.ok (MathNumber.ofInt value)
    | none => unsupportedAt "lexical-octal-digits"
  else parseDecimalMath text


def codePointChar (cp : Nat) : Except EvalError Char :=
  if cp > 0x10ffff || (cp >= 0xd800 && cp <= 0xdfff) then
    unsupportedAt "lexical.unicode-code-point"
  else Except.ok (Char.ofNat cp)

def hexDigitsNat (digits : List Char) : Option Nat :=
  match digits with
  | [] => none
  | _ =>
    let rec go : List Char -> Nat -> Option Nat
      | [], acc => some acc
      | c :: rest, acc =>
        match hexDigitValue? c with
        | some d => go rest (acc * 16 + d)
        | none => none
    go digits 0

private def parseUnicodeEscapeCode : List Char -> Except EvalError (Nat × List Char)
  | 'u' :: '{' :: rest => do
    let (digits, afterDigits) := splitAtChar '}' rest
    if afterDigits == rest then unsupportedAt "lexical.unicode-brace"
    else
      match hexDigitsNat digits with
      | none => unsupportedAt "lexical.unicode-digits"
      | some cp => .ok (cp, afterDigits)
  | 'u' :: rest => do
    let digits := rest.take 4
    if digits.length != 4 then unsupportedAt "lexical.unicode-digits"
    else
      match hexDigitsNat digits with
      | none => unsupportedAt "lexical.unicode-digits"
      | some cp => .ok (cp, rest.drop 4)
  | _ => unsupportedAt "lexical.unicode-escape"

def parseUnicodeEscape (text : List Char) : Except EvalError (Char × List Char) := do
  let (code, tail) ← parseUnicodeEscapeCode text
  let character ← codePointChar code
  .ok (character, tail)

partial def scanIdentifierChars : List Char -> Except EvalError (List Char)
  | [] => Except.ok []
  | '\\' :: rest => do
    let (decoded, tail) ← parseUnicodeEscape rest
    let suffix ← scanIdentifierChars tail
    Except.ok (decoded :: suffix)
  | c :: rest => do
    let suffix ← scanIdentifierChars rest
    Except.ok (c :: suffix)

def identifierStringValue (text : String) : Except EvalError String := do
  let chars ← scanIdentifierChars text.data
  Except.ok (String.mk chars)

def consumeOctalDigits : Nat -> Nat -> List Char -> Nat × List Char
  | 0, value, chars => (value, chars)
  | fuel + 1, value, c :: rest =>
    if octalDigitChar c then
      consumeOctalDigits fuel (value * 8 + (c.toNat - 48)) rest
    else (value, c :: rest)
  | _, value, [] => (value, [])

def parseOctalEscape (first : Char) (rest : List Char) : Except EvalError (List Char × List Char) := do
  if first == '8' || first == '9' then Except.ok ([first], rest)
  else
    let firstValue := first.toNat - 48
    let maxExtra := if first == '0' || first == '1' || first == '2' || first == '3' then 2 else 1
    let (value, tail) := consumeOctalDigits maxExtra firstValue rest
    let decoded ← codePointChar value
    Except.ok ([decoded], tail)

def parseHexEscape (count : Nat) (rest : List Char) : Except EvalError (Char × List Char) := do
  let digits := rest.take count
  if digits.length != count then unsupportedAt "lexical.hex-digits"
  else
    match hexDigitsNat digits with
    | none => unsupportedAt "lexical.hex-digits"
    | some cp => do
      let decoded ← codePointChar cp
      Except.ok (decoded, rest.drop count)

def parseStringEscape : List Char -> Except EvalError (List Char × List Char)
  | [] => Except.error EvalError.invalidField
  | c :: rest => do
    if c == 'u' then do
      let (decoded, tail) ← parseUnicodeEscape (c :: rest)
      Except.ok ([decoded], tail)
    else if c == 'x' then do
      let (decoded, tail) ← parseHexEscape 2 rest
      Except.ok ([decoded], tail)
    else if c.toNat == 10 || c.toNat == 0x2028 || c.toNat == 0x2029 then
      Except.ok ([], rest)
    else if c.toNat == 13 then
      match rest with
      | next :: tail => if next.toNat == 10 then Except.ok ([], tail) else Except.ok ([], rest)
      | [] => Except.ok ([], [])
    else if c == '0' || c == '1' || c == '2' || c == '3' || c == '4' || c == '5' || c == '6' || c == '7' ||
        c == '8' || c == '9' then
      parseOctalEscape c rest
    else
      let decoded :=
        if c == 'b' then Char.ofNat 8
        else if c == 't' then Char.ofNat 9
        else if c == 'n' then Char.ofNat 10
        else if c == 'v' then Char.ofNat 11
        else if c == 'f' then Char.ofNat 12
        else if c == 'r' then Char.ofNat 13
        else c
      Except.ok ([decoded], rest)

partial def scanStringChars : List Char -> Except EvalError (List UInt16)
  | [] => Except.ok []
  | '\\' :: 'u' :: rest => do
    let (rawCode, tail) ← parseUnicodeEscapeCode ('u' :: rest)
    let code := int32Wrap (Int.ofNat rawCode)
    if code < 0 || code > 0x10ffff then .error .invalidField
    else .ok (utf16UnitsOfCodePoint code.toNat ++ (← scanStringChars tail))
  | '\\' :: rest => do
    let (decoded, tail) ← parseStringEscape rest
    let suffix ← scanStringChars tail
    .ok (decoded.flatMap (fun c => utf16UnitsOfCodePoint c.toNat) ++ suffix)
  | c :: rest =>
    return utf16UnitsOfCodePoint c.toNat ++ (← scanStringChars rest)

def stringLiteralValue (text : String) : Except EvalError Value := do
  let chars := text.data
  match chars with
  | quote :: rest =>
    match chars.getLast? with
    | some last =>
      if quote == last && (quote.toNat == 34 || quote.toNat == 39) then do
        let decoded ← scanStringChars rest.dropLast
        .ok (Value.ofUtf16String decoded)
      else unsupportedAt "lexical.string-quotes"
    | none => unsupportedAt "lexical.string-quotes"
  | [] => unsupportedAt "lexical.string-quotes"

def parseLexicalMathValue (name : String) (text : String) : Except EvalError MathNumber := do
  if name == "NumericLiteral" then numericLiteralMath text
  else if ["DecimalLiteral", "DecimalIntegerLiteral", "DecimalDigits", "DecimalDigit", "NonZeroDigit",
      "NonOctalDecimalIntegerLiteral", "LegacyOctalLikeDecimalIntegerLiteral",
      "NonOctalDecimalEscapeSequence"].any (· == name) then
    parseDecimalMath text
  else if name == "DecimalBigIntegerLiteral" then parseDecimalMath text
  else if name == "ExponentPart" then parseDecimalMath (String.mk (text.data.drop 1))
  else if name == "SignedInteger" then
    match parseSignedDecimalChars (removeSeparators text) with
    | some value => Except.ok (MathNumber.ofInt value)
    | none => unsupportedAt "lexical-signed-integer"
  else if name == "BinaryIntegerLiteral" || name == "BinaryDigits" then
    let chars := removeSeparators text
    let digits := if chars.take 2 == ['0', 'b'] || chars.take 2 == ['0', 'B'] then chars.drop 2 else chars
    match parseDigitsValue digits 2 0 with
    | some value => Except.ok (MathNumber.ofInt value)
    | none => unsupportedAt "lexical-binary-digits"
  else if name == "OctalIntegerLiteral" || name == "OctalDigits" || name == "LegacyOctalIntegerLiteral" ||
      name == "LegacyOctalEscapeSequence" then
    let chars := removeSeparators text
    let digits := if chars.take 2 == ['0', 'o'] || chars.take 2 == ['0', 'O'] then chars.drop 2 else chars
    match parseDigitsValue digits 8 0 with
    | some value => Except.ok (MathNumber.ofInt value)
    | none => unsupportedAt "lexical-octal-digits"
  else if name == "HexIntegerLiteral" || name == "HexDigits" || name == "HexDigit" || name == "Hex4Digits" then
    let chars := removeSeparators text
    let digits := if chars.take 2 == ['0', 'x'] || chars.take 2 == ['0', 'X'] then chars.drop 2 else chars
    match parseDigitsValue digits 16 0 with
    | some value => Except.ok (MathNumber.ofInt value)
    | none => unsupportedAt "lexical-hex-digits"
  else if name == "HexEscapeSequence" then
    let chars := removeSeparators text
    match parseDigitsValue (chars.drop 1) 16 0 with
    | some value => Except.ok (MathNumber.ofInt value)
    | none => unsupportedAt "lexical-hex-escape"
  else if name == "NonZeroOctalDigit" || name == "ZeroToThree" || name == "FourToSeven" then
    parseDecimalMath text
  else Except.error EvalError.invalidField

private def templateDelimiters (name : String) : Option (Char × List Char) :=
  match name with
  | "NoSubstitutionTemplate" => some ('`', ['`'])
  | "TemplateHead" => some ('`', ['$', '{'])
  | "TemplateMiddle" => some ('}', ['$', '{'])
  | "TemplateTail" => some ('}', ['`'])
  | _ => none

private def cookedTemplateEscape (chars : List Char) :
    Except EvalError (Option (List Nat × List Char)) :=
  match chars with
  | [] => .error .invalidField
  | 'u' :: _ =>
    match parseUnicodeEscapeCode chars with
    | .error _ => .ok none
    | .ok (rawCode, tail) =>
      let code := int32Wrap (Int.ofNat rawCode)
      if code < 0 then .error .invalidField
      else if code > 0x10ffff then .ok none
      else .ok (some ([code.toNat], tail))
  | first :: rest =>
    if Char.isDigit first && (first != '0' || (rest.head?.any Char.isDigit)) then .ok none
    else match parseStringEscape chars with
      | .ok (decoded, tail) => .ok (some (decoded.map Char.toNat, tail))
      | .error _ => .ok none

private def afterTemplateCarriageReturn : List Char → List Char
  | '\n' :: tail => tail
  | chars => chars

private partial def scanTemplateCharacters (raw : Bool) (closing : List Char)
    (chars : List Char) (acc : List Nat) : Except EvalError (Option (List Nat)) := do
  if chars == closing then .ok (some acc.reverse)
  else match chars with
    | [] | '`' :: _ | '$' :: '{' :: _ => .error .invalidField
    | '\\' :: rest =>
      if raw then
        match rest with
        | [] => .error .invalidField
        | '\r' :: tail =>
          scanTemplateCharacters raw closing (afterTemplateCarriageReturn tail) (10 :: 92 :: acc)
        | c :: tail => scanTemplateCharacters raw closing tail (c.toNat :: 92 :: acc)
      else
        match ← cookedTemplateEscape rest with
        | none => .ok none
        | some (units, tail) => scanTemplateCharacters raw closing tail (units.reverse ++ acc)
    | '\r' :: rest =>
      scanTemplateCharacters raw closing (afterTemplateCarriageReturn rest) (10 :: acc)
    | c :: rest => scanTemplateCharacters raw closing rest (c.toNat :: acc)

private def templateLexicalValue (raw : Bool) (name text : String) : Except EvalError Value := do
  match templateDelimiters name, text.data with
  | some (opening, closing), first :: rest =>
    if opening != first then .error .invalidField
    else match ← scanTemplateCharacters raw closing rest [] with
      | none => .ok .undef
      | some codes => .ok (Value.ofUtf16String (codes.flatMap utf16UnitsOfCodePoint))
  | _, _ => .error .invalidField

def evalLexicalSdo (program : Program) (st : IrState) (name method text : String) : EvalResult := do
  if name == "RegularExpressionLiteral" then
    .error (.unsupportedConstructor "Feature:RegExp")
  else if method == "StringValue" &&
      (name == "IdentifierName" || name == "IdentifierName \\ (ReservedWord)" || name == "PrivateIdentifier") then do
    let value ← identifierStringValue text
    Except.ok (.str value, st)
  else if method == "NumericValue" && name == "NumericLiteral" then
    if text.data.getLast? == some 'n' then do
      let value ← parseIntegerLiteralText text
      Except.ok (.bigint value, st)
    else do
      let value ← numericLiteralMath text
      if MathNumber.isInteger value then
        Except.ok (.number (Float.ofInt (MathNumber.truncToInt value)), st)
      else numberOracleResult program st (mathNumberOracleRequest value)
  else if method == "MV" then do
    let value ← parseLexicalMathValue name text
    Except.ok (.math value, st)
  else if method == "SV" && name == "StringLiteral" then do
    let value ← stringLiteralValue text
    .ok (value, st)
  else if method == "TV" || method == "TRV" then
    let value ← templateLexicalValue (method == "TRV") name text
    .ok (value, st)
  else Except.error EvalError.invalidField


-- Most callers need only the error. A construct that catches a reference
-- exception requests the last state reached by its operand.
class ExprFailure (error : Type) where
  atState : IrState → EvalError → error
  lift : IrState → Except EvalError α → Except error α

@[default_instance, reducible] instance plainExprFailure : ExprFailure EvalError where
  atState _ error := error
  lift _ result := result

instance : ExprFailure (EvalError × IrState) where
  atState state error := (error, state)
  lift state result := result.mapError (·, state)

private abbrev exprFault [ExprFailure error] (state : IrState) (fault : EvalError) :
    Except error α :=
  .error (ExprFailure.atState state fault)

private abbrev trackExpr [ExprFailure error] (state : IrState) (result : Except EvalError α) :
    Except error α :=
  ExprFailure.lift state result

@[simp] theorem exprFailureAt (state : IrState) (fault : EvalError) :
    ExprFailure.atState (error := EvalError) state fault = fault := rfl

@[simp] theorem exprFailureLift (state : IrState) (result : Except EvalError α) :
    ExprFailure.lift (error := EvalError) state result = result := rfl

/-- ESMeta only ignores its own NotSupported exceptions in assertions. -/
def isPinnedNotSupported : EvalError → Bool
  | .unsupportedConstructor reason =>
    ("EYet:".toList.isPrefixOf reason.toList) || ("YetObj:".toList.isPrefixOf reason.toList) ||
      reason == "Feature:RegExp"
  | _ => false

def isParseBoundary : EvalError → Bool
  | .fuelExhausted | .hostBoundary _ | .numberOracle _ | .infrastructureFailure _ => true
  | fault@(.unsupportedConstructor _) => !isPinnedNotSupported fault
  | _ => false

def evalParseOperands (program : Program) (st : IrState) (codeValue ruleValue : Value) :
    EvalResult := do
  match codeValue, ruleValue with
  | .str source, .grammarSymbol (.mk production params) =>
    parseOracleValue program st { source, production, params, clearLoc := true }
  | .ast ast, .grammarSymbol (.mk production params) => do
    let parserParams := if params.isEmpty then astArgs ast else params
    if let some codeNode := ast.nodeId then
      let request : ParseOracleRequest := {
        source := "", production, params := parserParams, clearLoc := false, codeNode := some codeNode }
      if st.parseReplay.isSome || (List.lookup request program.parseOracleResults).isSome then
        return ← parseOracleValue program st request
    let source ← astGrammarText 256 program ast
    parseOracleValue program st { source, production, params := parserParams, clearLoc := false }
  | .strUtf16 units, .grammarSymbol (.mk production params) =>
    parseOracleValue program st { source := "", production, params, clearLoc := true, sourceUnits := some units }
  | _, _ => emptyParseErrorList st


private def renderMathDecimal (number : MathNumber) : Option String := do
  let scale ← number.scale?
  let power := Int.ofNat (10 ^ scale.natAbs)
  let coefficient :=
    if scale >= 0 then Int.tdiv (number.num * power) number.den
    else Int.tdiv number.num (number.den * power)
  let digits := toString coefficient.natAbs
  let k := Int.ofNat digits.length - scale
  let exponent := k - 1
  let magnitude ←
    if scale == 0 then some digits
    else if scale > 0 && exponent >= -6 then positionalRadixString digits k
    else
      let rest := digits.drop 1
      let fraction := if rest.isEmpty then "" else "." ++ rest
      some (digits.take 1 ++ fraction ++ "E" ++
        (if exponent >= 0 then "+" else "") ++ toString exponent)
  pure ((if coefficient < 0 then "-" else "") ++ magnitude)

private def renderGrammarName (name : String) (args : List Bool) : String :=
  "|" ++ name ++ "|" ++ if args.isEmpty then "" else
    "[" ++ String.mk (args.map fun arg => if arg then 'T' else 'F') ++ "]"

private def rotateCaptureHash (word amount : UInt32) : UInt32 :=
  (word <<< amount) ||| (word >>> (32 - amount))

/-- Scala's Name case-class hash followed by the immutable HashMap hash mixer. -/
private def captureHash (name : String) : UInt32 :=
  let stringHash := (stringToUtf16 name).foldl (fun h unit => h * 31 + UInt32.ofNat unit.toNat) 0
  let mixed := rotateCaptureHash (stringHash * 0xcc9e2d51) 15 * 0x1b873593
  let h := rotateCaptureHash (0xf3561b11 ^^^ mixed) 13 * 5 + 0xe6546b64
  let h := h ^^^ 1
  let h := (h ^^^ (h >>> 16)) * 0x85ebca6b
  let h := (h ^^^ (h >>> 13)) * 0xc2b2ae35
  let h := h ^^^ (h >>> 16)
  let h := h + ~~~(h <<< 9)
  let h := h ^^^ (h >>> 14)
  let h := h + (h <<< 4)
  h ^^^ (h >>> 10)

private def lexNatLE : List Nat → List Nat → Bool
  | [], _ => true
  | _ :: _, [] => false
  | x :: xs, y :: ys => if x == y then lexNatLE xs ys else x < y

private def captureTriePath : Nat → UInt32 → List UInt32 → List Nat
  | 0, _, _ => []
  | fuel + 1, hash, candidates =>
    let bucket := hash &&& 31
    let inBucket := candidates.filter (fun candidate => candidate &&& 31 == bucket)
    if inBucket.length <= 1 then [bucket.toNat]
    else (32 + bucket.toNat) :: captureTriePath fuel (hash >>> 5) (inBucket.map (fun (candidate : UInt32) => candidate >>> (5 : UInt32)))

/-- Small immutable Scala maps retain insertion order. At each hash-trie node,
direct entries precede entries in child nodes. -/
private def orderedCaptures (entries : List (String × Value)) : List (String × Value) :=
  if entries.length <= 4 then entries
  else
    let hashed := entries.map (fun entry => (captureHash entry.1, entry))
    let hashes := hashed.map Prod.fst
    let ranked := hashed.map (fun (hash, entry) => (captureTriePath 7 hash hashes, entry))
    (ranked.mergeSort (fun lhs rhs => lexNatLE lhs.1 rhs.1)).map Prod.snd

partial def renderIrValue (state : IrState) : Value → Except EvalError IrText
  | .str text => pure (IrText.ofString text).quote
  | .strUtf16 units => pure (IrText.mk units).quote
  | .math number =>
    match renderMathDecimal number with
    | some text => pure (IrText.ofString text)
    | none => .error (.unsupportedConstructor "IPrint.math-decimal")
  | .number number => do
    if number.isNaN then return IrText.ofString "NaN"
    if !number.isFinite then
      return IrText.ofString (if number < 0 then "-NUM_INF" else "+NUM_INF")
    let some text := jvmDoubleString number
      | .error (.unsupportedConstructor "IPrint.number-decimal")
    return IrText.ofString (text ++ "f")
  | .infinity positive => pure (IrText.ofString (if positive then "+INF" else "-INF"))
  | .bigint number => pure (IrText.ofString (toString number ++ "n"))
  | .bool value => pure (IrText.ofString (toString value))
  | .undef => pure (IrText.ofString "undefined")
  | .null => pure (IrText.ofString "null")
  | .enum name => pure (IrText.ofString ("~" ++ name ++ "~"))
  | .codeUnit unit => pure (IrText.ofString (toString unit ++ "cu"))
  | .addr address => pure (IrText.ofString ("#" ++ toString address))
  | .namedAddr name => pure (IrText.ofString ("#" ++ name))
  | .grammarSymbol (.mk name args) => pure (IrText.ofString (renderGrammarName name args))
  | .ast (.lexical name text _) => pure (IrText.ofString ("|" ++ name ++ "|(" ++ text ++ ")"))
  | .ast (.syntactic name args rhs _ _ _) =>
    pure (IrText.ofString (renderGrammarName name args ++ "<" ++ toString rhs ++ ">"))
  | .clo name captureId => do
    let some captures := state.lookupCaptureEnv captureId
      | .error (.infrastructureFailure "renderIrValue.missing-closure-capture")
    renderCaptures "clo" name captures
  | .cont name _ captureId => do
    let some capture := state.lookupContCapture captureId
      | .error (.infrastructureFailure "renderIrValue.missing-continuation-capture")
    renderCaptures "cont" name capture.locals
where
  renderCaptures (kind name : String) (captures : List (String × Value)) :
      Except EvalError IrText := do
    let heading := IrText.ofString (kind ++ "<" ++ name)
    if captures.isEmpty then return heading ++ ">"
    let fields ← (orderedCaptures captures).mapM fun (key, value) => do
      pure (IrText.ofString (key ++ " -> ") ++ (← renderIrValue state value))
    return heading ++ ", [" ++ IrText.join ", " fields ++ "]>"

private def renderIrFields (state : IrState) (separator : String)
    (fields : List (IrText × Value)) : Except EvalError IrText := do
  if fields.isEmpty then return IrText.ofString "{}"
  let ordered := fields.mergeSort fun left right =>
    lexNatLE (left.1.units.map UInt16.toNat) (right.1.units.map UInt16.toNat)
  let lines ← ordered.mapM fun (key, value) => do
    pure (key ++ separator ++ (← renderIrValue state value))
  return IrText.ofString "{\n  " ++ IrText.join "\n  " lines ++ "\n}"

private def renderIrObject (state : IrState) : Obj → Except EvalError IrText
  | .list values => do
    return IrText.ofString "List[" ++ IrText.join ", " (← values.mapM (renderIrValue state)) ++ "]"
  | .yet name message => pure (IrText.ofString ("Yet[" ++ name ++ "](\"" ++ message ++ "\")"))
  | .record name fields => do
    let heading := if name.isEmpty then "Record " else "Record[" ++ name ++ "] "
    let entries := fields.map fun (key, value) => ((IrText.ofString key).quote, value)
    return IrText.ofString heading ++ (← renderIrFields state " : " entries)
  | .map pairs => do
    let fields ← pairs.foldlM (fun entries (key, value) => do
      let text ← renderIrValue state key
      pure (insertBy entries text value)) []
    return IrText.ofString "Map " ++ (← renderIrFields state " -> " fields)

def renderPrint (state : IrState) (value : Value) : Except EvalError IrText := do
  match value with
  | .str text => pure (IrText.ofString text)
  | .strUtf16 units => pure (IrText.mk units)
  | _ =>
    let text ← renderIrValue state value
    let some address := value.heapAddress? | return text
    let some object := state.lookupAddress address | .error .invalidReferenceBase
    return text ++ " -> " ++ (← renderIrObject state object)

mutual
  def evalExpr {error : Type} [ExprFailure error] :
      Program -> Nat -> IrState -> Expr -> Except error (Value × IrState)
    | _, 0, st, _ => exprFault st .fuelExhausted
    | program, fuel + 1, st, expr =>
      match expr with
      | .math x => Except.ok (.math x, st)
      | .infinity positive => Except.ok (.infinity positive, st)
      | .number x => Except.ok (.number x, st)
      | .bigint x => Except.ok (.bigint x, st)
      | .str x => Except.ok (.str x, st)
      | .bool x => Except.ok (.bool x, st)
      | .undef => Except.ok (.undef, st)
      | .null => Except.ok (.null, st)
      | .enum x => Except.ok (.enum x, st)
      | .codeUnit x => Except.ok (.codeUnit x, st)
      | .yet message => exprFault st (.unsupportedConstructor s!"EYet:{message}")
      | .random =>
        match st.randomReplay with
        | [] => exprFault st (.hostBoundary "ERandom")
        | bits :: remaining =>
          if bits < 0x3ff0000000000000 then
            .ok (.number (binary64Float bits), { st with randomReplay := remaining })
          else exprFault st (.infrastructureFailure "ERandom observation is outside [0, 1)")
      | .ref r => evalRef program fuel st r
      | .unary op sub => do
        let (value, st1) ← evalExpr program fuel st sub
        let result ← trackExpr st1 (unaryOp op value)
        Except.ok (result, st1)
      | .binary .and left right => do
        let (lv, st1) ← evalExpr program fuel st left
        match lv with
        | .bool false => Except.ok (.bool false, st1)
        | _ => do
          let (rv, st2) ← evalExpr program fuel st1 right
          let result ← trackExpr st2 (binaryOp .and lv rv)
          Except.ok (result, st2)
      | .binary .or left right => do
        let (lv, st1) ← evalExpr program fuel st left
        match lv with
        | .bool true => Except.ok (.bool true, st1)
        | _ => do
          let (rv, st2) ← evalExpr program fuel st1 right
          let result ← trackExpr st2 (binaryOp .or lv rv)
          Except.ok (result, st2)
      | .binary op left right => do
        let (lv, st1) ← evalExpr program fuel st left
        let (rv, st2) ← evalExpr program fuel st1 right
        match op, lv, rv with
        | .pow, .math base, .math exponent =>
          let result := match exactMathPower? base exponent with
            | some exact => exact.map Value.math
            | none => approximateMathPower program base exponent
          trackExpr st2 (result.map (·, st2))
        | _, _, _ =>
          match binaryOpWithCaptures st2 op lv rv with
          | .error (.numberOracle request) => trackExpr st2 (numberOracleResult program st2 request)
          | result => trackExpr st2 (result.map (·, st2))
      | .variadic op exprs => do
        let (values, st1) ← evalExprList program fuel st exprs
        let result ← trackExpr st1 (variadicOp op values)
        Except.ok (result, st1)
      | .convert op sub => evalConversion program fuel st op sub
      | .exists r => do
        let (present, next) ← refExists program fuel st r
        Except.ok (.bool present, next)
      | .typeCheck sub ty => do
        let (value, st1) ← evalExpr program fuel st sub
        match ty with
        | .surface surface => do
          let result ← trackExpr st1 (simpleTypeCheck value surface)
          Except.ok (.bool result, st1)
        | .esmeta payload _ => do
          let result ← trackExpr st1 (esmetaTypeCheck st1 payload value)
          Except.ok (.bool result, st1)
      | .sizeOf sub => do
        let (value, st1) ← evalExpr program fuel st sub
        let size ← trackExpr st1 (sizeOfValue st1 value)
        Except.ok (.math size, st1)
      | .list exprs => do
        let (values, st1) ← evalExprList program fuel st exprs
        let (addr, st2) := st1.alloc (.list values)
        Except.ok (addr, st2)
      | .record typeName fields => do
        let (values, st1) ← evalNamedExprList program fuel st fields
        let ordered ← trackExpr st1 (values.foldlM (fun acc (k, v) => insertRecordScala acc k v) [])
        let (addr, st2) := st1.alloc (.record typeName ordered)
        Except.ok (addr, st2)
      | .map _ _ pairs => do
        let (values, st1) ← evalPairExprList program fuel st pairs
        let entries ← trackExpr st1 (values.foldlM (fun acc (key, value) => insertMapLiteralEntry st1 key value acc) [])
        Except.ok (st1.alloc (.map entries))
      | .copy sub => do
        let (value, st1) ← evalExpr program fuel st sub
        trackExpr st1 (copyValue st1 value)
      | .keys sub intSorted => do
        let (value, st1) ← evalExpr program fuel st sub
        trackExpr st1 (keysOfValue program st1 value intSorted)
      | .contains listExpr elemExpr => do
        let (listValue, st1) ← evalExpr program fuel st listExpr
        let values ← trackExpr st1 (containsList st1 listValue)
        let (elem, st2) ← evalExpr program fuel st1 elemExpr
        let contained ← trackExpr st2 (listContainsValue st2 values elem)
        Except.ok (.bool contained, st2)
      | .substring operand fromExpr toExpr => do
        let (value, st1) ← evalExpr program fuel st operand
        unless value.isString do exprFault st1 (.typeMismatch "ESubstring expects String")
        let (fromValue, st2) ← evalExpr program fuel st1 fromExpr
        let start ← trackExpr st2 (substringIndex fromValue)
        let (ending, st3) ← match toExpr with
          | none => .ok (none, st2)
          | some expr => do
            let (value, st3) ← evalExpr program fuel st2 expr
            .ok (some value, st3)
        let result ← trackExpr st3 (substringValue value start ending)
        .ok (result, st3)
      | .trim sub starting => do
        let (value, st1) ← evalExpr program fuel st sub
        match value with
        | .str text =>
          let chars := if starting then dropStrWS text.toList else (dropStrWS text.toList.reverse).reverse
          Except.ok (.str (String.mk chars), st1)
        | .strUtf16 units =>
          let white := fun (unit : UInt16) => strNumericWhiteSpaceCode unit.toNat
          let kept := if starting then units.dropWhile white else (units.reverse.dropWhile white).reverse
          .ok (Value.ofUtf16String kept, st1)
        | _ => exprFault st1 (.typeMismatch "ETrim expects String")
      | .sourceText sub => do
        let (value, st1) ← evalExpr program fuel st sub
        match value with
        | .ast astValue => do
          let text ← trackExpr st1 (astGrammarText 256 program astValue)
          let isTrimChar (c : Char) := c.toNat <= 32
          let trimmed := (text.toSubstring.dropWhile isTrimChar).dropRightWhile isTrimChar
          .ok (.str trimmed.toString, st1)
        | _ => exprFault st1 (.typeMismatch "ESourceText expects AST")
      | .parse codeExpr ruleExpr =>
        let parseResult : Except (EvalError × IrState) (Value × IrState) := do
          let (codeValue, st1) ← evalExpr (error := EvalError × IrState) program fuel st codeExpr
          let (ruleValue, st2) ← evalExpr (error := EvalError × IrState) program fuel st1 ruleExpr
          (evalParseOperands program st2 codeValue ruleValue).mapError (·, st2)
        match parseResult with
        | .ok result => .ok result
        | .error (fault, lastState) =>
          if isParseBoundary fault then exprFault lastState fault
          else trackExpr lastState (emptyParseErrorList lastState)
      | .grammarSymbol name args => Except.ok (.grammarSymbol (.mk name args), st)
      | .typeOf sub => do
        let (value, st1) ← evalExpr program fuel st sub
        match value with
        | .number _ => Except.ok (.str "Number", st1)
        | .bigint _ => Except.ok (.str "BigInt", st1)
        | .str _ | .strUtf16 _ => Except.ok (.str "String", st1)
        | .bool _ => Except.ok (.str "Boolean", st1)
        | .undef => Except.ok (.str "Undefined", st1)
        | .null => Except.ok (.str "Null", st1)
        | .addr _ | .namedAddr _ =>
          match st1.lookupHeapValue value with
          | some (.record name _) =>
            -- Both queried types are roots in the pinned model, with no field refinements.
            let kind :=
              if name == "Object" || typeModelIsStrictSubTy name "Object" then "Object"
              else if name == "Symbol" || typeModelIsStrictSubTy name "Symbol" then "Symbol"
              else "SpecType"
            Except.ok (.str kind, st1)
          | some (.yet _ message) => exprFault st1 (.unsupportedConstructor s!"YetObj:{message}")
          | some _ => Except.ok (.str "SpecType", st1)
          | none => exprFault st1 (.infrastructureFailure "ETypeOf.dangling-heap-address")
        | _ => Except.ok (.str "SpecType", st1)
      | .instanceOf baseExpr targetExpr => do
        let (baseValue, st1) ← evalExpr program fuel st baseExpr
        let (targetValue, st2) ← evalExpr program fuel st1 targetExpr
        match baseValue, targetValue with
        | .ast (.syntactic _ _ _ _ _ _), .grammarSymbol (.mk "" _) => Except.ok (.bool true, st2)
        | .ast (.syntactic name _ _ _ _ _), .grammarSymbol (.mk target _) => Except.ok (.bool (name == target), st2)
        | .ast (.lexical name _ _), .grammarSymbol (.mk target _) => Except.ok (.bool (name == target), st2)
        | _, _ => Except.ok (.bool false, st2)
      | .clo fname captured => do
        unless (program.lookupFunc fname).isSome do exprFault st (.missingFunction fname)
        let entries ← trackExpr st (captureEntries st captured)
        let (captureId, st1) := st.allocCaptureEnv (mergeLocalEntries [] entries)
        Except.ok (.clo fname captureId, st1)
      | .cont fname => do
        unless (program.lookupFunc fname).isSome do exprFault st (.missingFunction fname)
        if !st.captureContinuations then exprFault st (.unsupportedConstructor "ECont.big-step-context-unavailable")
        else
          let entries := st.locals.filter fun (name, _) => !(name.startsWith "%")
          let capture : ContCapture := { locals := entries, callStack := st.machineCallStack }
          let (captureId, st1) := st.allocContCapture capture
          Except.ok (.cont fname (entries.map Prod.fst) captureId, st1)
      | .debug sub => evalExpr program fuel st sub
      | .syntactic name args rhsIdx childrenExprs => do
        let (children, st1) ← evalAstChildList program fuel st childrenExprs
        let (id, st2) := st1.allocAstNode
        Except.ok (.ast (.syntactic name args rhsIdx children none (some id)), st2)
      | .lexical name sub => do
        let (value, st1) ← evalExpr program fuel st sub
        match value with
        | .str text =>
          let (id, st2) := st1.allocAstNode
          Except.ok (.ast (.lexical name text (some id)), st2)
        | _ => exprFault st1 (.typeMismatch "ELexical expects String")
      | .mathOp op args => do
        let (values, st1) ← evalExprList program fuel st args
        trackExpr st1 ((evalMathOp program op values).map (·, st1))

  def evalExprList {error : Type} [ExprFailure error] :
      Program -> Nat -> IrState -> List Expr -> Except error (List Value × IrState)
    | _, 0, st, _ => exprFault st .fuelExhausted
    | program, fuel + 1, st, exprs =>
      match exprs with
      | [] => Except.ok ([], st)
      | expr :: rest => do
        let (value, st1) ← evalExpr program fuel st expr
        let (values, st2) ← evalExprList program fuel st1 rest
        Except.ok (value :: values, st2)

  def evalNamedExprList {error : Type} [ExprFailure error] :
      Program -> Nat -> IrState -> List (String × Expr) -> Except error (List (String × Value) × IrState)
    | _, 0, st, _ => exprFault st .fuelExhausted
    | program, fuel + 1, st, fields =>
      match fields with
      | [] => Except.ok ([], st)
      | (name, expr) :: rest => do
        let (value, st1) ← evalExpr program fuel st expr
        let (values, st2) ← evalNamedExprList program fuel st1 rest
        Except.ok ((name, value) :: values, st2)

  def evalPairExprList {error : Type} [ExprFailure error] :
      Program -> Nat -> IrState -> List (Expr × Expr) -> Except error (List (Value × Value) × IrState)
    | _, 0, st, _ => exprFault st .fuelExhausted
    | program, fuel + 1, st, pairs =>
      match pairs with
      | [] => Except.ok ([], st)
      | (left, right) :: rest => do
        let (lv, st1) ← evalExpr program fuel st left
        let (rv, st2) ← evalExpr program fuel st1 right
        let (values, st3) ← evalPairExprList program fuel st2 rest
        Except.ok ((lv, rv) :: values, st3)

  def evalAstChildList {error : Type} [ExprFailure error] :
      Program -> Nat -> IrState -> List (Option Expr) -> Except error (List (Option AstValue) × IrState)
    | _, 0, st, _ => exprFault st .fuelExhausted
    | program, fuel + 1, st, children =>
      match children with
      | [] => Except.ok ([], st)
      | childExpr :: rest => do
        let (child, st1) ←
          match childExpr with
          | none => Except.ok (none, st)
          | some expr => do
            let (value, stx) ← evalExpr program fuel st expr
            match value with
            | .ast ast => Except.ok (some ast, stx)
            | _ => exprFault stx (.typeMismatch "ESyntactic child expects AST")
        let (children1, st2) ← evalAstChildList program fuel st1 rest
        Except.ok (child :: children1, st2)

  def evalRef {error : Type} [ExprFailure error] :
      Program -> Nat -> IrState -> Ref -> Except error (Value × IrState)
    | _, 0, st, _ => exprFault st .fuelExhausted
    | program, fuel + 1, st, r =>
      match r with
      | .var (.name name) =>
        match st.lookupLocal name with
        | some value => Except.ok (value, st)
        | none => exprFault st (.unknownVariable name)
      | .var (.global name) =>
        if program.rejectAmbientGlobals then exprFault st (.unsupportedConstructor "retained.missing-global-state")
        else match st.lookupGlobal name with
          | some value => Except.ok (value, st)
          | none => exprFault st (.unknownVariable name)
      | .var (.temp index) =>
        let name := s!"%{index}"
        match st.lookupLocal name with
        | some value => Except.ok (value, st)
        | none => exprFault st (.unknownVariable name)
      | .field baseRef fieldExpr => do
        let (base, st1) ← evalRef program fuel st baseRef
        let (field, st2) ← evalExpr program fuel st1 fieldExpr
        let value ← trackExpr st2 (stateLookupField program st2 base field)
        Except.ok (value, st2)

  def refExists {error : Type} [ExprFailure error] :
      Program -> Nat -> IrState -> Ref -> Except error (Bool × IrState)
    | _, 0, st, _ => exprFault st .fuelExhausted
    | program, fuel + 1, st, r =>
      match r with
      | .var (.name name) => .ok ((st.lookupLocal name).isSome, st)
      | .var (.global name) =>
        if program.rejectAmbientGlobals then exprFault st (.unsupportedConstructor "retained.missing-global-state")
        else .ok ((st.lookupGlobal name).isSome, st)
      | .var (.temp index) => .ok ((st.lookupLocal s!"%{index}").isSome, st)
      | .field baseRef fieldExpr => do
        let (base, st1) ← evalRef program fuel st baseRef
        let (field, st2) ← evalExpr program fuel st1 fieldExpr
        let present ← trackExpr st2 (stateFieldExists program st2 base field)
        .ok (present, st2)

  def evalConversion {error : Type} [ExprFailure error] :
      Program -> Nat -> IrState -> COp -> Expr -> Except error (Value × IrState)
    | _, 0, st, _, _ => exprFault st .fuelExhausted
    | program, fuel + 1, st, op, sub => do
      let (value, st1) ← evalExpr program fuel st sub
      let readRadix (radixExpr : Option Expr) : Except error (Int × IrState) := do
        match radixExpr with
        | none => .ok (10, st1)
        | some expr =>
          let (candidate, st2) ← evalExpr program fuel st1 expr
          match candidate with
          | .math m =>
            let radix := m.truncToInt
            if m.isInteger && -2147483648 <= radix && radix <= 2147483647 then
              .ok (radix, st2)
            else exprFault st2 .invalidConversion
          | _ => exprFault st2 .invalidConversion
      match op, value with
      | .toNumber, .math x | .toApproxNumber, .math x =>
        if !x.valid then exprFault st1 .invalidConversion
        else if x.hasTerminatingDecimal then trackExpr st1 (numberOracleResult program st1 (mathNumberOracleRequest x))
        else exprFault st1 (.unsupportedConstructor "COp.ToNumber.math.non-terminating-decimal")
      | .toNumber, .infinity positive | .toApproxNumber, .infinity positive =>
        let bits := if positive then 0x7ff0000000000000 else 0xfff0000000000000
        .ok (.number (binary64Float bits), st1)
      | .toNumber, .number x | .toApproxNumber, .number x => .ok (.number x, st1)
      | .toNumber, .str text =>
        match parseStringNumericLiteral text with
        | .nan => .ok (.number ((0.0 / 0.0) : Float), st1)
        | .infinity positive =>
          let bits := if positive then 0x7ff0000000000000 else 0xfff0000000000000
          .ok (.number (binary64Float bits), st1)
        | .exact value outerNegative =>
          let signed := if outerNegative then MathNumber.neg value else value
          if outerNegative && signed.num == 0 then
            .ok (.number (binary64Float 0x8000000000000000), st1)
          else trackExpr st1 (numberOracleResult program st1 (mathNumberOracleRequest signed))
      | .toNumber, .strUtf16 _ =>
        .ok (.number ((0.0 / 0.0) : Float), st1)
      | .toBigInt, .math x =>
        if x.valid then .ok (.bigint x.truncToInt, st1) else exprFault st1 .invalidConversion
      | .toBigInt, .number x =>
        match mathOfBinary64 x with
        | some value => .ok (.bigint value.truncToInt, st1)
        | none => exprFault st1 .invalidConversion
      | .toBigInt, .bigint x => Except.ok (.bigint x, st1)
      | .toBigInt, .str text =>
        match parseStringBigInt text with
        | some value => .ok (.bigint value, st1)
        | none => .ok (.undef, st1)
      | .toBigInt, .strUtf16 _ => .ok (.undef, st1)
      | .toMath, .math x => Except.ok (.math x, st1)
      | .toMath, .bigint x => Except.ok (.math (.ofInt x), st1)
      | .toMath, .codeUnit x =>
        if x < 65536 then .ok (.math (.ofInt (Int.ofNat x)), st1) else exprFault st1 .invalidConversion
      | .toMath, .number x =>
        match mathOfBinary64 x with
        | some value => .ok (.math value, st1)
        | none => exprFault st1 .invalidConversion
      | .toCodeUnit, .math x =>
        if x.valid then .ok (.codeUnit (x.truncToInt % 65536).toNat, st1)
        else exprFault st1 .invalidConversion
      | .toStr _, .str s => .ok (.str s, st1)
      | .toStr _, .strUtf16 units => .ok (.strUtf16 units, st1)
      | .toStr radixExpr, .bigint x => do
        let (radix, st2) ← readRadix radixExpr
        let base := if 2 <= radix && radix <= 36 then radix else 10
        .ok (.str (bigintToRadixString x base), st2)
      | .toStr radixExpr, .number x => do
        let (radix, st2) ← readRadix radixExpr
        match binary64ToRadixString x radix with
        | some text => .ok (.str text, st2)
        | none => exprFault st2 (.unsupportedConstructor "COp.ToStr.number")
      | _, _ => exprFault st1 .invalidConversion
end

def evalCallable (program : Program) (fuel : Nat) (state : IrState) (target : Expr) : EvalResult := do
  let result ← evalExpr program fuel state target
  match result.1 with
  | .clo .. | .cont .. => pure result
  | _ => throw .notCallable

inductive ControlFlow where
  | normal
  | returned

abbrev ExecResult := Except EvalError (IrState × ControlFlow)


def assignRef (program : Program) (fuel : Nat) (st : IrState) (r : Ref) (value : Value) : Except EvalError IrState :=
  match r with
  | .var (.name name) => Except.ok (st.assignLocal name value)
  | .var (.global name) => Except.ok (st.assignGlobal name value)
  | .var (.temp index) => Except.ok (st.assignLocal s!"%{index}" value)
  | .field baseRef fieldExpr => do
    let (base, st1) ← evalRef program fuel st baseRef
    let (field, st2) ← evalExpr program fuel st1 fieldExpr
    match base.heapAddress? with
    | some a =>
      match st2.lookupAddress a with
      | some obj => do
        let obj1 ← objectUpdate obj field value
        Except.ok (st2.insertAddress a obj1)
      | none => Except.error (EvalError.infrastructureFailure s!"dangling address {a.label}")
    | none => Except.error EvalError.invalidReferenceBase

def assignRefWithRhs (program : Program) (fuel : Nat) (st : IrState) (r : Ref) (expr : Expr) : Except EvalError IrState :=
  match r with
  | .var _ => do
    let (value, st1) ← evalExpr program fuel st expr
    assignRef program fuel st1 r value
  | .field baseRef fieldExpr => do
    let (base, st1) ← evalRef program fuel st baseRef
    let (field, st2) ← evalExpr program fuel st1 fieldExpr
    let (value, st3) ← evalExpr program fuel st2 expr
    match base.heapAddress? with
    | some a =>
      match st3.lookupAddress a with
      | some obj => do
        let obj1 ← objectUpdate obj field value
        Except.ok (st3.insertAddress a obj1)
      | none => Except.error (EvalError.infrastructureFailure s!"dangling address {a.label}")
    | none => Except.error EvalError.invalidReferenceBase

def expandRefValue (st : IrState) (baseValue field : Value) : Except EvalError IrState :=
  match baseValue.heapAddress?, field with
  | some a, .str key =>
    match st.lookupAddress a with
    | some (.record typeName fields) =>
      if (lookupBy fields key).isSome then Except.ok st
      else do
        let fields1 ← insertRecordScala fields key .undef
        Except.ok (st.insertAddress a (.record typeName fields1))
    | some _ => Except.error EvalError.invalidReferenceBase
    | none => Except.error (EvalError.infrastructureFailure s!"dangling address {a.label}")
  | _, _ => Except.error EvalError.invalidReferenceBase

def deleteRefValue (st : IrState) (baseValue field : Value) : Except EvalError IrState :=
  match baseValue.heapAddress? with
  | some a =>
    match st.lookupAddress a with
    | some obj => do
      let obj1 ← objectDeleteKey obj field
      Except.ok (st.insertAddress a obj1)
    | none => Except.error (EvalError.infrastructureFailure s!"dangling address {a.label}")
  | none => Except.error EvalError.invalidReferenceBase

def expandRefExpr (program : Program) (fuel : Nat) (st : IrState) (base : Ref) (expr : Expr) : Except EvalError IrState := do
  let (baseValue, st1) ← evalRef program fuel st base
  let (field, st2) ← evalExpr program fuel st1 expr
  expandRefValue st2 baseValue field

def deleteRefExpr (program : Program) (fuel : Nat) (st : IrState) (base : Ref) (expr : Expr) : Except EvalError IrState := do
  let (baseValue, st1) ← evalRef program fuel st base
  let (field, st2) ← evalExpr program fuel st1 expr
  deleteRefValue st2 baseValue field

def pushValue (st : IrState) (listValue value : Value) (front : Bool) : Except EvalError IrState :=
  match listValue.heapAddress? with
  | some a =>
    match st.lookupAddress a with
    | some (.list values) =>
      let values1 := if front then value :: values else values ++ [value]
      Except.ok (st.insertAddress a (.list values1))
    | some _ => Except.error (EvalError.typeMismatch "IPush expects list")
    | none => Except.error (EvalError.infrastructureFailure s!"dangling address {a.label}")
  | none => Except.error (EvalError.typeMismatch "IPush expects list address")

def popValue (st : IrState) (lhs : Var) (listValue : Value) (front : Bool) : Except EvalError IrState :=
  match listValue.heapAddress? with
  | some a =>
    match st.lookupAddress a with
    | some (.list values) =>
      if front then
        match values with
        | [] => Except.error EvalError.invalidField
        | value :: rest =>
          let st1 := st.insertAddress a (.list rest)
          Except.ok (assignVar st1 lhs value)
      else
        match values.getLast? with
        | none => Except.error EvalError.invalidField
        | some value =>
          let st1 := st.insertAddress a (.list values.dropLast)
          Except.ok (assignVar st1 lhs value)
    | some _ => Except.error (EvalError.typeMismatch "IPop expects list")
    | none => Except.error (EvalError.infrastructureFailure s!"dangling address {a.label}")
  | none => Except.error (EvalError.typeMismatch "IPop expects list address")
where
  assignVar (st : IrState) : Var -> Value -> IrState
    | .name name, value => st.assignLocal name value
    | .global name, value => st.assignGlobal name value
    | .temp index, value => st.assignLocal s!"%{index}" value

def implementedHostBoundary (name : String) : Bool :=
  name == "HostEnsureCanCompileStrings" || name == "HostEnqueuePromiseJob" ||
    name == "HostMakeJobCallback" || name == "HostCallJobCallback" ||
    name == "HostPromiseRejectionTracker" || name == "HostResizeArrayBuffer"

def requireInternalFunction (func : Func) : Except EvalError Unit :=
  -- Module loading has a pinned metalanguage refusal in its body.
  if func.hostBoundary && !implementedHostBoundary func.name && func.name != "HostLoadImportedModule" then
    .error (.hostBoundary func.name)
  else
    .ok ()


mutual
  def invokeFunction (program : Program) (fuel : Nat) (caller : IrState) (func : Func) (captured : List (String × Value)) (argValues : List Value) (lhs : Var) : ExecResult := do
    requireInternalFunction func
    let paramEntries ← bindParams func.params argValues
    let calleeLocals := mergeLocalEntries paramEntries captured
    let calleeState := { caller with locals := calleeLocals, returnValue := none }
    let (afterCallee, flow) ← evalInst program fuel calleeState func.body
    match flow with
    | .normal => Except.error EvalError.missingReturn
    | .returned =>
      match afterCallee.returnValue with
      | none => Except.error EvalError.missingReturn
      | some result =>
        let restored := { afterCallee with locals := caller.locals, returnValue := caller.returnValue }
        Except.ok (assignVarValue restored lhs result, .normal)

  def evalInst : Program -> Nat -> IrState -> Inst -> ExecResult
    | _, 0, _, _ => Except.error EvalError.fuelExhausted
    | program, fuel + 1, st, inst =>
      match inst with
      | .nop => Except.ok (st, .normal)
      | .expr expr => do
        let (_, st1) ← evalExpr program fuel st expr
        Except.ok (st1, .normal)
      | .let_ name expr => do
        let (value, st1) ← evalExpr program fuel st expr
        Except.ok (st1.defineLocal name value, .normal)
      | .assign r expr => do
        let st1 ← assignRefWithRhs program fuel st r expr
        Except.ok (st1, .normal)
      | .expand base expr => do
        let st1 ← expandRefExpr program fuel st base expr
        Except.ok (st1, .normal)
      | .delete base expr => do
        let st1 ← deleteRefExpr program fuel st base expr
        Except.ok (st1, .normal)
      | .push elem listExpr front => do
        let (value, st1) ← evalExpr program fuel st elem
        let (listValue, st2) ← evalExpr program fuel st1 listExpr
        let st3 ← pushValue st2 listValue value front
        Except.ok (st3, .normal)
      | .pop lhs listExpr front => do
        let (listValue, st1) ← evalExpr program fuel st listExpr
        let st2 ← popValue st1 lhs listValue front
        Except.ok (st2, .normal)
      | .return_ expr => do
        let (value, st1) ← evalExpr program fuel st expr
        Except.ok ({ st1 with returnValue := some value }, .returned)
      | .assert expr =>
        match evalExpr (error := EvalError × IrState) program fuel st expr with
        | .error (error, next) =>
          if isPinnedNotSupported error then .ok (next, .normal) else .error error
        | .ok (value, st1) =>
          match value with
          | .bool true => Except.ok (st1, .normal)
          | _ => Except.error EvalError.assertionFailure
      | .print expr => do
        let (value, st1) ← evalExpr program fuel st expr
        let text ← renderPrint st1 value
        Except.ok ({ st1 with stdout := st1.stdout ++ [text] }, .normal)
      | .seq insts => evalInstList program fuel st insts
      | .if_ cond thenInst elseInst _ => do
        let (condValue, st1) ← evalExpr program fuel st cond
        match condValue with
        | .bool true => evalInst program fuel st1 thenInst
        | .bool false => evalInst program fuel st1 elseInst
        | _ => Except.error (EvalError.typeMismatch "IIf condition is not Boolean")
      | .while_ cond body => do
        let (condValue, st1) ← evalExpr program fuel st cond
        match condValue with
        | .bool false => Except.ok (st1, .normal)
        | .bool true => do
          let (st2, flow) ← evalInst program fuel st1 body
          match flow with
          | .returned => Except.ok (st2, .returned)
          | .normal => evalInst program fuel st2 (.while_ cond body)
        | _ => Except.error (EvalError.typeMismatch "IWhile condition is not Boolean")
      | .call lhs fexpr args => do
        let (callable, st1) ← evalCallable program fuel st fexpr
        let (argValues, st2) ← evalExprList program fuel st1 args
        match callable with
        | .clo fname captureId =>
          match program.lookupFunc fname with
          | none => Except.error (EvalError.missingFunction fname)
          | some func =>
            match st2.lookupCaptureEnv captureId with
            | none => Except.error (EvalError.infrastructureFailure s!"missing capture environment {captureId}")
            | some captured => invokeFunction program fuel st2 func captured argValues lhs
        | .cont _ _ _ => Except.error (EvalError.unsupportedConstructor "ICall.continuation")
        | _ => Except.error EvalError.notCallable
      | .sdoCall lhs baseExpr method args => do
        let (baseValue, st1) ← evalExpr program fuel st baseExpr
        match baseValue with
        | .ast (.lexical name text _) => do
          let (value, st2) ← evalLexicalSdo program st1 name method text
          Except.ok (assignVarValue st2 lhs value, .normal)
        | .ast astValue => do
          let resolved ← resolveSdo program method astValue
          match resolved with
          | none => Except.error EvalError.invalidField
          | some (ast0, func) => do
            let (argValues, st2) ← evalExprList program fuel st1 args
            invokeFunction program fuel st2 func [] ((.ast ast0) :: argValues) lhs
        | _ => Except.error (EvalError.typeMismatch "ISdoCall expects AST base")

  def evalInstList : Program -> Nat -> IrState -> List Inst -> ExecResult
    | _, 0, _, _ => Except.error EvalError.fuelExhausted
    | program, fuel + 1, st, insts =>
      match insts with
      | [] => Except.ok (st, .normal)
      | inst :: rest => do
        let (st1, flow) ← evalInst program fuel st inst
        match flow with
        | .returned => Except.ok (st1, .returned)
        | .normal => evalInstList program fuel st1 rest
end

end EsmetaIR
