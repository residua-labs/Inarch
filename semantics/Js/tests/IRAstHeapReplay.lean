-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f via producer
import EsmetaIRCorpus.Chunk003
import EsmetaIRCorpus.Chunk011
import EsmetaIRCorpus.Chunk022
import EsmetaIRCorpus.Chunk026
import EsmetaIRCorpus.Grammar
import EsmetaIR.Machine
import Lean.Data.Json

open EsmetaIR Lean

private def sources : List (Func × String) :=
  [(corpusFunc_365, "39f2aaf8656983255ed2153e628a3a4b3f1e3ad17efb217cf6a5f92de82e0899"),
   (corpusFunc_1153, "78e8bd2cc7f6bec6a101e01ca6c30a651867a3c199e15229d1354089a1836815"),
   (corpusFunc_2674, "fc0f74a7eacac9e2c8f342d913db1a3cd8cd9e1ddbb66cf46196570ed7fd7399"),
   (corpusFunc_2216, "a140d0bc49897a9ebc09376fa5eb6e41be6f0170a7b794406ae74f84b73a78b8")]

private def program : Program := { funcs := sources.map Prod.fst, grammar := corpusGrammar }

private def trialPins : List (String × String × List Nat) :=
  [("built-ins/AggregateError/cause-property.js", "105409164ee0d6a61a21bd1ff06d6a36c9823966c184844bd68a21d494b80d51", [0, 24, 24]),
   ("language/expressions/super/prop-dot-cls-this-uninit.js", "659d534510167df3288260f15ced848e99b087ec6a23af1d7fe37f2afb5b1a5a", [1, 8, 9]),
   ("language/statements/let/cptn-value.js", "3fc487e463d52bae33bc089ceb8395d656cec56f443aa55904155a4b390d3c7d", [0, 8, 16])]

private def field [FromJson α] (json : Json) (key : String) : Except String α :=
  (json.getObjVal? key).bind fromJson?

private partial def readAst (node : Json) : Except String AstValue := do
  let tag : String ← field node "tag"
  let fields ← node.getObjVal? "fields"
  let name ← field fields "name"
  match tag with
  | "Lexical" => return .lexical name (← field fields "str") none
  | "Syntactic" =>
    let slots : List Json ← field fields "children"
    let children ← slots.mapM fun slot => do
      match (← field slot "tag" : String) with
      | "None" => pure none
      | "Some" => some <$> readAst (← slot.getObjVal? "value")
      | _ => throw "invalid AST slot"
    return .syntactic name (← field fields "args") (← field fields "rhsIdx") children none none
  | _ => throw "invalid AST node"

private partial def writeAst : AstValue → Json
  | .lexical name text _ => Json.mkObj [
      ("tag", toJson "Lexical"), ("fields", Json.mkObj [("name", toJson name), ("str", toJson text)])]
  | .syntactic name args rhsIdx children _ _ =>
    let children := children.map fun
      | none => Json.mkObj [("tag", toJson "None")]
      | some ast => Json.mkObj [("tag", toJson "Some"), ("value", writeAst ast)]
    Json.mkObj [("tag", toJson "Syntactic"), ("fields", Json.mkObj [
      ("name", toJson name), ("args", toJson args), ("rhsIdx", toJson rhsIdx), ("children", toJson children)])]

private def writeValue : Value → Except String Json
  | .ast ast => pure (Json.mkObj [("ast", writeAst ast)])
  | .enum name => pure (Json.mkObj [("enum", toJson name)])
  | .addr addr => pure (Json.mkObj [("addr", toJson addr)])
  | _ => throw "allocation value outside replay codec"

private def writeObj : Obj → Except String Json
  | .list values => do return Json.mkObj [("list", toJson (← values.mapM writeValue))]
  | .record name entries => do
    let fields ← entries.mapM fun (k, v) => do return (k, ← writeValue v)
    return Json.mkObj [("record", toJson name), ("fields", Json.mkObj fields)]
  | .map _ => throw "allocation map outside replay codec"
  | .yet _ _ => throw "opaque object outside replay codec"

private structure Row where
  fname : String
  receiver : AstValue
  nextAddr : Nat
  afterAddr : Nat
  returnedAddr : Nat
  allocated : List Json

private def readRow (json : Json) : Except String Row := do
  let fname ← field json "function"
  let receiver ← readAst (← json.getObjVal? "receiver")
  let nextAddr ← field json "nextAddr"
  let afterAddr ← field json "afterAddr"
  let returnedAddr ← field json "returnedAddr"
  let allocated ← field json "allocated"
  unless (sources.take 3).any (fun (fn, _) => fn.name == fname) do throw "target outside cohort"
  unless nextAddr ≤ returnedAddr && returnedAddr < afterAddr
      && afterAddr == nextAddr + allocated.length do
    throw "reference allocation domain"
  return ⟨fname, receiver, nextAddr, afterAddr, returnedAddr, allocated⟩

private abbrev Observe := IrState × Value
private abbrev Replay := Program → Row → Except EvalError Observe

private def bigStep : Replay := fun p row => do
  let some fn := p.lookupFunc row.fname | throw (.missingFunction row.fname)
  let (st, _) ← invokeFunction p 1000 { IrState.empty with nextAddr := row.nextAddr }
    fn [] [.ast row.receiver] (.temp 0)
  let some result := st.lookupLocal "%0" | throw .missingReturn
  return (st, result)

private def machine : Replay := fun p row => do
  let start ← initialMachine p row.fname [.ast row.receiver]
  let end_ ← runMachine 1000 1000 p { start with nextAddr := row.nextAddr }
  let some ctx := end_.currentContext | throw .missingReturn
  let some result := ctx.returnValue | throw .missingReturn
  return (end_.toIrState ctx, result)

private def check (p : Program) (replay : Replay) (row : Row) : Except String Unit := do
  let (st, result) ← (replay p row).mapError reprStr
  unless scalarValueEq result (.addr row.returnedAddr) do throw "returned address"
  unless st.globals.isEmpty && st.stdout.isEmpty do throw "ambient effects"
  unless st.nextAddr == row.afterAddr && st.heapSize == row.allocated.length do
    throw "allocation domain"
  let mut addr := row.nextAddr
  for expected in row.allocated do
    let some obj := st.lookupHeap addr | throw "missing allocation"
    unless (← writeObj obj) == expected do throw "heap contents"
    addr := addr + 1

private def changed (p : Program) (fn : Func) (body : Inst) : Program :=
  { p with funcs := p.funcs.entries.map fun f => if f.name == fn.name then { f with body := body } else f }

private def requireRefusal (label reason : String) (verdict : Except String Unit) : Except String Unit := do
  match verdict with
  | .error actual => unless actual == reason do throw s!"{label}: expected {reason}, got {actual}"
  | .ok () => throw s!"accepted mutant: {label}"

private def mutations (rows : List Row) : Except String Unit := do
  let some row := rows.find? (fun row => row.fname == corpusFunc_365.name) | throw "missing Block"
  let some declaration := rows.find? (fun row =>
    row.fname == corpusFunc_2674.name && row.allocated != [Json.mkObj [("list", Json.arr #[])]])
    | throw "missing nonempty declaration branch"
  let wrongCompletion := changed program corpusFunc_2216 (.return_
    (.record "CompletionRecord" [("Type", .enum "throw"), ("Value", .enum "empty"), ("Target", .enum "empty")]))
  let wrongBranch := changed program corpusFunc_2674 (.return_ (.list []))
  for replay in [bigStep, machine] do
    requireRefusal "changed callee completion" "heap contents" (check wrongCompletion replay row)
    requireRefusal "constant empty declaration list" "heap contents" (check wrongBranch replay declaration)
    requireRefusal "changed return address" "returned address"
      (check program replay { row with returnedAddr := row.returnedAddr + 1 })
    requireRefusal "dropped allocation" "allocation domain"
      (check program replay { row with allocated := [] })

private def counts (rows : List Row) : List (String × Nat) :=
  (sources.take 3).map fun (fn, _) => (fn.name, (rows.filter fun row => row.fname == fn.name).length)

private def run (trace : Json) : Except String (List (String × Nat)) := do
  unless (← field trace "ecma262" : String) == "0248456c758431e4bb8e5d26333ff1865123c9cd"
      && (← field trace "test262" : String) == "f2d1435644797268dca1f7988cad5a4e89ccd8d2" do
    throw "fixture pins"
  let ids ← trace.getObjVal? "functions"
  unless ids == Json.mkObj (sources.map fun (f, sha) => (f.name, toJson sha)) do
    throw "function identity"
  let trials : List Json ← field trace "trials"
  unless trials.length == trialPins.length do throw "trial count"
  let mut rows := []
  for (trial, path, sha, expected) in trials.zip trialPins do
    unless (← field trial "path" : String) == path && (← field trial "sha" : String) == sha do
      throw "source identity"
    let jsonRows : List Json ← field trial "rows"
    let callRows ← jsonRows.mapM readRow
    unless (counts callRows).map Prod.snd == expected do throw s!"call counts: {path}"
    let mut previous := 0
    for row in callRows do
      unless previous ≤ row.nextAddr do throw "nonmonotonic allocation order"
      previous := row.afterAddr
      for (name, replay) in [("big-step", bigStep), ("machine", machine)] do
        (check program replay row).mapError (fun why => s!"{path} {row.fname} #{row.nextAddr} {name}: {why}")
    rows := rows ++ callRows
  mutations rows
  let totals := counts rows
  unless totals.all (fun (_, n) => n > 0) do throw "missing differential rows"
  return totals

def main (args : List String) : IO Unit := do
  let [path] := args | throw (IO.userError "usage: IRAstHeapReplay <oracle.json>")
  let trace ← IO.FS.readFile path
  match (Json.parse trace).bind run with
  | .error reason => throw (IO.userError reason)
  | .ok results =>
    for (name, n) in results do IO.println s!"EXECUTABLE {name} big-step={n} machine={n}"
    IO.println "AST HEAP REPLAY mutants=8/8"
