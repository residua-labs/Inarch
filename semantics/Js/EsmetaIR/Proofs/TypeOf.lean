import EsmetaIR.Eval

namespace EsmetaIR.Proofs

private def recordTypeName (name : String) : String :=
  if name == "Object" || typeModelIsStrictSubTy name "Object" then "Object"
  else if name == "Symbol" || typeModelIsStrictSubTy name "Symbol" then "Symbol"
  else "SpecType"

private def heapTypeName : Option Obj → Except EvalError String
  | some (.record name _) => .ok (recordTypeName name)
  | some (.yet _ message) => .error (.unsupportedConstructor s!"YetObj:{message}")
  | some _ => .ok "SpecType"
  | none => .error (.infrastructureFailure "ETypeOf.dangling-heap-address")

/-- Primitive reflection and the pinned nominal Object and Symbol queries. -/
def reflectedType (state : IrState) : Value → Except EvalError String
  | .number _ => .ok "Number"
  | .bigint _ => .ok "BigInt"
  | .str _ | .strUtf16 _ => .ok "String"
  | .bool _ => .ok "Boolean"
  | .undef => .ok "Undefined"
  | .null => .ok "Null"
  | .addr id => heapTypeName (state.lookupAddress (.dynamic id))
  | .namedAddr name => heapTypeName (state.lookupAddress (.named name))
  | _ => .ok "SpecType"

theorem evalETypeOf (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalExpr program (fuel + 1) state (.typeOf operand) =
      (evalExpr program fuel state operand).bind (fun (value, next) =>
        (reflectedType next value).map (fun name => (.str name, next))) := by
  rw [evalExpr]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨value, next⟩
    cases value <;> try rfl
    all_goals simp only [Bind.bind, Except.bind, reflectedType, IrState.lookupHeapValue,
      Value.heapAddress?, Option.bind]
    case addr id =>
      cases next.lookupAddress (.dynamic id) with
      | none => rfl
      | some obj => cases obj <;> rfl
    case namedAddr name =>
      cases next.lookupAddress (.named name) with
      | none => rfl
      | some obj => cases obj <;> rfl

end EsmetaIR.Proofs
