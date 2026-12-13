import Lean4Lean.Environment
import Lean.Util.FoldConsts

/-! Untrusted lean4export v3.1.0 input adapter for the Lean4Lean 4.14 checker.
Source formats: leanprover/lean4export v3.1.0 and Lean 4.14 Declaration.lean.
Checker entry: digama0/lean4lean 9787817957f50eafb47702f4d23a482f2d6783c2,
Lean4Lean/Environment.lean `Environment.addDecl'`; the adapter does not
invoke `Environment.addDecl` or import `.olean` proof environments. -/

open Lean

namespace Independent.Ndjson

structure Item where
  name : Name
  decl : Option Declaration
  generated : Array ConstantInfo := #[]

structure State where
  names : Array Name := #[.anonymous]
  levels : Array Level := #[.zero]
  exprs : Array Expr := #[]
  items : Array Item := #[]
  axioms : Array Name := #[]

private def field (j : Json) (k : String) : Except String Json :=
  j.getObjVal? k

private def nat (j : Json) (k : String) : Except String Nat := do
  (← field j k).getNat?

private def str (j : Json) (k : String) : Except String String := do
  (← field j k).getStr?

private def bool (j : Json) (k : String) : Except String Bool := do
  fromJson? (← field j k)

private def arr (j : Json) (k : String) : Except String (Array Json) := do
  (← field j k).getArr?

private def nameAt (s : State) (id : Nat) : Except String Name := do
  let some value := s.names[id]? | throw s!"unknown name id {id}"
  return value

private def levelAt (s : State) (id : Nat) : Except String Level := do
  let some value := s.levels[id]? | throw s!"unknown universe id {id}"
  return value

private def exprAt (s : State) (id : Nat) : Except String Expr := do
  let some value := s.exprs[id]? | throw s!"unknown expression id {id}"
  return value

private def namesOf (s : State) (j : Json) : Except String (List Name) := do
  let xs ← j.getArr?
  xs.toList.mapM fun x => do nameAt s (← x.getNat?)

private def levelsOf (s : State) (j : Json) : Except String (List Level) := do
  let xs ← j.getArr?
  xs.toList.mapM fun x => do levelAt s (← x.getNat?)

private def binder (s : String) : Except String BinderInfo :=
  match s with
  | "default" => pure .default
  | "implicit" => pure .implicit
  | "strictImplicit" => pure .strictImplicit
  | "instImplicit" => pure .instImplicit
  | _ => throw s!"unsupported binder {s}"

private def internName (s : State) (j : Json) : Except String State := do
  let id ← nat j "in"
  if id != s.names.size then throw s!"name index mismatch {id}"
  let name ← if let .ok v := field j "str" then
    pure <| Name.str (← nameAt s (← nat v "pre")) (← str v "str")
  else if let .ok v := field j "num" then
    pure <| Name.num (← nameAt s (← nat v "pre")) (← nat v "i")
  else throw "unknown name constructor"
  return {s with names := s.names.push name}

private def internLevel (s : State) (j : Json) : Except String State := do
  let id ← nat j "il"
  if id != s.levels.size then throw s!"universe index mismatch {id}"
  let level ← if let .ok v := field j "param" then
    pure <| Level.param (← nameAt s (← v.getNat?))
  else if let .ok v := field j "succ" then
    pure <| Level.succ (← levelAt s (← v.getNat?))
  else if let .ok v := field j "max" then
    let xs ← v.getArr?
    if xs.size != 2 then throw "max requires two levels"
    pure <| Level.max (← levelAt s (← xs[0]!.getNat?)) (← levelAt s (← xs[1]!.getNat?))
  else if let .ok v := field j "imax" then
    let xs ← v.getArr?
    if xs.size != 2 then throw "imax requires two levels"
    pure <| Level.imax (← levelAt s (← xs[0]!.getNat?)) (← levelAt s (← xs[1]!.getNat?))
  else throw "unknown universe constructor"
  return {s with levels := s.levels.push level}

private def internExpr (s : State) (j : Json) : Except String State := do
  let id ← nat j "ie"
  if id != s.exprs.size then throw s!"expression index mismatch {id}"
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
    let some n := (← v.getStr?).toNat? | throw "invalid natural literal"
    pure <| Expr.lit (.natVal n)
  else if let .ok v := field j "strVal" then
    pure <| Expr.lit (.strVal (← v.getStr?))
  else if let .ok v := field j "mdata" then
    let data ← field v "data"
    if data != Json.mkObj [] then throw "unsupported nonempty expression metadata"
    pure <| Expr.mdata {} (← exprAt s (← nat v "expr"))
  else throw "unknown expression constructor"
  return {s with exprs := s.exprs.push e}

private def common (s : State) (j : Json) : Except String ConstantVal := do
  let name ← nameAt s (← nat j "name")
  let levelParams ← namesOf s (← field j "levelParams")
  let typ ← exprAt s (← nat j "type")
  return { name, levelParams, type := typ }

private def hints (j : Json) : Except String ReducibilityHints := do
  if let .ok n := field j "regular" then
    let value ← n.getNat?
    if value > 4294967295 then throw "reducibility hint overflow"
    return .regular value.toUInt32
  match ← j.getStr? with
  | "opaque" => return .opaque
  | "abbrev" => return .abbrev
  | _ => throw "invalid reducibility hint"

private def safety (j : Json) : Except String DefinitionSafety := do
  match ← j.getStr? with
  | "safe" => return .safe
  | "unsafe" => return .unsafe
  | "partial" => return .partial
  | _ => throw "invalid definition safety"

private def quotKind (j : Json) : Except String QuotKind := do
  match ← j.getStr? with
  | "type" => return .type
  | "ctor" => return .ctor
  | "lift" => return .lift
  | "ind" => return .ind
  | _ => throw "invalid quotient kind"

private def readSimple (s : State) (key : String) (v : Json) : Except String Item := do
  let base ← common s v
  if key == "quot" then
    let kind ← quotKind (← field v "kind")
    let expected := ConstantInfo.quotInfo {base with kind}
    let decl := match kind with
      | .type => if base.name == ``Quot then some Declaration.quotDecl else none
      | _ => none
    return {name := base.name, decl, generated := #[expected]}
  let decoded : Except String Declaration := match key with
    | "axiom" => do
      let isUnsafe ← bool v "isUnsafe"
      return Declaration.axiomDecl {base with isUnsafe}
    | "def" => do
      let value ← exprAt s (← nat v "value")
      let hints ← hints (← field v "hints")
      let safety ← safety (← field v "safety")
      let all ← namesOf s (← field v "all")
      return Declaration.defnDecl {base with value, hints, safety, all}
    | "thm" => do
      let value ← exprAt s (← nat v "value")
      let all ← namesOf s (← field v "all")
      return Declaration.thmDecl {base with value, all}
    | "opaque" => do
      let value ← exprAt s (← nat v "value")
      let isUnsafe ← bool v "isUnsafe"
      let all ← namesOf s (← field v "all")
      return Declaration.opaqueDecl {base with value, isUnsafe, all}
    | _ => throw s!"unknown declaration kind {key}"
  let decl ← decoded
  return {name := base.name, decl := some decl}

private def readGroup (s : State) (j : Json) : Except String Item := do
  let types ← (← arr j "types").toList.mapM fun v => do
    let base ← common s v
    let numParams ← nat v "numParams"
    let numIndices ← nat v "numIndices"
    let all ← namesOf s (← field v "all")
    let ctors ← namesOf s (← field v "ctors")
    let numNested ← nat v "numNested"
    let isRec ← bool v "isRec"
    let isUnsafe ← bool v "isUnsafe"
    let isReflexive ← bool v "isReflexive"
    return ConstantInfo.inductInfo
      {base with numParams, numIndices, all, ctors, numNested, isRec, isUnsafe, isReflexive}
  let ctors ← (← arr j "ctors").toList.mapM fun v => do
    let base ← common s v
    let induct ← nameAt s (← nat v "induct")
    let cidx ← nat v "cidx"
    let numParams ← nat v "numParams"
    let numFields ← nat v "numFields"
    let isUnsafe ← bool v "isUnsafe"
    return ConstantInfo.ctorInfo
      {base with induct, cidx, numParams, numFields, isUnsafe}
  let recs ← (← arr j "recs").toList.mapM fun v => do
    let base ← common s v
    let rules : List RecursorRule ← (← arr v "rules").toList.mapM fun r => do
      let ctor ← nameAt s (← nat r "ctor")
      let nfields ← nat r "nfields"
      let rhs ← exprAt s (← nat r "rhs")
      return {ctor, nfields, rhs}
    let all ← namesOf s (← field v "all")
    let numParams ← nat v "numParams"
    let numIndices ← nat v "numIndices"
    let numMotives ← nat v "numMotives"
    let numMinors ← nat v "numMinors"
    let k ← bool v "k"
    let isUnsafe ← bool v "isUnsafe"
    return ConstantInfo.recInfo
      {base with all, numParams, numIndices, numMotives, numMinors, rules, k, isUnsafe}
  let .inductInfo first :: _ := types | throw "empty inductive group"
  if first.isUnsafe then throw "unsafe inductive group"
  for ci in types do
    let .inductInfo info := ci | throw "bad inductive group type"
    if info.numParams != first.numParams || info.levelParams != first.levelParams ||
        info.all != first.all then throw "inconsistent inductive group"
  let inductiveTypes ← types.mapM fun ci => do
    let .inductInfo info := ci | throw "bad inductive group type"
    let constructors ← info.ctors.mapM fun name => do
      let some (.ctorInfo ctor) := ctors.find? fun c => c.name == name
        | throw s!"missing constructor {name}"
      return {name := ctor.name, type := ctor.type : Constructor}
    return {name := info.name, type := info.type, ctors := constructors : InductiveType}
  let decl := Declaration.inductDecl first.levelParams first.numParams inductiveTypes false
  let generated := (types ++ ctors ++ recs).toArray
  return {name := first.name, decl := some decl, generated}

private def parseMeta (j : Json) : Except String Unit := do
  let l ← field j "lean"
  let f ← field j "format"
  let e ← field j "exporter"
  let exporterName ← str e "name"
  let exporterVersion ← str e "version"
  let supportedExporter :=
    (exporterName == "lean4export" && exporterVersion == "3.1.0") ||
    (exporterName == "residua-liexport+LiexportToJson" && exporterVersion == "1") ||
    (exporterName == "residua-liexport+OriginalNdjson" &&
      (exporterVersion == "1" || exporterVersion == "1.1"))
  if (← str l "version") != "4.14.0" ||
      (← str l "githash") != "410fab7284703f41660ca2454218dcca9b2ec896" ||
      (← str f "version") != "3.1.0" ||
      !supportedExporter then
    throw "unsupported export metadata"

private def ingest (s : State) (j : Json) : Except String State := do
  if (field j "in").isOk then return ← internName s j
  if (field j "il").isOk then return ← internLevel s j
  if (field j "ie").isOk then return ← internExpr s j
  let item ← if let .ok group := field j "inductive" then
    readGroup s group
  else
    let mut found : Option (String × Json) := none
    for key in ["axiom", "def", "thm", "opaque", "quot"] do
      if let .ok value := field j key then
        if found.isSome then throw "multiple declaration keys"
        found := some (key, value)
    let some (key, value) := found | throw "unknown export record"
    readSimple s key value
  let axioms := if let some (.axiomDecl _) := item.decl then s.axioms.push item.name else s.axioms
  if s.items.any (fun old => old.name == item.name) then throw s!"duplicate declaration {item.name}"
  return {s with items := s.items.push item, axioms}

private def parse (raw : String) : Except String State := do
  let lines := raw.splitOn "\n"
  if lines.getLast? != some "" then throw "export requires final LF"
  let some first := lines.head? | throw "missing export metadata"
  parseMeta (← field (← Json.parse first) "meta")
  let mut s : State := {}
  for line in lines.drop 1 |>.dropLast do
    s ← ingest s (← Json.parse line)
  if s.items.isEmpty then throw "export contains no declarations"
  for name in s.axioms do
    if name != ``propext && name != ``Quot.sound then
      throw s!"unapproved axiom {name}"
  return s

private def equalGenerated (a b : ConstantInfo) : Bool :=
  match a, b with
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

private def usedConstants (item : Item) : NameSet :=
  match item.decl with
  | some d =>
    d.foldExprM (m := Id)
      (fun used e => e.foldConsts used fun name names => names.insert name) {}
  | none =>
    item.generated.foldl
      (fun used ci => ci.type.foldConsts used fun name names => names.insert name) {}

private partial def scheduleItem (s : State) (owners : Std.HashMap Name Nat)
    (i : Nat) (active done : NameSet) (order : Array Nat) :
    Except String (NameSet × Array Nat) := do
  let some item := s.items[i]? | throw s!"unknown declaration ordinal {i}"
  if done.contains item.name then return (done, order)
  if active.contains item.name then throw s!"declaration cycle at {item.name}"
  let active := active.insert item.name
  let mut deps := usedConstants item
  if item.name == ``String then deps := deps.insert ``Char.ofNat
  let mut done := done
  let mut order := order
  for name in deps do
    if let some owner := owners[name]? then
      if owner != i then
        let result ← scheduleItem s owners owner active done order
        done := result.1
        order := result.2
  return (done.insert item.name, order.push i)

private def schedule (s : State) : Except String (Array Nat) := do
  let mut owners : Std.HashMap Name Nat := {}
  for i in [:s.items.size] do
    let some item := s.items[i]? | throw s!"unknown declaration ordinal {i}"
    if owners.contains item.name then throw s!"duplicate declaration owner {item.name}"
    owners := owners.insert item.name i
    for generated in item.generated do
      if let some owner := owners[generated.name]? then
        if owner != i then throw s!"duplicate generated owner {generated.name}"
      owners := owners.insert generated.name i
  let mut done : NameSet := {}
  let mut order := #[]
  for i in [:s.items.size] do
    let result ← scheduleItem s owners i {} done order
    done := result.1
    order := result.2
  if order.size != s.items.size then throw "declaration schedule incomplete"
  return order

private def refusalKind : KernelException → String
  | .unknownConstant _ name => s!"unknownConstant:{name}"
  | .alreadyDeclared _ name => s!"alreadyDeclared:{name}"
  | .declTypeMismatch .. => "declTypeMismatch"
  | .declHasMVars .. => "declHasMVars"
  | .declHasFVars .. => "declHasFVars"
  | .funExpected .. => "funExpected"
  | .typeExpected .. => "typeExpected"
  | .letTypeMismatch .. => "letTypeMismatch"
  | .exprTypeMismatch .. => "exprTypeMismatch"
  | .appTypeMismatch .. => "appTypeMismatch"
  | .invalidProj .. => "invalidProj"
  | .thmTypeIsNotProp .. => "thmTypeIsNotProp"
  | .other _ => "other"
  | .deterministicTimeout => "deterministicTimeout"
  | .excessiveMemory => "excessiveMemory"
  | .deepRecursion => "deepRecursion"
  | .interrupted => "interrupted"

private def check (s : State) (onAccepted : Option (Environment → NameSet → IO Unit)) :
    IO UInt32 := do
  let result := schedule s
  if let .error error := result then
    IO.eprintln s!"adapter_refused {error}"
  let .ok order := result | return 2
  let mut env := (← mkEmptyEnvironment).setMainModule `IndependentExport
  for i in order do
    let some item := s.items[i]? | do
      IO.eprintln s!"adapter_refused unknown declaration ordinal {i}"
      return 2
    if let some decl := item.decl then
      match env.addDecl' decl true with
      | .error error =>
        IO.eprintln s!"lean4lean_refused ordinal={i} name={item.name} kind={refusalKind error}"
        return 1
      | .ok next => env := next
    for expected in item.generated do
      match env.find? expected.name with
      | some actual =>
        if !equalGenerated actual expected then
          IO.eprintln s!"lean4lean_generated_mismatch name={expected.name}"
          return 1
      | none =>
        IO.eprintln s!"lean4lean_generated_missing name={expected.name}"
        return 1
  if let some consume := onAccepted then
    let names := s.items.foldl (init := ({} : NameSet)) fun names item =>
      item.generated.foldl (fun names info => names.insert info.name) (names.insert item.name)
    consume env names
  IO.println s!"lean4lean_checked records={s.items.size} names={s.names.size} levels={s.levels.size} expressions={s.exprs.size} axioms={s.axioms.toList}"
  return 0

private def runCore (input : String) (onAccepted : Option (Environment → NameSet → IO Unit)) :
    IO UInt32 := do
  let raw ← IO.FS.readFile input
  match parse raw with
  | .error error =>
    IO.eprintln s!"adapter_refused {error}"
    return 2
  | .ok state => check state onAccepted

def run (input : String) : IO UInt32 :=
  runCore input none

/-- Pass the resulting environment and the input names to `onAccepted` after
every declaration and generated member has been checked. -/
def runWithAccepted (input : String) (onAccepted : Environment → NameSet → IO Unit) : IO UInt32 :=
  runCore input (some onAccepted)

end Independent.Ndjson

def main (args : List String) : IO UInt32 :=
  match args with
  | [input] => Independent.Ndjson.run input
  | _ => do
    IO.eprintln "usage: Lean4LeanNdjson.lean INPUT.ndjson"
    return 2
