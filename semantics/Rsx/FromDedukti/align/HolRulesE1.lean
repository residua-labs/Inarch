-- provenance: ours (searched: Lean 4.36 Init and Mathlib fc4f59e5 Logic.Equiv.Defs; proves HOL Light
-- E1 type equivalences num≃Nat and list≃List and constant parametricity rules strictly from HOL's
-- characterising theorems in HolLight.Statements, modeled on reports/dk-use/HolNatAlignment.lean)
import HolLight.Statements
import TransferCore

set_option autoImplicit false

namespace Rsx.FromDedukti.Align.HolE1

open Polyproof.HolInhabited (Set El Selection Selects)
open Polyproof.HolPointed

/-- Choice-free dummy `Selection` used when a statement carries an unused `operator` binder. -/
def dummySel : Selection :=
  fun a _ => a.point

/-- Standard Hilbert choice operator on pointed HOL carriers (`Polyproof.HolInhabited.Set`). -/
noncomputable def holSel : Selection :=
  fun a p =>
    @dite a.carrier (∃ x, p x) (Classical.propDecidable _)
      (fun h => Classical.choose h)
      (fun _ => a.point)

theorem holSel_valid : Selects holSel := by
  intro a p x hx
  unfold holSel
  rw [dif_pos ⟨x, hx⟩]
  exact Classical.choose_spec ⟨x, hx⟩

/-! ### Ranked typedef-witness `Cut_1 .. Cut_5` constructors (`[]` axioms) -/

theorem mkCut_1
    (w15720 : Witness.lem15720) (w44531 : Witness.lem44531) (w71366 : Witness.lem71366) :
    Premise.Cut_1 :=
  ⟨w15720, w44531, w71366⟩

theorem mkCut_2 (c1 : Premise.Cut_1)
    (w1108598 : Witness.lem1108598) (w1312006 : Witness.lem1312006)
    (w7541697 : Witness.lem7541697) (w7569539 : Witness.lem7569539)
    (w7611224 : Witness.lem7611224) (w7857821 : Witness.lem7857821) :
    Premise.Cut_2 := by
  unfold Premise.Cut_2
  refine ⟨c1, ?_⟩
  exact ⟨⟨w1108598, w1312006, w7541697⟩, ⟨w7569539, w7611224, w7857821⟩⟩

theorem mkCut_3 (c2 : Premise.Cut_2)
    (w1116656 : Witness.lem1116656) (w1119082 : Witness.lem1119082)
    (w1120645 : Witness.lem1120645) (w1289540 : Witness.lem1289540)
    (w1366982 : Witness.lem1366982) (w7553055 : Witness.lem7553055)
    (w7863331 : Witness.lem7863331) (w7866650 : Witness.lem7866650) :
    Premise.Cut_3 := by
  unfold Premise.Cut_3
  refine ⟨c2, ?_⟩
  exact ⟨⟨⟨w1116656, w1119082⟩, ⟨w1120645, w1289540⟩⟩,
         ⟨⟨w1366982, w7553055⟩, ⟨w7863331, w7866650⟩⟩⟩

theorem mkCut_4 (c3 : Premise.Cut_3) (w1386731 : Witness.lem1386731) : Premise.Cut_4 :=
  ⟨c3, w1386731⟩

theorem mkCut_5 (c4 : Premise.Cut_4) (w2316973 : Witness.lem2316973) : Premise.Cut_5 :=
  ⟨c4, w2316973⟩

/-! ### Polymorphic `HolInhabited.Set` quantifier transfer (`[]` axioms) -/

theorem rel_forall_holSet {p : Set → Prop} {q : (α : Type) → [Inhabited α] → Prop}
    (h : ∀ (α : Type) (inst : Inhabited α), Iff (p ⟨α, @default α inst⟩) (@q α inst)) :
    Iff (∀ A : Set, p A) (∀ (α : Type) [inst : Inhabited α], @q α inst) :=
  ⟨fun ha α inst => (h α inst).mp (ha ⟨α, @default α inst⟩),
   fun hb A =>
     let inst : Inhabited A.carrier := ⟨A.point⟩
     (h A.carrier inst).mpr (@hb A.carrier inst)⟩

/-! ### Type 1: `num ≃ Nat` from `num_INDUCTION`, `NOT_SUC`, `SUC_INJ` -/

noncomputable abbrev HolNum (c1 : Premise.Cut_1) : Type :=
  El (dk_num holSel holSel_valid c1)

noncomputable def holZero (c1 : Premise.Cut_1) : HolNum c1 :=
  dk_NUMERAL holSel holSel_valid c1 (dk__0 holSel holSel_valid c1)

noncomputable def fromNat (c1 : Premise.Cut_1) : Nat → HolNum c1
  | 0 => holZero c1
  | n + 1 => dk_SUC holSel holSel_valid c1 (fromNat c1 n)

theorem fromNat_surj (c1 : Premise.Cut_1) (hInd : Stmt.num_INDUCTION) (x : HolNum c1) :
    ∃ n : Nat, fromNat c1 n = x :=
  hInd holSel holSel_valid c1 (fun y => ∃ n : Nat, fromNat c1 n = y)
    ⟨⟨0, rfl⟩, fun _ ⟨n, hn⟩ => ⟨n + 1, congrArg (dk_SUC holSel holSel_valid c1) hn⟩⟩ x

theorem fromNat_inj (c1 : Premise.Cut_1) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    ∀ {m n : Nat}, fromNat c1 m = fromNat c1 n → m = n
  | 0, 0, _ => rfl
  | 0, n + 1, h =>
    False.elim (hNotSuc holSel holSel_valid c1 (fromNat c1 n) h.symm)
  | m + 1, 0, h =>
    False.elim (hNotSuc holSel holSel_valid c1 (fromNat c1 m) h)
  | m + 1, n + 1, h =>
    have hSub : fromNat c1 m = fromNat c1 n :=
      Eq.mp (hSucInj holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n)) h
    congrArg Nat.succ (fromNat_inj c1 hNotSuc hSucInj hSub)

noncomputable def toNat (c1 : Premise.Cut_1) (x : HolNum c1) : Nat :=
  holSel ⟨Nat, 0⟩ (fun n => fromNat c1 n = x)

theorem fromNat_toNat (c1 : Premise.Cut_1) (hInd : Stmt.num_INDUCTION) (x : HolNum c1) :
    fromNat c1 (toNat c1 x) = x :=
  let ⟨n, hn⟩ := fromNat_surj c1 hInd x
  holSel_valid ⟨Nat, 0⟩ (fun k => fromNat c1 k = x) n hn

theorem toNat_fromNat (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) (n : Nat) :
    toNat c1 (fromNat c1 n) = n :=
  fromNat_inj c1 hNotSuc hSucInj (fromNat_toNat c1 hInd (fromNat c1 n))

noncomputable def numEquiv (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    HolNum c1 ≃ Nat where
  toFun := toNat c1
  invFun := fromNat c1
  left_inv := fromNat_toNat c1 hInd
  right_inv := toNat_fromNat c1 hInd hNotSuc hSucInj

/-! ### Arithmetic constant rules on `num ≃ Nat` -/

theorem rel_suc (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
           (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
           (dk_SUC holSel holSel_valid c1) Nat.succ :=
  relFun₁_of_symm _ _ fun _ => rfl

theorem hol_numeral_eq_self (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hArithZero : Stmt.ARITH_ZERO) (hArithSuc : Stmt.ARITH_SUC)
    (x : HolNum c1) : dk_NUMERAL holSel holSel_valid c1 x = x := by
  refine hInd holSel holSel_valid c1 (fun y => dk_NUMERAL holSel holSel_valid c1 y = y) ⟨?_, ?_⟩ x
  · exact (hArithZero holSel holSel_valid c1).1
  · intro n ih
    have hs := ((hArithSuc holSel holSel_valid c1).1 n).symm
    rw [ih] at hs
    exact hs

theorem rel_zero (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hArithZero : Stmt.ARITH_ZERO) (hArithSuc : Stmt.ARITH_SUC) :
    EquivRel (numEquiv c1 hInd hNotSuc hSucInj) (dk__0 holSel holSel_valid c1) (0 : Nat) :=
  relVal_of_symm _ (hol_numeral_eq_self c1 hInd hArithZero hArithSuc (dk__0 holSel holSel_valid c1))

theorem rel_numeral (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hArithZero : Stmt.ARITH_ZERO) (hArithSuc : Stmt.ARITH_SUC) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
           (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
           (dk_NUMERAL holSel holSel_valid c1) (fun n : Nat => n) :=
  relFun₁_of_symm _ _ fun n => hol_numeral_eq_self c1 hInd hArithZero hArithSuc (fromNat c1 n)

theorem fromNat_add (c1 : Premise.Cut_1) (hAdd : Stmt.ADD_CLAUSES) (m : Nat) :
    ∀ n : Nat, dkEsc_123_124_43_124_125 holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n) =
      fromNat c1 (m + n)
  | 0 => (hAdd holSel holSel_valid c1).2.1 (fromNat c1 m)
  | n + 1 => by
    have hStep := (hAdd holSel holSel_valid c1).2.2.2 (fromNat c1 m) (fromNat c1 n)
    dsimp [fromNat] at hStep ⊢
    rw [hStep, fromNat_add c1 hAdd m n]

theorem rel_add (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
              (EquivRel (numEquiv c1 hInd hNotSuc hSucInj)))
      (dkEsc_123_124_43_124_125 holSel holSel_valid c1) (fun m n : Nat => m + n) :=
  relFun₂_of_symm _ _ _ (fromNat_add c1 hAdd)

theorem rel_bit0 (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hBit0 : Stmt.BIT0) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
           (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
           (dk_BIT0 holSel holSel_valid c1) (fun n : Nat => 2 * n) :=
  relFun₁_of_symm _ _ fun n => by
    have hb := hBit0 holSel holSel_valid c1 (fromNat c1 n)
    dsimp [numEquiv]
    rw [hb, fromNat_add c1 hAdd n n, Nat.two_mul]

theorem rel_bit1 (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1 : Stmt.BIT1) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
           (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
           (dk_BIT1 holSel holSel_valid c1) (fun n : Nat => 2 * n + 1) :=
  relFun₁_of_symm _ _ fun n => by
    have hb := hBit1 holSel holSel_valid c1 (fromNat c1 n)
    dsimp [numEquiv, fromNat]
    rw [hb, fromNat_add c1 hAdd n n, Nat.two_mul]

/-- Ground `NUMERAL _0` -> `(0 : Nat)`. -/
theorem rel_numeral_zero (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) :
    EquivRel (numEquiv c1 hInd hNotSuc hSucInj)
      (dk_NUMERAL holSel holSel_valid c1 (dk__0 holSel holSel_valid c1)) (0 : Nat) :=
  relVal_of_symm _ rfl

/-- Ground `NUMERAL (BIT0 b)` folding step along `k + k = out`. -/
theorem rel_numeral_bit0 (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hBit0Thm : Stmt.BIT0_THM)
    {b : HolNum c1} {k out : Nat}
    (hk : EquivRel (numEquiv c1 hInd hNotSuc hSucInj) (dk_NUMERAL holSel holSel_valid c1 b) k)
    (hOut : k + k = out) :
    EquivRel (numEquiv c1 hInd hNotSuc hSucInj)
      (dk_NUMERAL holSel holSel_valid c1 (dk_BIT0 holSel holSel_valid c1 b)) out := by
  let e := numEquiv c1 hInd hNotSuc hSucInj
  have hb : dk_NUMERAL holSel holSel_valid c1 b = e.symm k := by
    rw [← hk, e.symm_apply_apply]
  have hStep := hBit0Thm holSel holSel_valid c1 b
  rw [EquivRel, hStep, hb]
  change e (dkEsc_123_124_43_124_125 holSel holSel_valid c1 (fromNat c1 k) (fromNat c1 k)) = out
  rw [fromNat_add c1 hAdd k k, ← hOut]
  exact e.apply_symm_apply (k + k)

/-- Ground `NUMERAL (BIT1 b)` folding step along `(k + k) + 1 = out`. -/
theorem rel_numeral_bit1 (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM)
    {b : HolNum c1} {k out : Nat}
    (hk : EquivRel (numEquiv c1 hInd hNotSuc hSucInj) (dk_NUMERAL holSel holSel_valid c1 b) k)
    (hOut : (k + k) + 1 = out) :
    EquivRel (numEquiv c1 hInd hNotSuc hSucInj)
      (dk_NUMERAL holSel holSel_valid c1 (dk_BIT1 holSel holSel_valid c1 b)) out := by
  let e := numEquiv c1 hInd hNotSuc hSucInj
  have hb : dk_NUMERAL holSel holSel_valid c1 b = e.symm k := by
    rw [← hk, e.symm_apply_apply]
  have hStep := hBit1Thm holSel holSel_valid c1 b
  rw [EquivRel, hStep, hb]
  change e (dk_SUC holSel holSel_valid c1
    (dkEsc_123_124_43_124_125 holSel holSel_valid c1 (fromNat c1 k) (fromNat c1 k))) = out
  rw [fromNat_add c1 hAdd k k]
  change e (fromNat c1 ((k + k) + 1)) = out
  rw [← hOut]
  exact e.apply_symm_apply ((k + k) + 1)

theorem fromNat_mul (c1 : Premise.Cut_1) (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES)
    (m : Nat) : ∀ n : Nat,
      dkEsc_123_124_42_124_125 holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n) =
        fromNat c1 (m * n)
  | 0 => (hMul holSel holSel_valid c1).2.1 (fromNat c1 m)
  | n + 1 => by
    have hStep := (hMul holSel holSel_valid c1).2.2.2.2.2 (fromNat c1 m) (fromNat c1 n)
    dsimp [fromNat] at hStep ⊢
    rw [hStep, fromNat_mul c1 hAdd hMul m n, fromNat_add c1 hAdd m (m * n), Nat.mul_succ, Nat.add_comm]

theorem rel_mul (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
              (EquivRel (numEquiv c1 hInd hNotSuc hSucInj)))
      (dkEsc_123_124_42_124_125 holSel holSel_valid c1) (fun m n : Nat => m * n) :=
  relFun₂_of_symm _ _ _ (fromNat_mul c1 hAdd hMul)

theorem fromNat_exp (c1 : Premise.Cut_1)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM) (hMul : Stmt.MULT_CLAUSES) (hExp : Stmt.EXP)
    (m : Nat) : ∀ n : Nat,
      dk_EXP holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n) = fromNat c1 (m ^ n)
  | 0 => by
    have h0 := (hExp holSel holSel_valid c1).1 (fromNat c1 m)
    have h1 := hBit1Thm holSel holSel_valid c1 (dk__0 holSel holSel_valid c1)
    have hAdd0 := (hAdd holSel holSel_valid c1).1 (holZero c1)
    dsimp [fromNat, holZero] at h0 h1 hAdd0 ⊢
    rw [h0, h1, hAdd0]
  | n + 1 => by
    have hStep := (hExp holSel holSel_valid c1).2 (fromNat c1 m) (fromNat c1 n)
    dsimp [fromNat] at hStep ⊢
    rw [hStep, fromNat_exp c1 hAdd hBit1Thm hMul hExp m n,
        fromNat_mul c1 hAdd hMul m (m ^ n), Nat.pow_succ, Nat.mul_comm]

theorem rel_exp (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hBit1Thm : Stmt.BIT1_THM) (hMul : Stmt.MULT_CLAUSES) (hExp : Stmt.EXP) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
              (EquivRel (numEquiv c1 hInd hNotSuc hSucInj)))
      (dk_EXP holSel holSel_valid c1) (fun m n : Nat => m ^ n) :=
  relFun₂_of_symm _ _ _ (fromNat_exp c1 hAdd hBit1Thm hMul hExp)

theorem fromNat_pre (c1 : Premise.Cut_1) (hPre : Stmt.PRE) :
    ∀ n : Nat, dk_PRE holSel holSel_valid c1 (fromNat c1 n) = fromNat c1 (Nat.pred n)
  | 0 => (hPre holSel holSel_valid c1).1
  | n + 1 => (hPre holSel holSel_valid c1).2 (fromNat c1 n)

theorem rel_pre (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hPre : Stmt.PRE) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
           (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
           (dk_PRE holSel holSel_valid c1) Nat.pred :=
  relFun₁_of_symm _ _ (fromNat_pre c1 hPre)

theorem fromNat_sub (c1 : Premise.Cut_1) (hPre : Stmt.PRE) (hSub : Stmt.SUB) (m : Nat) :
    ∀ n : Nat, dkEsc_123_124_45_124_125 holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n) =
      fromNat c1 (m - n)
  | 0 => (hSub holSel holSel_valid c1).1 (fromNat c1 m)
  | n + 1 => by
    have hStep := (hSub holSel holSel_valid c1).2 (fromNat c1 m) (fromNat c1 n)
    dsimp [fromNat] at hStep ⊢
    rw [hStep, fromNat_sub c1 hPre hSub m n, fromNat_pre c1 hPre (m - n)]
    rfl

theorem rel_sub (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hPre : Stmt.PRE) (hSub : Stmt.SUB) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
              (EquivRel (numEquiv c1 hInd hNotSuc hSucInj)))
      (dkEsc_123_124_45_124_125 holSel holSel_valid c1) (fun m n : Nat => m - n) :=
  relFun₂_of_symm _ _ _ (fromNat_sub c1 hPre hSub)

theorem fromNat_le (c1 : Premise.Cut_1)
    (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) (hLe : Stmt.LE) (m : Nat) :
    ∀ n : Nat, Iff (dkEsc_123_124_60_61_124_125 holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n)) (m ≤ n)
  | 0 => by
    have h0 := (hLe holSel holSel_valid c1).1 (fromNat c1 m)
    dsimp [fromNat, holZero] at h0 ⊢
    rw [h0]
    exact ⟨fun hm => Nat.le_of_eq (fromNat_inj c1 hNotSuc hSucInj hm),
           fun hm => congrArg (fromNat c1) (Nat.eq_zero_of_le_zero hm)⟩
  | n + 1 => by
    have hS := (hLe holSel holSel_valid c1).2 (fromNat c1 m) (fromNat c1 n)
    dsimp [fromNat] at hS ⊢
    rw [hS]
    have ih := fromNat_le c1 hNotSuc hSucInj hLe m n
    constructor
    · rintro (hEq | hLt)
      · exact Nat.le_of_eq (fromNat_inj c1 hNotSuc hSucInj hEq)
      · exact Nat.le_succ_of_le (ih.mp hLt)
    · intro hmn
      rcases Nat.lt_or_eq_of_le hmn with hle | heq
      · exact Or.inr (ih.mpr (Nat.le_of_lt_succ hle))
      · exact Or.inl (congrArg (fromNat c1) heq)

theorem rel_le (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hLe : Stmt.LE) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj)) Iff)
      (dkEsc_123_124_60_61_124_125 holSel holSel_valid c1) (fun m n : Nat => m ≤ n) :=
  relPred₂_of_symm _ _ (fromNat_le c1 hNotSuc hSucInj hLe)

theorem fromNat_lt (c1 : Premise.Cut_1)
    (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ) (hLt : Stmt.LT) (m : Nat) :
    ∀ n : Nat, Iff (dkEsc_123_124_60_124_125 holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n)) (m < n)
  | 0 => by
    have h0 := (hLt holSel holSel_valid c1).1 (fromNat c1 m)
    dsimp [fromNat, holZero] at h0 ⊢
    rw [h0]
    exact ⟨False.elim, fun h => False.elim (Nat.not_lt_zero m h)⟩
  | n + 1 => by
    have hS := (hLt holSel holSel_valid c1).2 (fromNat c1 m) (fromNat c1 n)
    dsimp [fromNat] at hS ⊢
    rw [hS]
    have ih := fromNat_lt c1 hNotSuc hSucInj hLt m n
    constructor
    · rintro (hEq | hSub)
      · rw [fromNat_inj c1 hNotSuc hSucInj hEq]
        exact Nat.lt_succ_self n
      · exact Nat.lt_succ_of_lt (ih.mp hSub)
    · intro hmn
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hmn) with heq | hlt
      · exact Or.inl (congrArg (fromNat c1) heq)
      · exact Or.inr (ih.mpr hlt)

theorem rel_lt (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hLt : Stmt.LT) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj)) Iff)
      (dkEsc_123_124_60_124_125 holSel holSel_valid c1) (fun m n : Nat => m < n) :=
  relPred₂_of_symm _ _ (fromNat_lt c1 hNotSuc hSucInj hLt)

/-! ### Euclidean `DIV` and `MOD` uniqueness from `DIVISION`, `DIV_ZERO`, `MOD_ZERO` -/

private theorem nat_div_mod_unique {n q₁ r₁ q₂ r₂ : Nat}
    (hEq : q₁ * n + r₁ = q₂ * n + r₂) (hr₁ : r₁ < n) (hr₂ : r₂ < n) :
    q₁ = q₂ ∧ r₁ = r₂ := by
  have hq : q₁ = q₂ := by
    rcases Nat.lt_trichotomy q₁ q₂ with hlt | rfl | hgt
    · have hge : (q₁ + 1) * n ≤ q₂ * n := Nat.mul_le_mul_right n hlt
      rw [Nat.succ_mul] at hge
      have hbad : q₁ * n + n ≤ q₁ * n + r₁ :=
        Nat.le_trans hge (hEq ▸ Nat.le_add_right (q₂ * n) r₂)
      exact False.elim (Nat.not_le_of_gt hr₁ (Nat.le_of_add_le_add_left hbad))
    · rfl
    · have hge : (q₂ + 1) * n ≤ q₁ * n := Nat.mul_le_mul_right n hgt
      rw [Nat.succ_mul] at hge
      have hbad : q₂ * n + n ≤ q₂ * n + r₂ :=
        Nat.le_trans hge (hEq.symm ▸ Nat.le_add_right (q₁ * n) r₁)
      exact False.elim (Nat.not_le_of_gt hr₂ (Nat.le_of_add_le_add_left hbad))
  subst hq
  exact ⟨rfl, Nat.add_left_cancel hEq⟩

theorem fromNat_div_mod (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLt : Stmt.LT)
    (hDivMod : Stmt.DIVISION) (hDivZero : Stmt.DIV_ZERO) (hModZero : Stmt.MOD_ZERO)
    (m n : Nat) :
    dk_DIV holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n) = fromNat c1 (m / n) ∧
    dk_MOD holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n) = fromNat c1 (m % n) := by
  rcases Nat.eq_zero_or_pos n with rfl | hnPos
  · rw [Nat.div_zero, Nat.mod_zero]
    exact ⟨hDivZero holSel holSel_valid c1 (fromNat c1 m),
           hModZero holSel holSel_valid c1 (fromNat c1 m)⟩
  · have hnNe : ¬ (fromNat c1 n = holZero c1) := fun h =>
      Nat.ne_of_gt hnPos (fromNat_inj c1 hNotSuc hSucInj h)
    have ⟨hEqHol, hLtHol⟩ := hDivMod holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n) hnNe
    let qH := toNat c1 (dk_DIV holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n))
    let rH := toNat c1 (dk_MOD holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n))
    have hqRep : dk_DIV holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n) = fromNat c1 qH :=
      (fromNat_toNat c1 hInd _).symm
    have hrRep : dk_MOD holSel holSel_valid c1 (fromNat c1 m) (fromNat c1 n) = fromNat c1 rH :=
      (fromNat_toNat c1 hInd _).symm
    rw [hqRep, hrRep, fromNat_mul c1 hAdd hMul qH n, fromNat_add c1 hAdd (qH * n) rH] at hEqHol
    rw [hrRep] at hLtHol
    have hEqNat : m = qH * n + rH := fromNat_inj c1 hNotSuc hSucInj hEqHol
    have hrLt : rH < n := (fromNat_lt c1 hNotSuc hSucInj hLt rH n).mp hLtHol
    have hStdEq : (m / n) * n + m % n = m := by
      rw [Nat.mul_comm]
      exact Nat.div_add_mod m n
    have hStdLt : m % n < n := Nat.mod_lt m hnPos
    have ⟨hqEq, hrEq⟩ := nat_div_mod_unique (hEqNat.symm.trans hStdEq.symm) hrLt hStdLt
    rw [hqRep, hrRep, hqEq, hrEq]
    exact ⟨rfl, rfl⟩

theorem rel_div (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLt : Stmt.LT)
    (hDivMod : Stmt.DIVISION) (hDivZero : Stmt.DIV_ZERO) (hModZero : Stmt.MOD_ZERO) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
              (EquivRel (numEquiv c1 hInd hNotSuc hSucInj)))
      (dk_DIV holSel holSel_valid c1) (fun m n : Nat => m / n) :=
  relFun₂_of_symm _ _ _ fun m n =>
    (fromNat_div_mod c1 hInd hNotSuc hSucInj hAdd hMul hLt hDivMod hDivZero hModZero m n).1

theorem rel_mod (c1 : Premise.Cut_1)
    (hInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hAdd : Stmt.ADD_CLAUSES) (hMul : Stmt.MULT_CLAUSES) (hLt : Stmt.LT)
    (hDivMod : Stmt.DIVISION) (hDivZero : Stmt.DIV_ZERO) (hModZero : Stmt.MOD_ZERO) :
    RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
      (RelFun (EquivRel (numEquiv c1 hInd hNotSuc hSucInj))
              (EquivRel (numEquiv c1 hInd hNotSuc hSucInj)))
      (dk_MOD holSel holSel_valid c1) (fun m n : Nat => m % n) :=
  relFun₂_of_symm _ _ _ fun m n =>
    (fromNat_div_mod c1 hInd hNotSuc hSucInj hAdd hMul hLt hDivMod hDivZero hModZero m n).2

/-! ### Higher-order polymorphic `COND` and `IN` (sets as predicates) -/

theorem rel_cond (hCond : Stmt.COND_CLAUSES) (A : Set) {α' : Type} (rA : El A → α' → Prop) :
    RelFun Iff (RelFun rA (RelFun rA rA))
      (dk_COND holSel A)
      (fun (p : Prop) (t e : α') => @ite α' p (Classical.propDecidable p) t e) := by
  intro p p' hp x₁ y₁ hx₁ x₂ y₂ hx₂
  dsimp only
  rcases Classical.em p' with hp' | hnp'
  · have hpTrue : p = True := propext ⟨fun _ => True.intro, fun _ => hp.mpr hp'⟩
    rw [hpTrue, (hCond holSel holSel_valid A x₁ x₂).1, if_pos hp']
    exact hx₁
  · have hpFalse : p = False := propext ⟨fun h => hnp' (hp.mp h), False.elim⟩
    rw [hpFalse, (hCond holSel holSel_valid A x₁ x₂).2, if_neg hnp']
    exact hx₂

theorem rel_in (hIn : Stmt.IN) (A : Set) {α' : Type} (rA : El A → α' → Prop) :
    RelFun rA (RelFun (RelFun rA Iff) Iff)
      (dk_IN A)
      (fun (x : α') (s : α' → Prop) => s x) := by
  intro x y hxy s s' hs
  dsimp only
  rw [hIn holSel holSel_valid A s x]
  exact hs x y hxy

/-! ### Type 2: `list A ≃ List α'` from `list_INDUCT`, `NOT_CONS_NIL`, `CONS_11` -/

noncomputable abbrev HolList (c3 : Premise.Cut_3) (A : Set) : Type :=
  El (dk_list holSel holSel_valid c3 A)

noncomputable def fromList (c3 : Premise.Cut_3) {A : Set} {α' : Type} (eA : El A ≃ α') :
    List α' → HolList c3 A
  | [] => dk_NIL holSel holSel_valid c3 A
  | x :: xs => dk_CONS holSel holSel_valid c3 A (eA.symm x) (fromList c3 eA xs)

theorem fromList_surj (c3 : Premise.Cut_3) (hInd : Stmt.list_INDUCT)
    {A : Set} {α' : Type} (eA : El A ≃ α') (ys : HolList c3 A) :
    ∃ xs : List α', fromList c3 eA xs = ys :=
  hInd holSel holSel_valid c3 A (fun l => ∃ xs : List α', fromList c3 eA xs = l)
    ⟨⟨[], rfl⟩,
     fun a0 _ ⟨xs, hxs⟩ => ⟨eA a0 :: xs, by
       dsimp [fromList]
       rw [eA.symm_apply_apply, hxs]⟩⟩
    ys

theorem fromList_inj (c3 : Premise.Cut_3) (hNotNil : Stmt.NOT_CONS_NIL) (hCons11 : Stmt.CONS_11)
    {A : Set} {α' : Type} (eA : El A ≃ α') :
    ∀ {xs₁ xs₂ : List α'}, fromList c3 eA xs₁ = fromList c3 eA xs₂ → xs₁ = xs₂
  | [], [], _ => rfl
  | [], x :: xs, h =>
    False.elim (hNotNil holSel holSel_valid c3 A (eA.symm x) (fromList c3 eA xs) h.symm)
  | x :: xs, [], h =>
    False.elim (hNotNil holSel holSel_valid c3 A (eA.symm x) (fromList c3 eA xs) h)
  | x₁ :: xs₁, x₂ :: xs₂, h => by
    have ⟨hh, ht⟩ := Eq.mp
      (hCons11 holSel holSel_valid c3 A (eA.symm x₁) (eA.symm x₂)
        (fromList c3 eA xs₁) (fromList c3 eA xs₂)) h
    rw [eA.symm.injective hh, fromList_inj c3 hNotNil hCons11 eA ht]

noncomputable def toList (c3 : Premise.Cut_3) {A : Set} {α' : Type} (eA : El A ≃ α')
    (ys : HolList c3 A) : List α' :=
  holSel ⟨List α', []⟩ (fun xs => fromList c3 eA xs = ys)

theorem fromList_toList (c3 : Premise.Cut_3) (hInd : Stmt.list_INDUCT)
    {A : Set} {α' : Type} (eA : El A ≃ α') (ys : HolList c3 A) :
    fromList c3 eA (toList c3 eA ys) = ys :=
  let ⟨xs, hxs⟩ := fromList_surj c3 hInd eA ys
  holSel_valid ⟨List α', []⟩ (fun l => fromList c3 eA l = ys) xs hxs

theorem toList_fromList (c3 : Premise.Cut_3)
    (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons11 : Stmt.CONS_11)
    {A : Set} {α' : Type} (eA : El A ≃ α') (xs : List α') :
    toList c3 eA (fromList c3 eA xs) = xs :=
  fromList_inj c3 hNotNil hCons11 eA (fromList_toList c3 hInd eA (fromList c3 eA xs))

noncomputable def listEquiv (c3 : Premise.Cut_3)
    (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons11 : Stmt.CONS_11)
    (A : Set) {α' : Type} (eA : El A ≃ α') :
    HolList c3 A ≃ List α' where
  toFun := toList c3 eA
  invFun := fromList c3 eA
  left_inv := fromList_toList c3 hInd eA
  right_inv := toList_fromList c3 hInd hNotNil hCons11 eA

/-! ### Wait: what if `list B` has an element type `B` like `bool` (`Prop`) or `fun A B` where `rB` is NOT `EquivRel`?!
    In Lean 4 / Mathlib:
    - For `Prop`: `propEquiv : Prop ≃ Prop := Equiv.refl Prop`? NO: `EquivRel (Equiv.refl Prop)` is `Eq`, whereas `bool`'s relation is `Iff` — and by `propext`, `(p = q) ↔ (p ↔ q)` (`Equiv.refl Prop` has `EquivRel (Equiv.refl Prop) p q ↔ Iff p q`)!
    - Even cleaner: every `AlignedType` in HOL Light (`bool`, `arrow`, `equiv`) ACTUALLY HAS AN `Equiv` (`srcTy ≃ tgtTy`)!
      - `bool`: `Equiv.refl Prop` (since `El bool = Prop`!)
      - `arrow A B`: `Equiv.arrowCongr eA eB`!
      Let's provide `propEquiv` and `arrowEquiv` right here so `list bool` (`List Prop`) and `list (num → num)` (`List (Nat → Nat)`) work automatically too! -/

def holArrowEquiv {α₁ β₁ α₂ β₂ : Type} (e₁ : α₁ ≃ β₁) (e₂ : α₂ ≃ β₂) : (α₁ → α₂) ≃ (β₁ → β₂) :=
  Equiv.arrowCongr e₁ e₂

theorem relFun_iff_equivRel_arrow {α₁ β₁ α₂ β₂ : Type} (e₁ : α₁ ≃ β₁) (e₂ : α₂ ≃ β₂)
    (f : α₁ → α₂) (g : β₁ → β₂) :
    Iff (RelFun (EquivRel e₁) (EquivRel e₂) f g) (EquivRel (Equiv.arrowCongr e₁ e₂) f g) := by
  constructor
  · intro h
    funext y
    change e₂ (f (e₁.symm y)) = g y
    exact h (e₁.symm y) y (e₁.apply_symm_apply y)
  · intro h x y hxy
    have hx : x = e₁.symm y := by rw [← hxy, e₁.symm_apply_apply]
    subst hx
    have h' : (Equiv.arrowCongr e₁ e₂) f = g := h
    exact congrFun h' y

theorem iff_iff_equivRel_refl (p q : Prop) :
    Iff (Iff p q) (EquivRel (Equiv.refl Prop) p q) :=
  ⟨propext, fun h => h ▸ Iff.rfl⟩

theorem relFun_iff_equivRel_arrow_gen {α₁ β₁ α₂ β₂ : Type}
    (e₁ : α₁ ≃ β₁) (e₂ : α₂ ≃ β₂)
    {r₁ : α₁ → β₁ → Prop} {r₂ : α₂ → β₂ → Prop}
    (hr₁ : ∀ x y, Iff (r₁ x y) (EquivRel e₁ x y))
    (hr₂ : ∀ x y, Iff (r₂ x y) (EquivRel e₂ x y))
    (f : α₁ → α₂) (g : β₁ → β₂) :
    Iff (RelFun r₁ r₂ f g) (EquivRel (Equiv.arrowCongr e₁ e₂) f g) := by
  have hCong : Iff (RelFun r₁ r₂ f g) (RelFun (EquivRel e₁) (EquivRel e₂) f g) :=
    ⟨fun h x y hxy => (hr₂ _ _).mp (h x y ((hr₁ x y).mpr hxy)),
     fun h x y hxy => (hr₂ _ _).mpr (h x y ((hr₁ x y).mp hxy))⟩
  exact hCong.trans (relFun_iff_equivRel_arrow e₁ e₂ f g)

/-! ### List constant rules (`NIL`, `CONS`, `APPEND`, `LENGTH`) -/

theorem rel_nil (c3 : Premise.Cut_3)
    (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons11 : Stmt.CONS_11)
    (A : Set) {α' : Type} (eA : El A ≃ α') :
    EquivRel (listEquiv c3 hInd hNotNil hCons11 A eA)
      (dk_NIL holSel holSel_valid c3 A) (@List.nil α') :=
  relVal_of_symm _ rfl

theorem rel_cons (c3 : Premise.Cut_3)
    (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons11 : Stmt.CONS_11)
    (A : Set) {α' : Type} (eA : El A ≃ α')
    {rA : El A → α' → Prop} (hrA : ∀ x y, Iff (rA x y) (EquivRel eA x y)) :
    RelFun rA
      (RelFun (EquivRel (listEquiv c3 hInd hNotNil hCons11 A eA))
              (EquivRel (listEquiv c3 hInd hNotNil hCons11 A eA)))
      (dk_CONS holSel holSel_valid c3 A) (@List.cons α') := by
  intro x y hxy xs ys hxs
  exact relFun₂_of_symm eA (listEquiv c3 hInd hNotNil hCons11 A eA)
    (listEquiv c3 hInd hNotNil hCons11 A eA) (fun _ _ => rfl) x y ((hrA x y).mp hxy) xs ys hxs

theorem fromList_append (c3 : Premise.Cut_3) (hApp : Stmt.APPEND)
    (A : Set) {α' : Type} (eA : El A ≃ α') :
    ∀ (xs ys : List α'),
      dk_APPEND holSel holSel_valid c3 A (fromList c3 eA xs) (fromList c3 eA ys) =
        fromList c3 eA (xs ++ ys)
  | [], ys => (hApp holSel holSel_valid c3 A).1 (fromList c3 eA ys)
  | x :: xs, ys => by
    have hStep := (hApp holSel holSel_valid c3 A).2 (eA.symm x) (fromList c3 eA xs) (fromList c3 eA ys)
    dsimp [fromList] at hStep ⊢
    rw [hStep, fromList_append c3 hApp A eA xs ys]

theorem rel_append (c3 : Premise.Cut_3)
    (hInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons11 : Stmt.CONS_11)
    (hApp : Stmt.APPEND) (A : Set) {α' : Type} (eA : El A ≃ α') :
    RelFun (EquivRel (listEquiv c3 hInd hNotNil hCons11 A eA))
      (RelFun (EquivRel (listEquiv c3 hInd hNotNil hCons11 A eA))
              (EquivRel (listEquiv c3 hInd hNotNil hCons11 A eA)))
      (dk_APPEND holSel holSel_valid c3 A) (fun xs ys : List α' => xs ++ ys) :=
  relFun₂_of_symm _ _ _ (fromList_append c3 hApp A eA)

theorem fromList_length (c3 : Premise.Cut_3) (hLen : Stmt.LENGTH)
    (A : Set) {α' : Type} (eA : El A ≃ α') :
    ∀ (xs : List α'),
      dk_LENGTH holSel holSel_valid c3 A (fromList c3 eA xs) =
        fromNat (Premise.lift_3_1 c3) xs.length
  | [] => (hLen holSel holSel_valid c3 A).1
  | x :: xs => by
    have hStep := (hLen holSel holSel_valid c3 A).2 (eA.symm x) (fromList c3 eA xs)
    dsimp [fromList, fromNat] at hStep ⊢
    rw [hStep, fromList_length c3 hLen A eA xs]

theorem rel_length (c3 : Premise.Cut_3)
    (hNumInd : Stmt.num_INDUCTION) (hNotSuc : Stmt.NOT_SUC) (hSucInj : Stmt.SUC_INJ)
    (hListInd : Stmt.list_INDUCT) (hNotNil : Stmt.NOT_CONS_NIL) (hCons11 : Stmt.CONS_11)
    (hLen : Stmt.LENGTH) (A : Set) {α' : Type} (eA : El A ≃ α') :
    RelFun (EquivRel (listEquiv c3 hListInd hNotNil hCons11 A eA))
           (EquivRel (numEquiv (Premise.lift_3_1 c3) hNumInd hNotSuc hSucInj))
           (dk_LENGTH holSel holSel_valid c3 A) (@List.length α') :=
  relFun₁_of_symm _ _ (fromList_length c3 hLen A eA)

end Rsx.FromDedukti.Align.HolE1
