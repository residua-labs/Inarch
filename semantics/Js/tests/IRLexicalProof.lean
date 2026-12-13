import EsmetaIR.Proofs.Lexical
import Lean

open EsmetaIR

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (production : String) (operand : Expr),
    evalExpr program (fuel + 1) state (.lexical production operand) =
      (evalExpr program fuel state operand).bind (fun
        | (.str text, next) =>
          let id : AstNodeId := { origin := "runtime-ast", index := next.nextAstNode }
          .ok (.ast (.lexical production text (some id)), { next with nextAstNode := next.nextAstNode + 1 })
        | _ => .error (.typeMismatch "ELexical expects String")) :=
  Proofs.evalELexical

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalELexical
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ELexical"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ELexical {name}"

def main : IO Unit := do
  let state := { IrState.empty with heap := dynamicHeapOf [(0, .list [.str "seed"])], nextAddr := 1 }
  let probes := [
    ("empty", "IdentifierName", Expr.str ""),
    ("unicode", "StringLiteral", Expr.str "π😀"),
    ("operand", "NumericLiteral", Expr.trim (.str " 12") true)]
  for (label, production, operand) in probes do
    let .ok (.ast (.lexical name text (some id)), next) :=
      evalExpr Program.empty 4 state (.lexical production operand)
      | throw (IO.userError s!"ELexical refused {label}")
    unless id == { origin := "runtime-ast", index := state.nextAstNode }
        && next.nextAstNode == state.nextAstNode + 1 do
      throw (IO.userError "ELexical returned an incorrect AST identity")
    let some (.list [.str "seed"]) := next.lookupHeap 0
      | throw (IO.userError "ELexical changed the seed cell")
    unless next.nextAddr == state.nextAddr do
      throw (IO.userError "ELexical allocated a heap cell")
    let encoded := String.intercalate "," (text.toList.map (toString ∘ Char.toNat))
    IO.println s!"ELexical\t{label}\t{name}\t{encoded}"
  match evalExpr (error := EvalError) Program.empty 2 state (.lexical "IdentifierName" .null) with
  | .error (.typeMismatch "ELexical expects String") => IO.println "ELexical\tno-string"
  | _ => throw (IO.userError "ELexical did not refuse null")
  match evalExpr (error := EvalError) Program.empty 2 state (.lexical "IdentifierName" (.yet "lexical operand fault")) with
  | .error (.unsupportedConstructor "EYet:lexical operand fault") =>
    IO.println "ELexical\tfault\tlexical operand fault"
  | _ => throw (IO.userError "ELexical did not preserve the operand fault")
