import EsmetaIR.Eval

namespace EsmetaIR.Proofs

/-! The pinned interpreter evaluates an IExpr operand for its effects and
    discards its result. -/

theorem evalIExpr (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalInst program (fuel + 1) state (.expr operand) =
      match evalExpr program fuel state operand with
      | .error fault => .error fault
      | .ok (_, next) => .ok (next, .normal) := by
  rw [evalInst]
  cases evalExpr program fuel state operand with
  | error fault => rfl
  | ok result =>
    cases result
    rfl

theorem evalILet (program : Program) (fuel : Nat) (state : IrState) (name : String) (operand : Expr) :
    evalInst program (fuel + 1) state (.let_ name operand) =
      match evalExpr program fuel state operand with
      | .error fault => .error fault
      | .ok (value, next) =>
        .ok ({ next with locals := insertBy next.locals name value }, .normal) := by
  rw [evalInst]
  cases evalExpr program fuel state operand with
  | error fault => rfl
  | ok result =>
    cases result
    rfl

/-- The pinned INop instruction leaves the state and control unchanged. -/
theorem evalINop (program : Program) (fuel : Nat) (state : IrState) :
    evalInst program (fuel + 1) state .nop = .ok (state, .normal) := by
  rw [evalInst] <;> rfl

/-- Return evaluates its operand once, keeps its effects, and replaces the return slot. -/
theorem evalIReturn (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) :
    evalInst program (fuel + 1) state (.return_ operand) =
      match evalExpr program fuel state operand with
      | .error fault => .error fault
      | .ok (value, next) => .ok ({ next with returnValue := some value }, .returned) := by
  rw [evalInst]
  cases evalExpr program fuel state operand with
  | error fault => rfl
  | ok result =>
    cases result
    rfl

theorem evalIReturnList (program : Program) (fuel : Nat) (state : IrState)
    (operand : Expr) (suffix : List Inst) :
    evalInstList program ((fuel + 1) + 1) state (.return_ operand :: suffix) =
      evalInst program (fuel + 1) state (.return_ operand) := by
  rw [evalInstList, evalIReturn]
  cases evalExpr program fuel state operand with
  | error fault => rfl
  | ok result =>
    cases result
    rfl

/-- A conditional evaluates its condition once and runs the selected branch in that state. -/
theorem evalIIf (program : Program) (fuel : Nat) (state : IrState)
    (condition : Expr) (thenInst elseInst : Inst) (abrupt : Bool) :
    evalInst program (fuel + 1) state (.if_ condition thenInst elseInst abrupt) =
      match evalExpr program fuel state condition with
      | .error fault => .error fault
      | .ok (.bool true, next) => evalInst program fuel next thenInst
      | .ok (.bool false, next) => evalInst program fuel next elseInst
      | .ok (_, _) => .error (.typeMismatch "IIf condition is not Boolean") := by
  rw [evalInst]
  cases evalExpr program fuel state condition with
  | error fault => rfl
  | ok result =>
    rcases result with ⟨value, next⟩
    cases value
    case bool decision => cases decision <;> rfl
    all_goals rfl

/-- Each loop step uses the condition's state and repeats only after normal body control. -/
theorem evalIWhile (program : Program) (fuel : Nat) (state : IrState)
    (condition : Expr) (body : Inst) :
    evalInst program (fuel + 1) state (.while_ condition body) =
      match evalExpr program fuel state condition with
      | .error fault => .error fault
      | .ok (.bool false, next) => .ok (next, .normal)
      | .ok (.bool true, next) =>
        match evalInst program fuel next body with
        | .error fault => .error fault
        | .ok (afterBody, .returned) => .ok (afterBody, .returned)
        | .ok (afterBody, .normal) => evalInst program fuel afterBody (.while_ condition body)
      | .ok (_, _) => .error (.typeMismatch "IWhile condition is not Boolean") := by
  rw [evalInst]
  cases evalExpr program fuel state condition with
  | error fault => rfl
  | ok result =>
    rcases result with ⟨value, next⟩
    cases value
    case bool decision =>
      cases decision with
      | false => rfl
      | true =>
        simp only [Bind.bind, Except.bind]
        cases evalInst program fuel next body with
        | error fault => rfl
        | ok result =>
          rcases result with ⟨afterBody, flow⟩
          cases flow <;> rfl
    all_goals rfl

/-- A sequence keeps the first instruction's effects and visits its suffix only on normal control. -/
theorem evalISeq (program : Program) (fuel : Nat) (state : IrState) (instructions : List Inst) :
    evalInst program (fuel + 1) state (.seq instructions) =
      match fuel, instructions with
      | 0, _ => .error .fuelExhausted
      | _ + 1, [] => .ok (state, .normal)
      | stepFuel + 1, first :: rest =>
        match evalInst program stepFuel state first with
        | .error fault => .error fault
        | .ok (next, .returned) => .ok (next, .returned)
        | .ok (next, .normal) => evalInstList program stepFuel next rest := by
  rw [evalInst]
  cases fuel with
  | zero => rw [evalInstList] <;> rfl
  | succ stepFuel =>
    rw [evalInstList.eq_def]
    cases instructions with
    | nil => rfl
    | cons first rest =>
      simp only [Bind.bind, Except.bind]
      cases evalInst program stepFuel state first with
      | error fault => rfl
      | ok result =>
        rcases result with ⟨next, flow⟩
        cases flow <;> rfl

private def pushAt (state : IrState) (address : HeapAddress) (element : Value) (front : Bool) :
    Except EvalError IrState :=
  match state.lookupAddress address with
  | some (.list contents) =>
    .ok (state.insertAddress address (.list (if front then [element] ++ contents else contents ++ [element])))
  | some _ => .error (.typeMismatch "IPush expects list")
  | none => .error (.infrastructureFailure s!"dangling address {address.label}")

private def pushTransition (state : IrState) (target element : Value) (front : Bool) :
    Except EvalError IrState :=
  match target with
  | .addr index => pushAt state (.dynamic index) element front
  | .namedAddr name => pushAt state (.named name) element front
  | _ => .error (.typeMismatch "IPush expects list address")

private theorem pushValue_eq (state : IrState) (target element : Value) (front : Bool) :
    pushValue state target element front = pushTransition state target element front := by
  cases target <;> rfl

/-- The pinned interpreter evaluates the element before the target and updates the
    addressed list in the state produced by both operands. -/
theorem evalIPush (program : Program) (fuel : Nat) (state : IrState)
    (element target : Expr) (front : Bool) :
    evalInst program (fuel + 1) state (.push element target front) =
      match evalExpr program fuel state element with
      | .error fault => .error fault
      | .ok (value, next) =>
        match evalExpr program fuel next target with
        | .error fault => .error fault
        | .ok (list, last) => (pushTransition last list value front).map (·, .normal) := by
  rw [evalInst]
  simp only [Bind.bind, Except.bind]
  cases evalExpr program fuel state element with
  | error fault => rfl
  | ok result =>
    rcases result with ⟨value, next⟩
    simp only [Prod.fst, Prod.snd]
    cases evalExpr program fuel next target with
    | error fault => rfl
    | ok result =>
      rcases result with ⟨list, last⟩
      change (pushValue last list value front).bind (fun next => .ok (next, ControlFlow.normal)) =
        (pushTransition last list value front).map (·, ControlFlow.normal)
      rw [pushValue_eq]
      cases pushTransition last list value front <;> rfl

private def removeEndpoint (contents : List Value) (front : Bool) : Option (Value × List Value) :=
  match (if front then contents else contents.reverse) with
  | [] => none
  | value :: remaining => some (value, if front then remaining else remaining.reverse)

private def popTransition (state : IrState) (lhs : Var) (target : Value) (front : Bool) :
    Except EvalError IrState := do
  let some address := target.heapAddress? | throw (.typeMismatch "IPop expects list address")
  match state.lookupAddress address with
  | some (.list contents) =>
    let some (value, remaining) := removeEndpoint contents front | throw .invalidField
    pure (assignVarValue (state.insertAddress address (.list remaining)) lhs value)
  | some _ => .error (.typeMismatch "IPop expects list")
  | none => .error (.infrastructureFailure s!"dangling address {address.label}")

private theorem popValue_eq (state : IrState) (lhs : Var) (target : Value) (front : Bool) :
    popValue state lhs target front = popTransition state lhs target front := by
  unfold popValue popTransition
  cases target.heapAddress? with
  | none => rfl
  | some address =>
    cases lookup : state.lookupAddress address with
    | none => simp [lookup]
    | some object =>
      simp only [lookup]
      cases object
      case list contents =>
        cases front with
        | true =>
          cases contents <;> cases lhs <;> rfl
        | false =>
          simp only [Bool.false_eq_true, ↓reduceIte, removeEndpoint]
          rw [List.getLast?_eq_head?_reverse]
          have dropLast : contents.dropLast = contents.reverse.tail.reverse := by
            rw [← List.dropLast_reverse, List.reverse_reverse]
          rw [dropLast]
          cases contents.reverse <;> cases lhs <;> rfl
      all_goals rfl

/-- The pinned pop removes the selected end of the addressed list, then binds
    the removed value in the resulting state. -/
theorem evalIPop (program : Program) (fuel : Nat) (state : IrState)
    (lhs : Var) (target : Expr) (front : Bool) :
    evalInst program (fuel + 1) state (.pop lhs target front) =
      match evalExpr program fuel state target with
      | .error fault => .error fault
      | .ok (value, next) => (popTransition next lhs value front).map (·, .normal) := by
  rw [evalInst]
  simp only [Bind.bind, Except.bind]
  cases evalExpr program fuel state target with
  | error fault => rfl
  | ok result =>
    rcases result with ⟨value, next⟩
    change (popValue next lhs value front).bind (fun next => .ok (next, ControlFlow.normal)) =
      (popTransition next lhs value front).map (·, ControlFlow.normal)
    rw [popValue_eq]
    cases popTransition next lhs value front <;> rfl

private def assignmentAt (state : IrState) (base field value : Value) : Except EvalError IrState :=
  match base.heapAddress? with
  | none => .error .invalidReferenceBase
  | some address =>
    match state.lookupAddress address with
    | none => .error (.infrastructureFailure s!"dangling address {address.label}")
    | some object => (objectUpdate object field value).map (state.insertAddress address)

private def assignmentVar (state : IrState) (target : Var) (value : Value) : IrState :=
  match target with
  | .name name => { state with locals := insertBy state.locals name value }
  | .temp index => { state with locals := insertBy state.locals s!"%{index}" value }
  | .global name => { state with globals := insertBy state.globals name value }

/-- Assignment resolves a field target before reading the right-hand side.
    It commits the write in the state produced by all three evaluations. -/
theorem evalIAssign (program : Program) (fuel : Nat) (state : IrState)
    (target : Ref) (operand : Expr) :
    evalInst program (fuel + 1) state (.assign target operand) =
      (match target with
      | .var name =>
        (evalExpr program fuel state operand).map fun (value, next) =>
          (assignmentVar next name value, .normal)
      | .field base field => do
        let (owner, next) ← evalRef program fuel state base
        let (key, afterField) ← evalExpr program fuel next field
        let (value, afterRhs) ← evalExpr program fuel afterField operand
        (assignmentAt afterRhs owner key value).map (·, .normal)) := by
  rw [evalInst]
  cases target with
  | var name =>
    simp only [assignRefWithRhs, Bind.bind, Except.bind, Except.map]
    cases evalExpr program fuel state operand with
    | error fault => rfl
    | ok result =>
      rcases result with ⟨value, next⟩
      cases name <;> rfl
  | field base field =>
    simp only [assignRefWithRhs, Bind.bind, Except.bind]
    cases evalRef program fuel state base with
    | error fault => rfl
    | ok result =>
      rcases result with ⟨owner, next⟩
      simp only [Prod.fst, Prod.snd]
      cases evalExpr program fuel next field with
      | error fault => rfl
      | ok result =>
        rcases result with ⟨key, afterField⟩
        simp only [Prod.fst, Prod.snd]
        cases evalExpr program fuel afterField operand with
        | error fault => rfl
        | ok result =>
          rcases result with ⟨value, afterRhs⟩
          simp only [assignmentAt, Prod.fst, Prod.snd]
          cases owner.heapAddress? with
          | none => rfl
          | some address =>
            dsimp only
            cases afterRhs.lookupAddress address with
            | none => rfl
            | some object =>
              dsimp only
              cases objectUpdate object key value <;> rfl

/-- Expansion evaluates the owner and field in order. A missing record
    field is initialized to undefined in the state produced by both operands. -/
theorem evalIExpand (program : Program) (fuel : Nat) (state : IrState)
    (base : Ref) (operand : Expr) :
    evalInst program (fuel + 1) state (.expand base operand) = (do
      let (owner, next) ← evalRef program fuel state base
      let (field, afterField) ← evalExpr program fuel next operand
      match owner.heapAddress?, field with
      | some address, .str name =>
        match afterField.lookupAddress address with
        | some (.record tag fields) =>
          if (lookupBy fields name).isSome then .ok (afterField, .normal)
          else (insertRecordScala fields name .undef).map fun entries =>
            (afterField.insertAddress address (.record tag entries), .normal)
        | some _ => .error .invalidReferenceBase
        | none => .error (.infrastructureFailure s!"dangling address {address.label}")
      | _, _ => .error .invalidReferenceBase) := by
  rw [evalInst]
  simp only [expandRefExpr, Bind.bind, Except.bind]
  cases evalRef program fuel state base with
  | error fault => rfl
  | ok result =>
    rcases result with ⟨owner, next⟩
    simp only [Prod.fst, Prod.snd]
    cases evalExpr program fuel next operand with
    | error fault => rfl
    | ok result =>
      rcases result with ⟨field, afterField⟩
      simp only [expandRefValue, Prod.fst, Prod.snd]
      cases owner.heapAddress? with
      | none => rfl
      | some address =>
        cases field <;> try rfl
        case str name =>
          dsimp only
          cases afterField.lookupAddress address with
          | none => rfl
          | some obj =>
            cases obj <;> try rfl
            case record tag fields =>
              dsimp only
              cases (lookupBy fields name).isSome with
              | true => rfl
              | false => cases insertRecordScala fields name .undef <;> rfl

/-- Deletion evaluates the owner and key in order and updates the map in
    the state produced by both operands. -/
theorem evalIDelete (program : Program) (fuel : Nat) (state : IrState)
    (base : Ref) (operand : Expr) :
    evalInst program (fuel + 1) state (.delete base operand) = (do
      let (owner, next) ← evalRef program fuel state base
      let (key, afterKey) ← evalExpr program fuel next operand
      match owner.heapAddress? with
      | none => .error .invalidReferenceBase
      | some address =>
        match afterKey.lookupAddress address with
        | none => .error (.infrastructureFailure s!"dangling address {address.label}")
        | some (.map entries) =>
          if valueEqualitySupported key then
            .ok (afterKey.insertAddress address (.map (deleteValue entries key)), .normal)
          else .error (.unsupportedConstructor "map.delete.composite-key")
        | some _ => .error .invalidReferenceBase) := by
  rw [evalInst]
  simp only [deleteRefExpr, Bind.bind, Except.bind]
  cases evalRef program fuel state base with
  | error fault => rfl
  | ok result =>
    rcases result with ⟨owner, next⟩
    simp only [Prod.fst, Prod.snd]
    cases evalExpr program fuel next operand with
    | error fault => rfl
    | ok result =>
      rcases result with ⟨key, afterKey⟩
      simp only [deleteRefValue, Prod.fst, Prod.snd]
      cases owner.heapAddress? with
      | none => rfl
      | some address =>
        dsimp only
        cases afterKey.lookupAddress address with
        | none => rfl
        | some object =>
          cases object <;> try rfl
          case map entries =>
            simp only [objectDeleteKey]
            cases valueEqualitySupported key <;> rfl

end EsmetaIR.Proofs
