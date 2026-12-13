import HolRulesE1
import Mathlib.Algebra.Field.MinimalAxioms
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.CompleteField
import Mathlib.Algebra.Order.Ring.Cast
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Basic.Real.Sign
import Mathlib.Data.Nat.Dist
import Mathlib.Data.Int.ModEq
import Mathlib.Data.Nat.ModEq
import Mathlib.RingTheory.Int.Basic
import Mathlib.Data.Set.Card
import Mathlib.Data.Set.Prod
import Mathlib.Data.Set.Pairwise.Basic
import Mathlib.Order.Interval.Set.Defs
import Mathlib.Order.SetNotation

set_option autoImplicit false

namespace Rsx.FromDedukti.Align.HolE2

open Polyproof.HolInhabited (Set El)
open Polyproof.HolPointed
open HolE1 (holSel holSel_valid)

private theorem wellFounded_iff_induction {A : Type} {r : A → A → Prop} :
    WellFounded r ↔
      ∀ P : A → Prop, (∀ x, (∀ y, r y x → P y) → P x) → ∀ x, P x :=
  ⟨fun hw _ h x => hw.induction x h,
   fun h => ⟨h (Acc r) (fun x hx => Acc.intro x hx)⟩⟩

/-- Transfer the induction characterization of HOL's well-founded relations. -/
theorem rel_wf (hWF : Stmt.WF_IND) (a : Set) {B : Type} (R : El a → B → Prop)
    (total : IsBiTotal R) (unique : IsBiUnique R) :
    RelFun (RelFun R (RelFun R Iff)) Iff (dk_WF a) (@WellFounded B) := by
  intro f g hfg
  have hf : dk_WF a f =
      (∀ P : El a → Prop, (∀ x, (∀ y, f y x → P y) → P x) → ∀ x, P x) :=
    hWF holSel holSel_valid a f
  change dk_WF a f ↔ WellFounded g
  rw [hf, wellFounded_iff_induction]
  refine rel_forall (biTotal_relFun total unique biTotal_iff) ?_
  intro p q hpq
  refine rel_imp (rel_forall total ?_) (rel_forall total hpq)
  intro x y hxy
  refine rel_imp (rel_forall total ?_) (hpq x y hxy)
  intro x' y' hxy'
  exact rel_imp (hfg x' y' hxy' x y hxy) (hpq x' y' hxy')

/-- Natural divisibility, characterized directly over HOL natural multiplication. -/
theorem rel_num_divides (c5 : Premise.Cut_5)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hDvd : Stmt.divides) :
    RelFun (EquivRel (HolE1.numEquiv (Premise.lift_5_1 c5) hInd hNotSuc hSucInj))
      (RelFun (EquivRel (HolE1.numEquiv (Premise.lift_5_1 c5) hInd hNotSuc hSucInj)) Iff)
      (dk_num_divides holSel holSel_valid c5) (@Dvd.dvd Nat Nat.instDvd) := by
  let c1 := Premise.lift_5_1 c5
  let e := HolE1.numEquiv c1 hInd hNotSuc hSucInj
  intro x m hxm y n hyn
  have hd : dk_num_divides holSel holSel_valid c5 x y =
      (∃ z, y = dkEsc_123_124_42_124_125 holSel holSel_valid c1 x z) :=
    hDvd holSel holSel_valid c5 y x
  change dk_num_divides holSel holSel_valid c5 x y ↔ ∃ k, n = m * k
  rw [hd]
  refine rel_ex_fn (biTotal_of_equiv e) _ _ ?_
  intro z k hzk
  exact rel_eq_fn (biUnique_of_equiv e) y n hyn _ _ (HolE1.rel_mul c1 hInd hNotSuc hSucInj hAdd hMul
    x m hxm z k hzk)

/-- Existential image over native Mathlib sets. -/
theorem rel_image (hIn : Stmt.IN) (hImage : Stmt.IN_IMAGE) (a b : Set) {A B : Type}
    (ra : El a → A → Prop) (rb : El b → B → Prop)
    (total : IsBiTotal ra) (unique : IsBiUnique rb) :
    RelFun (RelFun ra rb) (RelFun (RelFun ra Iff) (RelFun rb Iff))
      (dk_IMAGE a b) (fun f s y => y ∈ _root_.Set.image f (.ofPred s)) := by
  intro f g hfg s t hst z z' hzz'
  change dk_IMAGE a b f s z ↔ ∃ y, t y ∧ g y = z'
  rw [← hIn holSel holSel_valid b (dk_IMAGE a b f s) z,
    hImage holSel holSel_valid a b z s f]
  refine rel_ex_fn total _ _ ?_
  intro x y hxy
  change (z = f x ∧ dk_IN a x s) ↔ (t y ∧ g y = z')
  rw [hIn holSel holSel_valid a s x]
  have he := rel_eq_fn unique z z' hzz' (f x) (g y) (hfg x y hxy)
  exact (rel_and_fn _ _ he _ _ (hst x y hxy)).trans
    ⟨fun ⟨he, hm⟩ => ⟨hm, he.symm⟩, fun ⟨hm, he⟩ => ⟨he.symm, hm⟩⟩

/-- The predicate representation at the boundary of Mathlib's subset relation. -/
theorem rel_subset (hIn : Stmt.IN) (hSubset : Stmt.SUBSET) (a : Set) {A : Type}
    (r : El a → A → Prop) (total : IsBiTotal r) :
    RelFun (RelFun r Iff) (RelFun (RelFun r Iff) Iff) (dk_SUBSET a)
      (fun s t => (_root_.Set.ofPred s : _root_.Set A) ⊆ .ofPred t) := by
  intro s s' hs t t' ht
  change dk_SUBSET a s t ↔ ∀ y, s' y → t' y
  rw [hSubset holSel holSel_valid a s t]
  refine rel_forall total ?_
  intro x y hxy
  change (dk_IN a x s → dk_IN a x t) ↔ (s' y → t' y)
  rw [hIn holSel holSel_valid a s x, hIn holSel holSel_valid a t x]
  exact rel_imp (hs x y hxy) (ht x y hxy)

theorem rel_gspec (h : Stmt.GSPEC) (a : Set) {A : Type} (r : El a → A → Prop) :
    RelFun (RelFun r Iff) (RelFun r Iff) (dk_GSPEC a) (fun p : A → Prop => p) := by
  intro p q hp
  rw [h holSel holSel_valid a p]
  exact hp

theorem rel_setspec (h : Stmt.SETSPEC) (a : Set) {A : Type}
    (r : El a → A → Prop) (unique : IsBiUnique r) :
    RelFun r (RelFun Iff (RelFun r Iff)) (dk_SETSPEC a) (fun x p y => p ∧ x = y) := by
  intro v x hv p q hp t y ht
  rw [h holSel holSel_valid a p v t]
  exact rel_and_fn _ _ hp _ _ (rel_eq_fn unique _ _ hv _ _ ht)

theorem rel_comp (h : Stmt.o_DEF) (a b d : Set) {A B D : Type}
    (r : El a → A → Prop) (s : El b → B → Prop) (t : El d → D → Prop) :
    RelFun (RelFun s t) (RelFun (RelFun r s) (RelFun r t))
      (dk_o a b d) (fun (f : B → D) (g : A → B) => f ∘ g) := by
  intro f f' hf g g' hg x y hxy
  change t (dk_o a b d f g x) (f' (g' y))
  rw [h holSel holSel_valid a b d f g]
  exact hf (g x) (g' y) (hg x y hxy)

theorem rel_disjoint (hIn : Stmt.IN) (hDis : Stmt.IN_DISJOINT)
    (a : Set) {A : Type} (r : El a → A → Prop) (total : IsBiTotal r) :
    RelFun (RelFun r Iff) (RelFun (RelFun r Iff) Iff) (dk_DISJOINT a)
      (fun s t => Disjoint (_root_.Set.ofPred s) (.ofPred t)) := by
  intro s s' hss' t t' htt'
  change dk_DISJOINT a s t ↔ Disjoint (_root_.Set.ofPred s') (.ofPred t')
  rw [hDis holSel holSel_valid a s t, _root_.Set.disjoint_left]
  constructor
  · intro hd x hx hy
    let y := total.bwd x
    exact hd ⟨y,
      Eq.mpr (hIn holSel holSel_valid a s y) ((hss' y x (total.rel_bwd x)).mpr hx),
      Eq.mpr (hIn holSel holSel_valid a t y) ((htt' y x (total.rel_bwd x)).mpr hy)⟩
  · rintro hd ⟨y, hx, hy⟩
    let x := total.fwd y
    exact hd ((hss' y x (total.rel_fwd y)).mp (Eq.mp (hIn holSel holSel_valid a s y) hx))
      ((htt' y x (total.rel_fwd y)).mp (Eq.mp (hIn holSel holSel_valid a t y) hy))

theorem rel_psubset (hIn : Stmt.IN) (hSub : Stmt.SUBSET) (hPSub : Stmt.PSUBSET)
    (a : Set) {A : Type} (r : El a → A → Prop) (total : IsBiTotal r) :
    RelFun (RelFun r Iff) (RelFun (RelFun r Iff) Iff) (dk_PSUBSET a)
      (fun s t => (_root_.Set.ofPred s : _root_.Set A) ⊂ .ofPred t) := by
  intro s s' hss' t t' htt'
  change dk_PSUBSET a s t ↔ (_root_.Set.ofPred s' : _root_.Set A) ⊂ .ofPred t'
  rw [hPSub holSel holSel_valid a s t, _root_.Set.ssubset_iff_subset_ne]
  exact and_congr (rel_subset hIn hSub a r total s s' hss' t t' htt')
    (not_congr ((rel_eq_fn (biUnique_relFun total biUnique_iff) s s' hss' t t' htt').trans
      ⟨congrArg _root_.Set.ofPred, _root_.Set.ofPred.inj⟩))

/-- HOL empty predicate on the Mathlib set boundary. -/
theorem rel_empty (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (a : Set) {A : Type}
    (r : El a → A → Prop) :
    RelFun r Iff (dk_EMPTY a) (fun y => y ∈ (∅ : _root_.Set A)) := by
  intro x y hxy
  change dk_EMPTY a x ↔ False
  have he := hEmpty holSel holSel_valid a x
  change ¬ dk_IN a x (dk_EMPTY a) at he
  rw [← hIn holSel holSel_valid a (dk_EMPTY a) x]
  exact iff_false_intro he

/-- Insert a related element into the two related set predicates. -/
theorem rel_insert (hIn : Stmt.IN) (hInsert : Stmt.IN_INSERT) (a : Set) {A : Type}
    (r : El a → A → Prop) (unique : IsBiUnique r) :
    RelFun r (RelFun (RelFun r Iff) (RelFun r Iff)) (dk_INSERT a)
      (fun y t z => z ∈ (insert y (_root_.Set.ofPred t) : _root_.Set A)) := by
  intro x y hxy s t hst u v huv
  change dk_INSERT a x s u ↔ v = y ∨ t v
  rw [← hIn holSel holSel_valid a (dk_INSERT a x s) u, hInsert holSel holSel_valid a u x s]
  change (u = x ∨ dk_IN a u s) ↔ (v = y ∨ t v)
  rw [hIn holSel holSel_valid a s u]
  exact rel_or_fn _ _ (rel_eq_fn unique u v huv x y hxy) _ _ (hst u v huv)

/-- The finite predicates coincide by induction on insertion on each side. -/
theorem rel_finite (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hInd : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (a : Set) {A : Type}
    (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun r Iff) Iff (dk_FINITE a) (fun t => (_root_.Set.ofPred t).Finite) := by
  let sr := biTotal_relFun total unique biTotal_iff
  let su := biUnique_relFun total biUnique_iff
  have hEmptyRel := rel_empty hIn hEmpty a r
  have hInsertRel := rel_insert hIn hInsert a r unique
  intro s t hst
  change dk_FINITE a s ↔ (_root_.Set.ofPred t).Finite
  constructor
  · intro hs
    have h := hInd holSel holSel_valid a
      (fun u => ∀ v, RelFun r Iff u v → (_root_.Set.ofPred v).Finite)
    refine h ⟨?_, ?_⟩ s hs t hst
    · intro v hv
      rw [← su.right_unique hEmptyRel hv]
      exact _root_.Set.finite_empty
    · intro x u ih v hv
      let y := total.fwd x
      let v₀ := sr.fwd u
      have hv₀ := sr.rel_fwd u
      rw [← su.right_unique (hInsertRel x y (total.rel_fwd x) u v₀ hv₀) hv]
      exact (ih v₀ hv₀).insert y
  · intro ht
    refine _root_.Set.Finite.induction_on
      (motive := fun v _ => ∀ u, RelFun r Iff u (fun y => y ∈ v) → dk_FINITE a u)
      (.ofPred t) ht ?_ ?_ s hst
    · intro u hu
      rw [← su.left_unique hEmptyRel hu]
      exact (hRules holSel holSel_valid a).1
    · intro y v _ _ ih u hu
      let x := total.bwd y
      let u₀ := sr.bwd (fun z => z ∈ v)
      have hu₀ := sr.rel_bwd (fun z => z ∈ v)
      rw [← su.left_unique (hInsertRel x y (total.rel_bwd y) u₀ _ hu₀) hu]
      exact (hRules holSel holSel_valid a).2 x u₀ (ih u₀ hu₀)

theorem rel_infinite (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hInd : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hInfinite : Stmt.INFINITE) (a : Set)
    {A : Type} (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun r Iff) Iff (dk_INFINITE a) (fun s => (_root_.Set.ofPred s).Infinite) := by
  intro s t hst
  change dk_INFINITE a s ↔ ¬(_root_.Set.ofPred t).Finite
  rw [hInfinite holSel holSel_valid a s]
  exact not_congr (rel_finite hIn hEmpty hInsert hInd hRules a r total unique s t hst)

private theorem finsum_of_finite (a b : Set) {A B : Type} [AddCommMonoid B] (e : El b ≃ B)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hCond : Stmt.COND_CLAUSES) (r : El a → A → Prop)
    (total : IsBiTotal r) (unique : IsBiUnique r)
    (hFinite : RelFun (RelFun r Iff) Iff (dk_FINITE a) (fun t => (_root_.Set.ofPred t).Finite))
    (zero : El b) (add : El b → El b → El b)
    (sum : (El a → Prop) → (El a → El b) → El b)
    (hBase : ∀ f, sum (dk_EMPTY a) f = zero)
    (hStep : ∀ x f s, dk_FINITE a s → sum (dk_INSERT a x s) f =
      dk_COND holSel b (dk_IN a x s) (sum s f) (add (f x) (sum s f)))
    (hZero : EquivRel e zero 0)
    (hAdd : RelFun (EquivRel e) (RelFun (EquivRel e) (EquivRel e)) add (fun x y : B => x + y))
    (f : El a → El b) (g : A → B) (hfg : RelFun r (EquivRel e) f g)
    (t : _root_.Set A) (ht : t.Finite) (s : El a → Prop)
    (hst : RelFun r Iff s (fun y => y ∈ t)) :
    EquivRel e (sum s f) (∑ᶠ y ∈ t, g y) := by
  let sr := biTotal_relFun total unique biTotal_iff
  let su := biUnique_relFun total biUnique_iff
  refine _root_.Set.Finite.induction_on
    (motive := fun v _ => ∀ u, RelFun r Iff u (fun y => y ∈ v) →
      EquivRel e (sum u f) (∑ᶠ y ∈ v, g y))
    t ht ?_ ?_ s hst
  · intro u hu
    rw [← su.left_unique (rel_empty hIn hEmpty a r) hu, hBase f, finsum_mem_empty]
    exact hZero
  · intro y v hy hv ih u hu
    let x := total.bwd y
    let u₀ := sr.bwd (fun z => z ∈ v)
    have hu₀ := sr.rel_bwd (fun z => z ∈ v)
    have hf : dk_FINITE a u₀ := (hFinite u₀ _ hu₀).mpr (by exact hv)
    have hx : ¬ dk_IN a x u₀ := by
      rw [hIn holSel holSel_valid a u₀ x]
      exact fun hx => hy ((hu₀ x y (total.rel_bwd y)).mp hx)
    have hp : dk_IN a x u₀ = False := propext (iff_false_intro hx)
    let n := sum u₀ f
    have hSum := hStep x f u₀ hf
    rw [hp, (hCond holSel holSel_valid b n (add (f x) n)).2] at hSum
    have he := su.left_unique (rel_insert hIn hInsert a r unique x y (total.rel_bwd y) u₀ _ hu₀) hu
    rw [← he, hSum, finsum_mem_insert g hy hv]
    exact hAdd _ _ (hfg x y (total.rel_bwd y)) _ _ (ih u₀ hu₀)

private theorem rel_finsum (a b : Set) {A B : Type} [AddCommMonoid B] (e : El b ≃ B)
    (hCond : Stmt.COND_CLAUSES) (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY)
    (hInsert : Stmt.IN_INSERT) (hInd : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES)
    (hInSupport : Stmt.IN_SUPPORT) (hElim : Stmt.IN_ELIM_THM)
    (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r)
    (zero : El b) (add : El b → El b → El b)
    (sum : (El a → Prop) → (El a → El b) → El b)
    (hBase : ∀ f, sum (dk_EMPTY a) f = zero)
    (hStep : ∀ x f s, dk_FINITE a s → sum (dk_INSERT a x s) f =
      dk_COND holSel b (dk_IN a x s) (sum s f) (add (f x) (sum s f)))
    (hSupport : ∀ f s, sum (dk_support holSel a b add f s) f = sum s f)
    (hNeutral : dk_neutral holSel b add = zero)
    (hDegenerate : ∀ f s,
      (¬ dk_FINITE a (dk_GSPEC a (fun z => ∃ x, dk_SETSPEC a z (dk_IN a x s ∧ f x ≠ zero) x))) →
        sum s f = zero)
    (hZero : EquivRel e zero 0)
    (hAdd : RelFun (EquivRel e) (RelFun (EquivRel e) (EquivRel e)) add (fun x y : B => x + y)) :
    RelFun (RelFun r Iff) (RelFun (RelFun r (EquivRel e)) (EquivRel e))
      sum (fun t g => ∑ᶠ y ∈ _root_.Set.ofPred t, g y) := by
  have hFinite := rel_finite hIn hEmpty hInsert hInd hRules a r total unique
  intro s t hst f g hfg
  let holSupport := dk_support holSel a b add f s
  let tSet := _root_.Set.ofPred t
  let tSupport := tSet ∩ Function.support g
  let p := fun x => dk_IN a x s ∧ f x ≠ zero
  have hp (x : El a) : holSupport x = p x := by
    rw [← hIn holSel holSel_valid a holSupport x,
      hInSupport holSel holSel_valid a b add f x s, hNeutral]
  have hs : RelFun r Iff holSupport (fun y => y ∈ tSupport) := by
    intro x y hxy
    rw [hp x]
    change (dk_IN a x s ∧ f x ≠ zero) ↔ (t y ∧ g y ≠ 0)
    rw [hIn holSel holSel_valid a s x]
    exact rel_and_fn _ _ (hst x y hxy) _ _ (rel_not_fn _ _
      (rel_eq_fn (biUnique_of_equiv e) _ _ (hfg x y hxy) _ _ hZero))
  change EquivRel e (sum s f) (∑ᶠ y ∈ tSet, g y)
  by_cases ht : tSupport.Finite
  · rw [← hSupport f s, ← finsum_mem_inter_support g tSet]
    exact finsum_of_finite a b e hIn hEmpty hInsert hCond r total unique hFinite zero add sum
      hBase hStep hZero hAdd f g hfg tSupport ht holSupport hs
  · have hInf : ¬ dk_FINITE a holSupport := fun h => ht ((hFinite holSupport _ hs).mp h)
    have hg : (dk_GSPEC a (fun z => ∃ x, dk_SETSPEC a z (p x) x)) = holSupport :=
      funext fun x => ((hElim holSel holSel_valid a).2.2.2.1 p x).trans (hp x).symm
    have hDeg := hDegenerate f s
    change (¬ dk_FINITE a (dk_GSPEC a (fun z => ∃ x, dk_SETSPEC a z (p x) x))) →
      sum s f = zero at hDeg
    rw [hg] at hDeg
    rw [hDeg hInf, finsum_mem_eq_zero_of_infinite (_root_.Set.not_finite.mp ht)]
    exact hZero

/-- HOL natural finite-support sum on the predicate boundary of Mathlib finsum. -/
theorem rel_nsum (c : Premise.Cut_1)
    (hIndNum : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hCond : Stmt.COND_CLAUSES)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hInd : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES)
    (hClauses : Stmt.NSUM_CLAUSES) (hSupport : Stmt.NSUM_SUPPORT)
    (hInSupport : Stmt.IN_SUPPORT) (hNeutral : Stmt.NEUTRAL_ADD)
    (hDegenerate : Stmt.NSUM_DEGENERATE) (hElim : Stmt.IN_ELIM_THM)
    (a : Set) {A : Type} (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun r Iff)
      (RelFun (RelFun r (EquivRel (HolE1.numEquiv c hIndNum hNotSuc hSucInj)))
        (EquivRel (HolE1.numEquiv c hIndNum hNotSuc hSucInj)))
      (dk_nsum holSel holSel_valid c a) (fun t g => ∑ᶠ y ∈ _root_.Set.ofPred t, g y) := by
  let e := HolE1.numEquiv c hIndNum hNotSuc hSucInj
  let clauses := hClauses holSel holSel_valid c a a
  exact rel_finsum a (dk_num holSel holSel_valid c) e hCond hIn hEmpty hInsert hInd hRules
    hInSupport hElim r total unique (HolE1.holZero c) (dkEsc_123_124_43_124_125 holSel holSel_valid c)
    (dk_nsum holSel holSel_valid c a) clauses.1 clauses.2 (hSupport holSel holSel_valid c a)
    (hNeutral holSel holSel_valid c) (hDegenerate holSel holSel_valid c a) (relVal_of_symm e rfl)
    (HolE1.rel_add c hIndNum hNotSuc hSucInj hAdd)

/-- Transport the HOL choice-backed fold, including its value on infinite sets. -/
noncomputable def cardByConjugation (c : Premise.Cut_1) (a : Set) {A : Type}
    {r : El a → A → Prop} (total : IsBiTotal r) (unique : IsBiUnique r)
    (e : HolE1.HolNum c ≃ Nat) (t : A → Prop) : Nat :=
  let s := (biTotal_relFun total unique biTotal_iff).bwd t
  e (dk_ITSET holSel a (dk_num holSel holSel_valid c)
    (fun _ => dk_SUC holSel holSel_valid c) s (HolE1.holZero c))

/-- The finite-set characterization does not determine the value on infinite sets.
Keep the choice in HOL's fold while exposing a native predicate-to-Nat function. -/
theorem rel_card (c : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (a : Set) {A : Type} (r : El a → A → Prop)
    (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun r Iff) (EquivRel (HolE1.numEquiv c hInd hNotSuc hSucInj))
      (dk_CARD holSel holSel_valid c a)
      (cardByConjugation c a total unique (HolE1.numEquiv c hInd hNotSuc hSucInj)) := by
  intro s t hst
  have hEq := (biUnique_relFun total biUnique_iff).left_unique hst
    ((biTotal_relFun total unique biTotal_iff).rel_bwd t)
  change HolE1.numEquiv c hInd hNotSuc hSucInj (dk_CARD holSel holSel_valid c a s) =
    cardByConjugation c a total unique (HolE1.numEquiv c hInd hNotSuc hSucInj) t
  rw [hCard holSel holSel_valid c a s, hEq]
  rfl

/-- An inclusive HOL numeral segment is the native closed interval of naturals. -/
theorem rel_numseg (c : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hLe : Stmt.LE) (hIn : Stmt.IN) (hSeg : Stmt.IN_NUMSEG) :
    RelFun (EquivRel (HolE1.numEquiv c hInd hNotSuc hSucInj))
      (RelFun (EquivRel (HolE1.numEquiv c hInd hNotSuc hSucInj))
        (RelFun (EquivRel (HolE1.numEquiv c hInd hNotSuc hSucInj)) Iff))
      (dkEsc_123_124_46_46_124_125 holSel holSel_valid c)
      (fun m n k : Nat => k ∈ _root_.Set.Icc m n) := by
  intro x m hxm y n hyn z k hzk
  let seg := dkEsc_123_124_46_46_124_125 holSel holSel_valid c x y
  change seg z ↔ m ≤ k ∧ k ≤ n
  rw [← hIn holSel holSel_valid (dk_num holSel holSel_valid c) seg z,
    hSeg holSel holSel_valid c x y z]
  have h := HolE1.rel_le c hInd hNotSuc hSucInj hLe
  exact rel_and_fn _ _ (h x m hxm z k hzk) _ _ (h z k hzk y n hyn)

/-- HOL union across the native set-predicate representation. -/
theorem rel_union (hIn : Stmt.IN) (hUnion : Stmt.IN_UNION) (a : Set) {A : Type}
    (r : El a → A → Prop) :
    RelFun (RelFun r Iff) (RelFun (RelFun r Iff) (RelFun r Iff))
      (dk_UNION a) (fun s t y => y ∈ _root_.Set.ofPred s ∪ .ofPred t) := by
  intro s s' hs t t' ht x y hxy
  change dk_UNION a s t x ↔ s' y ∨ t' y
  rw [← hIn holSel holSel_valid a (dk_UNION a s t) x,
    hUnion holSel holSel_valid a s t x, hIn holSel holSel_valid a s x,
    hIn holSel holSel_valid a t x]
  exact rel_or_fn _ _ (hs x y hxy) _ _ (ht x y hxy)

/-- HOL intersection on native set predicates. -/
theorem rel_inter (hIn : Stmt.IN) (hInter : Stmt.IN_INTER) (a : Set) {A : Type}
    (r : El a → A → Prop) :
    RelFun (RelFun r Iff) (RelFun (RelFun r Iff) (RelFun r Iff))
      (dk_INTER a) (fun s t y => y ∈ _root_.Set.ofPred s ∩ .ofPred t) := by
  intro s s' hs t t' ht x y hxy
  change dk_INTER a s t x ↔ s' y ∧ t' y
  rw [← hIn holSel holSel_valid a (dk_INTER a s t) x,
    hInter holSel holSel_valid a s t x, hIn holSel holSel_valid a s x,
    hIn holSel holSel_valid a t x]
  exact rel_and_fn _ _ (hs x y hxy) _ _ (ht x y hxy)

/-- HOL arbitrary union through Mathlib's set-of-sets union. -/
theorem rel_unions (hIn : Stmt.IN) (hUnions : Stmt.IN_UNIONS) (a : Set) {A : Type}
    (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun (RelFun r Iff) Iff) (RelFun r Iff) (dk_UNIONS a)
      (fun t y => y ∈ ⋃₀ {v : _root_.Set A | t (fun z => z ∈ v)}) := by
  intro s t hst x y hxy
  change dk_UNIONS a s x ↔ ∃ v : _root_.Set A, t (fun z => z ∈ v) ∧ y ∈ v
  rw [← hIn holSel holSel_valid a (dk_UNIONS a s) x, hUnions holSel holSel_valid a s x]
  let pred := Polyproof.HolInhabited.arrow a Polyproof.HolInhabited.bool
  have h : (∃ u : El a → Prop, dk_IN pred u s ∧ dk_IN a x u) ↔
      ∃ v : A → Prop, t v ∧ v y := by
    refine rel_ex_fn (biTotal_relFun total unique biTotal_iff) _ _ ?_
    intro u v huv
    change (dk_IN pred u s ∧ dk_IN a x u) ↔ (t v ∧ v y)
    rw [hIn holSel holSel_valid pred s u, hIn holSel holSel_valid a u x]
    exact rel_and_fn _ _ (hst u v huv) _ _ (huv x y hxy)
  exact h.trans ⟨fun ⟨v, hv⟩ => ⟨.ofPred v, hv⟩, fun ⟨v, hv⟩ => ⟨fun z => z ∈ v, hv⟩⟩

/-- Remove an element from a set by subtracting its native singleton. -/
theorem rel_delete (hIn : Stmt.IN) (hDelete : Stmt.IN_DELETE) (a : Set) {A : Type}
    (r : El a → A → Prop) (unique : IsBiUnique r) :
    RelFun (RelFun r Iff) (RelFun r (RelFun r Iff)) (dk_DELETE a)
      (fun s y w => w ∈ SDiff.sdiff (_root_.Set.ofPred s) ({y} : _root_.Set A)) := by
  intro s t hst x y hxy z w hzw
  change dk_DELETE a s x z ↔ t w ∧ w ≠ y
  rw [← hIn holSel holSel_valid a (dk_DELETE a s x) z,
    hDelete holSel holSel_valid a s z x, hIn holSel holSel_valid a s z]
  exact rel_and_fn _ _ (hst z w hzw) _ _ (rel_not_fn _ _ (rel_eq_fn unique z w hzw x y hxy))

/-- The universal HOL predicate denotes the universal Mathlib set. -/
theorem rel_univ (hIn : Stmt.IN) (hUniv : Stmt.IN_UNIV) (a : Set) {A : Type}
    (r : El a → A → Prop) :
    RelFun r Iff (dk_UNIV a) (fun y => y ∈ (_root_.Set.univ : _root_.Set A)) := by
  intro x y hxy
  change dk_UNIV a x ↔ True
  rw [← hIn holSel holSel_valid a (dk_UNIV a) x]
  exact iff_true_intro (hUniv holSel holSel_valid a x)

private theorem card_of_finite (c : Premise.Cut_1) (e : HolE1.HolNum c ≃ Nat)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hCond : Stmt.COND_CLAUSES) (hClauses : Stmt.CARD_CLAUSES)
    (a : Set) {A : Type} (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r)
    (hFinite : RelFun (RelFun r Iff) Iff (dk_FINITE a) (fun t => (_root_.Set.ofPred t).Finite))
    (hZero : EquivRel e (HolE1.holZero c) 0)
    (hSuc : RelFun (EquivRel e) (EquivRel e) (dk_SUC holSel holSel_valid c) Nat.succ)
    (t : _root_.Set A) (ht : t.Finite) (s : El a → Prop)
    (hst : RelFun r Iff s (fun y => y ∈ t)) :
    EquivRel e (dk_CARD holSel holSel_valid c a s) t.ncard := by
  let sr := biTotal_relFun total unique biTotal_iff
  let su := biUnique_relFun total biUnique_iff
  let clauses := hClauses holSel holSel_valid c a
  refine _root_.Set.Finite.induction_on
    (motive := fun v _ => ∀ u, RelFun r Iff u (fun y => y ∈ v) →
      EquivRel e (dk_CARD holSel holSel_valid c a u) v.ncard)
    t ht ?_ ?_ s hst
  · intro u hu
    rw [← su.left_unique (rel_empty hIn hEmpty a r) hu, clauses.1, _root_.Set.ncard_empty]
    exact hZero
  · intro y v hy hv ih u hu
    let x := total.bwd y
    let u₀ := sr.bwd (fun z => z ∈ v)
    have hu₀ := sr.rel_bwd (fun z => z ∈ v)
    have hf : dk_FINITE a u₀ := (hFinite u₀ _ hu₀).mpr hv
    have hx : ¬ dk_IN a x u₀ := by
      rw [hIn holSel holSel_valid a u₀ x]
      exact fun hx => hy ((hu₀ x y (total.rel_bwd y)).mp hx)
    have hp : dk_IN a x u₀ = False := propext (iff_false_intro hx)
    let n := dk_CARD holSel holSel_valid c a u₀
    let next := dk_SUC holSel holSel_valid c n
    have hStep : dk_CARD holSel holSel_valid c a (dk_INSERT a x u₀) =
        dk_COND holSel (dk_num holSel holSel_valid c) (dk_IN a x u₀) n next :=
      clauses.2 x u₀ hf
    rw [hp, (hCond holSel holSel_valid (dk_num holSel holSel_valid c) n next).2] at hStep
    have he := su.left_unique (rel_insert hIn hInsert a r unique x y (total.rel_bwd y) u₀ _ hu₀) hu
    rw [← he, hStep, _root_.Set.ncard_insert_of_notMem hy hv]
    exact hSuc _ _ (ih u₀ hu₀)

/-- Finite cardinality uses Mathlib's native set cardinality. -/
theorem rel_hasSize (c : Premise.Cut_1)
    (hIndNum : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hInd : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hCond : Stmt.COND_CLAUSES)
    (hClauses : Stmt.CARD_CLAUSES) (hSize : Stmt.HAS_SIZE)
    (a : Set) {A : Type} (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun r Iff)
      (RelFun (EquivRel (HolE1.numEquiv c hIndNum hNotSuc hSucInj)) Iff)
      (dk_HAS_SIZE holSel holSel_valid c a)
      (fun t n => (_root_.Set.ofPred t).Finite ∧ (_root_.Set.ofPred t).ncard = n) := by
  intro s t hst n m hnm
  let e := HolE1.numEquiv c hIndNum hNotSuc hSucInj
  let v := _root_.Set.ofPred t
  have hFinite := rel_finite hIn hEmpty hInsert hInd hRules a r total unique
  have hF := hFinite s t hst
  have hZero : EquivRel e (HolE1.holZero c) 0 := relVal_of_symm e rfl
  have hEq (hf : v.Finite) : dk_CARD holSel holSel_valid c a s = n ↔ v.ncard = m := by
    have hCard := card_of_finite c e hIn hEmpty hInsert hCond hClauses a r total unique hFinite
      hZero (HolE1.rel_suc c hIndNum hNotSuc hSucInj) v hf s hst
    exact rel_eq_fn (biUnique_of_equiv e) _ _ hCard n m hnm
  change dk_HAS_SIZE holSel holSel_valid c a s n ↔ v.Finite ∧ v.ncard = m
  rw [hSize holSel holSel_valid c a s n]
  exact ⟨fun ⟨hs, he⟩ => ⟨hF.mp hs, (hEq (hF.mp hs)).mp he⟩,
    fun ⟨ht, he⟩ => ⟨hF.mpr ht, (hEq ht).mpr he⟩⟩

/-- HOL set difference on native set predicates. -/
theorem rel_diff (hIn : Stmt.IN) (hDiff : Stmt.IN_DIFF) (a : Set) {A : Type}
    (r : El a → A → Prop) :
    RelFun (RelFun r Iff) (RelFun (RelFun r Iff) (RelFun r Iff))
      (dk_DIFF a) (fun s t y => y ∈ SDiff.sdiff (_root_.Set.ofPred s) (.ofPred t)) := by
  intro s s' hs t t' ht x y hxy
  change dk_DIFF a s t x ↔ s' y ∧ ¬ t' y
  rw [← hIn holSel holSel_valid a (dk_DIFF a s t) x,
    hDiff holSel holSel_valid a s t x, hIn holSel holSel_valid a s x,
    hIn holSel holSel_valid a t x]
  exact rel_and_fn _ _ (hs x y hxy) _ _ (rel_not_fn _ _ (ht x y hxy))

/-- HOL arbitrary intersection through Mathlib's set-of-sets intersection. -/
theorem rel_inters (hIn : Stmt.IN) (hInters : Stmt.IN_INTERS) (a : Set) {A : Type}
    (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun (RelFun r Iff) Iff) (RelFun r Iff) (dk_INTERS a)
      (fun t y => y ∈ ⋂₀ {v : _root_.Set A | t (fun z => z ∈ v)}) := by
  intro s t hst x y hxy
  change dk_INTERS a s x ↔ ∀ v : _root_.Set A, t (fun z => z ∈ v) → y ∈ v
  rw [← hIn holSel holSel_valid a (dk_INTERS a s) x, hInters holSel holSel_valid a s x]
  let pred := Polyproof.HolInhabited.arrow a Polyproof.HolInhabited.bool
  have h : (∀ u : El a → Prop, dk_IN pred u s → dk_IN a x u) ↔
      ∀ v : A → Prop, t v → v y := by
    refine rel_forall (biTotal_relFun total unique biTotal_iff) ?_
    intro u v huv
    rw [hIn holSel holSel_valid pred s u, hIn holSel holSel_valid a u x]
    exact rel_imp (hst u v huv) (huv x y hxy)
  exact h.trans ⟨fun hv v => hv (fun z => z ∈ v), fun hv v => hv (.ofPred v)⟩

/-- HOL evenness satisfies the native Nat parity recurrence. -/
theorem rel_even (c : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hEven : Stmt.EVEN) :
    RelFun (EquivRel (HolE1.numEquiv c hInd hNotSuc hSucInj)) Iff
      (dk_EVEN holSel holSel_valid c) (Even : Nat → Prop) := by
  intro x m hx
  let e := HolE1.numEquiv c hInd hNotSuc hSucInj
  have he : e.symm m = x := e.symm_apply_eq.mpr hx.symm
  rw [← he]
  clear hx he
  change dk_EVEN holSel holSel_valid c (HolE1.fromNat c m) ↔ Even m
  let laws := hEven holSel holSel_valid c
  induction m with
  | zero =>
    change dk_EVEN holSel holSel_valid c (dk_NUMERAL holSel holSel_valid c
      (dk__0 holSel holSel_valid c)) ↔ Even (0 : Nat)
    rw [laws.1]
    exact iff_true_intro (show Even (0 : Nat) from ⟨0, rfl⟩) |>.symm
  | succ m ih =>
    change dk_EVEN holSel holSel_valid c (dk_SUC holSel holSel_valid c (HolE1.fromNat c m)) ↔
      Even (m + 1)
    rw [laws.2 (HolE1.fromNat c m), Nat.even_add_one]
    exact rel_not_fn _ _ ih

theorem rel_odd (c : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hOdd : Stmt.ODD) :
    RelFun (EquivRel (HolE1.numEquiv c hInd hNotSuc hSucInj)) Iff
      (dk_ODD holSel holSel_valid c) (Odd : Nat → Prop) := by
  intro x m hx
  let e := HolE1.numEquiv c hInd hNotSuc hSucInj
  have he : e.symm m = x := e.symm_apply_eq.mpr hx.symm
  rw [← he]
  clear hx he
  change dk_ODD holSel holSel_valid c (HolE1.fromNat c m) ↔ Odd m
  let laws := hOdd holSel holSel_valid c
  induction m with
  | zero =>
    change dk_ODD holSel holSel_valid c (dk_NUMERAL holSel holSel_valid c
      (dk__0 holSel holSel_valid c)) ↔ Odd (0 : Nat)
    rw [laws.1]
    exact (iff_false_intro Nat.not_odd_zero).symm
  | succ m ih =>
    change dk_ODD holSel holSel_valid c (dk_SUC holSel holSel_valid c (HolE1.fromNat c m)) ↔
      Odd (m + 1)
    rw [laws.2 (HolE1.fromNat c m), Nat.odd_add_one]
    exact rel_not_fn _ _ ih

/-- The HOL projection and reconstruction laws give an equivalence to Lean products.
The component relations may be higher-order or polymorphic. -/
noncomputable def prodEquiv (c : Premise.Cut_1)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (a b : Set) {A B : Type}
    {r : El a → A → Prop} {s : El b → B → Prop}
    (ta : IsBiTotal r) (ua : IsBiUnique r) (tb : IsBiTotal s) (ub : IsBiUnique s) :
    El (dk_prod holSel holSel_valid c a b) ≃ A × B where
  toFun p := (ta.fwd (dk_FST holSel holSel_valid c a b p),
    tb.fwd (dk_SND holSel holSel_valid c a b p))
  invFun p := dk_pair holSel holSel_valid c a b (ta.bwd p.1) (tb.bwd p.2)
  left_inv p := by
    let x := dk_FST holSel holSel_valid c a b p
    let y := dk_SND holSel holSel_valid c a b p
    change dk_pair holSel holSel_valid c a b (ta.bwd (ta.fwd x)) (tb.bwd (tb.fwd y)) = p
    rw [ua.left_unique (ta.rel_bwd _) (ta.rel_fwd x), ub.left_unique (tb.rel_bwd _) (tb.rel_fwd y)]
    exact hPair holSel holSel_valid c a b p
  right_inv p := by
    let q := dk_pair holSel holSel_valid c a b (ta.bwd p.1) (tb.bwd p.2)
    change (ta.fwd (dk_FST holSel holSel_valid c a b q),
      tb.fwd (dk_SND holSel holSel_valid c a b q)) = p
    dsimp only [q]
    rw [hFst holSel holSel_valid c a b, hSnd holSel holSel_valid c a b]
    exact Prod.ext (ua.right_unique (ta.rel_fwd _) (ta.rel_bwd _))
      (ub.right_unique (tb.rel_fwd _) (tb.rel_bwd _))

theorem rel_pair (c : Premise.Cut_1)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (a b : Set) {A B : Type}
    {r : El a → A → Prop} {s : El b → B → Prop}
    (ta : IsBiTotal r) (ua : IsBiUnique r) (tb : IsBiTotal s) (ub : IsBiUnique s) :
    RelFun r (RelFun s (EquivRel (prodEquiv c hFst hSnd hPair a b ta ua tb ub)))
      (dk_pair holSel holSel_valid c a b) (fun x y => (x, y)) := by
  intro x u hxu y v hyv
  let p := dk_pair holSel holSel_valid c a b x y
  change (ta.fwd (dk_FST holSel holSel_valid c a b p),
    tb.fwd (dk_SND holSel holSel_valid c a b p)) = (u, v)
  dsimp only [p]
  rw [hFst holSel holSel_valid c a b, hSnd holSel holSel_valid c a b]
  exact Prod.ext (ua.right_unique (ta.rel_fwd x) hxu) (ub.right_unique (tb.rel_fwd y) hyv)

/-- HOL Cartesian product of sets across the product equivalence. -/
theorem rel_cross (c : Premise.Cut_1)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (a b : Set) {A B : Type}
    {r : El a → A → Prop} {s : El b → B → Prop}
    (ta : IsBiTotal r) (ua : IsBiUnique r) (tb : IsBiTotal s) (ub : IsBiUnique s)
    (hIn : Stmt.IN) (hCross : Stmt.IN_CROSS) :
    RelFun (RelFun r Iff) (RelFun (RelFun s Iff)
      (RelFun (EquivRel (prodEquiv c hFst hSnd hPair a b ta ua tb ub)) Iff))
      (dk_CROSS holSel holSel_valid c a b)
      (fun f g p => p ∈ (_root_.Set.ofPred f).prod (.ofPred g)) := by
  intro u f huf v g hvg p w hpw
  let x := dk_FST holSel holSel_valid c a b p
  let y := dk_SND holSel holSel_valid c a b p
  let prod := dk_prod holSel holSel_valid c a b
  let cross := dk_CROSS holSel holSel_valid c a b u v
  have hw : (ta.fwd x, tb.fwd y) = w := hpw
  have ha : r x w.1 := (congrArg Prod.fst hw) ▸ ta.rel_fwd x
  have hb : s y w.2 := (congrArg Prod.snd hw) ▸ tb.rel_fwd y
  have hMem : dk_IN prod p cross = (dk_IN a x u ∧ dk_IN b y v) :=
    (congrArg (fun q => dk_IN prod q cross) (hPair holSel holSel_valid c a b p)).symm.trans
      (hCross holSel holSel_valid c a b x y u v)
  change cross p ↔ f w.1 ∧ g w.2
  rw [← hIn holSel holSel_valid prod cross p, hMem, hIn holSel holSel_valid a u x,
    hIn holSel holSel_valid b v y]
  exact rel_and_fn _ _ (huf x w.1 ha) _ _ (hvg y w.2 hb)

/-- `disjoint_union k s` is the pair comprehension
`{(i,x) | i ∈ k ∧ x ∈ s i}`.  The target keeps the same existential pair
form, so the proof is a direct transport of `GSPEC`, two existentials,
`SETSPEC`, conjunction, and pairing. -/
theorem rel_disjoint_union (hGspec : Stmt.GSPEC) (hSetspec : Stmt.SETSPEC)
    (c : Premise.Cut_1) (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR)
    (a k : Set) {A K : Type} {ra : El a → A → Prop} {rk : El k → K → Prop}
    (ta : IsBiTotal ra) (ua : IsBiUnique ra) (tk : IsBiTotal rk) (uk : IsBiUnique rk) :
    RelFun (RelFun rk Iff)
      (RelFun (RelFun rk (RelFun ra Iff))
        (RelFun (EquivRel (prodEquiv c hFst hSnd hPair k a tk uk ta ua)) Iff))
      (dk_disjoint_union holSel holSel_valid c a k)
      (fun s f z => ∃ i, ∃ x, (s i ∧ f i x) ∧ z = (i, x)) := by
  intro s s' hs f f' hf z z' hz
  let prodcode := dk_prod holSel holSel_valid c k a
  let pequiv := prodEquiv c hFst hSnd hPair k a tk uk ta ua
  let rprod := EquivRel pequiv
  let uprod := biUnique_of_equiv pequiv
  let P : El prodcode → Prop := fun w =>
    Polyproof.HolLight.ex (El k) fun i =>
      Polyproof.HolLight.ex (El a) fun x =>
        dk_SETSPEC prodcode w
          (Polyproof.HolLight.and (dk_IN k i s) (dk_IN a x (f i)))
          (dk_pair holSel holSel_valid c k a i x)
  let Q : K × A → Prop := fun w =>
    ∃ i, ∃ x, (s' i ∧ f' i x) ∧ w = (i, x)
  have hpoint : RelFun rprod Iff P Q := by
    intro w w' hw
    dsimp only [P, Q]
    refine rel_ex_fn tk _ _ ?_
    intro i i' hi
    refine rel_ex_fn ta _ _ ?_
    intro x x' hx
    have hsi : dk_IN k i s ↔ s' i' := hs i i' hi
    have hfx : dk_IN a x (f i) ↔ f' i' x' := hf i i' hi x x' hx
    have hprop := rel_and_fn _ _ hsi _ _ hfx
    have hp := rel_pair c hFst hSnd hPair k a tk uk ta ua i i' hi x x' hx
    exact rel_setspec hSetspec prodcode rprod uprod w w' hw _ _ hprop _ _ hp
  unfold dk_disjoint_union
  exact rel_gspec hGspec prodcode rprod P Q hpoint z z' hz

private noncomputable def fromOption (c : Premise.Cut_3) (a : Set) {A : Type}
    {r : El a → A → Prop} (t : IsBiTotal r) : Option A → El (dk_option holSel holSel_valid c a)
  | none => dk_NONE holSel holSel_valid c a
  | some y => dk_SOME holSel holSel_valid c a (t.bwd y)

/-- Option constructor disjointness, injectivity, and exhaustion give the equivalence. -/
noncomputable def optionEquiv (c : Premise.Cut_3)
    (hInd : Stmt.option_INDUCT) (hDistinct : Stmt.option_DISTINCT) (hInj : Stmt.option_INJ)
    (a : Set) {A : Type} {r : El a → A → Prop}
    (t : IsBiTotal r) (u : IsBiUnique r) : El (dk_option holSel holSel_valid c a) ≃ Option A :=
  (Equiv.ofBijective (fromOption c a t) ⟨by
    intro x y h
    cases x with
    | none =>
      cases y with
      | none => rfl
      | some y => exact (hDistinct holSel holSel_valid c a (t.bwd y) h.symm).elim
    | some x =>
      cases y with
      | none => exact (hDistinct holSel holSel_valid c a (t.bwd x) h).elim
      | some y =>
        have he : t.bwd x = t.bwd y := Eq.mp (hInj holSel holSel_valid c a (t.bwd x) (t.bwd y)) h
        exact congrArg Option.some (u.right_unique (t.rel_bwd x) (he.symm ▸ t.rel_bwd y)),
    by
      refine hInd holSel holSel_valid c a (fun x => ∃ y, fromOption c a t y = x) ⟨⟨none, rfl⟩, ?_⟩
      intro x
      refine ⟨some (t.fwd x), ?_⟩
      change dk_SOME holSel holSel_valid c a (t.bwd (t.fwd x)) = dk_SOME holSel holSel_valid c a x
      rw [u.left_unique (t.rel_bwd _) (t.rel_fwd x)]⟩).symm

private abbrev intNumCut (c : Premise.Cut_5) : Premise.Cut_1 := c.1.1.1.1

private noncomputable def intFromNat (c : Premise.Cut_5) (n : Nat) :=
  dk_int_of_num holSel holSel_valid c (HolE1.fromNat (intNumCut c) n)

private noncomputable def fromInt (c : Premise.Cut_5) : Int → El (dk_int holSel holSel_valid c)
  | .ofNat n => intFromNat c n
  | .negSucc n => dk_int_neg holSel holSel_valid c (intFromNat c (n + 1))

/-- The source sign decomposition and natural embedding give the integer equivalence. -/
noncomputable def intEquiv (c : Premise.Cut_5)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hImage : Stmt.INT_IMAGE) (hEq : Stmt.INT_OF_NUM_EQ)
    (hNegNeg : Stmt.INT_NEG_NEG) (hNegZero : Stmt.INT_NEG_0)
    (hOfAdd : Stmt.INT_OF_NUM_ADD) (hInv : Stmt.INT_ADD_LINV) :
    El (dk_int holSel holSel_valid c) ≃ Int := by
  let neg := dk_int_neg holSel holSel_valid c
  let add := dk_int_add holSel holSel_valid c
  have inj : Function.Injective (intFromNat c) := by
    intro m n h
    exact HolE1.fromNat_inj (intNumCut c) hNotSuc hSucInj
      (Eq.mp (hEq holSel holSel_valid c _ _) h)
  have disjoint (m n : Nat) : intFromNat c m ≠ neg (intFromNat c (n + 1)) := by
    intro h
    have hm : add (intFromNat c m) (intFromNat c (n + 1)) = intFromNat c (m + (n + 1)) :=
      (hOfAdd holSel holSel_valid c _ _).trans
        (congrArg (dk_int_of_num holSel holSel_valid c) (HolE1.fromNat_add (intNumCut c) hAdd m (n + 1)))
    have hn : add (neg (intFromNat c (n + 1))) (intFromNat c (n + 1)) = intFromNat c 0 :=
      hInv holSel holSel_valid c _
    have impossible := inj (hm.symm.trans ((congrArg (fun a => add a (intFromNat c (n + 1))) h).trans hn))
    omega
  refine (Equiv.ofBijective (fromInt c) ⟨?_, ?_⟩).symm
  · intro x y h
    cases x with
    | ofNat m =>
      cases y with
      | ofNat n => exact congrArg Int.ofNat (inj h)
      | negSucc n => exact (disjoint m n h).elim
    | negSucc m =>
      cases y with
      | ofNat n => exact (disjoint n m h.symm).elim
      | negSucc n =>
        have hmn : intFromNat c (m + 1) = intFromNat c (n + 1) :=
          (hNegNeg holSel holSel_valid c _).symm.trans ((congrArg neg h).trans (hNegNeg holSel holSel_valid c _))
        exact congrArg Int.negSucc (Nat.succ.inj (inj hmn))
  · intro x
    rcases hImage holSel holSel_valid c x with ⟨n, hx⟩ | ⟨n, hx⟩
    · obtain ⟨m, rfl⟩ := HolE1.fromNat_surj (intNumCut c) hInd n
      exact ⟨.ofNat m, hx.symm⟩
    · obtain ⟨m, rfl⟩ := HolE1.fromNat_surj (intNumCut c) hInd n
      cases m with
      | zero => exact ⟨.ofNat 0, (hNegZero holSel holSel_valid c).symm.trans hx.symm⟩
      | succ m => exact ⟨.negSucc m, hx.symm⟩

/-- Exported source laws used to give the HOL real carrier its complete ordered field structure. -/
structure RealLaws : Prop where
  addAssoc : Stmt.REAL_ADD_ASSOC
  addId : Stmt.REAL_ADD_LID
  addInv : Stmt.REAL_ADD_LINV
  mulAssoc : Stmt.REAL_MUL_ASSOC
  mulComm : Stmt.REAL_MUL_SYM
  mulId : Stmt.REAL_MUL_LID
  mulInv : Stmt.REAL_MUL_LINV
  invZero : Stmt.REAL_INV_0
  distrib : Stmt.REAL_ADD_LDISTRIB
  leRefl : Stmt.REAL_LE_REFL
  leAntisymm : Stmt.REAL_LE_ANTISYM
  leTrans : Stmt.REAL_LE_TRANS
  leTotal : Stmt.REAL_LE_TOTAL
  ltLe : Stmt.REAL_LT_LE
  leAdd : Stmt.REAL_LE_RADD
  ltZeroOne : Stmt.REAL_LT_01
  ltMul : Stmt.REAL_LT_MUL
  complete : Stmt.REAL_COMPLETE

abbrev HolReal (c : Premise.Cut_4) := El (dk_Real holSel holSel_valid c)

private noncomputable def realZero (c : Premise.Cut_4) : HolReal c :=
  dk_real_of_num holSel holSel_valid c (HolE1.holZero c.1.1.1)

private noncomputable def realOne (c : Premise.Cut_4) : HolReal c :=
  let nc := c.1.1.1
  dk_real_of_num holSel holSel_valid c
    (dk_NUMERAL holSel holSel_valid nc (dk_BIT1 holSel holSel_valid nc (dk__0 holSel holSel_valid nc)))

private theorem realZeroNeOne (c : Premise.Cut_4) (h : RealLaws) : realZero c ≠ realOne c :=
  (Eq.mp (h.ltLe holSel holSel_valid c _ _) (h.ltZeroOne holSel holSel_valid c)).2

@[instance_reducible] private noncomputable def realField (c : Premise.Cut_4) (h : RealLaws) : Field (HolReal c) := by
  letI : Add (HolReal c) := ⟨dk_real_add holSel holSel_valid c⟩
  letI : Mul (HolReal c) := ⟨dk_real_mul holSel holSel_valid c⟩
  letI : Neg (HolReal c) := ⟨dk_real_neg holSel holSel_valid c⟩
  letI : Inv (HolReal c) := ⟨dk_real_inv holSel holSel_valid c⟩
  letI : Zero (HolReal c) := ⟨realZero c⟩
  letI : One (HolReal c) := ⟨realOne c⟩
  exact Field.ofMinimalAxioms (HolReal c)
    (fun a b d => (h.addAssoc holSel holSel_valid c a b d).symm)
    (fun a => h.addId holSel holSel_valid c a)
    (fun a => h.addInv holSel holSel_valid c a)
    (fun a b d => (h.mulAssoc holSel holSel_valid c a b d).symm)
    (fun a b => h.mulComm holSel holSel_valid c a b)
    (fun a => h.mulId holSel holSel_valid c a)
    (fun a ha => (h.mulComm holSel holSel_valid c a a⁻¹).trans (h.mulInv holSel holSel_valid c a ha))
    (h.invZero holSel holSel_valid c) (fun a b d => h.distrib holSel holSel_valid c a b d)
    ⟨0, 1, realZeroNeOne c h⟩

@[instance_reducible] private noncomputable def realOrder (c : Premise.Cut_4) (h : RealLaws) : LinearOrder (HolReal c) := by
  classical
  exact
    { le := dk_real_le holSel holSel_valid c
      lt := dk_real_lt holSel holSel_valid c
      le_refl := fun a => h.leRefl holSel holSel_valid c a
      le_trans := fun a b d hab hbd => h.leTrans holSel holSel_valid c a b d ⟨hab, hbd⟩
      le_antisymm := fun a b hab hba => Eq.mp (h.leAntisymm holSel holSel_valid c a b) ⟨hab, hba⟩
      le_total := fun a b => h.leTotal holSel holSel_valid c a b
      lt_iff_le_not_ge := fun a b => by
        rw [h.ltLe holSel holSel_valid c a b]
        exact ⟨fun ⟨hab, hne⟩ => ⟨hab, fun hba =>
          hne (Eq.mp (h.leAntisymm holSel holSel_valid c a b) ⟨hab, hba⟩)⟩,
          fun ⟨hab, hnba⟩ => ⟨hab, fun he => hnba (Eq.mpr (h.leAntisymm holSel holSel_valid c a b) he).2⟩⟩
      toDecidableLE := fun _ _ => Classical.propDecidable _
      toDecidableLT := fun _ _ => Classical.propDecidable _
      toDecidableEq := Classical.decEq _ }

@[instance_reducible] private noncomputable def completeOrderOfBounds {A : Type} [order : LinearOrder A] (defaultValue : A)
    (existsLUB : ∀ s : _root_.Set A, s.Nonempty → BddAbove s → ∃ a, IsLUB s a) :
    ConditionallyCompleteLinearOrder A := by
  classical
  have existsGLB (s : _root_.Set A) (hs : s.Nonempty) (hb : BddBelow s) : ∃ a, IsGLB s a := by
    obtain ⟨a, ha⟩ := existsLUB (lowerBounds s) hb hs.bddAbove_lowerBounds
    exact ⟨a, isLUB_lowerBounds.mp ha⟩
  refine
    { __ := order
      __ := order.toLattice
      sSup := fun s => if h : s.Nonempty ∧ BddAbove s then (existsLUB s h.1 h.2).choose else defaultValue
      sInf := fun s => if h : s.Nonempty ∧ BddBelow s then (existsGLB s h.1 h.2).choose else defaultValue
      isLUB_csSup := ?_
      isGLB_csInf := ?_
      csSup_of_not_bddAbove := ?_
      csInf_of_not_bddBelow := ?_ }
  · intro s hs hb
    rw [dite_eq_left ⟨hs, hb⟩]
    exact (existsLUB s hs hb).choose_spec
  · intro s hs hb
    rw [dite_eq_left ⟨hs, hb⟩]
    exact (existsGLB s hs hb).choose_spec
  · intro s hb
    rw [dite_eq_right (fun h => hb h.2), dite_eq_right (fun h => Set.not_nonempty_empty h.1)]
  · intro s hb
    rw [dite_eq_right (fun h => hb h.2), dite_eq_right (fun h => Set.not_nonempty_empty h.1)]

@[instance_reducible] private noncomputable def realCompleteOrder (c : Premise.Cut_4) (h : RealLaws) :
    ConditionallyCompleteLinearOrder (HolReal c) :=
  letI := realOrder c h
  completeOrderOfBounds (realZero c)
    (fun s hs hb => h.complete holSel holSel_valid c (fun x => x ∈ s) ⟨hs, hb⟩)

/-- Mathlib's unique ordered-ring isomorphism out of the source complete ordered field. -/
private noncomputable def realIso (c : Premise.Cut_4) (h : RealLaws) :
    letI := realField c h
    letI := realOrder c h
    HolReal c ≃+*o ℝ := by
  letI := realField c h
  letI := realCompleteOrder c h
  letI : IsOrderedAddMonoid (HolReal c) :=
    { add_le_add_left := fun a b hab d => Eq.mpr (h.leAdd holSel holSel_valid c a b d) hab }
  letI : ZeroLEOneClass (HolReal c) :=
    ⟨(Eq.mp (h.ltLe holSel holSel_valid c _ _) (h.ltZeroOne holSel holSel_valid c)).1⟩
  letI : IsStrictOrderedRing (HolReal c) :=
    IsStrictOrderedRing.of_mul_pos (fun a b ha hb => h.ltMul holSel holSel_valid c a b ⟨ha, hb⟩)
  exact ConditionallyCompleteLinearOrderedField.inducedOrderRingIso (HolReal c) ℝ

noncomputable def realEquiv (c : Premise.Cut_4) (h : RealLaws) : HolReal c ≃ ℝ :=
  letI := realField c h
  letI := realOrder c h
  (realIso c h).toRingEquiv.toEquiv

abbrev RealRel (c : Premise.Cut_4) (h : RealLaws) := EquivRel (realEquiv c h)

theorem rel_real_le (c : Premise.Cut_4) (h : RealLaws) :
    RelFun (RealRel c h) (RelFun (RealRel c h) Iff)
      (dk_real_le holSel holSel_valid c) (· ≤ · : ℝ → ℝ → Prop) := by
  intro a x hax b y hby
  let field := realField c h
  let order := realOrder c h
  change realIso c h a = x at hax
  change realIso c h b = y at hby
  change a ≤ b ↔ x ≤ y
  rw [← hax, ← hby]
  exact (realIso c h).map_le_map_iff'.symm

theorem rel_real_lt (c : Premise.Cut_4) (h : RealLaws) :
    RelFun (RealRel c h) (RelFun (RealRel c h) Iff)
      (dk_real_lt holSel holSel_valid c) (· < · : ℝ → ℝ → Prop) := by
  intro a x hax b y hby
  let field := realField c h
  let order := realOrder c h
  change realIso c h a = x at hax
  change realIso c h b = y at hby
  change a < b ↔ x < y
  rw [← hax, ← hby]
  exact (map_lt_map_iff (realIso c h)).symm

theorem rel_real_of_num (c : Premise.Cut_4) (h : RealLaws)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hStep : Stmt.REAL_OF_NUM_SUC) :
    RelFun (EquivRel (HolE1.numEquiv c.1.1.1 hInd hNotSuc hSucInj)) (RealRel c h)
      (dk_real_of_num holSel holSel_valid c) (fun n : Nat => (n : ℝ)) := by
  let field := realField c h
  let order := realOrder c h
  let ofNum := dk_real_of_num holSel holSel_valid c
  let nc := c.1.1.1
  have ofNatEq (n : Nat) : ofNum (HolE1.fromNat nc n) = (n : HolReal c) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      have step : ofNum (HolE1.fromNat nc (n + 1)) = ofNum (HolE1.fromNat nc n) + 1 :=
        (hStep holSel holSel_valid c (HolE1.fromNat nc n)).symm
      rw [step, ih, Nat.cast_succ]
  intro a n han
  let e := HolE1.numEquiv nc hInd hNotSuc hSucInj
  have he : e.symm n = a := e.symm_apply_eq.mpr han.symm
  rw [← he]
  change realIso c h (ofNum (HolE1.fromNat nc n)) = (n : ℝ)
  rw [ofNatEq n]
  exact map_natCast (realIso c h) n

theorem rel_real_add (c : Premise.Cut_4) (h : RealLaws) :
    RelFun (RealRel c h) (RelFun (RealRel c h) (RealRel c h))
      (dk_real_add holSel holSel_valid c) (· + · : ℝ → ℝ → ℝ) := by
  intro a x hax b y hby
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  change iso a = x at hax
  change iso b = y at hby
  change iso (a + b) = x + y
  rw [map_add, hax, hby]

theorem rel_real_mul (c : Premise.Cut_4) (h : RealLaws) :
    RelFun (RealRel c h) (RelFun (RealRel c h) (RealRel c h))
      (dk_real_mul holSel holSel_valid c) (· * · : ℝ → ℝ → ℝ) := by
  intro a x hax b y hby
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  change iso a = x at hax
  change iso b = y at hby
  change iso (a * b) = x * y
  rw [map_mul, hax, hby]

theorem rel_real_pow (c : Premise.Cut_4) (h : RealLaws)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hPow : Stmt.real_pow) :
    RelFun (RealRel c h)
      (RelFun (EquivRel (HolE1.numEquiv c.1.1.1 hInd hNotSuc hSucInj)) (RealRel c h))
      (dk_real_pow holSel holSel_valid c) (· ^ · : ℝ → Nat → ℝ) := by
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  let pow := dk_real_pow holSel holSel_valid c
  let nc := c.1.1.1
  have hp (a : HolReal c) (n : Nat) : iso (pow a (HolE1.fromNat nc n)) = iso a ^ n := by
    have clauses := hPow holSel holSel_valid c a
    induction n with
    | zero =>
      have base : pow a (HolE1.holZero nc) = (1 : HolReal c) := clauses.1
      change iso (pow a (HolE1.holZero nc)) = iso a ^ (0 : Nat)
      rw [base, pow_zero]
      exact map_one iso
    | succ n ih =>
      have step : pow a (HolE1.fromNat nc (n + 1)) = a * pow a (HolE1.fromNat nc n) :=
        clauses.2 (HolE1.fromNat nc n)
      rw [step, map_mul, ih, pow_succ']
  intro a x hax b n hbn
  let e := HolE1.numEquiv nc hInd hNotSuc hSucInj
  have hb : e.symm n = b := e.symm_apply_eq.mpr hbn.symm
  rw [← hb]
  change iso (pow a (HolE1.fromNat nc n)) = x ^ n
  exact (hp a n).trans (congrArg (fun y : ℝ => y ^ n) hax)

theorem rel_real_sub (c : Premise.Cut_4) (h : RealLaws) (hSub : Stmt.real_sub) :
    RelFun (RealRel c h) (RelFun (RealRel c h) (RealRel c h))
      (dk_real_sub holSel holSel_valid c) (· - · : ℝ → ℝ → ℝ) := by
  intro a x hax b y hby
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  have sourceEq : dk_real_sub holSel holSel_valid c a b = a + -b :=
    hSub holSel holSel_valid c a b
  change iso a = x at hax
  change iso b = y at hby
  change iso (dk_real_sub holSel holSel_valid c a b) = x - y
  rw [sourceEq, map_add, map_neg, hax, hby, sub_eq_add_neg]

theorem rel_real_neg (c : Premise.Cut_4) (h : RealLaws) :
    RelFun (RealRel c h) (RealRel c h) (dk_real_neg holSel holSel_valid c) (- · : ℝ → ℝ) := by
  intro a x hax
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  change iso a = x at hax
  change iso (-a) = -x
  rw [map_neg, hax]

theorem rel_real_abs (c : Premise.Cut_4) (h : RealLaws) (hCond : Stmt.COND_CLAUSES)
    (hAbs : Stmt.real_abs) :
    RelFun (RealRel c h) (RealRel c h) (dk_real_abs holSel holSel_valid c) (fun x : ℝ => |x|) := by
  intro a x hax
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  let code := dk_Real holSel holSel_valid c
  let nonneg := dk_real_le holSel holSel_valid c (realZero c) a
  have hle : nonneg ↔ 0 ≤ x :=
    rel_real_le c h _ _ (map_zero iso) _ _ hax
  have sourceEq : dk_real_abs holSel holSel_valid c a = dk_COND holSel code nonneg a (-a) :=
    hAbs holSel holSel_valid c a
  change iso a = x at hax
  change iso (dk_real_abs holSel holSel_valid c a) = |x|
  by_cases hx : 0 ≤ x
  · have ht : nonneg = True := propext (iff_true_intro (hle.mpr hx))
    rw [sourceEq, ht, (hCond holSel holSel_valid code a (-a)).1, abs_of_nonneg hx]
    exact hax
  · have hf : nonneg = False := propext (iff_false_intro (fun h => hx (hle.mp h)))
    rw [sourceEq, hf, (hCond holSel holSel_valid code a (-a)).2, abs_of_neg (lt_of_not_ge hx), map_neg, hax]

theorem rel_real_div (c : Premise.Cut_4) (h : RealLaws) (hDiv : Stmt.real_div) :
    RelFun (RealRel c h) (RelFun (RealRel c h) (RealRel c h))
      (dk_real_div holSel holSel_valid c) (· / · : ℝ → ℝ → ℝ) := by
  intro a x hax b y hby
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  have sourceEq : dk_real_div holSel holSel_valid c a b = a * b⁻¹ :=
    hDiv holSel holSel_valid c a b
  change iso a = x at hax
  change iso b = y at hby
  change iso (dk_real_div holSel holSel_valid c a b) = x / y
  rw [sourceEq, map_mul, map_inv₀, hax, hby, div_eq_mul_inv]

theorem rel_real_inv (c : Premise.Cut_4) (h : RealLaws) :
    RelFun (RealRel c h) (RealRel c h) (dk_real_inv holSel holSel_valid c)
      (fun x : ℝ => x⁻¹) := by
  intro a x hax
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  change iso a = x at hax
  change iso (a⁻¹) = x⁻¹
  rw [map_inv₀, hax]

/-- HOL's square root extends the nonnegative square root by odd symmetry. -/
noncomputable def signedSqrt (x : ℝ) : ℝ :=
  if 0 ≤ x then Real.sqrt x else -Real.sqrt (-x)

theorem rel_sqrt (c : Premise.Cut_4) (h : RealLaws)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hArithZero : Stmt.ARITH_ZERO) (hArithSuc : Stmt.ARITH_SUC) (hAdd : Stmt.ADD_CLAUSES)
    (hBit0 : Stmt.BIT0) (hBit1 : Stmt.BIT1) (hPow : Stmt.real_pow)
    (hWorks : Stmt.SQRT_WORKS) (hNeg : Stmt.SQRT_NEG) :
    RelFun (RealRel c h) (RealRel c h) (dk_sqrt holSel holSel_valid c) signedSqrt := by
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  let root := dk_sqrt holSel holSel_valid c
  let nc := c.1.1.1
  let eqNum := HolE1.numEquiv nc hInd hNotSuc hSucInj
  let bit0 := dk_BIT0 holSel holSel_valid nc
  let bit1 := dk_BIT1 holSel holSel_valid nc
  let zero := dk__0 holSel holSel_valid nc
  let numeral := dk_NUMERAL holSel holSel_valid nc
  have hzero : EquivRel eqNum zero (0 : Nat) :=
    HolE1.rel_zero nc hInd hNotSuc hSucInj hArithZero hArithSuc
  have hone : EquivRel eqNum (bit1 zero) (1 : Nat) :=
    HolE1.rel_bit1 nc hInd hNotSuc hSucInj hAdd hBit1 _ _ hzero
  have htwoRaw : EquivRel eqNum (bit0 (bit1 zero)) (2 : Nat) :=
    HolE1.rel_bit0 nc hInd hNotSuc hSucInj hAdd hBit0 _ _ hone
  have htwo : EquivRel eqNum (numeral (bit0 (bit1 zero))) (2 : Nat) :=
    HolE1.rel_numeral nc hInd hNotSuc hSucInj hArithZero hArithSuc _ _ htwoRaw
  have nonneg (a : HolReal c) (ha : 0 ≤ iso a) : iso (root a) = Real.sqrt (iso a) := by
    have ha' := (rel_real_le c h (realZero c) 0 (map_zero iso) a (iso a) rfl).mpr ha
    have works := hWorks holSel holSel_valid c a ha'
    have hroot : 0 ≤ iso (root a) :=
      (rel_real_le c h (realZero c) 0 (map_zero iso) (root a) (iso (root a)) rfl).mp works.1
    have hpow := rel_real_pow c h hInd hNotSuc hSucInj hPow
      (root a) (iso (root a)) rfl _ _ htwo
    change iso (dk_real_pow holSel holSel_valid c (root a) _) = iso (root a) ^ (2 : Nat) at hpow
    rw [works.2] at hpow
    exact ((Real.sqrt_eq_iff_eq_sq ha hroot).2 hpow).symm
  intro a x hax
  change iso a = x at hax
  change iso (root a) = signedSqrt x
  by_cases hx : 0 ≤ x
  · rw [signedSqrt, ite_eq_left hx, ← hax]
    exact nonneg a (hax.symm ▸ hx)
  · have hn : iso (-a) = -x := (map_neg iso a).trans (congrArg Neg.neg hax)
    have hpos : 0 ≤ iso (-a) := hn.symm ▸ neg_nonneg.mpr (le_of_lt (lt_of_not_ge hx))
    have hroot := nonneg (-a) hpos
    have sourceNeg : root (-a) = -(root a) := hNeg holSel holSel_valid c a
    rw [sourceNeg, map_neg, hn] at hroot
    rw [signedSqrt, ite_eq_right hx, ← hroot, neg_neg]

/-- Bound predicates used by HOL's supremum and infimum selection laws. -/
private def leastUpperBound {A : Type} (le : A → A → Prop) (s : A → Prop) (a : A) : Prop :=
  (∀ x, s x → le x a) ∧ ∀ b, (∀ x, s x → le x b) → le a b

/-- Transport the source selection, including when the bound predicate is empty. -/
noncomputable def supByConjugation (c : Premise.Cut_4) (h : RealLaws) (t : ℝ → Prop) : ℝ :=
  let e := realEquiv c h
  e (holSel (dk_Real holSel holSel_valid c)
    (leastUpperBound (dk_real_le holSel holSel_valid c) (t ∘ e)))

theorem rel_sup (c : Premise.Cut_4) (h : RealLaws) (hIn : Stmt.IN) (hSup : Stmt.sup) :
    RelFun (RelFun (RealRel c h) Iff) (RealRel c h)
      (dk_sup holSel holSel_valid c) (supByConjugation c h) := by
  intro s t hst
  let code := dk_Real holSel holSel_valid c
  let e := realEquiv c h
  let le := dk_real_le holSel holSel_valid c
  have hs : (fun x => dk_IN code x s) = t ∘ e := by
    funext x
    exact (hIn holSel holSel_valid code s x).trans (propext (hst x (e x) rfl))
  have hEq : dk_sup holSel holSel_valid c s =
      holSel code (leastUpperBound le (fun x => dk_IN code x s)) :=
    hSup holSel holSel_valid c s
  change e (dk_sup holSel holSel_valid c s) =
    e (holSel code (leastUpperBound le (t ∘ e)))
  rw [hEq, hs]

/-- Transport the source selection for greatest lower bounds. -/
noncomputable def infByConjugation (c : Premise.Cut_4) (h : RealLaws) (t : ℝ → Prop) : ℝ :=
  let e := realEquiv c h
  e (holSel (dk_Real holSel holSel_valid c)
    (leastUpperBound (fun x y => dk_real_le holSel holSel_valid c y x) (t ∘ e)))

theorem rel_inf (c : Premise.Cut_4) (h : RealLaws) (hIn : Stmt.IN) (hInf : Stmt.inf) :
    RelFun (RelFun (RealRel c h) Iff) (RealRel c h)
      (dk_inf holSel holSel_valid c) (infByConjugation c h) := by
  intro s t hst
  let code := dk_Real holSel holSel_valid c
  let e := realEquiv c h
  let le := fun x y => dk_real_le holSel holSel_valid c y x
  have hs : (fun x => dk_IN code x s) = t ∘ e := by
    funext x
    exact (hIn holSel holSel_valid code s x).trans (propext (hst x (e x) rfl))
  have hEq : dk_inf holSel holSel_valid c s =
      holSel code (leastUpperBound le (fun x => dk_IN code x s)) :=
    hInf holSel holSel_valid c s
  change e (dk_inf holSel holSel_valid c s) =
    e (holSel code (leastUpperBound le (t ∘ e)))
  rw [hEq, hs]

theorem rel_real_sgn (c : Premise.Cut_4) (h : RealLaws)
    (hCond : Stmt.COND_CLAUSES) (hSign : Stmt.real_sgn) :
    RelFun (RealRel c h) (RealRel c h) (dk_real_sgn holSel holSel_valid c) Real.sign := by
  intro a x hax
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  let code := dk_Real holSel holSel_valid c
  let pos := dk_real_lt holSel holSel_valid c (realZero c) a
  let neg := dk_real_lt holSel holSel_valid c a (realZero c)
  let tail := dk_COND holSel code neg (-(1 : HolReal c)) (realZero c)
  have hp : pos ↔ 0 < x := rel_real_lt c h _ _ (map_zero iso) _ _ hax
  have hn : neg ↔ x < 0 := rel_real_lt c h _ _ hax _ _ (map_zero iso)
  have sourceEq : dk_real_sgn holSel holSel_valid c a =
      dk_COND holSel code pos (1 : HolReal c) tail := hSign holSel holSel_valid c a
  change iso (dk_real_sgn holSel holSel_valid c a) = Real.sign x
  rw [sourceEq]
  by_cases hpos : 0 < x
  · have ht : pos = True := propext (iff_true_intro (hp.mpr hpos))
    rw [ht, (hCond holSel holSel_valid code 1 tail).1, map_one, Real.sign_of_pos hpos]
  · have hf : pos = False := propext (iff_false_intro (fun hs => hpos (hp.mp hs)))
    rw [hf, (hCond holSel holSel_valid code 1 tail).2]
    by_cases hneg : x < 0
    · have ht : neg = True := propext (iff_true_intro (hn.mpr hneg))
      change iso (dk_COND holSel code neg (-1) (realZero c)) = Real.sign x
      rw [ht, (hCond holSel holSel_valid code (-1) (realZero c)).1, map_neg, map_one,
        Real.sign_of_neg hneg]
    · have hf' : neg = False := propext (iff_false_intro (fun hs => hneg (hn.mp hs)))
      have hz : x = 0 := le_antisymm (le_of_not_gt hpos) (le_of_not_gt hneg)
      change iso (dk_COND holSel code neg (-1) (realZero c)) = Real.sign x
      rw [hf', (hCond holSel holSel_valid code (-1) (realZero c)).2]
      change iso (0 : HolReal c) = Real.sign x
      rw [map_zero, hz, Real.sign_zero]

/-- Source laws used by the existing integer carrier equivalence. -/
structure IntLaws : Prop where
  ind : Stmt.num_INDUCTION
  notSuc : Stmt.NOT_SUC
  sucInj : Stmt.SUC_INJ
  add : Stmt.ADD_CLAUSES
  image : Stmt.INT_IMAGE
  ofNumEq : Stmt.INT_OF_NUM_EQ
  negNeg : Stmt.INT_NEG_NEG
  negZero : Stmt.INT_NEG_0
  ofNumAdd : Stmt.INT_OF_NUM_ADD
  addInv : Stmt.INT_ADD_LINV

abbrev HolInt (c : Premise.Cut_5) := El (dk_int holSel holSel_valid c)

noncomputable def intIso (c : Premise.Cut_5) (h : IntLaws) : HolInt c ≃ Int :=
  intEquiv c h.ind h.notSuc h.sucInj h.add h.image h.ofNumEq h.negNeg h.negZero h.ofNumAdd h.addInv

abbrev IntRel (c : Premise.Cut_5) (h : IntLaws) := EquivRel (intIso c h)

/-- The source embedding is the usual integer cast after both carrier alignments. -/
theorem rel_real_of_int (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES) :
    RelFun (IntRel c h) (RealRel c.1 hr)
      (dk_real_of_int holSel holSel_valid c) (fun x : Int => (x : ℝ)) := by
  let e := intIso c h
  let er := realEquiv c.1 hr
  let cast := dk_real_of_int holSel holSel_valid c
  let neg := dk_int_neg holSel holSel_valid c
  let nc := intNumCut c
  let en := HolE1.numEquiv nc h.ind h.notSuc h.sucInj
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, _, _, _, ofNum, ofNeg, _⟩
  have natCast (n : Nat) : er (cast (intFromNat c n)) = (n : ℝ) := by
    change er (cast (dk_int_of_num holSel holSel_valid c (HolE1.fromNat nc n))) = (n : ℝ)
    have hc : cast (dk_int_of_num holSel holSel_valid c (HolE1.fromNat nc n)) =
        dk_real_of_num holSel holSel_valid c.1 (HolE1.fromNat nc n) :=
      (ofNum (HolE1.fromNat nc n)).symm
    rw [hc]
    have hnat : EquivRel en (HolE1.fromNat nc n) n := en.apply_symm_apply n
    exact rel_real_of_num c.1 hr h.ind h.notSuc h.sucInj hStep _ _ hnat
  intro a x hax
  have he : e.symm x = a := e.symm_apply_eq.mpr hax.symm
  change er (cast a) = (x : ℝ)
  rw [← he]
  cases x with
  | ofNat n => exact natCast n
  | negSucc n =>
    change er (cast (neg (intFromNat c (n + 1)))) = ((Int.negSucc n : Int) : ℝ)
    have hc : cast (neg (intFromNat c (n + 1))) =
        dk_real_neg holSel holSel_valid c.1 (cast (intFromNat c (n + 1))) :=
      (ofNeg (intFromNat c (n + 1))).symm
    rw [hc, Int.cast_negSucc]
    exact rel_real_neg c.1 hr _ _ (natCast (n + 1))


theorem rel_int_le (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES) :
    RelFun (IntRel c h) (RelFun (IntRel c h) Iff) (dk_int_le holSel holSel_valid c)
      (· ≤ · : Int → Int → Prop) := by
  intro a x hax b y hby
  rcases hCast holSel holSel_valid c with ⟨_, _, _, cmp, _⟩
  let relCast := rel_real_of_int c h hr hStep hCast
  exact (Iff.of_eq (cmp a b).symm).trans
    ((rel_real_le c.1 hr _ _ (relCast a x hax) _ _ (relCast b y hby)).trans Int.cast_le)

theorem rel_int_lt (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES) :
    RelFun (IntRel c h) (RelFun (IntRel c h) Iff) (dk_int_lt holSel holSel_valid c)
      (· < · : Int → Int → Prop) := by
  intro a x hax b y hby
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, cmp, _⟩
  let relCast := rel_real_of_int c h hr hStep hCast
  exact (Iff.of_eq (cmp a b).symm).trans
    ((rel_real_lt c.1 hr _ _ (relCast a x hax) _ _ (relCast b y hby)).trans Int.cast_lt)

theorem rel_int_of_num (c : Premise.Cut_5) (h : IntLaws) :
    RelFun (EquivRel (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj)) (IntRel c h)
      (dk_int_of_num holSel holSel_valid c) Int.ofNat :=
  relFun₁_of_symm _ _ fun _ => rfl

private theorem rel_int_binop (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    {src : HolInt c → HolInt c → HolInt c} {via : HolReal c.1 → HolReal c.1 → HolReal c.1}
    {tgt : Int → Int → Int} {viaTgt : ℝ → ℝ → ℝ}
    (sourceLaw : ∀ a b, dk_real_of_int holSel holSel_valid c (src a b) =
      via (dk_real_of_int holSel holSel_valid c a) (dk_real_of_int holSel holSel_valid c b))
    (targetLaw : ∀ x y, ((tgt x y : Int) : ℝ) = viaTgt (x : ℝ) (y : ℝ))
    (viaRel : RelFun (RealRel c.1 hr) (RelFun (RealRel c.1 hr) (RealRel c.1 hr)) via viaTgt) :
    RelFun (IntRel c h) (RelFun (IntRel c h) (IntRel c h)) src tgt := by
  intro a x hax b y hby
  let e := intIso c h
  let er := realEquiv c.1 hr
  let cast := dk_real_of_int holSel holSel_valid c
  let relCast := rel_real_of_int c h hr hStep hCast
  change e (src a b) = tgt x y
  apply Int.cast_injective (α := ℝ)
  calc
    ((e (src a b) : Int) : ℝ) = er (cast (src a b)) := (relCast _ _ rfl).symm
    _ = er (via (cast a) (cast b)) := congrArg er (sourceLaw a b)
    _ = viaTgt (x : ℝ) (y : ℝ) := viaRel _ _ (relCast a x hax) _ _ (relCast b y hby)
    _ = ((tgt x y : Int) : ℝ) := (targetLaw x y).symm

theorem rel_int_mul (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES) :
    RelFun (IntRel c h) (RelFun (IntRel c h) (IntRel c h))
      (dk_int_mul holSel holSel_valid c) (· * · : Int → Int → Int) := by
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, op, _⟩
  exact rel_int_binop c h hr hStep hCast (fun a b => (op a b).symm)
    Int.cast_mul (rel_real_mul c.1 hr)

theorem rel_int_add (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES) :
    RelFun (IntRel c h) (RelFun (IntRel c h) (IntRel c h))
      (dk_int_add holSel holSel_valid c) (· + · : Int → Int → Int) := by
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, op, _⟩
  exact rel_int_binop c h hr hStep hCast (fun a b => (op a b).symm)
    Int.cast_add (rel_real_add c.1 hr)

private theorem rel_int_unop (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    {src : HolInt c → HolInt c} {via : HolReal c.1 → HolReal c.1}
    {tgt : Int → Int} {viaTgt : ℝ → ℝ}
    (sourceLaw : ∀ a, dk_real_of_int holSel holSel_valid c (src a) = via (dk_real_of_int holSel holSel_valid c a))
    (targetLaw : ∀ x, ((tgt x : Int) : ℝ) = viaTgt (x : ℝ))
    (viaRel : RelFun (RealRel c.1 hr) (RealRel c.1 hr) via viaTgt) :
    RelFun (IntRel c h) (IntRel c h) src tgt := by
  intro a x hax
  let e := intIso c h
  let er := realEquiv c.1 hr
  let cast := dk_real_of_int holSel holSel_valid c
  let relCast := rel_real_of_int c h hr hStep hCast
  change e (src a) = tgt x
  apply Int.cast_injective (α := ℝ)
  calc
    ((e (src a) : Int) : ℝ) = er (cast (src a)) := (relCast _ _ rfl).symm
    _ = er (via (cast a)) := congrArg er (sourceLaw a)
    _ = viaTgt (x : ℝ) := viaRel _ _ (relCast a x hax)
    _ = ((tgt x : Int) : ℝ) := (targetLaw x).symm

theorem rel_int_neg (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES) :
    RelFun (IntRel c h) (IntRel c h) (dk_int_neg holSel holSel_valid c) (- · : Int → Int) := by
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, _, _, _, _, op, _⟩
  exact rel_int_unop c h hr hStep hCast (fun a => (op a).symm) Int.cast_neg (rel_real_neg c.1 hr)

theorem rel_int_pow (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES) (hRealPow : Stmt.real_pow) :
    RelFun (IntRel c h)
      (RelFun (EquivRel (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj)) (IntRel c h))
      (dk_int_pow holSel holSel_valid c) (· ^ · : Int → Nat → Int) := by
  intro a x hax n m hnm
  let e := intIso c h
  let er := realEquiv c.1 hr
  let cast := dk_real_of_int holSel holSel_valid c
  let pow := dk_int_pow holSel holSel_valid c
  let relCast := rel_real_of_int c h hr hStep hCast
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hPow⟩
  change e (pow a n) = x ^ m
  apply Int.cast_injective (α := ℝ)
  calc
    ((e (pow a n) : Int) : ℝ) = er (cast (pow a n)) := (relCast _ _ rfl).symm
    _ = er (dk_real_pow holSel holSel_valid c.1 (cast a) n) :=
      congrArg er (hPow a n).symm
    _ = (x : ℝ) ^ m := rel_real_pow c.1 hr h.ind h.notSuc h.sucInj
      hRealPow _ _ (relCast a x hax) _ _ hnm
    _ = ((x ^ m : Int) : ℝ) := (Int.cast_pow x m).symm

theorem rel_int_abs (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hCond : Stmt.COND_CLAUSES) (hAbs : Stmt.real_abs) :
    RelFun (IntRel c h) (IntRel c h) (dk_int_abs holSel holSel_valid c) (abs : Int → Int) := by
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, _, _, _, _, _, op, _⟩
  exact rel_int_unop c h hr hStep hCast (fun a => (op a).symm)
    (fun _ => Int.cast_abs) (rel_real_abs c.1 hr hCond hAbs)

theorem rel_int_sub (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES) (hSub : Stmt.real_sub) :
    RelFun (IntRel c h) (RelFun (IntRel c h) (IntRel c h))
      (dk_int_sub holSel holSel_valid c) (· - · : Int → Int → Int) := by
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, op, _⟩
  exact rel_int_binop c h hr hStep hCast (fun a b => (op a b).symm)
    Int.cast_sub (rel_real_sub c.1 hr hSub)

/-- Transport the Euclidean specification, with the two explicitly stated zero cases. -/
private theorem intDivMod (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hCond : Stmt.COND_CLAUSES) (hAbs : Stmt.real_abs)
    (hDivMod : Stmt.INT_DIVISION) (hDivZero : Stmt.INT_DIV_0) (hModZero : Stmt.INT_REM_0)
    (a b : HolInt c) :
    intIso c h a / intIso c h b = intIso c h (dk_div holSel holSel_valid c a b) ∧
    intIso c h a % intIso c h b = intIso c h (dk_rem holSel holSel_valid c a b) := by
  let e := intIso c h
  let z := dk_int_of_num holSel holSel_valid c (HolE1.holZero (intNumCut c))
  let q := dk_div holSel holSel_valid c a b
  let r := dk_rem holSel holSel_valid c a b
  have hz : e z = 0 := e.apply_symm_apply 0
  change e a / e b = e q ∧ e a % e b = e r
  by_cases h0 : b = z
  · subst b
    have hq : q = z := hDivZero holSel holSel_valid c a
    have hm : r = a := hModZero holSel holSel_valid c a
    rw [hq, hm, hz, Int.ediv_zero, Int.emod_zero]
    exact ⟨rfl, rfl⟩
  · have hne : e b ≠ 0 := fun hb => h0 (e.injective (hb.trans hz.symm))
    obtain ⟨heq, hlo, hhi⟩ := hDivMod holSel holSel_valid c a b h0
    let mul := dk_int_mul holSel holSel_valid c q b
    let absb := dk_int_abs holSel holSel_valid c b
    have hmul : IntRel c h mul (e q * e b) :=
      rel_int_mul c h hr hStep hCast q (e q) rfl b (e b) rfl
    have hsum : e a = e q * e b + e r :=
      (congrArg e heq).trans (rel_int_add c h hr hStep hCast mul _ hmul r (e r) rfl)
    have hsum' : e r + e b * e q = e a := by
      rw [hsum, Int.mul_comm (e q) (e b), Int.add_comm]
    have hrlo : 0 ≤ e r :=
      (rel_int_le c h hr hStep hCast z 0 hz r (e r) rfl).mp hlo
    have habs : IntRel c h absb |e b| := rel_int_abs c h hr hStep hCast hCond hAbs b (e b) rfl
    have hrhi : e r < |e b| :=
      (rel_int_lt c h hr hStep hCast r (e r) rfl absb _ habs).mp hhi
    rcases lt_or_gt_of_ne hne with hneg | hpos
    · exact (Int.ediv_emod_unique' hneg).mpr
        ⟨hsum', hrlo, by simpa only [abs_of_neg hneg] using hrhi⟩
    · exact (Int.ediv_emod_unique hpos).mpr
        ⟨hsum', hrlo, by simpa only [abs_of_pos hpos] using hrhi⟩

theorem rel_rem (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hCond : Stmt.COND_CLAUSES) (hAbs : Stmt.real_abs)
    (hDivMod : Stmt.INT_DIVISION) (hDivZero : Stmt.INT_DIV_0) (hModZero : Stmt.INT_REM_0) :
    RelFun (IntRel c h) (RelFun (IntRel c h) (IntRel c h))
      (dk_rem holSel holSel_valid c) (· % · : Int → Int → Int) := by
  intro a x hax b y hby
  change intIso c h a = x at hax
  change intIso c h b = y at hby
  rw [← hax, ← hby]
  exact (intDivMod c h hr hStep hCast hCond hAbs hDivMod hDivZero hModZero a b).2.symm

theorem rel_div (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hCond : Stmt.COND_CLAUSES) (hAbs : Stmt.real_abs)
    (hDivMod : Stmt.INT_DIVISION) (hDivZero : Stmt.INT_DIV_0) (hModZero : Stmt.INT_REM_0) :
    RelFun (IntRel c h) (RelFun (IntRel c h) (IntRel c h))
      (dk_div holSel holSel_valid c) (· / · : Int → Int → Int) := by
  intro a x hax b y hby
  change intIso c h a = x at hax
  change intIso c h b = y at hby
  rw [← hax, ← hby]
  exact (intDivMod c h hr hStep hCast hCond hAbs hDivMod hDivZero hModZero a b).1.symm

theorem rel_real_zpow (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hPow : Stmt.real_pow) (hCond : Stmt.COND_CLAUSES)
    (hNum : Stmt.INT_OF_NUM_OF_INT) (hZpow : Stmt.real_zpow) :
    RelFun (RealRel c.1 hr) (RelFun (IntRel c h) (RealRel c.1 hr))
      (dk_real_zpow holSel holSel_valid c) (· ^ · : ℝ → Int → ℝ) := by
  intro a x hax b y hby
  let e := intIso c h
  let er := realEquiv c.1 hr
  let nc := intNumCut c
  let en := HolE1.numEquiv nc h.ind h.notSuc h.sucInj
  let z := dk_int_of_num holSel holSel_valid c (HolE1.holZero nc)
  let toNum := dk_num_of_int holSel holSel_valid c
  let le := dk_int_le holSel holSel_valid c
  let pow := dk_real_pow holSel holSel_valid c.1
  let neg := dk_int_neg holSel holSel_valid c
  let inv := dk_real_inv holSel holSel_valid c.1
  have hz : IntRel c h z (0 : Int) := e.apply_symm_apply 0
  have hbz : le z b ↔ 0 ≤ y := rel_int_le c h hr hStep hCast z 0 hz b y hby
  have hToNum (u : HolInt c) (v : Int) (huv : IntRel c h u v) (hv : 0 ≤ v) :
      EquivRel en (toNum u) v.toNat := by
    have hs := hNum holSel holSel_valid c u ((rel_int_le c h hr hStep hCast z 0 hz u v huv).mpr hv)
    have hv' := rel_int_of_num c h (toNum u) (en (toNum u)) rfl
    change e (dk_int_of_num holSel holSel_valid c (toNum u)) = Int.ofNat (en (toNum u)) at hv'
    rw [hs] at hv'
    exact Int.ofNat.inj (hv'.symm.trans (huv.trans (Int.toNat_of_nonneg hv).symm))
  let hp := rel_real_pow c.1 hr h.ind h.notSuc h.sucInj hPow
  let cond := dk_COND holSel (dk_Real holSel holSel_valid c.1)
  have hIf : dk_real_zpow holSel holSel_valid c a b =
      cond (le z b) (pow a (toNum b)) (inv (pow a (toNum (neg b)))) :=
    hZpow holSel holSel_valid c a b
  change er (dk_real_zpow holSel holSel_valid c a b) = x ^ y
  rw [hIf]
  by_cases hy : 0 ≤ y
  · have hTrue : le z b = True := propext ⟨fun _ => trivial, fun _ => hbz.mpr hy⟩
    rw [hTrue]
    have hc : cond True (pow a (toNum b)) (inv (pow a (toNum (neg b)))) = pow a (toNum b) :=
      (hCond holSel holSel_valid (dk_Real holSel holSel_valid c.1) _ _).1
    rw [hc]
    calc
      er (pow a (toNum b)) = x ^ y.toNat := hp a x hax _ _ (hToNum b y hby hy)
      _ = x ^ (y.toNat : Int) := (zpow_natCast x y.toNat).symm
      _ = x ^ y := congrArg (fun i : Int => x ^ i) (Int.toNat_of_nonneg hy)
  · have hFalse : le z b = False := propext ⟨fun p => hy (hbz.mp p), False.elim⟩
    rw [hFalse]
    have hc : cond False (pow a (toNum b)) (inv (pow a (toNum (neg b)))) =
        inv (pow a (toNum (neg b))) :=
      (hCond holSel holSel_valid (dk_Real holSel holSel_valid c.1) _ _).2
    rw [hc]
    have hn := rel_int_neg c h hr hStep hCast b y hby
    have hny : 0 ≤ -y := neg_nonneg.mpr (le_of_lt (lt_of_not_ge hy))
    have hpn := hp a x hax _ _ (hToNum (neg b) (-y) hn hny)
    calc
      er (inv (pow a (toNum (neg b)))) = (x ^ (-y).toNat)⁻¹ :=
        rel_real_inv c.1 hr _ _ hpn
      _ = (x ^ ((-y).toNat : Int))⁻¹ := congrArg Inv.inv (zpow_natCast x (-y).toNat).symm
      _ = x ^ y := by rw [Int.toNat_of_nonneg hny, ← zpow_neg, neg_neg]

theorem rel_int_divides (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES) (hDvd : Stmt.int_divides) :
    RelFun (IntRel c h) (RelFun (IntRel c h) Iff)
      (dk_int_divides holSel holSel_valid c) (· ∣ · : Int → Int → Prop) := by
  intro a x hax b y hby
  let e := intIso c h
  change dk_int_divides holSel holSel_valid c a b ↔ ∃ z : Int, y = x * z
  rw [hDvd holSel holSel_valid c b a]
  refine rel_ex_fn (biTotal_of_equiv e) _ _ ?_
  intro u z huz
  exact rel_eq_fn (biUnique_of_equiv e) b y hby _ _
    (rel_int_mul c h hr hStep hCast a x hax u z huz)

theorem rel_dist (c : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hAdd : Stmt.ADD_CLAUSES) (hDist : Stmt.dist) :
    RelFun (let e := HolE1.numEquiv c hInd hNotSuc hSucInj
      let n := dk_num holSel holSel_valid c
      let t := biTotal_of_equiv e
      let u := biUnique_of_equiv e
      EquivRel (prodEquiv c hFst hSnd hPair n n t u t u))
      (EquivRel (HolE1.numEquiv c hInd hNotSuc hSucInj))
      (dk_dist holSel holSel_valid c) (fun p : Nat × Nat => Nat.dist p.1 p.2) := by
  dsimp only
  let e := HolE1.numEquiv c hInd hNotSuc hSucInj
  let n := dk_num holSel holSel_valid c
  let t := biTotal_of_equiv e
  let u := biUnique_of_equiv e
  let ep := prodEquiv c hFst hSnd hPair n n t u t u
  let add := HolE1.rel_add c hInd hNotSuc hSucInj hAdd
  let sub := HolE1.rel_sub c hInd hNotSuc hSucInj hPre hSub
  intro p q hpq
  have he : ep.symm q = p := ep.symm_apply_eq.mpr hpq.symm
  change e (dk_dist holSel holSel_valid c p) = Nat.dist q.1 q.2
  rw [← he]
  rcases q with ⟨x, y⟩
  change e (dk_dist holSel holSel_valid c
    (dk_pair holSel holSel_valid c n n (e.symm x) (e.symm y))) = Nat.dist x y
  rw [hDist holSel holSel_valid c (e.symm y) (e.symm x)]
  have hx : EquivRel e (e.symm x) x := e.apply_symm_apply x
  have hy : EquivRel e (e.symm y) y := e.apply_symm_apply y
  exact add _ _ (sub _ _ hx _ _ hy) _ _ (sub _ _ hy _ _ hx)

theorem rel_int_sgn (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hCond : Stmt.COND_CLAUSES) (hSgn : Stmt.real_sgn) :
    RelFun (IntRel c h) (IntRel c h) (dk_int_sgn holSel holSel_valid c) Int.sign := by
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, _, _, _, _, _, _, _, _, op, _⟩
  refine rel_int_unop c h hr hStep hCast (fun a => (op a).symm) ?_ (rel_real_sgn c.1 hr hCond hSgn)
  intro x
  rcases lt_trichotomy x 0 with hneg | rfl | hpos
  · rw [Int.sign_eq_neg_one_of_neg hneg, Real.sign_of_neg (Int.cast_lt_zero.mpr hneg),
      Int.cast_neg, Int.cast_one]
  · rw [Int.sign_zero, Int.cast_zero, Real.sign_zero]
  · rw [Int.sign_eq_one_of_pos hpos, Real.sign_of_pos (Int.cast_pos.mpr hpos), Int.cast_one]

theorem rel_real_max (c : Premise.Cut_4) (h : RealLaws)
    (hCond : Stmt.COND_CLAUSES) (hBound : Stmt.real_max) :
    RelFun (RealRel c h) (RelFun (RealRel c h) (RealRel c h))
      (dk_real_max holSel holSel_valid c) (max : ℝ → ℝ → ℝ) := by
  intro a x hax b y hby
  let e := realEquiv c h
  let code := dk_Real holSel holSel_valid c
  let rel := RealRel c h
  change e (dk_real_max holSel holSel_valid c a b) = max x y
  rw [hBound holSel holSel_valid c b a]
  have hab := rel_real_le c h a x hax b y hby
  have h := HolE1.rel_cond hCond code rel _ (x ≤ y) hab b y hby a x hax
  change e (dk_COND holSel code (dk_real_le holSel holSel_valid c a b) b a) =
    @ite ℝ (x ≤ y) (Classical.propDecidable _) y x at h
  refine h.trans ?_
  by_cases hxy : x ≤ y
  · rw [ite_eq_left hxy, max_eq_right hxy]
  · rw [ite_eq_right hxy, max_eq_left (le_of_lt (lt_of_not_ge hxy))]

theorem rel_real_min (c : Premise.Cut_4) (h : RealLaws)
    (hCond : Stmt.COND_CLAUSES) (hBound : Stmt.real_min) :
    RelFun (RealRel c h) (RelFun (RealRel c h) (RealRel c h))
      (dk_real_min holSel holSel_valid c) (min : ℝ → ℝ → ℝ) := by
  intro a x hax b y hby
  let e := realEquiv c h
  let code := dk_Real holSel holSel_valid c
  let rel := RealRel c h
  change e (dk_real_min holSel holSel_valid c a b) = min x y
  rw [hBound holSel holSel_valid c a b]
  have hab := rel_real_le c h a x hax b y hby
  have h := HolE1.rel_cond hCond code rel _ (x ≤ y) hab a x hax b y hby
  change e (dk_COND holSel code (dk_real_le holSel holSel_valid c a b) a b) =
    @ite ℝ (x ≤ y) (Classical.propDecidable _) x y at h
  refine h.trans ?_
  by_cases hxy : x ≤ y
  · rw [ite_eq_left hxy, min_eq_left hxy]
  · rw [ite_eq_right hxy, min_eq_right (le_of_lt (lt_of_not_ge hxy))]

theorem rel_pairwise (hIn : Stmt.IN) (hPairwise : Stmt.pairwise) (a : Set) {A : Type}
    (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun r (RelFun r Iff)) (RelFun (RelFun r Iff) Iff)
      (dk_pairwise a) (fun f s => (_root_.Set.ofPred s).Pairwise f) := by
  intro f g hfg s t hst
  change dk_pairwise a f s ↔ ∀ x, t x → ∀ y, t y → x ≠ y → g x y
  rw [hPairwise holSel holSel_valid a s f]
  have h : (∀ x y, dk_IN a x s ∧ dk_IN a y s ∧ x ≠ y → f x y) ↔
      ∀ x y, t x ∧ t y ∧ x ≠ y → g x y := by
    refine rel_forall total (fun x x' hx => rel_forall total (fun y y' hy => ?_))
    rw [hIn holSel holSel_valid a s x, hIn holSel holSel_valid a s y]
    exact rel_imp (and_congr (hst x x' hx)
      (and_congr (hst y y' hy) (not_congr (rel_eq_fn unique x x' hx y y' hy))))
      (hfg x x' hx y y' hy)
  exact h.trans ⟨fun hw x hx y hy hne => hw x y ⟨hx, hy, hne⟩,
    fun hw x y ⟨hx, hy, hne⟩ => hw x hx y hy hne⟩

/-- A family of sets satisfies the chosen condition, with every set drawn from the given class. -/
private theorem rel_family {a : Set} {A : Type} {r : El a → A → Prop}
    (hIn : Stmt.IN) (total : IsBiTotal r) (unique : IsBiUnique r)
    (op : ((El a → Prop) → Prop) → El a → Prop)
    (native : ((A → Prop) → Prop) → A → Prop)
    (hOp : RelFun (RelFun (RelFun r Iff) Iff) (RelFun r Iff) op native)
    (c : ((El a → Prop) → Prop) → Prop) (d : ((A → Prop) → Prop) → Prop)
    (hcd : RelFun (RelFun (RelFun r Iff) Iff) Iff c d)
    (f : (El a → Prop) → Prop) (g : (A → Prop) → Prop)
    (hfg : RelFun (RelFun r Iff) Iff f g)
    (s : El a → Prop) (t : A → Prop) (hst : RelFun r Iff s t) :
    (∃ u, c u ∧ (∀ v, dk_IN (Polyproof.HolInhabited.arrow a Polyproof.HolInhabited.bool) v u →
      f v) ∧ op u = s) ↔
    ∃ u, d u ∧ (∀ v, u v → g v) ∧ native u = t := by
  let ts := biTotal_relFun total unique biTotal_iff
  let us := biUnique_relFun total biUnique_iff
  refine rel_ex_fn (biTotal_relFun ts us biTotal_iff) _ _ ?_
  intro u v huv
  refine and_congr (hcd u v huv) (and_congr (rel_forall ts ?_) ?_)
  · intro x y hxy
    rw [hIn holSel holSel_valid (Polyproof.HolInhabited.arrow a Polyproof.HolInhabited.bool) u x]
    exact rel_imp (huv x y hxy) (hfg x y hxy)
  · exact rel_eq_fn us _ _ (hOp u v huv) s t hst

theorem rel_union_of (hIn : Stmt.IN) (hOp : Stmt.IN_UNIONS) (hOf : Stmt.UNION_OF)
    (a : Set) {A : Type} (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun (RelFun (RelFun r Iff) Iff) Iff)
      (RelFun (RelFun (RelFun r Iff) Iff) (RelFun (RelFun r Iff) Iff))
      (dk_UNION_OF a)
      (fun c f s => ∃ u, c u ∧ (∀ v, u v → f v) ∧
        (fun x => x ∈ _root_.Set.sUnion {v | u (fun y => y ∈ v)}) = s) := by
  intro c d hcd f g hfg s t hst
  rw [hOf holSel holSel_valid a c f]
  exact rel_family hIn total unique _ _ (rel_unions hIn hOp a r total unique)
    c d hcd f g hfg s t hst

theorem rel_intersection_of (hIn : Stmt.IN) (hOp : Stmt.IN_INTERS) (hOf : Stmt.INTERSECTION_OF)
    (a : Set) {A : Type} (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun (RelFun (RelFun r Iff) Iff) Iff)
      (RelFun (RelFun (RelFun r Iff) Iff) (RelFun (RelFun r Iff) Iff))
      (dk_INTERSECTION_OF a)
      (fun c f s => ∃ u, c u ∧ (∀ v, u v → f v) ∧
        (fun x => x ∈ _root_.Set.sInter {v | u (fun y => y ∈ v)}) = s) := by
  intro c d hcd f g hfg s t hst
  rw [hOf holSel holSel_valid a c f]
  exact rel_family hIn total unique _ _ (rel_inters hIn hOp a r total unique)
    c d hcd f g hfg s t hst

theorem rel_arbitrary (hArbitrary : Stmt.ARBITRARY) (a : Set) {A : Type}
    (r : El a → A → Prop) :
    RelFun (RelFun (RelFun r Iff) Iff) Iff (dk_ARBITRARY a) (fun _ => True) := by
  intro s t _
  change dk_ARBITRARY a s ↔ True
  simp only [hArbitrary holSel holSel_valid a s]

theorem rel_int_max (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hCond : Stmt.COND_CLAUSES) (hBound : Stmt.real_max) :
    RelFun (IntRel c h) (RelFun (IntRel c h) (IntRel c h))
      (dk_int_max holSel holSel_valid c) (max : Int → Int → Int) := by
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, _, op, _⟩
  refine rel_int_binop c h hr hStep hCast (fun a b => (op a b).symm) ?_
    (rel_real_max c.1 hr hCond hBound)
  intro x y
  by_cases hxy : x ≤ y
  · rw [max_eq_right hxy, max_eq_right (show (x : ℝ) ≤ (y : ℝ) from Int.cast_le.mpr hxy)]
  · have hyx : y ≤ x := le_of_lt (lt_of_not_ge hxy)
    rw [max_eq_left hyx, max_eq_left (show (y : ℝ) ≤ (x : ℝ) from Int.cast_le.mpr hyx)]

theorem rel_int_min (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hCond : Stmt.COND_CLAUSES) (hBound : Stmt.real_min) :
    RelFun (IntRel c h) (RelFun (IntRel c h) (IntRel c h))
      (dk_int_min holSel holSel_valid c) (min : Int → Int → Int) := by
  rcases hCast holSel holSel_valid c with ⟨_, _, _, _, _, _, op, _⟩
  refine rel_int_binop c h hr hStep hCast (fun a b => (op a b).symm) ?_
    (rel_real_min c.1 hr hCond hBound)
  intro x y
  by_cases hxy : x ≤ y
  · rw [min_eq_left hxy, min_eq_left (show (x : ℝ) ≤ (y : ℝ) from Int.cast_le.mpr hxy)]
  · have hyx : y ≤ x := le_of_lt (lt_of_not_ge hxy)
    rw [min_eq_right hyx, min_eq_right (show (y : ℝ) ≤ (x : ℝ) from Int.cast_le.mpr hyx)]

/-- HOL selection on the empty predicate returns the carrier's designated inhabitant. -/
theorem rel_arb (hArb : Stmt.ARB) (a : Set) {A : Type} {r : El a → A → Prop}
    (total : IsBiTotal r) :
    r (dk_ARB holSel a) (total.fwd a.point) := by
  rw [hArb holSel holSel_valid a]
  have h : ¬ ∃ x : El a, (fun _ : El a => False) x := fun ⟨_, hf⟩ => hf
  change r (holSel a (fun _ : El a => False)) (total.fwd a.point)
  rw [holSel, dite_eq_right h]
  exact total.rel_fwd a.point

/-- Restrict a total function and retain HOL's designated value outside the domain. -/
theorem rel_restriction (hIn : Stmt.IN) (hCond : Stmt.COND_CLAUSES)
    (hArb : Stmt.ARB) (hRestriction : Stmt.RESTRICTION) (a b : Set) {A B : Type}
    (r : El a → A → Prop) (s : El b → B → Prop) (total : IsBiTotal s) :
    RelFun (RelFun r Iff) (RelFun (RelFun r s) (RelFun r s))
      (dk_RESTRICTION holSel a b)
      (fun t f x => @ite B (t x) (Classical.propDecidable _) (f x) (total.fwd b.point)) := by
  intro u v huv f g hfg x y hxy
  change s (dk_RESTRICTION holSel a b u f x)
    (@ite B (v y) (Classical.propDecidable _) (g y) (total.fwd b.point))
  rw [hRestriction holSel holSel_valid a b u f x, hIn holSel holSel_valid a u x]
  exact HolE1.rel_cond hCond b s _ _ (huv x y hxy) _ _ (hfg x y hxy) _ _ (rel_arb hArb b total)

/-- The HOL notion of an extensional total function fixes its value outside the given set. -/
def extensionalAt {A B : Type} (fallback : B) (s : A → Prop) (f : A → B) : Prop :=
  ∀ x, ¬s x → f x = fallback

theorem rel_extensional (hIn : Stmt.IN) (hArb : Stmt.ARB) (hExt : Stmt.IN_EXTENSIONAL)
    (a b : Set) {A B : Type} (r : El a → A → Prop) (s : El b → B → Prop)
    (ta : IsBiTotal r) (tb : IsBiTotal s) (ub : IsBiUnique s) :
    RelFun (RelFun r Iff) (RelFun (RelFun r s) Iff)
      (dk_EXTENSIONAL holSel a b) (extensionalAt (tb.fwd b.point)) := by
  intro u v huv f g hfg
  let fn := Polyproof.HolInhabited.arrow a b
  change dk_EXTENSIONAL holSel a b u f ↔ ∀ x, ¬v x → g x = tb.fwd b.point
  rw [← hIn holSel holSel_valid fn (dk_EXTENSIONAL holSel a b u) f,
    hExt holSel holSel_valid a b u f]
  refine rel_forall ta (fun x y hxy => ?_)
  rw [hIn holSel holSel_valid a u x]
  exact rel_imp (not_congr (huv x y hxy))
    (rel_eq_fn ub _ _ (hfg x y hxy) _ _ (rel_arb hArb b tb))

theorem rel_cartesian_product (hIn : Stmt.IN) (hArb : Stmt.ARB) (hExt : Stmt.IN_EXTENSIONAL)
    (hProduct : Stmt.IN_CARTESIAN_PRODUCT) (b a : Set) {A B : Type}
    (r : El a → A → Prop) (s : El b → B → Prop)
    (ta : IsBiTotal r) (tb : IsBiTotal s) (ub : IsBiUnique s) :
    RelFun (RelFun r Iff) (RelFun (RelFun r (RelFun s Iff)) (RelFun (RelFun r s) Iff))
      (dk_cartesian_product holSel b a)
      (fun t d g => extensionalAt (tb.fwd b.point) t g ∧
        g ∈ _root_.Set.pi (.ofPred t) (fun x : A => (_root_.Set.ofPred (d x) : _root_.Set B))) := by
  intro u v huv p q hpq f g hfg
  let fn := Polyproof.HolInhabited.arrow a b
  change dk_cartesian_product holSel b a u p f ↔
    extensionalAt (tb.fwd b.point) v g ∧ (∀ x, v x → q x (g x))
  rw [← hIn holSel holSel_valid fn (dk_cartesian_product holSel b a u p) f,
    hProduct holSel holSel_valid b a u p f]
  refine and_congr (rel_extensional hIn hArb hExt a b r s ta tb ub u v huv f g hfg)
    (rel_forall ta (fun x y hxy => ?_))
  rw [hIn holSel holSel_valid a u x, hIn holSel holSel_valid b (p x) (f x)]
  exact rel_imp (huv x y hxy) (hpq x y hxy _ _ (hfg x y hxy))

/-- A unique witness determines the value. With no witness, use the source carrier's transported point. -/
noncomputable def chooseOr {A : Type} (fallback : A) (p : A → Prop) : A :=
  @dite A (∃ x, p x) (Classical.propDecidable _) (fun h => Classical.choose h) fun _ => fallback

private theorem rel_select_unique (a : Set) {A : Type} (e : El a ≃ A)
    (p : El a → Prop) (q : A → Prop) (hq : ∀ x, p x ↔ q (e x))
    (unique : ∀ x y, q x → q y → x = y) :
    EquivRel e (holSel a p) (chooseOr (e a.point) q) := by
  change e (holSel a p) = chooseOr (e a.point) q
  by_cases h : ∃ y, q y
  · rw [chooseOr, dite_eq_left h]
    have hs := (hq (e.symm (Classical.choose h))).mpr (by simpa using Classical.choose_spec h)
    exact unique _ _ ((hq _).mp (holSel_valid _ _ _ hs)) (Classical.choose_spec h)
  · have hp : ¬ ∃ x, p x := fun ⟨x, hx⟩ => h ⟨e x, (hq x).mp hx⟩
    rw [chooseOr, dite_eq_right h, holSel, dite_eq_right hp]

/-- HOL's integer abstraction on native carriers. Its argument need not be an integer. -/
noncomputable def intOfReal (fallback : Int) (x : ℝ) : Int :=
  chooseOr fallback fun z => (z : ℝ) = x

theorem rel_int_of_real (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES) :
    RelFun (RealRel c.1 hr) (IntRel c h) (dk_int_of_real holSel holSel_valid c)
      (intOfReal (intIso c h (dk_int holSel holSel_valid c).point)) := by
  intro a x hax
  let e := intIso c h
  let er := realEquiv c.1 hr
  let code := dk_int holSel holSel_valid c
  let rep := dk_real_of_int holSel holSel_valid c
  let p := fun u => rep u = a
  let q := fun z : Int => (z : ℝ) = x
  -- The typedef abstraction selects from the fibre of its representation map.
  change EquivRel e (holSel code p) (chooseOr (e code.point) q)
  refine rel_select_unique code e p q (fun u => ?_) (fun y z hy hz => ?_)
  · have hrepr : er (rep u) = (e u : ℝ) := rel_real_of_int c h hr hStep hCast u (e u) rfl
    change er a = x at hax
    exact ⟨fun ha => hrepr.symm.trans ((congrArg er ha).trans hax), fun ha =>
      er.injective (hrepr.trans (ha.trans hax.symm))⟩
  · exact Int.cast_injective (α := ℝ) (hy.trans hz.symm)

theorem rel_map (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hMap : Stmt.MAP) (a b : Set) {A B : Type}
    (ea : El a ≃ A) (eb : El b ≃ B) {r : El a → A → Prop} {s : El b → B → Prop}
    (hr : ∀ x y, r x y ↔ EquivRel ea x y) (hs : ∀ x y, s x y ↔ EquivRel eb x y) :
    RelFun (RelFun r s)
      (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea))
        (EquivRel (HolE1.listEquiv c hInd hNotNil hCons b eb)))
      (dk_MAP holSel holSel_valid c a b) (@List.map A B) := by
  intro f g hfg
  apply relFun₁_of_symm
  intro xs
  have rules := hMap holSel holSel_valid c a b
  induction xs with
  | nil => exact rules.1 f
  | cons x xs ih =>
    have step := rules.2 f (ea.symm x) (HolE1.fromList c ea xs)
    have h : eb (f (ea.symm x)) = g x := (hs _ _).mp (hfg (ea.symm x) x ((hr _ _).mpr (ea.apply_symm_apply x)))
    have headEq : f (ea.symm x) = eb.symm (g x) :=
      eb.injective (h.trans (eb.apply_symm_apply _).symm)
    change dk_MAP holSel holSel_valid c a b
        f (dk_CONS holSel holSel_valid c a (ea.symm x) (HolE1.fromList c ea xs)) =
      dk_CONS holSel holSel_valid c b (eb.symm (g x)) (HolE1.fromList c eb (xs.map g))
    rw [step, headEq]
    exact congrArg (dk_CONS holSel holSel_valid c b (eb.symm (g x))) ih

theorem rel_all (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hAll : Stmt.ALL) (a : Set) {A : Type}
    (e : El a ≃ A) {r : El a → A → Prop} (hr : ∀ x y, r x y ↔ EquivRel e x y) :
    RelFun (RelFun r Iff) (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a e)) Iff)
      (dk_ALL holSel holSel_valid c a) (fun p xs => ∀ x ∈ xs, p x) := by
  intro p q hpq xs ys hxs
  let le := HolE1.listEquiv c hInd hNotNil hCons a e
  have hxs' : le xs = ys := hxs
  have he : xs = HolE1.fromList c e ys := le.injective (hxs'.trans (le.apply_symm_apply ys).symm)
  subst xs
  clear hxs hxs'
  change dk_ALL holSel holSel_valid c a p (HolE1.fromList c e ys) ↔ ∀ x ∈ ys, q x
  induction ys with
  | nil =>
    change dk_ALL holSel holSel_valid c a p (dk_NIL holSel holSel_valid c a) ↔ _
    rw [(hAll holSel holSel_valid c a a.point p (dk_NIL holSel holSel_valid c a)).1]
    exact ⟨fun _ => List.forall_mem_nil _, fun _ => trivial⟩
  | cons y ys ih =>
    let x := e.symm y
    let tail := HolE1.fromList c e ys
    change dk_ALL holSel holSel_valid c a p (dk_CONS holSel holSel_valid c a x tail) ↔ _
    rw [(hAll holSel holSel_valid c a x p tail).2, List.forall_mem_cons]
    exact and_congr (hpq x y ((hr x y).mpr (e.apply_symm_apply y))) ih

/-- Preserve choice observations that agree on all witnesses and on the two fallback values. -/
private theorem rel_chooseOr (a : Set) {A : Type} {r : El a → A → Prop}
    (t : IsBiTotal r) (p : El a → Prop) (q : A → Prop)
    (h : RelFun r Iff p q) {observation : El a → A → Prop}
    (agrees : ∀ x y, p x → q y → observation x y)
    (fallback : observation a.point (t.fwd a.point)) :
    observation (holSel a p) (chooseOr (t.fwd a.point) q) := by
  by_cases hq : ∃ y, q y
  · rw [chooseOr, dite_eq_left hq]
    have witness := Classical.choose_spec hq
    have hp := (h _ _ (t.rel_bwd _)).mpr witness
    exact agrees _ _ (holSel_valid a p _ hp) witness
  · have hp : ¬ ∃ x, p x := fun ⟨x, hx⟩ => hq ⟨t.fwd x, (h _ _ (t.rel_fwd x)).mp hx⟩
    rw [chooseOr, dite_eq_right hq, holSel, dite_eq_right hp]
    exact fallback

/-- The operation's two-sided identity if it exists, or the source carrier's point. -/
noncomputable def neutralWithDefault {A : Type} (fallback : A) (g : A → A → A) : A :=
  chooseOr fallback fun e => ∀ x, g e x = x ∧ g x e = x

theorem rel_neutral (hNeutral : Stmt.neutral) (a : Set) {A : Type}
    (r : El a → A → Prop) (t : IsBiTotal r) (u : IsBiUnique r) :
    RelFun (RelFun r (RelFun r r)) r (dk_neutral holSel a) (neutralWithDefault (t.fwd a.point)) := by
  intro f g hfg
  let p := fun e => ∀ x, f e x = x ∧ f x e = x
  let q := fun e => ∀ x, g e x = x ∧ g x e = x
  have hpq : RelFun r Iff p q := by
    intro e e' he
    refine rel_forall t (fun x y hxy => ?_)
    exact and_congr (rel_eq_fn u _ _ (hfg e e' he x y hxy) x y hxy)
      (rel_eq_fn u _ _ (hfg x y hxy e e' he) x y hxy)
  have h : dk_neutral holSel a f = holSel a p := hNeutral holSel holSel_valid a f
  change r (dk_neutral holSel a f) (chooseOr (t.fwd a.point) q)
  rw [h]
  refine rel_chooseOr a t p q hpq (fun x y hx hy => ?_) (t.rel_fwd a.point)
  have hx' := (hpq x _ (t.rel_fwd x)).mp hx
  have he : t.fwd x = y := ((hy (t.fwd x)).2).symm.trans ((hx' y).1)
  exact he ▸ t.rel_fwd x

theorem rel_monoidal (hNeutral : Stmt.neutral) (hMonoidal : Stmt.monoidal) (a : Set)
    {A : Type} (r : El a → A → Prop) (t : IsBiTotal r) (u : IsBiUnique r) :
    RelFun (RelFun r (RelFun r r)) Iff (dk_monoidal holSel a)
      (fun g => (∀ x y, g x y = g y x) ∧ (∀ x y z, g x (g y z) = g (g x y) z) ∧
        ∀ x, g (neutralWithDefault (t.fwd a.point) g) x = x) := by
  intro f g hfg
  rw [hMonoidal holSel holSel_valid a f]
  refine and_congr (rel_forall t (fun x x' hx => rel_forall t (fun y y' hy => ?_))) ?_
  · exact rel_eq_fn u _ _ (hfg x x' hx y y' hy) _ _ (hfg y y' hy x x' hx)
  refine and_congr (rel_forall t (fun x x' hx => rel_forall t
    (fun y y' hy => rel_forall t (fun z z' hz => ?_)))) ?_
  · exact rel_eq_fn u _ _ (hfg x x' hx _ _ (hfg y y' hy z z' hz))
      _ _ (hfg _ _ (hfg x x' hx y y' hy) z z' hz)
  · refine rel_forall t (fun x y hxy => ?_)
    exact rel_eq_fn u _ _ (hfg _ _ (rel_neutral hNeutral a r t u f g hfg) x y hxy) x y hxy

theorem rel_support (hIn : Stmt.IN) (hNeutral : Stmt.neutral) (hSupport : Stmt.IN_SUPPORT)
    (a b : Set) {A B : Type} (r : El a → A → Prop) (s : El b → B → Prop)
    (tb : IsBiTotal s) (ub : IsBiUnique s) :
    RelFun (RelFun s (RelFun s s))
      (RelFun (RelFun r s) (RelFun (RelFun r Iff) (RelFun r Iff)))
      (dk_support holSel a b)
      (fun op g t y => t y ∧ g y ≠ neutralWithDefault (tb.fwd b.point) op) := by
  intro op op' hop f g hfg u t hut x y hxy
  rw [← hIn holSel holSel_valid a (dk_support holSel a b op f u) x,
    hSupport holSel holSel_valid a b op f x u, hIn holSel holSel_valid a u x]
  exact and_congr (hut x y hxy) (not_congr
    (rel_eq_fn ub _ _ (hfg x y hxy) _ _ (rel_neutral hNeutral b s tb ub op op' hop)))

private def setFoldSpec {A B : Type} (step : A → B → B) (seed : B)
    (f : (A → Prop) → B) : Prop :=
  f (fun _ => False) = seed ∧
    ∀ x t, (_root_.Set.ofPred t).Finite →
      f (fun y => y ∈ (insert x (_root_.Set.ofPred t) : _root_.Set A)) =
        @ite B (t x) (Classical.propDecidable _) (f t) (step x (f t))

/-- The recursive set fold observes its choice only on finite sets. -/
noncomputable def setFold {A B : Type} (fallback : B) (step : A → B → B) (seed : B)
    (t : A → Prop) : B :=
  chooseOr (fun _ => fallback) (setFoldSpec step seed) t

private theorem setFoldSpec_eqOnFinite {A B : Type} {step : A → B → B} {seed : B}
    {f g : (A → Prop) → B} (hf : setFoldSpec step seed f) (hg : setFoldSpec step seed g)
    {t : _root_.Set A} (ht : t.Finite) : f (fun x => x ∈ t) = g (fun x => x ∈ t) := by
  refine _root_.Set.Finite.induction_on
    (motive := fun s _ => f (fun x => x ∈ s) = g (fun x => x ∈ s))
    t ht (hf.1.trans hg.1.symm) ?_
  intro x s hx hs ih
  have hfs := hf.2 x (fun y => y ∈ s) hs
  have hgs := hg.2 x (fun y => y ∈ s) hs
  rw [ite_eq_right hx] at hfs hgs
  exact hfs.trans ((congrArg (step x) ih).trans hgs.symm)

/-- The choice operator transfers to the source selection transported across the equivalence.
    Independent classical choice on the target would not be sound: witnesses need not
    correspond. Transporting the source selection makes the relation exact. -/
theorem rel_choose_op (a : Set) {A : Type} {r : El a → A → Prop} (tb : IsBiTotal r) :
    RelFun (RelFun r Iff) r
      (Polyproof.HolInhabited.choose holSel a)
      (fun q => tb.fwd (holSel a (fun x => q (tb.fwd x)))) := by
  intro p q hpq
  have key : p = fun x => q (tb.fwd x) := by
    funext x
    exact propext (hpq x (tb.fwd x) (tb.rel_fwd x))
  rw [key]
  exact tb.rel_fwd _

/-- Exact target of `ITSET`: choose, in the source selection, a function whose
transported image satisfies the translated finite-fold specification, then apply
it to the target set.  This is the choice-backed meaning of HOL Light's `ITSET`;
unlike `setFold`, it makes no independent choice for infinite inputs. -/
private noncomputable abbrev itsetNative (a b : Set) {A B : Type}
    (r : El a → A → Prop) (s : El b → B → Prop)
    (ta : IsBiTotal r) (ua : IsBiUnique r) (tb : IsBiTotal s) (ub : IsBiUnique s)
    (g : A → B → B) (v : A → Prop) (w : B) : B :=
  let pa := Polyproof.HolInhabited.arrow a Polyproof.HolInhabited.bool
  let code := Polyproof.HolInhabited.arrow pa b
  let tp := biTotal_relFun ta ua biTotal_iff
  let up := biUnique_relFun ta biUnique_iff
  let tf := biTotal_relFun tp up tb
  (tf.fwd (holSel code (fun F => setFoldSpec g w (tf.fwd F)))) v

/-- `ITSET` itself, using exact transported choice.  No finiteness side
condition is needed: the source and target choose among the same transferred
fold-spec functions, and application is then pointwise transfer. -/
theorem rel_ITSET (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hFinInd : Stmt.FINITE_INDUCT) (hFinRules : Stmt.FINITE_RULES) (hCond : Stmt.COND_CLAUSES)
    (hItset : Stmt.ITSET) (a b : Set) {A B : Type} (r : El a → A → Prop)
    (s : El b → B → Prop) (ta : IsBiTotal r) (ua : IsBiUnique r) (tb : IsBiTotal s) (ub : IsBiUnique s) :
    RelFun (RelFun r (RelFun s s)) (RelFun (RelFun r Iff) (RelFun s s))
      (dk_ITSET holSel a b) (itsetNative a b r s ta ua tb ub) := by
  intro f g hfg u v huv z w hzw
  let pa := Polyproof.HolInhabited.arrow a Polyproof.HolInhabited.bool
  let code := Polyproof.HolInhabited.arrow pa b
  let tp := biTotal_relFun ta ua biTotal_iff
  let up := biUnique_relFun ta biUnique_iff
  let tf := biTotal_relFun tp up tb
  let hFinite := rel_finite hIn hEmpty hInsert hFinInd hFinRules a r ta ua
  let sourceSpec := fun (F : El code) => F (dk_EMPTY a) = z ∧
    ∀ x t, dk_FINITE a t → F (dk_INSERT a x t) =
      dk_COND holSel b (dk_IN a x t) (F t) (f x (F t))
  have specRel : RelFun (RelFun (RelFun r Iff) s) Iff sourceSpec (setFoldSpec g w) := by
    intro F G hFG
    refine and_congr (rel_eq_fn ub _ _ (hFG _ _ (rel_empty hIn hEmpty a r)) z w hzw)
      (rel_forall ta (fun x y hxy => rel_forall tp (fun t t' htt => ?_)))
    refine rel_imp (hFinite t t' htt) ?_
    have hmem : dk_IN a x t ↔ t' y := by
      rw [hIn holSel holSel_valid a t x]
      exact htt x y hxy
    have hrec := hFG t t' htt
    exact rel_eq_fn ub _ _ (hFG _ _ (rel_insert hIn hInsert a r ua x y hxy t t' htt))
      _ _ (HolE1.rel_cond hCond b s (dk_IN a x t) (t' y) hmem _ _ hrec _ _
        (hfg x y hxy _ _ hrec))
  have hs : dk_ITSET holSel a b f u z = holSel code sourceSpec u :=
    hItset holSel holSel_valid a b z f u
  rw [hs]
  change s (holSel code sourceSpec u)
    ((tf.fwd (holSel code (fun F => setFoldSpec g w (tf.fwd F)))) v)
  exact rel_choose_op code tf sourceSpec (setFoldSpec g w) specRel u v huv

private theorem rel_itset (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hFinInd : Stmt.FINITE_INDUCT) (hFinRules : Stmt.FINITE_RULES) (hCond : Stmt.COND_CLAUSES)
    (hItset : Stmt.ITSET) (a b : Set) {A B : Type} (r : El a → A → Prop)
    (s : El b → B → Prop) (ta : IsBiTotal r) (ua : IsBiUnique r) (tb : IsBiTotal s) (ub : IsBiUnique s)
    (f : El a → El b → El b) (g : A → B → B) (hfg : RelFun r (RelFun s s) f g)
    (u : El a → Prop) (v : A → Prop) (huv : RelFun r Iff u v) (hv : (_root_.Set.ofPred v).Finite)
    (z : El b) (w : B) (hzw : s z w) :
    s (dk_ITSET holSel a b f u z) (setFold (tb.fwd b.point) g w v) := by
  let pa := Polyproof.HolInhabited.arrow a Polyproof.HolInhabited.bool
  let code := Polyproof.HolInhabited.arrow pa b
  let tp := biTotal_relFun ta ua biTotal_iff
  let up := biUnique_relFun ta biUnique_iff
  let tf := biTotal_relFun tp up tb
  let hFinite := rel_finite hIn hEmpty hInsert hFinInd hFinRules a r ta ua
  let sourceSpec := fun (F : El code) => F (dk_EMPTY a) = z ∧
    ∀ x t, dk_FINITE a t → F (dk_INSERT a x t) =
      dk_COND holSel b (dk_IN a x t) (F t) (f x (F t))
  have specRel : RelFun (RelFun (RelFun r Iff) s) Iff sourceSpec (setFoldSpec g w) := by
    intro F G hFG
    refine and_congr (rel_eq_fn ub _ _ (hFG _ _ (rel_empty hIn hEmpty a r)) z w hzw)
      (rel_forall ta (fun x y hxy => rel_forall tp (fun t t' htt => ?_)))
    refine rel_imp (hFinite t t' htt) ?_
    have hmem : dk_IN a x t ↔ t' y := by
      rw [hIn holSel holSel_valid a t x]
      exact htt x y hxy
    have hrec := hFG t t' htt
    exact rel_eq_fn ub _ _ (hFG _ _ (rel_insert hIn hInsert a r ua x y hxy t t' htt))
      _ _ (HolE1.rel_cond hCond b s (dk_IN a x t) (t' y) hmem _ _ hrec _ _
        (hfg x y hxy _ _ hrec))
  have hs : dk_ITSET holSel a b f u z = holSel code sourceSpec u :=
    hItset holSel holSel_valid a b z f u
  rw [hs]
  change s (holSel code sourceSpec u) (chooseOr (tf.fwd code.point) (setFoldSpec g w) v)
  refine rel_chooseOr code tf sourceSpec (setFoldSpec g w) specRel
    (observation := fun F G => s (F u) (G v)) ?_ ((tf.rel_fwd code.point) u v huv)
  intro F G hF hG
  have hF' := (specRel F (tf.fwd F) (tf.rel_fwd F)).mp hF
  have hEq : tf.fwd F v = G v := setFoldSpec_eqOnFinite hF' hG hv
  exact hEq ▸ tf.rel_fwd F u v huv

/-- Apply the fold when support is finite, and use the operation's neutral value otherwise. -/
noncomputable def iterateWithDefault {A B : Type} (fallback : B) (op : B → B → B)
    (t : A → Prop) (g : A → B) : B :=
  let seed := neutralWithDefault fallback op
  let support := fun x => t x ∧ g x ≠ seed
  @ite B (_root_.Set.ofPred support).Finite (Classical.propDecidable _)
    (setFold fallback (fun x => op (g x)) seed support) seed

theorem rel_iterate (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hFinInd : Stmt.FINITE_INDUCT) (hFinRules : Stmt.FINITE_RULES) (hCond : Stmt.COND_CLAUSES)
    (hNeutral : Stmt.neutral) (hSupport : Stmt.IN_SUPPORT) (hItset : Stmt.ITSET)
    (hIterate : Stmt.iterate) (a b : Set) {A B : Type} (r : El a → A → Prop)
    (s : El b → B → Prop) (ta : IsBiTotal r) (ua : IsBiUnique r) (tb : IsBiTotal s) (ub : IsBiUnique s) :
    RelFun (RelFun s (RelFun s s)) (RelFun (RelFun r Iff) (RelFun (RelFun r s) s))
      (dk_iterate holSel a b) (iterateWithDefault (tb.fwd b.point)) := by
  intro op op' hop u v huv f g hfg
  let support := dk_support holSel a b op f u
  let z := dk_neutral holSel b op
  let w := neutralWithDefault (tb.fwd b.point) op'
  let support' := fun y => v y ∧ g y ≠ w
  let hs := rel_support hIn hNeutral hSupport a b r s tb ub op op' hop f g hfg u v huv
  let hz := rel_neutral hNeutral b s tb ub op op' hop
  let hfin := rel_finite hIn hEmpty hInsert hFinInd hFinRules a r ta ua support support' hs
  change s (dk_iterate holSel a b op u f)
    (@ite B (_root_.Set.ofPred support').Finite (Classical.propDecidable _)
      (setFold (tb.fwd b.point) (fun y => op' (g y)) w support') w)
  rw [hIterate holSel holSel_valid a b f u op]
  by_cases h : (_root_.Set.ofPred support').Finite
  · have hsource : dk_FINITE a support = True :=
      propext ⟨fun _ => True.intro, fun _ => hfin.mpr h⟩
    change s (dk_COND holSel b (dk_FINITE a support)
      (dk_ITSET holSel a b (fun x => op (f x)) support z) z) _
    rw [ite_eq_left h, hsource, (hCond holSel holSel_valid b _ _).1]
    exact rel_itset hIn hEmpty hInsert hFinInd hFinRules hCond hItset a b r s ta ua tb ub
      _ _ (fun x y hxy => hop _ _ (hfg x y hxy)) support support' hs h z w hz
  · have hsource : dk_FINITE a support = False :=
      propext ⟨fun hs => h (hfin.mp hs), False.elim⟩
    change s (dk_COND holSel b (dk_FINITE a support)
      (dk_ITSET holSel a b (fun x => op (f x)) support z) z) _
    rw [ite_eq_right h, hsource, (hCond holSel holSel_valid b _ _).2]
    exact hz

/-- The source induction law exhibits one inhabitant and makes every value equal to it. -/
noncomputable def unitEquiv (c : Premise.Cut_1) (h : Stmt.one_INDUCT) :
    El (dk_1 holSel holSel_valid c) ≃ Unit where
  toFun := fun _ => ()
  invFun := fun _ => dk_one holSel holSel_valid c
  left_inv := fun x => h holSel holSel_valid c (fun y => dk_one holSel holSel_valid c = y) rfl x
  right_inv := fun x => by cases x; rfl

/-- Native real summation uses the same finite-support argument as natural summation. -/
theorem rel_sum (c : Premise.Cut_4) (h : RealLaws)
    (hCond : Stmt.COND_CLAUSES) (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY)
    (hInsert : Stmt.IN_INSERT) (hInd : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES)
    (hClauses : Stmt.SUM_CLAUSES) (hSupport : Stmt.SUM_SUPPORT)
    (hInSupport : Stmt.IN_SUPPORT) (hNeutral : Stmt.NEUTRAL_REAL_ADD)
    (hDegenerate : Stmt.SUM_DEGENERATE) (hElim : Stmt.IN_ELIM_THM)
    (a : Set) {A : Type} (r : El a → A → Prop) (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun r Iff) (RelFun (RelFun r (RealRel c h)) (RealRel c h))
      (dk_sum holSel holSel_valid c a) (fun t g => ∑ᶠ y ∈ _root_.Set.ofPred t, g y) := by
  let field := realField c h
  let order := realOrder c h
  let iso := realIso c h
  let clauses := hClauses holSel holSel_valid c a a
  have hZero : RealRel c h (realZero c) 0 := map_zero iso
  exact rel_finsum a (dk_Real holSel holSel_valid c) (realEquiv c h) hCond hIn hEmpty hInsert hInd hRules
    hInSupport hElim r total unique (realZero c) (dk_real_add holSel holSel_valid c)
    (dk_sum holSel holSel_valid c a) clauses.1 clauses.2 (hSupport holSel holSel_valid c a)
    (hNeutral holSel holSel_valid c) (hDegenerate holSel holSel_valid c a) hZero (rel_real_add c h)

private theorem polynomial_iff_interval_sum (f : ℝ → ℝ) :
    (∃ n : Nat, ∃ a : Nat → ℝ, ∀ x, f x = ∑ᶠ i ∈ _root_.Set.Icc 0 n, a i * x ^ i) ↔
      ∃ p : Polynomial ℝ, ∀ x, f x = p.eval x := by
  have interval (n : Nat) : _root_.Set.Icc 0 n = (Finset.range (n + 1) : _root_.Set Nat) := by
    ext i
    simp
  constructor
  · rintro ⟨n, a, ha⟩
    refine ⟨∑ i ∈ Finset.range (n + 1), Polynomial.C (a i) * Polynomial.X ^ i, fun x => ?_⟩
    rw [ha x, interval n, finsum_mem_coe_finset, Polynomial.eval_finsetSum]
    simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X_pow]
  · rintro ⟨p, hp⟩
    refine ⟨p.natDegree, p.coeff, fun x => ?_⟩
    rw [hp x, interval p.natDegree, finsum_mem_coe_finset, Polynomial.eval_eq_sum_range]

theorem rel_polynomial_function (c : Premise.Cut_4) (h : RealLaws)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG) (hPow : Stmt.real_pow)
    (hCond : Stmt.COND_CLAUSES) (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY)
    (hInsert : Stmt.IN_INSERT) (hFinInd : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES)
    (hClauses : Stmt.SUM_CLAUSES) (hSupport : Stmt.SUM_SUPPORT)
    (hInSupport : Stmt.IN_SUPPORT) (hNeutral : Stmt.NEUTRAL_REAL_ADD)
    (hDegenerate : Stmt.SUM_DEGENERATE) (hElim : Stmt.IN_ELIM_THM)
    (hPoly : Stmt.polynomial_function) :
    RelFun (RelFun (RealRel c h) (RealRel c h)) Iff
      (dk_polynomial_function holSel holSel_valid c)
      (fun f => ∃ p : Polynomial ℝ, ∀ x, f x = p.eval x) := by
  let nc := c.1.1.1
  let e := HolE1.numEquiv nc hInd hNotSuc hSucInj
  let rn := EquivRel e
  let rr := RealRel c h
  let tn := biTotal_of_equiv e
  let un := biUnique_of_equiv e
  let tr := biTotal_of_equiv (realEquiv c h)
  let ur := biUnique_of_equiv (realEquiv c h)
  have sumRel := rel_sum c h hCond hIn hEmpty hInsert hFinInd hRules hClauses hSupport
    hInSupport hNeutral hDegenerate hElim (dk_num holSel holSel_valid nc) rn tn un
  have segRel := rel_numseg nc hInd hNotSuc hSucInj hLe hIn hSeg
  have zeroRel : rn (HolE1.holZero nc) 0 := e.apply_symm_apply 0
  intro f g hfg
  rw [hPoly holSel holSel_valid c f]
  refine Iff.trans ?_ (polynomial_iff_interval_sum g)
  refine rel_ex_fn tn _ _ ?_
  intro m n hmn
  refine rel_ex_fn (biTotal_relFun tn un tr) _ _ ?_
  intro a b hab
  refine rel_forall tr ?_
  intro x y hxy
  refine rel_eq_fn ur _ _ (hfg x y hxy) _ _ ?_
  refine sumRel _ _ (segRel _ _ zeroRel m n hmn) _ _ ?_
  intro j k hjk
  exact rel_real_mul c h _ _ (hab j k hjk) _ _
    (rel_real_pow c h hInd hNotSuc hSucInj hPow x y hxy j k hjk)


/-! ### Batch 09: first-order constructors, conditionals, comparisons, and list recursion -/

/-- HOL's polymorphic identity is the native identity on every aligned carrier. -/
theorem rel_i (hI : Stmt.I_DEF) (a : Set) {A : Type} (r : El a → A → Prop) :
    RelFun r r (dk_I a) (fun x : A => x) := by
  intro x y hxy
  change r (dk_I a x) y
  rw [hI a]
  exact hxy

/-- The unique inhabitant of the unit typedef. -/
theorem rel_one (c : Premise.Cut_1) (hInd : Stmt.one_INDUCT) :
    EquivRel (unitEquiv c hInd) (dk_one holSel holSel_valid c) () :=
  relVal_of_symm _ rfl

/-- First projection across the HOL product equivalence. -/
theorem rel_fst (c : Premise.Cut_1)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (a b : Set) {A B : Type}
    {r : El a → A → Prop} {s : El b → B → Prop}
    (ta : IsBiTotal r) (ua : IsBiUnique r) (tb : IsBiTotal s) (ub : IsBiUnique s) :
    RelFun (EquivRel (prodEquiv c hFst hSnd hPair a b ta ua tb ub)) r
      (dk_FST holSel holSel_valid c a b) Prod.fst := by
  intro p q hpq
  have hf : ta.fwd (dk_FST holSel holSel_valid c a b p) = q.1 := congrArg Prod.fst hpq
  rw [← hf]
  exact ta.rel_fwd _

/-- Second projection across the HOL product equivalence. -/
theorem rel_snd (c : Premise.Cut_1)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (a b : Set) {A B : Type}
    {r : El a → A → Prop} {s : El b → B → Prop}
    (ta : IsBiTotal r) (ua : IsBiUnique r) (tb : IsBiTotal s) (ub : IsBiUnique s) :
    RelFun (EquivRel (prodEquiv c hFst hSnd hPair a b ta ua tb ub)) s
      (dk_SND holSel holSel_valid c a b) Prod.snd := by
  intro p q hpq
  have hf : tb.fwd (dk_SND holSel holSel_valid c a b p) = q.2 := congrArg Prod.snd hpq
  rw [← hf]
  exact tb.rel_fwd _

/-- HOL's empty option constructor. -/
theorem rel_none (c : Premise.Cut_3)
    (hInd : Stmt.option_INDUCT) (hDistinct : Stmt.option_DISTINCT) (hInj : Stmt.option_INJ)
    (a : Set) {A : Type} {r : El a → A → Prop}
    (t : IsBiTotal r) (u : IsBiUnique r) :
    EquivRel (optionEquiv c hInd hDistinct hInj a t u)
      (dk_NONE holSel holSel_valid c a) (@Option.none A) :=
  relVal_of_symm _ rfl

/-- HOL's inhabited option constructor. -/
theorem rel_some (c : Premise.Cut_3)
    (hInd : Stmt.option_INDUCT) (hDistinct : Stmt.option_DISTINCT) (hInj : Stmt.option_INJ)
    (a : Set) {A : Type} {r : El a → A → Prop}
    (t : IsBiTotal r) (u : IsBiUnique r) :
    RelFun r (EquivRel (optionEquiv c hInd hDistinct hInj a t u))
      (dk_SOME holSel holSel_valid c a) (@Option.some A) := by
  intro x y hxy
  have hx : x = t.bwd y := u.left_unique hxy (t.rel_bwd y)
  exact relVal_of_symm _ (congrArg (dk_SOME holSel holSel_valid c a) hx.symm)

theorem fromNat_max (c1 : Premise.Cut_1)
    (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) (hLe : Stmt.LE)
    (hCond : Stmt.COND_CLAUSES) (hMax : Stmt.MAX) (m n : Nat) :
    dk_MAX holSel holSel_valid c1 (HolE1.fromNat c1 m) (HolE1.fromNat c1 n) =
      HolE1.fromNat c1 (max m n) := by
  let num := dk_num holSel holSel_valid c1
  rw [hMax holSel holSel_valid c1 (HolE1.fromNat c1 m) (HolE1.fromNat c1 n), Nat.max_def]
  by_cases hmn : m ≤ n
  · have hp : dkEsc_123_124_60_61_124_125 holSel holSel_valid c1
        (HolE1.fromNat c1 m) (HolE1.fromNat c1 n) = True :=
      propext ⟨fun _ => True.intro, fun _ => (HolE1.fromNat_le c1 hNotSuc hSucInj hLe m n).mpr hmn⟩
    rw [hp, (hCond holSel holSel_valid num (HolE1.fromNat c1 n) (HolE1.fromNat c1 m)).1,
      ite_eq_left hmn]
  · have hp : dkEsc_123_124_60_61_124_125 holSel holSel_valid c1
        (HolE1.fromNat c1 m) (HolE1.fromNat c1 n) = False :=
      propext ⟨fun h => hmn ((HolE1.fromNat_le c1 hNotSuc hSucInj hLe m n).mp h), False.elim⟩
    rw [hp, (hCond holSel holSel_valid num (HolE1.fromNat c1 n) (HolE1.fromNat c1 m)).2,
      ite_eq_right hmn]

theorem rel_max (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hLe : Stmt.LE) (hCond : Stmt.COND_CLAUSES) (hMax : Stmt.MAX) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
        (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)))
      (dk_MAX holSel holSel_valid c1) (fun m n : Nat => max m n) :=
  relFun₂_of_symm _ _ _ (fromNat_max c1 hNotSuc hSucInj hLe hCond hMax)

theorem fromNat_min (c1 : Premise.Cut_1)
    (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) (hLe : Stmt.LE)
    (hCond : Stmt.COND_CLAUSES) (hMin : Stmt.MIN) (m n : Nat) :
    dk_MIN holSel holSel_valid c1 (HolE1.fromNat c1 m) (HolE1.fromNat c1 n) =
      HolE1.fromNat c1 (min m n) := by
  let num := dk_num holSel holSel_valid c1
  rw [hMin holSel holSel_valid c1 (HolE1.fromNat c1 m) (HolE1.fromNat c1 n), Nat.min_def]
  by_cases hmn : m ≤ n
  · have hp : dkEsc_123_124_60_61_124_125 holSel holSel_valid c1
        (HolE1.fromNat c1 m) (HolE1.fromNat c1 n) = True :=
      propext ⟨fun _ => True.intro, fun _ => (HolE1.fromNat_le c1 hNotSuc hSucInj hLe m n).mpr hmn⟩
    rw [hp, (hCond holSel holSel_valid num (HolE1.fromNat c1 m) (HolE1.fromNat c1 n)).1,
      ite_eq_left hmn]
  · have hp : dkEsc_123_124_60_61_124_125 holSel holSel_valid c1
        (HolE1.fromNat c1 m) (HolE1.fromNat c1 n) = False :=
      propext ⟨fun h => hmn ((HolE1.fromNat_le c1 hNotSuc hSucInj hLe m n).mp h), False.elim⟩
    rw [hp, (hCond holSel holSel_valid num (HolE1.fromNat c1 m) (HolE1.fromNat c1 n)).2,
      ite_eq_right hmn]

theorem rel_min (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hLe : Stmt.LE) (hCond : Stmt.COND_CLAUSES) (hMin : Stmt.MIN) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
        (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)))
      (dk_MIN holSel holSel_valid c1) (fun m n : Nat => min m n) :=
  relFun₂_of_symm _ _ _ (fromNat_min c1 hNotSuc hSucInj hLe hCond hMin)

/-- HOL factorial recursion is the same recursion as Mathlib's `Nat.factorial`. -/
theorem fromNat_fact (c1 : Premise.Cut_1)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM) (hMul : Stmt.MULT_CLAUSES)
    (hFact : Stmt.FACT) :
    ∀ n : Nat, dk_FACT holSel holSel_valid c1 (HolE1.fromNat c1 n) =
      HolE1.fromNat c1 (Nat.factorial n)
  | 0 => by
    have h0 := (hFact holSel holSel_valid c1).1
    have h1 := hBit1Thm holSel holSel_valid c1 (dk__0 holSel holSel_valid c1)
    have hAdd0 := (hAdd holSel holSel_valid c1).1 (HolE1.holZero c1)
    dsimp [HolE1.fromNat, HolE1.holZero] at h0 h1 hAdd0 ⊢
    rw [h0, h1, hAdd0]
  | n + 1 => by
    have hStep := (hFact holSel holSel_valid c1).2 (HolE1.fromNat c1 n)
    dsimp [HolE1.fromNat] at hStep ⊢
    rw [hStep, fromNat_fact c1 hAdd hBit1Thm hMul hFact n, Nat.factorial_succ]
    exact HolE1.fromNat_mul c1 hAdd hMul (n + 1) (Nat.factorial n)

theorem rel_fact (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM) (hMul : Stmt.MULT_CLAUSES)
    (hFact : Stmt.FACT) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (dk_FACT holSel holSel_valid c1) Nat.factorial :=
  relFun₁_of_symm _ _ (fromNat_fact c1 hAdd hBit1Thm hMul hFact)

/-- Real greater-or-equal is the reversed real order. -/
theorem rel_real_ge (c : Premise.Cut_4) (h : RealLaws) (hGe : Stmt.real_ge) :
    RelFun (RealRel c h) (RelFun (RealRel c h) Iff)
      (dk_real_ge holSel holSel_valid c) (fun x y : ℝ => x ≥ y) := by
  intro a x hax b y hby
  change dk_real_ge holSel holSel_valid c a b ↔ x ≥ y
  rw [hGe holSel holSel_valid c b a]
  exact rel_real_le c h b y hby a x hax

/-- Real greater-than is the reversed strict real order. -/
theorem rel_real_gt (c : Premise.Cut_4) (h : RealLaws) (hGt : Stmt.real_gt) :
    RelFun (RealRel c h) (RelFun (RealRel c h) Iff)
      (dk_real_gt holSel holSel_valid c) (fun x y : ℝ => x > y) := by
  intro a x hax b y hby
  change dk_real_gt holSel holSel_valid c a b ↔ x > y
  rw [hGt holSel holSel_valid c b a]
  exact rel_real_lt c h b y hby a x hax

/-- Integer greater-or-equal through the real cast. -/
theorem rel_int_ge (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hRealGe : Stmt.real_ge) (hGe : Stmt.int_ge) :
    RelFun (IntRel c h) (RelFun (IntRel c h) Iff) (dk_int_ge holSel holSel_valid c)
      (fun x y : Int => x ≥ y) := by
  intro a x hax b y hby
  let relCast := rel_real_of_int c h hr hStep hCast
  change dk_int_ge holSel holSel_valid c a b ↔ x ≥ y
  rw [hGe holSel holSel_valid c a b]
  exact (rel_real_ge c.1 hr hRealGe _ _ (relCast a x hax) _ _ (relCast b y hby)).trans Int.cast_le

/-- Integer greater-than through the real cast. -/
theorem rel_int_gt (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hRealGt : Stmt.real_gt) (hGt : Stmt.int_gt) :
    RelFun (IntRel c h) (RelFun (IntRel c h) Iff) (dk_int_gt holSel holSel_valid c)
      (fun x y : Int => x > y) := by
  intro a x hax b y hby
  let relCast := rel_real_of_int c h hr hStep hCast
  change dk_int_gt holSel holSel_valid c a b ↔ x > y
  rw [hGt holSel holSel_valid c a b]
  exact (rel_real_gt c.1 hr hRealGt _ _ (relCast a x hax) _ _ (relCast b y hby)).trans Int.cast_lt

/-- List membership follows the same nil/cons recursion as the native inductive membership. -/
theorem rel_mem (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hMem : Stmt.MEM) (a : Set) {A : Type}
    (e : El a ≃ A) {r : El a → A → Prop} (hr : ∀ x y, r x y ↔ EquivRel e x y) :
    RelFun r (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a e)) Iff)
      (dk_MEM holSel holSel_valid c a) (fun x xs => x ∈ xs) := by
  intro x y hxy xs ys hxs
  let le := HolE1.listEquiv c hInd hNotNil hCons a e
  have hxs' : le xs = ys := hxs
  have he : xs = HolE1.fromList c e ys := le.injective (hxs'.trans (le.apply_symm_apply ys).symm)
  subst xs
  clear hxs hxs'
  change dk_MEM holSel holSel_valid c a x (HolE1.fromList c e ys) ↔ y ∈ ys
  induction ys with
  | nil =>
    change dk_MEM holSel holSel_valid c a x (dk_NIL holSel holSel_valid c a) ↔ y ∈ []
    rw [(hMem holSel holSel_valid c a a.point x (dk_NIL holSel holSel_valid c a)).1]
    exact ⟨False.elim, fun h => by cases h⟩
  | cons z ys ih =>
    let xz := e.symm z
    let tail := HolE1.fromList c e ys
    change dk_MEM holSel holSel_valid c a x (dk_CONS holSel holSel_valid c a xz tail) ↔ y ∈ z :: ys
    rw [(hMem holSel holSel_valid c a xz x tail).2, List.mem_cons]
    have hu : IsBiUnique r :=
      { left_unique := fun h₁ h₂ => (biUnique_of_equiv e).left_unique ((hr _ _).mp h₁) ((hr _ _).mp h₂)
        right_unique := fun h₁ h₂ => (biUnique_of_equiv e).right_unique ((hr _ _).mp h₁) ((hr _ _).mp h₂) }
    exact or_congr
      (rel_eq_fn hu x y hxy xz z ((hr xz z).mpr (e.apply_symm_apply z))) ih

/-- The set predicate of a list is native list membership. -/
theorem fromList_set_of_list_rel (c : Premise.Cut_3)
    (_hIndT : Stmt.list_INDUCT) (_hNotNil : Stmt.NOT_CONS_NIL) (_hCons : Stmt.CONS_11)
    (hIn : Stmt.IN) (hNotEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hSet : Stmt.set_of_list) (a : Set) {A : Type}
    (e : El a ≃ A) {r : El a → A → Prop} (hr : ∀ x y, r x y ↔ EquivRel e x y) :
    ∀ xs : List A, RelFun r Iff
      (dk_set_of_list holSel holSel_valid c a (HolE1.fromList c e xs))
      (fun y => y ∈ xs) := by
  intro xs
  induction xs with
  | nil =>
    intro x y hxy
    change dk_set_of_list holSel holSel_valid c a (dk_NIL holSel holSel_valid c a) x ↔ y ∈ []
    rw [congrFun (hSet holSel holSel_valid c a a.point (dk_NIL holSel holSel_valid c a)).1 x]
    have hempty := rel_empty hIn hNotEmpty a r x y hxy
    exact hempty.trans ((Set.mem_empty_iff_false y).trans ⟨False.elim, fun h => by cases h⟩)
  | cons z xs ih =>
    intro x y hxy
    let xz := e.symm z
    let tailList := HolE1.fromList c e xs
    let tailSet := dk_set_of_list holSel holSel_valid c a tailList
    change dk_set_of_list holSel holSel_valid c a
        (dk_CONS holSel holSel_valid c a xz tailList) x ↔ y ∈ z :: xs
    rw [congrFun (hSet holSel holSel_valid c a xz tailList).2 x, List.mem_cons]
    have hu : IsBiUnique r :=
      { left_unique := fun h₁ h₂ => (biUnique_of_equiv e).left_unique ((hr _ _).mp h₁) ((hr _ _).mp h₂)
        right_unique := fun h₁ h₂ => (biUnique_of_equiv e).right_unique ((hr _ _).mp h₁) ((hr _ _).mp h₂) }
    have hins := rel_insert hIn hInsert a r hu xz z
      ((hr xz z).mpr (e.apply_symm_apply z)) tailSet (fun w => w ∈ xs) ih x y hxy
    change (dk_INSERT a xz tailSet x ↔
      y ∈ insert z (Set.ofPred (fun w => w ∈ xs))) at hins
    rw [Set.mem_insert_iff] at hins
    exact hins

theorem rel_set_of_list (c : Premise.Cut_3) (hIndT : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hIn : Stmt.IN) (hNotEmpty : Stmt.NOT_IN_EMPTY)
    (hInsert : Stmt.IN_INSERT) (hSet : Stmt.set_of_list) (a : Set) {A : Type}
    (e : El a ≃ A) {r : El a → A → Prop} (hr : ∀ x y, r x y ↔ EquivRel e x y) :
    RelFun (EquivRel (HolE1.listEquiv c hIndT hNotNil hCons a e)) (RelFun r Iff)
      (dk_set_of_list holSel holSel_valid c a) (fun xs y => y ∈ xs) := by
  intro xs ys hxs
  let le := HolE1.listEquiv c hIndT hNotNil hCons a e
  have hxs' : le xs = ys := hxs
  have he : xs = HolE1.fromList c e ys := le.injective (hxs'.trans (le.apply_symm_apply ys).symm)
  subst xs
  exact fromList_set_of_list_rel c hIndT hNotNil hCons hIn hNotEmpty hInsert hSet a e hr ys

/-! ### Batch 22: `list_of_set`

Ported from Deducteam/lean-hollight `HOLLight/mapping.lean` lines 4884-4897
and HOL Light `sets.ml` lines 3790-3801: the operation chooses a list whose
membership predicate is the input set and whose length is the transported
cardinality.  As with batch 21's `ITSET`, the target transports the source
selection instead of making an independent target choice. -/

/-- Native specification of the list chosen by `list_of_set`. -/
private noncomputable abbrev listOfSetSpec (c : Premise.Cut_3)
    (hNumInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) (v : A → Prop) (ys : List A) : Prop :=
  (fun y => y ∈ ys) = v ∧
    ys.length = cardByConjugation (Premise.lift_3_1 c) a
      (biTotal_of_equiv e) (biUnique_of_equiv e)
      (HolE1.numEquiv (Premise.lift_3_1 c) hNumInd hNotSuc hSucInj) v

/-- Exact target of `list_of_set`: transport the source choice over the list
equivalence, then apply the translated membership/length specification. -/
private noncomputable abbrev listOfSetNative (c : Premise.Cut_3)
    (hNumInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hListInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons : Stmt.CONS_11)
    (a : Set) {A : Type} (e : El a ≃ A) (v : A → Prop) : List A :=
  let le := HolE1.listEquiv c hListInd hNotNil hCons a e
  let lt := biTotal_of_equiv le
  lt.fwd (holSel (dk_list holSel holSel_valid c a)
    (fun L => listOfSetSpec c hNumInd hNotSuc hSucInj a e v (lt.fwd L)))

/-- `list_of_set` transfers its exact choice-backed specification. -/
theorem rel_list_of_set (c : Premise.Cut_3)
    (hNumInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hListInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons : Stmt.CONS_11)
    (hLen : Stmt.LENGTH) (hIn : Stmt.IN) (hNotEmpty : Stmt.NOT_IN_EMPTY)
    (hInsert : Stmt.IN_INSERT) (hSet : Stmt.set_of_list) (hCard : Stmt.CARD)
    (hListOfSet : Stmt.list_of_set) (a : Set) {A : Type}
    (e : El a ≃ A) {r : El a → A → Prop} (hr : ∀ x y, r x y ↔ EquivRel e x y) :
    RelFun (RelFun r Iff) (EquivRel (HolE1.listEquiv c hListInd hNotNil hCons a e))
      (dk_list_of_set holSel holSel_valid c a)
      (listOfSetNative c hNumInd hNotSuc hSucInj hListInd hNotNil hCons a e) := by
  intro s t hst
  let c1 := Premise.lift_3_1 c
  let ne := HolE1.numEquiv c1 hNumInd hNotSuc hSucInj
  let le := HolE1.listEquiv c hListInd hNotNil hCons a e
  let lt := biTotal_of_equiv le
  let sourceSpec := fun L : El (dk_list holSel holSel_valid c a) =>
    dk_set_of_list holSel holSel_valid c a L = s ∧
      dk_LENGTH holSel holSel_valid c a L = dk_CARD holSel holSel_valid c1 a s
  let targetSpec := listOfSetSpec c hNumInd hNotSuc hSucInj a e t
  have hstE : RelFun (EquivRel e) Iff s t := fun x y hxy =>
    hst x y ((hr x y).mpr hxy)
  have specRel : RelFun (EquivRel le) Iff sourceSpec targetSpec := by
    intro L ys hL
    refine rel_and_fn _ _ ?_ _ _ ?_
    · have hset0 := rel_set_of_list c hListInd hNotNil hCons hIn hNotEmpty hInsert hSet a e hr L ys hL
      have hset : RelFun (EquivRel e) Iff (dk_set_of_list holSel holSel_valid c a L) (fun y => y ∈ ys) :=
        fun x y hxy => hset0 x y ((hr x y).mpr hxy)
      exact rel_eq_fn (biUnique_relFun (biTotal_of_equiv e) biUnique_iff)
        _ _ hset _ _ hstE
    · have hlen := HolE1.rel_length c hNumInd hNotSuc hSucInj hListInd hNotNil hCons hLen a e L ys hL
      have hcard := rel_card c1 hNumInd hNotSuc hSucInj hCard a (EquivRel e)
        (biTotal_of_equiv e) (biUnique_of_equiv e) s t hstE
      exact rel_eq_fn (biUnique_of_equiv ne) _ _ hlen _ _ hcard
  have hs : dk_list_of_set holSel holSel_valid c a s = holSel (dk_list holSel holSel_valid c a) sourceSpec :=
    hListOfSet holSel holSel_valid c a s
  rw [hs]
  change EquivRel le (holSel (dk_list holSel holSel_valid c a) sourceSpec)
    (lt.fwd (holSel (dk_list holSel holSel_valid c a) (fun L => targetSpec (lt.fwd L))))
  exact rel_choose_op (dk_list holSel holSel_valid c a) lt sourceSpec targetSpec specRel

theorem fromList_reverse (c : Premise.Cut_3) (hApp : Stmt.APPEND) (hRev : Stmt.REVERSE)
    (a : Set) {A : Type} (e : El a ≃ A) :
    ∀ xs : List A, dk_REVERSE holSel holSel_valid c a (HolE1.fromList c e xs) =
      HolE1.fromList c e xs.reverse
  | [] => (hRev holSel holSel_valid c a (dk_NIL holSel holSel_valid c a) a.point).1
  | x :: xs => by
    let tail := HolE1.fromList c e xs
    have hStep := (hRev holSel holSel_valid c a tail (e.symm x)).2
    change dk_REVERSE holSel holSel_valid c a
        (dk_CONS holSel holSel_valid c a (e.symm x) tail) = _
    rw [hStep, fromList_reverse c hApp hRev a e xs, List.reverse_cons]
    exact HolE1.fromList_append c hApp a e xs.reverse [x]

theorem rel_reverse (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hApp : Stmt.APPEND) (hRev : Stmt.REVERSE)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a e))
      (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a e))
      (dk_REVERSE holSel holSel_valid c a) (@List.reverse A) :=
  relFun₁_of_symm _ _ (fromList_reverse c hApp hRev a e)

/-- Lexicographic list relation across two aligned lists. -/
theorem rel_all2 (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hAll2 : Stmt.ALL2) (a b : Set) {A B : Type}
    (ea : El a ≃ A) (eb : El b ≃ B) {r : El a → A → Prop} {s : El b → B → Prop}
    (hra : ∀ x y, r x y ↔ EquivRel ea x y) (hsb : ∀ x y, s x y ↔ EquivRel eb x y) :
    RelFun (RelFun r (RelFun s Iff))
      (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea))
        (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons b eb)) Iff))
      (dk_ALL2 holSel holSel_valid c a b) (fun p xs ys => List.Forall₂ p xs ys) := by
  intro p q hpq xs ys hxs zs ws hzs
  let lea := HolE1.listEquiv c hInd hNotNil hCons a ea
  let leb := HolE1.listEquiv c hInd hNotNil hCons b eb
  have hxs' : lea xs = ys := hxs
  have hxsEq : xs = HolE1.fromList c ea ys :=
    lea.injective (hxs'.trans (lea.apply_symm_apply ys).symm)
  have hzs' : leb zs = ws := hzs
  have hzsEq : zs = HolE1.fromList c eb ws :=
    leb.injective (hzs'.trans (leb.apply_symm_apply ws).symm)
  subst xs
  subst zs
  clear hxs hxs' hzs hzs'
  change dk_ALL2 holSel holSel_valid c a b p (HolE1.fromList c ea ys)
      (HolE1.fromList c eb ws) ↔ List.Forall₂ q ys ws
  induction ys generalizing ws with
  | nil =>
    cases ws with
    | nil =>
      change dk_ALL2 holSel holSel_valid c a b p (dk_NIL holSel holSel_valid c a)
          (dk_NIL holSel holSel_valid c b) ↔ List.Forall₂ q [] []
      rw [(hAll2 holSel holSel_valid c a b a.point b.point p
        (dk_NIL holSel holSel_valid c a) (dk_NIL holSel holSel_valid c b)).1]
      exact ⟨fun _ => .nil, fun _ => trivial⟩
    | cons w ws =>
      change dk_ALL2 holSel holSel_valid c a b p (dk_NIL holSel holSel_valid c a)
          (dk_CONS holSel holSel_valid c b (eb.symm w) (HolE1.fromList c eb ws)) ↔
        List.Forall₂ q [] (w :: ws)
      rw [(hAll2 holSel holSel_valid c a b a.point (eb.symm w) p
        (dk_NIL holSel holSel_valid c a) (HolE1.fromList c eb ws)).2.2.1]
      exact ⟨False.elim, fun h => by cases h⟩
  | cons y ys ih =>
    cases ws with
    | nil =>
      change dk_ALL2 holSel holSel_valid c a b p
          (dk_CONS holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys))
          (dk_NIL holSel holSel_valid c b) ↔ List.Forall₂ q (y :: ys) []
      rw [(hAll2 holSel holSel_valid c a b (ea.symm y) b.point p
        (HolE1.fromList c ea ys) (dk_NIL holSel holSel_valid c b)).2.1]
      exact ⟨False.elim, fun h => by cases h⟩
    | cons w ws =>
      let x := ea.symm y
      let z := eb.symm w
      let ta := HolE1.fromList c ea ys
      let tb := HolE1.fromList c eb ws
      change dk_ALL2 holSel holSel_valid c a b p (dk_CONS holSel holSel_valid c a x ta)
          (dk_CONS holSel holSel_valid c b z tb) ↔ List.Forall₂ q (y :: ys) (w :: ws)
      rw [(hAll2 holSel holSel_valid c a b x z p ta tb).2.2.2, List.forall₂_cons]
      exact and_congr
        (hpq x y ((hra x y).mpr (ea.apply_symm_apply y)) z w
          ((hsb z w).mpr (eb.apply_symm_apply w)))
        (ih ws)

/-- Filtering a list by a classical proposition. -/
noncomputable def filterByProp {α : Type} (p : α → Prop) : List α → List α
  | [] => []
  | x :: xs =>
    @ite (List α) (p x) (Classical.propDecidable (p x))
      (x :: filterByProp p xs) (filterByProp p xs)

theorem filterByProp_cons {α : Type} (p : α → Prop) (x : α) (xs : List α) :
    filterByProp p (x :: xs) =
      @ite (List α) (p x) (Classical.propDecidable (p x))
        (x :: filterByProp p xs) (filterByProp p xs) :=
  rfl

theorem fromList_filter (c : Premise.Cut_3) (hCond : Stmt.COND_CLAUSES) (hFilter : Stmt.FILTER)
    (a : Set) {A : Type} (e : El a ≃ A) {r : El a → A → Prop}
    (hr : ∀ x y, r x y ↔ EquivRel e x y) (p : El a → Prop) (q : A → Prop)
    (hpq : RelFun r Iff p q) :
    ∀ xs : List A, dk_FILTER holSel holSel_valid c a p (HolE1.fromList c e xs) =
      HolE1.fromList c e (filterByProp q xs)
  | [] => (hFilter holSel holSel_valid c a a.point p (dk_NIL holSel holSel_valid c a)).1
  | y :: xs => by
    let x := e.symm y
    let tail := HolE1.fromList c e xs
    have hpIff : p x ↔ q y := hpq x y ((hr x y).mpr (e.apply_symm_apply y))
    change dk_FILTER holSel holSel_valid c a p (dk_CONS holSel holSel_valid c a x tail) =
      HolE1.fromList c e (filterByProp q (y :: xs))
    rw [(hFilter holSel holSel_valid c a x p tail).2,
      fromList_filter c hCond hFilter a e hr p q hpq xs]
    rw [filterByProp_cons]
    by_cases hq : q y
    · have hpTrue : p x = True := propext ⟨fun _ => True.intro, fun _ => hpIff.mpr hq⟩
      have hpTop : p x = Polyproof.HolLight.top := hpTrue
      rw [hpTop,
        (hCond holSel holSel_valid (dk_list holSel holSel_valid c a)
          (dk_CONS holSel holSel_valid c a x (HolE1.fromList c e (filterByProp q xs)))
          (HolE1.fromList c e (filterByProp q xs))).1,
        ite_eq_left hq]
      rfl
    · have hpFalse : p x = False := propext ⟨fun hp => hq (hpIff.mp hp), False.elim⟩
      have hpBot : p x = Polyproof.HolLight.bot := hpFalse
      rw [hpBot,
        (hCond holSel holSel_valid (dk_list holSel holSel_valid c a)
          (dk_CONS holSel holSel_valid c a x (HolE1.fromList c e (filterByProp q xs)))
          (HolE1.fromList c e (filterByProp q xs))).2,
        ite_eq_right hq]

theorem rel_filter (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hConsThm : Stmt.CONS_11) (hCond : Stmt.COND_CLAUSES) (hFilter : Stmt.FILTER)
    (a : Set) {A : Type} (e : El a ≃ A) {r : El a → A → Prop}
    (hr : ∀ x y, r x y ↔ EquivRel e x y) :
    RelFun (RelFun r Iff)
      (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hConsThm a e))
        (EquivRel (HolE1.listEquiv c hInd hNotNil hConsThm a e)))
      (dk_FILTER holSel holSel_valid c a) (fun p xs => filterByProp p xs) := by
  intro p q hpq
  apply relFun₁_of_symm
  exact fromList_filter c hCond hFilter a e hr p q hpq

/-- Existential quantification over native list membership. -/
theorem rel_ex_list (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hEx : Stmt.EX) (a : Set) {A : Type}
    (e : El a ≃ A) {r : El a → A → Prop} (hr : ∀ x y, r x y ↔ EquivRel e x y) :
    RelFun (RelFun r Iff) (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a e)) Iff)
      (dk_EX holSel holSel_valid c a) (fun p xs => ∃ x ∈ xs, p x) := by
  intro p q hpq xs ys hxs
  let le := HolE1.listEquiv c hInd hNotNil hCons a e
  have hxs' : le xs = ys := hxs
  have he : xs = HolE1.fromList c e ys := le.injective (hxs'.trans (le.apply_symm_apply ys).symm)
  subst xs
  clear hxs hxs'
  change dk_EX holSel holSel_valid c a p (HolE1.fromList c e ys) ↔ ∃ x ∈ ys, q x
  induction ys with
  | nil =>
    change dk_EX holSel holSel_valid c a p (dk_NIL holSel holSel_valid c a) ↔ ∃ x ∈ [], q x
    rw [(hEx holSel holSel_valid c a a.point p (dk_NIL holSel holSel_valid c a)).1]
    exact ⟨False.elim, fun ⟨x, hx, _⟩ => by cases hx⟩
  | cons y ys ih =>
    let x := e.symm y
    let tail := HolE1.fromList c e ys
    change dk_EX holSel holSel_valid c a p (dk_CONS holSel holSel_valid c a x tail) ↔
      ∃ z ∈ y :: ys, q z
    have hexp : (∃ z ∈ y :: ys, q z) ↔ (q y ∨ ∃ z ∈ ys, q z) := by
      constructor
      · rintro ⟨z, hz, hqz⟩
        rw [List.mem_cons] at hz
        rcases hz with rfl | hz
        · exact .inl hqz
        · exact .inr ⟨z, hz, hqz⟩
      · rintro (hqy | ⟨z, hz, hqz⟩)
        · exact ⟨y, by rw [List.mem_cons]; exact .inl rfl, hqy⟩
        · exact ⟨z, by rw [List.mem_cons]; exact .inr hz, hqz⟩
    rw [(hEx holSel holSel_valid c a x p tail).2, hexp]
    exact or_congr (hpq x y ((hr x y).mpr (e.apply_symm_apply y))) ih

/-- HOL pairwise list recursion is Lean's `List.Pairwise`. -/
theorem rel_pairwise_list (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hAll : Stmt.ALL) (hPairwise : Stmt.PAIRWISE)
    (a : Set) {A : Type} (e : El a ≃ A) {r : El a → A → Prop}
    (hr : ∀ x y, r x y ↔ EquivRel e x y) :
    RelFun (RelFun r (RelFun r Iff))
      (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a e)) Iff)
      (dk_PAIRWISE holSel holSel_valid c a) (fun rr xs => List.Pairwise rr xs) := by
  intro f g hfg xs ys hxs
  let le := HolE1.listEquiv c hInd hNotNil hCons a e
  have hxs' : le xs = ys := hxs
  have he : xs = HolE1.fromList c e ys := le.injective (hxs'.trans (le.apply_symm_apply ys).symm)
  subst xs
  clear hxs hxs'
  change dk_PAIRWISE holSel holSel_valid c a f (HolE1.fromList c e ys) ↔ List.Pairwise g ys
  induction ys with
  | nil =>
    change dk_PAIRWISE holSel holSel_valid c a f (dk_NIL holSel holSel_valid c a) ↔ List.Pairwise g []
    rw [(hPairwise holSel holSel_valid c a a.point f (dk_NIL holSel holSel_valid c a)).1]
    exact ⟨fun _ => .nil, fun _ => trivial⟩
  | cons y ys ih =>
    let x := e.symm y
    let tail := HolE1.fromList c e ys
    change dk_PAIRWISE holSel holSel_valid c a f (dk_CONS holSel holSel_valid c a x tail) ↔
      List.Pairwise g (y :: ys)
    rw [(hPairwise holSel holSel_valid c a x f tail).2, List.pairwise_cons]
    have hxy : r x y := (hr x y).mpr (e.apply_symm_apply y)
    have hall := rel_all c hInd hNotNil hCons hAll a e hr (f x) (fun z => g y z)
      (fun u v huv => hfg x y hxy u v huv) tail ys
        ((HolE1.listEquiv c hInd hNotNil hCons a e).apply_symm_apply ys)
    exact and_congr hall ih

/-- Right fold over a list. -/
theorem rel_itlist (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hItlist : Stmt.ITLIST) (a b : Set) {A B : Type}
    (ea : El a ≃ A) {r : El a → A → Prop} (s : El b → B → Prop)
    (hr : ∀ x y, r x y ↔ EquivRel ea x y) :
    RelFun (RelFun r (RelFun s s))
      (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea)) (RelFun s s))
      (dk_ITLIST holSel holSel_valid c a b) (fun f xs z => List.foldr f z xs) := by
  intro f g hfg xs ys hxs z z' hz
  let le := HolE1.listEquiv c hInd hNotNil hCons a ea
  have hxs' : le xs = ys := hxs
  have he : xs = HolE1.fromList c ea ys := le.injective (hxs'.trans (le.apply_symm_apply ys).symm)
  subst xs
  clear hxs hxs'
  change s (dk_ITLIST holSel holSel_valid c a b f (HolE1.fromList c ea ys) z)
    (List.foldr g z' ys)
  induction ys with
  | nil =>
    change s (dk_ITLIST holSel holSel_valid c a b f (dk_NIL holSel holSel_valid c a) z) z'
    rw [(hItlist holSel holSel_valid c a b a.point f (dk_NIL holSel holSel_valid c a) z).1]
    exact hz
  | cons y ys ih =>
    let x := ea.symm y
    let tail := HolE1.fromList c ea ys
    change s (dk_ITLIST holSel holSel_valid c a b f (dk_CONS holSel holSel_valid c a x tail) z)
      (List.foldr g z' (y :: ys))
    rw [(hItlist holSel holSel_valid c a b x f tail z).2, List.foldr_cons]
    exact hfg x y ((hr x y).mpr (ea.apply_symm_apply y)) _ _ ih

/-! ### Batch 10: choice-backed operators, partial list operations, sup/inf lattice
    predicates, the least-element operator, integer coercions, primality, coprimality. -/

/-- `GABS` is definitionally the choice operator in this encoding. -/
theorem rel_gabs (hGabs : Stmt.GABS_DEF) (a : Set) {A : Type} {r : El a → A → Prop}
    (tb : IsBiTotal r) :
    RelFun (RelFun r Iff) r
      (dk_GABS holSel a) (fun q => tb.fwd (holSel a (fun x => q (tb.fwd x)))) := by
  intro p q hpq
  rw [hGabs holSel holSel_valid a p]
  exact rel_choose_op a tb p q hpq

/-- Head of a list, with the source's own nil head as the nil-case value. -/
def listHdOr {A : Type} (fb : A) (xs : List A) : A :=
  match xs with
  | [] => fb
  | x :: _ => x

/-- Tail of a list, with the source's own nil tail as the nil-case value. -/
def listTlOr {A : Type} (fb : List A) (xs : List A) : List A :=
  match xs with
  | [] => fb
  | _ :: t => t

/-- Last element, mirroring HOL's conditional recursion. -/
def listLastOr {A : Type} (fb : A) : List A → A
  | [] => fb
  | [x] => x
  | _ :: y :: t => listLastOr fb (y :: t)

/-- Zip mirroring HOL's synchronous two-list recursion: the matched cases behave
as `List.zip`; the length-mismatched cases, unspecified by HOL, mirror the source
through the fallback. -/
def zipHol {A B : Type} (fb : List A → List B → List (A × B)) : List A → List B → List (A × B)
  | [], [] => []
  | x :: xs, y :: ys => (x, y) :: zipHol fb xs ys
  | x :: xs, [] => fb (x :: xs) []
  | [], y :: ys => fb [] (y :: ys)

/-- List indexing mirroring HOL's head/tail recursion. -/
def elHol {A : Type} (fb : A) (fbL : List A) : Nat → List A → A
  | 0, xs => listHdOr fb xs
  | n + 1, xs => elHol fb fbL n (listTlOr fbL xs)

theorem rel_hd (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hHd : Stmt.HD) (a : Set) {A : Type} (ea : El a ≃ A) :
    RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea)) (EquivRel ea)
      (dk_HD holSel holSel_valid c a)
      (listHdOr (ea (dk_HD holSel holSel_valid c a (dk_NIL holSel holSel_valid c a)))) := by
  intro xs ys hxs
  let le := HolE1.listEquiv c hInd hNotNil hCons a ea
  have hxseq : xs = HolE1.fromList c ea ys := le.injective (hxs.trans (le.apply_symm_apply ys).symm)
  subst xs
  cases ys with
  | nil => rfl
  | cons y ys =>
    change ea (dk_HD holSel holSel_valid c a
      (dk_CONS holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys))) = y
    rw [hHd holSel holSel_valid c a (HolE1.fromList c ea ys) (ea.symm y)]
    exact ea.apply_symm_apply y

theorem rel_tl (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hTl : Stmt.TL) (a : Set) {A : Type} (ea : El a ≃ A) :
    RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea))
      (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea))
      (dk_TL holSel holSel_valid c a)
      (listTlOr ((HolE1.listEquiv c hInd hNotNil hCons a ea)
        (dk_TL holSel holSel_valid c a (dk_NIL holSel holSel_valid c a)))) := by
  intro xs ys hxs
  let le := HolE1.listEquiv c hInd hNotNil hCons a ea
  have hxseq : xs = HolE1.fromList c ea ys := le.injective (hxs.trans (le.apply_symm_apply ys).symm)
  subst xs
  cases ys with
  | nil => rfl
  | cons y ys =>
    change le (dk_TL holSel holSel_valid c a
      (dk_CONS holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys))) = ys
    rw [hTl holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys)]
    exact le.apply_symm_apply ys

theorem rel_last (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hCond : Stmt.COND_CLAUSES) (hLast : Stmt.LAST) (a : Set) {A : Type}
    (ea : El a ≃ A) :
    RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea)) (EquivRel ea)
      (dk_LAST holSel holSel_valid c a)
      (listLastOr (ea (dk_LAST holSel holSel_valid c a (dk_NIL holSel holSel_valid c a)))) := by
  intro xs ys hxs
  let le := HolE1.listEquiv c hInd hNotNil hCons a ea
  have hxs' : le xs = ys := hxs
  have he : xs = HolE1.fromList c ea ys := le.injective (hxs'.trans (le.apply_symm_apply ys).symm)
  subst xs
  clear hxs hxs'
  induction ys with
  | nil => rfl
  | cons y ys ih =>
    change ea (dk_LAST holSel holSel_valid c a
      (dk_CONS holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys))) = listLastOr _ (y :: ys)
    rw [hLast holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys)]
    cases ys with
    | nil =>
      change ea (dk_COND holSel a
        (HolE1.fromList c ea ([] : List A) = dk_NIL holSel holSel_valid c a) (ea.symm y) _) = y
      have hcondT : (HolE1.fromList c ea ([] : List A) = dk_NIL holSel holSel_valid c a) =
          Polyproof.HolLight.top :=
        propext ⟨fun _ => trivial, fun _ => rfl⟩
      rw [hcondT, (hCond holSel holSel_valid a (ea.symm y) _).1]
      exact ea.apply_symm_apply y
    | cons z zs =>
      change ea (dk_COND holSel a
        (dk_CONS holSel holSel_valid c a (ea.symm z) (HolE1.fromList c ea zs) =
          dk_NIL holSel holSel_valid c a) (ea.symm y) _) = listLastOr _ (z :: zs)
      have hcondF : (dk_CONS holSel holSel_valid c a (ea.symm z) (HolE1.fromList c ea zs) =
          dk_NIL holSel holSel_valid c a) = Polyproof.HolLight.bot :=
        propext ⟨fun h => hNotNil holSel holSel_valid c a (ea.symm z) (HolE1.fromList c ea zs) h,
          False.elim⟩
      rw [hcondF, (hCond holSel holSel_valid a (ea.symm y) _).2]
      exact ih

theorem rel_has_sup (c : Premise.Cut_4) (h : RealLaws) (hIn : Stmt.IN) (hSup : Stmt.has_sup) :
    RelFun (RelFun (RealRel c h) Iff) (RelFun (RealRel c h) Iff)
      (dk_has_sup holSel holSel_valid c)
      (fun (s : ℝ → Prop) (l : ℝ) => ∀ x, (∀ y, s y → y ≤ x) = (l ≤ x)) := by
  intro s s' hs l l' hl
  rw [hSup holSel holSel_valid c s l]
  refine rel_forall (biTotal_of_equiv (realEquiv c h)) (fun x y hxy => ?_)
  refine rel_eq_fn biUnique_iff _ _ ?_ _ _ (rel_real_le c h l l' hl x y hxy)
  refine rel_forall (biTotal_of_equiv (realEquiv c h)) (fun z w hzw => ?_)
  exact rel_imp (HolE1.rel_in hIn (dk_Real holSel holSel_valid c) (RealRel c h) z w hzw s s' hs)
    (rel_real_le c h z w hzw x y hxy)

theorem rel_has_inf (c : Premise.Cut_4) (h : RealLaws) (hIn : Stmt.IN) (hInf : Stmt.has_inf) :
    RelFun (RelFun (RealRel c h) Iff) (RelFun (RealRel c h) Iff)
      (dk_has_inf holSel holSel_valid c)
      (fun (s : ℝ → Prop) (l : ℝ) => ∀ x, (∀ y, s y → x ≤ y) = (x ≤ l)) := by
  intro s s' hs l l' hl
  rw [hInf holSel holSel_valid c s l]
  refine rel_forall (biTotal_of_equiv (realEquiv c h)) (fun x y hxy => ?_)
  refine rel_eq_fn biUnique_iff _ _ ?_ _ _ (rel_real_le c h x y hxy l l' hl)
  refine rel_forall (biTotal_of_equiv (realEquiv c h)) (fun z w hzw => ?_)
  exact rel_imp (HolE1.rel_in hIn (dk_Real holSel holSel_valid c) (RealRel c h) z w hzw s s' hs)
    (rel_real_le c h x y hxy z w hzw)

/-- The least-element operator mirrors the choice construction through the numeral equivalence. -/
theorem rel_minimal (c1 : Premise.Cut_1) (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC)
    (hSucInj : Stmt.SUC_INJ) (hMin : Stmt.minimal) :
    RelFun (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) Iff)
      (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (dk_minimal holSel holSel_valid c1)
      (fun q => (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
        (holSel (dk_num holSel holSel_valid c1) (fun x =>
          q ((HolE1.numEquiv c1 hInd hNotSuc hSucInj) x) ∧
            ∀ m, dkEsc_123_124_60_124_125 holSel holSel_valid c1 m x →
              ¬ q ((HolE1.numEquiv c1 hInd hNotSuc hSucInj) m)))) := by
  intro p q hpq
  let e := HolE1.numEquiv c1 hInd hNotSuc hSucInj
  rw [hMin holSel holSel_valid c1 p]
  have key : (fun dkBinder1 => Polyproof.HolLight.and (p dkBinder1)
      (Polyproof.HolLight.all (El (dk_num holSel holSel_valid c1)) fun dkBinder2 =>
        dkEsc_123_124_60_124_125 holSel holSel_valid c1 dkBinder2 dkBinder1 →
          Polyproof.HolLight.not (p dkBinder2))) =
      (fun x => q (e x) ∧ ∀ m, dkEsc_123_124_60_124_125 holSel holSel_valid c1 m x → ¬ q (e m)) := by
    funext x
    have hx : p x ↔ q (e x) := hpq x (e x) rfl
    have hall : (∀ m, dkEsc_123_124_60_124_125 holSel holSel_valid c1 m x → ¬ p m) ↔
        ∀ m, dkEsc_123_124_60_124_125 holSel holSel_valid c1 m x → ¬ q (e m) := by
      refine forall_congr' fun m => ?_
      refine imp_congr Iff.rfl ?_
      exact not_congr (hpq m (e m) rfl)
    apply propext
    constructor
    · intro ⟨hp, hm⟩
      exact ⟨hx.mp hp, fun m hlt => (hall.mp (fun m' hlt' => hm m' hlt')) m hlt⟩
    · intro ⟨hq, hm⟩
      exact ⟨hx.mpr hq, fun m hlt => (hall.mpr (fun m' hlt' => hm m' hlt')) m hlt⟩
  change EquivRel e (Polyproof.HolInhabited.choose holSel (dk_num holSel holSel_valid c1) _) _
  rw [key]
  rfl

/-- The integer-to-numeral coercion target: the transported source selection of the fibre. -/
noncomputable def numOfIntHol (numCode : Set) (e : El numCode ≃ Nat) (x : ℤ) : Nat :=
  e (holSel numCode (fun u => Int.ofNat (e u) = x))

/-- The integer-to-numeral coercion mirrors the choice construction. -/
theorem rel_num_of_int (c : Premise.Cut_5) (h : IntLaws) (hNumOfInt : Stmt.num_of_int) :
    RelFun (IntRel c h) (EquivRel (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj))
      (dk_num_of_int holSel holSel_valid c)
      (numOfIntHol (dk_num holSel holSel_valid (intNumCut c))
        (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj)) := by
  intro a x hax
  let e := HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj
  let ei := intIso c h
  rw [hNumOfInt holSel holSel_valid c a]
  have key : (fun dkBinder1 => Polyproof.HolLight.eq (El (dk_int holSel holSel_valid c))
      (dk_int_of_num holSel holSel_valid c dkBinder1) a) =
      (fun u => Int.ofNat (e u) = x) := by
    funext u
    apply propext
    have hcast : ei (dk_int_of_num holSel holSel_valid c u) = Int.ofNat (e u) :=
      rel_int_of_num c h u (e u) rfl
    constructor
    · intro hu
      rw [hu] at hcast
      exact hcast.symm.trans hax
    · intro hu
      exact ei.injective (hcast.trans (hu.trans hax.symm))
  change EquivRel e (Polyproof.HolInhabited.choose holSel (dk_num holSel holSel_valid (intNumCut c)) _)
    (numOfIntHol (dk_num holSel holSel_valid (intNumCut c)) e x)
  rw [key]
  rfl


/-! ### Batch 11: typed equality GEQ, num operator flips, EL, ZIP, BUTLAST, prime -/

/-- Typed equality `GEQ a x y` is definitionally the encoded equality of the type. -/
theorem rel_geq (a : Set) {A : Type} {r : El a → A → Prop}
    (_tb : IsBiTotal r) (ub : IsBiUnique r) :
    RelFun r (RelFun r Iff) (dk_GEQ a) (fun x y => x = y) := by
  intro x₁ x₂ hx y₁ y₂ hy
  change (x₁ = y₁) ↔ (x₂ = y₂)
  constructor
  · intro h
    subst h
    exact ub.right_unique hx hy
  · intro h
    subst h
    exact ub.left_unique hx hy

/-- num `>=` is definitionally the flipped `<=`, so its alignment is the flipped `≤`. -/
theorem rel_num_geq (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hLe : Stmt.LE) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) Iff)
      (dkEsc_123_124_62_61_124_125 holSel holSel_valid c1) (fun m n : Nat => m ≥ n) :=
  relPred₂_of_symm _ _ (fun m n => HolE1.fromNat_le c1 hNotSuc hSucInj hLe n m)

/-- num `>` is definitionally the flipped `<`, so its alignment is the flipped `<`. -/
theorem rel_num_gt (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hLt : Stmt.LT) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) Iff)
      (dkEsc_123_124_62_124_125 holSel holSel_valid c1) (fun m n : Nat => m > n) :=
  relPred₂_of_symm _ _ (fun m n => HolE1.fromNat_lt c1 hNotSuc hSucInj hLt n m)

/-- Pointwise `EL` indexing on native numerals and lists. -/
theorem fromNat_fromList_el (c : Premise.Cut_3)
    (_hIndN : Stmt.num_INDUCTION) (_hNotSuc : Stmt.NOT_SUC) (_hSucInj : Stmt.SUC_INJ)
    (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons : Stmt.CONS_11)
    (hHd : Stmt.HD) (hTl : Stmt.TL) (hEl : Stmt.EL) (a : Set) {A : Type} (ea : El a ≃ A) :
    ∀ (m : Nat) (ys : List A),
      dk_EL holSel holSel_valid c a (HolE1.fromNat (Premise.lift_3_1 c) m) (HolE1.fromList c ea ys) =
        ea.symm (elHol (ea (dk_HD holSel holSel_valid c a (dk_NIL holSel holSel_valid c a)))
          ((HolE1.listEquiv c hInd hNotNil hCons a ea)
            (dk_TL holSel holSel_valid c a (dk_NIL holSel holSel_valid c a))) m ys) := by
  intro m
  induction m with
  | zero =>
    intro ys
    let c1 := Premise.lift_3_1 c
    change dk_EL holSel holSel_valid c a (dk_NUMERAL holSel holSel_valid c1
      (dk__0 holSel holSel_valid c1)) (HolE1.fromList c ea ys) = _
    rw [(hEl holSel holSel_valid c a (HolE1.fromNat c1 0) (HolE1.fromList c ea ys)).1]
    have hdRel := rel_hd c hInd hNotNil hCons hHd a ea (HolE1.fromList c ea ys) ys
      (HolE1.toList_fromList c hInd hNotNil hCons ea ys)
    have h1 := congrArg ea.symm hdRel
    rw [ea.symm_apply_apply] at h1
    exact h1
  | succ m ihm =>
    intro ys
    let c1 := Premise.lift_3_1 c
    change dk_EL holSel holSel_valid c a (dk_SUC holSel holSel_valid c1 (HolE1.fromNat c1 m))
      (HolE1.fromList c ea ys) = _
    rw [(hEl holSel holSel_valid c a (HolE1.fromNat c1 m) (HolE1.fromList c ea ys)).2]
    have tlRel := rel_tl c hInd hNotNil hCons hTl a ea (HolE1.fromList c ea ys) ys
      (HolE1.toList_fromList c hInd hNotNil hCons ea ys)
    have h1 := congrArg (HolE1.listEquiv c hInd hNotNil hCons a ea).symm tlRel
    rw [(HolE1.listEquiv c hInd hNotNil hCons a ea).symm_apply_apply] at h1
    rw [h1]
    exact ihm (listTlOr ((HolE1.listEquiv c hInd hNotNil hCons a ea)
      (dk_TL holSel holSel_valid c a (dk_NIL holSel holSel_valid c a))) ys)

/-- `EL` is native head/tail indexing with the type point as fallback. -/
theorem rel_el (c : Premise.Cut_3)
    (hIndN : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons : Stmt.CONS_11)
    (hHd : Stmt.HD) (hTl : Stmt.TL) (hEl : Stmt.EL) (a : Set) {A : Type} (ea : El a ≃ A) :
    RelFun (EquivRel (HolE1.numEquiv (Premise.lift_3_1 c) hIndN hNotSuc hSucInj))
      (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea)) (EquivRel ea))
      (dk_EL holSel holSel_valid c a)
      (elHol (ea (dk_HD holSel holSel_valid c a (dk_NIL holSel holSel_valid c a)))
        ((HolE1.listEquiv c hInd hNotNil hCons a ea)
          (dk_TL holSel holSel_valid c a (dk_NIL holSel holSel_valid c a)))) :=
  relFun₂_of_symm _ _ _ (fromNat_fromList_el c hIndN hNotSuc hSucInj hInd hNotNil hCons hHd hTl hEl a ea)

/-- Pointwise `BUTLAST` recursion on native lists. -/
theorem fromList_butlast (c : Premise.Cut_3) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCond : Stmt.COND_CLAUSES) (hBut : Stmt.BUTLAST)
    (a : Set) {A : Type} (ea : El a ≃ A) :
    ∀ xs : List A, dk_BUTLAST holSel holSel_valid c a (HolE1.fromList c ea xs) =
      HolE1.fromList c ea xs.dropLast := by
  intro xs
  induction xs with
  | nil => exact (hBut holSel holSel_valid c a a.point (dk_NIL holSel holSel_valid c a)).1
  | cons x xs ih =>
    cases xs with
    | nil =>
      have hStep := (hBut holSel holSel_valid c a (ea.symm x) (dk_NIL holSel holSel_valid c a)).2
      change dk_BUTLAST holSel holSel_valid c a
        (dk_CONS holSel holSel_valid c a (ea.symm x) (dk_NIL holSel holSel_valid c a)) = _
      rw [hStep]
      change dk_COND holSel (dk_list holSel holSel_valid c a)
        (dk_NIL holSel holSel_valid c a = dk_NIL holSel holSel_valid c a)
        (dk_NIL holSel holSel_valid c a)
        (dk_CONS holSel holSel_valid c a (ea.symm x)
          (dk_BUTLAST holSel holSel_valid c a (dk_NIL holSel holSel_valid c a))) = _
      have hcondT : (dk_NIL holSel holSel_valid c a = dk_NIL holSel holSel_valid c a) =
          Polyproof.HolLight.top :=
        propext ⟨fun _ => trivial, fun _ => rfl⟩
      rw [hcondT, (hCond holSel holSel_valid (dk_list holSel holSel_valid c a)
        (dk_NIL holSel holSel_valid c a) _).1]
      simp [HolE1.fromList]
    | cons y ys =>
      have hStep := (hBut holSel holSel_valid c a (ea.symm x)
        (dk_CONS holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys))).2
      change dk_BUTLAST holSel holSel_valid c a
        (dk_CONS holSel holSel_valid c a (ea.symm x)
          (dk_CONS holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys))) = _
      rw [hStep]
      change dk_COND holSel (dk_list holSel holSel_valid c a)
        (dk_CONS holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys) =
          dk_NIL holSel holSel_valid c a)
        (dk_NIL holSel holSel_valid c a)
        (dk_CONS holSel holSel_valid c a (ea.symm x)
          (dk_BUTLAST holSel holSel_valid c a
            (dk_CONS holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys)))) = _
      have hcondF : (dk_CONS holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys) =
          dk_NIL holSel holSel_valid c a) = Polyproof.HolLight.bot :=
        propext ⟨fun h => hNotNil holSel holSel_valid c a (ea.symm y) (HolE1.fromList c ea ys) h,
          False.elim⟩
      rw [hcondF, (hCond holSel holSel_valid (dk_list holSel holSel_valid c a)
        (dk_NIL holSel holSel_valid c a) _).2]
      exact congrArg (fun t => dk_CONS holSel holSel_valid c a (ea.symm x) t) ih

/-- `BUTLAST` is native `List.dropLast`. -/
theorem rel_butlast (c : Premise.Cut_3)
    (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons : Stmt.CONS_11)
    (hCond : Stmt.COND_CLAUSES) (hBut : Stmt.BUTLAST) (a : Set) {A : Type} (ea : El a ≃ A) :
    RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea))
      (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea))
      (dk_BUTLAST holSel holSel_valid c a) (@List.dropLast A) :=
  relFun₁_of_symm _ _ (fromList_butlast c hNotNil hCond hBut a ea)

/-- Pointwise primality on native numerals, porting Mathlib's `Nat.Prime`:
the forward direction repackages the HOL minimality condition through
`Nat.prime_def`; the backward direction uses `Nat.Prime.two_le` and
`Nat.Prime.eq_one_or_self_of_dvd`. -/
theorem fromNat_prime (c5 : Premise.Cut_5)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hDvd : Stmt.divides)
    (hBit1Thm : Stmt.BIT1_THM) (hPrime : Stmt.prime) :
    ∀ n : Nat, Iff (dk_prime holSel holSel_valid c5 (HolE1.fromNat (Premise.lift_5_1 c5) n))
      (Nat.Prime n) := by
  intro n
  let c1 := Premise.lift_5_1 c5
  let ne := HolE1.numEquiv c1 hInd hNotSuc hSucInj
  have h1rel : EquivRel ne (dk_NUMERAL holSel holSel_valid c1
      (dk_BIT1 holSel holSel_valid c1 (dk__0 holSel holSel_valid c1))) 1 :=
    HolE1.rel_numeral_bit1 c1 hInd hNotSuc hSucInj hAdd hBit1Thm
      (HolE1.rel_numeral_zero c1 hInd hNotSuc hSucInj) rfl
  have h1eq : dk_NUMERAL holSel holSel_valid c1
      (dk_BIT1 holSel holSel_valid c1 (dk__0 holSel holSel_valid c1)) = HolE1.fromNat c1 1 :=
    ne.injective (h1rel.trans (ne.apply_symm_apply 1).symm)
  have hdvd : ∀ m : Nat, Iff (dk_num_divides holSel holSel_valid c5
      (HolE1.fromNat c1 m) (HolE1.fromNat c1 n)) (m ∣ n) := fun m =>
    rel_num_divides c5 hInd hNotSuc hSucInj hAdd hMul hDvd _ _ (ne.apply_symm_apply m) _ _
      (ne.apply_symm_apply n)
  rw [hPrime holSel holSel_valid c5 (HolE1.fromNat c1 n)]
  constructor
  · rintro ⟨hne1, hfac⟩
    have hn1 : n ≠ 1 := fun h =>
      hne1 ((congrArg (HolE1.fromNat c1) h).trans h1eq.symm)
    have hn0 : n ≠ 0 := fun h => by
      subst h
      have h2dvd : dk_num_divides holSel holSel_valid c5 (HolE1.fromNat c1 2)
          (HolE1.fromNat c1 0) :=
        (hdvd 2).mpr ⟨0, rfl⟩
      rcases hfac (HolE1.fromNat c1 2) h2dvd with h21 | h20
      · exact absurd (HolE1.fromNat_inj c1 hNotSuc hSucInj (h21.trans h1eq)) (by decide)
      · exact absurd (HolE1.fromNat_inj c1 hNotSuc hSucInj h20) (by decide)
    have h2le : 2 ≤ n := by omega
    refine (Nat.prime_def).mpr ⟨h2le, fun m hm => ?_⟩
    have hsdvd : dk_num_divides holSel holSel_valid c5 (HolE1.fromNat c1 m)
        (HolE1.fromNat c1 n) :=
      (hdvd m).mpr hm
    rcases hfac (HolE1.fromNat c1 m) hsdvd with hm1 | hmn
    · exact Or.inl (HolE1.fromNat_inj c1 hNotSuc hSucInj (hm1.trans h1eq))
    · exact Or.inr (HolE1.fromNat_inj c1 hNotSuc hSucInj hmn)
  · intro hp
    constructor
    · intro h1eqn
      have hn1e : n = 1 := HolE1.fromNat_inj c1 hNotSuc hSucInj (h1eqn.trans h1eq)
      have h2le := hp.two_le
      omega
    · intro m' hm'
      obtain ⟨m, rfl⟩ := HolE1.fromNat_surj c1 hInd m'
      have hmNat : m ∣ n := (hdvd m).mp hm'
      rcases hp.eq_one_or_self_of_dvd m hmNat with h | h
      · exact Or.inl ((congrArg (HolE1.fromNat c1) h).trans h1eq.symm)
      · exact Or.inr (congrArg (HolE1.fromNat c1) h)

/-- `prime` is Mathlib's `Nat.Prime` on transported numerals. -/
theorem rel_prime (c5 : Premise.Cut_5)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hDvd : Stmt.divides)
    (hBit1Thm : Stmt.BIT1_THM) (hPrime : Stmt.prime) :
    RelFun (EquivRel (HolE1.numEquiv (Premise.lift_5_1 c5) hInd hNotSuc hSucInj)) Iff
      (dk_prime holSel holSel_valid c5) Nat.Prime :=
by
  intro x n hxn
  let ne := HolE1.numEquiv (Premise.lift_5_1 c5) hInd hNotSuc hSucInj
  have hx : x = ne.symm n := by rw [← hxn, ne.symm_apply_apply]
  rw [hx]
  exact fromNat_prime c5 hInd hNotSuc hSucInj hAdd hMul hDvd hBit1Thm hPrime n

/-- Pointwise `ZIP` on native list pairs, mirroring the synchronous recursion. -/
theorem fromList_zip (c : Premise.Cut_3)
    (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons : Stmt.CONS_11)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hZip : Stmt.ZIP)
    (a b : Set) {A B : Type} (ea : El a ≃ A) (eb : El b ≃ B) :
    ∀ (xs : List A) (ys : List B),
      dk_ZIP holSel holSel_valid c a b (HolE1.fromList c ea xs) (HolE1.fromList c eb ys) =
        (HolE1.listEquiv c hInd hNotNil hCons
          (dk_prod holSel holSel_valid (Premise.lift_3_1 c) a b)
          (prodEquiv (Premise.lift_3_1 c) hFst hSnd hPair a b (biTotal_of_equiv ea)
            (biUnique_of_equiv ea) (biTotal_of_equiv eb) (biUnique_of_equiv eb))).symm
        (zipHol (fun xs ys =>
          (HolE1.listEquiv c hInd hNotNil hCons
            (dk_prod holSel holSel_valid (Premise.lift_3_1 c) a b)
            (prodEquiv (Premise.lift_3_1 c) hFst hSnd hPair a b (biTotal_of_equiv ea)
              (biUnique_of_equiv ea) (biTotal_of_equiv eb) (biUnique_of_equiv eb)))
            (dk_ZIP holSel holSel_valid c a b (HolE1.fromList c ea xs) (HolE1.fromList c eb ys)))
          xs ys) := by
  intro xs
  induction xs with
  | nil =>
    intro ys
    cases ys with
    | nil =>
      change dk_ZIP holSel holSel_valid c a b (dk_NIL holSel holSel_valid c a)
        (dk_NIL holSel holSel_valid c b) = _
      rw [(hZip holSel holSel_valid c a b a.point b.point (dk_NIL holSel holSel_valid c a)
        (dk_NIL holSel holSel_valid c b)).1]
      rfl
    | cons y ys =>
      change dk_ZIP holSel holSel_valid c a b (dk_NIL holSel holSel_valid c a) _ = _
      rw [zipHol]
      exact ((HolE1.listEquiv c hInd hNotNil hCons (dk_prod holSel holSel_valid (Premise.lift_3_1 c) a b)
        (prodEquiv (Premise.lift_3_1 c) hFst hSnd hPair a b (biTotal_of_equiv ea) (biUnique_of_equiv ea)
          (biTotal_of_equiv eb) (biUnique_of_equiv eb))).symm_apply_apply _).symm
  | cons x xs ih =>
    intro ys
    cases ys with
    | nil =>
      change dk_ZIP holSel holSel_valid c a b _ (dk_NIL holSel holSel_valid c b) = _
      rw [zipHol]
      exact ((HolE1.listEquiv c hInd hNotNil hCons (dk_prod holSel holSel_valid (Premise.lift_3_1 c) a b)
        (prodEquiv (Premise.lift_3_1 c) hFst hSnd hPair a b (biTotal_of_equiv ea) (biUnique_of_equiv ea)
          (biTotal_of_equiv eb) (biUnique_of_equiv eb))).symm_apply_apply _).symm
    | cons y ys =>
      change dk_ZIP holSel holSel_valid c a b
        (dk_CONS holSel holSel_valid c a (ea.symm x) (HolE1.fromList c ea xs))
        (dk_CONS holSel holSel_valid c b (eb.symm y) (HolE1.fromList c eb ys)) = _
      rw [(hZip holSel holSel_valid c a b (ea.symm x) (eb.symm y) (HolE1.fromList c ea xs)
        (HolE1.fromList c eb ys)).2]
      rw [ih ys]
      rfl

/-- `ZIP` is the native zip on matched lengths, mirroring the source elsewhere. -/
theorem rel_zip (c : Premise.Cut_3)
    (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons : Stmt.CONS_11)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hZip : Stmt.ZIP)
    (a b : Set) {A B : Type} (ea : El a ≃ A) (eb : El b ≃ B) :
    RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea))
      (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons b eb))
        (EquivRel (HolE1.listEquiv c hInd hNotNil hCons
          (dk_prod holSel holSel_valid (Premise.lift_3_1 c) a b)
          (prodEquiv (Premise.lift_3_1 c) hFst hSnd hPair a b (biTotal_of_equiv ea)
            (biUnique_of_equiv ea) (biTotal_of_equiv eb) (biUnique_of_equiv eb)))))
      (dk_ZIP holSel holSel_valid c a b)
      (zipHol (fun xs ys =>
        (HolE1.listEquiv c hInd hNotNil hCons
          (dk_prod holSel holSel_valid (Premise.lift_3_1 c) a b)
          (prodEquiv (Premise.lift_3_1 c) hFst hSnd hPair a b (biTotal_of_equiv ea)
            (biUnique_of_equiv ea) (biTotal_of_equiv eb) (biUnique_of_equiv eb)))
          (dk_ZIP holSel holSel_valid c a b (HolE1.fromList c ea xs) (HolE1.fromList c eb ys)))) :=
  relFun₂_of_symm _ _ _ (fromList_zip c hInd hNotNil hCons hFst hSnd hPair hZip a b ea eb)

/-! ### Batch 13: congruence (`==`), `num_mod`/`int_mod` -/

/-- `(==)` is definitionally application of the modulus relation. The alignment is
therefore the parametricity identity, with no premises. -/
theorem rel_cong (a : Set) {A : Type} (r : El a → A → Prop) :
    RelFun r (RelFun r (RelFun (RelFun r (RelFun r Iff)) Iff))
      (dkEsc_123_124_61_61_124_125 a) (fun x y rf => rf x y) := by
  intro x x' hx y y' hy rf rf' hrf
  exact hrf x x' hx y y' hy

/-- `int_mod n x y` is `x ≡ y [ZMOD n]`: the source is definitionally
`n ∣ (x - y)`, and `Int.modEq_iff_dvd` bridges the flipped subtraction. -/
theorem rel_int_mod (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hSub : Stmt.real_sub) (hDvd : Stmt.int_divides) :
    RelFun (IntRel c h) (RelFun (IntRel c h) (RelFun (IntRel c h) Iff))
      (dk_int_mod holSel holSel_valid c) (fun n x y => x ≡ y [ZMOD n]) := by
  intro n n' hn x x' hx y y' hy
  change dk_int_divides holSel holSel_valid c n (dk_int_sub holSel holSel_valid c x y) ↔
    x' ≡ y' [ZMOD n']
  rw [rel_int_divides c h hr hStep hCast hDvd n n' hn _ _
    (rel_int_sub c h hr hStep hCast hSub x x' hx y y' hy)]
  have flip : (n' ∣ x' - y') ↔ (n' ∣ y' - x') := by
    constructor
    · rintro ⟨k, hk⟩
      exact ⟨-k, by rw [mul_neg, ← hk]; ring⟩
    · rintro ⟨k, hk⟩
      exact ⟨-k, by rw [mul_neg, ← hk]; ring⟩
  exact ⟨fun hd => Int.modEq_iff_dvd.mpr (flip.mp hd),
    fun hm => flip.mpr (Int.modEq_iff_dvd.mp hm)⟩

/-- `num_mod n x y` is `x ≡ y [MOD n]`: definitionally the int congruence of the
casts, bridged back by `Int.natCast_modEq_iff`. -/
theorem rel_num_mod (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hSub : Stmt.real_sub) (hDvd : Stmt.int_divides) :
    RelFun (EquivRel (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj))
      (RelFun (EquivRel (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj))
        (RelFun (EquivRel (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj)) Iff))
      (dk_num_mod holSel holSel_valid c) (fun n x y => x ≡ y [MOD n]) := by
  intro n n' hn x x' hx y y' hy
  change dk_int_mod holSel holSel_valid c (dk_int_of_num holSel holSel_valid c n)
    (dk_int_of_num holSel holSel_valid c x) (dk_int_of_num holSel holSel_valid c y) ↔
    x' ≡ y' [MOD n']
  rw [rel_int_mod c h hr hStep hCast hSub hDvd _ _ (rel_int_of_num c h n n' hn) _ _
    (rel_int_of_num c h x x' hx) _ _ (rel_int_of_num c h y y' hy)]
  exact Int.natCast_modEq_iff

/-! ### Batch 14: coprime family -/

/-- `int_coprime` is Bézout coprimality of the pair components; the target is
Mathlib's `IsCoprime` on `Int`. The source definition is definitional, so the
proof decodes the two `ex` layers, the `eq`, and the `int_add`/`int_mul`
applications through their already-proven alignments, with `FST`/`SND` decoded
by `rel_fst`/`rel_snd`; the final step is `IsCoprime`'s definition with the
multiplication order flipped by `mul_comm`. -/
theorem rel_int_coprime (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM) :
    RelFun (EquivRel (prodEquiv (Premise.lift_5_1 c) hFst hSnd hPair
        (dk_int holSel holSel_valid c) (dk_int holSel holSel_valid c)
        (biTotal_of_equiv (intIso c h)) (biUnique_of_equiv (intIso c h))
        (biTotal_of_equiv (intIso c h)) (biUnique_of_equiv (intIso c h)))) Iff
      (dk_int_coprime holSel holSel_valid c) (fun p => IsCoprime p.1 p.2) := by
  intro p q hpq
  let e := intIso c h
  let tb := biTotal_of_equiv e
  let ub := biUnique_of_equiv e
  let itc := dk_int holSel holSel_valid c
  have hfst : IntRel c h (dk_FST holSel holSel_valid (Premise.lift_5_1 c) itc itc p) q.1 :=
    rel_fst (Premise.lift_5_1 c) hFst hSnd hPair itc itc tb ub tb ub p q hpq
  have hsnd : IntRel c h (dk_SND holSel holSel_valid (Premise.lift_5_1 c) itc itc p) q.2 :=
    rel_snd (Premise.lift_5_1 c) hFst hSnd hPair itc itc tb ub tb ub p q hpq
  have hmul := rel_int_mul c h hr hStep hCast
  have hadd := rel_int_add c h hr hStep hCast
  have hone : IntRel c h (dk_int_of_num holSel holSel_valid c
      (dk_NUMERAL holSel holSel_valid (intNumCut c)
        (dk_BIT1 holSel holSel_valid (intNumCut c) (dk__0 holSel holSel_valid (intNumCut c))))) 1 := by
    have hn1 : EquivRel (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj)
        (dk_NUMERAL holSel holSel_valid (intNumCut c)
          (dk_BIT1 holSel holSel_valid (intNumCut c) (dk__0 holSel holSel_valid (intNumCut c)))) 1 :=
      HolE1.rel_numeral_bit1 (intNumCut c) h.ind h.notSuc h.sucInj hAdd hBit1Thm
        (HolE1.rel_numeral_zero (intNumCut c) h.ind h.notSuc h.sucInj) rfl
    exact rel_int_of_num c h _ _ hn1
  have key : (∃ x y : Int, q.1 * x + q.2 * y = 1) ↔ IsCoprime q.1 q.2 := by
    constructor
    · rintro ⟨x, y, hxy⟩
      exact ⟨x, y, by rw [mul_comm x, mul_comm y]; exact hxy⟩
    · rintro ⟨x, y, hxy⟩
      exact ⟨x, y, by rw [mul_comm q.1, mul_comm q.2]; exact hxy⟩
  change dk_int_coprime holSel holSel_valid c p ↔ IsCoprime q.1 q.2
  rw [← key]
  unfold dk_int_coprime
  refine rel_ex_fn tb _ _ ?_
  intro u x hux
  refine rel_ex_fn tb _ _ ?_
  intro v y hvy
  exact rel_eq_fn ub _ _
    (hadd _ _ (hmul _ _ hfst _ _ hux) _ _ (hmul _ _ hsnd _ _ hvy)) _ _ hone

/-- `num_coprime` is the int coprimality of the casts; the target is Mathlib's
`Nat.Coprime` on the pair components, bridged by `Int.isCoprime_iff_nat_coprime`
with `Int.natAbs_natCast` collapsing the absolute values. -/
theorem rel_num_coprime (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM) :
    RelFun (EquivRel (prodEquiv (Premise.lift_5_1 c) hFst hSnd hPair
        (dk_num holSel holSel_valid (intNumCut c)) (dk_num holSel holSel_valid (intNumCut c))
        (biTotal_of_equiv (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj))
        (biUnique_of_equiv (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj))
        (biTotal_of_equiv (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj))
        (biUnique_of_equiv (HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj)))) Iff
      (dk_num_coprime holSel holSel_valid c) (fun p => Nat.Coprime p.1 p.2) := by
  intro p q hpq
  let e := intIso c h
  let tb := biTotal_of_equiv e
  let ub := biUnique_of_equiv e
  let ne := HolE1.numEquiv (intNumCut c) h.ind h.notSuc h.sucInj
  let tn := biTotal_of_equiv ne
  let un := biUnique_of_equiv ne
  let ntc := dk_num holSel holSel_valid (intNumCut c)
  let itc := dk_int holSel holSel_valid c
  have key : IsCoprime (q.1 : ℤ) (q.2 : ℤ) ↔ Nat.Coprime q.1 q.2 := by
    rw [Int.isCoprime_iff_nat_coprime, Int.natAbs_natCast, Int.natAbs_natCast]
  change dk_num_coprime holSel holSel_valid c p ↔ Nat.Coprime q.1 q.2
  rw [← key]
  have hfst := rel_fst (Premise.lift_5_1 c) hFst hSnd hPair ntc ntc tn un tn un p q hpq
  have hsnd := rel_snd (Premise.lift_5_1 c) hFst hSnd hPair ntc ntc tn un tn un p q hpq
  have cfst := rel_int_of_num c h _ _ hfst
  have csnd := rel_int_of_num c h _ _ hsnd
  have hpair := rel_pair (Premise.lift_5_1 c) hFst hSnd hPair itc itc tb ub tb ub _ _ cfst _ _ csnd
  have hmain := rel_int_coprime c h hr hStep hCast hFst hSnd hPair hAdd hBit1Thm _ _ hpair
  unfold dk_num_coprime
  exact hmain

/-- `dimindex` is definitionally `COND (FINITE UNIV) (CARD UNIV) 1` over the
typecode's universe; the input set is unused in the body, so the alignment is
the assembled conditional of the already-aligned `FINITE`/`CARD`/numeral
forms. -/
theorem rel_dimindex (c : Premise.Cut_1)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (a : Set) {A : Type} (r : El a → A → Prop)
    (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (RelFun r Iff) (EquivRel (HolE1.numEquiv c hInd hNotSuc hSucInj))
      (dk_dimindex holSel holSel_valid c a)
      (fun _ => @ite Nat (_root_.Set.univ : _root_.Set A).Finite
        (Classical.propDecidable _)
        (cardByConjugation c a total unique (HolE1.numEquiv c hInd hNotSuc hSucInj)
          (fun y => y ∈ (_root_.Set.univ : _root_.Set A))) 1) := by
  intro s t hst
  unfold dk_dimindex
  refine HolE1.rel_cond hCond (dk_num holSel holSel_valid c)
    (EquivRel (HolE1.numEquiv c hInd hNotSuc hSucInj)) _ _ ?_ _ _ ?_ _ _ ?_
  · exact rel_finite hIn hEmpty hInsert hIndF hRules a r total unique _
      (fun y => y ∈ (_root_.Set.univ : _root_.Set A)) (rel_univ hIn hUniv a r)
  · exact rel_card c hInd hNotSuc hSucInj hCard a r total unique _
      (fun y => y ∈ (_root_.Set.univ : _root_.Set A)) (rel_univ hIn hUniv a r)
  · exact HolE1.rel_numeral_bit1 c hInd hNotSuc hSucInj hAdd hBit1Thm
      (HolE1.rel_numeral_zero c hInd hNotSuc hSucInj) rfl

/-! ### Batch 17: `nadd` typedef alignment -/

/-- Native `is_nadd`, ported from HOL Light `realax.ml` (provenance:
jrh13/hol-light `realax.ml`; statement form follows Deducteam/lean-hollight
`HOLLight/mapping.lean` line 2934). -/
def IsNaddNative (f : Nat → Nat) : Prop :=
  ∃ B : Nat, ∀ m n : Nat, Nat.dist (m * f n) (n * f m) ≤ B * (m + n)

/-- `is_nadd` transfers along the arrow relation: the encoding predicate over
`El num → El num` agrees with `IsNaddNative` pointwise. The proof is the
parametricity composition through `rel_ex_fn`/`rel_all_fn` with the already
aligned `≤`, `dist`, `·*·`, `·+·` and `_,_` rules. -/
theorem rel_is_nadd (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun
      (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
        (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)))
      Iff
      (dk_is_nadd holSel holSel_valid c1) IsNaddNative := by
  intro x y hxy
  unfold dk_is_nadd
  refine rel_ex_fn (biTotal_of_equiv (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) _ _ ?_
  intro B B' hB
  refine rel_all_fn (biTotal_of_equiv (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) _ _ ?_
  intro m m' hm
  refine rel_all_fn (biTotal_of_equiv (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) _ _ ?_
  intro n n' hn
  refine HolE1.rel_le c1 hInd hNotSuc hSucInj hLe _ _ ?_ _ _ ?_
  · have hp1 := HolE1.rel_mul c1 hInd hNotSuc hSucInj hAdd hMul m m' hm (x n) (y n') (hxy n n' hn)
    have hp2 := HolE1.rel_mul c1 hInd hNotSuc hSucInj hAdd hMul n n' hn (x m) (y m') (hxy m m' hm)
    have hp := rel_pair c1 hFst hSnd hPair (dk_num holSel holSel_valid c1) (dk_num holSel holSel_valid c1)
      (biTotal_of_equiv (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) (biUnique_of_equiv (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (biTotal_of_equiv (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) (biUnique_of_equiv (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      _ _ hp1 _ _ hp2
    exact rel_dist c1 hInd hNotSuc hSucInj hFst hSnd hPair hPre hSub hAdd hDist
      (dk_pair holSel holSel_valid c1 (dk_num holSel holSel_valid c1) (dk_num holSel holSel_valid c1)
        (dkEsc_123_124_42_124_125 holSel holSel_valid c1 m (x n))
        (dkEsc_123_124_42_124_125 holSel holSel_valid c1 n (x m)))
      (m' * y n', n' * y m') hp
  · refine HolE1.rel_mul c1 hInd hNotSuc hSucInj hAdd hMul B B' hB _ _ ?_
    exact HolE1.rel_add c1 hInd hNotSuc hSucInj hAdd m m' hm n n' hn

/-- The carrier equivalence for `nadd`: functions over encoding-num transport
to functions over Nat along `numEquiv`. Ported shape: Deducteam/lean-hollight
`HOLLight/mapping.lean` keeps the same carrier `(Nat -> Nat)`. -/
noncomputable def naddArrowEquiv (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    (El (dk_num holSel holSel_valid c1) → El (dk_num holSel holSel_valid c1)) ≃ (Nat → Nat) :=
  Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj) (HolE1.numEquiv c1 hInd hNotSuc hSucInj)

/-- Every encoding function is related to its own `naddArrowEquiv` image by
the arrow relation — the bridge lemma that turns the pointwise transfer
`rel_is_nadd` into the subtype equivalence below. -/
theorem rel_naddArrow_self (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (x : El (dk_num holSel holSel_valid c1) → El (dk_num holSel holSel_valid c1)) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      x (naddArrowEquiv c1 hInd hNotSuc hSucInj x) := by
  intro a b hab
  show HolE1.numEquiv c1 hInd hNotSuc hSucInj (x a) = naddArrowEquiv c1 hInd hNotSuc hSucInj x b
  rw [← hab]
  simp [naddArrowEquiv, Equiv.arrowCongr]

/-- `nadd` as a Lean subtype equivalence: `El (dk_nadd c)` is definitionally
`Subtype (dk_is_nadd ·)` over the carrier, and the carrier equivalence lifts
to subtypes because the predicates correspond by `rel_is_nadd`. Source of the
ported type: HOL Light `realax.ml` `new_basic_type_definition "nadd"`. -/
noncomputable def naddEquiv (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    El (dk_nadd holSel holSel_valid c2) ≃ Subtype IsNaddNative :=
  Equiv.subtypeEquiv (naddArrowEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)
    (fun a => rel_is_nadd (Premise.lift_2_1 c2) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
      a (naddArrowEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a)
      (rel_naddArrow_self (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a))

/-- `dest_nadd` is the subtype projection — `rep` reduces to `Subtype.val` —
so its transfer is the bridge lemma under the subtype equivalence: the image
of `x` under `naddEquiv` is the subtype element whose value is the arrowCongr
image of `x`'s value. -/
theorem rel_dest_nadd (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
        (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)))
      (dk_dest_nadd holSel holSel_valid c2)
      (fun y : Subtype IsNaddNative => y.val) := by
  intro x y hxy
  show RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
    (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
    (dk_dest_nadd holSel holSel_valid c2 x) y.val
  have hval : y.val = naddArrowEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj
      (dk_dest_nadd holSel holSel_valid c2 x) := by
    have : naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x = y := hxy
    rw [← this]
    rfl
  rw [hval]
  exact rel_naddArrow_self (Premise.lift_2_1 c2) hInd hNotSuc hSucInj
    (dk_dest_nadd holSel holSel_valid c2 x)

/-- Native `nadd_eq` (bounded uniform distance of representatives), ported
from HOL Light `realax.ml`; same statement as lean-hollight `nadd_eq_def`. -/
def NaddEqNative (x y : Subtype IsNaddNative) : Prop :=
  ∃ B : Nat, ∀ n : Nat, Nat.dist (x.val n) (y.val n) ≤ B

theorem rel_nadd_eq (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) Iff)
      (dk_nadd_eq holSel holSel_valid c2) NaddEqNative := by
  intro x x' hx y y' hy
  unfold dk_nadd_eq
  refine rel_ex_fn (biTotal_of_equiv (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)) _ _ ?_
  intro B B' hB
  refine rel_all_fn (biTotal_of_equiv (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)) _ _ ?_
  intro n n' hn
  refine HolE1.rel_le (Premise.lift_2_1 c2) hInd hNotSuc hSucInj hLe _ _ ?_ _ _ hB
  have hxd := rel_dest_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx n n' hn
  have hyd := rel_dest_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y y' hy n n' hn
  have hp := rel_pair (Premise.lift_2_1 c2) hFst hSnd hPair (dk_num holSel holSel_valid (Premise.lift_2_1 c2)) (dk_num holSel holSel_valid (Premise.lift_2_1 c2))
    (biTotal_of_equiv (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)) (biUnique_of_equiv (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
    (biTotal_of_equiv (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)) (biUnique_of_equiv (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
    _ _ hxd _ _ hyd
  exact rel_dist (Premise.lift_2_1 c2) hInd hNotSuc hSucInj hFst hSnd hPair hPre hSub hAdd hDist
    (dk_pair holSel holSel_valid (Premise.lift_2_1 c2) (dk_num holSel holSel_valid (Premise.lift_2_1 c2)) (dk_num holSel holSel_valid (Premise.lift_2_1 c2))
      (dk_dest_nadd holSel holSel_valid c2 x n) (dk_dest_nadd holSel holSel_valid c2 y n))
    (x'.val n', y'.val n') hp

/-- Native `nadd_le`, ported from HOL Light `realax.ml`. -/
def NaddLeNative (x y : Subtype IsNaddNative) : Prop :=
  ∃ B : Nat, ∀ n : Nat, x.val n ≤ y.val n + B

theorem rel_nadd_le (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) Iff)
      (dk_nadd_le holSel holSel_valid c2) NaddLeNative := by
  intro x x' hx y y' hy
  unfold dk_nadd_le
  refine rel_ex_fn (biTotal_of_equiv (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)) _ _ ?_
  intro B B' hB
  refine rel_all_fn (biTotal_of_equiv (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)) _ _ ?_
  intro n n' hn
  refine HolE1.rel_le (Premise.lift_2_1 c2) hInd hNotSuc hSucInj hLe _ _ ?_ _ _ ?_
  · exact rel_dest_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx n n' hn
  · refine HolE1.rel_add (Premise.lift_2_1 c2) hInd hNotSuc hSucInj hAdd _ _ ?_ _ _ hB
    exact rel_dest_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y y' hy n n' hn

/-- `arrowRel f g` and `arrowCongrE f = g` are the same fact — the bridge
is an equality of functions, and the relation is its pointwise form. -/
theorem rel_arrowCongr_iff (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (f : El (dk_num holSel holSel_valid c1) → El (dk_num holSel holSel_valid c1)) (g : Nat → Nat) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) f g ↔
      naddArrowEquiv c1 hInd hNotSuc hSucInj f = g := by
  constructor
  · intro h
    funext n
    have hn : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n) = n :=
      (HolE1.numEquiv c1 hInd hNotSuc hSucInj).apply_symm_apply n
    have h2 := h ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n) n hn
    change (HolE1.numEquiv c1 hInd hNotSuc hSucInj) (f ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n)) = g n
    exact h2
  · intro h a b hab
    show (HolE1.numEquiv c1 hInd hNotSuc hSucInj) (f a) = g b
    rw [← h]
    change (HolE1.numEquiv c1 hInd hNotSuc hSucInj) (f a) =
      (HolE1.numEquiv c1 hInd hNotSuc hSucInj) (f ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm b))
    rw [← hab]
    simp only [Equiv.symm_apply_apply]

/-- `mk_nadd` is the HOL typedef partial inverse — a choose over the
subtype. Its transfer assembles `rel_choose_op` over the nadd subtype
relation; the predicate correspondence is the pointwise equality transport
through the carrier equivalence. -/
theorem rel_mk_nadd (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun
      (RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
        (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)))
      (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (dk_mk_nadd holSel holSel_valid c2)
      (fun g => (biTotal_of_equiv (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)).fwd
        (holSel (dk_nadd holSel holSel_valid c2)
          (fun x => ((biTotal_of_equiv (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)).fwd x).val = g))) := by
  intro f g hf
  unfold dk_mk_nadd Polyproof.HolInhabited.abs
  refine rel_choose_op (dk_nadd holSel holSel_valid c2)
    (biTotal_of_equiv (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    _ (fun y' => y'.val = g) ?_
  intro y y' hy
  show (Subtype.val y = f) ↔ (Subtype.val y' = g)
  have hval : Subtype.val y' = naddArrowEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj
      (Subtype.val y) := by
    have hy' : naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y = y' := hy
    rw [← hy']
    rfl
  have hfg : naddArrowEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj f = g :=
    (rel_arrowCongr_iff (Premise.lift_2_1 c2) hInd hNotSuc hSucInj f g).mp hf
  rw [hval, ← hfg]
  exact ((naddArrowEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj).injective.eq_iff).symm

private noncomputable abbrev naddMkNative (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) : (Nat → Nat) → Subtype IsNaddNative :=
  fun g => (biTotal_of_equiv (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)).fwd
    (holSel (dk_nadd holSel holSel_valid c2)
      (fun x => ((biTotal_of_equiv (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)).fwd x).val = g))

theorem rel_nadd_add (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)))
      (dk_nadd_add holSel holSel_valid c2)
      (fun x' y' => naddMkNative c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
        (fun n => x'.val n + y'.val n)) := by
  intro x x' hx y y' hy
  unfold dk_nadd_add
  refine rel_mk_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ ?_
  intro a b hab
  refine HolE1.rel_add (Premise.lift_2_1 c2) hInd hNotSuc hSucInj hAdd _ _ ?_ _ _ ?_
  · exact rel_dest_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx a b hab
  · exact rel_dest_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y y' hy a b hab

theorem rel_nadd_of_num (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
      (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (dk_nadd_of_num holSel holSel_valid c2)
      (fun m' => naddMkNative c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
        (fun n => m' * n)) := by
  intro m m' hm
  unfold dk_nadd_of_num
  refine rel_mk_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ ?_
  intro a b hab
  exact HolE1.rel_mul (Premise.lift_2_1 c2) hInd hNotSuc hSucInj hAdd hMul m m' hm a b hab

theorem rel_nadd_mul (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)))
      (dk_nadd_mul holSel holSel_valid c2)
      (fun x' y' => naddMkNative c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
        (fun n => x'.val (y'.val n))) := by
  intro x x' hx y y' hy
  unfold dk_nadd_mul
  refine rel_mk_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ ?_
  intro a b hab
  refine rel_dest_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx _ _ ?_
  exact rel_dest_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y y' hy a b hab

theorem rel_nadd_rinv (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) (hLt : Stmt.LT)
    (hDivMod : Stmt.DIVISION) (hDivZero : Stmt.DIV_ZERO) (hModZero : Stmt.MOD_ZERO) :
    RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
        (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)))
      (dk_nadd_rinv holSel holSel_valid c2)
      (fun x' => fun n => n * n / x'.val n) := by
  intro x x' hx a b hab
  unfold dk_nadd_rinv
  refine HolE1.rel_div (Premise.lift_2_1 c2) hInd hNotSuc hSucInj hAdd hMul hLt hDivMod hDivZero hModZero _ _ ?_ _ _ ?_
  · exact HolE1.rel_mul (Premise.lift_2_1 c2) hInd hNotSuc hSucInj hAdd hMul a b hab a b hab
  · exact rel_dest_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx a b hab

theorem rel_nadd_inv (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) (hLt : Stmt.LT)
    (hDivMod : Stmt.DIVISION) (hDivZero : Stmt.DIV_ZERO) (hModZero : Stmt.MOD_ZERO)
    (hCond : Stmt.COND_CLAUSES) :
    RelFun (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (dk_nadd_inv holSel holSel_valid c2)
      (fun x' => @ite (Subtype IsNaddNative)
        (NaddEqNative x' (naddMkNative c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist (fun n => 0 * n)))
        (Classical.propDecidable _)
        (naddMkNative c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist (fun n => 0 * n))
        (naddMkNative c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist (fun n => n * n / x'.val n))) := by
  intro x x' hx
  unfold dk_nadd_inv
  have hz := rel_nadd_of_num c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
    (dk_NUMERAL holSel holSel_valid (Premise.lift_2_1 c2) (dk__0 holSel holSel_valid (Premise.lift_2_1 c2))) 0
    (HolE1.rel_numeral_zero (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)
  refine HolE1.rel_cond hCond (dk_nadd holSel holSel_valid c2)
    (EquivRel (naddEquiv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) _ _ ?_ _ _ hz _ _ ?_
  · exact rel_nadd_eq c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx _ _ hz
  · refine rel_mk_nadd c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ ?_
    exact rel_nadd_rinv c2 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist hLt hDivMod hDivZero hModZero x x' hx

/-! ### Batch 18: `finite_image` typedef alignment -/

/-- Native dimension value used by the existing `dimindex` alignment.  HOL
Light uses the positive dimension of the universe; when the native type is not
finite the alignment keeps the same fallback `1` as `rel_dimindex`. -/
noncomputable def DimindexNative (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (r : El a → A → Prop)
    (total : IsBiTotal r) (unique : IsBiUnique r) : Nat :=
  @ite Nat (_root_.Set.univ : _root_.Set A).Finite (Classical.propDecidable _)
    (cardByConjugation c1 a total unique (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
      (fun y => y ∈ (_root_.Set.univ : _root_.Set A))) 1

/-- Native finite-index predicate `1 ≤ n ≤ dimindex`.  This is the direct
interval form of lean-hollight's `enum_type`/`Fin` index type; using the
interval subtype avoids a needless one-off arithmetic conversion in the
typedef alignment. -/
def FiniteImagePredNative (dim n : Nat) : Prop :=
  n ∈ _root_.Set.Icc 1 dim

/-- The encoded finite-image predicate is `IN n {1..dimindex}`; transfer is a
direct composition of the already aligned `IN`, numeral segment, and
`dimindex` rules. -/
theorem rel_finite_image_pred (c1 : Premise.Cut_1)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a : Set) {A : Type} (r : El a → A → Prop)
    (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) Iff
      (dk_residua_typedef_7541698_pred holSel holSel_valid c1 a)
      (fun n => FiniteImagePredNative
        (DimindexNative c1 hInd hNotSuc hSucInj a r total unique) n) := by
  intro x y hxy
  unfold dk_residua_typedef_7541698_pred FiniteImagePredNative
  refine HolE1.rel_in hIn (dk_num holSel holSel_valid c1)
    (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) x y hxy _ _ ?_
  have hOne := HolE1.rel_numeral_bit1 c1 hInd hNotSuc hSucInj hAdd hBit1Thm
    (HolE1.rel_numeral_zero c1 hInd hNotSuc hSucInj) rfl
  have hdim := rel_dimindex c1 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm a r total unique
    (dk_UNIV a) (fun z => z ∈ (_root_.Set.univ : _root_.Set A)) (rel_univ hIn hUniv a r)
  exact rel_numseg c1 hInd hNotSuc hSucInj hLe hIn hSeg _ _ hOne _ _ hdim

/-- `finite_image A` as the subtype of natural indices in `1..dimindex A`. -/
noncomputable def finiteImageEquiv (c2 : Premise.Cut_2)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a : Set) {A : Type} (r : El a → A → Prop)
    (total : IsBiTotal r) (unique : IsBiUnique r) :
    El (dk_finite_image holSel holSel_valid c2 a) ≃
      Subtype (fun n => FiniteImagePredNative
        (DimindexNative (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a r total unique) n) :=
  Equiv.subtypeEquiv (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)
    (fun n => rel_finite_image_pred (Premise.lift_2_1 c2) hIn hEmpty hInsert hIndF hRules hUniv
      hInd hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a r total unique
      n ((HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj) n) rfl)

/-- `dest_finite_image` is the subtype projection. -/
theorem rel_dest_finite_image (c2 : Premise.Cut_2)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a : Set) {A : Type} (r : El a → A → Prop)
    (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (EquivRel (finiteImageEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a r total unique))
      (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
      (dk_dest_finite_image holSel holSel_valid c2 a)
      (fun y : Subtype (fun n => FiniteImagePredNative
        (DimindexNative (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a r total unique) n) => y.val) := by
  intro x y hxy
  have hval : y.val = (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)
      (dk_dest_finite_image holSel holSel_valid c2 a x) := by
    have : finiteImageEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a r total unique x = y := hxy
    rw [← this]
    rfl
  exact hval.symm

/-- `finite_index` is the choose-based partial inverse of the finite-image
subtype, exactly the same typedef shape as `mk_nadd` but over `num`. -/
theorem rel_finite_index (c2 : Premise.Cut_2)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a : Set) {A : Type} (r : El a → A → Prop)
    (total : IsBiTotal r) (unique : IsBiUnique r) :
    RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
      (EquivRel (finiteImageEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a r total unique))
      (dk_finite_index holSel holSel_valid c2 a)
      (fun n' => (biTotal_of_equiv (finiteImageEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a r total unique)).fwd
        (holSel (dk_finite_image holSel holSel_valid c2 a)
          (fun x => ((biTotal_of_equiv (finiteImageEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
            hCard hCond hAdd hBit1Thm hLe hSeg a r total unique)).fwd x).val = n'))) := by
  intro x y hxy
  unfold dk_finite_index Polyproof.HolInhabited.abs
  refine rel_choose_op (dk_finite_image holSel holSel_valid c2 a)
    (biTotal_of_equiv (finiteImageEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a r total unique))
    _ (fun z' => z'.val = y) ?_
  intro z z' hz
  show (Subtype.val z = x) ↔ (Subtype.val z' = y)
  have hval : Subtype.val z' = (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)
      (Subtype.val z) := by
    have hz' : finiteImageEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a r total unique z = z' := hz
    rw [← hz']
    rfl
  have hxy' : (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj) x = y := hxy
  rw [hval, ← hxy']
  exact ((HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj).injective.eq_iff).symm

/-! ### Batch 18: `cart` typedef alignment -/

private noncomputable abbrev cartFiniteImageEquiv (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (b : Set) {B : Type} (eB : El b ≃ B) :=
  finiteImageEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv
    hInd hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg b
    (EquivRel eB) (biTotal_of_equiv eB) (biUnique_of_equiv eB)

private noncomputable abbrev CartIndexNative (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (b : Set) {B : Type} (eB : El b ≃ B) : Type :=
  Subtype (fun n => FiniteImagePredNative
    (DimindexNative (Premise.lift_2_1 (Premise.lift_3_2 c3)) hInd hNotSuc hSucInj b
      (EquivRel eB) (biTotal_of_equiv eB) (biUnique_of_equiv eB)) n)

/-- The function-space carrier of `cart A B`: index functions transport along
`finiteImageEquiv`, values along the element equivalence of `A`. -/
noncomputable def cartArrowEquiv (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (eA : El a ≃ A) (eB : El b ≃ B) :
    (El (dk_finite_image holSel holSel_valid (Premise.lift_3_2 c3) b) → El a) ≃
      (CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg b eB → A) :=
  Equiv.arrowCongr
    (cartFiniteImageEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg b eB)
    eA

/-- Pointwise bridge for the cart function-space arrow equivalence. -/
theorem rel_cartArrow_self (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (eA : El a ≃ A) (eB : El b ≃ B)
    (x : El (dk_finite_image holSel holSel_valid (Premise.lift_3_2 c3) b) → El a) :
    RelFun (EquivRel (cartFiniteImageEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg b eB))
      (EquivRel eA) x
      (cartArrowEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB x) := by
  intro u v huv
  show eA (x u) = cartArrowEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB x v
  rw [← huv]
  simp [cartArrowEquiv, Equiv.arrowCongr]

/-- The subtype whose predicate is constantly `True` is equivalent to its
carrier.  This is the last step from the HOL `cart` subtype representation to
lean-hollight's bare function type `finite_image B → A`. -/
def trueSubtypeEquiv (α : Type) : Subtype (fun _ : α => True) ≃ α where
  toFun x := x.val
  invFun x := ⟨x, True.intro⟩
  left_inv x := by cases x; rfl
  right_inv _ := rfl

/-- `cart A B` is the trivial (`True`) subtype of the function space
`finite_image B → A`; after the subtype equivalence it is the bare native
function type, matching Deducteam/lean-hollight `cart := finite_image B -> A`. -/
noncomputable def cartEquiv (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (eA : El a ≃ A) (eB : El b ≃ B) :
    El (dk_cart holSel holSel_valid c3 a b) ≃
      (CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg b eB → A) :=
  let ae := cartArrowEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB
  let se : El (dk_cart holSel holSel_valid c3 a b) ≃
      Subtype (fun _ : CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg b eB → A => True) :=
    Equiv.subtypeEquiv ae (fun f =>
      show dk_residua_typedef_7553056_pred holSel holSel_valid (Premise.lift_3_2 c3) a b f ↔ True from by
        unfold dk_residua_typedef_7553056_pred
        exact Iff.rfl)
  se.trans (trueSubtypeEquiv _)

/-- Pointwise arrow transfer for the cart carrier is equality of the
arrowCongr image. -/
theorem rel_cartArrowCongr_iff (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (eA : El a ≃ A) (eB : El b ≃ B)
    (f : El (dk_finite_image holSel holSel_valid (Premise.lift_3_2 c3) b) → El a)
    (g : CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg b eB → A) :
    RelFun (EquivRel (cartFiniteImageEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg b eB))
      (EquivRel eA) f g ↔
      cartArrowEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB f = g := by
  let ei := cartFiniteImageEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg b eB
  constructor
  · intro h
    funext y
    have hy : ei (ei.symm y) = y := ei.apply_symm_apply y
    have h2 := h (ei.symm y) y hy
    change eA (f (ei.symm y)) = g y
    exact h2
  · intro h u v huv
    show eA (f u) = g v
    rw [← h]
    change eA (f u) = eA (f (ei.symm v))
    rw [← huv]
    exact congrArg eA (congrArg f (ei.symm_apply_apply u).symm)

/-- `dest_cart` is the subtype projection, followed by the trivial-subtype
identity in the native bare-function representation. -/
theorem rel_dest_cart (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (eA : El a ≃ A) (eB : El b ≃ B) :
    RelFun (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB))
      (RelFun (EquivRel (cartFiniteImageEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg b eB)) (EquivRel eA))
      (dk_dest_cart holSel holSel_valid c3 a b)
      (fun f : CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg b eB → A => f) := by
  intro x y hxy
  show RelFun (EquivRel (cartFiniteImageEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg b eB)) (EquivRel eA)
    (dk_dest_cart holSel holSel_valid c3 a b x) y
  have hval : y = cartArrowEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB (dk_dest_cart holSel holSel_valid c3 a b x) := by
    have : cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB x = y := hxy
    rw [← this]
    rfl
  rw [hval]
  exact rel_cartArrow_self c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB (dk_dest_cart holSel holSel_valid c3 a b x)

/-- Native target of cart application: apply the bare cart function at the
choose-based finite index.  Naming this target keeps the compositional
`pastecart`/`fstcart`/`sndcart` rules readable. -/
noncomputable def cartApplyNative (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (eA : El a ≃ A) (eB : El b ≃ B)
    (f : CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg b eB → A) (i : Nat) : A :=
  f ((biTotal_of_equiv (finiteImageEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv
    hInd hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg b (EquivRel eB)
    (biTotal_of_equiv eB) (biUnique_of_equiv eB))).fwd
    (holSel (dk_finite_image holSel holSel_valid (Premise.lift_3_2 c3) b)
      (fun x => ((biTotal_of_equiv (finiteImageEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv
        hInd hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg b (EquivRel eB)
        (biTotal_of_equiv eB) (biUnique_of_equiv eB))).fwd x).val = i)))

/-- Native target of `lambda`: transport the same HOL choice-backed constructor
after transporting the native `Nat → A` function back to encoded numerals. -/
noncomputable def lambdaNative (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (eA : El a ≃ A) (eB : El b ≃ B)
    (g : Nat → A) :
    CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg b eB → A :=
  (biTotal_of_equiv (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB)).fwd
    (dk_lambda holSel holSel_valid c3 a b
      (fun n => eA.symm (g ((HolE1.numEquiv (Premise.lift_3_1 c3) hInd hNotSuc hSucInj) n))))

/-- `mk_cart` is the same choose-based typedef partial inverse as the other
HOL typedefs; its native target preserves that choice shape through `cartEquiv`. -/
theorem rel_mk_cart (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (eA : El a ≃ A) (eB : El b ≃ B) :
    RelFun
      (RelFun (EquivRel (cartFiniteImageEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg b eB)) (EquivRel eA))
      (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB))
      (dk_mk_cart holSel holSel_valid c3 a b)
      (fun g => (biTotal_of_equiv (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB)).fwd
        (holSel (dk_cart holSel holSel_valid c3 a b)
          (fun x => ((biTotal_of_equiv (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
            hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB)).fwd x) = g))) := by
  intro f g hf
  unfold dk_mk_cart Polyproof.HolInhabited.abs
  refine rel_choose_op (dk_cart holSel holSel_valid c3 a b)
    (biTotal_of_equiv (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB))
    _ (fun z' => z' = g) ?_
  intro z z' hz
  show (Subtype.val z = f) ↔ (z' = g)
  have hval : z' = cartArrowEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB (Subtype.val z) := by
    have hz' : cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB z = z' := hz
    rw [← hz']
    rfl
  have hfg : cartArrowEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB f = g :=
    (rel_cartArrowCongr_iff c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB f g).mp hf
  rw [hval, ← hfg]
  exact ((cartArrowEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB).injective.eq_iff).symm

/-- Cart application `{|$|}` is `dest_cart` at `finite_index`; on the native
side the bare cart function is applied to the aligned finite-index subtype. -/
theorem rel_cart_apply (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (eA : El a ≃ A) (eB : El b ≃ B) :
    RelFun (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB))
      (RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 (Premise.lift_3_2 c3)) hInd hNotSuc hSucInj))
        (EquivRel eA))
      (dkEsc_123_124_36_124_125 holSel holSel_valid c3 a b)
      (cartApplyNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB) := by
  intro x x' hx y y' hy
  unfold dkEsc_123_124_36_124_125
  exact rel_dest_cart c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB x x' hx _ _
    (rel_finite_index (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg b (EquivRel eB) (biTotal_of_equiv eB) (biUnique_of_equiv eB) y y' hy)

/-- `lambda` is HOL's choice-backed cart constructor.  Following this file's
choice-transport discipline, the native target is the image through `cartEquiv`
of the same HOL `lambda` computation applied to the native function transported
back into the encoded `num → A` space.  This is less reduced than
lean-hollight's direct `fun k => f k.val`, but it is exact for the underspecified
choice operator and uses no additional axioms. -/
theorem rel_lambda (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (eA : El a ≃ A) (eB : El b ≃ B) :
    RelFun
      (RelFun (EquivRel (HolE1.numEquiv (Premise.lift_3_1 c3) hInd hNotSuc hSucInj)) (EquivRel eA))
      (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB))
      (dk_lambda holSel holSel_valid c3 a b)
      (lambdaNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB) := by
  intro f g hf
  let numE := HolE1.numEquiv (Premise.lift_3_1 c3) hInd hNotSuc hSucInj
  let eC := cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a b eA eB
  have hfw : f = fun n => eA.symm (g (numE n)) := by
    funext n
    have h : eA (f n) = g (numE n) := hf n (numE n) rfl
    rw [← h]
    exact (eA.symm_apply_apply (f n)).symm
  change EquivRel eC (dk_lambda holSel holSel_valid c3 a b f)
    ((biTotal_of_equiv eC).fwd (dk_lambda holSel holSel_valid c3 a b
      (fun n => eA.symm (g (numE n)))))
  rw [hfw]
  exact (biTotal_of_equiv eC).rel_fwd _

/-! ### Batch 19: `finite_sum` typedef alignment

Ported from Deducteam/lean-hollight `HOLLight/mapping.lean` (`finite_sum`,
`mk_finite_sum`, `dest_finite_sum` at commit 04bdd2186300) and HOL Light
`cart.ml` (`finite_sum_tybij`, commit 3170739521d8).  As in batch 18's
`finite_image`, the native carrier is the interval subtype of natural indices;
this is the direct `enum_type`/`Fin` index shape without a one-off conversion. -/

/-- Native dimension of `finite_sum A B`: the sum of the two native dimensions. -/
noncomputable def FiniteSumDimNative (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a b : Set) {A B : Type} (ra : El a → A → Prop) (rb : El b → B → Prop)
    (ta : IsBiTotal ra) (ua : IsBiUnique ra) (tb : IsBiTotal rb) (ub : IsBiUnique rb) : Nat :=
  DimindexNative c1 hInd hNotSuc hSucInj a ra ta ua +
    DimindexNative c1 hInd hNotSuc hSucInj b rb tb ub

/-- The encoded finite-sum predicate is `IN n {1..dimindex A + dimindex B}`. -/
theorem rel_finite_sum_pred (c1 : Premise.Cut_1)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (ra : El a → A → Prop) (rb : El b → B → Prop)
    (ta : IsBiTotal ra) (ua : IsBiUnique ra) (tb : IsBiTotal rb) (ub : IsBiUnique rb) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) Iff
      (dk_residua_typedef_7569540_pred holSel holSel_valid c1 a b)
      (fun n => FiniteImagePredNative
        (FiniteSumDimNative c1 hInd hNotSuc hSucInj a b ra rb ta ua tb ub) n) := by
  intro x y hxy
  unfold dk_residua_typedef_7569540_pred FiniteImagePredNative FiniteSumDimNative
  refine HolE1.rel_in hIn (dk_num holSel holSel_valid c1)
    (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) x y hxy _ _ ?_
  have hOne := HolE1.rel_numeral_bit1 c1 hInd hNotSuc hSucInj hAdd hBit1Thm
    (HolE1.rel_numeral_zero c1 hInd hNotSuc hSucInj) rfl
  have hdA := rel_dimindex c1 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm a ra ta ua
    (dk_UNIV a) (fun z => z ∈ (_root_.Set.univ : _root_.Set A)) (rel_univ hIn hUniv a ra)
  have hdB := rel_dimindex c1 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm b rb tb ub
    (dk_UNIV b) (fun z => z ∈ (_root_.Set.univ : _root_.Set B)) (rel_univ hIn hUniv b rb)
  have hsum := HolE1.rel_add c1 hInd hNotSuc hSucInj hAdd _ _ hdA _ _ hdB
  exact rel_numseg c1 hInd hNotSuc hSucInj hLe hIn hSeg _ _ hOne _ _ hsum

/-- `finite_sum A B` as the subtype of natural indices in
`1..dimindex A + dimindex B`. -/
noncomputable def finiteSumEquiv (c2 : Premise.Cut_2)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (ra : El a → A → Prop) (rb : El b → B → Prop)
    (ta : IsBiTotal ra) (ua : IsBiUnique ra) (tb : IsBiTotal rb) (ub : IsBiUnique rb) :
    El (dk_finite_sum holSel holSel_valid c2 a b) ≃
      Subtype (fun n => FiniteImagePredNative
        (FiniteSumDimNative (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a b ra rb ta ua tb ub) n) :=
  Equiv.subtypeEquiv (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)
    (fun n => rel_finite_sum_pred (Premise.lift_2_1 c2) hIn hEmpty hInsert hIndF hRules hUniv
      hInd hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a b ra rb ta ua tb ub
      n ((HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj) n) rfl)

/-- `dest_finite_sum` is the subtype projection. -/
theorem rel_dest_finite_sum (c2 : Premise.Cut_2)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (ra : El a → A → Prop) (rb : El b → B → Prop)
    (ta : IsBiTotal ra) (ua : IsBiUnique ra) (tb : IsBiTotal rb) (ub : IsBiUnique rb) :
    RelFun (EquivRel (finiteSumEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a b ra rb ta ua tb ub))
      (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
      (dk_dest_finite_sum holSel holSel_valid c2 a b)
      (fun y : Subtype (fun n => FiniteImagePredNative
        (FiniteSumDimNative (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a b ra rb ta ua tb ub) n) => y.val) := by
  intro x y hxy
  have hval : y.val = (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)
      (dk_dest_finite_sum holSel holSel_valid c2 a b x) := by
    have : finiteSumEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b ra rb ta ua tb ub x = y := hxy
    rw [← this]
    rfl
  exact hval.symm

/-- `mk_finite_sum` is the choose-based partial inverse of the finite-sum
subtype, the same typedef shape as `finite_index` but over the summed dimension. -/
theorem rel_mk_finite_sum (c2 : Premise.Cut_2)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a b : Set) {A B : Type} (ra : El a → A → Prop) (rb : El b → B → Prop)
    (ta : IsBiTotal ra) (ua : IsBiUnique ra) (tb : IsBiTotal rb) (ub : IsBiUnique rb) :
    RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
      (EquivRel (finiteSumEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b ra rb ta ua tb ub))
      (dk_mk_finite_sum holSel holSel_valid c2 a b)
      (fun n' => (biTotal_of_equiv (finiteSumEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b ra rb ta ua tb ub)).fwd
        (holSel (dk_finite_sum holSel holSel_valid c2 a b)
          (fun x => ((biTotal_of_equiv (finiteSumEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
            hCard hCond hAdd hBit1Thm hLe hSeg a b ra rb ta ua tb ub)).fwd x).val = n'))) := by
  intro x y hxy
  unfold dk_mk_finite_sum Polyproof.HolInhabited.abs
  refine rel_choose_op (dk_finite_sum holSel holSel_valid c2 a b)
    (biTotal_of_equiv (finiteSumEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a b ra rb ta ua tb ub))
    _ (fun z' => z'.val = y) ?_
  intro z z' hz
  show (Subtype.val z = x) ↔ (Subtype.val z' = y)
  have hval : Subtype.val z' = (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)
      (Subtype.val z) := by
    have hz' : finiteSumEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a b ra rb ta ua tb ub z = z' := hz
    rw [← hz']
    rfl
  have hxy' : (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj) x = y := hxy
  rw [hval, ← hxy']
  exact ((HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj).injective.eq_iff).symm

/-- The finite-sum index equivalence specialized to index types already aligned
by equivalences.  This is the index equivalence needed for carts over
`finite_sum M N`. -/
noncomputable def finiteSumIndexEquiv (c2 : Premise.Cut_2)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (m n : Set) {M N : Type} (eM : El m ≃ M) (eN : El n ≃ N) :
    El (dk_finite_sum holSel holSel_valid c2 m n) ≃
      Subtype (fun k => FiniteImagePredNative
        (FiniteSumDimNative (Premise.lift_2_1 c2) hInd hNotSuc hSucInj m n
          (EquivRel eM) (EquivRel eN)
          (biTotal_of_equiv eM) (biUnique_of_equiv eM)
          (biTotal_of_equiv eN) (biUnique_of_equiv eN)) k) :=
  finiteSumEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg m n
    (EquivRel eM) (EquivRel eN)
    (biTotal_of_equiv eM) (biUnique_of_equiv eM)
    (biTotal_of_equiv eN) (biUnique_of_equiv eN)

/-- Native `pastecart`: the compositional cart-lambda definition, kept as a
named target so `PCROSS` can use the same function in `Set.image2`. -/
noncomputable def pastecartNative (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a m n : Set) {A M N : Type} (eA : El a ≃ A) (eM : El m ≃ M) (eN : El n ≃ N)
    (x : CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg m eM → A)
    (y : CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg n eN → A) :
    CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) m n)
      (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN) → A :=
  let c2 := Premise.lift_3_2 c3
  let c1 := Premise.lift_2_1 c2
  let sumSet := dk_finite_sum holSel holSel_valid c2 m n
  let eSum := finiteSumIndexEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN
  let dimM := DimindexNative c1 hInd hNotSuc hSucInj m (EquivRel eM)
    (biTotal_of_equiv eM) (biUnique_of_equiv eM)
  lambdaNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum
    (fun i => @ite A (i ≤ dimM) (Classical.propDecidable _)
      (cartApplyNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a m eA eM x i)
      (cartApplyNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a n eA eN y (i - dimM)))

/-- `pastecart` is the compositional HOL definition: a cart `lambda` whose
value selects the left cart below `dimindex M` and the right cart after the
offset.  Ported from HOL Light `cart.ml` (`pastecart`) and the corresponding
Deducteam/lean-hollight mapping. -/
theorem rel_pastecart (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (hPre : Stmt.PRE) (hSub : Stmt.SUB)
    (a m n : Set) {A M N : Type} (eA : El a ≃ A) (eM : El m ≃ M) (eN : El n ≃ N) :
    let c2 := Premise.lift_3_2 c3
    let c1 := Premise.lift_2_1 c2
    let sumSet := dk_finite_sum holSel holSel_valid c2 m n
    let eSum := finiteSumIndexEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN
    let dimM := DimindexNative c1 hInd hNotSuc hSucInj m (EquivRel eM)
      (biTotal_of_equiv eM) (biUnique_of_equiv eM)
    RelFun (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a m eA eM))
      (RelFun (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a n eA eN))
        (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
          hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum)))
      (dk_pastecart holSel holSel_valid c3 a m n)
      (pastecartNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a m n eA eM eN) := by
  dsimp only
  intro x x' hx y y' hy
  let c2 := Premise.lift_3_2 c3
  let c1 := Premise.lift_2_1 c2
  let sumSet := dk_finite_sum holSel holSel_valid c2 m n
  let eSum := finiteSumIndexEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN
  let dimM := DimindexNative c1 hInd hNotSuc hSucInj m (EquivRel eM)
    (biTotal_of_equiv eM) (biUnique_of_equiv eM)
  unfold dk_pastecart
  unfold pastecartNative
  dsimp only
  refine rel_lambda c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum _ _ ?_
  intro i i' hi
  let numE := HolE1.numEquiv (Premise.lift_3_1 c3) hInd hNotSuc hSucInj
  have hdim : EquivRel numE
      (dk_dimindex holSel holSel_valid (Premise.lift_3_1 c3) m (dk_UNIV m)) dimM := by
    have h0 := rel_dimindex c1 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm m (EquivRel eM) (biTotal_of_equiv eM) (biUnique_of_equiv eM)
      (dk_UNIV m) (fun z => z ∈ (_root_.Set.univ : _root_.Set M)) (rel_univ hIn hUniv m (EquivRel eM))
    change EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
      (dk_dimindex holSel holSel_valid c1 m (dk_UNIV m)) dimM at h0
    exact h0
  have hle := HolE1.rel_le (Premise.lift_3_1 c3) hInd hNotSuc hSucInj hLe i i' hi _ _ hdim
  have hleft := rel_cart_apply c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a m eA eM x x' hx i i' hi
  have hsub := HolE1.rel_sub (Premise.lift_3_1 c3) hInd hNotSuc hSucInj hPre hSub i i' hi _ _ hdim
  have hright := rel_cart_apply c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a n eA eN y y' hy _ _ hsub
  exact HolE1.rel_cond hCond a (EquivRel eA) _ _ hle _ _ hleft _ _ hright

/-- `fstcart` reindexes a summed cart directly at the same index. -/
theorem rel_fstcart (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a m n : Set) {A M N : Type} (eA : El a ≃ A) (eM : El m ≃ M) (eN : El n ≃ N) :
    let c2 := Premise.lift_3_2 c3
    let sumSet := dk_finite_sum holSel holSel_valid c2 m n
    let eSum := finiteSumIndexEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN
    RelFun (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum))
      (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a m eA eM))
      (dk_fstcart holSel holSel_valid c3 a m n)
      (fun z => lambdaNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a m eA eM
        (fun i => cartApplyNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
          hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum z i)) := by
  dsimp only
  intro z z' hz
  let c2 := Premise.lift_3_2 c3
  let sumSet := dk_finite_sum holSel holSel_valid c2 m n
  let eSum := finiteSumIndexEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN
  unfold dk_fstcart
  dsimp only
  refine rel_lambda c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a m eA eM _ _ ?_
  intro i i' hi
  exact rel_cart_apply c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum z z' hz i i' hi

/-- `sndcart` reindexes a summed cart at `i + dimindex M`. -/
theorem rel_sndcart (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a m n : Set) {A M N : Type} (eA : El a ≃ A) (eM : El m ≃ M) (eN : El n ≃ N) :
    let c2 := Premise.lift_3_2 c3
    let c1 := Premise.lift_2_1 c2
    let sumSet := dk_finite_sum holSel holSel_valid c2 m n
    let eSum := finiteSumIndexEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN
    let dimM := DimindexNative c1 hInd hNotSuc hSucInj m (EquivRel eM)
      (biTotal_of_equiv eM) (biUnique_of_equiv eM)
    RelFun (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum))
      (EquivRel (cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a n eA eN))
      (dk_sndcart holSel holSel_valid c3 a m n)
      (fun z => lambdaNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a n eA eN
        (fun i => cartApplyNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
          hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum z (i + dimM))) := by
  dsimp only
  intro z z' hz
  let c2 := Premise.lift_3_2 c3
  let c1 := Premise.lift_2_1 c2
  let sumSet := dk_finite_sum holSel holSel_valid c2 m n
  let eSum := finiteSumIndexEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN
  let dimM := DimindexNative c1 hInd hNotSuc hSucInj m (EquivRel eM)
    (biTotal_of_equiv eM) (biUnique_of_equiv eM)
  unfold dk_sndcart
  dsimp only
  refine rel_lambda c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a n eA eN _ _ ?_
  intro i i' hi
  let numE := HolE1.numEquiv (Premise.lift_3_1 c3) hInd hNotSuc hSucInj
  have hdim : EquivRel numE
      (dk_dimindex holSel holSel_valid (Premise.lift_3_1 c3) m (dk_UNIV m)) dimM := by
    have h0 := rel_dimindex c1 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm m (EquivRel eM) (biTotal_of_equiv eM) (biUnique_of_equiv eM)
      (dk_UNIV m) (fun z => z ∈ (_root_.Set.univ : _root_.Set M)) (rel_univ hIn hUniv m (EquivRel eM))
    change EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
      (dk_dimindex holSel holSel_valid c1 m (dk_UNIV m)) dimM at h0
    exact h0
  have hsum := HolE1.rel_add (Premise.lift_3_1 c3) hInd hNotSuc hSucInj hAdd i i' hi _ _ hdim
  exact rel_cart_apply c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum z z' hz _ _ hsum

/-- Native `PCROSS`: the Cartesian product of two cart sets as the image of
`pastecart`, matching Deducteam/lean-hollight's `Set.image2 pastecart`. -/
noncomputable def pcrossNative (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (a m n : Set) {A M N : Type} (eA : El a ≃ A) (eM : El m ≃ M) (eN : El n ≃ N)
    (s : (CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg m eM → A) → Prop)
    (t : (CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg n eN → A) → Prop)
    (z : CartIndexNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) m n)
      (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN) → A) : Prop :=
  z ∈ _root_.Set.image2
    (pastecartNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a m n eA eM eN)
    (_root_.Set.ofPred s) (.ofPred t)

/-- `PCROSS` is the set comprehension over `pastecart`; after unfolding the
Dedukti set-comprehension abbreviations this is exactly `Set.image2`. -/
theorem rel_PCROSS (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (hPre : Stmt.PRE) (hSub : Stmt.SUB)
    (a m n : Set) {A M N : Type} (eA : El a ≃ A) (eM : El m ≃ M) (eN : El n ≃ N) :
    let c2 := Premise.lift_3_2 c3
    let sumSet := dk_finite_sum holSel holSel_valid c2 m n
    let eSum := finiteSumIndexEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN
    let eCM := cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a m eA eM
    let eCN := cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a n eA eN
    let eCS := cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum
    RelFun (RelFun (EquivRel eCM) Iff)
      (RelFun (RelFun (EquivRel eCN) Iff) (RelFun (EquivRel eCS) Iff))
      (dk_PCROSS holSel holSel_valid c3 a m n)
      (pcrossNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg a m n eA eM eN) := by
  dsimp only
  intro s s' hs t t' ht z z' hz
  let c2 := Premise.lift_3_2 c3
  let sumSet := dk_finite_sum holSel holSel_valid c2 m n
  let eSum := finiteSumIndexEquiv c2 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg m n eM eN
  let eCM := cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a m eA eM
  let eCN := cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a n eA eN
  let eCS := cartEquiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a sumSet eA eSum
  let paste := pastecartNative c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
    hCard hCond hAdd hBit1Thm hLe hSeg a m n eA eM eN
  change (∃ x : El (dk_cart holSel holSel_valid c3 a m),
    ∃ y : El (dk_cart holSel holSel_valid c3 a n),
      (dk_IN (dk_cart holSel holSel_valid c3 a m) x s ∧
        dk_IN (dk_cart holSel holSel_valid c3 a n) y t) ∧
      z = dk_pastecart holSel holSel_valid c3 a m n x y) ↔
    z' ∈ _root_.Set.image2 paste (_root_.Set.ofPred s') (_root_.Set.ofPred t')
  constructor
  · rintro ⟨x, y, ⟨hsx, hty⟩, hzEq⟩
    let x' := eCM x
    let y' := eCN y
    have hxrel : EquivRel eCM x x' := rfl
    have hyrel : EquivRel eCN y y' := rfl
    have hsx' : s' x' := (hs x x' hxrel).mp hsx
    have hty' : t' y' := (ht y y' hyrel).mp hty
    have hpasteRel := rel_pastecart c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg hPre hSub a m n eA eM eN x x' hxrel y y' hyrel
    have hzrel : eCS z = z' := hz
    have hzEq' : eCS z = eCS (dk_pastecart holSel holSel_valid c3 a m n x y) :=
      congrArg eCS hzEq
    have hzpaste : eCS (dk_pastecart holSel holSel_valid c3 a m n x y) = z' := hzEq'.symm.trans hzrel
    have hnative : paste x' y' = z' := hpasteRel.symm.trans hzpaste
    exact ⟨x', hsx', y', hty', hnative⟩
  · rintro ⟨x', hsx', y', hty', hnative⟩
    let x := eCM.symm x'
    let y := eCN.symm y'
    have hxrel : EquivRel eCM x x' := eCM.apply_symm_apply x'
    have hyrel : EquivRel eCN y y' := eCN.apply_symm_apply y'
    have hsx : s x := (hs x x' hxrel).mpr hsx'
    have hty : t y := (ht y y' hyrel).mpr hty'
    have hpasteRel := rel_pastecart c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
      hCard hCond hAdd hBit1Thm hLe hSeg hPre hSub a m n eA eM eN x x' hxrel y y' hyrel
    have hEqEnc : eCS z = eCS (dk_pastecart holSel holSel_valid c3 a m n x y) := by
      calc eCS z = z' := hz
        _ = paste x' y' := hnative.symm
        _ = eCS (dk_pastecart holSel holSel_valid c3 a m n x y) := hpasteRel.symm
    exact ⟨x, y, ⟨hsx, hty⟩, eCS.injective hEqEnc⟩

/-! ### Batch 18: `hreal` typedef alignment -/

/-- Native hreal carrier predicate: a proposition-valued function on `nadd`
that is exactly one `nadd_eq` equivalence class.  Ported shape: HOL Light
`realax.ml` `define_quotient_type "hreal"`; abstract quotient form in
Deducteam/lean-hollight `HOLLight/mapping.lean`. -/
def IsHrealClassNative (f : Subtype IsNaddNative → Prop) : Prop :=
  ∃ x : Subtype IsNaddNative, f = NaddEqNative x

private noncomputable abbrev hrealNaddEquiv (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    El (dk_nadd holSel holSel_valid (Premise.lift_3_2 c3)) ≃ Subtype IsNaddNative :=
  naddEquiv (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist

/-- Carrier equivalence of the hreal quotient representation: functions from
encoding `nadd` to Prop transport to functions from native `nadd` to Prop. -/
noncomputable def hrealArrowEquiv (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    (El (dk_nadd holSel holSel_valid (Premise.lift_3_2 c3)) → Prop) ≃
      (Subtype IsNaddNative → Prop) :=
  Equiv.arrowCongr (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
    (Equiv.refl Prop)

/-- Every encoding predicate-carrier function is related to its arrowCongr
image pointwise. -/
theorem rel_hrealArrow_self (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist)
    (x : El (dk_nadd holSel holSel_valid (Premise.lift_3_2 c3)) → Prop) :
    RelFun (EquivRel (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) Iff
      x (hrealArrowEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x) := by
  intro a b hab
  let e := hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
  change Iff (x a) (x (e.symm b))
  have hb : b = e a := hab.symm
  rw [hb, Equiv.symm_apply_apply]

/-- The encoded typedef predicate corresponds pointwise to being a native
`nadd_eq` equivalence class. -/
theorem rel_hreal_pred (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun
      (RelFun (EquivRel (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) Iff)
      Iff
      (dk_residua_typedef_1366983_pred holSel holSel_valid (Premise.lift_3_2 c3))
      IsHrealClassNative := by
  intro F G hF
  unfold dk_residua_typedef_1366983_pred
  refine rel_ex_fn (biTotal_of_equiv (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) _ _ ?_
  intro x x' hx
  let nbt := biTotal_of_equiv (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
  exact rel_eq_fn (biUnique_relFun nbt biUnique_iff) _ _ hF _ _
    (rel_nadd_eq (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx)

/-- `hreal` as a Lean subtype equivalence, using the same typedef/subtype
infrastructure as `nadd`. -/
noncomputable def hrealEquiv (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    El (dk_hreal holSel holSel_valid c3) ≃ Subtype IsHrealClassNative :=
  Equiv.subtypeEquiv (hrealArrowEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
    (fun a => rel_hreal_pred c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
      a (hrealArrowEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist a)
      (rel_hrealArrow_self c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist a))

/-- `dest_hreal` is the subtype projection. -/
theorem rel_dest_hreal (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (RelFun (EquivRel (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) Iff)
      (dk_dest_hreal holSel holSel_valid c3)
      (fun y : Subtype IsHrealClassNative => y.val) := by
  intro x y hxy
  show RelFun (EquivRel (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) Iff
    (dk_dest_hreal holSel holSel_valid c3 x) y.val
  have hval : y.val = hrealArrowEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
      (dk_dest_hreal holSel holSel_valid c3 x) := by
    have : hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x = y := hxy
    rw [← this]
    rfl
  rw [hval]
  exact rel_hrealArrow_self c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
    (dk_dest_hreal holSel holSel_valid c3 x)

/-- Pointwise arrow transfer for the hreal carrier is equality of its
arrowCongr image, analogously to `rel_arrowCongr_iff` for nadd. -/
theorem rel_hrealArrowCongr_iff (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist)
    (f : El (dk_nadd holSel holSel_valid (Premise.lift_3_2 c3)) → Prop)
    (g : Subtype IsNaddNative → Prop) :
    RelFun (EquivRel (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) Iff f g ↔
      hrealArrowEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist f = g := by
  let e := hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
  constructor
  · intro h
    funext y
    apply propext
    change Iff (f (e.symm y)) (g y)
    exact h (e.symm y) y (e.apply_symm_apply y)
  · intro h a b hab
    show Iff (f a) (g b)
    rw [← h]
    change Iff (f a) (f (e.symm b))
    have hb : b = e a := hab.symm
    rw [hb, Equiv.symm_apply_apply]

/-- `mk_hreal` is the choose-based typedef partial inverse. -/
theorem rel_mk_hreal (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun
      (RelFun (EquivRel (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) Iff)
      (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (dk_mk_hreal holSel holSel_valid c3)
      (fun g => (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)).fwd
        (holSel (dk_hreal holSel holSel_valid c3)
          (fun x => ((biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)).fwd x).val = g))) := by
  intro f g hf
  unfold dk_mk_hreal Polyproof.HolInhabited.abs
  refine rel_choose_op (dk_hreal holSel holSel_valid c3)
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    _ (fun y' => y'.val = g) ?_
  intro y y' hy
  show (Subtype.val y = f) ↔ (Subtype.val y' = g)
  have hval : Subtype.val y' = hrealArrowEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
      (Subtype.val y) := by
    have hy' : hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y = y' := hy
    rw [← hy']
    rfl
  have hfg : hrealArrowEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist f = g :=
    (rel_hrealArrowCongr_iff c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist f g).mp hf
  rw [hval, ← hfg]
  exact ((hrealArrowEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist).injective.eq_iff).symm

private noncomputable abbrev hrealMkNative (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) : (Subtype IsNaddNative → Prop) → Subtype IsHrealClassNative :=
  fun g => (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)).fwd
    (holSel (dk_hreal holSel holSel_valid c3)
      (fun x => ((biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)).fwd x).val = g))

private noncomputable abbrev hrealNaddMk (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) : (Nat → Nat) → Subtype IsNaddNative :=
  naddMkNative (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist

/-- `hreal_of_num` is the equivalence class of the corresponding `nadd` numeral. -/
theorem rel_hreal_of_num (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (HolE1.numEquiv (Premise.lift_3_1 c3) hInd hNotSuc hSucInj))
      (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (dk_hreal_of_num holSel holSel_valid c3)
      (fun m' => hrealMkNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
        (fun u => NaddEqNative (hrealNaddMk c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
          (fun n => m' * n)) u)) := by
  intro m m' hm
  unfold dk_hreal_of_num
  refine rel_mk_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ ?_
  intro a b hab
  exact rel_nadd_eq (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
    (rel_nadd_of_num (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist m m' hm)
    a b hab

/-- `hreal_add`, ported from HOL Light `realax.ml`/lean-hollight: the class of
sums of representatives. -/
theorem rel_hreal_add (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (RelFun (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)))
      (dk_hreal_add holSel holSel_valid c3)
      (fun x' y' => hrealMkNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
        (fun u => ∃ x0 y0 : Subtype IsNaddNative,
          NaddEqNative (hrealNaddMk c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
            (fun n => x0.val n + y0.val n)) u ∧ x'.val x0 ∧ y'.val y0)) := by
  intro x x' hx y y' hy
  unfold dk_hreal_add
  refine rel_mk_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ ?_
  intro u u' hu
  refine rel_ex_fn (biTotal_of_equiv (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) _ _ ?_
  intro x0 x0' hx0
  refine rel_ex_fn (biTotal_of_equiv (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) _ _ ?_
  intro y0 y0' hy0
  refine rel_and_fn _ _ ?_ _ _ (rel_and_fn _ _ ?_ _ _ ?_)
  · exact rel_nadd_eq (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
      (rel_nadd_add (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x0 x0' hx0 y0 y0' hy0)
      u u' hu
  · exact rel_dest_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx x0 x0' hx0
  · exact rel_dest_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y y' hy y0 y0' hy0

/-- `hreal_mul`: the class of products of representatives. -/
theorem rel_hreal_mul (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (RelFun (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)))
      (dk_hreal_mul holSel holSel_valid c3)
      (fun x' y' => hrealMkNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
        (fun u => ∃ x0 y0 : Subtype IsNaddNative,
          NaddEqNative (hrealNaddMk c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
            (fun n => x0.val (y0.val n))) u ∧ x'.val x0 ∧ y'.val y0)) := by
  intro x x' hx y y' hy
  unfold dk_hreal_mul
  refine rel_mk_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ ?_
  intro u u' hu
  refine rel_ex_fn (biTotal_of_equiv (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) _ _ ?_
  intro x0 x0' hx0
  refine rel_ex_fn (biTotal_of_equiv (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) _ _ ?_
  intro y0 y0' hy0
  refine rel_and_fn _ _ ?_ _ _ (rel_and_fn _ _ ?_ _ _ ?_)
  · exact rel_nadd_eq (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
      (rel_nadd_mul (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x0 x0' hx0 y0 y0' hy0)
      u u' hu
  · exact rel_dest_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx x0 x0' hx0
  · exact rel_dest_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y y' hy y0 y0' hy0

/-- `hreal_le` is choice over a boolean/proposition result.  The native target
preserves that choice shape exactly; no mathematical well-definedness theorem
is needed for the constant alignment. -/
theorem rel_hreal_le (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (RelFun (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) Iff)
      (dk_hreal_le holSel holSel_valid c3)
      (fun x' y' => biTotal_iff.fwd
        (holSel Polyproof.HolInhabited.bool (fun r =>
          ∃ x0 y0 : Subtype IsNaddNative,
            (NaddLeNative x0 y0 = biTotal_iff.fwd r) ∧ x'.val x0 ∧ y'.val y0))) := by
  intro x x' hx y y' hy
  unfold dk_hreal_le
  refine rel_choose_op Polyproof.HolInhabited.bool biTotal_iff _
    (fun r => ∃ x0 y0 : Subtype IsNaddNative,
      (NaddLeNative x0 y0 = r) ∧ x'.val x0 ∧ y'.val y0) ?_
  intro r r' hr
  refine rel_ex_fn (biTotal_of_equiv (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) _ _ ?_
  intro x0 x0' hx0
  refine rel_ex_fn (biTotal_of_equiv (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) _ _ ?_
  intro y0 y0' hy0
  refine rel_and_fn _ _ ?_ _ _ (rel_and_fn _ _ ?_ _ _ ?_)
  · exact rel_eq_fn biUnique_iff _ _
      (rel_nadd_le (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x0 x0' hx0 y0 y0' hy0)
      _ _ hr
  · exact rel_dest_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx x0 x0' hx0
  · exact rel_dest_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y y' hy y0 y0' hy0

/-- Native target of `hreal_inv`, factored so the signed-real inverse can reuse
the same inverse construction. -/
private noncomputable abbrev hrealInvNative (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist)
    (x' : Subtype IsHrealClassNative) : Subtype IsHrealClassNative :=
  hrealMkNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
    (fun u => ∃ x0 : Subtype IsNaddNative,
      NaddEqNative (@ite (Subtype IsNaddNative)
        (NaddEqNative x0 (hrealNaddMk c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist (fun n => 0 * n)))
        (Classical.propDecidable _)
        (hrealNaddMk c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist (fun n => 0 * n))
        (hrealNaddMk c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist (fun n => n * n / x0.val n))) u ∧
      x'.val x0)

/-- `hreal_inv`: the class of the inverse of a representative, again as a
choice-preserving typedef construction. -/
theorem rel_hreal_inv (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) (hLt : Stmt.LT)
    (hDivMod : Stmt.DIVISION) (hDivZero : Stmt.DIV_ZERO) (hModZero : Stmt.MOD_ZERO)
    (hCond : Stmt.COND_CLAUSES) :
    RelFun (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (EquivRel (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (dk_hreal_inv holSel holSel_valid c3)
      (fun x' => hrealInvNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x') := by
  intro x x' hx
  unfold dk_hreal_inv
  refine rel_mk_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ ?_
  intro u u' hu
  refine rel_ex_fn (biTotal_of_equiv (hrealNaddEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) _ _ ?_
  intro x0 x0' hx0
  refine rel_and_fn _ _ ?_ _ _ ?_
  · exact rel_nadd_eq (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
      (rel_nadd_inv (Premise.lift_3_2 c3) hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
        hLt hDivMod hDivZero hModZero hCond x0 x0' hx0)
      u u' hu
  · exact rel_dest_hreal c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x x' hx x0 x0' hx0

/-! ### Batch 20: positive-real `treal` operations -/

/-- Native target of `hreal_of_num`, factored so the `treal` pair operations can
use the same target rather than a hand-written variant. -/
private noncomputable abbrev hrealOfNumNative (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) (m' : Nat) : Subtype IsHrealClassNative :=
  hrealMkNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
    (fun u => NaddEqNative (hrealNaddMk c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
      (fun n => m' * n)) u)

/-- Native target of `hreal_add`. -/
private noncomputable abbrev hrealAddNative (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist)
    (x' y' : Subtype IsHrealClassNative) : Subtype IsHrealClassNative :=
  hrealMkNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
    (fun u => ∃ x0 y0 : Subtype IsNaddNative,
      NaddEqNative (hrealNaddMk c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
        (fun n => x0.val n + y0.val n)) u ∧ x'.val x0 ∧ y'.val y0)

/-- Native target of `hreal_mul`. -/
private noncomputable abbrev hrealMulNative (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist)
    (x' y' : Subtype IsHrealClassNative) : Subtype IsHrealClassNative :=
  hrealMkNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
    (fun u => ∃ x0 y0 : Subtype IsNaddNative,
      NaddEqNative (hrealNaddMk c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
        (fun n => x0.val (y0.val n))) u ∧ x'.val x0 ∧ y'.val y0)

/-- Native target of `hreal_le`. -/
private noncomputable abbrev hrealLeNative (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist)
    (x' y' : Subtype IsHrealClassNative) : Prop :=
  biTotal_iff.fwd
    (holSel Polyproof.HolInhabited.bool (fun r =>
      ∃ x0 y0 : Subtype IsNaddNative,
        (NaddLeNative x0 y0 = biTotal_iff.fwd r) ∧ x'.val x0 ∧ y'.val y0))

/-- Native target of the HOL choice of a positive-real difference `d` with
`x = y + d`; the choice itself is transported from the source selection. -/
private noncomputable abbrev hrealChooseAddNative (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist)
    (x' y' : Subtype IsHrealClassNative) : Subtype IsHrealClassNative :=
  (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)).fwd
    (holSel (dk_hreal holSel holSel_valid c3)
      (fun d => x' = hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y'
        ((biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)).fwd d)))

/-- Product equivalence of the positive-real carrier `hreal × hreal`.  HOL
Light's `treal` is this product, not a separate type (`realax.ml`,
Deducteam/lean-hollight `mapping.lean`). -/
private noncomputable abbrev trealProdEquiv (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :=
  prodEquiv (Premise.lift_3_1 c3) hFst hSnd hPair
    (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))

private noncomputable abbrev trealRel (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :=
  EquivRel (trealProdEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)

/-- `treal_of_num n = (&n, &0)` over the product carrier. -/
theorem rel_treal_of_num (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (EquivRel (HolE1.numEquiv (Premise.lift_3_1 c3) hInd hNotSuc hSucInj))
      (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
      (dk_treal_of_num holSel holSel_valid c3)
      (fun m' => (hrealOfNumNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist m',
        hrealOfNumNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist 0)) := by
  intro m m' hm
  unfold dk_treal_of_num
  refine rel_pair (Premise.lift_3_1 c3) hFst hSnd hPair
    (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    _ _ ?_ _ _ ?_
  · exact rel_hreal_of_num c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist m m' hm
  · exact rel_hreal_of_num c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
      (HolE1.rel_numeral_zero (Premise.lift_3_1 c3) hInd hNotSuc hSucInj)

/-- `treal_neg (x,y) = (y,x)`. -/
theorem rel_treal_neg (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
      (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
      (dk_treal_neg holSel holSel_valid c3)
      (fun x' : Subtype IsHrealClassNative × Subtype IsHrealClassNative => (x'.2, x'.1)) := by
  intro x x' hx
  unfold dk_treal_neg
  refine rel_pair (Premise.lift_3_1 c3) hFst hSnd hPair
    (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    _ _ ?_ _ _ ?_
  · exact rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
      (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
      (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      x x' hx
  · exact rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
      (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
      (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      x x' hx

/-- `treal_add` is componentwise `hreal_add`. -/
theorem rel_treal_add (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
      (RelFun (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
        (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (dk_treal_add holSel holSel_valid c3)
      (fun x' y' : Subtype IsHrealClassNative × Subtype IsHrealClassNative =>
        (hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.1 y'.1,
          hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.2 y'.2)) := by
  intro x x' hx y y' hy
  unfold dk_treal_add
  refine rel_pair (Premise.lift_3_1 c3) hFst hSnd hPair
    (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    _ _ ?_ _ _ ?_
  · exact rel_hreal_add c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
      (rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        x x' hx) _ _
      (rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        y y' hy)
  · exact rel_hreal_add c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
      (rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        x x' hx) _ _
      (rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        y y' hy)

/-- `treal_mul` is the complex-number multiplication on the positive/negative
components, exactly as in HOL Light `realax.ml`. -/
theorem rel_treal_mul (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
      (RelFun (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
        (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
      (dk_treal_mul holSel holSel_valid c3)
      (fun x' y' : Subtype IsHrealClassNative × Subtype IsHrealClassNative =>
        (hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
          (hrealMulNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.1 y'.1)
          (hrealMulNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.2 y'.2),
        hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
          (hrealMulNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.1 y'.2)
          (hrealMulNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.2 y'.1))) := by
  intro x x' hx y y' hy
  unfold dk_treal_mul
  refine rel_pair (Premise.lift_3_1 c3) hFst hSnd hPair
    (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
    _ _ ?_ _ _ ?_
  · refine rel_hreal_add c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ ?_ _ _ ?_
    · exact rel_hreal_mul c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
        (rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
          (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          x x' hx) _ _
        (rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
          (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          y y' hy)
    · exact rel_hreal_mul c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
        (rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
          (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          x x' hx) _ _
        (rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
          (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          y y' hy)
  · refine rel_hreal_add c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ ?_ _ _ ?_
    · exact rel_hreal_mul c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
        (rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
          (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          x x' hx) _ _
        (rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
          (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          y y' hy)
    · exact rel_hreal_mul c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
        (rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
          (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          x x' hx) _ _
        (rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
          (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
          y y' hy)

/-- `treal_le` is the cross-sum `hreal_le` comparison. -/
theorem rel_treal_le (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
      (RelFun (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist) Iff)
      (dk_treal_le holSel holSel_valid c3)
      (fun x' y' : Subtype IsHrealClassNative × Subtype IsHrealClassNative =>
        hrealLeNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
          (hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.1 y'.2)
          (hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y'.1 x'.2)) := by
  intro x x' hx y y' hy
  unfold dk_treal_le
  exact rel_hreal_le c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
    (rel_hreal_add c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
      (rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        x x' hx) _ _
      (rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        y y' hy)) _ _
    (rel_hreal_add c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
      (rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        y y' hy) _ _
      (rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        x x' hx))

/-- `treal_eq` is equality of the two cross-sums. -/
theorem rel_treal_eq (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) :
    RelFun (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
      (RelFun (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist) Iff)
      (dk_treal_eq holSel holSel_valid c3)
      (fun x' y' : Subtype IsHrealClassNative × Subtype IsHrealClassNative =>
        hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.1 y'.2 =
          hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist y'.1 x'.2) := by
  intro x x' hx y y' hy
  unfold dk_treal_eq
  exact rel_eq_fn (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)) _ _
    (rel_hreal_add c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
      (rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        x x' hx) _ _
      (rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        y y' hy)) _ _
    (rel_hreal_add c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
      (rel_fst (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        y y' hy) _ _
      (rel_snd (Premise.lift_3_1 c3) hFst hSnd hPair
        (dk_hreal holSel holSel_valid c3) (dk_hreal holSel holSel_valid c3)
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biTotal_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        (biUnique_of_equiv (hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist))
        x x' hx))

/-- `treal_inv` is HOL Light's nested conditional inverse over the positive
and negative components.  Both chosen differences use the source-selection
transport of `rel_choose_op`; no independent target choice is introduced. -/
theorem rel_treal_inv (c3 : Premise.Cut_3)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLe : Stmt.LE)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR) (hPre : Stmt.PRE)
    (hSub : Stmt.SUB) (hDist : Stmt.dist) (hLt : Stmt.LT)
    (hDivMod : Stmt.DIVISION) (hDivZero : Stmt.DIV_ZERO) (hModZero : Stmt.MOD_ZERO)
    (hCond : Stmt.COND_CLAUSES) :
    RelFun (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
      (trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist)
      (dk_treal_inv holSel holSel_valid c3)
      (fun x' : Subtype IsHrealClassNative × Subtype IsHrealClassNative =>
        @ite (Subtype IsHrealClassNative × Subtype IsHrealClassNative)
          (x'.1 = x'.2) (Classical.propDecidable _)
          (hrealOfNumNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist 0,
            hrealOfNumNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist 0)
          (@ite (Subtype IsHrealClassNative × Subtype IsHrealClassNative)
            (hrealLeNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.2 x'.1)
            (Classical.propDecidable _)
            (hrealInvNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
              (hrealChooseAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.1 x'.2),
              hrealOfNumNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist 0)
            (hrealOfNumNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist 0,
              hrealInvNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
                (hrealChooseAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.2 x'.1)))) := by
  intro x x' hx
  unfold dk_treal_inv
  let hre := hrealEquiv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
  let bt := biTotal_of_equiv hre
  let bu := biUnique_of_equiv hre
  let hcode := dk_hreal holSel holSel_valid c3
  let pcode := dk_prod holSel holSel_valid (Premise.lift_3_1 c3) hcode hcode
  let tr := trealRel c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
  have hfst : EquivRel hre (dk_FST holSel holSel_valid (Premise.lift_3_1 c3) hcode hcode x) x'.1 := by
    exact congrArg Prod.fst hx
  have hsnd : EquivRel hre (dk_SND holSel holSel_valid (Premise.lift_3_1 c3) hcode hcode x) x'.2 := by
    exact congrArg Prod.snd hx
  have hzero := rel_hreal_of_num c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _
    (HolE1.rel_numeral_zero (Premise.lift_3_1 c3) hInd hNotSuc hSucInj)
  have hzeroPair := rel_pair (Premise.lift_3_1 c3) hFst hSnd hPair hcode hcode bt bu bt bu
    _ _ hzero _ _ hzero
  have hEqGuard := rel_eq_fn bu _ _ hfst _ _ hsnd
  have hLeGuard := rel_hreal_le c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
    _ _ hsnd _ _ hfst
  have hchoose1 := rel_choose_op hcode bt
    (fun d => dk_FST holSel holSel_valid (Premise.lift_3_1 c3) hcode hcode x =
      dk_hreal_add holSel holSel_valid c3
        (dk_SND holSel holSel_valid (Premise.lift_3_1 c3) hcode hcode x) d)
    (fun d' => x'.1 = hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.2 d')
    (fun d d' hd => rel_eq_fn bu _ _ hfst _ _
      (rel_hreal_add c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ hsnd _ _ hd))
  have hinv1 := rel_hreal_inv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
    hLt hDivMod hDivZero hModZero hCond _ _ hchoose1
  have hpospair := rel_pair (Premise.lift_3_1 c3) hFst hSnd hPair hcode hcode bt bu bt bu
    _ _ hinv1 _ _ hzero
  have hchoose2 := rel_choose_op hcode bt
    (fun d => dk_SND holSel holSel_valid (Premise.lift_3_1 c3) hcode hcode x =
      dk_hreal_add holSel holSel_valid c3
        (dk_FST holSel holSel_valid (Premise.lift_3_1 c3) hcode hcode x) d)
    (fun d' => x'.2 = hrealAddNative c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist x'.1 d')
    (fun d d' hd => rel_eq_fn bu _ _ hsnd _ _
      (rel_hreal_add c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist _ _ hfst _ _ hd))
  have hinv2 := rel_hreal_inv c3 hInd hNotSuc hSucInj hAdd hMul hLe hFst hSnd hPair hPre hSub hDist
    hLt hDivMod hDivZero hModZero hCond _ _ hchoose2
  have hnegpair := rel_pair (Premise.lift_3_1 c3) hFst hSnd hPair hcode hcode bt bu bt bu
    _ _ hzero _ _ hinv2
  have hnested := HolE1.rel_cond hCond pcode tr _ _ hLeGuard _ _ hpospair _ _ hnegpair
  exact HolE1.rel_cond hCond pcode tr _ _ hEqGuard _ _ hzeroPair _ _ hnested

/-! ### Batch 16: `_MATCH` -/

/-- `_MATCH x f` is `COND (∃! y, f x y) (choose (f x)) (choose ⊥)` in the
encoding — the pattern-match compiler's row matcher. The alignment assembles
the already-aligned pieces: `rel_cond` for the head, `rel_ex1_fn` for the
existential-uniqueness guard, and `rel_choose_op` for both choose branches. -/
theorem rel_MATCH (hCond : Stmt.COND_CLAUSES) (a b : Set) {A B : Type}
    (ra : El a → A → Prop) (rb : El b → B → Prop)
    (ta : IsBiTotal ra) (tb : IsBiTotal rb) (ua : IsBiUnique ra) (ub : IsBiUnique rb) :
    RelFun ra (RelFun (RelFun ra (RelFun rb Iff)) rb)
      (dk__MATCH holSel a b)
      (fun x f => @ite B (∃ y, f x y ∧ ∀ z, f x z → z = y) (Classical.propDecidable _)
        (tb.fwd (holSel b (fun y => f x (tb.fwd y))))
        (tb.fwd (holSel b (fun _ => False)))) := by
  intro x x' hx f f' hf
  unfold dk__MATCH
  refine HolE1.rel_cond hCond b rb _ _ ?_ _ _ ?_ _ _ ?_
  · exact rel_ex1_fn tb ub _ _ (fun y y' hy => hf x x' hx y y' hy)
  · exact rel_choose_op b tb _ _ (fun y y' hy => hf x x' hx y y' hy)
  · exact rel_choose_op b tb _ _ (fun y y' hy => Iff.rfl)

/-- `_UNGUARDED_PATTERN p q` is definitionally `p ∧ q` — the alignment is the
parametricity `and` composition with the native `and` as target. -/
theorem rel_UNGUARDED_PATTERN :
    RelFun Iff (RelFun Iff Iff) dk__UNGUARDED_PATTERN (fun p q => p ∧ q) := by
  intro p p' hp q q' hq
  unfold dk__UNGUARDED_PATTERN
  exact rel_and_fn _ _ hp _ _ hq

/-- `_GUARDED_PATTERN p q r` is definitionally `p ∧ (q ∧ r)`. -/
theorem rel_GUARDED_PATTERN :
    RelFun Iff (RelFun Iff (RelFun Iff Iff)) dk__GUARDED_PATTERN
      (fun p q r => p ∧ (q ∧ r)) := by
  intro p p' hp q q' hq r r' hr
  unfold dk__GUARDED_PATTERN
  exact rel_and_fn _ _ hp _ _ (rel_and_fn _ _ hq _ _ hr)

/-- `_SEQPATTERN p q x` is `COND (∃ y, p x y) (p x) (q x)` over the arrow
typecode — the alignment is the `rel_cond` assembly with `rel_ex_fn` for the
guard. -/
theorem rel_SEQPATTERN (hCond : Stmt.COND_CLAUSES) (a b : Set) {A B : Type}
    (ra : El a → A → Prop) (rb : El b → B → Prop)
    (tb : IsBiTotal rb) :
    RelFun (RelFun ra (RelFun rb Iff))
      (RelFun (RelFun ra (RelFun rb Iff)) (RelFun ra (RelFun rb Iff)))
      (dk__SEQPATTERN holSel a b)
      (fun p q x => @ite (B → Prop) (∃ y, p x y) (Classical.propDecidable _) (p x) (q x)) := by
  intro p p' hp q q' hq x x' hx
  unfold dk__SEQPATTERN
  refine HolE1.rel_cond hCond (Polyproof.HolInhabited.arrow b Polyproof.HolInhabited.bool) (RelFun rb Iff) _ _ ?_ _ _ ?_ _ _ ?_
  · exact rel_ex_fn tb _ _ (fun y y' hy => hp x x' hx y y' hy)
  · exact hp x x' hx
  · exact hq x x' hx

/-! ### Batch 15: admissible -/

/-- `admissible` is a pure-logic predicate over five types and four
relation/function arguments, with no selection or cut dependencies, so its
alignment is the parametricity composition through `rel_all_fn`, `rel_and_fn`,
`rel_imp_fn` and `rel_eq_fn`; the target is the same shape in native
`∀`/`∧`/`→`/`=`. -/
theorem rel_admissible (a b c d e : Set) {A B C D E : Type}
    {ra : El a → A → Prop} {rb : El b → B → Prop} {rc : El c → C → Prop}
    {rd : El d → D → Prop} {re : El e → E → Prop}
    (ta : IsBiTotal ra) (ua : IsBiUnique ra) (tb : IsBiTotal rb) (ub : IsBiUnique rb)
    (tc : IsBiTotal rc) (uc : IsBiUnique rc) (td : IsBiTotal rd) (ud : IsBiUnique rd)
    (te : IsBiTotal re) (ue : IsBiUnique re) :
    RelFun (RelFun rc (RelFun ra Iff))
      (RelFun (RelFun (RelFun rc rb) (RelFun re Iff))
        (RelFun (RelFun re ra)
          (RelFun (RelFun (RelFun rc rb) (RelFun re rd)) Iff)))
      (dk_admissible a b c d e)
      (fun r s f g => ∀ x y z,
        (s x z ∧ s y z ∧ ∀ w, r w (f z) → x w = y w) → g x z = g y z) := by
  intro r r' hr s s' hs f f' hf g g' hg
  have tcb : IsBiTotal (RelFun rc rb) := biTotal_relFun tc uc tb
  unfold dk_admissible
  refine rel_all_fn tcb _ _ ?_
  intro x x' hx
  refine rel_all_fn tcb _ _ ?_
  intro y y' hy
  refine rel_all_fn te _ _ ?_
  intro z z' hz
  refine rel_imp_fn _ _ ?_ _ _ ?_
  · refine rel_and_fn _ _ ?_ _ _ ?_
    · exact hs x x' hx z z' hz
    · refine rel_and_fn _ _ ?_ _ _ ?_
      · exact hs y y' hy z z' hz
      · refine rel_all_fn tc _ _ ?_
        intro w w' hw
        refine rel_imp_fn _ _ ?_ _ _ ?_
        · exact hr w w' hw _ _ (hf z z' hz)
        · exact rel_eq_fn ub _ _ (hx w w' hw) _ _ (hy w w' hw)
  · exact rel_eq_fn ud _ _ (hg x x' hx z z' hz) _ _ (hg y y' hy z z' hz)

/-! ### Batch 18: `tailadmissible` and `superadmissible` -/

/-- Native shape of HOL Light's `tailadmissible`, ported from the pure-logic
encoding in the HOL Light export and the corresponding admissibility rules in
Deducteam/lean-hollight.  The original HOL constant exists three auxiliary
functions and states their pointwise tail correctness conditions. -/
def TailadmissibleNative {A B C : Type}
    (R : A → A → Prop) (P0 : (A → B) → C → Prop) (z0 : C → A)
    (g0 : (A → B) → C → B) : Prop :=
  ∃ P : (A → B) → C → Prop, ∃ f : (A → B) → C → A, ∃ g : (A → B) → C → B,
    (∀ m z x, (P m z ∧ R x (f m z)) → R x (z0 z)) ∧
    (∀ m n z, (∀ x, R x (z0 z) → m x = n x) →
      (P m z = P n z) ∧ (f m z = f n z) ∧ (g m z = g n z)) ∧
    (∀ m z, P0 m z → g0 m z = @ite B (P m z) (Classical.propDecidable _) (m (f m z)) (g m z))

/-- `tailadmissible` is a triple-existential pure-logic predicate.  The proof
is a parametricity composition through the function-space bi-total relations of
its three types. -/
theorem rel_tailadmissible (hCond : Stmt.COND_CLAUSES) (a b c : Set) {A B C : Type}
    (ra : El a → A → Prop) (rb : El b → B → Prop) (rc : El c → C → Prop)
    (ta : IsBiTotal ra) (ua : IsBiUnique ra) (tb : IsBiTotal rb) (ub : IsBiUnique rb)
    (tc : IsBiTotal rc) (uc : IsBiUnique rc) :
    RelFun (RelFun ra (RelFun ra Iff))
      (RelFun (RelFun (RelFun ra rb) (RelFun rc Iff))
        (RelFun (RelFun rc ra)
          (RelFun (RelFun (RelFun ra rb) (RelFun rc rb)) Iff)))
      (dk_tailadmissible holSel a b c)
      (fun R P0 z0 g0 => TailadmissibleNative R P0 z0 g0) := by
  intro R R' hR P0 P0' hP0 z0 z0' hz0 g0 g0' hg0
  let tabT : IsBiTotal (RelFun ra rb) := biTotal_relFun ta ua tb
  let tabU : IsBiUnique (RelFun ra rb) := biUnique_relFun ta ub
  let tcIff : IsBiTotal (RelFun rc Iff) := biTotal_relFun tc uc biTotal_iff
  let tca : IsBiTotal (RelFun rc ra) := biTotal_relFun tc uc ta
  let tcb : IsBiTotal (RelFun rc rb) := biTotal_relFun tc uc tb
  let tP : IsBiTotal (RelFun (RelFun ra rb) (RelFun rc Iff)) :=
    biTotal_relFun tabT tabU tcIff
  let tf : IsBiTotal (RelFun (RelFun ra rb) (RelFun rc ra)) :=
    biTotal_relFun tabT tabU tca
  let tg : IsBiTotal (RelFun (RelFun ra rb) (RelFun rc rb)) :=
    biTotal_relFun tabT tabU tcb
  unfold dk_tailadmissible
  refine rel_ex_fn tP _ _ ?_
  intro P P' hP
  refine rel_ex_fn tf _ _ ?_
  intro f f' hf
  refine rel_ex_fn tg _ _ ?_
  intro g g' hg
  refine rel_and_fn _ _ ?_ _ _ (rel_and_fn _ _ ?_ _ _ ?_)
  · refine rel_all_fn tabT _ _ ?_
    intro m m' hm
    refine rel_all_fn tc _ _ ?_
    intro z z' hz
    refine rel_all_fn ta _ _ ?_
    intro x x' hx
    refine rel_imp_fn _ _ ?_ _ _ ?_
    · refine rel_and_fn _ _ ?_ _ _ ?_
      · exact hP m m' hm z z' hz
      · exact hR x x' hx _ _ (hf m m' hm z z' hz)
    · exact hR x x' hx _ _ (hz0 z z' hz)
  · refine rel_all_fn tabT _ _ ?_
    intro m m' hm
    refine rel_all_fn tabT _ _ ?_
    intro n n' hn
    refine rel_all_fn tc _ _ ?_
    intro z z' hz
    refine rel_imp_fn _ _ ?_ _ _ ?_
    · refine rel_all_fn ta _ _ ?_
      intro x x' hx
      refine rel_imp_fn _ _ ?_ _ _ ?_
      · exact hR x x' hx _ _ (hz0 z z' hz)
      · exact rel_eq_fn ub _ _ (hm x x' hx) _ _ (hn x x' hx)
    · refine rel_and_fn _ _ ?_ _ _ (rel_and_fn _ _ ?_ _ _ ?_)
      · exact rel_eq_fn biUnique_iff _ _ (hP m m' hm z z' hz) _ _ (hP n n' hn z z' hz)
      · exact rel_eq_fn ua _ _ (hf m m' hm z z' hz) _ _ (hf n n' hn z z' hz)
      · exact rel_eq_fn ub _ _ (hg m m' hm z z' hz) _ _ (hg n n' hn z z' hz)
  · refine rel_all_fn tabT _ _ ?_
    intro m m' hm
    refine rel_all_fn tc _ _ ?_
    intro z z' hz
    refine rel_imp_fn _ _ ?_ _ _ ?_
    · exact hP0 m m' hm z z' hz
    · exact rel_eq_fn ub _ _ (hg0 m m' hm z z' hz) _ _ (by
        refine HolE1.rel_cond hCond b rb _ _ (hP m m' hm z z' hz) _ _ ?_ _ _ ?_
        · exact hm _ _ (hf m m' hm z z' hz)
        · exact hg m m' hm z z' hz)

/-- `superadmissible` is the admissibility premise at the always-true
second-order relation implying `tailadmissible`. -/
theorem rel_superadmissible (hCond : Stmt.COND_CLAUSES) (a b c : Set) {A B C : Type}
    (ra : El a → A → Prop) (rb : El b → B → Prop) (rc : El c → C → Prop)
    (ta : IsBiTotal ra) (ua : IsBiUnique ra) (tb : IsBiTotal rb) (ub : IsBiUnique rb)
    (tc : IsBiTotal rc) (uc : IsBiUnique rc) :
    RelFun (RelFun ra (RelFun ra Iff))
      (RelFun (RelFun (RelFun ra rb) (RelFun rc Iff))
        (RelFun (RelFun rc ra)
          (RelFun (RelFun (RelFun ra rb) (RelFun rc rb)) Iff)))
      (dk_superadmissible holSel a b c)
      (fun R P0 z0 g0 =>
        (∀ x y z, ((fun _ _ => True) x z ∧ (fun _ _ => True) y z ∧
          ∀ w, R w (z0 z) → x w = y w) → P0 x z = P0 y z) →
        TailadmissibleNative R P0 z0 g0) := by
  intro R R' hR P0 P0' hP0 z0 z0' hz0 g0 g0' hg0
  unfold dk_superadmissible
  refine rel_imp_fn _ _ ?_ _ _ ?_
  · have htop : RelFun (RelFun ra rb) (RelFun rc Iff)
        (fun _ _ => Polyproof.HolLight.top) (fun _ _ => True) := by
      intro x x' hx z z' hz
      exact Iff.rfl
    exact rel_admissible a b a Polyproof.HolInhabited.bool c
      ta ua tb ub ta ua biTotal_iff biUnique_iff tc uc
      R R' hR _ _ htop z0 z0' hz0 P0 P0' hP0
  · exact rel_tailadmissible hCond a b c ra rb rc ta ua tb ub tc uc R R' hR P0 P0' hP0 z0 z0' hz0 g0 g0' hg0


/-! ### Batch 23: `recspace`, the Z-encoding, `tybit0`/`tybit1`, and `iterato`

Provenance, per aligned family:

- `recspace` + `BOTTOM`/`CONSTR`/`MK_REC_INJ`/`DEST_REC_INJ`: ported from HOL
  Light `ind_types.ml` at commit 3170739521d8, `new_basic_type_definition
  "recspace"` (lines 166-218) — the encoded `dk__mk_rec`/`dk__dest_rec` are
  the `HolInhabited` `abs`/`rep` of the `ZRECSPACE` subtype.
- `ZRECSPACE`/`ZBOT`/`ZCONSTR` and `INJN`/`INJA`/`INJF`/`INJP`/
  `NUMFST`/`NUMSND`/`NUMLEFT`/`NUMRIGHT`/`NUMPAIR`/`NUMSUM`: ported from HOL
  Light `ind_types.ml` lines 220-392 (the Z-encoding and injection helpers).
- `tybit0`/`tybit1` + `mktybit0`/`mktybit1`: ported from HOL Light `cart.ml`
  lines 73-107 (`tybit0 = mk_tybit0((A,A)finite_sum)`, `tybit1 =
  mk_tybit1(((A,A)finite_sum,1)finite_sum)`) with the copy-type inverse
  following Deducteam/lean-hollight `HOLLight/mapping.lean` lines 1847-1891
  and 5480-5605 (`CopyType`, `cp_mk`/`cp_dest`/`cp_pred`).
- `iterato`: HOL Light `iterate.ml` lines 896-964, as a pure selection
  transport, the same policy as batch 21's `ITSET` and batch 22's
  `list_of_set`.

The relational transport theorems (`rel_*`, `*Equiv`) are new: searched HOL
Light `ind_types.ml`/`cart.ml`/`iterate.ml`, Deducteam/lean-hollight
`HOLLight/mapping.lean`, and Deducteam/coq-hol-light (no relational-transfer
proof of these constants exists in any of them; the sources only fix the
ported definitions' shapes). -/

/-! #### The `recspace` carrier and predicate -/

/-- Carrier equivalence `num → a → Prop ≃ Nat → A → Prop`. -/
private noncomputable def recPredEquiv (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    (El (dk_num holSel holSel_valid c1) → El a → Prop) ≃ (Nat → A → Prop) :=
  Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
    (Equiv.arrowCongr e (Equiv.refl Prop))

/-- The `ZRECSPACE` predicate pulled back along the carrier equivalence.  The
encoded `recspace` subtype predicate `dk_residua_typedef_1108599_pred` is
definitionally `dk_ZRECSPACE`, so the transport needs no closure reasoning
about the inductive predicate itself. -/
private noncomputable abbrev ZrecspaceNat (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) (f : Nat → A → Prop) : Prop :=
  dk_ZRECSPACE holSel holSel_valid c1 a
    ((recPredEquiv c1 hInd hNotSuc hSucInj a e).symm f)

/-- `recspace A` is the `ZRECSPACE` subtype with the carrier transported. -/
noncomputable def recspaceEquiv (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    El (dk_recspace holSel holSel_valid c2 a) ≃
      Subtype (ZrecspaceNat (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a e) :=
  Equiv.subtypeEquiv (recPredEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a e)
    (fun x => Iff.of_eq (congrArg (dk_ZRECSPACE holSel holSel_valid (Premise.lift_2_1 c2) a)
      ((recPredEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a e).symm_apply_apply x).symm))

/-- `ZRECSPACE` transfers pointwise: carrier-related predicates satisfy the
same property, by function extensionality and propositional extensionality. -/
theorem rel_ZRECSPACE (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel e) Iff)) Iff
      (dk_ZRECSPACE holSel holSel_valid c1 a)
      (ZrecspaceNat c1 hInd hNotSuc hSucInj a e) := by
  intro x z' hx
  have hx' : x = (recPredEquiv c1 hInd hNotSuc hSucInj a e).symm z' := by
    funext n b
    exact propext (hx n (HolE1.numEquiv c1 hInd hNotSuc hSucInj n) rfl b (e b) rfl)
  subst hx'
  rfl

/-! #### The Z-encoding constructor and injector constants -/

/-- `ZBOT` with the carrier pulled back. -/
theorem rel_ZBOT (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel e) Iff)
      (dk_ZBOT holSel holSel_valid c1 a)
      (fun n' b' => dk_ZBOT holSel holSel_valid c1 a
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n') (e.symm b')) := by
  intro n n' hn b b' hb
  have hnf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) n = n' := hn
  have hbf : e b = b' := hb
  have e1 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n' = n := by
    rw [← hnf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply n
  have e2 : e.symm b' = b := by
    rw [← hbf]; exact e.symm_apply_apply b
  dsimp only
  rw [e1, e2]

/-- `ZCONSTR` with the carrier pulled back, including the recursive branch. -/
theorem rel_ZCONSTR (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel e)
        (RelFun (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
            (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
              (RelFun (EquivRel e) Iff)))
          (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
            (RelFun (EquivRel e) Iff))))
      (dk_ZCONSTR holSel holSel_valid c1 a)
      (fun c' i' r' n' b' => dk_ZCONSTR holSel holSel_valid c1 a
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm c') (e.symm i')
        ((Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
            (Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
              (Equiv.arrowCongr e (Equiv.refl Prop)))).symm r')
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n') (e.symm b')) := by
  intro c c' hc i i' hi r r' hr n n' hn b b' hb
  have hcf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) c = c' := hc
  have hif : e i = i' := hi
  have hnf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) n = n' := hn
  have hbf : e b = b' := hb
  have e1 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm c' = c := by
    rw [← hcf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply c
  have e2 : e.symm i' = i := by
    rw [← hif]; exact e.symm_apply_apply i
  have e4 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n' = n := by
    rw [← hnf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply n
  have e5 : e.symm b' = b := by
    rw [← hbf]; exact e.symm_apply_apply b
  have e3 : r = (Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
      (Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
        (Equiv.arrowCongr e (Equiv.refl Prop)))).symm r' := by
    funext m k w
    show r m k w = r' ((HolE1.numEquiv c1 hInd hNotSuc hSucInj) m)
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj) k) (e w)
    exact propext (hr m (HolE1.numEquiv c1 hInd hNotSuc hSucInj m) rfl
      k (HolE1.numEquiv c1 hInd hNotSuc hSucInj k) rfl w (e w) rfl)
  dsimp only
  rw [e1, e2, e3, e4, e5]

/-- `INJN` with both num indexes pulled back. -/
theorem rel_INJN (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
        (RelFun (EquivRel e) Iff))
      (dk_INJN holSel holSel_valid c1 a)
      (fun m' k' b' => dk_INJN holSel holSel_valid c1 a
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm m')
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm k') (e.symm b')) := by
  intro m m' hm k k' hk b b' hb
  have hmf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) m = m' := hm
  have hkf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) k = k' := hk
  have hbf : e b = b' := hb
  have e1 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm m' = m := by
    rw [← hmf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply m
  have e2 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm k' = k := by
    rw [← hkf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply k
  have e3 : e.symm b' = b := by
    rw [← hbf]; exact e.symm_apply_apply b
  dsimp only
  rw [e1, e2, e3]

/-- `INJA` with the element and index pulled back. -/
theorem rel_INJA (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (EquivRel e)
      (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
        (RelFun (EquivRel e) Iff))
      (dk_INJA holSel holSel_valid c1 a)
      (fun i' k' b' => dk_INJA holSel holSel_valid c1 a (e.symm i')
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm k') (e.symm b')) := by
  intro i i' hi k k' hk b b' hb
  have hif : e i = i' := hi
  have hkf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) k = k' := hk
  have hbf : e b = b' := hb
  have e1 : e.symm i' = i := by
    rw [← hif]; exact e.symm_apply_apply i
  have e2 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm k' = k := by
    rw [← hkf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply k
  have e3 : e.symm b' = b := by
    rw [← hbf]; exact e.symm_apply_apply b
  dsimp only
  rw [e1, e2, e3]

/-- `INJF` with the branching function pulled back. -/
theorem rel_INJF (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
        (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
          (RelFun (EquivRel e) Iff)))
      (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
        (RelFun (EquivRel e) Iff))
      (dk_INJF holSel holSel_valid c1 a)
      (fun f' n' b' => dk_INJF holSel holSel_valid c1 a
        ((Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
            (Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
              (Equiv.arrowCongr e (Equiv.refl Prop)))).symm f')
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n') (e.symm b')) := by
  intro f f' hf n n' hn b b' hb
  have e1 : f = (Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
      (Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
        (Equiv.arrowCongr e (Equiv.refl Prop)))).symm f' := by
    funext m k w
    show f m k w = f' ((HolE1.numEquiv c1 hInd hNotSuc hSucInj) m)
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj) k) (e w)
    exact propext (hf m (HolE1.numEquiv c1 hInd hNotSuc hSucInj m) rfl
      k (HolE1.numEquiv c1 hInd hNotSuc hSucInj k) rfl w (e w) rfl)
  have hnf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) n = n' := hn
  have hbf : e b = b' := hb
  have e2 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n' = n := by
    rw [← hnf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply n
  have e3 : e.symm b' = b := by
    rw [← hbf]; exact e.symm_apply_apply b
  dsimp only
  rw [e1, e2, e3]

/-- `INJP` with both branches pulled back. -/
theorem rel_INJP (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
        (RelFun (EquivRel e) Iff))
      (RelFun (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
          (RelFun (EquivRel e) Iff))
        (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
          (RelFun (EquivRel e) Iff)))
      (dk_INJP holSel holSel_valid c1 a)
      (fun f' g' n' b' => dk_INJP holSel holSel_valid c1 a
        ((Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
            (Equiv.arrowCongr e (Equiv.refl Prop))).symm f')
        ((Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
            (Equiv.arrowCongr e (Equiv.refl Prop))).symm g')
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n') (e.symm b')) := by
  intro f f' hf g g' hg n n' hn b b' hb
  have e1 : f = (Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
      (Equiv.arrowCongr e (Equiv.refl Prop))).symm f' := by
    funext m w
    show f m w = f' ((HolE1.numEquiv c1 hInd hNotSuc hSucInj) m) (e w)
    exact propext (hf m (HolE1.numEquiv c1 hInd hNotSuc hSucInj m) rfl w (e w) rfl)
  have e2 : g = (Equiv.arrowCongr (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
      (Equiv.arrowCongr e (Equiv.refl Prop))).symm g' := by
    funext m w
    show g m w = g' ((HolE1.numEquiv c1 hInd hNotSuc hSucInj) m) (e w)
    exact propext (hg m (HolE1.numEquiv c1 hInd hNotSuc hSucInj m) rfl w (e w) rfl)
  have hnf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) n = n' := hn
  have hbf : e b = b' := hb
  have e3 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n' = n := by
    rw [← hnf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply n
  have e4 : e.symm b' = b := by
    rw [← hbf]; exact e.symm_apply_apply b
  dsimp only
  rw [e1, e2, e3, e4]

/-! #### The pairing and summing helpers -/

/-- `NUMFST` transports its argument through the num equivalence. -/
theorem rel_NUMFST (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (dk_NUMFST holSel holSel_valid c1)
      (fun n' => (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
        (dk_NUMFST holSel holSel_valid c1
          ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n'))) := by
  intro n n' hn
  have hnf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) n = n' := hn
  have e1 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n' = n := by
    rw [← hnf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply n
  dsimp only
  rw [e1]
  rfl

/-- `NUMSND` transports its argument through the num equivalence. -/
theorem rel_NUMSND (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (dk_NUMSND holSel holSel_valid c1)
      (fun n' => (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
        (dk_NUMSND holSel holSel_valid c1
          ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n'))) := by
  intro n n' hn
  have hnf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) n = n' := hn
  have e1 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n' = n := by
    rw [← hnf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply n
  dsimp only
  rw [e1]
  rfl

/-- `NUMLEFT` transports its argument through the num equivalence. -/
theorem rel_NUMLEFT (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)) Iff
      (dk_NUMLEFT holSel holSel_valid c1)
      (fun n' => dk_NUMLEFT holSel holSel_valid c1
        ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n')) := by
  intro n n' hn
  have hnf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) n = n' := hn
  have e1 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n' = n := by
    rw [← hnf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply n
  dsimp only
  rw [e1]

/-- `NUMRIGHT` transports its argument through the num equivalence. -/
theorem rel_NUMRIGHT (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (dk_NUMRIGHT holSel holSel_valid c1)
      (fun n' => (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
        (dk_NUMRIGHT holSel holSel_valid c1
          ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n'))) := by
  intro n n' hn
  have hnf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) n = n' := hn
  have e1 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm n' = n := by
    rw [← hnf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply n
  dsimp only
  rw [e1]
  rfl

/-- `NUMPAIR` transports both arguments; the pairing arithmetic itself is
opaque here and lands on the native conjugate. -/
theorem rel_NUMPAIR (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
        (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)))
      (dk_NUMPAIR holSel holSel_valid c1)
      (fun x' y' => (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
        (dk_NUMPAIR holSel holSel_valid c1
          ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm x')
          ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm y'))) := by
  intro x x' hx y y' hy
  have hxf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) x = x' := hx
  have hyf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) y = y' := hy
  have e1 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm x' = x := by
    rw [← hxf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply x
  have e2 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm y' = y := by
    rw [← hyf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply y
  dsimp only
  rw [e1, e2]
  rfl

/-- `NUMSUM` transports its num argument; the `b` condition is an `Iff`-related
`Prop`, so it moves by propositional extensionality without unfolding `COND`. -/
theorem rel_NUMSUM (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    RelFun Iff (RelFun (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj))
      (EquivRel (HolE1.numEquiv c1 hInd hNotSuc hSucInj)))
      (dk_NUMSUM holSel holSel_valid c1)
      (fun b x' => (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
        (dk_NUMSUM holSel holSel_valid c1 b
          ((HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm x'))) := by
  intro b b' hb x x' hx
  have hxf : (HolE1.numEquiv c1 hInd hNotSuc hSucInj) x = x' := hx
  have e1 : (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm x' = x := by
    rw [← hxf]; exact (HolE1.numEquiv c1 hInd hNotSuc hSucInj).symm_apply_apply x
  dsimp only
  rw [e1]
  exact congrArg (fun c => (HolE1.numEquiv c1 hInd hNotSuc hSucInj)
    (dk_NUMSUM holSel holSel_valid c1 c x)) (propext hb)

/-! #### The recspace constructors -/

/-- `_mk_rec` is the choose-based partial inverse of the recspace subtype, the
same typedef shape as `mk_finite_sum` but over the transported predicate
carrier. -/
theorem rel__mk_rec (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
      (RelFun (EquivRel e) Iff))
      (EquivRel (recspaceEquiv c2 hInd hNotSuc hSucInj a e))
      (dk__mk_rec holSel holSel_valid c2 a)
      (fun y => (biTotal_of_equiv (recspaceEquiv c2 hInd hNotSuc hSucInj a e)).fwd
        (holSel (dk_recspace holSel holSel_valid c2 a)
          (fun w => ((biTotal_of_equiv (recspaceEquiv c2 hInd hNotSuc hSucInj a e)).fwd w).val = y))) := by
  intro x y hx
  have hx' : x = (recPredEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a e).symm y := by
    funext n b
    exact propext (hx n (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj n) rfl
      b (e b) rfl)
  unfold dk__mk_rec Polyproof.HolInhabited.abs
  refine rel_choose_op (dk_recspace holSel holSel_valid c2 a)
    (biTotal_of_equiv (recspaceEquiv c2 hInd hNotSuc hSucInj a e))
    _ (fun w' => w'.val = y) ?_
  intro w w' hw
  show (Subtype.val w = x) ↔ (Subtype.val w' = y)
  have hval : Subtype.val w' =
      (recPredEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a e) (Subtype.val w) := by
    have hw' : (recspaceEquiv c2 hInd hNotSuc hSucInj a e) w = w' := hw
    rw [← hw']
    rfl
  have hxval : (recPredEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a e) x = y := by
    rw [hx']
    exact (recPredEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a e).apply_symm_apply y
  rw [hval, ← hxval]
  exact ((recPredEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj a e).injective.eq_iff).symm

/-- `_dest_rec` is the subtype projection on the transported predicate. -/
theorem rel__dest_rec (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (EquivRel (recspaceEquiv c2 hInd hNotSuc hSucInj a e))
      (RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
        (RelFun (EquivRel e) Iff))
      (dk__dest_rec holSel holSel_valid c2 a)
      (fun w' => w'.val) := by
  intro w w' hw
  have hw' : (recspaceEquiv c2 hInd hNotSuc hSucInj a e) w = w' := hw
  subst hw'
  intro n n' hn b b' hb
  have hnf : (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj) n = n' := hn
  have hbf : e b = b' := hb
  have e1 : (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj).symm n' = n := by
    rw [← hnf]
    exact (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj).symm_apply_apply n
  have e2 : e.symm b' = b := by
    rw [← hbf]
    exact e.symm_apply_apply b
  show dk__dest_rec holSel holSel_valid c2 a w n b ↔
    dk__dest_rec holSel holSel_valid c2 a w
      ((HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj).symm n') (e.symm b')
  rw [e1, e2]

/-- `BOTTOM` transfers through the recspace equivalence. -/
theorem rel_BOTTOM (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    EquivRel (recspaceEquiv c2 hInd hNotSuc hSucInj a e)
      (dk_BOTTOM holSel holSel_valid c2 a)
      ((biTotal_of_equiv (recspaceEquiv c2 hInd hNotSuc hSucInj a e)).fwd
        (dk_BOTTOM holSel holSel_valid c2 a)) :=
  (biTotal_of_equiv (recspaceEquiv c2 hInd hNotSuc hSucInj a e)).rel_fwd _

/-- `CONSTR` with the label, tag, and recursive branch pulled back. -/
theorem rel_CONSTR (c2 : Premise.Cut_2)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
      (RelFun (EquivRel e)
        (RelFun (RelFun (EquivRel (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj))
            (EquivRel (recspaceEquiv c2 hInd hNotSuc hSucInj a e)))
          (EquivRel (recspaceEquiv c2 hInd hNotSuc hSucInj a e))))
      (dk_CONSTR holSel holSel_valid c2 a)
      (fun c' i' r' => (biTotal_of_equiv (recspaceEquiv c2 hInd hNotSuc hSucInj a e)).fwd
        (dk_CONSTR holSel holSel_valid c2 a
          ((HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj).symm c') (e.symm i')
          ((Equiv.arrowCongr (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)
              (recspaceEquiv c2 hInd hNotSuc hSucInj a e)).symm r'))) := by
  intro c c' hc i i' hi r r' hr
  have hcf : (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj) c = c' := hc
  have hif : e i = i' := hi
  have e1 : (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj).symm c' = c := by
    rw [← hcf]
    exact (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj).symm_apply_apply c
  have e2 : e.symm i' = i := by
    rw [← hif]
    exact e.symm_apply_apply i
  have e3 : r = (Equiv.arrowCongr (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj)
      (recspaceEquiv c2 hInd hNotSuc hSucInj a e)).symm r' := by
    funext m
    have h : (recspaceEquiv c2 hInd hNotSuc hSucInj a e) (r m) =
        r' ((HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj) m) :=
      hr m (HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj m) rfl
    show r m = (recspaceEquiv c2 hInd hNotSuc hSucInj a e).symm
        (r' ((HolE1.numEquiv (Premise.lift_2_1 c2) hInd hNotSuc hSucInj) m))
    rw [← h]
    exact ((recspaceEquiv c2 hInd hNotSuc hSucInj a e).symm_apply_apply (r m)).symm
  subst e1
  subst e2
  rw [e3]
  exact (biTotal_of_equiv (recspaceEquiv c2 hInd hNotSuc hSucInj a e)).rel_fwd _

/-! #### `tybit0` as a copy type of `finite_sum A A` -/

/-- Every `tybit0` element is `mktybit0` of some finite sum (surjection of the
constructor, from `tybit0_INDUCT`). -/
private theorem tybit0Surj (c3 : Premise.Cut_3) (hInd : Stmt.tybit0_INDUCT) (a : Set)
    (x : El (dk_tybit0 holSel holSel_valid c3 a)) :
    ∃ u : El (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a),
      x = dk_mktybit0 holSel holSel_valid c3 a u :=
  hInd holSel holSel_valid c3 a
    (fun y => ∃ u, y = dk_mktybit0 holSel holSel_valid c3 a u)
    (fun u => ⟨u, rfl⟩) x

/-- `mktybit0` is injective (no confusion, from `tybit0_RECURSION`). -/
private theorem tybit0Inj (c3 : Premise.Cut_3) (hRec : Stmt.tybit0_RECURSION) (a : Set)
    (u v : El (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)) :
    dk_mktybit0 holSel holSel_valid c3 a u = dk_mktybit0 holSel holSel_valid c3 a v → u = v := by
  intro h
  have ⟨f, hf⟩ := hRec holSel holSel_valid c3 a
    (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a) (fun u => u)
  exact (hf u).symm.trans ((congrArg f h).trans (hf v))

/-- Copy-type inverse of `tybit0`: the choice of the `finite_sum A A`
pre-image, transported across the constructor. -/
private noncomputable def tybit0CopyInv (c3 : Premise.Cut_3)
    (hInd : Stmt.tybit0_INDUCT) (hRec : Stmt.tybit0_RECURSION) (a : Set) :
    El (dk_tybit0 holSel holSel_valid c3 a) ≃
      El (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a) where
  toFun x := holSel (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
    (fun u => x = dk_mktybit0 holSel holSel_valid c3 a u)
  invFun := dk_mktybit0 holSel holSel_valid c3 a
  left_inv x := by
    have hx := tybit0Surj c3 hInd a x
    exact (holSel_valid (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
      (fun u => x = dk_mktybit0 holSel holSel_valid c3 a u) hx.choose hx.choose_spec).symm
  right_inv u := by
    have h := holSel_valid (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
      (fun v => dk_mktybit0 holSel holSel_valid c3 a u = dk_mktybit0 holSel holSel_valid c3 a v) u rfl
    exact tybit0Inj c3 hRec a _ _ h.symm

/-- `tybit0 A` aligned to the finite-sum index subtype: the copy inverse
composed with the `finite_sum` alignment. -/
noncomputable def tybit0Equiv (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (hInd0 : Stmt.tybit0_INDUCT) (hRec0 : Stmt.tybit0_RECURSION)
    (a : Set) {A : Type} (e : El a ≃ A) :
    El (dk_tybit0 holSel holSel_valid c3 a) ≃
      Subtype (fun n => FiniteImagePredNative
        (FiniteSumDimNative (Premise.lift_2_1 (Premise.lift_3_2 c3)) hInd hNotSuc hSucInj a a
          (EquivRel e) (EquivRel e)
          (biTotal_of_equiv e) (biUnique_of_equiv e)
          (biTotal_of_equiv e) (biUnique_of_equiv e)) n) :=
  (tybit0CopyInv c3 hInd0 hRec0 a).trans
    (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc
      hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e)

/-- `mktybit0` transfers through the copy inverse composed with the finite-sum
equivalence. -/
theorem rel_mktybit0 (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (hInd0 : Stmt.tybit0_INDUCT) (hRec0 : Stmt.tybit0_RECURSION)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (EquivRel (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules
      hUniv hInd hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e))
      (EquivRel (tybit0Equiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg hInd0 hRec0 a e))
      (dk_mktybit0 holSel holSel_valid c3 a)
      (fun z' => (tybit0Equiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg hInd0 hRec0 a e)
        (dk_mktybit0 holSel holSel_valid c3 a
          ((finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
            hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e).symm z'))) := by
  intro z z' hz
  have hzf : (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
      hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e) z = z' := hz
  have e1 : (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
      hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e).symm z' = z := by
    rw [← hzf]
    exact (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
      hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e).symm_apply_apply z
  subst e1
  rfl

/-! #### `tybit1` as a copy type of `finite_sum (finite_sum A A) 1` -/

/-- Every `tybit1` element is `mktybit1` of some nested finite sum. -/
private theorem tybit1Surj (c3 : Premise.Cut_3) (hInd : Stmt.tybit1_INDUCT) (a : Set)
    (x : El (dk_tybit1 holSel holSel_valid c3 a)) :
    ∃ u : El (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3)
        (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
        (dk_1 holSel holSel_valid (Premise.lift_3_1 c3))),
      x = dk_mktybit1 holSel holSel_valid c3 a u :=
  hInd holSel holSel_valid c3 a
    (fun y => ∃ u, y = dk_mktybit1 holSel holSel_valid c3 a u)
    (fun u => ⟨u, rfl⟩) x

/-- `mktybit1` is injective. -/
private theorem tybit1Inj (c3 : Premise.Cut_3) (hRec : Stmt.tybit1_RECURSION) (a : Set)
    (u v : El (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3)
        (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
        (dk_1 holSel holSel_valid (Premise.lift_3_1 c3)))) :
    dk_mktybit1 holSel holSel_valid c3 a u = dk_mktybit1 holSel holSel_valid c3 a v → u = v := by
  intro h
  have ⟨f, hf⟩ := hRec holSel holSel_valid c3 a
    (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3)
      (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
      (dk_1 holSel holSel_valid (Premise.lift_3_1 c3))) (fun u => u)
  exact (hf u).symm.trans ((congrArg f h).trans (hf v))

/-- Copy-type inverse of `tybit1` over the nested finite sum. -/
private noncomputable def tybit1CopyInv (c3 : Premise.Cut_3)
    (hInd : Stmt.tybit1_INDUCT) (hRec : Stmt.tybit1_RECURSION) (a : Set) :
    El (dk_tybit1 holSel holSel_valid c3 a) ≃
      El (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3)
        (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
        (dk_1 holSel holSel_valid (Premise.lift_3_1 c3))) where
  toFun x := holSel (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3)
    (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
    (dk_1 holSel holSel_valid (Premise.lift_3_1 c3)))
    (fun u => x = dk_mktybit1 holSel holSel_valid c3 a u)
  invFun := dk_mktybit1 holSel holSel_valid c3 a
  left_inv x := by
    have hx := tybit1Surj c3 hInd a x
    exact (holSel_valid (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3)
      (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
      (dk_1 holSel holSel_valid (Premise.lift_3_1 c3)))
      (fun u => x = dk_mktybit1 holSel holSel_valid c3 a u) hx.choose hx.choose_spec).symm
  right_inv u := by
    have h := holSel_valid (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3)
      (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
      (dk_1 holSel holSel_valid (Premise.lift_3_1 c3)))
      (fun v => dk_mktybit1 holSel holSel_valid c3 a u = dk_mktybit1 holSel holSel_valid c3 a v) u rfl
    exact tybit1Inj c3 hRec a _ _ h.symm

/-- `tybit1 A` aligned to the nested finite-sum index subtype. -/
noncomputable def tybit1Equiv (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (hInd1 : Stmt.tybit1_INDUCT) (hRec1 : Stmt.tybit1_RECURSION) (hOne : Stmt.one_INDUCT)
    (a : Set) {A : Type} (e : El a ≃ A) :
    El (dk_tybit1 holSel holSel_valid c3 a) ≃
      Subtype (fun n => FiniteImagePredNative
        (FiniteSumDimNative (Premise.lift_2_1 (Premise.lift_3_2 c3)) hInd hNotSuc hSucInj
          (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
          (dk_1 holSel holSel_valid (Premise.lift_3_1 c3))
          (EquivRel (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules
            hUniv hInd hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e))
          (EquivRel (unitEquiv (Premise.lift_3_1 c3) hOne))
          (biTotal_of_equiv (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF
            hRules hUniv hInd hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e))
          (biUnique_of_equiv (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF
            hRules hUniv hInd hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e))
          (biTotal_of_equiv (unitEquiv (Premise.lift_3_1 c3) hOne))
          (biUnique_of_equiv (unitEquiv (Premise.lift_3_1 c3) hOne))) n) :=
  (tybit1CopyInv c3 hInd1 hRec1 a).trans
    (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc
      hSucInj hCard hCond hAdd hBit1Thm hLe hSeg
      (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
      (dk_1 holSel holSel_valid (Premise.lift_3_1 c3))
      (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
        hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e)
      (unitEquiv (Premise.lift_3_1 c3) hOne))

/-- `mktybit1` transfers through the copy inverse composed with the nested
finite-sum equivalence. -/
theorem rel_mktybit1 (c3 : Premise.Cut_3)
    (hIn : Stmt.IN) (hEmpty : Stmt.NOT_IN_EMPTY) (hInsert : Stmt.IN_INSERT)
    (hIndF : Stmt.FINITE_INDUCT) (hRules : Stmt.FINITE_RULES) (hUniv : Stmt.IN_UNIV)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hCard : Stmt.CARD) (hCond : Stmt.COND_CLAUSES)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    (hLe : Stmt.LE) (hSeg : Stmt.IN_NUMSEG)
    (hInd1 : Stmt.tybit1_INDUCT) (hRec1 : Stmt.tybit1_RECURSION) (hOne : Stmt.one_INDUCT)
    (a : Set) {A : Type} (e : El a ≃ A) :
    RelFun (EquivRel (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules
      hUniv hInd hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg
      (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
      (dk_1 holSel holSel_valid (Premise.lift_3_1 c3))
      (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
        hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e)
      (unitEquiv (Premise.lift_3_1 c3) hOne)))
      (EquivRel (tybit1Equiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg hInd1 hRec1 hOne a e))
      (dk_mktybit1 holSel holSel_valid c3 a)
      (fun z' => (tybit1Equiv c3 hIn hEmpty hInsert hIndF hRules hUniv hInd hNotSuc hSucInj
        hCard hCond hAdd hBit1Thm hLe hSeg hInd1 hRec1 hOne a e)
        (dk_mktybit1 holSel holSel_valid c3 a
          ((finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
            hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg
            (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
            (dk_1 holSel holSel_valid (Premise.lift_3_1 c3))
            (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
              hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e)
            (unitEquiv (Premise.lift_3_1 c3) hOne)).symm z'))) := by
  intro z z' hz
  have hzf : (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
      hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg
      (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
      (dk_1 holSel holSel_valid (Premise.lift_3_1 c3))
      (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
        hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e)
      (unitEquiv (Premise.lift_3_1 c3) hOne)) z = z' := hz
  have e1 : (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
      hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg
      (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
      (dk_1 holSel holSel_valid (Premise.lift_3_1 c3))
      (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
        hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e)
      (unitEquiv (Premise.lift_3_1 c3) hOne)).symm z' = z := by
    rw [← hzf]
    exact (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
      hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg
      (dk_finite_sum holSel holSel_valid (Premise.lift_3_2 c3) a a)
      (dk_1 holSel holSel_valid (Premise.lift_3_1 c3))
      (finiteSumIndexEquiv (Premise.lift_3_2 c3) hIn hEmpty hInsert hIndF hRules hUniv hInd
        hNotSuc hSucInj hCard hCond hAdd hBit1Thm hLe hSeg a a e e)
      (unitEquiv (Premise.lift_3_1 c3) hOne)).symm_apply_apply z
  subst e1
  rfl
section Batch24

/-! #### Batch 24: `int_gcd`/`int_lcm`, `ALLPAIRS`, `FINREC` (`MAP2` refused)

Provenance (per family, drift-round rule 7):
* `int_gcd`/`int_lcm` (rows INT_LCM, int_lcm, INT_LCM_DIVIDES, INT_LCM_POS,
  INT_MUL_LCM_GCD, INT_DIVIDES_LCM_GCD): definitions ported from HOL Light
  `HOL/int.ml` (INT_GCD_EXISTS_POS at :1960, `int_gcd` via new_specification
  at :1976-1977, `int_lcm` definition at :1979-1980). Target constants follow
  Deducteam/coq-hol-light `mappings.v:863,885` (`int_gcd ↦ Z.gcd`,
  `int_lcm ↦ Z.lcm`; Mathlib `Int.gcd`/`Int.lcm` here). The relational
  transports and the elimination of `int_gcd`'s internal choice specification
  are new: searched HOL Light `int.ml`, Deducteam/lean-hollight
  `HOLLight/mapping.lean`, and Deducteam/coq-hol-light (`mappings.v`,
  `theorems.v`); none contains a relational transfer for these constants.
* `ALLPAIRS` (rows ALLPAIRS, _EQ, _MAP, _MEM, _SYM): recursive definition from
  HOL Light `HOL/lists.ml:132-134`; coq-hol-light keeps it uninterpreted
  (`theorems.v:572,630-633`). The native target (nested membership-forall)
  and the transport are new (searched as above).
* `MAP2` (rows MAP2, MAP2_DEF, LENGTH_MAP2, EL_MAP2): refused, not
  transportable. Definition from HOL Light `HOL/lists.ml:94-101`; `dk_TL`
  below it is `choose`-defined with a spec that only constrains `CONS`, so
  `dk_TL dk_NIL` is an arbitrary choice value, and `dk_MAP2` recurses on the
  first list (`MAP2 f (CONS x xs) l = CONS (f x (HD l)) (MAP2 f xs (TL l))`),
  so `MAP2 f (x::xs) []` yields a first-list-length list of junk
  `f x (HD [])` values — no pure native `List` function satisfies the
  transport. The drafted `rel_map2` section was removed before compiling;
  searched HOL Light `lists.ml`, Deducteam/lean-hollight and
  coq-hol-light for an existing target: none (all keep `MAP2` uninterpreted).
* `FINREC` (rows FINREC, _1_LEMMA, _EXISTS_LEMMA, _SUC_LEMMA,
  _UNIQUE_LEMMA): recursive definition from HOL Light `HOL/sets.ml:1800+`
  (FINREC :1800, FINREC_1_LEMMA :1807, FINREC_SUC_LEMMA :1812,
  FINREC_UNIQUE_LEMMA :1843). The native target (delete-based list folding
  recursion over membership predicates) and the transport are new (searched
  as above). -/

/-! ##### `int_gcd`: eliminating the internal choice specification -/

/-- Every `dk_int_gcd` value satisfies the Bezout specification of the hidden
`choice` inside the ported definition: nonneg, divides both components, and a
Bezout combination exists. -/
private theorem intGcdSpec (c : Premise.Cut_5) (hFst : Stmt.FST) (hSnd : Stmt.SND)
    (hGcdPos : Stmt.INT_GCD_EXISTS_POS) (a b : El (dk_int holSel holSel_valid c)) :
    ∃ x y : El (dk_int holSel holSel_valid c),
      dk_int_le holSel holSel_valid c
        (dk_int_of_num holSel holSel_valid c
          (dk_NUMERAL holSel holSel_valid (Premise.lift_5_1 c)
            (dk__0 holSel holSel_valid (Premise.lift_5_1 c))))
        (dk_int_gcd holSel holSel_valid c
          (dk_pair holSel holSel_valid (Premise.lift_5_1 c)
            (dk_int holSel holSel_valid c) (dk_int holSel holSel_valid c) a b))
      ∧ dk_int_divides holSel holSel_valid c
          (dk_int_gcd holSel holSel_valid c
            (dk_pair holSel holSel_valid (Premise.lift_5_1 c)
              (dk_int holSel holSel_valid c) (dk_int holSel holSel_valid c) a b)) a
      ∧ dk_int_divides holSel holSel_valid c
          (dk_int_gcd holSel holSel_valid c
            (dk_pair holSel holSel_valid (Premise.lift_5_1 c)
              (dk_int holSel holSel_valid c) (dk_int holSel holSel_valid c) a b)) b
      ∧ dk_int_gcd holSel holSel_valid c
          (dk_pair holSel holSel_valid (Premise.lift_5_1 c)
            (dk_int holSel holSel_valid c) (dk_int holSel holSel_valid c) a b)
        = dk_int_add holSel holSel_valid c
            (dk_int_mul holSel holSel_valid c a x)
            (dk_int_mul holSel holSel_valid c b y) := by
  let c1 := Premise.lift_5_1 c
  let ic := dk_int holSel holSel_valid c
  let pin := dk_prod holSel holSel_valid c1 ic ic
  let pnum := dk_num holSel holSel_valid c1
  let p7 := dk_prod holSel holSel_valid c1 pnum
        (dk_prod holSel holSel_valid c1 pnum
        (dk_prod holSel holSel_valid c1 pnum
        (dk_prod holSel holSel_valid c1 pnum
        (dk_prod holSel holSel_valid c1 pnum
        (dk_prod holSel holSel_valid c1 pnum pnum)))))
  let S := Polyproof.HolInhabited.arrow p7
        (Polyproof.HolInhabited.arrow pin ic)
  let z0 := dk_int_of_num holSel holSel_valid c
        (dk_NUMERAL holSel holSel_valid c1 (dk__0 holSel holSel_valid c1))
  let prop (u w z : El ic) : Prop :=
    dk_int_le holSel holSel_valid c z0 z
      ∧ dk_int_divides holSel holSel_valid c z u
      ∧ dk_int_divides holSel holSel_valid c z w
      ∧ ∃ x y : El ic, z = dk_int_add holSel holSel_valid c
          (dk_int_mul holSel holSel_valid c u x) (dk_int_mul holSel holSel_valid c w y)
  let spec : El S → Prop := fun g =>
    ∀ (n7 : El p7) (u : El ic) (w : El ic),
      prop u w (g n7 (dk_pair holSel holSel_valid c1 ic ic u w))
  let g0 : El S := fun n7 pr =>
    holSel ic (fun z => prop (dk_FST holSel holSel_valid c1 ic ic pr)
      (dk_SND holSel holSel_valid c1 ic ic pr) z)
  have hg0 : spec g0 := by
    intro n7 u w
    show prop u w (holSel ic (fun z => prop
      (dk_FST holSel holSel_valid c1 ic ic (dk_pair holSel holSel_valid c1 ic ic u w))
      (dk_SND holSel holSel_valid c1 ic ic (dk_pair holSel holSel_valid c1 ic ic u w)) z))
    rw [hFst holSel holSel_valid c1 ic ic u w, hSnd holSel holSel_valid c1 ic ic u w]
    obtain ⟨z, hz⟩ := hGcdPos holSel holSel_valid c u w
    exact Polyproof.HolInhabited.select holSel holSel_valid ic (fun z => prop u w z) z hz
  have hsel : spec (Polyproof.HolInhabited.choose holSel S spec) :=
    Polyproof.HolInhabited.select holSel holSel_valid S spec g0 hg0
  unfold dk_int_gcd
  have hgoal : spec (Polyproof.HolInhabited.choose holSel S spec) := hsel
  obtain ⟨h1, h2, h3, h4⟩ := hgoal _ a b
  obtain ⟨x, y, hxy⟩ := h4
  exact ⟨x, y, h1, h2, h3, hxy⟩

/-- `dk_int_gcd` is the nonneg Bézout gcd of the pair components; the target is
Mathlib's `Int.gcd`, matching Deducteam/coq-hol-light's `int_gcd ↦ Z.gcd`. The
proof eliminates the hidden `choice` via `intGcdSpec`, translates the
divisibility/order/Bézout parts through the existing int alignments, and
concludes by `Int.gcd_greatest`. -/
theorem rel_int_gcd (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR)
    (hDvd : Stmt.int_divides) (hGcdPos : Stmt.INT_GCD_EXISTS_POS) :
    RelFun (EquivRel (prodEquiv (Premise.lift_5_1 c) hFst hSnd hPair
        (dk_int holSel holSel_valid c) (dk_int holSel holSel_valid c)
        (biTotal_of_equiv (intIso c h)) (biUnique_of_equiv (intIso c h))
        (biTotal_of_equiv (intIso c h)) (biUnique_of_equiv (intIso c h))))
      (IntRel c h)
      (dk_int_gcd holSel holSel_valid c) (fun q => Int.gcd q.1 q.2) := by
  intro p q hpq
  let e := intIso c h
  let tb := biTotal_of_equiv e
  let ub := biUnique_of_equiv e
  let itc := dk_int holSel holSel_valid c
  let c1 := Premise.lift_5_1 c
  have hfst : IntRel c h (dk_FST holSel holSel_valid c1 itc itc p) q.1 :=
    rel_fst c1 hFst hSnd hPair itc itc tb ub tb ub p q hpq
  have hsnd : IntRel c h (dk_SND holSel holSel_valid c1 itc itc p) q.2 :=
    rel_snd c1 hFst hSnd hPair itc itc tb ub tb ub p q hpq
  have heta : dk_pair holSel holSel_valid c1 itc itc
      (dk_FST holSel holSel_valid c1 itc itc p) (dk_SND holSel holSel_valid c1 itc itc p) = p :=
    hPair holSel holSel_valid c1 itc itc p
  obtain ⟨x, y, hle, hdva, hdvb, hbez⟩ :=
    intGcdSpec c hFst hSnd hGcdPos (dk_FST holSel holSel_valid c1 itc itc p)
      (dk_SND holSel holSel_valid c1 itc itc p)
  rw [heta] at hle hdva hdvb hbez
  let z0 := dk_int_of_num holSel holSel_valid c
    (dk_NUMERAL holSel holSel_valid (intNumCut c) (dk__0 holSel holSel_valid (intNumCut c)))
  have hz0 : IntRel c h z0 0 :=
    rel_int_of_num c h _ _ (HolE1.rel_numeral_zero (intNumCut c) h.ind h.notSuc h.sucInj)
  have hGle : (0 : Int) ≤ e (dk_int_gcd holSel holSel_valid c p) :=
    (rel_int_le c h hr hStep hCast z0 0 hz0 (dk_int_gcd holSel holSel_valid c p) _ rfl).mp hle
  have hGa : e (dk_int_gcd holSel holSel_valid c p) ∣ e (dk_FST holSel holSel_valid c1 itc itc p) :=
    (rel_int_divides c h hr hStep hCast hDvd (dk_int_gcd holSel holSel_valid c p) _ rfl
      (dk_FST holSel holSel_valid c1 itc itc p) _ rfl).mp hdva
  have hGb : e (dk_int_gcd holSel holSel_valid c p) ∣ e (dk_SND holSel holSel_valid c1 itc itc p) :=
    (rel_int_divides c h hr hStep hCast hDvd (dk_int_gcd holSel holSel_valid c p) _ rfl
      (dk_SND holSel holSel_valid c1 itc itc p) _ rfl).mp hdvb
  have hAx : IntRel c h x (e x) := rfl
  have hAy : IntRel c h y (e y) := rfl
  have hbez' : e (dk_int_gcd holSel holSel_valid c p)
      = e (dk_FST holSel holSel_valid c1 itc itc p) * e x
        + e (dk_SND holSel holSel_valid c1 itc itc p) * e y := by
    have hlhs : IntRel c h (dk_int_add holSel holSel_valid c
        (dk_int_mul holSel holSel_valid c (dk_FST holSel holSel_valid c1 itc itc p) x)
        (dk_int_mul holSel holSel_valid c (dk_SND holSel holSel_valid c1 itc itc p) y))
        (e (dk_FST holSel holSel_valid c1 itc itc p) * e x
          + e (dk_SND holSel holSel_valid c1 itc itc p) * e y) :=
      rel_int_add c h hr hStep hCast _ _
        (rel_int_mul c h hr hStep hCast _ _ rfl _ _ hAx) _ _
        (rel_int_mul c h hr hStep hCast _ _ rfl _ _ hAy)
    rw [hbez]
    exact hlhs
  change e (dk_int_gcd holSel holSel_valid c p) = Int.gcd q.1 q.2
  rw [← hfst, ← hsnd]
  refine Int.gcd_greatest hGle hGa hGb ?_
  intro w hwa hwb
  rw [hbez']
  exact dvd_add (hwa.mul_right (e x)) (hwb.mul_right (e y))

/-- `dk_int_lcm` is the nonneg least common multiple; the target is Mathlib's
`Int.lcm`, matching Deducteam/coq-hol-light's `int_lcm ↦ Z.lcm`. The proof uses
the lcm·gcd = |a·b| equation (INT_MUL_LCM_GCD) together with `rel_int_gcd`,
cancelling the nonzero gcd and handling the zero case through the divisibility
characterization (INT_LCM). -/
theorem rel_int_lcm (c : Premise.Cut_5) (h : IntLaws) (hr : RealLaws)
    (hStep : Stmt.REAL_OF_NUM_SUC) (hCast : Stmt.REAL_OF_INT_CLAUSES)
    (hFst : Stmt.FST) (hSnd : Stmt.SND) (hPair : Stmt.PAIR)
    (hDvd : Stmt.int_divides) (hGcdPos : Stmt.INT_GCD_EXISTS_POS)
    (hCond : Stmt.COND_CLAUSES) (hAbs : Stmt.real_abs)
    (hLcmPos : Stmt.INT_LCM_POS) (hMulGcdLcm : Stmt.INT_MUL_LCM_GCD) (hLcm : Stmt.INT_LCM) :
    RelFun (EquivRel (prodEquiv (Premise.lift_5_1 c) hFst hSnd hPair
        (dk_int holSel holSel_valid c) (dk_int holSel holSel_valid c)
        (biTotal_of_equiv (intIso c h)) (biUnique_of_equiv (intIso c h))
        (biTotal_of_equiv (intIso c h)) (biUnique_of_equiv (intIso c h))))
      (IntRel c h)
      (dk_int_lcm holSel holSel_valid c) (fun q => Int.lcm q.1 q.2) := by
  intro p q hpq
  let e := intIso c h
  let tb := biTotal_of_equiv e
  let ub := biUnique_of_equiv e
  let itc := dk_int holSel holSel_valid c
  let c1 := Premise.lift_5_1 c
  have hfst : IntRel c h (dk_FST holSel holSel_valid c1 itc itc p) q.1 :=
    rel_fst c1 hFst hSnd hPair itc itc tb ub tb ub p q hpq
  have hsnd : IntRel c h (dk_SND holSel holSel_valid c1 itc itc p) q.2 :=
    rel_snd c1 hFst hSnd hPair itc itc tb ub tb ub p q hpq
  have heta : dk_pair holSel holSel_valid c1 itc itc
      (dk_FST holSel holSel_valid c1 itc itc p) (dk_SND holSel holSel_valid c1 itc itc p) = p :=
    hPair holSel holSel_valid c1 itc itc p
  have hmul : dk_int_mul holSel holSel_valid c
      (dk_int_lcm holSel holSel_valid c (dk_pair holSel holSel_valid c1 itc itc
        (dk_FST holSel holSel_valid c1 itc itc p) (dk_SND holSel holSel_valid c1 itc itc p)))
      (dk_int_gcd holSel holSel_valid c (dk_pair holSel holSel_valid c1 itc itc
        (dk_FST holSel holSel_valid c1 itc itc p) (dk_SND holSel holSel_valid c1 itc itc p)))
    = dk_int_abs holSel holSel_valid c
        (dk_int_mul holSel holSel_valid c (dk_FST holSel holSel_valid c1 itc itc p)
          (dk_SND holSel holSel_valid c1 itc itc p)) :=
    hMulGcdLcm holSel holSel_valid c (dk_FST holSel holSel_valid c1 itc itc p)
      (dk_SND holSel holSel_valid c1 itc itc p)
  rw [heta] at hmul
  have hpos : dk_int_le holSel holSel_valid c
      (dk_int_of_num holSel holSel_valid c
        (dk_NUMERAL holSel holSel_valid (intNumCut c)
          (dk__0 holSel holSel_valid (intNumCut c))))
      (dk_int_lcm holSel holSel_valid c (dk_pair holSel holSel_valid c1 itc itc
        (dk_FST holSel holSel_valid c1 itc itc p) (dk_SND holSel holSel_valid c1 itc itc p))) :=
    hLcmPos holSel holSel_valid c (dk_FST holSel holSel_valid c1 itc itc p)
      (dk_SND holSel holSel_valid c1 itc itc p)
  rw [heta] at hpos
  have hchar1 : dk_int_divides holSel holSel_valid c (dk_FST holSel holSel_valid c1 itc itc p)
      (dk_int_lcm holSel holSel_valid c (dk_pair holSel holSel_valid c1 itc itc
        (dk_FST holSel holSel_valid c1 itc itc p) (dk_SND holSel holSel_valid c1 itc itc p))) :=
    (hLcm holSel holSel_valid c (dk_FST holSel holSel_valid c1 itc itc p)
      (dk_SND holSel holSel_valid c1 itc itc p)).1
  rw [heta] at hchar1
  let z0 := dk_int_of_num holSel holSel_valid c
    (dk_NUMERAL holSel holSel_valid (intNumCut c) (dk__0 holSel holSel_valid (intNumCut c)))
  have hz0 : IntRel c h z0 0 :=
    rel_int_of_num c h _ _ (HolE1.rel_numeral_zero (intNumCut c) h.ind h.notSuc h.sucInj)
  have hG : IntRel c h (dk_int_gcd holSel holSel_valid c p) (Int.gcd q.1 q.2) :=
    rel_int_gcd c h hr hStep hCast hFst hSnd hPair hDvd hGcdPos p q hpq
  have hXnn : (0 : Int) ≤ e (dk_int_lcm holSel holSel_valid c p) :=
    (rel_int_le c h hr hStep hCast z0 0 hz0 (dk_int_lcm holSel holSel_valid c p) _ rfl).mp hpos
  have hXG : e (dk_int_lcm holSel holSel_valid c p) * e (dk_int_gcd holSel holSel_valid c p)
      = |e (dk_FST holSel holSel_valid c1 itc itc p)
        * e (dk_SND holSel holSel_valid c1 itc itc p)| := by
    have hlhs : IntRel c h (dk_int_mul holSel holSel_valid c
        (dk_int_lcm holSel holSel_valid c p) (dk_int_gcd holSel holSel_valid c p))
        (e (dk_int_lcm holSel holSel_valid c p) * e (dk_int_gcd holSel holSel_valid c p)) :=
      rel_int_mul c h hr hStep hCast _ _ rfl _ _ rfl
    have hrhs : IntRel c h (dk_int_abs holSel holSel_valid c
        (dk_int_mul holSel holSel_valid c (dk_FST holSel holSel_valid c1 itc itc p)
          (dk_SND holSel holSel_valid c1 itc itc p)))
        |e (dk_FST holSel holSel_valid c1 itc itc p)
          * e (dk_SND holSel holSel_valid c1 itc itc p)| :=
      rel_int_abs c h hr hStep hCast hCond hAbs _ _
        (rel_int_mul c h hr hStep hCast _ _ rfl _ _ rfl)
    exact (hlhs.symm.trans (congrArg e hmul)).trans hrhs
  have hnat : Int.lcm q.1 q.2 * Int.gcd q.1 q.2 = |q.1 * q.2| := by
    rw [Int.lcm_def, Int.gcd_def, ← Int.natCast_mul, Nat.lcm_mul_gcd,
      Int.natCast_mul, Int.natCast_natAbs, Int.natCast_natAbs]
    simp
  show e (dk_int_lcm holSel holSel_valid c p) = (Int.lcm q.1 q.2 : Int)
  rw [hfst, hsnd] at hXG
  by_cases hG0 : Int.gcd q.1 q.2 = 0
  · have hA0 : q.1 = 0 := (Int.gcd_eq_zero_iff.mp hG0).1
    have hX0 : e (dk_int_lcm holSel holSel_valid c p) = 0 := by
      have hXA : q.1 ∣ e (dk_int_lcm holSel holSel_valid c p) :=
        (rel_int_divides c h hr hStep hCast hDvd (dk_FST holSel holSel_valid c1 itc itc p) _ hfst
          (dk_int_lcm holSel holSel_valid c p) _ rfl).mp hchar1
      rw [hA0] at hXA
      exact zero_dvd_iff.mp hXA
    rw [hX0, hA0, Int.lcm_def, Int.natAbs_zero, Nat.lcm_zero_left]
    rfl
  · rw [hG] at hXG
    exact mul_right_cancel₀ (Nat.cast_ne_zero.mpr hG0) (hXG.trans hnat.symm)

/-! ##### `ALLPAIRS`: two-list relational universal -/

theorem rel_allpairs (c : Premise.Cut_3) (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL)
    (hCons : Stmt.CONS_11) (hAll : Stmt.ALL) (hAllpairs : Stmt.ALLPAIRS) (a b : Set)
    {A B : Type} (ea : El a ≃ A) (eb : El b ≃ B)
    {r : El a → A → Prop} {s : El b → B → Prop}
    (hr : ∀ x y, r x y ↔ EquivRel ea x y) (hs : ∀ x y, s x y ↔ EquivRel eb x y) :
    RelFun (RelFun r (RelFun s Iff))
      (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons a ea))
        (RelFun (EquivRel (HolE1.listEquiv c hInd hNotNil hCons b eb)) Iff))
      (dk_ALLPAIRS holSel holSel_valid c a b)
      (fun p l m => ∀ x ∈ l, ∀ y ∈ m, p x y) := by
  intro p q hpq l ys hl m zs hm
  let la := HolE1.listEquiv c hInd hNotNil hCons a ea
  let lb := HolE1.listEquiv c hInd hNotNil hCons b eb
  have hle : l = HolE1.fromList c ea ys := la.injective (hl.trans (la.apply_symm_apply ys).symm)
  have hme : m = HolE1.fromList c eb zs := lb.injective (hm.trans (lb.apply_symm_apply zs).symm)
  subst hle
  subst hme
  clear hl
  induction ys with
  | nil =>
    change dk_ALLPAIRS holSel holSel_valid c a b p (dk_NIL holSel holSel_valid c a)
        (HolE1.fromList c eb zs) ↔ _
    rw [(hAllpairs holSel holSel_valid c a b a.point p (dk_NIL holSel holSel_valid c a)
        (HolE1.fromList c eb zs)).1]
    exact ⟨fun _ => List.forall_mem_nil _, fun _ => trivial⟩
  | cons y ys ih =>
    let x := ea.symm y
    let tail := HolE1.fromList c ea ys
    change dk_ALLPAIRS holSel holSel_valid c a b p
        (dk_CONS holSel holSel_valid c a x tail) (HolE1.fromList c eb zs) ↔
      (∀ x' ∈ y :: ys, ∀ y' ∈ zs, q x' y')
    rw [(hAllpairs holSel holSel_valid c a b x p tail (HolE1.fromList c eb zs)).2,
      List.forall_mem_cons]
    refine and_congr ?_ ih
    have hxy : r x y := (hr _ _).mpr (ea.apply_symm_apply y)
    exact rel_all c hInd hNotNil hCons hAll b eb hs (p x) (q y) (hpq x y hxy)
      (HolE1.fromList c eb zs) zs hm

/-! ##### `FINREC`: n-indexed set-finite recursion -/

/-- The native target for `FINREC`: fold the deleted element into `z` along a
decreasing membership predicate, counted by `n`. The zero step requires the
set to be empty and the accumulator to be `z`. -/
private def finrecNative {A B : Type} (f : A → B → B) (z : B) (p : A → Prop) (a : B) :
    Nat → Prop
  | 0 => (∀ x, ¬ p x) ∧ a = z
  | n + 1 => ∃ x b, p x ∧ finrecNative f z (fun y => p y ∧ y ≠ x) b n ∧ a = f x b

theorem rel_finrec (c : Premise.Cut_1) (hNumInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC)
    (hSucInj : Stmt.SUC_INJ) (hIn : Stmt.IN) (hNotInEmpty : Stmt.NOT_IN_EMPTY)
    (hInDelete : Stmt.IN_DELETE) (hFinrec : Stmt.FINREC)
    (a b : Set) {A B : Type} (ea : El a ≃ A) (eb : El b ≃ B)
    {r : El a → A → Prop} {s : El b → B → Prop}
    (hr : ∀ x y, r x y ↔ EquivRel ea x y) (hs : ∀ x y, s x y ↔ EquivRel eb x y) :
    RelFun (RelFun r (RelFun s s))
      (RelFun s (RelFun (RelFun r Iff)
        (RelFun s (RelFun (EquivRel (HolE1.numEquiv c hNumInd hNotSuc hSucInj)) Iff))))
      (dk_FINREC holSel holSel_valid c a b)
      (fun f z p a n => finrecNative f z p a n) := by
  intro f g hfg z w hzw p q hpq a0 a0' ha n n' hn
  let ne := HolE1.numEquiv c hNumInd hNotSuc hSucInj
  have hnn : n = HolE1.fromNat c n' := ne.injective (hn.trans (ne.apply_symm_apply n').symm)
  subst hnn
  clear hn
  -- membership and deletion bridges
  have hemptyF : ∀ x : El a, ¬ dk_EMPTY a x := fun x =>
    Eq.mp (congrArg Not (hIn holSel holSel_valid a (dk_EMPTY a) x))
      (hNotInEmpty holSel holSel_valid a x)
  have hdelEq : ∀ (pp : El a → Prop) (x y : El a),
      dk_DELETE a pp x y = (pp y ∧ ¬ (y = x)) := by
    intro pp x y
    rw [← hIn holSel holSel_valid a (dk_DELETE a pp x) y,
      hInDelete holSel holSel_valid a pp y x, hIn holSel holSel_valid a pp y]
  have heqF : ∀ (u : El a) (v : A) (huv : r u v) (x : El a) (y : A) (hy : r x y),
      (u = x) ↔ (v = y) := by
    intro u v huv x y hy
    have h1 : ea u = v := (hr u v).mp huv
    have h2 : ea x = y := (hr x y).mp hy
    exact ⟨fun hux => (h1.symm.trans (congrArg ea hux)).trans h2,
      fun hvy => ea.injective ((h1.trans hvy).trans h2.symm)⟩
  have hdelRel : ∀ (pp : El a → Prop) (qq : A → Prop) (hpqq : RelFun r Iff pp qq)
      (x : El a) (y : A) (hxy : r x y),
      RelFun r Iff (dk_DELETE a pp x) (fun y' => qq y' ∧ y' ≠ y) := by
    intro pp qq hpqq x y hxy u v huv
    rw [hdelEq pp x u]
    exact ⟨fun ⟨hpp, hne⟩ => ⟨(hpqq u v huv).mp hpp,
        fun hvy => hne ((heqF u v huv x y hxy).mpr hvy)⟩,
      fun ⟨hqq, hne⟩ => ⟨(hpqq u v huv).mpr hqq,
        fun hux => hne ((heqF u v huv x y hxy).mp hux)⟩⟩
  induction n' generalizing p q hpq a0 a0' ha with
  | zero =>
    change dk_FINREC holSel holSel_valid c a b f z p a0
        (dk_NUMERAL holSel holSel_valid c (dk__0 holSel holSel_valid c)) ↔
      finrecNative g w q a0' 0
    rw [(hFinrec holSel holSel_valid c a b z p
      (dk_NUMERAL holSel holSel_valid c (dk__0 holSel holSel_valid c)) a0 f).1]
    constructor
    · rintro ⟨hpe, haz⟩
      refine ⟨fun x hx => ?_, ?_⟩
      · exact hemptyF (ea.symm x) (Eq.mp (congrFun hpe (ea.symm x))
          ((hpq (ea.symm x) x ((hr (ea.symm x) x).mpr (ea.apply_symm_apply x))).mpr hx))
      · exact (((hs a0 a0').mp ha).symm.trans (congrArg eb haz)).trans ((hs z w).mp hzw)
    · rintro ⟨hall, haz'⟩
      refine ⟨?_, ?_⟩
      · show p = dk_EMPTY a
        funext x
        have hpx : p x = False := propext
          ⟨fun hx => absurd ((hpq x (ea x) ((hr x (ea x)).mpr rfl)).mp hx) (hall (ea x)),
           fun hx => hx.elim⟩
        have hEx : dk_EMPTY a x = False := propext
          ⟨fun hx => absurd hx (hemptyF x), fun hx => hx.elim⟩
        rw [hpx, hEx]
      · exact eb.injective ((((hs a0 a0').mp ha).trans haz').trans ((hs z w).mp hzw).symm)
  | succ n' ih =>
    change dk_FINREC holSel holSel_valid c a b f z p a0
        (dk_SUC holSel holSel_valid c (HolE1.fromNat c n')) ↔
      finrecNative g w q a0' (n' + 1)
    rw [(hFinrec holSel holSel_valid c a b z p (HolE1.fromNat c n') a0 f).2]
    constructor
    · rintro ⟨x, c0, hin, hfr, haf⟩
      have hy : r x (ea x) := (hr x (ea x)).mpr rfl
      have hc0 : s c0 (eb c0) := (hs c0 (eb c0)).mpr rfl
      refine ⟨ea x, eb c0, ?_, ?_, ?_⟩
      · exact (hpq x (ea x) hy).mp (Eq.mp (hIn holSel holSel_valid a p x) hin)
      · exact (ih (dk_DELETE a p x) (fun y' => q y' ∧ y' ≠ ea x)
          (hdelRel p q hpq x (ea x) hy) c0 (eb c0) hc0).mp hfr
      · exact (((hs a0 a0').mp ha).symm.trans (congrArg eb haf)).trans
          ((hs (f x c0) (g (ea x) (eb c0))).mp (hfg x (ea x) hy c0 (eb c0) hc0))
    · rintro ⟨y, c0', hin, hfr, haf⟩
      have hx : r (ea.symm y) y := (hr (ea.symm y) y).mpr (ea.apply_symm_apply y)
      have hc0 : s (eb.symm c0') c0' := (hs (eb.symm c0') c0').mpr (eb.apply_symm_apply c0')
      refine ⟨ea.symm y, eb.symm c0', ?_, ?_, ?_⟩
      · exact Eq.mpr (hIn holSel holSel_valid a p (ea.symm y))
          ((hpq (ea.symm y) y hx).mpr hin)
      · exact (ih (dk_DELETE a p (ea.symm y)) (fun y' => q y' ∧ y' ≠ y)
          (hdelRel p q hpq (ea.symm y) y hx) (eb.symm c0') c0' hc0).mpr hfr
      · exact eb.injective ((((hs a0 a0').mp ha).trans haf).trans
          ((hs (f (ea.symm y) (eb.symm c0')) (g y c0')).mp
            (hfg (ea.symm y) y hx (eb.symm c0') c0' hc0)).symm)

end Batch24

end Rsx.FromDedukti.Align.HolE2
