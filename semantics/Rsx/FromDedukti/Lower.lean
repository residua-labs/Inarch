import Reader

namespace Rsx.FromDedukti

/-- Closed target expressions supplied by an interpretation. Imported
identifiers are looked up here and are never emitted as raw target syntax. -/
structure Interpretation where
  sort : String
  resolve : String → Option String

private abbrev Scope := List (String × String)

private def fresh (scope : Scope) : String :=
  s!"dkBinder{scope.length}"

private partial def lower (interp : Interpretation) (scope : Scope) :
    Term → Except String String
  | .type => .ok interp.sort
  | .name symbol =>
    match scope.lookup symbol with
    | some localName => .ok localName
    | none =>
      match interp.resolve symbol with
      | some target => .ok s!"({target})"
      | none => .error s!"dk_uninterpreted_symbol {symbol}"
  | .app f x => do
    return s!"({← lower interp scope f} {← lower interp scope x})"
  | .pi binder domain body => do
    let domain ← lower interp scope domain
    let localName := fresh scope
    let scope := (binder.getD "", localName) :: scope
    return s!"(∀ ({localName} : {domain}), {← lower interp scope body})"
  | .lam binder domain body => do
    let domain ← match domain with
      | some t => lower interp scope t
      | none => pure "_"
    let localName := fresh scope
    return s!"(fun ({localName} : {domain}) => {← lower interp ((binder, localName) :: scope) body})"
  | .letIn binder domain value body => do
    let domain ← lower interp scope domain
    let value ← lower interp scope value
    let localName := fresh scope
    let body ← lower interp ((binder, localName) :: scope) body
    return s!"(let {localName} : {domain} := {value}; {body})"

def lowerClosed (interp : Interpretation) (term : Term) : Except String String :=
  lower interp [] term

end Rsx.FromDedukti
