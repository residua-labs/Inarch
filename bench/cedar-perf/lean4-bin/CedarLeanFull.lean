-- Port of Cedar/Data/LT.lean
-- absent: StrictLT
-- Prop-valued strict linear order typeclass; replaced by concrete strict comparators below and in Value.rsd.

namespace CedarSpec

-- LT:178 Bool.lt
def boolLt (a b : Bool) : Bool :=
  match a, b with
  | false, true => true
  | _, _ => false

def boolCmp (a b : Bool) : Int :=
  match a, b with
  | false, true => -1
  | true, false => 1
  | _, _ => 0

def natCmp (a b : Nat) : Int :=
  if a < b then -1 else if b < a then 1 else 0

def intCmp (a b : Int) : Int :=
  if a < b then -1 else if b < a then 1 else 0

def charLt (a b : Char) : Bool :=
  Char.toNat a < Char.toNat b

def charCmp (a b : Char) : Int :=
  natCmp (Char.toNat a) (Char.toNat b)

def charListCmp : List Char → List Char → Int
  | [], [] => 0
  | [], _ :: _ => -1
  | _ :: _, [] => 1
  | x :: xs, y :: ys =>
    let c := charCmp x y
    if c == 0 then charListCmp xs ys else c

def strCmp (a b : String) : Int :=
  charListCmp (String.toList a) (String.toList b)

def strLt (a b : String) : Bool :=
  strCmp a b < 0

def strListEq : List String → List String → Bool
  | [], [] => true
  | x :: xs, y :: ys => x == y && strListEq xs ys
  | _, _ => false

def strListCmp : List String → List String → Int
  | [], [] => 0
  | [], _ :: _ => -1
  | _ :: _, [] => 1
  | x :: xs, y :: ys =>
    let c := strCmp x y
    if c == 0 then strListCmp xs ys else c

def strListLt (xs ys : List String) : Bool :=
  strListCmp xs ys < 0

def optStrEq (a b : Option String) : Bool :=
  match a, b with
  | none, none => true
  | some x, some y => x == y
  | _, _ => false

def optStrCmp (a b : Option String) : Int :=
  match a, b with
  | none, none => 0
  | none, some _ => -1
  | some _, none => 1
  | some x, some y => strCmp x y

end CedarSpec


-- Port of Cedar/Data/Int64.lean
-- All arithmetic operations pre-check 64-bit signed bounds before executing +, -, *, or unary -.

namespace CedarSpec

-- Int64:29 MIN
def i64Min : Int := (-9223372036854775807) - 1

-- Int64:31 MAX
def i64Max : Int := 9223372036854775807

def edivNonneg (a b : Int) : Int :=
  let r := a % b
  (a - r) / b

def i64DivTrunc (a b : Int) : Int :=
  if b == 0 then 0
  else if a == i64Min then
    if b == -1 then i64Min
    else if b > 0 then
      let q := edivNonneg i64Max b
      let rem := i64Max % b
      if rem + 1 == b then (0 - q) - 1 else 0 - q
    else if b == i64Min then 1
    else
      let ub := 0 - b
      let q := edivNonneg i64Max ub
      let rem := i64Max % ub
      if rem + 1 == ub then q + 1 else q
  else if b == i64Min then 0
  else
    let negA : Bool := if a < 0 then true else false
    let negB : Bool := if b < 0 then true else false
    let ua := if negA then 0 - a else a
    let ub := if negB then 0 - b else b
    let q := edivNonneg ua ub
    if negA != negB then 0 - q else q

def i64ModTrunc (a b : Int) : Int :=
  if b == 0 then 0
  else if a == i64Min && b == -1 then 0
  else
    let q := i64DivTrunc a b
    a - q * b

-- Int64:36 ofIntChecked
def i64OfIntChecked (i : Int) : Int := i

-- Int64:39 ofInt?
def i64OfInt? (i : Int) : Option Int :=
  if i >= i64Min && i <= i64Max then some i else none

-- Int64:55 add?
def i64Add? (a b : Int) : Option Int :=
  if b > 0 then
    if a > i64Max - b then none else some (a + b)
  else if b < 0 then
    if a < i64Min - b then none else some (a + b)
  else some a

-- Int64:57 sub?
def i64Sub? (a b : Int) : Option Int :=
  if b > 0 then
    if a < i64Min + b then none else some (a - b)
  else if b < 0 then
    if a > i64Max + b then none else some (a - b)
  else some a

-- Int64:59 mul?
def i64Mul? (a b : Int) : Option Int :=
  if a == 0 || b == 0 then some 0
  else if a == 1 then some b
  else if b == 1 then some a
  else if a == -1 then (if b == i64Min then none else some (0 - b))
  else if b == -1 then (if a == i64Min then none else some (0 - a))
  else if a == i64Min || b == i64Min then none
  else
    let negA : Bool := if a < 0 then true else false
    let negB : Bool := if b < 0 then true else false
    let ua := if negA then 0 - a else a
    let ub := if negB then 0 - b else b
    if negA == negB then
      if ua > edivNonneg i64Max ub then none else some (a * b)
    else
      let q := edivNonneg i64Max ub
      let rem := i64Max % ub
      let lim := if rem == ub - 1 then q + 1 else q
      if ua > lim then none else some (a * b)

-- Int64:61 neg?
def i64Neg? (a : Int) : Option Int :=
  if a == i64Min then none else some (0 - a)

-- Int64:63 natAbs
def i64NatAbs (a : Int) : Nat :=
  if a == i64Min then Int.toNat i64Max
  else if a < 0 then Int.toNat (0 - a)
  else Int.toNat a

-- Int64:70 smod
def i64Smod (a b : Int) : Int :=
  if b == 0 then a
  else if b > 0 then a % b
  else
    let r := a % b
    if r == 0 then 0 else r + b

end CedarSpec


-- Port of Cedar/Data/List.lean
-- absent: attach₂ attach₃ map₁ map₂ map₃ mapM₁ mapM₂ mapM₃ mapUnion mapUnion₁ mapUnion₂ mapUnion₃
-- Lean SizeOf/membership proof-carrying wrappers and Monad/Union typeclass polymorphic combinators;
-- rsdc rejects function-typed parameters and Type classes, so first-order recursive loops are written directly at each use site.

namespace CedarSpec

def revAppendChar (xs acc : List Char) : List Char :=
  match xs with
  | [] => acc
  | c :: rest => revAppendChar rest (c :: acc)

def revChar (xs : List Char) : List Char := revAppendChar xs []

def revAppendStr (xs acc : List String) : List String :=
  match xs with
  | [] => acc
  | s :: rest => revAppendStr rest (s :: acc)

def revStr (xs : List String) : List String := revAppendStr xs []

def charListStartsWith (xs pref : List Char) : Bool :=
  match pref with
  | [] => true
  | p :: ps =>
    match xs with
    | [] => false
    | x :: xs' => x == p && charListStartsWith xs' ps

def strStartsWithChars (s pref : String) : Bool :=
  charListStartsWith (String.toList s) (String.toList pref)

def strSplitDoubleColonGo (cs curRev : List Char) (accRev : List String) : List String :=
  match cs with
  | [] => revStr (String.mk (revChar curRev) :: accRev)
  | ':' :: ':' :: rest =>
    strSplitDoubleColonGo rest [] (String.mk (revChar curRev) :: accRev)
  | c :: rest =>
    strSplitDoubleColonGo rest (c :: curRev) accRev

def strSplitDoubleColon (s : String) : List String :=
  strSplitDoubleColonGo (String.toList s) [] []

-- List:34 insertCanonical
def strInsertCanonical (x : String) (xs : List String) : List String :=
  match xs with
  | [] => [x]
  | hd :: tl =>
    let c := strCmp x hd
    if c < 0 then x :: xs
    else if c > 0 then hd :: strInsertCanonical x tl
    else x :: tl

partial def strMergeRev (xs ys acc : List String) : List String :=
  match xs, ys with
  | [], _ => revAppendStr acc ys
  | _, [] => revAppendStr acc xs
  | x :: xr, y :: yr =>
    let c := strCmp x y
    if c < 0 then strMergeRev xr ys (x :: acc)
    else if c > 0 then strMergeRev xs yr (y :: acc)
    else strMergeRev xr yr (x :: acc)

def strRunsGo (xs : List String) (acc : List (List String)) : List (List String) :=
  match xs with
  | [] => acc
  | x :: xr => strRunsGo xr ([x] :: acc)

def strRevRuns (rs acc : List (List String)) : List (List String) :=
  match rs with
  | [] => acc
  | r :: rest => strRevRuns rest (r :: acc)

def strMergePairs (rs acc : List (List String)) : List (List String) :=
  match rs with
  | [] => strRevRuns acc []
  | [r] => strRevRuns (r :: acc) []
  | r1 :: r2 :: rest => strMergePairs rest (strMergeRev r1 r2 [] :: acc)

partial def strMergeLoop (rs : List (List String)) : List String :=
  match rs with
  | [] => []
  | [r] => r
  | _ => strMergeLoop (strMergePairs rs [])

-- List:51 canonicalize
def strCanonicalize (xs : List String) : List String :=
  strMergeLoop (strRevRuns (strRunsGo xs []) [])

structure StrNatPair where
  key : String
  val : Nat
  deriving Inhabited

-- List:126 isSortedBy
def strNatPairsSortedByKey (xs : List StrNatPair) : Bool :=
  match xs with
  | [] => true
  | [_] => true
  | x1 :: x2 :: rest =>
    if strCmp x1.key x2.key < 0 then strNatPairsSortedByKey (x2 :: rest) else false

-- List:136 isSorted
def strListIsSorted (l : List String) : Bool :=
  match l with
  | [] => true
  | [_] => true
  | x1 :: x2 :: xs =>
    if strLt x1 x2 then strListIsSorted (x2 :: xs) else false

def optBoolHasSomeTrue : List (Option Bool) → Bool
  | [] => false
  | some true :: _ => true
  | _ :: rest => optBoolHasSomeTrue rest

def optBoolHasNone : List (Option Bool) → Bool
  | [] => false
  | none :: _ => true
  | _ :: rest => optBoolHasNone rest

-- List:146 ternaryAny
def listTernaryAny (xs : List (Option Bool)) : Option Bool :=
  if optBoolHasSomeTrue xs then some true
  else if optBoolHasNone xs then none
  else some false

end CedarSpec


-- Port of Cedar/Data/Set.lean
-- Monomorphized Set String (`StrSet`) for PolicyIDs, EntityType keys, and map key sets.
-- Specialized ValueSet / EntityUIDSet / AttrSet implementations live in Value.rsd where element orders are defined.
-- absent: filter map mapOrErr all any foldl product map₁ all₁ any₁
-- Higher-order combinators and Tuple-returning `product`; rsdc rejects function-typed parameters and tuples,
-- so these loops are monomorphized directly at each domain site in Value.rsd, Entities.rsd, Evaluator.rsd, Authorizer.rsd, and Slice.rsd.

namespace CedarSpec

-- Set:37 Set
structure StrSet where
  elts : List String
  deriving Inhabited

-- Set:43 elts
def strSetElts (s : StrSet) : List String := s.elts

-- Set:52 toList
def strSetToList (s : StrSet) : List String := s.elts

-- Set:55 make
def strSetMake (xs : List String) : StrSet :=
  { elts := strCanonicalize xs }

-- Set:59 empty
def strSetEmpty : StrSet := { elts := [] }

-- Set:62 isEmpty
def strSetIsEmpty (s : StrSet) : Bool := s.elts.isEmpty

-- Set:66 contains
def strListContains (xs : List String) (elt : String) : Bool :=
  match xs with
  | [] => false
  | x :: rest =>
    let c := strCmp elt x
    if c == 0 then true
    else if c < 0 then false
    else strListContains rest elt

def strSetContains (s : StrSet) (elt : String) : Bool :=
  strListContains s.elts elt

def strListSubset (xs ys : List String) : Bool :=
  match xs with
  | [] => true
  | x :: rest => strListContains ys x && strListSubset rest ys

-- Set:70 subset
def strSetSubset (s1 s2 : StrSet) : Bool :=
  strListSubset s1.elts s2.elts

def strListIntersects (xs ys : List String) : Bool :=
  match xs with
  | [] => false
  | x :: rest => strListContains ys x || strListIntersects rest ys

-- Set:74 intersects
def strSetIntersects (s1 s2 : StrSet) : Bool :=
  strListIntersects s1.elts s2.elts

def strListIntersectGo (xs ys acc : List String) : List String :=
  match xs with
  | [] => revStr acc
  | x :: rest =>
    if strListContains ys x then strListIntersectGo rest ys (x :: acc)
    else strListIntersectGo rest ys acc

-- Set:78 intersect
def strSetIntersect (s1 s2 : StrSet) : StrSet :=
  { elts := strListIntersectGo s1.elts s2.elts [] }

-- Set:82 union
def strSetUnion (s1 s2 : StrSet) : StrSet :=
  { elts := strMergeRev s1.elts s2.elts [] }

def strListDiffGo (xs ys acc : List String) : List String :=
  match xs with
  | [] => revStr acc
  | x :: rest =>
    if strListContains ys x then strListDiffGo rest ys acc
    else strListDiffGo rest ys (x :: acc)

-- Set:93 difference
def strSetDifference (s1 s2 : StrSet) : StrSet :=
  { elts := strListDiffGo s1.elts s2.elts [] }

-- Set:114 size
def strSetSize (s : StrSet) : Nat := s.elts.length

-- Set:117 singleton
def strSetSingleton (a : String) : StrSet := { elts := [a] }

-- Set:121 wellFormed
def strSetWellFormed (s : StrSet) : Bool := strListIsSorted s.elts

-- Set:125 singleton?
def strSetSingleton? (s : StrSet) : Option String :=
  match s.elts with
  | [x] => some x
  | _ => none

def strSetBeq (s1 s2 : StrSet) : Bool :=
  strListEq s1.elts s2.elts

def strSetLt (s1 s2 : StrSet) : Bool :=
  strListLt s1.elts s2.elts

def strSetCmp (s1 s2 : StrSet) : Int :=
  strListCmp s1.elts s2.elts

end CedarSpec


-- Port of Cedar/Data/Map.lean
-- Monomorphized Map String String (`StrMap`) and lookup helpers.
-- Domain-specific maps (`AttrValueMap`, `EntityMap`, `SlotEnv`, `AttrExprMap`) follow the same canonicalization
-- and lookup pattern in Value.rsd, Entities.rsd, Expr.rsd, and Template.rsd.
-- absent: find! filter mapOnValues mapOnKeys mapMOnValues mapMOnKeys mapOnValues₂ mapMOnValues₂
-- `find!` uses `panic!`, and higher-order/Monad/SizeOf map combinators are monomorphized directly at each domain call site because rsdc rejects function-typed parameters.

namespace CedarSpec

structure StrBinding where
  key : String
  val : String
  deriving Inhabited

-- Map:34 Map
structure StrMap where
  kvs : List StrBinding
  deriving Inhabited

def revAppendSB (xs acc : List StrBinding) : List StrBinding :=
  match xs with
  | [] => acc
  | x :: rest => revAppendSB rest (x :: acc)

partial def strBindMergeRev (xs ys acc : List StrBinding) : List StrBinding :=
  match xs, ys with
  | [], _ => revAppendSB acc ys
  | _, [] => revAppendSB acc xs
  | x :: xr, y :: yr =>
    let c := strCmp x.key y.key
    if c < 0 then strBindMergeRev xr ys (x :: acc)
    else if c > 0 then strBindMergeRev xs yr (y :: acc)
    else strBindMergeRev xr yr (x :: acc)

def strBindRunsGo (xs : List StrBinding) (acc : List (List StrBinding)) : List (List StrBinding) :=
  match xs with
  | [] => acc
  | x :: xr => strBindRunsGo xr ([x] :: acc)

def strBindRevRuns (rs acc : List (List StrBinding)) : List (List StrBinding) :=
  match rs with
  | [] => acc
  | r :: rest => strBindRevRuns rest (r :: acc)

def strBindMergePairs (rs acc : List (List StrBinding)) : List (List StrBinding) :=
  match rs with
  | [] => strBindRevRuns acc []
  | [r] => strBindRevRuns (r :: acc) []
  | r1 :: r2 :: rest => strBindMergePairs rest (strBindMergeRev r1 r2 [] :: acc)

partial def strBindMergeLoop (rs : List (List StrBinding)) : List StrBinding :=
  match rs with
  | [] => []
  | [r] => r
  | _ => strBindMergeLoop (strBindMergePairs rs [])

-- Map:43 make
def strMapMake (kvs : List StrBinding) : StrMap :=
  { kvs := strBindMergeLoop (strBindRevRuns (strBindRunsGo kvs []) []) }

-- Map:47 empty
def strMapEmpty : StrMap := { kvs := [] }

-- Map:50 toList
def strMapToList (m : StrMap) : List StrBinding := m.kvs

def strMapKeysGo (xs : List StrBinding) (acc : List String) : List String :=
  match xs with
  | [] => revStr acc
  | b :: rest => strMapKeysGo rest (b.key :: acc)

-- Map:53 keys
def strMapKeys (m : StrMap) : StrSet :=
  { elts := strMapKeysGo m.kvs [] }

def strMapValuesGo (xs : List StrBinding) (acc : List String) : List String :=
  match xs with
  | [] => revStr acc
  | b :: rest => strMapValuesGo rest (b.val :: acc)

-- Map:57 values
def strMapValues (m : StrMap) : List String :=
  strMapValuesGo m.kvs []

def strBindFindGo (xs : List StrBinding) (k : String) : Option String :=
  match xs with
  | [] => none
  | b :: rest =>
    if b.key == k then some b.val else strBindFindGo rest k

-- Map:62 find?
def strMapFind? (m : StrMap) (k : String) : Option String :=
  strBindFindGo m.kvs k

-- Map:68 contains
def strMapContains (m : StrMap) (k : String) : Bool :=
  (strMapFind? m k).isSome

-- Map:72 findOrErr
def strMapFindOrErr (m : StrMap) (k : String) : Option String :=
  strMapFind? m k

-- Map:87 size
def strMapSize (m : StrMap) : Nat := m.kvs.length

def strBindSorted (xs : List StrBinding) : Bool :=
  match xs with
  | [] => true
  | [_] => true
  | x1 :: x2 :: rest =>
    if strLt x1.key x2.key then strBindSorted (x2 :: rest) else false

-- Map:124 wellFormed
def strMapWellFormed (m : StrMap) : Bool :=
  strBindSorted m.kvs

end CedarSpec


-- Port of Cedar/Spec/Ext/Util.lean
-- Overflow-checked decimal digit and integer parsing helpers using i64Mul?/i64Add?/i64Sub?.

namespace CedarSpec

def extIsAsciiDigit (c : Char) : Bool :=
  let n := Char.toNat c
  n >= 48 && n <= 57

def extIsHexDigit (c : Char) : Bool :=
  let n := Char.toNat c
  (n >= 48 && n <= 57) || (n >= 97 && n <= 102) || (n >= 65 && n <= 70)

def extDigitVal (c : Char) : Int :=
  (Char.toNat c : Int) - 48

def extHasUnderscore : List Char → Bool
  | [] => false
  | c :: cs => if c == '_' then true else extHasUnderscore cs

def extAllDigits : List Char → Bool
  | [] => false
  | c :: cs =>
    if !extIsAsciiDigit c then false
    else match cs with
      | [] => true
      | _ => extAllDigits cs

def extParsePosI64Go : List Char → Int → Option Int
  | [], acc => some acc
  | c :: cs, acc =>
    if !extIsAsciiDigit c then none
    else
      match i64Mul? acc 10 with
      | none => none
      | some m =>
        match i64Add? m (extDigitVal c) with
        | none => none
        | some nxt => extParsePosI64Go cs nxt

def extParseNegI64Go : List Char → Int → Option Int
  | [], acc => some acc
  | c :: cs, acc =>
    if !extIsAsciiDigit c then none
    else
      match i64Mul? acc 10 with
      | none => none
      | some m =>
        match i64Sub? m (extDigitVal c) with
        | none => none
        | some nxt => extParseNegI64Go cs nxt

def extParseUnsignedNatSmallGo : List Char → Nat → Nat → Option Nat
  | [], acc, _ => some acc
  | c :: cs, acc, maxVal =>
    if !extIsAsciiDigit c then none
    else
      let d := Char.toNat c - 48
      if acc > maxVal then none
      else
        let nxt := acc * 10 + d
        if nxt > maxVal then none
        else extParseUnsignedNatSmallGo cs nxt maxVal

def extCharsSplitCharGo : List Char → Char → List Char → List (List Char) → List (List Char)
  | [], _, cur, acc =>
    let revCur := revChar cur
    let res := revCur :: acc
    res.reverse
  | c :: cs, sep, cur, acc =>
    if c == sep then
      let revCur := revChar cur
      extCharsSplitCharGo cs sep [] (revCur :: acc)
    else
      extCharsSplitCharGo cs sep (c :: cur) acc

def extSplitChar (s : String) (sep : Char) : List (List Char) :=
  extCharsSplitCharGo (String.toList s) sep [] []

-- Util:11 toInt?'
def extToInt? (str : String) : Option Int :=
  let cs := String.toList str
  if extHasUnderscore cs then none
  else
    match cs with
    | [] => none
    | '-' :: rest =>
      match rest with
      | [] => none
      | _ => extParseNegI64Go rest 0
    | _ => extParsePosI64Go cs 0

-- Util:18 toNat?'
def extToNat? (str : String) : Option Nat :=
  let cs := String.toList str
  if extHasUnderscore cs then none
  else
    match extParsePosI64Go cs 0 with
    | none => none
    | some v => if v < 0 then none else some (Int.toNat v)

end CedarSpec


-- Port of Cedar/Spec/Ext/Decimal.lean

namespace CedarSpec

-- Decimal:36 DECIMAL_DIGITS
def decimalDigits : Nat := 4

-- Decimal:38 Decimal
structure Decimal where
  val : Int
  deriving Inhabited

def decimalBeq (d1 d2 : Decimal) : Bool :=
  d1.val == d2.val

def decimalLt (d1 d2 : Decimal) : Bool :=
  d1.val < d2.val

def decimalCmp (d1 d2 : Decimal) : Int :=
  intCmp d1.val d2.val

-- Decimal:45 decimal?
def decimal? (i : Int) : Option Decimal :=
  match i64OfInt? i with
  | none => none
  | some v => some { val := v }

def decimalPow10 : Nat → Int
  | 0 => 1
  | 1 => 10
  | 2 => 100
  | 3 => 1000
  | _ => 10000

-- Decimal:48 parse
def decimalParse (str : String) : Option Decimal :=
  match extSplitChar str '.' with
  | [leftCs, rightCs] =>
    match leftCs with
    | ['-'] => none
    | _ =>
      let rlen := rightCs.length
      if rlen > 0 && rlen <= decimalDigits && !extHasUnderscore leftCs && !extHasUnderscore rightCs then
        let isNeg :=
          match leftCs with
          | '-' :: _ => true
          | _ => false
        match extToInt? (String.mk leftCs), extParseUnsignedNatSmallGo rightCs 0 9999 with
        | some l, some r =>
          match i64Mul? l 10000 with
          | none => none
          | some lScaled =>
            let rScaled := (r : Int) * decimalPow10 (decimalDigits - rlen)
            let combined :=
              if !isNeg then i64Add? lScaled rScaled
              else i64Sub? lScaled rScaled
            match combined with
            | none => none
            | some v => decimal? v
        | _, _ => none
      else none
  | _ => none

-- Decimal:79 decimal
def decimal (str : String) : Option Decimal :=
  decimalParse str

end CedarSpec


-- Port of Cedar/Spec/Ext/IPAddr.lean
-- Represents 32-bit IPv4 as Int in [0, 2^32 - 1] and 128-bit IPv6 as nested 32-bit limbs (<= 2 scalar fields per struct).

namespace CedarSpec

-- IPAddr:31 ADDR_SIZE
def ipAddrSize : Nat → Nat
  | 5 => 32
  | 7 => 128
  | _ => 0

-- IPAddr:33 V4_WIDTH
def ipV4Width : Nat := 5

-- IPAddr:34 V6_WIDTH
def ipV6Width : Nat := 7

-- IPAddr:35 V4_SIZE
def ipV4Size : Nat := ipAddrSize ipV4Width

-- IPAddr:36 V6_SIZE
def ipV6Size : Nat := ipAddrSize ipV6Width

structure U64Limbs where
  hi : Int
  lo : Int
  deriving Inhabited

-- IPAddr:38 IPNetAddr
structure IPNetAddr128 where
  hi : U64Limbs
  lo : U64Limbs
  deriving Inhabited

def u32Mod : Int := 4294967296
def u32Max : Int := 4294967295
def u16Mod : Int := 65536

def pow2Limb : Nat → Int
  | 0 => 1
  | 1 => 2
  | 2 => 4
  | 3 => 8
  | 4 => 16
  | 5 => 32
  | 6 => 64
  | 7 => 128
  | 8 => 256
  | 9 => 512
  | 10 => 1024
  | 11 => 2048
  | 12 => 4096
  | 13 => 8192
  | 14 => 16384
  | 15 => 32768
  | 16 => 65536
  | 17 => 131072
  | 18 => 262144
  | 19 => 524288
  | 20 => 1048576
  | 21 => 2097152
  | 22 => 4194304
  | 23 => 8388608
  | 24 => 16777216
  | 25 => 33554432
  | 26 => 67108864
  | 27 => 134217728
  | 28 => 268435456
  | 29 => 536870912
  | 30 => 1073741824
  | 31 => 2147483648
  | _ => 4294967296

-- IPAddr:45 IPv4Addr
structure IPv4Addr where
  bits : Int
  deriving Inhabited

-- IPAddr:47 IPv4Addr.mk
def ipv4AddrMk (a0 a1 a2 a3 : Int) : IPv4Addr :=
  { bits := ((a0 * 256 + a1) * 256 + a2) * 256 + a3 }

-- IPAddr:55 IPv6Addr
structure IPv6Addr where
  bits : IPNetAddr128
  deriving Inhabited

-- IPAddr:57 IPv6Addr.mk
def ipv6AddrMk (a0 a1 a2 a3 a4 a5 a6 a7 : Int) : IPv6Addr :=
  { bits :=
      { hi := { hi := a0 * u16Mod + a1, lo := a2 * u16Mod + a3 }
      , lo := { hi := a4 * u16Mod + a5, lo := a6 * u16Mod + a7 } } }

def u128Cmp (a b : IPNetAddr128) : Int :=
  let c3 := intCmp a.hi.hi b.hi.hi
  if c3 != 0 then c3
  else
    let c2 := intCmp a.hi.lo b.hi.lo
    if c2 != 0 then c2
    else
      let c1 := intCmp a.lo.hi b.lo.hi
      if c1 != 0 then c1
      else intCmp a.lo.lo b.lo.lo

-- IPAddr:62 IPNetPrefix
-- IPAddr:63 IPv4Prefix
-- IPAddr:64 IPv6Prefix
structure IPNetPrefix where
  size : Nat
  pre? : Option Nat
  deriving Inhabited

-- IPAddr:66 IPNetPrefix.ofNat
def ipNetPrefixOfNat (w pre : Nat) : IPNetPrefix :=
  let sz := ipAddrSize w
  if pre < sz then { size := sz, pre? := some pre }
  else { size := sz, pre? := none }

-- IPAddr:69 IPNetPrefix.toNat
def ipNetPrefixToNat (p : IPNetPrefix) : Nat :=
  match p.pre? with
  | none => p.size
  | some n => n

-- IPAddr:82 CIDR
structure CIDRv4 where
  addr : IPv4Addr
  pre : IPNetPrefix
  deriving Inhabited

structure CIDRv6 where
  addr : IPv6Addr
  pre : IPNetPrefix
  deriving Inhabited

-- IPAddr:86 CIDR.subnetWidth
def cidrSubnetWidth (size : Nat) (p : IPNetPrefix) : Nat :=
  match p.pre? with
  | none => 0
  | some ps => size - ps

def u32MaskRange (val : Int) (width : Nat) (isHi : Bool) : Int :=
  if width == 0 then val
  else if width >= 32 then (if isHi then u32Max else 0)
  else
    let step := pow2Limb width
    let lo := (edivNonneg val step) * step
    if isHi then lo + (step - 1) else lo

def u32LimbRangeAt (val : Int) (limbOff width : Nat) (isHi : Bool) : Int :=
  if width <= limbOff then val
  else if width >= limbOff + 32 then (if isHi then u32Max else 0)
  else u32MaskRange val (width - limbOff) isHi

def u128MaskRange (a : IPNetAddr128) (width : Nat) (isHi : Bool) : IPNetAddr128 :=
  { hi :=
      { hi := u32LimbRangeAt a.hi.hi 96 width isHi
      , lo := u32LimbRangeAt a.hi.lo 64 width isHi }
  , lo :=
      { hi := u32LimbRangeAt a.lo.hi 32 width isHi
      , lo := u32LimbRangeAt a.lo.lo 0 width isHi } }

structure CIDRv4Range where
  lo : Int
  hi : Int
  deriving Inhabited

structure CIDRv6Range where
  lo : IPNetAddr128
  hi : IPNetAddr128
  deriving Inhabited

-- IPAddr:92 CIDR.range
def cidrv4Range (c : CIDRv4) : CIDRv4Range :=
  let w := cidrSubnetWidth ipV4Size c.pre
  { lo := u32MaskRange c.addr.bits w false
  , hi := u32MaskRange c.addr.bits w true }

def cidrv6Range (c : CIDRv6) : CIDRv6Range :=
  let w := cidrSubnetWidth ipV6Size c.pre
  { lo := u128MaskRange c.addr.bits w false
  , hi := u128MaskRange c.addr.bits w true }

-- IPAddr:99 CIDR.inRange
def cidrv4InRange (c1 c2 : CIDRv4) : Bool :=
  let r1 := cidrv4Range c1
  let r2 := cidrv4Range c2
  r2.hi >= r1.hi && r1.lo >= r2.lo

def cidrv6InRange (c1 c2 : CIDRv6) : Bool :=
  let r1 := cidrv6Range c1
  let r2 := cidrv6Range c2
  u128Cmp r2.hi r1.hi >= 0 && u128Cmp r1.lo r2.lo >= 0

-- IPAddr:104 IPNet
inductive IPNet where
  | v4 (c : CIDRv4)
  | v6 (c : CIDRv6)
  deriving Inhabited

-- IPAddr:109 IPNet.isV4
def ipNetIsV4 : IPNet → Bool
  | .v4 _ => true
  | _ => false

-- IPAddr:114 IPNet.isV6
def ipNetIsV6 : IPNet → Bool
  | .v6 _ => true
  | _ => false

-- IPAddr:118 IPNet.inRange
def ipNetInRange : IPNet → IPNet → Bool
  | .v4 c1, .v4 c2 => cidrv4InRange c1 c2
  | .v6 c1, .v6 c2 => cidrv6InRange c1 c2
  | _, _ => false

-- IPAddr:123 LOOP_BACK_ADDRESS_V4
def loopBackAddressV4 : IPv4Addr := ipv4AddrMk 127 0 0 0

-- IPAddr:124 LOOP_BACK_ADDRESS_V6
def loopBackAddressV6 : IPv6Addr := ipv6AddrMk 0 0 0 0 0 0 0 1

-- IPAddr:125 LOOP_BACK_CIDR_V4
def loopBackCidrV4 : CIDRv4 := { addr := loopBackAddressV4, pre := ipNetPrefixOfNat ipV4Width 8 }

-- IPAddr:126 LOOP_BACK_CIDR_V6
def loopBackCidrV6 : CIDRv6 := { addr := loopBackAddressV6, pre := ipNetPrefixOfNat ipV6Width 128 }

-- IPAddr:128 MULTICAST_ADDRESS_V4
def multicastAddressV4 : IPv4Addr := ipv4AddrMk 224 0 0 0

-- IPAddr:129 MULTICAST_ADDRESS_V6
def multicastAddressV6 : IPv6Addr := ipv6AddrMk 65280 0 0 0 0 0 0 0

-- IPAddr:130 MULTICAST_CIDR_V4
def multicastCidrV4 : CIDRv4 := { addr := multicastAddressV4, pre := ipNetPrefixOfNat ipV4Width 4 }

-- IPAddr:131 MULTICAST_CIDR_V6
def multicastCidrV6 : CIDRv6 := { addr := multicastAddressV6, pre := ipNetPrefixOfNat ipV6Width 8 }

-- IPAddr:133 IPNet.isLoopback
def ipNetIsLoopback : IPNet → Bool
  | .v4 c => cidrv4InRange c loopBackCidrV4
  | .v6 c => cidrv6InRange c loopBackCidrV6

-- IPAddr:137 IPNet.isMulticast
def ipNetIsMulticast : IPNet → Bool
  | .v4 c => cidrv4InRange c multicastCidrV4
  | .v6 c => cidrv6InRange c multicastCidrV6

def ipStartsWithZeroOnly : List Char → Bool
  | ['0'] => true
  | '0' :: _ => false
  | _ => true

-- IPAddr:141 parsePrefixNat
def parsePrefixNat (cs : List Char) (digits size : Nat) : Option Nat :=
  let len := cs.length
  if len > 0 && len <= digits && ipStartsWithZeroOnly cs then
    extParseUnsignedNatSmallGo cs 0 size
  else none

-- IPAddr:149 parseNumV4
def parseNumV4 (cs : List Char) : Option Int :=
  let len := cs.length
  if len > 0 && len <= 3 && ipStartsWithZeroOnly cs then
    match extParseUnsignedNatSmallGo cs 0 255 with
    | none => none
    | some n => some (n : Int)
  else none

-- IPAddr:157 parseSegsV4
def parseSegsV4 (cs : List Char) : Option IPv4Addr :=
  match extCharsSplitCharGo cs '.' [] [] with
  | [s0, s1, s2, s3] =>
    match parseNumV4 s0, parseNumV4 s1, parseNumV4 s2, parseNumV4 s3 with
    | some a0, some a1, some a2, some a3 => some (ipv4AddrMk a0 a1 a2 a3)
    | _, _, _, _ => none
  | _ => none

-- IPAddr:167 parseIPv4Net
def parseIPv4Net (str : String) : Option IPNet :=
  match extSplitChar str '/' with
  | [csV4] =>
    match parseSegsV4 csV4 with
    | none => none
    | some v4 => some (.v4 { addr := v4, pre := ipNetPrefixOfNat ipV4Width ipV4Size })
  | [csV4, csPre] =>
    match parsePrefixNat csPre 2 ipV4Size, parseSegsV4 csV4 with
    | some pre, some v4 => some (.v4 { addr := v4, pre := ipNetPrefixOfNat ipV4Width pre })
    | _, _ => none
  | _ => none

-- IPAddr:179 isHexDigit
def ipIsHexDigit (c : Char) : Bool := extIsHexDigit c

-- IPAddr:182 toHexNat
def ipToHexNat (c : Char) : Nat :=
  let n := Char.toNat c
  if n >= 48 && n <= 57 then n - 48
  else if n >= 97 && n <= 102 then n - 87
  else if n >= 65 && n <= 70 then n - 55
  else n

def parseHexGo : List Char → Nat → Option Int
  | [], acc => if acc <= 65535 then some (acc : Int) else none
  | c :: cs, acc =>
    if !ipIsHexDigit c then none
    else parseHexGo cs (acc * 16 + ipToHexNat c)

-- IPAddr:191 parseNumV6
def parseNumV6 (cs : List Char) : Option Int :=
  let len := cs.length
  if len > 0 && len <= 4 then parseHexGo cs 0 else none

def parseNumV6ListGo : List (List Char) → List Int → Option (List Int)
  | [], acc => some acc.reverse
  | seg :: rest, acc =>
    match parseNumV6 seg with
    | none => none
    | some n => parseNumV6ListGo rest (n :: acc)

-- IPAddr:199 parseNumSegsV6
def parseNumSegsV6 (cs : List Char) : Option (List Int) :=
  if cs.isEmpty then some []
  else parseNumV6ListGo (extCharsSplitCharGo cs ':' [] []) []

def ipReplicateZeros : Nat → List Int → List Int
  | 0, acc => acc
  | n + 1, acc => ipReplicateZeros n (0 :: acc)

def ipSplitDoubleColonGo : List Char → List Char → List (List Char) → List (List Char)
  | [], cur, acc => (revChar cur :: acc).reverse
  | ':' :: ':' :: rest, cur, acc =>
    ipSplitDoubleColonGo rest [] (revChar cur :: acc)
  | c :: rest, cur, acc =>
    ipSplitDoubleColonGo rest (c :: cur) acc

-- IPAddr:204 parseSegsV6
def parseSegsV6 (cs : List Char) : Option IPv6Addr :=
  let segs? :=
    match ipSplitDoubleColonGo cs [] [] with
    | [s1] => parseNumSegsV6 s1
    | [s1, s2] =>
      match parseNumSegsV6 s1, parseNumSegsV6 s2 with
      | some ns1, some ns2 =>
        let len := ns1.length + ns2.length
        if len < 8 then some (ns1 ++ ipReplicateZeros (8 - len) ns2) else none
      | _, _ => none
    | _ => none
  match segs? with
  | some [a0, a1, a2, a3, a4, a5, a6, a7] =>
    some (ipv6AddrMk a0 a1 a2 a3 a4 a5 a6 a7)
  | _ => none

-- IPAddr:221 parseIPv6Net
def parseIPv6Net (str : String) : Option IPNet :=
  match extSplitChar str '/' with
  | [csV6] =>
    match parseSegsV6 csV6 with
    | none => none
    | some v6 => some (.v6 { addr := v6, pre := ipNetPrefixOfNat ipV6Width ipV6Size })
  | [csV6, csPre] =>
    match parsePrefixNat csPre 3 ipV6Size, parseSegsV6 csV6 with
    | some pre, some v6 => some (.v6 { addr := v6, pre := ipNetPrefixOfNat ipV6Width pre })
    | _, _ => none
  | _ => none

-- IPAddr:233 parse
def ipParse (str : String) : Option IPNet :=
  match parseIPv4Net str with
  | some res => some res
  | none => parseIPv6Net str

-- IPAddr:237 ip
def ip (str : String) : Option IPNet := ipParse str

-- IPAddr:244 IPNetPrefix.lt
def ipNetPrefixCmp (p1 p2 : IPNetPrefix) : Int :=
  natCmp (ipNetPrefixToNat p1) (ipNetPrefixToNat p2)

def ipNetPrefixLt (p1 p2 : IPNetPrefix) : Bool :=
  ipNetPrefixCmp p1 p2 < 0

-- IPAddr:253 CIDR.lt
def cidrv4Cmp (c1 c2 : CIDRv4) : Int :=
  let c := intCmp c1.addr.bits c2.addr.bits
  if c != 0 then c else ipNetPrefixCmp c1.pre c2.pre

def cidrv6Cmp (c1 c2 : CIDRv6) : Int :=
  let c := u128Cmp c1.addr.bits c2.addr.bits
  if c != 0 then c else ipNetPrefixCmp c1.pre c2.pre

def cidrv4Lt (c1 c2 : CIDRv4) : Bool := cidrv4Cmp c1 c2 < 0
def cidrv6Lt (c1 c2 : CIDRv6) : Bool := cidrv6Cmp c1 c2 < 0

-- IPAddr:262 IPNet.lt
def ipNetCmp : IPNet → IPNet → Int
  | .v4 _, .v6 _ => -1
  | .v6 _, .v4 _ => 1
  | .v4 c1, .v4 c2 => cidrv4Cmp c1 c2
  | .v6 c1, .v6 c2 => cidrv6Cmp c1 c2

def ipNetLt (a b : IPNet) : Bool := ipNetCmp a b < 0
def ipNetBeq (a b : IPNet) : Bool := ipNetCmp a b == 0

-- IPAddr:275 toHex
def ipHexDigitChar (n : Nat) : Char :=
  if n < 10 then Char.ofNat (48 + n) else Char.ofNat (87 + n)

def ipToHex (n : Nat) : String :=
  let m : Int := (n % 65536 : Nat)
  let a0 := ipHexDigitChar (Int.toNat (edivNonneg m 4096))
  let a1 := ipHexDigitChar (Int.toNat (edivNonneg (m % 4096) 256))
  let a2 := ipHexDigitChar (Int.toNat (edivNonneg (m % 256) 16))
  let a3 := ipHexDigitChar (Int.toNat (m % 16))
  String.mk [a0, a1, a2, a3]

end CedarSpec


-- Port of Cedar/Spec/Ext/Datetime.lean
-- Overflow-checked ISO-8601 datetime and duration parsing, proleptic Gregorian calendar,
-- and i64DivTrunc / i64ModTrunc arithmetic for toDate / toTime / Duration.to*.

namespace CedarSpec

-- Datetime:44 Datetime
structure Datetime where
  val : Int
  deriving Inhabited

-- Datetime:47 Datetime.lt
def datetimeLt (d1 d2 : Datetime) : Bool :=
  d1.val < d2.val

-- Datetime:50 Datetime.le
def datetimeLe (d1 d2 : Datetime) : Bool :=
  d1.val <= d2.val

def datetimeCmp (d1 d2 : Datetime) : Int :=
  intCmp d1.val d2.val

def datetimeBeq (d1 d2 : Datetime) : Bool :=
  d1.val == d2.val

-- Datetime:72 MAX_OFFSET_SECONDS
def maxOffsetSeconds : Nat := 86400

-- Datetime:80 datetime?
def datetime? (i : Int) : Option Datetime :=
  match i64OfInt? i with
  | none => none
  | some v => some { val := v }

-- Datetime:153 Duration
structure Duration where
  val : Int
  deriving Inhabited

-- Datetime:158 Duration.lt
def durationLt (d1 d2 : Duration) : Bool :=
  d1.val < d2.val

-- Datetime:161 Duration.le
def durationLe (d1 d2 : Duration) : Bool :=
  d1.val <= d2.val

def durationCmp (d1 d2 : Duration) : Int :=
  intCmp d1.val d2.val

def durationBeq (d1 d2 : Duration) : Bool :=
  d1.val == d2.val

-- Datetime:180 MILLISECONDS_PER_SECOND
def millisecondsPerSecond : Int := 1000

-- Datetime:182 MILLISECONDS_PER_MINUTE
def millisecondsPerMinute : Int := 60000

-- Datetime:184 MILLISECONDS_PER_HOUR
def millisecondsPerHour : Int := 3600000

-- Datetime:186 MILLISECONDS_PER_DAY
def millisecondsPerDay : Int := 86400000

-- Datetime:191 duration?
def duration? (i : Int) : Option Duration :=
  match i64OfInt? i with
  | none => none
  | some v => some { val := v }

-- Datetime:194 Duration.neg?
def durationNeg? (d : Duration) : Option Duration :=
  match i64Neg? d.val with
  | none => none
  | some v => some { val := v }

def dtDigit2 (c0 c1 : Char) : Option Int :=
  if extIsAsciiDigit c0 && extIsAsciiDigit c1 then
    some (extDigitVal c0 * 10 + extDigitVal c1)
  else none

def dtDigit3 (c0 c1 c2 : Char) : Option Int :=
  if extIsAsciiDigit c0 && extIsAsciiDigit c1 && extIsAsciiDigit c2 then
    some (extDigitVal c0 * 100 + extDigitVal c1 * 10 + extDigitVal c2)
  else none

def dtDigit4 (c0 c1 c2 c3 : Char) : Option Int :=
  if extIsAsciiDigit c0 && extIsAsciiDigit c1 && extIsAsciiDigit c2 && extIsAsciiDigit c3 then
    some (extDigitVal c0 * 1000 + extDigitVal c1 * 100 + extDigitVal c2 * 10 + extDigitVal c3)
  else none

def dtIsLeapYear (y : Int) : Bool :=
  (y % 4 == 0) && ((y % 100 != 0) || (y % 400 == 0))

def dtDaysInMonth (y m : Int) : Int :=
  if m == 2 then (if dtIsLeapYear y then 29 else 28)
  else if m == 4 || m == 6 || m == 9 || m == 11 then 30
  else 31

def dtDaysSinceUnixEpoch (y m d : Int) : Int :=
  let yShifted := y + 4000
  let y1 := if m <= 2 then yShifted - 1 else yShifted
  let era := edivNonneg y1 400
  let yoe := y1 - era * 400
  let mAdj := if m > 2 then m - 3 else m + 9
  let doy := edivNonneg (153 * mAdj + 2) 5 + d - 1
  let doe := yoe * 365 + edivNonneg yoe 4 - edivNonneg yoe 100 + doy
  era * 146097 + doe - 719468 - 1460970

structure DateTimeBase where
  daysSinceEpoch : Int
  hmsMs : Int
  deriving Inhabited

def dtParseYmd : List Char → Option DateTimeBase
  | [y0, y1, y2, y3, '-', m0, m1, '-', d0, d1] =>
    match dtDigit4 y0 y1 y2 y3, dtDigit2 m0 m1, dtDigit2 d0 d1 with
    | some y, some m, some d =>
      if m >= 1 && m <= 12 && d >= 1 && d <= dtDaysInMonth y m then
        some { daysSinceEpoch := dtDaysSinceUnixEpoch y m d, hmsMs := 0 }
      else none
    | _, _, _ => none
  | _ => none

-- Datetime:83 dateContainsLeapSeconds
def dateContainsLeapSeconds (cs : List Char) : Bool :=
  match cs with
  | _ :: _ :: _ :: _ :: '-' :: _ :: _ :: '-' :: _ :: _ :: 'T' :: _ :: _ :: ':' :: _ :: _ :: ':' :: '6' :: '0' :: _ => true
  | _ => false

-- Datetime:92 tzOffsetMinsLt60
def tzOffsetMinsLt60 (cs : List Char) : Bool :=
  if cs.length <= 10 then true
  else
    match cs.reverse with
    | 'Z' :: _ => true
    | d1 :: d0 :: _ =>
      match dtDigit2 d0 d1 with
      | some m => m < 60
      | none => false
    | _ => false

-- Datetime:109 checkOffsetLen
def checkOffsetLenSplitSign : List Char → Option Nat
  | [] => some 0
  | c :: rest =>
    if c == '+' || c == '-' then
      if extAllDigits rest then some rest.length else none
    else checkOffsetLenSplitSign rest

def checkOffsetLen (cs : List Char) : Bool :=
  match extCharsSplitCharGo cs 'T' [] [] with
  | [_] => true
  | [_, timeMsOffset] =>
    match checkOffsetLenSplitSign timeMsOffset with
    | some 0 => true
    | some n => n == 4
    | none => false
  | _ => false

def dtAssembleMs (base : DateTimeBase) (extraMs offsetSec : Int) : Option Datetime :=
  let total := base.daysSinceEpoch * millisecondsPerDay + base.hmsMs + extraMs - offsetSec * millisecondsPerSecond
  datetime? total

def dtParseHmsPrefix (cs : List Char) : Option DateTimeBase :=
  match cs with
  | [y0, y1, y2, y3, '-', m0, m1, '-', d0, d1, 'T', h0, h1, ':', mn0, mn1, ':', s0, s1] =>
    match dtDigit4 y0 y1 y2 y3, dtDigit2 m0 m1, dtDigit2 d0 d1, dtDigit2 h0 h1, dtDigit2 mn0 mn1, dtDigit2 s0 s1 with
    | some y, some m, some d, some hh, some mm, some ss =>
      if m >= 1 && m <= 12 && d >= 1 && d <= dtDaysInMonth y m && hh <= 23 && mm <= 59 && ss <= 59 then
        some
          { daysSinceEpoch := dtDaysSinceUnixEpoch y m d
          , hmsMs := ((hh * 60 + mm) * 60 + ss) * millisecondsPerSecond }
      else none
    | _, _, _, _, _, _ => none
  | _ => none

-- Datetime:74 DateOnly
def dtParseDateOnly (cs : List Char) : Option Datetime :=
  match dtParseYmd cs with
  | some base => dtAssembleMs base 0 0
  | none => none

-- Datetime:75 DateUTC
def dtParseDateUTC (cs : List Char) : Option Datetime :=
  match cs with
  | [y0, y1, y2, y3, '-', m0, m1, '-', d0, d1, 'T', h0, h1, ':', mn0, mn1, ':', s0, s1, 'Z'] =>
    match dtParseHmsPrefix [y0, y1, y2, y3, '-', m0, m1, '-', d0, d1, 'T', h0, h1, ':', mn0, mn1, ':', s0, s1] with
    | some base => dtAssembleMs base 0 0
    | none => none
  | _ => none

-- Datetime:76 DateUTCWithMillis
def dtParseDateUTCWithMillis (cs : List Char) : Option Datetime :=
  match cs with
  | [y0, y1, y2, y3, '-', m0, m1, '-', d0, d1, 'T', h0, h1, ':', mn0, mn1, ':', s0, s1, '.', f0, f1, f2, 'Z'] =>
    match dtParseHmsPrefix [y0, y1, y2, y3, '-', m0, m1, '-', d0, d1, 'T', h0, h1, ':', mn0, mn1, ':', s0, s1], dtDigit3 f0 f1 f2 with
    | some base, some ms => dtAssembleMs base ms 0
    | _, _ => none
  | _ => none

def dtParseTzOffsetSec (sign o0 o1 o2 o3 : Char) : Option Int :=
  if sign != '+' && sign != '-' then none
  else
    match dtDigit2 o0 o1, dtDigit2 o2 o3 with
    | some oh, some om =>
      if oh <= 23 && om <= 59 then
        let mag := oh * 3600 + om * 60
        if mag < (maxOffsetSeconds : Int) then
          some (if sign == '-' then 0 - mag else mag)
        else none
      else none
    | _, _ => none

-- Datetime:77 DateWithOffset
def dtParseDateWithOffset (cs : List Char) : Option Datetime :=
  match cs with
  | [y0, y1, y2, y3, '-', m0, m1, '-', d0, d1, 'T', h0, h1, ':', mn0, mn1, ':', s0, s1, sign, o0, o1, o2, o3] =>
    match dtParseHmsPrefix [y0, y1, y2, y3, '-', m0, m1, '-', d0, d1, 'T', h0, h1, ':', mn0, mn1, ':', s0, s1], dtParseTzOffsetSec sign o0 o1 o2 o3 with
    | some base, some offSec => dtAssembleMs base 0 offSec
    | _, _ => none
  | _ => none

-- Datetime:78 DateWithOffsetAndMillis
def dtParseDateWithOffsetAndMillis (cs : List Char) : Option Datetime :=
  match cs with
  | [y0, y1, y2, y3, '-', m0, m1, '-', d0, d1, 'T', h0, h1, ':', mn0, mn1, ':', s0, s1, '.', f0, f1, f2, sign, o0, o1, o2, o3] =>
    match dtParseHmsPrefix [y0, y1, y2, y3, '-', m0, m1, '-', d0, d1, 'T', h0, h1, ':', mn0, mn1, ':', s0, s1], dtDigit3 f0 f1 f2, dtParseTzOffsetSec sign o0 o1 o2 o3 with
    | some base, some ms, some offSec => dtAssembleMs base ms offSec
    | _, _, _ => none
  | _ => none

-- Datetime:119 parse
def datetimeParse (str : String) : Option Datetime :=
  let cs := String.toList str
  if dateContainsLeapSeconds cs then none
  else if !checkOffsetLen cs then none
  else if !tzOffsetMinsLt60 cs then none
  else
    let n := cs.length
    if n == 10 then dtParseDateOnly cs
    else if n == 20 then dtParseDateUTC cs
    else if n == 24 then
      match dtParseDateUTCWithMillis cs with
      | some d => some d
      | none => dtParseDateWithOffset cs
    else if n == 28 then dtParseDateWithOffsetAndMillis cs
    else none

-- Datetime:135 datetime
def datetime (str : String) : Option Datetime := datetimeParse str

-- Datetime:197 durationUnits?
def durationUnits? (n : Int) (suffix : String) : Option Int :=
  match i64OfInt? n with
  | none => none
  | some i =>
    if suffix == "ms" then some i
    else if suffix == "s" then i64Mul? i millisecondsPerSecond
    else if suffix == "m" then i64Mul? i millisecondsPerMinute
    else if suffix == "h" then i64Mul? i millisecondsPerHour
    else if suffix == "d" then i64Mul? i millisecondsPerDay
    else none

-- Datetime:209 unitsToMilliseconds
def unitsToMilliseconds (days hours minutes second milliseconds : Int) : Option Int :=
  match i64Mul? days millisecondsPerDay, i64Mul? hours millisecondsPerHour, i64Mul? minutes millisecondsPerMinute, i64Mul? second millisecondsPerSecond with
  | some dMs, some hMs, some mMs, some sMs =>
    match i64Add? dMs hMs with
    | none => none
    | some t1 =>
      match i64Add? t1 mMs with
      | none => none
      | some t2 =>
        match i64Add? t2 sMs with
        | none => none
        | some t3 => i64Add? t3 milliseconds
  | _, _, _, _ => none

-- Datetime:216 isNegativeDuration
structure NegDurSplit where
  isNeg : Bool
  restRev : List Char
  deriving Inhabited

def isNegativeDuration (str : String) : NegDurSplit :=
  match String.toList str with
  | '-' :: rest => { isNeg := true, restRev := revChar rest }
  | cs => { isNeg := false, restRev := revChar cs }

structure DurDigitsSplit where
  digits : List Char
  restRev : List Char
  deriving Inhabited

def durTakeRevDigitsGo : List Char → List Char → Option DurDigitsSplit
  | xs, acc =>
    match xs with
    | c :: rest =>
      if extIsAsciiDigit c then durTakeRevDigitsGo rest (c :: acc)
      else if acc.isEmpty then none
      else some { digits := acc, restRev := xs }
    | [] =>
      if acc.isEmpty then none
      else some { digits := acc, restRev := [] }

structure DurUnitStep where
  ms : Int
  restRev : List Char
  deriving Inhabited

def durStripRevSuffix : List Char → String → Option (List Char)
  | revCs, suffix =>
    if suffix == "ms" then
      match revCs with
      | 's' :: 'm' :: rest => some rest
      | _ => none
    else if suffix == "s" then
      match revCs with
      | 's' :: rest => some rest
      | _ => none
    else if suffix == "m" then
      match revCs with
      | 'm' :: rest => some rest
      | _ => none
    else if suffix == "h" then
      match revCs with
      | 'h' :: rest => some rest
      | _ => none
    else if suffix == "d" then
      match revCs with
      | 'd' :: rest => some rest
      | _ => none
    else none

def durUnitScale (suffix : String) : Int :=
  if suffix == "ms" then 1
  else if suffix == "s" then millisecondsPerSecond
  else if suffix == "m" then millisecondsPerMinute
  else if suffix == "h" then millisecondsPerHour
  else if suffix == "d" then millisecondsPerDay
  else 0

-- Datetime:221 parseUnit?
def parseUnit? (isNegative : Bool) (revCs : List Char) (suffix : String) : Option DurUnitStep :=
  match durStripRevSuffix revCs suffix with
  | none => some { ms := 0, restRev := revCs }
  | some afterSuffixRev =>
    match durTakeRevDigitsGo afterSuffixRev [] with
    | none => none
    | some sp =>
      let signed? :=
        if isNegative then extParseNegI64Go sp.digits 0
        else extParsePosI64Go sp.digits 0
      match signed? with
      | none => none
      | some n =>
        match durationUnits? n suffix with
        | none => none
        | some scaledMs => some { ms := scaledMs, restRev := sp.restRev }

-- Datetime:238 parseDuration?
def parseDuration? (isNegative : Bool) (revCs : List Char) : Option Duration :=
  if revCs.isEmpty then none
  else
    match parseUnit? isNegative revCs "ms" with
    | none => none
    | some uMs =>
      match parseUnit? isNegative uMs.restRev "s" with
      | none => none
      | some uS =>
        match parseUnit? isNegative uS.restRev "m" with
        | none => none
        | some uM =>
          match parseUnit? isNegative uM.restRev "h" with
          | none => none
          | some uH =>
            match parseUnit? isNegative uH.restRev "d" with
            | none => none
            | some uD =>
              if !uD.restRev.isEmpty then none
              else
                match i64Add? uD.ms uH.ms with
                | none => none
                | some t1 =>
                  match i64Add? t1 uM.ms with
                  | none => none
                  | some t2 =>
                    match i64Add? t2 uS.ms with
                    | none => none
                    | some t3 =>
                      match i64Add? t3 uMs.ms with
                      | none => none
                      | some total => duration? total

-- Datetime:249 Duration.parse
def durationParse (str : String) : Option Duration :=
  let sp := isNegativeDuration str
  parseDuration? sp.isNeg sp.restRev

-- Datetime:255 duration
def duration (str : String) : Option Duration :=
  durationParse str

-- Datetime:257 offset
def datetimeOffset (dt : Datetime) (dur : Duration) : Option Datetime :=
  match i64Add? dt.val dur.val with
  | none => none
  | some v => datetime? v

-- Datetime:260 durationSince
def datetimeDurationSince (dt other : Datetime) : Option Duration :=
  match i64Sub? dt.val other.val with
  | none => none
  | some v => duration? v

-- Datetime:263 toDate
def datetimeToDate (dt : Datetime) : Option Datetime :=
  let q := i64DivTrunc dt.val millisecondsPerDay
  let rem := i64ModTrunc dt.val millisecondsPerDay
  if dt.val >= 0 then
    match i64Mul? millisecondsPerDay q with
    | none => none
    | some v => datetime? v
  else if rem == 0 then
    some dt
  else
    match i64Sub? q 1 with
    | none => none
    | some q1 =>
      match i64Mul? q1 millisecondsPerDay with
      | none => none
      | some v => datetime? v

-- Datetime:271 toTime
def datetimeToTime (dt : Datetime) : Duration :=
  let rem := i64ModTrunc dt.val millisecondsPerDay
  if dt.val >= 0 then { val := rem }
  else if rem == 0 then { val := 0 }
  else { val := rem + millisecondsPerDay }

-- Datetime:280 Duration.toMilliseconds
def durationToMilliseconds (d : Duration) : Int := d.val

-- Datetime:283 Duration.toSeconds
def durationToSeconds (d : Duration) : Int := i64DivTrunc (durationToMilliseconds d) 1000

-- Datetime:286 Duration.toMinutes
def durationToMinutes (d : Duration) : Int := i64DivTrunc (durationToSeconds d) 60

-- Datetime:289 Duration.toHours
def durationToHours (d : Duration) : Int := i64DivTrunc (durationToMinutes d) 60

-- Datetime:292 Duration.toDays
def durationToDays (d : Duration) : Int := i64DivTrunc (durationToHours d) 24

end CedarSpec


-- Port of Cedar/Spec/Ext.lean

namespace CedarSpec

-- Ext:29 IPAddr
-- Represented by IPNet from ExtIPAddr.rsd

-- Ext:30 Duration
-- Represented by Duration from ExtDatetime.rsd

-- Ext:32 Ext
inductive Ext where
  | decimal (d : Decimal)
  | ipaddr (ip : IPNet)
  | datetime (dt : Datetime)
  | duration (dur : Duration)
  deriving Inhabited

-- Ext:39 Ext.lt
def extCmp : Ext → Ext → Int
  | .decimal d1, .decimal d2 => decimalCmp d1 d2
  | .ipaddr ip1, .ipaddr ip2 => ipNetCmp ip1 ip2
  | .datetime dt1, .datetime dt2 => datetimeCmp dt1 dt2
  | .duration du1, .duration du2 => durationCmp du1 du2
  | .decimal _, .ipaddr _ => -1
  | .decimal _, .datetime _ => -1
  | .decimal _, .duration _ => -1
  | .ipaddr _, .datetime _ => -1
  | .ipaddr _, .duration _ => -1
  | .datetime _, .duration _ => -1
  | .ipaddr _, .decimal _ => 1
  | .datetime _, .decimal _ => 1
  | .datetime _, .ipaddr _ => 1
  | .duration _, .decimal _ => 1
  | .duration _, .ipaddr _ => 1
  | .duration _, .datetime _ => 1

def extLt (e1 e2 : Ext) : Bool :=
  extCmp e1 e2 < 0

def extBeq (e1 e2 : Ext) : Bool :=
  extCmp e1 e2 == 0

end CedarSpec


-- Port of Cedar/Spec/Value.lean
-- absent: Result.as decValue decValueList decProdAttrValueList
-- Polymorphic Result.as monomorphized to concrete result extractors; Lean DecidableEq proof functions replaced by computable beq comparators.

namespace CedarSpec

-- Value:30 Error
inductive Error where
  | entityDoesNotExist
  | attrDoesNotExist
  | tagDoesNotExist
  | typeError
  | arithBoundsError
  | extensionError
  deriving Inhabited

def errorEq : Error → Error → Bool
  | .entityDoesNotExist, .entityDoesNotExist => true
  | .attrDoesNotExist, .attrDoesNotExist => true
  | .tagDoesNotExist, .tagDoesNotExist => true
  | .typeError, .typeError => true
  | .arithBoundsError, .arithBoundsError => true
  | .extensionError, .extensionError => true
  | _, _ => false

-- Value:40 Id
-- Value:42 Name
structure Name where
  id : String
  path : List String
  deriving Inhabited

-- Value:49 EntityType
def namePathCmp (a b : Name) : Int :=
  strListCmp (a.id :: a.path) (b.id :: b.path)

-- Value:226 Name.lt
def nameLt (a b : Name) : Bool :=
  namePathCmp a b < 0

def nameBeq (a b : Name) : Bool :=
  namePathCmp a b == 0

-- Value:54 EntityUID
structure EntityUID where
  ty : Name
  eid : String
  deriving Inhabited

def euidCmp (a b : EntityUID) : Int :=
  let c := namePathCmp a.ty b.ty
  if c != 0 then c else strCmp a.eid b.eid

-- Value:235 EntityUID.lt
def euidLt (a b : EntityUID) : Bool :=
  euidCmp a b < 0

def euidBeq (a b : EntityUID) : Bool :=
  euidCmp a b == 0

structure EntityUIDSet where
  elts : List EntityUID
  deriving Inhabited

def euidSetEmpty : EntityUIDSet :=
  { elts := [] }

def euidSetSingleton (u : EntityUID) : EntityUIDSet :=
  { elts := [u] }

def euidListInsertRev : List EntityUID → EntityUID → List EntityUID → List EntityUID
  | [], x, revAcc => revAcc.reverse ++ [x]
  | y :: ys, x, revAcc =>
    let c := euidCmp x y
    if c == 0 then revAcc.reverse ++ (y :: ys)
    else if c < 0 then revAcc.reverse ++ (x :: y :: ys)
    else euidListInsertRev ys x (y :: revAcc)

def euidListCanonGo : List EntityUID → List EntityUID → List EntityUID
  | [], acc => acc
  | x :: xs, acc => euidListCanonGo xs (euidListInsertRev acc x [])

def euidSetMake (xs : List EntityUID) : EntityUIDSet :=
  { elts := euidListCanonGo xs [] }

def euidListContains : List EntityUID → EntityUID → Bool
  | [], _ => false
  | x :: xs, target =>
    let c := euidCmp target x
    if c == 0 then true
    else if c < 0 then false
    else euidListContains xs target

def euidSetContains (s : EntityUIDSet) (u : EntityUID) : Bool :=
  euidListContains s.elts u

partial def euidListMergeRev : List EntityUID → List EntityUID → List EntityUID → List EntityUID
  | [], ys, acc => acc.reverse ++ ys
  | xs, [], acc => acc.reverse ++ xs
  | x :: xs, y :: ys, acc =>
    let c := euidCmp x y
    if c < 0 then euidListMergeRev xs (y :: ys) (x :: acc)
    else if c > 0 then euidListMergeRev (x :: xs) ys (y :: acc)
    else euidListMergeRev xs ys (x :: acc)

def euidSetUnion (s1 s2 : EntityUIDSet) : EntityUIDSet :=
  { elts := euidListMergeRev s1.elts s2.elts [] }

def euidListSubset : List EntityUID → List EntityUID → Bool
  | [], _ => true
  | x :: xs, ys => euidListContains ys x && euidListSubset xs ys

def euidSetSubset (s1 s2 : EntityUIDSet) : Bool :=
  euidListSubset s1.elts s2.elts

def euidListIntersects : List EntityUID → List EntityUID → Bool
  | [], _ => false
  | x :: xs, ys => euidListContains ys x || euidListIntersects xs ys

def euidSetIntersects (s1 s2 : EntityUIDSet) : Bool :=
  euidListIntersects s1.elts s2.elts

def euidListEq : List EntityUID → List EntityUID → Bool
  | [], [] => true
  | x :: xs, y :: ys => euidBeq x y && euidListEq xs ys
  | _, _ => false

def euidSetBeq (s1 s2 : EntityUIDSet) : Bool :=
  euidListEq s1.elts s2.elts

-- Value:61 Prim
inductive Prim where
  | bool (b : Bool)
  | int (i : Int)
  | string (s : String)
  | entityUID (uid : EntityUID)
  deriving Inhabited

def primCmp : Prim → Prim → Int
  | .bool b1, .bool b2 => boolCmp b1 b2
  | .int i1, .int i2 => intCmp i1 i2
  | .string s1, .string s2 => strCmp s1 s2
  | .entityUID u1, .entityUID u2 => euidCmp u1 u2
  | .bool _, .int _ => -1
  | .bool _, .string _ => -1
  | .bool _, .entityUID _ => -1
  | .int _, .string _ => -1
  | .int _, .entityUID _ => -1
  | .string _, .entityUID _ => -1
  | .int _, .bool _ => 1
  | .string _, .bool _ => 1
  | .string _, .int _ => 1
  | .entityUID _, .bool _ => 1
  | .entityUID _, .int _ => 1
  | .entityUID _, .string _ => 1

-- Value:244 Prim.lt
def primLt (a b : Prim) : Bool :=
  primCmp a b < 0

def primBeq (a b : Prim) : Bool :=
  primCmp a b == 0

def valPackU64 (u : U64Limbs) : Int :=
  let hiSigned := if u.hi >= 2147483648 then u.hi - u32Mod else u.hi
  hiSigned * u32Mod + u.lo

def valUnpackU64 (signed : Int) : U64Limbs :=
  let lo := signed % u32Mod
  let hiSigned := (signed - lo) / u32Mod
  let hi := if hiSigned < 0 then hiSigned + u32Mod else hiSigned
  { hi := hi, lo := lo }

def valPackPrefix (p : IPNetPrefix) : Int :=
  match p.pre? with
  | none => -1
  | some n => (n : Int)

def valUnpackPrefix (size : Nat) (n : Int) : IPNetPrefix :=
  if n < 0 then { size := size, pre? := none }
  else { size := size, pre? := some (Int.toNat n) }

inductive ValStrList where
  | nil
  | cons (hd : String) (tl : ValStrList)
  deriving Inhabited

def valStrListFromList : List String → ValStrList
  | [] => .nil
  | s :: rest => .cons s (valStrListFromList rest)

def valStrListToListGo : ValStrList → List String → List String
  | .nil, acc => acc.reverse
  | .cons s rest, acc => valStrListToListGo rest (s :: acc)

def valStrListToList (xs : ValStrList) : List String :=
  valStrListToListGo xs []

def valStrListOfEuid (u : EntityUID) : ValStrList :=
  .cons u.eid (.cons u.ty.id (valStrListFromList u.ty.path))

def valEuidOfStrList (xs : ValStrList) : EntityUID :=
  match xs with
  | .cons eid rest =>
    match rest with
    | .cons tid pathVs => { ty := { id := tid, path := valStrListToList pathVs }, eid := eid }
    | .nil => { ty := { id := "", path := [] }, eid := "" }
  | .nil => { ty := { id := "", path := [] }, eid := "" }

-- Value:67 Attr
-- Value:69 Value
mutual
inductive Value where
  | boolVal (b : Bool)
  | intVal (i : Int)
  | strVal (s : String)
  | euidVal (strs : ValStrList)
  | decimalVal (val : Int)
  | ipv4Val (addr pre : Int)
  | ipv6Val (wHi wLo pre : Int)
  | datetimeVal (val : Int)
  | durationVal (val : Int)
  | setVal (elts : ValueList)
  | recordVal (kvs : AttrValueList)
  deriving Inhabited

inductive ValueList where
  | nil
  | cons (hd : Value) (tl : ValueList)
  deriving Inhabited

inductive AttrValueList where
  | nil
  | cons (key : String) (val : Value) (tl : AttrValueList)
  deriving Inhabited
end

structure ValueSet where
  elts : ValueList
  deriving Inhabited

structure AttrValueBinding where
  key : String
  val : Value
  deriving Inhabited

structure AttrValueMap where
  kvs : AttrValueList
  deriving Inhabited

def valueOfPrim : Prim → Value
  | .bool b => .boolVal b
  | .int i => .intVal i
  | .string s => .strVal s
  | .entityUID u => .euidVal (valStrListOfEuid u)

def valueOfIPNet : IPNet → Value
  | .v4 c => .ipv4Val c.addr.bits (valPackPrefix c.pre)
  | .v6 c =>
    .ipv6Val (valPackU64 c.addr.bits.hi) (valPackU64 c.addr.bits.lo) (valPackPrefix c.pre)

def valueOfExt : Ext → Value
  | .decimal d => .decimalVal d.val
  | .ipaddr ipn => valueOfIPNet ipn
  | .datetime dt => .datetimeVal dt.val
  | .duration dur => .durationVal dur.val

def valueOfSet (s : ValueSet) : Value := .setVal s.elts
def valueOfRecord (m : AttrValueMap) : Value := .recordVal m.kvs

def valueToExt? : Value → Option Ext
  | .decimalVal v => some (.decimal { val := v })
  | .ipv4Val addr pre =>
    some (.ipaddr (.v4 { addr := { bits := addr }, pre := valUnpackPrefix ipV4Size pre }))
  | .ipv6Val wHi wLo pre =>
    some (.ipaddr (.v6
      { addr := { bits := { hi := valUnpackU64 wHi, lo := valUnpackU64 wLo } }
      , pre := valUnpackPrefix ipV6Size pre }))
  | .datetimeVal v => some (.datetime { val := v })
  | .durationVal v => some (.duration { val := v })
  | _ => none

-- Value:38 Result
inductive ValueResult where
  | ok (v : Value)
  | error (e : Error)
  deriving Inhabited

inductive BoolResult where
  | ok (b : Bool)
  | error (e : Error)
  deriving Inhabited

inductive IntResult where
  | ok (i : Int)
  | error (e : Error)
  deriving Inhabited

inductive StringResult where
  | ok (s : String)
  | error (e : Error)
  deriving Inhabited

inductive EntityUIDResult where
  | ok (u : EntityUID)
  | error (e : Error)
  deriving Inhabited

inductive ValueSetResult where
  | ok (s : ValueSet)
  | error (e : Error)
  deriving Inhabited

inductive AttrValueMapResult where
  | ok (m : AttrValueMap)
  | error (e : Error)
  deriving Inhabited

inductive ValueListResult where
  | ok (vs : List Value)
  | error (e : Error)
  deriving Inhabited

inductive EntityUIDListResult where
  | ok (us : List EntityUID)
  | error (e : Error)
  deriving Inhabited

inductive EntityUIDSetResult where
  | ok (s : EntityUIDSet)
  | error (e : Error)
  deriving Inhabited

-- Value:88 Value.asEntityUID
def valueAsEntityUID : Value → EntityUIDResult
  | .euidVal xs => .ok (valEuidOfStrList xs)
  | _ => .error .typeError

-- Value:93 Value.asSet
def valueAsSet : Value → ValueSetResult
  | .setVal s => .ok { elts := s }
  | _ => .error .typeError

-- Value:98 Value.asBool
def valueAsBool : Value → BoolResult
  | .boolVal b => .ok b
  | _ => .error .typeError

-- Value:103 Value.asString
def valueAsString : Value → StringResult
  | .strVal s => .ok s
  | _ => .error .typeError

-- Value:108 Value.asInt
def valueAsInt : Value → IntResult
  | .intVal i => .ok i
  | _ => .error .typeError

def valueListToStdGo : ValueList → List Value → List Value
  | .nil, acc => acc.reverse
  | .cons v vs, acc => valueListToStdGo vs (v :: acc)

def valueListFromStdRev : List Value → ValueList → ValueList
  | [], acc => acc
  | v :: vs, acc => valueListFromStdRev vs (.cons v acc)

def valueListFromStd (vs : List Value) : ValueList :=
  valueListFromStdRev vs.reverse .nil

def valueListAppendRev : List Value → ValueList → ValueList
  | [], acc => acc
  | v :: vs, acc => valueListAppendRev vs (.cons v acc)

def valueListRevGo : ValueList → List Value → ValueList
  | .nil, acc => valueListAppendRev acc .nil
  | .cons v vs, acc => valueListRevGo vs (v :: acc)

def attrListRevGo : AttrValueList → List AttrValueBinding → AttrValueList → AttrValueList
  | .nil, [], acc => acc
  | .nil, b :: bs, acc => attrListRevGo .nil bs (.cons b.key b.val acc)
  | .cons k v rest, stk, acc => attrListRevGo rest ({ key := k, val := v } :: stk) acc

def valueListRank : Value → Int
  | .boolVal _ => 0
  | .intVal _ => 1
  | .strVal _ => 2
  | .euidVal _ => 3
  | .setVal _ => 4
  | .recordVal _ => 5
  | .decimalVal _ => 6
  | .ipv4Val _ _ => 7
  | .ipv6Val _ _ _ => 8
  | .datetimeVal _ => 9
  | .durationVal _ => 10

-- Value:264 Value.lt
-- Value:283 Values.lt
-- Value:290 ValueAttrs.lt
mutual
partial def valueCmp (v1 v2 : Value) : Int :=
  let r1 := valueListRank v1
  let r2 := valueListRank v2
  if r1 != r2 then intCmp r1 r2
  else if r1 >= 6 then
    match valueToExt? v1 with
    | some e1 =>
      match valueToExt? v2 with
      | some e2 => extCmp e1 e2
      | none => 0
    | none => 0
  else
    match v1, v2 with
    | .boolVal a, .boolVal b => boolCmp a b
    | .intVal a, .intVal b => intCmp a b
    | .strVal a, .strVal b => strCmp a b
    | .euidVal a, .euidVal b => euidCmp (valEuidOfStrList a) (valEuidOfStrList b)
    | .setVal a, .setVal b => valueListCmp a b
    | .recordVal a, .recordVal b => attrBindListCmp a b
    | _, _ => 0

partial def valueListCmp : ValueList → ValueList → Int
  | .nil, .nil => 0
  | .nil, .cons _ _ => -1
  | .cons _ _, .nil => 1
  | .cons v1 vs1, .cons v2 vs2 =>
    let c := valueCmp v1 v2
    if c != 0 then c else valueListCmp vs1 vs2

partial def attrBindListCmp : AttrValueList → AttrValueList → Int
  | .nil, .nil => 0
  | .nil, .cons _ _ _ => -1
  | .cons _ _ _, .nil => 1
  | .cons k1 v1 bs1, .cons k2 v2 bs2 =>
    let ck := strCmp k1 k2
    if ck != 0 then ck
    else
      let cv := valueCmp v1 v2
      if cv != 0 then cv else attrBindListCmp bs1 bs2
end

def valueLt (v1 v2 : Value) : Bool := valueCmp v1 v2 < 0
def valueBeq (v1 v2 : Value) : Bool := valueCmp v1 v2 == 0
def valuesLt (vs1 vs2 : List Value) : Bool := valueListCmp (valueListFromStd vs1) (valueListFromStd vs2) < 0

def valueAttrsFromStdGo : List AttrValueBinding → AttrValueList → AttrValueList
  | [], acc => acc
  | b :: bs, acc => valueAttrsFromStdGo bs (.cons b.key b.val acc)

def valueAttrsLt (avs1 avs2 : List AttrValueBinding) : Bool :=
  attrBindListCmp (valueAttrsFromStdGo avs1.reverse .nil) (valueAttrsFromStdGo avs2.reverse .nil) < 0

def valueListInsertGo : ValueList → Value → List Value → ValueList
  | .nil, x, revAcc => valueListAppendRev revAcc (.cons x .nil)
  | .cons y ys, x, revAcc =>
    let c := valueCmp x y
    if c == 0 then valueListAppendRev revAcc (.cons y ys)
    else if c < 0 then valueListAppendRev revAcc (.cons x (.cons y ys))
    else valueListInsertGo ys x (y :: revAcc)

def valueListCanonStdGo : List Value → ValueList → ValueList
  | [], acc => acc
  | x :: xs, acc => valueListCanonStdGo xs (valueListInsertGo acc x [])

def valueSetEmpty : ValueSet := { elts := .nil }

def valueSetMake (vs : List Value) : ValueSet :=
  { elts := valueListCanonStdGo vs .nil }

def valueSetIsEmpty (s : ValueSet) : Bool :=
  match s.elts with
  | .nil => true
  | .cons _ _ => false

def valueListContains : ValueList → Value → Bool
  | .nil, _ => false
  | .cons x xs, target =>
    let c := valueCmp target x
    if c == 0 then true
    else if c < 0 then false
    else valueListContains xs target

def valueSetContains (s : ValueSet) (v : Value) : Bool :=
  valueListContains s.elts v

def valueListSubset : ValueList → ValueList → Bool
  | .nil, _ => true
  | .cons x xs, ys => valueListContains ys x && valueListSubset xs ys

def valueSetSubset (s1 s2 : ValueSet) : Bool :=
  valueListSubset s1.elts s2.elts

def valueListIntersects : ValueList → ValueList → Bool
  | .nil, _ => false
  | .cons x xs, ys => valueListContains ys x || valueListIntersects xs ys

def valueSetIntersects (s1 s2 : ValueSet) : Bool :=
  valueListIntersects s1.elts s2.elts

partial def valueListMergeRev : ValueList → ValueList → List Value → ValueList
  | .nil, ys, revAcc => valueListAppendRev revAcc ys
  | xs, .nil, revAcc => valueListAppendRev revAcc xs
  | .cons x xs, .cons y ys, revAcc =>
    let c := valueCmp x y
    if c < 0 then valueListMergeRev xs (.cons y ys) (x :: revAcc)
    else if c > 0 then valueListMergeRev (.cons x xs) ys (y :: revAcc)
    else valueListMergeRev xs ys (x :: revAcc)

def valueSetUnion (s1 s2 : ValueSet) : ValueSet :=
  { elts := valueListMergeRev s1.elts s2.elts [] }

def valueListMapAsEntityUIDGo : ValueList → List EntityUID → EntityUIDListResult
  | .nil, acc => .ok acc.reverse
  | .cons v vs, acc =>
    match valueAsEntityUID v with
    | .error e => .error e
    | .ok u => valueListMapAsEntityUIDGo vs (u :: acc)

def valueSetAsEntityUIDs (s : ValueSet) : EntityUIDListResult :=
  valueListMapAsEntityUIDGo s.elts []

def attrListAppendRev : List AttrValueBinding → AttrValueList → AttrValueList
  | [], acc => acc
  | b :: bs, acc => attrListAppendRev bs (.cons b.key b.val acc)

def attrBindInsertGo : AttrValueList → AttrValueBinding → List AttrValueBinding → AttrValueList
  | .nil, x, revAcc => attrListAppendRev revAcc (.cons x.key x.val .nil)
  | .cons ky vy ys, x, revAcc =>
    let c := strCmp x.key ky
    if c == 0 then attrListAppendRev revAcc (.cons ky vy ys)
    else if c < 0 then attrListAppendRev revAcc (.cons x.key x.val (.cons ky vy ys))
    else attrBindInsertGo ys x ({ key := ky, val := vy } :: revAcc)

def attrBindCanonGo : List AttrValueBinding → AttrValueList → AttrValueList
  | [], acc => acc
  | x :: xs, acc => attrBindCanonGo xs (attrBindInsertGo acc x [])

def attrMapEmpty : AttrValueMap := { kvs := .nil }

def attrMapMake (kvs : List AttrValueBinding) : AttrValueMap :=
  { kvs := attrBindCanonGo kvs .nil }

def attrListFind? : AttrValueList → String → Option Value
  | .nil, _ => none
  | .cons ky vy bs, k =>
    let c := strCmp k ky
    if c == 0 then some vy
    else if c < 0 then none
    else attrListFind? bs k

def attrMapFind? (m : AttrValueMap) (k : String) : Option Value :=
  attrListFind? m.kvs k

def attrMapContains (m : AttrValueMap) (k : String) : Bool :=
  match attrMapFind? m k with
  | some _ => true
  | none => false

def attrMapFindOrErr (m : AttrValueMap) (k : String) (e : Error) : ValueResult :=
  match attrMapFind? m k with
  | some v => .ok v
  | none => .error e

end CedarSpec


-- Port of Cedar/Spec/Entities.lean
-- Entity store with sorted canonical lookup (`euidCmp`).

namespace CedarSpec

-- Entities:31 Tag
-- Tag is represented as String (`Attr`).

-- Entities:33 EntityData
structure EntityData where
  attrs : AttrValueMap
  ancestors : EntityUIDSet
  tags : AttrValueMap
  deriving Inhabited

structure EntityEntry where
  uid : EntityUID
  data : EntityData
  deriving Inhabited

-- Entities:38 Entities
structure Entities where
  entries : List EntityEntry
  deriving Inhabited

def revAppendEnt (xs acc : List EntityEntry) : List EntityEntry :=
  match xs with
  | [] => acc
  | x :: rest => revAppendEnt rest (x :: acc)

partial def entMergeRev (xs ys acc : List EntityEntry) : List EntityEntry :=
  match xs, ys with
  | [], _ => revAppendEnt acc ys
  | _, [] => revAppendEnt acc xs
  | x :: xr, y :: yr =>
    let c := euidCmp x.uid y.uid
    if c < 0 then entMergeRev xr ys (x :: acc)
    else if c > 0 then entMergeRev xs yr (y :: acc)
    else entMergeRev xr yr (x :: acc)

def entRunsGo (xs : List EntityEntry) (acc : List (List EntityEntry)) : List (List EntityEntry) :=
  match xs with
  | [] => acc
  | x :: xr => entRunsGo xr ([x] :: acc)

def entRevRuns (rs acc : List (List EntityEntry)) : List (List EntityEntry) :=
  match rs with
  | [] => acc
  | r :: rest => entRevRuns rest (r :: acc)

def entMergePairs (rs acc : List (List EntityEntry)) : List (List EntityEntry) :=
  match rs with
  | [] => entRevRuns acc []
  | [r] => entRevRuns (r :: acc) []
  | r1 :: r2 :: rest => entMergePairs rest (entMergeRev r1 r2 [] :: acc)

partial def entMergeLoop (rs : List (List EntityEntry)) : List EntityEntry :=
  match rs with
  | [] => []
  | [r] => r
  | _ => entMergeLoop (entMergePairs rs [])

def entitiesMake (xs : List EntityEntry) : Entities :=
  { entries := entMergeLoop (entRevRuns (entRunsGo xs []) []) }

def entitiesEmpty : Entities :=
  { entries := [] }

def entListFind? : List EntityEntry → EntityUID → Option EntityData
  | [], _ => none
  | e :: rest, uid =>
    let c := euidCmp uid e.uid
    if c == 0 then some e.data
    else if c < 0 then none
    else entListFind? rest uid

def entitiesFind? (es : Entities) (uid : EntityUID) : Option EntityData :=
  entListFind? es.entries uid

def entitiesContains (es : Entities) (uid : EntityUID) : Bool :=
  match entitiesFind? es uid with
  | some _ => true
  | none => false

-- Entities:41 Entities.ancestors
def entitiesAncestors (es : Entities) (uid : EntityUID) : EntityUIDSetResult :=
  match entitiesFind? es uid with
  | some d => .ok d.ancestors
  | none => .error .entityDoesNotExist

-- Entities:46 Entities.ancestorsOrEmpty
def entitiesAncestorsOrEmpty (es : Entities) (uid : EntityUID) : EntityUIDSet :=
  match entitiesFind? es uid with
  | some d => d.ancestors
  | none => euidSetEmpty

-- Entities:52 Entities.attrs
def entitiesAttrs (es : Entities) (uid : EntityUID) : AttrValueMapResult :=
  match entitiesFind? es uid with
  | some d => .ok d.attrs
  | none => .error .entityDoesNotExist

-- Entities:57 Entities.attrsOrEmpty
def entitiesAttrsOrEmpty (es : Entities) (uid : EntityUID) : AttrValueMap :=
  match entitiesFind? es uid with
  | some d => d.attrs
  | none => attrMapEmpty

-- Entities:63 Entities.tags
def entitiesTags (es : Entities) (uid : EntityUID) : AttrValueMapResult :=
  match entitiesFind? es uid with
  | some d => .ok d.tags
  | none => .error .entityDoesNotExist

-- Entities:68 Entities.tagsOrEmpty
def entitiesTagsOrEmpty (es : Entities) (uid : EntityUID) : AttrValueMap :=
  match entitiesFind? es uid with
  | some d => d.tags
  | none => attrMapEmpty

end CedarSpec


-- Port of Cedar/Spec/ExtFun.lean
-- Extension function enum (0-arg constructors so flatEnum holds in Expr) and dispatch.

namespace CedarSpec

-- ExtFun:30 ExtFun
inductive ExtFun where
  | decimal
  | lessThan
  | lessThanOrEqual
  | greaterThan
  | greaterThanOrEqual
  | ip
  | isIpv4
  | isIpv6
  | isLoopback
  | isMulticast
  | isInRange
  | datetime
  | duration
  | offset
  | durationSince
  | toDate
  | toTime
  | toMilliseconds
  | toSeconds
  | toMinutes
  | toHours
  | toDays
  deriving Inhabited

-- ExtFun:55 res
def extResDecimal : Option Decimal → ValueResult
  | some d => .ok (valueOfExt (.decimal d))
  | none => .error .extensionError

def extResIPNet : Option IPNet → ValueResult
  | some a => .ok (valueOfExt (.ipaddr a))
  | none => .error .extensionError

def extResDatetime : Option Datetime → ValueResult
  | some dt => .ok (valueOfExt (.datetime dt))
  | none => .error .extensionError

def extResDuration : Option Duration → ValueResult
  | some du => .ok (valueOfExt (.duration du))
  | none => .error .extensionError

def extCall1 (xfn : ExtFun) (v1 : Value) : ValueResult :=
  match xfn with
  | .decimal =>
    match v1 with
    | .strVal s => extResDecimal (decimal s)
    | _ => .error .typeError
  | .ip =>
    match v1 with
    | .strVal s => extResIPNet (ip s)
    | _ => .error .typeError
  | .isIpv4 =>
    match valueToExt? v1 with
    | some (.ipaddr a) => .ok (.boolVal (ipNetIsV4 a))
    | _ => .error .typeError
  | .isIpv6 =>
    match valueToExt? v1 with
    | some (.ipaddr a) => .ok (.boolVal (ipNetIsV6 a))
    | _ => .error .typeError
  | .isLoopback =>
    match valueToExt? v1 with
    | some (.ipaddr a) => .ok (.boolVal (ipNetIsLoopback a))
    | _ => .error .typeError
  | .isMulticast =>
    match valueToExt? v1 with
    | some (.ipaddr a) => .ok (.boolVal (ipNetIsMulticast a))
    | _ => .error .typeError
  | .datetime =>
    match v1 with
    | .strVal s => extResDatetime (datetimeParse s)
    | _ => .error .typeError
  | .duration =>
    match v1 with
    | .strVal s => extResDuration (durationParse s)
    | _ => .error .typeError
  | .toDate =>
    match v1 with
    | .datetimeVal v => extResDatetime (datetimeToDate { val := v })
    | _ => .error .typeError
  | .toTime =>
    match v1 with
    | .datetimeVal v => .ok (.durationVal (datetimeToTime { val := v }).val)
    | _ => .error .typeError
  | .toMilliseconds =>
    match v1 with
    | .durationVal v => .ok (.intVal (durationToMilliseconds { val := v }))
    | _ => .error .typeError
  | .toSeconds =>
    match v1 with
    | .durationVal v => .ok (.intVal (durationToSeconds { val := v }))
    | _ => .error .typeError
  | .toMinutes =>
    match v1 with
    | .durationVal v => .ok (.intVal (durationToMinutes { val := v }))
    | _ => .error .typeError
  | .toHours =>
    match v1 with
    | .durationVal v => .ok (.intVal (durationToHours { val := v }))
    | _ => .error .typeError
  | .toDays =>
    match v1 with
    | .durationVal v => .ok (.intVal (durationToDays { val := v }))
    | _ => .error .typeError
  | _ => .error .typeError

def extCall2 (xfn : ExtFun) (v1 v2 : Value) : ValueResult :=
  match xfn with
  | .lessThan =>
    match v1, v2 with
    | .decimalVal d1, .decimalVal d2 => .ok (.boolVal (d1 < d2))
    | _, _ => .error .typeError
  | .lessThanOrEqual =>
    match v1, v2 with
    | .decimalVal d1, .decimalVal d2 => .ok (.boolVal (d1 <= d2))
    | _, _ => .error .typeError
  | .greaterThan =>
    match v1, v2 with
    | .decimalVal d1, .decimalVal d2 => .ok (.boolVal (d1 > d2))
    | _, _ => .error .typeError
  | .greaterThanOrEqual =>
    match v1, v2 with
    | .decimalVal d1, .decimalVal d2 => .ok (.boolVal (d1 >= d2))
    | _, _ => .error .typeError
  | .isInRange =>
    match valueToExt? v1, valueToExt? v2 with
    | some (.ipaddr a1), some (.ipaddr a2) => .ok (.boolVal (ipNetInRange a1 a2))
    | _, _ => .error .typeError
  | .offset =>
    match v1, v2 with
    | .datetimeVal dt, .durationVal dur => extResDatetime (datetimeOffset { val := dt } { val := dur })
    | _, _ => .error .typeError
  | .durationSince =>
    match v1, v2 with
    | .datetimeVal d1, .datetimeVal d2 => extResDuration (datetimeDurationSince { val := d1 } { val := d2 })
    | _, _ => .error .typeError
  | _ => .error .typeError

-- ExtFun:60 call
def extFunCall (xfn : ExtFun) (args : List Value) : ValueResult :=
  match args with
  | [v1] => extCall1 xfn v1
  | [v1, v2] => extCall2 xfn v1 v2
  | _ => .error .typeError

end CedarSpec


-- Port of Cedar/Spec/Wildcard.lean
-- absent: Cache CacheM wildcardMatchIdx
-- Monadic StateM HashMap cache replaced by bottom-up boolean-row DP over pattern.reverse in O(|P| * |S|) time.

namespace CedarSpec

-- Wildcard:25 PatElem
inductive PatElem where
  | star
  | justChar (c : Char)
  deriving Inhabited

-- Wildcard:33 PatElem.lt
def patElemCmp : PatElem → PatElem → Int
  | .star, .star => 0
  | .star, .justChar _ => -1
  | .justChar _, .star => 1
  | .justChar c1, .justChar c2 => charCmp c1 c2

def patElemLt (a b : PatElem) : Bool :=
  patElemCmp a b < 0

def patElemBeq (a b : PatElem) : Bool :=
  patElemCmp a b == 0

-- Wildcard:44 Pattern
def patternLength (p : List PatElem) : Nat := p.length

-- Wildcard:46 charMatch
def charMatch (textChar : Char) : PatElem → Bool
  | .justChar c => textChar == c
  | .star => false

-- Wildcard:50 wildcard
def patIsWildcard : PatElem → Bool
  | .star => true
  | .justChar _ => false

def wcInitRev : Nat → List Bool → List Bool
  | 0, acc => true :: acc
  | n + 1, acc => wcInitRev n (false :: acc)

def wcRowStarGo : List Bool → Bool → List Bool → List Bool
  | [], _, acc => acc.reverse
  | o :: os, rightVal, acc =>
    let cur := o || rightVal
    wcRowStarGo os cur (cur :: acc)

def wcRowCharGo : List Char → List Bool → Char → Bool → List Bool → List Bool
  | [], _, _, _, acc => acc.reverse
  | _ :: _, [], _, _, acc => acc.reverse
  | ch :: chs, o :: os, target, rightOld, acc =>
    let cur := (ch == target) && rightOld
    wcRowCharGo chs os target o (cur :: acc)

def wcStepRev (textRev : List Char) (oldRev : List Bool) (pe : PatElem) : List Bool :=
  match pe with
  | .star =>
    match oldRev with
    | [] => []
    | oldN :: oldRest => wcRowStarGo oldRest oldN [oldN]
  | .justChar c =>
    match oldRev with
    | [] => []
    | oldN :: oldRest => wcRowCharGo textRev oldRest c oldN [false]

def wcRunRev (textRev : List Char) : List PatElem → List Bool → List Bool
  | [], rowRev => rowRev
  | pe :: pesRev, rowRev => wcRunRev textRev pesRev (wcStepRev textRev rowRev pe)

def wcLastBool : List Bool → Bool
  | [] => false
  | [b] => b
  | _ :: bs => wcLastBool bs

-- Wildcard:82 wildcardMatch
def wildcardMatch (text : String) (pattern : List PatElem) : Bool :=
  let cs := String.toList text
  let textRev := revChar cs
  let initRev := wcInitRev cs.length []
  let finalRev := wcRunRev textRev pattern.reverse initRev
  wcLastBool finalRev

end CedarSpec


-- Port of Cedar/Spec/Expr.lean
-- absent: decExpr decProdAttrExprList decExprList
-- Lean DecidableEq proof terms omitted; computable expression equality/comparators can be added if needed without proofs.
-- All Expr constructors keep recursive fields in recs (`Expr`, `ExprList`, `AttrExprList`, `ExprStrList`, `ExprPatList`)
-- and flatEnums (`Var`, `BinaryOp`, `ExtFun`) to satisfy rsdc `ctorSlotGo`.

namespace CedarSpec

-- Expr:32 Var
inductive Var where
  | principal
  | action
  | resource
  | context
  deriving Inhabited

def varBeq : Var → Var → Bool
  | .principal, .principal => true
  | .action, .action => true
  | .resource, .resource => true
  | .context, .context => true
  | _, _ => false

-- Expr:38 UnaryOp
inductive UnaryOp where
  | not
  | neg
  | isEmpty
  | like (p : List PatElem)
  | is (ety : Name)
  deriving Inhabited

-- Expr:45 BinaryOp
inductive BinaryOp where
  | eq
  | mem
  | hasTag
  | getTag
  | less
  | lessEq
  | add
  | sub
  | mul
  | contains
  | containsAll
  | containsAny
  deriving Inhabited

-- Expr:59 Expr
mutual
inductive ExprStrList where
  | nil
  | cons (hd : String) (tl : ExprStrList)
  deriving Inhabited

inductive ExprPatList where
  | nil
  | cons (isStar : Bool) (ch : Char) (tl : ExprPatList)
  deriving Inhabited

inductive Expr where
  | litBool (b : Bool)
  | litInt (i : Int)
  | litStr (s : String)
  | litEuid (strs : ExprStrList)
  | var (v : Var)
  | ite (cond : Expr) (thenExpr : Expr) (elseExpr : Expr)
  | and (a : Expr) (b : Expr)
  | or (a : Expr) (b : Expr)
  | unaryNot (expr : Expr)
  | unaryNeg (expr : Expr)
  | unaryIsEmpty (expr : Expr)
  | unaryLike (expr : Expr) (pat : ExprPatList)
  | unaryIs (expr : Expr) (ety : ExprStrList)
  | binaryApp (op : BinaryOp) (a : Expr) (b : Expr)
  | getAttr (expr : Expr) (attr : String)
  | hasAttr (expr : Expr) (attr : String)
  | extHasAttr (expr : Expr) (attr : String) (attrs : ExprStrList)
  | set (ls : ExprList)
  | record (map : AttrExprList)
  | call (xfn : ExtFun) (args : ExprList)
  deriving Inhabited

inductive ExprList where
  | nil
  | cons (hd : Expr) (tl : ExprList)
  deriving Inhabited

inductive AttrExprList where
  | nil
  | cons (attr : String) (val : Expr) (tl : AttrExprList)
  deriving Inhabited
end

def exprStrListFromList : List String → ExprStrList
  | [] => .nil
  | s :: rest => .cons s (exprStrListFromList rest)

def exprStrListToListGo : ExprStrList → List String → List String
  | .nil, acc => acc.reverse
  | .cons s rest, acc => exprStrListToListGo rest (s :: acc)

def exprStrListToList (xs : ExprStrList) : List String :=
  exprStrListToListGo xs []

def exprStrListOfName (n : Name) : ExprStrList :=
  .cons n.id (exprStrListFromList n.path)

def exprNameOfStrList (xs : ExprStrList) : Name :=
  match xs with
  | .cons id rest => { id := id, path := exprStrListToList rest }
  | .nil => { id := "", path := [] }

def exprStrListOfEuid (u : EntityUID) : ExprStrList :=
  .cons u.eid (.cons u.ty.id (exprStrListFromList u.ty.path))

def exprEuidOfStrList (xs : ExprStrList) : EntityUID :=
  match xs with
  | .cons eid rest =>
    match rest with
    | .cons tid pathRest => { ty := { id := tid, path := exprStrListToList pathRest }, eid := eid }
    | .nil => { ty := { id := "", path := [] }, eid := "" }
  | .nil => { ty := { id := "", path := [] }, eid := "" }

def exprPatListFromList : List PatElem → ExprPatList
  | [] => .nil
  | pe :: rest =>
    match pe with
    | .star => .cons true ' ' (exprPatListFromList rest)
    | .justChar c => .cons false c (exprPatListFromList rest)

def exprPatListToListGo : ExprPatList → List PatElem → List PatElem
  | .nil, acc => acc.reverse
  | .cons isStar ch rest, acc =>
    let pe : PatElem := if isStar then .star else .justChar ch
    exprPatListToListGo rest (pe :: acc)

def exprPatListToList (xs : ExprPatList) : List PatElem :=
  exprPatListToListGo xs []

def exprLitPrim : Prim → Expr
  | .bool b => .litBool b
  | .int i => .litInt i
  | .string s => .litStr s
  | .entityUID u => .litEuid (exprStrListOfEuid u)

def exprUnaryApp (op : UnaryOp) (e : Expr) : Expr :=
  match op with
  | .not => .unaryNot e
  | .neg => .unaryNeg e
  | .isEmpty => .unaryIsEmpty e
  | .like p => .unaryLike e (exprPatListFromList p)
  | .is ety => .unaryIs e (exprStrListOfName ety)

def exprListFromStd : List Expr → ExprList
  | [] => .nil
  | x :: xs => .cons x (exprListFromStd xs)

structure AttrExprBinding where
  attr : String
  val : Expr
  deriving Inhabited

def attrExprListFromStd : List AttrExprBinding → AttrExprList
  | [] => .nil
  | b :: rest => .cons b.attr b.val (attrExprListFromStd rest)

end CedarSpec


-- Port of Cedar/Spec/Request.lean

namespace CedarSpec

-- Request:30 Request
structure Request where
  principal : EntityUID
  action : EntityUID
  resource : EntityUID
  context : AttrValueMap
  deriving Inhabited

def mkRequest (principal action resource : EntityUID) (context : AttrValueMap) : Request :=
  { principal := principal, action := action, resource := resource, context := context }

end CedarSpec


-- Port of Cedar/Spec/Evaluator.lean
-- absent: bindAttr
-- bindAttr is monadic helper code inlined into evalAttrListGo.

namespace CedarSpec

inductive AttrBindListResult where
  | ok (kvs : List AttrValueBinding)
  | error (e : Error)
  deriving Inhabited

-- Evaluator:34 intOrErr
def intOrErr : Option Int → ValueResult
  | some i => .ok (.intVal i)
  | none => .error .arithBoundsError

-- Evaluator:38 apply₁
def evalApply1 (op1 : UnaryOp) (v : Value) : ValueResult :=
  match op1 with
  | .not =>
    match v with
    | .boolVal b => .ok (.boolVal (!b))
    | _ => .error .typeError
  | .neg =>
    match v with
    | .intVal i => intOrErr (i64Neg? i)
    | _ => .error .typeError
  | .isEmpty =>
    match v with
    | .setVal s => .ok (.boolVal (valueSetIsEmpty { elts := s }))
    | _ => .error .typeError
  | .like p =>
    match v with
    | .strVal s => .ok (.boolVal (wildcardMatch s p))
    | _ => .error .typeError
  | .is ety =>
    match v with
    | .euidVal xs =>
      let u := valEuidOfStrList xs
      .ok (.boolVal (nameBeq ety u.ty))
    | _ => .error .typeError

-- Evaluator:46 inₑ
def inEntity (uid1 uid2 : EntityUID) (es : Entities) : Bool :=
  euidBeq uid1 uid2 || euidSetContains (entitiesAncestorsOrEmpty es uid1) uid2

def inSetGo (uid : EntityUID) (uids : List EntityUID) (es : Entities) : Bool :=
  match uids with
  | [] => false
  | u :: rest => inEntity uid u es || inSetGo uid rest es

-- Evaluator:49 inₛ
def inSet (uid : EntityUID) (vs : ValueSet) (es : Entities) : ValueResult :=
  match valueSetAsEntityUIDs vs with
  | .error e => .error e
  | .ok uids => .ok (.boolVal (inSetGo uid uids es))

-- Evaluator:53 hasTag
def evalHasTag (uid : EntityUID) (tag : String) (es : Entities) : ValueResult :=
  .ok (.boolVal (attrMapContains (entitiesTagsOrEmpty es uid) tag))

-- Evaluator:56 getTag
def evalGetTag (uid : EntityUID) (tag : String) (es : Entities) : ValueResult :=
  match entitiesTags es uid with
  | .error e => .error e
  | .ok m => attrMapFindOrErr m tag .tagDoesNotExist

-- Evaluator:59 apply₂
def evalApply2 (op2 : BinaryOp) (v1 v2 : Value) (es : Entities) : ValueResult :=
  match op2 with
  | .eq => .ok (.boolVal (valueBeq v1 v2))
  | .less =>
    match v1 with
    | .intVal i =>
      match v2 with
      | .intVal j => .ok (.boolVal (i < j))
      | _ => .error .typeError
    | .datetimeVal d1 =>
      match v2 with
      | .datetimeVal d2 => .ok (.boolVal (d1 < d2))
      | _ => .error .typeError
    | .durationVal d1 =>
      match v2 with
      | .durationVal d2 => .ok (.boolVal (d1 < d2))
      | _ => .error .typeError
    | _ => .error .typeError
  | .lessEq =>
    match v1 with
    | .intVal i =>
      match v2 with
      | .intVal j => .ok (.boolVal (i <= j))
      | _ => .error .typeError
    | .datetimeVal d1 =>
      match v2 with
      | .datetimeVal d2 => .ok (.boolVal (d1 <= d2))
      | _ => .error .typeError
    | .durationVal d1 =>
      match v2 with
      | .durationVal d2 => .ok (.boolVal (d1 <= d2))
      | _ => .error .typeError
    | _ => .error .typeError
  | .add =>
    match v1 with
    | .intVal i =>
      match v2 with
      | .intVal j => intOrErr (i64Add? i j)
      | _ => .error .typeError
    | _ => .error .typeError
  | .sub =>
    match v1 with
    | .intVal i =>
      match v2 with
      | .intVal j => intOrErr (i64Sub? i j)
      | _ => .error .typeError
    | _ => .error .typeError
  | .mul =>
    match v1 with
    | .intVal i =>
      match v2 with
      | .intVal j => intOrErr (i64Mul? i j)
      | _ => .error .typeError
    | _ => .error .typeError
  | .contains =>
    match v1 with
    | .setVal vs1 => .ok (.boolVal (valueSetContains { elts := vs1 } v2))
    | _ => .error .typeError
  | .containsAll =>
    match v1 with
    | .setVal vs1 =>
      match v2 with
      | .setVal vs2 => .ok (.boolVal (valueSetSubset { elts := vs2 } { elts := vs1 }))
      | _ => .error .typeError
    | _ => .error .typeError
  | .containsAny =>
    match v1 with
    | .setVal vs1 =>
      match v2 with
      | .setVal vs2 => .ok (.boolVal (valueSetIntersects { elts := vs1 } { elts := vs2 }))
      | _ => .error .typeError
    | _ => .error .typeError
  | .mem =>
    match v1 with
    | .euidVal u1 =>
      match v2 with
      | .euidVal u2 =>
        .ok (.boolVal (inEntity (valEuidOfStrList u1) (valEuidOfStrList u2) es))
      | .setVal vs =>
        inSet (valEuidOfStrList u1) { elts := vs } es
      | _ => .error .typeError
    | _ => .error .typeError
  | .hasTag =>
    match v1 with
    | .euidVal u1 =>
      match v2 with
      | .strVal tag => evalHasTag (valEuidOfStrList u1) tag es
      | _ => .error .typeError
    | _ => .error .typeError
  | .getTag =>
    match v1 with
    | .euidVal u1 =>
      match v2 with
      | .strVal tag => evalGetTag (valEuidOfStrList u1) tag es
      | _ => .error .typeError
    | _ => .error .typeError

-- Evaluator:80 attrsOf
def attrsOf (v : Value) (es : Entities) (allowMissing : Bool) : AttrValueMapResult :=
  match v with
  | .recordVal kvs => .ok { kvs := kvs }
  | .euidVal xs =>
    let uid := valEuidOfStrList xs
    if allowMissing then .ok (entitiesAttrsOrEmpty es uid)
    else entitiesAttrs es uid
  | _ => .error .typeError

-- Evaluator:86 hasAttr
def evalHasAttr (v : Value) (a : String) (es : Entities) : ValueResult :=
  match attrsOf v es true with
  | .error e => .error e
  | .ok r => .ok (.boolVal (attrMapContains r a))

-- Evaluator:90 getAttr
def evalGetAttr (v : Value) (a : String) (es : Entities) : ValueResult :=
  match attrsOf v es false with
  | .error e => .error e
  | .ok r => attrMapFindOrErr r a .attrDoesNotExist

def hasAttrsLoop (v : Value) (attrs : List String) (es : Entities) : ValueResult :=
  match attrs with
  | [] => .ok (.boolVal true)
  | a :: rest =>
    match attrsOf v es true with
    | .error _ => .error .typeError
    | .ok r =>
      match attrMapFind? r a with
      | some v1 => hasAttrsLoop v1 rest es
      | none => .ok (.boolVal false)

-- Evaluator:94 hasAttrs
def evalHasAttrs (v : Value) (a : String) (as : List String) (es : Entities) : ValueResult :=
  hasAttrsLoop v (a :: as) es

-- Evaluator:112 evaluate
mutual
partial def evaluate (x : Expr) (req : Request) (es : Entities) : ValueResult :=
  match x with
  | .litBool b => .ok (.boolVal b)
  | .litInt i => .ok (.intVal i)
  | .litStr s => .ok (.strVal s)
  | .litEuid xs => .ok (valueOfPrim (.entityUID (exprEuidOfStrList xs)))
  | .var v =>
    match v with
    | .principal => .ok (valueOfPrim (.entityUID req.principal))
    | .action => .ok (valueOfPrim (.entityUID req.action))
    | .resource => .ok (valueOfPrim (.entityUID req.resource))
    | .context => .ok (valueOfRecord req.context)
  | .ite x1 x2 x3 =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 =>
      match valueAsBool v1 with
      | .error e => .error e
      | .ok b => if b then evaluate x2 req es else evaluate x3 req es
  | .and x1 x2 =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 =>
      match valueAsBool v1 with
      | .error e => .error e
      | .ok b =>
        if !b then .ok (.boolVal false)
        else
          match evaluate x2 req es with
          | .error e => .error e
          | .ok v2 =>
            match valueAsBool v2 with
            | .error e => .error e
            | .ok b2 => .ok (.boolVal b2)
  | .or x1 x2 =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 =>
      match valueAsBool v1 with
      | .error e => .error e
      | .ok b =>
        if b then .ok (.boolVal true)
        else
          match evaluate x2 req es with
          | .error e => .error e
          | .ok v2 =>
            match valueAsBool v2 with
            | .error e => .error e
            | .ok b2 => .ok (.boolVal b2)
  | .unaryNot x1 =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 => evalApply1 .not v1
  | .unaryNeg x1 =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 => evalApply1 .neg v1
  | .unaryIsEmpty x1 =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 => evalApply1 .isEmpty v1
  | .unaryLike x1 pat =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 => evalApply1 (.like (exprPatListToList pat)) v1
  | .unaryIs x1 ety =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 => evalApply1 (.is (exprNameOfStrList ety)) v1
  | .binaryApp op2 x1 x2 =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 =>
      match evaluate x2 req es with
      | .error e => .error e
      | .ok v2 => evalApply2 op2 v1 v2 es
  | .hasAttr x1 a =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 => evalHasAttr v1 a es
  | .extHasAttr x1 a attrs =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 => evalHasAttrs v1 a (exprStrListToList attrs) es
  | .getAttr x1 a =>
    match evaluate x1 req es with
    | .error e => .error e
    | .ok v1 => evalGetAttr v1 a es
  | .set xs =>
    match evalExprListGo xs req es [] with
    | .error e => .error e
    | .ok vs => .ok (valueOfSet (valueSetMake vs))
  | .record axs =>
    match evalAttrListGo axs req es [] with
    | .error e => .error e
    | .ok avs => .ok (valueOfRecord (attrMapMake avs))
  | .call xfn xs =>
    match evalExprListGo xs req es [] with
    | .error e => .error e
    | .ok vs => extFunCall xfn vs

partial def evalExprListGo (xs : ExprList) (req : Request) (es : Entities) (revAcc : List Value) : ValueListResult :=
  match xs with
  | .nil => .ok revAcc.reverse
  | .cons x rest =>
    match evaluate x req es with
    | .error e => .error e
    | .ok v => evalExprListGo rest req es (v :: revAcc)

partial def evalAttrListGo (axs : AttrExprList) (req : Request) (es : Entities) (revAcc : List AttrValueBinding) : AttrBindListResult :=
  match axs with
  | .nil => .ok revAcc.reverse
  | .cons a x rest =>
    match evaluate x req es with
    | .error e => .error e
    | .ok v => evalAttrListGo rest req es ({ key := a, val := v } :: revAcc)
end

end CedarSpec


-- Port of Cedar/Spec/Policy.lean
-- absent: decEffect decConditionKind decCondition decScope decPrincipalScope decResourceScope decActionScope decPolicy
-- Lean DecidableEq / Repr proof instances omitted; PolicyID, Conditions, and Policies represented as String, List Condition, and List Policy.

namespace CedarSpec

-- Policy:27 Effect
inductive Effect where
  | permit
  | forbid
  deriving Inhabited

def effectBeq : Effect → Effect → Bool
  | .permit, .permit => true
  | .forbid, .forbid => true
  | _, _ => false

-- Policy:31 Scope
inductive Scope where
  | any
  | eq (entity : EntityUID)
  | mem (entity : EntityUID)
  | is (ety : Name)
  | isMem (ety : Name) (entity : EntityUID)
  deriving Inhabited

-- Policy:38 PrincipalScope
inductive PrincipalScope where
  | principalScope (scope : Scope)
  deriving Inhabited

-- Policy:41 ResourceScope
inductive ResourceScope where
  | resourceScope (scope : Scope)
  deriving Inhabited

-- Policy:53 ActionScope
inductive ActionScope where
  | actionScope (scope : Scope)
  | actionInAny (ls : List EntityUID)
  deriving Inhabited

-- Policy:57 PolicyID
-- PolicyID is represented as String.

-- Policy:59 ConditionKind
inductive ConditionKind where
  | when
  | unless
  deriving Inhabited

-- Policy:63 Condition
structure Condition where
  kind : ConditionKind
  body : Expr
  deriving Inhabited

-- Policy:67 Conditions
-- Conditions is represented as List Condition.

-- Policy:69 Policy
structure Policy where
  id : String
  effect : Effect
  principalScope : PrincipalScope
  actionScope : ActionScope
  resourceScope : ResourceScope
  condition : List Condition
  deriving Inhabited

-- Policy:77 Policies
-- Policies is represented as List Policy.

-- Policy:79 PrincipalScope.scope
def principalScopeGet : PrincipalScope → Scope
  | .principalScope s => s

-- Policy:82 ResourceScope.scope
def resourceScopeGet : ResourceScope → Scope
  | .resourceScope s => s

-- Policy:85 Var.eqEntityUID
def varEqEntityUID (v : Var) (uid : EntityUID) : Expr :=
  .binaryApp .eq (.var v) (.litEuid (exprStrListOfEuid uid))

-- Policy:88 Var.inEntityUID
def varInEntityUID (v : Var) (uid : EntityUID) : Expr :=
  .binaryApp .mem (.var v) (.litEuid (exprStrListOfEuid uid))

-- Policy:91 Var.isEntityType
def varIsEntityType (v : Var) (ety : Name) : Expr :=
  .unaryIs (.var v) (exprStrListOfName ety)

-- Policy:94 Scope.toExpr
def scopeToExpr (s : Scope) (v : Var) : Expr :=
  match s with
  | .any => .litBool true
  | .eq uid => varEqEntityUID v uid
  | .mem uid => varInEntityUID v uid
  | .is ety => varIsEntityType v ety
  | .isMem ety uid => .and (varIsEntityType v ety) (varInEntityUID v uid)

-- Policy:102 PrincipalScope.toExpr
def principalScopeToExpr : PrincipalScope → Expr
  | .principalScope s => scopeToExpr s .principal

-- Policy:105 ResourceScope.toExpr
def resourceScopeToExpr : ResourceScope → Expr
  | .resourceScope s => scopeToExpr s .resource

def actionEuidExprList : List EntityUID → ExprList
  | [] => .nil
  | e :: rest => .cons (.litEuid (exprStrListOfEuid e)) (actionEuidExprList rest)

-- Policy:108 ActionScope.toExpr
def actionScopeToExpr : ActionScope → Expr
  | .actionScope s => scopeToExpr s .action
  | .actionInAny es => .binaryApp .mem (.var .action) (.set (actionEuidExprList es))

-- Policy:114 Condition.toExpr
def conditionToExpr (c : Condition) : Expr :=
  match c.kind with
  | .when => c.body
  | .unless => .unaryNot c.body

def conditionsFoldRevGo : List Condition → Expr → Expr
  | [], acc => acc
  | c :: rest, acc => conditionsFoldRevGo rest (.and (conditionToExpr c) acc)

-- Policy:120 Conditions.toExpr
def conditionsToExpr (cs : List Condition) : Expr :=
  match cs.reverse with
  | [] => .litBool true
  | c :: rest => conditionsFoldRevGo rest (conditionToExpr c)

-- Policy:126 Policy.toExpr
def policyToExpr (p : Policy) : Expr :=
  .and
    (principalScopeToExpr p.principalScope)
    (.and
      (actionScopeToExpr p.actionScope)
      (.and
        (resourceScopeToExpr p.resourceScope)
        (conditionsToExpr p.condition)))

-- Policy:135 Scope.bound
def scopeBound : Scope → Option EntityUID
  | .eq uid => some uid
  | .mem uid => some uid
  | .isMem _ uid => some uid
  | _ => none

-- Policy:142 Policy.allowAll
def policyAllowAll : Policy :=
  { id := "allowAll"
  , effect := .permit
  , principalScope := .principalScope .any
  , actionScope := .actionScope .any
  , resourceScope := .resourceScope .any
  , condition := []
  }

end CedarSpec


-- Port of Cedar/Spec/Response.lean

namespace CedarSpec

-- Response:32 Decision
inductive Decision where
  | allow
  | deny
  deriving Inhabited

def decisionBeq : Decision → Decision → Bool
  | .allow, .allow => true
  | .deny, .deny => true
  | _, _ => false

def decisionToString : Decision → String
  | .allow => "allow"
  | .deny => "deny"

-- Response:36 Response
structure Response where
  decision : Decision
  determiningPolicies : StrSet
  erroringPolicies : StrSet
  deriving Inhabited

def mkResponse (decision : Decision) (determiningPolicies erroringPolicies : StrSet) : Response :=
  { decision := decision
  , determiningPolicies := determiningPolicies
  , erroringPolicies := erroringPolicies
  }

end CedarSpec


-- Port of Cedar/Spec/Authorizer.lean

namespace CedarSpec

-- Authorizer:29 satisfied
def satisfied (policy : Policy) (req : Request) (entities : Entities) : Bool :=
  match evaluate (policyToExpr policy) req entities with
  | .ok v =>
    match v with
    | .boolVal b => b
    | _ => false
  | .error _ => false

-- Authorizer:32 satisfiedWithEffect
def satisfiedWithEffect (effect : Effect) (policy : Policy) (req : Request) (entities : Entities) : Option String :=
  if effectBeq policy.effect effect && satisfied policy req entities then
    some policy.id
  else none

def collectSatisfiedGo (effect : Effect) (policies : List Policy) (req : Request) (entities : Entities) (revAcc : List String) : List String :=
  match policies with
  | [] => revAcc.reverse
  | p :: rest =>
    match satisfiedWithEffect effect p req entities with
    | some pid => collectSatisfiedGo effect rest req entities (pid :: revAcc)
    | none => collectSatisfiedGo effect rest req entities revAcc

-- Authorizer:37 satisfiedPolicies
def satisfiedPolicies (effect : Effect) (policies : List Policy) (req : Request) (entities : Entities) : StrSet :=
  strSetMake (collectSatisfiedGo effect policies req entities [])

-- Authorizer:40 hasError
def hasError (policy : Policy) (req : Request) (entities : Entities) : Bool :=
  match evaluate (policyToExpr policy) req entities with
  | .ok _ => false
  | .error _ => true

-- Authorizer:50 errored
def errored (policy : Policy) (req : Request) (entities : Entities) : Option String :=
  if hasError policy req entities then some policy.id else none

def collectErroredGo (policies : List Policy) (req : Request) (entities : Entities) (revAcc : List String) : List String :=
  match policies with
  | [] => revAcc.reverse
  | p :: rest =>
    match errored p req entities with
    | some pid => collectErroredGo rest req entities (pid :: revAcc)
    | none => collectErroredGo rest req entities revAcc

-- Authorizer:53 errorPolicies
def errorPolicies (policies : List Policy) (req : Request) (entities : Entities) : StrSet :=
  strSetMake (collectErroredGo policies req entities [])

-- Authorizer:56 isAuthorized
def isAuthorized (req : Request) (entities : Entities) (policies : List Policy) : Response :=
  let forbids := satisfiedPolicies .forbid policies req entities
  let permits := satisfiedPolicies .permit policies req entities
  let errPolicies := errorPolicies policies req entities
  if strSetIsEmpty forbids && !(strSetIsEmpty permits) then
    mkResponse .allow permits errPolicies
  else
    mkResponse .deny forbids errPolicies

end CedarSpec


-- Port of Cedar/Spec/Slice.lean

namespace CedarSpec

-- Slice:32 Value.sliceEUIDs
mutual
partial def attrListSliceEUIDsGo (kvs : AttrValueList) (acc : EntityUIDSet) : EntityUIDSet :=
  match kvs with
  | .nil => acc
  | .cons _ v rest => attrListSliceEUIDsGo rest (euidSetUnion acc (valueSliceEUIDs v))

partial def valueSliceEUIDs (v : Value) : EntityUIDSet :=
  match v with
  | .euidVal xs => euidSetSingleton (valEuidOfStrList xs)
  | .recordVal kvs => attrListSliceEUIDsGo kvs euidSetEmpty
  | _ => euidSetEmpty
end

-- Slice:37 EntityData.sliceEUIDs
def entityDataSliceEUIDs (ed : EntityData) : EntityUIDSet :=
  euidSetUnion
    (attrListSliceEUIDsGo ed.attrs.kvs euidSetEmpty)
    (attrListSliceEUIDsGo ed.tags.kvs euidSetEmpty)

-- Slice:41 Request.sliceEUIDs
def requestSliceEUIDs (r : Request) : EntityUIDSet :=
  euidSetUnion
    (euidSetMake [r.principal, r.action, r.resource])
    (attrListSliceEUIDsGo r.context.kvs euidSetEmpty)

def sliceFilterEdsGo (es : Entities) (euids : List EntityUID) (revAcc : List EntityData) : List EntityData :=
  match euids with
  | [] => revAcc.reverse
  | e :: rest =>
    match entitiesFind? es e with
    | some ed => sliceFilterEdsGo es rest (ed :: revAcc)
    | none => sliceFilterEdsGo es rest revAcc

mutual
partial def sliceMapUnionGo (es : Entities) (eds : List EntityData) (level : Nat) (acc : EntityUIDSet) : EntityUIDSet :=
  match eds with
  | [] => acc
  | ed :: rest => sliceMapUnionGo es rest level (euidSetUnion acc (sliceAtLevelLoop es (entityDataSliceEUIDs ed) level))

partial def sliceAtLevelLoop (es : Entities) (work : EntityUIDSet) (level : Nat) : EntityUIDSet :=
  match level with
  | 0 => euidSetEmpty
  | lvl + 1 =>
    let eds := sliceFilterEdsGo es work.elts []
    let subSlice := sliceMapUnionGo es eds lvl euidSetEmpty
    euidSetUnion work subSlice
end

def sliceFilterEntriesGo (es : Entities) (euids : List EntityUID) (revAcc : List EntityEntry) : List EntityEntry :=
  match euids with
  | [] => revAcc.reverse
  | e :: rest =>
    match entitiesFind? es e with
    | some ed => sliceFilterEntriesGo es rest ({ uid := e, data := ed } :: revAcc)
    | none => sliceFilterEntriesGo es rest revAcc

-- Slice:46 Entities.sliceAtLevel
def entitiesSliceAtLevel (es : Entities) (r : Request) (level : Nat) : Entities :=
  let slice := sliceAtLevelLoop es (requestSliceEUIDs r) level
  entitiesMake (sliceFilterEntriesGo es slice.elts [])

def sliceAllInEntities (es : Entities) : List EntityUID → Bool
  | [] => true
  | u :: rest => entitiesContains es u && sliceAllInEntities es rest

-- Slice:71 Entities.closedAtLevel
def entitiesClosedAtLevel (es : Entities) (r : Request) (level : Nat) : Bool :=
  let slice := sliceAtLevelLoop es (requestSliceEUIDs r) level
  sliceAllInEntities es slice.elts

end CedarSpec


-- Port of Cedar/Spec/Template.lean

namespace CedarSpec

-- Template:34 SlotID
-- SlotID is represented as String.

-- Template:36 EntityUIDOrSlot
inductive EntityUIDOrSlot where
  | entityUID (entity : EntityUID)
  | slot (id : String)
  deriving Inhabited

-- Template:41 ScopeTemplate
inductive ScopeTemplate where
  | any
  | eq (entityOrSlot : EntityUIDOrSlot)
  | mem (entityOrSlot : EntityUIDOrSlot)
  | is (ety : Name)
  | isMem (ety : Name) (entityOrSlot : EntityUIDOrSlot)
  deriving Inhabited

-- Template:49 PrincipalScopeTemplate
inductive PrincipalScopeTemplate where
  | principalScope (scope : ScopeTemplate)
  deriving Inhabited

-- Template:53 ResourceScopeTemplate
inductive ResourceScopeTemplate where
  | resourceScope (scope : ScopeTemplate)
  deriving Inhabited

-- Template:57 TemplateID
-- TemplateID is represented as String.

-- Template:59 Template
structure Template where
  effect : Effect
  principalScope : PrincipalScopeTemplate
  actionScope : ActionScope
  resourceScope : ResourceScopeTemplate
  condition : List Condition
  deriving Inhabited

structure TemplateBinding where
  key : String
  val : Template
  deriving Inhabited

-- Template:67 Templates
structure Templates where
  kvs : List TemplateBinding
  deriving Inhabited

def tplBindInsertGo : List TemplateBinding → TemplateBinding → List TemplateBinding → List TemplateBinding
  | [], x, revAcc => revAcc.reverse ++ [x]
  | y :: ys, x, revAcc =>
    let c := strCmp x.key y.key
    if c == 0 then revAcc.reverse ++ (y :: ys)
    else if c < 0 then revAcc.reverse ++ (x :: y :: ys)
    else tplBindInsertGo ys x (y :: revAcc)

def tplBindCanonGo : List TemplateBinding → List TemplateBinding → List TemplateBinding
  | [], acc => acc
  | x :: xs, acc => tplBindCanonGo xs (tplBindInsertGo acc x [])

def templatesMake (kvs : List TemplateBinding) : Templates :=
  { kvs := tplBindCanonGo kvs [] }

def templatesFindGo : List TemplateBinding → String → Option Template
  | [], _ => none
  | b :: rest, k =>
    let c := strCmp k b.key
    if c == 0 then some b.val
    else if c < 0 then none
    else templatesFindGo rest k

def templatesFindOrErr (ts : Templates) (k : String) (_errMsg : String) : Option Template :=
  templatesFindGo ts.kvs k

structure SlotBinding where
  key : String
  val : EntityUID
  deriving Inhabited

-- Template:69 SlotEnv
structure SlotEnv where
  kvs : List SlotBinding
  deriving Inhabited

-- Template:71 SlotEnv.empty
def slotEnvEmpty : SlotEnv := { kvs := [] }

def slotBindInsertGo : List SlotBinding → SlotBinding → List SlotBinding → List SlotBinding
  | [], x, revAcc => revAcc.reverse ++ [x]
  | y :: ys, x, revAcc =>
    let c := strCmp x.key y.key
    if c == 0 then revAcc.reverse ++ (y :: ys)
    else if c < 0 then revAcc.reverse ++ (x :: y :: ys)
    else slotBindInsertGo ys x (y :: revAcc)

def slotBindCanonGo : List SlotBinding → List SlotBinding → List SlotBinding
  | [], acc => acc
  | x :: xs, acc => slotBindCanonGo xs (slotBindInsertGo acc x [])

def slotEnvMake (kvs : List SlotBinding) : SlotEnv :=
  { kvs := slotBindCanonGo kvs [] }

def slotEnvFindGo : List SlotBinding → String → Option EntityUID
  | [], _ => none
  | b :: rest, k =>
    let c := strCmp k b.key
    if c == 0 then some b.val
    else if c < 0 then none
    else slotEnvFindGo rest k

-- Template:73 TemplateLinkedPolicy
structure TemplateLinkedPolicy where
  id : String
  templateId : String
  slotEnv : SlotEnv
  deriving Inhabited

-- Template:81 TemplateLinkedPolicies
-- TemplateLinkedPolicies is represented as List TemplateLinkedPolicy.

-- Template:83 EntityUIDOrSlot.link?
def entityUIDOrSlotLink? (slotEnv : SlotEnv) : EntityUIDOrSlot → Option EntityUID
  | .entityUID entity => some entity
  | .slot id => slotEnvFindGo slotEnv.kvs id

-- Template:87 ScopeTemplate.link?
def scopeTemplateLink? (slotEnv : SlotEnv) : ScopeTemplate → Option Scope
  | .any => some .any
  | .eq entityOrSlot =>
    match entityUIDOrSlotLink? slotEnv entityOrSlot with
    | some e => some (.eq e)
    | none => none
  | .mem entityOrSlot =>
    match entityUIDOrSlotLink? slotEnv entityOrSlot with
    | some e => some (.mem e)
    | none => none
  | .is ety => some (.is ety)
  | .isMem ety entityOrSlot =>
    match entityUIDOrSlotLink? slotEnv entityOrSlot with
    | some e => some (.isMem ety e)
    | none => none

-- Template:100 PrincipalScopeTemplate.link?
def principalScopeTemplateLink? (slotEnv : SlotEnv) : PrincipalScopeTemplate → Option PrincipalScope
  | .principalScope s =>
    match scopeTemplateLink? slotEnv s with
    | some sc => some (.principalScope sc)
    | none => none

-- Template:105 ResourceScopeTemplate.link?
def resourceScopeTemplateLink? (slotEnv : SlotEnv) : ResourceScopeTemplate → Option ResourceScope
  | .resourceScope s =>
    match scopeTemplateLink? slotEnv s with
    | some sc => some (.resourceScope sc)
    | none => none

-- Template:110 Template.link?
def templateLink? (template : Template) (id : String) (slotEnv : SlotEnv) : Option Policy :=
  match principalScopeTemplateLink? slotEnv template.principalScope with
  | none => none
  | some pScope =>
    match resourceScopeTemplateLink? slotEnv template.resourceScope with
    | none => none
    | some rScope =>
      some
        { id := id
        , effect := template.effect
        , principalScope := pScope
        , actionScope := template.actionScope
        , resourceScope := rScope
        , condition := template.condition
        }

-- Template:122 linkPolicy?
def linkPolicy? (templates : Templates) (link : TemplateLinkedPolicy) : Option Policy :=
  match templatesFindGo templates.kvs link.templateId with
  | none => none
  | some tpl => templateLink? tpl link.id link.slotEnv

def linkAllGo (templates : Templates) (links : List TemplateLinkedPolicy) (revAcc : List Policy) : Option (List Policy) :=
  match links with
  | [] => some revAcc.reverse
  | l :: rest =>
    match linkPolicy? templates l with
    | none => none
    | some pol => linkAllGo templates rest (pol :: revAcc)

-- Template:126 link?
def link? (templates : Templates) (links : List TemplateLinkedPolicy) : Option (List Policy) :=
  linkAllGo templates links []

end CedarSpec


-- RFC 8259 JSON parser and Cedar bundle/EST decoder (minimal env_icts: 3 AST inductives, zero *Res inductives).

namespace CedarSpec

mutual
inductive JsonVal where
  | jNull
  | jBool (b : Bool)
  | jInt (i : Int)
  | jStr (s : String)
  | jArr (elts : JsonList)
  | jObj (kvs : JsonKVList)
  deriving Inhabited

inductive JsonList where
  | nil
  | cons (hd : JsonVal) (tl : JsonList)
  deriving Inhabited

inductive JsonKVList where
  | nil
  | cons (key : String) (val : JsonVal) (tl : JsonKVList)
  deriving Inhabited
end

structure JsonKV where
  key : String
  val : JsonVal
  deriving Inhabited

structure JsonParseOut where
  val : JsonVal
  rest : List Char
  deriving Inhabited

structure JsonStrOut where
  s : String
  rest : List Char
  deriving Inhabited

structure JsonHexOut where
  n : Nat
  rest : List Char
  deriving Inhabited

structure JsonNumOut where
  i : Int
  rest : List Char
  deriving Inhabited

structure JsonArrOut where
  xs : JsonList
  rest : List Char
  deriving Inhabited

structure JsonObjOut where
  xs : JsonKVList
  rest : List Char
  deriving Inhabited

structure TcStepOut where
  es : Entities
  changed : Bool
  deriving Inhabited

def jListRevGo : JsonList → JsonList → JsonList
  | .nil, acc => acc
  | .cons h t, acc => jListRevGo t (.cons h acc)

def jKVListRevGo : JsonKVList → JsonKVList → JsonKVList
  | .nil, acc => acc
  | .cons k v t, acc => jKVListRevGo t (.cons k v acc)

def jsonListToStdGo : JsonList → List JsonVal → List JsonVal
  | .nil, acc => acc.reverse
  | .cons h t, acc => jsonListToStdGo t (h :: acc)

def jsonListToStd (xs : JsonList) : List JsonVal :=
  jsonListToStdGo xs []

def jsonObjFindGo : JsonKVList → String → Option JsonVal
  | .nil, _ => none
  | .cons k v t, target => if k == target then some v else jsonObjFindGo t target

def jdIsWs (c : Char) : Bool :=
  c == ' ' || c == '\n' || c == '\r' || c == '\t'

def jdSkipWs : List Char → List Char
  | [] => []
  | c :: cs => if jdIsWs c then jdSkipWs cs else c :: cs

def jdMatchKw : List Char → List Char → Option (List Char)
  | [], cs => some cs
  | k :: ks, cs =>
    match cs with
    | [] => none
    | c :: rest => if k == c then jdMatchKw ks rest else none

def jdHexDigit (c : Char) : Option Nat :=
  let n := Char.toNat c
  if n >= 48 && n <= 57 then some (n - 48)
  else if n >= 65 && n <= 70 then some (n - 55)
  else if n >= 97 && n <= 102 then some (n - 87)
  else none

def jdParseHex4 : List Char → Option JsonHexOut
  | c1 :: c2 :: c3 :: c4 :: rest =>
    match jdHexDigit c1 with
    | none => none
    | some d1 =>
      match jdHexDigit c2 with
      | none => none
      | some d2 =>
        match jdHexDigit c3 with
        | none => none
        | some d3 =>
          match jdHexDigit c4 with
          | none => none
          | some d4 => some { n := ((d1 * 16 + d2) * 16 + d3) * 16 + d4, rest := rest }
  | _ => none

partial def jdParseStrGo : List Char → List Char → Option JsonStrOut
  | [], _ => none
  | c :: rest, revAcc =>
    if c == '"' then some { s := String.mk (revChar revAcc), rest := rest }
    else if c == '\\' then
      match rest with
      | [] => none
      | ec :: rest2 =>
        if ec == '"' then jdParseStrGo rest2 ('"' :: revAcc)
        else if ec == '\\' then jdParseStrGo rest2 ('\\' :: revAcc)
        else if ec == '/' then jdParseStrGo rest2 ('/' :: revAcc)
        else if ec == 'b' then jdParseStrGo rest2 (Char.ofNat 8 :: revAcc)
        else if ec == 'f' then jdParseStrGo rest2 (Char.ofNat 12 :: revAcc)
        else if ec == 'n' then jdParseStrGo rest2 ('\n' :: revAcc)
        else if ec == 'r' then jdParseStrGo rest2 ('\r' :: revAcc)
        else if ec == 't' then jdParseStrGo rest2 ('\t' :: revAcc)
        else if ec == 'u' then
          match jdParseHex4 rest2 with
          | none => none
          | some h1 =>
            let cp1 := h1.n
            let rest3 := h1.rest
            if cp1 >= 55296 && cp1 <= 56319 then
              match rest3 with
              | '\\' :: 'u' :: rest4 =>
                match jdParseHex4 rest4 with
                | none => none
                | some h2 =>
                  let cp2 := h2.n
                  if cp2 >= 56320 && cp2 <= 57343 then
                    let combined := 65536 + (cp1 - 55296) * 1024 + (cp2 - 56320)
                    jdParseStrGo h2.rest (Char.ofNat combined :: revAcc)
                  else none
              | _ => none
            else if cp1 >= 56320 && cp1 <= 57343 then none
            else jdParseStrGo rest3 (Char.ofNat cp1 :: revAcc)
        else none
    else
      if Char.toNat c < 32 then none
      else jdParseStrGo rest (c :: revAcc)

def jdIsDigit (c : Char) : Bool :=
  let n := Char.toNat c
  n >= 48 && n <= 57

def jdReadPosDigitsGo : List Char → Int → Option JsonNumOut
  | [], acc => some { i := acc, rest := [] }
  | c :: rest, acc =>
    if jdIsDigit c then
      let d := ((Char.toNat c : Int) - 48)
      match i64Mul? acc 10 with
      | none => none
      | some m =>
        match i64Add? m d with
        | none => none
        | some nextAcc => jdReadPosDigitsGo rest nextAcc
    else if c == '.' || c == 'e' || c == 'E' then none
    else some { i := acc, rest := c :: rest }

def jdReadNegDigitsGo : List Char → Int → Option JsonNumOut
  | [], acc => some { i := acc, rest := [] }
  | c :: rest, acc =>
    if jdIsDigit c then
      let d := ((Char.toNat c : Int) - 48)
      match i64Mul? acc 10 with
      | none => none
      | some m =>
        match i64Sub? m d with
        | none => none
        | some nextAcc => jdReadNegDigitsGo rest nextAcc
    else if c == '.' || c == 'e' || c == 'E' then none
    else some { i := acc, rest := c :: rest }

def jdParseNumber (cs : List Char) : Option JsonNumOut :=
  let neg : Bool :=
    match cs with
    | '-' :: _ => true
    | _ => false
  let cs1 : List Char :=
    match cs with
    | '-' :: rest => rest
    | _ => cs
  match cs1 with
  | [] => none
  | c :: rest =>
    if c == '0' then
      match rest with
      | [] => some { i := 0, rest := [] }
      | c2 :: _ =>
        if jdIsDigit c2 || c2 == '.' || c2 == 'e' || c2 == 'E' then none
        else some { i := 0, rest := rest }
    else if jdIsDigit c then
      let d0 := ((Char.toNat c : Int) - 48)
      if neg then jdReadNegDigitsGo rest (0 - d0) else jdReadPosDigitsGo rest d0
    else none

mutual
partial def jdParseArrGo (cs : List Char) (revAcc : JsonList) : Option JsonArrOut :=
  match jdSkipWs cs with
  | [] => none
  | ']' :: rest => some { xs := jListRevGo revAcc .nil, rest := rest }
  | cs1 =>
    match jdParseValue cs1 with
    | none => none
    | some p =>
      let v := p.val
      match jdSkipWs p.rest with
      | ',' :: rest3 => jdParseArrGo rest3 (.cons v revAcc)
      | ']' :: rest3 => some { xs := jListRevGo (.cons v revAcc) .nil, rest := rest3 }
      | _ => none

partial def jdParseObjGo (cs : List Char) (revAcc : JsonKVList) : Option JsonObjOut :=
  match jdSkipWs cs with
  | [] => none
  | '}' :: rest => some { xs := jKVListRevGo revAcc .nil, rest := rest }
  | '"' :: csKey =>
    match jdParseStrGo csKey [] with
    | none => none
    | some ks =>
      match jdSkipWs ks.rest with
      | ':' :: rest2 =>
        match jdParseValue rest2 with
        | none => none
        | some pv =>
          match jdSkipWs pv.rest with
          | ',' :: rest4 => jdParseObjGo rest4 (.cons ks.s pv.val revAcc)
          | '}' :: rest4 => some { xs := jKVListRevGo (.cons ks.s pv.val revAcc) .nil, rest := rest4 }
          | _ => none
      | _ => none
  | _ => none

partial def jdParseValue (cs : List Char) : Option JsonParseOut :=
  match jdSkipWs cs with
  | [] => none
  | c :: rest =>
    if c == '"' then
      match jdParseStrGo rest [] with
      | some so => some { val := .jStr so.s, rest := so.rest }
      | none => none
    else if c == '{' then
      match jdSkipWs rest with
      | '}' :: rest2 => some { val := .jObj .nil, rest := rest2 }
      | rest1 =>
        match jdParseObjGo rest1 .nil with
        | some oo => some { val := .jObj oo.xs, rest := oo.rest }
        | none => none
    else if c == '[' then
      match jdSkipWs rest with
      | ']' :: rest2 => some { val := .jArr .nil, rest := rest2 }
      | rest1 =>
        match jdParseArrGo rest1 .nil with
        | some ao => some { val := .jArr ao.xs, rest := ao.rest }
        | none => none
    else if c == 't' then
      match jdMatchKw ['r', 'u', 'e'] rest with
      | some rest2 => some { val := .jBool true, rest := rest2 }
      | none => none
    else if c == 'f' then
      match jdMatchKw ['a', 'l', 's', 'e'] rest with
      | some rest2 => some { val := .jBool false, rest := rest2 }
      | none => none
    else if c == 'n' then
      match jdMatchKw ['u', 'l', 'l'] rest with
      | some rest2 => some { val := .jNull, rest := rest2 }
      | none => none
    else if c == '-' || jdIsDigit c then
      match jdParseNumber (c :: rest) with
      | some no => some { val := .jInt no.i, rest := no.rest }
      | none => none
    else none
end

def parseJson (text : String) : Option JsonVal :=
  match jdParseValue (String.toList text) with
  | none => none
  | some p =>
    match jdSkipWs p.rest with
    | [] => some p.val
    | _ => none

def parseName (s : String) : Name :=
  let parts := strSplitDoubleColon s
  match revStr parts with
  | [] => { id := "", path := [] }
  | last :: revInit => { id := last, path := revStr revInit }

def decodeEntityUIDInner (kvs : JsonKVList) : Option EntityUID :=
  match jsonObjFindGo kvs "type" with
  | none => none
  | some vTy =>
    match vTy with
    | .jStr tyStr =>
      match jsonObjFindGo kvs "id" with
      | none => none
      | some vId =>
        match vId with
        | .jStr eidStr => some { ty := parseName tyStr, eid := eidStr }
        | _ => none
    | _ => none

def decodeEntityUID (j : JsonVal) : Option EntityUID :=
  match j with
  | .jObj kvs =>
    match jsonObjFindGo kvs "__entity" with
    | some innerJ =>
      match innerJ with
      | .jObj innerKvs => decodeEntityUIDInner innerKvs
      | _ => none
    | none => decodeEntityUIDInner kvs
  | _ => none

def jdKeywordKindMap : StrMap :=
  strMapMake
    [ { key := "permit", val := "permit" }
    , { key := "forbid", val := "forbid" }
    , { key := "when", val := "when" }
    , { key := "unless", val := "unless" }
    ]

def parseExtFun? (fnName : String) : Option ExtFun :=
  if fnName == "decimal" then some .decimal
  else if fnName == "lessThan" then some .lessThan
  else if fnName == "lessThanOrEqual" then some .lessThanOrEqual
  else if fnName == "greaterThan" then some .greaterThan
  else if fnName == "greaterThanOrEqual" then some .greaterThanOrEqual
  else if fnName == "ip" then some .ip
  else if fnName == "isIpv4" then some .isIpv4
  else if fnName == "isIpv6" then some .isIpv6
  else if fnName == "isLoopback" then some .isLoopback
  else if fnName == "isMulticast" then some .isMulticast
  else if fnName == "isInRange" then some .isInRange
  else if fnName == "datetime" then some .datetime
  else if fnName == "duration" then some .duration
  else if fnName == "offset" then some .offset
  else if fnName == "durationSince" then some .durationSince
  else if fnName == "toDate" then some .toDate
  else if fnName == "toTime" then some .toTime
  else if fnName == "toMilliseconds" then some .toMilliseconds
  else if fnName == "toSeconds" then some .toSeconds
  else if fnName == "toMinutes" then some .toMinutes
  else if fnName == "toHours" then some .toHours
  else if fnName == "toDays" then some .toDays
  else none

mutual
partial def decodeJsonValueList (js : JsonList) (revAcc : List Value) : Option (List Value) :=
  match js with
  | .nil => some revAcc.reverse
  | .cons j rest =>
    match decodeJsonValue j with
    | none => none
    | some v => decodeJsonValueList rest (v :: revAcc)

partial def decodeJsonValueKVList (kvs : JsonKVList) (revAcc : List AttrValueBinding) : Option (List AttrValueBinding) :=
  match kvs with
  | .nil => some revAcc.reverse
  | .cons k vJson rest =>
    match decodeJsonValue vJson with
    | none => none
    | some v => decodeJsonValueKVList rest ({ key := k, val := v } :: revAcc)

partial def decodeJsonExtnValue (vJson : JsonVal) : Option Value :=
  match vJson with
  | .jObj extKvs =>
    match jsonObjFindGo extKvs "fn" with
    | none => none
    | some fnJ =>
      match fnJ with
      | .jStr fnName =>
        match parseExtFun? fnName with
        | none => none
        | some xfn =>
          match jsonObjFindGo extKvs "arg" with
          | some argJ =>
            match decodeJsonValue argJ with
            | none => none
            | some argV =>
              match extFunCall xfn [argV] with
              | .ok res => some res
              | .error _ => none
          | none =>
            match jsonObjFindGo extKvs "args" with
            | none => none
            | some argsVal =>
              match argsVal with
              | .jArr argsJ =>
                match decodeJsonValueList argsJ [] with
                | none => none
                | some argVs =>
                  match extFunCall xfn argVs with
                  | .ok res => some res
                  | .error _ => none
              | _ => none
      | _ => none
  | _ => none

partial def decodeJsonValue (j : JsonVal) : Option Value :=
  match j with
  | .jBool b => some (.boolVal b)
  | .jInt i => some (.intVal i)
  | .jStr s => some (.strVal s)
  | .jArr elts =>
    match decodeJsonValueList elts [] with
    | none => none
    | some vs => some (valueOfSet (valueSetMake vs))
  | .jObj kvs =>
    match kvs with
    | .nil => some (valueOfRecord attrMapEmpty)
    | .cons k vJson rest =>
      match rest with
      | .nil =>
        if k == "__entity" then
          match vJson with
          | .jObj innerKvs =>
            match decodeEntityUIDInner innerKvs with
            | none => none
            | some uid => some (valueOfPrim (.entityUID uid))
          | _ => none
        else if k == "__extn" then decodeJsonExtnValue vJson
        else
          match decodeJsonValueKVList kvs [] with
          | none => none
          | some bnds => some (valueOfRecord (attrMapMake bnds))
      | .cons _ _ _ =>
        match decodeJsonValueKVList kvs [] with
        | none => none
        | some bnds => some (valueOfRecord (attrMapMake bnds))
  | .jNull => none
end

def sortAttrExprInsertGo : List AttrExprBinding → AttrExprBinding → List AttrExprBinding → List AttrExprBinding
  | [], x, revAcc => revAcc.reverse ++ [x]
  | y :: ys, x, revAcc =>
    let c := strCmp x.attr y.attr
    if c < 0 then revAcc.reverse ++ (x :: y :: ys)
    else if c == 0 then revAcc.reverse ++ (x :: ys)
    else sortAttrExprInsertGo ys x (y :: revAcc)

def sortAttrExprList (xs : List AttrExprBinding) (acc : List AttrExprBinding) : List AttrExprBinding :=
  match xs with
  | [] => acc
  | b :: rest => sortAttrExprList rest (sortAttrExprInsertGo acc b [])

def appendStrCharsAsPat : List Char → List PatElem → List PatElem
  | [], revAcc => revAcc
  | c :: cs, revAcc => appendStrCharsAsPat cs (.justChar c :: revAcc)

def decodeLikePatternGo : List JsonVal → List PatElem → Option (List PatElem)
  | [], revAcc => some revAcc.reverse
  | item :: rest, revAcc =>
    match item with
    | .jStr s =>
      if s == "Wildcard" then decodeLikePatternGo rest (.star :: revAcc)
      else none
    | .jObj kvs =>
      match jsonObjFindGo kvs "Literal" with
      | none => none
      | some litJ =>
        match litJ with
        | .jStr litS =>
          decodeLikePatternGo rest (appendStrCharsAsPat (String.toList litS) revAcc)
        | _ => none
    | _ => none

def decodeJsonStrListGo : List JsonVal → List String → Option (List String)
  | [], revAcc => some (revStr revAcc)
  | item :: rest, revAcc =>
    match item with
    | .jStr s => decodeJsonStrListGo rest (s :: revAcc)
    | _ => none

mutual
partial def decodeValueExprList (js : JsonList) (revAcc : List Expr) : Option (List Expr) :=
  match js with
  | .nil => some revAcc.reverse
  | .cons j rest =>
    match decodeValueIntoExpr j with
    | none => none
    | some e => decodeValueExprList rest (e :: revAcc)

partial def decodeValueAttrExprList (kvs : JsonKVList) (revAcc : List AttrExprBinding) : Option (List AttrExprBinding) :=
  match kvs with
  | .nil => some revAcc.reverse
  | .cons k vJson rest =>
    match decodeValueIntoExpr vJson with
    | none => none
    | some e => decodeValueAttrExprList rest ({ attr := k, val := e } :: revAcc)

partial def decodeValueExtnExpr (vJson : JsonVal) : Option Expr :=
  match vJson with
  | .jObj extKvs =>
    match jsonObjFindGo extKvs "fn" with
    | none => none
    | some fnJ =>
      match fnJ with
      | .jStr fnName =>
        match parseExtFun? fnName with
        | none => none
        | some xfn =>
          match jsonObjFindGo extKvs "arg" with
          | some argJ =>
            match decodeValueIntoExpr argJ with
            | none => none
            | some argE => some (.call xfn (.cons argE .nil))
          | none =>
            match jsonObjFindGo extKvs "args" with
            | none => none
            | some argsVal =>
              match argsVal with
              | .jArr argsJ =>
                match decodeValueExprList argsJ [] with
                | none => none
                | some argEs => some (.call xfn (exprListFromStd argEs))
              | _ => none
      | _ => none
  | _ => none

partial def decodeValueIntoExpr (j : JsonVal) : Option Expr :=
  match j with
  | .jBool b => some (exprLitPrim (.bool b))
  | .jInt i => some (exprLitPrim (.int i))
  | .jStr s => some (exprLitPrim (.string s))
  | .jArr elts =>
    match decodeValueExprList elts [] with
    | none => none
    | some es => some (.set (exprListFromStd es))
  | .jObj kvs =>
    match kvs with
    | .nil => some (.record .nil)
    | .cons k vJson rest =>
      match rest with
      | .nil =>
        if k == "__entity" then
          match vJson with
          | .jObj innerKvs =>
            match decodeEntityUIDInner innerKvs with
            | none => none
            | some uid => some (exprLitPrim (.entityUID uid))
          | _ => none
        else if k == "__extn" then decodeValueExtnExpr vJson
        else
          match decodeValueAttrExprList kvs [] with
          | none => none
          | some bnds => some (.record (attrExprListFromStd (sortAttrExprList bnds [])))
      | .cons _ _ _ =>
        match decodeValueAttrExprList kvs [] with
        | none => none
        | some bnds => some (.record (attrExprListFromStd (sortAttrExprList bnds [])))
  | .jNull => none
end

def decodeVarExpr (body : JsonVal) : Option Expr :=
  match body with
  | .jStr vs =>
    if vs == "principal" then some (.var .principal)
    else if vs == "action" then some (.var .action)
    else if vs == "resource" then some (.var .resource)
    else if vs == "context" then some (.var .context)
    else none
  | _ => none

mutual
partial def decodeExprList (js : JsonList) (revAcc : List Expr) : Option (List Expr) :=
  match js with
  | .nil => some revAcc.reverse
  | .cons j rest =>
    match decodeExpr j with
    | none => none
    | some e => decodeExprList rest (e :: revAcc)

partial def decodeRecordExprList (kvs : JsonKVList) (revAcc : List AttrExprBinding) : Option (List AttrExprBinding) :=
  match kvs with
  | .nil => some revAcc.reverse
  | .cons k v rest =>
    match decodeExpr v with
    | none => none
    | some e => decodeRecordExprList rest ({ attr := k, val := e } :: revAcc)

partial def decodeUnaryArgExpr (uop : UnaryOp) (body : JsonVal) : Option Expr :=
  match body with
  | .jObj bkvs =>
    match jsonObjFindGo bkvs "arg" with
    | none => none
    | some argJ =>
      match decodeExpr argJ with
      | none => none
      | some e => some (exprUnaryApp uop e)
  | _ => none

partial def decodeBinaryPair (op : BinaryOp) (negate : Bool) (body : JsonVal) : Option Expr :=
  match body with
  | .jObj kvs =>
    match jsonObjFindGo kvs "left" with
    | none => none
    | some lJ =>
      match jsonObjFindGo kvs "right" with
      | none => none
      | some rJ =>
        match decodeExpr lJ with
        | none => none
        | some lE =>
          match decodeExpr rJ with
          | none => none
          | some rE =>
            let app := Expr.binaryApp op lE rE
            if negate then some (exprUnaryApp .not app) else some app
  | _ => none

partial def decodeLikeExpr (body : JsonVal) : Option Expr :=
  match body with
  | .jObj bkvs =>
    match jsonObjFindGo bkvs "left" with
    | none => none
    | some leftJ =>
      match jsonObjFindGo bkvs "pattern" with
      | none => none
      | some patVal =>
        match patVal with
        | .jArr patList =>
          match decodeExpr leftJ with
          | none => none
          | some leftE =>
            match decodeLikePatternGo (jsonListToStd patList) [] with
            | none => none
            | some pat => some (exprUnaryApp (.like pat) leftE)
        | _ => none
  | _ => none

partial def decodeIsExpr (body : JsonVal) : Option Expr :=
  match body with
  | .jObj bkvs =>
    match jsonObjFindGo bkvs "left" with
    | none => none
    | some leftJ =>
      match jsonObjFindGo bkvs "entity_type" with
      | none => none
      | some etyVal =>
        match etyVal with
        | .jStr etyS =>
          match decodeExpr leftJ with
          | none => none
          | some leftE =>
            let isE := exprUnaryApp (.is (parseName etyS)) leftE
            match jsonObjFindGo bkvs "in" with
            | none => some isE
            | some inJ =>
              match decodeExpr inJ with
              | none => none
              | some inE => some (.and isE (.binaryApp .mem leftE inE))
        | _ => none
  | _ => none

partial def decodeShortCircuitExpr (isAnd : Bool) (body : JsonVal) : Option Expr :=
  match body with
  | .jObj bkvs =>
    match jsonObjFindGo bkvs "left" with
    | none => none
    | some lJ =>
      match jsonObjFindGo bkvs "right" with
      | none => none
      | some rJ =>
        match decodeExpr lJ with
        | none => none
        | some lE =>
          match decodeExpr rJ with
          | none => none
          | some rE => if isAnd then some (.and lE rE) else some (.or lE rE)
  | _ => none

partial def decodeGetAttrExpr (body : JsonVal) : Option Expr :=
  match body with
  | .jObj bkvs =>
    match jsonObjFindGo bkvs "left" with
    | none => none
    | some lJ =>
      match jsonObjFindGo bkvs "attr" with
      | none => none
      | some attrVal =>
        match attrVal with
        | .jStr attrS =>
          match decodeExpr lJ with
          | none => none
          | some lE => some (.getAttr lE attrS)
        | _ => none
  | _ => none

partial def decodeHasExpr (body : JsonVal) : Option Expr :=
  match body with
  | .jObj bkvs =>
    match jsonObjFindGo bkvs "left" with
    | none => none
    | some lJ =>
      match decodeExpr lJ with
      | none => none
      | some lE =>
        match jsonObjFindGo bkvs "attr" with
        | none => none
        | some attrVal =>
          match attrVal with
          | .jStr attrS => some (.hasAttr lE attrS)
          | .jArr attrArr =>
            match decodeJsonStrListGo (jsonListToStd attrArr) [] with
            | none => none
            | some strs =>
              match strs with
              | [] => none
              | s0 :: restAttr =>
                match restAttr with
                | [] => some (.hasAttr lE s0)
                | _ => some (.extHasAttr lE s0 (exprStrListFromList restAttr))
          | _ => none
  | _ => none

partial def decodeIteExpr (body : JsonVal) : Option Expr :=
  match body with
  | .jObj bkvs =>
    match jsonObjFindGo bkvs "if" with
    | none => none
    | some cJ =>
      match jsonObjFindGo bkvs "then" with
      | none => none
      | some tJ =>
        match jsonObjFindGo bkvs "else" with
        | none => none
        | some eJ =>
          match decodeExpr cJ with
          | none => none
          | some cE =>
            match decodeExpr tJ with
            | none => none
            | some tE =>
              match decodeExpr eJ with
              | none => none
              | some eE => some (.ite cE tE eE)
  | _ => none

partial def decodeExprOp (opKey : String) (body : JsonVal) : Option Expr :=
  if opKey == "Value" then decodeValueIntoExpr body
  else if opKey == "Var" then decodeVarExpr body
  else if opKey == "!" then decodeUnaryArgExpr .not body
  else if opKey == "neg" then decodeUnaryArgExpr .neg body
  else if opKey == "isEmpty" then decodeUnaryArgExpr .isEmpty body
  else if opKey == "like" then decodeLikeExpr body
  else if opKey == "is" then decodeIsExpr body
  else if opKey == "==" then decodeBinaryPair .eq false body
  else if opKey == "!=" then decodeBinaryPair .eq true body
  else if opKey == "<" then decodeBinaryPair .less false body
  else if opKey == "<=" then decodeBinaryPair .lessEq false body
  else if opKey == ">" then decodeBinaryPair .lessEq true body
  else if opKey == ">=" then decodeBinaryPair .less true body
  else if opKey == "in" then decodeBinaryPair .mem false body
  else if opKey == "+" then decodeBinaryPair .add false body
  else if opKey == "-" then decodeBinaryPair .sub false body
  else if opKey == "*" then decodeBinaryPair .mul false body
  else if opKey == "contains" then decodeBinaryPair .contains false body
  else if opKey == "containsAll" then decodeBinaryPair .containsAll false body
  else if opKey == "containsAny" then decodeBinaryPair .containsAny false body
  else if opKey == "hasTag" then decodeBinaryPair .hasTag false body
  else if opKey == "getTag" then decodeBinaryPair .getTag false body
  else if opKey == "&&" then decodeShortCircuitExpr true body
  else if opKey == "||" then decodeShortCircuitExpr false body
  else if opKey == "." then decodeGetAttrExpr body
  else if opKey == "has" then decodeHasExpr body
  else if opKey == "if-then-else" then decodeIteExpr body
  else if opKey == "Set" then
    match body with
    | .jArr elts =>
      match decodeExprList elts [] with
      | none => none
      | some es => some (.set (exprListFromStd es))
    | _ => none
  else if opKey == "Record" then
    match body with
    | .jObj rkvs =>
      match decodeRecordExprList rkvs [] with
      | none => none
      | some bnds => some (.record (attrExprListFromStd (sortAttrExprList bnds [])))
    | _ => none
  else
    match parseExtFun? opKey with
    | none => none
    | some xfn =>
      match body with
      | .jArr argsJ =>
        match decodeExprList argsJ [] with
        | none => none
        | some argEs => some (.call xfn (exprListFromStd argEs))
      | _ => none

partial def decodeExpr (j : JsonVal) : Option Expr :=
  match j with
  | .jObj kvs =>
    match kvs with
    | .cons opKey body rest =>
      match rest with
      | .nil => decodeExprOp opKey body
      | .cons _ _ _ => none
    | .nil => none
  | _ => none
end

def decodeEffect : JsonVal → Option Effect
  | .jStr s =>
    match strMapFind? jdKeywordKindMap s with
    | none => none
    | some eff =>
      if eff == "permit" then some .permit
      else if eff == "forbid" then some .forbid
      else none
  | _ => none

def decodeEntityUIDOrSlot (kvs : JsonKVList) : Option EntityUIDOrSlot :=
  match jsonObjFindGo kvs "entity" with
  | some ej =>
    match decodeEntityUID ej with
    | none => none
    | some u => some (.entityUID u)
  | none =>
    match jsonObjFindGo kvs "slot" with
    | none => none
    | some slotVal =>
      match slotVal with
      | .jStr sid => some (.slot sid)
      | _ => none

def decodeScopeTemplate : JsonVal → Option ScopeTemplate
  | .jObj kvs =>
    match jsonObjFindGo kvs "op" with
    | none => none
    | some opVal =>
      match opVal with
      | .jStr op =>
        if op == "All" then some .any
        else if op == "==" then
          match decodeEntityUIDOrSlot kvs with
          | none => none
          | some eos => some (.eq eos)
        else if op == "in" then
          match decodeEntityUIDOrSlot kvs with
          | none => none
          | some eos => some (.mem eos)
        else if op == "is" then
          match jsonObjFindGo kvs "entity_type" with
          | none => none
          | some etyVal =>
            match etyVal with
            | .jStr etyS =>
              let ety := parseName etyS
              match jsonObjFindGo kvs "in" with
              | none => some (.is ety)
              | some inVal =>
                match inVal with
                | .jObj inKvs =>
                  match decodeEntityUIDOrSlot inKvs with
                  | none => none
                  | some eos => some (.isMem ety eos)
                | _ => none
            | _ => none
        else none
      | _ => none
  | _ => none

def decodeEntityUIDListGo : List JsonVal → List EntityUID → Option (List EntityUID)
  | [], revAcc => some revAcc.reverse
  | item :: rest, revAcc =>
    match decodeEntityUID item with
    | none => none
    | some u => decodeEntityUIDListGo rest (u :: revAcc)

def decodeStaticScope (j : JsonVal) : Option Scope :=
  match decodeScopeTemplate j with
  | none => none
  | some st => scopeTemplateLink? slotEnvEmpty st

def decodeActionScope (j : JsonVal) : Option ActionScope :=
  match j with
  | .jObj kvs =>
    match jsonObjFindGo kvs "op" with
    | none => none
    | some opVal =>
      match opVal with
      | .jStr op =>
        if op == "in" then
          match jsonObjFindGo kvs "entities" with
          | some entsVal =>
            match entsVal with
            | .jArr arr =>
              match decodeEntityUIDListGo (jsonListToStd arr) [] with
              | none => none
              | some uids => some (.actionInAny uids)
            | _ => none
          | none =>
            match decodeStaticScope j with
            | none => none
            | some sc => some (.actionScope sc)
        else
          match decodeStaticScope j with
          | none => none
          | some sc => some (.actionScope sc)
      | _ => none
  | _ => none

def decodeCondition (j : JsonVal) : Option Condition :=
  match j with
  | .jObj kvs =>
    match jsonObjFindGo kvs "kind" with
    | none => none
    | some kindVal =>
      match kindVal with
      | .jStr k =>
        match jsonObjFindGo kvs "body" with
        | none => none
        | some bodyJ =>
          match decodeExpr bodyJ with
          | none => none
          | some bodyE =>
            match strMapFind? jdKeywordKindMap k with
            | none => none
            | some kk =>
              if kk == "when" then some { kind := .when, body := bodyE }
              else if kk == "unless" then some { kind := .unless, body := bodyE }
              else none
      | _ => none
  | _ => none

def decodeConditionsGo : List JsonVal → List Condition → Option (List Condition)
  | [], revAcc => some revAcc.reverse
  | item :: rest, revAcc =>
    match decodeCondition item with
    | none => none
    | some c => decodeConditionsGo rest (c :: revAcc)

def decodeTemplate (j : JsonVal) : Option Template :=
  match j with
  | .jObj kvs =>
    match jsonObjFindGo kvs "effect" with
    | none => none
    | some effJ =>
      match decodeEffect effJ with
      | none => none
      | some eff =>
        match jsonObjFindGo kvs "principal" with
        | none => none
        | some pJ =>
          match decodeScopeTemplate pJ with
          | none => none
          | some pSc =>
            match jsonObjFindGo kvs "action" with
            | none => none
            | some aJ =>
              match decodeActionScope aJ with
              | none => none
              | some aSc =>
                match jsonObjFindGo kvs "resource" with
                | none => none
                | some rJ =>
                  match decodeScopeTemplate rJ with
                  | none => none
                  | some rSc =>
                    let conds? : Option (List Condition) :=
                      match jsonObjFindGo kvs "conditions" with
                      | none => some []
                      | some condVal =>
                        match condVal with
                        | .jArr arr => decodeConditionsGo (jsonListToStd arr) []
                        | _ => none
                    match conds? with
                    | none => none
                    | some conds =>
                      some
                        { effect := eff
                        , principalScope := .principalScope pSc
                        , actionScope := aSc
                        , resourceScope := .resourceScope rSc
                        , condition := conds
                        }
  | _ => none

def decodeStaticPoliciesGo (kvs : JsonKVList) (revAcc : List Policy) : Option (List Policy) :=
  match kvs with
  | .nil => some revAcc.reverse
  | .cons pid polJ rest =>
    match decodeTemplate polJ with
    | none => none
    | some tpl =>
      match templateLink? tpl pid slotEnvEmpty with
      | none => none
      | some pol => decodeStaticPoliciesGo rest (pol :: revAcc)

def decodeTemplatesGo (kvs : JsonKVList) (revAcc : List TemplateBinding) : Option (List TemplateBinding) :=
  match kvs with
  | .nil => some revAcc.reverse
  | .cons tid tplJ rest =>
    match decodeTemplate tplJ with
    | none => none
    | some tpl => decodeTemplatesGo rest ({ key := tid, val := tpl } :: revAcc)

def decodeSlotEnvGo (kvs : JsonKVList) (revAcc : List SlotBinding) : Option (List SlotBinding) :=
  match kvs with
  | .nil => some revAcc.reverse
  | .cons sid uidJ rest =>
    match decodeEntityUID uidJ with
    | none => none
    | some uid => decodeSlotEnvGo rest ({ key := sid, val := uid } :: revAcc)

def decodeTemplateLink (j : JsonVal) : Option TemplateLinkedPolicy :=
  match j with
  | .jObj kvs =>
    match jsonObjFindGo kvs "templateId" with
    | none => none
    | some tidVal =>
      match tidVal with
      | .jStr tid =>
        match jsonObjFindGo kvs "newId" with
        | none => none
        | some nidVal =>
          match nidVal with
          | .jStr nid =>
            match jsonObjFindGo kvs "values" with
            | none => none
            | some valsVal =>
              match valsVal with
              | .jObj vKvs =>
                match decodeSlotEnvGo vKvs [] with
                | none => none
                | some bnds => some { id := nid, templateId := tid, slotEnv := slotEnvMake bnds }
              | _ => none
          | _ => none
      | _ => none
  | _ => none

def decodeTemplateLinksGo (xs : List JsonVal) (revAcc : List TemplateLinkedPolicy) : Option (List TemplateLinkedPolicy) :=
  match xs with
  | [] => some revAcc.reverse
  | item :: rest =>
    match decodeTemplateLink item with
    | none => none
    | some l => decodeTemplateLinksGo rest (l :: revAcc)

def decodePolicies (j : JsonVal) : Option (List Policy) :=
  match j with
  | .jObj kvs =>
    let statics? : Option (List Policy) :=
      match jsonObjFindGo kvs "staticPolicies" with
      | none => some []
      | some spVal =>
        match spVal with
        | .jObj sKvs => decodeStaticPoliciesGo sKvs []
        | _ => none
    match statics? with
    | none => none
    | some statics =>
      let templates? : Option Templates :=
        match jsonObjFindGo kvs "templates" with
        | none => some (templatesMake [])
        | some tpVal =>
          match tpVal with
          | .jObj tKvs =>
            match decodeTemplatesGo tKvs [] with
            | none => none
            | some bnds => some (templatesMake bnds)
          | _ => none
      match templates? with
      | none => none
      | some templates =>
        let links? : Option (List TemplateLinkedPolicy) :=
          match jsonObjFindGo kvs "templateLinks" with
          | none => some []
          | some tlVal =>
            match tlVal with
            | .jArr arr => decodeTemplateLinksGo (jsonListToStd arr) []
            | _ => none
        match links? with
        | none => none
        | some links =>
          match link? templates links with
          | none => none
          | some linked => some (statics ++ linked)
  | _ => none

def decodeAttrMapFromJson (j : JsonVal) : Option AttrValueMap :=
  match j with
  | .jObj kvs =>
    match decodeJsonValueKVList kvs [] with
    | none => none
    | some bnds => some (attrMapMake bnds)
  | _ => none

def decodeEntityEntry (j : JsonVal) : Option EntityEntry :=
  match j with
  | .jObj kvs =>
    match jsonObjFindGo kvs "uid" with
    | none => none
    | some uidJ =>
      match decodeEntityUID uidJ with
      | none => none
      | some uid =>
        let attrs? : Option AttrValueMap :=
          match jsonObjFindGo kvs "attrs" with
          | none => some attrMapEmpty
          | some aJ => decodeAttrMapFromJson aJ
        match attrs? with
        | none => none
        | some attrs =>
          let parents? : Option (List EntityUID) :=
            match jsonObjFindGo kvs "parents" with
            | none => some []
            | some pVal =>
              match pVal with
              | .jArr arr => decodeEntityUIDListGo (jsonListToStd arr) []
              | _ => none
          match parents? with
          | none => none
          | some parents =>
            let tags? : Option AttrValueMap :=
              match jsonObjFindGo kvs "tags" with
              | none => some attrMapEmpty
              | some tJ => decodeAttrMapFromJson tJ
            match tags? with
            | none => none
            | some tags =>
              some
                { uid := uid
                , data := { attrs := attrs, ancestors := euidSetMake parents, tags := tags }
                }
  | _ => none

def decodeEntityListGo (xs : List JsonVal) (revAcc : List EntityEntry) : Option (List EntityEntry) :=
  match xs with
  | [] => some revAcc.reverse
  | item :: rest =>
    match decodeEntityEntry item with
    | none => none
    | some ent => decodeEntityListGo rest (ent :: revAcc)

def tcUnionParents (cur : Entities) (parents : List EntityUID) (acc : EntityUIDSet) : EntityUIDSet :=
  match parents with
  | [] => acc
  | p :: rest => tcUnionParents cur rest (euidSetUnion acc (entitiesAncestorsOrEmpty cur p))

def tcParentsAlreadyClosed (cur : Entities) (parents : List EntityUID) (anc : EntityUIDSet) : Bool :=
  match parents with
  | [] => true
  | p :: rest =>
    euidSetSubset (entitiesAncestorsOrEmpty cur p) anc && tcParentsAlreadyClosed cur rest anc

def tcStepEntriesClean (cur : Entities) (entries : List EntityEntry) (revAcc : List EntityEntry) (changed : Bool) : TcStepOut :=
  match entries with
  | [] => { es := { entries := revAcc.reverse }, changed := changed }
  | ent :: rest =>
    let anc := ent.data.ancestors
    if tcParentsAlreadyClosed cur anc.elts anc then
      tcStepEntriesClean cur rest (ent :: revAcc) changed
    else
      let nextAnc := tcUnionParents cur anc.elts anc
      let nextEnt : EntityEntry :=
        { uid := ent.uid
        , data := { attrs := ent.data.attrs, ancestors := nextAnc, tags := ent.data.tags }
        }
      tcStepEntriesClean cur rest (nextEnt :: revAcc) true

partial def tcClosureLoop (es : Entities) (fuel : Nat) : Entities :=
  match fuel with
  | 0 => es
  | n + 1 =>
    let step := tcStepEntriesClean es es.entries [] false
    if step.changed then tcClosureLoop step.es n else step.es

def decodeEntities (j : JsonVal) : Option Entities :=
  match j with
  | .jArr arr =>
    match decodeEntityListGo (jsonListToStd arr) [] with
    | none => none
    | some entries =>
      let canonical := entitiesMake entries
      some (tcClosureLoop canonical (canonical.entries.length + 1))
  | _ => none

def decodeRequest (j : JsonVal) : Option Request :=
  match j with
  | .jObj kvs =>
    match jsonObjFindGo kvs "principal" with
    | none => none
    | some pJ =>
      match decodeEntityUID pJ with
      | none => none
      | some p =>
        match jsonObjFindGo kvs "action" with
        | none => none
        | some aJ =>
          match decodeEntityUID aJ with
          | none => none
          | some a =>
            match jsonObjFindGo kvs "resource" with
            | none => none
            | some rJ =>
              match decodeEntityUID rJ with
              | none => none
              | some r =>
                let ctx? : Option AttrValueMap :=
                  match jsonObjFindGo kvs "context" with
                  | none => some attrMapEmpty
                  | some cJ => decodeAttrMapFromJson cJ
                match ctx? with
                | none => none
                | some ctx => some (mkRequest p a r ctx)
  | _ => none

def decodeRequestsGo (xs : List JsonVal) (revAcc : List Request) : Option (List Request) :=
  match xs with
  | [] => some revAcc.reverse
  | item :: rest =>
    match decodeRequest item with
    | none => none
    | some req => decodeRequestsGo rest (req :: revAcc)

end CedarSpec


-- Bundle JSON entrypoint for CedarSpec authorization engine (Wasm main & Stock Lean).

namespace CedarSpec

structure EmSliceLvlOut where
  ok : Bool
  hasLvl : Bool
  lvl : Nat
  deriving Inhabited

def emHexDigit (n : Nat) : Char :=
  if n < 10 then Char.ofNat (48 + n) else Char.ofNat (87 + n)

def emEscapeCharRev (c : Char) (revAcc : List Char) : List Char :=
  let n := Char.toNat c
  if c == '"' then '"' :: '\\' :: revAcc
  else if c == '\\' then '\\' :: '\\' :: revAcc
  else if c == '\n' then 'n' :: '\\' :: revAcc
  else if c == '\r' then 'r' :: '\\' :: revAcc
  else if c == '\t' then 't' :: '\\' :: revAcc
  else if n == 8 then 'b' :: '\\' :: revAcc
  else if n == 12 then 'f' :: '\\' :: revAcc
  else if n < 32 then
    let lo := n % 16
    let hi := (n - lo) / 16
    emHexDigit lo :: emHexDigit hi :: '0' :: '0' :: 'u' :: '\\' :: revAcc
  else c :: revAcc

def emEscapeStrGo : List Char → List Char → List Char
  | [], revAcc => revChar revAcc
  | c :: rest, revAcc => emEscapeStrGo rest (emEscapeCharRev c revAcc)

def jsonEscapeString (s : String) : String :=
  String.mk ('"' :: emEscapeStrGo (String.toList s) [] ++ ['"'])

def emJoinGo : List String → String → String
  | [], acc => acc
  | s :: rest, acc => emJoinGo rest (acc ++ s)

def formatStrListGo (xs : List String) (first : Bool) (revAcc : List String) : String :=
  match xs with
  | [] => emJoinGo revAcc.reverse ""
  | s :: rest =>
    let item := if first then jsonEscapeString s else "," ++ jsonEscapeString s
    formatStrListGo rest false (item :: revAcc)

def formatStrArray (xs : List String) : String :=
  "[" ++ formatStrListGo xs true [] ++ "]"

def formatResponse (r : Response) : String :=
  let decStr := decisionToString r.decision
  "{\"decision\":" ++ jsonEscapeString decStr ++
    ",\"determiningPolicies\":" ++ formatStrArray (strSetToList r.determiningPolicies) ++
    ",\"erroringPolicies\":" ++ formatStrArray (strSetToList r.erroringPolicies) ++ "}"

def evalRequestsGo (reqs : List Request) (entities : Entities) (policies : List Policy) (sliceLvl? : Option Nat) (first : Bool) (revAcc : List String) : String :=
  match reqs with
  | [] => "[" ++ emJoinGo revAcc.reverse "" ++ "]"
  | req :: rest =>
    let effEntities :=
      match sliceLvl? with
      | none => entities
      | some lvl => entitiesSliceAtLevel entities req lvl
    let resp := isAuthorized req effEntities policies
    let item := if first then formatResponse resp else "," ++ formatResponse resp
    evalRequestsGo rest entities policies sliceLvl? false (item :: revAcc)

def parseSliceLevelOpt (kvs : JsonKVList) : EmSliceLvlOut :=
  match jsonObjFindGo kvs "sliceLevel" with
  | none => { ok := true, hasLvl := false, lvl := 0 }
  | some val =>
    match val with
    | .jInt n =>
      if n >= 0 then { ok := true, hasLvl := true, lvl := Int.toNat n }
      else { ok := false, hasLvl := false, lvl := 0 }
    | _ => { ok := false, hasLvl := false, lvl := 0 }

def evalBundleWithSlice (kvs : JsonKVList) (sliceLvl? : Option Nat) : String :=
  match jsonObjFindGo kvs "policies" with
  | none => "{\"ok\":false,\"error\":\"bundle missing policies\"}"
  | some pJ =>
    match decodePolicies pJ with
    | none => "{\"ok\":false,\"error\":\"failed to decode policies\"}"
    | some policies =>
      match jsonObjFindGo kvs "entities" with
      | none => "{\"ok\":false,\"error\":\"bundle missing entities\"}"
      | some eJ =>
        match decodeEntities eJ with
        | none => "{\"ok\":false,\"error\":\"failed to decode entities\"}"
        | some entities =>
          match jsonObjFindGo kvs "requests" with
          | none => "{\"ok\":false,\"error\":\"bundle missing requests array\"}"
          | some reqVal =>
            match reqVal with
            | .jArr reqArr =>
              match decodeRequestsGo (jsonListToStd reqArr) [] with
              | none => "{\"ok\":false,\"error\":\"failed to decode requests\"}"
              | some reqs =>
                "{\"ok\":true,\"results\":" ++ evalRequestsGo reqs entities policies sliceLvl? true [] ++ "}"
            | _ => "{\"ok\":false,\"error\":\"bundle requests must be array\"}"

def evalBundleObject (kvs : JsonKVList) : String :=
  let sliceRes := parseSliceLevelOpt kvs
  if !sliceRes.ok then "{\"ok\":false,\"error\":\"invalid sliceLevel\"}"
  else if sliceRes.hasLvl then evalBundleWithSlice kvs (some sliceRes.lvl)
  else evalBundleWithSlice kvs none

def evalBundleJson (inp : String) : String :=
  match parseJson inp with
  | none => "{\"ok\":false,\"error\":\"failed to parse bundle JSON\"}"
  | some rootJ =>
    match rootJ with
    | .jObj kvs => evalBundleObject kvs
    | _ => "{\"ok\":false,\"error\":\"bundle root must be JSON object\"}"

end CedarSpec

partial def zzzzzMain (inp : List Char) : List Char :=
  let s := String.mk inp
  if s == "__rsd_self_sentinel__" then zzzzzMain []
  else String.toList (CedarSpec.evalBundleJson s)

/- bench/cedar-perf/LeanEntry.lean — Lean 4.14.0 host for the `lean4`
   column of the cedar-perf remeasure table (LEAN-COLUMN-2026-11-20):
   the same engine source as the wasm2c sides (lrc/CedarEngine.rsd,
   image A, the same 24 modules, no source change), compiled by stock
   Lean instead of the chain. Concatenated verbatim after the engine
   file (no imports: Init is the implicit prelude, same as the .rsd),
   so the measured program text is the engine's plus this driver.

   Mirrors CedarHost.c's ABI so Remeasure.rsd drives every side alike:
     cedar_lean4 eval <in.jsonl> <out.jsonl> [maxLines]
     cedar_lean4 time <in.jsonl> <out.jsonl> <stats.json> [--repeat N] [--perreq N]
   getrusage is not reachable from Lean 4.14, so user_ns/sys_ns/cpu_ns/
   maxrss_kb are not written here: Remeasure.rsd wraps each `time` call
   in `/usr/bin/time` and merges those fields into the stats json
   afterwards. closure_claim = 0. -/

namespace LeanHost

/-- The engine entry: one bundle line in, one response JSON text out.
    (zzzzzMain is the top-level entry of lrc/CedarEngine.rsd.) -/
partial def evalLine (line : String) : String :=
  String.mk (zzzzzMain line.toList)

/-- Number of `"decision":` occurrences in a response line (CedarHost.c
    counts them in the output file for the `requests` stat). -/
def countDecisions (resp : String) : Nat :=
  (resp.splitOn "\"decision\":").length - 1

/-- The `"requests":[` literal, as an array for indexed matching. -/
def reqPat : Array Char := "\"requests\":[".toList.toArray

/-- Pattern `pat` matches `cs` at index `i`. -/
def patMatchAt (cs pat : Array Char) (i : Nat) : Bool := Id.run do
  for j in [0 : pat.size] do
    if i + j >= cs.size then return false
    if cs[i + j]! != pat[j]! then return false
  return true

/-- First index at which `pat` occurs in `cs`, else none. -/
partial def findPat (cs pat : Array Char) (i : Nat) : Option Nat :=
  if i + pat.size > cs.size then none
  else if patMatchAt cs pat i then some i else findPat cs pat (i + 1)

/-- Mirror of CedarHost.c's element-boundary scan inside `"requests":[`:
    (p, depth, inStr, esc). Returns the index of the delimiter that ends
    the element, or none when the array itself closed (or the line is
    malformed). -/
partial def elemEnd (cs : Array Char) (p depth : Nat) (inStr esc : Bool) : Option Nat :=
  if p >= cs.size then none
  else
    let c := cs[p]!
    if esc then elemEnd cs (p + 1) depth inStr false
    else if inStr then
      if c == '\\' then elemEnd cs (p + 1) depth true true
      else if c == '"' then elemEnd cs (p + 1) depth false false
      else elemEnd cs (p + 1) depth true false
    else if c == '"' then elemEnd cs (p + 1) depth true false
    else if c == '{' || c == '[' then elemEnd cs (p + 1) (depth + 1) false false
    else if c == '}' || c == ']' then
      let d := depth - 1
      if d == 0 then none
      else if d == 1 then some p
      else elemEnd cs (p + 1) d false false
    else if c == ',' && depth == 1 then some p
    else elemEnd cs (p + 1) depth false false

/-- C: skip spaces and commas after an element. -/
partial def skipSep (cs : Array Char) (i : Nat) : Nat :=
  if i < cs.size && (cs[i]! == ' ' || cs[i]! == ',') then skipSep cs (i + 1) else i

/-- Collect up to `count` element (start, end) pairs from `estart`. -/
partial def collectElems (cs : Array Char) (estart count : Nat) (acc : List (Nat × Nat)) :
    List (Nat × Nat) :=
  if count == 0 || estart >= cs.size then acc.reverse
  else match elemEnd cs estart 1 false false with
    | none => acc.reverse
    | some ep =>
      -- ',' ends a primitive element (excluded); '}' or ']' is part of
      -- the structured element it closes.
      let e := if cs[ep]! == ',' then ep else ep + 1
      let next := skipSep cs (ep + 1)
      if next >= cs.size || cs[next]! == ']' then ((estart, e) :: acc).reverse
      else collectElems cs next (count - 1) ((estart, e) :: acc)

/-- The bundle prefix (chars through the `[` of `"requests"`) and the
    first `count` element slices, mirroring CedarHost.c's per-request
    rewrite. -/
partial def requestElems (cs : Array Char) (count : Nat) : Nat × List (Nat × Nat) :=
  match findPat cs reqPat 0 with
  | none => (0, [])
  | some pos =>
    let arr := pos + reqPat.size
    (arr, collectElems cs arr count [])

/-- One response line per input line, like CedarHost.c `eval` mode. -/
partial def runEval (inp outp : String) (maxLines : Nat) : IO Unit := do
  let h ← IO.FS.Handle.mk inp .read
  let o ← IO.FS.Handle.mk outp .write
  let mut n : Nat := 0
  while n < maxLines do
    let line ← h.getLine
    if line.isEmpty then break
    let t := line.dropRightWhile (fun c => c == '\n' || c == '\r')
    if t.isEmpty then continue
    o.putStrLn (evalLine t)
    n := n + 1

/-- The per-call body shared by batch and perreq modes: eval + write +
    latency record (the timed region of CedarHost.c's run_one call).
    IO.monoNanosNow is Nat on Lean 4.14. -/
partial def timeCall (o : IO.FS.Handle) (input : String) (lat : Array Nat) :
    IO (Array Nat × Nat) := do
  let t0 ← IO.monoNanosNow
  let resp := evalLine input
  o.putStrLn resp
  let lat := lat.push ((← IO.monoNanosNow) - t0)
  return (lat, countDecisions resp)

/-- CedarHost.c `time` mode: slurp the input, time each engine call
    (input marshal + eval + utf-8 write), then write the stats json.
    The rusage fields are merged by the caller (see file header). -/
partial def runTime (inp outp stats : String) (nrepeat perreq : Nat) : IO Unit := do
  let src ← IO.FS.readFile inp
  let lines := (src.splitOn "\n").map (·.dropRightWhile (· == '\r')) |>.filter (· != "")
  let o ← IO.FS.Handle.mk outp .write
  let mut lat : Array Nat := #[]
  let mut calls : Nat := 0
  let mut requests : Nat := 0
  let wall0 ← IO.monoNanosNow
  for _r in [0 : nrepeat] do
    for line in lines do
      if perreq == 0 then
        let (lat', reqs) ← timeCall o line lat
        lat := lat'; calls := calls + 1; requests := requests + reqs
      else
        let cs := line.toList.toArray
        let (prefixLen, elems) := requestElems cs perreq
        let pfx := (cs.extract 0 prefixLen).toList
        for (s, e) in elems do
          let one := String.mk (pfx ++ (cs.extract s e).toList ++ [']', '}'])
          let (lat', reqs) ← timeCall o one lat
          lat := lat'; calls := calls + 1; requests := requests + reqs
  let wallNs := (← IO.monoNanosNow) - wall0
  o.flush
  let sorted := lat.qsort (fun a b => a < b)
  let n := sorted.size
  let sum : Nat := sorted.foldl (· + ·) 0
  let p50 : Nat := if n == 0 then 0 else sorted[(n - 1) / 2]!
  let p99 : Nat := if n == 0 then 0 else sorted[(n * 99 + 99) / 100 - 1]!
  let txt := "{\n"
    ++ "  \"driver\": \"lean\",\n"
    ++ s!"  \"lines\": {lines.length},\n"
    ++ s!"  \"repeat\": {nrepeat},\n"
    ++ s!"  \"calls\": {calls},\n"
    ++ s!"  \"requests\": {requests},\n"
    ++ s!"  \"wall_ns\": {wallNs},\n"
    ++ "  \"lat_ns\": {\n"
    ++ s!"    \"n\": {n},\n"
    ++ s!"    \"min\": {if n == 0 then 0 else sorted[0]!},\n"
    ++ s!"    \"p50\": {p50},\n"
    ++ s!"    \"p99\": {p99},\n"
    ++ s!"    \"max\": {if n == 0 then 0 else sorted[n - 1]!},\n"
    ++ s!"    \"sum\": {sum},\n"
    ++ s!"    \"mean\": {if n == 0 then 0 else sum / n}\n"
    ++ "  }\n"
    ++ "}\n"
  IO.FS.writeFile stats txt
  IO.eprintln s!"lean_time calls={calls} wall_ns={wallNs}"

end LeanHost

partial def main (args : List String) : IO UInt32 := do
  match args with
  | "eval" :: inp :: outp :: rest =>
    let maxLines := (rest.getD 0 "").toNat?.getD (2 ^ 64 - 1)
    LeanHost.runEval inp outp maxLines
    return 0
  | "time" :: inp :: outp :: stats :: rest =>
    let flag (name : String) : Nat :=
      match rest.findIdx? (· == name) with
      | some i => (rest.getD (i + 1) "1").toNat?.getD 0
      | none => 0
    LeanHost.runTime inp outp stats ((flag "--repeat").max 1) (flag "--perreq")
    return 0
  | _ =>
    IO.eprintln "usage: cedar_lean4 <eval|time> <in.jsonl> <out.jsonl> [stats.json] [--repeat N] [--perreq N]"
    return 64
