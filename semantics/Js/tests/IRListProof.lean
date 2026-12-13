import EsmetaIR.Proofs.List
import Lean

open EsmetaIR

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (operands : List Expr),
    evalExpr program (fuel + 1) state (.list operands) =
      (Proofs.listOperands program fuel operands state).map (fun (values, final) =>
        (Value.addr final.nextAddr, { final with
          heap := final.heap.insert final.nextAddr (.list values), nextAddr := final.nextAddr + 1 })) :=
  Proofs.evalEList

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalEList
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.EList"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.EList {name}"

private def listItems (state : IrState) (id : Nat) : IO (List Value) := do
  let some (.list values) := state.lookupHeap id
    | throw (IO.userError "EList did not allocate a list")
  pure values

private def checkTexts (values : List Value) (expected : List String) : IO Unit := do
  unless values.length == expected.length &&
      (values.zip expected).all (fun (value, text) => scalarValueEq value (.str text)) do
    throw (IO.userError "EList changed the item order or content")

private def checkList (name : String) (operands : List Expr) (count : Nat)
    (check : IrState → List Value → IO Unit) : IO Unit := do
  let state := { IrState.empty with heap := dynamicHeapOf [(0, .list [.str "seed"])], nextAddr := 1 }
  let .ok (.addr fresh, next) := evalExpr Program.empty 20 state (.list operands)
    | throw (IO.userError s!"EList refused {name}")
  unless next.nextAddr == state.nextAddr + count && fresh + 1 == next.nextAddr do
    throw (IO.userError "EList allocated at the wrong address")
  checkTexts (← listItems next 0) ["seed"]
  check next (← listItems next fresh)
  IO.println s!"EList\t{name}\t{count}"

def main : IO Unit := do
  checkList "empty" [] 1 (fun _ values => checkTexts values [])
  checkList "literal" [.str "left", .str "right"] 1 (fun _ values => checkTexts values ["left", "right"])
  checkList "nested" [.list [.str "left"], .list [.str "right"], .str "tail"] 3 fun st values => do
    let [.addr 1, .addr 2, .str "tail"] := values
      | throw (IO.userError "EList changed left-to-right allocation order")
    checkTexts (← listItems st 1) ["left"]
    checkTexts (← listItems st 2) ["right"]
  let fault := Expr.list [.list [.str "prefix"], .yet "list element fault", .yet "suffix evaluated"]
  match evalExpr (error := EvalError) Program.empty 20 IrState.empty fault with
  | .error (.unsupportedConstructor "EYet:list element fault") =>
    IO.println "EList\tfault\tlist element fault"
  | _ => throw (IO.userError "EList did not propagate the first element fault")
