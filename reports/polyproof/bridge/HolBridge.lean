import Level1
import Ndjson

-- provenance: shared Level1 elaboration, LayerLower conversion checks and
-- batch/Translate plus batch/Ndjson for direct R-CIC proof records.
namespace Graft.HolBridge

open Rsx.FromDedukti.Batch
open Rsx.FromDedukti.Layer (Context Rule Term SortName)
open Rsx.FromDedukti (lowerLayer lowerLayerRule)

inductive SourceEntry where
  | declaration (name : String) (isTheorem : Bool) (type : Term) (value : Option Term)
  | rewrite (context : Context) (rule : Rule)

abbrev Constants := Std.HashMap String String

private def checked : Except String α → IO α
  | .ok value => pure value
  | .error reason => throw (IO.userError reason)

private def readConstants (table : System.FilePath) : IO Constants := do
  let header :: rows := (← IO.FS.readFile table).trim.splitOn "\n"
    | throw (IO.userError s!"empty_constant_table:{table}")
  unless header == "source_constant\ttarget_constant" do
    throw (IO.userError s!"invalid_constant_table_header:{table}")
  let mut constants : Constants := {}
  for row in rows do
    let [source, target] := row.splitOn "\t"
      | throw (IO.userError s!"invalid_constant_mapping:{row}")
    if source.isEmpty || target.isEmpty || constants.contains source then
      throw (IO.userError s!"invalid_constant_mapping:{row}")
    constants := constants.insert source target
  if constants.isEmpty then throw (IO.userError s!"empty_constant_table:{table}")
  return constants

private def sourceEntries (source out : System.FilePath) : IO (Array SourceEntry) := do
  let entries ← IO.mkRef #[]
  let observe : DeduktiWeb.Level1.LayerObserver := {
    declaration := fun name isThm ty val => entries.modify (·.push (.declaration name isThm ty val))
    rewrite := fun ctx rule => entries.modify (·.push (.rewrite ctx rule))
  }
  let rc ← DeduktiWeb.Level1.runPipeline {
    libId := source.fileName.getD "hol-bridge"
    inputDir := source
    outSummary := out / "attachment.tsv"
    outRecords := out / "source-records.tsv"
    outWitnesses := some (out / "source-witnesses.tsv")
    sampleCount := 1
    profile := true
  } (some observe)
  unless rc == 0 do throw (IO.userError s!"source_attachment_refused:{rc}")
  let result ← entries.get
  IO.println s!"HOL_BRIDGE_SOURCE entries={result.size}"
  return result

private def hasFrameworkSort : Term → Bool
  | .sort _ => true
  | .bvar _ | .const _ => false
  | .app f a | .lam f a | .pi f a => hasFrameworkSort f || hasFrameworkSort a

private def targetSort : SortName → String
  | .type => "Sort _"
  | .kind => "Sort _"

private def runLean (args : Array String) : IO Unit := do
  let child ← IO.Process.spawn { cmd := "lean", args := #["-s131072"] ++ args }
  let rc ← child.wait
  unless rc == 0 do throw (IO.userError s!"lean {args}: exited {rc}")

private def exportLean (output : System.FilePath) (args : Array String) : IO Unit := do
  let child ← IO.Process.spawn {
    cmd := "sh"
    args := #["-c", "exec lean -s131072 \"$@\" >\"$0\"", output.toString] ++ args
  }
  let rc ← child.wait
  unless rc == 0 do throw (IO.userError s!"lean {args}: exited {rc}")

/-- Framework signatures are checked at the realizations' concrete universes.
The generated rule proofs use the exact open endpoints from the shared reader. -/
private def checkedPrefix (out : System.FilePath) (constants : Constants)
    (entries : Array SourceEntry) : IO System.FilePath := do
  let resolve := fun name => (constants[name]?).map ("@" ++ ·)
  let mut code := "import HolBridgeLaws\nset_option autoImplicit false\nnamespace GraftBridgeChecks\n"
  let mut signatures := 0
  let mut rules := 0
  for entry in entries do
    match entry with
    | .declaration name _ ty none =>
      let some target := constants[name]? | throw (IO.userError s!"missing_constant_realization:{name}")
      if hasFrameworkSort ty then
        let expected ← checked (lowerLayer targetSort resolve 0 ty)
        code := code ++ s!"def signature_{signatures} : {expected} := @{target}\n"
        signatures := signatures + 1
    | .declaration .. => pure ()
    | .rewrite ctx rule =>
      let proof ← checked (lowerLayerRule targetSort resolve s!"rule_{rules}" ctx rule)
      code := code ++ proof
      rules := rules + 1
  code := code ++ "end GraftBridgeChecks\n"
  let checkPath := out / "BridgeChecks.lean"
  IO.FS.writeFile checkPath code
  runLean #[s!"--root={out}", "-o", (out / "BridgeChecks.olean").toString, checkPath.toString]
  let roots := (constants.toArray.map Prod.snd).qsort (· < ·)
  IO.println s!"HOL_BRIDGE_LAWS framework_signatures={signatures} source_rewrites={rules}"
  let liexport := out / "prefix.liexport"
  let prefixPath := out / "prefix.ndjson"
  exportLean liexport (#[ "--run", "--", "proofs/rsd-proofs/LiexportMain.rsd", "--module",
    "BridgeChecks", "--prefix", "GraftBridgeChecks"] ++ roots)
  runLean #["--run", "--", "reports/rcic-diff/tools/LiexportToJson.lean",
    liexport.toString, prefixPath.toString]
  IO.println "HOL_BRIDGE_PREFIX ndjson=ok"
  return prefixPath

/-- Use the prefix's existing names and levels, then append fresh expressions. -/
private def appendPool (old : OldPool) : IO Pool := do
  let exprBase := old.exprs.fold (fun n idx _ => max n (idx + 1)) 0
  let mut pool : Pool := {
    nameBase := old.names.fold (fun n idx _ => max n idx) 0
    levelBase := old.levels.fold (fun n idx _ => max n idx) 0
    exprBase
    looseRange := Array.mkArray exprBase 0
    nodeLevel := Array.mkArray exprBase 0
  }
  for (idx, _) in old.names.toList do
    let name ← checked (old.namePath idx)
    if pool.nameId.contains name then throw (IO.userError s!"duplicate_prefix_name:{name}")
    pool := { pool with nameId := pool.nameId.insert name idx }
  for (idx, level) in old.levels.toList do
    pool := { pool with levelId := pool.levelId.insert level idx }
  return pool

private def emitRecords (prefixPath out : System.FilePath) (constants : Constants)
    (entries : Array SourceEntry) : IO Unit := do
  let old ← checked (← OldPool.load prefixPath)
  let mut pool ← appendPool old
  let mut pending := constants
  let mut mapped := constants
  let mut records : Array String := #[]
  let mut manifest := "source_constant\ttarget_constant\tsource_kind\tsource_statement_q\tsource_value_q\n"
  let mut lastTheorem : Option (Nat × Nat × Nat) := none
  let mut theorems := 0
  for entry in entries do
    let .declaration source isThm ty value := entry | continue
    if value.isNone then
      unless pending.contains source do throw (IO.userError s!"unexpected_source_constant:{source}")
      pending := pending.erase source
      if hasFrameworkSort ty then
        let name := constants[source]!
        manifest := manifest ++ s!"{source}\t{name}\tframework\t{DeduktiWeb.Level1.termQ ty}\t-\n"
        continue
    else if constants.contains source then
      throw (IO.userError s!"cannot_replace_source_definition:{source}")
    if hasFrameworkSort ty || value.any hasFrameworkSort then
      throw (IO.userError s!"framework_sort_in_proof_record:{source}")
    let resolve := fun name => (mapped[name]?).map fun target => Resolved.constRef target 0 0 0
    let (pool', tyResult) := term pool resolve 0 0 ty
    pool := pool'
    let body := value.getD (.const source)
    let (pool', valResult) := term pool resolve 0 0 body
    pool := pool'
    let (pool', tyIdx) := internE pool binderNamePath 0 (← checked tyResult)
    pool := pool'
    let (pool', valIdx) := internE pool binderNamePath 0 (← checked valResult)
    pool := pool'
    let target := s!"GraftBridgeRecord.{source}"
    let (pool', nameIdx) := pool.internName target
    pool := pool'
    if isThm then
      lastTheorem := some (records.size, tyIdx, nameIdx)
      theorems := theorems + 1
    records := records.push (if isThm then emitThm valIdx tyIdx nameIdx else emitDef valIdx tyIdx nameIdx)
    let kind := if isThm then "thm" else if value.isSome then "def" else "realization"
    let valueQ := (value.map DeduktiWeb.Level1.termQ).getD "-"
    manifest := manifest ++ s!"{source}\t{target}\t{kind}\t{DeduktiWeb.Level1.termQ ty}\t{valueQ}\n"
    mapped := mapped.insert source target
  unless pending.isEmpty do
    throw (IO.userError s!"unused_constant_mappings:{(pending.toArray.map Prod.fst).qsort (· < ·)}")
  let some (theoremIdx, tyIdx, nameIdx) := lastTheorem
    | throw (IO.userError "no_source_theorem")
  let (updatedPool, badProof) := pool.internExpr (.sort 0)
  pool := updatedPool
  let mut stream := #[emitMeta] ++ old.lines
  for i in [:pool.nameRec.size] do
    let (parent, component) := pool.nameRec[i]!
    stream := stream.push (emitNameRec parent component (pool.nameBase + i + 1))
  for i in [:pool.levels.size] do
    stream := stream.push (emitLevelRec pool.levels[i]! (pool.levelBase + i + 1))
  for i in [:pool.exprs.size] do
    stream := stream.push (emitExprRec pool.exprs[i]! (pool.exprBase + i))
  let write (name : String) (decls : Array String) : IO Unit :=
    IO.FS.writeFile (out / name) (String.intercalate "\n" (stream ++ decls).toList ++ "\n")
  write "bridge.ndjson" records
  write "bridge-bad-proof.ndjson" (records.set! theoremIdx (emitThm badProof tyIdx nameIdx))
  IO.FS.writeFile (out / "bridge-records.tsv") manifest
  IO.println s!"HOL_BRIDGE_RECORDS mapped={constants.size} target={records.size} source_theorems={theorems}"

private def requireEnv (name : String) : IO String := do
  let some value ← IO.getEnv name | throw (IO.userError s!"missing_environment:{name}")
  return value

def run : IO Unit := do
  let source : System.FilePath := ← requireEnv "GRAFT_HOL_SOURCE"
  let out : System.FilePath := ← requireEnv "GRAFT_HOL_OUT"
  let table : System.FilePath := ← requireEnv "GRAFT_HOL_CONSTANTS"
  IO.FS.createDirAll out
  let constants ← readConstants table
  let entries ← sourceEntries source out
  let prefixPath ← checkedPrefix out constants entries
  emitRecords prefixPath out constants entries

end Graft.HolBridge

#eval Graft.HolBridge.run
