import Decode

-- provenance: Lean v4.36.0 Lean/Elab/PreDefinition/Structural/Preprocess.lean via structural preprocessing
namespace Rsx.FromDedukti.CoqE1

open Lean Meta

private def callSpine : Cic → List Cic → Cic × List Cic
  | .app fn arg, args => callSpine fn (arg :: args)
  | head, args => (head, args)

private abbrev Substitution := List (String × Cic)

private def qualify (home name : String) : String :=
  if home.isEmpty || name.contains '.' then name else home ++ "." ++ name

private def freshBinder (name : String) : MetaM String := do
  -- A colon cannot be part of a Dedukti identifier.
  return name ++ ":" ++ toString (← mkFreshId)

/-- Open a source helper without capturing the caller's arguments. Global
names are resolved in the helper's module before any substitutions. -/
private partial def openBody (home : String) (subst : Substitution) : Cic → MetaM Cic
  | .sort s => pure (.sort s)
  | .levelArg l => pure (.levelArg l)
  | .cumulArg l u => pure (.cumulArg l u)
  | .symbol n => pure ((subst.lookup n).getD (.symbol (qualify home n)))
  | .app f a => return .app (← openBody home subst f) (← openBody home subst a)
  | .pi name domain body annotation => do
    let domain ← openBody home subst domain
    let annotation ← annotation.mapM (openBody home subst)
    match name with
    | none => return .pi none domain (← openBody home subst body) annotation
    | some n =>
      let fresh ← freshBinder n
      let body ← openBody home ((n, .symbol fresh) :: subst) body
      return .pi (some fresh) domain body annotation
  | .lam n domain body => do
    let fresh ← freshBinder n
    return .lam fresh (← openBody home subst domain)
      (← openBody home ((n, .symbol fresh) :: subst) body)
  | .letE n domain value body => do
    let fresh ← freshBinder n
    return .letE fresh (← openBody home subst domain) (← openBody home subst value)
      (← openBody home ((n, .symbol fresh) :: subst) body)
  | .matchE n s args =>
    return .matchE (qualify home n) s (← args.mapM (openBody home subst))
  | .primitiveProj i struct =>
    return .primitiveProj i (← openBody home subst struct)
  | .fix selected members => do
    return .fix selected (← members.mapM fun (names, major, type, body) => do
      let fresh ← names.mapM freshBinder
      let bound := (names.zip (fresh.map Cic.symbol)) ++ subst
      return (fresh, major, ← openBody home subst type, ← openBody home bound body))

private def pending (recursors : List (String × Nat)) (term : Cic) : Bool :=
  match callSpine term [] with
  | (.symbol n, args) => (recursors.lookup n).any (args.length ≤ ·)
  | _ => false

private partial def applyLambdas (body : Cic) (args : List Cic) : MetaM Cic :=
  match body, args with
  | .lam n _ rest, arg :: more => do
    applyLambdas (← openBody "" [(n, arg)] rest) more
  | _, _ => pure (args.foldl Cic.app body)

private partial def uses (names : List String) : Cic → Bool
  | .symbol n => names.contains n
  | .app f a => uses names f || uses names a
  | .pi n a b annotation =>
    uses names a || annotation.any (uses names) || uses (names.filter (some · != n)) b
  | .lam n a b => uses names a || uses (names.filter (· != n)) b
  | .letE n a v b => uses names a || uses names v || uses (names.filter (· != n)) b
  | .matchE _ _ args => args.any (uses names)
  | .primitiveProj _ struct => uses names struct
  | .fix _ members => members.any fun (binders, _, type, b) =>
    uses names type || uses (names.filter (!binders.contains ·)) b
  | .sort _ | .levelArg _ | .cumulArg .. => false

/-- Lean 4.36's Structural.preprocess, before the source terms have become
Lean Exprs. Unfold a transparent auxiliary taking a recursive callback,
then substitute its supplied arguments. The structural check still has
to find a history entry for each remaining recursive call. -/
partial def preprocessFixCalls (load : String → MetaM (Option (String × Cic)))
    (recursors : List (String × Nat)) (body : Cic) : MetaM Cic :=
  visit recursors [] [] body
where
  visit (recursors : List (String × Nat)) (locals expanded : List String) (term : Cic) :
      MetaM Cic := do
    let shadow := fun n => recursors.filter (fun (name, _) => name != n)
    let child := visit recursors locals expanded
    match term with
    | .sort _ | .levelArg _ | .cumulArg .. | .symbol _ => return term
    | .app _ _ =>
      let (head, sourceArgs) := callSpine term []
      let mut args ← sourceArgs.mapM child
      if let .symbol n := head then
        if let some i := recursors.lookup n then
          if let some major := args[i]? then
            if let (.symbol helper, actuals) := callSpine major [] then
              if !locals.contains helper && !expanded.contains helper then
                if let some (home, body) ← load helper then
                  let exposed ← applyLambdas (← openBody home [] body) actuals
                  if let .matchE .. := exposed then
                    args := args.set i exposed
        if args.any (uses (recursors.map Prod.fst)) && !locals.contains n && !expanded.contains n then
          if let some (home, body) ← load n then
            let body ← openBody home [] body
            return ← visit recursors locals (n :: expanded) (← applyLambdas body args)
      if let (.lam n _ body, a :: rest) := (head, args) then
        if args.any (uses (recursors.map Prod.fst)) || uses (recursors.map Prod.fst) head then
          let body ← openBody "" [(n, a)] body
          return ← child (rest.foldl Cic.app body)
      return args.foldl Cic.app (← child head)
    | .pi name domain body annotation =>
      return .pi name (← child domain)
        (← visit (name.map shadow |>.getD recursors) (name.toList ++ locals) expanded body)
        (← annotation.mapM child)
    | .lam n domain body =>
      return .lam n (← child domain) (← visit (shadow n) (n :: locals) expanded body)
    | .letE n domain value body =>
      let value ← child value
      if pending recursors value then
        return ← child (← openBody "" [(n, value)] body)
      return .letE n (← child domain) value (← visit (shadow n) (n :: locals) expanded body)
    | .matchE n sort args => return .matchE n sort (← args.mapM child)
    | .primitiveProj i struct => return .primitiveProj i (← child struct)
    | .fix selected members =>
      return .fix selected (← members.mapM fun (names, major, type, body) => do
        let inner := recursors.filter fun (name, _) => !names.contains name
        return (names, major, ← child type, ← visit inner (names ++ locals) expanded body))

end Rsx.FromDedukti.CoqE1
