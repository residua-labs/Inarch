import FixCalls
import FixSubterm
import Lean.Meta.Constructions.BRecOn
import Lean.Meta.Constructions.CasesOn
import Lean.Meta.PProdN

-- provenance: Lean v4.36.0 Lean/Meta/{Constructions/BRecOn,PProdN}.lean via import
namespace Rsx.FromDedukti.CoqE1

open Lean Meta

builtin_initialize universeBounds :
    SimplePersistentEnvExtension (Name × UniverseBound) (Std.HashMap Name UniverseBound) ←
  registerSimplePersistentEnvExtension {
    addImportedFn := fun modules => modules.foldl (Array.foldl fun m (n, b) => m.insert n b) {}
    addEntryFn := fun m (n, b) => m.insert n b
  }

builtin_initialize universeVariants : SimplePersistentEnvExtension Name (Std.HashSet Name) ←
  registerSimplePersistentEnvExtension {
    addImportedFn := fun modules => modules.foldl (Array.foldl Std.HashSet.insert) {}
    addEntryFn := Std.HashSet.insert
  }

def universeVariantName (original : Name) : Name :=
  `CoqUniverseVariants ++ original

abbrev Matches := Std.HashMap String MatchShape

structure TransparentBodies where
  localBodies : Std.HashMap Name (String × Term) := {}
  importedNames : Std.HashSet Name := {}
  loadImported : Name → IO (Option (String × Term)) := fun _ => pure none
  loadSource : Name → Option (String × Term) := fun _ => none
  targetNames : Std.HashMap Name Name := {}

def TransparentBodies.target (bodies : TransparentBodies) (file source : String) : Name :=
  let original := Spelling.target file source
  bodies.targetNames[original]?.getD original

def TransparentBodies.insert (bodies : TransparentBodies) (name : Name) (body : String × Term) :
    TransparentBodies :=
  { bodies with localBodies := bodies.localBodies.insert name body }

namespace Fix

def fail (cls detail : String) : MetaM α :=
  throwError "{cls}: {detail}"

end Fix

def ofDecode (result : DecodeM α) : MetaM α :=
  match result with
  | .ok value => pure value
  | .error error => Fix.fail error.cls error.detail

namespace Fix

/-- Lean conversion compares sort levels and compares product codomains
under a common binder. Detect a clash that no level assignment can solve. -/
private partial def incompatibleSorts (expected actual : Expr) : MetaM (Option (Level × Level)) := do
  match ← whnf expected, ← whnf actual with
  | .sort u, .sort v =>
    let u ← normalizeLevel u
    let v ← normalizeLevel v
    if (u.isZero && v.isNeverZero) || (u.isNeverZero && v.isZero) then
      return some (u, v)
    return none
  | .forallE n a b info, .forallE _ a' b' _ =>
    if ← isDefEq a a' then
      withLocalDecl n info a fun x => incompatibleSorts (b.instantiate1 x) (b'.instantiate1 x)
    else
      incompatibleSorts a a'
  | _, _ => return none

private partial def sortMismatchAtLeaf (expected actual : Expr) : MetaM Bool := do
  match ← whnf expected, ← whnf actual with
  | .sort _, .sort _ => return true
  | .forallE n a b info, .forallE _ a' b' _ =>
    if ← isDefEq a a' then
      withLocalDecl n info a fun x => sortMismatchAtLeaf (b.instantiate1 x) (b'.instantiate1 x)
    else
      sortMismatchAtLeaf a a'
  | _, _ => return false

def equal (expected actual : Expr) (site : String)
    (sortTag : Name := .anonymous) : MetaM Unit := do
  unless ← withTransparency .all (isDefEq expected actual) do
    let conflict ← withoutModifyingState (withTransparency .all (incompatibleSorts expected actual))
    if let some (u, v) := conflict then
      throwError (.tagged sortTag
        m!"target_sort_disjoint: {site}; sort conversion requires {u} = {v}\nexpected {expected}\nactual {actual}")
    if sortTag != .anonymous then
      if ← withoutModifyingState (withTransparency .all (sortMismatchAtLeaf expected actual)) then
        throwError (.tagged sortTag
          m!"level_or_type_unsat: {site}\nexpected {expected}\nactual {actual}")
    -- The tag is dropped by formatting, so the refusal text stays
    -- `level_or_type_unsat: …`. The declaration-body retry reads the tag.
    let tag := if site == "declaration body" then `coqDeclarationBody else .anonymous
    throwError (.tagged tag m!"level_or_type_unsat: {site}\nexpected {expected}\nactual {actual}")

/-- The type checker's application rule with assignable universe levels. -/
def checkedApp (fn arg : Expr) : MetaM Expr := do
  let .forallE _ domain _ _ ← whnf (← inferType fn)
    | throwError "application_shape: {fn}"
  equal domain (← inferType arg) "application argument" `coqApplicationSort
  return mkApp fn arg

def checkedApps (fn : Expr) (args : Array Expr) : MetaM Expr :=
  args.foldlM checkedApp fn

def qualified (file name : String) : String :=
  if name.contains '.' then name else file ++ "." ++ name

structure IndexBinder where
  position : Nat
  projection : Option (Name × Nat) := none

private def indexBinderValues (binders : Array (Array IndexBinder)) (indices : Array Expr) :
    Array Expr :=
  (binders.zip indices).foldl (fun values (group, idx) =>
    values ++ group.map (fun binder => match binder.projection with
      | none => idx
      | some (family, field) => mkProj family field idx)) #[]

structure Guard where
  symbol : String
  partners : Array String := #[]
  partnerMajors : Array Nat := #[]
  preceding : Array Expr
  varying : Array Nat
  indexBinders : Array (Array IndexBinder) := #[]
  indexPositions : Array Nat := #[]
  indexPatterns : Array Expr := #[]
  family : Name
  params : Array Expr := #[]
  majorCtor : Expr
  belows : Option Expr := none
  motive : Option Expr := none
  currentHistory : Option (Expr × Expr) := none
  allowCarry : Bool := true
  recursiveFields : Array (Expr × Expr) := #[]

def Guard.member? (guard : Guard) (name : String) : Option Nat :=
  if guard.partners.isEmpty then
    if name == guard.symbol then some 0 else none
  else
    guard.partners.idxOf? name

structure Scope where
  file : String
  matchers : Matches
  sourceTypes : IO.Ref (Array Level)
  unfolded : IO.Ref (Array Name)
  bodies : TransparentBodies := {}
  unfolding : List Name := []
  preferVariants : Bool := false
  locals : List (String × Expr) := []
  guard : Option Guard := none
  enclosing : List Guard := []

def Scope.bind (scope : Scope) (name : String) (value : Expr) : Scope :=
  { scope with locals := (name, value) :: scope.locals }

def Scope.recursiveMember? (scope : Scope) (name : String) : Option (Guard × Nat) :=
  if (scope.locals.lookup name).isSome then none
  else (scope.guard.toList ++ scope.enclosing).findSome? fun guard =>
    (guard.member? name).map fun member => (guard, member)

def Scope.level (scope : Scope) : SourceSort → MetaM Level
  | .prop => pure .zero
  | .set => pure (.succ .zero)
  | .sprop => fail "sprop" "strict proof-irrelevant sort"
  | .variable name => fail "universe_binder" name
  | .explicit level => pure level
  | .type => do
    let level ← mkFreshLevelMVar
    scope.sourceTypes.modify (·.push level)
    return level

def Scope.resolve (scope : Scope) (name : String) (levels : List Level := [])
    (witness : Option (Level × Level) := none) : MetaM Expr := do
  if let some value := scope.locals.lookup name then
    unless levels.isEmpty && witness.isNone do fail "universe_arguments" name
    return value
  if (scope.recursiveMember? name).isSome then
    fail "fix_shape" "unapplied recursive function"
  let name := scope.bodies.target scope.file name
  let env ← getEnv
  let some info := env.find? name | fail "dependency" name.toString
  if levels.isEmpty && witness.isNone && !(info.levelParams.head?.any isCoqLevelParam) then
    return .const name (← mkFreshLevelMVarsFor info)
  let (explicit, inferred) := info.levelParams.span isCoqLevelParam
  unless levels.length == explicit.length do fail "universe_arguments" name.toString
  match (universeBounds.getState env)[name]?, witness with
  | none, none => pure ()
  | some bound, some (left, right) =>
    let lower := bound.lower.instantiateParams explicit levels
    let upper := (Level.param bound.upper).instantiateParams explicit levels
    unless upper.isEquiv lower &&
        left.isEquiv (.succ lower) && right.isEquiv (.succ upper) do
      fail "universe_constraint" name.toString
  | _, _ => fail "universe_constraint" name.toString
  return .const name (levels ++ (← inferred.mapM fun _ => mkFreshLevelMVar))

/-- Introduce the supplied fields before lowering a source alternative.
This keeps the identities used by the strict subterm test. -/
partial def lowerApplied (lower : Scope → Cic → MetaM Expr) (scope : Scope) (source : Cic)
    (fields : List Expr) : MetaM Expr := do
  match source, fields with
  | .lam name domain body, field :: rest =>
    equal (← lower scope domain) (← inferType field) "matcher field"
    lowerApplied lower (scope.bind name field) body rest
  | other, rest => checkedApps (← lower scope other) rest.toArray

def spine : Cic → List Cic → Cic × List Cic
  | .app fn arg, args => spine fn (arg :: args)
  | head, args => (head, args)

def recursiveEntry (guard : Guard) (major : Expr) : MetaM (Option Expr) := do
  let major ← zetaReduce major
  let findEntry (major : Expr) : Option (Expr × Array Expr) := do
    let (_, pair) ← guard.recursiveFields.find? fun (field, _) => field == major.getAppFn
    some (pair, major.getAppArgs)
  let entry ← match findEntry major with
    | some entry => pure (some entry)
    | none => pure (findEntry (← withTransparency .all (whnf major)))
  entry.mapM fun (pair, args) => checkedApps pair args

private def recursiveChildren (family : Name) (params : Array Expr) (fields : Array Expr) :
    MetaM (Array Expr) :=
  fields.filterM fun field => do
    forallTelescopeReducing (← inferType field) fun _ result => do
      unless result.getAppFn.isConstOf family do return false
      let rArgs := result.getAppArgs
      unless rArgs.size >= params.size do return false
      let mut ok := true
      for i in [:params.size] do
        if ok then
          ok ← withoutModifyingState (withTransparency .all (isDefEq rArgs[i]! params[i]!))
      return ok

def Guard.addBelow (guard : Guard) (fields : Array Expr) (history : Expr) : MetaM Guard := do
  let children ← recursiveChildren guard.family guard.params fields
  let mut recursiveFields := guard.recursiveFields
  for i in [:children.size] do
    recursiveFields := recursiveFields.push (children[i]!, ← PProdN.projM children.size i history)
  return { guard with recursiveFields }

def recursionResult (guard : Guard) (member : Nat) (args : Array Expr) : MetaM Expr := do
  let majorPosition := guard.partnerMajors[member]?.getD guard.preceding.size
  let some major := args[majorPosition]? | fail "fix_shape" "partial recursive call"
  let found ← recursiveEntry guard major
  let found ← match found, guard.motive, guard.belows with
    | none, some motive, some below =>
      subtermEntry guard.family motive below major (recursiveEntry guard)
    | _, _, _ => pure found
  let some entry := found
    | throwError "fix_non_subterm: target structural recursor has no recursive premise at {major}"
  for i in [:guard.preceding.size] do
    unless guard.varying.contains i || guard.indexPositions.contains i do
      equal guard.preceding[i]! args[i]! "recursive call changes a fixed argument"
  unless guard.indexBinders.isEmpty && guard.indexPatterns.isEmpty do
    let majorType ← whnf (← inferType major)
    let familyArgs := majorType.getAppArgs
    if guard.indexPatterns.isEmpty then
      let indices := familyArgs.extract (familyArgs.size - guard.indexBinders.size) familyArgs.size
      let indexedArgs := indexBinderValues guard.indexBinders indices
      for (position, expected) in guard.indexPositions.zip indexedArgs do
        equal expected args[position]! "recursive call index"
    else
      let indices := familyArgs.extract (familyArgs.size - guard.indexPatterns.size) familyArgs.size
      for (pattern, actual) in guard.indexPatterns.zip indices do
        equal (pattern.replaceFVars guard.preceding (args.extract 0 guard.preceding.size))
          actual "recursive call index pattern"
  let varying := if guard.partners.isEmpty then guard.varying.map (args[·]!)
    else args.extract 0 majorPosition
  let value ← if guard.belows.isSome then mkPProdFstM entry else pure entry
  let value ← if guard.partners.isEmpty then pure value else PProdN.projM guard.partners.size member value
  checkedApps value (varying ++ args.extract (majorPosition + 1) args.size)

/-- The family parameters of the structural argument, and arguments on
which their types depend, must stay fixed in the recursor motive. -/
private def varyingPositions (preceding : Array Expr) (family : Expr) : MetaM (Array Nat) := do
  let mut fixedTypes := #[family]
  let mut varying := #[]
  for i in (List.range preceding.size).reverse do
    let param := preceding[i]!
    if fixedTypes.any (·.containsFVar param.fvarId!) then
      fixedTypes := fixedTypes.push (← inferType param)
    else
      varying := varying.push i
  return varying.reverse

def belowMotive (belows motive : Expr) : MetaM (Expr × Level) := do
  forallTelescopeReducing (← inferType motive) fun args _ => do
    let body ← mkArrow (← checkedApps belows args) (← checkedApps motive args)
    return (← mkLambdaFVars args body, ← getLevel body)

def eliminationLevels (eliminator : ConstantInfo) (familyLevels : List Level)
    (result : Level) : MetaM (List Level) := do
  if eliminator.levelParams.length == familyLevels.length + 1 then
    return result :: familyLevels
  unless eliminator.levelParams.length == familyLevels.length &&
      (← isLevelDefEq result .zero) do
    fail "match_elimination" eliminator.name.toString
  return familyLevels

/-- Abstract constructor-packed indices using the kernel's structure eta
rule, as in Lean.Meta.etaStruct?. Each field must be a preceding binder. -/
private def structuralIndexBinders (preceding : Array Expr) (idx : Expr) :
    MetaM (Array IndexBinder) := do
  if let some position := preceding.idxOf? idx then return #[{ position }]
  let .const ctorName _ := idx.getAppFn | fail "fix_shape" "recursor index head"
  let .ctorInfo ctor ← getConstInfo ctorName | fail "fix_shape" "recursor index is not a constructor"
  let .inductInfo ind ← getConstInfo ctor.induct | fail "fix_shape" "recursor index family"
  let args := idx.getAppArgs
  unless ind.ctors.length == 1 && !ind.isRec && ind.numIndices == 0 &&
      args.size == ctor.numParams + ctor.numFields do
    fail "fix_shape" "recursor index is not a fully applied structure constructor"
  (args.extract ctor.numParams args.size).mapIdxM fun field arg => do
    let some position := preceding.idxOf? arg | fail "fix_shape" "recursor index field is not a binder"
    return { position, projection := some (ind.name, field) }

/-- Read the recursive-field correspondence from the native recursor before
instantiating its motives, as in `Lean.buildBRecOnMinorPremise`. -/
private def recursorMinorFields (head : Expr) (numMotives branch numFields : Nat) :
    MetaM (Nat × Array (Nat × Nat)) := do
  forallBoundedTelescope (← inferType head) (some (numMotives + branch + 1))
      (whnfType := true) fun args _ => do
    unless args.size == numMotives + branch + 1 do
      fail "fix_shape" "missing recursor branch"
    let motive := args[0]!
    forallTelescope (← inferType args.back!) fun binders _ => do
      let fields := binders.extract 0 numFields
      let mut direct := #[]
      for i in [numFields:binders.size] do
        let field ← forallTelescope (← inferType binders[i]!) fun _ result => do
          unless result.getAppFn == motive do return none
          let some major := result.getAppArgs.back? | fail "fix_shape" "recursor hypothesis major"
          let some field := fields.idxOf? major.getAppFn
            | fail "fix_shape" "recursor hypothesis does not use a field"
          return some field
        if let some field := field then
          direct := direct.push (field, i - numFields)
      return (binders.size - numFields, direct)

/-- Coq's direct eliminator does not recurse through the nested containers.
Instantiate those motives and their minor premises with Lean's unit type. -/
private def applyUnusedNestedMotive (core : Expr) : MetaM Expr := do
  let .forallE _ motiveType _ _ ← whnf (← inferType core)
    | fail "fix_shape" "nested recursor motive"
  let motive ← forallTelescopeReducing motiveType fun args result => do
    let .sort level ← whnf result | fail "fix_shape" "nested motive result sort"
    mkLambdaFVars args (.const ``PUnit [level])
  checkedApp core motive

private def applyUnusedNestedMinor (core : Expr) : MetaM Expr := do
  let .forallE _ minorType _ _ ← whnf (← inferType core)
    | fail "fix_shape" "nested recursor minor premise"
  let minor ← forallTelescopeReducing minorType fun args result => do
    let .const name levels ← whnf result | fail "fix_shape" "nested minor result"
    unless name == ``PUnit do fail "fix_shape" "nested minor result"
    mkLambdaFVars args (.const ``PUnit.unit levels)
  checkedApp core minor

/-- The single-depth case of Lean's `replaceIndPredRecApp`: apply the
recursor's induction hypothesis for the recursive field to its arguments. -/
private def buildRecursor (lower : Scope → Cic → MetaM Expr) (scope : Scope) (symbol : String) (preceding : Array Expr)
    (domain : Expr) (majorName : String) (result : Expr) (body : Cic) (ind : InductiveVal)
    (familyLevels : List Level) (familyType : Expr) : MetaM Expr := do
  let family := ind.name
  let familyArgs := familyType.getAppArgs
  let params := familyArgs.extract 0 ind.numParams
  let indices := familyArgs.extract ind.numParams familyArgs.size
  let indexBinders ← indices.mapM (structuralIndexBinders preceding)
  let indexPositions := indexBinders.foldl (fun positions group => positions ++ group.map (·.position)) #[]
  let indexedArgs := indexPositions.map (preceding[·]!)
  unless indexPositions.toList.eraseDups.length == indexPositions.size &&
      !indexedArgs.any (fun arg => params.any (·.containsFVar arg.fvarId!)) do
    fail "fix_shape" "recursor index shares a binder with another index or a fixed parameter"
  let varying ← varyingPositions preceding familyType
  let varyingArgs := varying.map (preceding[·]!)
  let former := mkAppN (.const family familyLevels) params
  let (motive, motiveLevel) ← forallTelescopeReducing (← inferType former) fun abstractIndices _ => do
    withLocalDeclD (Name.mkSimple majorName) (mkAppN former abstractIndices) fun x => do
      let target ← mkForallFVars varyingArgs (result.instantiate1 x)
      let target := target.replaceFVars indexedArgs (indexBinderValues indexBinders abstractIndices)
      return (← mkLambdaFVars (abstractIndices.push x) target, ← getLevel target)
  let recInfo ← getConstInfo (mkRecName family)
  let .recInfo recursor := recInfo | fail "fix_shape" "missing inductive recursor"
  unless recursor.numMotives == ind.numNested + 1 && recursor.rules.map (·.ctor) == ind.ctors do
    fail "fix_shape" "recursor motive or branch order"
  let levels ← eliminationLevels recInfo familyLevels motiveLevel
  let head ← checkedApps (.const recursor.name levels) params
  let mut core ← checkedApp head motive
  for _ in [:ind.numNested] do
    core ← applyUnusedNestedMotive core
  for (ctorName, branchIndex) in ind.ctors.zipIdx do
    let .ctorInfo ctor ← getConstInfo ctorName | fail "fix_shape" "recursor constructor"
    let .forallE _ minorType _ _ ← whnf (← inferType core)
      | fail "fix_shape" "missing recursor minor premise"
    let nestedFields ← if ind.numNested == 0 then pure none else
      some <$> recursorMinorFields head recursor.numMotives branchIndex ctor.numFields
    let minor ← forallBoundedTelescope minorType (some ctor.numFields) (whnfType := true) fun fields rest => do
      let (count, children) ← match nestedFields with
        | some (count, direct) => pure (count, direct.map fun (field, ih) => (fields[field]!, ih))
        | none =>
          let direct ← recursiveChildren family params fields
          pure (direct.size, direct.zipIdx)
      let specialized := mkAppN (.const ctorName familyLevels) (params ++ fields)
      let ctorArgs := (← inferType specialized).getAppArgs
      let ctorIndices := ctorArgs.extract ind.numParams ctorArgs.size
      forallBoundedTelescope rest (some count) (whnfType := true) fun ihs target => do
        let guard : Guard := {
          symbol, preceding, varying, indexBinders, indexPositions, family, params, majorCtor := specialized
          recursiveFields := children.map fun (field, i) => (field, ihs[i]!) }
        forallBoundedTelescope target (some varying.size) (whnfType := true) fun varied expected => do
          let originals := indexedArgs ++ varyingArgs
          let actuals := indexBinderValues indexBinders ctorIndices ++ varied
          let locals := scope.locals.map fun (name, value) => (name, value.replaceFVars originals actuals)
          let localScope := { scope with locals, guard := some guard }
          let value ← lower (localScope.bind majorName specialized) body
          equal expected (← inferType value) "recursor constructor equation"
          mkLambdaFVars (fields ++ ihs ++ varied) value
    core ← checkedApp core minor
  for _ in [ind.ctors.length:recursor.numMinors] do
    core ← applyUnusedNestedMinor core
  withLocalDeclD (Name.mkSimple majorName) domain fun x => do
    mkLambdaFVars #[x] (← checkedApps core (indices ++ #[x] ++ varyingArgs))

/-- If an index cannot be abstracted by a binder substitution, use the
source match's motive. It already covers the whole index family, including
the constructors outside the caller's specialized index. Check its type
at the real major before using it to construct the course-of-values step. -/
private def indexedAlternatives (lower : Scope → Cic → MetaM Expr) (scope : Scope)
    (ind : InductiveVal) (majorName : String) (body : Cic) : MetaM (Expr × Array Cic) := do
  let .matchE name _ args := body | fail "fix_shape" "specialized index has no generalizing match"
  let some shape := scope.matchers[qualified scope.file name]?
    | fail "match_signature" name
  let branchStart := shape.numParams + 1
  let branchEnd := branchStart + shape.ctors.size
  unless scope.bodies.target shape.home shape.inductiveName == ind.name &&
      shape.numParams == ind.numParams && shape.numIndices == ind.numIndices &&
      shape.ctors.toList.map (scope.bodies.target shape.home) == ind.ctors &&
      args.length == branchEnd + shape.numIndices + 1 do
    fail "fix_shape" "specialized index matcher signature"
  let some (.symbol major) := args.getLast? | fail "fix_shape" "specialized index match major"
  unless major == majorName do fail "fix_shape" "specialized index match is not on the guard"
  return (← lower scope args[shape.numParams]!, args.toArray.extract branchStart branchEnd)

private def buildStructural (lower : Scope → Cic → MetaM Expr) (scope : Scope) (symbol : String) (preceding : Array Expr)
    (domain : Expr) (majorName : String) (result : Expr) (body : Cic) : MetaM Expr := do
  let familyType ← whnf domain
  let .const family familyLevels := familyType.getAppFn
    | fail "fix_shape" "guard argument has no inductive head"
  let .inductInfo ind ← getConstInfo family
    | fail "fix_shape" "guard argument is not inductive"
  unless ind.all.length == 1 do
    fail "fix_shape" "mutual inductive recursion"
  if ind.numNested > 0 then
    return ← buildRecursor lower scope symbol preceding domain majorName result body ind familyLevels familyType
  let some below := (← getEnv).find? (mkBelowName family) |
    return ← buildRecursor lower scope symbol preceding domain majorName result body ind familyLevels familyType
  if ind.numIndices != 0 then
    let sourceLevels ← scope.sourceTypes.get
    let unfolded ← scope.unfolded.get
    let first ← observing? <|
      buildRecursor lower scope symbol preceding domain majorName result body ind familyLevels familyType
    if let some term := first then return term
    scope.sourceTypes.set sourceLevels
    scope.unfolded.set unfolded
  let familyArgs := familyType.getAppArgs
  let params := familyArgs.extract 0 ind.numParams
  let indices := familyArgs.extract ind.numParams familyArgs.size
  let former := mkAppN (.const family familyLevels) params
  let abstracted ← observing? (indices.mapM (structuralIndexBinders preceding))
  let indexBinders := abstracted.getD #[]
  let indexPositions := match abstracted with
    | some bindings => bindings.foldl (fun acc group => acc ++ group.map (·.position)) #[]
    | none => (Array.range preceding.size).filter fun i =>
      indices.any (·.containsFVar preceding[i]!.fvarId!)
  let indexedArgs := indexPositions.map (preceding[·]!)
  unless indexPositions.toList.eraseDups.length == indexPositions.size &&
      !indexedArgs.any (fun arg => params.any (·.containsFVar arg.fvarId!)) do
    fail "fix_shape" "recursor index shares a binder with another index or a fixed parameter"
  let varying ← if abstracted.isSome then varyingPositions preceding familyType else pure #[]
  let varyingArgs := varying.map (preceding[·]!)
  let (motive, alternatives) ← if abstracted.isSome then do
    let motive ← forallTelescopeReducing (← inferType former) fun newIndices _ => do
      withLocalDeclD (Name.mkSimple majorName) (mkAppN former newIndices) fun x => do
        let target ← mkForallFVars varyingArgs (result.instantiate1 x)
        let target := target.replaceFVars indexedArgs (indexBinderValues indexBinders newIndices)
        mkLambdaFVars (newIndices.push x) target
    pure (motive, none)
  else do
    let (motive, alternatives) ← indexedAlternatives lower scope ind majorName body
    pure (motive, some alternatives)
  let motiveLevel ← withLocalDeclD (Name.mkSimple majorName) domain fun x => do
    let atMajor ← checkedApps motive (indices.push x)
    equal (← mkForallFVars varyingArgs (result.instantiate1 x)) atMajor "fix motive at source indices"
    getLevel atMajor
  let belows ← checkedApps (.const below.name (motiveLevel :: familyLevels)) (params.push motive)
  let cases ← getConstInfo (mkCasesOnName family)
  let (stepMotive, stepLevel) ← belowMotive belows motive
  let branchLevels ← eliminationLevels cases familyLevels stepLevel
  let mut branches := #[]
  for (ctorName, branchIndex) in ind.ctors.zipIdx do
    let ctor ← checkedApps (.const ctorName familyLevels) params
    let branch ← forallTelescope (← inferType ctor) fun fields ctorResult => do
      let specialized := mkAppN ctor fields
      let ctorArgs := (ctorResult.getAppArgs.extract ind.numParams (ind.numParams + ind.numIndices)).push specialized
      let ctorIndices := ctorArgs.extract 0 ind.numIndices
      let historyType ← checkedApps belows ctorArgs
      withLocalDeclD `history historyType fun history => do
        let guard : Guard := {
          symbol, preceding, varying, indexBinders, indexPositions, family, params, majorCtor := specialized
          indexPatterns := if abstracted.isSome then #[] else indices
          belows := some belows, motive := some motive, currentHistory := some (specialized, history) }
        let guard ← guard.addBelow fields history
        let expected ← checkedApps motive ctorArgs
        let value ← match alternatives with
          | some branches => lowerApplied lower { scope with guard := some guard } branches[branchIndex]! fields.toList
          | none => forallBoundedTelescope expected (some varying.size) (whnfType := true) fun varied _ => do
            let originals := indexedArgs ++ varyingArgs
            let actuals := indexBinderValues indexBinders ctorIndices ++ varied
            let locals := scope.locals.map fun (name, value) => (name, value.replaceFVars originals actuals)
            let branchScope : Scope := {
              scope with
              locals := (majorName, specialized) :: locals
              guard := some guard }
            mkLambdaFVars varied (← lower branchScope body)
        equal expected (← inferType value) "fix constructor equation"
        mkLambdaFVars (fields.push history) value
    branches := branches.push branch
  let step ← forallTelescopeReducing (← inferType former) fun newIndices _ => do
    withLocalDeclD `x (mkAppN former newIndices) fun x => do
      let actuals := newIndices.push x
      withLocalDeclD `history (← checkedApps belows actuals) fun history => do
        let value ← checkedApps (.const cases.name branchLevels)
          ((params ++ #[stepMotive] ++ actuals ++ branches).push history)
        mkLambdaFVars (actuals.push history) value
  let brec ← getConstInfo (mkBRecOnName family)
  withLocalDeclD (Name.mkSimple majorName) domain fun x => do
    let value ← checkedApps (.const brec.name (motiveLevel :: familyLevels))
      (params ++ #[motive] ++ indices ++ #[x, step])
    mkLambdaFVars #[x] (← checkedApps value varyingArgs)

private partial def lowerFix (lower : Scope → Cic → MetaM Expr) (scope : Scope) (symbol : String) (majorIndex : Nat)
    (type : Expr) (source : Cic) (preceding : Array Expr) : MetaM Expr := do
  let .lam n annotation body := source | fail "fix_shape" "guard argument is not a lambda"
  let .forallE _ domain result _ ← whnf type | fail "fix_shape" "guard argument is not in the type"
  equal domain (← lower scope annotation) "fix binder"
  if preceding.size < majorIndex then
    withLocalDeclD (Name.mkSimple n) domain fun param => do
      let value ← lowerFix lower (scope.bind n param) symbol majorIndex (result.instantiate1 param)
        body (preceding.push param)
      mkLambdaFVars #[param] value
  else
    buildStructural lower scope symbol preceding domain n result body


private def withMutualMajor (position : Nat) (type : Expr)
    (k : Array Expr → Name → Expr → Expr → MetaM α) : MetaM α :=
  forallBoundedTelescope type (some position) (whnfType := true) fun preceding remaining => do
    unless preceding.size == position do fail "fix_shape" "mutual guard position"
    let .forallE binder domain result _ ← whnf remaining | fail "fix_shape" "mutual guard argument"
    if preceding.any (fun arg => domain.containsFVar arg.fvarId!) then
      fail "fix_shape" "mutual guard family depends on a preceding argument"
    k preceding binder domain result

/-- Lean 4.36 Structural.elimMutualRecursion packs the motives and the
step functions for one type former using a dependent product. As in
mkBRecOnMotive and replaceRecApps, the callee's structural argument
determines the history entry and its other arguments instantiate the result. -/
private def lowerMutual (lower : Scope → Cic → MetaM Expr) (scope : Scope) (selected : Nat)
    (members : Array (Array String × Nat × Expr × Cic)) : MetaM Expr := do
  let (_, selectedMajor, type, _) := members[selected]!
  let (name, domain) ← withMutualMajor selectedMajor type fun _ binder domain _ => pure (binder, domain)
  let familyType ← whnf domain
  let .const family familyLevels := familyType.getAppFn
    | fail "fix_shape" "mutual guard has no inductive head"
  let .inductInfo ind ← getConstInfo family | fail "fix_shape" "mutual guard is not inductive"
  unless ind.numIndices == 0 && ind.numNested == 0 && ind.all.length == 1 do
    fail "fix_shape" "mutual block requires a single data type former"
  let params := familyType.getAppArgs
  let below ← getConstInfo (mkBelowName family)
  let brec ← getConstInfo (mkBRecOnName family)
  let cases ← getConstInfo (mkCasesOnName family)
  let partnerMajors := members.map fun (_, position, _, _) => position
  let motives ← members.mapM fun (_, position, type, _) =>
    withMutualMajor position type fun preceding binder other result => do
      equal domain other "mutual guard type former"
      withLocalDeclD binder domain fun x => do
        let result ← mkForallFVars preceding (result.instantiate1 x)
        mkLambdaFVars #[x] result
  let (motive, motiveLevel) ← withLocalDeclD name domain fun x => do
    let levels ← motives.mapM (fun motive => getLevel (motive.beta #[x]))
    let level := levels.foldl mkLevelMax .zero
    let motiveType ← mkForallFVars #[x] (.sort level)
    return (← PProdN.packLambdas motiveType motives, level)
  let belows ← checkedApps (.const below.name (motiveLevel :: familyLevels)) (params.push motive)
  let (stepMotive, stepLevel) ← belowMotive belows motive
  let branchLevels ← eliminationLevels cases familyLevels stepLevel
  let branches ← ind.ctors.toArray.mapM fun ctorName => do
    let ctor ← checkedApps (.const ctorName familyLevels) params
    forallTelescope (← inferType ctor) fun fields _ => do
      let specialized := mkAppN ctor fields
      withLocalDeclD `history (← checkedApp belows specialized) fun history => do
        let values ← members.mapIdxM fun idx (partners, position, _, source) => do
          let guard ← Guard.addBelow {
            symbol := partners[idx]!, partners, partnerMajors, preceding := #[], varying := #[],
            family, params, majorCtor := specialized, belows := some belows } fields history
          forallBoundedTelescope (motives[idx]!.beta #[specialized]) (some position)
              (whnfType := true) fun preceding expected => do
            let mut body := source
            let mut branchScope := scope
            for arg in preceding.push specialized do
              let .lam binder annotation rest := body | fail "fix_shape" "mutual guard lambda"
              equal (← inferType arg) (← lower branchScope annotation) "mutual guard binder"
              branchScope := branchScope.bind binder arg
              body := rest
            let value ← lower { branchScope with guard := some guard } body
            equal expected (← inferType value) "mutual step result"
            mkLambdaFVars preceding value
        mkLambdaFVars (fields.push history) (← PProdN.mk motiveLevel values)
  let step ← withLocalDeclD name domain fun x => do
    withLocalDeclD `history (← checkedApp belows x) fun history => do
      let value ← checkedApps (.const cases.name branchLevels)
        ((params ++ #[stepMotive, x] ++ branches).push history)
      mkLambdaFVars #[x, history] value
  withMutualMajor selectedMajor type fun preceding _ _ _ =>
    withLocalDeclD name domain fun x => do
      let packed ← checkedApps (.const brec.name (motiveLevel :: familyLevels))
        (params ++ #[motive, x, step])
      let value ← checkedApps (← PProdN.projM members.size selected packed) preceding
      mkLambdaFVars (preceding.push x) value

/-- Baseline single-fix structural lowering without `preprocessFixCalls` or
`whnf` re-abstraction of varying parameters, preserving identical `target_q`
digests on all previously admitted declarations before falling back to Class 3. -/
private def buildStructuralBaseline (lower : Scope → Cic → MetaM Expr) (scope : Scope)
    (symbol : String) (preceding : Array Expr) (domain : Expr) (majorName : String)
    (result : Expr) (body : Cic) : MetaM Expr := do
  let familyType ← whnf domain
  let .const family familyLevels := familyType.getAppFn
    | fail "fix_shape" "guard argument has no inductive head"
  let .inductInfo ind ← getConstInfo family
    | fail "fix_shape" "guard argument is not inductive"
  unless ind.numNested == 0 && ind.all.length == 1 do
    fail "fix_shape" "nested or mutual recursion"
  let below := (← getEnv).find? (mkBelowName family)
  unless ind.numIndices == 0 && below.isSome do
    return ← buildRecursor lower scope symbol preceding domain majorName result body ind familyLevels familyType
  let some below := below | fail "fix_shape" "no course-of-values eliminator"
  let params := familyType.getAppArgs
  let varying ← varyingPositions preceding familyType
  let varyingArgs := varying.map (preceding[·]!)
  let (motive, motiveLevel) ← withLocalDeclD (Name.mkSimple majorName) domain fun x => do
    let body ← mkForallFVars varyingArgs (result.instantiate1 x)
    return (← mkLambdaFVars #[x] body, ← getLevel body)
  let belows ← checkedApps (.const below.name (motiveLevel :: familyLevels)) (params.push motive)
  let cases ← getConstInfo (mkCasesOnName family)
  let (stepMotive, stepLevel) ← belowMotive belows motive
  let branchLevels ← eliminationLevels cases familyLevels stepLevel
  let mut branches := #[]
  for ctorName in ind.ctors do
    let ctor ← checkedApps (.const ctorName familyLevels) params
    let branch ← forallTelescope (← inferType ctor) fun fields ctorResult => do
      equal familyType ctorResult "fix constructor result"
      let specialized := mkAppN ctor fields
      let historyType ← checkedApp belows specialized
      withLocalDeclD `history historyType fun history => do
        let guard : Guard := {
          symbol, preceding, varying, family, params, majorCtor := specialized
          belows := some belows, allowCarry := false }
        let guard ← guard.addBelow fields history
        let branchScope := { (scope.bind majorName specialized) with guard := some guard }
        let value ← lower branchScope body
        equal (result.instantiate1 specialized) (← inferType value) "fix constructor equation"
        mkLambdaFVars (fields.push history) (← mkLambdaFVars varyingArgs value)
    branches := branches.push branch
  let step ← withLocalDeclD `x domain fun x => do
    let historyType ← checkedApp belows x
    withLocalDeclD `history historyType fun history => do
      let value ← checkedApps (.const cases.name branchLevels)
        ((params ++ #[stepMotive, x] ++ branches).push history)
      mkLambdaFVars #[x, history] value
  let brec ← getConstInfo (mkBRecOnName family)
  withLocalDeclD (Name.mkSimple majorName) domain fun x => do
    let value ← checkedApps (.const brec.name (motiveLevel :: familyLevels))
      (params ++ #[motive, x, step])
    mkLambdaFVars #[x] (← checkedApps value varyingArgs)

private partial def lowerFixBaseline (lower : Scope → Cic → MetaM Expr) (scope : Scope)
    (symbol : String) (majorIndex : Nat) (type : Expr) (source : Cic) (preceding : Array Expr) :
    MetaM Expr := do
  let .lam n annotation body := source | fail "fix_shape" "guard argument is not a lambda"
  let .forallE _ domain result _ ← whnf type | fail "fix_shape" "guard argument is not in the type"
  equal domain (← lower scope annotation) "fix binder"
  if preceding.size < majorIndex then
    withLocalDeclD (Name.mkSimple n) domain fun param => do
      let value ← lowerFixBaseline lower (scope.bind n param) symbol majorIndex
        (result.instantiate1 param) body (preceding.push param)
      mkLambdaFVars #[param] value
  else
    buildStructuralBaseline lower scope symbol preceding domain n result body

def lowerRecursive (lower : Scope → Cic → MetaM Expr) (scope : Scope) (selected : Nat)
    (clauses : List FixClause) : MetaM Expr := do
  if let [([symbol], major, rawType, rawBody)] := clauses then
    if selected == 0 then
      let saved ← saveState
      let savedTypes ← scope.sourceTypes.get
      let savedUnfolded ← scope.unfolded.get
      try
        let baseScope := { scope with guard := none, enclosing := [] }
        let ty ← lower baseScope rawType
        return ← lowerFixBaseline lower baseScope symbol major ty rawBody #[]
      catch _ =>
        restoreState saved
        scope.sourceTypes.set savedTypes
        scope.unfolded.set savedUnfolded
  let majors := clauses.map fun (_, major, _, _) => major
  let load (name : String) : MetaM (Option (String × Cic)) := do
    unless (scope.locals.lookup name).isNone do return none
    let target := scope.bodies.target scope.file name
    let source ← match scope.bodies.localBodies[target]?.orElse (fun _ => scope.bodies.loadSource target) with
      | some body => pure (some body)
      | none => scope.bodies.loadImported target
    source.mapM fun (home, raw) => do
      return (home, ← ofDecode (decode scope.matchers home [] raw))
  let members ← clauses.toArray.mapM fun (names, major, type, body) => do
    let type ← lower scope type
    let body ← preprocessFixCalls load (names.zip majors) body
    return (names.toArray, major, type, body)
  -- An inner fix can use the already available history of an outer fix.
  let scope := { scope with guard := none, enclosing := scope.guard.toList ++ scope.enclosing }
  if members.size == 1 then
    let (names, major, type, body) := members[0]!
    lowerFix lower scope names[0]! major type body #[]
  else
    lowerMutual lower scope selected members

end Fix
end Rsx.FromDedukti.CoqE1
