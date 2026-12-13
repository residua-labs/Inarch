import EsmetaIR.Proofs.Size
import Lean

open EsmetaIR

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (operand : Expr),
    evalExpr program (fuel + 1) state (.sizeOf operand) =
      (evalExpr program fuel state operand).bind (fun (value, next) =>
        (Proofs.sizeTransition next value).map (fun size => (Value.math size, next))) :=
  Proofs.evalESizeOf

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalESizeOf
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ESizeOf"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ESizeOf {name}"

private def sizeCase (state : IrState) (name : String) (operand : Expr) : IO Unit := do
  let result ← match evalExpr (error := EvalError) Program.empty 16 state (.sizeOf operand) with
    | .ok (.math n, next) =>
      unless (next.lookupLocal "marker").any (scalarValueEq (.bool true)) do
        throw (IO.userError "ESizeOf changed an existing local")
      returnValue n next
    | .ok _ => throw (IO.userError "ESizeOf returned a non-Math value")
    | .error (.typeMismatch "ESizeOf expects sized value") => pure "invalid-size"
    | .error (.infrastructureFailure "dangling address 99") => pure "unknown-address"
    | .error e => throw (IO.userError s!"unexpected ESizeOf refusal: {repr e}")
  IO.println s!"ESizeOf\t{name}\t{result}"
where
  returnValue (n : MathNumber) (next : IrState) : IO String := do
    let allocs := next.nextAddr - state.nextAddr
    if allocs != 0 then
      match next.lookupHeap state.nextAddr with
      | some (.list _) => pure ()
      | _ => throw (IO.userError "ESizeOf lost the operand list")
    pure s!"Math:{n.num}/{n.den}:{allocs}"

def main : IO Unit := do
  let state := { IrState.empty with
    locals := [("marker", .bool true), ("unpaired", .strUtf16 [0xd800, 0x61]),
      ("namedList", .namedAddr "sizeList"),
      ("namedYet", .namedAddr "sizeYet"), ("map", .addr 0), ("record", .addr 1),
      ("missing", .addr 99)]
    heap := dynamicHeapOf [(0, .map [(.str "x", .bool false)]), (1, .record "Record" [("x", .bool false)])]
    namedHeap := namedHeapOf [("sizeList", .list [.undef]), ("sizeYet", .yet "List" "size probe")]
    nextAddr := 2 }
  let localRef := fun name => Expr.ref (.var (.name name))
  let lexical := Expr.lexical "IdentifierName" (.str "xyz")
  let cases := [
    ("empty-string", Expr.str ""), ("bmp-string", .str "xé"), ("astral-string", .str "a😀"),
    ("unpaired-string", localRef "unpaired"),
    ("lexical", lexical), ("syntactic", .syntactic "X" [] 0 [none, some lexical, none]),
    ("empty-list", .list []), ("list", .list [.undef, .bool false]), ("named-list", localRef "namedList"),
    ("map", localRef "map"), ("record", localRef "record"), ("named-yet", localRef "namedYet"),
    ("missing", localRef "missing"), ("null", .null)]
  for (name, operand) in cases do
    sizeCase state name operand
