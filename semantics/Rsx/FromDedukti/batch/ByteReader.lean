import Reader
import Std.Data.HashMap

-- provenance: semantics/Rsx/FromDedukti/Reader.lean@HEAD via import+port
-- (same Dedukti grammar, single-pass ByteArray cursor with 3-token lookahead
--  and linear StateT TermTable DAG interning while reading; zero token array)

namespace Rsx.FromDedukti.Batch

open Rsx.FromDedukti (Term Command)

@[inline] private def nameStartB (b : UInt8) : Bool :=
  (b ≥ 48 && b ≤ 57) || (b ≥ 65 && b ≤ 90) || (b ≥ 97 && b ≤ 122) ||
  b == 95 || b == 33 || b == 63 || b == 64

@[inline] private def nameContinueB (b : UInt8) : Bool :=
  nameStartB b || b == 39

@[inline] private def isSpaceB (b : UInt8) : Bool :=
  b == 32 || b == 9 || b == 10 || b == 13 || b == 11 || b == 12

@[inline] private def sliceStr (ba : ByteArray) (lo hi : Nat) : String :=
  String.fromUTF8! (ba.extract lo hi)

private def skipSpace (ba : ByteArray) (pos0 : Nat) : Except String Nat := do
  let n := ba.size
  let mut pos := pos0
  while pos < n do
    let b := ba[pos]!
    if isSpaceB b then
      pos := pos + 1
    else if b == 40 && pos + 1 < n && ba[pos + 1]! == 59 then
      let mut depth := 1
      let mut p := pos + 2
      while depth > 0 do
        if p >= n then throw "dk_unclosed_comment"
        if p + 1 < n && ba[p]! == 40 && ba[p + 1]! == 59 then
          depth := depth + 1; p := p + 2
        else if p + 1 < n && ba[p]! == 59 && ba[p + 1]! == 41 then
          depth := depth - 1; p := p + 2
        else
          p := p + 1
      pos := p
    else
      break
  return pos

private def nameRun (ba : ByteArray) (pos0 : Nat) : Nat := Id.run do
  let n := ba.size
  let mut p := pos0
  while p < n && nameContinueB ba[p]! do p := p + 1
  return p

private def escapedEnd (ba : ByteArray) (pos : Nat) : Except String Nat := do
  let n := ba.size
  let mut p := pos + 2
  while p + 1 < n do
    if ba[p]! == 124 && ba[p + 1]! == 125 then
      return p + 2
    p := p + 1
  throw "dk_unclosed_identifier"

private partial def qualifiedEnd (ba : ByteArray) (pos : Nat) : Except String Nat := do
  let n := ba.size
  if pos < n && ba[pos]! == 46 then
    if pos + 2 < n && ba[pos + 1]! == 123 && ba[pos + 2]! == 124 then
      let rest ← escapedEnd ba (pos + 1)
      qualifiedEnd ba rest
    else if pos + 1 < n && nameStartB ba[pos + 1]! then
      let rest := nameRun ba (pos + 1)
      qualifiedEnd ba rest
    else
      return pos
  else
    return pos

/-! ## Token kinds -/

def tkEof       : UInt8 := 0
def tkName      : UInt8 := 1
def tkType      : UInt8 := 2
def tkLParen    : UInt8 := 3
def tkRParen    : UInt8 := 4
def tkLBrack    : UInt8 := 5
def tkRBrack    : UInt8 := 6
def tkComma     : UInt8 := 7
def tkColon     : UInt8 := 8
def tkDot       : UInt8 := 9
def tkArrow     : UInt8 := 10
def tkFatArrow  : UInt8 := 11
def tkDefEq     : UInt8 := 12
def tkRuleArrow : UInt8 := 13
def tkRequire   : UInt8 := 14
def tkOtherHash : UInt8 := 15

private def tkDisplay (k : UInt8) (s : String) : String :=
  if k == tkName || k == tkOtherHash then s
  else if k == tkType then "Type"
  else if k == tkLParen then "("
  else if k == tkRParen then ")"
  else if k == tkLBrack then "["
  else if k == tkRBrack then "]"
  else if k == tkComma then ","
  else if k == tkColon then ":"
  else if k == tkDot then "."
  else if k == tkArrow then "->"
  else if k == tkFatArrow then "=>"
  else if k == tkDefEq then ":="
  else if k == tkRuleArrow then "-->"
  else if k == tkRequire then "#REQUIRE"
  else ""

/-! ## Linear `TermTable` for symbol and `Term` DAG interning while reading -/

structure TermTable where
  syms   : Std.HashMap String String := {}
  terms  : Array Term := #[.type]
  nameId : Std.HashMap String Nat := {}
  appId  : Std.HashMap (Nat × Nat) Nat := {}
  piId   : Std.HashMap (Option String × Nat × Nat) Nat := {}
  lamId  : Std.HashMap (String × Option Nat × Nat) Nat := {}
  letId  : Std.HashMap (String × Nat × Nat × Nat) Nat := {}
  deriving Inhabited

@[inline] def TermTable.internSym (tt : TermTable) (s : String) : String × TermTable :=
  match tt.syms[s]? with
  | some s' => (s', tt)
  | none => (s, { tt with syms := tt.syms.insert s s })

@[inline] def TermTable.mkName (tt : TermTable) (s : String) : Nat × TermTable :=
  match tt.nameId[s]? with
  | some id => (id, tt)
  | none =>
    let (s', tt) := tt.internSym s
    let id := tt.terms.size
    (id, { tt with terms := tt.terms.push (.name s'), nameId := tt.nameId.insert s' id })

@[inline] def TermTable.mkApp (tt : TermTable) (f a : Nat) : Nat × TermTable :=
  let key := (f, a)
  match tt.appId[key]? with
  | some id => (id, tt)
  | none =>
    let id := tt.terms.size
    let tf := tt.terms[f]!
    let ta := tt.terms[a]!
    (id, { tt with terms := tt.terms.push (.app tf ta), appId := tt.appId.insert key id })

@[inline] def TermTable.mkPi (tt : TermTable) (b : Option String) (d body : Nat) : Nat × TermTable :=
  let (b', tt) := match b with
    | some s => let (s', tt) := tt.internSym s; (some s', tt)
    | none => (none, tt)
  let key := (b', d, body)
  match tt.piId[key]? with
  | some id => (id, tt)
  | none =>
    let id := tt.terms.size
    let td := tt.terms[d]!
    let tb := tt.terms[body]!
    (id, { tt with terms := tt.terms.push (.pi b' td tb), piId := tt.piId.insert key id })

@[inline] def TermTable.mkLam (tt : TermTable) (b : String) (d : Option Nat) (body : Nat) : Nat × TermTable :=
  let (b', tt) := tt.internSym b
  let key := (b', d, body)
  match tt.lamId[key]? with
  | some id => (id, tt)
  | none =>
    let id := tt.terms.size
    let dom := d.map (fun i => tt.terms[i]!)
    let tb := tt.terms[body]!
    (id, { tt with terms := tt.terms.push (.lam b' dom tb), lamId := tt.lamId.insert key id })

@[inline] def TermTable.mkLet (tt : TermTable) (b : String) (d v body : Nat) : Nat × TermTable :=
  let (b', tt) := tt.internSym b
  let key := (b', d, v, body)
  match tt.letId[key]? with
  | some id => (id, tt)
  | none =>
    let id := tt.terms.size
    let td := tt.terms[d]!
    let tv := tt.terms[v]!
    let tb := tt.terms[body]!
    (id, { tt with terms := tt.terms.push (.letIn b' td tv tb), letId := tt.letId.insert key id })

private abbrev M := StateT TermTable (Except String)

@[inline] private def internSymM (s : String) : M String := modifyGet (·.internSym s)
@[inline] private def mkNameM (s : String) : M Nat := modifyGet (·.mkName s)
@[inline] private def mkAppM (f a : Nat) : M Nat := modifyGet (·.mkApp f a)
@[inline] private def mkPiM (b : Option String) (d body : Nat) : M Nat := modifyGet (·.mkPi b d body)
@[inline] private def mkLamM (b : String) (d : Option Nat) (body : Nat) : M Nat := modifyGet (·.mkLam b d body)
@[inline] private def mkLetM (b : String) (d v body : Nat) : M Nat := modifyGet (·.mkLet b d v body)
@[inline] private def termAtM (id : Nat) : M Term := do return (← get).terms[id]!

private def scanToken (ba : ByteArray) (pos0 : Nat) : M (UInt8 × String × Nat) := do
  let pos ← skipSpace ba pos0
  let n := ba.size
  if pos >= n then return (tkEof, "", pos)
  let b := ba[pos]!
  if b == 45 && pos + 1 < n && ba[pos + 1]! == 62 then
    return (tkArrow, "", pos + 2)
  if b == 45 && pos + 2 < n && ba[pos + 1]! == 45 && ba[pos + 2]! == 62 then
    return (tkRuleArrow, "", pos + 3)
  if b == 61 && pos + 1 < n && ba[pos + 1]! == 62 then
    return (tkFatArrow, "", pos + 2)
  if b == 58 && pos + 1 < n && ba[pos + 1]! == 61 then
    return (tkDefEq, "", pos + 2)
  if b == 40 then return (tkLParen, "", pos + 1)
  if b == 41 then return (tkRParen, "", pos + 1)
  if b == 91 then return (tkLBrack, "", pos + 1)
  if b == 93 then return (tkRBrack, "", pos + 1)
  if b == 44 then return (tkComma, "", pos + 1)
  if b == 58 then return (tkColon, "", pos + 1)
  if b == 46 then return (tkDot, "", pos + 1)
  if b == 123 && pos + 1 < n && ba[pos + 1]! == 124 then
    let hi ← escapedEnd ba pos
    let hi ← qualifiedEnd ba hi
    let s ← internSymM (sliceStr ba pos hi)
    return (tkName, s, hi)
  if nameStartB b then
    let hi := nameRun ba (pos + 1)
    let hi ← qualifiedEnd ba hi
    if hi - pos == 4 && ba[pos]! == 84 && ba[pos + 1]! == 121 &&
        ba[pos + 2]! == 112 && ba[pos + 3]! == 101 then
      return (tkType, "", hi)
    let s ← internSymM (sliceStr ba pos hi)
    return (tkName, s, hi)
  if b == 35 then
    let hi := nameRun ba (pos + 1)
    let hi ← qualifiedEnd ba hi
    let raw := sliceStr ba pos hi
    if raw == "#REQUIRE" then
      return (tkRequire, "", hi)
    return (tkOtherHash, raw, hi)
  throw s!"dk_unexpected_character {Char.ofNat b.toNat} at byte {pos}"

/-! ## Pure-token 3-lookahead cursor (`TermTable` kept strictly linear in `M`) -/

private structure Cur where
  pos : Nat
  idx : Nat
  k0  : UInt8
  s0  : String
  p0  : Nat
  k1  : UInt8
  s1  : String
  p1  : Nat
  k2  : UInt8
  s2  : String

private def initCur (ba : ByteArray) : M Cur := do
  let (k0, s0, p0) ← scanToken ba 0
  let (k1, s1, p1) ← scanToken ba p0
  let (k2, s2, p2) ← scanToken ba p1
  return { pos := p2, idx := 0, k0, s0, p0, k1, s1, p1, k2, s2 }

@[inline] private def stepCur (ba : ByteArray) (c : Cur) : M (UInt8 × String × Cur) := do
  if c.k0 == tkEof then throw "dk_unexpected_eof"
  let (k3, s3, p3) ← scanToken ba c.pos
  let c' : Cur := {
    pos := p3, idx := c.idx + 1,
    k0 := c.k1, s0 := c.s1, p0 := c.p1,
    k1 := c.k2, s1 := c.s2, p1 := c.pos,
    k2 := k3,   s2 := s3
  }
  return (c.k0, c.s0, c')

@[inline] private def expectTk (ba : ByteArray) (c : Cur) (exp : UInt8) (label : String) : M Cur := do
  let (k, s, c') ← stepCur ba c
  if k != exp then throw s!"dk_expected {label}, got {tkDisplay k s}"
  return c'

@[inline] private def takeName (ba : ByteArray) (c : Cur) : M (String × Cur) := do
  let (k, s, c') ← stepCur ba c
  if k != tkName then throw s!"dk_expected_name {tkDisplay k s}"
  return (s, c')

mutual
  private partial def pTerm (ba : ByteArray) (c : Cur) : M (Nat × Cur) := do
    if c.k0 == tkLParen && c.k1 == tkName && c.k2 == tkColon then
      let saved := c
      let c ← expectTk ba c tkLParen "("
      let (binder, c) ← takeName ba c
      let c ← expectTk ba c tkColon ":"
      let (domId, c) ← pApplication ba c
      if c.k0 == tkDefEq then
        let c ← expectTk ba c tkDefEq ":="
        let (valId, c) ← pTerm ba c
        let c ← expectTk ba c tkRParen ")"
        let c ← expectTk ba c tkFatArrow "=>"
        let (bodyId, c) ← pTerm ba c
        return (← mkLetM binder domId valId bodyId, c)
      let (headId, c) ← pApplication ba saved
      pArrowTail ba c headId
    else if c.k0 == tkName && c.k1 == tkColon then
      let (binder, c) ← takeName ba c
      let c ← expectTk ba c tkColon ":"
      let (domId, c) ← pApplication ba c
      let (ak, as_, c) ← stepCur ba c
      if ak == tkArrow then
        let (bodyId, c) ← pTerm ba c
        return (← mkPiM (some binder) domId bodyId, c)
      else if ak == tkFatArrow then
        let (bodyId, c) ← pTerm ba c
        return (← mkLamM binder (some domId) bodyId, c)
      else
        throw s!"dk_expected_binder_arrow {tkDisplay ak as_}"
    else if c.k0 == tkName && c.k1 == tkFatArrow then
      let (binder, c) ← takeName ba c
      let c ← expectTk ba c tkFatArrow "=>"
      let (bodyId, c) ← pTerm ba c
      return (← mkLamM binder none bodyId, c)
    else
      let (headId, c) ← pApplication ba c
      pArrowTail ba c headId

  private partial def pArrowTail (ba : ByteArray) (c : Cur) (headId : Nat) : M (Nat × Cur) := do
    if c.k0 == tkArrow then
      let c ← expectTk ba c tkArrow "->"
      let (rhsId, c) ← pTerm ba c
      return (← mkPiM none headId rhsId, c)
    else
      return (headId, c)

  private partial def pAtom (ba : ByteArray) (c : Cur) : M (Nat × Cur) := do
    if c.k0 == tkLParen then
      let c ← expectTk ba c tkLParen "("
      let (innerId, c) ← pTerm ba c
      let c ← expectTk ba c tkRParen ")"
      return (innerId, c)
    else if c.k0 == tkType then
      let c ← expectTk ba c tkType "Type"
      return (0, c)
    else
      let (nm, c) ← takeName ba c
      return (← mkNameM nm, c)

  private partial def pAppTail (ba : ByteArray) (c : Cur) (headId : Nat) : M (Nat × Cur) := do
    if c.k0 == tkLParen || c.k0 == tkName || c.k0 == tkType then
      let (argId, c) ← pAtom ba c
      let id ← mkAppM headId argId
      pAppTail ba c id
    else
      return (headId, c)

  private partial def pApplication (ba : ByteArray) (c : Cur) : M (Nat × Cur) := do
    let (headId, c) ← pAtom ba c
    pAppTail ba c headId
end

private partial def pContext (ba : ByteArray) (c : Cur) :
    M (List (String × Option Term) × Cur) := do
  let (binder, c) ← takeName ba c
  let (dom, c) ← if c.k0 == tkColon then
    let c ← expectTk ba c tkColon ":"
    let (dId, c) ← pTerm ba c
    pure (some (← termAtM dId), c)
  else
    pure (none, c)
  if c.k0 == tkComma then
    let c ← expectTk ba c tkComma ","
    let (rest, c) ← pContext ba c
    return ((binder, dom) :: rest, c)
  else
    return ([(binder, dom)], c)

private def pCommand (ba : ByteArray) (c : Cur) : M (Command × Cur) := do
  if c.k0 == tkRequire then
    let c ← expectTk ba c tkRequire "#REQUIRE"
    let (nm, c) ← takeName ba c
    let c ← expectTk ba c tkDot "."
    return (.require nm, c)
  else if c.k0 == tkLBrack then
    let c ← expectTk ba c tkLBrack "["
    let (ctx, c) ← if c.k0 == tkRBrack then pure ([], c) else pContext ba c
    let c ← expectTk ba c tkRBrack "]"
    let (lhsId, c) ← pTerm ba c
    let c ← expectTk ba c tkRuleArrow "-->"
    let (rhsId, c) ← pTerm ba c
    let c ← expectTk ba c tkDot "."
    return (.rule ctx (← termAtM lhsId) (← termAtM rhsId), c)
  else
    let form := if c.k0 == tkName then c.s0 else tkDisplay c.k0 c.s0
    let c ← if c.k0 == tkName && (form == "def" || form == "injective" || form == "thm") then
      let (_, _, c') ← stepCur ba c
      pure c'
    else
      pure c
    let (declared, c) ← takeName ba c
    let (declType, c) ← if c.k0 == tkColon then
      let c ← expectTk ba c tkColon ":"
      let (tId, c) ← pTerm ba c
      pure (some (← termAtM tId), c)
    else
      pure (none, c)
    let (value, c) ← if c.k0 == tkDefEq then
      let c ← expectTk ba c tkDefEq ":="
      let (vId, c) ← pTerm ba c
      pure (some (← termAtM vId), c)
    else
      pure (none, c)
    if declType.isNone && (form != "def" || value.isNone) then
      throw s!"dk_missing_declaration_type {declared}"
    if form == "thm" && value.isNone then
      throw s!"dk_missing_proof {declared}"
    let c ← expectTk ba c tkDot "."
    return (.decl declared (form == "thm") declType value, c)

private partial def parseCommandsM (ba : ByteArray) : M (Array Command) := do
  let mut c ← initCur ba
  let mut acc : Array Command := #[]
  while c.k0 != tkEof do
    let startIdx := c.idx
    try
      let (cmd, c') ← pCommand ba c
      acc := acc.push cmd
      c := c'
    catch reason =>
      throw s!"dk_command {acc.size + 1} token {startIdx}: {reason}"
  return acc

/-- Single-pass ByteArray reader interning symbols and Term DAG nodes while read. -/
def readBytesWith (tt : TermTable) (ba : ByteArray) :
    Except String (TermTable × Array Command) := do
  let (cmds, tt') ← (parseCommandsM ba).run tt
  return (tt', cmds)

/-- Drop-in ByteArray reader: identical Command output to Reader.read. -/
def readBytes (ba : ByteArray) : Except String (Array Command) :=
  (·.2) <$> readBytesWith {} ba

end Rsx.FromDedukti.Batch
