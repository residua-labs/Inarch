import Reference
import SourceSubstitution

set_option autoImplicit false

namespace Rsx.FromDedukti.Layer

/-- Interpret one global constant as an assumption appended to the context.
    The index includes the binders traversed inside the term. -/
def Term.localize (symbol : String) (depth : Nat) : Term → Term
  | .const name => if name = symbol then .bvar depth else .const name
  | .app f a => .app (localize symbol depth f) (localize symbol depth a)
  | .pi A B => .pi (localize symbol depth A) (localize symbol (depth + 1) B)
  | .lam A b => .lam (localize symbol depth A) (localize symbol (depth + 1) b)
  | t => t

def Term.omits (symbol : String) : Term → Bool
  | .const name => name != symbol
  | .app f a => omits symbol f && omits symbol a
  | .pi A B | .lam A B => omits symbol A && omits symbol B
  | .bvar _ | .sort _ => true

theorem Term.localize_of_omits {symbol : String} {t : Term} (omits : t.omits symbol = true)
    (depth : Nat) : t.localize symbol depth = t := by
  induction t generalizing depth with
  | bvar | sort => rfl
  | const name =>
    have different : name ≠ symbol := by simpa [Term.omits] using omits
    simp [Term.localize, different]
  | app _ _ left right | lam _ _ left right | pi _ _ left right =>
    obtain ⟨h₁, h₂⟩ := Bool.and_eq_true_iff.mp omits
    simp only [Term.localize, left h₁, right h₂]

private theorem Term.localize_rename (symbol : String) (t : Term) (ρ : Nat → Nat) (depth : Nat) :
    (t.rename ρ).localize symbol (ρ depth) = (t.localize symbol depth).rename ρ := by
  induction t generalizing ρ depth with
  | sort | bvar => rfl
  | const name => by_cases same : name = symbol <;> simp [Term.localize, Term.rename, same]
  | app _ _ left right => simp only [Term.rename, Term.localize, left, right]
  | lam _ _ domain body | pi _ _ domain body =>
    have inner := body (Term.rename.underBinder ρ) (depth + 1)
    simp only [Term.rename.underBinder] at inner
    simp only [Term.rename, Term.localize, domain, inner]

private theorem Term.localize_lift (symbol : String) (t : Term) (depth count : Nat) :
    (t.lift 0 count).localize symbol (depth + count) = (t.localize symbol depth).lift 0 count := by
  simpa only [Term.lift, Nat.zero_le, if_true] using
    t.localize_rename symbol (fun i => i + count) depth

private theorem Term.localize_substitute (symbol : String) (t : Term) {depth targetDepth : Nat}
    {σ τ : Nat → Term} (images : ∀ i, (σ i).localize symbol targetDepth = τ i)
    (anchor : τ depth = .bvar targetDepth) :
    (t.subst σ).localize symbol targetDepth = (t.localize symbol depth).subst τ := by
  induction t generalizing depth targetDepth σ τ with
  | sort => rfl
  | bvar i => exact images i
  | const name => by_cases same : name = symbol <;> simp [Term.localize, Term.subst, same, anchor]
  | app _ _ left right => simp only [Term.subst, Term.localize, left images anchor, right images anchor]
  | lam _ _ domain body | pi _ _ domain body =>
    have under : ∀ i, ((Term.subst.underBinder σ) i).localize symbol (targetDepth + 1) =
        Term.subst.underBinder τ i := by
      intro i
      cases i with
      | zero => rfl
      | succ i => simp only [Term.subst.underBinder, Term.localize_lift, images]
    have fixed : Term.subst.underBinder τ (depth + 1) = .bvar (targetDepth + 1) := by
      simp only [Term.subst.underBinder, anchor, Term.lift, Term.rename, Nat.zero_le, if_true]
    simp only [Term.subst, Term.localize, domain images anchor, body under fixed]

theorem Term.localize_instantiate (symbol : String) (body arg : Term) (depth : Nat) :
    (body.instantiate arg).localize symbol depth =
      (body.localize symbol (depth + 1)).instantiate (arg.localize symbol depth) := by
  unfold Term.instantiate
  apply Term.localize_substitute
  · intro i
    cases i <;> rfl
  · rfl

private theorem Term.localize_subst_of_omits {symbol : String} {t : Term}
    (omits : t.omits symbol = true) (depth : Nat) {σ τ : Nat → Term}
    (images : ∀ i, (σ i).localize symbol depth = τ i) :
    (t.subst σ).localize symbol depth = t.subst τ := by
  induction t generalizing depth σ τ with
  | sort => rfl
  | const name => exact Term.localize_of_omits omits depth
  | bvar i => exact images i
  | app _ _ left right =>
    obtain ⟨h₁, h₂⟩ := Bool.and_eq_true_iff.mp omits
    simp only [Term.subst, Term.localize, left h₁ depth images, right h₂ depth images]
  | lam _ _ domain body | pi _ _ domain body =>
    obtain ⟨h₁, h₂⟩ := Bool.and_eq_true_iff.mp omits
    have under : ∀ i, (Term.subst.underBinder σ i).localize symbol (depth + 1) =
        Term.subst.underBinder τ i := by
      intro i
      cases i with
      | zero => rfl
      | succ i => simp only [Term.subst.underBinder, Term.localize_lift, images]
    simp only [Term.subst, Term.localize, domain h₁ depth images, body h₂ (depth + 1) under]

theorem Rule.localize_instantiate {symbol : String} {t : Term} (omits : t.omits symbol = true)
    (values : List Term) (depth : Nat) :
    (Rule.instantiate values t).localize symbol depth =
      Rule.instantiate (values.map (Term.localize symbol depth)) t := by
  apply Term.localize_subst_of_omits omits depth
  intro i
  simp only [List.getElem?_map]
  cases values[i]? <;> rfl

def Theory.withoutConstant (symbol : String) : Theory → Theory
  | [] => []
  | .constant name A :: rest =>
    if name = symbol then withoutConstant symbol rest else .constant name A :: withoutConstant symbol rest
  | .rewrite rule :: rest => .rewrite rule :: withoutConstant symbol rest

theorem Theory.lookup_withoutConstant {symbol name : String} (different : name ≠ symbol) (theory : Theory) :
    (theory.withoutConstant symbol).lookup name = theory.lookup name := by
  induction theory with
  | nil => rfl
  | cons row rest ih =>
    cases row with
    | rewrite rule => exact ih
    | constant declared A =>
      by_cases same : declared = symbol
      · subst declared
        simp only [Theory.withoutConstant, if_pos rfl, Theory.lookup, if_neg different, if_true, ih]
      · simp only [Theory.withoutConstant, if_neg same, Theory.lookup, ih]

theorem Theory.rewrite_withoutConstant {symbol : String} {theory : Theory} {rule : Rule}
    (member : Entry.rewrite rule ∈ theory) : Entry.rewrite rule ∈ theory.withoutConstant symbol := by
  induction theory with
  | nil => cases member
  | cons row rest ih =>
    rcases List.mem_cons.mp member with same | later
    · subst row
      exact List.mem_cons_self _ _
    · cases row with
      | rewrite r => exact List.mem_cons_of_mem _ (ih later)
      | constant name A =>
        by_cases selected : name = symbol
        · simpa only [Theory.withoutConstant, if_pos selected] using ih later
        · simp only [Theory.withoutConstant, if_neg selected]
          exact List.mem_cons_of_mem _ (ih later)

/-- A global parameter can be moved into the local context when signature
    types and rule templates do not mention it. Matched values may use it. -/
def Theory.checkLocalization (theory : Theory) (symbol : String) : Bool :=
  theory.all fun
    | .constant _ A => A.omits symbol
    | .rewrite rule => rule.lhs.omits symbol && rule.rhs.omits symbol

private theorem Theory.localize_lookup_type {symbol name : String} {theory : Theory} {A : Term}
    (check : theory.checkLocalization symbol = true) (found : theory.lookup name = some A) :
    A.omits symbol = true := by
  induction theory with
  | nil => cases found
  | cons row rest ih =>
    have all := List.all_eq_true.mp check
    have tail : Theory.checkLocalization rest symbol = true :=
      List.all_eq_true.mpr fun r h => all r (List.mem_cons_of_mem _ h)
    cases row with
    | rewrite => exact ih tail found
    | constant declared B =>
      by_cases same : name = declared
      · simp only [Theory.lookup, if_pos same, Option.some.injEq] at found
        subst A
        exact all _ (List.mem_cons_self _ _)
      · exact ih tail (by simpa only [Theory.lookup, if_neg same] using found)

theorem Step.localize {symbol : String} {theory : Theory} {a b : Term}
    (check : theory.checkLocalization symbol = true) (step : Step theory a b) (depth : Nat) :
    Step (theory.withoutConstant symbol) (a.localize symbol depth) (b.localize symbol depth) := by
  induction step generalizing depth with
  | beta => rw [Term.localize_instantiate]; exact .beta
  | @rewrite rule values member length =>
    have omits : (rule.lhs.omits symbol && rule.rhs.omits symbol) = true :=
      List.all_eq_true.mp check _ member
    obtain ⟨left, right⟩ := Bool.and_eq_true_iff.mp omits
    rw [Rule.localize_instantiate left, Rule.localize_instantiate right]
    exact .rewrite (Theory.rewrite_withoutConstant member) (by simpa only [List.length_map] using length)
  | appFn _ ih => exact .appFn (ih depth)
  | appArg _ ih => exact .appArg (ih depth)
  | lamDomain _ ih => exact .lamDomain (ih depth)
  | lamBody _ ih => exact .lamBody (ih (depth + 1))
  | piDomain _ ih => exact .piDomain (ih depth)
  | piBody _ ih => exact .piBody (ih (depth + 1))

theorem Conv.localize {symbol : String} {theory : Theory} {a b : Term}
    (check : theory.checkLocalization symbol = true) (conv : Conv theory a b) (depth : Nat) :
    Conv (theory.withoutConstant symbol) (a.localize symbol depth) (b.localize symbol depth) := by
  induction conv with
  | refl => exact .refl _
  | step step => exact .step (step.localize check depth)
  | symm _ ih => exact .symm ih
  | trans _ _ left right => exact .trans left right

def Context.localize (symbol : String) (parameter : Term) : Context → Context
  | [] => [parameter]
  | A :: Γ => A.localize symbol Γ.length :: Context.localize symbol parameter Γ

private theorem Context.getLocalized {symbol : String} {parameter : Term} {Γ : Context} {i : Nat}
    {A : Term} (found : Γ[i]? = some A) :
    (Γ.localize symbol parameter)[i]? = some (A.localize symbol (Γ.length - i - 1)) := by
  induction Γ generalizing i with
  | nil => cases found
  | cons B Γ ih =>
    cases i with
    | zero =>
      simp only [List.getElem?_cons_zero, Option.some.injEq] at found
      subst A
      simp only [Context.localize, List.getElem?_cons_zero, List.length_cons, Nat.sub_zero, Nat.add_sub_cancel]
    | succ i =>
      rw [List.getElem?_cons_succ] at found
      have index : (B :: Γ).length - (i + 1) - 1 = Γ.length - i - 1 := by
        simp only [List.length_cons]
        omega
      simpa only [Context.localize, List.getElem?_cons_succ, index] using ih found

theorem Context.lookup_localize {symbol : String} {parameter : Term} {Γ : Context} {i : Nat}
    {A : Term} (found : Γ.lookup i = some A) :
    (Γ.localize symbol parameter).lookup i = some (A.localize symbol Γ.length) := by
  unfold Context.lookup at found ⊢
  cases raw : Γ[i]? with
  | none => simp [raw] at found
  | some B =>
    simp only [raw, Option.map_some', Option.some.injEq] at found
    subst A
    rw [Context.getLocalized raw, Option.map_some']
    have bound := (List.getElem?_eq_some_iff.mp raw).1
    simpa only [show Γ.length - i - 1 + (i + 1) = Γ.length by omega] using
      congrArg some (B.localize_lift symbol (Γ.length - i - 1) (i + 1)).symm

private theorem Context.getParameter (symbol : String) (parameter : Term) (Γ : Context) :
    (Γ.localize symbol parameter)[Γ.length]? = some parameter := by
  induction Γ with
  | nil => rfl
  | cons _ Γ ih => simpa only [Context.localize, List.length_cons, List.getElem?_cons_succ] using ih

theorem Context.lookup_parameter (symbol : String) {parameter : Term} (closed : parameter.isScoped 0 = true)
    (Γ : Context) : (Γ.localize symbol parameter).lookup Γ.length = some parameter := by
  simp only [Context.lookup, Context.getParameter, Option.map_some', Term.lift, Term.rename_of_closed closed]

theorem HasTy.localize {symbol : String} {parameter : Term} {theory : Theory} {Γ : Context} {t A : Term}
    (check : theory.checkLocalization symbol = true) (declared : theory.lookup symbol = some parameter)
    (closed : parameter.isScoped 0 = true) (typed : HasTy theory Γ t A) :
    HasTy (theory.withoutConstant symbol) (Γ.localize symbol parameter)
      (t.localize symbol Γ.length) (A.localize symbol Γ.length) := by
  induction typed with
  | type => exact .type
  | bvar found => exact .bvar (Context.lookup_localize found)
  | @const Γ name A found =>
    rw [Term.localize_of_omits (Theory.localize_lookup_type check found)]
    by_cases selected : name = symbol
    · subst name
      have same := Option.some.inj (found.symm.trans declared)
      subst A
      simpa only [Term.localize, if_pos rfl] using
        (HasTy.bvar (theory := theory.withoutConstant symbol) (Context.lookup_parameter symbol closed Γ))
    · simp only [Term.localize, if_neg selected]
      exact .const ((Theory.lookup_withoutConstant selected theory).trans found)
  | app _ _ fn arg => rw [Term.localize_instantiate]; exact .app fn arg
  | lam _ _ body product => exact .lam body product
  | pi _ _ domain body => exact .pi domain body
  | conv _ _ cast term required => exact .conv term required (cast.localize check _)

theorem LocalWf.localize {symbol : String} {parameter : Term} {theory : Theory} {Γ : Context}
    (check : theory.checkLocalization symbol = true) (declared : theory.lookup symbol = some parameter)
    (closed : parameter.isScoped 0 = true)
    (parameterType : HasTy (theory.withoutConstant symbol) [] parameter (.sort .type))
    (wf : LocalWf theory Γ) : LocalWf (theory.withoutConstant symbol) (Γ.localize symbol parameter) := by
  induction wf with
  | nil => exact .cons .nil parameterType
  | cons _ domain ih => exact .cons ih (domain.localize check declared closed)

/-- Evidence for replacing a signature parameter by a local assumption. -/
structure Theory.LocalParameter (theory : Theory) (symbol : String) where
  type : Term
  declared : theory.lookup symbol = some type
  independent : theory.checkLocalization symbol = true
  closed : type.isScoped 0 = true
  sorted : HasTy (theory.withoutConstant symbol) [] type (.sort .type)

def Theory.checkLocalParameter (theory : Theory) (symbol : String) (fuel : Nat) :
    Option (theory.LocalParameter symbol) := do
  let some type := theory.lookup symbol | none
  if declared : theory.lookup symbol = some type then
    if independent : theory.checkLocalization symbol = true then
      if closed : type.isScoped 0 = true then
        let .ok sorted := Reference.check (theory.withoutConstant symbol) fuel [] type (.sort .type)
          | none
        return ⟨type, declared, independent, closed, sorted.down⟩
      else none
    else none
  else none

theorem Theory.LocalParameter.transfer {theory : Theory} {symbol : String}
    (parameter : theory.LocalParameter symbol) {Γ : Context} {t A : Term}
    (wf : LocalWf theory Γ) (typed : HasTy theory Γ t A) :
    LocalWf (theory.withoutConstant symbol) (Γ.localize symbol parameter.type) ∧
      HasTy (theory.withoutConstant symbol) (Γ.localize symbol parameter.type)
        (t.localize symbol Γ.length) (A.localize symbol Γ.length) :=
  ⟨wf.localize parameter.independent parameter.declared parameter.closed parameter.sorted,
    typed.localize parameter.independent parameter.declared parameter.closed⟩

#print axioms Theory.LocalParameter.transfer
#print axioms HasTy.localize
#print axioms LocalWf.localize

end Rsx.FromDedukti.Layer
