import EsmetaIR.Machine

namespace EsmetaIR.Proofs

private inductive SdoCallOperands where
  | lexical (value : Value) (state : IrState)
  | syntactic (function : Func) (receiver : AstValue) (arguments : List Value) (state : IrState)

/-- Lexical dispatch does not evaluate arguments. Syntactic lookup selects the
receiver and callee before argument evaluation. -/
private def sdoCallOperands (program : Program) (fuel : Nat) (state : IrState)
    (base : Expr) (method : String) (arguments : List Expr) : Except EvalError SdoCallOperands := do
  let (receiver, afterBase) ← evalExpr program fuel state base
  match receiver with
  | .ast (.lexical name text _) =>
    let (value, final) ← evalLexicalSdo program afterBase name method text
    return .lexical value final
  | .ast ast => do
    let some (resolved, function) ← resolveSdo program method ast
      | throw .invalidField
    let (values, final) ← evalExprList program fuel afterBase arguments
    return .syntactic function resolved values final
  | _ => throw (.typeMismatch "ISdoCall expects AST base")

theorem evalISdoCall (program : Program) (fuel : Nat) (state : IrState) (lhs : Var)
    (base : Expr) (method : String) (arguments : List Expr) :
    evalInst program (fuel + 1) state (.sdoCall lhs base method arguments) = (do
      match ← sdoCallOperands program fuel state base method arguments with
      | .lexical value final => pure (assignVarValue final lhs value, .normal)
      | .syntactic function receiver values final =>
        invokeFunction program fuel final function [] (.ast receiver :: values) lhs) := by
  rw [evalInst]
  simp only [sdoCallOperands]
  cases evalExpr program fuel state base with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨receiver, afterBase⟩
    cases receiver <;> try rfl
    case ast ast =>
      cases ast with
      | lexical name text _ =>
        simp only [bind, Except.bind, pure, Except.pure]
        cases evalLexicalSdo program afterBase name method text <;> rfl
      | syntactic =>
        rename_i name flags rhs children source id
        simp only [bind, Except.bind, pure, Except.pure]
        cases resolveSdo program method (.syntactic name flags rhs children source id) with
        | error => rfl
        | ok result =>
          cases result with
          | none => rfl
          | some resolved =>
            rcases resolved with ⟨ast, function⟩
            cases evalExprList program fuel afterBase arguments <;> rfl

private def returnLexical (machine : MachineState) (lhs : Var) (tail : List Inst)
    (value : Value) (final : IrState) : Except EvalError MachineState := do
  let updated ← machine.absorbCurrentContext final
  let some context := updated.currentContext
    | throw (.infrastructureFailure s!"missing current context {updated.currentContextId}")
  let resumed := { context with control := tail }
  match lhs with
  | .global name => pure { updated with
      globals := insertBy updated.globals name value
      contexts := updated.contexts.insert updated.currentContextId resumed }
  | _ => pure (updated.updateContext updated.currentContextId (assignVarContext resumed lhs value))

/-- The machine advances the current control after a lexical result. Syntactic
dispatch pushes a frame and passes the resolved receiver before the arguments. -/
theorem stepISdoCall (program : Program) (fuel : Nat) (machine : MachineState)
    (context : ExecContext) (lhs : Var) (base : Expr) (method : String)
    (arguments : List Expr) (tail : List Inst)
    (current : machine.currentContext = some context)
    (control : context.control = .sdoCall lhs base method arguments :: tail) :
    stepMachine program fuel machine = (do
      match ← sdoCallOperands program fuel (machine.toIrState context) base method arguments with
      | .lexical value final => (returnLexical machine lhs tail value final).map some
      | .syntactic function receiver values final =>
        let updated ← machine.absorbCurrentContext final
        (pushMachineCall updated function [] (.ast receiver :: values) lhs).map some) := by
  simp only [stepMachine, current, control, sdoCallOperands]
  cases evalExpr program fuel (machine.toIrState context) base with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨receiver, afterBase⟩
    cases receiver <;> try rfl
    case ast ast =>
      cases ast with
      | lexical name text _ =>
        simp only [bind, Except.bind, pure, Except.pure]
        cases evalLexicalSdo program afterBase name method text with
        | error => rfl
        | ok pair =>
          rcases pair with ⟨value, final⟩
          simp only [Prod.fst, Prod.snd, returnLexical, bind, Except.bind, pure, Except.pure]
          cases machine.absorbCurrentContext final with
          | error => rfl
          | ok updated =>
            simp only [Except.map]
            cases updated.currentContext <;> cases lhs <;> rfl
      | syntactic =>
        rename_i name flags rhs children source id
        simp only [bind, Except.bind, pure, Except.pure]
        cases resolveSdo program method (.syntactic name flags rhs children source id) with
        | error => rfl
        | ok result =>
          cases result with
          | none => rfl
          | some resolved =>
            rcases resolved with ⟨ast, function⟩
            cases evalExprList program fuel afterBase arguments with
            | error => rfl
            | ok pair =>
              rcases pair with ⟨values, final⟩
              simp only [Prod.fst, Prod.snd]
              cases machine.absorbCurrentContext final with
              | error => rfl
              | ok updated => cases pushMachineCall updated function [] (.ast ast :: values) lhs <;> rfl

end EsmetaIR.Proofs
