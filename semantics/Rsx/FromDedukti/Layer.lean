/-
The λΠ-calculus modulo theory, with de Bruijn indices for local variables.

The unified raw syntax follows Assaf et al., *Dedukti: a Logical Framework
based on the λΠ-Calculus Modulo Theory* (2016), §2.1–2.3 (arXiv:2311.07185).
Typing follows Saillard, *Typechecking in the Lambda-Pi-Calculus Modulo*
(2015), figures 2.4–2.5 (HAL tel-01299180). Theory formation uses the prefix
rules from Saillard, *Rewriting Modulo β in the λΠ-Calculus Modulo* (2015),
§2, figures 4–5 (arXiv:1507.08055).
-/

set_option autoImplicit false

namespace Rsx.FromDedukti.Layer

inductive SortName where
  | type
  | kind
  deriving DecidableEq, Repr

/-- Raw terms, including `Kind` and both domain annotations. The typing
judgment determines which of these raw terms are types, objects and kinds. -/
inductive Term where
  | sort (s : SortName)
  | bvar (index : Nat)
  | const (name : String)
  | app (fn arg : Term)
  | lam (domain body : Term)
  | pi (domain body : Term)
  deriving DecidableEq, Repr

namespace Term

def rename (ρ : Nat → Nat) : Term → Term
  | .sort s => .sort s
  | .bvar i => .bvar (ρ i)
  | .const name => .const name
  | .app fn arg => .app (rename ρ fn) (rename ρ arg)
  | .lam domain body => .lam (rename ρ domain) (rename (underBinder ρ) body)
  | .pi domain body => .pi (rename ρ domain) (rename (underBinder ρ) body)
where
  underBinder (ρ : Nat → Nat) : Nat → Nat
    | 0 => 0
    | i + 1 => ρ i + 1

def lift (cutoff amount : Nat) (term : Term) : Term :=
  term.rename fun i => if cutoff ≤ i then i + amount else i

/-- Simultaneous substitution. Entering a binder protects its variable and
weakens every substituted term. -/
def subst (σ : Nat → Term) : Term → Term
  | .sort s => .sort s
  | .bvar i => σ i
  | .const name => .const name
  | .app fn arg => .app (subst σ fn) (subst σ arg)
  | .lam domain body => .lam (subst σ domain) (subst (underBinder σ) body)
  | .pi domain body => .pi (subst σ domain) (subst (underBinder σ) body)
where
  underBinder (σ : Nat → Term) : Nat → Term
    | 0 => .bvar 0
    | i + 1 => (σ i).lift 0 1

def instantiate (body arg : Term) : Term :=
  body.subst fun
    | 0 => arg
    | i + 1 => .bvar i

def head : Term → Term
  | .app fn _ => fn.head
  | t => t

def isScoped (depth : Nat) : Term → Bool
  | .sort _ | .const _ => true
  | .bvar i => i < depth
  | .app fn arg => fn.isScoped depth && arg.isScoped depth
  | .lam domain body | .pi domain body => domain.isScoped depth && body.isScoped (depth + 1)

def occursFree (index : Nat) : Term → Bool
  | .sort _ | .const _ => false
  | .bvar i => i == index
  | .app fn arg => fn.occursFree index || arg.occursFree index
  | .lam domain body | .pi domain body => domain.occursFree index || body.occursFree (index + 1)

end Term

/-- Free indices in the sides of a rule refer to its own variables, with
index zero denoting the last variable. The shape and scope checks are part
of signature formation. -/
structure Rule where
  variables : Nat
  lhs : Term
  rhs : Term
  deriving DecidableEq, Repr

def Rule.instantiate (values : List Term) (term : Term) : Term :=
  term.subst fun i => (values[i]?).getD (.bvar i)

inductive Entry where
  | constant (name : String) (ty : Term)
  | rewrite (rule : Rule)
  deriving DecidableEq, Repr

/-- A signature in reverse declaration order. A rule batch extends the
signature together, as in figure 5 of Saillard. -/
abbrev Theory := List Entry

def Theory.lookup (name : String) : Theory → Option Term
  | [] => none
  | .constant declared ty :: rest => if name = declared then some ty else lookup name rest
  | .rewrite _ :: rest => lookup name rest

def Rule.wellScoped (theory : Theory) (rule : Rule) : Prop :=
  (∃ name, rule.lhs.head = .const name ∧ (theory.lookup name).isSome = true) ∧
    rule.lhs.isScoped rule.variables = true ∧ rule.rhs.isScoped rule.variables = true ∧
    ∀ i, i < rule.variables → rule.lhs.occursFree i = true

/-- One β or theory step, including reduction in binder domains and bodies.
The substitution in a theory step is raw, as in Saillard §2.3. -/
inductive Step (theory : Theory) : Term → Term → Prop where
  | beta {domain body arg : Term} : Step theory (.app (.lam domain body) arg) (body.instantiate arg)
  | rewrite {rule : Rule} {values : List Term} :
      .rewrite rule ∈ theory → values.length = rule.variables →
      Step theory (Rule.instantiate values rule.lhs) (Rule.instantiate values rule.rhs)
  | appFn {fn fn' arg : Term} : Step theory fn fn' → Step theory (.app fn arg) (.app fn' arg)
  | appArg {fn arg arg' : Term} : Step theory arg arg' → Step theory (.app fn arg) (.app fn arg')
  | lamDomain {domain domain' body : Term} :
      Step theory domain domain' → Step theory (.lam domain body) (.lam domain' body)
  | lamBody {domain body body' : Term} :
      Step theory body body' → Step theory (.lam domain body) (.lam domain body')
  | piDomain {domain domain' body : Term} :
      Step theory domain domain' → Step theory (.pi domain body) (.pi domain' body)
  | piBody {domain body body' : Term} :
      Step theory body body' → Step theory (.pi domain body) (.pi domain body')

/-- Conversion is the reflexive, symmetric and transitive closure of the
contextual step relation. -/
inductive Conv (theory : Theory) : Term → Term → Prop where
  | refl (t : Term) : Conv theory t t
  | step {t u : Term} : Step theory t u → Conv theory t u
  | symm {t u : Term} : Conv theory t u → Conv theory u t
  | trans {t u v : Term} : Conv theory t u → Conv theory u v → Conv theory t v

/-- The type of an entry is expressed in the context preceding that entry. -/
abbrev Context := List Term

def Context.lookup (ctx : Context) (i : Nat) : Option Term :=
  (ctx[i]?).map (Term.lift 0 (i + 1) ·)

/-- Saillard thesis figure 2.4. Local and global well-formedness are separate
judgments. `Type : Kind` is the only sort axiom, and both product rules
require an object domain. -/
inductive HasTy (theory : Theory) : Context → Term → Term → Prop where
  | type {ctx : Context} : HasTy theory ctx (.sort .type) (.sort .kind)
  | bvar {ctx : Context} {index : Nat} {ty : Term} :
      ctx.lookup index = some ty → HasTy theory ctx (.bvar index) ty
  | const {ctx : Context} {name : String} {ty : Term} :
      theory.lookup name = some ty → HasTy theory ctx (.const name) ty
  | app {ctx : Context} {fn arg domain body : Term} :
      HasTy theory ctx fn (.pi domain body) → HasTy theory ctx arg domain →
      HasTy theory ctx (.app fn arg) (body.instantiate arg)
  | lam {ctx : Context} {domain body ty : Term} {s : SortName} :
      HasTy theory (domain :: ctx) body ty → HasTy theory ctx (.pi domain ty) (.sort s) →
      HasTy theory ctx (.lam domain body) (.pi domain ty)
  | pi {ctx : Context} {domain body : Term} {s : SortName} :
      HasTy theory ctx domain (.sort .type) → HasTy theory (domain :: ctx) body (.sort s) →
      HasTy theory ctx (.pi domain body) (.sort s)
  | conv {ctx : Context} {term actual required : Term} {s : SortName} :
      HasTy theory ctx term actual → HasTy theory ctx required (.sort s) →
      Conv theory actual required → HasTy theory ctx term required

inductive LocalWf (theory : Theory) : Context → Prop where
  | nil : LocalWf theory []
  | cons {ctx : Context} {domain : Term} :
      LocalWf theory ctx → HasTy theory ctx domain (.sort .type) → LocalWf theory (domain :: ctx)

def ProductCompatible (theory : Theory) : Prop :=
  ∀ {ctx : Context} {a a' b b' : Term} {s s' : SortName}, LocalWf theory ctx →
    HasTy theory ctx (.pi a b) (.sort s) → HasTy theory ctx (.pi a' b') (.sort s') →
    Conv theory (.pi a b) (.pi a' b') → Conv theory a a' ∧ Conv theory b b'

def Theory.Extends (later earlier : Theory) : Prop :=
  (∃ added, later = added ++ earlier) ∧
    ∀ name ty, earlier.lookup name = some ty → later.lookup name = some ty

/-- Saillard definition 2.12. A single common typing of the open sides is
weaker than this obligation, which ranges over all instances. -/
def Rule.PermanentlyTyped (theory : Theory) (rule : Rule) : Prop :=
  ∀ later, Theory.Extends later theory → ProductCompatible later →
    ∀ (ctx : Context) (values : List Term) (ty : Term),
      LocalWf later ctx → values.length = rule.variables →
      HasTy later ctx (Rule.instantiate values rule.lhs) ty →
      HasTy later ctx (Rule.instantiate values rule.rhs) ty

inductive GlobalWf : Theory → Prop where
  | nil : GlobalWf []
  | constant {theory : Theory} {name : String} {ty : Term} {s : SortName} :
      GlobalWf theory → theory.lookup name = none → HasTy theory [] ty (.sort s) →
      (s = .kind → ProductCompatible (.constant name ty :: theory)) →
      GlobalWf (.constant name ty :: theory)
  | rewrites {theory : Theory} {rules : List Rule} :
      GlobalWf theory → (∀ rule ∈ rules, rule.wellScoped theory ∧ rule.PermanentlyTyped theory) →
      ProductCompatible (rules.map Entry.rewrite ++ theory) →
      GlobalWf (rules.map Entry.rewrite ++ theory)

end Rsx.FromDedukti.Layer
