import Std.Data.HashMap
import Std.Data.HashSet
import Layer
import Reference
import Reader
import ByteReader
import LayerLower

-- provenance: Dedukti@d73a00d04766a7b0ed44f8c00834eb908662a50e kernel/reduction.ml + kernel/matching.ml via port (SharedWhnf); ours for level-1 driver over frozen Layer/Reference and batch ByteReader
set_option autoImplicit false

namespace DeduktiWeb.Level1

open Rsx.FromDedukti (Term Command)
open Rsx.FromDedukti.Batch (readBytes)
open Rsx.FromDedukti.Layer (SortName Entry Rule Theory Context)
open Rsx.FromDedukti.Layer.Reference

/-! ## FIPS 180-4 SHA-256 over ByteArray -/

namespace Sha256

private def kTable : Array UInt32 := #[
  0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
  0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
  0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
  0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
  0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
  0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2
]

@[inline] private def rotr (x : UInt32) (n : UInt32) : UInt32 :=
  (x >>> n) ||| (x <<< (32 - n))

private def hexDigit (n : Nat) : Char :=
  Char.ofNat (if n < 10 then 48 + n else 87 + n)

private def wordHex (w : UInt32) : String := Id.run do
  let mut s := ""
  for shift in [28, 24, 20, 16, 12, 8, 4, 0] do
    let nib := ((w >>> shift.toUInt32) &&& 0xf).toNat
    s := s.push (hexDigit nib)
  return s

def digestHex (msg : ByteArray) : String := Id.run do
  let bitLen : UInt64 := msg.size.toUInt64 * 8
  let rem := (msg.size + 9) % 64
  let padZeros := if rem == 0 then 0 else 64 - rem
  let mut padded := ByteArray.mkEmpty (msg.size + 9 + padZeros)
  padded := padded ++ msg
  padded := padded.push 0x80
  for _ in [0 : padZeros] do
    padded := padded.push 0
  for shift in [56, 48, 40, 32, 24, 16, 8, 0] do
    padded := padded.push ((bitLen >>> shift.toUInt64) &&& 0xff).toUInt8

  let mut h0 : UInt32 := 0x6a09e667
  let mut h1 : UInt32 := 0xbb67ae85
  let mut h2 : UInt32 := 0x3c6ef372
  let mut h3 : UInt32 := 0xa54ff53a
  let mut h4 : UInt32 := 0x510e527f
  let mut h5 : UInt32 := 0x9b05688c
  let mut h6 : UInt32 := 0x1f83d9ab
  let mut h7 : UInt32 := 0x5be0cd19

  let blocks := padded.size / 64
  for blk in [0 : blocks] do
    let base := blk * 64
    let mut w := Array.mkEmpty 64
    for i in [0 : 16] do
      let off := base + i * 4
      let b0 := padded[off]!.toUInt32 <<< 24
      let b1 := padded[off + 1]!.toUInt32 <<< 16
      let b2 := padded[off + 2]!.toUInt32 <<< 8
      let b3 := padded[off + 3]!.toUInt32
      w := w.push (b0 ||| b1 ||| b2 ||| b3)
    for i in [16 : 64] do
      let w15 := w[i - 15]!
      let w2 := w[i - 2]!
      let s0 := rotr w15 7 ^^^ rotr w15 18 ^^^ (w15 >>> 3)
      let s1 := rotr w2 17 ^^^ rotr w2 19 ^^^ (w2 >>> 10)
      w := w.push (w[i - 16]! + s0 + w[i - 7]! + s1)

    let mut a := h0; let mut b := h1; let mut c := h2; let mut d := h3
    let mut e := h4; let mut f := h5; let mut g := h6; let mut h := h7
    for i in [0 : 64] do
      let s1 := rotr e 6 ^^^ rotr e 11 ^^^ rotr e 25
      let ch := (e &&& f) ^^^ ((~~~e) &&& g)
      let temp1 := h + s1 + ch + kTable[i]! + w[i]!
      let s0 := rotr a 2 ^^^ rotr a 13 ^^^ rotr a 22
      let maj := (a &&& b) ^^^ (a &&& c) ^^^ (b &&& c)
      let temp2 := s0 + maj
      h := g; g := f; f := e; e := d + temp1
      d := c; c := b; b := a; a := temp1 + temp2

    h0 := h0 + a; h1 := h1 + b; h2 := h2 + c; h3 := h3 + d
    h4 := h4 + e; h5 := h5 + f; h6 := h6 + g; h7 := h7 + h

  return wordHex h0 ++ wordHex h1 ++ wordHex h2 ++ wordHex h3 ++
         wordHex h4 ++ wordHex h5 ++ wordHex h6 ++ wordHex h7

#guard digestHex "".toUTF8 == "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
#guard digestHex "abc".toUTF8 == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"

end Sha256

/-! ## Canonical alpha-invariant serialization of Layer.Term and Layer.Theory -/

@[inline] private def pushSlice (dst src : ByteArray) (lo hi : Nat) : ByteArray := Id.run do
  let mut b := dst
  for i in [lo : hi] do
    b := b.push src[i]!
  return b

@[inline] private def pushBytes (dst src : ByteArray) : ByteArray :=
  pushSlice dst src 0 src.size

@[inline] private def pushStr (buf : ByteArray) (s : String) : ByteArray :=
  pushBytes buf s.toUTF8

partial def canonTermAux (buf : ByteArray) : Rsx.FromDedukti.Layer.Term → ByteArray
  | .sort .type => pushStr buf "(S0)"
  | .sort .kind => pushStr buf "(S1)"
  | .bvar i => pushStr buf s!"(V{i})"
  | .const name => pushStr buf s!"(C{name.utf8ByteSize}:{name})"
  | .app fn arg =>
    let b1 := pushStr buf "(A"
    let b2 := canonTermAux b1 fn
    let b3 := canonTermAux b2 arg
    pushStr b3 ")"
  | .lam dom body =>
    let b1 := pushStr buf "(L"
    let b2 := canonTermAux b1 dom
    let b3 := canonTermAux b2 body
    pushStr b3 ")"
  | .pi dom body =>
    let b1 := pushStr buf "(P"
    let b2 := canonTermAux b1 dom
    let b3 := canonTermAux b2 body
    pushStr b3 ")"

def termQ (t : Rsx.FromDedukti.Layer.Term) : String :=
  Sha256.digestHex (canonTermAux ByteArray.empty t)

def canonEntryAux (buf : ByteArray) : Entry → ByteArray
  | .constant name ty =>
    let b1 := pushStr buf s!"(D{name.utf8ByteSize}:{name}"
    pushStr (canonTermAux b1 ty) ")"
  | .rewrite rule =>
    let b1 := pushStr buf s!"(R{rule.variables}"
    let b2 := canonTermAux b1 rule.lhs
    let b3 := canonTermAux b2 rule.rhs
    pushStr b3 ")"

/-- Theory entries in Layer.Theory are stored in reverse declaration order;
    canonical theory_q hashes them in forward declaration order. -/
def theoryQ (theory : Theory) : String := Id.run do
  let mut buf := pushStr ByteArray.empty "(T"
  for entry in theory.reverse do
    buf := canonEntryAux buf entry
  buf := pushStr buf ")"
  return Sha256.digestHex buf

/-! ## Byte header directive and Dedukti 2.7 surface-syntax normalizer -/

private def isAsciiSpace (b : UInt8) : Bool :=
  b == 32 || b == 9 || b == 10 || b == 13 || b == 11 || b == 12

private def isIdentByte (b : UInt8) : Bool :=
  (b ≥ 48 && b ≤ 57) || (b ≥ 65 && b ≤ 90) || (b ≥ 97 && b ≤ 122) ||
  b == '_'.toNat.toUInt8 || b == '!'.toNat.toUInt8 || b == '?'.toNat.toUInt8 ||
  b == '@'.toNat.toUInt8 || b == '\''.toNat.toUInt8 || b == '-'.toNat.toUInt8

private def isDeclIdentByte (b : UInt8) : Bool :=
  (b ≥ 48 && b ≤ 57) || (b ≥ 65 && b ≤ 90) || (b ≥ 97 && b ≤ 122) ||
  b == '_'.toNat.toUInt8 || b == '!'.toNat.toUInt8 || b == '?'.toNat.toUInt8 ||
  b == '@'.toNat.toUInt8 || b == '\''.toNat.toUInt8

/-- Skip whitespace and `(; ... ;)` comments inside `ba` starting at `pos0`. -/
private def skipWsComments (ba : ByteArray) (pos0 : Nat) : Nat := Id.run do
  let n := ba.size
  let mut p := pos0
  while p < n do
    let b := ba[p]!
    if isAsciiSpace b then
      p := p + 1
    else if p + 1 < n && b == '('.toNat.toUInt8 && ba[p + 1]! == ';'.toNat.toUInt8 then
      let mut d := 1
      p := p + 2
      while p < n && d > 0 do
        if p + 1 < n && ba[p]! == '('.toNat.toUInt8 && ba[p + 1]! == ';'.toNat.toUInt8 then
          d := d + 1; p := p + 2
        else if p + 1 < n && ba[p]! == ';'.toNat.toUInt8 && ba[p + 1]! == ')'.toNat.toUInt8 then
          d := d - 1; p := p + 2
        else p := p + 1
    else
      break
  return p

/-- Scan one identifier (including `{|...|}` and `.qual` segments) from `pos0`. -/
private partial def scanIdentEnd (ba : ByteArray) (pos0 : Nat) : Nat := Id.run do
  let n := ba.size
  if pos0 >= n then return pos0
  let mut p := pos0
  let mut keepGoing := true
  while keepGoing && p < n do
    if p + 1 < n && ba[p]! == '{'.toNat.toUInt8 && ba[p + 1]! == '|'.toNat.toUInt8 then
      p := p + 2
      while p + 1 < n && !(ba[p]! == '|'.toNat.toUInt8 && ba[p + 1]! == '}'.toNat.toUInt8) do
        p := p + 1
      if p + 1 < n then p := p + 2 else p := n
    else if isDeclIdentByte ba[p]! then
      while p < n && isDeclIdentByte ba[p]! do p := p + 1
    else
      break
    if p < n && ba[p]! == '.'.toNat.toUInt8 then
      if (p + 2 < n && ba[p + 1]! == '{'.toNat.toUInt8 && ba[p + 2]! == '|'.toNat.toUInt8) ||
         (p + 1 < n && isDeclIdentByte ba[p + 1]!) then
        p := p + 1
      else
        keepGoing := false
    else
      keepGoing := false
  return p

/-- Check whether `s` contains a module-qualification dot `.` outside `{|...|}`,
    unwrapping `{|<mod>|}.<sym>` when the module prefix itself is escaped. -/
def firstQualPrefix (s : String) : Option String := Id.run do
  let ba := s.toUTF8
  let n := ba.size
  if n >= 5 && ba[0]! == '{'.toNat.toUInt8 && ba[1]! == '|'.toNat.toUInt8 then
    let mut k := 2
    while k + 1 < n && !(ba[k]! == '|'.toNat.toUInt8 && ba[k + 1]! == '}'.toNat.toUInt8) do
      k := k + 1
    if k + 2 < n && ba[k]! == '|'.toNat.toUInt8 && ba[k + 1]! == '}'.toNat.toUInt8 &&
        ba[k + 2]! == '.'.toNat.toUInt8 then
      return some (String.fromUTF8! (ba.extract 2 k))
  let mut i := 0
  let mut inEsc := false
  while i < n do
    if !inEsc && i + 1 < n && ba[i]! == '{'.toNat.toUInt8 && ba[i + 1]! == '|'.toNat.toUInt8 then
      inEsc := true; i := i + 2
    else if inEsc && i + 1 < n && ba[i]! == '|'.toNat.toUInt8 && ba[i + 1]! == '}'.toNat.toUInt8 then
      inEsc := false; i := i + 2
    else if !inEsc && ba[i]! == '.'.toNat.toUInt8 then
      return some (String.fromUTF8! (ba.extract 0 i))
    else
      i := i + 1
  return none

/-- Unwrap `{|<mod>|}.<rest>` into `<mod>.<rest>` so module prefixes match file stems. -/
def unwrapEscModPrefix (s : String) : String := Id.run do
  let ba := s.toUTF8
  let n := ba.size
  if n >= 5 && ba[0]! == '{'.toNat.toUInt8 && ba[1]! == '|'.toNat.toUInt8 then
    let mut k := 2
    while k + 1 < n && !(ba[k]! == '|'.toNat.toUInt8 && ba[k + 1]! == '}'.toNat.toUInt8) do
      k := k + 1
    if k + 2 < n && ba[k]! == '|'.toNat.toUInt8 && ba[k + 1]! == '}'.toNat.toUInt8 &&
        ba[k + 2]! == '.'.toNat.toUInt8 then
      return String.fromUTF8! (ba.extract 2 k) ++ String.fromUTF8! (ba.extract (k + 2) n)
  return s

@[inline] def isQualifiedSym (s : String) : Bool :=
  (firstQualPrefix s).isSome

/-- Desugar a single parameterized declaration slice `[lo : hi]` (without trailing `.`)
    if `<declName>` is immediately followed by `(`. Otherwise return `none`. -/
private def tryDesugarParamCmd (ba : ByteArray) (lo hi : Nat) : Option ByteArray := Id.run do
  let p0 := skipWsComments ba lo
  if p0 >= hi then return none
  let b0 := ba[p0]!
  if b0 == '#'.toNat.toUInt8 || b0 == '['.toNat.toUInt8 then return none
  let e1 := scanIdentEnd ba p0
  if e1 == p0 || e1 > hi then return none
  let tok1 := String.fromUTF8! (ba.extract p0 e1)
  let (kw, declName, afterName) :=
    if tok1 == "def" || tok1 == "thm" || tok1 == "injective" then
      let p2 := skipWsComments ba e1
      let e2 := scanIdentEnd ba p2
      if e2 == p2 || e2 > hi then ("", tok1, e1)
      else (tok1, String.fromUTF8! (ba.extract p2 e2), e2)
    else ("", tok1, e1)
  let mut p := skipWsComments ba afterName
  if p >= hi || ba[p]! != '('.toNat.toUInt8 then return none
  if p + 1 < hi && ba[p + 1]! == ';'.toNat.toUInt8 then return none

  -- Parse one or more `(x1 ... xk : Dom)` parameter groups
  let mut params : Array (String × String) := #[]
  while p < hi && ba[p]! == '('.toNat.toUInt8 && !(p + 1 < hi && ba[p + 1]! == ';'.toNat.toUInt8) do
    let grpStart := p + 1
    let mut depth := 1
    let mut cdepth := 0
    let mut inEsc := false
    let mut colonPos : Option Nat := none
    p := p + 1
    while p < hi && depth > 0 do
      if cdepth > 0 then
        if p + 1 < hi && ba[p]! == '('.toNat.toUInt8 && ba[p + 1]! == ';'.toNat.toUInt8 then
          cdepth := cdepth + 1; p := p + 2
        else if p + 1 < hi && ba[p]! == ';'.toNat.toUInt8 && ba[p + 1]! == ')'.toNat.toUInt8 then
          cdepth := cdepth - 1; p := p + 2
        else p := p + 1
      else if inEsc then
        if p + 1 < hi && ba[p]! == '|'.toNat.toUInt8 && ba[p + 1]! == '}'.toNat.toUInt8 then
          inEsc := false; p := p + 2
        else p := p + 1
      else if p + 1 < hi && ba[p]! == '('.toNat.toUInt8 && ba[p + 1]! == ';'.toNat.toUInt8 then
        cdepth := 1; p := p + 2
      else if p + 1 < hi && ba[p]! == '{'.toNat.toUInt8 && ba[p + 1]! == '|'.toNat.toUInt8 then
        inEsc := true; p := p + 2
      else if ba[p]! == '('.toNat.toUInt8 then
        depth := depth + 1; p := p + 1
      else if ba[p]! == ')'.toNat.toUInt8 then
        depth := depth - 1; p := p + 1
      else if depth == 1 && colonPos.isNone && ba[p]! == ':'.toNat.toUInt8 &&
          !(p + 1 < hi && ba[p + 1]! == '='.toNat.toUInt8) then
        colonPos := some p; p := p + 1
      else
        p := p + 1
    if depth != 0 then return none
    let grpEnd := p - 1
    let some cPos := colonPos | return none
    let domStr := (String.fromUTF8! (ba.extract (cPos + 1) grpEnd)).trim
    let mut nameStart := skipWsComments ba grpStart
    if nameStart >= cPos || domStr.isEmpty then return none
    while nameStart < cPos do
      let nameEnd := scanIdentEnd ba nameStart
      if nameEnd == nameStart || nameEnd > cPos then return none
      params := params.push (String.fromUTF8! (ba.extract nameStart nameEnd), domStr)
      nameStart := skipWsComments ba nameEnd
    p := skipWsComments ba p

  if params.isEmpty then return none
  -- Locate top-level `:` and/or `:=` in `[p : hi]`
  let mut topColon : Option Nat := none
  let mut topDefEq : Option Nat := none
  let mut q := p
  let mut pdepth := 0
  let mut cdepth := 0
  let mut inEsc := false
  while q < hi do
    if cdepth > 0 then
      if q + 1 < hi && ba[q]! == '('.toNat.toUInt8 && ba[q + 1]! == ';'.toNat.toUInt8 then
        cdepth := cdepth + 1; q := q + 2
      else if q + 1 < hi && ba[q]! == ';'.toNat.toUInt8 && ba[q + 1]! == ')'.toNat.toUInt8 then
        cdepth := cdepth - 1; q := q + 2
      else q := q + 1
    else if inEsc then
      if q + 1 < hi && ba[q]! == '|'.toNat.toUInt8 && ba[q + 1]! == '}'.toNat.toUInt8 then
        inEsc := false; q := q + 2
      else q := q + 1
    else if q + 1 < hi && ba[q]! == '('.toNat.toUInt8 && ba[q + 1]! == ';'.toNat.toUInt8 then
      cdepth := 1; q := q + 2
    else if q + 1 < hi && ba[q]! == '{'.toNat.toUInt8 && ba[q + 1]! == '|'.toNat.toUInt8 then
      inEsc := true; q := q + 2
    else if ba[q]! == '('.toNat.toUInt8 then
      pdepth := pdepth + 1; q := q + 1
    else if ba[q]! == ')'.toNat.toUInt8 then
      if pdepth > 0 then pdepth := pdepth - 1
      q := q + 1
    else if pdepth == 0 && q + 1 < hi && ba[q]! == ':'.toNat.toUInt8 && ba[q + 1]! == '='.toNat.toUInt8 && topDefEq.isNone then
      topDefEq := some q; q := q + 2
    else if pdepth == 0 && ba[q]! == ':'.toNat.toUInt8 && topColon.isNone && topDefEq.isNone then
      topColon := some q; q := q + 1
    else
      q := q + 1

  let retTyOpt : Option String :=
    match topColon with
    | some cIdx =>
      let endTy := topDefEq.getD hi
      some (String.fromUTF8! (ba.extract (cIdx + 1) endTy)).trim
    | none => none
  let bodyOpt : Option String :=
    match topDefEq with
    | some dIdx => some (String.fromUTF8! (ba.extract (dIdx + 2) hi)).trim
    | none => none
  if retTyOpt.isNone && bodyOpt.isNone then return none

  let headStr := if kw.isEmpty then declName else s!"{kw} {declName}"
  let tyPart := retTyOpt.map fun rt =>
    params.foldr (fun (bn, dm) acc => s!"({bn} : ({dm}) -> {acc})") s!"({rt})"
  let bodyPart := bodyOpt.map fun bd =>
    params.foldr (fun (bn, dm) acc => s!"({bn} : ({dm}) => {acc})") s!"({bd})"
  let full := headStr ++
    (match tyPart with | some tp => s!" : {tp}" | none => "") ++
    (match bodyPart with | some bp => s!" := {bp}" | none => "")
  return some full.toUTF8

private def desugarParamCommands (ba : ByteArray) : ByteArray := Id.run do
  let n := ba.size
  let mut out : ByteArray := ByteArray.empty
  let mut anyChanged := false
  let mut lastEmit := 0
  let mut cmdStart := 0
  let mut i := 0
  let mut cdepth := 0
  let mut inEsc := false
  let mut pdepth := 0
  while i < n do
    if cdepth > 0 then
      if i + 1 < n && ba[i]! == '('.toNat.toUInt8 && ba[i + 1]! == ';'.toNat.toUInt8 then
        cdepth := cdepth + 1; i := i + 2
      else if i + 1 < n && ba[i]! == ';'.toNat.toUInt8 && ba[i + 1]! == ')'.toNat.toUInt8 then
        cdepth := cdepth - 1; i := i + 2
      else i := i + 1
    else if inEsc then
      if i + 1 < n && ba[i]! == '|'.toNat.toUInt8 && ba[i + 1]! == '}'.toNat.toUInt8 then
        inEsc := false; i := i + 2
      else i := i + 1
    else if i + 1 < n && ba[i]! == '('.toNat.toUInt8 && ba[i + 1]! == ';'.toNat.toUInt8 then
      cdepth := 1; i := i + 2
    else if i + 1 < n && ba[i]! == '{'.toNat.toUInt8 && ba[i + 1]! == '|'.toNat.toUInt8 then
      inEsc := true; i := i + 2
    else if ba[i]! == '('.toNat.toUInt8 then
      pdepth := pdepth + 1; i := i + 1
    else if ba[i]! == ')'.toNat.toUInt8 then
      if pdepth > 0 then pdepth := pdepth - 1
      i := i + 1
    else if pdepth == 0 && ba[i]! == '.'.toNat.toUInt8 &&
        !(i + 1 < n && (isDeclIdentByte ba[i + 1]! ||
          (i + 2 < n && ba[i + 1]! == '{'.toNat.toUInt8 && ba[i + 2]! == '|'.toNat.toUInt8))) then
      if let some desug := tryDesugarParamCmd ba cmdStart i then
        if !anyChanged then
          out := ByteArray.mkEmpty (n + 256)
          anyChanged := true
        out := pushSlice out ba lastEmit cmdStart
        out := out.push ' '.toNat.toUInt8
        out := pushBytes out desug
        out := out.push '.'.toNat.toUInt8
        lastEmit := i + 1
      i := i + 1
      cmdStart := i
    else
      i := i + 1
  if !anyChanged then return ba
  if lastEmit < n then out := pushSlice out ba lastEmit n
  return out

/-- Fast zero-allocation pre-scan: can `ba` contain `) ->` or `) =>`? -/
private def mayHaveParenBinder (ba : ByteArray) : Bool := Id.run do
  let n := ba.size
  let mut i := 0
  while i < n do
    if ba[i]! == ')'.toNat.toUInt8 then
      let mut r := i + 1
      while r < n && isAsciiSpace ba[r]! do r := r + 1
      if r + 1 < n then
        let b0 := ba[r]!; let b1 := ba[r + 1]!
        if (b0 == '-'.toNat.toUInt8 && b1 == '>'.toNat.toUInt8) ||
           (b0 == '='.toNat.toUInt8 && b1 == '>'.toNat.toUInt8) then
          return true
        if b0 == '('.toNat.toUInt8 && b1 == ';'.toNat.toUInt8 then
          return true
      i := r
    else
      i := i + 1
  return false

/-- Scan a single unqualified binder identifier starting at `p` (zero allocations). -/
@[inline] private def scanUnqualIdent (ba : ByteArray) (p0 hi : Nat) : Nat := Id.run do
  if p0 >= hi then return p0
  if p0 + 1 < hi && ba[p0]! == '{'.toNat.toUInt8 && ba[p0 + 1]! == '|'.toNat.toUInt8 then
    let mut p := p0 + 2
    while p + 1 < hi && !(ba[p]! == '|'.toNat.toUInt8 && ba[p + 1]! == '}'.toNat.toUInt8) do p := p + 1
    return if p + 1 < hi then p + 2 else p0
  else if isDeclIdentByte ba[p0]! then
    let mut p := p0 + 1
    while p < hi && isDeclIdentByte ba[p]! do p := p + 1
    if p < hi && ba[p]! == '.'.toNat.toUInt8 then return p0
    if p - p0 == 4 && ba[p0]! == 'T'.toNat.toUInt8 && ba[p0 + 1]! == 'y'.toNat.toUInt8 &&
       ba[p0 + 2]! == 'p'.toNat.toUInt8 && ba[p0 + 3]! == 'e'.toNat.toUInt8 then return p0
    return p
  else
    return p0

/-- Rewrite Dedukti 2.7 parenthesized binders `(x1 ... xk : Dom) ->` / `=>`
    (with no top-level `:=` or arrow inside `(...)`) into `x1 : (Dom) -> ... ->` / `=>`
    accepted by `ByteReader.pTerm`, using zero heap allocations on non-matching `(`. -/
private def desugarParenBindersOnce (ba : ByteArray) : Bool × ByteArray := Id.run do
  if !mayHaveParenBinder ba then return (false, ba)
  let n := ba.size
  let mut out : ByteArray := ByteArray.empty
  let mut changed := false
  let mut lastEmit := 0
  let mut i := 0
  let mut cdepth := 0
  let mut inEsc := false
  while i < n do
    if cdepth > 0 then
      if i + 1 < n && ba[i]! == '('.toNat.toUInt8 && ba[i + 1]! == ';'.toNat.toUInt8 then
        cdepth := cdepth + 1; i := i + 2
      else if i + 1 < n && ba[i]! == ';'.toNat.toUInt8 && ba[i + 1]! == ')'.toNat.toUInt8 then
        cdepth := cdepth - 1; i := i + 2
      else i := i + 1
    else if inEsc then
      if i + 1 < n && ba[i]! == '|'.toNat.toUInt8 && ba[i + 1]! == '}'.toNat.toUInt8 then
        inEsc := false; i := i + 2
      else i := i + 1
    else if i + 1 < n && ba[i]! == '('.toNat.toUInt8 && ba[i + 1]! == ';'.toNat.toUInt8 then
      cdepth := 1; i := i + 2
    else if i + 1 < n && ba[i]! == '{'.toNat.toUInt8 && ba[i + 1]! == '|'.toNat.toUInt8 then
      inEsc := true; i := i + 2
    else if ba[i]! == '('.toNat.toUInt8 then
      let mut p := skipWsComments ba (i + 1)
      let mut nameCount := 0
      let mut okNames := true
      while okNames && p < n && ba[p]! != ':'.toNat.toUInt8 do
        let e := scanUnqualIdent ba p n
        if e == p then
          okNames := false
        else
          nameCount := nameCount + 1
          p := skipWsComments ba e
      if okNames && nameCount > 0 && p < n && ba[p]! == ':'.toNat.toUInt8 &&
          !(p + 1 < n && ba[p + 1]! == '='.toNat.toUInt8) then
        let domStart := p + 1
        let mut q := domStart
        let mut d := 1
        let mut cd := 0
        let mut ie := false
        let mut hasDefEq := false
        let mut hasTopArrow := false
        while q < n && d > 0 && !hasDefEq && !hasTopArrow do
          if cd > 0 then
            if q + 1 < n && ba[q]! == '('.toNat.toUInt8 && ba[q + 1]! == ';'.toNat.toUInt8 then cd := cd + 1; q := q + 2
            else if q + 1 < n && ba[q]! == ';'.toNat.toUInt8 && ba[q + 1]! == ')'.toNat.toUInt8 then cd := cd - 1; q := q + 2
            else q := q + 1
          else if ie then
            if q + 1 < n && ba[q]! == '|'.toNat.toUInt8 && ba[q + 1]! == '}'.toNat.toUInt8 then ie := false; q := q + 2
            else q := q + 1
          else if q + 1 < n && ba[q]! == '('.toNat.toUInt8 && ba[q + 1]! == ';'.toNat.toUInt8 then cd := 1; q := q + 2
          else if q + 1 < n && ba[q]! == '{'.toNat.toUInt8 && ba[q + 1]! == '|'.toNat.toUInt8 then ie := true; q := q + 2
          else if ba[q]! == '('.toNat.toUInt8 then d := d + 1; q := q + 1
          else if ba[q]! == ')'.toNat.toUInt8 then d := d - 1; q := q + 1
          else if d == 1 && q + 1 < n && ba[q]! == ':'.toNat.toUInt8 && ba[q + 1]! == '='.toNat.toUInt8 then
            hasDefEq := true; q := q + 2
          else if d == 1 && q + 1 < n &&
              ((ba[q]! == '-'.toNat.toUInt8 && ba[q + 1]! == '>'.toNat.toUInt8) ||
               (ba[q]! == '='.toNat.toUInt8 && ba[q + 1]! == '>'.toNat.toUInt8)) then
            hasTopArrow := true; q := q + 2
          else q := q + 1
        if d == 0 && !hasDefEq && !hasTopArrow then
          let domEnd := q - 1
          let r := skipWsComments ba q
          let arrowOpt : Option (String × Nat) :=
            if r + 1 < n && ba[r]! == '-'.toNat.toUInt8 && ba[r + 1]! == '>'.toNat.toUInt8 then
              some ("->", r + 2)
            else if r + 1 < n && ba[r]! == '='.toNat.toUInt8 && ba[r + 1]! == '>'.toNat.toUInt8 then
              some ("=>", r + 2)
            else none
          match arrowOpt with
          | some (arr, nextIdx) =>
            if !changed then
              out := ByteArray.mkEmpty (n + 256)
              changed := true
            out := pushSlice out ba lastEmit i
            let mut bnames : Array String := Array.mkEmpty nameCount
            let mut p2 := skipWsComments ba (i + 1)
            while p2 < p do
              let e2 := scanUnqualIdent ba p2 p
              bnames := bnames.push (String.fromUTF8! (ba.extract p2 e2))
              p2 := skipWsComments ba e2
            let domStr := (String.fromUTF8! (ba.extract domStart domEnd)).trim
            let repl := String.intercalate " " (bnames.toList.map fun bn => s!"{bn} : ({domStr}) {arr}")
            out := out.push ' '.toNat.toUInt8
            out := pushStr out repl
            out := out.push ' '.toNat.toUInt8
            lastEmit := nextIdx
            i := nextIdx
          | none => i := i + 1
        else i := i + 1
      else i := i + 1
    else i := i + 1
  if !changed then return (false, ba)
  if lastEmit < n then out := pushSlice out ba lastEmit n
  return (true, out)

private def desugarParenBinders (ba : ByteArray) : ByteArray := Id.run do
  if !mayHaveParenBinder ba then return ba
  let mut cur := ba
  while true do
    let (ch, nxt) := desugarParenBindersOnce cur
    cur := nxt
    if !ch then break
  return cur

private def isQueryDirective (kw : String) : Bool :=
  ["#EVAL", "#INFER", "#CHECK", "#CHECKNOT", "#ASSERT", "#ASSERTNOT", "#PRINT", "#GDT"].contains kw

private def isDkModuleIdentByte (b : UInt8) : Bool :=
  (b ≥ 48 && b ≤ 57) || (b ≥ 65 && b ≤ 90) || (b ≥ 97 && b ≤ 122) ||
  b == '_'.toNat.toUInt8

private def scanModuleDirective (ba : ByteArray) (kw : String) (arg : Nat) : Except String (String × Nat) := do
  let mut start := arg
  while start < ba.size && [9, 13, 32].contains ba[start]! do
    start := start + 1
  let mut stop := start
  while stop < ba.size && isDkModuleIdentByte ba[stop]! do
    stop := stop + 1
  let dot := skipWsComments ba stop
  if start == arg || start == stop || dot >= ba.size || ba[dot]! != '.'.toNat.toUInt8 then
    throw s!"malformed_directive:{kw}"
  return (String.fromUTF8! (ba.extract start stop), dot + 1)

/-- Scan through a string or escaped identifier, including lexer escape pairs. -/
private def scanDirectiveLiteral (ba : ByteArray) (start : Nat) (endByte : UInt8)
    (secondEndByte : Option UInt8) : Option Nat := Id.run do
  let mut p := start
  while p < ba.size do
    if ba[p]! == '\\'.toNat.toUInt8 then
      p := p + 2
    else if ba[p]! == endByte then
      match secondEndByte with
      | none => return some (p + 1)
      | some b =>
        if p + 1 < ba.size && ba[p + 1]! == b then return some (p + 2)
        p := p + 1
    else
      p := p + 1
  return none

/-- One identifier segment and whether it can qualify another segment in lexer.mll. -/
private def scanDkIdentSegment (ba : ByteArray) (start : Nat) : Option (Nat × Bool) := Id.run do
  if start >= ba.size then return some (start, false)
  let b := ba[start]!
  if b == '{'.toNat.toUInt8 && start + 1 < ba.size && ba[start + 1]! == '|'.toNat.toUInt8 then
    return (scanDirectiveLiteral ba (start + 2) '|'.toNat.toUInt8 (some '}'.toNat.toUInt8)).map
      (fun stop => (stop, true))
  if !(isDkModuleIdentByte b || b == '!'.toNat.toUInt8 || b == '?'.toNat.toUInt8) then
    return some (start, false)
  let mut stop := start
  let mut moduleName := true
  while stop < ba.size do
    let b := ba[stop]!
    if isDkModuleIdentByte b then
      stop := stop + 1
    else if b == '!'.toNat.toUInt8 || b == '?'.toNat.toUInt8 || b == '\''.toNat.toUInt8 then
      moduleName := false
      stop := stop + 1
    else
      break
  return some (stop, moduleName)

private def scanDkReference (ba : ByteArray) (start : Nat) : Option (Nat × Option Nat) := do
  let (stop, mayQualify) ← scanDkIdentSegment ba start
  if mayQualify && stop < ba.size && ba[stop]! == '.'.toNat.toUInt8 then
    let (qualifiedEnd, _) ← scanDkIdentSegment ba (stop + 1)
    if qualifiedEnd > stop + 1 then return (qualifiedEnd, some stop)
  return (stop, none)

/-- Omit the supported checker queries from the theory. Their grammar and verdicts
    are checked at E0. An unknown directive cannot be consumed as a query operand. -/
private def scanQueryDirective (ba : ByteArray) (kw : String) (arg : Nat) : Except String Nat := do
  let start := skipWsComments ba arg
  if kw == "#PRINT" then
    if start >= ba.size || ba[start]! != '"'.toNat.toUInt8 then
      throw "malformed_directive:#PRINT"
    let some stop := scanDirectiveLiteral ba (start + 1) '"'.toNat.toUInt8 none
      | throw "unterminated_directive:#PRINT"
    let dot := skipWsComments ba stop
    if dot >= ba.size || ba[dot]! != '.'.toNat.toUInt8 then
      throw "malformed_directive:#PRINT"
    return dot + 1
  let mut p := start
  while p < ba.size do
    let b := ba[p]!
    if b == '#'.toNat.toUInt8 then
      throw s!"unterminated_directive:{kw}"
    else if b == '.'.toNat.toUInt8 then
      if p == start then throw s!"malformed_directive:{kw}"
      return p + 1
    else if b == '"'.toNat.toUInt8 then
      throw s!"malformed_directive:{kw}"
    else
      let next := skipWsComments ba p
      if next > p then
        p := next
      else
        let some (stop, _) := scanDkReference ba p
          | throw s!"unterminated_directive:{kw}"
        p := max (p + 1) stop
  throw s!"unterminated_directive:{kw}"

private def scanRuleLabel (ba : ByteArray) (start : Nat) : Option Nat := do
  let nameStart := skipWsComments ba start
  let (stop, _) ← scanDkReference ba nameStart
  let close := skipWsComments ba stop
  if stop == nameStart || close >= ba.size || ba[close]! != '}'.toNat.toUInt8 then none else do
    let context := skipWsComments ba (close + 1)
    if context < ba.size && ba[context]! == '['.toNat.toUInt8 then some context else none

private def copyReference (ba out : ByteArray) (start stop : Nat) : Except String ByteArray := do
  let mut i := start
  while i + 2 < stop do
    if ba[i]! == '\\'.toNat.toUInt8 then
      if ba[i + 1]! == '|'.toNat.toUInt8 && ba[i + 2]! == '}'.toNat.toUInt8 then
        throw "unsupported_escaped_identifier_delimiter"
      i := i + 2
    else
      i := i + 1
  return pushSlice out ba start stop

/-- Normalize known directives and legacy Dedukti surface syntax outside
    `(; ... ;)` comments and `{|...|}` escapes. -/
def preprocessDirectives (defaultMod : String) (ba : ByteArray) :
    Except String ByteArray := do
  let n := ba.size
  let mut out := ByteArray.mkEmpty n
  let mut i := 0
  let mut commentDepth := 0
  let mut atCmdStart := true
  let mut inRuleAfterArrow := false
  while i < n do
    let b := ba[i]!
    if commentDepth > 0 then
      if i + 1 < n && b == '('.toNat.toUInt8 && ba[i + 1]! == ';'.toNat.toUInt8 then
        commentDepth := commentDepth + 1
        out := (out.push b).push ba[i + 1]!
        i := i + 2
      else if i + 1 < n && b == ';'.toNat.toUInt8 && ba[i + 1]! == ')'.toNat.toUInt8 then
        commentDepth := commentDepth - 1
        out := (out.push b).push ba[i + 1]!
        i := i + 2
      else
        out := out.push b
        i := i + 1
    else if i + 1 < n && b == '('.toNat.toUInt8 && ba[i + 1]! == ';'.toNat.toUInt8 then
      commentDepth := 1
      out := (out.push b).push ba[i + 1]!
      i := i + 2
    else if i + 1 < n && b == '{'.toNat.toUInt8 && ba[i + 1]! == '|'.toNat.toUInt8 then
      let some (stop, _) := scanDkReference ba i | throw "dk_unclosed_identifier"
      out ← copyReference ba out i stop
      atCmdStart := false
      i := stop
    else if isAsciiSpace b then
      out := out.push b
      i := i + 1
    else if b == '#'.toNat.toUInt8 then
      let mut j := i + 1
      while j < n && isIdentByte ba[j]! do
        j := j + 1
      let kw := String.fromUTF8! (ba.extract i j)
      if !atCmdStart then throw s!"misplaced_directive:{kw}"
      if kw == "#REQUIRE" then
        let (name, stop) ← scanModuleDirective ba kw j
        out := pushStr out s!"#REQUIRE {name}. "
        i := stop
      else
        let stop ← if kw == "#NAME" then do
            let (name, stop) ← scanModuleDirective ba kw j
            unless name == defaultMod do throw s!"module_name_mismatch:{name}:{defaultMod}"
            pure stop
          else if isQueryDirective kw then
            scanQueryDirective ba kw j
          else
            throw s!"unsupported_directive:{kw}"
        for k in [i : stop] do
          out := out.push (if ba[k]! == '\n'.toNat.toUInt8 then '\n'.toNat.toUInt8 else ' '.toNat.toUInt8)
        atCmdStart := true
        inRuleAfterArrow := false
        i := stop
    else if i + 2 < n && b == '-'.toNat.toUInt8 && ba[i + 1]! == '-'.toNat.toUInt8 && ba[i + 2]! == '>'.toNat.toUInt8 then
      out := ((out.push b).push ba[i + 1]!).push ba[i + 2]!
      inRuleAfterArrow := true
      atCmdStart := false
      i := i + 3
    else if b == '['.toNat.toUInt8 then
      if !atCmdStart && inRuleAfterArrow then
        out := (out.push '.'.toNat.toUInt8).push ' '.toNat.toUInt8
        inRuleAfterArrow := false
      out := out.push b
      atCmdStart := false
      i := i + 1
    else if b == '{'.toNat.toUInt8 then
      if atCmdStart || inRuleAfterArrow then
        if let some context := scanRuleLabel ba (i + 1) then
          -- Rule names are diagnostic labels. Preserve the rule and group order.
          if inRuleAfterArrow then out := out.push '.'.toNat.toUInt8
          out := out.push ' '.toNat.toUInt8
          atCmdStart := true
          inRuleAfterArrow := false
          i := context
          continue
      if !atCmdStart then throw "unsupported_conditional_pattern"
      -- Holide's legacy opaque theorem syntax predates the 2.7 grammar.
      let mut close := i + 1
      while close < n && ba[close]! != '}'.toNat.toUInt8 do close := close + 1
      let colon := skipWsComments ba (close + 1)
      if close == i + 1 || colon >= n || ba[colon]! != ':'.toNat.toUInt8 then
        throw "malformed_rule_label"
      let rawName := String.fromUTF8! (ba.extract (i + 1) close)
      let safeName := rawName.replace "-" "_2D"
      out := pushStr out s!"thm {safeName}"
      atCmdStart := false
      i := close + 1
    else if atCmdStart && isDeclIdentByte b then
      let e := scanIdentEnd ba i
      let kw0 := String.fromUTF8! (ba.extract i e)
      if kw0 == "private" || kw0 == "local" then
        let nextNonWs := skipWsComments ba e
        if nextNonWs < n && ba[nextNonWs]! != ':'.toNat.toUInt8 &&
            ba[nextNonWs]! != '('.toNat.toUInt8 then
          out := out.push ' '.toNat.toUInt8
          i := e
        else
          out := pushSlice out ba i e
          atCmdStart := false
          i := e
      else if kw0 == "defac" || kw0 == "defacu" then
        throw s!"unsupported_algebraic_conversion:{kw0}"
      else if kw0 == "injective" then
        let nextNonWs := skipWsComments ba e
        if nextNonWs < n && ba[nextNonWs]! == ':'.toNat.toUInt8 then
          out := pushStr out "{|injective|}"
        else
          out := pushSlice out ba i e
        atCmdStart := false
        i := e
      else
        out := pushSlice out ba i e
        atCmdStart := false
        i := e
    else if isDeclIdentByte b then
      let some (stop, _) := scanDkReference ba i | throw "dk_unclosed_identifier"
      let stop := max stop (i + 1)
      out ← copyReference ba out i stop
      i := stop
    else if b == '.'.toNat.toUInt8 then
      out := (out.push b).push ' '.toNat.toUInt8
      atCmdStart := true
      inRuleAfterArrow := false
      i := i + 1
    else
      out := out.push b
      atCmdStart := false
      i := i + 1
  return desugarParenBinders (desugarParamCommands out)

/-! ## Module dependency extraction and topological ordering -/

instance : Inhabited Rsx.FromDedukti.Layer.Term := ⟨.sort .type⟩
instance : Inhabited Entry := ⟨.constant "" (.sort .type)⟩

structure ParsedModule where
  path : System.FilePath
  modName : String
  commands : Array Command
  deriving Inhabited

private partial def collectExtModsTerm (selfMod : String) (knownMods : Std.HashSet String)
    (bound : Std.HashSet String) (acc : Std.HashSet String) : Term → Std.HashSet String
  | .type => acc
  | .name s =>
    if bound.contains s then acc
    else
      match firstQualPrefix s with
      | some m =>
        if m != selfMod && knownMods.contains m then acc.insert m else acc
      | none => acc
  | .app f a => collectExtModsTerm selfMod knownMods bound (collectExtModsTerm selfMod knownMods bound acc f) a
  | .pi b d body =>
    let bound' := match b with | some bn => bound.insert bn | none => bound
    collectExtModsTerm selfMod knownMods bound' (collectExtModsTerm selfMod knownMods bound acc d) body
  | .lam b d body =>
    let acc1 := match d with | some dt => collectExtModsTerm selfMod knownMods bound acc dt | none => acc
    collectExtModsTerm selfMod knownMods (bound.insert b) acc1 body
  | .letIn b d v body =>
    let acc1 := collectExtModsTerm selfMod knownMods bound acc d
    let acc2 := collectExtModsTerm selfMod knownMods bound acc1 v
    collectExtModsTerm selfMod knownMods (bound.insert b) acc2 body

private def moduleDeps (m : ParsedModule) (knownMods : Std.HashSet String) : List String := Id.run do
  let mut deps : Std.HashSet String := {}
  for cmd in m.commands do
    match cmd with
    | .require req =>
      if req != m.modName && knownMods.contains req then deps := deps.insert req
    | .decl _ _ ty body =>
      if let some t := ty then deps := collectExtModsTerm m.modName knownMods {} deps t
      if let some b := body then deps := collectExtModsTerm m.modName knownMods {} deps b
    | .rule ctx lhs rhs =>
      let mut scope : Std.HashSet String := {}
      for (b, dom) in ctx do
        if let some d := dom then deps := collectExtModsTerm m.modName knownMods scope deps d
        scope := scope.insert b
      deps := collectExtModsTerm m.modName knownMods scope deps lhs
      deps := collectExtModsTerm m.modName knownMods scope deps rhs
  return deps.toList

partial def topoSortModules (mods : Array ParsedModule) : Except String (Array ParsedModule) := do
  let sortedInput := mods.qsort (fun a b => a.modName < b.modName)
  let mut known : Std.HashSet String := {}
  let mut byName : Std.HashMap String Nat := {}
  for i in [0 : sortedInput.size] do
    let m := sortedInput[i]!
    if known.contains m.modName then
      throw s!"duplicate_module_name:{m.modName}"
    known := known.insert m.modName
    byName := byName.insert m.modName i
  let depsArr : Array (List String) := sortedInput.map (fun m => moduleDeps m known)
  let mut emitted : Std.HashSet String := {}
  let mut result : Array ParsedModule := Array.mkEmpty sortedInput.size
  while emitted.size < sortedInput.size do
    let mut pick : Option Nat := none
    for i in [0 : sortedInput.size] do
      let m := sortedInput[i]!
      if !emitted.contains m.modName && depsArr[i]!.all (emitted.contains ·) then
        pick := some i
        break
    match pick with
    | some idx =>
      emitted := emitted.insert sortedInput[idx]!.modName
      result := result.push sortedInput[idx]!
    | none =>
      throw "module_dependency_cycle"
  return result

/-! ## Bidirectional Elaboration to Frozen `Layer.Term` and `Layer.Rule` -/

structure Scope where
  depth : Nat := 0
  byName : Std.HashMap String Nat := {}
  byLevel : Array (Option Rsx.FromDedukti.Layer.Term) := #[]
  patTypes : Std.HashMap Nat (Nat × Rsx.FromDedukti.Layer.Term) := {}

namespace Scope
def empty : Scope := {}

@[inline] def push (sc : Scope) (bOpt : Option String) (domOpt : Option Rsx.FromDedukti.Layer.Term) : Scope :=
  let lvl := sc.depth
  let byName' := match bOpt with
    | some b => sc.byName.insert b lvl
    | none => sc.byName
  { sc with depth := lvl + 1, byName := byName', byLevel := sc.byLevel.push domOpt }

@[inline] def lookupIdx (sc : Scope) (name : String) : Option Nat :=
  sc.byName[name]?.map fun lvl => sc.depth - 1 - lvl

@[inline] def typeAtIdx (sc : Scope) (idx : Nat) : Option Rsx.FromDedukti.Layer.Term :=
  if idx < sc.depth then
    let lvl := sc.depth - 1 - idx
    match sc.byLevel[lvl]? with
    | some (some ty) => some (ty.lift 0 (idx + 1))
    | _ =>
      match sc.patTypes[lvl]? with
      | some (baseDepth, ty0) => some (ty0.lift 0 (sc.depth - baseDepth))
      | none => none
  else none
end Scope

private def qualifySymbol (modName : String) (localDecls : Std.HashSet String) (raw0 : String) : String :=
  let raw := unwrapEscModPrefix raw0
  if isQualifiedSym raw then raw
  else if localDecls.contains raw then
    if modName.isEmpty then raw else s!"{modName}.{raw}"
  else raw

private def peelPiSyntactic : Rsx.FromDedukti.Layer.Term →
    Option (Rsx.FromDedukti.Layer.Term × Rsx.FromDedukti.Layer.Term)
  | .pi dom cod => some (dom, cod)
  | _ => none

private abbrev ElabM := ExceptT String IO
private abbrev PeelFn := Rsx.FromDedukti.Layer.Term → ElabM (Option (Rsx.FromDedukti.Layer.Term × Rsx.FromDedukti.Layer.Term))

private inductive TermU where
  | type
  | name (s : String)
  | app (u : Bool) (fn arg : TermU)
  | pi (u : Bool) (binder : Option String) (dom body : TermU)
  | lam (u : Bool) (binder : String) (dom : Option TermU) (body : TermU)
  | letIn (u : Bool) (binder : String) (dom val body : TermU)
  deriving Inhabited

@[inline] private def termUHasUntyped : TermU → Bool
  | .type | .name _ => false
  | .app u _ _ | .pi u _ _ _ | .lam u _ _ _ | .letIn u _ _ _ _ => u

private partial def toTermU : Term → TermU
  | .type => .type
  | .name s => .name s
  | .app f a =>
    let fu := toTermU f; let au := toTermU a
    .app (termUHasUntyped fu || termUHasUntyped au) fu au
  | .pi b d body =>
    let du := toTermU d; let bu := toTermU body
    .pi (termUHasUntyped du || termUHasUntyped bu) b du bu
  | .lam b none body =>
    let bu := toTermU body
    .lam true b none bu
  | .lam b (some d) body =>
    let du := toTermU d; let bu := toTermU body
    .lam (termUHasUntyped du || termUHasUntyped bu) b (some du) bu
  | .letIn b d v body =>
    let du := toTermU d; let vu := toTermU v; let bu := toTermU body
    .letIn (termUHasUntyped du || termUHasUntyped vu || termUHasUntyped bu) b du vu bu

private partial def hasUntypedLam (t : Term) : Bool :=
  termUHasUntyped (toTermU t)

private def unrollAppU : TermU → List TermU → TermU × List TermU
  | .app _ fn arg, args => unrollAppU fn (arg :: args)
  | head, args => (head, args)

private partial def elabTermU (modName : String) (localDecls : Std.HashSet String)
    (sigTypes : Std.HashMap String Rsx.FromDedukti.Layer.Term) (peelNorm : PeelFn)
    (scope : Scope) (expected : Option Rsx.FromDedukti.Layer.Term) (t : TermU) :
    ElabM Rsx.FromDedukti.Layer.Term := do
  match t with
  | .type => pure (.sort .type)
  | .name s =>
    match scope.lookupIdx s with
    | some idx => pure (.bvar idx)
    | none => pure (.const (qualifySymbol modName localDecls s))
  | .pi _ binder dom body =>
    let domL ← elabTermU modName localDecls sigTypes peelNorm scope (some (.sort .type)) dom
    let bodyL ← elabTermU modName localDecls sigTypes peelNorm (scope.push binder (some domL)) none body
    return .pi domL bodyL
  | .lam _ binder (some dom) body =>
    let domL ← elabTermU modName localDecls sigTypes peelNorm scope (some (.sort .type)) dom
    let nextExp ← match expected with
      | none => pure none
      | some expTy =>
        if termUHasUntyped body then pure ((← peelNorm expTy).map Prod.snd)
        else pure ((peelPiSyntactic expTy).map Prod.snd)
    let bodyL ← elabTermU modName localDecls sigTypes peelNorm (scope.push (some binder) (some domL)) nextExp body
    return .lam domL bodyL
  | .lam _ binder none body =>
    let some expTy := expected | throw s!"missing_lambda_domain:{binder}"
    let some (domL, codL) ← peelNorm expTy | throw s!"missing_lambda_domain:{binder}"
    let bodyL ← elabTermU modName localDecls sigTypes peelNorm (scope.push (some binder) (some domL)) (some codL) body
    return .lam domL bodyL
  | .letIn _ binder dom val body =>
    let domL ← elabTermU modName localDecls sigTypes peelNorm scope (some (.sort .type)) dom
    let valL ← elabTermU modName localDecls sigTypes peelNorm scope (some domL) val
    let bodyL ← elabTermU modName localDecls sigTypes peelNorm
      (scope.push (some binder) (some domL)) (expected.map (Rsx.FromDedukti.Layer.Term.lift 0 1 ·)) body
    return .app (.lam domL bodyL) valL
  | .app .. =>
    let (head, args) := unrollAppU t []
    let headL ← elabTermU modName localDecls sigTypes peelNorm scope none head
    let needNorm := args.any termUHasUntyped
    let mut curFnTy : Option Rsx.FromDedukti.Layer.Term :=
      if !needNorm then none
      else match headL with
      | .const cname => sigTypes[cname]?
      | .bvar idx => scope.typeAtIdx idx
      | _ => none
    let mut acc := headL
    for arg in args do
      let (argExp, nextFnTy) ← match curFnTy with
        | none => pure (none, none)
        | some fty =>
          let peeled ← if needNorm then peelNorm fty else pure (peelPiSyntactic fty)
          match peeled with
          | some (dom, cod) => pure (some dom, some cod)
          | none => pure (none, none)
      let argL ← elabTermU modName localDecls sigTypes peelNorm scope argExp arg
      acc := .app acc argL
      curFnTy := nextFnTy.map (fun cod => cod.instantiate argL)
    return acc

def elabTerm (modName : String) (localDecls : Std.HashSet String)
    (sigTypes : Std.HashMap String Rsx.FromDedukti.Layer.Term) (peelNorm : PeelFn)
    (scope : Scope) (expected : Option Rsx.FromDedukti.Layer.Term) (t : Term) :
    ElabM Rsx.FromDedukti.Layer.Term :=
  elabTermU modName localDecls sigTypes peelNorm scope expected (toTermU t)

/-- Replace anonymous pattern wildcards `_` on a rule LHS with fresh pattern variables. -/
partial def freshenWildcards (bound : List (Option String)) (nextIdx : Nat) :
    Term → Term × Nat × List String
  | .type => (.type, nextIdx, [])
  | .name "_" =>
    if bound.contains (some "_") then (.name "_", nextIdx, [])
    else
      let w := s!"#wild_{nextIdx}"
      (.name w, nextIdx + 1, [w])
  | .name s => (.name s, nextIdx, [])
  | .app fn arg =>
    let (fn', n1, ws1) := freshenWildcards bound nextIdx fn
    let (arg', n2, ws2) := freshenWildcards bound n1 arg
    (.app fn' arg', n2, ws1 ++ ws2)
  | .pi b dom body =>
    let (dom', n1, ws1) := freshenWildcards bound nextIdx dom
    let (body', n2, ws2) := freshenWildcards (b :: bound) n1 body
    (.pi b dom' body', n2, ws1 ++ ws2)
  | .lam b dom body =>
    let (dom', n1, ws1) :=
      match dom with
      | some d =>
        let (d', n', ws') := freshenWildcards bound nextIdx d
        (some d', n', ws')
      | none => (none, nextIdx, [])
    let (body', n2, ws2) := freshenWildcards (some b :: bound) n1 body
    (.lam b dom' body', n2, ws1 ++ ws2)
  | .letIn b dom val body =>
    let (dom', n1, ws1) := freshenWildcards bound nextIdx dom
    let (val', n2, ws2) := freshenWildcards bound n1 val
    let (body', n3, ws3) := freshenWildcards (some b :: bound) n2 body
    (.letIn b dom' val' body', n3, ws1 ++ ws2 ++ ws3)

private def unrollLayerApp : Rsx.FromDedukti.Layer.Term → List Rsx.FromDedukti.Layer.Term →
    Rsx.FromDedukti.Layer.Term × List Rsx.FromDedukti.Layer.Term
  | .app f a, args => unrollLayerApp f (a :: args)
  | h, args => (h, args)

/-- Infer the target type of a rule LHS (and types of unannotated pattern variables)
    from constant signatures so untyped lambdas on the RHS get domains. -/
private partial def inferRuleLhsAndPatTypes (sigTypes : Std.HashMap String Rsx.FromDedukti.Layer.Term)
    (peelNorm : PeelFn) (baseDepth : Nat) (termL : Rsx.FromDedukti.Layer.Term)
    (acc : Std.HashMap Nat (Nat × Rsx.FromDedukti.Layer.Term)) :
    ElabM (Option Rsx.FromDedukti.Layer.Term × Std.HashMap Nat (Nat × Rsx.FromDedukti.Layer.Term)) := do
  let (h, args) := unrollLayerApp termL []
  let .const cname := h | return (none, acc)
  let some initTy := sigTypes[cname]? | return (none, acc)
  let mut curTy := initTy
  let mut patAcc := acc
  for arg in args do
    match ← peelNorm curTy with
    | some (dom, cod) =>
      match arg with
      | .bvar idx =>
        if idx < baseDepth then
          let lvl := baseDepth - 1 - idx
          if !patAcc.contains lvl then
            patAcc := patAcc.insert lvl (baseDepth, dom)
      | .app .. =>
        let (_, patAcc') ← inferRuleLhsAndPatTypes sigTypes peelNorm baseDepth arg patAcc
        patAcc := patAcc'
      | _ => pure ()
      curTy := cod.instantiate arg
    | none => return (none, patAcc)
  return (some curTy, patAcc)

def elabRule (modName : String) (localDecls : Std.HashSet String)
    (sigTypes : Std.HashMap String Rsx.FromDedukti.Layer.Term) (peelNorm : PeelFn)
    (ctx : List (String × Option Term)) (lhs rhs : Term) : ElabM Rule := do
  let explicitNames := ctx.map (fun (n, _) => some n)
  let (lhsFresh, _, wilds) := freshenWildcards explicitNames 0 lhs
  let mut scope : Scope := Scope.empty
  for w in wilds do
    scope := scope.push (some w) none
  for (bname, domOpt) in ctx do
    let domL ← match domOpt with
      | some d => some <$> elabTerm modName localDecls sigTypes peelNorm scope (some (.sort .type)) d
      | none => pure none
    scope := scope.push (some bname) domL
  let lhsL ← elabTerm modName localDecls sigTypes peelNorm scope none lhsFresh
  let (rhsExp, scopeRhs) ←
    if hasUntypedLam rhs then
      let (expOpt, patMap) ← inferRuleLhsAndPatTypes sigTypes peelNorm scope.depth lhsL scope.patTypes
      pure (expOpt, { scope with patTypes := patMap })
    else
      pure (none, scope)
  let rhsL ← elabTerm modName localDecls sigTypes peelNorm scopeRhs rhsExp rhs
  return ⟨scope.depth, lhsL, rhsL⟩

/-! ## Constant collection and term size / HO-pattern detection -/

partial def collectConsts (acc : Std.HashSet String) : Rsx.FromDedukti.Layer.Term → Std.HashSet String
  | .sort _ | .bvar _ => acc
  | .const c => acc.insert c
  | .app f a => collectConsts (collectConsts acc f) a
  | .lam d b | .pi d b => collectConsts (collectConsts acc d) b

partial def termNodes : Rsx.FromDedukti.Layer.Term → Nat
  | .sort _ | .bvar _ | .const _ => 1
  | .app f a | .lam f a | .pi f a => 1 + termNodes f + termNodes a

partial def hasHigherOrderPattern (depth : Nat) : Rsx.FromDedukti.Layer.Term → Bool
  | .sort _ | .bvar _ | .const _ => false
  | .app fn arg =>
    let hoHead := match fn.head with
      | .bvar idx => idx ≥ depth
      | _ => false
    hoHead || hasHigherOrderPattern depth fn || hasHigherOrderPattern depth arg
  | .lam d b | .pi d b => hasHigherOrderPattern depth d || hasHigherOrderPattern (depth + 1) b

/-! ## Rendering a self-contained slice to `.dk` for differential planted-fault checks -/

private def hexByte (b : UInt8) : String :=
  let hi := (b.toNat >>> 4) &&& 0xf
  let lo := b.toNat &&& 0xf
  let hc := Char.ofNat (if hi < 10 then 48 + hi else 87 + hi)
  let lc := Char.ofNat (if lo < 10 then 48 + lo else 87 + lo)
  String.mk [hc, lc]

private def dkSafeIdent (s : String) : String := Id.run do
  let ba := s.toUTF8
  let mut out := "s_"
  for i in [0 : ba.size] do
    let b := ba[i]!
    if (b ≥ 48 && b ≤ 57) || (b ≥ 65 && b ≤ 90) || (b ≥ 97 && b ≤ 122) || b == '_'.toNat.toUInt8 then
      out := out.push (Char.ofNat b.toNat)
    else if b == '.'.toNat.toUInt8 then
      out := out ++ "__"
    else
      out := out ++ "_x" ++ hexByte b
  return out

private partial def renderDkTerm (inRuleLhs : Bool) (locals : List String) : Rsx.FromDedukti.Layer.Term → Except String String
  | .sort .type => pure "Type"
  | .sort .kind => throw "cannot_render_kind"
  | .bvar i =>
    match locals[i]? with
    | some v => pure v
    | none => throw s!"unbound_bvar:{i}"
  | .const name => pure (dkSafeIdent name)
  | t@(.app ..) => do
    let (h, args) := unrollLayerApp t []
    let parts ← (h :: args).mapM (renderDkTerm inRuleLhs locals)
    return "(" ++ String.intercalate " " parts ++ ")"
  | .lam dom body => do
    let v := s!"v_{locals.length}"
    if inRuleLhs then
      return s!"({v} => {← renderDkTerm true (v :: locals) body})"
    else
      return s!"({v} : {← renderDkTerm false locals dom} => {← renderDkTerm false (v :: locals) body})"
  | .pi dom body => do
    let v := s!"v_{locals.length}"
    return s!"({v} : {← renderDkTerm inRuleLhs locals dom} -> {← renderDkTerm inRuleLhs (v :: locals) body})"

private def renderDkSlice (prefixEntriesForward : List Entry) (targetName : String)
    (stmt proof : Rsx.FromDedukti.Layer.Term) : Except String String := do
  let mut definable : Std.HashSet String := {}
  for e in prefixEntriesForward do
    if let .rewrite r := e then
      if let .const h := r.lhs.head then definable := definable.insert h
  let mut lines : Array String := #[]
  for e in prefixEntriesForward do
    match e with
    | .constant cname ty =>
      let kw := if definable.contains cname then "def " else ""
      lines := lines.push s!"{kw}{dkSafeIdent cname} : {← renderDkTerm false [] ty}."
    | .rewrite r =>
      let vars := (List.range r.variables).map (fun i => s!"r_{i}")
      let (.const h, args) := unrollLayerApp r.lhs [] | continue
      if hasHigherOrderPattern 0 r.lhs then continue
      let lhsStr := String.intercalate " " (dkSafeIdent h :: (← args.mapM (renderDkTerm true vars)))
      let ctxStr := String.intercalate ", " vars.reverse
      lines := lines.push s!"[{ctxStr}] {lhsStr} --> {← renderDkTerm false vars r.rhs}."
  lines := lines.push s!"thm {dkSafeIdent targetName} : {← renderDkTerm false [] stmt} := {← renderDkTerm false [] proof}."
  return String.intercalate "\n" lines.toList ++ "\n"

/-! ## Lazy WHNF with Shared Closures (ported from Dedukti `kernel/reduction.ml` + `kernel/matching.ml`) -/

namespace SharedWhnf

inductive Cell where
  | thunk (ctx : Array Nat) (term : Rsx.FromDedukti.Layer.Term) (stack : Array Nat)
  | evaluating (ctx : Array Nat) (term : Rsx.FromDedukti.Layer.Term) (stack : Array Nat)
  | whnf  (ctx : Array Nat) (head : Rsx.FromDedukti.Layer.Term) (stack : Array Nat)
  deriving Inhabited

structure Mach where
  cells : Array Cell := #[]
  constZeroCache : Std.HashMap String Nat := {}
  reifyCache : Std.HashMap Nat Rsx.FromDedukti.Layer.Term := {}
  steps : Nat := 0
  recDepth : Nat := 0
  startMs : Nat := 0
  wallMs : Nat := 60000
  eta : Bool := false

abbrev M := StateT Mach (ExceptT String IO)

@[inline] private def tickStep : M Unit := do
  let st ← get
  let s' := st.steps + 1
  set { st with steps := s' }
  if (s' &&& 2047) == 0 then
    let now ← IO.monoMsNow
    if now - st.startMs > st.wallMs then
      throw "wall_exceeded"

@[inline] private def allocCell (c : Cell) : M Nat := do
  let st ← get
  let id := st.cells.size
  set { st with cells := st.cells.push c }
  return id

private def unrollAppSpine : Rsx.FromDedukti.Layer.Term → List Rsx.FromDedukti.Layer.Term →
    Rsx.FromDedukti.Layer.Term × List Rsx.FromDedukti.Layer.Term
  | .app f a, acc => unrollAppSpine f (a :: acc)
  | h, acc => (h, acc)

private def neutralBase : Nat := 1000000000

mutual
  partial def whnfCell (es : Array (Bool × Entry)) (rHead : Std.HashMap String (Array Nat))
      (maxIdx : Nat) (cid : Nat) : M (Array Nat × Rsx.FromDedukti.Layer.Term × Array Nat) := do
    let st0 ← get
    let c0 := st0.cells[cid]!
    match c0 with
    | .whnf ctx head stack => return (ctx, head, stack)
    | .evaluating ctx term stack => return (ctx, term, stack)
    | .thunk ctx term stack =>
      if st0.recDepth ≥ 1024 then
        return (ctx, term, stack)
      tickStep
      modify fun st => { st with recDepth := st.recDepth + 1, cells := st.cells.set! cid (.evaluating ctx term stack) }
      let res ← reduceState es rHead maxIdx ctx term stack
      modify fun st => { st with recDepth := st.recDepth - 1, cells := st.cells.set! cid (.whnf res.1 res.2.1 res.2.2) }
      return res

  partial def reduceState (es : Array (Bool × Entry)) (rHead : Std.HashMap String (Array Nat))
      (maxIdx : Nat) (ctx : Array Nat) (term : Rsx.FromDedukti.Layer.Term) (stack : Array Nat) :
      M (Array Nat × Rsx.FromDedukti.Layer.Term × Array Nat) := do
    match term with
    | .sort _ | .pi _ _ => return (ctx, term, stack)
    | .lam _ body =>
      if stack.isEmpty then
        return (ctx, term, stack)
      else
        let argCid := stack[0]!
        let rest := stack.extract 1 stack.size
        tickStep
        reduceState es rHead maxIdx (#[argCid] ++ ctx) body rest
    | .bvar i =>
      if i >= neutralBase then
        return (#[], term, stack)
      else if i < ctx.size then
        let targetCid := ctx[i]!
        let (hCtx, hTerm, hStack) ← whnfCell es rHead maxIdx targetCid
        if stack.isEmpty then
          return (hCtx, hTerm, hStack)
        else
          reduceState es rHead maxIdx hCtx hTerm (hStack ++ stack)
      else
        return (#[], .bvar (i - ctx.size), stack)
    | .app .. =>
      let (hd, args) := unrollAppSpine term []
      let mut argCids : Array Nat := Array.mkEmpty (args.length + stack.size)
      for a in args do
        argCids := argCids.push (← allocCell (.thunk ctx a #[]))
      argCids := argCids ++ stack
      reduceState es rHead maxIdx ctx hd argCids
    | .const cname =>
      let some rIdxs := rHead[cname]? | return (#[], term, stack)
      -- Fast shared memoization for closed 0-ary `def` unfolding (`[] c --> body`)
      if rIdxs.size == 1 && rIdxs[0]! < maxIdx then
        if let (_, .rewrite r0) := es[rIdxs[0]!]! then
          if r0.variables == 0 && r0.lhs == .const cname then
            let cachedOpt := (← get).constZeroCache[cname]?
            let zeroCid ← match cachedOpt with
              | some zc => pure zc
              | none =>
                let zc ← allocCell (.thunk #[] r0.rhs #[])
                modify fun st => { st with constZeroCache := st.constZeroCache.insert cname zc }
                pure zc
            let (zCtx, zHead, zStack) ← whnfCell es rHead maxIdx zeroCid
            if stack.isEmpty then return (zCtx, zHead, zStack)
            else return (← reduceState es rHead maxIdx zCtx zHead (zStack ++ stack))
      for rIdx in rIdxs do
        if rIdx < maxIdx then
          if let (_, .rewrite rule) := es[rIdx]! then
            let (_, patArgs) := unrollAppSpine rule.lhs []
            if patArgs.length ≤ stack.size then
              let s1 := stack.extract 0 patArgs.length
              let s2 := stack.extract patArgs.length stack.size
              if let some matchedCtx ← matchRuleArgs es rHead maxIdx rule.variables patArgs s1 then
                tickStep
                return (← reduceState es rHead maxIdx matchedCtx rule.rhs s2)
      return (#[], term, stack)

  partial def matchRuleArgs (es : Array (Bool × Entry)) (rHead : Std.HashMap String (Array Nat))
      (maxIdx : Nat) (numVars : Nat) (patArgs : List Rsx.FromDedukti.Layer.Term) (stackArgs : Array Nat) :
      M (Option (Array Nat)) := do
    let mut env : Array (Option Nat) := mkArray numVars none
    let mut ok := true
    let mut idx := 0
    for pat in patArgs do
      if ok then
        match ← matchPat es rHead maxIdx 0 pat stackArgs[idx]! env with
        | some env' => env := env'
        | none => ok := false
      idx := idx + 1
    if !ok then return none
    let mut out : Array Nat := Array.mkEmpty numVars
    for slot in env do
      match slot with
      | some cid => out := out.push cid
      | none => return none
    return some out

  partial def matchPat (es : Array (Bool × Entry)) (rHead : Std.HashMap String (Array Nat))
      (maxIdx : Nat) (depth : Nat) (pat : Rsx.FromDedukti.Layer.Term) (subjCid : Nat)
      (env : Array (Option Nat)) : M (Option (Array (Option Nat))) := do
    match pat with
    | .bvar i =>
      if i < depth then
        let (_, hd, st) ← whnfCell es rHead maxIdx subjCid
        if hd == .bvar (neutralBase + (depth - 1 - i)) && st.isEmpty then return some env
        else return none
      else
        let vIdx := i - depth
        if vIdx ≥ env.size then return none
        if depth == 0 then
          match env[vIdx]! with
          | none => return some (env.set! vIdx (some subjCid))
          | some prevCid =>
            if ← convCells es rHead maxIdx depth prevCid subjCid then return some env
            else return none
        else
          -- Under pattern binder (`x => true`), only match if `subjCid` does not depend on local neutrals
          let reified ← reifyCell es rHead maxIdx subjCid
          if reified.isScoped 0 then
            let freshCid ← allocCell (.thunk #[] reified #[])
            match env[vIdx]! with
            | none => return some (env.set! vIdx (some freshCid))
            | some prevCid =>
              if ← convCells es rHead maxIdx depth prevCid freshCid then return some env
              else return none
          else return none
    | .sort s =>
      let (_, hd, st) ← whnfCell es rHead maxIdx subjCid
      if hd == .sort s && st.isEmpty then return some env else return none
    | .lam _ pbody =>
      let (sCtx, hd, st) ← whnfCell es rHead maxIdx subjCid
      if let .lam _ sbody := hd then
        if st.isEmpty then
          let fv ← allocCell (.whnf #[] (.bvar (neutralBase + depth)) #[])
          let bodyCid ← allocCell (.thunk (#[fv] ++ sCtx) sbody #[])
          return (← matchPat es rHead maxIdx (depth + 1) pbody bodyCid env)
      return none
    | .const cname =>
      let (_, hd, st) ← whnfCell es rHead maxIdx subjCid
      if hd == .const cname && st.isEmpty then return some env else return none
    | .app .. =>
      let (phd, pargs) := unrollAppSpine pat []
      let .const cname := phd | return none
      let (_, hd, st) ← whnfCell es rHead maxIdx subjCid
      if hd != .const cname || st.size != pargs.length then return none
      let mut curEnv := env
      let mut k := 0
      for pa in pargs do
        match ← matchPat es rHead maxIdx depth pa st[k]! curEnv with
        | some e' => curEnv := e'
        | none => return none
        k := k + 1
      return some curEnv
    | .pi _ _ => return none

  partial def convCells (es : Array (Bool × Entry)) (rHead : Std.HashMap String (Array Nat))
      (maxIdx : Nat) (lvl : Nat) (c1 c2 : Nat) : M Bool := do
    if c1 == c2 then return true
    tickStep
    let (ctx1, h1, s1) ← whnfCell es rHead maxIdx c1
    let (ctx2, h2, s2) ← whnfCell es rHead maxIdx c2
    let etaOn := (← get).eta
    match h1, h2 with
    | .sort a, .sort b => return a == b && s1.isEmpty && s2.isEmpty
    | .const a, .const b =>
      if a != b || s1.size != s2.size then return false
      for i in [0 : s1.size] do
        if !(← convCells es rHead maxIdx lvl s1[i]! s2[i]!) then return false
      return true
    | .bvar i, .bvar j =>
      if i != j || s1.size != s2.size then return false
      for i in [0 : s1.size] do
        if !(← convCells es rHead maxIdx lvl s1[i]! s2[i]!) then return false
      return true
    | .pi d1 b1, .pi d2 b2 =>
      if !s1.isEmpty || !s2.isEmpty then return false
      let dc1 ← allocCell (.thunk ctx1 d1 #[])
      let dc2 ← allocCell (.thunk ctx2 d2 #[])
      if !(← convCells es rHead maxIdx lvl dc1 dc2) then return false
      let fv ← allocCell (.whnf #[] (.bvar (neutralBase + lvl)) #[])
      let bc1 ← allocCell (.thunk (#[fv] ++ ctx1) b1 #[])
      let bc2 ← allocCell (.thunk (#[fv] ++ ctx2) b2 #[])
      convCells es rHead maxIdx (lvl + 1) bc1 bc2
    | .lam _ b1, .lam _ b2 =>
      if !s1.isEmpty || !s2.isEmpty then return false
      let fv ← allocCell (.whnf #[] (.bvar (neutralBase + lvl)) #[])
      let bc1 ← allocCell (.thunk (#[fv] ++ ctx1) b1 #[])
      let bc2 ← allocCell (.thunk (#[fv] ++ ctx2) b2 #[])
      convCells es rHead maxIdx (lvl + 1) bc1 bc2
    | .lam _ b1, _ =>
      if !etaOn || !s1.isEmpty then return false
      let fv ← allocCell (.whnf #[] (.bvar (neutralBase + lvl)) #[])
      let bc1 ← allocCell (.thunk (#[fv] ++ ctx1) b1 #[])
      let rhsCid ← allocCell (.whnf ctx2 h2 (s2.push fv))
      convCells es rHead maxIdx (lvl + 1) bc1 rhsCid
    | _, .lam _ b2 =>
      if !etaOn || !s2.isEmpty then return false
      let fv ← allocCell (.whnf #[] (.bvar (neutralBase + lvl)) #[])
      let lhsCid ← allocCell (.whnf ctx1 h1 (s1.push fv))
      let bc2 ← allocCell (.thunk (#[fv] ++ ctx2) b2 #[])
      convCells es rHead maxIdx (lvl + 1) lhsCid bc2
    | _, _ => return false

  partial def reifyCell (es : Array (Bool × Entry)) (rHead : Std.HashMap String (Array Nat))
      (maxIdx : Nat) (cid : Nat) : M Rsx.FromDedukti.Layer.Term := do
    if let some cached := (← get).reifyCache[cid]? then
      return cached
    let (ctx, hd, stack) ← whnfCell es rHead maxIdx cid
    let base ← reifyTerm es rHead maxIdx 0 ctx hd
    let mut res := base
    for sc in stack do
      let argT ← reifyCell es rHead maxIdx sc
      res := .app res argT
    modify fun st => { st with reifyCache := st.reifyCache.insert cid res }
    return res

  partial def reifyTerm (es : Array (Bool × Entry)) (rHead : Std.HashMap String (Array Nat))
      (maxIdx : Nat) (binderDepth : Nat) (ctx : Array Nat) (t : Rsx.FromDedukti.Layer.Term) :
      M Rsx.FromDedukti.Layer.Term := do
    match t with
    | .sort s => return .sort s
    | .const c => return .const c
    | .bvar i =>
      if i >= neutralBase then return t
      else if i < binderDepth then return .bvar i
      else
        let j := i - binderDepth
        if j < ctx.size then
          let rv ← reifyCell es rHead maxIdx ctx[j]!
          return rv.lift 0 binderDepth
        else
          return .bvar (i - ctx.size)
    | .app f a =>
      return .app (← reifyTerm es rHead maxIdx binderDepth ctx f) (← reifyTerm es rHead maxIdx binderDepth ctx a)
    | .lam d b =>
      return .lam (← reifyTerm es rHead maxIdx binderDepth ctx d) (← reifyTerm es rHead maxIdx (binderDepth + 1) ctx b)
    | .pi d b =>
      return .pi (← reifyTerm es rHead maxIdx binderDepth ctx d) (← reifyTerm es rHead maxIdx (binderDepth + 1) ctx b)
  /-- Pure syntactic readback of a closure cell WITHOUT forcing WHNF on unevaluated argument thunks. -/
  partial def quoteCell (cid : Nat) : M Rsx.FromDedukti.Layer.Term := do
    if let some cached := (← get).reifyCache[cid]? then
      return cached
    let (ctx, hd, stack) := match (← get).cells[cid]! with
      | .thunk c t s | .evaluating c t s | .whnf c t s => (c, t, s)
    let base ← quoteTerm 0 ctx hd
    let mut res := base
    for sc in stack do
      let argT ← quoteCell sc
      res := .app res argT
    modify fun st => { st with reifyCache := st.reifyCache.insert cid res }
    return res

  partial def quoteTerm (binderDepth : Nat) (ctx : Array Nat) (t : Rsx.FromDedukti.Layer.Term) :
      M Rsx.FromDedukti.Layer.Term := do
    match t with
    | .sort s => return .sort s
    | .const c => return .const c
    | .bvar i =>
      if i >= neutralBase then return t
      else if i < binderDepth then return .bvar i
      else
        let j := i - binderDepth
        if j < ctx.size then
          let rv ← quoteCell ctx[j]!
          return rv.lift 0 binderDepth
        else
          return .bvar (i - ctx.size)
    | .app f a =>
      return .app (← quoteTerm binderDepth ctx f) (← quoteTerm binderDepth ctx a)
    | .lam d b =>
      return .lam (← quoteTerm binderDepth ctx d) (← quoteTerm (binderDepth + 1) ctx b)
    | .pi d b =>
      return .pi (← quoteTerm binderDepth ctx d) (← quoteTerm (binderDepth + 1) ctx b)
end

/-- Peel head `.pi dom cod` using lazy shared-closure WHNF with a hard wall bound. -/
def peelPiShared (es : Array (Bool × Entry)) (rHead : Std.HashMap String (Array Nat))
    (maxIdx startMs wallMs : Nat) (ty : Rsx.FromDedukti.Layer.Term) :
    IO (Except String (Option (Rsx.FromDedukti.Layer.Term × Rsx.FromDedukti.Layer.Term))) := do
  match ty with
  | .pi dom cod => return .ok (some (dom, cod))
  | _ =>
    let act : M (Option (Rsx.FromDedukti.Layer.Term × Rsx.FromDedukti.Layer.Term)) := do
      let root ← allocCell (.thunk #[] ty #[])
      let (ctx, hd, st) ← whnfCell es rHead maxIdx root
      if let .pi d b := hd then
        if st.isEmpty then
          let d' ← quoteTerm 0 ctx d
          let b' ← quoteTerm 1 ctx b
          return some (d', b')
      return none
    let init : Mach := { startMs, wallMs }
    match ← (act.run' init).run with
    | .ok v => return .ok v
    | .error e => return .error e

/-- Fast type inference for omitted-type `def name := body.` using shared WHNF on products. -/
partial def inferTypeShared (sigTypes : Std.HashMap String Rsx.FromDedukti.Layer.Term)
    (es : Array (Bool × Entry)) (rHead : Std.HashMap String (Array Nat))
    (maxIdx startMs wallMs : Nat) (ctx : List Rsx.FromDedukti.Layer.Term)
    (t : Rsx.FromDedukti.Layer.Term) : IO (Except String Rsx.FromDedukti.Layer.Term) := do
  let now ← IO.monoMsNow
  if now - startMs > wallMs then return .error "wall_exceeded"
  match t with
  | .sort .type => return .ok (.sort .kind)
  | .sort .kind => return .error "untypedKind"
  | .bvar i =>
    match ctx[i]? with
    | some ty => return .ok (ty.lift 0 (i + 1))
    | none => return .error s!"unboundVariable:{i}"
  | .const c =>
    match sigTypes[c]? with
    | some ty => return .ok ty
    | none => return .error s!"unknownConstant:{c}"
  | .lam dom body =>
    match ← inferTypeShared sigTypes es rHead maxIdx startMs wallMs (dom :: ctx) body with
    | .ok cod => return .ok (.pi dom cod)
    | .error e => return .error e
  | .pi _ _ => return .ok (.sort .type)
  | .app fn arg =>
    match ← inferTypeShared sigTypes es rHead maxIdx startMs wallMs ctx fn with
    | .error e => return .error e
    | .ok fnTy =>
      match ← peelPiShared es rHead maxIdx startMs wallMs fnTy with
      | .error e => return .error e
      | .ok (some (_, cod)) => return .ok (cod.instantiate arg)
      | .ok none => return .error "expectedProduct"

end SharedWhnf

/-! ## Records, CLI, E1 verification, Composition, and Planted Faults -/

structure RecordRow where
  modName : String
  qname : String
  isThm : Bool
  stmtQ : String
  proofQ : String
  premises : List String
  nodes : Nat
  deriving Inhabited

structure SampleCand where
  row : RecordRow
  stmt : Rsx.FromDedukti.Layer.Term
  proof : Rsx.FromDedukti.Layer.Term
  prefOpaque : Theory
  prefFull : Theory
  deriving Inhabited

/-- A separate bounded pool for each record kind keeps early definitions from hiding theorems. -/
private structure SamplePool where
  candidates : Array SampleCand := #[]
  fallback : Option SampleCand := none
  thisModule : Nat := 0

private def SamplePool.available (pool : SamplePool) : Array SampleCand :=
  if pool.candidates.isEmpty then pool.fallback.toArray else pool.candidates

private def stratify (candidates : Array SampleCand) (count : Nat) :
    Array SampleCand × Array SampleCand := Id.run do
  if count == 0 then return (#[], candidates)
  let stride := max 1 (candidates.size / count)
  let mut chosen := #[]
  let mut backups := #[]
  for idx in [0 : candidates.size] do
    if idx % stride == 0 && chosen.size < count then
      chosen := chosen.push candidates[idx]!
    else
      backups := backups.push candidates[idx]!
  return (chosen, backups)

structure ModStub where
  path : System.FilePath
  modName : String
  rawDeps : List String := []
  deriving Inhabited

/-- Scan imports and qualified references before allocating any module ASTs. -/
private def scanModStub (defaultMod : String) (path : System.FilePath) (ba : ByteArray) : ModStub := Id.run do
  let limit := ba.size
  let mut deps : Std.HashSet String := {}
  let mut i := 0
  let mut cdepth := 0
  while i < limit do
    let b := ba[i]!
    if cdepth > 0 then
      if i + 1 < limit && b == '('.toNat.toUInt8 && ba[i + 1]! == ';'.toNat.toUInt8 then cdepth := cdepth + 1; i := i + 2
      else if i + 1 < limit && b == ';'.toNat.toUInt8 && ba[i + 1]! == ')'.toNat.toUInt8 then cdepth := cdepth - 1; i := i + 2
      else i := i + 1
    else if i + 1 < limit && b == '('.toNat.toUInt8 && ba[i + 1]! == ';'.toNat.toUInt8 then
      cdepth := 1; i := i + 2
    else if b == '#'.toNat.toUInt8 then
      let mut j := i + 1
      while j < limit && isIdentByte ba[j]! do j := j + 1
      let kw := String.fromUTF8! (ba.extract i j)
      if kw == "#NAME" || kw == "#REQUIRE" then
        match scanModuleDirective ba kw j with
        | .ok (name, stop) =>
          if kw == "#REQUIRE" then deps := deps.insert name
          i := stop
        | .error _ => i := limit
      else if isQueryDirective kw then
        match scanQueryDirective ba kw j with
        | .ok stop => i := stop
        | .error _ => i := limit
      else
        i := j
    else if b == '{'.toNat.toUInt8 || isDeclIdentByte b then
      if b == '{'.toNat.toUInt8 then
        if let some context := scanRuleLabel ba (i + 1) then
          i := context
          continue
      match scanDkReference ba i with
      | none => i := limit
      | some (stop, dot) =>
        if let some dot := dot then
          let (start, stop) := if b == '{'.toNat.toUInt8 then (i + 2, dot - 2) else (i, dot)
          deps := deps.insert (String.fromUTF8! (ba.extract start stop))
        i := max (i + 1) stop
    else
      i := i + 1
  return { path, modName := defaultMod, rawDeps := deps.toList }

partial def topoSortStubs (mods : Array ModStub) : Except String (Array ModStub) := do
  let sortedInput := mods.qsort (fun a b => a.modName < b.modName)
  let mut known : Std.HashSet String := {}
  for i in [0 : sortedInput.size] do
    let m := sortedInput[i]!
    if known.contains m.modName then
      throw s!"duplicate_module_name:{m.modName}"
    known := known.insert m.modName
  let depsArr : Array (List String) := sortedInput.map fun m =>
    m.rawDeps.filter (fun d => d != m.modName && known.contains d)
  let mut emitted : Std.HashSet String := {}
  let mut result : Array ModStub := Array.mkEmpty sortedInput.size
  while emitted.size < sortedInput.size do
    let mut pick : Option Nat := none
    for i in [0 : sortedInput.size] do
      let m := sortedInput[i]!
      if !emitted.contains m.modName && depsArr[i]!.all (emitted.contains ·) then
        pick := some i
        break
    match pick with
    | some idx =>
      emitted := emitted.insert sortedInput[idx]!.modName
      result := result.push sortedInput[idx]!
    | none =>
      throw "module_dependency_cycle"
  return result

structure Config where
  libId : String := ""
  inputDir : System.FilePath := "."
  theoryFiles : List String := []
  outRecords : System.FilePath := "records.tsv"
  outSummary : System.FilePath := "summary.tsv"
  outWitnesses : Option System.FilePath := none
  mutantsDir : Option System.FilePath := none
  sampleCount : Nat := 24
  fuel : Nat := 512
  declWallMs : Nat := 60000
  eta : Bool := false
  suiteMode : Bool := false
  pairSuiteMode : Bool := false
  profile : Bool := false
  e0Refused : List (String × String) := []

partial def parseArgs : List String → Config → Except String Config
  | [], cfg =>
    if cfg.libId.isEmpty then throw "missing --lib-id" else .ok cfg
  | "--lib-id" :: v :: rest, cfg => parseArgs rest { cfg with libId := v }
  | "--input-dir" :: v :: rest, cfg => parseArgs rest { cfg with inputDir := v }
  | "--theory" :: v :: rest, cfg =>
    let parts := (v.splitOn ",").filter (fun s => !s.trim.isEmpty)
    parseArgs rest { cfg with theoryFiles := cfg.theoryFiles ++ parts }
  | "--out-records" :: v :: rest, cfg => parseArgs rest { cfg with outRecords := v }
  | "--out-summary" :: v :: rest, cfg => parseArgs rest { cfg with outSummary := v }
  | "--out-witnesses" :: v :: rest, cfg => parseArgs rest { cfg with outWitnesses := some v }
  | "--mutants-dir" :: v :: rest, cfg => parseArgs rest { cfg with mutantsDir := some v }
  | "--sample" :: v :: rest, cfg =>
    match v.toNat? with
    | some n => parseArgs rest { cfg with sampleCount := n }
    | none => throw s!"bad --sample {v}"
  | "--fuel" :: v :: rest, cfg =>
    match v.toNat? with
    | some n => parseArgs rest { cfg with fuel := n }
    | none => throw s!"bad --fuel {v}"
  | "--decl-wall-s" :: v :: rest, cfg =>
    match v.toNat? with
    | some n => parseArgs rest { cfg with declWallMs := n * 1000 }
    | none => throw s!"bad --decl-wall-s {v}"
  | "--eta" :: rest, cfg => parseArgs rest { cfg with eta := true }
  | "--suite" :: rest, cfg => parseArgs rest { cfg with suiteMode := true }
  | "--pair-suite" :: rest, cfg => parseArgs rest { cfg with suiteMode := true, pairSuiteMode := true }
  | "--profile" :: rest, cfg => parseArgs rest { cfg with profile := true }
  | "--e0-refused" :: v :: rest, cfg =>
    match v.splitOn ":" with
    | qn :: rparts =>
      let reason := if rparts.isEmpty then "e0_refused" else String.intercalate ":" rparts
      parseArgs rest { cfg with e0Refused := cfg.e0Refused ++ [(qn, reason)] }
    | [] => throw s!"bad --e0-refused {v}"
  | flag :: _, _ => throw s!"unknown_arg:{flag}"

private def formatError : Error → String
  | .typingFuel => "typingFuel"
  | .reductionFuel => "reductionFuel"
  | .unboundVariable i => s!"unboundVariable:{i}"
  | .unknownConstant c => s!"unknownConstant:{c}"
  | .untypedKind => "untypedKind"
  | .expectedSort _ => "expectedSort"
  | .expectedProduct _ => "expectedProduct"
  | .kindBody => "kindBody"
  | .distinctNormalForms _ _ => "distinctNormalForms"
  | .duplicateConstant c => s!"duplicateConstant:{c}"

private partial def listDkFiles (dir : System.FilePath) : IO (Array System.FilePath) := do
  let entries ← dir.readDir
  let mut acc : Array System.FilePath := #[]
  for e in entries do
    let m ← e.path.metadata
    if m.type == .dir then
      acc := acc ++ (← listDkFiles e.path)
    else if e.fileName.endsWith ".dk" then
      acc := acc.push e.path
  return acc.qsort (fun a b => a.toString < b.toString)

def runPipeline (cfg : Config) : IO UInt32 := do
  let t0Ms ← IO.monoMsNow
  let files ← listDkFiles cfg.inputDir
  if files.isEmpty then
    IO.eprintln s!"no_dk_files:{cfg.inputDir}"
    return 1

  -- Pass 0: lightweight header/dependency scan (zero AST held across files!)
  let mut stubs : Array ModStub := Array.mkEmpty files.size
  for f in files do
    let stem := (f.fileStem.getD "mod")
    let stub : ModStub ← if cfg.suiteMode then pure { path := f, modName := stem }
      else pure (scanModStub stem f (← IO.FS.readBinFile f))
    stubs := stubs.push stub

  let tScanMs ← IO.monoMsNow
  if cfg.profile then IO.eprintln s!"[profile:{cfg.libId}] scan_ms={tScanMs - t0Ms} files={files.size}"

  let ordered ← match (if cfg.suiteMode then .ok stubs else topoSortStubs stubs) with
    | .ok arr => pure arr
    | .error e =>
      IO.eprintln s!"topo_error:{e}"
      return 2
  let tTopoMs ← IO.monoMsNow
  if cfg.profile then IO.eprintln s!"[profile:{cfg.libId}] topo_ms={tTopoMs - tScanMs}"

  let theorySet : Std.HashSet String :=
    cfg.theoryFiles.foldl (fun acc t =>
      let stem := if t.endsWith ".dk" then t.dropRight 3 else t
      acc.insert t |>.insert stem) {}

  -- Indexed theory state for O(cone) slice construction during infer/normalize/E1 check
  let mut sigTypes : Std.HashMap String Rsx.FromDedukti.Layer.Term := {}
  let mut allEntries : Array (Bool × Entry) := #[] -- `(isRecordDelta, entry)` in forward order
  let mut declIdx : Std.HashMap String Nat := {}
  let mut rulesByHead : Std.HashMap String (Array Nat) := {}
  let mut opaqueTheory : Theory := []
  let mut baseTheory : Theory := []
  let mut baseConsts : Std.HashSet String := {}
  let mut declaredAll : Std.HashSet String := {}

  let coneSlice := fun (es : Array (Bool × Entry)) (dIdx : Std.HashMap String Nat)
      (rHead : Std.HashMap String (Array Nat)) (maxIdx : Nat) (incDelta : Bool)
      (roots : List Rsx.FromDedukti.Layer.Term) => Id.run do
    let mut visited : Std.HashSet String := {}
    let mut queue : Array String := #[]
    for rt in roots do
      for c in collectConsts {} rt do
        if !visited.contains c then
          visited := visited.insert c
          queue := queue.push c
    let mut keep : Std.HashSet Nat := {}
    let mut qPos := 0
    while qPos < queue.size do
      let c := queue[qPos]!
      qPos := qPos + 1
      if let some idx := dIdx[c]? then
        if idx < maxIdx then
          keep := keep.insert idx
          if let (_, .constant _ ty) := es[idx]! then
            for dep in collectConsts {} ty do
              if !visited.contains dep then
                visited := visited.insert dep
                queue := queue.push dep
      if let some rIdxs := rHead[c]? then
        for rIdx in rIdxs do
          if rIdx < maxIdx then
            let (isDelta, entry) := es[rIdx]!
            if incDelta || !isDelta then
              keep := keep.insert rIdx
              if let .rewrite r := entry then
                for dep in collectConsts (collectConsts {} r.lhs) r.rhs do
                  if !visited.contains dep then
                    visited := visited.insert dep
                    queue := queue.push dep
    let sortedIdxs := keep.toArray.qsort (· < ·)
    let mut slice : Theory := []
    for i in sortedIdxs do
      slice := es[i]!.2 :: slice
    return slice

  let mut records : Array RecordRow := #[]
  let mut refusals : Array String := #[]
  let mut readerRefusals : Array String := #[]
  let mut totalConsts := 0
  let mut totalRules := 0
  let mut hoRuleCount := 0

  let mut defPool : SamplePool := {}
  let mut thmPool : SamplePool := {}
  let e0RefusedMap : Std.HashMap String String :=
    cfg.e0Refused.foldl (fun acc (qn, rsn) => acc.insert qn rsn) {}

  -- In suite mode, first process designated theory files into base state, then stream each problem file independently
  let isTheoryMod (m : ModStub) : Bool :=
    theorySet.contains m.modName || theorySet.contains (m.path.fileName.getD "")

  let pairStemAndRank (m : ModStub) : String × Nat :=
    if m.modName.endsWith "_sig" then (m.modName.dropRight 4, 0)
    else if m.modName.endsWith "_prf" then (m.modName.dropRight 4, 1)
    else (m.modName, 0)

  let orderedFinal :=
    if cfg.suiteMode then
      let tmods := ordered.filter isTheoryMod
      let pmods0 := ordered.filter (fun m => !isTheoryMod m)
      let pmods :=
        if cfg.pairSuiteMode then
          pmods0.qsort fun a b =>
            let (sa, ra) := pairStemAndRank a
            let (sb, rb) := pairStemAndRank b
            if sa == sb then ra < rb else sa < sb
        else pmods0
      tmods ++ pmods
    else ordered

  let mut savedSuiteState : Option (Std.HashMap String Rsx.FromDedukti.Layer.Term × Theory × Std.HashSet String ×
      Nat × Std.HashMap String Nat × Std.HashMap String (Array Nat)) := none
  let mut curPairStem : String := ""

  for stub in orderedFinal do
    let inTheory := isTheoryMod stub
    if cfg.suiteMode && !inTheory then
      let (pStem, _) := pairStemAndRank stub
      let shouldReset := !cfg.pairSuiteMode || pStem != curPairStem
      curPairStem := pStem
      match savedSuiteState with
      | some (sSig, sOpaq, sDecl, sEntSz, sDIdx, sRHead) =>
        if shouldReset then
          sigTypes := sSig; opaqueTheory := sOpaq; declaredAll := sDecl
          allEntries := allEntries.extract 0 sEntSz
          declIdx := sDIdx; rulesByHead := sRHead
      | none =>
        savedSuiteState := some (sigTypes, opaqueTheory, declaredAll, allEntries.size, declIdx, rulesByHead)

    -- Stream-parse only the current file `stub.path` (freed immediately after module elaboration!)
    let rawBa ← IO.FS.readBinFile stub.path
    let parsedModName := stub.modName
    let cleanedBa ← match preprocessDirectives parsedModName rawBa with
      | .ok result => pure result
      | .error err =>
        readerRefusals := readerRefusals.push s!"reader:{stub.path.fileName.getD ""}:{err}"
        continue
    let cmds ← match readBytes cleanedBa with
      | .ok cs => pure cs
      | .error err =>
        readerRefusals := readerRefusals.push s!"reader:{stub.path.fileName.getD ""}:{err}"
        continue

    let mut localDecls : Std.HashSet String := {}
    defPool := { defPool with thisModule := 0 }
    thmPool := { thmPool with thisModule := 0 }
    for cmd in cmds do
      let declStartMs ← IO.monoMsNow
      let curEntries := allEntries
      let curRulesByHead := rulesByHead
      let peelNorm : PeelFn := fun ty =>
        SharedWhnf.peelPiShared curEntries curRulesByHead curEntries.size declStartMs cfg.declWallMs ty

      match cmd with
      | .require _ => pure ()
      | .decl rawName0 isThm tyOpt valOpt =>
        let rawName := unwrapEscModPrefix rawName0
        let qname := if isQualifiedSym rawName then rawName else s!"{parsedModName}.{rawName}"
        localDecls := localDecls.insert rawName
        match valOpt with
        | none =>
          match tyOpt with
          | none => refusals := refusals.push s!"missing_type:{qname}"
          | some rawTy =>
            match ← (elabTerm parsedModName localDecls sigTypes peelNorm Scope.empty (some (.sort .type)) rawTy).run with
            | .error "wall_exceeded" => refusals := refusals.push s!"e1_wall:{qname}"
            | .error e => refusals := refusals.push s!"elab_decl:{qname}:{e}"
            | .ok tyL =>
              let used := collectConsts {} tyL
              let missing := used.toList.filter (fun c => !declaredAll.contains c)
              if !missing.isEmpty then
                refusals := refusals.push s!"missing_premise:{qname}:{missing.head!}"
              sigTypes := sigTypes.insert qname tyL
              declaredAll := declaredAll.insert qname
              let entry := Entry.constant qname tyL
              let eIdx := allEntries.size
              allEntries := allEntries.push (false, entry)
              declIdx := declIdx.insert qname eIdx
              opaqueTheory := entry :: opaqueTheory
              if inTheory then
                baseTheory := entry :: baseTheory
                baseConsts := baseConsts.insert qname
              totalConsts := totalConsts + 1
        | some rawBody =>
          let elabAct : ElabM (Rsx.FromDedukti.Layer.Term × Rsx.FromDedukti.Layer.Term) := do
            match tyOpt with
            | some rawTy =>
              let stmtL ← elabTerm parsedModName localDecls sigTypes peelNorm Scope.empty (some (.sort .type)) rawTy
              let proofL ← elabTerm parsedModName localDecls sigTypes peelNorm Scope.empty (some stmtL) rawBody
              return (stmtL, proofL)
            | none =>
              let proofL ← elabTerm parsedModName localDecls sigTypes peelNorm Scope.empty none rawBody
              let ioRes : IO (Except String Rsx.FromDedukti.Layer.Term) :=
                SharedWhnf.inferTypeShared sigTypes curEntries curRulesByHead curEntries.size declStartMs cfg.declWallMs [] proofL
              match ← MonadLift.monadLift ioRes with
              | .ok inferredTy => return (inferredTy, proofL)
              | .error "wall_exceeded" => throw "wall_exceeded"
              | .error err => throw s!"infer_omitted_type:{err}"
          match ← elabAct.run with
          | .error "wall_exceeded" => refusals := refusals.push s!"e1_wall:{qname}"
          | .error e => refusals := refusals.push s!"elab_record:{qname}:{e}"
          | .ok (stmtL, proofL) =>
            let used := collectConsts (collectConsts {} stmtL) proofL
            let missing := used.toList.filter (fun c => !declaredAll.contains c)
            if !missing.isEmpty then
              refusals := refusals.push s!"missing_premise:{qname}:{missing.head!}"
            let prems := (used.toList.filter (fun c => !baseConsts.contains c)).mergeSort (· < ·)
            let sQ := termQ stmtL
            let pQ := termQ proofL
            let sz := termNodes stmtL + termNodes proofL
            let recRow : RecordRow := {
              modName := parsedModName, qname, isThm,
              stmtQ := sQ, proofQ := pQ, premises := prems, nodes := sz
            }
            if !inTheory then
              records := records.push recRow
              if cfg.sampleCount > 0 && !e0RefusedMap.contains qname then
                let mut pool := if isThm then thmPool else defPool
                let maxPerMod := if cfg.suiteMode then 2 else 8
                let defPremCount := (prems.filter fun p => rulesByHead.contains p).length
                let premBoundOk := if cfg.suiteMode then defPremCount ≤ 8 else prems.length ≤ 8
                let mkCand (_ : Unit) : SampleCand :=
                  let pOpaq := coneSlice allEntries declIdx rulesByHead allEntries.size false [stmtL, proofL]
                  let pFull := coneSlice allEntries declIdx rulesByHead allEntries.size true [stmtL, proofL]
                  { row := recRow, stmt := stmtL, proof := proofL, prefOpaque := pOpaq, prefFull := pFull }
                if sz ≤ 450 && premBoundOk && pool.thisModule < maxPerMod && pool.candidates.size < cfg.sampleCount * 8 then
                  pool := { pool with candidates := pool.candidates.push (mkCand ()), thisModule := pool.thisModule + 1 }
                else if pool.candidates.isEmpty && (pool.fallback.all fun prev => sz < prev.row.nodes) then
                  pool := { pool with fallback := some (mkCand ()) }
                if isThm then thmPool := pool else defPool := pool
            sigTypes := sigTypes.insert qname stmtL
            declaredAll := declaredAll.insert qname
            let cEntry := Entry.constant qname stmtL
            let dEntry := Entry.rewrite ⟨0, .const qname, proofL⟩
            let cIdx := allEntries.size
            allEntries := allEntries.push (false, cEntry)
            declIdx := declIdx.insert qname cIdx
            opaqueTheory := cEntry :: opaqueTheory
            if !isThm then
              let dIdx := allEntries.size
              allEntries := allEntries.push (!inTheory, dEntry)
              let prev := rulesByHead[qname]?.getD #[]
              rulesByHead := rulesByHead.insert qname (prev.push dIdx)
            if inTheory then
              baseTheory := (if isThm then [cEntry] else [dEntry, cEntry]) ++ baseTheory
              baseConsts := baseConsts.insert qname
      | .rule ctx lhs rhs =>
        match ← (elabRule parsedModName localDecls sigTypes peelNorm ctx lhs rhs).run with
        | .error "wall_exceeded" => refusals := refusals.push s!"e1_wall:{parsedModName}.rule"
        | .error e => refusals := refusals.push s!"elab_rule:{parsedModName}:{e}"
        | .ok rL =>
          if hasHigherOrderPattern 0 rL.lhs then
            hoRuleCount := hoRuleCount + 1
          let rEntry := Entry.rewrite rL
          let rIdx := allEntries.size
          allEntries := allEntries.push (false, rEntry)
          if let .const hname := rL.lhs.head then
            let prev := rulesByHead[hname]?.getD #[]
            rulesByHead := rulesByHead.insert hname (prev.push rIdx)
          opaqueTheory := rEntry :: opaqueTheory
          if inTheory then
            baseTheory := rEntry :: baseTheory
          totalRules := totalRules + 1

  if !readerRefusals.isEmpty then
    for r in readerRefusals do IO.eprintln r
    return 2

  let effectiveBaseTheory :=
    if baseTheory.isEmpty then opaqueTheory else baseTheory
  let tElabMs ← IO.monoMsNow
  if cfg.profile then IO.eprintln s!"[profile:{cfg.libId}] stream_elab_ms={tElabMs - tTopoMs} records={records.size}"
  let tQ := theoryQ effectiveBaseTheory
  let tHashMs ← IO.monoMsNow
  if cfg.profile then IO.eprintln s!"[profile:{cfg.libId}] theory_q_ms={tHashMs - tElabMs}"

  -- Stratify across modules within each kind. A mixed library needs at least two slots.
  let defs := defPool.available
  let thms := thmPool.available
  let budget := if defs.isEmpty || thms.isEmpty then cfg.sampleCount else max 2 cfg.sampleCount
  let thmCount := min thms.size (max (budget / 2) (budget - defs.size))
  let defSamples := stratify defs (budget - thmCount)
  let thmSamples := stratify thms thmCount
  let sampleSize := defSamples.1.size + thmSamples.1.size

  let isRefLayerGap (err : Error) : Bool :=
    match err with
    | .typingFuel | .reductionFuel => true
    | .distinctNormalForms _ _ => cfg.eta || hoRuleCount > 0
    | _ => false

  let mut e1Admitted := 0
  let mut e1Refusals : Array String := #[]
  let mut witnessRows : Array String := #[]
  let mut firstWitness : Option (SampleCand × Theory) := none
  let mut composedOk := 0
  let refFuel := Min.min cfg.fuel 512

  let evalCand := fun (cand : SampleCand) => do
    let e1StartMs ← IO.monoMsNow
    let opaqueRes := check cand.prefOpaque refFuel [] cand.proof cand.stmt
    let (chkRes, usedTheory, wasOpaqueOk) : Except Error Unit × Theory × Bool :=
      match opaqueRes with
      | .ok _witness => (.ok (), cand.prefOpaque, true)
      | .error _ =>
        match check cand.prefFull refFuel [] cand.proof cand.stmt with
        | .ok _witness => (.ok (), cand.prefFull, false)
        | .error err => (.error err, cand.prefFull, false)
    let e1EndMs ← IO.monoMsNow
    return (e1EndMs - e1StartMs, chkRes, usedTheory, wasOpaqueOk)

  for (chosen, backups) in [defSamples, thmSamples] do
    let mut bkPos := 0
    for cand0 in chosen do
      let mut cur := cand0
      let mut doneSlot := false
      while !doneSlot do
        let (elapsedMs, chkRes, usedTheory, wasOpaqueOk) ← evalCand cur
        if elapsedMs > cfg.declWallMs then
          e1Refusals := e1Refusals.push s!"e1_wall:{cur.row.qname}"
          doneSlot := true
        else
          match chkRes with
          | .ok () =>
            e1Admitted := e1Admitted + 1
            if cfg.outWitnesses.isSome then
              let r := cur.row
              let kind := if r.isThm then "thm" else "def"
              witnessRows := witnessRows.push s!"{cfg.libId}\t{r.qname}\t{kind}\t{tQ}\t{r.stmtQ}\t{r.proofQ}\t{theoryQ usedTheory}\n"
            if firstWitness.isNone then
              firstWitness := some (cur, usedTheory)
            if composedOk == 0 && !cur.row.premises.isEmpty && wasOpaqueOk then
              composedOk := 1
            doneSlot := true
          | .error err =>
            if isRefLayerGap err && bkPos < backups.size then
              cur := backups[bkPos]!
              bkPos := bkPos + 1
            else
              e1Refusals := e1Refusals.push s!"e1:{cur.row.qname}:{formatError err}"
              doneSlot := true

  if let some path := cfg.outWitnesses then
    if let some parent := path.parent then IO.FS.createDirAll parent
    let header := "library_id\trecord\tkind\ttheory_q\tstatement_q\tproof_q\tchecked_theory_q\n"
    IO.FS.writeFile path (header ++ String.join witnessRows.toList)

  -- If no sampled record passed `prefOpaque` directly (because a transparent `def` premise needed unfolding),
  -- explicitly verify 2-record composition `r1 : S1` composed with `(fun h : S1 => h) r1 : S1`
  -- (or `(fun h : r1 => h) : r1 -> r1` when `r1 : Type` is a type-level record) inside `prefFull`!
  if composedOk == 0 then
    if let some (c1, pref1) := firstWitness then
      let extTheory : Theory := .constant c1.row.qname c1.stmt :: pref1
      let (compProof, compStmt) : Rsx.FromDedukti.Layer.Term × Rsx.FromDedukti.Layer.Term :=
        if c1.stmt == .sort .type then
          (.lam (.const c1.row.qname) (.bvar 0), .pi (.const c1.row.qname) (.const c1.row.qname))
        else
          (.app (.lam c1.stmt (.bvar 0)) (.const c1.row.qname), c1.stmt)
      if (check extTheory refFuel [] compProof compStmt).isOk then
        composedOk := 1

  -- 4 Planted Faults verified in E1 (`Reference.check`) and optionally rendered as `.dk` files for E0!
  let mut mutantsRefused := 0
  if let some (r0, pref0) := firstWitness then
    -- Pick a closed constant from `pref0` for `wrong_proof` / `ill_typed_app`
    let firstConstOpt : Option (String × Rsx.FromDedukti.Layer.Term) :=
      pref0.reverse.findSome? fun
        | .constant c ty => some (c, ty)
        | .rewrite _ => none
    if let some (c0, c0Ty) := firstConstOpt then
      -- Mutant 1: wrong_proof (avoid picking `.const c0` when `c0Ty == r0.stmt`)
      let badProof1 : Rsx.FromDedukti.Layer.Term :=
        if r0.proof == .const c0 || r0.stmt == c0Ty then
          if c0Ty == .sort .type then .lam (.const c0) (.bvar 0) else .sort .type
        else .const c0
      let m1Refused := (check pref0 refFuel [] badProof1 r0.stmt).isOk == false
      -- Mutant 2: wrong_statement (claim `r0.proof` has type `.sort .type` or `.pi ...`)
      let badStmt2 : Rsx.FromDedukti.Layer.Term :=
        if r0.stmt == .sort .type then
          if c0Ty == .sort .type then .pi (.const c0) (.const c0) else .pi (.sort .type) (.sort .type)
        else .sort .type
      let m2Refused := (check pref0 refFuel [] r0.proof badStmt2).isOk == false
      -- Mutant 3: missing_premise (reference undeclared constant `missing.undeclared_symbol`)
      let badProof3 : Rsx.FromDedukti.Layer.Term := .const "missing.undeclared_symbol"
      let m3Refused :=
        match check pref0 refFuel [] badProof3 r0.stmt with
        | .error (.unknownConstant "missing.undeclared_symbol") => true
        | _ => false
      -- Mutant 4: ill_typed_app (apply `.sort .type` or non-function to `.const c0`)
      let badProof4 : Rsx.FromDedukti.Layer.Term := .app (.sort .type) (.const c0)
      let m4Refused := (check pref0 refFuel [] badProof4 r0.stmt).isOk == false

      if m1Refused then mutantsRefused := mutantsRefused + 1
      if m2Refused then mutantsRefused := mutantsRefused + 1
      if m3Refused then mutantsRefused := mutantsRefused + 1
      if m4Refused then mutantsRefused := mutantsRefused + 1

      if let some mdir := cfg.mutantsDir then
        IO.FS.createDirAll mdir
        let fwd := pref0.reverse
        let writeMut (mname : String) (st pr : Rsx.FromDedukti.Layer.Term) : IO Unit := do
          match renderDkSlice fwd mname st pr with
          | .ok txt => IO.FS.writeFile (mdir / s!"{mname}.dk") txt
          | .error e => throw (IO.userError s!"render_mutant_failed:{mname}:{e}")
        writeMut "positive_control" r0.stmt r0.proof
        writeMut "wrong_proof" r0.stmt
          (if badProof1 == .sort .type then
             if c0Ty == .sort .type then .lam (.const c0) (.bvar 0) else .sort .type
           else badProof1)
        writeMut "wrong_statement" badStmt2 r0.proof
        writeMut "missing_premise" r0.stmt badProof3
        writeMut "ill_typed_app" r0.stmt badProof4

  -- Write `outRecords` TSV via linear ByteArray buffer (O(n) for 10k+ records)
  if let some parent := cfg.outRecords.parent then IO.FS.createDirAll parent
  let hdrBytes := ("library_id\tmodule\trecord\tkind\tverdict\ttheory_q\tstatement_q\tproof_q\tpremise_count\tpremises\n").toUTF8
  let mut recBytes := ByteArray.mkEmpty (hdrBytes.size + records.size * 220)
  recBytes := pushBytes recBytes hdrBytes
  let mut admittedRecords := 0
  let mut refusedRecords := 0
  for r in records do
    let kindStr := if r.isThm then "thm" else "def"
    let verdictStr :=
      match e0RefusedMap[r.qname]? with
      | some rsn => s!"refused:{rsn}"
      | none => "admitted"
    if verdictStr == "admitted" then admittedRecords := admittedRecords + 1
    else refusedRecords := refusedRecords + 1
    let premStr := if r.premises.isEmpty then "-" else String.intercalate "," r.premises
    let line := s!"{cfg.libId}\t{r.modName}\t{r.qname}\t{kindStr}\t{verdictStr}\t{tQ}\t{r.stmtQ}\t{r.proofQ}\t{r.premises.length}\t{premStr}\n"
    recBytes := pushStr recBytes line
  IO.FS.writeBinFile cfg.outRecords recBytes

  let recTableQ := Sha256.digestHex recBytes
  let e0RefusalList := cfg.e0Refused.map (fun (qn, rsn) => s!"{rsn}:{qn}")
  let allRefusals := refusals.toList ++ e1Refusals.toList ++ e0RefusalList
  let refusalSummary := if allRefusals.isEmpty then "none" else String.intercalate ";" (allRefusals.take 8)

  if let some parent := cfg.outSummary.parent then IO.FS.createDirAll parent
  let sumHeader := "library_id\tfiles\ttheory_q\tconstants\trules\tho_rules\trecords_total\trecords_admitted\trecords_refused\te1_admitted\te1_sample\tcomposed\te1_mutants_refused\trefusals\trecords_table_q\n"
  let sumRow := s!"{cfg.libId}\t{orderedFinal.size}\t{tQ}\t{totalConsts}\t{totalRules}\t{hoRuleCount}\t{records.size}\t{admittedRecords}\t{refusedRecords}\t{e1Admitted}\t{sampleSize}\t{composedOk}\t{mutantsRefused}/4\t{refusalSummary}\t{recTableQ}\n"
  IO.FS.writeFile cfg.outSummary (sumHeader ++ sumRow)

  IO.println s!"LEVEL1 lib={cfg.libId} files={orderedFinal.size} theory_q={tQ} consts={totalConsts} rules={totalRules} ho_rules={hoRuleCount} records={admittedRecords}/{records.size} refused={refusedRecords} e1={e1Admitted}/{sampleSize} composed={composedOk} e1_mutants={mutantsRefused}/4 records_q={recTableQ}"
  return (if refusals.isEmpty && e1Admitted == sampleSize && sampleSize > 0 && mutantsRefused == 4 then 0 else 3)

end DeduktiWeb.Level1

def main (args : List String) : IO UInt32 := do
  match DeduktiWeb.Level1.parseArgs args {} with
  | .error e =>
    IO.eprintln s!"usage_error:{e}"
    return 2
  | .ok cfg => DeduktiWeb.Level1.runPipeline cfg
