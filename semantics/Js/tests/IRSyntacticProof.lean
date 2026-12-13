import EsmetaIR.Proofs.Syntactic
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState) (name : String)
    (params : List Bool) (rhs : Nat) (children : List (Option Expr)) :
    evalExpr program (fuel + 1) state (.syntactic name params rhs children) =
      (Proofs.syntacticChildren program fuel children state).map (fun (slots, final) =>
        let id : AstNodeId := { origin := "runtime-ast", index := final.nextAstNode }
        (.ast (.syntactic name params rhs slots none (some id)),
          { final with nextAstNode := final.nextAstNode + 1 })) :=
  Proofs.evalESyntactic program fuel state name params rhs children

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalESyntactic
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ESyntactic"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ESyntactic {name}"

private partial def encodeAst : AstValue → String
  | .lexical name text _ => s!"{name}[{text}]"
  | .syntactic name args rhs slots _ _ =>
    let params := String.intercalate "," (args.map toString)
    let children := String.intercalate "," (slots.map (fun
      | none => "_"
      | some child => encodeAst child))
    s!"{name}[{params}]#{rhs}({children})"

def main : IO Unit := do
  let state := { IrState.empty with heap := dynamicHeapOf [(0, .list [.str "seed"])], nextAddr := 1 }
  let identifier := Expr.lexical "IdentifierName" (.str "x")
  let literal := Expr.lexical "NumericLiteral" (.str "7")
  let nested := Expr.syntactic "Identifier" [false] 0 [some identifier, none]
  let fault := Expr.yet "first syntactic fault"
  let tailFault := Expr.yet "last syntactic fault"
  let probes := [
    ("empty", Expr.syntactic "Script" [false] 0 []),
    ("slots", Expr.syntactic "Expression" [true, false] 2 [none, some nested, some literal, none]),
    ("no-ast", Expr.syntactic "Expression" [] 0 [some .null, some tailFault]),
    ("first-fault", Expr.syntactic "Expression" [] 0 [some fault, some tailFault]),
    ("last-fault", Expr.syntactic "Expression" [] 0 [some identifier, none, some tailFault])]
  for (label, expression) in probes do
    let encoded ← match evalExpr (error := EvalError) Program.empty 16 state expression with
      | .ok (.ast result, next) =>
        let some (.list [.str "seed"]) := next.lookupHeap 0
          | throw (IO.userError "ESyntactic changed the seed cell")
        unless next.nextAddr == state.nextAddr do
          throw (IO.userError "ESyntactic allocated a heap cell")
        pure (encodeAst result)
      | .error (.typeMismatch "ESyntactic child expects AST") => pure "no-ast"
      | .error (.unsupportedConstructor msg) =>
        if msg.startsWith "EYet:" then pure (msg.drop 5)
        else throw (IO.userError s!"ESyntactic unexpected refusal {msg}")
      | _ => throw (IO.userError s!"ESyntactic unexpected outcome for {label}")
    IO.println s!"ESyntactic\t{label}\t{encoded}"
