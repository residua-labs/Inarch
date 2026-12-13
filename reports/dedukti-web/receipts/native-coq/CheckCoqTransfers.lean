-- provenance: DK-ALIGN-0 E3 proof objects, the E3 statement key and rsx's Lean NDJSON exporter
import GraftCoqStatementKey
import GraftCoqExport

open Lean Rsx.FromDedukti.Align.RunCoqE3
set_option autoImplicit false
set_option maxRecDepth 10000

namespace Graft.CheckCoqTransfers

structure Row where
  module : String
  index : String
  target : String
  axioms : String
  statementQ : String
  sourceQ : String
  targetQ : String
  deriving Inhabited

def Row.native (row : Row) : Name := (`CoqE3.NativeStmt).str row.target
def Row.transfer (row : Row) : Name := (`CoqE3.Transfer).str row.target

def sourceName (target : String) : Name :=
  (target.splitOn ".").foldl (fun name part =>
    let chars := part.toList
    let part := if chars.head? == some '«' && chars.getLast? == some '»' && chars.length >= 2 then
      String.ofList chars.tail.dropLast
    else part
    name.str part) .anonymous

def readRows (path : System.FilePath) : IO (Array Row) := do
  let lines ← IO.FS.lines path
  unless lines[0]? == some "module\trow\tdeclaration\ttarget\tstatus\taxioms\tstatement_q\tS'\tsource_q\ttarget_q" do
    throw (IO.userError s!"unexpected E3 table header: {path}")
  let mut rows := #[]
  for line in lines.drop 1 do
    if line.isEmpty then continue
    match line.splitOn "\t" with
    | [m, i, _, t, s, ax, q, _, sq, tq] =>
      if s == "usable" then rows := rows.push ⟨m, i, t, ax, q, sq, tq⟩
    | _ => throw (IO.userError s!"malformed E3 table row: {line}")
  return rows

def verifyRow (env : Environment) (row : Row) : IO Unit := do
  let some (.defnInfo native) := env.find? row.native |
    throw (IO.userError s!"missing native definition {row.native}")
  let some (.thmInfo transfer) := env.find? row.transfer |
    throw (IO.userError s!"missing transfer theorem {row.transfer}")
  let some source := env.find? (sourceName row.target) |
    throw (IO.userError s!"missing source judgment {row.target}")
  let .forallE _ premise conclusion _ := transfer.type |
    throw (IO.userError s!"expected an implication at {row.transfer}")
  unless native.type == mkSort .zero && native.levelParams == transfer.levelParams &&
      source.levelParams == transfer.levelParams && source.type == premise &&
      native.value == conclusion do
    throw (IO.userError s!"transfer endpoints differ at {row.transfer}")
  unless rawStoreQ (statementKey native.levelParams native.value) == row.statementQ do
    throw (IO.userError s!"native statement digest differs at {row.native}")

def exportRows (env : Environment) (rows : Array Row) (path : System.FilePath) : IO Unit := do
  let roots := rows.foldl (fun acc row => acc.push row.native |>.push row.transfer) #[]
  let state : _root_.State := {
    visitedNames := Std.HashMap.emptyWithCapacity 512 |>.insert .anonymous 0
    visitedExprs := Std.HashMap.emptyWithCapacity 4096
    noMDataExprs := Std.HashMap.emptyWithCapacity 512
  }
  IO.FS.withFile path .write fun file => do
    IO.withStdout (.ofHandle file) do
      StateT.run' (s := state) <| ReaderT.run (r := { env }) (show M Unit from do
        initState env
        dumpMetadata
        for name in roots do dumpConstant name
        for name in roots do
          unless (← get).visitedConstants.contains name do
            throw (IO.userError s!"missing stream declaration {name}"))
    file.flush

def run (args : List String) : IO Unit := do
  let [table, count, stream, checked] := args |
    throw (IO.userError "usage: CheckCoqTransfers TABLE USABLE_COUNT STREAM CHECKED_TSV")
  let rows ← readRows table
  unless count.toNat? == some rows.size && rows.size > 0 do
    throw (IO.userError s!"expected {count} usable rows, found {rows.size}")
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := `CoqE3.E3Transfers}] {} (leakEnv := true)
  let env := env.setExporting false
  let collect : CoreM (Array (Array Name)) := rows.mapM fun row => collectAxioms row.transfer
  let (axiomSets, _) ← collect.toIO {fileName := table, fileMap := default} {env}
  let mut seen : NameHashSet := {}
  let mut lines := #["module\trow\ttarget\tsource_q\ttarget_q\tstatement_q\taxioms"]
  for i in [:rows.size] do
    let row := rows[i]!
    unless !seen.contains row.transfer do
      throw (IO.userError s!"duplicate transfer root {row.transfer}")
    seen := seen.insert row.transfer
    verifyRow env row
    let axioms := axiomSets[i]!
    unless axioms.all (fun ax => ax == `propext || ax == `Quot.sound || ax == `Classical.choice) &&
        toString axioms.toList == row.axioms do
      throw (IO.userError s!"axioms differ at {row.transfer}: {axioms}")
    lines := lines.push s!"{row.module}\t{row.index}\t{row.target}\t{row.sourceQ}\t{row.targetQ}\t{row.statementQ}\t{row.axioms}"
  exportRows env rows stream
  IO.FS.writeFile checked (String.intercalate "\n" lines.toList ++ "\n")
  IO.println s!"COQ_TRANSFER_EXPORT_OK rows={rows.size} declarations={2 * rows.size}"

end Graft.CheckCoqTransfers

def main (args : List String) : IO Unit := Graft.CheckCoqTransfers.run args
