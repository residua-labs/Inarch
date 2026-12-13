-- provenance: CoqE1/Driver.lean and batch/ByteReader.lean via import
import CoqTranslation
import NestedImage
import TargetRecord

namespace Rsx.FromDedukti.CoqE1

open Lean

private def cell (s : String) : String :=
  s.replace "\t" " " |>.replace "\n" " " |>.replace "\r" " "

private def tsv (cells : List String) : String := "\t".intercalate (cells.map cell)

private def inventoryHeader : String := "row\tmodule\tdeclaration\tbytes\tdeclaration_q\ttarget"

private def translationHeader : String :=
  "row\tmodule\tdeclaration\tbytes\tus_lower\tstatus\tclass\ttarget_or_detail\tdeclaration_q\ttarget"

private def targetsHeader : String := "row\tcandidate_target\ttarget_q"

private def byteList (raw : ByteArray) : List Int :=
  raw.toList.map fun b => Int.ofNat b.toNat

private def layerRawQ (raw : ByteArray) : String :=
  let placed := Lib.Trellis.Store.putLegacyText
    (Lib.Trellis.Store.seamNew 2147483648) (byteList raw)
  if placed.residue == "" then placed.qText else "q_invalid"

private def invCells (file : String) (row : Nat) (name : String) (raw : ByteArray) :
    List String :=
  [toString row, file, name, toString raw.size, layerRawQ raw,
    toString (Spelling.target file name)]

private def scanInventory (file : String) (raw : ByteArray)
    (emit : List String → IO Unit) : IO Unit := do
  let (normalized, spans) := patternBytes raw
  let mut row := 0
  for (start, stop) in spans do
    match Batch.declarationName (normalized.extract start stop) with
    | .error msg => throw (IO.userError s!"{file} at byte {start}: {msg}")
    | .ok none => pure ()
    | .ok (some name) =>
      row := row + 1
      emit (invCells file row name (raw.extract start stop))

private structure BodySpan where
  root : System.FilePath
  home : String
  start : Nat
  length : Nat

private def moduleName (stem : String) : Name := .str `CoqTable stem

private def snapshotPath (dest : System.FilePath) (stem : String) : System.FilePath :=
  dest / "CoqTable" / (stem ++ ".olean")

private def readImports (dest : System.FilePath) (deps : List String) :
    IO (Matches × Std.HashMap Name BodySpan) := do
  let mut shapes : Matches := {}
  let mut bodies : Std.HashMap Name BodySpan := {}
  for dep in deps do
    if ← (dest / dep / ".building").pathExists then
      throw (IO.userError s!"incomplete dependency publication in {dep}")
    for row in ← IO.FS.lines (dest / dep / "matchers.tsv") do
      let [name, encoded] := row.splitOn "\t"
        | throw (IO.userError s!"malformed matcher index in {dep}")
      let shape ← IO.ofExcept (Json.parse encoded >>= fromJson? (α := MatchShape))
      shapes := shapes.insert (dep ++ "." ++ name) shape
    for row in ← IO.FS.lines (dest / dep / "bodies.tsv") do
      let [name, start, length] := row.splitOn "\t"
        | throw (IO.userError s!"malformed transparent body index in {dep}")
      let some start := start.toNat? | throw (IO.userError s!"malformed offset in {dep}")
      let some length := length.toNat? | throw (IO.userError s!"malformed length in {dep}")
      bodies := bodies.insert (Spelling.target dep name) { root := dest, home := dep, start, length }
  return (shapes, bodies)

/-- Load source syntax lazily at the one retry site. The imported environment
contributes the target type and the module's checkable proof prefix. -/
private def loadBody (span : BodySpan) : IO (Option (String × Term)) := do
  let path := span.root / span.home / "transparent.dk"
  let file ← IO.FS.Handle.mk path .read
  let mut skip := span.start
  while skip > 0 do
    let chunk ← file.read (min skip (1024 * 1024)).toUSize
    if chunk.isEmpty then throw (IO.userError s!"truncated body pack in {span.home}")
    skip := skip - chunk.size
  let command ← file.read span.length.toUSize
  if command.size != span.length then
    throw (IO.userError s!"truncated transparent body in {span.home} at {span.start}")
  let (bytes, _) := patternBytes command
  match (← IO.ofExcept (Batch.readBytes bytes)) with
  | #[.decl _ false _ (some body)] => return some (span.home, body)
  | _ => throw (IO.userError s!"missing transparent body in {span.home} at {span.start}")

private def dumpStream (path : System.FilePath) (env : Environment) (roots : Array Name) :
    IO Unit := do
  IO.FS.withFile path .write fun file => do
    IO.withStdout (.ofHandle file) do
      let state : State := {
        visitedNames := Std.HashMap.emptyWithCapacity 512 |>.insert .anonymous 0
        visitedExprs := Std.HashMap.emptyWithCapacity 4096
        noMDataExprs := Std.HashMap.emptyWithCapacity 512
      }
      StateT.run' (s := state) <| ReaderT.run (r := { env }) (show M Unit from do
        initState env
        dumpMetadata
        for name in roots do dumpConstant name
        for name in roots do
          unless (← get).visitedConstants.contains name do
            throw (IO.userError s!"translation candidate missing from stream: {name}"))
    file.flush

private def unquoteNamePart (s : String) : String :=
  let cs := s.toList
  if cs.head? == some '«' && cs.getLast? == some '»' && cs.length >= 2 then
    String.ofList cs.tail.dropLast
  else s

private def parseDotName (s : String) : Name :=
  (s.splitOn ".").foldl (fun pre seg => Name.str pre (unquoteNamePart seg)) .anonymous

private structure PrevTranslationRow where
  sourceName : String
  us : String
  status : String
  cls : String
  targetOrDetail : String
  declQ : String

private def readRowLines (path : System.FilePath) : IO (Std.HashMap Nat (Array String)) := do
  unless ← path.pathExists do return {}
  let lines ← IO.FS.lines path
  let mut out : Std.HashMap Nat (Array String) := {}
  for line in lines.drop 1 do
    if line.isEmpty then continue
    let rStr := (line.splitOn "\t").head!
    let some r := rStr.toNat?
      | throw (IO.userError s!"malformed row index in {path}: {line}")
    out := out.insert r ((out[r]?.getD #[]).push line)
  return out

private def readPrevTranslation (path : System.FilePath) :
    IO (Std.HashMap Nat PrevTranslationRow) := do
  let lines ← IO.FS.lines path
  let mut out : Std.HashMap Nat PrevTranslationRow := {}
  for line in lines.drop 1 do
    if line.isEmpty then continue
    let cells := line.splitOn "\t"
    let [rStr, _, sourceName, _, us, status, cls, targetOrDetail, declQ, _] := cells
      | throw (IO.userError s!"malformed translation row in {path}: {line}")
    let some r := rStr.toNat?
      | throw (IO.userError s!"malformed row number in {path}: {rStr}")
    out := out.insert r { sourceName, us, status, cls, targetOrDetail, declQ }
  return out

private def readPrevTargets (path : System.FilePath) : IO (Std.HashMap Nat String) := do
  unless ← path.pathExists do return {}
  let lines ← IO.FS.lines path
  let mut out : Std.HashMap Nat String := {}
  for line in lines.drop 1 do
    if line.isEmpty then continue
    let [rStr, _, tq] := line.splitOn "\t"
      | throw (IO.userError s!"malformed target digest row in {path}: {line}")
    let some r := rStr.toNat?
      | throw (IO.userError s!"malformed target row index in {path}: {rStr}")
    out := out.insert r tq
  return out

private def readTargetRowSet (path : System.FilePath) : IO (Std.HashSet Nat) := do
  let mut out : Std.HashSet Nat := {}
  for line in ← IO.FS.lines path do
    let trimmed := line.trimAscii.toString
    if trimmed.isEmpty then continue
    let some r := trimmed.toNat?
      | throw (IO.userError s!"malformed target row number in {path}: {trimmed}")
    out := out.insert r
  return out

private def extractTargets (dest : System.FilePath) (stem : String) : IO Unit := do
  let dir := dest / stem
  let transPath := dir / "translation.tsv"
  unless ← transPath.pathExists do return ()
  let prevRows ← readPrevTranslation transPath
  let prev ← loadPrevModule (snapshotPath dest stem)
  let handle ← IO.FS.Handle.mk (dir / "targets.tsv.next") .write
  handle.putStrLn targetsHeader
  let mut row := 1
  while row <= prevRows.size do
    if let some pr := prevRows[row]? then
      if pr.status == "candidate" then
        let cName := parseDotName pr.targetOrDetail
        let tq ← IO.ofExcept (recordDigest (prev.constMap[·]?) cName)
        handle.putStrLn (tsv [toString row, pr.targetOrDetail, tq])
    row := row + 1
  handle.flush
  IO.FS.rename (dir / "targets.tsv.next") (dir / "targets.tsv")

private structure Delta where
  base : System.FilePath
  rows : Std.HashMap String (String × Option String)
  containers : Array Name := #[]
  verified : Option System.FilePath := none
  prior : Option System.FilePath := none
  hasBaseline : Bool := true

private def deltaName (stem : String) : Name := .str `CoqDelta stem

private def deltaPath (dest : System.FilePath) (stem : String) : System.FilePath :=
  dest / "CoqDelta" / (stem ++ ".olean")

private def translateModule (dest file : System.FilePath) (stem : String) (deps : List String)
    (incremental? : Option (System.FilePath × Std.HashSet Nat) := none)
    (delta : Option Delta := none)
    (variants : Std.HashMap String (String × String) := {}) : IO Unit := do
  let snapshot := if delta.isSome then deltaPath dest stem else snapshotPath dest stem
  let mainName := if delta.isSome then deltaName stem else moduleName stem
  if delta.isSome && (← snapshot.pathExists) then
    throw (IO.userError s!"delta is already prepared for {stem}")
  let output := dest / stem
  IO.FS.createDirAll output
  let building := output / ".building"
  if ← building.pathExists then
    throw (IO.userError s!"stale incomplete publication in {stem}")
  IO.FS.writeFile building "building\n"
  IO.FS.createDirAll (dest / if delta.isSome then "CoqDelta" else "CoqTable")
  let (importNames, importedShapes, importedBodies) ← match delta with
    | none => do
      let (shapes, bodies) ← readImports dest deps
      pure (deps.map moduleName, shapes, bodies)
    | some d => do
      let (shapes, bodies) ← readImports d.base (if d.hasBaseline then stem :: deps else deps)
      let baseline := if d.hasBaseline then [moduleName stem] else deps.map moduleName
      let (previous, newShapes, newBodies) ← match d.verified with
        | none => pure ([], {}, {})
        | some verifiedRoot => do
          let previous ← deps.filterM fun (dep : String) => do
            if ← (verifiedRoot / System.FilePath.mk dep / ("check." ++ "sha" ++ "256")).pathExists then
              (deltaPath verifiedRoot dep).pathExists
            else
              pure false
          let (shapes, bodies) ← readImports verifiedRoot previous
          pure (previous, shapes, bodies)
      let shapes := newShapes.fold (fun map name shape => map.insert name shape) shapes
      let bodies := newBodies.fold (fun map name span => map.insert name span) bodies
      pure (baseline ++ previous.map deltaName, shapes, bodies)
  let importNames := importNames.toArray.map fun name => ({ module := name } : Lean.Import)
  let mut env ← importModules (#[{ module := `Lean }] ++ importNames) {} (loadExts := true)
  let (frozenRows, frozenTargets) ← match delta with
    | some d =>
      if d.rows.toArray.any (fun (_, _, frozenQ) => frozenQ.isSome) then do
        let dir := d.base / stem
        pure (← readPrevTranslation (dir / "translation.tsv"), ← readPrevTargets (dir / "targets.tsv"))
      else pure ({}, {})
    | none => pure ({}, {})
  let previous := match incremental?, delta.bind (·.prior) with
    | some (prevDest, rows), _ => some (prevDest, snapshotPath prevDest stem, some rows)
    | none, some prevDest => some (prevDest, deltaPath prevDest stem, none)
    | none, none => none
  let (prevRows, prevTargets, prevAxioms, prevLevels, prevDeltas, prevMod, targetRows?) ←
    match previous with
    | none => pure ({}, {}, {}, {}, {}, ({} : PrevModule), none)
    | some (prevDest, prevSnapshot, targetRows) => do
      let prevDir := prevDest / stem
      let pRows ← readPrevTranslation (prevDir / "translation.tsv")
      let pTargets ← readPrevTargets (prevDir / "targets.tsv")
      let pAxioms ← readRowLines (prevDir / "axioms.tsv")
      let pLevels ← readRowLines (prevDir / "level-specialized.tsv")
      let pDeltas ← readRowLines (prevDir / "head-unfolded.tsv")
      let pMod ← loadPrevModule prevSnapshot
      pure (pRows, pTargets, pAxioms, pLevels, pDeltas, pMod, targetRows)
  let (nestedEnv, targetNames) ← NestedImage.replay env (delta.map (·.containers) |>.getD #[])
  env := nestedEnv
  if targetRows?.isSome then
    for (_, pr) in prevRows.toArray do
      if pr.status == "candidate" then
        env ← replayPrevTarget prevMod env (parseDotName pr.targetOrDetail)
  if !targetNames.isEmpty then
    let rows := targetNames.toArray.map fun (old, new) => tsv [toString old, toString new]
    let text := "\n".intercalate (rows.toList.mergeSort (· ≤ ·))
    IO.FS.writeFile (output / "nested-vocabulary.tsv") (text ++ "\n")
  let importedBodies := importedBodies.fold (init := ({} : Std.HashMap Name BodySpan))
    fun index name span => index.insert (targetNames[name]?.getD name) span
  let inventoryData ← IO.FS.readBinFile file
  let ledger ← IO.FS.Handle.mk (output / "translation.tsv") .write
  let targetsOut ← IO.FS.Handle.mk (output / "targets.tsv") .write
  let shapeIndex ← IO.FS.Handle.mk (output / "matchers.tsv") .write
  let bodyIndex ← IO.FS.Handle.mk (output / "bodies.tsv") .write
  let bodyPack ← IO.FS.Handle.mk (output / "transparent.dk") .write
  let deltas ← IO.FS.Handle.mk (output / "head-unfolded.tsv") .write
  let levels ← IO.FS.Handle.mk (output / "level-specialized.tsv") .write
  let axioms ← IO.FS.Handle.mk (output / "axioms.tsv") .write
  deltas.putStrLn "row\ttarget\ttransparent_head"
  levels.putStrLn "row\ttheorem\ttype_occurrence\ttarget_level"
  axioms.putStrLn "row\ttarget\tclosure"
  targetsOut.putStrLn targetsHeader
  ledger.putStrLn translationHeader
  let foundationOnly := (← IO.getEnv "COQ_E2B_FOUNDATION_ONLY") == some "1"
  let mut roots := #[]
  match readModule stem inventoryData with
  | .error reason =>
    if delta.isSome then
      throw (IO.userError s!"delta reader failed for {stem}: {reason}")
    scanInventory stem inventoryData fun cells =>
      ledger.putStrLn (tsv (cells.take 4 ++ ["0", "class", "module_reader", reason] ++ cells.drop 4))
  | .ok source =>
    let mut matchers := importedShapes
    for (name, info) in source.matchers.toArray do
      if let .ok shape := info then
        matchers := matchers.insert (stem ++ "." ++ name) shape
        shapeIndex.putStrLn (name ++ "\t" ++ (toJson shape).compress)
    let mut aliasMap : Std.HashMap String IncludedInductiveAlias := {}
    for ia in includedInductiveAliases source matchers do
      matchers := matchers.insert (stem ++ "." ++ ia.lhsMatcher) ia.shape
      shapeIndex.putStrLn (ia.lhsMatcher ++ "\t" ++ (toJson ia.shape).compress)
      aliasMap := aliasMap.insert ia.triggerDecl ia
    let mut bodies : TransparentBodies := {
      targetNames
      importedNames := importedBodies.toArray.foldl (fun names (name, _) => names.insert name) {}
      loadImported := fun name =>
        match importedBodies[name]? with
        | none => pure none
        | some span => loadBody span
    }
    unless variants.isEmpty do
      let vout ← IO.FS.Handle.mk (output / "variants.tsv") .write
      vout.putStrLn "row\ttheorem\tvariant\tvariant_target_q"
      let mut vrow := 0
      for declaration in source.decls do
        vrow := vrow + 1
        match variants[declaration.name]? with
        | none => continue
        | some (sq, fq) =>
        let declQ := (invCells stem vrow declaration.name declaration.encoded.toUTF8)[4]!
        unless declQ == sq do continue
        let target := Spelling.target stem declaration.name
        let some pr := prevRows[vrow]?
          | throw (IO.userError s!"missing frozen source row: {target}")
        unless pr.status == "candidate" && pr.sourceName == declaration.name &&
            pr.declQ == declQ && pr.targetOrDetail == toString target &&
            prevTargets[vrow]? == some fq do
          throw (IO.userError s!"frozen ledger mismatch: {target}")
        let cName := parseDotName pr.targetOrDetail
        env ← replayPrevTarget prevMod env cName
        let frozenTheorem : TheoremVal ← match env.find? cName with
          | some (.thmInfo v) => pure v
          | some (.defnInfo v) => pure {
              name := v.name
              levelParams := v.levelParams
              type := v.type
              value := v.value
              all := v.all
            }
          | _ => throw (IO.userError s!"missing frozen theorem: {target}")
        let actual ← IO.ofExcept (recordDigest env.find? cName)
        unless actual == fq do
          throw (IO.userError s!"frozen theorem digest mismatch: {target}")
        let (result, nextEnv) ← one env source matchers declaration bodies aliasMap
          (some frozenTheorem)
        let candidate ← match result with
          | .ok candidate => pure candidate
          | .error reason => throw (IO.userError s!"universe_variant: {reason.detail}")
        roots := (roots.push candidate.name) ++ candidate.extraRoots
        vout.putStrLn (tsv [toString vrow, declaration.name, toString candidate.name,
          ← IO.ofExcept (recordDigest nextEnv.find? candidate.name)])
        env := nextEnv
      vout.flush
    let mut row := 0
    let mut bodyOffset := 0
    let mut selected := 0
    for declaration in source.decls do
      row := row + 1
      if delta.any (fun d => !d.rows.contains declaration.name) then continue
      let cells := invCells stem row declaration.name declaration.encoded.toUTF8
      let declQ := cells[4]!
      let mut frozen := none
      if let some d := delta then
        let (q, frozenQ) := d.rows[declaration.name]!
        unless q == declQ do
          throw (IO.userError s!"source digest mismatch at {stem}.{declaration.name}")
        let target := Spelling.target stem declaration.name
        if let some expected := frozenQ then
          let some pr := frozenRows[row]?
            | throw (IO.userError s!"missing frozen source row: {target}")
          unless pr.status == "candidate" && pr.sourceName == declaration.name &&
              pr.declQ == declQ && pr.targetOrDetail == toString target &&
              frozenTargets[row]? == some expected do
            throw (IO.userError s!"frozen ledger mismatch: {target}")
          let frozenTheorem : TheoremVal ← match env.find? target with
            | some (.thmInfo v) => pure v
            | some (.defnInfo v) => pure {
                name := v.name
                levelParams := v.levelParams
                type := v.type
                value := v.value
                all := v.all
              }
            | _ => throw (IO.userError s!"missing frozen theorem: {target}")
          let actual ← IO.ofExcept (recordDigest env.find? target)
          unless actual == expected do
            throw (IO.userError s!"frozen theorem digest mismatch: {target}")
          frozen := some frozenTheorem
        else if env.contains target && !(source.constructors.contains declaration.name) then
          throw (IO.userError s!"delta selects a declaration already present: {target}")
        selected := selected + 1

      if targetRows?.isSome || prevRows.contains row then
        let some pr := prevRows[row]?
          | throw (IO.userError s!"{stem}: missing previous ledger row {row}")
        unless pr.sourceName == declaration.name &&
            (pr.declQ == declQ || (pr.status == "class" && targetRows?.any (·.contains row))) do
          throw (IO.userError s!"{stem}: declaration_q changed at row {row}")
        if pr.status == "candidate" then
          -- Frozen admitted fact: replay from previous olean without re-translating.
          let cName := parseDotName pr.targetOrDetail
          env ← replayPrevTarget prevMod env cName
          if (env.find? cName).any (·.levelParams.head?.any isCoqLevelParam) then
            if let some rawType := declaration.type then
              let .ok (tel, _) := universeTelescope rawType
                | throw (IO.userError s!"{stem}: cannot replay universe binders at row {row}")
              if let some (_, bound) := tel.bound then
                env := universeBounds.addEntry env (cName, bound)
          roots := roots.push cName
          if let some ia := aliasMap[declaration.name]? then
            let helperNames := #[Spelling.target stem ia.lhsInd] ++ ia.lhsCtors.map (Spelling.target stem)
            for hn in helperNames do
              env ← replayPrevTarget prevMod env hn
            let ctx : Core.Context := {
              fileName := stem, fileMap := default
              options := ({} : Options).setBool `Elab.async false
            }
            let (_, st, _) ← (emitIncludedAliasAbbrevs stem ia).toIO ctx { env }
            env := st.env
            for hn in helperNames do
              if env.contains hn then
                roots := roots.push hn
          let tq ← IO.ofExcept (recordDigest env.find? cName)
          if let some expectedTq := prevTargets[row]? then
            unless tq == expectedTq do
              throw (IO.userError s!"{stem}: replayed target_q mismatch at row {row}: {cName}")
          else if delta.isSome then
            throw (IO.userError s!"{stem}: missing cached target_q at row {row}: {cName}")
          if delta.isSome then roots := roots.push cName
          targetsOut.putStrLn (tsv [toString row, pr.targetOrDetail, tq])
          for l in prevAxioms[row]?.getD #[] do axioms.putStrLn l
          for l in prevLevels[row]?.getD #[] do levels.putStrLn l
          for l in prevDeltas[row]?.getD #[] do deltas.putStrLn l
          if let some (.defnInfo _) := env.find? cName then
            if !declaration.opaqueBody then
              if let some body := declaration.value then
                bodies := bodies.insert cName (stem, body)
                let bytes := (printBodyDeclaration declaration.name body).toUTF8
                bodyIndex.putStrLn (tsv [declaration.name, toString bodyOffset, toString bytes.size])
                bodyPack.write bytes
                bodyOffset := bodyOffset + bytes.size
          ledger.putStrLn (tsv (cells.take 4 ++ [pr.us, "candidate", "-", pr.targetOrDetail] ++ cells.drop 4))
          continue
        if targetRows?.any (!·.contains row) then
          -- Untouched refused row in another class: keep prior refusal untouched.
          ledger.putStrLn (tsv (cells.take 4 ++ [pr.us, "class", pr.cls, pr.targetOrDetail] ++ cells.drop 4))
          continue
      let start ← IO.monoNanosNow
      let (result, nextEnv) ← one env source matchers declaration bodies aliasMap frozen
      let elapsed := toString (((← IO.monoNanosNow) - start) / 1000)
      if foundationOnly then
        if let .ok candidate := result then
          if let some axiomName := candidate.axioms.find? (fun n => n != ``propext && n != ``Quot.sound) then
            ledger.putStrLn (tsv (cells.take 4 ++
              [elapsed, "class", "unapproved_axiom", toString axiomName] ++ cells.drop 4))
            continue
      let outcome ← match result with
      | .error reason => pure ["class", reason.cls, reason.detail]
      | .ok candidate => do
        roots := (roots.push candidate.name) ++ candidate.extraRoots
        let tq ← IO.ofExcept (recordDigest nextEnv.find? candidate.name)
        targetsOut.putStrLn (tsv [toString row, toString candidate.name, tq])
        axioms.putStrLn (tsv [toString row, toString candidate.name,
          ",".intercalate (candidate.axioms.toList.map toString)])
        if candidate.isTheorem && candidate.equations.isEmpty then
          levels.putStrLn (tsv [toString row, toString candidate.name, "-", "-"])
        for equation in candidate.equations do
          levels.putStrLn (tsv [toString row, toString candidate.name, toString equation.occurrence, equation.target])
        if candidate.transparent then
          if let some body := declaration.value then
            bodies := bodies.insert candidate.name (stem, body)
            let bytes := (printBodyDeclaration declaration.name body).toUTF8
            bodyIndex.putStrLn (tsv [declaration.name, toString bodyOffset, toString bytes.size])
            bodyPack.write bytes
            bodyOffset := bodyOffset + bytes.size
        for head in candidate.headUnfolded do
          deltas.putStrLn (tsv [toString row, toString candidate.name, toString head])
        pure ["candidate", "-", toString candidate.name]
      ledger.putStrLn (tsv (cells.take 4 ++ [elapsed] ++ outcome ++ cells.drop 4))
      env := nextEnv
    if targetRows?.isSome && row != prevRows.size then
      throw (IO.userError s!"{stem}: incremental source row count changed")
    if let some d := delta then
      unless selected == d.rows.size do
        throw (IO.userError s!"delta did not locate all {d.rows.size} rows in {stem}")
  ledger.flush
  targetsOut.flush
  bodyIndex.flush
  bodyPack.flush
  shapeIndex.flush
  deltas.flush
  levels.flush
  axioms.flush
  dumpStream (output / "candidates.ndjson") env roots
  let staged := snapshot.addExtension "next"
  writeModule (env.setMainModule mainName) staged (writeIR := false)
  IO.FS.rename staged snapshot
  let completeNext := output / "complete.next"
  IO.FS.writeFile completeNext "complete\n"
  IO.FS.rename completeNext (output / "complete")
  IO.FS.removeFile building
  -- Keep previous CompactedRegions live until after writeModule finishes.
  discard (pure prevMod.regions.size)

private def readVariantRows (path : System.FilePath) :
    IO (Std.HashMap String (String × String)) := do
  let mut rows : Std.HashMap String (String × String) := {}
  for line in ← IO.FS.lines path do
    if line.isEmpty then continue
    let (name, q, frozenQ) ← match line.splitOn "\t" with
      | [name, q, frozenQ] => pure (name, q, frozenQ)
      | _ => throw (IO.userError
          "expected theorem, source digest and frozen target digest")
    if rows.contains name then
      throw (IO.userError s!"duplicate variant row: {name}")
    rows := rows.insert name (q, frozenQ)
  return rows

private def stemOf (file : System.FilePath) : IO String :=
  match file.fileStem with
  | some stem => pure stem
  | none => throw (IO.userError s!"missing module stem: {file}")

def stdlib (args : List String) : IO Unit := do
  match args with
  | ["--inventory", file] =>
    let file := System.FilePath.mk file
    let stem ← stemOf file
    IO.println inventoryHeader
    scanInventory stem (← IO.FS.readBinFile file) (IO.println ∘ tsv)
  | ["--extract-targets", dest, stem] =>
    extractTargets (System.FilePath.mk dest) stem
  | "--incremental" :: prevDest :: dest :: file :: deps :: targetRowsFile :: extra =>
    let file := System.FilePath.mk file
    let stem ← stemOf file
    let deps := (← IO.FS.lines deps).toList.filter (!·.isEmpty)
    let targetRows ← readTargetRowSet (System.FilePath.mk targetRowsFile)
    let variants ← match extra with
      | [] => pure {}
      | [variantsFile] => readVariantRows (System.FilePath.mk variantsFile)
      | _ => throw (IO.userError
          "expected --incremental PREV DEST MODULE.dk DEPS ROWS [VARIANTS]")
    translateModule (System.FilePath.mk dest) file stem deps
      (some (System.FilePath.mk prevDest, targetRows)) (variants := variants)
  | [dest, file, deps] =>
    let file := System.FilePath.mk file
    let stem ← stemOf file
    let deps := (← IO.FS.lines deps).toList.filter (!·.isEmpty)
    translateModule dest file stem deps
  | "--delta" :: base :: dest :: file :: selection :: extra =>
    let base := System.FilePath.mk base
    let file := System.FilePath.mk file
    let stem ← stemOf file
    let (dependencyFile, extra, hasBaseline) := match extra with
      | "--new-module" :: path :: rest => (System.FilePath.mk path, rest, false)
      | rest => (base / stem / "dependencies.tsv", rest, true)
    let deps := (← IO.FS.lines dependencyFile).toList.filter (!·.isEmpty)
    let mut rows : Std.HashMap String (String × Option String) := {}
    for line in ← IO.FS.lines selection do
      let (name, q, frozenQ) ← match line.splitOn "\t" with
        | [name, q] => pure (name, q, none)
        | [name, q, frozenQ] => pure (name, q, some frozenQ)
        | _ => throw (IO.userError "expected declaration, source digest and optional frozen target digest")
      if rows.contains name then throw (IO.userError s!"duplicate delta row: {name}")
      rows := rows.insert name (q, frozenQ)
    if rows.isEmpty then throw (IO.userError "empty delta")
    let (verified, extra) := match extra with
      | "--verified" :: verifiedRoot :: rest => (some (System.FilePath.mk verifiedRoot), rest)
      | rest => (none, rest)
    let (prior, extra) := match extra with
      | "--prior" :: path :: rest => (some (System.FilePath.mk path), rest)
      | rest => (none, rest)
    if rows.toArray.any (fun (_, _, frozenQ) => frozenQ.isSome) && (!hasBaseline || prior.isSome) then
      throw (IO.userError "frozen theorem selection requires a baseline and no --prior")
    let containers ← match extra with
      | [] => pure #[]
      | ["--canonical-containers", manifest] =>
        pure ((← IO.FS.lines manifest).filter (!·.isEmpty) |>.map String.toName)
      | _ => throw (IO.userError "expected --canonical-containers MANIFEST")
    translateModule dest file stem deps none (some { base, rows, containers, verified, prior, hasBaseline })
  | _ => throw (IO.userError
      "usage: coq-stdlib DEST MODULE.dk DEPENDENCIES | --delta BASE DEST MODULE.dk ROWS [--new-module DEPS] [--verified PREFIX] [--prior PREV] [--canonical-containers MANIFEST] | --inventory MODULE.dk | --extract-targets DEST STEM | --incremental PREV DEST MODULE.dk DEPS ROWS [VARIANTS]")

end Rsx.FromDedukti.CoqE1

unsafe def main (args : List String) : IO Unit := do
  Lean.initSearchPath (← Lean.findSysroot)
  Lean.enableInitializersExecution
  Rsx.FromDedukti.CoqE1.stdlib args
