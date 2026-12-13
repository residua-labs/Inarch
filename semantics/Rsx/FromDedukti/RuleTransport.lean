import Core

set_option autoImplicit false

namespace Rsx.FromDedukti

/-- Substitute a typed argument into an open rewrite witness. Abstraction
    closes the witness over the binder, application specializes it, and the
    two beta witnesses give the syntactically substituted endpoints. -/
def specializeRule {E : ResolvedEnv} {n : Nat} {Γ : LCtx}
    {A lhs rhs T arg : Expr Nat} {u : Level}
    (domain : HasTyT E n Γ A (.sort u))
    (left : HasTyT E n (.assumption A :: Γ) lhs T)
    (right : HasTyT E n (.assumption A :: Γ) rhs T)
    (rule : ConvT E n (.assumption A :: Γ) lhs rhs T)
    (argument : HasTyT E n Γ arg A) :
    ConvT E n Γ (instantiate0 arg lhs) (instantiate0 arg rhs) (instantiate0 arg T) :=
  let functions := ConvT.lam Γ A A lhs rhs T u (.refl Γ A (.sort u) domain) rule
  let applied := ConvT.app Γ (.lam A lhs) (.lam A rhs) arg arg A T functions
    (.refl Γ arg A argument)
  let leftBeta := ConvT.beta Γ A lhs arg T u domain left argument
  let rightBeta := ConvT.beta Γ A rhs arg T u domain right argument
  .trans Γ _ _ _ _ (.symm Γ _ _ _ leftBeta) (.trans Γ _ _ _ _ applied rightBeta)

/-- A dependent codomain is a type-valued function of the argument. Applying
    it to convertible arguments and taking both beta steps compares the two
    instantiated result types at the codomain's sort. -/
def instantiateCongr {E : ResolvedEnv} {n : Nat} {Γ : LCtx}
    {A B a b : Expr Nat} {u v : Level}
    (domain : HasTyT E n Γ A (.sort u))
    (codomain : HasTyT E n (.assumption A :: Γ) B (.sort v))
    (left : HasTyT E n Γ a A) (right : HasTyT E n Γ b A)
    (argument : ConvT E n Γ a b A) :
    ConvT E n Γ (instantiate0 a B) (instantiate0 b B) (.sort v) :=
  let family := ConvT.refl Γ (.lam A B) (.pi A (.sort v))
    (HasTyT.lam Γ A u B (.sort v) domain codomain)
  let applied := ConvT.app Γ (.lam A B) (.lam A B) a b A (.sort v) family argument
  let leftBeta := ConvT.beta Γ A B a (.sort v) u domain codomain left
  let rightBeta := ConvT.beta Γ A B b (.sort v) u domain codomain right
  .trans Γ _ _ _ _ (.symm Γ _ _ _ leftBeta) (.trans Γ _ _ _ _ applied rightBeta)

/-- The application-argument square carries the reduct at the original
    dependent result type. The right application initially has the codomain
    instantiated with `b`, so it uses the type conversion from the square. -/
def rewriteApplicationArgument {E : ResolvedEnv} {n : Nat} {Γ : LCtx}
    {A B f a b : Expr Nat} {u v : Level}
    (domain : HasTyT E n Γ A (.sort u))
    (codomain : HasTyT E n (.assumption A :: Γ) B (.sort v))
    (fn : HasTyT E n Γ f (.pi A B))
    (left : HasTyT E n Γ a A) (right : HasTyT E n Γ b A)
    (argument : ConvT E n Γ a b A) :
    ConvT E n Γ (.app f a) (.app f b) (instantiate0 a B) ×
      HasTyT E n Γ (.app f b) (instantiate0 a B) :=
  let resultTypes := instantiateCongr domain codomain left right argument
  ⟨.app Γ f f a b A B (.refl Γ f (.pi A B) fn) argument,
    .conv Γ _ _ _ v (.app Γ f b A B fn right) (.symm Γ _ _ _ resultTypes)⟩

#print axioms specializeRule
#print axioms instantiateCongr
#print axioms rewriteApplicationArgument

end Rsx.FromDedukti
