-- provenance: reports/dk-use/ReplayToOlean.lean + reports/rcic-l1b/RunNdjson414.lean via port
-- (NDJSON 3.x parser, closed transitive cone extraction, named construct refusal gate, kernel replay)
import Lean
import Lean.Util.FoldConsts
import Types

set_option autoImplicit false

namespace Rsx.ToDedukti

open Lean

/-! ## FIPS 180-4 SHA-256 & Canonical `Expr` Digest (`q`) -/

private def k256 : Array UInt32 := #[
  0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
  0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
  0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
  0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
  0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
  0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2
]

@[inline] private def rotr32 (x : UInt32) (n : UInt32) : UInt32 :=
  (x >>> n) ||| (x <<< (32 - n))

@[inline] private def hexDigit (n : UInt32) : Char :=
  let v := (n &&& 0xf).toNat
  if v < 10 then Char.ofNat (48 + v) else Char.ofNat (87 + v)

private def u32ToHex (x : UInt32) : String := Id.run do
  let mut s := ""
  for k in [0, 1, 2, 3, 4, 5, 6, 7] do
    let shift : UInt32 := (28 - 4 * k).toUInt32
    s := s.push (hexDigit (x >>> shift))
  return s

def sha256Bytes (ba : ByteArray) : String := Id.run do
  let len := ba.size
  let bitLen : UInt64 := len.toUInt64 * 8
  let rem := (len + 9) % 64
  let padZeros := if rem == 0 then 0 else 64 - rem
  let total := len + 1 + padZeros + 8
  let mut msg := ByteArray.mkEmpty total
  msg := msg ++ ba
  msg := msg.push 0x80
  for _ in [:padZeros] do msg := msg.push 0
  for k in [:8] do
    let shift : UInt64 := (56 - 8 * k).toUInt64
    msg := msg.push ((bitLen >>> shift) &&& 0xff).toUInt8
  let mut h0 : UInt32 := 0x6a09e667
  let mut h1 : UInt32 := 0xbb67ae85
  let mut h2 : UInt32 := 0x3c6ef372
  let mut h3 : UInt32 := 0xa54ff53a
  let mut h4 : UInt32 := 0x510e527f
  let mut h5 : UInt32 := 0x9b05688c
  let mut h6 : UInt32 := 0x1f83d9ab
  let mut h7 : UInt32 := 0x5be0cd19
  let mut w : Array UInt32 := mkArray 64 0
  let blocks := total / 64
  for blk in [:blocks] do
    let base := blk * 64
    for i in [:16] do
      let p := base + i * 4
      let b0 := msg[p]!.toUInt32
      let b1 := msg[p + 1]!.toUInt32
      let b2 := msg[p + 2]!.toUInt32
      let b3 := msg[p + 3]!.toUInt32
      w := w.set! i ((b0 <<< 24) ||| (b1 <<< 16) ||| (b2 <<< 8) ||| b3)
    for i in [16:64] do
      let w15 := w[i - 15]!
      let w2 := w[i - 2]!
      let s0 := rotr32 w15 7 ^^^ rotr32 w15 18 ^^^ (w15 >>> 3)
      let s1 := rotr32 w2 17 ^^^ rotr32 w2 19 ^^^ (w2 >>> 10)
      w := w.set! i (w[i - 16]! + s0 + w[i - 7]! + s1)
    let mut a := h0; let mut b := h1; let mut c := h2; let mut d := h3
    let mut e := h4; let mut f := h5; let mut g := h6; let mut h := h7
    for i in [:64] do
      let s1 := rotr32 e 6 ^^^ rotr32 e 11 ^^^ rotr32 e 25
      let ch := (e &&& f) ^^^ ((~~~e) &&& g)
      let temp1 := h + s1 + ch + k256[i]! + w[i]!
      let s0 := rotr32 a 2 ^^^ rotr32 a 13 ^^^ rotr32 a 22
      let maj := (a &&& b) ^^^ (a &&& c) ^^^ (b &&& c)
      let temp2 := s0 + maj
      h := g; g := f; f := e; e := d + temp1
      d := c; c := b; b := a; a := temp1 + temp2
    h0 := h0 + a; h1 := h1 + b; h2 := h2 + c; h3 := h3 + d
    h4 := h4 + e; h5 := h5 + f; h6 := h6 + g; h7 := h7 + h
  return u32ToHex h0 ++ u32ToHex h1 ++ u32ToHex h2 ++ u32ToHex h3 ++
         u32ToHex h4 ++ u32ToHex h5 ++ u32ToHex h6 ++ u32ToHex h7

/-- Canonical alpha-erased kernel `Expr` tree serialization (matches `ReplayToOlean.lean:561`). -/
partial def canonExpr (e : Expr) : String :=
  match e with
  | .bvar i => s!"(bv {i})"
  | .fvar f => s!"(fv {f.name})"
  | .mvar m => s!"(mv {m.name})"
  | .sort l => s!"(sort {l})"
  | .const c us => s!"(const {c} {us})"
  | .app f a => s!"(app {canonExpr f} {canonExpr a})"
  | .lam _ d b _ => s!"(lam {canonExpr d} {canonExpr b})"
  | .forallE _ d b _ => s!"(pi {canonExpr d} {canonExpr b})"
  | .letE _ t v b _ => s!"(let {canonExpr t} {canonExpr v} {canonExpr b})"
  | .lit (.natVal n) => s!"(nat {n})"
  | .lit (.strVal s) => s!"(str {s.quote})"
  | .mdata _ x => canonExpr x
  | .proj tn i x => s!"(proj {tn} {i} {canonExpr x})"

def exprQ (e : Expr) : String :=
  sha256Bytes (canonExpr e).toUTF8

/-! ## NDJSON 3.x Parser -/

structure ParseState where
  names : Std.HashMap Nat Name := Std.HashMap.empty.insert 0 .anonymous
  levels : Std.HashMap Nat Level := Std.HashMap.empty.insert 0 .zero
  exprs : Std.HashMap Nat Expr := {}
  constMap : Std.HashMap Name ConstantInfo := {}
  constOrder : Array Name := #[]

private def field (j : Json) (k : String) : Except String Json := j.getObjVal? k
private def nat (j : Json) (k : String) : Except String Nat := do (← field j k).getNat?
private def str (j : Json) (k : String) : Except String String := do (← field j k).getStr?
private def bool (j : Json) (k : String) : Except String Bool := do fromJson? (← field j k)
private def arr (j : Json) (k : String) : Except String (Array Json) := do (← field j k).getArr?

private def nameAt (s : ParseState) (id : Nat) : Except String Name := do
  let some v := s.names[id]? | throw s!"unknownNameId:{id}"
  return v

private def levelAt (s : ParseState) (id : Nat) : Except String Level := do
  let some v := s.levels[id]? | throw s!"unknownLevelId:{id}"
  return v

private def exprAt (s : ParseState) (id : Nat) : Except String Expr := do
  let some v := s.exprs[id]? | throw s!"unknownExprId:{id}"
  return v

private def namesOf (s : ParseState) (j : Json) : Except String (List Name) := do
  (← j.getArr?).toList.mapM fun x => do nameAt s (← x.getNat?)

private def levelsOf (s : ParseState) (j : Json) : Except String (List Level) := do
  (← j.getArr?).toList.mapM fun x => do levelAt s (← x.getNat?)

private def binderInfoOf (j : Json) : Except String BinderInfo := do
  match ← j.getStr? with
  | "default" => return .default
  | "implicit" => return .implicit
  | "strictImplicit" => return .strictImplicit
  | "instImplicit" => return .instImplicit
  | other => throw s!"unknownBinderInfo:{other}"

private def hintsOf (j : Json) : Except String ReducibilityHints := do
  if let .ok s := j.getStr? then
    match s with
    | "opaque" => return .opaque
    | "abbrev" => return .abbrev
    | other => throw s!"unknownHints:{other}"
  else
    return .regular (← nat j "regular").toUInt32

private def safetyOf (j : Json) : Except String DefinitionSafety := do
  match ← j.getStr? with
  | "safe" => return .safe
  | "unsafe" => return .unsafe
  | "partial" => return .partial
  | other => throw s!"unknownSafety:{other}"

private def quotKindOf (j : Json) : Except String QuotKind := do
  match ← j.getStr? with
  | "type" => return .type
  | "ctor" => return .ctor
  | "lift" => return .lift
  | "ind" => return .ind
  | other => throw s!"unknownQuotKind:{other}"

private def commonVal (s : ParseState) (v : Json) : Except String ConstantVal := do
  return {
    name := ← nameAt s (← nat v "name")
    levelParams := ← namesOf s (← field v "levelParams")
    type := ← exprAt s (← nat v "type")
  }

private def addConstToState (s : ParseState) (ci : ConstantInfo) : ParseState :=
  let existed := s.constMap.contains ci.name
  { s with
    constMap := s.constMap.insert ci.name ci
    constOrder := if existed then s.constOrder else s.constOrder.push ci.name }

private def ingestLine (s : ParseState) (j : Json) : Except String ParseState := do
  if let .ok id := nat j "in" then
    if let .ok v := field j "str" then
      let pre ← nameAt s (← nat v "pre")
      let comp ← str v "str"
      return { s with names := s.names.insert id (.str pre comp) }
    if let .ok v := field j "num" then
      let pre ← nameAt s (← nat v "pre")
      let i ← nat v "i"
      return { s with names := s.names.insert id (.num pre i) }
    throw s!"badNameRecord:{id}"
  if let .ok id := nat j "il" then
    if let .ok sub := nat j "succ" then
      return { s with levels := s.levels.insert id (.succ (← levelAt s sub)) }
    if let .ok pair := arr j "max" then
      if pair.size != 2 then throw "badMaxArity"
      let a ← levelAt s (← pair[0]!.getNat?)
      let b ← levelAt s (← pair[1]!.getNat?)
      return { s with levels := s.levels.insert id (.max a b) }
    if let .ok pair := arr j "imax" then
      if pair.size != 2 then throw "badImaxArity"
      let a ← levelAt s (← pair[0]!.getNat?)
      let b ← levelAt s (← pair[1]!.getNat?)
      return { s with levels := s.levels.insert id (.imax a b) }
    if let .ok p := nat j "param" then
      return { s with levels := s.levels.insert id (.param (← nameAt s p)) }
    throw s!"badLevelRecord:{id}"
  if let .ok id := nat j "ie" then
    if let .ok i := nat j "bvar" then
      return { s with exprs := s.exprs.insert id (.bvar i) }
    if let .ok l := nat j "sort" then
      return { s with exprs := s.exprs.insert id (.sort (← levelAt s l)) }
    if let .ok v := field j "const" then
      let nm ← nameAt s (← nat v "name")
      let us ← levelsOf s (← field v "us")
      return { s with exprs := s.exprs.insert id (.const nm us) }
    if let .ok v := field j "app" then
      let f ← exprAt s (← nat v "fn")
      let a ← exprAt s (← nat v "arg")
      return { s with exprs := s.exprs.insert id (.app f a) }
    if let .ok v := field j "lam" then
      let nm ← nameAt s (← nat v "name")
      let ty ← exprAt s (← nat v "type")
      let bd ← exprAt s (← nat v "body")
      let bi ← binderInfoOf (← field v "binderInfo")
      return { s with exprs := s.exprs.insert id (.lam nm ty bd bi) }
    if let .ok v := field j "forallE" then
      let nm ← nameAt s (← nat v "name")
      let ty ← exprAt s (← nat v "type")
      let bd ← exprAt s (← nat v "body")
      let bi ← binderInfoOf (← field v "binderInfo")
      return { s with exprs := s.exprs.insert id (.forallE nm ty bd bi) }
    if let .ok v := field j "letE" then
      let nm ← nameAt s (← nat v "name")
      let ty ← exprAt s (← nat v "type")
      let vl ← exprAt s (← nat v "value")
      let bd ← exprAt s (← nat v "body")
      let nd ← bool v "nondep"
      return { s with exprs := s.exprs.insert id (.letE nm ty vl bd nd) }
    if let .ok v := field j "proj" then
      let tn ← nameAt s (← nat v "typeName")
      let ix ← nat v "idx"
      let st ← exprAt s (← nat v "struct")
      return { s with exprs := s.exprs.insert id (.proj tn ix st) }
    if let .ok ns := str j "natVal" then
      let some n := ns.toNat? | throw s!"badNatVal:{ns}"
      return { s with exprs := s.exprs.insert id (.lit (.natVal n)) }
    if let .ok ss := str j "strVal" then
      return { s with exprs := s.exprs.insert id (.lit (.strVal ss)) }
    if let .ok v := field j "mdata" then
      let inner ← exprAt s (← nat v "expr")
      return { s with exprs := s.exprs.insert id (.mdata {} inner) }
    throw s!"badExprRecord:{id}"
  if let .ok v := field j "axiom" then
    let base ← commonVal s v
    return addConstToState s (.axiomInfo { base with isUnsafe := ← bool v "isUnsafe" })
  if let .ok v := field j "def" then
    let base ← commonVal s v
    return addConstToState s (.defnInfo {
      base with
      value := ← exprAt s (← nat v "value")
      hints := ← hintsOf (← field v "hints")
      safety := ← safetyOf (← field v "safety")
      all := ← namesOf s (← field v "all")
    })
  if let .ok v := field j "thm" then
    let base ← commonVal s v
    return addConstToState s (.thmInfo {
      base with
      value := ← exprAt s (← nat v "value")
      all := ← namesOf s (← field v "all")
    })
  if let .ok v := field j "opaque" then
    let base ← commonVal s v
    return addConstToState s (.opaqueInfo {
      base with
      value := ← exprAt s (← nat v "value")
      isUnsafe := ← bool v "isUnsafe"
      all := ← namesOf s (← field v "all")
    })
  if let .ok v := field j "quot" then
    let base ← commonVal s v
    return addConstToState s (.quotInfo { base with kind := ← quotKindOf (← field v "kind") })
  if let .ok g := field j "inductive" then
    let mut s := s
    for v in ← arr g "types" do
      let base ← commonVal s v
      s := addConstToState s (.inductInfo {
        base with
        numParams := ← nat v "numParams"
        numIndices := ← nat v "numIndices"
        all := ← namesOf s (← field v "all")
        ctors := ← namesOf s (← field v "ctors")
        numNested := ← nat v "numNested"
        isRec := ← bool v "isRec"
        isUnsafe := ← bool v "isUnsafe"
        isReflexive := ← bool v "isReflexive"
      })
    for v in ← arr g "ctors" do
      let base ← commonVal s v
      s := addConstToState s (.ctorInfo {
        base with
        induct := ← nameAt s (← nat v "induct")
        cidx := ← nat v "cidx"
        numParams := ← nat v "numParams"
        numFields := ← nat v "numFields"
        isUnsafe := ← bool v "isUnsafe"
      })
    for v in ← arr g "recs" do
      let base ← commonVal s v
      let rules : List RecursorRule ← (← arr v "rules").toList.mapM fun r => do
        return {
          ctor := ← nameAt s (← nat r "ctor")
          nfields := ← nat r "nfields"
          rhs := ← exprAt s (← nat r "rhs")
        }
      s := addConstToState s (.recInfo {
        base with
        all := ← namesOf s (← field v "all")
        numParams := ← nat v "numParams"
        numIndices := ← nat v "numIndices"
        numMotives := ← nat v "numMotives"
        numMinors := ← nat v "numMinors"
        rules := rules
        k := ← bool v "k"
        isUnsafe := ← bool v "isUnsafe"
      })
    return s
  throw "unknownExportRecord"

def parseNdjsonHandle (h : IO.FS.Handle) (lineNo : Nat) (s : ParseState) :
    IO (Except String ParseState) := do
  let mut s := s
  let mut lineNo := lineNo
  repeat
    let line ← h.getLine
    if line.isEmpty then break
    lineNo := lineNo + 1
    let t := line.trimRight
    if t.isEmpty then continue
    if lineNo == 1 then
      if let .error e := Json.parse t >>= fun j => field j "meta" then
        return .error s!"line 1: missingMeta:{e}"
    else
      match Json.parse t >>= ingestLine s with
      | .ok s' => s := s'
      | .error e => return .error s!"line {lineNo}: {e}"
  return .ok s

def parseNdjsonFile (path : System.FilePath) : IO (Except String (String × ParseState)) := do
  let raw ← IO.FS.readBinFile path
  let q := sha256Bytes raw
  let h ← IO.FS.Handle.mk path .read
  match ← parseNdjsonHandle h 0 {} with
  | .ok ps => return .ok (q, ps)
  | .error e => return .error e

/-! ## Closed Transitive Cone & Named Refusal Gate -/

private partial def collectExprDeps (e : Expr) (acc : NameSet) : NameSet :=
  match e with
  | .const c _ => acc.insert c
  | .app f a => collectExprDeps a (collectExprDeps f acc)
  | .lam _ d b _ => collectExprDeps b (collectExprDeps d acc)
  | .forallE _ d b _ => collectExprDeps b (collectExprDeps d acc)
  | .letE _ t v b _ => collectExprDeps b (collectExprDeps v (collectExprDeps t acc))
  | .proj tn _ s =>
    let acc := acc.insert tn
    collectExprDeps s acc
  | .lit (.natVal _) => (acc.insert ``Nat).insert ``Nat.zero |>.insert ``Nat.succ
  | .mdata _ x => collectExprDeps x acc
  | _ => acc

private def directDepsOf (constMap : Std.HashMap Name ConstantInfo) (ci : ConstantInfo) : NameSet :=
  let s0 := collectExprDeps ci.type {}
  let addProjCtor (s : NameSet) : NameSet :=
    s.fold (init := s) fun acc nm =>
      match (constMap[nm]? : Option ConstantInfo) with
      | some (.inductInfo iv) => iv.ctors.foldl (fun a c => a.insert c) acc
      | _ => acc
  let sBase := match ci with
    | .defnInfo v => collectExprDeps v.value s0
    | .thmInfo v => collectExprDeps v.value s0
    | .opaqueInfo v => collectExprDeps v.value s0
    | .inductInfo iv =>
      let s1 := iv.all.foldl (fun a n => a.insert n) s0
      iv.ctors.foldl (fun a c => a.insert c) s1
    | .ctorInfo cv => s0.insert cv.induct
    | .recInfo rv =>
      let s1 := rv.all.foldl (fun a n => a.insert n) s0
      rv.rules.foldl (fun a r => collectExprDeps r.rhs (a.insert r.ctor)) s1
    | .quotInfo qv =>
      match qv.kind with
      | .ind | .lift => (s0.insert `Quot).insert `Quot.mk
      | .ctor => s0.insert `Quot
      | .type => s0
    | .axiomInfo _ => s0
  addProjCtor sBase

def natLitBound : Nat := 64

private partial def checkExprSupported (constMap : Std.HashMap Name ConstantInfo)
    (owner : Name) (e : Expr) : Except String Unit := do
  match e with
  | .mvar _ => throw s!"refused:mvar:{owner}"
  | .lit (.strVal _) => throw s!"refused:str_literal:{owner}"
  | .lit (.natVal n) =>
    if n > natLitBound then throw s!"refused:large_nat_literal:{owner}:{n}"
    unless constMap.contains ``Nat && constMap.contains ``Nat.zero && constMap.contains ``Nat.succ do
      throw s!"refused:nat_literal_missing_Nat:{owner}"
  | .proj tn idx s =>
    checkExprSupported constMap owner s
    match (constMap[tn]? : Option ConstantInfo) with
    | some (.inductInfo iv) =>
      if iv.all.length > 1 then throw s!"refused:mutual_inductive:{tn}"
      if iv.numNested > 0 then throw s!"refused:nested_inductive:{tn}"
      if iv.numIndices > 0 || iv.ctors.length != 1 then
        throw s!"refused:invalid_proj:{owner}:{tn}.{idx}"
      let ctorName := iv.ctors[0]!
      match (constMap[ctorName]? : Option ConstantInfo) with
      | some (.ctorInfo cv) =>
        if idx >= cv.numFields then throw s!"refused:invalid_proj:{owner}:{tn}.{idx}"
      | _ => throw s!"refused:invalid_proj:{owner}:{tn}.{idx}"
    | _ => throw s!"refused:invalid_proj:{owner}:{tn}.{idx}"
  | .app f a =>
    checkExprSupported constMap owner f
    checkExprSupported constMap owner a
  | .lam _ d b _ =>
    checkExprSupported constMap owner d
    checkExprSupported constMap owner b
  | .forallE _ d b _ =>
    checkExprSupported constMap owner d
    checkExprSupported constMap owner b
  | .letE _ t v b _ =>
    checkExprSupported constMap owner t
    checkExprSupported constMap owner v
    checkExprSupported constMap owner b
  | .mdata _ x => checkExprSupported constMap owner x
  | _ => pure ()

private def checkConstSupported (constMap : Std.HashMap Name ConstantInfo) (ci : ConstantInfo) :
    Except String Unit := do
  if ci.isUnsafe then throw s!"refused:unsafe_const:{ci.name}"
  checkExprSupported constMap ci.name ci.type
  match ci with
  | .opaqueInfo _ => throw s!"refused:opaque_const:{ci.name}"
  | .defnInfo v =>
    if v.safety != .safe then throw s!"refused:partial_or_unsafe_def:{ci.name}"
    checkExprSupported constMap ci.name v.value
  | .thmInfo v =>
    checkExprSupported constMap ci.name v.value
  | .inductInfo iv =>
    if iv.all.length > 1 then throw s!"refused:mutual_inductive:{ci.name}"
    if iv.numNested > 0 then throw s!"refused:nested_inductive:{ci.name}"
  | .recInfo rv =>
    if rv.all.length > 1 then throw s!"refused:mutual_inductive:{ci.name}"
    for r in rv.rules do
      checkExprSupported constMap ci.name r.rhs
  | .ctorInfo _ | .axiomInfo _ | .quotInfo _ => pure ()

/-- Extract closed transitive cone of `roots`, validate against named refusal gate,
    and replay into a clean `mkEmptyEnvironment` (zero `.olean` ambient constants). -/
partial def buildConeEnv (ps : ParseState) (roots : Array Name) :
    IO (Except String (Environment × Array Name)) := do
  for r in roots do
    unless ps.constMap.contains r do
      return .error s!"refused:missing_root:{r}"

  -- 1. Transitive cone closure
  let mut inCone : NameSet := {}
  let mut work : Array Name := roots
  while !work.isEmpty do
    let c := work.back!
    work := work.pop
    if !inCone.contains c then
      let some ci := ps.constMap[c]?
        | return .error s!"refused:missing_dependency:{c}"
      inCone := inCone.insert c
      for d in directDepsOf ps.constMap ci do
        if !inCone.contains d then
          work := work.push d

  -- 2. Validate every constant in the cone before translation
  let mut coneOrder : Array Name := #[]
  for n in ps.constOrder do
    if inCone.contains n then
      let ci := ps.constMap[n]!
      match checkConstSupported ps.constMap ci with
      | .ok () => coneOrder := coneOrder.push n
      | .error e => return .error e

  -- 3. Kernel replay into `mkEmptyEnvironment`
  let emptyEnv ← mkEmptyEnvironment
  let envRef ← IO.mkRef emptyEnv
  let addedRef ← IO.mkRef ({} : NameSet)
  let visitingRef ← IO.mkRef ({} : NameSet)

  let rec addName (nm : Name) : IO (Except String Unit) := do
    if (← addedRef.get).contains nm then return .ok ()
    if (← visitingRef.get).contains nm then return .ok ()
    let some ci := ps.constMap[nm]?
      | return .error s!"refused:missing_dependency:{nm}"
    -- Constructors and recursors are added by their parent `.inductInfo`, and `Quot.*` by `Quot`
    match ci with
    | .ctorInfo cv => return ← addName cv.induct
    | .recInfo rv => return ← addName rv.all.head!
    | .quotInfo qv =>
      match qv.kind with
      | .type => pure ()
      | _ => return ← addName `Quot
    | _ => pure ()
    visitingRef.modify (·.insert nm)
    -- Ensure dependencies are added first
    let deps : NameSet := match ci with
      | .inductInfo iv =>
        let s0 := ci.type.foldConsts {} fun c cs => cs.insert c
        iv.ctors.foldl (fun acc cn =>
          match ps.constMap[cn]? with
          | some cci => cci.type.foldConsts acc fun c cs => if c == nm then cs else cs.insert c
          | none => acc) s0
      | .quotInfo _ =>
        if ps.constMap.contains ``Eq then NameSet.empty.insert ``Eq else {}
      | .defnInfo v =>
        let s0 := ci.type.foldConsts {} fun c cs => cs.insert c
        v.value.foldConsts s0 fun c cs => cs.insert c
      | .thmInfo v =>
        let s0 := ci.type.foldConsts {} fun c cs => cs.insert c
        v.value.foldConsts s0 fun c cs => cs.insert c
      | _ => ci.type.foldConsts {} fun c cs => cs.insert c
    for d in deps do
      if d != nm then
        if let .error e ← addName d then return .error e
    let addDecl (decl : Declaration) : IO (Except String Unit) := do
      let hb ← IO.getNumHeartbeats
      match (← envRef.get).addDeclCore (hb + 50000000).toUSize decl none with
      | .ok env' =>
        envRef.set env'
        return .ok ()
      | .error _ => return .error s!"refused:kernel_replay_failed:{nm}"
    match ci with
    | .axiomInfo info =>
      if let .error e ← addDecl (.axiomDecl info) then return .error e
      addedRef.modify (·.insert nm)
    | .defnInfo info =>
      if let .error e ← addDecl (.defnDecl info) then return .error e
      addedRef.modify (·.insert nm)
    | .thmInfo info =>
      if let .error e ← addDecl (.thmDecl info) then return .error e
      addedRef.modify (·.insert nm)
    | .quotInfo _ =>
      if let .error e ← addDecl .quotDecl then return .error e
      addedRef.modify fun s => (((s.insert `Quot).insert `Quot.mk).insert `Quot.lift).insert `Quot.ind
    | .inductInfo iv =>
      let mut ctors : List Constructor := []
      for cn in iv.ctors do
        let some (ConstantInfo.ctorInfo cvi) := ps.constMap[cn]?
          | return .error s!"refused:missing_ctor:{cn}"
        ctors := ctors ++ [{ name := cvi.name, type := cvi.type }]
      let it : InductiveType := { name := iv.name, type := iv.type, ctors }
      if let .error e ← addDecl (.inductDecl iv.levelParams iv.numParams [it] false) then
        return .error e
      addedRef.modify fun s =>
        let s1 := iv.ctors.foldl (fun a c => a.insert c) (s.insert nm)
        s1.insert (Name.str nm "rec")
    | _ => pure ()
    visitingRef.modify (·.erase nm)
    return .ok ()

  for n in coneOrder do
    if let .error e ← addName n then return .error e

  --Topological order of cone constants (types before constructors before recursors, deps before users)
  let topoRef ← IO.mkRef (#[] : Array Name)
  let emittedRef ← IO.mkRef ({} : NameSet)
  let inStackRef ← IO.mkRef ({} : NameSet)
  let rec topoVisit (nm : Name) : IO Unit := do
    if !inCone.contains nm || (← emittedRef.get).contains nm || (← inStackRef.get).contains nm then
      return
    inStackRef.modify (·.insert nm)
    if let some ci := ps.constMap[nm]? then
      for d in directDepsOf ps.constMap ci do
        if d != nm then topoVisit d
    inStackRef.modify (·.erase nm)
    emittedRef.modify (·.insert nm)
    topoRef.modify (·.push nm)

  for n in coneOrder do
    topoVisit n

  return .ok (← envRef.get, ← topoRef.get)

end Rsx.ToDedukti
