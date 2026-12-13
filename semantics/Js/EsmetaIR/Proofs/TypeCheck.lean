import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-- ETypeCheck evaluates the operand first and looks up structured membership in its resulting heap. -/
theorem evalETypeCheck (program : Program) (fuel : Nat) (state : IrState)
    (operand : Expr) (ty : IrType) :
    evalExpr program (fuel + 1) state (.typeCheck operand ty) =
      match evalExpr program fuel state operand with
      | .error error => .error error
      | .ok (value, next) =>
        match ty with
        | .surface text => (simpleTypeCheck value text).map fun result => (.bool result, next)
        | .esmeta (.value payload) _ => (tyValueContains next payload value).map fun result => (.bool result, next)
        | .esmeta (.unknown detail) _ =>
          .error (.unsupportedConstructor s!"typeCheck.UnknownTy:{detail.getD "unknown"}") := by
  rw [evalExpr]
  cases evalExpr program fuel state operand with
  | error error => rfl
  | ok result =>
    obtain ⟨value, next⟩ := result
    cases ty with
    | surface text =>
      cases simpleTypeCheck value text <;> rfl
    | esmeta payload display =>
      cases payload with
      | value payload => cases tyValueContains next payload value <;> rfl
      | unknown detail => cases detail <;> rfl

end EsmetaIR.Proofs
