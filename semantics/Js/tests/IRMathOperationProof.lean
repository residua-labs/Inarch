import EsmetaIR.Proofs.MathOperation
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState) (op : MOp) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp op args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.mathOperationTransition program op values).map (·, next)) :=
  Proofs.evalEMathOp program fuel state op args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .acos args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .acos values).map (·, next)) :=
  Proofs.evalMathAcos program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .acosh args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.refusedUnaryMathTransition "EYet:acosh" values).map (·, next)) :=
  Proofs.evalMathAcosh program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .asin args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .asin values).map (·, next)) :=
  Proofs.evalMathAsin program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .asinh args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.refusedUnaryMathTransition "EYet:asinh" values).map (·, next)) :=
  Proofs.evalMathAsinh program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .atan args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .atan values).map (·, next)) :=
  Proofs.evalMathAtan program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .atan2 args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.atan2Transition program values).map (·, next)) :=
  Proofs.evalMathAtan2 program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .atanh args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.refusedUnaryMathTransition "EYet:atanh" values).map (·, next)) :=
  Proofs.evalMathAtanh program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .cbrt args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .cbrt values).map (·, next)) :=
  Proofs.evalMathCbrt program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .cos args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .cos values).map (·, next)) :=
  Proofs.evalMathCos program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .cosh args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .cosh values).map (·, next)) :=
  Proofs.evalMathCosh program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .exp args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .exp values).map (·, next)) :=
  Proofs.evalMathExp program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .expm1 args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .expm1 values).map (·, next)) :=
  Proofs.evalMathExpm1 program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .log args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .log values).map (·, next)) :=
  Proofs.evalMathLog program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .log10 args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .log10 values).map (·, next)) :=
  Proofs.evalMathLog10 program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .log2 args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .log2 values).map (·, next)) :=
  Proofs.evalMathLog2 program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .sin args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .sin values).map (·, next)) :=
  Proofs.evalMathSin program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .sinh args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .sinh values).map (·, next)) :=
  Proofs.evalMathSinh program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .sqrt args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .sqrt values).map (·, next)) :=
  Proofs.evalMathSqrt program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .tan args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .tan values).map (·, next)) :=
  Proofs.evalMathTan program fuel state args

example (program : Program) (fuel : Nat) (state : IrState) (args : List Expr) :
    evalExpr program (fuel + 1) state (.mathOp .tanh args) =
      (Proofs.listOperands program fuel args state).bind (fun (values, next) =>
        (Proofs.unaryMathTransition program .tanh values).map (·, next)) :=
  Proofs.evalMathTanh program fuel state args

run_cmd Lean.Elab.Command.liftCoreM do
  for (name, property) in [(``Proofs.evalEMathOp, "expr.EMathOp"), (``Proofs.evalMathAcos, "mop.Acos"),
      (``Proofs.evalMathAcosh, "mop.Acosh"),
      (``Proofs.evalMathAsin, "mop.Asin"),
      (``Proofs.evalMathAsinh, "mop.Asinh"),
      (``Proofs.evalMathAtan, "mop.Atan"),
      (``Proofs.evalMathAtan2, "mop.Atan2"),
      (``Proofs.evalMathAtanh, "mop.Atanh"),
      (``Proofs.evalMathCbrt, "mop.Cbrt"),
      (``Proofs.evalMathCos, "mop.Cos"),
      (``Proofs.evalMathCosh, "mop.Cosh"),
      (``Proofs.evalMathExp, "mop.Exp"),
      (``Proofs.evalMathExpm1, "mop.Expm1"),
      (``Proofs.evalMathLog, "mop.Log"),
      (``Proofs.evalMathLog10, "mop.Log10"),
      (``Proofs.evalMathLog2, "mop.Log2"),
      (``Proofs.evalMathSin, "mop.Sin"),
      (``Proofs.evalMathSinh, "mop.Sinh"),
      (``Proofs.evalMathSqrt, "mop.Sqrt"),
      (``Proofs.evalMathTan, "mop.Tan"),
      (``Proofs.evalMathTanh, "mop.Tanh")] do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "expected a theorem for {property}"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
    Lean.logInfo m!"R15 PROOF {property} {name}"
