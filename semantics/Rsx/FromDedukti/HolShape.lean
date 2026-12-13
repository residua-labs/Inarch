-- provenance: Assaf and Burel, Translating HOL to Dedukti, section 4.1
import HolProofTyping

set_option autoImplicit false

namespace Rsx.FromDedukti.HolRewrites

open Layer

inductive ShapeEdge where
  | fn | arg | domain | body
  deriving Repr, DecidableEq

inductive ShapeSite where
  | context (index : Nat)
  | term
  | type
  deriving Repr, DecidableEq

structure ShapeRefusal where
  site : ShapeSite
  path : List ShapeEdge
  deriving Repr, DecidableEq

def ShapeRefusal.reason (_ : ShapeRefusal) : String := "not_hol_shaped"

private def atEdge {α : Type} (edge : ShapeEdge) :
    Except (List ShapeEdge) α → Except (List ShapeEdge) α
  | .ok a => .ok a
  | .error path => .error (edge :: path)

private def orElseShape {α : Type} (first : Except (List ShapeEdge) α)
    (second : Unit → Except (List ShapeEdge) α) : Except (List ShapeEdge) α :=
  match first with
  | .ok val => .ok val
  | .error path =>
    match second () with
    | .ok val => .ok val
    | .error other => .error (if path.length ≥ other.length then path else other)

private def checkObjectTypeAt (theory : Theory) (Γ : Context) :
    (T : Term) → Except (List ShapeEdge) (PLift (ElTyping theory Γ T))
  | .const "Set" => .ok ⟨.set⟩
  | .app (.const "El") c =>
    match inferCodeArity theory Γ c with
    | some ⟨0, ⟨code⟩⟩ => .ok ⟨.el code⟩
    | _ => .error [.arg]
  | .pi A B => do
    let ⟨domain⟩ ← atEdge .domain (checkObjectTypeAt theory Γ A)
    let ⟨body⟩ ← atEdge .body (checkObjectTypeAt theory (A :: Γ) B)
    return ⟨.pi domain body⟩
  | _ => .error []

/-- Infer an object's type with only structural El normalization. The
    application witness retains both the domain comparison and code arity. -/
def checkObject (theory : Theory) (rules : Exact theory) (Γ : Context) :
    (t : Term) → Except (List ShapeEdge) (Σ A : Term, PLift (SimpleObject theory Γ t A))
  | .bvar i => do
    match found : Γ.lookup i with
    | some T =>
      let ⟨formed⟩ ← checkObjectTypeAt theory Γ T
      return ⟨T, ⟨.bvar found formed⟩⟩
    | none => throw []
  | .const name => do
    let .isTrue ordinary := inferInstanceAs (Decidable (grade 0 (.const name) = none))
      | throw []
    match found : theory.lookup name with
    | some A =>
      let ⟨formed⟩ ← checkObjectTypeAt theory Γ A
      return ⟨A, ⟨.const found ordinary formed⟩⟩
    | none => throw []
  | .lam A b => do
    let ⟨domain⟩ ← atEdge .domain (checkObjectTypeAt theory Γ A)
    let ⟨B, ⟨body⟩⟩ ← atEdge .body (checkObject theory rules (A :: Γ) b)
    let some ⟨code⟩ := checkCodeAt theory Γ (.lam A b) (.pi A B) | throw []
    return ⟨.pi A B, ⟨.lam domain body code⟩⟩
  | .app f a => do
    let ⟨F, ⟨fn⟩⟩ ← atEdge .fn (checkObject theory rules Γ f)
    let ⟨D, ⟨arg⟩⟩ ← atEdge .arg (checkObject theory rules Γ a)
    match normal : objectNormalForm F with
    | .pi A B => do
      let path : ElPath F (.pi A B) := normal ▸ fn.typeOf.shape.normalize.1
      let product := (path.preservesTyping fn.typeOf).piParts
      if same : objectNormalForm D = objectNormalForm A then
        let cast := (rules.objectConversion_iff arg.typeOf.shape product.1.shape).mpr same
        let result := product.2.instantiate ((arg.withType product.1 cast).codeAt rules)
        let some ⟨code⟩ := checkCodeAt theory Γ (.app f a) (B.instantiate a) | throw []
        return ⟨B.instantiate a, ⟨.app fn arg path same result code⟩⟩
      else throw [.arg]
    | _ => throw [.fn]
  | _ => .error []

def checkProofType (theory : Theory) (rules : Exact theory) (heads : PrfHeads theory)
    (Γ : Context) : (T : Term) → Except (List ShapeEdge) (PLift (ProofType theory Γ T))
  | .app (.const "Prf") p => do
    let ⟨I, ⟨object⟩⟩ ← atEdge .arg (checkObject theory rules Γ p)
    let expected : ElTyping theory Γ boolType := .el (.const heads.bool rfl)
    if same : objectNormalForm I = objectNormalForm boolType then
      return ⟨.prf (object.withType expected
        ((rules.objectConversion_iff object.typeOf.shape expected.shape).mpr same))⟩
    else throw [.arg]
  | .pi A B => do
    let domain ← atEdge .domain (orElseShape
      ((checkObjectTypeAt theory Γ A).map fun ⟨h⟩ => (⟨Or.inl h⟩ : PLift (HolType theory Γ A)))
      (fun _ => (checkProofType theory rules heads Γ A).map fun ⟨h⟩ => ⟨Or.inr h⟩))
    let ⟨body⟩ ← atEdge .body (checkProofType theory rules heads (A :: Γ) B)
    return ⟨HolType.proofProduct domain.down body⟩
  | _ => .error []

private def checkHolType (theory : Theory) (rules : Exact theory) (heads : PrfHeads theory)
    (Γ : Context) (A : Term) : Except (List ShapeEdge) (PLift (HolType theory Γ A)) :=
  orElseShape
    ((checkObjectTypeAt theory Γ A).map fun ⟨h⟩ => ⟨Or.inl h⟩)
    (fun _ => (checkProofType theory rules heads Γ A).map fun ⟨h⟩ => ⟨Or.inr h⟩)

def checkProofShape (theory : Theory) (rules : Exact theory) (heads : PrfHeads theory)
    (Γ : Context) : (t : Term) → Except (List ShapeEdge) (PLift (ProofShape theory Γ t))
  | .bvar i => do
    match found : Γ.lookup i with
    | some A =>
      let ⟨type⟩ ← checkProofType theory rules heads Γ A
      return ⟨.bvar found type⟩
    | none => throw []
  | .const name => do
    let .isTrue ordinary := inferInstanceAs (Decidable (grade 0 (.const name) = none))
      | throw []
    match found : theory.lookup name with
    | some A =>
      let ⟨type⟩ ← checkProofType theory rules heads Γ A
      return ⟨.const found type ordinary⟩
    | none => throw []
  | .lam A b => do
    let ⟨domain⟩ ← atEdge .domain (checkHolType theory rules heads Γ A)
    let ⟨body⟩ ← atEdge .body (checkProofShape theory rules heads (A :: Γ) b)
    return ⟨.lam domain body⟩
  | .app f a => do
    let ⟨fn⟩ ← atEdge .fn (checkProofShape theory rules heads Γ f)
    atEdge .arg (orElseShape
      ((checkObject theory rules Γ a).map fun ⟨_, ⟨arg⟩⟩ => ⟨.objectApp fn arg.forgetComparison⟩)
      (fun _ => (checkProofShape theory rules heads Γ a).map fun ⟨arg⟩ => ⟨.proofApp fn arg⟩))
  | _ => .error []

inductive HolContext (theory : Theory) : Context → Prop where
  | nil : HolContext theory []
  | cons {Γ A} : HolContext theory Γ → HolType theory Γ A → HolContext theory (A :: Γ)

def checkHolContext (theory : Theory) (rules : Exact theory) (heads : PrfHeads theory) :
    (Γ : Context) → Except ShapeRefusal (PLift (HolContext theory Γ))
  | [] => .ok ⟨.nil⟩
  | A :: Γ => do
    let ⟨ctx⟩ ← checkHolContext theory rules heads Γ
    match checkHolType theory rules heads Γ A with
    | .ok ⟨type⟩ => return ⟨.cons ctx type⟩
    | .error path => throw ⟨.context Γ.length, path⟩

/-- The shape contract covers objects, proofs, type formation and the type
    sort. Family constants use the finite signature's own declared types. -/
inductive HolJudgment (theory : Theory) (Γ : Context) : Term → Term → Prop where
  | object {t A I} : SimpleObject theory Γ t I → ElTyping theory Γ A → HolJudgment theory Γ t A
  | proof {t A} : ProofShape theory Γ t → ProofType theory Γ A → HolJudgment theory Γ t A
  | formation {A} : HolType theory Γ A → HolJudgment theory Γ A (.sort .type)
  | universe : HolJudgment theory Γ (.sort .type) (.sort .kind)
  | family {name A} : theory.lookup name = some A → KindShape A → HolJudgment theory Γ (.const name) A

private def checkFamilyJudgment (theory : Theory) (Γ : Context) (A : Term) :
    (t : Term) → Option (PLift (HolJudgment theory Γ t A))
  | .const name =>
    if exactMatch : theory.lookup name = some A then
      match decideKindShape A with
      | .isTrue kind => some ⟨.family exactMatch kind⟩
      | .isFalse _ => none
    else none
  | _ => none

private def checkHolJudgment (theory : Theory) (rules : Exact theory) (heads : PrfHeads theory)
    (Γ : Context) : (t A : Term) → Except ShapeRefusal (PLift (HolJudgment theory Γ t A))
  | .sort .type, .sort .kind => .ok ⟨.universe⟩
  | t, .sort .type =>
    match checkHolType theory rules heads Γ t with
    | .ok ⟨formed⟩ => .ok ⟨.formation formed⟩
    | .error path => .error ⟨.term, path⟩
  | t, A => do
    if let some family := checkFamilyJudgment theory Γ A t then return family
    match checkObjectTypeAt theory Γ A with
    | .ok ⟨object⟩ =>
      match checkObject theory rules Γ t with
      | .ok ⟨_, ⟨typed⟩⟩ => return ⟨.object typed object⟩
      | .error path => throw ⟨.term, path⟩
    | .error objectPath =>
      match checkProofType theory rules heads Γ A with
      | .ok ⟨proof⟩ =>
        match checkProofShape theory rules heads Γ t with
        | .ok ⟨typed⟩ => return ⟨.proof typed proof⟩
        | .error path => throw ⟨.term, path⟩
      | .error proofPath =>
        throw ⟨.type, if objectPath.length ≥ proofPath.length then objectPath else proofPath⟩

structure HolShape (theory : Theory) (Γ : Context) (t A : Term) : Prop where
  context : HolContext theory Γ
  judgment : HolJudgment theory Γ t A

def checkHolShape (theory : Theory) (rules : Exact theory) (heads : PrfHeads theory)
    (Γ : Context) (t A : Term) : Except ShapeRefusal (PLift (HolShape theory Γ t A)) := do
  let ⟨context⟩ ← checkHolContext theory rules heads Γ
  let ⟨judgment⟩ ← checkHolJudgment theory rules heads Γ t A
  return ⟨⟨context, judgment⟩⟩

#print axioms checkHolShape

end Rsx.FromDedukti.HolRewrites
