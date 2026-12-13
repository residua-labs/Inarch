import EsmetaIR.Eval
import Lean

namespace EsmetaIR.Proofs

/-- ESMeta closures compare their target and capture map recursively. The evaluator
bounds traversal by the allocated environments and reports malformed references. -/
def capturedValueEquality (envs : CaptureEnvironments) : Nat → Value → Value → Except EvalError Bool
  | 0, _, _ => .error (.infrastructureFailure "bop.Eq.cyclic-capture")
  | depth + 1, .clo leftTarget leftId, .clo rightTarget rightId => do
    if leftTarget != rightTarget then return false
    let some left := envs.find? leftId | throw (.infrastructureFailure "bop.Eq.missing-capture")
    let some right := envs.find? rightId | throw (.infrastructureFailure "bop.Eq.missing-capture")
    let names := (left.map Prod.fst).eraseDups
    if names.length != (right.map Prod.fst).eraseDups.length then return false
    names.allM fun name =>
      match lookupBy left name, lookupBy right name with
      | some left, some right => capturedValueEquality envs depth left right
      | _, _ => .ok false
  | _ + 1, .clo _ _, _ | _ + 1, _, .clo _ _ => .ok false
  | _ + 1, .cont _ _ _, .cont _ _ _ => .error (.unsupportedConstructor "bop.Eq.composite-value")
  | _ + 1, left, right => .ok (scalarValueEq left right)

/-- AST operands compare by identity. Number uses the pinned boxed equality,
including equal NaN values and distinct signed zeroes. -/
def equalityTransition (state : IrState) : Value → Value → Except EvalError Value
  | left@(.clo _ _), right | left, right@(.clo _ _) =>
    (capturedValueEquality state.captureEnvs (state.captureEnvs.nextId + 1) left right).map Value.bool
  | .ast left, .ast right =>
    match left.nodeId, right.nodeId with
    | some left, some right => .ok (.bool (left == right))
    | _, _ => .error (.unsupportedConstructor "bop.Eq.ast-identity")
  | left, right =>
    if valueEqualitySupported left && valueEqualitySupported right then .ok (.bool (scalarValueEq left right))
    else .error (.unsupportedConstructor "bop.Eq.composite-value")

-- Use the evaluator's private matcher in the correspondence proof.
local macro "evaluatorClosureEq" : term =>
  pure (Lean.mkIdent (.str (.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR") "closureValueEq"))

local macro "evaluatorClosureEqZero" : term =>
  pure (Lean.mkIdent (.str (.str (.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR") "closureValueEq") "eq_1"))

local macro "evaluatorClosureEqStep" : term =>
  pure (Lean.mkIdent (.str (.str (.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR") "closureValueEq") "eq_2"))

theorem evaluatorCapturesMatch (envs : CaptureEnvironments) (depth : Nat) (left right : Value) :
    evaluatorClosureEq envs depth left right = capturedValueEquality envs depth left right := by
  induction depth generalizing left right with
  | zero => simp only [evaluatorClosureEqZero, capturedValueEquality]
  | succ depth ih =>
    cases left <;> cases right <;> try rfl
    case clo.clo leftTarget leftId rightTarget rightId =>
      simp only [evaluatorClosureEqStep, capturedValueEquality, ih, bind, Except.bind, pure, Except.pure]
      by_cases namesDiffer : (leftTarget != rightTarget) = true
      · simp only [namesDiffer, if_true]
      · simp only [namesDiffer, if_false]
        cases envs.find? leftId <;> cases envs.find? rightId <;> try rfl

private theorem allMNoNumberOracle {α : Type} (test : α → Except EvalError Bool)
    (noOracle : ∀ value request, test value ≠ .error (.numberOracle request))
    (values : List α) (request : NumberOracleRequest) :
    values.allM test ≠ .error (.numberOracle request) := by
  induction values with
  | nil => intro impossible; cases impossible
  | cons head tail ih =>
    rw [List.allM]
    cases observed : test head with
    | error error =>
      intro equal
      apply noOracle head request
      rw [observed]
      exact equal
    | ok success =>
      cases success with
      | false => intro impossible; cases impossible
      | true => exact ih

private theorem captureEqualityNoNumberOracle (envs : CaptureEnvironments)
    (depth : Nat) (left right : Value) (request : NumberOracleRequest) :
    capturedValueEquality envs depth left right ≠ .error (.numberOracle request) := by
  induction depth generalizing left right request with
  | zero => intro impossible; cases impossible
  | succ depth ih =>
    cases left <;> cases right <;> try solve | intro impossible; cases impossible
    case clo.clo =>
      rw [capturedValueEquality]
      split
      · intro impossible; cases impossible
      · split
        next left _ =>
          split
          next right _ =>
            simp only [bind, Except.bind, pure, Except.pure]
            split
            · intro impossible; cases impossible
            · apply allMNoNumberOracle
              intro key candidateRequest
              split
              · exact ih _ _ candidateRequest
              · intro impossible; cases impossible
          next => intro impossible; cases impossible
        next => intro impossible; cases impossible

set_option maxHeartbeats 1000000 in
theorem evalBinaryEq (program : Program) (fuel : Nat) (state : IrState) (left right : Expr) :
    evalExpr program (fuel + 1) state (.binary .eq left right) = (do
      let (first, next) ← evalExpr program fuel state left
      let (second, final) ← evalExpr program fuel next right
      let equal ← equalityTransition final first second
      pure (equal, final)) := by
  rw [evalExpr]
  cases evalExpr program fuel state left with
  | error => rfl
  | ok evaluated =>
    rcases evaluated with ⟨first, next⟩
    simp only [bind, Except.bind]
    cases evalExpr program fuel next right with
    | error => rfl
    | ok evaluated =>
      rcases evaluated with ⟨second, final⟩
      cases first <;> cases second <;> try rfl
      case clo.clo leftTarget leftId rightTarget rightId =>
        let compared := capturedValueEquality final.captureEnvs (final.captureEnvs.nextId + 1)
          (.clo leftTarget leftId) (.clo rightTarget rightId)
        change (match (evaluatorClosureEq final.captureEnvs (final.captureEnvs.nextId + 1)
            (.clo leftTarget leftId) (.clo rightTarget rightId)).map Value.bool with
          | .error (.numberOracle request) => _
          | result => result.map (fun value => (value, final))) =
          (do
            let value ← compared.map Value.bool
            pure (value, final))
        rw [evaluatorCapturesMatch]
        change (match compared.map Value.bool with
          | .error (.numberOracle request) => _
          | result => result.map (fun value => (value, final))) =
          (do
            let value ← compared.map Value.bool
            pure (value, final))
        cases observed : compared with
        | ok => rfl
        | error error =>
          cases error <;> try rfl
          case numberOracle request =>
            exact False.elim (captureEqualityNoNumberOracle _ _ _ _ request observed)
      case ast.ast first second =>
        cases first <;> rename_i leftNode <;>
          cases second <;> rename_i rightNode <;>
          cases leftNode <;> cases rightNode <;> rfl
  all_goals intro impossible; cases impossible

end EsmetaIR.Proofs
