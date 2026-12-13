import EsmetaIR.Proofs.TypeOf
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalExpr program (fuel + 1) state (.typeOf operand) =
      (evalExpr program fuel state operand).bind (fun (value, next) =>
        (Proofs.reflectedType next value).map (fun name => (.str name, next))) :=
  Proofs.evalETypeOf program fuel state operand

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalETypeOf
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ETypeOf"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ETypeOf {name}"

def main : IO Unit := do
  let localExpr (name : String) := Expr.ref (.var (.name name))
  let ty : IrType := .surface "String"
  let state := { IrState.empty with
    locals := [("named-symbol", .namedAddr "symbol"), ("heap-refusal", .namedAddr "yet"),
      ("missing-dynamic", .addr 999), ("missing-named", .namedAddr "missing")]
    namedHeap := namedHeapOf [("symbol", .record "Symbol" []), ("yet", .yet "Record" "type reflection heap fault")] }
  let probes := [
    ("number", Expr.number (0.0 / 0.0)),
    ("bigint", Expr.bigint 7),
    ("string", Expr.str "x"),
    ("boolean", Expr.bool false),
    ("undefined", Expr.undef),
    ("null", Expr.null),
    ("math", Expr.math (MathNumber.ofInt 4)),
    ("infinity", Expr.infinity true),
    ("enum", Expr.enum "empty"),
    ("code-unit", Expr.codeUnit 65),
    ("grammar", Expr.grammarSymbol "Identifier" [false]),
    ("ast", Expr.lexical "IdentifierName" (.str "x")),
    ("list", Expr.list []),
    ("map", Expr.map ty ty []),
    ("completion", Expr.record "CompletionRecord" []),
    ("object", Expr.record "Object" []),
    ("object-subtype", Expr.record "Int8Array" []),
    ("symbol-wrapper", Expr.record "SymbolObject" []),
    ("symbol", Expr.record "Symbol" []),
    ("named-symbol", localExpr "named-symbol"),
    ("heap-refusal", localExpr "heap-refusal"),
    ("missing-dynamic", localExpr "missing-dynamic"),
    ("missing-named", localExpr "missing-named"),
    ("operand-refusal", Expr.yet "type reflection operand fault")]
  for (label, operand) in probes do
    let result ← match evalExpr (error := EvalError) Program.empty 16 state (.typeOf operand) with
      | .ok (.str kind, next) => pure s!"{kind}:{next.nextAddr - state.nextAddr}"
      | .error (.unsupportedConstructor "YetObj:type reflection heap fault") =>
        pure "feature/type reflection heap fault"
      | .error (.unsupportedConstructor "EYet:type reflection operand fault") =>
        pure "metalanguage/type reflection operand fault"
      | .error (.infrastructureFailure "ETypeOf.dangling-heap-address") => pure "unknown-address"
      | _ => throw (IO.userError s!"ETypeOf unexpected outcome for {label}")
    IO.println s!"ETypeOf\t{label}\t{result}"
