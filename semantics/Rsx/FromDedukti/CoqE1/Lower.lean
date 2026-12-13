import FixMatch
import Nested

-- provenance: Lean v4.36.0 Lean/Meta/{LevelDefEq,Constructions/BRecOn}.lean via constraint solving and structural elimination
namespace Rsx.FromDedukti.CoqE1

open Lean Meta

open Fix

private def splitLevelArgs : List Cic → List (Option Level) × List Cic
  | .levelArg level :: args =>
    let (levels, args) := splitLevelArgs args
    (level :: levels, args)
  | args => ([], args)

private def stripMData : Expr → Expr
  | .mdata _ e => stripMData e
  | e => e

/-- Keep the metavariable assignment only when conversion succeeds. -/
private def commitDefEq (a b : Expr) : MetaM Bool := do
  let saved ← saveState
  try
    if ← withTransparency .all (isDefEq a b) then
      return true
    restoreState saved
    return false
  catch _ =>
    restoreState saved
    return false

private def proofHasType (expected proof : Expr) : MetaM Bool := do
  let saved ← saveState
  try
    if ← withTransparency .all (isDefEq expected (← inferType proof)) then
      return true
    restoreState saved
    return false
  catch _ =>
    restoreState saved
    return false

/-- Head of an application spine, skipping metadata. -/
private partial def decomposeApp : Expr → List Expr → Expr × List Expr
  | e, acc =>
    match stripMData e with
    | .app f a => decomposeApp f (a :: acc)
    | e => (e, acc)

/-- One kernel β step. `(fun x => t) a b` becomes `t[a] b`. -/
private def betaHead (proof : Expr) : Option Expr :=
  let (fn, args) := decomposeApp proof []
  match fn, args with
  | .lam _ _ body _, arg :: rest => some (mkAppN (body.instantiate1 arg) rest.toArray)
  | _, _ => none

/-- Peel `n` leading λs. A `casesOn` branch is a λ of the constructor fields;
`forallTelescope` only reads ∀, so it leaves those λs in place. `PEc`'s field
`c : C` in `Ring_polynom.norm_aux_PEadd` is the witness. -/
private partial def withFieldLams (n : Nat) (branch : Expr)
    (k : Array Expr → Expr → MetaM Expr) : MetaM (Option Expr) := do
  if n == 0 then
    return some (← k #[] branch)
  else
    let .lam name domain body info := stripMData branch | return none
    withLocalDecl name info domain fun field => do
      let some inner ← withFieldLams (n - 1) (body.instantiate1 field) fun fields body =>
        k (#[field] ++ fields) body
        | return none
      return some (← mkLambdaFVars #[field] inner)

private partial def collectCasesOnMajors (e : Expr) (acc : Array Expr) : MetaM (Array Expr) := do
  match stripMData e with
  | .app .. =>
    let mut acc := acc
    let fn := e.getAppFn
    if let .const cname _ := fn then
      if let .str indName "casesOn" := cname then
        if let some (.inductInfo ind) := (← getEnv).find? indName then
          let args := e.getAppArgs
          let majorIndex := ind.numParams + 1 + ind.numIndices
          if let some major := args[majorIndex]? then
            if major.isFVar && !acc.any (fun x => x.fvarId! == major.fvarId!) then
              acc := acc.push major
    for arg in e.getAppArgs do
      acc ← collectCasesOnMajors arg acc
    return acc
  | .lam _ domain body _ => collectCasesOnMajors body (← collectCasesOnMajors domain acc)
  | .forallE _ domain body _ => collectCasesOnMajors body (← collectCasesOnMajors domain acc)
  | .letE _ type value body _ => do
    let acc ← collectCasesOnMajors type acc
    let acc ← collectCasesOnMajors value acc
    collectCasesOnMajors body acc
  | .proj _ _ inner => collectCasesOnMajors inner acc
  | _ => return acc

mutual

private partial def proveOpenConversion (fuel : Nat) (actual expected : Expr) :
    MetaM (Option Expr) := do
  if ← commitDefEq actual expected then
    return some (← mkEqRefl actual)
  if fuel == 0 then return none
  let candidates ← collectCasesOnMajors expected (← collectCasesOnMajors actual #[])
  for candidate in candidates do
    if let some proof ← observing? (proveConversionCase fuel actual expected candidate) then
      return some proof
  return none

private partial def proveConversionCase (fuel : Nat) (actual expected candidate : Expr) :
    MetaM Expr := do
  let .fvar candidateId := candidate | throwError "conversion split candidate"
  let candidateType ← whnf (← inferType candidate)
  let .const family familyLevels := candidateType.getAppFn | throwError "conversion split family"
  let .inductInfo ind ← getConstInfo family | throwError "conversion split family"
  unless ind.numIndices == 0 && candidateType.getAppArgs.size == ind.numParams do
    throwError "conversion split indexed"
  let params := candidateType.getAppArgs
  let motive ← withLocalDeclD `scrut candidateType fun x => do
    let actualX := actual.replaceFVarId candidateId x
    let expectedX := expected.replaceFVarId candidateId x
    mkLambdaFVars #[x] (← mkEq actualX expectedX)
  let cases ← getConstInfo (mkCasesOnName family)
  let levels ← eliminationLevels cases familyLevels .zero
  let mut value ← checkedApps (.const cases.name levels) (params ++ #[motive, candidate])
  for ctorName in ind.ctors do
    let ctorHead ← checkedApps (.const ctorName familyLevels) params
    let branch ← forallTelescope (← inferType ctorHead) fun fields _ => do
      let ctor := mkAppN ctorHead fields
      let actualCtor := actual.replaceFVarId candidateId ctor
      let expectedCtor := expected.replaceFVarId candidateId ctor
      let some proof ← proveOpenConversion (fuel - 1) actualCtor expectedCtor
        | throwError "conversion split branch"
      mkLambdaFVars fields proof
    value ← checkedApp value branch
  return value

end

mutual
/-- `simpl` of a structural fix followed by `destruct` is a match whose type
is the plain iota. The statement still has the fix applied to that
constructor. With the scrutinees still variables those two types are not
definitionally equal: an admitted fix reduces through `brecOn`, whose
history is not the plain match. Under each constructor the kernel iota
does line up, which is the conversion `reflexivity` uses. Rebuild the
match so its motive is the statement. A proof that already has the
statement as its type is left unchanged, so an admitted row never takes
this path. Coq 8.16 `Ring_polynom.norm_aux_PEadd` is the witness. -/
private partial def pushSimpl (fuel : Nat) (expected proof : Expr) : MetaM Expr := do
  if fuel == 0 then throwError "simpl_transport"
  let proof := stripMData proof
  let expected := stripMData expected
  if ← proofHasType expected proof then
    return proof
  if let .forallE _ _ _ _ := expected then
    if let some piResult ← observing? (pushSimplPi fuel expected proof) then
      return piResult
  if fuel > 1 then
    if ← commitDefEq (.sort .zero) (← inferType expected) then
      let actualType ← inferType proof
      if ← commitDefEq (.sort .zero) (← inferType actualType) then
        let eqProof? ← observing? (proveOpenConversion 6 actualType expected)
        if let some (some eqProof) := eqProof? then
          let transported ← mkEqMP eqProof proof
          let accepted ← proofHasType expected transported
          if accepted then
            return transported
  -- A head β-redex is definitionally the reduced term. The kernel accepts
  -- either, and the reduced form is what the `casesOn` rebuild reads.
  if let some reduced := betaHead proof then
    return ← pushSimpl (fuel - 1) expected reduced
  if let some rebuilt ← rebuildSimpl fuel expected proof then
    return rebuilt
  throwError "simpl_transport"

/-- Descend through an expected Π type. This is deliberately separable from
`pushSimpl`: when a deep dependent branch cannot be repaired structurally, the
caller may still transport the whole proposition by constructor case analysis. -/
private partial def pushSimplPi (fuel : Nat) (expected proof : Expr) : MetaM Expr := do
  let .forallE n d b bi := expected | throwError "pi_shape"
  if let .lam _ pd pb _ := proof then
    if ← commitDefEq d pd then
      return ← withLocalDecl n bi d fun x => do
        mkLambdaFVars #[x] (← pushSimpl (fuel - 1) (b.instantiate1 x) (pb.instantiate1 x))
    if ← commitDefEq (.sort .zero) (← inferType d) then
      if ← commitDefEq (.sort .zero) (← inferType pd) then
        let domainEq? ← observing? (proveOpenConversion 5 d pd)
        if let some (some domainEq) := domainEq? then
          return ← withLocalDecl n bi d fun x => do
            let cast ← mkEqMP domainEq x
            mkLambdaFVars #[x] (← pushSimpl (fuel - 1) (b.instantiate1 x) (pb.instantiate1 cast))
  unless proof.isLambda do
    let proofType ← whnf (← inferType proof)
    if let .forallE _ pd _ _ := proofType then
      if ← commitDefEq d pd then
        return ← withLocalDecl n bi d fun x => do
          mkLambdaFVars #[x] (← pushSimpl (fuel - 1) (b.instantiate1 x) (mkApp proof x))
      if ← commitDefEq (.sort .zero) (← inferType d) then
        if ← commitDefEq (.sort .zero) (← inferType pd) then
          let domainEq? ← observing? (proveOpenConversion 5 d pd)
          if let some (some domainEq) := domainEq? then
            return ← withLocalDecl n bi d fun x => do
              let cast ← mkEqMP domainEq x
              mkLambdaFVars #[x] (← pushSimpl (fuel - 1) (b.instantiate1 x) (mkApp proof cast))
  throwError "pi_transport"

private partial def rebuildSimpl (fuel : Nat) (expected proof : Expr) : MetaM (Option Expr) := do
  let .const cname _ := proof.getAppFn | return none
  let .str indName "casesOn" := cname | return none
  let .inductInfo ind ← getConstInfo indName | return none
  unless ind.numIndices == 0 do return none
  let args := proof.getAppArgs
  let n := ind.numParams
  unless args.size == n + 2 + ind.ctors.length do return none
  let params := args.extract 0 n
  let major := args[n + 1]!
  let .fvar majorId := major | return none
  unless expected.containsFVar majorId do return none
  let majorType ← whnf (← inferType major)
  let .const family familyLevels := majorType.getAppFn | return none
  unless family == ind.name do return none
  let motive ← withLocalDeclD `scrut majorType fun x =>
    mkLambdaFVars #[x] (expected.replaceFVarId majorId x)
  let resultLevel ← getLevel expected
  let cases ← getConstInfo (mkCasesOnName ind.name)
  let levels ← eliminationLevels cases familyLevels resultLevel
  let branches := args.extract (n + 2) args.size
  let mut newBranches := #[]
  for ctorName in ind.ctors, branch in branches do
    let ctorHead := mkAppN (.const ctorName familyLevels) params
    let fieldCount ← forallTelescope (← inferType ctorHead) fun fields _ => pure fields.size
    let some newBranch ← withFieldLams fieldCount branch fun fields body => do
      let ctor := mkAppN ctorHead fields
      let branchExpected := expected.replaceFVarId majorId ctor
      pushSimpl (fuel - 1) branchExpected body
      | return none
    newBranches := newBranches.push newBranch
  let rebuilt := mkAppN (.const cases.name levels) (params ++ #[motive, major] ++ newBranches)
  unless ← proofHasType expected rebuilt do return none
  return some rebuilt
end

/-- Application with a conservative proof-transport fallback. The direct
application is tried first, so this does not change rows that already check.
When one argument differs only by an open constructor conversion, repair that
one argument with `pushSimpl` and continue; if any step fails the original
application error is preserved by the caller. -/
private def checkedAppsSimpl (fn : Expr) (args : Array Expr) : MetaM Expr := do
  let saved ← saveState
  try
    checkedApps fn args
  catch original =>
    restoreState saved
    let rec go (head : Expr) (rest : List Expr) : MetaM Expr :=
      match rest with
      | [] => pure head
      | arg :: rest => do
        if let some next ← observing? (checkedApp head arg) then
          go next rest
        else
          let headType ← whnf (← inferType head)
          if let .forallE _ domain _ _ := headType then
            if let some repaired ← observing? (pushSimpl 256 domain arg) then
              if let some next ← observing? (checkedApp head repaired) then
                go next rest
              else throw original
            else throw original
          else throw original
    go fn args.toList


private def constantMotiveMatch (cases : ConstantInfo) (levels : List Level) (ind : InductiveVal)
    (familyLevels : List Level) (params indices : Array Expr) (major : Expr) (resultLevel : Level)
    (minors : Array Expr) : MetaM (Option Expr) := do
  unless ind.ctors.length == minors.size && !minors.isEmpty do return none
  let mut common? : Option Expr := none
  for (ctorName, minor) in ind.ctors.toArray.zip minors do
    let .ctorInfo ctor ← getConstInfo ctorName | return none
    let type ← inferType minor
    let some resultType ← forallBoundedTelescope type (some ctor.numFields) fun fields result => do
        if fields.any (fun field => result.containsFVar field.fvarId!) then pure none else pure (some result)
      | return none
    unless ← isLevelDefEq (← getLevel resultType) resultLevel do return none
    match common? with
    | none => common? := some resultType
    | some common =>
      unless ← withTransparency .all (isDefEq common resultType) do return none
  let some common := common? | return none
  let familyHead := mkAppN (.const ind.name familyLevels) params
  let motive ← forallTelescopeReducing (← inferType familyHead) fun idxs _ => do
    withLocalDeclD `major (mkAppN familyHead idxs) fun x =>
      mkLambdaFVars (idxs.push x) common
  let beforeBranches ← checkedApps (.const cases.name levels)
    (params ++ #[motive] ++ indices ++ #[major])
  return some (← checkedApps beforeBranches minors)

mutual

private partial def lower (scope : Scope) : Cic → MetaM Expr
  | .sort sort => return .sort (← scope.level sort)
  | .levelArg _ => fail "universe_arguments" "level used as a term"
  | .cumulArg .. => fail "universe_constraint" "witness used as a term"
  | .symbol name => scope.resolve name
  | .app f a => do
    let (head, args) := spine f [a]
    let (levels, args) := splitLevelArgs args
    let levels ← levels.mapM fun level => level.elim mkFreshLevelMVar pure
    let (witness, args) := match args with
      | .cumulArg left right :: rest => (some (left, right), rest)
      | _ => (none, args)
    let args ← args.toArray.mapM (lower scope)
    if levels.isEmpty && witness.isNone then
      if let .symbol n := head then
        if let some (g, member) := scope.recursiveMember? n then
          return ← recursionResult g member args
    let fn ← if levels.isEmpty && witness.isNone then lower scope head
    else do
      let .symbol n := head | fail "universe_arguments" "non-constant head"
      scope.resolve n levels witness
    let .const name _ := fn | return ← checkedAppsSimpl fn args
    if scope.unfolding.contains name then
      return ← checkedAppsSimpl fn args
    let localBody := scope.bodies.localBodies[name]?
    let hasVariant := levels.isEmpty && witness.isNone &&
      (universeVariants.getState (← getEnv)).contains name
    unless localBody.isSome || scope.bodies.importedNames.contains name || hasVariant do
      return ← checkedAppsSimpl fn args
    if hasVariant && scope.preferVariants then
      let variant ← getConstInfo (universeVariantName name)
      return ← checkedApps (.const variant.name (← mkFreshLevelMVarsFor variant)) args
    let unfoldApplication (missing : MetaM Expr) (origin : MessageData) : MetaM Expr := do
      let body ← match localBody with
        | some body => pure (some body)
        | none => scope.bodies.loadImported name
      let some (home, body) := body | missing
      let types ← IO.mkRef #[]
      -- Source delta, then beta on the supplied arguments. The emitted
      -- constant's body already has its universe constraints assigned.
      let result ← try
        let (universes, body) ← if levels.isEmpty then pure (({} : Universes), body) else do
          let env ← getEnv
          let params := (← getConstInfo name).levelParams.takeWhile isCoqLevelParam
          let bound := (universeBounds.getState env)[name]?.map fun b => ("", b)
          let (universes, body) ← ofDecode ((⟨params, [], bound⟩ : UniverseTelescope).bodyUniverses body)
          pure (universes.instantiate params levels, body)
        let body ← ofDecode (decode scope.matchers home [] body universes)
        let unfoldedScope : Scope := {
          scope with
          file := home
          sourceTypes := types
          locals := []
          guard := none
          enclosing := []
          unfolding := name :: scope.unfolding
        }
        lowerUnfolded unfoldedScope body args.toList
      catch retryError =>
        throwError (.tagged `coqApplicationSort
          m!"{origin}\nwhile unfolding {name}: {retryError.toMessageData}")
      scope.unfolded.modify (·.push name)
      return result
    let saved ← saveState
    try
      checkedApps fn args
    catch error =>
      restoreState saved
      if let some repaired ← observing? (checkedAppsSimpl fn args) then
        return repaired
      unless error.toMessageData.kind == `coqApplicationSort do throw error
      if hasVariant then
        let variant ← getConstInfo (universeVariantName name)
        try
          return ← checkedApps (.const variant.name (← mkFreshLevelMVarsFor variant)) args
        catch _ =>
          restoreState saved
      unfoldApplication (throw error) error.toMessageData
  | .pi name domain body annotation => do
    let domain ← lower scope domain
    discard (getLevel domain)
    if let some annotation := annotation then
      -- The derived binder annotation does not add source Type occurrences.
      let annotationTypes ← IO.mkRef #[]
      let annotation ← lower { scope with sourceTypes := annotationTypes } annotation
      unless ← withTransparency .all (isDefEq domain annotation) do
        throwError "product_annotation: expected {domain}, actual {annotation}"
    withLocalDeclD (Name.mkSimple (name.getD "_")) domain fun arg => do
      let scope := (name.map (scope.bind · arg)).getD scope
      let result ← lower scope body
      discard (getLevel result)
      mkForallFVars #[arg] result
  | .lam name domain body => do
    let domain ← lower scope domain
    discard (getLevel domain)
    withLocalDeclD (Name.mkSimple name) domain fun arg => do
      mkLambdaFVars #[arg] (← lower (scope.bind name arg) body)
  | .letE name type value body => do
    let type ← lower scope type
    let value ← lower scope value
    equal type (← inferType value) "let value"
    withLetDecl (Name.mkSimple name) type value fun arg => do
      mkLetFVars #[arg] (← lower (scope.bind name arg) body)
  | .matchE name sort args => lowerMatch scope name sort args.toArray
  | .primitiveProj index struct => lowerPrimitiveProj scope index struct
  | .fix selected members => lowerRecursive lower scope selected members

private partial def lowerUnfolded (scope : Scope) (body : Cic) (args : List Expr) :
    MetaM Expr :=
  match body, args with
  | .lam name _ rest, arg :: args => lowerUnfolded (scope.bind name arg) rest args
  | _, _ => do checkedApps (← lower scope body) args.toArray

private partial def lowerMatch (scope : Scope) (name : String) (sort : SourceSort)
    (args : Array Cic) : MetaM Expr := do
  let some signature := scope.matchers[qualified scope.file name]?
    | fail "match_signature" name
  let motiveIndex := signature.numParams
  let indicesStart := motiveIndex + 1 + signature.ctors.size
  let majorIndex := indicesStart + signature.numIndices
  let some sourceMajor := args[majorIndex]? | fail "match_shape" "partially applied matcher"
  let major ← lower scope sourceMajor
  let majorType ← whnf (← inferType major)
  let .const family familyLevels := majorType.getAppFn | fail "match_shape" "major type"
  let .inductInfo ind ← getConstInfo family | fail "match_shape" "major is not inductive"
  let expected := scope.bodies.target signature.home signature.inductiveName
  unless family == expected && ind.numParams ≤ signature.numParams &&
      ind.numParams + ind.numIndices == signature.numParams + signature.numIndices &&
      ind.ctors == signature.ctors.toList.map (scope.bodies.target signature.home) do
    fail "match_signature" name
  let paramsMotive ← (args.extract 0 (motiveIndex + 1)).mapM (lower scope)
  let indices ← (args.extract indicesStart majorIndex).mapM (lower scope)
  let params := paramsMotive.extract 0 motiveIndex
  equal (mkAppN (.const family familyLevels) (params ++ indices)) majorType "matcher major type"
  let resultLevel ← scope.level sort
  let target ← checkedApps paramsMotive[motiveIndex]! (indices.push major)
  equal (.sort resultLevel) (← inferType target) "matcher result sort"
  let cases ← getConstInfo (mkCasesOnName family)
  let levels ← eliminationLevels cases familyLevels resultLevel
  let branches := args.extract (motiveIndex + 1) indicesStart
  let tail ← (args.extract (majorIndex + 1) args.size).mapM (lower scope)
  let plain : MetaM Expr := do
    let result ← if ind.numParams < signature.numParams then
      lowerFixedMatch scope signature ind familyLevels paramsMotive indices major resultLevel branches
    else do
      let beforeBranches ← checkedApps (.const cases.name levels) (paramsMotive ++ indices ++ #[major])
      let minors ← branches.mapM (lower scope)
      if scope.unfolding.isEmpty then
        let saved ← saveState
        try
          checkedApps beforeBranches minors
        catch error =>
          restoreState saved
          let rec applyMinors (idx : Nat) (head : Expr) (rest : List Expr) : MetaM Expr :=
            match rest with
            | [] => pure head
            | minor :: rest => do
              if let some next ← observing? (checkedApp head minor) then
                applyMinors (idx + 1) next rest
              else
                let .forallE _ domain _ _ ← whnf (← inferType head)
                  | throwError "application_shape"
                if let some repaired ← observing? (pushSimpl 256 domain minor) then
                  if let some next ← observing? (checkedApp head repaired) then
                    applyMinors (idx + 1) next rest
                  else
                    throwError "application argument"
                else
                  throwError "application argument"
          let params := paramsMotive.extract 0 ind.numParams
          let repaired? ← observing? (applyMinors 0 beforeBranches minors.toList)
          match repaired? with
          | some result => do
            pure result
          | none =>
            let repaired? ← observing? (constantMotiveMatch cases levels ind familyLevels params indices major resultLevel minors)
            match repaired? with
            | some (some result) => pure result
            | _ => throw error
      else applyUnfoldedMinors beforeBranches minors
    checkedApps result tail
  if let some result ← lowerGuardedMatch lower scope ind signature paramsMotive indices major target branches tail then
    return result
  plain

/-- Quantify the source motive and branches inside the target motive when a
source case parameter has become a target index. This lets every constructor
branch receive its own correctly specialized source motive and branches. -/
private partial def lowerFixedMatch (scope : Scope) (shape : MatchShape) (ind : InductiveVal)
    (familyLevels : List Level) (paramsMotive indices : Array Expr) (major : Expr)
    (resultLevel : Level) (branches : Array Cic) : MetaM Expr := do
  let params := paramsMotive.extract 0 ind.numParams
  let addedIndices := paramsMotive.extract ind.numParams shape.numParams
  let family ← checkedApps (.const ind.name familyLevels) params
  let (extended, level) ← forallTelescopeReducing (← inferType family) fun allIndices _ => do
    withLocalDeclD `major (mkAppN family allIndices) fun newMajor => do
      let fixed := allIndices.extract 0 addedIndices.size
      let sourceIndices := allIndices.extract addedIndices.size allIndices.size
      let sourceFamily := mkAppN family fixed
      let motiveType ← forallTelescopeReducing (← inferType sourceFamily) fun idxs _ => do
        withLocalDeclD `major (mkAppN sourceFamily idxs) fun x =>
          mkForallFVars (idxs.push x) (.sort resultLevel)
      withLocalDeclD `motive motiveType fun motive => do
        let mut branchTypes := #[]
        for ctorName in ind.ctors do
          let ctor ← checkedApps (.const ctorName familyLevels) (params ++ fixed)
          let branchType ← forallTelescope (← inferType ctor) fun fields output => do
            let idxs := output.getAppArgs.extract shape.numParams (shape.numParams + shape.numIndices)
            mkForallFVars fields (← checkedApps motive (idxs.push (mkAppN ctor fields)))
          branchTypes := branchTypes.push branchType
        let body ← mkArrowN branchTypes (← checkedApps motive (sourceIndices.push newMajor))
        let body ← mkForallFVars #[motive] body
        return (← mkLambdaFVars (allIndices.push newMajor) body, ← getLevel body)
  let cases ← getConstInfo (mkCasesOnName ind.name)
  let levels ← eliminationLevels cases familyLevels level
  let mut value ← checkedApps (.const cases.name levels)
    (params ++ #[extended] ++ addedIndices ++ indices ++ #[major])
  for (ctorName, i) in ind.ctors.zipIdx do
    let ctor ← checkedApps (.const ctorName familyLevels) params
    let branch ← forallTelescope (← inferType ctor) fun fields output => do
      let ctorIndices := output.getAppArgs.extract ind.numParams (ind.numParams + ind.numIndices)
      let type ← checkedApps extended (ctorIndices.push (mkAppN ctor fields))
      forallBoundedTelescope type (some (branches.size + 1)) (whnfType := true) fun xs expected => do
        let result ← checkedApps xs[i + 1]! (fields.extract addedIndices.size fields.size)
        equal expected (← inferType result) "fixed-index matcher branch"
        mkLambdaFVars (fields ++ xs) result
    value ← checkedApp value branch
  checkedApps value (#[paramsMotive[shape.numParams]!] ++ (← branches.mapM (lower scope)))


private partial def lowerPrimitiveProj (scope : Scope) (index : Nat) (struct : Cic) :
    MetaM Expr := do
  let major ← lower scope struct
  let majorType ← whnf (← inferType major)
  let .const family familyLevels := majorType.getAppFn
    | fail "projection_shape" "major type is not a constant family"
  let .inductInfo ind ← getConstInfo family
    | fail "projection_shape" "major family is not inductive"
  unless ind.numIndices == 0 && ind.ctors.length == 1 do
    fail "projection_shape" "primitive projection is not a nonindexed one-constructor record"
  let params := majorType.getAppArgs.extract 0 ind.numParams
  unless params.size == ind.numParams && majorType.getAppArgs.size == ind.numParams do
    fail "projection_shape" "primitive projection parameter spine"
  let ctorName := ind.ctors.head!
  let ctorHead := mkAppN (.const ctorName familyLevels) params
  let fieldCount ← forallTelescope (← inferType ctorHead) fun fields _ => pure fields.size
  unless index < fieldCount do
    fail "projection_shape" "projection index out of range"
  return .proj family index major

end

structure LevelEquation where
  occurrence : Nat
  target : String
  deriving Repr, Inhabited

private partial def assignLevelAtMostOne (l : Level) : MetaM Bool := do
  match (← instantiateLevelMVars l).normalize with
  | .mvar id =>
    if ← id.isReadOnly then return false
    assignLevelMVar id (Level.succ .zero)
    return true
  | .succ (.mvar id) =>
    if ← id.isReadOnly then return false
    assignLevelMVar id .zero
    return true
  | .max a b | .imax a b =>
    if !(← assignLevelAtMostOne a) then return false
    assignLevelAtMostOne b
  | other => return other == .zero || other == Level.succ .zero

/-- Extract `#[w_n, ..., w_1]` from `imax w_1 (... (imax w_n ?m))` when `?m` does not occur in any `w_i`,
so assigning `?m := max (succ ?n) w_1 ... w_n` solves `?m =?= imax w_1 (... (imax w_n ?m))` (dual of
`Lean.Meta.solveSelfMax` in `Lean/Meta/LevelDefEq.lean`). -/
private def collectIMaxPremises (mvarId : LMVarId) : Level → Option (Array Level)
  | .mvar id => if id == mvarId then some #[] else none
  | .imax u v => do
    if (Level.mvar mvarId).occurs u then none
    let rest ← collectIMaxPremises mvarId v
    some (rest.push u)
  | _ => none

private def trySolveApproxLevel (lhs rhs : Level) : MetaM Bool := do
  let lhs := (← instantiateLevelMVars lhs).normalize
  let rhs := (← instantiateLevelMVars rhs).normalize
  let imaxSuccSelf? (level : Level) : Option Level :=
    match level with
    | .imax (.succ u) v => if u == v then some u else none
    | _ => none
  let solveIMaxSuccSelfEq : MetaM Bool := do
    let some u := imaxSuccSelf? lhs | return false
    let some v := imaxSuccSelf? rhs | return false
    if u == v then return true
    let assignTo (target source : Level) : MetaM Bool := do
      let .mvar targetId := target | return false
      if ← targetId.isReadOnly then return false
      if source.occurs target then return false
      assignLevelMVar targetId source
      return true
    if ← assignTo v u then return true
    assignTo u v
  let solveIMaxSide (u v : Level) : MetaM Bool := do
    let .mvar mvarId := u | return false
    if ← mvarId.isReadOnly then return false
    let some ws := collectIMaxPremises mvarId v | return false
    let fresh ← mkFreshLevelMVar
    assignLevelMVar mvarId (ws.foldl mkLevelMax (Level.succ fresh))
    return true
  -- `Lean.Meta.tryApproxSelfMax` (`LevelDefEq.lean:51`) is skipped when `u` is `Level.succ _`
  -- because `solve` intercepts `Level.succ _, _` before reaching the `univApprox` fallback.
  let solveMaxSide (u v : Level) : MetaM Bool := do
    let check (v' : Level) (mvarId : LMVarId) : MetaM Bool := do
      if u == v' && !(← mvarId.isReadOnly) && !(Level.mvar mvarId).occurs u then
        assignLevelMVar mvarId u
        return true
      return false
    match v with
    | .max v' (.mvar mvarId) => check v' mvarId
    | .max (.mvar mvarId) v' => check v' mvarId
    | _ => return false
  -- `tryApproxMaxMax` uses a common summand to solve the remaining one.
  -- An upper level can itself be that summand if it absorbs the other.
  let solveAbsorbedMax (u v : Level) : MetaM Bool := do
    let check (fixed : Level) (mvarId : LMVarId) : MetaM Bool := do
      unless !(← mvarId.isReadOnly) && !(Level.mvar mvarId).occurs u &&
          (mkLevelMax fixed u).isEquiv u do return false
      assignLevelMVar mvarId u
      return true
    match v with
    | .max fixed (.mvar mvarId) | .max (.mvar mvarId) fixed => check fixed mvarId
    | _ => return false
  -- Generalize `Lean.Meta.tryApproxMaxMax` (`LevelDefEq.lean:69`) when subterms are `succ ?m`.
  let solveMaxMax (u v : Level) : MetaM Bool := do
    let .max u₁ u₂ := u | return false
    let .max v₁ v₂ := v | return false
    let singleEq (a b : Level) : MetaM Bool :=
      checkpointDefEq (mayPostpone := false) (isLevelDefEqAux a b)
    let pairEq (a₁ b₁ a₂ b₂ : Level) : MetaM Bool :=
      checkpointDefEq (mayPostpone := false) (isLevelDefEqAux a₁ b₁ <&&> isLevelDefEqAux a₂ b₂)
    if u₁ == v₁ then return ← singleEq u₂ v₂
    if u₁ == v₂ then return ← singleEq u₂ v₁
    if u₂ == v₁ then return ← singleEq u₁ v₂
    if u₂ == v₂ then return ← singleEq u₁ v₁
    if u₁.isSucc && v₁.isSucc then
      if ← pairEq u₁ v₁ u₂ v₂ then return true
    if u₁.isSucc && v₂.isSucc then
      if ← pairEq u₁ v₂ u₂ v₁ then return true
    if u₂.isSucc && v₁.isSucc then
      if ← pairEq u₂ v₁ u₁ v₂ then return true
    if u₂.isSucc && v₂.isSucc then
      if ← pairEq u₂ v₂ u₁ v₁ then return true
    return false
  let solveMaxOrIMaxOne (u v : Level) : MetaM Bool := do
    unless u == Level.succ .zero && (v.isMax || v.isIMax) do return false
    checkpointDefEq (mayPostpone := false) (assignLevelAtMostOne v)
  if ← solveIMaxSuccSelfEq then return true
  if ← solveIMaxSide lhs rhs then return true
  if ← solveIMaxSide rhs lhs then return true
  if ← solveMaxSide lhs rhs then return true
  if ← solveMaxSide rhs lhs then return true
  if ← solveAbsorbedMax lhs rhs then return true
  if ← solveAbsorbedMax rhs lhs then return true
  if ← solveMaxMax lhs rhs then return true
  if ← solveMaxOrIMaxOne lhs rhs then return true
  solveMaxOrIMaxOne rhs lhs

private partial def solveApproxPostponedLevels : MetaM Unit := do
  discard <| withConfig (fun cfg => { cfg with univApprox := true }) <|
    processPostponed (mayPostpone := false) (exceptionOnFailure := true)
  let rec loop : MetaM Unit := do
    if (← getNumPostponed) > 0 then
      let ps ← getResetPostponed
      let mut remaining : PersistentArray PostponedEntry := {}
      let mut progress := false
      for p in ps do
        if ← trySolveApproxLevel p.lhs p.rhs then
          progress := true
        else
          remaining := remaining.push p
      setPostponed remaining
      if progress then
        discard <| withConfig (fun cfg => { cfg with univApprox := true }) <|
          processPostponed (mayPostpone := false) (exceptionOnFailure := true)
        loop
  loop

private def closeLevels (terms : Array Expr) (statement : Array Level)
    (approxLevels : Bool := false) (explicit : List Name := []) :
    MetaM (List Name × Array Expr × Array LevelEquation) := do
  let solved ← processPostponed (mayPostpone := false) (exceptionOnFailure := true)
  if !solved && approxLevels then
    solveApproxPostponedLevels
  let terms ← terms.mapM instantiateMVars
  let final ← statement.mapM instantiateLevelMVars
  let free := terms.foldl collectLevelMVars {} |>.result
  let params := (List.range free.size).map fun i => Name.mkSimple s!"u{i + 1}"
  let replace := fun level => do
    let .mvar id := level | none
    let i ← free.idxOf? id
    some (.param params[i]!)
  let terms := terms.map (Expr.replaceLevel replace)
  let mut equations := #[]
  for i in [:final.size] do
    let level := final[i]!
    if level.isMVar then
      if let some earlier := (final.extract 0 i).idxOf? level then
        equations := equations.push ⟨i + 1, s!"Type#{earlier + 1}"⟩
    else
      let .sort solved := Expr.replaceLevel replace (.sort level) | unreachable!
      equations := equations.push ⟨i + 1, toString solved⟩
  return (explicit ++ params, terms, equations)

structure Lowered where
  decl : Declaration
  isTheorem : Bool
  levelSpecialized : Array LevelEquation
  headUnfolded : Array Name := #[]
  universeBound : Option UniverseBound := none
  deriving Inhabited

/-- The first elaboration leaves a monomorphic `Type` as a metavariable.
A body check that fails is tried once more with CoqInE's closed numerals
(`Coq.z` / `Coq.s` / `Coq.max`), the levels the source actually wrote.
Coq 8.16 `Ring_polynom.v` `norm_aux_PEadd` is the witness: `simpl` then
`destruct` produces a proof whose type is the iota form, and the statement
still mentions `norm_aux (PEadd …)` at `Coq.type (Coq.s Coq.z)`. -/
private def declarationBodyUnsat (err : Exception) : Bool :=
  err.toMessageData.kind == `coqDeclarationBody

/-- Lower a definition or theorem using its decoded type and body and the
   declarations already available in the target prefix. -/
def lowerDefinition (matchers : Matches) (file : String) (decl : SourceDecl)
    (bodies : TransparentBodies := {}) (approxLevels : Bool := false)
    (targetName : Option Name := none) :
    MetaM Lowered := do
  let some rawValue := decl.value | fail "source_axiom" decl.name
  let sourceTypes ← IO.mkRef #[]
  let unfolded ← IO.mkRef #[]
  let scope : Scope := { file, matchers, sourceTypes, bodies, unfolded, preferVariants := targetName.isSome }
  let (type, value, statement, untyped, explicit, universeBound) ← match decl.type with
    | some rawType => do
      let (tel, rawType) ← ofDecode (universeTelescope rawType)
      let saved ← saveState
      let attempt (closedCodes : Bool) : MetaM (Expr × Expr × Array Level) := do
        sourceTypes.set #[]
        unfolded.set #[]
        let typeUniverses := { tel.typeUniverses with closedCodes }
        let (bodyUniverses, rawBody) ← ofDecode (tel.bodyUniverses rawValue)
        let bodyUniverses := { bodyUniverses with closedCodes }
        let typeCic ← ofDecode (decode matchers file [] rawType typeUniverses)
        let type ← lower scope typeCic
        discard (getLevel type)
        let statement ← sourceTypes.get
        let bodyCic ← ofDecode (decode matchers file [] rawBody bodyUniverses)
        let bodyCic := match decl.rewriteFixMajor with
          | some major =>
            let recursiveName := if decl.name.contains '.' then decl.name else file ++ "." ++ decl.name
            .fix 0 [([recursiveName], major, typeCic, bodyCic)]
          | none => bodyCic
        let value ← lower scope bodyCic
        let checkpoint ← saveState
        try
          equal type (← inferType value) "declaration body"
          return (type, value, statement)
        catch err =>
          restoreState checkpoint
          -- Ordinary first-pass elaboration stays unchanged. Universe variants
          -- may use the same conservative proof transport as the closed-numeral
          -- fallback; otherwise complex equation lemmas cannot be re-elaborated
          -- at flexible levels at all.
          unless (closedCodes || targetName.isSome) && declarationBodyUnsat err do throw err
          -- A failed transport is the original body mismatch. The rebuilt
          -- term is checked by `equal` on its own, so a kernel refusal of
          -- that term is not relabelled.
          let value ← try
            pushSimpl 256 type value
          catch _ =>
            restoreState checkpoint
            throw err
          equal type (← inferType value) "declaration body"
          return (type, value, statement)
      let (type, value, statement) ← try
        attempt false
      catch err =>
        restoreState saved
        unless declarationBodyUnsat err do throw err
        if targetName.isSome then throw err
        attempt true
      pure (type, value, statement, false, tel.params, tel.bound.map Prod.snd)
    | none => do
      -- Untyped definition (Dedukti typing.ml / Layer.Reference.infer):
      -- infer the type of the lowered value, close levels, and mark reducible.
      let value ← lower scope (← ofDecode (decode matchers file [] rawValue))
      let type ← inferType value
      discard (getLevel type)
      pure (type, value, #[], true, [], none)
  let isTheorem ← isProp type
  let (levelParams, terms, levelSpecialized) ← closeLevels #[type, value] statement approxLevels explicit
  let name := targetName.getD (Spelling.target file decl.name)
  let type := terms[0]!
  let value := terms[1]!
  let hints : ReducibilityHints := if untyped then .abbrev else .regular 0
  let decl :=
    if decl.opaqueBody then
      if isTheorem then .thmDecl { name, levelParams, type, value, all := [name] }
      else .opaqueDecl { name, levelParams, type, value, isUnsafe := false, all := [name] }
    else
      .defnDecl { name, levelParams, type, value, hints, safety := .safe }
  return { decl, isTheorem, levelSpecialized, universeBound, headUnfolded := ← unfolded.get }

/-- Lower the statement of a source declaration without a body and pair it with
a kernel-checked proof term constructed from `{propext, Quot.sound, Classical.choice}`. -/
def lowerAxiomWithProof (matchers : Matches) (file : String) (decl : SourceDecl)
    (bodies : TransparentBodies) (prove : Expr → MetaM Expr) : MetaM Lowered := do
  let some rawType := decl.type | fail "source_axiom" decl.name
  let sourceTypes ← IO.mkRef #[]
  let unfolded ← IO.mkRef #[]
  let scope : Scope := { file, matchers, sourceTypes, bodies, unfolded }
  let type ← lower scope (← ofDecode (decode matchers file [] rawType))
  discard (getLevel type)
  let statement ← sourceTypes.get
  let value ← prove type
  equal type (← inferType value) "aligned axiom proof"
  let isTheorem ← isProp type
  let (levelParams, terms, levelSpecialized) ← closeLevels #[type, value] statement
  let name := Spelling.target file decl.name
  let type := terms[0]!
  let value := terms[1]!
  let decl :=
    if isTheorem then .thmDecl { name, levelParams, type, value, all := [name] }
    else .opaqueDecl { name, levelParams, type, value, isUnsafe := false, all := [name] }
  return { decl, isTheorem, levelSpecialized, headUnfolded := ← unfolded.get }

private def bindSourceAliases (scope : Scope) (file source : String) (value : Expr) : Scope :=
  let scope := scope.bind source value
  if source.contains '.' then scope else scope.bind (file ++ "." ++ source) value

/-- A matcher supplies the parameter count and ordered constructors. The
inductive group itself is checked and generated by the target kernel. -/
def lowerInductive (matchers : Matches) (file : String) (ind : SourceDecl)
    (shape : MatchShape) (ctors : Array SourceDecl) (bodies : TransparentBodies := {}) :
    MetaM Lowered := do
  unless shape.ctors.size == ctors.size do
    fail "inductive_shape" ind.name
  let sourceTypes ← IO.mkRef #[]
  let unfolded ← IO.mkRef #[]
  let scope : Scope := { file, matchers, sourceTypes, bodies, unfolded }
  let name := Spelling.target file ind.name
  let some rawType := ind.type | fail "inductive_shape" "missing family type"
  let type ← lower scope (← ofDecode (decode matchers file [] rawType))
  let resultLevel ← forallTelescopeReducing type fun args result => do
    unless args.size == shape.numParams + shape.numIndices do
      fail "inductive_shape" "family telescope"
    let .sort level := result | fail "inductive_shape" "family result"
    return level
  withLocalDeclD name type fun family => do
    let ctorScope := bindSourceAliases scope file ind.name family
    let mut ctorTypes := #[]
    let mut uniform := shape.numParams
    let mut bounds := Level.succ .zero
    for ctor in ctors do
      let some rawType := ctor.type | fail "inductive_shape" "missing constructor type"
      let ctorType ← lower ctorScope (← ofDecode (decode matchers file [] rawType))
      let (uniformCount, bound) ← constructorBounds family resultLevel shape.numParams ctorType
      uniform := min uniform uniformCount
      bounds := mkLevelMax bounds bound
      ctorTypes := ctorTypes.push ctorType
    if resultLevel.isMVar then
      for ctorType in ctorTypes do
        bounds ← forallTelescope ctorType fun binders _ => do
          let mut bound := bounds
          for param in binders.extract uniform shape.numParams do
            bound := mkLevelMax bound (← getLevel (← inferType param))
          return bound
      unless ← isLevelDefEq resultLevel bounds do fail "level_unsat" "inductive result sort"
    let (params, terms, equations) ← closeLevels (#[type] ++ ctorTypes) #[]
    let targetFamily := mkConst name (params.map Level.param)
    let ctors := ctors.mapIdx fun i ctor =>
      { name := Spelling.target file ctor.name
        type := terms[i + 1]!.replaceFVar family targetFamily : Constructor }
    let decl := .inductDecl params uniform
      [{ name, type := terms[0]!, ctors := ctors.toList }] false
    return { decl, isTheorem := false, levelSpecialized := equations, headUnfolded := ← unfolded.get }

private def constructorBoundsMutual (families : Array Expr) (selfIdx numParams : Nat) (ctor : Expr) :
    MetaM (Nat × Level) :=
  forallTelescope ctor fun binders result => do
    let args := result.getAppArgs
    unless result.getAppFn == families[selfIdx]! && args.extract 0 numParams == binders.extract 0 numParams do
      fail "nonuniform_parameter" "constructor result"
    let mut uniform := numParams
    let mut bound := Level.succ .zero
    for field in binders.extract numParams binders.size do
      let domain ← inferType field
      let recursive ← forallTelescopeReducing domain fun xs codomain => do
        if families.contains codomain.getAppFn then
          let mut recBound := Level.zero
          for x in xs do
            recBound := mkLevelMax recBound (← getLevel (← inferType x))
          pure (some (codomain.getAppArgs, recBound))
        else
          pure none
      if let some (recursiveArgs, recBound) := recursive then
        for i in [:uniform] do
          if recursiveArgs[i]? != args[i]? then
            uniform := i
            break
        let normRec ← normalizeLevel recBound
        unless normRec.isZero || normRec == Level.succ .zero do
          bound := mkLevelMax bound recBound
      else
        if families.any (fun fam => domain.containsFVar fam.fvarId!) then
          fail "nested_inductive_shape" "recursive family in a field type"
        bound := mkLevelMax bound (← getLevel domain)
    return (uniform, bound)

def lowerMutualInductives (matchers : Matches) (file : String)
    (items : Array (SourceDecl × MatchShape × Array SourceDecl))
    (bodies : TransparentBodies := {}) : MetaM Lowered := do
  let numParams := items[0]!.2.1.numParams
  for (ind, shape, ctors) in items do
    unless shape.ctors.size == ctors.size && shape.numParams == numParams do
      fail "inductive_shape" ind.name
  let sourceTypes ← IO.mkRef #[]
  let unfolded ← IO.mkRef #[]
  let scope : Scope := { file, matchers, sourceTypes, bodies, unfolded }
  let mut famDecls : Array (Name × (Array Expr → MetaM Expr)) := #[]
  let mut famTypes : Array Expr := #[]
  let mut resultLevels : Array Level := #[]
  for (ind, shape, _) in items do
    let name := Spelling.target file ind.name
    let some rawType := ind.type | fail "inductive_shape" "missing family type"
    let ty ← lower scope (← ofDecode (decode matchers file [] rawType))
    let rLvl ← forallTelescope ty fun args result => do
      unless args.size == shape.numParams + shape.numIndices do
        fail "inductive_shape" "family telescope"
      let .sort level := result | fail "inductive_shape" "family result"
      return level
    famTypes := famTypes.push ty
    resultLevels := resultLevels.push rLvl
    famDecls := famDecls.push (name, fun _ => pure ty)
  withLocalDeclsD famDecls fun families => do
    let mut ctorScope := scope
    for i in [:items.size] do
      ctorScope := bindSourceAliases ctorScope file items[i]!.1.name families[i]!
    let mut flatCtorTypes : Array Expr := #[]
    let mut uniform := numParams
    let mut bounds := Level.succ .zero
    for i in [:items.size] do
      let (_, _, ctors) := items[i]!
      for ctor in ctors do
        let some rawType := ctor.type | fail "inductive_shape" "missing constructor type"
        let ctorType ← lower ctorScope (← ofDecode (decode matchers file [] rawType))
        let (uniformCount, bound) ← constructorBoundsMutual families i numParams ctorType
        uniform := min uniform uniformCount
        bounds := mkLevelMax bounds bound
        flatCtorTypes := flatCtorTypes.push ctorType
    for rLvl in resultLevels do
      if rLvl.isMVar then
        for ctorType in flatCtorTypes do
          bounds ← forallTelescope ctorType fun binders _ => do
            let mut bound := bounds
            for param in binders.extract uniform numParams do
              bound := mkLevelMax bound (← getLevel (← inferType param))
            return bound
        unless ← isLevelDefEq rLvl bounds do fail "level_unsat" "inductive result sort"
    let (params, terms, equations) ← closeLevels (famTypes ++ flatCtorTypes) #[]
    let targetFamilies := items.map fun (ind, _, _) =>
      mkConst (Spelling.target file ind.name) (params.map Level.param)
    let mut offset := items.size
    let mut indTypes : List InductiveType := []
    for i in [:items.size] do
      let (ind, _, ctors) := items[i]!
      let indName := Spelling.target file ind.name
      let mut builtCtors : List Constructor := []
      for j in [:ctors.size] do
        let cTerm := terms[offset + j]!.replaceFVars families targetFamilies
        builtCtors := builtCtors ++ [{ name := Spelling.target file ctors[j]!.name, type := cTerm }]
      offset := offset + ctors.size
      indTypes := indTypes ++ [{ name := indName, type := terms[i]!, ctors := builtCtors }]
    let decl := .inductDecl params uniform indTypes false
    return { decl, isTheorem := false, levelSpecialized := equations, headUnfolded := ← unfolded.get }

end Rsx.FromDedukti.CoqE1
