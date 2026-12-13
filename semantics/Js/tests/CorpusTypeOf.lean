-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f via import
import EsmetaIRCorpus.Chunk022
import EsmetaIRCorpus.Chunk024
import EsmetaIRCorpus.Chunk028
import EsmetaIRCorpus.Chunk029

open EsmetaIR

def fail (message : String) : IO Unit :=
  throw (IO.userError message)

def main : IO Unit := do
  let typeTags := ["Undefined", "Null", "Boolean", "Number", "String", "Symbol", "BigInt", "Object"]
  let st := typeTags.foldl (fun st tag => st.assignGlobal tag (.str tag)) IrState.empty
  let (symbol, st) := st.alloc (.record "Symbol" [("Description", .str "hello")])
  let (prototype, st) := st.alloc (.record "OrdinaryObject" [])
  let (intrinsics, st) := st.alloc (.map [(.str "%Symbol.prototype%", prototype)])
  let (realm, st) := st.alloc (.record "" [("Intrinsics", intrinsics)])
  let (context, st) := st.alloc (.record "" [("Realm", realm)])
  let (stack, st) := st.alloc (.list [context])
  let st := (st.defineLocal "sym" symbol).assignGlobal "EXECUTION_STACK" stack
  let program := Inst.seq [
    .call (.name "result") (.clo "ToObject" []) [.ref (.var (.name "sym"))],
    .let_ "wrapper" (.ref (.field (.var (.name "result")) (.str "Value"))),
    .assert (.binary .eq (.typeOf (.ref (.var (.name "wrapper")))) (.str "Object")),
    .return_ (.ref (.field (.var (.name "wrapper")) (.str "SymbolData")))
  ]
  let imported : Program := {
    funcs := [
      corpusFunc_2216, corpusFunc_2837, corpusFunc_2995, corpusFunc_2485, corpusFunc_2486,
      corpusFunc_2487, corpusFunc_2488, corpusFunc_2489, corpusFunc_2490, corpusFunc_2491,
      corpusFunc_2492, corpusFunc_2493, corpusFunc_2494, corpusFunc_2495
    ]
    grammar := []
  }
  match evalInst imported 500 st program with
  | .ok (final, .returned) =>
    unless final.returnValue.any (scalarValueEq symbol) do
      fail "ToObject changed the original symbol"
    IO.println "CORPUS TYPEOF PASS: ToObject Symbol"
  | .error err => fail s!"imported ToObject Symbol failed: {repr err}"
  | _ => fail "imported ToObject Symbol did not return"
