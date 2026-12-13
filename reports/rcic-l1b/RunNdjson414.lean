-- provenance: proofs/independent/Lean4LeanNdjson.lean and leanprover/lean4@v4.14.0 via import
import Lean
import Lean.Util.FoldConsts

/- RunNdjson414.lean — Batch NDJSON (`lean4export` 3.x) runner for Stock Lean `v4.14.0`
   (`410fab7284703f41660ca2454218dcca9b2ec896`), adapted from `proofs/independent/Lean4LeanNdjson.lean`:
   - Sparse `HashMap` tables for `in`/`il`/`ie` (matching `lean4export` 3.x spec & Arena `good/other/*`);
   - Accepts any `lean4export` 3.x header version and arbitrary `axiom` names;
   - Dependency-ordered replay into `mkEmptyEnvironment` via `env.addDeclCore` with full
     constructor, recursor, inductive, and `Quot` post-checks matching `LeanChecker.checkExport`.
-/

open Lean

namespace Rcic.L1b.Ndjson414

private def cleanMsg (s : String) : String :=
  String.mk <| s.toList.map fun c =>
    if c == '\t' || c == '\n' || c == '\r' then ' ' else c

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

private def binder (s : String) : Except String BinderInfo :=
  match s with
  | "default" => pure .default
  | "implicit" => pure .implicit
  | "strictImplicit" => pure .strictImplicit
  | "instImplicit" => pure .instImplicit
  | _ => throw s!"unsupportedBinder:{s}"

private def addConst (s : ParseState) (ci : ConstantInfo) : Except String ParseState := do
  if s.constMap.contains ci.name then throw s!"duplicateDecl:{ci.name}"
  return { s with constMap := s.constMap.insert ci.name ci, constOrder := s.constOrder.push ci.name }

private def internName (s : ParseState) (j : Json) : Except String ParseState := do
  let id ← nat j "in"
  if s.names.contains id then throw s!"duplicateNameId:{id}"
  let nm ← if let .ok v := field j "str" then
    pure <| Name.str (← nameAt s (← nat v "pre")) (← str v "str")
  else if let .ok v := field j "num" then
    pure <| Name.num (← nameAt s (← nat v "pre")) (← nat v "i")
  else throw "unknownNameCtor"
  return { s with names := s.names.insert id nm }

private def internLevel (s : ParseState) (j : Json) : Except String ParseState := do
  let id ← nat j "il"
  if s.levels.contains id then throw s!"duplicateLevelId:{id}"
  let lv ← if let .ok v := field j "param" then
    pure <| Level.param (← nameAt s (← v.getNat?))
  else if let .ok v := field j "succ" then
    pure <| Level.succ (← levelAt s (← v.getNat?))
  else if let .ok v := field j "max" then
    let xs ← v.getArr?
    if xs.size != 2 then throw "maxArity"
    pure <| Level.max (← levelAt s (← xs[0]!.getNat?)) (← levelAt s (← xs[1]!.getNat?))
  else if let .ok v := field j "imax" then
    let xs ← v.getArr?
    if xs.size != 2 then throw "imaxArity"
    pure <| Level.imax (← levelAt s (← xs[0]!.getNat?)) (← levelAt s (← xs[1]!.getNat?))
  else throw "unknownLevelCtor"
  return { s with levels := s.levels.insert id lv }

private def internExpr (s : ParseState) (j : Json) : Except String ParseState := do
  let id ← nat j "ie"
  if s.exprs.contains id then throw s!"duplicateExprId:{id}"
  let e ← if let .ok v := field j "bvar" then
    pure <| Expr.bvar (← v.getNat?)
  else if let .ok v := field j "sort" then
    pure <| Expr.sort (← levelAt s (← v.getNat?))
  else if let .ok v := field j "const" then
    pure <| Expr.const (← nameAt s (← nat v "name")) (← levelsOf s (← field v "us"))
  else if let .ok v := field j "app" then
    pure <| Expr.app (← exprAt s (← nat v "fn")) (← exprAt s (← nat v "arg"))
  else if let .ok v := field j "lam" then
    pure <| Expr.lam (← nameAt s (← nat v "name")) (← exprAt s (← nat v "type"))
      (← exprAt s (← nat v "body")) (← binder (← str v "binderInfo"))
  else if let .ok v := field j "forallE" then
    pure <| Expr.forallE (← nameAt s (← nat v "name")) (← exprAt s (← nat v "type"))
      (← exprAt s (← nat v "body")) (← binder (← str v "binderInfo"))
  else if let .ok v := field j "letE" then
    pure <| Expr.letE (← nameAt s (← nat v "name")) (← exprAt s (← nat v "type"))
      (← exprAt s (← nat v "value")) (← exprAt s (← nat v "body")) (← bool v "nondep")
  else if let .ok v := field j "proj" then
    pure <| Expr.proj (← nameAt s (← nat v "typeName")) (← nat v "idx")
      (← exprAt s (← nat v "struct"))
  else if let .ok v := field j "natVal" then
    let some n := (← v.getStr?).toNat? | throw "invalidNatLit"
    pure <| Expr.lit (.natVal n)
  else if let .ok v := field j "strVal" then
    pure <| Expr.lit (.strVal (← v.getStr?))
  else if let .ok v := field j "mdata" then
    pure <| Expr.mdata {} (← exprAt s (← nat v "expr"))
  else throw "unknownExprCtor"
  return { s with exprs := s.exprs.insert id e }

private def common (s : ParseState) (j : Json) : Except String ConstantVal := do
  return {
    name := ← nameAt s (← nat j "name")
    levelParams := ← namesOf s (← field j "levelParams")
    type := ← exprAt s (← nat j "type")
  }

private def hints (j : Json) : Except String ReducibilityHints := do
  if let .ok n := field j "regular" then
    let v ← n.getNat?
    if v > 4294967295 then throw "hintOverflow"
    return .regular v.toUInt32
  match ← j.getStr? with
  | "opaque" => return .opaque
  | "abbrev" => return .abbrev
  | _ => throw "invalidHints"

private def safety (j : Json) : Except String DefinitionSafety := do
  match ← j.getStr? with
  | "safe" => return .safe
  | "unsafe" => return .unsafe
  | "partial" => return .partial
  | _ => throw "invalidSafety"

private def quotKind (j : Json) : Except String QuotKind := do
  match ← j.getStr? with
  | "type" => return .type
  | "ctor" => return .ctor
  | "lift" => return .lift
  | "ind" => return .ind
  | _ => throw "invalidQuotKind"

private def ingest (s : ParseState) (j : Json) : Except String ParseState := do
  if (field j "in").isOk then return ← internName s j
  if (field j "il").isOk then return ← internLevel s j
  if (field j "ie").isOk then return ← internExpr s j
  if let .ok v := field j "axiom" then
    let base ← common s v
    return ← addConst s (.axiomInfo { base with isUnsafe := ← bool v "isUnsafe" })
  if let .ok v := field j "def" then
    let base ← common s v
    return ← addConst s (.defnInfo {
      base with
      value := ← exprAt s (← nat v "value")
      hints := ← hints (← field v "hints")
      safety := ← safety (← field v "safety")
      all := ← namesOf s (← field v "all")
    })
  if let .ok v := field j "thm" then
    let base ← common s v
    return ← addConst s (.thmInfo {
      base with
      value := ← exprAt s (← nat v "value")
      all := ← namesOf s (← field v "all")
    })
  if let .ok v := field j "opaque" then
    let base ← common s v
    return ← addConst s (.opaqueInfo {
      base with
      value := ← exprAt s (← nat v "value")
      isUnsafe := ← bool v "isUnsafe"
      all := ← namesOf s (← field v "all")
    })
  if let .ok v := field j "quot" then
    let base ← common s v
    return ← addConst s (.quotInfo { base with kind := ← quotKind (← field v "kind") })
  if let .ok g := field j "inductive" then
    let mut s := s
    for v in ← arr g "types" do
      let base ← common s v
      s ← addConst s (.inductInfo {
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
      let base ← common s v
      s ← addConst s (.ctorInfo {
        base with
        induct := ← nameAt s (← nat v "induct")
        cidx := ← nat v "cidx"
        numParams := ← nat v "numParams"
        numFields := ← nat v "numFields"
        isUnsafe := ← bool v "isUnsafe"
      })
    for v in ← arr g "recs" do
      let base ← common s v
      let rules : List RecursorRule ← (← arr v "rules").toList.mapM fun r => do
        return {
          ctor := ← nameAt s (← nat r "ctor")
          nfields := ← nat r "nfields"
          rhs := ← exprAt s (← nat r "rhs")
        }
      s ← addConst s (.recInfo {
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

private def parseNdjson (raw : String) : Except String ParseState := do
  let ls := raw.splitOn "\n"
  let lines := if raw.endsWith "\n" then ls.dropLast else ls
  let some first := lines.head? | throw "missingMeta"
  let _ ← field (← Json.parse first) "meta"
  let mut s : ParseState := {}
  for line in lines.drop 1 do
    if !line.isEmpty then
      s ← ingest s (← Json.parse line)
  return s

private def equalConstantInfo (a b : ConstantInfo) : Bool :=
  match a, b with
  | .axiomInfo x, .axiomInfo y =>
    x.name == y.name && x.levelParams == y.levelParams && x.type == y.type && x.isUnsafe == y.isUnsafe
  | .quotInfo x, .quotInfo y =>
    x.name == y.name && x.levelParams == y.levelParams && x.type == y.type &&
      (match x.kind, y.kind with
       | .type, .type | .ctor, .ctor | .lift, .lift | .ind, .ind => true
       | _, _ => false)
  | .inductInfo x, .inductInfo y =>
    x.name == y.name && x.levelParams == y.levelParams && x.type == y.type &&
      x.numParams == y.numParams && x.numIndices == y.numIndices &&
      x.all == y.all && x.ctors == y.ctors && x.numNested == y.numNested &&
      x.isRec == y.isRec && x.isUnsafe == y.isUnsafe && x.isReflexive == y.isReflexive
  | .ctorInfo x, .ctorInfo y =>
    x.name == y.name && x.levelParams == y.levelParams && x.type == y.type &&
      x.induct == y.induct && x.cidx == y.cidx &&
      x.numParams == y.numParams && x.numFields == y.numFields && x.isUnsafe == y.isUnsafe
  | .recInfo x, .recInfo y =>
    x.name == y.name && x.levelParams == y.levelParams && x.type == y.type &&
      x.all == y.all && x.numParams == y.numParams && x.numIndices == y.numIndices &&
      x.numMotives == y.numMotives && x.numMinors == y.numMinors &&
      x.rules == y.rules && x.k == y.k && x.isUnsafe == y.isUnsafe
  | _, _ => false

private def usedConstsOf (ci : ConstantInfo) : NameSet :=
  let s0 := ci.type.foldConsts {} fun c cs => cs.insert c
  match ci with
  | .defnInfo v => v.value.foldConsts s0 fun c cs => cs.insert c
  | .thmInfo v => v.value.foldConsts s0 fun c cs => cs.insert c
  | .opaqueInfo v => v.value.foldConsts s0 fun c cs => cs.insert c
  | .inductInfo _ => s0
  | .ctorInfo v => s0.insert v.induct
  | .recInfo v =>
    let s1 := v.all.foldl (fun acc n => acc.insert n) s0
    v.rules.foldl (fun acc r => r.rhs.foldConsts acc fun c cs => cs.insert c) s1
  | _ => s0

private def hasStrLit (e : Expr) : Bool := (e.find? Expr.isStringLit).isSome
private def ciHasStrLit (ci : ConstantInfo) : Bool :=
  hasStrLit ci.type || match ci with
  | .defnInfo v => hasStrLit v.value
  | .thmInfo v => hasStrLit v.value
  | .opaqueInfo v => hasStrLit v.value
  | _ => false

private def exTag : KernelException → String
  | .unknownConstant _ n => s!"unknownConstant:{n}"
  | .alreadyDeclared _ n => s!"alreadyDeclared:{n}"
  | .declTypeMismatch .. => "declTypeMismatch"
  | .declHasMVars _ n _ => s!"declHasMVars:{n}"
  | .declHasFVars _ n _ => s!"declHasFVars:{n}"
  | .funExpected .. => "funExpected"
  | .typeExpected .. => "typeExpected"
  | .letTypeMismatch .. => "letTypeMismatch"
  | .exprTypeMismatch .. => "exprTypeMismatch"
  | .appTypeMismatch .. => "appTypeMismatch"
  | .invalidProj .. => "invalidProj"
  | .thmTypeIsNotProp _ n _ => s!"thmTypeIsNotProp:{n}"
  | .other msg => s!"other:{cleanMsg msg}"
  | .deterministicTimeout => "deterministicTimeout"
  | .excessiveMemory => "excessiveMemory"
  | .deepRecursion => "deepRecursion"
  | .interrupted => "interrupted"

structure RState where
  env : Environment
  remaining : NameSet := {}
  pending : NameSet := {}
  postponedCtors : NameSet := {}
  postponedRecs : NameSet := {}
  hasStrings : Bool := false
  numAdded : Nat := 0

abbrev RM := ReaderT (Std.HashMap Name ConstantInfo) (StateRefT RState IO)

private def isTodo (n : Name) : RM Bool := do
  let r := (← get).remaining
  if r.contains n then
    modify fun s => { s with remaining := r.erase n, pending := s.pending.insert n }
    return true
  else
    return false

private def isPartialCi : ConstantInfo → Bool
  | .defnInfo v => v.safety == .partial
  | _ => false

mutual
partial def replayConst (name : Name) : RM Unit := do
  if ← isTodo name then
    let newConstants ← read
    let some ci := newConstants[name]?
      | throw <| IO.userError s!"missingConstant:{name}"
    let mut used := usedConstsOf ci
    unless (← get).hasStrings do
      if ciHasStrLit ci then
        for sn in [Name.mkStr2 "String" "ofList", Name.mkStr2 "String" "mk", Name.mkStr2 "Char" "ofNat"] do
          if newConstants.contains sn then used := used.insert sn
        modify ({ · with hasStrings := true })
    replayConsts used
    if (← get).pending.contains name then
      let addAt (d : Declaration) : RM Unit := do
        let hb ← IO.getNumHeartbeats
        match (← get).env.addDeclCore (hb + 50000000).toUSize d none with
        | .ok env' => modify fun s => { s with env := env', numAdded := s.numAdded + 1 }
        | .error ex => throw <| IO.userError s!"at:{name}:{exTag ex}"
      match ci with
      | .defnInfo info => addAt (.defnDecl info)
      | .thmInfo info => addAt (.thmDecl info)
      | .axiomInfo info => addAt (.axiomDecl info)
      | .opaqueInfo info => addAt (.opaqueDecl info)
      | .inductInfo info =>
        if !info.all.contains info.name then
          throw <| IO.userError s!"at:{name}:inductAllMissingSelf"
        let all ← info.all.mapM fun n => do
          let some oci := newConstants[n]?
            | throw <| IO.userError s!"at:{name}:missingMutualInduct:{n}"
          let .inductInfo _ := oci
            | throw <| IO.userError s!"at:{name}:nonInductInAll:{n}"
          pure oci
        for o in all do
          modify fun s =>
            { s with remaining := s.remaining.erase o.name, pending := s.pending.erase o.name }
        let ctorInfo ← all.mapM fun oci => do
          let .inductInfo iv := oci | unreachable!
          let cs ← iv.ctors.mapM fun cn => do
            let some cci := newConstants[cn]?
              | throw <| IO.userError s!"at:{name}:missingCtor:{cn}"
            let .ctorInfo _ := cci
              | throw <| IO.userError s!"at:{name}:nonCtorInCtors:{cn}"
            pure cci
          pure (oci, cs)
        for (_, ctors) in ctorInfo do
          for ctor in ctors do
            replayConsts (usedConstsOf ctor)
        let types : List InductiveType := ctorInfo.map fun (oci, ctors) =>
          { name := oci.name
            type := oci.type
            ctors := ctors.map fun cci => { name := cci.name, type := cci.type } }
        addAt (.inductDecl info.levelParams info.numParams types false)
      | .ctorInfo info =>
        modify fun s => { s with postponedCtors := s.postponedCtors.insert info.name }
      | .recInfo info =>
        modify fun s => { s with postponedRecs := s.postponedRecs.insert info.name }
      | .quotInfo _ =>
        replayConst ``Eq
        addAt .quotDecl
      modify fun s => { s with pending := s.pending.erase name }

partial def replayConsts (names : NameSet) : RM Unit := do
  for n in names do replayConst n
end

def checkOne (path : String) : IO (String × UInt32 × Nat × String) := do
  let raw ← try IO.FS.readFile path catch e =>
    return ("refuse", (1 : UInt32), 0, s!"ioError:{cleanMsg (toString e)}")
  let .ok ps := parseNdjson raw
    | let .error msg := parseNdjson raw | unreachable!
      return ("refuse", 1, 0, s!"parseError:{cleanMsg msg}")
  let origConstMap := ps.constMap
  let quotTargets : List Name := [`Quot.mk, `Quot.lift, `Quot.ind]
  let kernelConstMap := quotTargets.foldl (init := origConstMap) (·.erase ·)
  let mut remaining : NameSet := {}
  for (n, ci) in kernelConstMap.toList do
    if !ci.isUnsafe && !isPartialCi ci then
      remaining := remaining.insert n
  let initEnv ← mkEmptyEnvironment
  let res : Except String Nat ← try
    let (_, st) ← StateRefT'.run (s := { env := initEnv, remaining }) do
      ReaderT.run (r := kernelConstMap) do
        for n in ps.constOrder do
          if (← get).remaining.contains n then
            replayConst n
        for n in (← get).remaining do
          replayConst n
        for ctor in (← get).postponedCtors do
          match (← get).env.find? ctor, kernelConstMap[ctor]? with
          | some a@(.ctorInfo _), some b@(.ctorInfo _) =>
            unless equalConstantInfo a b do throw <| IO.userError s!"invalidConstructor:{ctor}"
          | _, _ => throw <| IO.userError s!"noSuchConstructor:{ctor}"
        for recName in (← get).postponedRecs do
          match (← get).env.find? recName, kernelConstMap[recName]? with
          | some a@(.recInfo _), some b@(.recInfo _) =>
            unless equalConstantInfo a b do throw <| IO.userError s!"invalidRecursor:{recName}"
          | _, _ => throw <| IO.userError s!"noSuchRecursor:{recName}"
        for (n, ci) in kernelConstMap.toList do
          if !ci.isUnsafe && !isPartialCi ci then
            if let .inductInfo _ := ci then
              match (← get).env.find? n with
              | some a@(.inductInfo _) =>
                unless equalConstantInfo a ci do throw <| IO.userError s!"invalidInductiveInfo:{n}"
              | _ => throw <| IO.userError s!"missingInductiveInfo:{n}"
    for qt in (`Quot :: quotTargets) do
      if let some info := origConstMap[qt]? then
        let some info' := st.env.find? qt
          | throw <| IO.userError s!"missingQuotConstant:{qt}"
        unless equalConstantInfo info' info do
          throw <| IO.userError s!"quotConstantMismatch:{qt}"
    pure (Except.ok st.numAdded)
  catch e =>
    pure (Except.error (cleanMsg (toString e)))
  match res with
  | Except.ok n => return ("accept", 0, n, "-")
  | Except.error msg => return ("refuse", 1, 0, msg)

end Rcic.L1b.Ndjson414

def main (args : List String) : IO UInt32 := do
  if args.isEmpty then
    IO.eprintln "usage: RunNdjson414.lean <file1.ndjson> [file2.ndjson ...]"
    return 2
  let mut anyFail := false
  for f in args do
    let (verdict, rc, n, diag) ← Rcic.L1b.Ndjson414.checkOne f
    IO.println s!"{f}\tstock414\t{verdict}\t{rc}\t{n}\t{diag}"
    (← IO.getStdout).flush
    if rc != 0 then anyFail := true
  return (if args.length == 1 && anyFail then 1 else 0)
