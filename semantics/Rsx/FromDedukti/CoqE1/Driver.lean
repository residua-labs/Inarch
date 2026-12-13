import Axioms
import CoqE1Export
import Lean.Util.CollectAxioms

-- provenance: COQ-RSX-0 E1 via the CoqInE declaration inventory
namespace Rsx.FromDedukti.CoqE1

open Lean Meta

structure Candidate where
  name : Name
  isTheorem : Bool := false
  equations : Array LevelEquation := #[]
  axioms : Array Name := #[]
  headUnfolded : Array Name := #[]
  transparent : Bool := false
  extraRoots : Array Name := #[]

private def emitAliasAbbrev (lhsName origName : Name) : MetaM (Option Name) := do
  if (← getEnv).contains lhsName then return none
  let some ci := (← getEnv).find? origName | return none
  let params := ci.levelParams
  let decl : Declaration := .defnDecl {
    name := lhsName
    levelParams := params
    type := ci.type
    value := mkConst origName (params.map Level.param)
    hints := .abbrev
    safety := .safe
  }
  Lean.addDecl decl (forceExpose := true)
  setReducibleAttribute lhsName
  return some lhsName

def emitIncludedAliasAbbrevs (modName : String) (ia : IncludedInductiveAlias) :
    MetaM (Array Name) := do
  let mut emitted := #[]
  if let some n ← emitAliasAbbrev (Spelling.target modName ia.lhsInd)
      (Spelling.target ia.shape.home ia.shape.inductiveName) then
    emitted := emitted.push n
  for (lhsCtor, origCtor) in ia.lhsCtors.zip ia.shape.ctors do
    if let some n ← emitAliasAbbrev (Spelling.target modName lhsCtor)
        (Spelling.target ia.shape.home origCtor) then
      emitted := emitted.push n
  return emitted

private def mutualGroupRun (mod : SourceModule) (declName : String) : Array SourceDecl := Id.run do
  let some idx := mod.decls.findIdx? (·.name == declName) | return #[]
  let mut start := idx
  while start > 0 && mod.groups.contains mod.decls[start - 1]!.name do
    start := start - 1
  let mut stop := idx + 1
  while stop < mod.decls.size && mod.groups.contains mod.decls[stop]!.name do
    stop := stop + 1
  return mod.decls.extract start stop

private def translation (mod : SourceModule) (matchers : Matches) (source : SourceDecl)
    (bodies : TransparentBodies)
    (aliases : Std.HashMap String IncludedInductiveAlias := {}) : MetaM Candidate := do
  let name := Spelling.target mod.name source.name
  let result : Candidate ← if let some info := mod.matchers[source.name]? then do
    let shape ← ofDecode info
    let name := mkCasesOnName (bodies.target mod.name shape.inductiveName)
    unless (← getEnv).contains name do throwError "dependency: {name}"
    pure { name }
  else if mod.constructors.contains source.name then do
    if !(← getEnv).contains name then
      if let some fam := mod.constructorFamily[source.name]? then
        let famTarget := Spelling.target mod.name fam
        unless (← getEnv).contains famTarget do
          throwError "dependency: {famTarget}"
    let .ctorInfo _ ← getConstInfo name | throwError "inductive_shape: {name} is not a constructor"
    pure { name }
  else do
    if let some refused := mod.refusals[source.name]? then
      throwError "{refused.cls}: {refused.detail}"
    let shape ← mod.groups[source.name]?.mapM fun matcher =>
      ofDecode (mod.matchers[matcher]!)
    if shape.isSome && (← getEnv).contains name then
      let .inductInfo _ ← getConstInfo name | throwError "inductive_shape: {name}"
      pure { name }
    else do
      let mut mutualTargets : Array Name := #[]
      let lowered ← match shape with
      | none =>
        if source.value.isNone then do
          let low ← lowerAlignedAxiom matchers mod.name source bodies
          Lean.addDecl low.decl (forceExpose := true)
          pure low
        else do
          let saved ← saveState
          try
            let low ← lowerDefinition matchers mod.name source bodies
            Lean.addDecl low.decl (forceExpose := true)
            pure low
          catch firstErr =>
            if source.type.isNone then throw firstErr
            restoreState saved
            try
              let low ← lowerDefinition matchers mod.name source bodies (approxLevels := true)
              Lean.addDecl low.decl (forceExpose := true)
              pure low
            catch _ =>
              restoreState saved
              throw firstErr
      | some shape => do
        let groupRun := mutualGroupRun mod source.name
        let low ← if groupRun.size <= 1 then do
          let ctors ← shape.ctors.mapM fun ctor => do
            let some decl := mod.decls.find? (·.name == ctor)
              | throwError "inductive_shape: missing {ctor}"
            pure decl
          mutualTargets := #[name]
          lowerInductive matchers mod.name source shape ctors bodies
        else do
          if groupRun[0]!.name != source.name then
            let headTarget := Spelling.target mod.name groupRun[0]!.name
            throwError "dependency: {headTarget}"
          let items ← groupRun.mapM fun gDecl => do
            let gShape ← ofDecode (mod.matchers[mod.groups[gDecl.name]!]!)
            let gCtors ← gShape.ctors.mapM fun ctor => do
              let some cDecl := mod.decls.find? (·.name == ctor)
                | throwError "inductive_shape: missing {ctor}"
              pure cDecl
            pure (gDecl, gShape, gCtors)
          mutualTargets := groupRun.map (fun d => Spelling.target mod.name d.name)
          lowerMutualInductives matchers mod.name items bodies
        Lean.addDecl low.decl (forceExpose := true)
        pure low
      if let some bound := lowered.universeBound then
        modifyEnv (fun env => universeBounds.addEntry env (name, bound))
      if let .defnDecl dv := lowered.decl then
        if dv.hints.isAbbrev then
          setReducibleAttribute name
      let extraRoots ← match aliases[source.name]? with
        | none => pure #[]
        | some ia => emitIncludedAliasAbbrevs mod.name ia
      for indTarget in mutualTargets do
        exposeNestedRecursors indTarget
        Lean.mkCasesOn indTarget
        try
          Lean.mkBelow indTarget
          Lean.mkBRecOn indTarget
        catch _ => pure ()
      let transparent := match lowered.decl with
        | .defnDecl _ => true
        | _ => false
      pure {
        name, transparent, extraRoots
        isTheorem := lowered.isTheorem
        equations := lowered.levelSpecialized
        headUnfolded := lowered.headUnfolded
      }
  let axioms ← collectAxioms result.name
  for axiomName in axioms do
    unless axiomName == ``propext || axiomName == ``Quot.sound || axiomName == ``Classical.choice do
      throwError "unapproved_axiom: {axiomName}"
  return { result with axioms }

private def refusal (message : String) : Refusal :=
  let cls := (message.splitOn ":").head!
  if !cls.isEmpty && cls.toList.all (fun c => c.isLower || c == '_') then
    ⟨cls, message⟩
  else ⟨"kernel_or_conversion", message⟩

/-- A more polymorphic translation of a frozen theorem may be tried at an
application site after both the theorem and its old specialization check. -/
private def translateUniverseVariant (matchers : Matches) (file : String) (source : SourceDecl)
    (bodies : TransparentBodies) (frozen : TheoremVal) : MetaM Candidate := do
  let name := universeVariantName frozen.name
  let lowered ← lowerDefinition matchers file source bodies (approxLevels := true)
    (targetName := some name)
  let variant : TheoremVal ← match lowered.decl with
    | .thmDecl v => pure v
    | .defnDecl v => do
      unless lowered.isTheorem do
        throwError "universe_variant: transparent input is not a proof"
      pure {
        name := v.name
        levelParams := v.levelParams
        type := v.type
        value := v.value
        all := v.all
      }
    | _ => throwError "universe_variant: expected a proof"
  unless variant.levelParams.length > frozen.levelParams.length do
    throwError "universe_variant: no additional level parameter for {frozen.name}"
  Lean.addDecl (.thmDecl variant) (forceExpose := true)
  let reference := Expr.const name (← mkFreshLevelMVarsFor (.thmInfo variant))
  Fix.equal frozen.type (← inferType reference) "frozen specialization"
  unless ← processPostponed (mayPostpone := false) (exceptionOnFailure := true) do
    throwError "universe_variant: unsolved specialization for {frozen.name}"
  let value ← instantiateMVars reference
  if value.hasMVar then throwError "universe_variant: unassigned specialization for {frozen.name}"
  let witness := .str name "specialization"
  Lean.addDecl (.thmDecl { frozen with name := witness, value, all := [witness] }) (forceExpose := true)
  let axioms ← collectAxioms witness
  for axiomName in axioms do
    unless axiomName == ``propext || axiomName == ``Quot.sound do
      throwError "unapproved_axiom: {axiomName}"
  modifyEnv fun env => universeVariants.addEntry env frozen.name
  return {
    name, axioms, isTheorem := true, extraRoots := #[witness]
    equations := lowered.levelSpecialized, headUnfolded := lowered.headUnfolded
  }

def one (env : Environment) (mod : SourceModule) (matchers : Matches)
    (source : SourceDecl) (bodies : TransparentBodies)
    (aliases : Std.HashMap String IncludedInductiveAlias := {})
    (frozen : Option TheoremVal := none) :
    IO (Except Refusal Candidate × Environment) := do
  let bodies := { bodies with loadSource := fun name => do
    let decl ← mod.decls.find? fun decl => !decl.opaqueBody && decl.type.isSome &&
      bodies.target mod.name decl.name == name
    let body ← decl.value
    some (mod.name, body) }
  let ctx : Core.Context := {
    fileName := mod.name, fileMap := FileMap.ofString source.encoded
    maxRecDepth := 32768
    options := maxHeartbeats.set (({} : Options).setBool `Elab.async false) 3200000
  }
  try
    let run := match frozen with
      | none => translation mod matchers source bodies aliases
      | some frozenTheorem => translateUniverseVariant matchers mod.name source bodies frozenTheorem
    let (candidate, state, _) ←
      (withAtLeastMaxRecDepth 32768 run).toIO ctx { env }
    return (.ok candidate, state.env)
  catch err =>
    return (.error (refusal err.toString), env)

private def line (cells : List String) : String :=
  "\t".intercalate (cells.map fun cell => cell.replace "\t" " " |>.replace "\n" " ")

private partial def sourceReferences (file : String) (rows : Std.HashMap String Nat)
    (bound : List String) (term : Term) (refs : Std.HashSet Nat) : Std.HashSet Nat :=
  match term with
  | .type => refs
  | .name name =>
    if bound.contains name then refs else
      let full := if name.contains '.' then name else file ++ "." ++ name
      if let some row := rows[full]? then refs.insert row else refs
  | .app fn arg =>
    sourceReferences file rows bound arg (sourceReferences file rows bound fn refs)
  | .pi name domain body =>
    sourceReferences file rows (name.toList ++ bound) body
      (sourceReferences file rows bound domain refs)
  | .lam name domain body =>
    let refs := (domain.map fun t => sourceReferences file rows bound t refs).getD refs
    sourceReferences file rows (name :: bound) body refs
  | .letIn name domain value body =>
    let refs := sourceReferences file rows bound domain refs
    let refs := sourceReferences file rows bound value refs
    sourceReferences file rows (name :: bound) body refs

private def reachable (edges : Array (Std.HashSet Nat)) (roots : Array Nat) : Std.HashSet Nat := Id.run do
  let mut visited := {}
  let mut pending := roots
  while let some row := pending.back? do
    pending := pending.pop
    unless visited.contains row do
      visited := visited.insert row
      pending := pending ++ edges[row]!.toArray
  return visited

/-- Keep original row numbers in focused replays. Include the constructor
types consumed when the family row builds a kernel inductive block. -/
private def selectRows (modules : Array SourceModule) (spec : String)
    (includeDependents : Bool) : IO (Std.HashSet Nat) := do
  let mut rows : Std.HashMap String Nat := {}
  let mut count := 0
  for mod in modules do
    for decl in mod.decls do
      count := count + 1
      rows := rows.insert (mod.name ++ "." ++ decl.name) count
  let roots ← (spec.splitOn ",").toArray.mapM fun field => do
    let some row := field.toNat? | throw (IO.userError s!"Malformed source row: {field}")
    unless row > 0 && row <= count do throw (IO.userError s!"Source row out of range: {row}")
    pure row
  let mut forward : Array (Std.HashSet Nat) := #[{}]
  let mut reverse := Array.replicate (count + 1) ({} : Std.HashSet Nat)
  for mod in modules do
    for decl in mod.decls do
      let row := forward.size
      let mut refs := {}
      for term in decl.type.toList ++ decl.value.toList do
        refs := sourceReferences mod.name rows [] term refs
      if let some matcher := mod.groups[decl.name]? then
        if let some (.ok shape) := mod.matchers[matcher]? then
          for ctor in shape.ctors do
            refs := refs.insert rows[mod.name ++ "." ++ ctor]!
      forward := forward.push refs
      if includeDependents then
        for ref in refs.toArray do
          reverse := reverse.modify ref (·.insert row)
  let targets := if includeDependents then (reachable reverse roots).toArray else roots
  return reachable forward targets

/-- An oracle row comes from Coq's Eval cbv output. Export a reflexivity
proof whose type compares the translated value with those constructors. -/
private def reductionCertificate (row : String) : MetaM Name := do
  let [file, declaration, base, step, count] := row.splitOn "\t"
    | throwError "malformed computation row: {row}"
  let some count := count.toNat? | throwError "malformed constructor count: {row}"
  let name := Spelling.target file declaration
  let info ← getConstInfo name
  unless info.levelParams.isEmpty do throwError "open computation: {name}"
  let .const family levels := (← whnf info.type).getAppFn
    | throwError "computation without an inductive result: {name}"
  let .inductInfo ind ← getConstInfo family
    | throwError "computation without an inductive result: {name}"
  let baseName := Name.str family.getPrefix base
  let stepName := Name.str family.getPrefix step
  unless ind.ctors.contains baseName &&
      (if step == "-" then count == 0 else ind.ctors.contains stepName) do
    throwError "oracle constructors outside {family}: {row}"
  let expected := (List.range count).foldl
    (fun term _ => mkApp (mkConst stepName levels) term) (mkConst baseName levels)
  let type ← mkEq (mkConst name) expected
  let value ← mkEqRefl expected
  let certificate := Name.str name "coqEval"
  Lean.addDecl (.thmDecl {
    name := certificate
    levelParams := []
    type := type
    value := value
    all := [certificate]
  }) (forceExpose := true)
  return certificate

/-- The emitter leaves acceptance to the two independent kernel checkers.
Every input declaration gets a row, including constructors and matcher headers. -/
def run (dest : System.FilePath) (files : List System.FilePath) : IO Unit := do
  IO.FS.createDirAll (dest / "source")
  let ledger ← IO.FS.Handle.mk (dest / "translation.tsv") .write
  let levels ← IO.FS.Handle.mk (dest / "level-specialized.tsv") .write
  let axioms ← IO.FS.Handle.mk (dest / "axioms.tsv") .write
  let delta ← IO.FS.Handle.mk (dest / "head-unfolded.tsv") .write
  ledger.putStrLn "row\tmodule\tdeclaration\tbytes\tus_lower\tstatus\tclass\ttarget_or_detail"
  levels.putStrLn "row\ttheorem\ttype_occurrence\ttarget_level"
  axioms.putStrLn "row\ttarget\tclosure"
  delta.putStrLn "row\ttarget\ttransparent_head"
  let mut modules := #[]
  let mut matchers : Matches := {}
  let mut modAliases : Std.HashMap String (Std.HashMap String IncludedInductiveAlias) := {}
  let mut homes : Std.HashSet String := {}
  for file in files do
    let some name := file.fileStem | throw (IO.userError s!"Missing module name: {file}")
    if homes.contains name then throw (IO.userError s!"Repeated module name: {name}")
    homes := homes.insert name
    match readModule name (← IO.FS.readBinFile file) with
    | .error message => throw (IO.userError message)
    | .ok mod =>
      modules := modules.push mod
      for (matcher, info) in mod.matchers.toArray do
        if let .ok shape := info then
          matchers := matchers.insert (name ++ "." ++ matcher) shape
      let mut amap : Std.HashMap String IncludedInductiveAlias := {}
      for ia in includedInductiveAliases mod matchers do
        matchers := matchers.insert (name ++ "." ++ ia.lhsMatcher) ia.shape
        amap := amap.insert ia.triggerDecl ia
      modAliases := modAliases.insert name amap
  let selected ← (← IO.getEnv "COQ_E2A_ROOTS").mapM fun spec => do
    selectRows modules spec ((← IO.getEnv "COQ_E2A_DEPENDENTS") == some "1")
  let mut env ← importModules #[{ module := `Lean }] {} (loadExts := true)
  let mut roots := #[]
  let mut bodies : TransparentBodies := {}
  let mut row := 0
  for mod in modules do
    let amap := modAliases[mod.name]?.getD {}
    for source in mod.decls do
      row := row + 1
      if selected.any (!·.contains row) then continue
      IO.FS.writeFile (dest / "source" / s!"{row}.dkcmd") source.encoded
      let start ← IO.monoNanosNow
      let (result, next) ← one env mod matchers source bodies amap
      let us := ((← IO.monoNanosNow) - start) / 1000
      let cells := [toString row, mod.name, source.name, toString source.encoded.utf8ByteSize, toString us]
      match result with
      | .ok candidate =>
        roots := (roots.push candidate.name) ++ candidate.extraRoots
        if candidate.transparent then
          if let some body := source.value then
            bodies := bodies.insert candidate.name (mod.name, body)
        ledger.putStrLn (line (cells ++ ["candidate", "-", candidate.name.toString]))
        axioms.putStrLn (line [toString row, candidate.name.toString,
          ",".intercalate (candidate.axioms.toList.map toString)])
        for head in candidate.headUnfolded do
          delta.putStrLn (line [toString row, candidate.name.toString, toString head])
        if candidate.isTheorem && candidate.equations.isEmpty then
          levels.putStrLn (line [toString row, candidate.name.toString, "-", "-"])
        for eqn in candidate.equations do
          levels.putStrLn (line [toString row, candidate.name.toString,
            toString eqn.occurrence, eqn.target])
      | .error reason =>
        ledger.putStrLn (line (cells ++ ["class", reason.cls, reason.detail]))
      env := next
  if let some oracle ← IO.getEnv "COQ_E1_ORACLE" then
    let rows := (← IO.FS.readFile oracle).splitOn "\n" |>.filter (!·.isEmpty)
    if rows.isEmpty then throw (IO.userError "empty computation oracle")
    let computed ← IO.FS.Handle.mk (dest / "computations.tsv") .write
    computed.putStrLn "module\tdeclaration\tbase\tstep\tcount\tstatus\tcertificate_or_detail"
    for sample in rows do
      try
        let (certificate, state, _) ←
          (reductionCertificate sample).toIO { fileName := oracle, fileMap := default } { env }
        computed.putStrLn (sample ++ line ["", "candidate", certificate.toString])
        env := state.env
        roots := roots.push certificate
      catch err =>
        computed.putStrLn (sample ++ line ["", "class", err.toString])
  M.run env do
    initState env
    dumpMetadata
    for name in roots do dumpConstant name

end Rsx.FromDedukti.CoqE1

unsafe def main (args : List String) : IO Unit := do
  Lean.initSearchPath (← Lean.findSysroot)
  Lean.enableInitializersExecution
  match args with
  | dest :: (file :: files) =>
    Rsx.FromDedukti.CoqE1.run dest ((file :: files).map System.FilePath.mk)
  | _ => throw (IO.userError "usage: Driver DEST MODULE.dk [MODULE.dk ...]")
