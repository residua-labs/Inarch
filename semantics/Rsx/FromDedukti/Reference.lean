import Layer

/-
A bounded checker for explicitly annotated λΠ terms. The algorithm follows
Assaf et al. (2016), §2.3: infer types and compare them by reduction. A
successful conversion carries two reduction traces to the same term.
-/

set_option autoImplicit false

namespace Rsx.FromDedukti.Layer.Reference

inductive Error where
  | typingFuel
  | reductionFuel
  | unboundVariable (index : Nat)
  | unknownConstant (name : String)
  | untypedKind
  | expectedSort (inferred : Term)
  | expectedProduct (inferred : Term)
  | kindBody
  | distinctNormalForms (left right : Term)
  | duplicateConstant (name : String)
  deriving DecidableEq, Repr

/-- Remove the `removed` enclosing binders, keeping `localDepth` binders
introduced inside the subject. A reference to a removed binder would escape. -/
private def removeBinders (removed localDepth : Nat) : Term → Option Term
  | .bvar i =>
    if i < localDepth then some (.bvar i)
    else if i < localDepth + removed then none
    else some (.bvar (i - removed))
  | .sort s => some (.sort s)
  | .const name => some (.const name)
  | .app fn arg => return .app (← removeBinders removed localDepth fn) (← removeBinders removed localDepth arg)
  | .lam domain body => do
    return .lam (← removeBinders removed localDepth domain) (← removeBinders removed (localDepth + 1) body)
  | .pi domain body => do
    return .pi (← removeBinders removed localDepth domain) (← removeBinders removed (localDepth + 1) body)

private abbrev Assignments := List (Nat × Term)

/-- Syntactic matching of simultaneous substitutions. When it encounters a
free variable under a binder it records the value at the root of the rule. -/
private def matchLhs (depth : Nat) (pattern subject : Term) (found : Assignments) : Option Assignments :=
  match pattern, subject with
  | .bvar index, t => do
    if index < depth then
      if t = .bvar index then some found else none
    else
      let i := index - depth
      let value ← removeBinders depth 0 t
      match found.lookup i with
      | some previous => if previous = value then some found else none
      | none => some ((i, value) :: found)
  | .sort s, .sort t => if s = t then some found else none
  | .const name, .const other => if name = other then some found else none
  | .app f x, .app g y => do
    matchLhs depth x y (← matchLhs depth f g found)
  | .lam a b, .lam c d | .pi a b, .pi c d => do
    matchLhs (depth + 1) b d (← matchLhs depth a c found)
  | _, _ => none

private def tryRewrite (theory : Theory) (term : Term) (entry : {e // e ∈ theory}) :
    Option {next // Step theory term next} := do
  let ⟨.rewrite rule, member⟩ := entry | none
  let found ← matchLhs 0 rule.lhs term []
  let values ← (List.range rule.variables).mapM found.lookup
  if length : values.length = rule.variables then
    if source : Rule.instantiate values rule.lhs = term then
      return ⟨Rule.instantiate values rule.rhs, source ▸ Step.rewrite member length⟩
    else none
  else none

private def atRoot (theory : Theory) (term : Term) : Option {next // Step theory term next} :=
  match term with
  | .app (.lam _ body) arg => some ⟨body.instantiate arg, .beta⟩
  | other =>
    match other.head with
    | .const _ => theory.attach.findSome? (tryRewrite theory other)
    | _ => none

/-- A deterministic step, outermost first. The proof is checked against the
declarative relation, including the exact substitution for a rewrite. -/
def oneStep (theory : Theory) (term : Term) : Option {next // Step theory term next} :=
  match atRoot theory term with
  | some result => some result
  | none =>
    match term with
    | .sort _ | .bvar _ | .const _ => none
    | .app fn arg =>
      match oneStep theory fn with
      | some ⟨next, proof⟩ => some ⟨.app next arg, .appFn proof⟩
      | none => (oneStep theory arg).map fun ⟨next, proof⟩ => ⟨.app fn next, .appArg proof⟩
    | .lam domain body =>
      match oneStep theory domain with
      | some ⟨next, proof⟩ => some ⟨.lam next body, .lamDomain proof⟩
      | none => (oneStep theory body).map fun ⟨next, proof⟩ => ⟨.lam domain next, .lamBody proof⟩
    | .pi domain body =>
      match oneStep theory domain with
      | some ⟨next, proof⟩ => some ⟨.pi next body, .piDomain proof⟩
      | none => (oneStep theory body).map fun ⟨next, proof⟩ => ⟨.pi domain next, .piBody proof⟩

def normalize (theory : Theory) (fuel : Nat) (term : Term) :
    Except Error {normal // Conv theory term normal} :=
  match oneStep theory term with
  | none => .ok ⟨term, .refl term⟩
  | some ⟨next, proof⟩ =>
    match fuel with
    | 0 => .error .reductionFuel
    | gas + 1 => do
      let ⟨normal, converted⟩ ← normalize theory gas next
      return ⟨normal, .trans (.step proof) converted⟩

/-- A failed join describes this search. The calculus allows arbitrary
theories and the reference checker assumes no confluence or termination. -/
def compare (theory : Theory) (fuel : Nat) (left right : Term) :
    Except Error (PLift (Conv theory left right)) := do
  if exactMatch : left = right then
    return ⟨exactMatch ▸ Conv.refl left⟩
  let ⟨l, toLeft⟩ ← normalize theory fuel left
  let ⟨r, toRight⟩ ← normalize theory fuel right
  if same : l = r then
    return ⟨.trans (same ▸ toLeft) (.symm toRight)⟩
  else
    throw (.distinctNormalForms l r)

abbrev Inferred (theory : Theory) (ctx : Context) (term : Term) := {ty // HasTy theory ctx term ty}

private def asSort {theory : Theory} {ctx : Context} {term : Term} :
    Inferred theory ctx term → Except Error {s // HasTy theory ctx term (.sort s)}
  | ⟨.sort s, proof⟩ => .ok ⟨s, proof⟩
  | ⟨other, _⟩ => .error (.expectedSort other)

private def castType {theory : Theory} {ctx : Context} {term ty : Term} {s : SortName}
    (fuel : Nat) (inferred : Inferred theory ctx term) (sorted : HasTy theory ctx ty (.sort s)) :
    Except Error (PLift (HasTy theory ctx term ty)) := do
  let conversion ← compare theory fuel inferred.val ty
  return ⟨.conv inferred.property sorted conversion.down⟩

/-- Infer a type with a declarative derivation. Typing fuel bounds recursive
calls. Each conversion also has a bound on the number of reduction steps. -/
def infer (theory : Theory) (fuel : Nat) (ctx : Context) (term : Term) :
    Except Error (Inferred theory ctx term) :=
  match fuel with
  | 0 => .error .typingFuel
  | n + 1 =>
    match term with
    | .sort .type => .ok ⟨.sort .kind, .type⟩
    | .sort .kind => .error .untypedKind
    | .bvar i =>
      match found : ctx.lookup i with
      | some ty => .ok ⟨ty, .bvar found⟩
      | none => .error (.unboundVariable i)
    | .const name =>
      match found : theory.lookup name with
      | some ty => .ok ⟨ty, .const found⟩
      | none => .error (.unknownConstant name)
    | .pi dom body => do
      let ⟨s, domTy⟩ ← (infer theory n ctx dom).bind asSort
      let .type := s | throw (.expectedSort (.sort s))
      let ⟨s, bodyTy⟩ ← (infer theory n (dom :: ctx) body).bind asSort
      return ⟨.sort s, .pi domTy bodyTy⟩
    | .lam dom body => do
      let ⟨s, domTy⟩ ← (infer theory n ctx dom).bind asSort
      let .type := s | throw (.expectedSort (.sort s))
      let ⟨ty, bodyTy⟩ ← infer theory n (dom :: ctx) body
      if ty = .sort .kind then
        throw .kindBody
      let ⟨_, sorted⟩ ← (infer theory n (dom :: ctx) ty).bind asSort
      return ⟨.pi dom ty, .lam bodyTy (.pi domTy sorted)⟩
    | .app fn arg => do
      let inferredFn ← infer theory n ctx fn
      let ⟨headTy, fnTy⟩ ← match inferredFn with
        | ⟨.pi dom body, proof⟩ => pure (⟨.pi dom body, proof⟩ : Inferred theory ctx fn)
        | ⟨ty, proof⟩ => do
          let ⟨normal, converted⟩ ← normalize theory n ty
          let .pi dom body := normal | throw (.expectedProduct normal)
          let ⟨_, sorted⟩ ← (infer theory n ctx (.pi dom body)).bind asSort
          pure ⟨.pi dom body, .conv proof sorted converted⟩
      let .pi dom body := headTy | throw (.expectedProduct headTy)
      let inferredArg ← infer theory n ctx arg
      if exactMatch : inferredArg.val = dom then
        return ⟨body.instantiate arg, .app fnTy (exactMatch ▸ inferredArg.property)⟩
      else
        let ⟨_, sorted⟩ ← (infer theory n ctx dom).bind asSort
        let argument ← castType n inferredArg sorted
        return ⟨body.instantiate arg, .app fnTy argument.down⟩

def check (theory : Theory) (fuel : Nat) (ctx : Context) (term required : Term) :
    Except Error (PLift (HasTy theory ctx term required)) := do
  let inferred ← infer theory fuel ctx term
  if exactMatch : inferred.val = required then
    return ⟨exactMatch ▸ inferred.property⟩
  let ⟨_, sorted⟩ ← (infer theory fuel ctx required).bind asSort
  castType fuel inferred sorted

/-- Typing evidence for a fresh constant at the current signature prefix. -/
def checkConstant (theory : Theory) (fuel : Nat) (name : String) (ty : Term) :
    Except Error {s // theory.lookup name = none ∧ HasTy theory [] ty (.sort s)} := do
  if fresh : theory.lookup name = none then
    let ⟨s, typed⟩ ← (infer theory fuel [] ty).bind asSort
    return ⟨s, fresh, typed⟩
  else
    throw (.duplicateConstant name)

end Rsx.FromDedukti.Layer.Reference
