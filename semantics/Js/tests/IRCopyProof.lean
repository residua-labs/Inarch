import EsmetaIR.Proofs.Copy
import Lean

open EsmetaIR

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (operand : Expr),
    evalExpr program (fuel + 1) state (.copy operand) =
      (evalExpr program fuel state operand).bind (fun (value, next) => Proofs.copyTransition next value) :=
  Proofs.evalECopy

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalECopy
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ECopy"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ECopy {name}"

private def copyShape : Obj → Option String
  | .list [.addr 0] => some "alias-list"
  | .list [.bool true] => some "operand-list"
  | .record "Record" [("child", .addr 0)] => some "record"
  | .map [(.str "child", .addr 0)] => some "map"
  | .yet "List" "copy probe" => some "yet"
  | _ => none

private def copyCase (state : IrState) (name : String) (operand : Expr)
    (source : HeapAddress) (writeField : Option Expr) : IO Unit := do
  let result ← match evalExpr (error := EvalError) Program.empty 16 state (.copy operand) with
    | .ok (.addr clone, next) => do
      let some shape := (next.lookupHeap clone).bind copyShape
        | throw (IO.userError "ECopy changed object contents")
      unless (next.lookupAddress source).bind copyShape == some shape && clone + 1 == next.nextAddr &&
          clone >= state.nextAddr do
        throw (IO.userError "ECopy changed the original or reused its address")
      if let some field := writeField then
        let dest := Ref.field (.var (.name "clone")) field
        let .ok updated := assignRef Program.empty 16 (next.assignLocal "clone" (.addr clone)) dest .null
          | throw (IO.userError "ECopy result cannot be updated")
        unless (updated.lookupAddress source).bind copyShape == some shape &&
            ((updated.lookupHeap clone).bind copyShape).isNone do
          throw (IO.userError "ECopy shares the destination cell with its source")
      pure s!"{shape}:{next.nextAddr - state.nextAddr}"
    | .ok _ => throw (IO.userError "ECopy returned a non-dynamic address")
    | .error (.typeMismatch "ECopy expects address") => pure "invalid-address"
    | .error (.infrastructureFailure "dangling address 99") => pure "unknown-address"
    | .error e => throw (IO.userError s!"unexpected ECopy refusal: {repr e}")
  IO.println s!"ECopy\t{name}\t{result}"

def main : IO Unit := do
  let state := { IrState.empty with
    locals := [("record", .addr 1), ("map", .addr 2), ("list", .namedAddr "copyList"),
      ("yet", .namedAddr "copyYet"), ("missing", .addr 99)]
    heap := dynamicHeapOf [(0, .list []), (1, .record "Record" [("child", .addr 0)]),
      (2, .map [(.str "child", .addr 0)])]
    namedHeap := namedHeapOf [("copyList", .list [.addr 0]), ("copyYet", .yet "List" "copy probe")]
    nextAddr := 3 }
  let localRef := fun name => Expr.ref (.var (.name name))
  let cases : List (String × Expr × HeapAddress × Option Expr) := [
    ("record", localRef "record", .dynamic 1, some (.str "child")),
    ("map", localRef "map", .dynamic 2, some (.str "child")),
    ("list", localRef "list", .named "copyList", some (.math 0)),
    ("yet", localRef "yet", .named "copyYet", none),
    ("allocating-operand", .list [.bool true], .dynamic state.nextAddr, some (.math 0)),
    ("missing", localRef "missing", .dynamic 99, none),
    ("null", .null, .dynamic 99, none)]
  for (name, operand, source, field) in cases do
    copyCase state name operand source field
