import EsmetaIR.Proofs.Equality

namespace EsmetaIR.Proofs

def containsEntries (state : IrState) (value : Value) : Except EvalError (List Value) :=
  match value.heapAddress? with
  | none => .error (.typeMismatch "EContains expects list address")
  | some address =>
    match state.lookupAddress address with
    | some (.list entries) => .ok entries
    | some _ => .error (.typeMismatch "EContains expects list")
    | none => .error (.infrastructureFailure s!"dangling address {address.label}")

def containsMember (state : IrState) (entries : List Value) (element : Value) :
    Except EvalError Bool :=
  match element with
  | .clo _ _ =>
    entries.anyM fun entry =>
      capturedValueEquality state.captureEnvs (state.captureEnvs.nextId + 1) entry element
  | .cont _ _ _ => .error (.unsupportedConstructor "EContains.composite-element")
  | _ => .ok (entries.any fun entry => scalarValueEq entry element)

local macro "evaluatorContainsEntries" : term =>
  pure (Lean.mkIdent (.str (.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR") "containsList"))

local macro "evaluatorContainsMember" : term =>
  pure (Lean.mkIdent (.str (.str (.num `_private.EsmetaIR.Eval 0) "EsmetaIR") "listContainsValue"))

private theorem entriesMatch (state : IrState) (value : Value) :
    evaluatorContainsEntries state value = containsEntries state value := by
  rfl

private theorem membershipMatches (state : IrState) (entries : List Value) (element : Value) :
    evaluatorContainsMember state entries element = containsMember state entries element := by
  cases element <;> try rfl
  case clo =>
    simp only [containsMember, ← evaluatorCapturesMatch]
    rfl

/-- The list check precedes the element evaluation. Closure membership uses
the element's resulting capture environments, and all operand state is retained. -/
theorem evalEContains (program : Program) (fuel : Nat) (state : IrState) (list element : Expr) :
    evalExpr program (fuel + 1) state (.contains list element) = (do
      let (listValue, afterList) ← evalExpr program fuel state list
      let entries ← containsEntries afterList listValue
      let (elementValue, afterElement) ← evalExpr program fuel afterList element
      let found ← containsMember afterElement entries elementValue
      .ok (.bool found, afterElement)) := by
  rw [evalExpr]
  simp only [entriesMatch, membershipMatches, exprFailureLift]

end EsmetaIR.Proofs
