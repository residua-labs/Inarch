-- provenance: the HOL image in Dedukti and NF-composition-of-recursion, item B
import HolShape
import SourceLocalization

set_option autoImplicit false

namespace Rsx.FromDedukti.HolRewrites

open Layer NfCompose NfCompose.Rec MSTNecessityExecModelMWE

theorem HolContext.ranked {model : InterpretationMap} {theory : Theory} {E : ResolvedEnv}
    {n : Nat} (checked : CheckedPrf model theory E n) {Γ : Context}
    (context : HolContext theory Γ) : RankedContext model E n Γ := by
  induction context with
  | nil => exact .nil
  | cons _ domain context =>
    obtain ⟨_, free, sorted⟩ := (HolType.target checked context domain).atType
    exact .cons context free sorted

private theorem HolShape.targetUsing {model : InterpretationMap} {theory : Theory} {E : ResolvedEnv}
    {n : Nat} (checked : CheckedPrf model theory E n) {Γ : Context} {t A : Term}
    (shape : HolShape theory Γ t A) (typed : Layer.HasTy theory Γ t A)
    (square : ProofSquare model theory E n (Γ, t)) :
    RankedTyping model E n Γ t A := by
  have context := shape.context.ranked checked
  cases shape.judgment with
  | object inferred expected =>
    have cast := (inferred.forgetComparison.fromSource checked.el.signature.rules typed).2
    exact inferred.typeOf.castObject checked.el context expected cast (inferred.target checked.el context)
  | proof proof type =>
    obtain ⟨_, inferred, typing, cast⟩ := square proof context typed
    exact inferred.castTerm checked context type cast typing
  | formation formed => exact HolType.target checked context formed
  | «universe» => exact .kind .type (RankedSpine.type (tail := 0))
  | family found _ => exact checked.el.signature.typing found

/-- C on the HOL image. The source derivation supplies the typing premises
    at term constructors. Its intermediate casts are reconstructed by the
    proof square using the checked rewrite witnesses. -/
theorem HolShape.preserves {model : InterpretationMap} {theory : Theory} {E : ResolvedEnv}
    {n : Nat} (checked : CheckedPrf model theory E n) {Γ : Context} {t A : Term}
    (shape : HolShape theory Γ t A) (typed : Layer.HasTy theory Γ t A) :
    model.MixedTyping E n Γ t A :=
  (shape.targetUsing checked typed (holTermView.induction (proofLocalSquare checked) (Γ, t))).erase

theorem preservesLocalizedHol {model : InterpretationMap} {theory : Theory} {E : ResolvedEnv}
    {n : Nat} (choice : theory.LocalParameter "choice")
    (checked : CheckedPrf model (theory.withoutConstant "choice") E n)
    {Γ : Context} {t A : Term}
    (wf : LocalWf theory Γ) (typed : Layer.HasTy theory Γ t A)
    (shape : HolShape (theory.withoutConstant "choice") (Γ.localize "choice" choice.type)
      (t.localize "choice" Γ.length) (A.localize "choice" Γ.length)) :
    model.MixedTyping E n (Γ.localize "choice" choice.type)
      (t.localize "choice" Γ.length) (A.localize "choice" Γ.length) :=
  shape.preserves checked (choice.transfer wf typed).2

/-- The same local relation discharges the recursive hop law. The root
    adapter connects a typed certificate to the two executable interfaces. -/
theorem hopCorrectHolImage {model : InterpretationMap} {theory : Theory} {E : ResolvedEnv}
    {n : Nat} (checked : CheckedPrf model theory E n)
    (source target : ExecModel) (translate : source.Rep → target.Raw)
    (observe : target.Outcome → source.Outcome) (eq : source.Outcome → source.Outcome → Bool)
    (eqExact : ∀ x y, eq x y = true ↔ x = y) (precision : representativePrecision source)
    (judge : source.Rep → TypingJudgment)
    (root : ∀ c rep, activeClass source c → source.admissible c = true → source.sigma c = some rep →
      let j := judge rep
      Layer.HasTy theory j.context j.term j.type ∧ HolShape theory j.context j.term j.type ∧
        (model.MixedTyping E n j.context j.term j.type →
          target.admissible (target.q (translate rep)) = true ∧
            observe (target.evalRaw (translate rep)) = source.evalClass c)) :
    NfCompose.hopCorrect source target translate observe eq := by
  refine hopCorrect_of_rel source target translate observe eq holTermView eqExact precision
    (ProofSquare model theory E n) (proofLocalSquare checked)
    (fun rep => ((judge rep).context, (judge rep).term)) ?_
  intro c rep active admitted selected square
  obtain ⟨typed, shape, accepts⟩ := root c rep active admitted selected
  exact accepts (shape.targetUsing checked typed square).erase

#print axioms HolShape.preserves
#print axioms preservesLocalizedHol
#print axioms hopCorrectHolImage

end Rsx.FromDedukti.HolRewrites
