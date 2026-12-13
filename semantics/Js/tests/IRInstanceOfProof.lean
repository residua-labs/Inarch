import EsmetaIR.Proofs.InstanceOf
import Lean

open EsmetaIR

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (base target : Expr),
    evalExpr program (fuel + 1) state (.instanceOf base target) =
      (evalExpr program fuel state base).bind (fun (value, next) =>
        (evalExpr program fuel next target).map (fun (symbol, final) =>
          (.bool (Proofs.matchesProduction value symbol), final))) :=
  Proofs.evalEInstanceOf

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalEInstanceOf
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.EInstanceOf"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.EInstanceOf {name}"

def main : IO Unit := do
  let lexical := Expr.lexical "IdentifierName" (.str "x")
  let syntactic := Expr.syntactic "Identifier" [false] 0 [some lexical]
  let wildcard := Expr.grammarSymbol "" [true]
  let identifier := Expr.grammarSymbol "Identifier" [true]
  let name := Expr.grammarSymbol "IdentifierName" [true]
  let probes := [
    ("syntactic-wildcard", syntactic, wildcard),
    ("syntactic-name", syntactic, identifier),
    ("child-name", syntactic, name),
    ("lexical-name", lexical, name),
    ("lexical-wildcard", lexical, wildcard),
    ("lexical-other", lexical, identifier),
    ("non-symbol", lexical, .str "IdentifierName"),
    ("non-ast", .str "IdentifierName", name),
    ("base-fault", .yet "instance base fault", .yet "instance target fault"),
    ("target-fault", .null, .yet "instance target fault")]
  for (label, base, target) in probes do
    match evalExpr (error := EvalError) Program.empty 8 IrState.empty (.instanceOf base target) with
    | .ok (.bool value, final) =>
      unless final.nextAddr == 0 do throw (IO.userError "EInstanceOf allocated a heap cell")
      IO.println s!"EInstanceOf\t{label}\t{value}"
    | .error (.unsupportedConstructor message) =>
      let some reason := message.dropPrefix? "EYet:"
        | throw (IO.userError "EInstanceOf returned an unexpected refusal")
      IO.println s!"EInstanceOf\t{label}\t{reason}"
    | _ => throw (IO.userError s!"EInstanceOf returned an unexpected result for {label}")
