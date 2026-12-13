-- provenance: Deducteam/lean2dk@471208f18c29420e25750503648469fc95d2ac8f (Apache-2.0)
-- Dedukti/{Types,Util,Encoding}.lean via port (zero .fixme placeholders; bijective ASCII Name/Level/Binder codec)
import Lean

set_option autoImplicit false

namespace Rsx.ToDedukti

open Lean

/-! ## Dedukti AST (ported from `lean2dk/Dedukti/Types.lean`, with `.fixme` removed) -/

inductive DkExpr where
  | var (name : Name)
  | const (sym : String)
  | app (fn : DkExpr) (arg : DkExpr)
  | lam (n : Name) (bod : DkExpr) (typ : DkExpr)
  | pi (n : Name) (dom : DkExpr) (img : DkExpr)
  | type
  | kind
  deriving Repr, Inhabited, BEq, Hashable

structure DkRule where
  vars : List Name
  lhs : DkExpr
  rhs : DkExpr
  deriving Repr, Inhabited

inductive DkConst where
  | static (sym : String) (ty : DkExpr)
  | definable (sym : String) (ty : DkExpr) (rules : List DkRule)
  deriving Repr, Inhabited

def DkConst.sym : DkConst → String
  | .static s _ => s
  | .definable s _ _ => s

def DkExpr.piN (params : List (Name × DkExpr)) (img : DkExpr) : DkExpr :=
  params.foldr (fun (n, dom) e => .pi n dom e) img

def DkExpr.appN (head : DkExpr) (args : List DkExpr) : DkExpr :=
  args.foldl (fun e a => .app e a) head

def natToDkExpr : Nat → DkExpr
  | 0 => .const "nat.z"
  | n + 1 => .app (.const "nat.s") (natToDkExpr n)

inductive DkLevel where
  | z : DkLevel
  | s : DkLevel → DkLevel
  | max : DkLevel → DkLevel → DkLevel
  | imax : DkLevel → DkLevel → DkLevel
  | var : Name → Nat → DkLevel
  | inst : DkLevel → DkLevel
  | aux : String → Array Name → DkLevel
  deriving Repr, Inhabited

/-! ## Bijective Pure-ASCII Identifier Codec

Grammar of encoded `Lean.Name` (`Lz_<body >`):
- `.anonymous`          -> `"Lz_a"`
- `.str .anonymous s`   -> `"Lz_s" ++ encStr s`
- `.num .anonymous k`   -> `"Lz_n" ++ toString k`
- `.str p s` (`p != 0`) -> `encodeLeanName p ++ "_d" ++ encStr s`
- `.num p k` (`p != 0`) -> `encodeLeanName p ++ "_n" ++ toString k`

Within `encStr s`, `[A-Za-z0-9]` map to themselves, `'_'` maps to `"_u"`,
codepoints `<= 0xffff` map to `"_x" ++ hex4`, and `> 0xffff` map to `"_X" ++ hex6`.
Every `'_'` after `"Lz_"` has a disjoint tag char in `{'a','s','n','d','u','x','X'}`. -/

@[inline] private def isAsciiAlnum (c : Char) : Bool :=
  (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9')

@[inline] private def isAsciiDigit (c : Char) : Bool :=
  c >= '0' && c <= '9'

private def toHexFixed (v : Nat) (width : Nat) : String := Id.run do
  let mut out : List Char := []
  let mut cur := v
  for _ in [:width] do
    let d := cur % 16
    let ch := if d < 10 then Char.ofNat (48 + d) else Char.ofNat (87 + d)
    out := ch :: out
    cur := cur / 16
  return String.mk out

private def fromHexChar? (c : Char) : Option Nat :=
  if c >= '0' && c <= '9' then some (c.toNat - 48)
  else if c >= 'a' && c <= 'f' then some (c.toNat - 87)
  else if c >= 'A' && c <= 'F' then some (c.toNat - 55)
  else none

private def parseHexSlice? (cs : Array Char) (pos width : Nat) : Option Nat := Id.run do
  if pos + width > cs.size then return none
  let mut v := 0
  for i in [:width] do
    match fromHexChar? cs[pos + i]! with
    | some d => v := v * 16 + d
    | none => return none
  return some v

def encCompStr (s : String) : String := Id.run do
  let mut out := ""
  for c in s.toList do
    if isAsciiAlnum c then
      out := out.push c
    else if c == '_' then
      out := out ++ "_u"
    else if c.toNat <= 0xffff then
      out := out ++ "_x" ++ toHexFixed c.toNat 4
    else
      out := out ++ "_X" ++ toHexFixed c.toNat 6
  return out

partial def encodeLeanName : Name → String
  | .anonymous => "Lz_a"
  | .str .anonymous s => "Lz_s" ++ encCompStr s
  | .num .anonymous k => "Lz_n" ++ toString k
  | .str p s => encodeLeanName p ++ "_d" ++ encCompStr s
  | .num p k => encodeLeanName p ++ "_n" ++ toString k

private partial def parseStrComp (cs : Array Char) (pos0 : Nat) : Option (String × Nat) := Id.run do
  let mut pos := pos0
  let mut acc := ""
  while pos < cs.size do
    let c := cs[pos]!
    if c == '_' then
      if pos + 1 >= cs.size then return none
      let tag := cs[pos + 1]!
      if tag == 'd' || tag == 'n' then
        break
      else if tag == 'u' then
        acc := acc.push '_'
        pos := pos + 2
      else if tag == 'x' then
        match parseHexSlice? cs (pos + 2) 4 with
        | some v => acc := acc.push (Char.ofNat v); pos := pos + 6
        | none => return none
      else if tag == 'X' then
        match parseHexSlice? cs (pos + 2) 6 with
        | some v => acc := acc.push (Char.ofNat v); pos := pos + 8
        | none => return none
      else
        return none
    else if isAsciiAlnum c then
      acc := acc.push c
      pos := pos + 1
    else
      return none
  return some (acc, pos)

private def parseNatComp (cs : Array Char) (pos0 : Nat) : Option (Nat × Nat) := Id.run do
  let mut pos := pos0
  if pos >= cs.size || !isAsciiDigit cs[pos]! then return none
  let mut v := 0
  while pos < cs.size && isAsciiDigit cs[pos]! do
    v := v * 10 + (cs[pos]!.toNat - 48)
    pos := pos + 1
  return some (v, pos)

def decodeLeanNameBody (body : String) : Option Name := Id.run do
  if body == "a" then return some .anonymous
  let cs := body.toList.toArray
  if cs.isEmpty then return none
  let mut cur : Name := .anonymous
  let mut pos := 0
  if cs[0]! == 's' then
    match parseStrComp cs 1 with
    | some (s, p') => cur := .str .anonymous s; pos := p'
    | none => return none
  else if cs[0]! == 'n' then
    match parseNatComp cs 1 with
    | some (k, p') => cur := .num .anonymous k; pos := p'
    | none => return none
  else
    return none
  while pos < cs.size do
    if pos + 1 >= cs.size || cs[pos]! != '_' then return none
    let tag := cs[pos + 1]!
    if tag == 'd' then
      match parseStrComp cs (pos + 2) with
      | some (s, p') => cur := .str cur s; pos := p'
      | none => return none
    else if tag == 'n' then
      match parseNatComp cs (pos + 2) with
      | some (k, p') => cur := .num cur k; pos := p'
      | none => return none
    else
      return none
  return some cur

def decodeLeanName (sym : String) : Option Name :=
  if sym.startsWith "Lz_" then decodeLeanNameBody (sym.drop 3) else none

def encodeLvlParam (p : Name) : String :=
  "Lv_" ++ (encodeLeanName p).drop 3

def decodeLvlParam (sym : String) : Option Name :=
  if sym.startsWith "Lv_" then decodeLeanNameBody (sym.drop 3) else none

def encodeBinderSym (depth : Nat) (userName : Name) : String :=
  s!"Vb_{depth}_{(encodeLeanName userName).drop 3}"

def decodeBinderUserName (sym : String) : Name :=
  if sym.startsWith "Vb_" then
    let rest := sym.drop 3
    match rest.splitOn "_" with
    | _ :: tail =>
      if tail.isEmpty then `x
      else (decodeLeanNameBody (String.intercalate "_" tail)).getD `x
    | [] => `x
  else `x

def encodeProjSym (structName : Name) (idx numParams : Nat) : String :=
  s!"Lp_{idx}_{numParams}_{encodeLeanName structName}"

def decodeProjSym (sym : String) : Option (Nat × Nat × Name) :=
  if !sym.startsWith "Lp_" then none
  else
    let rest := sym.drop 3
    match rest.splitOn "_" with
    | idxStr :: npStr :: tail => do
      let idx ← idxStr.toNat?
      let np ← npStr.toNat?
      let nm ← decodeLeanName (String.intercalate "_" tail)
      return (idx, np, nm)
    | _ => none

def encodeNatLitSym (n : Nat) : String :=
  s!"Ln_{n}"

def decodeNatLitSym (sym : String) : Option Nat :=
  if sym.startsWith "Ln_" then (sym.drop 3).toNat? else none

def encodeLetSym (declName : Name) (idx : Nat) : String :=
  s!"Ll_{idx}_{encodeLeanName declName}"

def isLetSym (sym : String) : Bool :=
  sym.startsWith "Ll_"

end Rsx.ToDedukti
