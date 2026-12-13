-- provenance: interpretation of Holide hol.dk and Isabelle's STTforall
-- export, using the inhabited HOL carriers and Lean equality laws from HolInhabited.

namespace Rsx.FromDedukti.HolBridgeLaws

inductive Code where
  | bool
  | ind
  | unit
  | arrow (domain codomain : Code)

def El : Code → Type
  | .bool => Prop
  | .ind => Nat
  | .unit => Unit
  | .arrow a b => El a → El b

def point : (a : Code) → El a
  | .bool => True
  | .ind => Nat.zero
  | .unit => ()
  | .arrow _ b => fun _ => point b

def equal (a : Code) (x y : El a) : Prop := x = y

theorem refl (a : Code) (x : El a) : equal a x x := rfl

theorem symm (a : Code) (x y : El a) (h : equal a x y) : equal a y x := Eq.symm h

theorem trans (a : Code) (x y z : El a) (h : equal a x y) (k : equal a y z) : equal a x z :=
  Eq.trans h k

theorem abs (a b : Code) (f g : El (.arrow a b))
    (h : ∀ x, equal b (f x) (g x)) : equal (.arrow a b) f g := funext h

theorem app (a b : Code) (f g : El (.arrow a b)) (x y : El a)
    (hf : equal (.arrow a b) f g) (hx : equal a x y) : equal b (f x) (g y) :=
  Eq.trans (congrFun hf x) (congrArg g hx)

theorem propExt (p q : Prop) (pq : p → q) (qp : q → p) : equal .bool p q :=
  propext ⟨pq, qp⟩

theorem eqMp (p q : Prop) (h : equal .bool p q) (hp : p) : q := Eq.mp h hp

namespace OpenTheory

noncomputable def select (a : Code) (p : El a → Prop) : El a := by
  classical
  exact if h : ∃ x, p x then Classical.choose h else point a

theorem propExt (p q : Prop) (qp : q → p) (pq : p → q) : equal .bool p q :=
  HolBridgeLaws.propExt p q pq qp

def all : (a : Code) → El a
  | .arrow (.arrow a .bool) .bool => fun p => ∀ x : El a, p x
  | a => point a

theorem allDefinition (a : Code) :
    all (.arrow (.arrow a .bool) .bool) = (fun p : El a → Prop => p = fun _ => True) := by
  funext p
  apply propext
  constructor
  · intro h
    funext x
    exact propext ⟨fun _ => True.intro, fun _ => h x⟩
  · intro h x
    exact Eq.mpr (congrFun h x) True.intro

theorem trueDefinition : point .bool = ((fun p : Prop => p) = (fun p : Prop => p)) :=
  propext ⟨fun _ => rfl, fun _ => True.intro⟩

theorem extensionality (b a : Code) :
    (fun f : El (.arrow a b) => (fun x => f x) = f) =
      (fun _ => (fun p : Prop => p) = (fun p : Prop => p)) := by
  funext f
  exact propext ⟨fun _ => rfl, fun _ => rfl⟩

end OpenTheory

namespace Isabelle

def PType : Type 1 := Type
def poly (f : Code → Type) : Type := ∀ a, f a
def unpack (a : Type) : Type := a
def holds (p : Prop) : Prop := p
def arrow (p q : Prop) : Prop := p → q
def all (a : Code) (p : El a → Prop) : Prop := ∀ x, p x
def allTypes (p : Code → Prop) : Prop := ∀ a, p a

def typeClass (_ : Code) : Prop := True

theorem refl (a : Code) (_ : typeClass a) (x : El a) : HolBridgeLaws.equal a x x := rfl

theorem impIntro (p q : Prop) (h : p → q) : arrow p q := h

theorem modusPonens (p q : Prop) (h : arrow p q) (hp : p) : q := h hp

end Isabelle
end Rsx.FromDedukti.HolBridgeLaws
