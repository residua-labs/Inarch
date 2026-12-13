import EsmetaIR.Proofs.Variadic
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState) (operands : List Expr) :
    evalExpr program (fuel + 1) state (.variadic .min operands) =
      (Proofs.listOperands program fuel operands state).bind
        (fun (values, next) => (Proofs.minTransition values).map (·, next)) :=
  Proofs.evalVariadicMin program fuel state operands

example (program : Program) (fuel : Nat) (state : IrState) (operands : List Expr) :
    evalExpr program (fuel + 1) state (.variadic .max operands) =
      (Proofs.listOperands program fuel operands state).bind
        (fun (values, next) => (Proofs.maxTransition values).map (·, next)) :=
  Proofs.evalVariadicMax program fuel state operands

example (program : Program) (fuel : Nat) (state : IrState) (operands : List Expr) :
    evalExpr program (fuel + 1) state (.variadic .concat operands) =
      (Proofs.listOperands program fuel operands state).bind
        (fun (values, next) => (Proofs.concatTransition values).map (·, next)) :=
  Proofs.evalVariadicConcat program fuel state operands

example (program : Program) (fuel : Nat) (state : IrState) (op : VOp) (operands : List Expr) :
    evalExpr program fuel state (.variadic op operands) =
      match fuel with
      | 0 => .error .fuelExhausted
      | remaining + 1 =>
        (Proofs.listOperands program remaining operands state).bind
          (fun (values, next) => (Proofs.variadicTransition op values).map (·, next)) :=
  Proofs.evalEVariadic program fuel state op operands

run_cmd Lean.Elab.Command.liftCoreM do
  for (name, property) in [(``Proofs.evalVariadicMin, "vop.Min"), (``Proofs.evalVariadicMax, "vop.Max"),
      (``Proofs.evalVariadicConcat, "vop.Concat"), (``Proofs.evalEVariadic, "expr.EVariadic")] do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "expected a theorem for {property}"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
    Lean.logInfo m!"R15 PROOF {property} {name}"
