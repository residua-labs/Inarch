import Layer
import Lower

namespace Rsx.FromDedukti

private def binderIndex (name : String) : List (Option String) → Nat → Option Nat
  | [], _ => none
  | head :: rest, index =>
    if head == some name then some index else binderIndex name rest (index + 1)

/-- Resolve local names against the frozen layer's de Bruijn context. Typed
    local definitions are applications of a lambda and use layer β. -/
def elaborateLayer (scope : List (Option String)) : Term → Except String Layer.Term
  | .type => pure (.sort .type)
  | .name name =>
    pure ((binderIndex name scope 0).map Layer.Term.bvar |>.getD (.const name))
  | .app fn arg => do
    return .app (← elaborateLayer scope fn) (← elaborateLayer scope arg)
  | .pi binder domain body => do
    return .pi (← elaborateLayer scope domain) (← elaborateLayer (binder :: scope) body)
  | .lam binder (some domain) body => do
    return .lam (← elaborateLayer scope domain) (← elaborateLayer (some binder :: scope) body)
  | .lam binder none _ => throw s!"dk_layer_missing_lambda_domain {binder}"
  | .letIn binder domain value body => do
    let domain ← elaborateLayer scope domain
    let body ← elaborateLayer (some binder :: scope) body
    return .app (.lam domain body) (← elaborateLayer scope value)

def elaborateLayerRule (binders : List (String × Term)) (lhs rhs : Term) :
    Except String (Layer.Context × Layer.Rule) := do
  let mut scope := []
  let mut context := []
  for (name, domain) in binders do
    if scope.contains (some name) then throw s!"dk_duplicate_rule_binder {name}"
    context := (← elaborateLayer scope domain) :: context
    scope := some name :: scope
  let lhs ← elaborateLayer scope lhs
  let rhs ← elaborateLayer scope rhs
  return (context, ⟨context.length, lhs, rhs⟩)

/-- Resolve an export whose dependencies are already present in its commands. -/
def elaborateLayerTheory (commands : Array Command) : Except String Layer.Theory := do
  let mut theory : Layer.Theory := []
  for command in commands do
    match command with
    | .require name => throw s!"dk_hol_unresolved_require {name}"
    | .decl name _ none _ => throw s!"dk_layer_missing_declaration_type {name}"
    | .decl name _ (some ty) _ =>
      theory := .constant name (← elaborateLayer [] ty) :: theory
    | .rule binders lhs rhs =>
      let (_, rule) ← elaborateLayerRule (binders.map fun (name, ty) => (name, ty.getD .type)) lhs rhs
      theory := .rewrite rule :: theory
  return theory

private def binderName (level : Nat) : String := s!"dkBinder{level}"

def lowerLayer (sort : Layer.SortName → String) (resolve : String → Option String)
    (depth : Nat) : Layer.Term → Except String String
  | .sort name => pure (sort name)
  | .bvar index =>
    if index < depth then pure (binderName (depth - index - 1))
    else throw s!"dk_unbound_layer_index {index}"
  | .const name =>
    match resolve name with
    | some value => pure s!"({value})"
    | none => throw s!"dk_uninterpreted_symbol {name}"
  | .app fn arg => do
    return s!"({← lowerLayer sort resolve depth fn} {← lowerLayer sort resolve depth arg})"
  | .lam domain body => do
    let domain ← lowerLayer sort resolve depth domain
    let body ← lowerLayer sort resolve (depth + 1) body
    return s!"(fun ({binderName depth} : {domain}) => {body})"
  | .pi domain body => do
    let domain ← lowerLayer sort resolve depth domain
    let body ← lowerLayer sort resolve (depth + 1) body
    return s!"(∀ ({binderName depth} : {domain}), {body})"

/-- R-CIC checks reflexivity on the translated left side at an equality with
    the translated right side. This exercises conversion in the open context. -/
def lowerLayerRule (sort : Layer.SortName → String) (resolve : String → Option String)
    (name : String) (context : Layer.Context) (rule : Layer.Rule) : Except String String := do
  if rule.variables != context.length then throw "dk_layer_rule_context_arity"
  let mut binders := ""
  let mut depth := 0
  for domain in context.reverse do
    let domain ← lowerLayer sort resolve depth domain
    binders := binders ++ s!" ({binderName depth} : {domain})"
    depth := depth + 1
  let lhs ← lowerLayer sort resolve rule.variables rule.lhs
  let rhs ← lowerLayer sort resolve rule.variables rule.rhs
  return s!"theorem {name}{binders} : @Eq _ {lhs} {rhs} := @Eq.refl _ {lhs}\n"

end Rsx.FromDedukti
