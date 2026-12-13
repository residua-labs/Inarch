-- provenance: Layer.lean (WAIST-0), Core.rsd (R-CIC), and NfCompose/Rec.lean (NF-composition-of-recursion)
import Core
import TheoryProfile
import NfCompose.Rec

set_option autoImplicit false

namespace Rsx.FromDedukti

open Layer (Context Term Theory SortName)
open TheoryProfile MSTNecessityExecModelMWE NfCompose NfCompose.Rec

structure TypingJudgment where
  context : Context
  term : Term
  type : Term

inductive TypingRule (theory : Theory) : TypingJudgment → List TypingJudgment → Prop
  | type {Γ} : TypingRule theory ⟨Γ, .sort .type, .sort .kind⟩ []
  | bvar {Γ : Context} {i A} : Γ.lookup i = some A → TypingRule theory ⟨Γ, .bvar i, A⟩ []
  | const {Γ name A} : theory.lookup name = some A →
      TypingRule theory ⟨Γ, .const name, A⟩ []
  | app {Γ f a A B} : TypingRule theory ⟨Γ, .app f a, B.instantiate a⟩
      [⟨Γ, f, .pi A B⟩, ⟨Γ, a, A⟩]
  | lam {Γ A b B s} : TypingRule theory ⟨Γ, .lam A b, .pi A B⟩
      [⟨A :: Γ, b, B⟩, ⟨Γ, .pi A B, .sort s⟩]
  | pi {Γ A B s} : TypingRule theory ⟨Γ, .pi A B, .sort s⟩
      [⟨Γ, A, .sort .type⟩, ⟨A :: Γ, B, .sort s⟩]
  | conv {Γ e A B s} : Layer.Conv theory A B → TypingRule theory ⟨Γ, e, B⟩
      [⟨Γ, e, A⟩, ⟨Γ, B, .sort s⟩]

inductive TypingTree where
  | node (judgment : TypingJudgment) (premises : List TypingTree)

def TypingTree.judgment : TypingTree → TypingJudgment
  | .node judgment _ => judgment

def TypingTree.premises : TypingTree → List TypingTree
  | .node _ premises => premises

noncomputable def TypingTree.view : TreeSig TypingTree where
  kids := TypingTree.premises
  size := sizeOf
  kids_lt := by
    intro tree child h
    cases tree with
    | node j premises =>
      have smaller := List.sizeOf_lt_of_mem (show child ∈ premises from h)
      simp only [TypingTree.node.sizeOf_spec]
      omega

inductive TypingTree.Valid (theory : Theory) : TypingTree → Prop
  | step {judgment : TypingJudgment} {premises : List TypingTree} :
      TypingRule theory judgment (premises.map TypingTree.judgment) →
      (∀ child ∈ premises, Valid theory child) →
      Valid theory (.node judgment premises)

private theorem validLeaf {theory : Theory} {j : TypingJudgment} (rule : TypingRule theory j []) :
    TypingTree.Valid theory (.node j []) :=
  .step rule (by simp)

private theorem validPair {theory : Theory} {j : TypingJudgment} {a b : TypingTree}
    (rule : TypingRule theory j [a.judgment, b.judgment])
    (ha : a.Valid theory) (hb : b.Valid theory) :
    TypingTree.Valid theory (.node j [a, b]) := by
  refine TypingTree.Valid.step (premises := [a, b]) rule ?_
  intro child h
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl
  · exact ha
  · exact hb

/-- A frozen typing derivation has a finite tree of its one-rule premises.
This is a reification in Prop and uses no choice of a representative. -/
theorem typingTreeOfHasTy {theory : Theory} {Γ : Context} {t A : Term}
    (typed : Layer.HasTy theory Γ t A) :
    ∃ tree : TypingTree, tree.judgment = ⟨Γ, t, A⟩ ∧ tree.Valid theory := by
  induction typed with
  | type => exact ⟨.node _ [], rfl, validLeaf .type⟩
  | bvar found => exact ⟨.node _ [], rfl, validLeaf (.bvar found)⟩
  | const found => exact ⟨.node _ [], rfl, validLeaf (.const found)⟩
  | app _ _ fn arg =>
    obtain ⟨fn, signature, hf⟩ := fn
    obtain ⟨arg, domain, ha⟩ := arg
    refine ⟨.node _ [fn, arg], rfl, validPair ?_ hf ha⟩
    rw [signature, domain]
    exact .app
  | lam _ _ body pi =>
    obtain ⟨body, typed, hb⟩ := body
    obtain ⟨pi, sorted, hp⟩ := pi
    refine ⟨.node _ [body, pi], rfl, validPair ?_ hb hp⟩
    rw [typed, sorted]
    exact .lam
  | pi _ _ domain body =>
    obtain ⟨domain, sorted, hd⟩ := domain
    obtain ⟨body, typed, hb⟩ := body
    refine ⟨.node _ [domain, body], rfl, validPair ?_ hd hb⟩
    rw [sorted, typed]
    exact .pi
  | conv _ _ eq actual required =>
    obtain ⟨actual, typed, ha⟩ := actual
    obtain ⟨required, sorted, hr⟩ := required
    refine ⟨.node _ [actual, required], rfl, validPair ?_ ha hr⟩
    rw [typed, sorted]
    exact .conv eq

def TypingRule.Squares (theory : Theory) (P : TypingJudgment → Prop) : Prop :=
  ∀ {judge premises}, TypingRule theory judge premises → (∀ child ∈ premises, P child) → P judge

private theorem typingLocalLaw {theory : Theory} {P : TypingJudgment → Prop}
    (square : TypingRule.Squares theory P) :
    ∀ tree, (∀ child ∈ TypingTree.view.kids tree, child.Valid theory → P child.judgment) →
      tree.Valid theory → P tree.judgment := by
  intro tree hypotheses valid
  cases valid with
  | step rule children =>
    apply square rule
    intro child h
    obtain ⟨child, mem, rfl⟩ := List.mem_map.mp h
    exact hypotheses child mem (children child mem)

theorem typingFromLocalSquares {theory : Theory} {P : TypingJudgment → Prop}
    (square : TypingRule.Squares theory P) {Γ : Context} {t A : Term}
    (typed : Layer.HasTy theory Γ t A) : P ⟨Γ, t, A⟩ := by
  obtain ⟨tree, judgment, valid⟩ := typingTreeOfHasTy typed
  rw [← judgment]
  exact TypingTree.view.induction (typingLocalLaw square) tree valid

/-- Derivations serve as the source representatives. The target observations
are fixed by the concrete interpretation of each typing rule. -/
theorem hopCorrectFromTypingSquares {theory : Theory} {P : TypingJudgment → Prop}
    (A B : ExecModel) (translate : A.Rep → B.Raw)
    (observe : B.Outcome → A.Outcome) (eqA : A.Outcome → A.Outcome → Bool)
    (eqExact : ∀ x y, eqA x y = true ↔ x = y)
    (precision : representativePrecision A) (representative : A.Rep → TypingTree)
    (square : TypingRule.Squares theory P)
    (root : ∀ c rep, activeClass A c → A.admissible c = true → A.sigma c = some rep →
      (representative rep).Valid theory ∧
      (P (representative rep).judgment →
        B.admissible (B.q (translate rep)) = true ∧
          observe (B.evalRaw (translate rep)) = A.evalClass c)) :
    hopCorrect A B translate observe eqA := by
  refine hopCorrect_of_rel A B translate observe eqA TypingTree.view eqExact precision
    (fun tree => tree.Valid theory → P tree.judgment) (typingLocalLaw square) representative ?_
  intro c rep active admitted present localProof
  obtain ⟨valid, adequacy⟩ := root c rep active admitted present
  exact adequacy (localProof valid)

#print axioms typingTreeOfHasTy
#print axioms typingFromLocalSquares
#print axioms hopCorrectFromTypingSquares

structure InterpretationMap where
  objectLevel : Level
  reference : String → Nat × List Level

def InterpretationMap.level (model : InterpretationMap) : SortName → Level
  | .type => model.objectLevel
  | .kind => .succ model.objectLevel

def InterpretationMap.term (model : InterpretationMap) : Layer.Term → Expr Nat
  | .sort s => .sort (model.level s)
  | .bvar i => .bvar i
  | .const name => .const (model.reference name).1 (model.reference name).2
  | .app fn arg => .app (model.term fn) (model.term arg)
  | .lam domain body => .lam (model.term domain) (model.term body)
  | .pi domain body => .pi (model.term domain) (model.term body)

def InterpretationMap.ctx (model : InterpretationMap) (context : Layer.Context) : LCtx :=
  context.map fun domain => .assumption (model.term domain)

theorem InterpretationMap.lift_term (model : InterpretationMap) (t : Layer.Term)
    (cutoff amount : Nat) :
    model.term (t.lift cutoff amount) = lift cutoff amount (model.term t) := by
  induction t generalizing cutoff with
  | sort | const =>
    rfl
  | bvar i =>
    simp only [Layer.Term.lift, Layer.Term.rename, InterpretationMap.term, lift]
    split <;> rfl
  | app fn arg fnIH argIH =>
    simp only [Layer.Term.lift, Layer.Term.rename, InterpretationMap.term, lift]
    exact congr (congrArg Expr.app (fnIH cutoff)) (argIH cutoff)
  | lam domain body domainIH bodyIH =>
    simp only [Layer.Term.lift, Layer.Term.rename, InterpretationMap.term, lift, renameUnderLift]
    exact congr (congrArg Expr.lam (domainIH cutoff)) (bodyIH (cutoff + 1))
  | pi domain body domainIH bodyIH =>
    simp only [Layer.Term.lift, Layer.Term.rename, InterpretationMap.term, lift, renameUnderLift]
    exact congr (congrArg Expr.pi (domainIH cutoff)) (bodyIH (cutoff + 1))

def substAt (index : Nat) (arg : Layer.Term) (i : Nat) : Layer.Term :=
  if i = index then arg else if index < i then .bvar (i - 1) else .bvar i

theorem substAtUnder (index : Nat) (arg : Layer.Term) :
    Layer.Term.subst.underBinder (substAt index arg) = substAt (index + 1) (arg.lift 0 1) := by
  funext i
  cases i with
  | zero =>
    change Layer.Term.bvar 0 = substAt (index + 1) (arg.lift 0 1) 0
    unfold substAt
    rw [if_neg (Ne.symm (Nat.succ_ne_zero _)), if_neg (Nat.not_lt_zero _)]
  | succ i =>
    change (substAt index arg i).lift 0 1 = substAt (index + 1) (arg.lift 0 1) (i + 1)
    unfold substAt
    by_cases same : i = index
    · rw [if_pos same, if_pos (congrArg Nat.succ same)]
    · have nextDifferent : i + 1 ≠ index + 1 := fun eq => same (Nat.succ.inj eq)
      rw [if_neg same, if_neg nextDifferent]
      by_cases above : index < i
      · rw [if_pos above, if_pos (Nat.succ_lt_succ above)]
        change Layer.Term.bvar (if 0 ≤ i - 1 then (i - 1) + 1 else i - 1) = Layer.Term.bvar i
        rw [if_pos (Nat.zero_le _), Nat.sub_add_cancel
          (Nat.succ_le_of_lt (Nat.lt_of_le_of_lt (Nat.zero_le index) above))]
      · rw [if_neg above, if_neg (fun h => above (Nat.lt_of_succ_lt_succ h))]
        change Layer.Term.bvar (if 0 ≤ i then i + 1 else i) = Layer.Term.bvar (i + 1)
        rw [if_pos (Nat.zero_le _)]
theorem substAtZero (arg : Layer.Term) (body : Layer.Term) :
    body.subst (substAt 0 arg) = body.instantiate arg := by
  unfold Layer.Term.instantiate
  congr
  funext i
  cases i <;> simp [substAt]

theorem InterpretationMap.substAt_term (model : InterpretationMap) (t : Layer.Term)
    (arg : Layer.Term) (index : Nat) :
    model.term (t.subst (substAt index arg)) =
      instantiate index (model.term arg) (model.term t) := by
  induction t generalizing index arg with
  | sort | const =>
    rfl
  | bvar i =>
    simp only [Layer.Term.subst, substAt, InterpretationMap.term, instantiate]
    split
    · rfl
    · split <;> rfl
  | app fn arg' fnIH argIH =>
    simp only [Layer.Term.subst, InterpretationMap.term, instantiate, fnIH, argIH]
  | lam domain body domainIH bodyIH =>
    simp only [Layer.Term.subst, InterpretationMap.term, instantiate, substAtUnder,
      domainIH, bodyIH, model.lift_term]
  | pi domain body domainIH bodyIH =>
    simp only [Layer.Term.subst, InterpretationMap.term, instantiate, substAtUnder,
      domainIH, bodyIH, model.lift_term]

theorem InterpretationMap.instantiate_term (model : InterpretationMap) (body arg : Layer.Term) :
    model.term (body.instantiate arg) = instantiate0 (model.term arg) (model.term body) := by
  rw [← substAtZero]
  exact model.substAt_term body arg 0

theorem InterpretationMap.lookup_ctx (model : InterpretationMap) (context : Layer.Context)
    (i : Nat) :
    lookupType (model.ctx context) i = (Layer.Context.lookup context i).map model.term := by
  simp only [lookupType, InterpretationMap.ctx, Layer.Context.lookup,
    List.get?_eq_getElem?, List.getElem?_map]
  cases context[i]? with
  | none => rfl
  | some domain => simp [model.lift_term]

private theorem level_imax (model : InterpretationMap) (s : SortName) :
    eqN (.imax model.objectLevel (model.level s)) (model.level s) := by
  intro ρ
  cases s
  · simp only [InterpretationMap.level, eval]
    cases eval ρ model.objectLevel with
    | none => rfl
    | some i => by_cases h : i = 0 <;> simp [h]
  · simp only [InterpretationMap.level, eval]
    cases eval ρ model.objectLevel with
    | none => rfl
    | some i =>
      change (if i + 1 = 0 then some 0 else some (max i (i + 1))) = some (i + 1)
      simp [Nat.max_eq_right (Nat.le_succ i)]

/-- The domain witness carried by a product premise is used by lambda. -/
def InterpretationMap.Carries (model : InterpretationMap) (E : ResolvedEnv) (n : Nat)
    (j : TypingJudgment) : Prop :=
  Nonempty (HasTyT E n (model.ctx j.context) (model.term j.term) (model.term j.type)) ∧
  ∀ {A B : Layer.Term}, j.term = .pi A B →
    Nonempty (HasTyT E n (model.ctx j.context) (model.term A) (.sort model.objectLevel))

/-- The six structural rules map to Core constructors. Conversion uses
    the typed equality supplied by the theory interpretation. -/
theorem InterpretationMap.typingSquares (model : InterpretationMap)
    (theory : Layer.Theory) (E : ResolvedEnv) (n : Nat)
    (onConstant : ∀ {Γ name A}, theory.lookup name = some A →
      Nonempty (HasTyT E n (model.ctx Γ) (model.term (.const name)) (model.term A)))
    (onConversion : ∀ {Γ t A B s}, Layer.Conv theory A B →
      HasTyT E n (model.ctx Γ) (model.term t) (model.term A) →
      HasTyT E n (model.ctx Γ) (model.term B) (.sort (model.level s)) →
      Nonempty (ConvT E n (model.ctx Γ) (model.term A) (model.term B) (.sort (model.level s)))) :
    TypingRule.Squares theory (model.Carries E n) := by
  intro j premises rule children
  cases rule with
  | type =>
    exact ⟨⟨HasTyT.sort _ _⟩, fun h => Layer.Term.noConfusion h⟩
  | @bvar Γ i A h =>
    have lookup := model.lookup_ctx Γ i
    rw [h] at lookup
    exact ⟨⟨HasTyT.bvar _ _ _ lookup⟩, fun h => Layer.Term.noConfusion h⟩
  | const h =>
    exact ⟨onConstant h, fun h => Layer.Term.noConfusion h⟩
  | @app Γ f a A B =>
    obtain ⟨hf⟩ := (children ⟨Γ, f, .pi A B⟩ (by simp)).1
    obtain ⟨ha⟩ := (children ⟨Γ, a, A⟩ (by simp)).1
    refine ⟨?_, fun h => Layer.Term.noConfusion h⟩
    change Nonempty (HasTyT E n (model.ctx Γ) (model.term (.app f a)) (model.term (B.instantiate a)))
    rw [model.instantiate_term]
    exact ⟨HasTyT.app _ _ _ _ _ hf ha⟩
  | @lam Γ A b B s =>
    obtain ⟨body⟩ := (children ⟨A :: Γ, b, B⟩ (by simp)).1
    obtain ⟨domain⟩ := (children ⟨Γ, .pi A B, .sort s⟩ (by simp)).2 rfl
    exact ⟨⟨HasTyT.lam _ _ _ _ _ domain body⟩, fun h => Layer.Term.noConfusion h⟩
  | @pi Γ A B s =>
    obtain ⟨domain⟩ := (children ⟨Γ, A, .sort .type⟩ (by simp)).1
    obtain ⟨body⟩ := (children ⟨A :: Γ, B, .sort s⟩ (by simp)).1
    refine ⟨⟨HasTyT.conv _ _ _ _ _ (HasTyT.pi _ _ _ _ _ domain body)
      (ConvT.sorts _ _ _ (level_imax model _))⟩, ?_⟩
    intro _ _ h
    cases h
    exact ⟨domain⟩
  | @conv Γ t A B s conv =>
    have actual := children ⟨Γ, t, A⟩ (by simp)
    obtain ⟨termTy⟩ := actual.1
    obtain ⟨typeSort⟩ := (children ⟨Γ, B, .sort s⟩ (by simp)).1
    obtain ⟨eq⟩ := onConversion conv termTy typeSort
    exact ⟨⟨HasTyT.conv _ _ _ _ _ termTy eq⟩, actual.2⟩

#print axioms InterpretationMap.typingSquares

/-- A translated step carries conversion and its right endpoint's typing.
    Use this along each forward path to avoid expansions through untyped terms. -/
def InterpretationMap.TypedStepsAt (model : InterpretationMap)
    (theory : Layer.Theory) (E : ResolvedEnv) (n : Nat) (Γ : LCtx) : Prop :=
  ∀ {a b T}, Layer.Step theory a b → HasTyT E n Γ (model.term a) T →
    Nonempty (ConvT E n Γ (model.term a) (model.term b) T × HasTyT E n Γ (model.term b) T)

abbrev InterpretationMap.TypedSteps (model : InterpretationMap)
    (theory : Layer.Theory) (E : ResolvedEnv) (n : Nat) : Prop :=
  ∀ {Γ}, model.TypedStepsAt theory E n Γ

theorem InterpretationMap.forwardConversionTyped (model : InterpretationMap)
    {theory : Layer.Theory} {E : ResolvedEnv} {n : Nat} {Γ : LCtx} {T : Expr Nat}
    (onStep : model.TypedStepsAt theory E n Γ)
    {a b : Layer.Term} (steps : Reduces theory a b)
    (typed : HasTyT E n Γ (model.term a) T) :
    Nonempty (ConvT E n Γ (model.term a) (model.term b) T × HasTyT E n Γ (model.term b) T) := by
  induction steps with
  | refl a => exact ⟨ConvT.refl Γ (model.term a) T typed, typed⟩
  | next step _ ih =>
    obtain ⟨first, typedMiddle⟩ := onStep step typed
    obtain ⟨rest, typedEnd⟩ := ih typedMiddle
    exact ⟨ConvT.trans Γ _ _ _ T first rest, typedEnd⟩

theorem InterpretationMap.forwardConversion (model : InterpretationMap)
    {theory : Layer.Theory} {E : ResolvedEnv} {n : Nat} {Γ : LCtx} {T : Expr Nat}
    (onStep : model.TypedSteps theory E n)
    {a b : Layer.Term} (steps : Reduces theory a b)
    (typed : HasTyT E n Γ (model.term a) T) :
    Nonempty (ConvT E n Γ (model.term a) (model.term b) T) := by
  obtain ⟨result, _⟩ := model.forwardConversionTyped onStep steps typed
  exact ⟨result⟩

theorem InterpretationMap.conversionFromJoin (model : InterpretationMap)
    {theory : Layer.Theory} {E : ResolvedEnv} {n : Nat} {Γ : LCtx} {T : Expr Nat}
    (confluent : Confluent theory) (onStep : model.TypedSteps theory E n)
    {a b : Layer.Term} (conv : Layer.Conv theory a b)
    (typedA : HasTyT E n Γ (model.term a) T) (typedB : HasTyT E n Γ (model.term b) T) :
    Nonempty (ConvT E n Γ (model.term a) (model.term b) T) := by
  obtain ⟨_, pathA, pathB⟩ := commonReductOfConv confluent conv
  obtain ⟨left⟩ := model.forwardConversion onStep pathA typedA
  obtain ⟨right⟩ := model.forwardConversion onStep pathB typedB
  exact ⟨ConvT.trans Γ _ _ _ T left (ConvT.symm Γ _ _ T right)⟩

/-- Local obligations for a single-level realization of the frozen signature.
    The kinding premise supplies the left endpoint at the right endpoint's
    sort in the conversion square. -/
structure InterpretationMap.Checks (model : InterpretationMap)
    (theory : Layer.Theory) (E : ResolvedEnv) (n : Nat) : Prop where
  onConstant : ∀ {Γ name A}, theory.lookup name = some A →
    Nonempty (HasTyT E n (model.ctx Γ) (model.term (.const name)) (model.term A))
  confluent : Confluent theory
  onStep : model.TypedSteps theory E n
  conversionKinding : ∀ {Γ t A B s}, Layer.Conv theory A B →
    HasTyT E n (model.ctx Γ) (model.term t) (model.term A) →
    HasTyT E n (model.ctx Γ) (model.term B) (.sort (model.level s)) →
    Nonempty (HasTyT E n (model.ctx Γ) (model.term A) (.sort (model.level s)))

theorem InterpretationMap.Checks.squares {model : InterpretationMap}
    {theory : Layer.Theory} {E : ResolvedEnv} {n : Nat} (checked : model.Checks theory E n) :
    TypingRule.Squares theory (model.Carries E n) :=
  model.typingSquares theory E n checked.onConstant fun conv actual required => by
    obtain ⟨kinding⟩ := checked.conversionKinding conv actual required
    exact model.conversionFromJoin checked.confluent checked.onStep conv kinding required

/-- The fundamental typing relation obtained from the shared recursive law. -/
theorem InterpretationMap.preserves {model : InterpretationMap} {theory : Layer.Theory}
    {E : ResolvedEnv} {n : Nat} (checked : model.Checks theory E n)
    {Γ t A} (typed : Layer.HasTy theory Γ t A) :
    Nonempty (HasTyT E n (model.ctx Γ) (model.term t) (model.term A)) :=
  (typingFromLocalSquares checked.squares typed).1

theorem InterpretationMap.hopCorrect {model : InterpretationMap} {theory : Layer.Theory}
    {E : ResolvedEnv} {n : Nat} (checked : model.Checks theory E n)
    (A B : ExecModel) (translate : A.Rep → B.Raw) (observe : B.Outcome → A.Outcome)
    (eqA : A.Outcome → A.Outcome → Bool) (eqExact : ∀ x y, eqA x y = true ↔ x = y)
    (precision : representativePrecision A) (representative : A.Rep → TypingTree)
    (root : ∀ c rep, activeClass A c → A.admissible c = true → A.sigma c = some rep →
      (representative rep).Valid theory ∧
      (model.Carries E n (representative rep).judgment →
        B.admissible (B.q (translate rep)) = true ∧
          observe (B.evalRaw (translate rep)) = A.evalClass c)) :
    NfCompose.hopCorrect A B translate observe eqA :=
  hopCorrectFromTypingSquares A B translate observe eqA eqExact precision
    representative checked.squares root

#print axioms InterpretationMap.conversionFromJoin
#print axioms InterpretationMap.preserves
#print axioms InterpretationMap.hopCorrect

end Rsx.FromDedukti
