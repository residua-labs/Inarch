import EsmetaIR.Machine

namespace EsmetaIR.Proofs

/-- A call first evaluates its target. Only closures and continuations admit
argument evaluation, in source order within the target's resulting state. -/
private def callOperands (program : Program) (fuel : Nat) (state : IrState)
    (target : Expr) (arguments : List Expr) : Except EvalError (Value × List Value × IrState) := do
  let (callable, afterTarget) ← evalExpr program fuel state target
  match callable with
  | .clo .. | .cont .. =>
    let (values, afterArguments) ← evalExprList program fuel afterTarget arguments
    pure (callable, values, afterArguments)
  | _ => throw .notCallable

private def callClosure (program : Program) (fuel : Nat) (state : IrState)
    (lhs : Var) (name : String) (captureId : Nat) (values : List Value) : ExecResult :=
  match program.lookupFunc name with
  | none => .error (.missingFunction name)
  | some function =>
    match state.lookupCaptureEnv captureId with
    | none => .error (.infrastructureFailure s!"missing capture environment {captureId}")
    | some captured => invokeFunction program fuel state function captured values lhs

/-- The direct evaluator calls a closure with the environment and state
produced by the arguments. Continuation transfer requires the call machine. -/
theorem evalICall (program : Program) (fuel : Nat) (state : IrState) (lhs : Var)
    (target : Expr) (arguments : List Expr) :
    evalInst program (fuel + 1) state (.call lhs target arguments) = (do
      let (callable, values, final) ← callOperands program fuel state target arguments
      match callable with
      | .clo name captureId => callClosure program fuel final lhs name captureId values
      | .cont .. => throw (.unsupportedConstructor "ICall.continuation")
      | _ => throw .notCallable) := by
  rw [evalInst]
  simp only [evalCallable, callOperands]
  cases evalExpr program fuel state target with
  | error => rfl
  | ok evaluated =>
    rcases evaluated with ⟨callable, afterTarget⟩
    cases callable <;> try rfl
    all_goals
      simp only [bind, Except.bind, pure, Except.pure]
      cases evalExprList program fuel afterTarget arguments <;> rfl

private def dispatchCall (program : Program) (machine : MachineState) (final : IrState)
    (lhs : Var) (target : Value) (values : List Value) : Except EvalError MachineState := do
  let updated ← machine.absorbCurrentContext final
  match target with
  | .clo name captureId =>
    match program.lookupFunc name with
    | none => .error (.missingFunction name)
    | some function =>
      match final.lookupCaptureEnv captureId with
      | none => .error (.infrastructureFailure s!"missing capture environment {captureId}")
      | some captured => pushMachineCall updated function captured values lhs
  | .cont name _ captureId =>
    match program.lookupFunc name with
    | none => .error (.missingFunction name)
    | some function =>
      match lookupBy final.contEnvs captureId with
      | none => .error (.infrastructureFailure s!"missing continuation capture {captureId}")
      | some captured => invokeMachineCont updated function captured values
  | _ => throw .notCallable

/-- At a call node the machine uses the final argument state. A closure pushes a
caller frame, while a continuation installs its captured frames. -/
theorem stepICall (program : Program) (fuel : Nat) (machine : MachineState)
    (ctx : ExecContext) (lhs : Var) (target : Expr) (arguments : List Expr) (tail : List Inst)
    (context : machine.currentContext = some ctx)
    (control : ctx.control = .call lhs target arguments :: tail) :
    stepMachine program fuel machine = (do
      let (callable, values, final) ← callOperands program fuel (machine.toIrState ctx) target arguments
      let next ← dispatchCall program machine final lhs callable values
      pure (some next)) := by
  simp only [stepMachine, context, control]
  simp only [callOperands, evalCallable]
  cases evalExpr program fuel (machine.toIrState ctx) target with
  | error => rfl
  | ok evaluated =>
    rcases evaluated with ⟨callable, afterTarget⟩
    cases callable <;> try rfl
    all_goals
      simp only [bind, Except.bind, pure, Except.pure]
      cases evalExprList program fuel afterTarget arguments <;> rfl

end EsmetaIR.Proofs
