-- provenance: ours (searched: Lean 4.36 Init/Lean.Meta and Mathlib fc4f59e5 Logic.Equiv.Defs;
-- implements Huffman & Kuncar CPP 2013 Transfer relators and Cohen, Crance & Mahboubi ESOP 2024 Trocq
-- parametricity combinators over Mathlib's Equiv)
import Mathlib.Logic.Equiv.Defs

set_option autoImplicit false

namespace Rsx.FromDedukti.Align

universe u₁ v₁ u₂ v₂ u₃ v₃ u v

/-- Function relator `(ra ===> rb)` (Huffman & Kuncar CPP 2013). -/
def RelFun {α₁ : Sort u₁} {β₁ : Sort v₁} {α₂ : Sort u₂} {β₂ : Sort v₂}
    (ra : α₁ → β₁ → Prop) (rb : α₂ → β₂ → Prop)
    (f : α₁ → α₂) (g : β₁ → β₂) : Prop :=
  ∀ x y, ra x y → rb (f x) (g y)

/-- Explicit bi-totality witness carrying forward/backward maps so higher-order function spaces
    preserve bi-totality without `Classical.choice`. -/
structure IsBiTotal {α : Sort u} {β : Sort v} (r : α → β → Prop) where
  fwd : α → β
  bwd : β → α
  rel_fwd : ∀ x, r x (fwd x)
  rel_bwd : ∀ y, r (bwd y) y

/-- Bi-uniqueness witness (`left_unique` + `right_unique`), separated from `IsBiTotal` so `propext`
    and `Quot.sound` enter only where equality or higher-order arrows require them. -/
structure IsBiUnique {α : Sort u} {β : Sort v} (r : α → β → Prop) : Prop where
  left_unique : ∀ {x₁ x₂ : α} {y : β}, r x₁ y → r x₂ y → x₁ = x₂
  right_unique : ∀ {x : α} {y₁ y₂ : β}, r x y₁ → r x y₂ → y₁ = y₂

/-- Graph relation of a Mathlib equivalence `e : α ≃ β`. -/
def EquivRel {α : Sort u} {β : Sort v} (e : α ≃ β) (x : α) (y : β) : Prop :=
  e x = y

def biTotal_of_equiv {α : Sort u} {β : Sort v} (e : α ≃ β) : IsBiTotal (EquivRel e) where
  fwd := e
  bwd := e.symm
  rel_fwd _ := rfl
  rel_bwd y := e.apply_symm_apply y

theorem biUnique_of_equiv {α : Sort u} {β : Sort v} (e : α ≃ β) : IsBiUnique (EquivRel e) where
  left_unique h₁ h₂ := e.injective (h₁.trans h₂.symm)
  right_unique h₁ h₂ := h₁.symm.trans h₂

def biTotal_iff : IsBiTotal Iff where
  fwd := id
  bwd := id
  rel_fwd _ := Iff.rfl
  rel_bwd _ := Iff.rfl

theorem biUnique_iff : IsBiUnique Iff where
  left_unique h₁ h₂ := propext (h₁.trans h₂.symm)
  right_unique h₁ h₂ := propext (h₁.symm.trans h₂)

def biTotal_relFun {α₁ : Sort u₁} {β₁ : Sort v₁} {α₂ : Sort u₂} {β₂ : Sort v₂}
    {ra : α₁ → β₁ → Prop} {rb : α₂ → β₂ → Prop}
    (ta : IsBiTotal ra) (ua : IsBiUnique ra) (tb : IsBiTotal rb) :
    IsBiTotal (RelFun ra rb) where
  fwd f y := tb.fwd (f (ta.bwd y))
  bwd g x := tb.bwd (g (ta.fwd x))
  rel_fwd f x y hxy := by
    dsimp only
    have hx : ta.bwd y = x := ua.left_unique (ta.rel_bwd y) hxy
    rw [hx]
    exact tb.rel_fwd (f x)
  rel_bwd g x y hxy := by
    dsimp only
    have hy : ta.fwd x = y := ua.right_unique (ta.rel_fwd x) hxy
    rw [hy]
    exact tb.rel_bwd (g y)

theorem biUnique_relFun {α₁ : Sort u₁} {β₁ : Sort v₁} {α₂ : Sort u₂} {β₂ : Sort v₂}
    {ra : α₁ → β₁ → Prop} {rb : α₂ → β₂ → Prop}
    (ta : IsBiTotal ra) (ub : IsBiUnique rb) :
    IsBiUnique (RelFun ra rb) where
  left_unique hf₁ hf₂ := funext fun x =>
    ub.left_unique (hf₁ x (ta.fwd x) (ta.rel_fwd x)) (hf₂ x (ta.fwd x) (ta.rel_fwd x))
  right_unique hg₁ hg₂ := funext fun y =>
    ub.right_unique (hg₁ (ta.bwd y) y (ta.rel_bwd y)) (hg₂ (ta.bwd y) y (ta.rel_bwd y))

/-- Relational application elimination. -/
theorem rel_app {α₁ : Sort u₁} {β₁ : Sort v₁} {α₂ : Sort u₂} {β₂ : Sort v₂}
    {ra : α₁ → β₁ → Prop} {rb : α₂ → β₂ → Prop}
    {f : α₁ → α₂} {g : β₁ → β₂} {x : α₁} {y : β₁}
    (hf : RelFun ra rb f g) (hx : ra x y) : rb (f x) (g y) :=
  hf x y hx

/-- Relational abstraction introduction. -/
theorem rel_lam {α₁ : Sort u₁} {β₁ : Sort v₁} {α₂ : Sort u₂} {β₂ : Sort v₂}
    {ra : α₁ → β₁ → Prop} {rb : α₂ → β₂ → Prop}
    {f : α₁ → α₂} {g : β₁ → β₂}
    (h : ∀ x y, ra x y → rb (f x) (g y)) : RelFun ra rb f g :=
  h

/-- Top-level covariant transport `S → S'` from `Iff S S'`. -/
theorem rel_mp {p q : Prop} (h : Iff p q) : p → q :=
  h.mp

/-- Non-dependent implication congruence. -/
theorem rel_imp {p₁ q₁ p₂ q₂ : Prop} (h₁ : Iff p₁ q₁) (h₂ : Iff p₂ q₂) :
    Iff (p₁ → p₂) (q₁ → q₂) :=
  ⟨fun f hq₁ => h₂.mp (f (h₁.mpr hq₁)), fun g hp₁ => h₂.mpr (g (h₁.mp hp₁))⟩

/-- Universal quantifier transfer along any bi-total relation. -/
theorem rel_forall {α : Sort u} {β : Sort v} {r : α → β → Prop} (tr : IsBiTotal r)
    {p : α → Prop} {q : β → Prop} (h : ∀ x y, r x y → Iff (p x) (q y)) :
    Iff (∀ x, p x) (∀ y, q y) :=
  ⟨fun ha y => (h (tr.bwd y) y (tr.rel_bwd y)).mp (ha (tr.bwd y)),
   fun hb x => (h x (tr.fwd x) (tr.rel_fwd x)).mpr (hb (tr.fwd x))⟩

/-! ### Higher-order rules for primitive logical constants -/

theorem rel_top : Iff True True := Iff.rfl

theorem rel_bot : Iff False False := Iff.rfl

theorem rel_not_fn : RelFun Iff Iff (fun p : Prop => p → False) Not :=
  fun _ _ hp => ⟨fun h hq => h (hp.mpr hq), fun h hp' => h (hp.mp hp')⟩

theorem rel_and_fn : RelFun Iff (RelFun Iff Iff) And And :=
  fun _ _ hp _ _ hq => ⟨fun ⟨a, b⟩ => ⟨hp.mp a, hq.mp b⟩, fun ⟨a, b⟩ => ⟨hp.mpr a, hq.mpr b⟩⟩

theorem rel_or_fn : RelFun Iff (RelFun Iff Iff) Or Or :=
  fun _ _ hp _ _ hq =>
    ⟨fun h => h.elim (fun a => Or.inl (hp.mp a)) (fun b => Or.inr (hq.mp b)),
     fun h => h.elim (fun a => Or.inl (hp.mpr a)) (fun b => Or.inr (hq.mpr b))⟩

theorem rel_imp_fn : RelFun Iff (RelFun Iff Iff) (fun p q : Prop => p → q) (fun p q : Prop => p → q) :=
  fun _ _ hp _ _ hq => rel_imp hp hq

theorem rel_eq_fn {α : Sort u} {β : Sort v} {r : α → β → Prop} (ur : IsBiUnique r) :
    RelFun r (RelFun r Iff) (@Eq α) (@Eq β) :=
  fun _ _ h₁ _ _ h₂ =>
    ⟨fun hx => ur.right_unique (hx ▸ h₁) h₂,
     fun hy => ur.left_unique h₁ (hy ▸ h₂)⟩

theorem rel_all_fn {α : Type u} {β : Type v} {r : α → β → Prop} (tr : IsBiTotal r) :
    RelFun (RelFun r Iff) Iff (fun p : α → Prop => ∀ x, p x) (fun q : β → Prop => ∀ y, q y) :=
  fun _ _ hpq => rel_forall tr hpq

theorem rel_ex_fn {α : Type u} {β : Type v} {r : α → β → Prop} (tr : IsBiTotal r) :
    RelFun (RelFun r Iff) Iff (@Exists α) (@Exists β) :=
  fun _ _ hpq =>
    ⟨fun ⟨x, hx⟩ => ⟨tr.fwd x, (hpq x (tr.fwd x) (tr.rel_fwd x)).mp hx⟩,
     fun ⟨y, hy⟩ => ⟨tr.bwd y, (hpq (tr.bwd y) y (tr.rel_bwd y)).mpr hy⟩⟩

theorem rel_ex1_fn {α : Type u} {β : Type v} {r : α → β → Prop}
    (tr : IsBiTotal r) (ur : IsBiUnique r) :
    RelFun (RelFun r Iff) Iff
      (fun p : α → Prop => ∃ x, p x ∧ ∀ y, p y → y = x)
      (fun q : β → Prop => ∃ x, q x ∧ ∀ y, q y → y = x) :=
  fun _ _ hpq =>
    ⟨fun ⟨x, hx, huniq⟩ =>
      ⟨tr.fwd x,
       (hpq x (tr.fwd x) (tr.rel_fwd x)).mp hx,
       fun y' hy' =>
         have hy : _ := (hpq (tr.bwd y') y' (tr.rel_bwd y')).mpr hy'
         have hEq : tr.bwd y' = x := huniq (tr.bwd y') hy
         ur.right_unique (hEq ▸ tr.rel_bwd y') (tr.rel_fwd x)⟩,
     fun ⟨y, hy, huniq⟩ =>
      ⟨tr.bwd y,
       (hpq (tr.bwd y) y (tr.rel_bwd y)).mpr hy,
       fun x' hx' =>
         have hx'' : _ := (hpq x' (tr.fwd x') (tr.rel_fwd x')).mp hx'
         have hEq : tr.fwd x' = y := huniq (tr.fwd x') hx''
         ur.left_unique (hEq ▸ tr.rel_fwd x') (tr.rel_bwd y)⟩⟩

/-! ### Homomorphism-to-RelFun lemmas for constant alignment rules -/

theorem relVal_of_symm {α : Type u} {β : Type v} (e : α ≃ β)
    {c : α} {c' : β} (h : e.symm c' = c) : EquivRel e c c' := by
  rw [EquivRel, ← h, e.apply_symm_apply]

theorem relFun₁_of_symm {α₁ : Type u₁} {β₁ : Type v₁} {α₂ : Type u₂} {β₂ : Type v₂}
    (e₁ : α₁ ≃ β₁) (e₂ : α₂ ≃ β₂) {f : α₁ → α₂} {f' : β₁ → β₂}
    (h : ∀ y₁, f (e₁.symm y₁) = e₂.symm (f' y₁)) :
    RelFun (EquivRel e₁) (EquivRel e₂) f f' := by
  intro x₁ y₁ hx₁
  have hx : x₁ = e₁.symm y₁ := by rw [← hx₁, e₁.symm_apply_apply]
  rw [EquivRel, hx, h y₁, e₂.apply_symm_apply]

theorem relFun₂_of_symm {α₁ : Type u₁} {β₁ : Type v₁} {α₂ : Type u₂} {β₂ : Type v₂}
    {α₃ : Type u₃} {β₃ : Type v₃}
    (e₁ : α₁ ≃ β₁) (e₂ : α₂ ≃ β₂) (e₃ : α₃ ≃ β₃)
    {f : α₁ → α₂ → α₃} {f' : β₁ → β₂ → β₃}
    (h : ∀ y₁ y₂, f (e₁.symm y₁) (e₂.symm y₂) = e₃.symm (f' y₁ y₂)) :
    RelFun (EquivRel e₁) (RelFun (EquivRel e₂) (EquivRel e₃)) f f' := by
  intro x₁ y₁ hx₁ x₂ y₂ hx₂
  have h₁ : x₁ = e₁.symm y₁ := by rw [← hx₁, e₁.symm_apply_apply]
  have h₂ : x₂ = e₂.symm y₂ := by rw [← hx₂, e₂.symm_apply_apply]
  rw [EquivRel, h₁, h₂, h y₁ y₂, e₃.apply_symm_apply]

theorem relPred₁_of_symm {α₁ : Type u₁} {β₁ : Type v₁}
    (e₁ : α₁ ≃ β₁) {p : α₁ → Prop} {p' : β₁ → Prop}
    (h : ∀ y₁, Iff (p (e₁.symm y₁)) (p' y₁)) :
    RelFun (EquivRel e₁) Iff p p' := by
  intro x₁ y₁ hx₁
  have h₁ : x₁ = e₁.symm y₁ := by rw [← hx₁, e₁.symm_apply_apply]
  rw [h₁]
  exact h y₁

theorem relPred₂_of_symm {α₁ : Type u₁} {β₁ : Type v₁} {α₂ : Type u₂} {β₂ : Type v₂}
    (e₁ : α₁ ≃ β₁) (e₂ : α₂ ≃ β₂) {p : α₁ → α₂ → Prop} {p' : β₁ → β₂ → Prop}
    (h : ∀ y₁ y₂, Iff (p (e₁.symm y₁) (e₂.symm y₂)) (p' y₁ y₂)) :
    RelFun (EquivRel e₁) (RelFun (EquivRel e₂) Iff) p p' := by
  intro x₁ y₁ hx₁ x₂ y₂ hx₂
  have h₁ : x₁ = e₁.symm y₁ := by rw [← hx₁, e₁.symm_apply_apply]
  have h₂ : x₂ = e₂.symm y₂ := by rw [← hx₂, e₂.symm_apply_apply]
  rw [h₁, h₂]
  exact h y₁ y₂

theorem relFun₃_of_symm {α₁ : Type u₁} {β₁ : Type v₁} {α₂ : Type u₂} {β₂ : Type v₂}
    {α₃ : Type u₃} {β₃ : Type v₃} {α₄ : Type u} {β₄ : Type v}
    (e₁ : α₁ ≃ β₁) (e₂ : α₂ ≃ β₂) (e₃ : α₃ ≃ β₃) (e₄ : α₄ ≃ β₄)
    {f : α₁ → α₂ → α₃ → α₄} {f' : β₁ → β₂ → β₃ → β₄}
    (h : ∀ y₁ y₂ y₃, f (e₁.symm y₁) (e₂.symm y₂) (e₃.symm y₃) = e₄.symm (f' y₁ y₂ y₃)) :
    RelFun (EquivRel e₁) (RelFun (EquivRel e₂) (RelFun (EquivRel e₃) (EquivRel e₄))) f f' := by
  intro x₁ y₁ hx₁ x₂ y₂ hx₂ x₃ y₃ hx₃
  have h₁ : x₁ = e₁.symm y₁ := by rw [← hx₁, e₁.symm_apply_apply]
  have h₂ : x₂ = e₂.symm y₂ := by rw [← hx₂, e₂.symm_apply_apply]
  have h₃ : x₃ = e₃.symm y₃ := by rw [← hx₃, e₃.symm_apply_apply]
  rw [EquivRel, h₁, h₂, h₃, h y₁ y₂ y₃, e₄.apply_symm_apply]

end Rsx.FromDedukti.Align
