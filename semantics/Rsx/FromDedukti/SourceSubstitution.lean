-- provenance: ours (searched: Layer.lean, KindShape.lean and Preservation.lean)
import Layer

set_option autoImplicit false

namespace Rsx.FromDedukti.Layer.Term

theorem lift_one (t : Term) : t.lift 0 1 = t.rename Nat.succ := by
  simp only [lift, Nat.zero_le, if_true, Nat.succ_eq_add_one]

theorem rename_comp (t : Term) (ρ τ : Nat → Nat) :
    (t.rename ρ).rename τ = t.rename (fun i => τ (ρ i)) := by
  have under (ρ τ : Nat → Nat) :
      (fun i => rename.underBinder τ (rename.underBinder ρ i)) =
        rename.underBinder (fun i => τ (ρ i)) := by
    funext i
    cases i <;> rfl
  induction t generalizing ρ τ with
  | sort | const | bvar => rfl
  | app _ _ left right => simp only [rename, left, right]
  | lam _ _ left right | pi _ _ left right => simp only [rename, left, right, under]

theorem subst_rename (t : Term) (ρ : Nat → Nat) (σ : Nat → Term) :
    (t.rename ρ).subst σ = t.subst (fun i => σ (ρ i)) := by
  have under (ρ : Nat → Nat) (σ : Nat → Term) :
      (fun i => subst.underBinder σ (rename.underBinder ρ i)) =
        subst.underBinder (fun i => σ (ρ i)) := by
    funext i
    cases i <;> rfl
  induction t generalizing ρ σ with
  | sort | const | bvar => rfl
  | app _ _ left right => simp only [rename, subst, left, right]
  | lam _ _ left right | pi _ _ left right => simp only [rename, subst, left, right, under]

theorem renameUnder_lift (t : Term) (ρ : Nat → Nat) :
    (t.lift 0 1).rename (rename.underBinder ρ) = (t.rename ρ).lift 0 1 := by
  simp only [lift_one, rename_comp]
  rfl

theorem rename_subst (t : Term) (σ : Nat → Term) (ρ : Nat → Nat) :
    (t.subst σ).rename ρ = t.subst (fun i => (σ i).rename ρ) := by
  have under (σ : Nat → Term) (ρ : Nat → Nat) :
      (fun i => (subst.underBinder σ i).rename (rename.underBinder ρ)) =
        subst.underBinder (fun i => (σ i).rename ρ) := by
    funext i
    cases i with
    | zero => rfl
    | succ i => exact renameUnder_lift (σ i) ρ
  induction t generalizing σ ρ with
  | sort | const | bvar => rfl
  | app _ _ left right => simp only [rename, subst, left, right]
  | lam _ _ left right | pi _ _ left right => simp only [rename, subst, left, right, under]

theorem substUnder_lift (t : Term) (σ : Nat → Term) :
    (t.lift 0 1).subst (subst.underBinder σ) = (t.subst σ).lift 0 1 := by
  simp only [lift_one, subst_rename, rename_subst]
  congr 1
  funext i
  exact lift_one (σ i)

theorem subst_comp (t : Term) (σ τ : Nat → Term) :
    (t.subst σ).subst τ = t.subst (fun i => (σ i).subst τ) := by
  have under (σ τ : Nat → Term) :
      (fun i => (subst.underBinder σ i).subst (subst.underBinder τ)) =
        subst.underBinder (fun i => (σ i).subst τ) := by
    funext i
    cases i with
    | zero => rfl
    | succ i => exact substUnder_lift (σ i) τ
  induction t generalizing σ τ with
  | sort | const | bvar => rfl
  | app _ _ left right => simp only [subst, left, right]
  | lam _ _ left right | pi _ _ left right => simp only [subst, left, right, under]

theorem subst_bvar (t : Term) : t.subst .bvar = t := by
  have under : subst.underBinder .bvar = .bvar := by
    funext i
    cases i with
    | zero => rfl
    | succ i => exact lift_one (.bvar i)
  induction t with
  | sort | const | bvar => rfl
  | app _ _ left right => simp only [subst, left, right]
  | lam _ _ left right | pi _ _ left right => simp only [subst, under, left, right]

theorem subst_agree {t : Term} {depth : Nat} (inScope : t.isScoped depth = true)
    {σ τ : Nat → Term} (same : ∀ i, i < depth → σ i = τ i) : t.subst σ = t.subst τ := by
  induction t generalizing depth σ τ with
  | sort | const => rfl
  | bvar i => exact same i (of_decide_eq_true inScope)
  | app _ _ fn arg =>
    obtain ⟨left, right⟩ := Bool.and_eq_true_iff.mp inScope
    rw [subst, subst, fn left same, arg right same]
  | lam _ _ domain body | pi _ _ domain body =>
    obtain ⟨left, right⟩ := Bool.and_eq_true_iff.mp inScope
    have under : ∀ i, i < depth + 1 → subst.underBinder σ i = subst.underBinder τ i := by
      intro i bound
      cases i with
      | zero => rfl
      | succ i =>
        have inner : i < depth := Nat.lt_of_succ_lt_succ bound
        simp only [subst.underBinder, same i inner]
    rw [subst, subst, domain left same, body right under]

theorem subst_of_scoped {t : Term} {depth : Nat} (inScope : t.isScoped depth = true)
    {σ : Nat → Term} (fixed : ∀ i, i < depth → σ i = .bvar i) : t.subst σ = t := by
  rw [subst_agree inScope fixed, subst_bvar]

theorem rename_of_closed {t : Term} (inScope : t.isScoped 0 = true) (ρ : Nat → Nat) :
    t.rename ρ = t := by
  rw [← (t.rename ρ).subst_bvar, subst_rename]
  exact subst_of_scoped inScope (fun _ impossible => (Nat.not_lt_zero _ impossible).elim)

theorem rename_instantiate (body arg : Term) (ρ : Nat → Nat) :
    (body.instantiate arg).rename ρ =
      (body.rename (rename.underBinder ρ)).instantiate (arg.rename ρ) := by
  simp only [instantiate, rename_subst, subst_rename]
  congr 1
  funext i
  cases i <;> rfl

theorem instantiate_lift (t arg : Term) : (t.lift 0 1).instantiate arg = t := by
  simp only [lift_one, instantiate, subst_rename]
  exact t.subst_bvar

theorem subst_instantiate (body arg : Term) (σ : Nat → Term) :
    (body.instantiate arg).subst σ =
      (body.subst (subst.underBinder σ)).instantiate (arg.subst σ) := by
  simp only [instantiate, subst_comp]
  congr 1
  funext i
  cases i with
  | zero => rfl
  | succ i => exact ((σ i).instantiate_lift (arg.subst σ)).symm

#print axioms rename_instantiate
#print axioms subst_instantiate

end Rsx.FromDedukti.Layer.Term
