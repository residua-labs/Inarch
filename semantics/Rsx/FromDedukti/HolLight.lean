import LayerLower
import HolSourceSignature
import Lean

namespace Rsx.FromDedukti.HolLight

set_option autoImplicit false

open HolSourceSignature (localName)

private def primitives : List (String × String) :=
  [("Set", "set"), ("bool", "bool"), ("fun", "arrow"), ("El", "elTy"),
   ("Prf", "prf"), ("eq", "eq"), ("all", "all"), ("imp", "imp"), ("not", "not"),
   ("T", "top"), ("F", "bot"), ("and", "and"), ("or", "or"), ("ex", "ex"),
   ("ex1", "ex1"), ("fun_ext", "fun_ext"), ("prop_ext", "prop_ext"),
   ("REFL", "refl"), ("MK_COMB", "mk_comb"), ("EQ_MP", "eq_mp"),
   ("top_intro", "top_intro"), ("and_intro", "and_intro"),
   ("and_elim1", "and_elim1"), ("and_elim2", "and_elim2"),
   ("ex_intro", "ex_intro"), ("ex_elim", "ex_elim"),
   ("or_intro1", "or_intro1"), ("or_intro2", "or_intro2"), ("or_elim", "or_elim")]

private def target (name : String) : String := "Polyproof.HolLight." ++ name

private def inhabitedTarget (name : String) : String := "Polyproof.HolInhabited." ++ name

private def partitionNamespace (inhabited : Bool) : String :=
  if inhabited then "Polyproof.HolPointed" else "Polyproof.HolLight"

private inductive SelectionUse where
  | none | operator | law

private def SelectionUse.binder : SelectionUse → String
  | .none => ""
  | .operator => s!" (dkSelection : {inhabitedTarget "Selection"})"
  | .law => s!" (dkSelection : {inhabitedTarget "Selection"}) (dkSelects : {inhabitedTarget "Selects"} dkSelection)"

private def SelectionUse.arguments : SelectionUse → String
  | .none => ""
  | .operator => " dkSelection"
  | .law => " dkSelection dkSelects"

private def SelectionUse.merge : SelectionUse → SelectionUse → SelectionUse
  | .law, _ | _, .law => .law
  | .operator, _ | _, .operator => .operator
  | .none, .none => .none

private def SelectionUse.label : SelectionUse → String
  | .none => "none"
  | .operator => "operator"
  | .law => "law"

private def SelectionUse.ofType : Lean.Expr → SelectionUse
  | .forallE `dkSelection _ (.forallE `dkSelects _ _ _) _ => .law
  | .forallE `dkSelection _ _ _ => .operator
  | _ => .none

inductive Profile where
  | theory
  | listSlice
  | foundation
  | inhabited

-- Realizations for the definitions present in the pinned HOL foundation.
private def foundationRealizations : List (String × String) :=
  [("T_def", "def_top"), ("{|/\\\\_def|}", "def_and"),
   ("{|==>_def|}", "def_imp"), ("!_def", "def_all"), ("?_def", "def_ex"),
   ("{|\\\\/_def|}", "def_or"), ("F_def", "def_false"),
   ("{|~_def|}", "def_not"), ("?!_def", "def_ex1")]

private def partitionRealizations : List (String × String) :=
  foundationRealizations ++
    [("_FALSITY_", "bot"), ("_FALSITY__def", "def_falsity"), ("axiom_0", "eta"),
     ("ind", "ind"), ("axiom_6", "infinity")]

-- Realizations for the slice of the pinned hol2dk list export. Its three
-- cut declarations retain their original Dedukti types.
private def listRealizations : List (String × String) :=
  [("num", "num"), ("list", "list"), ("NIL", "nil"), ("APPEND", "append"),
   ("LENGTH", "length"), ("lem1293528", "appendNil"),
   ("lem1293538", "reflexiveEqualsTop"), ("lem1293547", "allConstForNumList")]

private def theorySymbol (symbol : String) : String :=
  if symbol.startsWith "theory_hol." then symbol.drop 11 else symbol

private def isTheoryPrimitive (defined : String → Bool) (name primitive : String) : Bool :=
  theorySymbol name == primitive && !defined name

private def carrier (defined : String → Bool) : Layer.Term → Layer.Term
  | .const name =>
    if isTheoryPrimitive defined name "bool" then .const ""
    else .app (.const "theory_hol.El") (.const name)
  | .app (.app (.const head) a) b =>
    if isTheoryPrimitive defined head "fun" then
      .pi (carrier defined a) ((carrier defined b).lift 0 1)
    else .app (.const "theory_hol.El") (.app (.app (.const head) a) b)
  | other => .app (.const "theory_hol.El") other

-- Each of these pointed primitives is an abbreviation over its carrier.
private def carrierPrimitives : List (String × String) :=
  [("eq", "eq"), ("all", "all"), ("ex", "ex"), ("ex1", "ex1"), ("REFL", "refl"),
   ("ex_intro", "ex_intro"), ("ex_elim", "ex_elim")]

private def carrierBinaryPrimitives : List (String × String) :=
  [("fun_ext", "fun_ext"), ("MK_COMB", "mk_comb")]

-- The reader cannot produce a name starting with this prefix.
private def carrierPrefix : String := "%hol_carrier."

/-- Expose the boolean and function carriers before elaboration, including
the carrier argument of primitives defined by direct delegation to HolLight. -/
private def exposeCarriers (defined : String → Bool) : Layer.Term → Layer.Term
  | .app (.const head) arg =>
    let arg := exposeCarriers defined arg
    if defined head then .app (.const head) arg
    else if theorySymbol head == "El" then carrier defined arg
    else match carrierPrimitives.lookup (theorySymbol head) with
      | some primitive => .app (.const (carrierPrefix ++ primitive)) (carrier defined arg)
      | none => .app (.const head) arg
  | .app (fn@(.app (.const head) a)) b =>
    let b := exposeCarriers defined b
    match if defined head then none else carrierBinaryPrimitives.lookup (theorySymbol head) with
    | some primitive =>
      .app (.app (.const (carrierPrefix ++ primitive)) (carrier defined (exposeCarriers defined a)))
        (carrier defined b)
    | none => .app (exposeCarriers defined fn) b
  | .app fn arg => .app (exposeCarriers defined fn) (exposeCarriers defined arg)
  | .lam domain body => .lam (exposeCarriers defined domain) (exposeCarriers defined body)
  | .pi domain body => .pi (exposeCarriers defined domain) (exposeCarriers defined body)
  | other => other

private def inhabitedPrimitives : List (String × String) :=
  [("Set", "Set"), ("El", "El"), ("bool", "bool"), ("fun", "arrow"), ("Prf", "Prf"),
   ("el", "el"), ("eq", "eq"), ("all", "all"), ("ex", "ex"), ("ex1", "ex1"),
   ("fun_ext", "fun_ext"), ("REFL", "refl"), ("MK_COMB", "mk_comb"),
   ("ex_intro", "ex_intro"), ("ex_elim", "ex_elim")]

private def typeDefinitionRealizations : List (String × (String × SelectionUse)) :=
  [("hol_typedef.point", ("witnessPoint", .none)), ("hol_typedef.make", ("subtype", .none)),
   ("hol_typedef.rep", ("rep", .none)), ("hol_typedef.abs", ("abs", .operator)),
   ("hol_typedef.absRep", ("absRep", .law)), ("hol_typedef.repAbs", ("repAbsEq", .law))]

private def termDependencies (scope : List String) (deps : Std.HashSet String) :
    Term → Std.HashSet String
  | .type => deps
  | .name name => if scope.contains name then deps else deps.insert name
  | .app fn arg => termDependencies scope (termDependencies scope deps fn) arg
  | .pi binder domain body =>
    termDependencies (binder.toList ++ scope) (termDependencies scope deps domain) body
  | .lam binder domain body =>
    let deps := match domain with
      | some domain => termDependencies scope deps domain
      | none => deps
    termDependencies (binder :: scope) deps body
  | .letIn binder domain value body =>
    let deps := termDependencies scope (termDependencies scope deps domain) value
    termDependencies (binder :: scope) deps body

private def primitiveSelectionUse (symbol : String) : SelectionUse :=
  let name := theorySymbol symbol
  if name == "choice" then .operator
  else ((typeDefinitionRealizations.lookup name).map (·.2)).getD .none

private def dependencySelection (select : String → SelectionUse)
    (refs : Std.HashSet String) (direct : SelectionUse) : SelectionUse :=
  refs.fold (fun use symbol => use.merge (select symbol)) direct

/-- Propagate the choice prefix through the theory in declaration order. -/
private def theorySelection (commands : Array Command) : String → SelectionUse :=
  let uses : Std.HashMap String SelectionUse := commands.foldl (fun uses command =>
    match command with
    | .decl name _ ty (some value) =>
      let refs := (ty.toList ++ [value]).foldl (termDependencies []) {}
      let select := fun symbol => uses.getD symbol (primitiveSelectionUse symbol)
      uses.insert name (dependencySelection select refs .none)
    | _ => uses) {}
  fun symbol => uses.getD symbol (primitiveSelectionUse symbol)

private def interp (defined : String → Bool) (inhabited : Bool := false)
    (selection : String → SelectionUse := fun _ => .none) : Interpretation where
  sort := "(Type 1)"
  resolve := fun symbol =>
    let name := theorySymbol symbol
    if defined symbol then
      let reference := s!"@{partitionNamespace inhabited}.{localName symbol}"
      some (if inhabited then reference ++ (selection symbol).arguments else reference)
    else if inhabited then
      if name.isEmpty then some "Prop"  -- Internal carrier of `bool`.
      else if symbol.startsWith carrierPrefix then
        some ("@" ++ target (symbol.drop carrierPrefix.length))
      else if name == "choice" then some ("@" ++ inhabitedTarget "choose" ++ SelectionUse.operator.arguments)
      else if let some (realization, use) := typeDefinitionRealizations.lookup name then
        some ("@" ++ inhabitedTarget realization ++ use.arguments)
      else match inhabitedPrimitives.lookup name with
        | some primitive => some ("@" ++ inhabitedTarget primitive)
        | none => (primitives.lookup name).map fun primitive => "@" ++ target primitive
    else if name == "Set" then some "Type"
    else if name == "bool" then some "Prop"
    else if name == "El" then some "fun a : Type => a"
    else (primitives.lookup name).map fun constant => "@" ++ target constant

private def layerSort : Layer.SortName → String
  | .type => "(Type 1)"
  | .kind => "(Type 2)"

private def lowerPartitionTerm (defined : String → Bool) (inhabited : Bool)
    (term : Term) (selection : String → SelectionUse)
    (localReference : String → Option String := fun _ => none)
    (sort : Layer.SortName → String := layerSort) : Except String String := do
  let term ← elaborateLayer [] term
  let term := if inhabited then exposeCarriers defined term else term
  let resolve := (interp defined inhabited selection).resolve
  lowerLayer sort (fun symbol => (localReference symbol).orElse (fun _ => resolve symbol)) 0 term

-- These binders are the types of hol2dk's three implicit rule contexts.
-- Their names are taken from the parsed context, so renaming is harmless.
private def ruleContext (index : Nat) (args : List (String × Option Term)) :
    Except String (List (String × Term)) := do
  let [(a, aTy), (b, bTy)] := args | throw "dk_hol_rule_arity"
  let set := Term.name "Set"
  let elBool := Term.app (.name "El") (.name "bool")
  let (defaultA, defaultB) ← match index with
    | 0 => pure (set, set)
    | 1 => pure (elBool, elBool)
    | 2 => pure (set, .pi none (.app (.name "El") (.name a)) elBool)
    | _ => throw "dk_hol_unknown_rule"
  return [(a, aTy.getD defaultA), (b, bTy.getD defaultB)]

def translate (commands : Array Command) (profile : Profile := .theory) :
    Except String (String × Nat × List String) := do
  let (realizations, extraImports, inhabited) := match profile with
    | .theory => ([], "", false)
    | .listSlice => (listRealizations, "import HolListCuts\n", false)
    | .foundation => (foundationRealizations, "import HolFoundation\n", false)
    | .inhabited => ([], "import HolInhabited\n", true)
  let namespaceName := partitionNamespace inhabited
  let selection := if inhabited then theorySelection commands else fun _ => .none
  let mut source := s!"import HolPrimitives\n{extraImports}\nnoncomputable section\nnamespace {namespaceName}\n\n"
  let mut defined : List String := []
  let mut unavailable : List String := []
  let mut ruleIndex := 0
  let mut seen : List String := []
  for command in commands do
    let lower := if inhabited then fun term => lowerPartitionTerm defined.contains true term selection
      else lowerClosed (interp defined.contains)
    match command with
    | .require mod => throw s!"dk_hol_unresolved_module {mod}"
    | .decl name isTheorem ty value =>
      if seen.contains name then throw s!"dk_duplicate_declaration {name}"
      seen := name :: seen
      match value with
      | none =>
        if let some realization := realizations.lookup name then
          let some ty := ty | throw s!"dk_untyped_realization {name}"
          let annotation ← lower ty
          source := source ++ s!"def {localName name} : {annotation} := @{target realization}\n"
          defined := name :: defined
        else if ((interp (fun _ => false) inhabited).resolve name).isNone then
          unavailable := name :: unavailable
      | some value =>
        let annotation ← match ty with
          | some ty => pure (" : " ++ (← lower ty))
          | none => pure ""
        let value ← lower value
        let keyword := if isTheorem then "theorem" else "def"
        let binder := (selection name).binder
        source := source ++ s!"{keyword} {localName name}{binder}{annotation} := {value}\n"
        defined := name :: defined
    | .rule args lhs rhs =>
      let ctx ← ruleContext ruleIndex args
      let (context, rule) ← elaborateLayerRule ctx lhs rhs
      let context := if inhabited then context.map (exposeCarriers defined.contains) else context
      let resolve := (interp defined.contains inhabited selection).resolve
      let decl ← lowerLayerRule layerSort resolve s!"rule_{ruleIndex}" context rule
      source := source ++ (if inhabited then s!"section\nvariable{SelectionUse.law.binder}\n{decl}end\n" else decl)
      ruleIndex := ruleIndex + 1
  return (source ++ s!"\nend {namespaceName}\n", ruleIndex, unavailable.reverse)

/-- Generate the pointed signature with exposed carriers for admission.
    The Core replay separately checks the types against the raw annotations. -/
def translateSignature (commands : Array Command) : Except String String := do
  let defined := commands.foldl (fun names command => match command with
    | .decl name _ _ (some _) => name :: names
    | _ => names) ([] : List String)
  let sort : Layer.SortName → String := fun
    | .type => "(Sort _)"
    | .kind => layerSort .kind
  let selection := theorySelection commands
  let resolve := (interp defined.contains true selection).resolve
  let mut source := "import HolPointedTheory\n\nnoncomputable section\nnamespace Polyproof.HolSignature\n"
  for (name, ty) in ← HolSourceSignature.entries commands do
    let annotation ← lowerPartitionTerm defined.contains true ty selection (sort := sort)
    let some term := resolve name
      | throw s!"dk_uninterpreted_symbol {name}"
    source := source ++ s!"def {localName name}{SelectionUse.law.binder} : {annotation} := {term}\n"
  return source ++ "end Polyproof.HolSignature\n"

private def declarationName (name : String) (inhabited : Bool) : Lean.Name :=
  .str (partitionNamespace inhabited).toName (localName name)

private structure PartitionRow where
  input : String
  lineNo : Nat
  source : String
  deriving Inhabited

private def PartitionRow.parse {α : Type} (row : PartitionRow) (result : Except String α) : IO α :=
  match result with
  | .ok value => pure value
  | .error reason => throw (IO.userError s!"{row.input}:{row.lineNo}: {reason}")

private def partitionDecl (row : PartitionRow) :
    IO (Option (String × Bool × Option Term × Option Term)) := do
  match ← row.parse (read row.source) with
  | #[] => return none
  | #[.decl name isTheorem ty body] => return some (name, isTheorem, ty, body)
  | _ => row.parse (.error "dk_partition_expected_declaration")

private def termSource : Term → String
  | .type => "Type"
  | .name name => name
  | .app fn arg => s!"({termSource fn} {termSource arg})"
  | .pi none domain body => s!"({termSource domain} -> {termSource body})"
  | .pi (some binder) domain body => s!"({binder} : {termSource domain} -> {termSource body})"
  | .lam binder none body => s!"({binder} => {termSource body})"
  | .lam binder (some domain) body => s!"({binder} : {termSource domain} => {termSource body})"
  | .letIn binder domain value body =>
    s!"(({binder} : {termSource domain} := {termSource value}) => {termSource body})"

private def namedProducts : Term → List (String × Term) × Term
  | .pi (some binder) domain body =>
    let (binders, result) := namedProducts body
    ((binder, domain) :: binders, result)
  | term => ([], term)

private def appHead : Term → Term
  | .app fn _ => appHead fn
  | term => term

private def definitionName (symbol : String) : String :=
  if symbol.startsWith "{|" then symbol.take (symbol.length - 2) ++ "_def|}"
  else symbol ++ "_def"

/-- Recover a hol2dk definitional equality using its exact telescope and RHS.
The translated declaration and the reflexivity witness are both checked. -/
private def definitionBodies (types : Std.HashMap String Term) (witness : String)
    (witnessType : Term) : Option (String × Term × Term) := do
  let (binders, result) := namedProducts witnessType
  let .app (.name "Prf") (.app (.app (.app (.name "eq") ty) lhs) rhs) := result | none
  let .name symbol := appHead lhs | none
  guard (definitionName symbol == witness)
  guard ((primitives.lookup symbol).isNone && (partitionRealizations.lookup symbol).isNone &&
    (partitionRealizations.lookup witness).isNone)
  let signature ← types[symbol]?
  let names := binders.map (·.1)
  guard (!names.any ([symbol, "Prf", "eq", "El", "REFL"].contains ·))
  guard (names.eraseDups.length == names.length)
  guard (lhs == (names.foldl (fun f x => .app f (.name x)) (.name symbol)))
  guard (signature == binders.foldr (fun (x, a) b => .pi (some x) a b) (.app (.name "El") ty))
  guard (!(termDependencies names {} rhs).contains symbol)
  let abstract := fun term => binders.foldr (fun (x, a) b => .lam x (some a) b) term
  return (symbol, abstract rhs, abstract (.app (.app (.name "REFL") ty) rhs))

/-- Prepare terms and axiom signature files for dependency selection. For
matched pairs, supply the original RHS before any theorem that uses it. -/
def realizeDefinitions (output terms axioms : System.FilePath) : IO Unit := do
  let termRows ← IO.FS.readFile terms
  let axiomRows ← IO.FS.readFile axioms
  let rows := fun (input : System.FilePath) (lines : String) =>
    (lines.splitOn "\n").enum.map fun (index, source) =>
      ({ input := input.toString, lineNo := index + 1, source } : PartitionRow)
  let terms := rows terms termRows
  let axioms := rows axioms axiomRows
  let mut types : Std.HashMap String Term := {}
  for row in terms do
    if let some (symbol, false, some ty, none) ← partitionDecl row then
      types := types.insert symbol ty
  let mut definitions : Std.HashMap String Term := {}
  let mut witnesses : Std.HashMap String Term := {}
  for row in axioms do
    if let some (name, false, some ty, none) ← partitionDecl row then
      if let some (symbol, value, proof) := definitionBodies types name ty then
        if definitions.contains symbol then row.parse (.error s!"dk_duplicate_definition {symbol}")
        definitions := definitions.insert symbol value
        witnesses := witnesses.insert name proof
  let stream ← IO.FS.Handle.mk output .write
  for (rows, bodies, keyword) in [(terms, definitions, "def"), (axioms, witnesses, "thm")] do
    for row in rows do
      if let some (name, false, some ty, none) ← partitionDecl row then
        if let some body := bodies[name]? then
          stream.putStrLn s!"{keyword} {name} : {termSource ty} := {termSource body}."
          continue
      stream.putStrLn row.source
  stream.flush
  IO.println s!"DEDUKTI restored_definitions={definitions.size}"

private def proofRecordId (name : String) : Option Nat := do
  guard (name.startsWith "lem")
  let digits := name.drop 3
  let id ← digits.toNat?
  guard (digits == toString id)
  return id

-- These identifiers are allocated by hol2dk inside proof and abbreviation files.
private def isExportDependency (name : String) : Bool :=
  let digits := fun (word : String) => !word.isEmpty && word.toList.all Char.isDigit
  (name.startsWith "lem" && digits (name.drop 3)) ||
    (["type", "term"].any fun stem => name.startsWith stem &&
      match (name.drop 4).splitOn "_" with
      | [part, index] => digits part && digits index
      | _ => false)

private def isTypeDefinitionHelper (name : String) : Bool :=
  name.startsWith "residua_typedef_" &&
    match (name.drop "residua_typedef_".length).splitOn "_" with
    | [id, role] => (proofRecordId ("lem" ++ id)).isSome && (role == "pred" || role == "point")
    | _ => false

/-- Prefer the earliest input row whose prerequisites have been emitted. -/
private def partitionOrder (indegree : Std.HashMap Nat Nat)
    (dependents : Std.HashMap Nat (List Nat)) : Except Nat (Array Nat) := do
  let mut remaining := indegree
  let mut ready : Lean.RBTree Nat compare := {}
  for (index, count) in indegree do
    if count == 0 then ready := ready.insert index
  let mut order := #[]
  repeat
    let some index := ready.min | break
    ready := ready.erase index
    remaining := remaining.erase index
    order := order.push index
    for next in dependents.getD index [] do
      let count := remaining.getD next 0 - 1
      remaining := remaining.insert next count
      if count == 0 then ready := ready.insert next
  for (index, _) in remaining do
    throw index
  return order

/-- Select the transitive source dependencies. Realizations replace only
bodyless declarations of the same type. Their helpers may bring in original
indexed witnesses, which are requested before publishing the selected cone. -/
def selectPartition (output roots : System.FilePath) (inputs : List String)
    (realizations : Option (System.FilePath × System.FilePath) := none) : IO Unit := do
  let mut rows : Array PartitionRow := #[]
  let mut byName : Std.HashMap String Nat := {}
  for input in inputs do
    let stream ← IO.FS.Handle.mk input .read
    let mut lineNo := 0
    repeat
      let source ← stream.getLine
      if source.isEmpty then break
      lineNo := lineNo + 1
      let row : PartitionRow := { input, lineNo, source }
      let some name ← row.parse (readDeclarationName source) | continue
      if byName.contains name then
        row.parse (.error s!"dk_duplicate_declaration {name}")
      byName := byName.insert name rows.size
      rows := rows.push row
  let mut helpers : Std.HashSet Nat := {}
  if let some (catalogue, _) := realizations then
    for (line, source) in (← IO.FS.readFile catalogue).splitOn "\n" |>.enum do
      let row : PartitionRow := { input := catalogue.toString, lineNo := line + 1, source }
      let some (name, isTheorem, ty, body) ← partitionDecl row | continue
      unless body.isSome do row.parse (.error s!"dk_missing_realization_body {name}")
      if let some index := byName[name]? then
        let some (_, false, some signature, none) ← partitionDecl rows[index]!
          | row.parse (.error s!"dk_realization_conflict {name}")
        unless ty == some signature do row.parse (.error s!"dk_realization_signature {name}")
        rows := rows.set! index row
      else
        unless !isTheorem && isTypeDefinitionHelper name do
          row.parse (.error s!"dk_unknown_realization {name}")
        byName := byName.insert name rows.size
        helpers := helpers.insert rows.size
        rows := rows.push row
  let mut pending : List Nat := []
  for line in (← IO.FS.readFile roots).splitOn "\n" do
    let name := line.trim
    if name.isEmpty then continue
    let some index := byName[name]?
      | throw (IO.userError s!"{roots}: dk_missing_root {name}")
    pending := index :: pending
  if pending.isEmpty then throw (IO.userError s!"{roots}: dk_no_roots")
  let mut selected : Std.HashSet Nat := {}
  let mut indegree : Std.HashMap Nat Nat := {}
  let mut dependents : Std.HashMap Nat (List Nat) := {}
  let mut missing : Std.HashSet Nat := {}
  repeat
    let index :: rest := pending | break
    pending := rest
    if selected.contains index then continue
    selected := selected.insert index
    let row := rows[index]!
    let some (name, _, ty, body) ← partitionDecl row
      | row.parse (.error "dk_partition_expected_declaration")
    let mut deps : Std.HashSet String := {}
    for term in ty.toList ++ body.toList do
      deps := termDependencies [] deps term
    let mut unresolved := 0
    for dep in deps do
      match byName[dep]? with
      | some target =>
        if realizations.isSome then
          dependents := dependents.insert target (index :: dependents.getD target [])
          unresolved := unresolved + 1
        else if index ≤ target then
          row.parse (.error s!"dk_forward_dependency {name} {dep}")
        pending := target :: pending
      | none =>
        if let some id := if helpers.contains index then proofRecordId dep else none then
          missing := missing.insert id
        else if isExportDependency dep then
          row.parse (.error s!"dk_missing_dependency {name} {dep}")
    if realizations.isSome then indegree := indegree.insert index unresolved
  let indices ← match realizations with
    | some (_, witnesses) => do
      let lines := (missing.toList.mergeSort (· ≤ ·)).map fun id => s!"{id}\n"
      IO.FS.writeFile witnesses (String.join lines)
      if missing.isEmpty then
        match partitionOrder indegree dependents with
        | .ok order => pure order
        | .error index => rows[index]!.parse (.error "dk_realization_dependency_cycle")
      else pure #[]
    | none => pure ((List.range rows.size).filter selected.contains).toArray
  unless missing.isEmpty do return
  let stream ← IO.FS.Handle.mk output .write
  for index in indices do
    let source := rows[index]!.source
    stream.putStr source
    unless source.endsWith "\n" do stream.putStrLn ""
  stream.flush
  IO.println s!"DEDUKTI indexed={rows.size} selected={selected.size}"

private def partitionRealization (name : String) (inhabited : Bool) : Option String := do
  if inhabited && name == "axiom_1" then
    return "@" ++ inhabitedTarget "select" ++ SelectionUse.law.arguments
  let primitive ← partitionRealizations.lookup name
  let namespaceName := if inhabited && (["def_all", "def_ex", "def_ex1", "eta", "ind"].contains primitive)
    then inhabitedTarget else target
  return "@" ++ namespaceName primitive

private structure ShardScope where
  root : Nat
  cuts : Std.HashSet Nat
  dependencies : Std.HashMap String (List Nat) := {}

private def ShardScope.namespaceName (scope : ShardScope) : Lean.Name :=
  .str `Polyproof.HolShard s!"shard{scope.root}"

private def ShardScope.declaration (scope : ShardScope) (name : String) : Lean.Name :=
  .str scope.namespaceName (localName name)

private def ShardScope.statement (scope : ShardScope) (name : String) : Lean.Name :=
  .str (.str scope.namespaceName "Statement") (localName name)

private def ShardScope.cut? (scope : ShardScope) (symbol : String) : Option Nat := do
  let id ← proofRecordId symbol
  guard (scope.cuts.contains id)
  return id

private def premiseName (id : Nat) : String := s!"dkPremise{id}"

private def premiseArguments (ids : List Nat) : String :=
  String.join (ids.map fun id => " " ++ premiseName id)

private def readShardScope (root : Nat) (path : System.FilePath) : IO ShardScope := do
  let mut cuts : Std.HashSet Nat := {}
  let mut previous : Option Nat := none
  let stream ← IO.FS.Handle.mk path .read
  repeat
    let line ← stream.getLine
    if line.isEmpty then break
    let text := line.trim
    let some id := proofRecordId ("lem" ++ text)
      | throw (IO.userError s!"{path}: dk_invalid_premise_id {text}")
    if id ≥ root || (previous.any (· ≥ id)) then
      throw (IO.userError s!"{path}: dk_unordered_premise {id}")
    cuts := cuts.insert id
    previous := some id
  return { root, cuts }

/-- A reference to an earlier declaration must pass the same prefix as
    its declaration. Raw proof assumptions carry that prefix even when
    their proposition does not mention the choice operator. -/
private def selectionUse (env : Lean.Environment) (symbol : String)
    (scope : Option ShardScope := none) : SelectionUse :=
  let shardInfo := scope.bind fun shard =>
    env.find? (if (shard.cut? symbol).isSome then shard.statement symbol else shard.declaration symbol)
  match shardInfo.orElse (fun _ => env.find? (declarationName symbol true)) with
  | some info => SelectionUse.ofType info.type
  | none => primitiveSelectionUse symbol

private def lowerDefinition (env : Lean.Environment) (name : String) (isTheorem inhabited : Bool)
    (ty body : Option Term) (scope : Option ShardScope) : Except String (String × List Nat) := do
  let selection := fun symbol => selectionUse env symbol scope
  let localReference := fun name => do
    let shard ← scope
    let dependencies ← shard.dependencies[name]?
    if let some id := shard.cut? name then return premiseName id
    return s!"@{shard.declaration name}{(selection name).arguments}{premiseArguments dependencies}"
  let defined := fun name =>
    ((scope.map (·.dependencies.contains name)).getD false) ||
      env.contains (declarationName name inhabited)
  let lower := fun term => lowerPartitionTerm defined inhabited term selection localReference
  let refs := (ty.toList ++ body.toList).foldl (termDependencies []) {}
  let direct := if name == "axiom_1" && body.isNone then SelectionUse.law else .none
  let selectionBinder := if inhabited then
    (dependencySelection selection refs direct).binder else ""
  let premises := match scope with
    | none => []
    | some shard =>
      let used : Std.HashSet Nat := refs.fold (fun used symbol =>
        (shard.dependencies.getD symbol []).foldl Std.HashSet.insert used) {}
      used.toList.mergeSort (· ≤ ·)
  let premiseBinders ← match scope with
    | none => pure ""
    | some shard => do
      let binders ← premises.mapM fun id => do
        let symbol := s!"lem{id}"
        let some dependencies := shard.dependencies[symbol]? | throw s!"dk_missing_premise {id}"
        let statementDependencies := dependencies.filter (· != id)
        unless statementDependencies.all (· < id) do throw s!"dk_forward_premise {id}"
        return s!" ({premiseName id} : @{shard.statement symbol}{(selection symbol).arguments}{premiseArguments statementDependencies})"
      pure (String.join binders)
  let binders := selectionBinder ++ premiseBinders
  if let some shard := scope then
    if let some id := shard.cut? name then
      if isTheorem || body.isSome || premises.any (· ≥ id) then
        throw s!"dk_invalid_premise {id}"
      let some statement := ty | throw s!"dk_missing_premise_type {id}"
      let value ← lower statement
      return (s!"noncomputable def {shard.statement name}{binders} : Prop := {value}\n", premises ++ [id])
  let value ← match body with
    | some value => lower value
    | none =>
      match partitionRealization name inhabited with
      | some realization => pure realization
      | none => throw s!"dk_uninterpreted_declaration {name}"
  let annotation ← match ty with
    | some ty => pure (" : " ++ (← lower ty))
    | none =>
      if body.isNone then throw s!"dk_untyped_realization {name}"
      else pure ""
  let keyword := if isTheorem then "theorem" else "noncomputable def"
  let declaration := (scope.map (·.declaration name)).getD (declarationName name inhabited)
  return (s!"{keyword} {declaration}{binders}{annotation} := {value}\n", premises)

private def realizedNames : Lean.NameSet :=
  let names := (primitives ++ partitionRealizations).foldl (fun names (_, realization) =>
    names.insert (target realization).toName) (Lean.NameSet.empty.insert `funext)
  let pointed := inhabitedPrimitives.map (·.2) ++
    ["choose", "select", "def_all", "def_ex", "def_ex1", "eta", "ind"] ++
    typeDefinitionRealizations.map (·.2.1)
  pointed.foldl (fun names realization => names.insert (inhabitedTarget realization).toName) names

private structure Closure where
  axioms : Lean.NameSet := {}
  realized : Lean.NameSet := {}

private abbrev ClosureCache := Std.HashMap Lean.Name Closure

private def Closure.features (closure : Closure) : List String :=
  [(closure.axioms.contains `propext, "propositional_extensionality"),
   (closure.realized.contains `funext, "function_extensionality"),
   (closure.realized.contains `Polyproof.HolInhabited.Set, "inhabited_types"),
   (closure.realized.contains `Polyproof.HolInhabited.choose, "epsilon"),
   (closure.realized.contains `Polyproof.HolInhabited.select, "choice"),
   (closure.realized.contains `Polyproof.HolInhabited.subtype, "type_definition")].filterMap fun (used, label) =>
    if used then some label else none

-- Reuse Lean 4.14's CollectAxioms state. Its visited set contains the
-- constants traversed through both the declaration type and its value.
private def collectClosure (env : Lean.Environment) (info : Lean.ConstantInfo)
    (cache : ClosureCache) : ClosureCache × Closure := Id.run do
  let mut cache := cache
  let mut used : Closure := {}
  for dependency in info.getUsedConstantsAsSet do
    let closure ← match cache[dependency]? with
      | some closure => pure closure
      | none =>
        let (_, state) := ((Lean.CollectAxioms.collect dependency).run env).run {}
        let closure : Closure :=
          { axioms := state.axioms.foldl Lean.NameSet.insert {}
            realized := state.visited.toList.foldl (fun found name =>
              if realizedNames.contains name then found.insert name else found) {} }
        cache := cache.insert dependency closure
        pure closure
    used := ⟨used.axioms ++ closure.axioms, used.realized ++ closure.realized⟩
  return (cache.insert info.name used, used)

/-- Unfold the checked pointed interpretation's proof and implication binders
    at saturated applications. Specializing a generic HOL theorem can then
    compare products without rediscovering these reductions at each binder. -/
private def exposeProofBinders (env : Lean.Environment) (term : Lean.Expr) :
    Lean.CoreM Lean.Expr :=
  Lean.Core.transform term (pre := fun expr => do
    let .const name levels := expr.getAppFn | return .continue
    let arity :=
      match name with
      | `Polyproof.HolInhabited.Prf => 1
      | `Polyproof.HolLight.imp => 2
      | _ => 0
    if arity == 0 || expr.getAppNumArgs != arity then return .continue
    let some (info@(.defnInfo _)) := env.find? name | return .continue
    return .visit (Lean.mkAppN (info.instantiateValueLevelParams! levels) expr.getAppArgs).headBeta)

/-- Type-definition laws and aliases of reflexivity witnesses can reuse the
    checked proof type without expanding abbreviated arguments in the target. -/
private partial def canShareProofType (env : Lean.Environment) (proof : Lean.Expr)
    (throughAlias : Bool := false) : Bool :=
  match proof with
  | .lam _ _ body _ | .mdata _ body => canShareProofType env body throughAlias
  | other =>
    match other.getAppFn with
    | .const name _ =>
      if name == `Polyproof.HolInhabited.absRep || name == `Polyproof.HolInhabited.repAbsEq then
        true
      else if name == `Polyproof.HolLight.refl then throughAlias
      else if name.getPrefix == (partitionNamespace true).toName then
        match env.find? name with
        | some (.thmInfo declaration) => canShareProofType env declaration.value true
        | _ => false
      else false
    | _ => false

private def exposeDeclarationBinders (env : Lean.Environment) (info : Lean.ConstantInfo) :
    Lean.CoreM (Option Lean.Declaration) := do
  let some original := info.value? | return none
  -- The inferred type retains the proof's already checked arguments.
  let checkedType ← if info.isTheorem && canShareProofType env original then
    Lean.Meta.MetaM.run' do
      let inferred ← Lean.Meta.inferType original
      if ← Lean.Meta.isDefEq info.type inferred then pure inferred else pure info.type
    else pure info.type
  let type ← exposeProofBinders env checkedType
  let value ← exposeProofBinders env original
  if type == info.type && value == original then return none
  match info with
  | .thmInfo decl => return some (.thmDecl { decl with type, value })
  | .defnInfo decl => return some (.defnDecl { decl with type, value })
  | _ => return none

private def certifyDefinition (env : Lean.Environment) (cache : ClosureCache) (name : Lean.Name)
    (source : String) (inhabited : Bool) : IO (Except String (Lean.Environment × ClosureCache × Closure)) := do
  let options := ({} : Lean.Options).setBool `autoImplicit false |>.setBool `Elab.async false
  let (next, messages) ← Lean.Elab.process source env options
  if messages.hasErrors then
    for message in messages.toList do
      if message.severity == .error then
        return .error s!"dk_target_elaboration {← message.data.toString}"
  let some original := next.find? name
    | return .error "dk_target_declaration_missing"
  let next ← if inhabited then do
      let (exposed, _) ← (exposeDeclarationBinders next original).toIO
        { fileName := "<dedukti>", fileMap := default, options }
        { env := next }
      match exposed with
      | none => pure next
      | some decl =>
        match env.addDecl options decl with
        | .ok checked => pure checked
        | .error _ => return .error "dk_target_exposed_binders"
    else pure next
  let some info := next.find? name
    | return .error "dk_target_declaration_missing"
  let (cache, closure) := collectClosure next info cache
  unless closure.axioms.toList.all (fun n => n == `propext || n == `Quot.sound) do
    return .error s!"dk_target_axiom_closure {closure.axioms.toList}"
  return .ok (next, cache, closure)

private abbrev RefusalFeatures := Std.HashMap String String

private def missingFeature (earlier : RefusalFeatures) (reason : String) : Option String := do
  let [code, symbol] := reason.splitOn " " | none
  guard (code == "dk_uninterpreted_symbol" || code == "dk_uninterpreted_declaration")
  match theorySymbol symbol with
  | "el" => some "inhabited_types"
  | "choice" => some "epsilon"
  | "axiom_1" => some "choice"
  | "axiom_6" => some "infinity"
  | name => earlier[name]?

private def importedRefusalFeatures (imports : Array Lean.Name) : IO RefusalFeatures := do
  let mut earlier : RefusalFeatures := {}
  for module in imports do
    let path := (← Lean.findOLean module).withExtension "refusals.tsv"
    if ← path.pathExists then
      let stream ← IO.FS.Handle.mk path .read
      repeat
        let line ← stream.getLine
        if line.isEmpty then break
        let [name, feature] := line.trimRight.splitOn "\t"
          | throw (IO.userError s!"{path}: dk_invalid_refusal_features")
        earlier := earlier.insert name feature
  return earlier

/-- Read the pinned hol2dk output format, with one complete declaration per line.
    The candidate ledger is consumed by the R-CIC replay. -/
unsafe def compilePartition (moduleFile ledgerFile : System.FilePath)
    (imports : List Lean.Name) (inputs : List String) (inhabited : Bool := false)
    (shard : Option (Nat × System.FilePath) := none) : IO Unit := do
  let mut scope ← shard.mapM fun (root, cuts) => readShardScope root cuts
  let some moduleName := moduleFile.fileStem | throw (IO.userError "dk_missing_module_name")
  Lean.enableInitializersExecution
  Lean.initSearchPath (← Lean.findSysroot)
  let modules := (if inhabited then [`HolPointedTheory] else [`HolTheory, `HolFoundation]) ++ imports
  let env ← Lean.importModules (modules.toArray.map fun module => {module}) {}
  let mut env := env.setMainModule (Lean.Name.mkSimple moduleName)
  let mut seen : Std.HashSet String := {}
  let mut closures : ClosureCache := {}
  let mut refusalFeatures ← importedRefusalFeatures env.allImportedModuleNames
  let refusalsPath := moduleFile.withExtension "refusals.tsv"
  let refusalsTemp := moduleFile.withExtension "refusals.tmp"
  let refusals ← IO.FS.Handle.mk refusalsTemp .write
  let ledger ← IO.FS.Handle.mk ledgerFile .write
  ledger.putStrLn "source\tline\tdeclaration\tresult\ttarget_or_reason\taxioms\trealized_constants\tfeatures\tmissing_feature"
  for input in inputs do
    let mut lineNo := 0
    let stream ← IO.FS.Handle.mk input .read
    repeat
      let line ← stream.getLine
      if line.isEmpty then break
      lineNo := lineNo + 1
      let row : PartitionRow := { input, lineNo, source := line }
      let some (name, isTheorem, ty, value) ← partitionDecl row | continue
      let targetName := match scope with
        | some shard => if (shard.cut? name).isSome then shard.statement name else shard.declaration name
        | none => declarationName name inhabited
      if seen.contains name || env.contains targetName then
        throw (IO.userError s!"{input}:{lineNo}: dk_duplicate_declaration {name}")
      if let some shard := scope then
        if proofRecordId name == some shard.root && !isTheorem then
          throw (IO.userError s!"{input}:{lineNo}: dk_shard_root_not_theorem {name}")
      seen := seen.insert name
      refusalFeatures := refusalFeatures.erase name
      let outcome ← match lowerDefinition env name isTheorem inhabited ty value scope with
        | .error reason => pure (.error reason)
        | .ok (source, premises) => do
          let certified ← certifyDefinition env closures targetName source inhabited
          pure (certified.map (·, premises))
      let row := s!"{input}\t{lineNo}\t{name}"
      match outcome with
      | .error reason =>
        let feature := missingFeature refusalFeatures reason
        if let some feature := feature then
          refusalFeatures := refusalFeatures.insert name feature
          refusals.putStrLn s!"{name}\t{feature}"
        ledger.putStrLn s!"{row}\trefused\t{Lean.Json.compress (.str reason)}\t\t\t\t{feature.getD ""}"
      | .ok ((next, cache, used), premises) =>
        env := next
        closures := cache
        scope := scope.map fun shard => { shard with dependencies := shard.dependencies.insert name premises }
        let axioms := (Lean.toJson (used.axioms.toList.map Lean.Name.toString)).compress
        let realized := (Lean.toJson (used.realized.toList.map Lean.Name.toString)).compress
        let features := (Lean.toJson used.features).compress
        ledger.putStrLn s!"{row}\tcandidate\t{targetName}\t{axioms}\t{realized}\t{features}\t"
  ledger.flush
  refusals.flush
  if let some shard := scope then
    let root := s!"lem{shard.root}"
    let some premises := shard.dependencies[root]?
      | throw (IO.userError s!"dk_shard_missing_root {root}")
    unless premises.length == shard.cuts.size do
      throw (IO.userError s!"dk_shard_unused_premises {root}")
    let manifest ← IO.FS.Handle.mk (moduleFile.withExtension "premises.tsv") .write
    manifest.putStrLn "role\tid\tname\tselection\tpremises"
    let premiseList := fun ids => String.intercalate "," (ids.map toString)
    for id in premises do
      let name := s!"lem{id}"
      let dependencies := shard.dependencies.getD name [] |>.filter (· != id)
      manifest.putStrLn s!"statement\t{id}\t{shard.statement name}\t{(selectionUse env name scope).label}\t{premiseList dependencies}"
    manifest.putStrLn s!"proof\t{shard.root}\t{shard.declaration root}\t{(selectionUse env root scope).label}\t{premiseList premises}"
    manifest.flush
  Lean.writeModule env moduleFile
  IO.FS.rename refusalsTemp refusalsPath
  IO.println s!"DEDUKTI partition_declarations={seen.size}"

private structure ShardProof where
  moduleName : Lean.Name
  name : Lean.Name
  premises : List Nat

private def readShardProof (path : System.FilePath) : IO (Nat × ShardProof) := do
  let lines := (← IO.FS.readFile path).splitOn "\n"
  let "" :: proof :: _ := lines.reverse
    | throw (IO.userError s!"{path}: dk_invalid_shard_manifest")
  let ["proof", rawId, name, _, rawPremises] := proof.splitOn "\t"
    | throw (IO.userError s!"{path}: dk_invalid_shard_proof")
  let parseId := fun text => do
    let some id := proofRecordId ("lem" ++ text)
      | throw (IO.userError s!"{path}: dk_invalid_premise_id {text}")
    pure id
  let id ← parseId rawId
  let expected := (ShardScope.mk id {} {}).declaration s!"lem{id}"
  unless name == expected.toString do
    throw (IO.userError s!"{path}: dk_wrong_shard_proof {name}")
  let premises ← (if rawPremises.isEmpty then [] else rawPremises.splitOn ",").mapM parseId
  unless premises.all (· < id) && premises == premises.mergeSort (· ≤ ·) &&
      premises.length == premises.eraseDups.length do
    throw (IO.userError s!"{path}: dk_unordered_shard_premises")
  return (id, ⟨Lean.Name.mkSimple s!"HolPointedShard{id}", expected, premises⟩)

private def checkPremiseBinders (type : Lean.Expr) (premises : List Nat) : Bool := Id.run do
  let mut type := match type with
    | .forallE `dkSelection _ (.forallE `dkSelects _ body _) _ => body
    | .forallE `dkSelection _ body _ => body
    | _ => type
  for id in premises do
    let .forallE binder _ body _ := type | return false
    unless binder.toString == premiseName id do return false
    type := body
  match type with
  | .forallE binder _ _ _ => return !binder.toString.startsWith "dkPremise"
  | _ => return true

/-- Apply each checked producer to its own premises before supplying it to
    the consumer. The kernel checks conversion at every application. -/
unsafe def joinShards (moduleFile : System.FilePath) (root : Nat)
    (manifests : List String) : IO Unit := do
  let mut proofs : Std.HashMap Nat ShardProof := {}
  for path in manifests do
    let (id, proof) ← readShardProof path
    if proofs.contains id then throw (IO.userError s!"dk_duplicate_shard {id}")
    proofs := proofs.insert id proof
  let mut pending := [root]
  let mut needed : Std.HashSet Nat := {}
  repeat
    let id :: rest := pending | break
    pending := rest
    if needed.contains id then continue
    let some proof := proofs[id]? | throw (IO.userError s!"dk_missing_shard {id}")
    needed := needed.insert id
    pending := proof.premises ++ pending
  let order := needed.toList.mergeSort (· ≤ ·)
  let producers ← order.mapM fun id => do
    let some proof := proofs[id]? | throw (IO.userError s!"dk_missing_shard {id}")
    pure proof
  Lean.enableInitializersExecution
  Lean.initSearchPath (← Lean.findSysroot)
  let imports := producers.toArray.map fun proof => { module := proof.moduleName : Lean.Import }
  let env ← Lean.importModules imports {}
  let some moduleName := moduleFile.fileStem | throw (IO.userError "dk_missing_module_name")
  let env := env.setMainModule (Lean.Name.mkSimple moduleName)
  let name := Lean.Name.str `Polyproof.HolJoined s!"dk_lem{root}"
  let mut use := SelectionUse.none
  let mut body := ""
  for (id, proof) in order.zip producers do
    let some (.thmInfo info) := env.find? proof.name
      | throw (IO.userError s!"dk_missing_shard_theorem {proof.name}")
    unless checkPremiseBinders info.type proof.premises do
      throw (IO.userError s!"dk_shard_premise_binders {proof.name}")
    let selection := SelectionUse.ofType info.type
    use := use.merge selection
    let application := s!"@{proof.name}{selection.arguments}{premiseArguments proof.premises}"
    body := body ++ (if id == root then s!"  {application}\n"
      else s!"  let {premiseName id} := {application}\n")
  let source := s!"noncomputable def {name}{use.binder} :=\n{body}"
  match ← certifyDefinition env {} name source false with
  | .error reason => throw (IO.userError reason)
  | .ok (next, _, closure) =>
    let some (.defnInfo info) := next.find? name
      | throw (IO.userError s!"dk_missing_join {name}")
    let joined : Lean.Declaration := .thmDecl {
      name, levelParams := info.levelParams, type := info.type, value := info.value }
    let .ok checked := env.addDecl {} joined
      | throw (IO.userError s!"dk_invalid_join_theorem {name}")
    Lean.writeModule checked moduleFile
    let axioms := (Lean.toJson (closure.axioms.toList.map Lean.Name.toString)).compress
    IO.println s!"HOL_JOIN root={root} producers={order.length} target={name} axioms={axioms}"

end Rsx.FromDedukti.HolLight

open Rsx.FromDedukti in
private def lowerInput (input output : String) (profile : HolLight.Profile) : IO UInt32 := do
  let source ← IO.FS.readFile input
  match read source >>= fun commands => HolLight.translate commands profile with
  | .ok (termSource, rules, unavailable) =>
    IO.FS.writeFile output termSource
    IO.println s!"DEDUKTI rules={rules} unavailable={unavailable}"
    return 0
  | .error e =>
    IO.eprintln e
    return 3

open Rsx.FromDedukti in
private unsafe def partitionMain (output ledger : String) (imports : List Lean.Name) (inhabited : Bool) :
    List String → IO UInt32
  | "--import" :: mod :: rest => partitionMain output ledger (mod.toName :: imports) inhabited rest
  | inputs@(_ :: _) => do
    HolLight.compilePartition output ledger imports.reverse inputs inhabited none
    return 0
  | _ => do
    IO.eprintln "usage: HolLight --partition OUTPUT.olean LEDGER.tsv [--import MODULE]... INPUT.dk ..."
    return 2

open Rsx.FromDedukti in
unsafe def main : List String → IO UInt32
  | ["--read-only", input] => do
    let source ← IO.FS.readFile input
    match read source with
    | .ok commands =>
      let rules := commands.foldl (fun n command =>
        match command with | .rule .. => n + 1 | _ => n) 0
      IO.println s!"DEDUKTI commands={commands.size} rules={rules}"
      return 0
    | .error e =>
      IO.eprintln e
      return 3
  | [input, output] => lowerInput input output .theory
  | ["--list-fragment", input, output] => lowerInput input output .listSlice
  | ["--foundation", input, output] => lowerInput input output .foundation
  | ["--inhabited-theory", input, output] => lowerInput input output .inhabited
  | ["--inhabited-signature", input, output] => do
    match read (← IO.FS.readFile input) >>= HolLight.translateSignature with
    | .ok source =>
      IO.FS.writeFile output source
      return 0
    | .error e =>
      IO.eprintln e
      return 3
  | ["--realize-definitions", output, terms, axioms] => do
    HolLight.realizeDefinitions output terms axioms
    return 0
  | "--select" :: output :: roots :: inputs@(_ :: _) => do
    HolLight.selectPartition output roots inputs
    return 0
  | "--select-realized" :: output :: roots :: catalogue :: witnesses :: inputs@(_ :: _) => do
    HolLight.selectPartition output roots inputs (some (catalogue, witnesses))
    return 0
  | "--partition" :: output :: ledger :: "--inhabited" :: args =>
    partitionMain output ledger [] true args
  | "--partition" :: output :: ledger :: args =>
    partitionMain output ledger [] false args
  | "--partition-shard" :: output :: ledger :: id :: cuts :: inputs@(_ :: _) => do
    let some root := id.toNat? | throw (IO.userError s!"dk_invalid_shard_root {id}")
    HolLight.compilePartition output ledger [] inputs true (some (root, cuts))
    return 0
  | "--join-shards" :: output :: id :: manifests@(_ :: _) => do
    let some root := id.toNat? | throw (IO.userError s!"dk_invalid_shard_root {id}")
    HolLight.joinShards output root manifests
    return 0
  | _ => do
    IO.eprintln "usage: HolLight [--list-fragment|--foundation|--inhabited-theory|--inhabited-signature] INPUT.dk OUTPUT.lean | --read-only INPUT.dk | --realize-definitions OUTPUT.dk TERMS.dk AXIOMS.dk | --select OUTPUT.dk ROOTS.txt INPUT.dk ... | --select-realized OUTPUT.dk ROOTS.txt CATALOGUE.dk MISSING.txt INPUT.dk ... | --partition OUTPUT.olean LEDGER.tsv [--inhabited] [--import MODULE]... INPUT.dk ... | --partition-shard OUTPUT.olean LEDGER.tsv ROOT CUTS.tsv INPUT.dk ... | --join-shards OUTPUT.olean ROOT PREMISES.tsv ..."
    return 2
