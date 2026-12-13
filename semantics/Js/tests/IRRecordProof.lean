import EsmetaIR.Proofs.Record
import Lean

open EsmetaIR

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (typeName : String)
    (fields : List (String × Expr)),
    match Proofs.recordOperands program fuel fields state with
    | .error fault => evalExpr program (fuel + 1) state (.record typeName fields) = .error fault
    | .ok (values, final) =>
      ∃ ordered, (∀ name item, (name, item) ∈ ordered ↔ lookupBy values.reverse name = some item) ∧
        evalExpr program (fuel + 1) state (.record typeName fields) =
          .ok (Value.addr final.nextAddr, { final with
            heap := final.heap.insert final.nextAddr (.record typeName ordered),
            nextAddr := final.nextAddr + 1 }) :=
  Proofs.evalERecord

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalERecord
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ERecord"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ERecord {name}"

private def checkFields (state : IrState) (id : Nat) (typeName : String)
    (fields : List (String × Value)) : IO Unit := do
  let some (.record actualType actual) := state.lookupHeap id
    | throw (IO.userError "ERecord did not allocate a record")
  unless actualType == typeName && actual.length == fields.length &&
      fields.all (fun (key, value) => (lookupBy actual key).any (scalarValueEq value)) do
    throw (IO.userError "ERecord changed field values or nominal type")

private def checkRecord (label : String) (fields : List (String × Expr)) (allocations : Nat)
    (values : List (String × Value)) (check : IrState → IO Unit := fun _ => pure ()) : IO Unit := do
  let state := { IrState.empty with heap := dynamicHeapOf [(0, .list [.str "seed"])], nextAddr := 1 }
  let .ok (.addr fresh, next) := evalExpr Program.empty 24 state (.record "CompletionRecord" fields)
    | throw (IO.userError s!"ERecord refused {label}")
  unless next.nextAddr == state.nextAddr + allocations && fresh + 1 == next.nextAddr do
    throw (IO.userError "ERecord allocated at the wrong address")
  checkFields next fresh "CompletionRecord" values
  check next
  IO.println s!"ERecord\t{label}\t{allocations}"

def main : IO Unit := do
  checkRecord "empty" [] 1 []
  checkRecord "overwrite" [("Aa", .str "before"), ("BB", .str "other"), ("Aa", .str "after")]
    1 [("Aa", .str "after"), ("BB", .str "other")]
  checkRecord "nested" [("left", .record "Object" [("foo", .str "left")]),
      ("right", .list [.str "right"])] 3 [("left", .addr 1), ("right", .addr 2)] fun state => do
    checkFields state 1 "Object" [("foo", .str "left")]
    let some (.list [.str "right"]) := state.lookupHeap 2
      | throw (IO.userError "ERecord changed allocation order")
    pure ()
  let fault := Expr.record "Object" [("prefix", .list [.str "prefix"]),
    ("first", .yet "record field fault"), ("later", .yet "suffix evaluated")]
  match evalExpr (error := EvalError) Program.empty 24 IrState.empty fault with
  | .error (.unsupportedConstructor "EYet:record field fault") =>
    IO.println "ERecord\tfault\trecord field fault"
  | _ => throw (IO.userError "ERecord did not propagate the first field fault")
