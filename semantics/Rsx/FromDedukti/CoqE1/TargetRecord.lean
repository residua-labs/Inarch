-- provenance: rsdc/elab/oracle/lean4export/Export.rsd and Lean/Replay.lean via port
import CoqE1Export
import Nested
import Lib.Trellis.Store

namespace Rsx.FromDedukti.CoqE1

open Lean

private structure DigestState where
  names : Std.HashMap Name Nat := ({} : Std.HashMap Name Nat).insert .anonymous 0
  levels : Std.HashMap Level Nat := ({} : Std.HashMap Level Nat).insert .zero 0
  exprs : Std.HashMap Expr Nat := {}
  noMData : Std.HashMap Expr Expr := {}
  lines : Array String := #[]

private abbrev DigestM := StateM DigestState

@[inline]
private def digestIdx [Hashable α] [BEq α] (x : α) (tag : String)
    (getM : DigestState → Std.HashMap α Nat)
    (setM : DigestState → Std.HashMap α Nat → DigestState)
    (build : DigestM Json) : DigestM Nat := do
  let m := getM (← get)
  if let some idx := m[x]? then
    return idx
  let obj ← build
  let st ← get
  let idx := (getM st).size
  let line := (obj.setObjVal! tag idx).compress
  set (setM { st with lines := st.lines.push line } ((getM st).insert x idx))
  return idx

private partial def digestName (n : Name) : DigestM Nat :=
  digestIdx n "in" (·.names) ({ · with names := · }) do
    match n with
    | .anonymous => unreachable!
    | .str p s => return .mkObj [("str", .mkObj [("pre", ← digestName p), ("str", s)])]
    | .num p i => return .mkObj [("num", .mkObj [("pre", ← digestName p), ("i", i)])]

private partial def digestLevel (l : Level) : DigestM Nat :=
  digestIdx l "il" (·.levels) ({ · with levels := · }) do
    match l with
    | .zero => unreachable!
    | .mvar id => return .mkObj [("mvar", ← digestName id.name)]
    | .succ l1 => return .mkObj [("succ", ← digestLevel l1)]
    | .max l1 l2 => return .mkObj [("max", Json.arr #[← digestLevel l1, ← digestLevel l2])]
    | .imax l1 l2 => return .mkObj [("imax", Json.arr #[← digestLevel l1, ← digestLevel l2])]
    | .param n => return .mkObj [("param", ← digestName n)]

private def digestUparams (uparams : List Name) : DigestM Json := do
  let idxs ← uparams.mapM digestName
  discard <| (uparams.map Level.param).mapM digestLevel
  return idxs.toJson

private def digestNames (ns : List Name) : DigestM Json := do
  return (← ns.mapM digestName).toJson

private partial def cleanExpr (e : Expr) : DigestM Expr := do
  if let some x := (← get).noMData[e]? then
    return x
  let e' ← match e with
    | .mdata _ b => cleanExpr b
    | .bvar .. | .sort .. | .const .. | .lit _ | .fvar .. | .mvar .. => pure e
    | .app f a => pure <| e.updateApp! (← cleanExpr f) (← cleanExpr a)
    | .lam _ d b _ => pure <| e.updateLambdaE! (← cleanExpr d) (← cleanExpr b)
    | .letE _ d v b _ => pure <| e.updateLet! (← cleanExpr d) (← cleanExpr v) (← cleanExpr b) false
    | .forallE _ d b _ => pure <| e.updateForallE! (← cleanExpr d) (← cleanExpr b)
    | .proj _ _ s => pure <| e.updateProj! (← cleanExpr s)
  modify fun st => { st with noMData := st.noMData.insert e e' }
  return e'

private partial def digestExprAux (e : Expr) : DigestM Nat :=
  digestIdx e "ie" (·.exprs) ({ · with exprs := · }) do
    match e with
    | .bvar i => return .mkObj [("bvar", i)]
    | .lit (.natVal i) => return .mkObj [("natVal", s!"{i}")]
    | .lit (.strVal s) => return .mkObj [("strVal", s)]
    | .sort l => return .mkObj [("sort", ← digestLevel l)]
    | .const n us =>
      return .mkObj [("const", .mkObj [("name", ← digestName n), ("us", (← us.mapM digestLevel).toJson)])]
    | .app f a =>
      return .mkObj [("app", .mkObj [("fn", ← digestExprAux f), ("arg", ← digestExprAux a)])]
    | .lam n d b bi =>
      return .mkObj [("lam", .mkObj [
        ("name", ← digestName n), ("type", ← digestExprAux d),
        ("body", ← digestExprAux b), ("binderInfo", bi.toJson)])]
    | .forallE n d b bi =>
      return .mkObj [("forallE", .mkObj [
        ("name", ← digestName n), ("type", ← digestExprAux d),
        ("body", ← digestExprAux b), ("binderInfo", bi.toJson)])]
    | .letE n d v b nondep =>
      return .mkObj [("letE", .mkObj [
        ("name", ← digestName n), ("type", ← digestExprAux d),
        ("value", ← digestExprAux v), ("body", ← digestExprAux b), ("nondep", nondep)])]
    | .proj s i x =>
      return .mkObj [("proj", .mkObj [("typeName", ← digestName s), ("idx", i), ("struct", ← digestExprAux x)])]
    | .fvar id => return .mkObj [("fvar", ← digestName id.name)]
    | .mvar id => return .mkObj [("mvar", ← digestName id.name)]
    | .mdata _ b => digestExprAux b >>= fun idx => return .mkObj [("mdataExpr", idx)]

private def digestExpr (e : Expr) : DigestM Nat := do
  modify fun st => { st with noMData := {} }
  digestExprAux (← cleanExpr e)

private def pushRecordObj (fields : List (String × Json)) : DigestM Unit :=
  modify fun st => { st with lines := st.lines.push (Json.mkObj fields).compress }

private def digestRecRule (rule : RecursorRule) : DigestM Json := do
  return Json.mkObj [
    ("ctor", ← digestName rule.ctor),
    ("nfields", rule.nfields),
    ("rhs", ← digestExpr rule.rhs)
  ]

/-- UTF-8 bytes passed across the layer-1 store seam. -/
private def utf8Bytes (s : String) : List Int :=
  s.toUTF8.toList.map fun b => Int.ofNat b.toNat

/-- Canonical, order-independent SHA-256 of a target kernel ConstantInfo. -/
def recordDigest (findConst : Name → Option ConstantInfo) (c : Name) : Except String String := do
  let some ci := findConst c
    | .error s!"missing target constant: {c}"
  let mut indBlock : Array (InductiveVal × Array ConstructorVal) := #[]
  if let .inductInfo base := ci then
    for indName in base.all do
      let some (.inductInfo iv) := findConst indName
        | .error s!"missing mutual inductive: {indName}"
      let mut cs := #[]
      for cn in iv.ctors do
        let some (.ctorInfo cv) := findConst cn
          | .error s!"missing constructor {cn} of {indName}"
        cs := cs.push cv
      indBlock := indBlock.push (iv, cs)
  let act : DigestM Unit := do
    match ci with
    | .axiomInfo val =>
      pushRecordObj [("axiom", Json.mkObj [
        ("name", ← digestName val.name),
        ("levelParams", ← digestUparams val.levelParams),
        ("type", ← digestExpr val.type),
        ("isUnsafe", val.isUnsafe)])]
    | .defnInfo val =>
      pushRecordObj [("def", Json.mkObj [
        ("name", ← digestName val.name),
        ("levelParams", ← digestUparams val.levelParams),
        ("type", ← digestExpr val.type),
        ("value", ← digestExpr val.value),
        ("hints", val.hints.toJson),
        ("safety", val.safety.toJson),
        ("all", ← digestNames val.all)])]
    | .opaqueInfo val =>
      pushRecordObj [("opaque", Json.mkObj [
        ("name", ← digestName val.name),
        ("levelParams", ← digestUparams val.levelParams),
        ("type", ← digestExpr val.type),
        ("value", ← digestExpr val.value),
        ("all", ← digestNames val.all),
        ("isUnsafe", val.isUnsafe)])]
    | .thmInfo val =>
      pushRecordObj [("thm", Json.mkObj [
        ("name", ← digestName val.name),
        ("levelParams", ← digestUparams val.levelParams),
        ("type", ← digestExpr val.type),
        ("value", ← digestExpr val.value),
        ("all", ← digestNames val.all)])]
    | .quotInfo val =>
      pushRecordObj [("quot", Json.mkObj [
        ("name", ← digestName val.name),
        ("levelParams", ← digestUparams val.levelParams),
        ("type", ← digestExpr val.type),
        ("kind", val.kind.toJson)])]
    | .inductInfo _ =>
      let mut indJson := #[]
      let mut ctorJson := #[]
      for (iv, cs) in indBlock do
        indJson := indJson.push <| Json.mkObj [
          ("name", ← digestName iv.name),
          ("levelParams", ← digestUparams iv.levelParams),
          ("type", ← digestExpr iv.type),
          ("numParams", iv.numParams),
          ("numIndices", iv.numIndices),
          ("all", ← digestNames iv.all),
          ("ctors", ← digestNames iv.ctors),
          ("numNested", iv.numNested),
          ("isRec", iv.isRec),
          ("isReflexive", iv.isReflexive),
          ("isUnsafe", iv.isUnsafe)]
        for cv in cs do
          ctorJson := ctorJson.push <| Json.mkObj [
            ("name", ← digestName cv.name),
            ("levelParams", ← digestUparams cv.levelParams),
            ("type", ← digestExpr cv.type),
            ("induct", ← digestName cv.induct),
            ("cidx", cv.cidx),
            ("numParams", cv.numParams),
            ("numFields", cv.numFields),
            ("isUnsafe", cv.isUnsafe)]
      pushRecordObj [("inductive", Json.mkObj [
        ("types", indJson.toJson),
        ("ctors", ctorJson.toJson)])]
    | .ctorInfo cv =>
      pushRecordObj [("ctor", Json.mkObj [
        ("name", ← digestName cv.name),
        ("levelParams", ← digestUparams cv.levelParams),
        ("type", ← digestExpr cv.type),
        ("induct", ← digestName cv.induct),
        ("cidx", cv.cidx),
        ("numParams", cv.numParams),
        ("numFields", cv.numFields),
        ("isUnsafe", cv.isUnsafe)])]
    | .recInfo rv =>
      pushRecordObj [("rec", Json.mkObj [
        ("name", ← digestName rv.name),
        ("levelParams", ← digestUparams rv.levelParams),
        ("type", ← digestExpr rv.type),
        ("all", ← digestNames rv.all),
        ("numParams", rv.numParams),
        ("numIndices", rv.numIndices),
        ("numMotives", rv.numMotives),
        ("numMinors", rv.numMinors),
        ("rules", (← rv.rules.mapM digestRecRule).toJson),
        ("k", rv.k),
        ("isUnsafe", rv.isUnsafe)])]
  let (_, st) := act.run {}
  let canonical := "\n".intercalate st.lines.toList
  let placed := Lib.Trellis.Store.putLegacyText
    (Lib.Trellis.Store.seamNew 2147483648) (utf8Bytes canonical)
  if placed.residue != "" then
    .error placed.residue
  else
    .ok placed.qText

structure PrevModule where
  constMap : Std.HashMap Name ConstantInfo := {}
  orderedNames : Array Name := #[]
  regions : Array CompactedRegion := #[]

def loadPrevModule (oleanPath : System.FilePath) : IO PrevModule := do
  unless ← oleanPath.pathExists do
    return {}
  let (modData, region) ← readModuleData oleanPath
  let mut constMap : Std.HashMap Name ConstantInfo := Std.HashMap.emptyWithCapacity modData.constants.size
  let mut orderedNames : Array Name := Array.mkEmpty modData.constants.size
  for ci in modData.constants do
    constMap := constMap.insert ci.name ci
    orderedNames := orderedNames.push ci.name
  return { constMap, orderedNames, regions := #[region] }

private def addDeclToEnv (env : Environment) (d : Declaration) : IO Environment := do
  let ctx : Core.Context := {
    fileName := "<replay>", fileMap := default
    options := ({} : Options).setBool `Elab.async false
  }
  let (_, st) ← (do
    Lean.addDecl d (forceExpose := true)
    if let .defnDecl dv := d then
      if dv.hints.isAbbrev then
        setReducibleAttribute dv.name
  ).toIO ctx { env }
  return st.env

private partial def replayPrevConst (prev : PrevModule) (visiting : Std.HashSet Name)
    (env : Environment) (c : Name) : IO Environment := do
  if env.contains c || visiting.contains c then
    return env
  let some ci := prev.constMap[c]?
    | return env
  if ci.isUnsafe || ci.isPartial then
    return env
  match ci with
  | .ctorInfo cv =>
    replayPrevConst prev (visiting.insert c) env cv.induct
  | .recInfo rv =>
    let visiting' := visiting.insert c
    rv.all.foldlM (replayPrevConst prev visiting') env
  | .inductInfo iv =>
    let blockNames := iv.all
    let mut visiting' := blockNames.foldl (·.insert ·) visiting
    let mut blockPairs : List (InductiveVal × List ConstructorVal) := []
    for indName in blockNames do
      let some (.inductInfo miv) := prev.constMap[indName]?
        | throw (IO.userError s!"replayPrevConst: missing mutual inductive {indName}")
      visiting' := miv.ctors.foldl (·.insert ·) visiting'
      let mut cs : List ConstructorVal := []
      for cn in miv.ctors do
        let some (.ctorInfo cv) := prev.constMap[cn]?
          | throw (IO.userError s!"replayPrevConst: missing constructor {cn}")
        cs := cs ++ [cv]
      blockPairs := blockPairs ++ [(miv, cs)]
    let mut env := env
    for (miv, cs) in blockPairs do
      for dep in miv.type.getUsedConstants do
        env ← replayPrevConst prev visiting' env dep
      for cv in cs do
        for dep in cv.type.getUsedConstants do
          env ← replayPrevConst prev visiting' env dep
    let types : List InductiveType := blockPairs.map fun (miv, cs) =>
      { name := miv.name
        type := miv.type
        ctors := cs.map fun cv => { name := cv.name, type := cv.type } }
    if !env.contains iv.name then
      env ← addDeclToEnv env (.inductDecl iv.levelParams iv.numParams types false)
    env ← blockNames.foldlM withNestedRecursors env
    for aux in prev.orderedNames do
      if blockNames.any (fun indName => indName != aux && indName.isPrefixOf aux) then
        if !env.contains aux then
          env ← replayPrevConst prev visiting' env aux
    return env
  | .defnInfo v =>
    let visiting' := visiting.insert c
    let mut env := env
    for dep in v.type.getUsedConstants do
      env ← replayPrevConst prev visiting' env dep
    for dep in v.value.getUsedConstants do
      env ← replayPrevConst prev visiting' env dep
    if !env.contains c then
      env ← addDeclToEnv env (.defnDecl v)
    for aux in prev.orderedNames do
      if c != aux && c.isPrefixOf aux && !env.contains aux then
        env ← replayPrevConst prev visiting' env aux
    return env
  | .thmInfo v =>
    let visiting' := visiting.insert c
    let mut env := env
    for dep in v.type.getUsedConstants do
      env ← replayPrevConst prev visiting' env dep
    for dep in v.value.getUsedConstants do
      env ← replayPrevConst prev visiting' env dep
    if env.contains c then return env
    addDeclToEnv env (.thmDecl v)
  | .opaqueInfo v =>
    let visiting' := visiting.insert c
    let mut env := env
    for dep in v.type.getUsedConstants do
      env ← replayPrevConst prev visiting' env dep
    for dep in v.value.getUsedConstants do
      env ← replayPrevConst prev visiting' env dep
    if env.contains c then return env
    addDeclToEnv env (.opaqueDecl v)
  | .axiomInfo v =>
    let visiting' := visiting.insert c
    let mut env := env
    for dep in v.type.getUsedConstants do
      env ← replayPrevConst prev visiting' env dep
    if env.contains c then return env
    addDeclToEnv env (.axiomDecl v)
  | .quotInfo _ =>
    let env ← replayPrevConst prev (visiting.insert c) env ``Eq
    if env.contains c then return env
    addDeclToEnv env .quotDecl

def replayPrevTarget (prev : PrevModule) (env : Environment) (c : Name) : IO Environment :=
  replayPrevConst prev {} env c

end Rsx.FromDedukti.CoqE1
