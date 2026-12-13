import PolyproofList

namespace Polyproof.HolLight

inductive num where
  | zero
  | succ (n : num)

inductive list (a : Type) where
  | nil
  | cons (head : a) (tail : list a)

noncomputable def append (a : Type) (xs ys : list a) : list a :=
  list.rec ys (fun x _ tail => list.cons x tail) xs

noncomputable def length (a : Type) (xs : list a) : num :=
  list.rec num.zero (fun _ _ tail => num.succ tail) xs

noncomputable def toNat (n : num) : Nat :=
  num.rec Nat.zero (fun _ ih => Nat.succ ih) n

noncomputable def fromNat (n : Nat) : num :=
  Nat.rec num.zero (fun _ ih => num.succ ih) n

theorem toNat_fromNat (n : Nat) : toNat (fromNat n) = n :=
  Nat.rec (motive := fun n => toNat (fromNat n) = n)
    (Eq.refl Nat.zero) (fun _ ih => congrArg Nat.succ ih) n

theorem fromNat_toNat (n : num) : fromNat (toNat n) = n := by
  induction n with
  | zero => exact Eq.refl num.zero
  | succ _ ih => exact congrArg num.succ ih

noncomputable def toList (xs : list num) : List Nat :=
  list.rec List.nil (fun x _ tail => List.cons (toNat x) tail) xs

noncomputable def fromList (xs : List Nat) : list num :=
  List.rec list.nil (fun x _ tail => list.cons (fromNat x) tail) xs

theorem toList_fromList (xs : List Nat) : toList (fromList xs) = xs := by
  induction xs with
  | nil => exact Eq.refl List.nil
  | cons x xs ih =>
    exact (congrArg (fun head => List.cons head (toList (fromList xs)))
      (toNat_fromNat x)).trans (congrArg (List.cons x) ih)

theorem fromList_toList (xs : list num) : fromList (toList xs) = xs := by
  induction xs with
  | nil => exact Eq.refl list.nil
  | cons x xs ih =>
    exact (congrArg (fun head => list.cons head (fromList (toList xs)))
      (fromNat_toNat x)).trans (congrArg (list.cons x) ih)

theorem append_toList (xs ys : list num) :
    toList (append num xs ys) = Polyproof.append (toList xs) (toList ys) := by
  induction xs with
  | nil => exact Eq.refl (toList ys)
  | cons x _ ih => exact congrArg (List.cons (toNat x)) ih

theorem length_toNat (xs : list num) :
    toNat (length num xs) = Polyproof.length (toList xs) := by
  induction xs with
  | nil => exact Eq.refl Nat.zero
  | cons _ _ ih => exact congrArg Nat.succ ih

def HOLP : Prop :=
  ∀ xs : list num, length num (append num xs list.nil) = length num xs

theorem aligned (foreignProof : HOLP) : Polyproof.P := by
  intro xs
  have h := congrArg toNat (foreignProof (fromList xs))
  rw [length_toNat, length_toNat, append_toList, toList_fromList] at h
  exact h

noncomputable def wrongAppend (_a : Type) (_xs _ys : list _a) : list _a :=
  list.nil

def wrongAppendEquation : Prop :=
  ∀ xs ys : list num,
    toList (wrongAppend num xs ys) = Polyproof.append (toList xs) (toList ys)

#print axioms Polyproof.HolLight.toNat_fromNat
#print axioms Polyproof.HolLight.fromNat_toNat
#print axioms Polyproof.HolLight.toList_fromList
#print axioms Polyproof.HolLight.fromList_toList
#print axioms Polyproof.HolLight.append_toList
#print axioms Polyproof.HolLight.length_toNat
#print axioms Polyproof.HolLight.aligned

end Polyproof.HolLight
