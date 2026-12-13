import EsmetaIR.Proofs.Literals
import Lean

open EsmetaIR

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (value : Bool),
    evalExpr program (fuel + 1) state (.bool value) = .ok (.bool value, state) :=
  Proofs.evalEBool

example : ∀ (program : Program) (fuel : Nat) (state : IrState),
    evalExpr program (fuel + 1) state .undef = .ok (.undef, state) :=
  Proofs.evalEUndef

example : ∀ (program : Program) (fuel : Nat) (state : IrState),
    evalExpr program (fuel + 1) state .null = .ok (.null, state) :=
  Proofs.evalENull

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (value : Int),
    evalExpr program (fuel + 1) state (.bigint value) = .ok (.bigint value, state) :=
  Proofs.evalEBigInt

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (value : Nat),
    evalExpr program (fuel + 1) state (.codeUnit value) = .ok (.codeUnit value, state) :=
  Proofs.evalECodeUnit

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (name : String),
    evalExpr program (fuel + 1) state (.enum name) = .ok (.enum name, state) :=
  Proofs.evalEEnum

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (name : String) (params : List Bool),
    evalExpr program (fuel + 1) state (.grammarSymbol name params) =
      .ok (.grammarSymbol (.mk name params), state) :=
  Proofs.evalEGrammarSymbol

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (positive : Bool),
    evalExpr program (fuel + 1) state (.infinity positive) = .ok (.infinity positive, state) :=
  Proofs.evalEInfinity

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (value : MathNumber),
    evalExpr program (fuel + 1) state (.math value) = .ok (.math value, state) :=
  Proofs.evalEMath

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (value : Float),
    evalExpr program (fuel + 1) state (.number value) = .ok (.number value, state) :=
  Proofs.evalENumber

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (value : String),
    evalExpr program (fuel + 1) state (.str value) = .ok (.str value, state) :=
  Proofs.evalEStr

run_cmd Lean.Elab.Command.liftCoreM do
  let env ← Lean.getEnv
  for (constructor, name) in [
      ("expr.EBigInt", ``Proofs.evalEBigInt),
      ("expr.EBool", ``Proofs.evalEBool),
      ("expr.ECodeUnit", ``Proofs.evalECodeUnit),
      ("expr.EEnum", ``Proofs.evalEEnum),
      ("expr.EGrammarSymbol", ``Proofs.evalEGrammarSymbol),
      ("expr.EInfinity", ``Proofs.evalEInfinity),
      ("expr.EMath", ``Proofs.evalEMath),
      ("expr.ENull", ``Proofs.evalENull),
      ("expr.ENumber", ``Proofs.evalENumber),
      ("expr.EStr", ``Proofs.evalEStr),
      ("expr.EUndef", ``Proofs.evalEUndef)] do
    let some (.thmInfo _) := env.find? name
      | throwError "expected a theorem for {constructor}"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
    Lean.logInfo m!"R15 PROOF {constructor} {name}"

def main : IO Unit := do
  let marker := Value.str "literal proof input"
  let state := { IrState.empty with
    globals := [("LITERAL_PROOF_GLOBAL", marker)]
    locals := [("literalProofLocal", marker)]
    heap := dynamicHeapOf [(0, .list [marker])]
    nextAddr := 1 }
  for (name, expr) in [
      ("EBigInt", Expr.bigint (-9007199254740993)),
      ("EBool", Expr.bool false), ("EBool", Expr.bool true),
      ("ECodeUnit", Expr.codeUnit 0), ("ECodeUnit", Expr.codeUnit 55296),
      ("ECodeUnit", Expr.codeUnit 65535), ("EEnum", Expr.enum "empty"),
      ("EGrammarSymbol", Expr.grammarSymbol "AssignmentExpression" [true, false, true]),
      ("EInfinity", Expr.infinity false), ("EInfinity", Expr.infinity true),
      ("ENull", Expr.null), ("EStr", Expr.str "a😀"), ("EUndef", Expr.undef)] do
    let result ← match evalExpr (error := EvalError) Program.empty 1 state expr with
      | .ok (.bigint value, _) => pure (toString value)
      | .ok (.bool value, _) => pure (toString value)
      | .ok (.codeUnit value, _) => pure (toString value)
      | .ok (.enum value, _) => pure value
      | .ok (.grammarSymbol (.mk production params), _) =>
        pure (production ++ ":" ++ String.intercalate "," (params.map toString))
      | .ok (.infinity value, _) => pure (toString value)
      | .ok (.null, _) => pure "null"
      | .ok (.str value, _) => pure value
      | .ok (.undef, _) => pure "undefined"
      | _ => throw (IO.userError s!"unexpected literal result for {name}")
    IO.println s!"{name}\t{result}"
