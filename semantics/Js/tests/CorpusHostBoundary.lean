-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f via producer
import EsmetaIRCorpus.Chunk012
import EsmetaIRCorpus.Chunk013

open EsmetaIR

def main : IO Unit := do
  let hosts := [
    corpusFunc_1295, corpusFunc_1296, corpusFunc_1297, corpusFunc_1298, corpusFunc_1299,
    corpusFunc_1300, corpusFunc_1301, corpusFunc_1302, corpusFunc_1303, corpusFunc_1304, corpusFunc_1305
  ]
  let program : Program := { funcs := hosts, grammar := [] }
  for func in hosts do
    match runMachineFunction 40 40 program func.name [] with
    | .error (.hostBoundary name) =>
      unless name == func.name do throw (IO.userError s!"wrong host boundary: {name}")
    | _ => throw (IO.userError s!"machine entered host function {func.name}")
  let fallback := corpusFunc_1301
  unless fallback.name == "HostGetImportMetaProperties" do
    throw (IO.userError "unexpected imported fallback name")
  let (arg, state) := IrState.empty.alloc (.record "ModuleRecord" [])
  let result := Var.name "result"
  match invokeFunction program 50 state fallback [] [arg] result with
  | .error (.hostBoundary "HostGetImportMetaProperties") => pure ()
  | _ => throw (IO.userError "big step entered the pinned host fallback")
  let controlCount ←
    match invokeFunction program 50 state { fallback with hostBoundary := false } [] [arg] result with
    | .ok (state, .normal) =>
      match (state.lookupLocal "result").bind (fun value =>
        match value with | .addr n => state.lookupHeap n | _ => none) with
      | some (.list entries) => pure entries.length
      | _ => throw (IO.userError "pinned fallback did not return a list")
    | _ => throw (IO.userError "unmarked fallback control did not evaluate")
  IO.println s!"HOST FUNCTION BOUNDARY PASS: {hosts.length}/{hosts.length}"
  IO.println controlCount
