-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f via producer
import R15AdmissionTokens
import Lean
import EsmetaIRCorpus
import EsmetaIRCorpus.Chunk002
import EsmetaIRCorpus.Chunk006
import EsmetaIRCorpus.Chunk007
import EsmetaIRCorpus.Chunk019
import EsmetaIRCorpus.Chunk022
import EsmetaIRCorpus.Chunk028

open EsmetaIR

set_option maxHeartbeats 400000

private def baseline : List Func :=
  [corpusFunc_666, corpusFunc_738, corpusFunc_1915, corpusFunc_2216, corpusFunc_2230, corpusFunc_2820]

private def comparisons : List Func :=
  [corpusFunc_287, corpusFunc_290, corpusFunc_2224, corpusFunc_2231]

private def arithmetic : List Func :=
  [corpusFunc_281, corpusFunc_283, corpusFunc_289, corpusFunc_291, corpusFunc_293,
   corpusFunc_294, corpusFunc_296, corpusFunc_2223, corpusFunc_2228, corpusFunc_2235]

private def candidates : List Func := baseline ++ comparisons ++ arithmetic

private def declaredWithoutSorry (name : Lean.Name) : Lean.CoreM Bool := do
  let some (.defnInfo _) := (← Lean.getEnv).find? name | return false
  return !(← Lean.collectAxioms name).contains ``sorryAx

run_cmd Lean.Elab.Command.liftCoreM do
  unless ← declaredWithoutSorry ``candidates do
    throwError "admission candidates depend on sorryAx"
  let env ← Lean.getEnv
  let scratch := `R15AdmissionMutant.hidden
  let alias := `R15AdmissionMutant.alias
  let type := Lean.mkConst ``Bool
  let badValue := Lean.mkApp2 (Lean.mkConst ``sorryAx [.succ .zero]) type (Lean.mkConst ``Bool.false)
  try
    Lean.addDecl <| .defnDecl {
      name := scratch, levelParams := [], type, value := badValue, hints := .opaque, safety := .safe }
    Lean.addDecl <| .defnDecl {
      name := alias, levelParams := [], type, value := Lean.mkConst scratch, hints := .opaque, safety := .safe }
    if ← declaredWithoutSorry alias then throwError "admission accepted a transitive sorryAx"
  finally
    Lean.setEnv env

private structure Probe where
  site : Nat
  kind : String
  label : String
  expected : Bool
  ast : Option Lean.Json := none
  deriving Lean.FromJson

private def lexicalSdoOp (op : String) : Bool :=
  ["SV", "TRV", "StringValue", "IdentifierCodePoints", "MV", "NumericValue",
    "TV", "BodyText", "FlagText", "Contains"].contains op

private partial def lexicalSdoSites : Inst → Nat
  | .seq insts => insts.foldl (fun count inst => count + lexicalSdoSites inst) 0
  | .if_ _ then_ else_ _ => lexicalSdoSites then_ + lexicalSdoSites else_
  | .while_ _ body => lexicalSdoSites body
  | .sdoCall _ base op _ =>
    match base with
    | .clo _ _ | .cont _ => 0
    | _ => if lexicalSdoOp op then 1 else 0
  | _ => 0

private structure CaptureTypeEntry where
  name : String
  type : String
  provenance : String
  deriving Lean.FromJson

private structure CaptureInterfaceEntry where
  name : String
  type : String
  deriving Lean.FromJson

private structure CaptureSite where
  creator : String
  kind : String
  continuationSlot : String
  instructionHash : String
  instruction : Lean.Json
  deriving Lean.FromJson

private structure CaptureReceipt where
  target : String
  creator : String
  kind : String
  instructionHash : String
  continuationSlot : String
  captures : List CaptureTypeEntry
  interface : List CaptureInterfaceEntry
  deriving Lean.FromJson

private structure SlotResolution where
  base : String
  slot : String
  targets : List String
  deriving Lean.FromJson

private structure EnumSeedCase where
  element : String
  order : String
  expected : Bool
  deriving Lean.FromJson

private structure ResolveExportCase where
  exports : List String
  query : String
  provided : Bool
  hit : Bool
  deriving Lean.FromJson

private structure SyntheticSetCase where
  fixture : String
  updated : Bool
  deriving Lean.FromJson

private structure ByteListCase where
  op : String
  left : List Nat
  right : List Nat
  result : Lean.Json
  deriving Lean.FromJson

private structure HostEntryCase where
  fixture : String
  result : String
  deriving Lean.FromJson

private structure ParenthesizedParse where
  source : String
  params : List Bool
  ast : Lean.Json
  deriving Lean.FromJson

private structure ParenthesizedDefinitionCase where
  fixture : String
  receiver : Lean.Json
  parses : List ParenthesizedParse
  result : Lean.Json
  deriving Lean.FromJson

private structure SyntaxBooleanCase where
  fixture : String
  receiver : Lean.Json
  result : Bool
  deriving Lean.FromJson

private structure ArrowExpressionCase where
  fixture : String
  receiver : Lean.Json
  source : String
  params : List Bool
  parsed : Option Lean.Json
  result : Option Bool
  deriving Lean.FromJson

private structure IdentifierStringValueCase where
  fixture : String
  receiver : Lean.Json
  result : String
  deriving Lean.FromJson

private structure ChildListCase (α : Type) where
  fixture : String
  receiver : Lean.Json
  result : List α
  allocations : Nat
  callees : List String
  deriving Lean.FromJson

private structure Row where
  name : String
  sourceSha : String
  reached : Bool
  returned : Bool
  returnTyUsable : Bool := false
  returnStructural : Option Bool := none
  errors : Nat
  siteCount : Nat
  probes : List Probe
  tokens : String
  deps : List String
  resolvedDeps : List String
  unresolved : Bool
  hostBoundary : Bool
  lexicalSdoCount : Nat := 0
  literalBool : Option Bool := none
  literalEnum : Option String := none
  codeUnitMath : Option Nat := none
  quantifierBounds : Option (List String) := none
  scalarLiteral : Option String := none
  constantList : Option (List (List Nat)) := none
  astField : Option (List Lean.Json) := none
  captureRequired : Bool := false
  captureSite : Option CaptureSite := none
  captureReceipt : Option CaptureReceipt := none
  slotResolutions : List SlotResolution := []
  enumSeedTypes : Option (List String) := none
  enumSeedCases : Option (List EnumSeedCase) := none
  resolveExportCases : Option (List ResolveExportCase) := none
  syntheticSetCases : Option (List SyntheticSetCase) := none
  syntheticLinkCases : Option (List SyntheticSetCase) := none
  byteListCases : Option (List ByteListCase) := none
  hostEntryCases : Option (List HostEntryCase) := none
  parenthesizedDefinitionCases : Option (List ParenthesizedDefinitionCase) := none
  containsArgumentsCases : Option (List SyntaxBooleanCase) := none
  mayContainStringsCases : Option (List SyntaxBooleanCase) := none
  mayContainStringsSites : Option (List (List String)) := none
  importsBoundNamesCases : Option (List (ChildListCase String)) := none
  importsBoundNamesSites : Option (List (List String)) := none
  topLevelLexicalCases : Option (List (ChildListCase Lean.Json)) := none
  topLevelLexicalSites : Option (List (List String)) := none
  classPrivateBoundIdentifiersCases : Option (List (ChildListCase String)) := none
  classPrivateBoundIdentifiersSites : Option (List (List String)) := none
  bindingExpressionCases : Option (List SyntaxBooleanCase) := none
  bindingExpressionSites : Option (List (List String)) := none
  arrowExpressionCases : Option (List ArrowExpressionCase) := none
  arrowExpressionCallees : Option (List String) := none
  privateBoundIdentifiersGrammar : Option Lean.Json := none
  privateBoundIdentifiersCases : Option (List IdentifierStringValueCase) := none
  identifierStringValueGrammar : Option Lean.Json := none
  identifierStringValueCases : Option (List IdentifierStringValueCase) := none
  deriving Lean.FromJson

private structure Inputs where
  probeKeys : List String
  rows : List Row
  deriving Lean.FromJson

private def directRecordSite? (func : Func) : Option (String × Expr) := do
  let .seq (first :: _) := func.body | none
  let expression ← match first with
    | .assert expression => some expression
    | .if_ (.unary .not expression) _ _ _ => some expression
    | _ => none
  let .typeCheck (.ref (.var (.name localName))) _ := expression | none
  return (localName, expression)

private def fixtureValue (p : Probe) : Except String Expr :=
  match p.kind, p.label with
  | "record", name => .ok (.record name [])
  | "value", "boolean" => .ok (.bool true)
  | "value", "number" => .ok (.number 0.0)
  | "value", "undefined" => .ok .undef
  | "value", "bigint" => .ok (.bigint 0)
  | "value", "string" => .ok (.str "")
  | "value", "null" => .ok .null
  | "value", "unresolvable" => .ok (.enum "unresolvable")
  | _, _ => .error "site-coverage"

private def checkProbeOutcome (candidates : List Func) (localName : String) (site fixture : Expr)
    (expected : Bool) (initial : IrState := IrState.empty) : Except String Unit := do
  let program := { Program.empty with funcs := candidates }
  let .ok (value, st) := evalExpr program 200 initial fixture | .error "site-result"
  let .ok (.bool result, _) := evalExpr program 200 (st.assignLocal localName value) site
    | .error "site-result"
  unless result == expected do throw "site-result"

private def checkOutcome (candidates : List Func) (localName : String) (site : Expr)
    (p : Probe) : Except String Unit := do
  checkProbeOutcome candidates localName site (← fixtureValue p) p.expected

private def irCanon : IrType → String
  | .surface name => name
  | .esmeta _ name => name

private def arrayBufferDataSite? (func : Func) : Option (String × Expr) := do
  let .seq (.if_ site _ _ _ :: _) := func.body | none
  let .typeCheck (.ref (.field (.var (.name localName)) (.str "ArrayBufferData"))) ty := site | none
  guard (irCanon ty == irCanon corpusType_154)
  return (localName, site)

private def arrayBufferDataFixtures : List (String × Expr) :=
  [("shared", .record "SharedArrayBuffer" [("ArrayBufferData", .record "SharedDataBlock" [])]),
   ("ordinary", .record "ArrayBuffer" [("ArrayBufferData", .list [])]),
   ("detached", .record "ArrayBuffer" [("ArrayBufferData", .null)])]

private def checkArrayBufferData (candidates : List Func) (func : Func) (row : Row) : Except String Nat := do
  let some (localName, site) := arrayBufferDataSite? func | .error "site-coverage"
  unless row.siteCount == 1 && row.probes.all (fun p => p.site == 0 && p.kind == "array-buffer-data") &&
      row.probes.map (·.label) == arrayBufferDataFixtures.map (·.1) do
    throw "site-coverage"
  for (probe, (_, fixture)) in row.probes.zip arrayBufferDataFixtures do
    checkProbeOutcome candidates localName site fixture probe.expected
  return row.probes.length

private def referenceFieldSite? (func : Func) (position : Nat) (field : String)
    (expectedType : IrType) : Option (String × Expr) := do
  let .seq body := func.body | none
  let some (.if_ site _ _ _) := body[position]? | none
  let .typeCheck (.ref (.field (.var (.name localName)) (.str actualField))) ty := site | none
  guard (actualField == field && irCanon ty == irCanon expectedType)
  return (localName, site)

private def referenceFixture (field : String) (value : Expr) : Expr :=
  if field == "Base" then
    .record "ReferenceRecord" [("Base", value), ("ReferencedName", .str "key")]
  else
    .record "ReferenceRecord" [("Base", .str "base"), ("ReferencedName", value)]

private def checkReferenceField (candidates : List Func) (probeKeys : List String) (func : Func)
    (row : Row) (position : Nat) (field : String) (expectedType : IrType) : Except String Nat := do
  let some (localName, site) := referenceFieldSite? func position field expectedType
    | .error "site-coverage"
  let keys := probeKeys ++ ["value:bigint", "value:string", "value:null"] ++
    (if field == "Base" then ["value:unresolvable"] else [])
  unless row.siteCount == 1 && row.probes.all (·.site == 0) &&
      row.probes.map (fun p => s!"{p.kind}:{p.label}") == keys do
    throw "site-coverage"
  for probe in row.probes do
    let fixture := referenceFixture field (← fixtureValue probe)
    checkProbeOutcome candidates localName site fixture probe.expected
  return row.probes.length

private def sameIrType (left right : IrType) : Bool :=
  irCanon left == irCanon right

private def sameVar : Var → Var → Bool
  | .global left, .global right => left == right
  | .name left, .name right => left == right
  | .temp left, .temp right => left == right
  | _, _ => false

private def bindingName : Var → String
  | .global name => name
  | .name name => name
  | .temp index => s!"%{index}"

/-- A ReturnIfAbrupt or completion-wrapper check is a type check of one local or temp. -/
private def completionVar? (expr : Expr) (ty : IrType) : Option Var :=
  match expr with
  | .typeCheck (.ref (.var var_)) got =>
    if sameIrType got ty then some var_ else none
  | _ => none

mutual
private partial def refHasTypeCheck : Ref → Bool
  | .var _ => false
  | .field ref expr => refHasTypeCheck ref || exprHasTypeCheck expr

private partial def copHasTypeCheck : COp → Bool
  | .toStr (some expr) => exprHasTypeCheck expr
  | _ => false

private partial def exprHasTypeCheck : Expr → Bool
  | .parse left right => exprHasTypeCheck left || exprHasTypeCheck right
  | .grammarSymbol _ _ => false
  | .sourceText expr => exprHasTypeCheck expr
  | .yet _ => false
  | .contains left right => exprHasTypeCheck left || exprHasTypeCheck right
  | .substring left right extra =>
    exprHasTypeCheck left || exprHasTypeCheck right ||
      match extra with
      | some expr => exprHasTypeCheck expr
      | none => false
  | .trim expr _ => exprHasTypeCheck expr
  | .ref ref => refHasTypeCheck ref
  | .unary _ expr => exprHasTypeCheck expr
  | .binary _ left right => exprHasTypeCheck left || exprHasTypeCheck right
  | .variadic _ exprs => exprs.any exprHasTypeCheck
  | .mathOp _ exprs => exprs.any exprHasTypeCheck
  | .convert op expr => copHasTypeCheck op || exprHasTypeCheck expr
  | .exists ref => refHasTypeCheck ref
  | .typeOf expr => exprHasTypeCheck expr
  | .instanceOf left right => exprHasTypeCheck left || exprHasTypeCheck right
  | .typeCheck _ _ => true
  | .sizeOf expr => exprHasTypeCheck expr
  | .clo _ _ => false
  | .cont _ => false
  | .debug expr => exprHasTypeCheck expr
  | .random => false
  | .syntactic _ _ _ exprs =>
    exprs.any fun expr =>
      match expr with
      | some inner => exprHasTypeCheck inner
      | none => false
  | .lexical _ expr => exprHasTypeCheck expr
  | .record _ fields => fields.any fun field => exprHasTypeCheck field.2
  | .map _ _ pairs => pairs.any fun pair => exprHasTypeCheck pair.1 || exprHasTypeCheck pair.2
  | .list exprs => exprs.any exprHasTypeCheck
  | .copy expr => exprHasTypeCheck expr
  | .keys expr _ => exprHasTypeCheck expr
  | .math _ => false
  | .infinity _ => false
  | .number _ => false
  | .bigint _ => false
  | .str _ => false
  | .bool _ => false
  | .undef => false
  | .null => false
  | .enum _ => false
  | .codeUnit _ => false
end

private def refExprs : Ref → List Expr
  | .var _ => []
  | .field ref expr => refExprs ref ++ [expr]

private def instExprs : Inst → List Expr
  | .expr expr => [expr]
  | .let_ _ expr => [expr]
  | .assign ref expr => refExprs ref ++ [expr]
  | .expand ref expr => refExprs ref ++ [expr]
  | .delete ref expr => refExprs ref ++ [expr]
  | .push left right _ => [left, right]
  | .pop _ expr _ => [expr]
  | .return_ expr => [expr]
  | .assert expr => [expr]
  | .print expr => [expr]
  | .nop => []
  | .seq _ => []
  | .if_ cond _ _ _ => [cond]
  | .while_ cond _ => [cond]
  | .call _ func args => func :: args
  | .sdoCall _ base _ args => base :: args

private def sameRef (var_ : Var) (expr : Expr) : Bool :=
  match expr with
  | .ref (.var other) => sameVar var_ other
  | _ => false

private def returnsSame (var_ : Var) (inst : Inst) : Bool :=
  match inst with
  | .return_ expr => sameRef var_ expr
  | _ => false

private def unwrapsValue (var_ : Var) (inst : Inst) : Bool :=
  match inst with
  | .assign (.var target) (.ref (.field (.var source) (.str "Value"))) =>
    sameVar var_ target && sameVar var_ source
  | _ => false

/-- `?` expands to assert Completion, then if Abrupt return else unwrap or return. -/
private def abruptPair? (first second : Inst) : Option (List (String × Expr)) :=
  match first, second with
  | .assert asserted, .if_ cond then_ else_ _ =>
    match completionVar? asserted corpusType_4, completionVar? cond corpusType_5 with
    | some left, some right =>
      if sameVar left right && returnsSame left then_ &&
          (returnsSame left else_ || unwrapsValue left else_) then
        some [(bindingName left, asserted), (bindingName left, cond)]
      else
        none
    | _, _ => none
  | _, _ => none

/-- `!` expands to assert Normal, then assign the Value field. -/
private def normalPair? (first second : Inst) : Option (List (String × Expr)) :=
  match first, second with
  | .assert asserted, next =>
    match completionVar? asserted corpusType_6 with
    | some var_ =>
      if unwrapsValue var_ next then some [(bindingName var_, asserted)] else none
    | none => none
  | _, _ => none

/-- The call-result wrapper is `if (typeCheck temp Completion) return temp else seq []`. -/
private def wrapper? (inst : Inst) : Option (List (String × Expr)) :=
  match inst with
  | .if_ cond (.return_ returned) (.seq []) _ =>
    match completionVar? cond corpusType_4 with
    | some var_ =>
      if sameRef var_ returned then some [(bindingName var_, cond)] else none
    | none => none
  | _ => none

mutual
private partial def seqSites : List Inst → Option (List (String × Expr))
  | [] => some []
  | first :: rest =>
    match rest with
    | second :: tail =>
      match abruptPair? first second with
      | some sites =>
        match seqSites tail with
        | some more => some (sites ++ more)
        | none => none
      | none =>
        match normalPair? first second with
        | some sites =>
          match seqSites tail with
          | some more => some (sites ++ more)
          | none => none
        | none =>
          match completionSites? first with
          | some here =>
            match seqSites rest with
            | some more => some (here ++ more)
            | none => none
          | none => none
    | [] => completionSites? first

private partial def completionSites? : Inst → Option (List (String × Expr))
  | .seq insts => seqSites insts
  | inst =>
    match wrapper? inst with
    | some sites => some sites
    | none => childSites inst

private partial def childSites : Inst → Option (List (String × Expr))
  | .seq insts => seqSites insts
  | .if_ cond then_ else_ _ =>
    if exprHasTypeCheck cond then none
    else
      match completionSites? then_, completionSites? else_ with
      | some left, some right => some (left ++ right)
      | _, _ => none
  | .while_ cond body =>
    if exprHasTypeCheck cond then none else completionSites? body
  | inst =>
    if (instExprs inst).any exprHasTypeCheck then none else some []
end


mutual
private partial def refAllTypeSites : Ref → List (String × Expr)
  | .var _ => []
  | .field ref expr => refAllTypeSites ref ++ exprAllTypeSites expr

private partial def copAllTypeSites : COp → List (String × Expr)
  | .toStr (some expr) => exprAllTypeSites expr
  | _ => []

private partial def exprAllTypeSites : Expr → List (String × Expr)
  | .parse left right => exprAllTypeSites left ++ exprAllTypeSites right
  | .grammarSymbol _ _ => []
  | .sourceText expr => exprAllTypeSites expr
  | .yet _ => []
  | .contains left right => exprAllTypeSites left ++ exprAllTypeSites right
  | .substring left right extra =>
    exprAllTypeSites left ++ exprAllTypeSites right ++
      (match extra with
       | some expr => exprAllTypeSites expr
       | none => [])
  | .trim expr _ => exprAllTypeSites expr
  | .ref ref => refAllTypeSites ref
  | .unary _ expr => exprAllTypeSites expr
  | .binary _ left right => exprAllTypeSites left ++ exprAllTypeSites right
  | .variadic _ exprs => exprs.flatMap exprAllTypeSites
  | .mathOp _ exprs => exprs.flatMap exprAllTypeSites
  | .convert op expr => copAllTypeSites op ++ exprAllTypeSites expr
  | .exists ref => refAllTypeSites ref
  | .typeOf expr => exprAllTypeSites expr
  | .instanceOf left right => exprAllTypeSites left ++ exprAllTypeSites right
  | .typeCheck base ty =>
    let here :=
      match base with
      | .ref (.var var_) => [(bindingName var_, Expr.typeCheck base ty)]
      | _ => [("", Expr.typeCheck base ty)]
    here ++ exprAllTypeSites base
  | .sizeOf expr => exprAllTypeSites expr
  | .clo _ _ => []
  | .cont _ => []
  | .debug expr => exprAllTypeSites expr
  | .random => []
  | .syntactic _ _ _ exprs =>
    exprs.flatMap fun item =>
      match item with
      | some expr => exprAllTypeSites expr
      | none => []
  | .lexical _ expr => exprAllTypeSites expr
  | .record _ fields => fields.flatMap fun field => exprAllTypeSites field.2
  | .map _ _ pairs => pairs.flatMap fun pair => exprAllTypeSites pair.1 ++ exprAllTypeSites pair.2
  | .list exprs => exprs.flatMap exprAllTypeSites
  | .copy expr => exprAllTypeSites expr
  | .keys expr _ => exprAllTypeSites expr
  | .math _ => []
  | .infinity _ => []
  | .number _ => []
  | .bigint _ => []
  | .str _ => []
  | .bool _ => []
  | .undef => []
  | .null => []
  | .enum _ => []
  | .codeUnit _ => []
end

private partial def instAllTypeSites : Inst → List (String × Expr)
  | .expr expr => exprAllTypeSites expr
  | .let_ _ expr => exprAllTypeSites expr
  | .assign ref expr => refAllTypeSites ref ++ exprAllTypeSites expr
  | .expand ref expr => refAllTypeSites ref ++ exprAllTypeSites expr
  | .delete ref expr => refAllTypeSites ref ++ exprAllTypeSites expr
  | .push left right _ => exprAllTypeSites left ++ exprAllTypeSites right
  | .pop _ expr _ => exprAllTypeSites expr
  | .return_ expr => exprAllTypeSites expr
  | .assert expr => exprAllTypeSites expr
  | .print expr => exprAllTypeSites expr
  | .nop => []
  | .seq insts => insts.flatMap instAllTypeSites
  | .if_ cond then_ else_ _ =>
    exprAllTypeSites cond ++ instAllTypeSites then_ ++ instAllTypeSites else_
  | .while_ cond body => exprAllTypeSites cond ++ instAllTypeSites body
  | .call _ func args => exprAllTypeSites func ++ args.flatMap exprAllTypeSites
  | .sdoCall _ base _ args => exprAllTypeSites base ++ args.flatMap exprAllTypeSites

mutual
private partial def refHasYet : Ref → Bool
  | .var _ => false
  | .field ref expr => refHasYet ref || exprHasYet expr

private partial def copHasYet : COp → Bool
  | .toStr (some expr) => exprHasYet expr
  | _ => false

private partial def exprHasYet : Expr → Bool
  | .parse left right => exprHasYet left || exprHasYet right
  | .grammarSymbol _ _ => false
  | .sourceText expr => exprHasYet expr
  | .yet _ => true
  | .contains left right => exprHasYet left || exprHasYet right
  | .substring left right extra =>
    exprHasYet left || exprHasYet right ||
      match extra with
      | some expr => exprHasYet expr
      | none => false
  | .trim expr _ => exprHasYet expr
  | .ref ref => refHasYet ref
  | .unary _ expr => exprHasYet expr
  | .binary _ left right => exprHasYet left || exprHasYet right
  | .variadic _ exprs => exprs.any exprHasYet
  | .mathOp _ exprs => exprs.any exprHasYet
  | .convert op expr => copHasYet op || exprHasYet expr
  | .exists ref => refHasYet ref
  | .typeOf expr => exprHasYet expr
  | .instanceOf left right => exprHasYet left || exprHasYet right
  | .typeCheck expr _ => exprHasYet expr
  | .sizeOf expr => exprHasYet expr
  | .clo _ _ => false
  | .cont _ => false
  | .debug expr => exprHasYet expr
  | .random => false
  | .syntactic _ _ _ exprs =>
    exprs.any fun expr =>
      match expr with
      | some inner => exprHasYet inner
      | none => false
  | .lexical _ expr => exprHasYet expr
  | .record _ fields => fields.any fun field => exprHasYet field.2
  | .map _ _ pairs => pairs.any fun pair => exprHasYet pair.1 || exprHasYet pair.2
  | .list exprs => exprs.any exprHasYet
  | .copy expr => exprHasYet expr
  | .keys expr _ => exprHasYet expr
  | .math _ => false
  | .infinity _ => false
  | .number _ => false
  | .bigint _ => false
  | .str _ => false
  | .bool _ => false
  | .undef => false
  | .null => false
  | .enum _ => false
  | .codeUnit _ => false
end

private partial def instHasYet : Inst → Bool
  | .seq insts => insts.any instHasYet
  | .if_ cond then_ else_ _ =>
    exprHasYet cond || instHasYet then_ || instHasYet else_
  | .while_ cond body => exprHasYet cond || instHasYet body
  | inst => (instExprs inst).any exprHasYet

private partial def instHasWhile : Inst → Bool
  | .seq insts => insts.any instHasWhile
  | .if_ _ then_ else_ _ => instHasWhile then_ || instHasWhile else_
  | .while_ _ _ => true
  | _ => false

private partial def instFallsThrough : Inst → Bool
  | .return_ _ => false
  | .seq insts => insts.all instFallsThrough
  | .if_ _ then_ else_ _ => instFallsThrough then_ || instFallsThrough else_
  | .while_ _ _ => true
  | _ => true

private def hasReturnStructure (func : Func) : Bool :=
  !instHasYet func.body && !instHasWhile func.body && !instFallsThrough func.body

private def bigIntDataFixture (data : Expr) : Expr :=
  .record "BigIntObject" [("BigIntData", data), ("NumberData", .number 0.0)]

private def checkBigIntData (candidates : List Func) (site : Expr) (probes : List Probe) :
    Except String Unit := do
  let .typeCheck (.ref (.field (.var (.name receiver)) (.str "BigIntData"))) ty := site
    | throw "site-coverage"
  unless sameIrType ty corpusType_41 do throw "site-coverage"
  let fixtures := [("bigint", bigIntDataFixture (.bigint 0)), ("number", bigIntDataFixture (.number 0.0))]
  unless probes.all (·.kind == "bigint-data") && probes.map (·.label) == fixtures.map (·.1) do
    throw "site-coverage"
  for (probe, (_, fixture)) in probes.zip fixtures do
    checkProbeOutcome candidates receiver site fixture probe.expected

private def bindingMapFunction : String :=
  "Record[DeclarativeEnvironmentRecord].SetMutableBinding"

private def checkBindingMapOutcome (candidates : List Func) (site : Expr) (probe : Probe) :
    Except String Unit := do
  let other := probe.kind == "binding-key"
  let selected ← if other then pure (.record "MutableBinding" []) else fixtureValue probe
  let map := Expr.map corpusType_21 (.surface "Any")
    [(.str "selected", selected), (.str "other", .record "ImmutableBinding" [])]
  let fixture := Expr.record "DeclarativeEnvironmentRecord" [("__MAP__", map)]
  let initial := IrState.empty.assignLocal "N" (.str (if other then "other" else "selected"))
  checkProbeOutcome candidates "envRec" site fixture probe.expected initial

private def checkBindingMap (candidates : List Func) (probeKeys : List String) (site : Expr)
    (probes : List Probe) : Except String Unit := do
  let .typeCheck (.ref (.field (.field (.var (.name "envRec")) (.str "__MAP__"))
      (.ref (.var (.name "N"))))) ty := site | throw "site-coverage"
  unless sameIrType ty corpusType_745 do throw "site-coverage"
  let keys := probeKeys ++ ["value:bigint", "value:string", "value:null", "binding-key:other"]
  unless probes.map (fun probe => s!"{probe.kind}:{probe.label}") == keys do throw "site-coverage"
  for probe in probes do
    checkBindingMapOutcome candidates site probe

private def checkCompletion (candidates : List Func) (probeKeys : List String)
    (func : Func) (row : Row) : Except String Nat := do
  let sites := instAllTypeSites func.body
  unless sites.length == row.siteCount do throw "site-coverage"
  unless row.probes.all (fun probe => probe.site < sites.length) do throw "site-coverage"
  let mut count : Nat := 0
  for item in sites.enum do
    let index := item.1
    let localName := item.2.1
    let site := item.2.2
    let probes := row.probes.filter (fun probe => probe.site == index)
    if func.name == "ThisBigIntValue" && index == 3 then
      checkBigIntData candidates site probes
    else if func.name == bindingMapFunction && index == 2 then
      checkBindingMap candidates probeKeys site probes
    else
      if func.name == bindingMapFunction then
        unless (completionVar? site corpusType_6).isSome do throw "site-coverage"
      if localName.isEmpty then throw "site-coverage"
      let mut keys := probeKeys
      if func.name == "ThisBigIntValue" && index == 0 then
        let .typeCheck _ ty := site | throw "site-coverage"
        unless sameIrType ty corpusType_41 do throw "site-coverage"
        keys := keys ++ ["value:bigint"]
      unless probes.map (fun probe => s!"{probe.kind}:{probe.label}") == keys do
        throw "site-coverage"
      for probe in probes do
        checkOutcome candidates localName site probe
    count := count + probes.length
  return count

private def jsonObjField (json : Lean.Json) (key : String) : Except String Lean.Json :=
  json.getObjVal? key

private def jsonStringField (json : Lean.Json) (key : String) : Except String String :=
  (jsonObjField json key).bind Lean.fromJson?

private def jsonBoolField (json : Lean.Json) (key : String) : Except String Bool :=
  (jsonObjField json key).bind Lean.fromJson?

private def jsonListField (json : Lean.Json) (key : String) : Except String (List Lean.Json) :=
  (jsonObjField json key).bind Lean.fromJson?

private def productTag (json : Lean.Json) : Except String String :=
  jsonStringField json "tag"

private def productFields (json : Lean.Json) : Except String Lean.Json :=
  jsonObjField json "fields"

mutual
private partial def productRef (json : Lean.Json) : Except String Ref := do
  let tag ← productTag json
  let fields ← productFields json
  match tag with
  | "Name" => return .var (.name (← jsonStringField fields "name"))
  | "Field" =>
    return .field (← productRef (← jsonObjField fields "base")) (← productExpr (← jsonObjField fields "expr"))
  | _ => throw "capture-instruction-json"

private partial def productExpr (json : Lean.Json) : Except String Expr := do
  let tag ← productTag json
  let fields ← productFields json
  match tag with
  | "EClo" =>
    let capturedJson ← jsonListField fields "captured"
    let captured ← capturedJson.mapM fun item => do
      unless (← productTag item) == "Name" do throw "capture-instruction-json"
      jsonStringField (← productFields item) "name"
    return .clo (← jsonStringField fields "fname") captured
  | "ECont" => return .cont (← jsonStringField fields "fname")
  | "ERef" => return .ref (← productRef (← jsonObjField fields "ref"))
  | "EStr" => return .str (← jsonStringField fields "str")
  | _ => throw "capture-instruction-json"
end

private def productInstruction (json : Lean.Json) : Except String Inst := do
  let tag ← productTag json
  let fields ← productFields json
  match tag with
  | "ILet" =>
    let lhs ← jsonObjField fields "lhs"
    unless (← productTag lhs) == "Name" do throw "capture-instruction-json"
    let name ← jsonStringField (← productFields lhs) "name"
    return .let_ name (← productExpr (← jsonObjField fields "expr"))
  | "IReturn" => return .return_ (← productExpr (← jsonObjField fields "expr"))
  | "IPush" =>
    return .push (← productExpr (← jsonObjField fields "elem"))
      (← productExpr (← jsonObjField fields "list")) (← jsonBoolField fields "front")
  | "IAssign" =>
    return .assign (← productRef (← jsonObjField fields "ref")) (← productExpr (← jsonObjField fields "expr"))
  | _ => throw "capture-instruction-json"

private partial def leafInstructions : Inst → List Inst
  | .seq insts => insts.flatMap leafInstructions
  | .if_ _ then_ else_ _ => leafInstructions then_ ++ leafInstructions else_
  | .while_ _ body => leafInstructions body
  | inst => [inst]

private def appendUnique (names : List String) (name : String) : List String :=
  if names.contains name then names else names ++ [name]

mutual
private partial def refNameUses : Ref → List String → List String
  | .var (.name name), acc => appendUnique acc name
  | .var _, acc => acc
  | .field base expr, acc => exprNameUses expr (refNameUses base acc)

private partial def copNameUses : COp → List String → List String
  | .toStr (some expr), acc => exprNameUses expr acc
  | _, acc => acc

private partial def exprNameUses : Expr → List String → List String
  | .parse left right, acc => exprNameUses right (exprNameUses left acc)
  | .grammarSymbol _ _, acc => acc
  | .sourceText expr, acc => exprNameUses expr acc
  | .yet _, acc => acc
  | .contains list elem, acc => exprNameUses elem (exprNameUses list acc)
  | .substring expr fromExpr toExpr, acc =>
    let acc := exprNameUses fromExpr (exprNameUses expr acc)
    match toExpr with
    | some expr => exprNameUses expr acc
    | none => acc
  | .trim expr _, acc => exprNameUses expr acc
  | .ref ref, acc => refNameUses ref acc
  | .unary _ expr, acc => exprNameUses expr acc
  | .binary _ left right, acc => exprNameUses right (exprNameUses left acc)
  | .variadic _ exprs, acc => exprs.foldl (fun acc expr => exprNameUses expr acc) acc
  | .mathOp _ exprs, acc => exprs.foldl (fun acc expr => exprNameUses expr acc) acc
  | .convert op expr, acc => exprNameUses expr (copNameUses op acc)
  | .exists ref, acc => refNameUses ref acc
  | .typeOf expr, acc => exprNameUses expr acc
  | .instanceOf expr target, acc => exprNameUses target (exprNameUses expr acc)
  | .typeCheck expr _, acc => exprNameUses expr acc
  | .sizeOf expr, acc => exprNameUses expr acc
  | .clo _ captured, acc => captured.foldl appendUnique acc
  | .cont _, acc => acc
  | .debug expr, acc => exprNameUses expr acc
  | .random, acc => acc
  | .syntactic _ _ _ children, acc =>
    children.foldl (fun acc child =>
      match child with
      | some expr => exprNameUses expr acc
      | none => acc) acc
  | .lexical _ expr, acc => exprNameUses expr acc
  | .record _ fields, acc => fields.foldl (fun acc field => exprNameUses field.2 acc) acc
  | .map _ _ pairs, acc => pairs.foldl (fun acc pair => exprNameUses pair.2 (exprNameUses pair.1 acc)) acc
  | .list exprs, acc => exprs.foldl (fun acc expr => exprNameUses expr acc) acc
  | .copy expr, acc => exprNameUses expr acc
  | .keys expr _, acc => exprNameUses expr acc
  | .math _, acc => acc
  | .infinity _, acc => acc
  | .number _, acc => acc
  | .bigint _, acc => acc
  | .str _, acc => acc
  | .bool _, acc => acc
  | .undef, acc => acc
  | .null, acc => acc
  | .enum _, acc => acc
  | .codeUnit _, acc => acc
end

private partial def instNameUses : Inst → List String → List String
  | .seq insts, acc => insts.foldl (fun acc inst => instNameUses inst acc) acc
  | .if_ cond then_ else_ _, acc =>
    instNameUses else_ (instNameUses then_ (exprNameUses cond acc))
  | .while_ cond body, acc => instNameUses body (exprNameUses cond acc)
  | inst, acc => (instExprs inst).foldl (fun acc expr => exprNameUses expr acc) acc

private partial def instBoundNames : Inst → List String → List String
  | .let_ name _, acc => appendUnique acc name
  | .pop (.name name) _ _, acc => appendUnique acc name
  | .seq insts, acc => insts.foldl (fun acc inst => instBoundNames inst acc) acc
  | .if_ _ then_ else_ _, acc => instBoundNames else_ (instBoundNames then_ acc)
  | .while_ _ body, acc => instBoundNames body acc
  | _, acc => acc

private def continuationCaptureNames (func : Func) : List String :=
  let paramNames := func.params.map (·.name)
  let bound := instBoundNames func.body paramNames
  (instNameUses func.body []).filter fun name => !bound.contains name && !name.startsWith "__"

private def closureExpr? (inst : Inst) (target : String) : Option (List String) :=
  match inst with
  | .let_ _ (.clo name captured) => if name == target then some captured else none
  | .return_ (.clo name captured) => if name == target then some captured else none
  | _ => none

private def continuationSlot? (inst : Inst) (target : String) : Option String :=
  match inst with
  | .push (.cont name) (.ref (.field _ (.str slot))) _ =>
    if name == target && slot == "__RETURN_CONT__" then some slot else none
  | .assign (.field _ (.str slot)) (.cont name) =>
    if name == target && slot == "__RESUME_CONT__" then some slot else none
  | _ => none

private def creationTarget? (owner : String) (slot : String) (inst : Inst) : Option String :=
  match inst with
  | .push (.cont target) (.ref (.field (.var (.name base)) (.str slotName))) _ =>
    if base == owner && slotName == slot then some target else none
  | .assign (.field (.var (.name base)) (.str slotName)) (.cont target) =>
    if base == owner && slotName == slot then some target else none
  | _ => none

private def corpusSlotTargets (owner : String) (slot : String) : List String :=
  (corpusFunctions.flatMap (fun func => leafInstructions func.body)).filterMap
    (creationTarget? owner slot) |>.eraseDups

private def corpusContinuationNames : List String :=
  ((corpusFunctions.flatMap (fun func => leafInstructions func.body)).filterMap fun inst =>
    match inst with
    | .push (.cont target) (.ref (.field _ (.str slotName))) _ =>
      if slotName == "__RESUME_CONT__" || slotName == "__RETURN_CONT__" then some target else none
    | .assign (.field _ (.str slotName)) (.cont target) =>
      if slotName == "__RESUME_CONT__" || slotName == "__RETURN_CONT__" then some target else none
    | _ => none).eraseDups

private def checkSlotResolutionEvidence (row : Row) : Except String Unit := do
  for resolution in row.slotResolutions do
    unless resolution.slot == "__RESUME_CONT__" || resolution.slot == "__RETURN_CONT__" do
      throw "slot-resolution"
    if resolution.base.isEmpty then throw "slot-resolution"
    unless resolution.targets.eraseDups.length == resolution.targets.length && !resolution.targets.isEmpty do
      throw "slot-resolution"
    for target in resolution.targets do
      let evidenced := corpusFunctions.any fun func =>
        (leafInstructions func.body).any fun inst =>
          match creationTarget? resolution.base resolution.slot inst with
          | some name => name == target
          | none => false
      unless evidenced do throw "slot-resolution"
    unless resolution.targets.all (fun target => row.deps.contains target) do
      throw "slot-resolution"

private def hasUnknownType (text : String) : Bool :=
  (text.splitOn "Unknown").length != 1

private def checkCaptureEvidence (row : Row) : Except String Unit := do
  if !row.captureRequired then
    unless row.captureSite.isNone && row.captureReceipt.isNone do throw "capture-context"
    return
  let some site := row.captureSite | throw "capture-context"
  let some receipt := row.captureReceipt | throw "capture-context"
  unless receipt.target == row.name && receipt.creator == site.creator && receipt.kind == site.kind do
    throw "capture-context"
  unless receipt.instructionHash == site.instructionHash &&
      receipt.continuationSlot == site.continuationSlot do
    throw "capture-context"
  unless (site.instructionHash.length == 64) && (site.kind == "closure" || site.kind == "continuation") do
    throw "capture-context"
  let some targetFunc := corpusFunctions.find? (fun func => func.name == row.name) | throw "capture-context"
  let some creatorFunc := corpusFunctions.find? (fun func => func.name == site.creator) | throw "capture-context"
  let instruction ← productInstruction site.instruction
  let expectedTokens := instT #[] instruction
  let matching := (leafInstructions creatorFunc.body).filter fun candidate => instT #[] candidate == expectedTokens
  unless matching.length == 1 do throw "capture-context"
  let captureNames := receipt.captures.map (·.name)
  unless captureNames.length == receipt.captures.length &&
      captureNames.all (fun name => (captureNames.filter (· == name)).length == 1) do
    throw "capture-context"
  if site.kind == "closure" then
    unless site.continuationSlot.isEmpty do throw "capture-context"
    let some explicit := closureExpr? instruction row.name | throw "capture-context"
    unless captureNames == explicit do throw "capture-context"
  else
    let some slot := continuationSlot? instruction row.name | throw "capture-context"
    unless slot == site.continuationSlot && captureNames == continuationCaptureNames targetFunc do
      throw "capture-context"
  unless receipt.captures.all (fun capture =>
      !capture.name.isEmpty && !capture.type.isEmpty && !capture.provenance.isEmpty && !hasUnknownType capture.type) do
    throw "capture-context"
  let targetParams := targetFunc.params.map (·.name)
  unless receipt.interface.map (·.name) == targetParams do throw "capture-context"
  unless receipt.interface.all (fun entry => !entry.type.isEmpty && !hasUnknownType entry.type) do
    throw "capture-context"

private def mapCaptureReceipt (row : Row) (f : CaptureReceipt → CaptureReceipt) : Row :=
  { row with captureReceipt := row.captureReceipt.map f }

private def astJsonField [Lean.FromJson α] (json : Lean.Json) (key : String) : Except String α :=
  (json.getObjVal? key).bind Lean.fromJson?

private partial def readAstProduct (json : Lean.Json) : Except String AstValue := do
  let tag : String ← astJsonField json "tag"
  let fields ← json.getObjVal? "fields"
  let name : String ← astJsonField fields "name"
  match tag with
  | "Lexical" => return .lexical name (← astJsonField fields "str") none
  | "Syntactic" =>
    let args ← astJsonField fields "args"
    let rhsIdx ← astJsonField fields "rhsIdx"
    let slots : List Lean.Json ← astJsonField fields "children"
    let children ← slots.mapM fun slot => do
      let slotTag : String ← astJsonField slot "tag"
      match slotTag with
      | "None" => pure none
      | "Some" => some <$> readAstProduct (← slot.getObjVal? "value")
      | _ => throw "ast-slot"
    return .syntactic name args rhsIdx children none none
  | _ => throw "ast-product"

private def isDeclarationTypeSite (name : String) : Bool :=
  name == "StatementListItem[1,0].TopLevelLexicallyScopedDeclarations" ||
    name == "StatementListItem[1,0].TopLevelVarScopedDeclarations"

private def firstChildTypeSite? (expected : IrType) (func : Func) : Option Expr := do
  let .seq (.if_ site _ _ _ :: _) := func.body | none
  let .typeCheck (.ref (.field (.var (.name "this")) (.math n))) ty := site | none
  guard (n.num == 0 && n.den == 1 && sameIrType ty expected)
  return site

private def declarationTypeSite? : Func → Option Expr :=
  firstChildTypeSite? corpusType_816

private def checkAstTypeOutcome (func : Func) (method : String) (site : Expr)
    (receiver : AstValue) (expected : Bool) : Except String Unit := do
  let .ok (some (_, resolved)) := resolveSdo corpusProgram method receiver | throw "site-coverage"
  unless resolved.name == func.name do throw "site-coverage"
  let initial := IrState.empty.assignLocal "this" (.ast receiver)
  let .ok (.bool result, _) := evalExpr corpusProgram 200 initial site | throw "site-result"
  unless result == expected do throw "site-result"

private def checkDeclarationProbe (func : Func) (rhsIndex : Nat) (site : Expr)
    (probe : Probe) : Except String Unit := do
  let some json := probe.ast | throw "site-coverage"
  let .ok receiver := readAstProduct json | throw "site-coverage"
  let .syntactic "StatementListItem" _ 1
      [some (.syntactic "Declaration" _ childRhs [some child] _ _)] _ _ := receiver
    | throw "site-coverage"
  let some rhs := corpusProgram.lookupRhsShape "Declaration" rhsIndex | throw "site-coverage"
  let [(childProduction, false)] := rhs.children | throw "site-coverage"
  let .syntactic production _ _ _ _ _ := child | throw "site-coverage"
  unless childRhs == rhsIndex && production == childProduction do throw "site-coverage"
  let [_, method] := func.name.splitOn "." | throw "site-coverage"
  checkAstTypeOutcome func method site receiver probe.expected

private def checkDeclarationTypes (func : Func) (row : Row) : Except String Nat := do
  let some site := declarationTypeSite? func | throw "site-coverage"
  let rhsIndices := (corpusProgram.grammar.filter (fun rhs => rhs.production == "Declaration")).map (·.rhsIdx)
  unless row.siteCount == 1 && !rhsIndices.isEmpty &&
      row.probes.all (fun p => p.site == 0 && p.kind == "declaration-rhs") &&
      row.probes.map (·.label) == rhsIndices.map toString do
    throw "site-coverage"
  for (index, probe) in rhsIndices.zip row.probes do
    checkDeclarationProbe func index site probe
  return row.probes.length

private def destructuringFunction := "MemberExpression[0,0].IsDestructuring"

private def destructuringFixtures : List String :=
  ["( [ ] )", "( null , [ ] )", "class extends [ ] { }", "class C extends [ ] { }"]

private partial def isGrammarAst (parent : String) (ast : AstValue) : Bool :=
  match ast with
  | .lexical name _ _ => lexicalSdoName name == parent
  | .syntactic name _ rhsIdx children _ _ =>
    name == parent && match corpusProgram.lookupRhsShape name rhsIdx with
    | none => false
    | some rhs =>
      rhs.children.length == children.length &&
        (rhs.children.zip children).all (fun ((childName, optional), slot) =>
          match slot with
          | none => optional
          | some child => isGrammarAst childName child)

private def parenthesizedDefinitionName := "PrimaryExpression[12,0].IsFunctionDefinition"
private def parenthesizedHasName := "PrimaryExpression[12,0].HasName"
private def parenthesizedAssignmentTarget := "PrimaryExpression[12,0].AssignmentTargetType"

private def parenthesizedDefinitionFixtures : List (String × Nat) :=
  [("(0)", 1), ("(function () {})", 1), ("(function f() {})", 1), ("(async function* () {})", 1),
    ("(x => x)", 1), ("(class {})", 1), ("((function () {}))", 2), ("(0, function () {})", 1)]

private def parenthesizedHasNameFixtures : List (String × Nat) :=
  [("(0)", 1), ("(function () {})", 1), ("(function f() {})", 1), ("(async function* f() {})", 1),
    ("(x => x)", 1), ("(class C {})", 1), ("((function f() {}))", 2)]

private def parenthesizedAssignmentTargetFixtures : List (String × Nat) :=
  [("(0)", 1), ("(x)", 1), ("(eval)", 1), ("(arguments)", 1), ("(obj.key)", 1),
    ("(0, x)", 1), ("((x))", 2)]

private def checkParenthesizedDefinitionCase (func : Func) (test : ParenthesizedDefinitionCase)
    (parseCount : Nat) : Except String Unit := do
  let .ok receiver := readAstProduct test.receiver | throw "parenthesized-receiver"
  let .syntactic "PrimaryExpression" [false, false] 12 [some cover] _ _ := receiver
    | throw "parenthesized-receiver"
  unless isGrammarAst "PrimaryExpression" receiver do throw "parenthesized-receiver"
  let .ok source := astGrammarText 256 corpusProgram cover | throw "parenthesized-receiver"
  unless source.toList.filter (· != ' ') == test.fixture.toList.filter (· != ' ') do
    throw "parenthesized-receiver"
  unless test.parses.length == parseCount do throw "parenthesized-parse"
  let requests := test.parses.map (·.source.trim)
  unless requests.head? == some source.trim &&
      (requests.zip (requests.drop 1)).all (fun (outer, inner) => inner.length < outer.length) do
    throw "parenthesized-descent"
  let receipts ← test.parses.mapM fun parsed => do
    let .ok ast := readAstProduct parsed.ast | throw "parenthesized-parse"
    unless isGrammarAst "ParenthesizedExpression" ast && astArgs ast == parsed.params do
      throw "parenthesized-parse"
    let .ok rendered := astGrammarText 256 corpusProgram ast | throw "parenthesized-parse"
    -- The exported AST has no locations. Check the exact tokens before using
    -- the same grammar rendering used by the location-free evaluator.
    unless rendered.trim == parsed.source.trim do throw "parenthesized-parse"
    let request : ParseOracleRequest :=
      { source := rendered, production := "ParenthesizedExpression", params := parsed.params, clearLoc := false }
    pure (request, some ast)
  let st := IrState.empty.assignLocal "this" (.ast receiver)
  let program := { corpusProgram with parseOracleResults := receipts }
  match evalInst program 1024 st func.body with
  | .ok (done, .returned) =>
    let result ← match done.returnValue with
      | some (.bool result) => pure (Lean.Json.bool result)
      | some (.enum result) => pure (Lean.Json.str result)
      | _ => throw "parenthesized-result"
    unless result == test.result && done.nextAddr == st.nextAddr && done.namedHeap.isEmpty &&
        done.globals.isEmpty && done.stdout.isEmpty do throw "parenthesized-result"
  | .error (.hostBoundary _) => throw "parenthesized-parse"
  | _ => throw "parenthesized-result"
  for (index, _) in receipts.enum do
    let other := receipts.take index ++ receipts.drop (index + 1)
    match evalInst { program with parseOracleResults := other } 1024 st func.body with
    | .error (.hostBoundary "EParse.oracle:ParenthesizedExpression") => pure ()
    | _ => throw "parenthesized-parse"

private def checkParenthesizedDefinition (func : Func) (row : Row) : Except String Nat := do
  let .seq (parse :: definition :: rest) := func.body | throw "parenthesized-structure"
  let .let_ ast (.parse (.ref (.field (.var (.name "this")) (.math child))) (.grammarSymbol "ParenthesizedExpression" [])) :=
    parse | throw "parenthesized-structure"
  let .sdoCall (.temp temp) (.ref (.var (.name arg))) method [] :=
    definition | throw "parenthesized-structure"
  unless child.num == 0 && child.den == 1 && ast == arg && row.siteCount == 0 &&
      row.probes.isEmpty do throw "parenthesized-structure"
  let (methods, fixtures) ←
    if row.name == parenthesizedDefinitionName || row.name == parenthesizedAssignmentTarget then do
      let [.return_ (.ref (.var (.temp returned)))] := rest | throw "parenthesized-structure"
      unless temp == returned do throw "parenthesized-structure"
      if row.name == parenthesizedDefinitionName then
        if method == "IsFunctionDefinition" then pure ([method], parenthesizedDefinitionFixtures)
        else throw "parenthesized-structure"
      else if method == "AssignmentTargetType" then
        pure ([method], parenthesizedAssignmentTargetFixtures)
      else throw "parenthesized-structure"
    else do
      let [
        .if_ (.binary .eq (.ref (.var (.temp guardTemp))) (.bool false)) (.seq [.return_ (.bool false)]) (.seq []) false,
        .sdoCall (.temp named) (.ref (.var (.name receiver))) "HasName" [],
        .return_ (.ref (.var (.temp returned)))] := rest | throw "parenthesized-structure"
      unless row.name == parenthesizedHasName && method == "IsFunctionDefinition" &&
          temp == guardTemp && ast == receiver && named == returned do
        throw "parenthesized-structure"
      pure ([method, "HasName"], parenthesizedHasNameFixtures)
  -- A recursive receiver can only be reached below the required delimiters.
  let [.mk _ 0 [("Expression", false)] [.terminal "(", .nonterminal "Expression", .terminal ")"]] :=
    corpusProgram.grammar.filter (fun shape => shape.production == "ParenthesizedExpression")
    | throw "parenthesized-descent"
  let deps := (corpusFunctions.filter fun f =>
    methods.any (fun method => f.name.endsWith ("." ++ method) || f.name == "DEFAULT:" ++ method)).map (·.name)
  unless deps.all row.resolvedDeps.contains && row.resolvedDeps.length == deps.length &&
      row.deps == row.resolvedDeps do throw "parenthesized-callee"
  let some cases := row.parenthesizedDefinitionCases | throw "parenthesized-entry"
  unless cases.map (·.fixture) == fixtures.map (·.1) do throw "parenthesized-entry"
  for (test, (_, count)) in cases.zip fixtures do
    checkParenthesizedDefinitionCase func test count
  return cases.length

private def containsArgumentsDefault := "DEFAULT:ContainsArguments"

private def containsArgumentsEntries : List (String × Nat × List String) :=
  [("AsyncGeneratorMethod", 0, ["async *[arguments]() {}", "async *[other]() {}"]),
   ("AsyncMethod", 0, ["async [arguments]() {}", "async [other]() {}"]),
   ("GeneratorMethod", 0, ["*[arguments]() {}", "*[other]() {}"]),
   ("MethodDefinition", 0, ["[arguments]() {}", "[other]() {}", "m() { return arguments; }"]),
   ("MethodDefinition", 4, ["get [arguments]() {}", "get [other]() {}"]),
   ("MethodDefinition", 5, ["set [arguments](x) {}", "set [other](x) {}"])]

private def containsArgumentsEntry (name : String) : Option (String × Nat × List String) :=
  if name == containsArgumentsDefault then
    some ("ClassElementName", 0,
      ["[arguments]", "[other]", "[\"arguments\"]", "[0 || arguments]", "[function () { return arguments; }]"])
  else
    containsArgumentsEntries.find? fun (production, rhs, _) => name == s!"{production}[{rhs},0].ContainsArguments"

private def checkContainsArgumentsDescent (func : Func) (production : String) (rhs : Nat) :
    Except String Unit := do
  if func.name == containsArgumentsDefault then
    -- Check the entire loop so the child lookup always uses the original
    -- receiver and a cursor bounded by its number of slots.
    let .seq [
      .assign (.var (.temp 1)) (.ref (.var (.name "this"))),
      .assign (.var (.temp 0)) (.math first),
      .assign (.var (.temp 2)) (.sizeOf (.ref (.var (.temp 1)))),
      .while_ (.binary .lt (.ref (.var (.temp 0))) (.ref (.var (.temp 2)))) (.seq [
        .if_ (.exists (.field (.var (.temp 1)) (.ref (.var (.temp 0))))) (.seq [
          .let_ child (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0))))),
          .if_ (.instanceOf (.ref (.var (.name tested))) (.grammarSymbol "" [])) (.seq [
            .sdoCall (.temp result) (.ref (.var (.name called))) "ContainsArguments" [],
            .if_ (.binary .eq (.ref (.var (.temp comparison))) (.bool true))
              (.seq [.return_ (.bool true)]) (.seq []) false]) (.seq []) false]) (.seq []) false,
        .assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math step))]),
      .return_ (.bool false)] := func.body | throw "contains-arguments-descent"
    unless first.num == 0 && first.den == 1 && step.num == 1 && step.den == 1 &&
        child == tested && child == called && result == comparison do
      throw "contains-arguments-descent"
  else
    let .seq [
      .sdoCall (.temp result) (.ref (.field (.var (.name "this")) (.math index))) "ContainsArguments" [],
      .return_ (.ref (.var (.temp returned)))] := func.body | throw "contains-arguments-descent"
    let some shape := corpusProgram.lookupRhsShape production rhs
      | throw "contains-arguments-descent"
    unless index.num == 0 && index.den == 1 && result == returned &&
        shape.children.head? == some ("ClassElementName", false) do
      throw "contains-arguments-descent"

private def identifierStringValueName := "Identifier[0,0].StringValue"

private def identifierLexicalName := "IdentifierName \\ (ReservedWord)"

private def checkIdentifierStringValueSite (func : Func) : Except String Unit := do
  let .seq [
    .sdoCall (.temp result) (.ref (.field (.var (.name "this")) (.math index))) "StringValue" [],
    .return_ (.ref (.var (.temp returned)))] := func.body | throw "identifier-string-value-site"
  let some shape := corpusProgram.lookupRhsShape "Identifier" 0 | throw "identifier-string-value-site"
  unless index.num == 0 && index.den == 1 && result == returned &&
      shape.children == [("IdentifierName", false)] do throw "identifier-string-value-site"

private def checkIdentifierGrammar (rule : Lean.Json) : Except String Unit := do
  let fields ← rule.getObjVal? "fields"
  unless (← astJsonField rule "tag") == "ButNot" do throw "identifier-string-value-grammar"
  let base ← fields.getObjVal? "base"
  let excluded : List Lean.Json ← astJsonField fields "notCases"
  let [reserved] := excluded | throw "identifier-string-value-grammar"
  for (symbol, expected) in [(base, "IdentifierName"), (reserved, "ReservedWord")] do
    let fields ← symbol.getObjVal? "fields"
    let args : List Lean.Json ← astJsonField fields "args"
    unless (← astJsonField symbol "tag") == "Nonterminal" &&
        (← astJsonField fields "name") == expected && args.isEmpty do
      throw "identifier-string-value-grammar"

private def checkIdentifierStringValueCase (func : Func) (test : IdentifierStringValueCase) : Except String Unit := do
  let .ok receiver := readAstProduct test.receiver | throw "identifier-string-value-receiver"
  let .syntactic "Identifier" [] 0 [some (.lexical name source _)] _ _ := receiver
    | throw "identifier-string-value-receiver"
  unless name == identifierLexicalName && source == test.fixture do throw "identifier-string-value-receiver"
  let st := IrState.empty.assignLocal "this" (.ast receiver)
  match evalInst corpusProgram 32 st func.body with
  | .ok (done, .returned) =>
    let some (.str result) := done.returnValue | throw "identifier-string-value-result"
    unless result == test.result && done.nextAddr == st.nextAddr && done.namedHeap.isEmpty &&
        done.globals.isEmpty && done.stdout.isEmpty do throw "identifier-string-value-result"
  | _ => throw "identifier-string-value-result"

private def checkIdentifierStringValue (func : Func) (row : Row) : Except String Nat := do
  checkIdentifierStringValueSite func
  let some grammar := row.identifierStringValueGrammar | throw "identifier-string-value-grammar"
  let .ok () := checkIdentifierGrammar grammar | throw "identifier-string-value-grammar"
  let deps := ["IdentifierName[0,0].StringValue", "IdentifierName[1,0].StringValue"]
  unless row.siteCount == 0 && row.probes.isEmpty && row.deps == deps &&
      row.resolvedDeps == deps && row.lexicalSdoCount == 1 do throw "identifier-string-value-callee"
  let some cases := row.identifierStringValueCases | throw "identifier-string-value-entry"
  unless cases.map (·.fixture) == ["arguments", "argum\\u0065nts", "_a0$", "π"] do
    throw "identifier-string-value-entry"
  for test in cases do
    checkIdentifierStringValueCase func test
  return cases.length

private def privateBoundIdentifiersName := "ClassElementName[1,0].PrivateBoundIdentifiers"

private def checkPrivateBoundIdentifiersSite (func : Func) : Except String Unit := do
  let .seq [
    .sdoCall (.temp result) (.ref (.field (.var (.name "this")) (.math index))) "StringValue" [],
    .return_ (.list [.ref (.var (.temp returned))])] := func.body | throw "private-bound-identifiers-site"
  let some shape := corpusProgram.lookupRhsShape "ClassElementName" 1
    | throw "private-bound-identifiers-site"
  unless index.num == 0 && index.den == 1 && result == returned &&
      shape.children == [("PrivateIdentifier", false)] do throw "private-bound-identifiers-site"

private def checkPrivateIdentifierGrammar (grammar : Lean.Json) : Except String Unit := do
  let fields ← grammar.getObjVal? "fields"
  let lhs ← fields.getObjVal? "lhs"
  let lhsFields ← lhs.getObjVal? "fields"
  let lhsParams : List Lean.Json ← astJsonField lhsFields "params"
  let kind ← fields.getObjVal? "kind"
  let alternatives : List Lean.Json ← astJsonField fields "rhsVec"
  let [alternative] := alternatives | throw "private-bound-identifiers-grammar"
  let rhs ← alternative.getObjVal? "fields"
  let conditions : List Lean.Json ← astJsonField rhs "conditions"
  let symbols : List Lean.Json ← astJsonField rhs "symbols"
  let [hash, identifier] := symbols | throw "private-bound-identifiers-grammar"
  let hashFields ← hash.getObjVal? "fields"
  let identifierFields ← identifier.getObjVal? "fields"
  let args : List Lean.Json ← astJsonField identifierFields "args"
  let some shape := corpusProgram.lookupRhsShape "PrivateIdentifier" 0
    | throw "private-bound-identifiers-grammar"
  unless (← astJsonField grammar "tag") == "Production" && (← astJsonField lhs "tag") == "Lhs" &&
      (← astJsonField lhsFields "name") == "PrivateIdentifier" && lhsParams.isEmpty &&
      (← astJsonField kind "tag") == "Lexical" && !(← astJsonField fields "oneof") &&
      (← astJsonField alternative "tag") == "Rhs" && conditions.isEmpty &&
      (← astJsonField hash "tag") == "Terminal" && (← astJsonField hashFields "term") == "#" &&
      (← astJsonField identifier "tag") == "Nonterminal" &&
      (← astJsonField identifierFields "name") == "IdentifierName" && args.isEmpty &&
      shape.children == [("IdentifierName", false)] do throw "private-bound-identifiers-grammar"

private def checkPrivateBoundIdentifiersCase (func : Func) (test : IdentifierStringValueCase)
    (args : List Bool) : Except String Unit := do
  let .ok receiver := readAstProduct test.receiver | throw "private-bound-identifiers-receiver"
  let .syntactic "ClassElementName" actualArgs 1 [some (.lexical "PrivateIdentifier" text _)] _ _ := receiver
    | throw "private-bound-identifiers-receiver"
  unless actualArgs == args && text == test.fixture do throw "private-bound-identifiers-receiver"
  let st := IrState.empty.assignLocal "this" (.ast receiver)
  let .ok (done, .returned) := evalInst corpusProgram 32 st func.body | throw "private-bound-identifiers-result"
  let some address := done.returnValue | throw "private-bound-identifiers-result"
  let some (.list [.str result]) := done.lookupHeapValue address | throw "private-bound-identifiers-result"
  unless result == test.result && done.nextAddr == 1 && done.heapSize == 1 &&
      done.namedHeap.isEmpty && done.globals.isEmpty && done.stdout.isEmpty do
    throw "private-bound-identifiers-result"

private def checkPrivateBoundIdentifiers (func : Func) (row : Row) : Except String Nat := do
  checkPrivateBoundIdentifiersSite func
  let some grammar := row.privateBoundIdentifiersGrammar | throw "private-bound-identifiers-grammar"
  let .ok () := checkPrivateIdentifierGrammar grammar | throw "private-bound-identifiers-grammar"
  let deps := ["PrivateIdentifier[0,0].StringValue"]
  unless row.siteCount == 0 && row.probes.isEmpty && row.deps == deps &&
      row.resolvedDeps == deps && row.lexicalSdoCount == 1 do throw "private-bound-identifiers-callee"
  let some cases := row.privateBoundIdentifiersCases | throw "private-bound-identifiers-entry"
  let fixtures := ["#x", "#for", "#argum\\u0065nts", "#π", "#𐐀", "#\\u{10400}"]
  let flags := [[false, false], [false, true], [true, false], [true, true]]
  let expected := flags.flatMap fun args => fixtures.map fun fixture => (args, fixture)
  unless cases.map (·.fixture) == expected.map Prod.snd do throw "private-bound-identifiers-entry"
  for (test, (args, _)) in cases.zip expected do
    checkPrivateBoundIdentifiersCase func test args
  return cases.length

private structure ChildListEntry (α : Type) where
  unit : String
  production : String
  element : String
  operation : String
  fixtures : List (List Bool × String)
  readResult : α → Except String Value

private def ChildListEntry.name (entry : ChildListEntry α) : String :=
  s!"{entry.production}[1,0].{entry.operation}"

private def importsBoundNamesEntry : ChildListEntry String where
  unit := "imports-bound-names"
  production := "ImportsList"
  element := "ImportSpecifier"
  operation := "BoundNames"
  fixtures := [
    "a, yield", "a, b", "a as b, c as d, e", "default as d, \"s\" as t",
    "yield, \\u{10400} as π, _", "a, a, a, a, b", "a, await", "a, \\u{10400}", "yield, a", "await, b"
  ].map fun source => ([], source)
  readResult := fun name => pure (.str name)

private def topLevelLexicalEntry : ChildListEntry Lean.Json where
  unit := "top-level-lexical-declarations"
  production := "StatementList"
  element := "StatementListItem"
  operation := "TopLevelLexicallyScopedDeclarations"
  fixtures := [false, true].flatMap fun yieldFlag =>
    [false, true].flatMap fun awaitFlag =>
      [false, true].flatMap fun returnFlag =>
        ["const a = 0; let b; 0;", "0; 1;", "0; let a;", "const a = 0; 0;", "const a = 0; class C {}",
          "let a; function f() {} class C {} let b;", "var a; function f() {}",
          "async function* f() {} let a;", "let {x} = o; let [u,v] = p;"].map fun source =>
            ([yieldFlag, awaitFlag, returnFlag], source)
  readResult := fun ast => Value.ast <$> readAstProduct ast

private def classPrivateBoundIdentifiersEntry : ChildListEntry String where
  unit := "class-private-bound-identifiers"
  production := "ClassElementList"
  element := "ClassElement"
  operation := "PrivateBoundIdentifiers"
  fixtures := [false, true].flatMap fun yieldFlag =>
    [false, true].flatMap fun awaitFlag =>
      ["#a; #b = 0;", "#a; #b;", "#a; #b() {}", "#a; static #b() {}",
        "#a; *#b() {}", "#a; async #b() {}", "#a; async *#b() {}", "#a; get #b() {}",
        "#a; set #b(x) {}", "#a; static {}", "#a; ;", "#a; x;", "#a; static #b;",
        "#a; static #b = 0;", "#a; #b; #c;", "; x() {}", "get #a() {} set #a(x) {}",
        "#a = 0; #b;", "#a() {} #b;", "*#a() {} #b;", "async #a() {} #b;",
        "async *#a() {} #b;", "set #a(x) {} #b;", "static {} #b;"].map fun source =>
          ([yieldFlag, awaitFlag], source)
  readResult := fun name => pure (.str name)

private def checkChildListDescent (entry : ChildListEntry α) (func : Func) : Except String Unit := do
  let refusal := s!"{entry.unit}-descent"
  let .seq [
    .sdoCall (.temp left) (.ref (.field (.var (.name "this")) (.math leftIndex))) leftOp [],
    .let_ leftValues (.ref (.var (.temp leftSaved))),
    .sdoCall (.temp right) (.ref (.field (.var (.name "this")) (.math rightIndex))) rightOp [],
    .let_ rightValues (.ref (.var (.temp rightSaved))),
    .call (.temp projected) (.clo "__FLAT_LIST__" [])
      [.list [.ref (.var (.name first)), .ref (.var (.name second))]],
    .return_ (.ref (.var (.temp returned)))] := func.body | throw refusal
  let some root := corpusProgram.lookupRhsShape entry.production 1 | throw refusal
  unless func.name == entry.name && leftOp == entry.operation && rightOp == entry.operation &&
      root.children == [(entry.production, false), (entry.element, false)] &&
      leftIndex.num == 0 && leftIndex.den == 1 && rightIndex.num == 1 && rightIndex.den == 1 &&
      left == leftSaved && right == rightSaved && leftValues != rightValues && first == leftValues &&
      second == rightValues && projected == returned do throw refusal

private def childListCallees (entry : ChildListEntry α) : Nat → String → Except String (List String)
  | 0, _ => throw s!"{entry.unit}-callee"
  | fuel + 1, production => do
    let refusal := s!"{entry.unit}-callee"
    let shapes := corpusProgram.grammar.filter (·.production == production)
    if shapes.isEmpty then throw refusal
    let targets ← shapes.mapM fun rhs => do
      let optionalCount := (rhs.children.filter (·.2)).length
      let names := (List.range (2 ^ optionalCount)).map fun sub =>
        s!"{production}[{rhs.rhsIdx},{sub}].{entry.operation}"
      if names.all (fun name => (corpusProgram.lookupFunc name).isSome) then return names
      -- A missing optional variant may follow a different chain for each mask.
      -- Only follow a fallback when the grammar guarantees one present child.
      let [(child, false)] := rhs.children | throw refusal
      childListCallees entry fuel child
    return targets.flatten.eraseDups

private def checkChildListCase (entry : ChildListEntry α) (func : Func) (test : ChildListCase α)
    (args : List Bool) : Except String Unit := do
  let receiverRefusal := s!"{entry.unit}-receiver"
  let calleeRefusal := s!"{entry.unit}-callee"
  let resultRefusal := s!"{entry.unit}-result"
  let .ok receiver := readAstProduct test.receiver | throw receiverRefusal
  let .syntactic name parsedArgs 1 [some left, some right] _ _ := receiver
    | throw receiverRefusal
  let .ok source := astGrammarText 128 corpusProgram receiver | throw receiverRefusal
  unless name == entry.production && parsedArgs == args && isGrammarAst entry.production receiver &&
      source.toList.filter (· != ' ') == test.fixture.toList.filter (· != ' ') do throw receiverRefusal
  let callees ← [left, right].mapM fun child => do
    let .ok (some (_, callee)) := resolveSdo corpusProgram entry.operation child | throw calleeRefusal
    return callee.name
  unless callees == test.callees do throw calleeRefusal
  let st := IrState.empty.assignLocal "this" (.ast receiver)
  let .ok (done, .returned) := evalInst corpusProgram 2048 st func.body | throw resultRefusal
  let some address := done.returnValue | throw resultRefusal
  let some (.list values) := done.lookupHeapValue address | throw resultRefusal
  let .ok expected := test.result.mapM entry.readResult | throw resultRefusal
  unless values.length == expected.length && (values.zip expected).all (fun (a, b) => scalarValueEq a b) &&
      done.nextAddr == test.allocations && done.heapSize == test.allocations && done.namedHeap.isEmpty &&
      done.globals.isEmpty && done.stdout.isEmpty do throw resultRefusal

private def checkChildList (entry : ChildListEntry α) (func : Func) (row : Row)
    (cases : Option (List (ChildListCase α))) (sites : Option (List (List String))) : Except String Nat := do
  checkChildListDescent entry func
  let calleeRefusal := s!"{entry.unit}-callee"
  let entryRefusal := s!"{entry.unit}-entry"
  let .none := corpusProgram.lookupFunc s!"DEFAULT:{entry.operation}" | throw calleeRefusal
  let expected ← [entry.production, entry.element].mapM (childListCallees entry 5)
  let some sites := sites | throw calleeRefusal
  let ordered := fun (names : List String) => names.mergeSort (· ≤ ·)
  let deps := ordered ("__FLAT_LIST__" :: expected.flatten.eraseDups)
  unless row.reached && row.returned && row.errors == 0 && !row.unresolved && !row.hostBoundary &&
      row.siteCount == 0 && row.probes.isEmpty && row.lexicalSdoCount == 0 &&
      row.deps == deps && row.resolvedDeps == deps && sites == expected.map ordered do throw calleeRefusal
  let some cases := cases | throw entryRefusal
  unless cases.map (·.fixture) == entry.fixtures.map Prod.snd do throw entryRefusal
  for (test, (args, _)) in cases.zip entry.fixtures do
    checkChildListCase entry func test args
  for slot in List.range expected.length do
    let witnessed := (cases.filterMap fun test => test.callees[slot]?).eraseDups
    unless ordered witnessed == sites[slot]?.getD [] do throw s!"{entry.unit}-witnesses"
  return cases.length

private def checkContainsArgumentsCase (func : Func) (production : String) (rhs : Nat)
    (test : SyntaxBooleanCase) : Except String Unit := do
  let .ok receiver := readAstProduct test.receiver | throw "contains-arguments-receiver"
  let .syntactic name [false, false] index _ _ _ := receiver | throw "contains-arguments-receiver"
  unless name == production && index == rhs && isGrammarAst production receiver do
    throw "contains-arguments-receiver"
  let .ok source := astGrammarText 256 corpusProgram receiver | throw "contains-arguments-receiver"
  unless source.toList.filter (· != ' ') == test.fixture.toList.filter (· != ' ') do
    throw "contains-arguments-receiver"
  let st := IrState.empty.assignLocal "this" (.ast receiver)
  match evalInst corpusProgram 1024 st func.body with
  | .ok (done, .returned) =>
    let some (.bool result) := done.returnValue | throw "contains-arguments-result"
    unless result == test.result && done.nextAddr == st.nextAddr && done.namedHeap.isEmpty &&
        done.globals.isEmpty && done.stdout.isEmpty do throw "contains-arguments-result"
  | _ => throw "contains-arguments-result"

private def checkContainsArguments (func : Func) (row : Row) (production : String) (rhs : Nat)
    (fixtures : List String) : Except String Nat := do
  checkContainsArgumentsDescent func production rhs
  let deps := (corpusFunctions.filter fun f =>
    f.name.endsWith ".ContainsArguments" || f.name == containsArgumentsDefault).map (·.name)
  unless row.siteCount == 0 && row.probes.isEmpty && row.deps == row.resolvedDeps &&
      deps.all row.deps.contains && row.deps.length == deps.length do throw "contains-arguments-callee"
  let some cases := row.containsArgumentsCases | throw "contains-arguments-entry"
  unless cases.map (·.fixture) == fixtures do throw "contains-arguments-entry"
  for test in cases do
    checkContainsArgumentsCase func production rhs test
  unless cases.any (·.result) && cases.any (fun test => !test.result) do throw "contains-arguments-entry"
  return cases.length

private def classStringDisjunctionProduction := "ClassStringDisjunctionContents"
private def classStringDisjunctionName := "ClassStringDisjunctionContents[1,0].MayContainStrings"

private def classStringDisjunctionFixtures : List (String × List Nat) :=
  [("empty-head", [0, 1]), ("empty-tail", [1, 0]), ("single-branches", [1, 1]),
    ("multi-character-tail", [1, 2]), ("recursive-tail", [1, 1, 1])]

private def classStringCharCount : Nat → AstValue → Option Nat
  | 0, _ => none
  | fuel + 1, .syntactic "NonEmptyClassString" [] 0 [some _, tail] _ _ =>
    match tail with
    | none => some 1
    | some rest => (classStringCharCount fuel rest).map (· + 1)
  | _, _ => none

private def classStringLength : AstValue → Option Nat
  | .syntactic "ClassString" [] 0 [] _ _ => some 0
  | .syntactic "ClassString" [] 1 [some chars] _ _ => classStringCharCount 8 chars
  | _ => none

private def classStringLengths : Nat → AstValue → Option (List Nat)
  | 0, _ => none
  | Nat.succ _, .syntactic "ClassStringDisjunctionContents" [] 0 [some only] _ _ =>
    (classStringLength only).map (fun len => [len])
  | fuel + 1, .syntactic "ClassStringDisjunctionContents" [] 1 [some head, some tail] _ _ => do
    let len ← classStringLength head
    let rest ← classStringLengths fuel tail
    return len :: rest
  | _, _ => none

private def mayContainStringsCallees : Nat → String → Except String (List String)
  | 0, _ => throw "may-contain-strings-callee"
  | fuel + 1, production => do
    -- NestedClass passes [+UnicodeMode, +UnicodeSetsMode]. ClassContents RHS 1
    -- is guarded by [~UnicodeSetsMode] in the pinned regular-expression grammar.
    let shapes := corpusProgram.grammar.filter fun rhs =>
      rhs.production == production && (production != "ClassContents" || rhs.rhsIdx != 1)
    if shapes.isEmpty then throw "may-contain-strings-callee"
    let targets ← shapes.mapM fun rhs => do
      let variants := List.range (2 ^ (rhs.children.filter (·.2)).length)
      let callees ← variants.mapM fun subIdx => do
        let exact := s!"{production}[{rhs.rhsIdx},{subIdx}].MayContainStrings"
        if let some callee := lookupSdoFunc corpusProgram "MayContainStrings" exact then
          return [callee.name]
        let [(child, false)] := rhs.children | throw "may-contain-strings-callee"
        mayContainStringsCallees fuel child
      return callees.flatten
    return targets.flatten

private def checkDisjunctionDescent (func : Func) : Except String (List String) := do
  let .seq [left, guard, right, result] := func.body | throw "may-contain-strings-descent"
  let .sdoCall (.temp lhs) (.ref (.field (.var (.name "this")) (.math leftSlot))) "MayContainStrings" [] :=
      left | throw "may-contain-strings-descent"
  let .sdoCall (.temp rhs) (.ref (.field (.var (.name "this")) (.math rightSlot))) "MayContainStrings" [] :=
      right | throw "may-contain-strings-descent"
  let .if_ (.binary .eq (.ref (.var (.temp test))) (.bool true)) (.seq [.return_ (.bool true)])
      (.seq []) false := guard | throw "may-contain-strings-descent"
  let .return_ (.ref (.var (.temp returned))) := result | throw "may-contain-strings-descent"
  unless lhs == test && rhs == returned && leftSlot.num == 0 && leftSlot.den == 1 &&
      rightSlot.num == 1 && rightSlot.den == 1 do throw "may-contain-strings-descent"
  let some shape := corpusProgram.lookupRhsShape classStringDisjunctionProduction 1
    | throw "may-contain-strings-descent"
  let [(first, false), (second, false)] := shape.children | throw "may-contain-strings-descent"
  let firstCallees ← mayContainStringsCallees 4 first
  let secondCallees ← mayContainStringsCallees 4 second
  return (firstCallees ++ secondCallees).eraseDups

private def checkClassStringDisjunctionCase (func : Func) (test : SyntaxBooleanCase)
    (lengths : List Nat) : Except String Unit := do
  let .ok receiver := readAstProduct test.receiver | throw "may-contain-strings-receiver"
  let .syntactic "ClassStringDisjunctionContents" [] 1 _ _ _ := receiver
    | throw "may-contain-strings-receiver"
  unless isGrammarAst classStringDisjunctionProduction receiver &&
      classStringLengths 8 receiver == some lengths do throw "may-contain-strings-receiver"
  let st := IrState.empty.assignLocal "this" (.ast receiver)
  match evalInst corpusProgram 1024 st func.body with
  | .ok (done, .returned) =>
    let some (.bool result) := done.returnValue | throw "may-contain-strings-result"
    unless result == test.result && done.nextAddr == st.nextAddr && done.namedHeap.isEmpty &&
        done.globals.isEmpty && done.stdout.isEmpty do throw "may-contain-strings-result"
  | _ => throw "may-contain-strings-result"

private def checkClassStringDisjunction (func : Func) (row : Row) : Except String Nat := do
  let callees ← checkDisjunctionDescent func
  unless row.reached && row.returned && row.errors == 0 && !row.unresolved && !row.hostBoundary &&
      row.siteCount == 0 && row.probes.isEmpty && row.deps == row.resolvedDeps &&
      callees.all row.deps.contains && row.deps.length == callees.length do
    throw "may-contain-strings-callee"
  let some cases := row.mayContainStringsCases | throw "may-contain-strings-entry"
  unless cases.map (·.fixture) == classStringDisjunctionFixtures.map (·.1) do
    throw "may-contain-strings-entry"
  for (test, (_, lengths)) in cases.zip classStringDisjunctionFixtures do
    checkClassStringDisjunctionCase func test lengths
  unless cases.any (·.result) && cases.any (fun test => !test.result) do throw "may-contain-strings-entry"
  return cases.length

private def classSetEntry (name : String) : Option (String × Nat × Nat) :=
  (["ClassUnion", "ClassIntersection", "ClassSubtraction"].flatMap fun production =>
    [0, 1].flatMap fun rhs =>
      (if production == "ClassUnion" then [0, 1] else [0]).map fun sub => (production, rhs, sub)).find?
    fun (production, rhs, sub) => name == s!"{production}[{rhs},{sub}].MayContainStrings"

private def classSetCallTemp (slot : Nat) (inst : Inst) : Except String Nat := do
  let .sdoCall (.temp temp) (.ref (.field (.var (.name "this")) (.math index))) "MayContainStrings" []
    := inst | throw "class-set-descent"
  unless index.num == Int.ofNat slot && index.den == 1 do throw "class-set-descent"
  return temp

private def checkClassSetShortCircuit (temp : Nat) (value : Bool) (inst : Inst) : Except String Unit := do
  let .if_ (.binary .eq (.ref (.var (.temp test))) (.bool compared)) (.seq [.return_ (.bool result)])
    (.seq []) false := inst | throw "class-set-branch"
  unless test == temp && compared == value && result == value do throw "class-set-branch"

private def checkClassSetReturn (temp : Nat) (inst : Inst) : Except String Unit := do
  let .return_ (.ref (.var (.temp returned))) := inst | throw "class-set-branch"
  unless returned == temp do throw "class-set-branch"

private def checkClassUnionTail (inst : Inst) : Except String Unit := do
  let .if_ (.exists (.field (.var (.name "this")) (.math index))) (.seq [call, result]) (.seq []) false
    := inst | throw "class-set-tail"
  unless index.num == 1 && index.den == 1 do throw "class-set-tail"
  checkClassSetReturn (← classSetCallTemp 1 call) result

private def checkClassSetDescent (func : Func) (production : String) (rhs : Nat) : Except String (List Nat) := do
  match production, rhs, func.body with
  | "ClassUnion", 0, .seq [tail, .return_ (.bool false)] =>
    checkClassUnionTail tail
    return [1]
  | "ClassUnion", 1, .seq [left, guard, tail, .return_ (.bool false)] =>
    checkClassSetShortCircuit (← classSetCallTemp 0 left) true guard
    checkClassUnionTail tail
    return [0, 1]
  | "ClassIntersection", _, .seq [left, leftGuard, right, rightGuard, .return_ (.bool true)] =>
    checkClassSetShortCircuit (← classSetCallTemp 0 left) false leftGuard
    checkClassSetShortCircuit (← classSetCallTemp 1 right) false rightGuard
    return [0, 1]
  | "ClassSubtraction", _, .seq [left, result] =>
    checkClassSetReturn (← classSetCallTemp 0 left) result
    return [0]
  | _, _, _ => throw "class-set-descent"

private partial def classSetFlagsOk : AstValue → Bool
  | .lexical _ _ _ => true
  | .syntactic production flags rhs children _ _ =>
    (match production with
     | "ClassContents" => flags == [true, true] && (rhs == 0 || rhs == 2)
     | "CharacterClassEscape" => flags == [true]
     | _ => flags.isEmpty) && children.all (fun child => child.all classSetFlagsOk)

private def checkClassSetCase (func : Func) (production : String) (rhs sub : Nat) (slots : List Nat)
    (test : SyntaxBooleanCase) : Except String (List (Option String)) := do
  let .ok receiver := readAstProduct test.receiver | throw "class-set-receiver"
  let .syntactic name [] index children _ _ := receiver | throw "class-set-receiver"
  let .ok subIdx := astSubIdx corpusProgram receiver | throw "class-set-receiver"
  let .ok source := astGrammarText 128 corpusProgram receiver | throw "class-set-receiver"
  unless name == production && index == rhs && subIdx == sub && isGrammarAst production receiver &&
      classSetFlagsOk receiver && source.toList.filter (· != ' ') == test.fixture.toList do
    throw "class-set-receiver"
  let st := IrState.empty.assignLocal "this" (.ast receiver)
  let .ok (done, .returned) := evalInst corpusProgram 4096 st func.body | throw "class-set-result"
  let some (.bool actual) := done.returnValue | throw "class-set-result"
  unless actual == test.result && done.namedHeap.isEmpty && done.globals.isEmpty && done.stdout.isEmpty do
    throw "class-set-result"
  slots.mapM fun slot => do
    let some child := children[slot]? | throw "class-set-receiver"
    match child with
    | none => return none
    | some child =>
      let .ok (some (_, callee)) := resolveSdo corpusProgram "MayContainStrings" child
        | throw "class-set-callee"
      return some callee.name

private def classSetRequiredCases (production : String) (rhs sub : Nat) : List (String × Bool) :=
  match production, rhs, sub with
  | "ClassUnion", 0, 0 => [("a-z", false)]
  | "ClassUnion", 0, 1 => [("a-za-z", false), ("a-z\\q{}", true)]
  | "ClassUnion", 1, 0 =>
    [("a", false), ("\\q{}", true), ("[\\q{}]", true), ("[^]", false),
      ("\\p{Basic_Emoji}", true), ("\\p{ASCII}", false), ("\\p{Script=Greek}", false),
      ("\\P{ASCII}", false), ("\\q{\\b}", false), ("\\q{\\b|\\b\\b}", true)]
  | "ClassUnion", 1, 1 => [("aa-z", false), ("a\\q{}", true), ("\\q{}\\q{}", true)]
  | "ClassIntersection", 0, _ =>
    [("a&&\\q{}", false), ("\\q{}&&a", false), ("\\q{}&&\\q{}", true)]
  | "ClassIntersection", 1, _ =>
    [("a&&\\q{}&&\\q{}", false), ("\\q{}&&\\q{}&&a", false), ("\\q{}&&\\q{}&&\\q{}", true)]
  | "ClassSubtraction", 0, _ => [("a--\\q{}", false), ("\\q{}--\\q{}", true)]
  | "ClassSubtraction", 1, _ => [("a--\\q{}--\\q{}", false), ("\\q{}--\\q{}--\\q{}", true)]
  | _, _, _ => []

private def sameCalleeSet (expected actual : List String) : Bool :=
  expected.length == actual.length && expected.all actual.contains

private def checkClassSet (func : Func) (row : Row) (production : String) (rhs sub : Nat) : Except String Nat := do
  let some cases := row.mayContainStringsCases | throw "class-set-entry"
  let some sites := row.mayContainStringsSites | throw "class-set-callee"
  let slots ← checkClassSetDescent func production rhs
  let some shape := corpusProgram.lookupRhsShape production rhs | throw "class-set-descent"
  let .none := corpusProgram.lookupFunc "DEFAULT:MayContainStrings" | throw "class-set-callee"
  let expected ← slots.mapM fun slot => do
    let some (child, optional) := shape.children[slot]? | throw "class-set-descent"
    unless optional == (production == "ClassUnion" && slot == 1) do throw "class-set-descent"
    if optional && sub == 0 then return []
    return (← mayContainStringsCallees 8 child).eraseDups
  unless row.reached && row.returned && row.errors == 0 && !row.unresolved && !row.hostBoundary &&
      row.siteCount == 0 && row.probes.isEmpty && row.deps == row.resolvedDeps &&
      sameCalleeSet expected.flatten.eraseDups row.deps &&
      expected.length == sites.length && (expected.zipWith sameCalleeSet sites).all id do
    throw "class-set-callee"
  let results := cases.map fun test => (test.fixture, test.result)
  let required := classSetRequiredCases production rhs sub
  let labels := cases.map (·.fixture)
  unless !required.isEmpty && required.all results.contains && labels.eraseDups.length == labels.length do
    throw "class-set-entry"
  let witnessed ← cases.mapM (checkClassSetCase func production rhs sub slots)
  for site in List.range expected.length do
    let targets := (witnessed.filterMap fun callees => (callees[site]?).join).eraseDups
    unless sameCalleeSet (expected[site]?.getD []) targets do throw "class-set-witnesses"
  return cases.length

private def bindingExpressionMethod := "ContainsExpression"

private structure BindingExpressionEntry where
  production : String
  rhs : Nat
  sub : Nat
  slots : List Nat

private def BindingExpressionEntry.name (entry : BindingExpressionEntry) : String :=
  s!"{entry.production}[{entry.rhs},{entry.sub}].{bindingExpressionMethod}"

private def BindingExpressionEntry.operations (entry : BindingExpressionEntry) : List String :=
  if entry.production == "BindingProperty" then ["IsComputedPropertyKey", bindingExpressionMethod]
  else List.replicate entry.slots.length bindingExpressionMethod

private def bindingExpressionEntry (name : String) : Option BindingExpressionEntry :=
  ([
    ⟨"ArrayBindingPattern", 0, 1, [1]⟩, ⟨"ArrayBindingPattern", 0, 3, [1]⟩,
    ⟨"ArrayBindingPattern", 2, 0, [0]⟩, ⟨"ArrayBindingPattern", 2, 1, [0, 2]⟩,
    ⟨"ArrayBindingPattern", 2, 2, [0]⟩, ⟨"ArrayBindingPattern", 2, 3, [0, 2]⟩,
    ⟨"BindingElementList", 1, 0, [0, 1]⟩,
    ⟨"BindingElisionElement", 0, 0, [1]⟩, ⟨"BindingElisionElement", 0, 1, [1]⟩,
    ⟨"BindingPropertyList", 1, 0, [0, 1]⟩, ⟨"BindingProperty", 1, 0, [0, 1]⟩,
    ⟨"BindingRestElement", 1, 0, [0]⟩, ⟨"ObjectBindingPattern", 3, 1, [0]⟩,
    ⟨"FormalParameterList", 1, 0, [0, 1]⟩, ⟨"FormalParameters", 4, 0, [0, 1]⟩
  ] : List BindingExpressionEntry).find? (fun entry => entry.name == name)

private def bindingExpressionTemp (slot : Nat) (operation : String) (inst : Inst) : Except String Nat := do
  let .sdoCall (.temp temp) (.ref (.field (.var (.name "this")) (.math index))) method []
    := inst | throw "binding-expression-descent"
  unless method == operation && index.num == Int.ofNat slot && index.den == 1 do
    throw "binding-expression-descent"
  return temp

private def checkBindingExpressionReturn (temp : Nat) (inst : Inst) : Except String Unit := do
  let .return_ (.ref (.var (.temp returned))) := inst | throw "binding-expression-branch"
  unless temp == returned do throw "binding-expression-branch"

private def checkBindingExpressionDescent (entry : BindingExpressionEntry) (func : Func) : Except String Unit := do
  match entry.slots.zip entry.operations, func.body with
  | [(slot, op)], .seq [call, result] =>
    checkBindingExpressionReturn (← bindingExpressionTemp slot op call) result
  | [(leftSlot, leftOp), (rightSlot, rightOp)],
      .seq [left, .let_ name (.ref (.var (.temp saved))),
        .if_ (.binary .eq (.ref (.var (.name tested))) (.bool true)) (.seq [.return_ (.bool true)])
          (.seq []) false, right, result] =>
    let leftTemp ← bindingExpressionTemp leftSlot leftOp left
    let rightTemp ← bindingExpressionTemp rightSlot rightOp right
    unless leftTemp == saved && name == tested && leftTemp != rightTemp do throw "binding-expression-branch"
    checkBindingExpressionReturn rightTemp result
  | [(leftSlot, leftOp), (rightSlot, rightOp)],
      .seq [left,
        .if_ (.binary .eq (.ref (.var (.temp tested))) (.bool expected)) (.seq [.return_ (.bool true)])
          (.seq []) false, right, result] =>
    let leftTemp ← bindingExpressionTemp leftSlot leftOp left
    let rightTemp ← bindingExpressionTemp rightSlot rightOp right
    unless expected && leftTemp == tested && leftTemp != rightTemp do throw "binding-expression-branch"
    checkBindingExpressionReturn rightTemp result
  | _, _ => throw "binding-expression-descent"

private def bindingChildVariants : List (String × Bool) → Nat → List (Nat × List (Option String))
  | [], sub => [(sub, [])]
  | (name, false) :: rest, sub =>
    (bindingChildVariants rest sub).map fun (index, children) => (index, some name :: children)
  | (name, true) :: rest, sub =>
    ((bindingChildVariants rest (2 * sub)).map fun (index, children) => (index, none :: children)) ++
      ((bindingChildVariants rest (2 * sub + 1)).map fun (index, children) => (index, some name :: children))

-- A production without its own SDO dispatches through its unique present child.
-- Every recursive body above first takes a proper child, including when dispatch
-- subsequently crosses one or more grammar alternatives with a single child.
private def bindingExpressionCallees : Nat → String → String → Except String (List String)
  | 0, _, _ => throw "binding-expression-callee"
  | fuel + 1, production, op => do
    let shapes := corpusProgram.grammar.filter (·.production == production)
    if shapes.isEmpty then throw "binding-expression-callee"
    let branches ← shapes.mapM fun shape =>
      (bindingChildVariants shape.children 0).mapM fun (sub, slots) => do
        let exact := s!"{production}[{shape.rhsIdx},{sub}].{op}"
        if (corpusProgram.lookupFunc exact).isSome then return [exact]
        let [child] := slots.filterMap id | throw "binding-expression-callee"
        bindingExpressionCallees fuel child op
    return branches.flatten.flatten.eraseDups

private def bindingExpressionSites (entry : BindingExpressionEntry) : Except String (List (List String)) := do
  let some shape := corpusProgram.lookupRhsShape entry.production entry.rhs | throw "binding-expression-descent"
  let some (_, children) := (bindingChildVariants shape.children 0).find? (·.1 == entry.sub)
    | throw "binding-expression-descent"
  (entry.slots.zip entry.operations).mapM fun (slot, op) => do
    unless (corpusProgram.lookupFunc s!"DEFAULT:{op}").isNone do throw "binding-expression-callee"
    let some (some child) := children[slot]? | throw "binding-expression-descent"
    bindingExpressionCallees 8 child op

private def bindingExpressionFlags : List (List Bool) :=
  [[false, false], [false, true], [true, false], [true, true]]

private def checkBindingExpressionCase (entry : BindingExpressionEntry) (func : Func) (test : SyntaxBooleanCase)
    : Except String (List Bool × List String) := do
  let .ok receiver := readAstProduct test.receiver | throw "binding-expression-receiver"
  let .syntactic name args rhs children _ _ := receiver | throw "binding-expression-receiver"
  let .ok sub := astSubIdx corpusProgram receiver | throw "binding-expression-receiver"
  let .ok source := astGrammarText 128 corpusProgram receiver | throw "binding-expression-receiver"
  unless name == entry.production && rhs == entry.rhs && sub == entry.sub &&
      bindingExpressionFlags.contains args && isGrammarAst name receiver &&
      source.toList.filter (· != ' ') == test.fixture.toList do throw "binding-expression-receiver"
  let st := IrState.empty.assignLocal "this" (.ast receiver)
  let .ok (done, .returned) := evalInst corpusProgram 4096 st func.body | throw "binding-expression-result"
  let some (.bool actual) := done.returnValue | throw "binding-expression-result"
  unless actual == test.result && done.nextAddr == st.nextAddr && done.namedHeap.isEmpty &&
      done.globals.isEmpty && done.stdout.isEmpty do throw "binding-expression-result"
  let callees ← (entry.slots.zip entry.operations).mapM fun (slot, op) => do
    let some (some child) := children[slot]? | throw "binding-expression-descent"
    let .ok (some (_, func)) := resolveSdo corpusProgram op child | throw "binding-expression-callee"
    return func.name
  return (args, callees)

private def checkBindingExpression (entry : BindingExpressionEntry) (func : Func) (row : Row) : Except String Nat := do
  let some cases := row.bindingExpressionCases | throw "binding-expression-entry"
  let some sites := row.bindingExpressionSites | throw "binding-expression-callee"
  checkBindingExpressionDescent entry func
  let expected ← bindingExpressionSites entry
  unless row.reached && row.returned && row.errors == 0 && !row.unresolved && !row.hostBoundary &&
      row.siteCount == 0 && row.probes.isEmpty && row.deps == row.resolvedDeps &&
      sameCalleeSet expected.flatten.eraseDups row.deps &&
      expected.length == sites.length && (expected.zipWith sameCalleeSet sites).all id do
    throw "binding-expression-callee"
  let witnessed ← cases.mapM (checkBindingExpressionCase entry func)
  let samples := witnessed.zip cases
  let fixtures (args : List Bool) :=
    samples.filterMap fun ((flags, _), test) => if flags == args then some (test.fixture, test.result) else none
  let baseline := fixtures [false, false]
  let labels := baseline.map (·.1)
  unless labels.eraseDups.length == labels.length && baseline.any (·.2) && baseline.any (fun test => !test.2) &&
      bindingExpressionFlags.all (fun flags => fixtures flags == baseline) do throw "binding-expression-entry"
  for site in List.range expected.length do
    let targets := (witnessed.filterMap fun (_, callees) => callees[site]?).eraseDups
    unless sameCalleeSet (expected[site]?.getD []) targets do throw "binding-expression-witnesses"
  return cases.length

private def arrowExpressionName := "ArrowParameters[1,0].ContainsExpression"

private def checkArrowExpressionCase (func : Func) (parse : Expr) (test : ArrowExpressionCase)
    : Except String (List Bool × Nat × Option String) := do
  let .ok receiver := readAstProduct test.receiver | throw "arrow-expression-receiver"
  let .syntactic "ArrowParameters" flags 1 [some cover] _ _ := receiver
    | throw "arrow-expression-receiver"
  let .syntactic "CoverParenthesizedExpressionAndArrowParameterList" params coverIndex _ _ _ := cover
    | throw "arrow-expression-receiver"
  let .ok source := astGrammarText 256 corpusProgram cover | throw "arrow-expression-receiver"
  unless isGrammarAst "ArrowParameters" receiver && bindingExpressionFlags.contains flags &&
      flags == params && params == test.params && source.trim == test.source.trim &&
      source.toList.filter (· != ' ') == test.fixture.toList do throw "arrow-expression-receiver"
  let request : ParseOracleRequest :=
    { source, production := "ArrowFormalParameters", params, clearLoc := false }
  let st := IrState.empty.assignLocal "this" (.ast receiver)
  match evalInst corpusProgram 4096 st func.body with
  | .error (.hostBoundary "EParse.oracle:ArrowFormalParameters") => pure ()
  | _ => throw "arrow-expression-parse"
  let run (parsed : Option AstValue) :=
    let program := { corpusProgram with parseOracleResults := [(request, parsed)] }
    evalInst program 4096 st func.body
  match test.parsed, test.result with
  | some json, some expected =>
    let .ok ast := readAstProduct json | throw "arrow-expression-parse"
    let .ok rendered := astGrammarText 256 corpusProgram ast | throw "arrow-expression-parse"
    unless isGrammarAst "ArrowFormalParameters" ast && astArgs ast == params && rendered.trim == source.trim do
      throw "arrow-expression-parse"
    let .ok (some (_, callee)) := resolveSdo corpusProgram bindingExpressionMethod ast
      | throw "arrow-expression-callee"
    let .ok (done, .returned) := run (some ast) | throw "arrow-expression-result"
    let some (.bool actual) := done.returnValue | throw "arrow-expression-result"
    unless actual == expected && done.nextAddr == st.nextAddr && done.namedHeap.isEmpty &&
        done.globals.isEmpty && done.stdout.isEmpty do throw "arrow-expression-result"
    return (flags, coverIndex, some callee.name)
  | none, none =>
    let program := { corpusProgram with parseOracleResults := [(request, none)] }
    let .ok (addr, afterParse) := evalExpr program 256 st parse | throw "arrow-expression-parse"
    let some (.list errors) := afterParse.lookupHeapValue addr | throw "arrow-expression-parse"
    unless errors.isEmpty && afterParse.nextAddr == st.nextAddr + 1 do throw "arrow-expression-parse"
    match run none with
    | .error (.typeMismatch "ISdoCall expects AST base") => return (flags, coverIndex, none)
    | _ => throw "arrow-expression-result"
  | _, _ => throw "arrow-expression-parse"

private def checkArrowExpression (func : Func) (row : Row) : Except String Nat := do
  let .seq [parse, call, result] := func.body | throw "arrow-expression-structure"
  let .let_ name (.parse (.ref (.field (.var (.name "this")) (.math child)))
      (.grammarSymbol "ArrowFormalParameters" [])) := parse | throw "arrow-expression-structure"
  let .sdoCall (.temp temp) (.ref (.var (.name receiver))) method [] := call
    | throw "arrow-expression-structure"
  let .return_ (.ref (.var (.temp returned))) := result | throw "arrow-expression-structure"
  unless child.num == 0 && child.den == 1 && name == receiver && method == bindingExpressionMethod &&
      temp == returned && (corpusProgram.lookupFunc s!"DEFAULT:{method}").isNone do throw "arrow-expression-structure"
  let .let_ _ parseExpr := parse | throw "arrow-expression-structure"
  -- The longest single-child chain goes through both the formal list and a
  -- binding property before dispatch, so allow more hops than a binding child.
  let expected ← (bindingExpressionCallees 16 "ArrowFormalParameters" method).mapError
    (fun _ => "arrow-expression-callee")
  let some cases := row.arrowExpressionCases | throw "arrow-expression-entry"
  let some callees := row.arrowExpressionCallees | throw "arrow-expression-callee"
  unless row.reached && row.returned && row.errors == 0 && !row.unresolved && !row.hostBoundary &&
      row.siteCount == 0 && row.probes.isEmpty && row.deps == row.resolvedDeps &&
      sameCalleeSet expected callees && sameCalleeSet expected row.deps do throw "arrow-expression-callee"
  let witnessed ← cases.mapM (checkArrowExpressionCase func parseExpr)
  let samples := witnessed.zip cases
  let fixtures (flags : List Bool) :=
    samples.filterMap fun ((actual, _, _), test) => if actual == flags then some (test.fixture, test.result) else none
  let baseline := fixtures [false, false]
  let labels := baseline.map (·.1)
  unless labels.eraseDups.length == labels.length && baseline.any (·.2 == some true) &&
      baseline.any (·.2 == some false) && baseline.filter (·.2.isNone) == [("(a+b)", none)] &&
      bindingExpressionFlags.all (fun flags => fixtures flags == baseline) do throw "arrow-expression-entry"
  let covers := (corpusProgram.grammar.filter (·.production == "CoverParenthesizedExpressionAndArrowParameterList"))
    |>.map (·.rhsIdx)
  for flags in bindingExpressionFlags do
    let successful := witnessed.filterMap fun (actual, cover, callee) =>
      if flags == actual then callee.map (cover, ·) else none
    unless (successful.map (·.1)).eraseDups.mergeSort == covers.mergeSort &&
        sameCalleeSet expected (successful.map (·.2)).eraseDups do throw "arrow-expression-coverage"
  return cases.length

private def checkDestructuringProbe (func : Func) (site : Expr) (probe : Probe) : Except String Unit := do
  let some json := probe.ast | throw "site-coverage"
  let .ok receiver := readAstProduct json | throw "site-coverage"
  let .syntactic "MemberExpression" _ 0 [some (.syntactic "PrimaryExpression" _ rhs _ _ _)] _ _ := receiver
    | throw "site-coverage"
  unless isGrammarAst "MemberExpression" receiver do throw "site-coverage"
  if let some index := probe.label.toNat? then
    unless index == rhs do throw "site-coverage"
  else
    let .ok text := astGrammarText 200 corpusProgram receiver | throw "site-coverage"
    unless text.trim == probe.label do throw "site-coverage"
  checkAstTypeOutcome func "IsDestructuring" site receiver probe.expected

private def checkDestructuring (func : Func) (row : Row) : Except String Nat := do
  let some site := firstChildTypeSite? corpusType_90 func | throw "site-coverage"
  let rhsIndices := (corpusProgram.grammar.filter (fun rhs => rhs.production == "PrimaryExpression")).map (·.rhsIdx)
  unless row.siteCount == 1 && !rhsIndices.isEmpty &&
      row.probes.all (fun p => p.site == 0 && p.kind == "destructuring-ast") &&
      row.probes.map (·.label) == rhsIndices.map toString ++ destructuringFixtures do
    throw "site-coverage"
  for probe in row.probes do
    checkDestructuringProbe func site probe
  return row.probes.length

private def noTearName := "IsNoTearConfiguration"

private def checkNoTearEntry (func : Func) (row : Row) : Except String Nat := do
  let [element, order] := func.params | throw "enum-entry-coverage"
  let .esmeta (.unknown (some "TypedArrayElementType")) _ := element.ty | throw "enum-entry-coverage"
  let .esmeta (.value (.elem _ _ _ _ _ _ _ _ (.fin orders) _ _ _ _ _ _ _ _)) _ := order.ty
    | throw "enum-entry-coverage"
  unless !element.optional && !order.optional && row.returned && !row.hostBoundary do
    throw "enum-entry-coverage"
  let some tags := row.enumSeedTypes | throw "enum-entry-coverage"
  let some cases := row.enumSeedCases | throw "enum-entry-coverage"
  unless tags.length == 12 && tags.eraseDups.length == 12 &&
      orders.length == 3 && orders.eraseDups.length == 3 && cases.length == 36 do
    throw "enum-entry-coverage"
  for tag in tags do
    for entry in orders do
      let [test] := cases.filter (fun test => test.element == tag && test.order == entry)
        | throw "enum-entry-coverage"
      let initial := (IrState.empty.assignLocal element.name (.enum tag)).assignLocal order.name (.enum entry)
      let .ok (st, .returned) := evalInst corpusProgram 64 initial func.body | throw "enum-entry-result"
      let some (.bool actual) := st.returnValue | throw "enum-entry-result"
      unless actual == test.expected && st.heap.isEmpty && st.namedHeap.isEmpty && st.stdout.isEmpty do
        throw "enum-entry-result"
  return cases.length


private def syntheticResolveName := "Record[SyntheticModuleRecord].ResolveExport"

private def syntheticExportFixtures : List (List String × String) :=
  [([], "x"), (["x"], "x"), (["x"], "X"), (["a", "b"], "b"), (["a", "b"], "c"), ([""], ""),
   (["x", "é"], "é")]

private def checkResolveExportCase (func : Func) (test : ResolveExportCase) : Except String Unit := do
  let [receiver, query, resolveSet] := func.params | throw "resolve-export-entry"
  let (exports, st) := IrState.empty.alloc (.list (test.exports.map Value.str))
  let (receiverValue, st) := st.alloc (.record "SyntheticModuleRecord" [("ExportNames", exports)])
  let st := (st.assignLocal receiver.name receiverValue).assignLocal query.name (.str test.query)
  let initial := if test.provided then
      let (emptySet, st) := st.alloc (.list [])
      st.assignLocal resolveSet.name emptySet
    else st
  let .ok (done, .returned) := evalInst corpusProgram 48 initial func.body | throw "resolve-export-result"
  unless done.namedHeap.isEmpty && done.stdout.isEmpty && done.globals.isEmpty do
    throw "resolve-export-result"
  match done.returnValue with
  | some .null =>
    unless !test.hit && done.nextAddr == initial.nextAddr do throw "resolve-export-result"
  | some value =>
    let some (.record "ResolvedBindingRecord" fields) := done.lookupHeapValue value | throw "resolve-export-result"
    let some (_, actualModule) := fields.find? (fun field => field.1 == "Module") | throw "resolve-export-result"
    let some (_, .str binding) := fields.find? (fun field => field.1 == "BindingName") | throw "resolve-export-result"
    unless test.hit && fields.length == 2 && binding == test.query &&
        scalarValueEq actualModule receiverValue && scalarValueEq value (.addr initial.nextAddr) &&
        done.nextAddr == initial.nextAddr + 1 do
      throw "resolve-export-result"
  | none => throw "resolve-export-result"

private def checkResolveExportEntry (func : Func) (row : Row) : Except String Nat := do
  let [receiver, query, resolveSet] := func.params | throw "resolve-export-entry"
  let .esmeta (.unknown (some "ListOfRecordsWithFields[[Module]](aModuleRecord)And[[ExportName]](aString)")) _ :=
    resolveSet.ty | throw "resolve-export-entry"
  unless !receiver.optional && !query.optional && resolveSet.optional &&
      !(instNameUses func.body []).contains resolveSet.name && row.returned && !row.hostBoundary &&
      row.deps.isEmpty && row.siteCount == 0 && row.probes.isEmpty do
    throw "resolve-export-entry"
  let some cases := row.resolveExportCases | throw "resolve-export-entry"
  unless cases.length == 2 * syntheticExportFixtures.length do throw "resolve-export-entry"
  for (exports, query) in syntheticExportFixtures do
    for provided in [false, true] do
      let [test] := cases.filter (fun test =>
        test.exports == exports && test.query == query && test.provided == provided)
        | throw "resolve-export-entry"
      checkResolveExportCase func test
  return cases.length


private def syntheticSetName := "SetSyntheticModuleExport"

private def syntheticSetFixtures := ["a", "b", "hidden", "unlinked"]

private def checkSyntheticSetCase (func : Func) (test : SyntheticSetCase) : Except String Unit := do
  let [receiver, exportName, exportValue] := func.params | throw "synthetic-set-entry"
  let linked := test.fixture != "unlinked"
  let query := if linked then test.fixture else "a"
  let replacement := Value.str ("after-" ++ query)
  let keys := ["a", "b", "hidden"]
  let (bindings, st) := keys.foldl
    (fun (entries, st) key =>
      let (binding, next) := st.alloc (.record "MutableBinding" [
        ("__BOUND_VALUE__", .str ("before-" ++ key)), ("__STRICT__", .bool false),
        ("__INITIALIZED__", .bool true)])
      (entries ++ [(Value.str key, binding)], next))
    (([] : List (Value × Value)), IrState.empty)
  let (map, st) := st.alloc (.map bindings)
  let .ok (setter, st) := evalExpr corpusProgram 16 st (.clo bindingMapFunction [])
    | throw "synthetic-set-result"
  let (env, st) := st.alloc (.record "ModuleEnvironmentRecord" [("__MAP__", map), ("SetMutableBinding", setter)])
  let (exports, st) := st.alloc (.list [.str "a", .str "b"])
  let (moduleAddr, st) := st.alloc (.record "SyntheticModuleRecord"
    [("ExportNames", exports), ("Environment", if linked then env else .enum "empty")])
  let initial := st.assignLocal receiver.name moduleAddr
  let initial := initial.assignLocal exportName.name (.str query)
  let initial := initial.assignLocal exportValue.name replacement
  match evalInst corpusProgram 144 initial func.body with
  | .error .assertionFailure =>
    unless !test.updated do throw "synthetic-set-result"
  | .ok (done, .returned) =>
    let some (.enum "unused") := done.returnValue | throw "synthetic-set-result"
    unless test.updated && done.namedHeap.isEmpty && done.stdout.isEmpty && done.globals.isEmpty &&
        done.nextAddr == initial.nextAddr + 1 do
      throw "synthetic-set-result"
    for (key, (_, binding)) in keys.zip bindings do
      let expected := if key == query then replacement else Value.str ("before-" ++ key)
      let .ok bound := stateLookupField corpusProgram done binding (.str "__BOUND_VALUE__")
        | throw "synthetic-set-result"
      let .ok (.bool false) := stateLookupField corpusProgram done binding (.str "__STRICT__")
        | throw "synthetic-set-result"
      let .ok (.bool true) := stateLookupField corpusProgram done binding (.str "__INITIALIZED__")
        | throw "synthetic-set-result"
      unless scalarValueEq expected bound do throw "synthetic-set-result"
  | _ => throw "synthetic-set-result"

private def syntheticProbeKeys (probeKeys : List String) : List String :=
  let (before, after) := probeKeys.span (· < "record:SyntheticModuleRecord")
  before ++ ["record:SyntheticModuleRecord"] ++ after

private def checkSyntheticSetEntry (candidates : List Func) (probeKeys : List String)
    (func : Func) (row : Row) : Except String Nat := do
  unless row.returned && !row.hostBoundary && !row.unresolved &&
      row.deps == [bindingMapFunction] && row.resolvedDeps == [bindingMapFunction] do
    throw "synthetic-set-callee"
  let some cases := row.syntheticSetCases | throw "synthetic-set-entry"
  unless cases.length == syntheticSetFixtures.length do throw "synthetic-set-entry"
  for fixture in syntheticSetFixtures do
    let [test] := cases.filter (fun test => test.fixture == fixture) | throw "synthetic-set-entry"
    checkSyntheticSetCase func test
  let sites := instAllTypeSites func.body
  let [(_, site)] := sites | throw "site-coverage"
  unless (completionVar? site corpusType_6).isSome do throw "site-coverage"
  let checks ← checkCompletion candidates (syntheticProbeKeys probeKeys) func row
  return checks + cases.length

private def syntheticLinkName := "Record[SyntheticModuleRecord].Link"

private def syntheticLinkFixtures : List (String × List String) :=
  [("empty", []), ("one", ["a"]), ("two", ["b", "a"]), ("duplicate", ["a", "a"])]

private def checkSyntheticLinkCase (program : Program) (func : Func) (test : SyntheticSetCase)
    (names : List String) : Except String Unit := do
  let [receiver] := func.params | throw "synthetic-link-entry"
  let (outer, st) := IrState.empty.alloc (.record "DeclarativeEnvironmentRecord" [])
  let (realm, st) := st.alloc (.record "RealmRecord" [("GlobalEnv", outer)])
  let (exports, st) := st.alloc (.list (names.map Value.str))
  let (moduleAddr, st) := st.alloc (.record "SyntheticModuleRecord"
    [("Realm", realm), ("Environment", .undef), ("ExportNames", exports)])
  let initial := st.assignLocal receiver.name moduleAddr
  match evalInst program 256 initial func.body with
  | .error .assertionFailure =>
    unless !test.updated && test.fixture == "duplicate" do throw "synthetic-link-result"
  | .ok (done, .returned) =>
    let some result := done.returnValue | throw "synthetic-link-result"
    let some (.record "CompletionRecord" fields) := done.lookupHeapValue result | throw "synthetic-link-result"
    let some (.enum "normal") := lookupBy fields "Type" | throw "synthetic-link-result"
    let some (.enum "unused") := lookupBy fields "Value" | throw "synthetic-link-result"
    let some (.enum "empty") := lookupBy fields "Target" | throw "synthetic-link-result"
    let .ok env := stateLookupField program done moduleAddr (.str "Environment")
      | throw "synthetic-link-result"
    let some (.record "ModuleEnvironmentRecord" envFields) := done.lookupHeapValue env
      | throw "synthetic-link-result"
    let some actualOuter := lookupBy envFields "OuterEnv" | throw "synthetic-link-result"
    let some (.clo "CreateImportBinding" _) := lookupBy envFields "CreateImportBinding"
      | throw "synthetic-link-constructor"
    let some mapAddr := lookupBy envFields "__MAP__" | throw "synthetic-link-result"
    let some (.map entries) := done.lookupHeapValue mapAddr | throw "synthetic-link-result"
    unless test.updated && test.fixture != "duplicate" && fields.length == 3 &&
        entries.length == names.length && scalarValueEq outer actualOuter &&
        done.stdout.isEmpty && done.namedHeap.isEmpty && done.globals.isEmpty do
      throw "synthetic-link-result"
    for name in names do
      let some addr := lookupValue entries (.str name) | throw "synthetic-link-result"
      let some (.record "MutableBinding" binding) := done.lookupHeapValue addr | throw "synthetic-link-result"
      let some .undef := lookupBy binding "__BOUND_VALUE__" | throw "synthetic-link-result"
      let some (.bool true) := lookupBy binding "__INITIALIZED__" | throw "synthetic-link-result"
      let some (.bool true) := lookupBy binding "__MUTABLE__" | throw "synthetic-link-result"
      let some (.bool false) := lookupBy binding "__STRICT__" | throw "synthetic-link-result"
      if let some (.bool true) := lookupBy binding "__MAYBE_DELETED__" then throw "synthetic-link-result"
  | _ => throw "synthetic-link-result"

private def checkSyntheticLinkEntry (candidates : List Func) (probeKeys : List String)
    (func : Func) (row : Row) : Except String Nat := do
  let dependencies := ["NewModuleEnvironment", "NormalCompletion",
    "Record[DeclarativeEnvironmentRecord].CreateMutableBinding",
    "Record[DeclarativeEnvironmentRecord].InitializeBinding"]
  unless row.returned && !row.hostBoundary && !row.unresolved &&
      row.deps == dependencies && row.resolvedDeps == dependencies do
    throw "synthetic-link-callee"
  let some cases := row.syntheticLinkCases | throw "synthetic-link-entry"
  unless cases.length == syntheticLinkFixtures.length do throw "synthetic-link-entry"
  for (fixture, names) in syntheticLinkFixtures do
    let [test] := cases.filter (fun test => test.fixture == fixture) | throw "synthetic-link-entry"
    checkSyntheticLinkCase corpusProgram func test names
  let checks ← checkCompletion candidates (syntheticProbeKeys probeKeys) func row
  return checks + cases.length

private def defaultExportCreator := "CreateDefaultExportSyntheticModule"
private def defaultExportName := "CreateDefaultExportSyntheticModule:clo0"
private def defaultExportEvaluator := "Record[SyntheticModuleRecord].Evaluate"

private def checkDefaultExportReceiver (creator evaluate : Func) (receipt : CaptureReceipt) :
    Except String Unit := do
  let [captured] := receipt.captures | throw "default-export-receiver"
  let [entry] := receipt.interface | throw "default-export-receiver"
  let [input] := creator.params | throw "default-export-receiver"
  let [receiver] := evaluate.params | throw "default-export-receiver"
  let .seq [_, .let_ closureLocal (.clo target [captureName]), .return_ (.record tag fields)] := creator.body
    | throw "default-export-receiver"
  let some (.ref (.var (.name stored))) := lookupBy fields "EvaluationSteps" | throw "default-export-receiver"
  unless receipt.creator == creator.name && target == receipt.target &&
      captured.name == input.name && captured.type == "ESValue" && captureName == input.name &&
      entry.type == "Record[SyntheticModuleRecord]" && tag == "SyntheticModuleRecord" &&
      stored == closureLocal do
    throw "default-export-receiver"
  let calls := (leafInstructions evaluate.body).zip (leafInstructions evaluate.body).tail
  let usesReceiver := calls.filter fun
    | (.let_ read (.ref (.field (.var (.name owner)) (.str "EvaluationSteps"))),
        .call _ (.ref (.var (.name steps))) [.ref (.var (.name argument))]) =>
      read == steps && owner == receiver.name && argument == owner
    | _ => false
  unless usesReceiver.length == 1 do throw "default-export-receiver"

private def checkDefaultExportCase (program : Program) (creator : Func) (test : SyntheticSetCase) :
    Except String Unit := do
  let [input] := creator.params | throw "default-export-entry"
  let replacement := match test.fixture with
    | "null" => Value.null
    | "undefined" => Value.undef
    | _ => Value.str "captured value"
  let linked := test.fixture != "unlinked"
  let (realm, st) := IrState.empty.alloc (.record "RealmRecord" [])
  let (context, st) := st.alloc (.record "ExecutionContext" [("Realm", realm)])
  let (stack, st) := st.alloc (.list [context])
  let st := (st.assignGlobal "EXECUTION_STACK" stack).assignLocal input.name replacement
  let .ok (created, .returned) := evalInst program 80 st creator.body | throw "default-export-result"
  let some moduleAddr := created.returnValue | throw "default-export-result"
  let (binding, st) := created.alloc (.record "MutableBinding" [
    ("__BOUND_VALUE__", .str "before-default"), ("__STRICT__", .bool false), ("__INITIALIZED__", .bool true)])
  let (map, st) := st.alloc (.map [(.str "default", binding)])
  let .ok (setter, st) := evalExpr program 16 st (.clo bindingMapFunction []) | throw "default-export-result"
  let (env, st) := st.alloc (.record "ModuleEnvironmentRecord" [("__MAP__", map), ("SetMutableBinding", setter)])
  let initial := st.assignLocal "module" moduleAddr
  let moduleRef := Ref.var (.name "module")
  let envSlot := Ref.field moduleRef (.str "Environment")
  let steps := Expr.ref (.field moduleRef (.str "EvaluationSteps"))
  let call := Inst.call (.name "result") steps [.ref moduleRef]
  let body := if linked then .seq [.assign envSlot (.ref (.var (.name "linkedEnv"))), call] else call
  match evalInst program 240 (initial.assignLocal "linkedEnv" env) body with
  | .error .assertionFailure =>
    unless !test.updated && !linked do throw "default-export-result"
  | .ok (done, .normal) =>
    let some result := done.lookupLocal "result" | throw "default-export-result"
    let .ok (.enum "normal") := stateLookupField program done result (.str "Type") | throw "default-export-result"
    let .ok (.enum "unused") := stateLookupField program done result (.str "Value") | throw "default-export-result"
    let .ok (.enum "empty") := stateLookupField program done result (.str "Target") | throw "default-export-result"
    let .ok bound := stateLookupField program done binding (.str "__BOUND_VALUE__") | throw "default-export-result"
    unless test.updated && linked && scalarValueEq replacement bound && done.stdout.isEmpty &&
        done.namedHeap.isEmpty && done.nextAddr == initial.nextAddr + 2 do
      throw "default-export-result"
  | _ => throw "default-export-result"

private def checkDefaultExportEntry (candidates : List Func) (probeKeys : List String)
    (func : Func) (row : Row) : Except String Nat := do
  let some receipt := row.captureReceipt | throw "default-export-receiver"
  let some creator := corpusProgram.lookupFunc defaultExportCreator | throw "default-export-receiver"
  let some evaluate := corpusProgram.lookupFunc defaultExportEvaluator | throw "default-export-receiver"
  checkDefaultExportReceiver creator evaluate receipt
  unless row.returned && !row.unresolved &&
      row.deps == ["NormalCompletion", syntheticSetName] && row.resolvedDeps == row.deps do
    throw "default-export-callee"
  let some cases := row.syntheticSetCases | throw "default-export-entry"
  let fixtures := ["text", "null", "undefined", "unlinked"]
  unless cases.length == fixtures.length do throw "default-export-entry"
  let program := { corpusProgram with funcs := func ::
    (corpusProgram.funcs.entries.filter (fun candidate => candidate.name != func.name)) }
  for fixture in fixtures do
    let [test] := cases.filter (fun test => test.fixture == fixture) | throw "default-export-entry"
    checkDefaultExportCase program creator test
  let checks ← checkCompletion candidates (syntheticProbeKeys probeKeys) func row
  return checks + cases.length

private def byteListInput (bytes : List Nat) : List Value :=
  bytes.map (fun byte => .math (.ofInt (Int.ofNat byte)))

private def matchesByteList (st : IrState) (address : Value) (expected : List Value) : Bool :=
  match st.lookupHeapValue address with
  | some (.list actual) => actual.length == expected.length && (actual.zipWith scalarValueEq expected).all id
  | _ => false

private def checkByteListEntry (func : Func) (row : Row) : Except String Nat := do
  let some cases := row.byteListCases | throw "byte-list-entry"
  let bitwise := row.name == "ByteListBitwiseOp"
  let a := [0, 255, 15, 128]
  let b := [255, 255, 240, 128]
  let shorter := [0, 255, 15]
  let inputs : List (String × List Nat × List Nat) :=
    if bitwise then
      (["&", "^", "|"].flatMap fun op => [(op, [], []), (op, a, b)]) ++
        [("&", a, shorter), ("&", shorter, a), ("?", [0], [0])]
    else [("", [], []), ("", a, a), ("", a, b), ("", a, shorter), ("", shorter, a)]
  unless row.returned && !row.hostBoundary && row.siteCount == 0 && row.probes.isEmpty && row.deps.isEmpty &&
      cases.map (fun test => (test.op, test.left, test.right)) == inputs do
    throw "byte-list-entry"
  let (op, leftParam, rightParam) ← match func.params with
    | [op, left, right] =>
        if bitwise then pure (some op.name, left, right) else throw "byte-list-entry"
    | [left, right] =>
        if bitwise then throw "byte-list-entry" else pure (none, left, right)
    | _ => throw "byte-list-entry"
  for test in cases do
    let left := byteListInput test.left
    let right := byteListInput test.right
    let (lhs, st) := IrState.empty.alloc (.list left)
    let (rhs, st) := st.alloc (.list right)
    let st := (st.assignLocal leftParam.name lhs).assignLocal rightParam.name rhs
    let st := match op with
      | some name => st.assignLocal name (.str test.op)
      | none => st
    match evalInst corpusProgram 512 st func.body with
    | .error .assertionFailure =>
      let .null := test.result | throw "byte-list-result"
      unless bitwise &&
          (test.left.length != test.right.length || test.op == "?") do
        throw "byte-list-result"
    | .ok (done, .returned) =>
      unless matchesByteList done lhs left && matchesByteList done rhs right &&
          done.namedHeap.isEmpty && done.globals.isEmpty && done.stdout.isEmpty do
        throw "byte-list-result"
      let some actual := done.returnValue | throw "byte-list-result"
      if bitwise then
        let .ok expected := (Lean.fromJson? test.result : Except String (List Nat)) | throw "byte-list-result"
        unless expected.length == test.left.length && expected.all (· < 256) &&
            !scalarValueEq actual lhs && !scalarValueEq actual rhs && done.nextAddr == st.nextAddr + 1 &&
            matchesByteList done actual (byteListInput expected) do
          throw "byte-list-result"
      else
        let .ok expected := test.result.getBool? | throw "byte-list-result"
        unless scalarValueEq actual (.bool expected) && done.nextAddr == st.nextAddr do throw "byte-list-result"
    | _ => throw "byte-list-result"
  return cases.length

private def hostFinalizeImportMetaName := "HostFinalizeImportMeta"
private def hostGetImportMetaPropertiesName := "HostGetImportMetaProperties"
private def hostEnqueueCleanupName := "HostEnqueueFinalizationRegistryCleanupJob"

private def isHostEntryName (name : String) : Bool :=
  name == hostFinalizeImportMetaName || name == hostGetImportMetaPropertiesName || name == hostEnqueueCleanupName

private def hostEntryExpected (name : String) : List (String × String) :=
  if name == hostFinalizeImportMetaName then [("null-null", "enum:unused")]
  else if name == hostGetImportMetaPropertiesName then [("null", "empty-list")]
  else if name == hostEnqueueCleanupName then
    [("empty-cells", "enum:unused"), ("missing-cells", "assertion"), ("missing-cleanup-callback", "assertion")]
  else []

private def hostEntryState (func : Func) (fixture : String) : Except String IrState := do
  if func.name == hostFinalizeImportMetaName then
    unless fixture == "null-null" do throw "host-entry-fixture"
    let [importMeta, moduleRecord] := func.params | throw "host-entry-entry"
    return (IrState.empty.assignLocal importMeta.name .null).assignLocal moduleRecord.name .null
  else if func.name == hostGetImportMetaPropertiesName then
    unless fixture == "null" do throw "host-entry-fixture"
    let [moduleRecord] := func.params | throw "host-entry-entry"
    return IrState.empty.assignLocal moduleRecord.name .null
  else if func.name == hostEnqueueCleanupName then
    unless ["empty-cells", "missing-cells", "missing-cleanup-callback"].contains fixture do
      throw "host-entry-fixture"
    let [registryParam] := func.params | throw "host-entry-entry"
    let (cells, st) := IrState.empty.alloc (.list [])
    let cellFields : List (String × Value) := if fixture == "missing-cells" then [] else [("Cells", cells)]
    let callbackFields : List (String × Value) :=
      if fixture == "missing-cleanup-callback" then [] else [("CleanupCallback", .null)]
    let (registry, st) := st.alloc (.record "FinalizationRegistry" (cellFields ++ callbackFields))
    return st.assignLocal registryParam.name registry
  else
    throw "host-entry-entry"

private def checkHostEntryCase (program : Program) (func : Func) (test : HostEntryCase) : Except String Unit := do
  let initial ← hostEntryState func test.fixture
  match evalInst program 256 initial func.body with
  | .error .assertionFailure =>
    unless test.result == "assertion" do throw "host-entry-result"
  | .ok (done, .returned) =>
    if test.result == "assertion" then throw "host-entry-result"
    unless done.namedHeap.isEmpty && done.stdout.isEmpty && done.globals.isEmpty do
      throw "host-entry-result"
    if test.result == "enum:unused" then
      let some (.enum "unused") := done.returnValue | throw "host-entry-result"
    else if test.result == "empty-list" then
      let some value := done.returnValue | throw "host-entry-result"
      let some (.list []) := done.lookupHeapValue value | throw "host-entry-result"
    else
      throw "host-entry-result"
  | _ => throw "host-entry-result"

private def checkHostEntry (func : Func) (row : Row) : Except String Nat := do
  let expected := hostEntryExpected row.name
  if expected.isEmpty then throw "host-entry-entry"
  unless row.hostBoundary && row.reached && row.returned && row.errors == 0 && !row.unresolved do
    throw "host-entry-entry"
  if row.name == hostEnqueueCleanupName then
    unless row.deps == ["CleanupFinalizationRegistry", "Completion"] &&
        row.resolvedDeps == row.deps && row.siteCount == 1 && !row.probes.isEmpty do
      throw "host-entry-callee"
  else
    unless row.deps.isEmpty && row.resolvedDeps.isEmpty && row.siteCount == 0 && row.probes.isEmpty do
      throw "host-entry-callee"
  let some cases := row.hostEntryCases | throw "host-entry-entry"
  unless cases.map (fun test => (test.fixture, test.result)) == expected do throw "host-entry-entry"
  for test in cases do
    checkHostEntryCase corpusProgram func test
  return cases.length

private def checkLowering (candidates : List Func) (probeKeys : List String) (row : Row) : Except String Nat := do
  let some func := candidates.find? (fun func => func.name == row.name) | .error "missing-lowering"
  let tokens := (funcT func).toList
  unless " ".intercalate tokens == row.tokens && func.hostBoundary == row.hostBoundary do
    throw "structural-mismatch"
  unless (tokens.filter (· == "ETypeCheck")).length == row.siteCount do throw "site-coverage"
  unless lexicalSdoSites func.body == row.lexicalSdoCount do throw "lexical-resolution"
  if let some structural := row.returnStructural then
    unless structural == hasReturnStructure func do throw "return-structure"
  let .ok () := checkCaptureEvidence row | .error "capture-context"
  if isHostEntryName row.name && row.reached then
    let entryChecks ← checkHostEntry func row
    if row.name == hostEnqueueCleanupName then
      let probeChecks ← checkCompletion candidates probeKeys func row
      return entryChecks + probeChecks
    return entryChecks
  unless row.hostEntryCases.isNone do throw "host-entry-entry"
  if (row.name == "ByteListBitwiseOp" || row.name == "ByteListEqual") && row.reached then
    return ← checkByteListEntry func row
  unless row.byteListCases.isNone do throw "byte-list-entry"
  if [parenthesizedDefinitionName, parenthesizedHasName, parenthesizedAssignmentTarget].contains row.name &&
      row.reached && !row.unresolved then
    return ← checkParenthesizedDefinition func row
  unless row.parenthesizedDefinitionCases.isNone do throw "parenthesized-entry"
  if row.name == classStringDisjunctionName && (row.mayContainStringsCases.isSome ||
      (row.reached && !row.unresolved && row.deps.contains classStringDisjunctionName)) then
    return ← checkClassStringDisjunction func row
  if let some (production, rhs, sub) := classSetEntry row.name then
    if row.mayContainStringsCases.isSome || row.mayContainStringsSites.isSome then
      return ← checkClassSet func row production rhs sub
  unless row.mayContainStringsCases.isNone && row.mayContainStringsSites.isNone do
    throw "may-contain-strings-entry"
  if let some (production, rhs, fixtures) := containsArgumentsEntry row.name then
    if row.reached && !row.unresolved then
      return ← checkContainsArguments func row production rhs fixtures
  unless row.containsArgumentsCases.isNone do throw "contains-arguments-entry"
  if row.name == identifierStringValueName &&
      (row.identifierStringValueGrammar.isSome || row.identifierStringValueCases.isSome) then
    return ← checkIdentifierStringValue func row
  unless row.identifierStringValueGrammar.isNone && row.identifierStringValueCases.isNone do
    throw "identifier-string-value-entry"
  if row.name == importsBoundNamesEntry.name && (row.importsBoundNamesCases.isSome || row.importsBoundNamesSites.isSome) then
    return ← checkChildList importsBoundNamesEntry func row row.importsBoundNamesCases row.importsBoundNamesSites
  unless row.importsBoundNamesCases.isNone && row.importsBoundNamesSites.isNone do
    throw "imports-bound-names-entry"
  if row.name == topLevelLexicalEntry.name && (row.topLevelLexicalCases.isSome || row.topLevelLexicalSites.isSome) then
    return ← checkChildList topLevelLexicalEntry func row row.topLevelLexicalCases row.topLevelLexicalSites
  unless row.topLevelLexicalCases.isNone && row.topLevelLexicalSites.isNone do
    throw "top-level-lexical-declarations-entry"
  if row.name == classPrivateBoundIdentifiersEntry.name &&
      (row.classPrivateBoundIdentifiersCases.isSome || row.classPrivateBoundIdentifiersSites.isSome) then
    return ← checkChildList classPrivateBoundIdentifiersEntry func row
      row.classPrivateBoundIdentifiersCases row.classPrivateBoundIdentifiersSites
  unless row.classPrivateBoundIdentifiersCases.isNone && row.classPrivateBoundIdentifiersSites.isNone do
    throw "class-private-bound-identifiers-entry"
  if let some entry := bindingExpressionEntry row.name then
    if row.bindingExpressionCases.isSome || row.bindingExpressionSites.isSome then
      return ← checkBindingExpression entry func row
  unless row.bindingExpressionCases.isNone && row.bindingExpressionSites.isNone do
    throw "binding-expression-entry"
  if row.name == arrowExpressionName && (row.arrowExpressionCases.isSome || row.arrowExpressionCallees.isSome) then
    return ← checkArrowExpression func row
  unless row.arrowExpressionCases.isNone && row.arrowExpressionCallees.isNone do throw "arrow-expression-entry"
  if row.name == privateBoundIdentifiersName &&
      (row.privateBoundIdentifiersGrammar.isSome || row.privateBoundIdentifiersCases.isSome) then
    return ← checkPrivateBoundIdentifiers func row
  unless row.privateBoundIdentifiersGrammar.isNone && row.privateBoundIdentifiersCases.isNone do
    throw "private-bound-identifiers-entry"
  if row.name == syntheticResolveName && row.reached then
    unless row.enumSeedTypes.isNone && row.enumSeedCases.isNone do throw "enum-entry-coverage"
    return ← checkResolveExportEntry func row
  unless row.resolveExportCases.isNone do throw "resolve-export-entry"
  if row.name == syntheticSetName && row.syntheticSetCases.isSome then
    unless row.enumSeedTypes.isNone && row.enumSeedCases.isNone do throw "enum-entry-coverage"
    return ← checkSyntheticSetEntry candidates probeKeys func row
  if row.name == syntheticLinkName && (row.syntheticLinkCases.isSome || (row.reached && !row.unresolved)) then
    unless row.enumSeedTypes.isNone && row.enumSeedCases.isNone do throw "enum-entry-coverage"
    return ← checkSyntheticLinkEntry candidates probeKeys func row
  unless row.syntheticLinkCases.isNone do throw "synthetic-link-entry"
  if row.name == defaultExportName && row.reached && row.errors == 0 then
    return ← checkDefaultExportEntry candidates probeKeys func row
  unless row.syntheticSetCases.isNone do throw "synthetic-set-entry"
  if row.name == noTearName && row.reached then
    unless row.siteCount == 0 && row.probes.isEmpty do throw "site-coverage"
    return ← checkNoTearEntry func row
  unless row.enumSeedTypes.isNone && row.enumSeedCases.isNone do throw "enum-entry-coverage"
  if row.siteCount == 0 then
    unless row.probes.isEmpty do throw "site-coverage"
    return 0
  else if row.name == "IsSharedArrayBuffer" then
    checkArrayBufferData candidates func row
  else if row.name == "IsPropertyReference" then
    checkReferenceField candidates probeKeys func row 1 "Base" corpusType_125
  else if row.name == "IsPrivateReference" then
    checkReferenceField candidates probeKeys func row 0 "ReferencedName" corpusType_290
  else if isDeclarationTypeSite row.name then
    checkDeclarationTypes func row
  else if row.name == destructuringFunction then
    checkDestructuring func row
  else if row.siteCount == 1 && row.probes.all (·.site == 0) &&
      row.probes.map (fun probe => s!"{probe.kind}:{probe.label}") == probeKeys then
    -- IsCallable stays on the named-parameter path. A temp completion check does not match it.
    if let some (localName, site) := directRecordSite? func then
      for probe in row.probes do
        checkOutcome candidates localName site probe
      return row.probes.length
    else
      checkCompletion candidates probeKeys func row
  else
    checkCompletion candidates probeKeys func row

private def checkPin (row : Row) : Except String Unit := do
  unless row.reached do throw "pin-not-reached"
  unless row.returned || row.returnTyUsable || (row.returnStructural == some true && !row.hostBoundary) do throw "pin-no-return"
  unless row.errors == 0 do throw "pin-type-error"
  unless row.resolvedDeps.all (fun dep => row.deps.contains dep) do throw "unresolved-callee"
  if row.unresolved then throw "unresolved-callee"
  let .ok () := checkSlotResolutionEvidence row | .error "slot-resolution"

private def closedRows (rows : List Row) : Nat → List Row
  | 0 => rows
  | fuel + 1 =>
    let next := rows.filter (fun row => row.deps.all (fun name => rows.any (·.name == name)))
    if next.length == rows.length then rows else closedRows next fuel

private def requireRefusal {α : Type} (expected : String) (result : Except String α) : IO Unit := do
  match result with
  | .error got =>
    unless got == expected do throw (IO.userError s!"expected {expected}, got {got}")
  | .ok _ => throw (IO.userError s!"mutant accepted for {expected}")
  IO.println s!"MUTANT REFUSED {expected}"

private def checkChildListRefusals (entry : ChildListEntry α) (funcs : List Func) (row : Row)
    (cases : Option (List (ChildListCase α))) (sites : Option (List (List String))) : IO Nat := do
  let some func := funcs.find? (fun func => func.name == entry.name)
    | throw (IO.userError s!"missing {entry.unit} lowering")
  let some (first :: rest) := cases | throw (IO.userError s!"missing {entry.unit} controls")
  let some (flags, _) := entry.fixtures.head? | throw (IO.userError s!"missing {entry.unit} fixtures")
  let .seq (.sdoCall lhs _ method args :: tail) := func.body
    | throw (IO.userError s!"missing {entry.unit} call")
  let redirected := { func with body := .seq (.sdoCall lhs (.ref (.var (.name "this"))) method args :: tail) }
  requireRefusal s!"{entry.unit}-descent" (checkChildList entry redirected row cases sites)
  requireRefusal s!"{entry.unit}-entry" (checkChildList entry func row (some rest) sites)
  requireRefusal s!"{entry.unit}-callee"
    (checkChildList entry func { row with deps := row.deps.filter (· != entry.name) } cases sites)
  requireRefusal s!"{entry.unit}-callee" (checkChildList entry func row cases (sites.map List.reverse))
  requireRefusal s!"{entry.unit}-receiver"
    (checkChildListCase entry func { first with receiver := .null } flags)
  requireRefusal s!"{entry.unit}-callee"
    (checkChildListCase entry func { first with callees := first.callees.reverse } flags)
  requireRefusal s!"{entry.unit}-result"
    (checkChildListCase entry func { first with result := first.result.reverse } flags)
  requireRefusal s!"{entry.unit}-result"
    (checkChildListCase entry func { first with allocations := first.allocations + 1 } flags)
  return rest.length + 1

private def checkDomain (candidates : List Func) (rows : List Row) : Except String Unit := do
  let names := candidates.map (·.name)
  unless rows.length == names.length && names.all (fun name => (rows.filter (·.name == name)).length == 1) do
    throw "candidate-domain"
  unless names.all (fun name => (names.filter (· == name)).length == 1) do
    throw "candidate-domain"

private def checkLeaf (row : Row) : Except String Unit := do
  if row.hostBoundary then throw "leaf-host-boundary"
  if row.unresolved || !row.deps.isEmpty then throw "leaf-dependency"
  if row.siteCount != 0 || !row.probes.isEmpty then throw "leaf-type-site"

private def runAdmissionCohorts (inputPath : String) (added : List Func)
    (cohorts : List (String × List Func)) : IO Unit := do
  let raw ← IO.FS.readFile inputPath
  let .ok (inputs : Inputs) := (Lean.Json.parse raw).bind Lean.fromJson?
    | throw (IO.userError "invalid admission inputs")
  let cohortFuncs := cohorts.flatMap (·.2)
  let expectedRows := baseline ++ added ++ cohortFuncs
  let leafNames := cohortFuncs.map (·.name)
  let isLeaf (row : Row) := leafNames.contains row.name
  let .ok () := checkDomain expectedRows inputs.rows
    | throw (IO.userError "fixture and Lean candidate domains differ")
  let allCandidates := candidates ++ cohortFuncs
  let mut eligible := []
  let mut probeCount := 0
  for row in inputs.rows do
    if isLeaf row then
      let .ok () := checkLeaf row | throw (IO.userError s!"invalid leaf verdict for {row.name}")
    let .ok count := checkLowering allCandidates inputs.probeKeys row
      | throw (IO.userError s!"invalid lowering or site verdict for {row.name}")
    probeCount := probeCount + count
    IO.println s!"STRUCTURAL PASS {row.name} sites={row.siteCount} probes={count} input_sha={row.sourceSha}"
    match checkPin row with
    | .ok () => eligible := row :: eligible
    | .error reason => IO.println s!"REFUSED {row.name} {reason}"
  let admitted := closedRows eligible eligible.length
  for row in eligible.reverse do
    if admitted.any (·.name == row.name) then
      IO.println s!"ADMITTED {row.name} callees={",".intercalate row.deps}"
    else
      IO.println s!"REFUSED {row.name} dependency-closure"
  let names := admitted.map (·.name)
  let expectedNames := ["DayFromYear", "TimeFromYear", "IsCallable", "Number::sameValue"] ++ added.map (·.name)
  let legacy := names.filter (fun name => !leafNames.contains name)
  unless legacy.length == expectedNames.length && expectedNames.all legacy.contains && probeCount == 232 do
    throw (IO.userError "admission regression sample changed")

  let some callable := eligible.find? (·.name == "IsCallable")
    | throw (IO.userError "missing IsCallable controls")
  let some func := candidates.find? (·.name == "IsCallable")
    | throw (IO.userError "missing IsCallable body")
  let some (localName, _) := directRecordSite? func | throw (IO.userError "missing IsCallable site")
  let some negative := callable.probes.find? (fun p => !p.expected)
    | throw (IO.userError "missing false site control")
  let some positive := callable.probes.find? (·.expected)
    | throw (IO.userError "missing true site control")
  requireRefusal "missing-lowering" (checkLowering allCandidates inputs.probeKeys { callable with name := "Unlowered" })
  requireRefusal "structural-mismatch" (checkLowering allCandidates inputs.probeKeys { callable with tokens := "" })
  requireRefusal "site-coverage" (checkLowering allCandidates inputs.probeKeys { callable with probes := [] })
  requireRefusal "site-result" (checkOutcome allCandidates localName (.bool true) negative)
  requireRefusal "site-result" (checkOutcome allCandidates localName (.bool false) positive)
  requireRefusal "pin-not-reached" (checkPin { callable with reached := false })
  requireRefusal "pin-no-return" (checkPin { callable with returned := false, returnTyUsable := false, returnStructural := none })
  requireRefusal "pin-type-error" (checkPin { callable with errors := 1 })
  requireRefusal "unresolved-callee" (checkPin { callable with unresolved := true })
  let withoutDay := eligible.filter (·.name != "DayFromYear")
  unless !(closedRows withoutDay withoutDay.length).any (·.name == "TimeFromYear") do
    throw (IO.userError "admission accepted a caller with a missing callee receipt")
  IO.println "MUTANT REFUSED dependency-closure"
  IO.println "MUTANT REFUSED transitive-sorryAx"
  let hasRightShift := names.contains "BigInt::signedRightShift"
  if hasRightShift then
    let withoutLeft := eligible.filter (·.name != "BigInt::leftShift")
    unless !(closedRows withoutLeft withoutLeft.length).any (·.name == "BigInt::signedRightShift") do
      throw (IO.userError "admission accepted BigInt::signedRightShift without its callee receipt")
    IO.println "MUTANT REFUSED BigInt::signedRightShift/dependency-closure"
  let mut count := if hasRightShift then 12 else 11
  for (label, cohortMembers) in cohorts do
    let cohortNames := cohortMembers.map (·.name)
    let newRows := inputs.rows.filter (fun row => cohortNames.contains row.name)
    let some first := newRows.head? | throw (IO.userError s!"missing {label} control")
    let some second := newRows[1]? | throw (IO.userError s!"missing second {label} control")
    let withoutFirst := inputs.rows.filter (·.name != first.name)
    requireRefusal "candidate-domain" (checkDomain expectedRows (second :: withoutFirst))
    requireRefusal "leaf-host-boundary" (checkLeaf { first with hostBoundary := true })
    requireRefusal "leaf-dependency" (checkLeaf { first with deps := [second.name] })
    requireRefusal "leaf-type-site" (checkLeaf { first with siteCount := 1 })
    let substituted := allCandidates.map fun func =>
      if func.name == first.name then { func with body := .nop } else func
    requireRefusal "structural-mismatch" (checkLowering substituted inputs.probeKeys first)
    let accepted := (admitted.filter (fun row => cohortNames.contains row.name)).length
    if label == "ABSTRACT LEAVES" then
      unless accepted == 35 && newRows.length == 41 do
        throw (IO.userError "abstract leaf regression changed")
    IO.println s!"{label} admitted={accepted} refused={newRows.length - accepted} candidates={newRows.length}"
    count := count + 5
  IO.println s!"ADMISSION PASS {names.length}/2998 sample={inputs.rows.length} site_probes={probeCount} mutants={count}/{count}"

private def runAdmission (inputPath : String) (added : List Func) (leaves : List Func) : IO Unit := do
  let cohorts : List (String × List Func) :=
    if leaves.isEmpty then [] else [("ABSTRACT LEAVES", leaves)]
  runAdmissionCohorts inputPath added cohorts

namespace R15Admission

def requireChecked (name : Lean.Name) : Lean.CoreM Unit := do
  unless ← declaredWithoutSorry name do
    throwError "admission declaration {name} missing or depends on sorryAx"

def runAbstractLeaves (inputPath : String) (leaves : List Func) : IO Unit := do
  unless leaves.length == 41 do throw (IO.userError "expected 41 abstract leaves in the R15 slice")
  runAdmission inputPath (comparisons ++ arithmetic) leaves

def runSdoLeaves (inputPath : String) (abstractLeaves sdoLeaves : List Func) : IO Unit := do
  unless abstractLeaves.length == 41 do
    throw (IO.userError "expected 41 abstract leaves in the R15 slice")
  unless sdoLeaves.length == 73 do
    throw (IO.userError "expected 73 IsFunctionDefinition leaves in the R15 slice")
  runAdmissionCohorts inputPath (comparisons ++ arithmetic)
    [("ABSTRACT LEAVES", abstractLeaves), ("SDO IsFunctionDefinition", sdoLeaves)]

end R15Admission


private def refuseAlienCompletionSite (probeKeys : List String) : IO Unit := do
  let alien : Func := {
    main := false
    kind := .aux
    name := "AlienCompletionSite"
    params := []
    retTy := corpusType_4
    body := .seq [
      .if_ (.typeCheck (.ref (.field (.var (.temp 0)) (.str "Value"))) corpusType_4) .nop .nop false
    ]
  }
  let probes := probeKeys.enum.map fun pair =>
    let key := pair.2
    match key.splitOn ":" with
    | kind :: rest =>
      { site := 0, kind := kind, label := ":".intercalate rest, expected := true }
    | [] =>
      { site := 0, kind := key, label := "", expected := true }
  let row : Row := {
    name := alien.name
    sourceSha := ""
    reached := true
    returned := true
    errors := 0
    siteCount := 1
    probes := probes
    tokens := " ".intercalate (funcT alien).toList
    deps := []
    resolvedDeps := []
    unresolved := false
    hostBoundary := false
    lexicalSdoCount := 0
  }
  requireRefusal "site-coverage" (checkLowering [alien] probeKeys row)

private def runCompletionSiteCensus : IO Unit := do
  let mut count : Nat := 0
  for func in corpusFunctions do
    match completionSites? func.body with
    | some sites =>
      if !sites.isEmpty then
        count := count + 1
        IO.println s!"COMPLETION {func.name} sites={sites.length}"
    | none => pure ()
  IO.println s!"COMPLETION functions={count}"

private def runCheckedCandidates (inputPath : String) : IO Unit := do
  let raw ← IO.FS.readFile inputPath
  let .ok (inputs : Inputs) := (Lean.Json.parse raw).bind Lean.fromJson?
    | throw (IO.userError "invalid admission inputs")
  refuseAlienCompletionSite inputs.probeKeys
  let funcs := corpusFunctions.filter (fun func => inputs.rows.any (fun row => row.name == func.name))
  unless funcs.length == inputs.rows.length do
    throw (IO.userError s!"candidate-domain {funcs.length} {inputs.rows.length}")
  let .ok () := checkDomain funcs inputs.rows
    | throw (IO.userError "fixture and Lean candidate domains differ")
  let mut eligible : List Row := []
  for row in inputs.rows do
    let .ok count := checkLowering funcs inputs.probeKeys row
      | throw (IO.userError s!"invalid lowering or site verdict for {row.name}")
    IO.println s!"STRUCTURAL PASS {row.name} sites={row.siteCount} probes={count} input_sha={row.sourceSha}"
    match checkPin row with
    | .ok () => eligible := row :: eligible
    | .error reason => IO.println s!"REFUSED {row.name} {reason}"
  let admitted := closedRows eligible eligible.length
  for row in eligible.reverse do
    if admitted.any (·.name == row.name) then
      IO.println s!"ADMITTED {row.name} callees={",".intercalate row.deps}"
    else
      IO.println s!"REFUSED {row.name} dependency-closure"
  IO.println s!"ADMISSION PASS {admitted.length}/{inputs.rows.length} eligible={eligible.length}"

private def isBooleanSdo (func : Func) : Bool :=
  match func.kind, func.body with
  | .synDirOp, .seq [.return_ (.bool _)] => true
  | _, _ => false

private def checkLiteral (func : Func) (expected : Option Bool) : Except String Unit := do
  unless isBooleanSdo func do throw "literal-shape"
  let some oracle := expected | throw "literal-missing"
  let .ok (st, _) := evalInst Program.empty 8 IrState.empty func.body | throw "literal-result"
  let some (.bool actual) := st.returnValue | throw "literal-result"
  unless actual == oracle do throw "literal-result"

run_cmd Lean.Elab.Command.liftCoreM (R15Admission.requireChecked ``corpusFunctions)

private def runBooleanSdo (inputPath : String) : IO Unit := do
  let raw ← IO.FS.readFile inputPath
  let .ok (inputs : Inputs) := (Lean.Json.parse raw).bind Lean.fromJson?
    | throw (IO.userError "invalid admission inputs")
  let all := corpusFunctions.filter isBooleanSdo
  let (previous, delta) := all.partition (fun f => f.name.endsWith ".IsFunctionDefinition")
  unless previous.length == 73 && delta.length == 296 do
    throw (IO.userError s!"unexpected Boolean SDO partition {previous.length}+{delta.length}")
  let .ok () := checkDomain delta inputs.rows | throw (IO.userError "Boolean SDO receipt domain")
  let mut admitted := 0
  for row in inputs.rows do
    let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
    let result := do
      checkLeaf row
      let _ ← checkLowering delta inputs.probeKeys row
      checkLiteral func row.literalBool
    if let .error reason := result then throw (IO.userError s!"{row.name}: {reason}")
    match checkPin row with
    | .ok () =>
      IO.println s!"ADMITTED {row.name} {row.sourceSha}"
      admitted := admitted + 1
    | .error reason => IO.println s!"REFUSED {row.name} {reason}"
  let some row := inputs.rows.head? | throw (IO.userError "empty Boolean SDO delta")
  let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
  let some expected := row.literalBool | throw (IO.userError "missing oracle")
  requireRefusal "literal-result" (checkLiteral {func with body := .seq [.return_ (.bool (!expected))]} row.literalBool)
  requireRefusal "literal-shape" (checkLiteral {func with body := .seq [.nop, .return_ (.bool expected)]} row.literalBool)
  requireRefusal "literal-missing" (checkLiteral func none)
  requireRefusal "candidate-domain" (checkDomain delta inputs.rows.tail)
  requireRefusal "pin-not-reached" (checkPin {row with reached := false})
  IO.println s!"BOOLEAN SDO previously_checked={previous.length} differential={delta.length} admitted={admitted} refused={delta.length - admitted} mutants=5/5"

private def isConstantListSdo (func : Func) : Bool :=
  match func.kind, func.body with
  | .synDirOp, .seq [.return_ (.list entries)] =>
    entries.all fun | .str _ => true | _ => false
  | _, _ => false

private def observeList (st : IrState) : Except String (Nat × List (List Nat)) := do
  let some (.addr addr) := st.returnValue | throw "list-result"
  let some (.list values) := st.lookupHeap addr | throw "list-result"
  let strings ← values.mapM fun
    | .str text => pure (text.toList.map Char.toNat)
    | _ => throw "list-result"
  return (addr, strings)

private def checkListResults (first second : IrState) (expected : List (List Nat)) :
    Except String Unit := do
  let (left, before) ← observeList first
  let (right, after) ← observeList second
  unless before == expected && after == expected do throw "list-result"
  unless left != right do throw "list-freshness"
  let (_, retained) ← observeList {second with returnValue := first.returnValue}
  unless retained == expected do throw "list-retention"

private def checkConstantList (func : Func) (oracle : Option (List (List Nat))) : Except String Unit := do
  unless isConstantListSdo func do throw "literal-shape"
  let some expected := oracle | throw "literal-missing"
  let .ok (first, _) := evalInst Program.empty 32 IrState.empty func.body | throw "list-result"
  let .ok (second, _) := evalInst Program.empty 32 {first with returnValue := none} func.body | throw "list-result"
  checkListResults first second expected

private def runConstantListSdo (inputPath : String) : IO Unit := do
  let raw ← IO.FS.readFile inputPath
  let .ok (inputs : Inputs) := (Lean.Json.parse raw).bind Lean.fromJson?
    | throw (IO.userError "invalid admission inputs")
  let delta := corpusFunctions.filter isConstantListSdo
  unless delta.length == 112 do throw (IO.userError s!"constant-list domain: {delta.length}")
  let .ok () := checkDomain delta inputs.rows | throw (IO.userError "constant-list SDO receipt domain")
  let mut admitted := 0
  for row in inputs.rows do
    let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
    let result := do
      checkLeaf row
      let _ ← checkLowering delta inputs.probeKeys row
      checkConstantList func row.constantList
    if let .error reason := result then throw (IO.userError s!"{row.name}: {reason}")
    match checkPin row with
    | .ok () =>
      IO.println s!"ADMITTED {row.name} {row.sourceSha}"
      admitted := admitted + 1
    | .error reason => IO.println s!"REFUSED {row.name} {reason}"
  let some row := inputs.rows.find? (fun r => r.constantList.any (!·.isEmpty))
    | throw (IO.userError "missing nonempty list control")
  let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
  let some expected := row.constantList | throw (IO.userError "missing list control")
  let .ok (first, _) := evalInst Program.empty 32 IrState.empty func.body
    | throw (IO.userError "list control failed to allocate")
  requireRefusal "list-freshness" (checkListResults first first expected)
  requireRefusal "list-result" (checkConstantList {func with body := .seq [.return_ (.list [])]} row.constantList)
  requireRefusal "literal-shape" (checkConstantList {func with body := .seq [.return_ (.list [.undef])]} row.constantList)
  requireRefusal "literal-missing" (checkConstantList func none)
  requireRefusal "candidate-domain" (checkDomain delta inputs.rows.tail)
  requireRefusal "pin-not-reached" (checkPin {row with reached := false})
  IO.println s!"CONSTANT LIST SDO differential={delta.length} admitted={admitted} refused={delta.length - admitted} mutants=6/6"

private def isEnumSdo (func : Func) : Bool :=
  match func.kind, func.body with
  | .synDirOp, .seq [.return_ (.enum _)] => true
  | _, _ => false

private def checkEnum (func : Func) (oracle : Option String) : Except String Unit := do
  unless isEnumSdo func do throw "literal-shape"
  let some expected := oracle | throw "literal-missing"
  let .ok (st, _) := evalInst Program.empty 8 IrState.empty func.body | throw "literal-result"
  let some (.enum actual) := st.returnValue | throw "literal-result"
  unless actual == expected && st.heap.isEmpty do throw "literal-result"

private def runEnumSdo (inputPath : String) : IO Unit := do
  let raw ← IO.FS.readFile inputPath
  let .ok (inputs : Inputs) := (Lean.Json.parse raw).bind Lean.fromJson?
    | throw (IO.userError "invalid admission inputs")
  let delta := corpusFunctions.filter isEnumSdo
  unless delta.length == 85 do throw (IO.userError s!"enum SDO domain: {delta.length}")
  let .ok () := checkDomain delta inputs.rows | throw (IO.userError "enum SDO receipt domain")
  let mut admitted := 0
  for row in inputs.rows do
    let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
    let result := do
      checkLeaf row
      let _ ← checkLowering delta inputs.probeKeys row
      checkEnum func row.literalEnum
    if let .error reason := result then throw (IO.userError s!"{row.name}: {reason}")
    match checkPin row with
    | .ok () =>
      IO.println s!"ADMITTED {row.name} {row.sourceSha}"
      admitted := admitted + 1
    | .error reason => IO.println s!"REFUSED {row.name} {reason}"
  let some row := inputs.rows.find? (fun r => r.literalEnum == some "simple")
    | throw (IO.userError "missing simple enum control")
  let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
  requireRefusal "literal-result" (checkEnum {func with body := .seq [.return_ (.enum "invalid")]} row.literalEnum)
  requireRefusal "literal-shape" (checkEnum {func with body := .seq [.return_ (.str "simple")]} row.literalEnum)
  requireRefusal "literal-missing" (checkEnum func none)
  requireRefusal "candidate-domain" (checkDomain delta inputs.rows.tail)
  requireRefusal "pin-not-reached" (checkPin {row with reached := false})
  IO.println s!"ENUM SDO differential={delta.length} admitted={admitted} refused={delta.length - admitted} mutants=5/5"

private def isCodeUnitSdo (func : Func) : Bool :=
  match func.kind, func.body with
  | .synDirOp, .seq [.return_ (.convert .toMath (.codeUnit _))] => true
  | _, _ => false

private def checkCodeUnit (func : Func) (oracle : Option Nat) : Except String Unit := do
  unless isCodeUnitSdo func do throw "literal-shape"
  let some expected := oracle | throw "literal-missing"
  let .ok (st, _) := evalInst Program.empty 12 IrState.empty func.body | throw "conversion-result"
  let some (.math actual) := st.returnValue | throw "conversion-result"
  unless actual.valid && MathNumber.eq actual (.ofInt (Int.ofNat expected)) && st.heap.isEmpty do
    throw "conversion-result"

private def runCodeUnitSdo (inputPath : String) : IO Unit := do
  let raw ← IO.FS.readFile inputPath
  let .ok (inputs : Inputs) := (Lean.Json.parse raw).bind Lean.fromJson?
    | throw (IO.userError "invalid admission inputs")
  let delta := corpusFunctions.filter isCodeUnitSdo
  unless delta.length == 5 do throw (IO.userError s!"code-unit SDO domain: {delta.length}")
  let .ok () := checkDomain delta inputs.rows | throw (IO.userError "code-unit SDO receipt domain")
  let mut admitted := 0
  for row in inputs.rows do
    let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
    let result := do
      checkLeaf row
      let _ ← checkLowering delta inputs.probeKeys row
      checkCodeUnit func row.codeUnitMath
    if let .error reason := result then throw (IO.userError s!"{row.name}: {reason}")
    match checkPin row with
    | .ok () =>
      IO.println s!"ADMITTED {row.name} {row.sourceSha}"
      admitted := admitted + 1
    | .error reason => IO.println s!"REFUSED {row.name} {reason}"
  let some row := inputs.rows.find? (fun r => r.codeUnitMath == some 45)
    | throw (IO.userError "missing hyphen code-unit control")
  let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
  requireRefusal "conversion-result" (checkCodeUnit {func with body := .seq [.return_ (.convert .toMath (.codeUnit 0))]} row.codeUnitMath)
  requireRefusal "literal-shape" (checkCodeUnit {func with body := .seq [.return_ (.codeUnit 45)]} row.codeUnitMath)
  requireRefusal "literal-missing" (checkCodeUnit func none)
  requireRefusal "candidate-domain" (checkDomain delta inputs.rows.tail)
  requireRefusal "pin-not-reached" (checkPin {row with reached := false})
  let invalid := Expr.convert .toMath (.codeUnit 65536)
  match evalExpr (error := EvalError) Program.empty 12 IrState.empty invalid with
  | .error .invalidConversion => pure ()
  | _ => throw (IO.userError "out-of-range Lean CodeUnit was not refused")
  IO.println s!"CODE UNIT SDO differential={delta.length} admitted={admitted} refused={delta.length - admitted} mutants=5/5"

private def isNaturalMath (n : MathNumber) : Bool :=
  n.isInteger && n.truncToInt >= 0

private def isQuantifierBoundsSdo (func : Func) : Bool :=
  match func.kind, func.body with
  | .synDirOp, .seq [.return_ (.record "" [a, b])] =>
    let minMax := if a.1 == "Min" then (a, b) else (b, a)
    match minMax with
    | (("Min", .math lower), ("Max", .math upper)) =>
      isNaturalMath lower && isNaturalMath upper
    | (("Min", .math lower), ("Max", .infinity true)) => isNaturalMath lower
    | _ => false
  | _, _ => false

private def checkQuantifierBounds (func : Func) (oracle : Option (List String)) : Except String Unit := do
  unless isQuantifierBoundsSdo func do throw "literal-shape"
  let some [expectedMin, expectedMax] := oracle | throw "literal-missing"
  let .ok (st, _) := evalInst Program.empty 32 IrState.empty func.body | throw "bounds-result"
  let some (.addr addr) := st.returnValue | throw "bounds-result"
  let some (.record "" fields) := st.lookupHeap addr | throw "bounds-result"
  unless fields.length == 2 do throw "bounds-result"
  let some (.math lower) := lookupBy fields "Min" | throw "bounds-result"
  unless isNaturalMath lower && toString lower.truncToInt == expectedMin do throw "bounds-result"
  match lookupBy fields "Max" with
  | some (.math n) =>
    unless isNaturalMath n && toString n.truncToInt == expectedMax do throw "bounds-result"
  | some (.infinity true) =>
    unless expectedMax == "+inf" do throw "bounds-result"
  | _ => throw "bounds-result"

private def runQuantifierBoundsSdo (inputPath : String) : IO Unit := do
  let raw ← IO.FS.readFile inputPath
  let .ok (inputs : Inputs) := (Lean.Json.parse raw).bind Lean.fromJson?
    | throw (IO.userError "invalid admission inputs")
  let delta := corpusFunctions.filter isQuantifierBoundsSdo
  unless delta.length == 3 do throw (IO.userError s!"quantifier bounds SDO domain: {delta.length}")
  let .ok () := checkDomain delta inputs.rows | throw (IO.userError "quantifier bounds SDO receipt domain")
  let mut admitted := 0
  for row in inputs.rows do
    let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
    let result := do
      checkLeaf row
      let _ ← checkLowering delta inputs.probeKeys row
      checkQuantifierBounds func row.quantifierBounds
    if let .error reason := result then throw (IO.userError s!"{row.name}: {reason}")
    match checkPin row with
    | .ok () =>
      IO.println s!"ADMITTED {row.name} {row.sourceSha}"
      admitted := admitted + 1
    | .error reason => IO.println s!"REFUSED {row.name} {reason}"
  let some row := inputs.rows.find? (fun r => r.quantifierBounds == some ["0", "+inf"])
    | throw (IO.userError "missing unbounded quantifier control")
  let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
  let capped := Expr.record "" [("Min", .math 0), ("Max", .math 1)]
  let duplicated := Expr.record "" [("Min", .math 0), ("Min", .math 1)]
  requireRefusal "bounds-result" (checkQuantifierBounds {func with body := .seq [.return_ capped]} row.quantifierBounds)
  requireRefusal "literal-shape" (checkQuantifierBounds {func with body := .seq [.return_ duplicated]} row.quantifierBounds)
  requireRefusal "literal-missing" (checkQuantifierBounds func none)
  requireRefusal "candidate-domain" (checkDomain delta inputs.rows.tail)
  requireRefusal "pin-no-return" (checkPin {row with returned := false})
  IO.println s!"QUANTIFIER BOUNDS SDO differential={delta.length} admitted={admitted} refused={delta.length - admitted} mutants=5/5"

private def isScalarSdo (func : Func) : Bool :=
  match func.kind, func.body with
  | .synDirOp, .seq [.return_ (.str _)]
  | .synDirOp, .seq [.return_ (.number _)]
  | .synDirOp, .seq [.return_ (.bigint _)] => true
  | .synDirOp, .seq [.return_ (.math n)] => n.isInteger
  | _, _ => false

private def scalarToken : Value → Option String
  | .str text => some ("string:" ++ ",".intercalate (text.toList.map (fun c => toString c.toNat)))
  | .math n => if n.isInteger then some s!"math-int:{n.truncToInt}" else none
  | .number n => some s!"number:{(floatBinary64 n).toNat}"
  | .bigint n => some s!"bigint:{n}"
  | _ => none

private def checkScalar (func : Func) (oracle : Option String) : Except String Unit := do
  unless isScalarSdo func do throw "literal-shape"
  let some expected := oracle | throw "literal-missing"
  let .ok (st, _) := evalInst Program.empty 8 IrState.empty func.body | throw "scalar-result"
  unless st.returnValue.bind scalarToken == some expected && st.heap.isEmpty do
    throw "scalar-result"

private def runScalarSdo (inputPath : String) : IO Unit := do
  let raw ← IO.FS.readFile inputPath
  let .ok (inputs : Inputs) := (Lean.Json.parse raw).bind Lean.fromJson?
    | throw (IO.userError "invalid admission inputs")
  let delta := corpusFunctions.filter isScalarSdo
  unless delta.length == 14 do throw (IO.userError s!"scalar SDO domain: {delta.length}")
  let .ok () := checkDomain delta inputs.rows | throw (IO.userError "scalar SDO receipt domain")
  let mut admitted := 0
  for row in inputs.rows do
    let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
    let result := do
      checkLeaf row
      let _ ← checkLowering delta inputs.probeKeys row
      checkScalar func row.scalarLiteral
    if let .error reason := result then throw (IO.userError s!"{row.name}: {reason}")
    match checkPin row with
    | .ok () =>
      IO.println s!"ADMITTED {row.name} {row.sourceSha}"
      admitted := admitted + 1
    | .error reason => IO.println s!"REFUSED {row.name} {reason}"
  let some row := inputs.rows.find? (fun r => r.scalarLiteral == some "number:0")
    | throw (IO.userError "missing positive zero control")
  let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
  let some big := inputs.rows.find? (fun r => r.scalarLiteral == some "bigint:0")
    | throw (IO.userError "missing bigint zero control")
  let some bigFunc := delta.find? (fun f => f.name == big.name) | throw (IO.userError big.name)
  let negZero := Expr.number (binary64Float 0x8000000000000000)
  requireRefusal "scalar-result" (checkScalar {func with body := .seq [.return_ negZero]} row.scalarLiteral)
  requireRefusal "scalar-result" (checkScalar {bigFunc with body := .seq [.return_ (.math 0)]} big.scalarLiteral)
  requireRefusal "literal-shape" (checkScalar {func with body := .seq [.return_ (.infinity true)]} row.scalarLiteral)
  requireRefusal "literal-missing" (checkScalar func none)
  requireRefusal "candidate-domain" (checkDomain delta inputs.rows.tail)
  requireRefusal "pin-no-return" (checkPin {row with returned := false})
  IO.println s!"SCALAR SDO differential={delta.length} admitted={admitted} refused={delta.length - admitted} mutants=6/6"

private def isAstFieldSdo (func : Func) : Bool :=
  match func.kind, func.params, func.body with
  | .synDirOp, [param], .seq [.return_ (.ref (.field (.var (.name "this")) (.math n)))] =>
    param.name == "this" && !param.optional && isNaturalMath n
  | _, _, _ => false

private def astFieldDeclarations : List Func :=
  [corpusFunc_748, corpusFunc_749, corpusFunc_1287, corpusFunc_1289, corpusFunc_1291, corpusFunc_1293]

run_cmd Lean.Elab.Command.liftCoreM (R15Admission.requireChecked ``astFieldDeclarations)

private partial def astExpression (ast : AstValue) : Option Expr :=
  match ast with
  | .lexical name text _ => some (.lexical name (.str text))
  | .syntactic name args rhsIdx children _ _ => do
    let children ← children.mapM fun
      | none => some none
      | some child => some <$> astExpression child
    return .syntactic name args rhsIdx children

private def checkAstField (func : Func) (oracle : Option (List Lean.Json)) : Except String Unit := do
  unless isAstFieldSdo func do throw "ast-field-shape"
  let some [input, output] := oracle | throw "ast-field-missing"
  let receiver ← readAstProduct input
  let expected ← readAstProduct output
  let [_, method] := func.name.splitOn "." | throw "ast-receiver"
  let .ok (some (_, resolved)) := resolveSdo corpusProgram method receiver | throw "ast-receiver"
  unless resolved.name == func.name do throw "ast-receiver"
  let initial := IrState.empty.assignLocal "this" (.ast receiver)
  let .ok (st, _) := evalInst corpusProgram 16 initial func.body | throw "ast-field-eval"
  let some (.ast result) := st.returnValue | throw "ast-field-result"
  let some actualExpr := astExpression result | throw "ast-field-result"
  let some expectedExpr := astExpression expected | throw "ast-field-result"
  unless exprT #[] actualExpr == exprT #[] expectedExpr && st.heap.isEmpty do
    throw "ast-field-result"

private def runAstFieldSdo (inputPath : String) : IO Unit := do
  let raw ← IO.FS.readFile inputPath
  let .ok (inputs : Inputs) := (Lean.Json.parse raw).bind Lean.fromJson?
    | throw (IO.userError "invalid admission inputs")
  let delta := corpusFunctions.filter isAstFieldSdo
  unless delta.length == 6 do throw (IO.userError s!"AST field SDO domain: {delta.length}")
  let .ok () := checkDomain delta inputs.rows | throw (IO.userError "AST field SDO receipt domain")
  let .ok () := checkDomain astFieldDeclarations inputs.rows
    | throw (IO.userError "AST field SDO axiom audit domain")
  let mut admitted := 0
  for row in inputs.rows do
    let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
    let result := do
      checkLeaf row
      let _ ← checkLowering delta inputs.probeKeys row
      checkAstField func row.astField
    if let .error reason := result then throw (IO.userError s!"{row.name}: {reason}")
    match checkPin row with
    | .ok () =>
      IO.println s!"ADMITTED {row.name} {row.sourceSha}"
      admitted := admitted + 1
    | .error reason => IO.println s!"REFUSED {row.name} {reason}"
  let row :: other :: _ := inputs.rows | throw (IO.userError "missing AST controls")
  let some func := delta.find? (fun f => f.name == row.name) | throw (IO.userError row.name)
  let some [receiver, _] := row.astField | throw (IO.userError "missing AST receiver")
  let wrongIndex := Expr.ref (.field (.var (.name "this")) (.math 65536))
  requireRefusal "ast-field-eval" (checkAstField {func with body := .seq [.return_ wrongIndex]} row.astField)
  requireRefusal "ast-field-result" (checkAstField func (some [receiver, receiver]))
  requireRefusal "ast-receiver" (checkAstField func other.astField)
  requireRefusal "ast-field-missing" (checkAstField func none)
  requireRefusal "candidate-domain" (checkDomain delta inputs.rows.tail)
  requireRefusal "pin-no-return" (checkPin {row with returned := false})
  IO.println s!"AST FIELD SDO differential={delta.length} admitted={admitted} refused={delta.length - admitted} mutants=6/6"


private def censusClosedRows (census eligible : List Row) : Nat → List Row
  | 0 => eligible
  | fuel + 1 =>
    let censusNames := census.map (·.name)
    let next := eligible.filter (fun row => row.deps.all (fun dep =>
      !(censusNames.contains dep) || eligible.any (·.name == dep)))
    if next.length == eligible.length then eligible else censusClosedRows census next fuel

private def censusInputs (inputPath : String) : IO (Inputs × List Func) := do
  let raw ← IO.FS.readFile inputPath
  let parsed : Except String Inputs := (Lean.Json.parse raw).bind Lean.fromJson?
  let inputs ← match parsed with
    | .ok inputs => pure inputs
    | .error message => throw (IO.userError s!"invalid admission inputs: {message}")
  let funcs := corpusFunctions.filter (fun func => inputs.rows.any (fun row => row.name == func.name))
  unless funcs.length == inputs.rows.length do
    throw (IO.userError s!"candidate-domain {funcs.length} {inputs.rows.length}")
  let .ok () := checkDomain funcs inputs.rows
    | throw (IO.userError "fixture and Lean candidate domains differ")
  return (inputs, funcs)

private def runRetainedFieldProbeControls (inputs : Inputs) (funcs : List Func) : IO Unit := do
  let fieldSites := [("IsPrivateReference", 0), ("IsPropertyReference", 0), ("IsSharedArrayBuffer", 0),
    (destructuringFunction, 0), (bindingMapFunction, 2), ("ThisBigIntValue", 3),
    ("StatementListItem[1,0].TopLevelLexicallyScopedDeclarations", 0),
    ("StatementListItem[1,0].TopLevelVarScopedDeclarations", 0)]
  let controls := fieldSites.filterMap fun (name, site) => do
    let row ← inputs.rows.find? (·.name == name)
    let probe ← row.probes.find? (·.site == site)
    return (row, probe)
  unless controls.isEmpty do
    unless controls.length == fieldSites.length do throw (IO.userError "incomplete retained field probes")
    for (row, probe) in controls do
      let isControl := fun (p : Probe) => p.site == probe.site && p.kind == probe.kind && p.label == probe.label
      let .ok _ := checkLowering funcs inputs.probeKeys row
        | throw (IO.userError s!"retained field probe disagrees with ESMeta for {row.name}")
      requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
        { row with probes := row.probes.filter (!isControl ·) })
      let inverted := row.probes.map fun p => if isControl p then { p with expected := !p.expected } else p
      requireRefusal "site-result" (checkLowering funcs inputs.probeKeys { row with probes := inverted })
    let count := 2 * controls.length
    IO.println s!"RETAINED FIELD PROBE MUTANTS refused={count}/{count}"

private def checkLocalAdmission (funcs : List Func) (probeKeys : List String)
    (row : Row) : Except String Unit := do
  let _ ← checkLowering funcs probeKeys row
  if row.hostBoundary && !implementedHostBoundary row.name then throw "host-boundary"
  checkPin row

private def runLocalHostBoundaryControls (inputs : Inputs) (funcs : List Func) : IO Unit := do
  let some implemented := inputs.rows.find? (·.name == "HostMakeJobCallback")
    | throw (IO.userError "missing implemented host control")
  let some boundary := inputs.rows.find? (·.name == "HostGetImportMetaProperties")
    | throw (IO.userError "missing unimplemented host control")
  let verdict := checkLocalAdmission funcs inputs.probeKeys
  let .ok () := verdict implemented
    | throw (IO.userError "local eligibility disagrees with pinned host implementation")
  let .ok _ := checkLowering funcs inputs.probeKeys boundary
    | throw (IO.userError "unimplemented host control failed structural comparison")
  let .ok () := checkPin boundary
    | throw (IO.userError "unimplemented host control failed pinned analysis")
  requireRefusal "host-boundary" (verdict boundary)
  requireRefusal "structural-mismatch" (verdict { boundary with hostBoundary := false })
  requireRefusal "pin-no-return" (verdict
    { implemented with returned := false, returnTyUsable := false, returnStructural := none })
  IO.println "LOCAL HOST BOUNDARY MUTANTS refused=3/3"

private def runLocalAdmissionCensus (inputPath : String) : IO Unit := do
  let (inputs, funcs) ← censusInputs inputPath
  if inputs.rows.any (fun row => !row.probes.isEmpty) then
    let some control := inputs.rows.find? (·.name == "IsCallable")
      | throw (IO.userError "missing local type-check control")
    let probe :: rest := control.probes
      | throw (IO.userError "missing local type-check probe")
    let .ok _ := checkLowering funcs inputs.probeKeys control
      | throw (IO.userError "local type-check control disagrees with ESMeta")
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys { control with probes := rest })
    requireRefusal "site-result" (checkLowering funcs inputs.probeKeys
      { control with probes := { probe with expected := !probe.expected } :: rest })
    IO.println "LOCAL TYPE PROBE MUTANTS refused=2/2"
  runRetainedFieldProbeControls inputs funcs
  runLocalHostBoundaryControls inputs funcs
  for row in inputs.rows do
    match checkLocalAdmission funcs inputs.probeKeys row with
    | .ok () => IO.println s!"LOCAL ADMISSION {row.name} eligible"
    | .error reason => IO.println s!"LOCAL ADMISSION {row.name} {reason}"
  IO.println s!"LOCAL ADMISSION TOTAL rows={inputs.rows.length}"

private def runAdmissionCensus (inputPath : String) : IO Unit := do
  let (inputs, funcs) ← censusInputs inputPath
  let mut eligible : List Row := []
  for row in inputs.rows do
    match checkLowering funcs inputs.probeKeys row with
    | .error reason =>
      IO.println s!"CENSUS {row.name} {reason}"
    | .ok _ =>
      match checkPin row with
      | .error reason => IO.println s!"CENSUS {row.name} {reason}"
      | .ok () => eligible := row :: eligible
  let admitted := censusClosedRows inputs.rows eligible eligible.length
  for row in eligible.reverse do
    if admitted.any (·.name == row.name) then
      IO.println s!"CENSUS {row.name} admitted"
    else
      IO.println s!"CENSUS {row.name} dependency-closure"
  let some first := inputs.rows.head? | throw (IO.userError "missing census control")
  requireRefusal "candidate-domain" (checkDomain funcs inputs.rows.tail)
  requireRefusal "structural-mismatch" (checkLowering funcs inputs.probeKeys { first with tokens := "" })
  let pinPasses := fun (row : Row) =>
    row.reached &&
      (row.returned || row.returnTyUsable || (row.returnStructural == some true && !row.hostBoundary)) &&
      row.errors == 0 &&
      row.resolvedDeps.all (fun dep => row.deps.contains dep) &&
      !row.unresolved
  let some pinControl := inputs.rows.find? pinPasses | throw (IO.userError "missing admitted census control")
  requireRefusal "pin-not-reached" (checkPin { pinControl with reached := false })
  requireRefusal "pin-no-return" (checkPin { pinControl with returned := false, returnTyUsable := false, returnStructural := none })
  requireRefusal "pin-type-error" (checkPin { pinControl with errors := 1 })
  requireRefusal "unresolved-callee" (checkPin { pinControl with unresolved := true })
  let slotMutants := match inputs.rows.find? (fun row => !row.slotResolutions.isEmpty) with
    | some slotControl =>
      match slotControl.slotResolutions with
      | resolution :: _ =>
        let omitted := match checkPin { slotControl with slotResolutions := [{ resolution with targets := [] }] } with
          | .error "slot-resolution" => 1
          | _ => panic! "admission census accepted an omitted slot resolution"
        let expected := corpusSlotTargets resolution.base resolution.slot
        let wrongTargets := corpusContinuationNames.filter (fun target => !expected.contains target)
        let wrong := match wrongTargets with
          | wrongTarget :: _ =>
            match checkPin { slotControl with slotResolutions := [{ resolution with targets := [wrongTarget] }] } with
            | .error "slot-resolution" => 1
            | _ => panic! "admission census accepted a slot resolution naming another target"
          | [] => panic! "admission census missing a wrong-target control continuation"
        omitted + wrong
      | [] => 0
    | none => 0
  let resolverControl? := inputs.rows.find? (fun row =>
    !row.resolvedDeps.isEmpty && row.reached && (row.returned || row.returnTyUsable) &&
      row.errors == 0 && !row.unresolved)
  let resolverMutants := match resolverControl? with
    | some resolverControl =>
      match checkPin { resolverControl with deps := [] } with
      | .error "unresolved-callee" => 1
      | _ => panic! "admission census accepted an omitted resolver edge"
    | none => 0
  let lexicalControl? := inputs.rows.find? (fun row => row.lexicalSdoCount > 0)
  let lexicalMutants := match lexicalControl? with
    | some lexicalControl =>
      match checkLowering funcs inputs.probeKeys { lexicalControl with lexicalSdoCount := 0 } with
      | .error "lexical-resolution" => 1
      | _ => panic! "admission census accepted an omitted lexical SDO receipt"
    | none => 0
  let returnTyControl? := inputs.rows.find? (fun row =>
    !row.returned && row.returnTyUsable && row.returnStructural != some true &&
      row.reached && row.errors == 0 && !row.unresolved &&
      row.resolvedDeps.all row.deps.contains)
  let returnTyMutants := match returnTyControl? with
    | some returnTyControl =>
      match checkPin { returnTyControl with returnTyUsable := false } with
      | .error "pin-no-return" => 1
      | _ => panic! "admission census accepted an omitted return-type receipt"
    | none => 0
  let structuralControl? := inputs.rows.find? (fun row =>
    row.returnStructural == some true && row.reached && !row.hostBoundary && row.errors == 0 && !row.unresolved)
  let structuralMutants := match structuralControl? with
    | some structuralControl =>
      match checkLowering funcs inputs.probeKeys { structuralControl with returnStructural := some false } with
      | .error "return-structure" =>
        match checkPin { structuralControl with returnStructural := none, returned := false, returnTyUsable := false } with
        | .error "pin-no-return" => 2
        | _ => panic! "admission census accepted an omitted structural return receipt"
      | _ => panic! "admission census accepted a forged structural return receipt"
    | none => 0
  let probeControl? := inputs.rows.find? (fun row => !row.probes.isEmpty)
  let probeMutants := match probeControl? with
    | some probeControl =>
      match probeControl.probes with
      | probe :: rest =>
        match checkLowering funcs inputs.probeKeys { probeControl with probes := {probe with expected := !probe.expected} :: rest } with
        | .error "site-result" => 1
        | _ => panic! "admission census accepted a flipped type-site probe"
      | [] => panic! "admission census probe control disappeared"
    | none => 0
  let mut fieldProbeMutants := 0
  if let some control := inputs.rows.find? (fun row =>
      row.name == "IsSharedArrayBuffer" && !row.probes.isEmpty) then
    let [shared, ordinary, detached] := control.probes
      | throw (IO.userError "missing array buffer data fixtures")
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys { control with probes := [] })
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
      { control with probes := [shared, ordinary, { detached with label := shared.label }] })
    requireRefusal "site-result" (checkLowering funcs inputs.probeKeys
      { control with probes := [shared, ordinary, { detached with expected := !detached.expected }] })
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing array buffer data lowering")
    let some (localName, .typeCheck _ ty) := arrayBufferDataSite? func
      | throw (IO.userError "missing array buffer data type check")
    let wrongSite := Expr.typeCheck (.ref (.field (.var (.name localName)) (.str "ArrayBufferByteLength"))) ty
    let some (_, fixture) := arrayBufferDataFixtures.head? | throw (IO.userError "missing shared fixture")
    requireRefusal "site-result" (checkProbeOutcome funcs localName wrongSite fixture shared.expected)
    fieldProbeMutants := 4
  for (operation, position, field, expectedType, tag, otherField) in
      [("IsPropertyReference", 1, "Base", corpusType_125, "EnvironmentRecord", "ReferencedName"),
       ("IsPrivateReference", 0, "ReferencedName", corpusType_290, "PrivateName", "Base")] do
    if let some control := inputs.rows.find? (fun row => row.name == operation && !row.probes.isEmpty) then
      let first :: second :: rest := control.probes
        | throw (IO.userError s!"missing {field} fixtures")
      requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys { control with probes := [] })
      requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
        { control with probes := first :: first :: rest })
      requireRefusal "site-result" (checkLowering funcs inputs.probeKeys
        { control with probes := { first with expected := !first.expected } :: second :: rest })
      let some func := funcs.find? (fun func => func.name == control.name)
        | throw (IO.userError s!"missing {operation} lowering")
      let some (localName, .typeCheck _ ty) := referenceFieldSite? func position field expectedType
        | throw (IO.userError s!"missing {field} type check")
      let some positive := control.probes.find? (fun p => p.kind == "record" && p.label == tag)
        | throw (IO.userError s!"missing {tag} fixture")
      unless positive.expected do throw (IO.userError s!"{tag} fixture was refused")
      let wrongSite := Expr.typeCheck (.ref (.field (.var (.name localName)) (.str otherField))) ty
      let fixture := referenceFixture field (.record tag [])
      requireRefusal "site-result" (checkProbeOutcome funcs localName wrongSite fixture positive.expected)
      fieldProbeMutants := fieldProbeMutants + 4
  if let some control := inputs.rows.find? (fun row =>
      row.name == "ThisBigIntValue" && row.probes.any (·.kind == "bigint-data")) then
    let [bigint, number] := control.probes.filter (·.site == 3)
      | throw (IO.userError "missing BigIntData fixtures")
    unless bigint.expected && !number.expected do throw (IO.userError "invalid BigIntData controls")
    let localProbes := control.probes.filter (·.site != 3)
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys { control with probes := localProbes })
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
      { control with probes := localProbes ++ [bigint, { number with label := bigint.label }] })
    requireRefusal "site-result" (checkLowering funcs inputs.probeKeys
      { control with probes := localProbes ++ [{ bigint with expected := !bigint.expected }, number] })
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing BigInt wrapper lowering")
    let some (_, site) := (instAllTypeSites func.body)[3]?
      | throw (IO.userError "missing BigIntData type check")
    let .typeCheck (.ref (.field (.var (.name receiver)) (.str "BigIntData"))) ty := site
      | throw (IO.userError "invalid BigIntData type check")
    let wrongSite := Expr.typeCheck (.ref (.field (.var (.name receiver)) (.str "NumberData"))) ty
    requireRefusal "site-result"
      (checkProbeOutcome funcs receiver wrongSite (bigIntDataFixture (.bigint 0)) bigint.expected)
    fieldProbeMutants := fieldProbeMutants + 4
  for control in inputs.rows.filter (fun row => isDeclarationTypeSite row.name) do
    let positive :: other :: rest := control.probes
      | throw (IO.userError "missing declaration RHS controls")
    unless positive.expected && !other.expected do throw (IO.userError "invalid declaration RHS controls")
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
      { control with probes := other :: rest })
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
      { control with probes := positive :: positive :: rest })
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
      { control with probes := { positive with ast := other.ast } :: other :: rest })
    requireRefusal "site-result" (checkLowering funcs inputs.probeKeys
      { control with probes := { positive with expected := false } :: other :: rest })
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing declaration type check lowering")
    let some (.typeCheck _ ty) := declarationTypeSite? func
      | throw (IO.userError "missing declaration type check")
    let wrongSite := Expr.typeCheck (.ref (.field (.var (.name "this")) (.math 1))) ty
    requireRefusal "site-result" (checkDeclarationProbe func 0 wrongSite positive)
    fieldProbeMutants := fieldProbeMutants + 5
  if let some control := inputs.rows.find? (fun row => row.name == bindingMapFunction) then
    let (binding, earlier) := control.probes.partition (fun probe => probe.site == 2)
    let some positive := binding.find? (fun probe => probe.kind == "record" && probe.label == "MutableBinding")
      | throw (IO.userError "missing mutable-binding positive")
    let some other := binding.find? (fun probe => probe.kind == "binding-key" && probe.label == "other")
      | throw (IO.userError "missing alternate binding key")
    unless positive.expected && !other.expected do
      throw (IO.userError "invalid binding map controls")
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
      { control with probes := earlier ++ binding.filter (fun probe => probe.kind != "binding-key") })
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
      { control with probes := earlier ++ binding ++ [positive] })
    let flipped := binding.map (fun probe =>
      if probe.kind == "binding-key" then { probe with expected := true } else probe)
    requireRefusal "site-result" (checkLowering funcs inputs.probeKeys
      { control with probes := earlier ++ flipped })
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing binding map lowering")
    let some (_, site) := (instAllTypeSites func.body)[2]?
      | throw (IO.userError "missing binding map site")
    let .typeCheck _ ty := site
      | throw (IO.userError "missing binding map check")
    let hardcoded := Expr.typeCheck
      (.ref (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.str "selected"))) ty
    requireRefusal "site-result" (checkBindingMapOutcome funcs hardcoded other)
    fieldProbeMutants := fieldProbeMutants + 4
  if let some control := inputs.rows.find? (fun row => row.name == destructuringFunction) then
    let some anonymous := control.probes.find? (fun probe => probe.label == "class extends [ ] { }")
      | throw (IO.userError "missing anonymous class control")
    let some named := control.probes.find? (fun probe => probe.label == "class C extends [ ] { }")
      | throw (IO.userError "missing named class control")
    unless anonymous.expected && !named.expected do throw (IO.userError "invalid class controls")
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
      { control with probes := control.probes.filter (fun probe => probe.label != anonymous.label) })
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
      { control with probes := control.probes ++ [anonymous] })
    requireRefusal "site-coverage" (checkLowering funcs inputs.probeKeys
      { control with probes := control.probes.map (fun probe =>
          if probe.label == anonymous.label then { probe with ast := named.ast } else probe) })
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing destructuring lowering")
    let some (.typeCheck _ ty) := firstChildTypeSite? corpusType_90 func
      | throw (IO.userError "missing destructuring type check")
    requireRefusal "site-result" (checkDestructuringProbe func
      (.typeCheck (.ref (.field (.var (.name "this")) (.math 1))) ty) anonymous)
    requireRefusal "site-result" (checkDestructuringProbe func
      (.typeCheck (.ref (.field (.var (.name "this")) (.math 0))) corpusType_816) anonymous)
    requireRefusal "site-result" (checkDestructuringProbe func
      (.typeCheck (.ref (.field (.var (.name "this")) (.math 0))) ty) { named with expected := true })
    fieldProbeMutants := fieldProbeMutants + 6
  let mut entryMutants := 0
  if let some control := inputs.rows.find? (fun row => row.name == noTearName && row.reached) then
    let some tags := control.enumSeedTypes | throw (IO.userError "missing no-tear entry types")
    let some (first :: rest) := control.enumSeedCases
      | throw (IO.userError "missing no-tear finite entry controls")
    let some func := funcs.find? (fun func => func.name == noTearName)
      | throw (IO.userError "missing no-tear lowering")
    requireRefusal "enum-entry-coverage" (checkLowering funcs inputs.probeKeys { control with enumSeedCases := none })
    requireRefusal "enum-entry-coverage" (checkNoTearEntry func { control with enumSeedCases := some rest })
    requireRefusal "enum-entry-coverage" (checkNoTearEntry func
      { control with enumSeedCases := some ({ first with element := "outside-typed-array" } :: rest) })
    requireRefusal "enum-entry-coverage" (checkNoTearEntry func { control with enumSeedCases := some (first :: first :: rest) })
    requireRefusal "enum-entry-result" (checkNoTearEntry func
      { control with enumSeedCases := some ({ first with expected := !first.expected } :: rest) })
    entryMutants := 5
    IO.println s!"ENUM ENTRY {noTearName} types={tags.length} cases={rest.length + 1} mutants={entryMutants}/{entryMutants}"
  if let some control := inputs.rows.find? (fun row => row.name == syntheticResolveName && row.reached) then
    let some (first :: second :: rest) := control.resolveExportCases
      | throw (IO.userError "missing ResolveExport controls")
    let some func := funcs.find? (fun func => func.name == syntheticResolveName)
      | throw (IO.userError "missing ResolveExport lowering")
    requireRefusal "resolve-export-entry"
      (checkLowering funcs inputs.probeKeys { control with resolveExportCases := none })
    requireRefusal "resolve-export-entry"
      (checkResolveExportEntry func { control with resolveExportCases := some (second :: rest) })
    requireRefusal "resolve-export-entry"
      (checkResolveExportEntry func { control with resolveExportCases := some (second :: second :: rest) })
    requireRefusal "resolve-export-result" (checkResolveExportEntry func
      { control with resolveExportCases := some ({ first with hit := !first.hit } :: second :: rest) })
    let .seq [start, branch, .return_ (.record tag fields)] := func.body
      | throw (IO.userError "missing ResolveExport binding construction")
    let corrupt := fields.map fun field =>
      if field.1 == "BindingName" then ("BindingName", .str "invalid result") else field
    requireRefusal "resolve-export-result" (checkResolveExportEntry
      { func with body := .seq [start, branch, .return_ (.record tag corrupt)] } control)
    entryMutants := entryMutants + 5
    IO.println s!"RESOLVE EXPORT {syntheticResolveName} cases={rest.length + 2} mutants=5/5"
  if let some control := inputs.rows.find? (fun row => row.name == syntheticSetName && row.syntheticSetCases.isSome) then
    let some (first :: second :: rest) := control.syntheticSetCases
      | throw (IO.userError "missing SetSyntheticModuleExport controls")
    let some func := funcs.find? (fun func => func.name == syntheticSetName)
      | throw (IO.userError "missing SetSyntheticModuleExport lowering")
    let check := checkSyntheticSetEntry funcs inputs.probeKeys
    requireRefusal "synthetic-set-entry" (check func { control with syntheticSetCases := none })
    requireRefusal "synthetic-set-entry"
      (check func { control with syntheticSetCases := some (second :: second :: rest) })
    requireRefusal "synthetic-set-result" (check func
      { control with syntheticSetCases := some ({ first with updated := !first.updated } :: second :: rest) })
    requireRefusal "synthetic-set-callee" (check func { control with resolvedDeps := [] })
    let .seq (.assert _ :: suffix) := func.body
      | throw (IO.userError "missing export-list assertion")
    requireRefusal "synthetic-set-result" (check { func with body := .seq suffix } control)
    entryMutants := entryMutants + 5
    IO.println s!"SYNTHETIC SET {syntheticSetName} cases={rest.length + 2} mutants=5/5"
  if let some control := inputs.rows.find? (fun row => row.name == defaultExportName && row.errors == 0) then
    let some (first :: second :: rest) := control.syntheticSetCases
      | throw (IO.userError "missing default export controls")
    let some func := funcs.find? (fun func => func.name == defaultExportName)
      | throw (IO.userError "missing default export lowering")
    let check := checkDefaultExportEntry funcs inputs.probeKeys func
    requireRefusal "default-export-entry" (check { control with syntheticSetCases := none })
    requireRefusal "default-export-entry" (check { control with syntheticSetCases := some (second :: second :: rest) })
    requireRefusal "default-export-result"
      (check { control with syntheticSetCases := some ({ first with updated := !first.updated } :: second :: rest) })
    requireRefusal "default-export-callee" (check { control with resolvedDeps := [syntheticSetName] })
    requireRefusal "default-export-receiver" (check (mapCaptureReceipt control fun receipt =>
      { receipt with interface := receipt.interface.map (fun entry => { entry with type := "Record[ModuleRecord]" }) }))
    entryMutants := entryMutants + 5
    IO.println s!"DEFAULT EXPORT {defaultExportName} cases={rest.length + 2} mutants=5/5"
  if let some control := inputs.rows.find? (fun row => row.name == syntheticLinkName && row.syntheticLinkCases.isSome) then
    let some (first :: second :: rest) := control.syntheticLinkCases
      | throw (IO.userError "missing Synthetic Module Record Link controls")
    let some func := funcs.find? (fun func => func.name == syntheticLinkName)
      | throw (IO.userError "missing Synthetic Module Record Link lowering")
    let check := checkSyntheticLinkEntry funcs inputs.probeKeys func
    requireRefusal "synthetic-link-entry" (check { control with syntheticLinkCases := none })
    requireRefusal "synthetic-link-entry"
      (check { control with syntheticLinkCases := some (second :: second :: rest) })
    requireRefusal "synthetic-link-result"
      (check { control with syntheticLinkCases := some ({ first with updated := !first.updated } :: second :: rest) })
    requireRefusal "synthetic-link-callee" (check { control with resolvedDeps := control.resolvedDeps.drop 1 })
    let some constructor := corpusProgram.lookupFunc "NewModuleEnvironment"
      | throw (IO.userError "missing module environment constructor")
    let .seq (.let_ env (.record tag fields) :: suffix) := constructor.body
      | throw (IO.userError "missing module environment record allocation")
    let wrong := fields.map fun field =>
      if field.1 == "CreateImportBinding" then (field.1, .clo "NormalCompletion" []) else field
    let mutant := { constructor with body := .seq (.let_ env (.record tag wrong) :: suffix) }
    let otherFuncs := corpusProgram.funcs.entries.filter (fun candidate => candidate.name != constructor.name)
    let program := { corpusProgram with funcs := mutant :: otherFuncs }
    requireRefusal "synthetic-link-constructor"
      (checkSyntheticLinkCase program func { fixture := "empty", updated := true } [])
    entryMutants := entryMutants + 5
    IO.println s!"SYNTHETIC LINK {syntheticLinkName} cases={rest.length + 2} mutants=5/5"
  for control in inputs.rows.filter (fun row => row.byteListCases.isSome) do
    let some (first :: second :: rest) := control.byteListCases
      | throw (IO.userError "missing Byte List controls")
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing Byte List lowering")
    requireRefusal "byte-list-entry"
      (checkLowering funcs inputs.probeKeys { control with byteListCases := none })
    requireRefusal "byte-list-entry"
      (checkByteListEntry func { control with byteListCases := some (second :: second :: rest) })
    requireRefusal "byte-list-result" (checkByteListEntry func
      { control with byteListCases := some ({ first with result := .null } :: second :: rest) })
    let .seq (_ :: body) := func.body | throw (IO.userError "missing Byte List size check")
    requireRefusal "byte-list-result" (checkByteListEntry { func with body := .seq body } control)
    entryMutants := entryMutants + 4
    IO.println s!"BYTE LIST {control.name} cases={rest.length + 2} mutants=4/4"
  for control in inputs.rows.filter (fun row => row.hostEntryCases.isSome) do
    let some (first :: rest) := control.hostEntryCases
      | throw (IO.userError "missing host entry controls")
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing host entry lowering")
    requireRefusal "host-entry-entry"
      (checkLowering funcs inputs.probeKeys { control with hostEntryCases := none })
    requireRefusal "host-entry-entry"
      (checkHostEntry func { control with hostEntryCases := some rest })
    requireRefusal "host-entry-result"
      (checkHostEntryCase corpusProgram func { first with result := "assertion" })
    requireRefusal "host-entry-fixture"
      (checkHostEntryCase corpusProgram func { first with fixture := first.fixture ++ "/wrong" })
    let mut count := 4
    if control.name == hostEnqueueCleanupName then
      requireRefusal "host-entry-callee" (checkHostEntry func { control with deps := [], resolvedDeps := [] })
      let some cleanup := corpusProgram.lookupFunc "CleanupFinalizationRegistry"
        | throw (IO.userError "missing cleanup lowering")
      let abnormalBody := Inst.seq [Inst.return_ (Expr.record "CompletionRecord"
        [("Type", Expr.enum "throw"), ("Value", Expr.null), ("Target", Expr.enum "empty")])]
      let abnormal := { cleanup with body := abnormalBody }
      let otherFuncs := corpusProgram.funcs.entries.filter (fun candidate => candidate.name != cleanup.name)
      let program := { corpusProgram with funcs := abnormal :: otherFuncs }
      requireRefusal "host-entry-result" (checkHostEntryCase program func first)
      count := 6
    entryMutants := entryMutants + count
    IO.println s!"HOST ENTRY {control.name} cases={rest.length + 1} mutants={count}/{count}"
  for control in inputs.rows.filter (fun row => row.parenthesizedDefinitionCases.isSome) do
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing parenthesized definition lowering")
    let some (first :: second :: rest) := control.parenthesizedDefinitionCases
      | throw (IO.userError "missing parenthesized definition controls")
    let check := checkParenthesizedDefinition func
    requireRefusal "parenthesized-entry"
      (checkLowering funcs inputs.probeKeys { control with parenthesizedDefinitionCases := none })
    requireRefusal "parenthesized-entry"
      (check { control with parenthesizedDefinitionCases := some (second :: second :: rest) })
    requireRefusal "parenthesized-receiver" (checkParenthesizedDefinitionCase func { first with receiver := .null } 1)
    requireRefusal "parenthesized-parse" (checkParenthesizedDefinitionCase func { first with parses := [] } 1)
    let wrongResult := match first.result with
      | .bool value => Lean.Json.bool (!value)
      | .str "invalid" => Lean.Json.str "simple"
      | _ => Lean.Json.str "invalid"
    requireRefusal "parenthesized-result" (checkParenthesizedDefinitionCase func { first with result := wrongResult } 1)
    requireRefusal "parenthesized-callee" (check { control with resolvedDeps := control.resolvedDeps.drop 1 })
    let some nested := rest.find? (fun test => test.parses.length == 2)
      | throw (IO.userError "missing recursive parenthesized definition case")
    let [outer, _] := nested.parses | throw (IO.userError "missing recursive parser requests")
    requireRefusal "parenthesized-descent"
      (checkParenthesizedDefinitionCase func { nested with parses := [outer, outer] } 2)
    entryMutants := entryMutants + 7
    if control.name == parenthesizedHasName then
      let .seq (parse :: definition :: _ :: tail) := func.body
        | throw (IO.userError "missing HasName definition guard")
      requireRefusal "parenthesized-structure"
        (checkParenthesizedDefinition { func with body := .seq (parse :: definition :: tail) } control)
      entryMutants := entryMutants + 1
      IO.println s!"PARENTHESIZED HAS NAME cases={rest.length + 2} mutants=8/8"
    else if control.name == parenthesizedAssignmentTarget then
      IO.println s!"PARENTHESIZED ASSIGNMENT TARGET cases={rest.length + 2} mutants=7/7"
    else
      IO.println s!"PARENTHESIZED DEFINITION cases={rest.length + 2} mutants=7/7"
  if let some control := inputs.rows.find? (fun row =>
      row.name == classStringDisjunctionName && row.mayContainStringsCases.isSome) then
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing MayContainStrings lowering")
    let some (first :: second :: rest) := control.mayContainStringsCases
      | throw (IO.userError "missing MayContainStrings controls")
    let check := checkClassStringDisjunction func
    requireRefusal "may-contain-strings-entry"
      (checkLowering funcs inputs.probeKeys { control with mayContainStringsCases := none })
    requireRefusal "may-contain-strings-entry"
      (check { control with mayContainStringsCases := some (second :: second :: rest) })
    requireRefusal "may-contain-strings-receiver"
      (checkClassStringDisjunctionCase func { first with receiver := .null } [0, 1])
    requireRefusal "may-contain-strings-result"
      (checkClassStringDisjunctionCase func { first with result := !first.result } [0, 1])
    let shortened := control.deps.drop 1
    requireRefusal "may-contain-strings-callee" (check { control with deps := shortened, resolvedDeps := shortened })
    let .seq [left, guard, _, result] := func.body | throw (IO.userError "missing disjunction call sites")
    requireRefusal "may-contain-strings-descent"
      (checkClassStringDisjunction { func with body := .seq [left, guard, left, result] } control)
    entryMutants := entryMutants + 6
    IO.println s!"CLASS STRING DISJUNCTION cases={rest.length + 2} mutants=6/6"
  if let some control := inputs.rows.find? (fun row =>
      row.name == "ClassIntersection[0,0].MayContainStrings" && row.mayContainStringsSites.isSome) then
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing class-set lowering")
    let some cases := control.mayContainStringsCases | throw (IO.userError "missing class-set cases")
    let first :: _ := cases | throw (IO.userError "empty class-set cases")
    let some [leftTargets, rightTargets] := control.mayContainStringsSites
      | throw (IO.userError "missing class-set call targets")
    let check := fun row => checkClassSet func row "ClassIntersection" 0 0
    requireRefusal "class-set-entry"
      (checkLowering funcs inputs.probeKeys { control with mayContainStringsCases := none })
    let missingRightEdge := some [leftTargets, rightTargets.drop 1]
    requireRefusal "class-set-callee" (check { control with mayContainStringsSites := missingRightEdge })
    let missingWitness := some (cases.filter (·.fixture != "\\q{}&&\\D"))
    requireRefusal "class-set-witnesses" (check { control with mayContainStringsCases := missingWitness })
    requireRefusal "class-set-receiver"
      (checkClassSetCase func "ClassIntersection" 0 0 [0, 1] { first with receiver := .null })
    requireRefusal "class-set-result"
      (checkClassSetCase func "ClassIntersection" 0 0 [0, 1] { first with result := !first.result })
    let .seq [left, leftGuard, _, rightGuard, result] := func.body
      | throw (IO.userError "missing intersection call sites")
    let redirected := { func with body := .seq [left, leftGuard, left, rightGuard, result] }
    requireRefusal "class-set-descent" (checkClassSet redirected control "ClassIntersection" 0 0)
    let some absent := inputs.rows.find? (·.name == "ClassUnion[0,0].MayContainStrings")
      | throw (IO.userError "missing absent union tail control")
    let some union := funcs.find? (·.name == absent.name) | throw (IO.userError "missing union lowering")
    let .seq [.if_ _ yes no branch, result] := union.body | throw (IO.userError "missing union tail guard")
    let wrongSlot := Expr.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))
    let unsafeGuard := { union with body := .seq [.if_ wrongSlot yes no branch, result] }
    requireRefusal "class-set-tail" (checkClassSet unsafeGuard absent "ClassUnion" 0 0)
    entryMutants := entryMutants + 7
    IO.println "CLASS SET MAY CONTAIN STRINGS mutants=7/7"
  if let some control := inputs.rows.find? (fun row =>
      row.name == containsArgumentsDefault && row.containsArgumentsCases.isSome) then
    let some func := funcs.find? (fun func => func.name == control.name)
      | throw (IO.userError "missing ContainsArguments lowering")
    let some (production, rhs, fixtures) := containsArgumentsEntry control.name
      | throw (IO.userError "missing ContainsArguments fixtures")
    let some (first :: second :: rest) := control.containsArgumentsCases
      | throw (IO.userError "missing ContainsArguments controls")
    let check := fun row => checkContainsArguments func row production rhs fixtures
    requireRefusal "contains-arguments-entry"
      (checkLowering funcs inputs.probeKeys { control with containsArgumentsCases := none })
    requireRefusal "contains-arguments-entry"
      (check { control with containsArgumentsCases := some (second :: second :: rest) })
    requireRefusal "contains-arguments-receiver"
      (checkContainsArgumentsCase func production rhs { first with receiver := .null })
    requireRefusal "contains-arguments-result"
      (checkContainsArgumentsCase func production rhs { first with result := !first.result })
    requireRefusal "contains-arguments-callee" (check { control with resolvedDeps := control.resolvedDeps.drop 1 })
    let .seq (_ :: body) := func.body | throw (IO.userError "missing original receiver binding")
    requireRefusal "contains-arguments-descent"
      (checkContainsArgumentsDescent { func with body := .seq body } production rhs)
    entryMutants := entryMutants + 6
    let checked := inputs.rows.filterMap (·.containsArgumentsCases)
    IO.println s!"CONTAINS ARGUMENTS rows={checked.length} cases={(checked.map List.length).foldl (· + ·) 0} mutants=6/6"
  if let some control := inputs.rows.find? (fun row => row.identifierStringValueCases.isSome) then
    let some func := funcs.find? (fun func => func.name == identifierStringValueName)
      | throw (IO.userError "missing Identifier StringValue lowering")
    let some (first :: rest) := control.identifierStringValueCases
      | throw (IO.userError "missing Identifier StringValue controls")
    requireRefusal "identifier-string-value-grammar"
      (checkIdentifierStringValue func { control with identifierStringValueGrammar := none })
    requireRefusal "identifier-string-value-grammar"
      (checkIdentifierStringValue func { control with identifierStringValueGrammar := some .null })
    requireRefusal "identifier-string-value-entry"
      (checkIdentifierStringValue func { control with identifierStringValueCases := none })
    requireRefusal "identifier-string-value-callee"
      (checkIdentifierStringValue func { control with deps := control.deps.drop 1 })
    requireRefusal "identifier-string-value-site"
      (checkIdentifierStringValueSite { func with body := .seq [] })
    requireRefusal "identifier-string-value-receiver"
      (checkIdentifierStringValueCase func { first with receiver := .null })
    requireRefusal "identifier-string-value-result"
      (checkIdentifierStringValueCase func { first with result := first.result ++ "x" })
    entryMutants := entryMutants + 7
    IO.println s!"IDENTIFIER STRING VALUE cases={rest.length + 1} mutants=7/7"
  if let some control := inputs.rows.find? (fun row => row.privateBoundIdentifiersCases.isSome) then
    let some func := funcs.find? (fun func => func.name == privateBoundIdentifiersName)
      | throw (IO.userError "missing private bound identifiers lowering")
    let some (first :: rest) := control.privateBoundIdentifiersCases
      | throw (IO.userError "missing private bound identifiers controls")
    requireRefusal "private-bound-identifiers-grammar"
      (checkPrivateBoundIdentifiers func { control with privateBoundIdentifiersGrammar := none })
    requireRefusal "private-bound-identifiers-grammar"
      (checkPrivateBoundIdentifiers func { control with privateBoundIdentifiersGrammar := some .null })
    requireRefusal "private-bound-identifiers-entry"
      (checkPrivateBoundIdentifiers func { control with privateBoundIdentifiersCases := some rest })
    requireRefusal "private-bound-identifiers-callee"
      (checkPrivateBoundIdentifiers func { control with resolvedDeps := [] })
    requireRefusal "private-bound-identifiers-site"
      (checkPrivateBoundIdentifiersSite { func with body := .seq [] })
    requireRefusal "private-bound-identifiers-receiver"
      (checkPrivateBoundIdentifiersCase func { first with receiver := .null } [false, false])
    requireRefusal "private-bound-identifiers-receiver"
      (checkPrivateBoundIdentifiersCase func first [false, true])
    requireRefusal "private-bound-identifiers-result"
      (checkPrivateBoundIdentifiersCase func { first with result := first.result ++ "x" } [false, false])
    entryMutants := entryMutants + 8
    IO.println s!"PRIVATE BOUND IDENTIFIERS cases={rest.length + 1} mutants=8/8"
  if let some control := inputs.rows.find? (fun row => row.importsBoundNamesCases.isSome) then
    let cases ← checkChildListRefusals importsBoundNamesEntry funcs control
      control.importsBoundNamesCases control.importsBoundNamesSites
    entryMutants := entryMutants + 8
    IO.println s!"IMPORTS BOUND NAMES cases={cases} mutants=8/8"
  if let some control := inputs.rows.find? (fun row => row.topLevelLexicalCases.isSome) then
    let cases ← checkChildListRefusals topLevelLexicalEntry funcs control
      control.topLevelLexicalCases control.topLevelLexicalSites
    entryMutants := entryMutants + 8
    IO.println s!"TOP LEVEL LEXICAL DECLARATIONS cases={cases} mutants=8/8"
  if let some control := inputs.rows.find? (fun row => row.classPrivateBoundIdentifiersCases.isSome) then
    let cases ← checkChildListRefusals classPrivateBoundIdentifiersEntry funcs control
      control.classPrivateBoundIdentifiersCases control.classPrivateBoundIdentifiersSites
    entryMutants := entryMutants + 8
    IO.println s!"CLASS PRIVATE BOUND IDENTIFIERS cases={cases} mutants=8/8"
  if let some control := inputs.rows.find? (fun row =>
      row.name == "BindingProperty[1,0].ContainsExpression" && row.bindingExpressionCases.isSome) then
    let some entry := bindingExpressionEntry control.name | throw (IO.userError control.name)
    let some func := funcs.find? (fun func => func.name == control.name) | throw (IO.userError control.name)
    let some (first :: rest) := control.bindingExpressionCases | throw (IO.userError "missing binding fixtures")
    let some sites := control.bindingExpressionSites | throw (IO.userError "missing binding sites")
    let .seq (.sdoCall lhs base op args :: tail) := func.body | throw (IO.userError "missing binding body")
    let redirected := { func with body := .seq (.sdoCall lhs (.ref (.var (.name "this"))) op args :: tail) }
    let wrongMethod := { func with body := .seq (.sdoCall lhs base bindingExpressionMethod args :: tail) }
    let wrongResult := { func with body := .seq ((.sdoCall lhs base op args :: tail).dropLast ++ [.return_ (.bool false)]) }
    let deps := control.deps.filter (· != "PropertyName[0,0].IsComputedPropertyKey")
    requireRefusal "binding-expression-descent" (checkBindingExpressionDescent entry redirected)
    requireRefusal "binding-expression-descent" (checkBindingExpressionDescent entry wrongMethod)
    requireRefusal "binding-expression-branch" (checkBindingExpressionDescent entry wrongResult)
    requireRefusal "binding-expression-callee"
      (checkBindingExpression entry func { control with deps, resolvedDeps := deps })
    requireRefusal "binding-expression-callee"
      (checkBindingExpression entry func { control with bindingExpressionSites := some sites.tail })
    requireRefusal "binding-expression-entry"
      (checkBindingExpression entry func { control with bindingExpressionCases := some rest })
    requireRefusal "binding-expression-receiver"
      (checkBindingExpressionCase entry func { first with fixture := first.fixture ++ "," })
    requireRefusal "binding-expression-receiver"
      (checkBindingExpressionCase { entry with sub := 1 } func first)
    requireRefusal "binding-expression-result" (checkBindingExpressionCase entry func { first with result := !first.result })
    requireRefusal "binding-expression-witnesses"
      (checkBindingExpression entry func { control with
        bindingExpressionCases := some ((first :: rest).filter (·.fixture != "[k]:a")) })
    entryMutants := entryMutants + 10
    IO.println s!"BINDING EXPRESSION cases={rest.length + 1} mutants=10/10"
  if let some control := inputs.rows.find? (fun row =>
      row.name == "FormalParameterList[1,0].ContainsExpression" && row.bindingExpressionCases.isSome) then
    let some entry := bindingExpressionEntry control.name | throw (IO.userError control.name)
    let some func := funcs.find? (fun func => func.name == control.name) | throw (IO.userError control.name)
    let some cases := control.bindingExpressionCases | throw (IO.userError "missing formal parameter fixtures")
    let .seq [left, .if_ (.binary .eq test (.bool true)) yes no false, right, result] := func.body
      | throw (IO.userError "missing formal parameter body")
    let reversed := { func with body := .seq [left, .if_ (.binary .eq test (.bool false)) yes no false, right, result] }
    let reversedSlots := { func with body := .seq [right, .if_ (.binary .eq test (.bool true)) yes no false, left, result] }
    requireRefusal "binding-expression-branch" (checkBindingExpressionDescent entry reversed)
    requireRefusal "binding-expression-descent" (checkBindingExpressionDescent entry reversedSlots)
    let deps := control.deps.filter (· != control.name)
    requireRefusal "binding-expression-callee" (checkBindingExpression entry func { control with deps, resolvedDeps := deps })
    requireRefusal "binding-expression-witnesses"
      (checkBindingExpression entry func { control with
        bindingExpressionCases := some (cases.filter (·.fixture != "a,b,c")) })
    let some rightInitializer := cases.find? (·.fixture == "a,a=0")
      | throw (IO.userError "missing formal parameter initializer")
    requireRefusal "binding-expression-result"
      (checkBindingExpressionCase entry func { rightInitializer with result := !rightInitializer.result })
    entryMutants := entryMutants + 5
    IO.println s!"FORMAL EXPRESSION cases={cases.length} mutants=5/5"
  if let some control := inputs.rows.find? (fun row => row.name == arrowExpressionName && row.arrowExpressionCases.isSome) then
    let some func := funcs.find? (fun func => func.name == control.name) | throw (IO.userError control.name)
    let some (first :: rest) := control.arrowExpressionCases | throw (IO.userError "missing arrow parse fixtures")
    let some callees := control.arrowExpressionCallees | throw (IO.userError "missing arrow parse callees")
    let .seq (.let_ name (.parse code _) :: tail) := func.body
      | throw (IO.userError "missing arrow parse instruction")
    let wrongGoal := { func with body := .seq (.let_ name (.parse code (.grammarSymbol "ParenthesizedExpression" [])) :: tail) }
    requireRefusal "arrow-expression-structure" (checkArrowExpression wrongGoal control)
    requireRefusal "arrow-expression-callee"
      (checkArrowExpression func { control with arrowExpressionCallees := some callees.tail })
    requireRefusal "arrow-expression-receiver"
      (checkArrowExpression func { control with arrowExpressionCases := some ({ first with params := [] } :: rest) })
    requireRefusal "arrow-expression-parse"
      (checkArrowExpression func { control with arrowExpressionCases := some ({ first with parsed := none } :: rest) })
    requireRefusal "arrow-expression-result"
      (checkArrowExpression func { control with
        arrowExpressionCases := some ({ first with result := first.result.map Bool.not } :: rest) })
    requireRefusal "arrow-expression-coverage"
      (checkArrowExpression func { control with
        arrowExpressionCases := some ((first :: rest).filter (·.fixture != "()")) })
    entryMutants := entryMutants + 6
    IO.println s!"ARROW EXPRESSION cases={rest.length + 1} mutants=6/6"
  let mut captureMutants := 0
  if inputs.rows.any (·.captureRequired) then
    let some captureControl := inputs.rows.find? (fun row =>
        match row.captureReceipt with
        | some receipt => !receipt.captures.isEmpty
        | none => false)
      | throw (IO.userError "missing capture mutation control")
    let continuationControl? := inputs.rows.find? (fun row =>
      match row.captureReceipt with
      | some receipt => receipt.kind == "continuation" && !receipt.continuationSlot.isEmpty
      | none => false)
    requireRefusal "capture-context" (checkLowering funcs inputs.probeKeys
      (mapCaptureReceipt captureControl fun receipt =>
        { receipt with creator := receipt.creator ++ "/wrong", instructionHash := receipt.instructionHash ++ "0" }))
    requireRefusal "capture-context" (checkLowering funcs inputs.probeKeys
      (mapCaptureReceipt captureControl fun receipt => { receipt with captures := if receipt.captures.length == 1 then [] else receipt.captures.reverse }))
    requireRefusal "capture-context" (checkLowering funcs inputs.probeKeys
      { captureControl with captureReceipt := none })
    match continuationControl? with
    | some continuationControl =>
      requireRefusal "capture-context" (checkLowering funcs inputs.probeKeys
        (mapCaptureReceipt continuationControl fun receipt =>
          { receipt with continuationSlot :=
              if receipt.continuationSlot == "__RETURN_CONT__" then "__RESUME_CONT__" else "__RETURN_CONT__" }))
      captureMutants := 4
    | none =>
      IO.println "MUTANT CONTROL kind=capture-continuation receipts=0 status=not-applicable"
      captureMutants := 3
  let missingCensusRow := { first with name := first.name ++ "/missing" }
  let blockedRow := { first with deps := [missingCensusRow.name] }
  unless (censusClosedRows [blockedRow, missingCensusRow] [blockedRow] 1).isEmpty do
    throw (IO.userError "admission census accepted a row with a missing census callee")
  IO.println "MUTANT REFUSED dependency-closure"
  let mutantTotal := 7 + resolverMutants + lexicalMutants + returnTyMutants + structuralMutants + probeMutants +
    captureMutants + slotMutants + fieldProbeMutants + entryMutants
  IO.println s!"ADMISSION CENSUS rows={inputs.rows.length} eligible={eligible.length} admitted={admitted.length} mutants={mutantTotal}/{mutantTotal}"

def main (args : List String) : IO Unit := do
  match args with
  | [inputPath, "ast-field-sdo"] => runAstFieldSdo inputPath
  | [inputPath, "scalar-sdo"] => runScalarSdo inputPath
  | [inputPath, "quantifier-bounds-sdo"] => runQuantifierBoundsSdo inputPath
  | [inputPath, "code-unit-sdo"] => runCodeUnitSdo inputPath
  | [inputPath, "enum-sdo"] => runEnumSdo inputPath
  | [inputPath, "constant-list-sdo"] => runConstantListSdo inputPath
  | [inputPath, "boolean-sdo"] => runBooleanSdo inputPath
  | [inputPath, "checked-candidates"] => runCheckedCandidates inputPath
  | [inputPath, "admission-census"] => runAdmissionCensus inputPath
  | [inputPath, "local-admission-census"] => runLocalAdmissionCensus inputPath
  | ["completion-sites"] => runCompletionSiteCensus
  | [inputPath] => runAdmission inputPath [] []
  | [inputPath, "numeric-comparisons"] => runAdmission inputPath comparisons []
  | [inputPath, "numeric-arithmetic"] => runAdmission inputPath (comparisons ++ arithmetic) []
  | _ => throw (IO.userError
      "usage: lean --run IRAdmission.lean <inputs.json> [numeric-comparisons|numeric-arithmetic|checked-candidates|admission-census|local-admission-census|boolean-sdo|constant-list-sdo|enum-sdo|code-unit-sdo|quantifier-bounds-sdo|scalar-sdo|ast-field-sdo] | completion-sites")
