-- provenance: ours (searched: Lean 4.36 Lean.Meta and Mathlib fc4f59e5; implements single-pass
-- syntax-directed relational parametricity transfer per Huffman & Kuncar CPP 2013 and
-- Cohen, Crance & Mahboubi ESOP 2024 Trocq over Lean.Meta and Mathlib Equiv)
import Lean
import TransferCore

set_option autoImplicit false

open Lean Meta

namespace Rsx.FromDedukti.Align

/-- Named refusal categories (`MST-NF` `ρ` + negative-control variable-capture refusal). -/
inductive Refusal where
  | noRule (constName : String)
  | noType (typeName : String)
  | dependent (construct : String)
  | notBiTotal (detail : String)
  | varCapture (varName : String)
  deriving Repr, DecidableEq, Inhabited

def Refusal.tag : Refusal → String
  | .noRule c => s!"no_rule:{c}"
  | .noType t => s!"no_type:{t}"
  | .dependent d => if d.isEmpty then "dependent" else s!"dependent:{d}"
  | .notBiTotal _ => "not_bitotal"
  | .varCapture v => s!"var_capture:{v}"

/-- Aligned foreign/native type pair with explicit equivalence or custom relation witnesses. -/
inductive AlignedType where
  | propIff : AlignedType
  | equiv (srcTy tgtTy equivExpr : Expr) : AlignedType
  | arrow (dom cod : AlignedType) : AlignedType
  | custom (srcTy tgtTy relExpr : Expr) (biTotal? : Option Expr) (biUnique? : Option Expr) : AlignedType
  deriving Inhabited

def AlignedType.srcTy : AlignedType → Expr
  | .propIff => mkSort .zero
  | .equiv s _ _ => s
  | .arrow d c => Lean.mkForall `_ .default d.srcTy c.srcTy
  | .custom s _ _ _ _ => s

def AlignedType.tgtTy : AlignedType → Expr
  | .propIff => mkSort .zero
  | .equiv _ t _ => t
  | .arrow d c => Lean.mkForall `_ .default d.tgtTy c.tgtTy
  | .custom _ t _ _ _ => t

def AlignedType.relExpr : AlignedType → MetaM Expr
  | .propIff => pure (mkConst ``Iff)
  | .equiv _ _ e => mkAppM ``EquivRel #[e]
  | .arrow d c => do mkAppM ``RelFun #[← d.relExpr, ← c.relExpr]
  | .custom _ _ r _ _ => pure r

/-- Premise environment available to type and constant rules during a single statement walk. -/
structure PremiseEnv where
  /-- Instantiated proof term for a characterising theorem declaration `Stmt.<NAME>`. -/
  getPremise : Name → MetaM Expr
  /-- Proof term for HOL `Premise.Cut_r` (`r >= 1`) when `r <= maxCutRank`. -/
  getCut : Nat → MetaM Expr

/-- Mutable premise-usage tracker during a statement walk. -/
structure WalkState where
  usedPremDecls : Array Name := #[]
  usedPremSet : NameSet := {}
  maxCutRank : Nat := 0
  needsChoiceSel : Bool := false

abbrev TrM := ExceptT Refusal (StateRefT WalkState MetaM)

@[inline] def fail {α : Type} (r : Refusal) : TrM α :=
  ExceptT.mk (pure (.error r))

def recordRuleDeps (cutRank : Nat) (needsChoice : Bool) (prems : Array Name) : TrM Unit := do
  modify fun s => Id.run do
    let mut s := s
    if cutRank > s.maxCutRank then
      s := { s with maxCutRank := cutRank }
    if needsChoice && !s.needsChoiceSel then
      s := { s with needsChoiceSel := true }
    for p in prems do
      unless s.usedPremSet.contains p do
        s := { s with usedPremSet := s.usedPremSet.insert p, usedPremDecls := s.usedPremDecls.push p }
    return s

mutual

partial def AlignedType.biTotalExpr : AlignedType → TrM Expr
  | .propIff => pure (mkConst ``biTotal_iff)
  | .equiv _ _ e => liftM (mkAppM ``biTotal_of_equiv #[e] : MetaM Expr)
  | .arrow d c => do
    let td ← AlignedType.biTotalExpr d
    let ud ← AlignedType.biUniqueExpr d
    let tc ← AlignedType.biTotalExpr c
    liftM (mkAppM ``biTotal_relFun #[td, ud, tc] : MetaM Expr)
  | .custom _ _ _ (some bt) _ => pure bt
  | .custom _ _ _ none _ => fail (.notBiTotal "missing_bitotal")

partial def AlignedType.biUniqueExpr : AlignedType → TrM Expr
  | .propIff => pure (mkConst ``biUnique_iff)
  | .equiv _ _ e => liftM (mkAppM ``biUnique_of_equiv #[e] : MetaM Expr)
  | .arrow d c => do
    let td ← AlignedType.biTotalExpr d
    let uc ← AlignedType.biUniqueExpr c
    liftM (mkAppM ``biUnique_relFun #[td, uc] : MetaM Expr)
  | .custom _ _ _ _ (some bu) => pure bu
  | .custom _ _ _ _ none => fail (.notBiTotal "missing_biunique")

end

/-- One alignment rule for a foreign type constructor `T`. -/
structure TypeRule where
  keyName : Name
  displayName : String
  typeArity : Nat
  cutRank : Nat := 0
  needsChoiceSel : Bool := false
  premDecls : Array Name := #[]
  mkAligned : PremiseEnv → Expr → Array AlignedType → TrM AlignedType

/-- Whether an expression mentions a constant; used to keep delta-unfolding non-recursive. -/
partial def exprHasConst : Expr → Name → Bool
  | .const n _, target => n == target
  | .app f a, target => exprHasConst f target || exprHasConst a target
  | .lam _ d b _, target => exprHasConst d target || exprHasConst b target
  | .forallE _ d b _, target => exprHasConst d target || exprHasConst b target
  | .letE _ t v b _, target => exprHasConst t target || exprHasConst v target || exprHasConst b target
  | .mdata _ e, target => exprHasConst e target
  | .proj _ _ e, target => exprHasConst e target
  | _, _ => false

/-- One alignment rule for a foreign constant `c`. -/
structure ConstRule where
  keyName : Name
  displayName : String
  typeArity : Nat
  cutRank : Nat := 0
  needsChoiceSel : Bool := false
  premDecls : Array Name := #[]
  mkRule : PremiseEnv → Expr → Array AlignedType → TrM (AlignedType × Expr × Expr)

private def recTypeParamLevel (ty : Expr) : MetaM Level := do
  let l ← getLevel ty
  match l.dec with
  | some d => return d
  | none => return .zero

/-- Alignment data for a simple non-recursive inductive recursor whose motive is constant.
    The proof constant must relate the foreign recursor (with its motive already fixed) to the
    target case function, using `caseTypes` followed by `scrutType` as its argument relations. -/
structure SimpleRecursorRule where
  keyName : Name
  targetName : Name
  relProof : Name
  caseCount : Nat
  caseTypes : AlignedType → Array AlignedType
  scrutType : AlignedType

/-- Dialect hooks parameterizing the single generic walker across HOL Light (`Set`/`El`/numerals)
    and Coq (`Type`/inductives). -/
structure TransferConfig where
  typeRules : Std.HashMap Name TypeRule := {}
  constRules : Std.HashMap Name ConstRule := {}
  simpleRecursorRules : Std.HashMap Name SimpleRecursorRule := {}
  cleanTypeName : Name → String := Name.toString
  cleanConstName : Name → String := Name.toString
  countOuterArgs : Name → Array Expr → Nat := fun _ _ => 0
  unwrapTypeCarrier? : Expr → Option Expr := fun _ => none
  foreignTypeSetBinder? : Option (Name → Expr → Expr → ((Expr → Expr → TrM (Expr × Expr)) → TrM (Expr × Expr))) := none
  specialTerm? : PremiseEnv → Expr → TrM (Option (AlignedType × Expr × Expr)) := fun _ _ => pure none
  refuseShadowedBinders : Bool := false

/-- Local context during a single-pass walk of a statement. -/
structure LocalWalkCtx where
  cfg : TransferConfig
  premEnv : PremiseEnv
  typeVars : Std.HashMap FVarId AlignedType := {}
  valVars : Std.HashMap FVarId (AlignedType × Expr × Expr) := {}
  activeBinderNames : NameSet := {}

/-- Preserve quantifier binder names when beta-reducing `(fun p => ∀ y, p y) (fun nm => body)`. -/
partial def betaClean (e : Expr) : MetaM Expr := do
  let e1 ← Core.betaReduce e
  return preserveQuantifierNames e e1
where
  preserveQuantifierNames (orig reduced : Expr) : Expr :=
    match orig.getAppFn, orig.getAppArgs, reduced with
    | .lam _ _ (.forallE _ _ (.app (.bvar 1) (.bvar 0)) _) _, #[.lam nm _ _ bi], .forallE _ d b _ =>
      .forallE nm d b bi
    | _, _, .forallE nm d b bi => .forallE nm d (preserveQuantifierNames b b) bi
    | _, _, .lam nm d b bi => .lam nm d (preserveQuantifierNames b b) bi
    | _, _, .app f a => .app (preserveQuantifierNames f f) (preserveQuantifierNames a a)
    | _, _, other => other

/-- Polymorphic `Type u` universal quantifier congruence (`[]` axioms). -/
theorem rel_forall_type.{u} {p q : Type u → Prop} (h : ∀ α : Type u, Iff (p α) (q α)) :
    Iff (∀ α : Type u, p α) (∀ α : Type u, q α) :=
  ⟨fun ha α => (h α).mp (ha α), fun hb α => (h α).mpr (hb α)⟩

/-- A recursor motive is in the supported non-dependent fragment only when it is an explicit
    lambda whose body does not mention the scrutinee binder. Other presentations are conservative
    refusals rather than being treated as dependent elimination. -/
def nondependentMotive? (motive : Expr) : MetaM Bool := do
  let motive ← whnf motive
  match motive with
  | .lam _ _ body _ => return !body.hasLooseBVar 0
  | _ => return false

mutual

/-- Align a foreign type expression `ty` into an `AlignedType`. -/
partial def alignType (ctx : LocalWalkCtx) (ty : Expr) : TrM AlignedType := do
  let ty := ty.consumeMData
  if let some innerCode := ctx.cfg.unwrapTypeCarrier? ty then
    return ← alignTypeCode ctx innerCode
  match ty with
  | .sort .zero => return .propIff
  | .fvar fv =>
    if let some aTy := ctx.typeVars[fv]? then
      return aTy
    else
      fail (.dependent "value_fvar_in_type")
  | .forallE _ dom body _ =>
    if body.hasLooseBVars then
      fail (.dependent "dep_pi_type")
    let aDom ← alignType ctx dom
    let aCod ← alignType ctx body
    return .arrow aDom aCod
  | _ =>
    alignTypeCode ctx ty

/-- Align an unwrapped type constructor application or code `tc`. -/
partial def alignTypeCode (ctx : LocalWalkCtx) (tc : Expr) : TrM AlignedType := do
  let tc := tc.consumeMData
  if tc == mkSort .zero then
    return .propIff
  if let .fvar fv := tc then
    if let some aTy := ctx.typeVars[fv]? then
      return aTy
    else
      fail (.dependent "unknown_type_fvar")
  let fn := tc.getAppFn
  let args := tc.getAppArgs
  let .const tName _ := fn
    | fail (.dependent "non_const_type_head")
  if tName == `Polyproof.HolInhabited.Set.mk && args.size == 2 then
    return ← alignType ctx args[0]!
  if let some rule := ctx.cfg.typeRules[tName]? then
    let skip := ctx.cfg.countOuterArgs tName args
    if args.size < skip + rule.typeArity then
      fail (.dependent s!"partial_type:{rule.displayName}")
    let tyArgs := args.extract skip (skip + rule.typeArity)
    if skip + rule.typeArity != args.size then
      fail (.dependent s!"overapplied_type:{rule.displayName}")
    let mut alignedArgs : Array AlignedType := #[]
    for a in tyArgs do
      alignedArgs := alignedArgs.push (← alignType ctx a)
    recordRuleDeps rule.cutRank rule.needsChoiceSel rule.premDecls
    rule.mkAligned ctx.premEnv tc alignedArgs
  else
    let skip := ctx.cfg.countOuterArgs tName args
    for a in args.extract skip args.size do
      let aSort ← liftM (inferType a >>= whnf : MetaM Expr)
      unless aSort.isSort || (ctx.cfg.unwrapTypeCarrier? a).isSome || aSort.constName? == some `Polyproof.HolInhabited.Set do
        fail (.dependent s!"dep_type_family:{ctx.cfg.cleanTypeName tName}")
    fail (.noType (ctx.cfg.cleanTypeName tName))

/-- Transfer one non-dependent product elimination. Products are special because their two
    type parameters and the equivalence witnesses for those parameters occur explicitly in the
    recursor-computation relation. -/
partial def transferProdSimpleRecursor (ctx : LocalWalkCtx)
    (fn : Expr) (args : Array Expr) (rule : SimpleRecursorRule) :
    TrM (AlignedType × Expr × Expr) := do
  let needed := 5
  if args.size < needed then
    fail (.dependent s!"partial_simple_recursor:{rule.keyName}")
  let nondep ← liftM (nondependentMotive? args[2]! : MetaM Bool)
  unless nondep do
    fail (.dependent s!"dependent_recursor:{rule.keyName}")
  let coreExpr := mkAppN fn (args.extract 0 needed)
  let coreTy ← liftM (inferType coreExpr >>= whnf : MetaM Expr)
  let aRes ← alignType ctx coreTy
  let pa ← alignType ctx args[0]!
  let pb ← alignType ctx args[1]!
  let eA ← match pa with
    | .equiv _ _ e => pure e
    | _ => fail (.dependent s!"nontotal_type_param:{rule.keyName}")
  let eB ← match pb with
    | .equiv _ _ e => pure e
    | _ => fail (.dependent s!"nontotal_type_param:{rule.keyName}")
  let scrutTy ← liftM (inferType args[4]! : MetaM Expr)
  let pScrut ← alignType ctx scrutTy
  let uSrc ← liftM (getLevel aRes.srcTy : MetaM Level)
  let uTgt ← liftM (getLevel aRes.tgtTy : MetaM Level)
  let uSA ← liftM (recTypeParamLevel pa.srcTy : MetaM Level)
  let uTA ← liftM (recTypeParamLevel pa.tgtTy : MetaM Level)
  let uSB ← liftM (recTypeParamLevel pb.srcTy : MetaM Level)
  let uTB ← liftM (recTypeParamLevel pb.tgtTy : MetaM Level)
  let rRes ← liftM aRes.relExpr
  let srcHead := mkAppN fn (args.extract 0 3)
  let tgtHead := mkAppN (mkConst rule.targetName [uTgt, uTA, uTB])
    #[aRes.tgtTy, pa.tgtTy, pb.tgtTy]
  let relHead := mkAppN (mkConst rule.relProof [uSrc, uTgt, uSA, uTA, uSB, uTB])
    #[aRes.srcTy, aRes.tgtTy, rRes, pa.srcTy, pa.tgtTy, pb.srcTy, pb.tgtTy, eA, eB]
  let caseTy : AlignedType := .arrow pa (.arrow pb aRes)
  let aHead : AlignedType := .arrow caseTy (.arrow pScrut aRes)
  applyValueArgs ctx srcHead tgtHead relHead aHead (args.extract 3 args.size)

/-- Transfer a fully applied simple inductive recursor with a constant motive. The motive itself
    is not transferred as a value: fixing it turns the recursor into ordinary case analysis, whose
    computation rules are the ported inductive-alignment obligation. -/
partial def transferSimpleRecursor (ctx : LocalWalkCtx)
    (fn : Expr) (args : Array Expr) (rule : SimpleRecursorRule) :
    TrM (AlignedType × Expr × Expr) := do
  if rule.keyName == `Coq.Init.Datatypes.prod.rec then
    return (← transferProdSimpleRecursor ctx fn args rule)
  let needed := 1 + rule.caseCount + 1
  if args.size < needed then
    fail (.dependent s!"partial_simple_recursor:{rule.keyName}")
  let nondep ← liftM (nondependentMotive? args[0]! : MetaM Bool)
  unless nondep do
    fail (.dependent s!"dependent_recursor:{rule.keyName}")
  let coreExpr := mkAppN fn (args.extract 0 needed)
  let coreTy ← liftM (inferType coreExpr >>= whnf : MetaM Expr)
  let aRes ← alignType ctx coreTy
  let uSrc ← liftM (getLevel aRes.srcTy : MetaM Level)
  let uTgt ← liftM (getLevel aRes.tgtTy : MetaM Level)
  let rRes ← liftM aRes.relExpr
  let srcHead := mkApp fn args[0]!
  let tgtHead := mkApp (mkConst rule.targetName [uTgt]) aRes.tgtTy
  let relHead := mkAppN (mkConst rule.relProof [uSrc, uTgt]) #[aRes.srcTy, aRes.tgtTy, rRes]
  let caseTys := rule.caseTypes aRes
  unless caseTys.size == rule.caseCount do
    fail (.dependent s!"simple_recursor_case_shape:{rule.keyName}")
  let mut aHead := AlignedType.arrow rule.scrutType aRes
  for caseTy in caseTys.reverse do
    aHead := .arrow caseTy aHead
  applyValueArgs ctx srcHead tgtHead relHead aHead (args.extract 1 args.size)

/-- Single-pass relational parametricity term/formula walker. -/
partial def transferTerm (ctx : LocalWalkCtx) (e : Expr) : TrM (AlignedType × Expr × Expr) := do
  let e := e.consumeMData
  if e.hasLooseBVars then
    fail (.varCapture "loose_bvar")
  if let some res ← ctx.cfg.specialTerm? ctx.premEnv e then
    return res
  match e with
  | .fvar fv =>
    if let some entry := ctx.valVars[fv]? then
      return entry
    else
      fail (.dependent "unbound_fvar")
  | .letE _ _ val body _ =>
    transferTerm ctx (body.instantiate1 val)
  | .lam nm dom body bi =>
    if ctx.cfg.refuseShadowedBinders && !nm.isAnonymous && ctx.activeBinderNames.contains nm then
      fail (.varCapture nm.toString)
    let aDom ← alignType ctx dom
    let rDom ← liftM aDom.relExpr
    let ctxInnerNames := if nm.isAnonymous then ctx.activeBinderNames else ctx.activeBinderNames.insert nm
    let (aCod, fTgt, relPrf) ←
      withLocalDecl nm bi aDom.srcTy fun xSrc =>
      withLocalDecl nm bi aDom.tgtTy fun xTgt =>
      withLocalDecl (nm.appendAfter "_rel") .default (mkApp2 rDom xSrc xTgt) fun hRel => do
        let bodyInst := body.instantiate1 xSrc
        let bodyTy ← liftM (inferType bodyInst : MetaM Expr)
        if bodyTy.containsFVar xSrc.fvarId! then
          fail (.dependent "dep_lam")
        let ctx' : LocalWalkCtx := { ctx with
          valVars := ctx.valVars.insert xSrc.fvarId! (aDom, xTgt, hRel)
          activeBinderNames := ctxInnerNames
        }
        let (aCod, bodyTgt, bodyRel) ← transferTerm ctx' bodyInst
        let fSrc ← liftM (mkLambdaFVars #[xSrc] bodyInst : MetaM Expr)
        let fTgt ← liftM (mkLambdaFVars #[xTgt] bodyTgt : MetaM Expr)
        let hFn ← liftM (mkLambdaFVars #[xSrc, xTgt, hRel] bodyRel : MetaM Expr)
        let rCod ← liftM aCod.relExpr
        let relPrf ← liftM (mkAppOptM ``rel_lam
          #[none, none, none, none, some rDom, some rCod, some fSrc, some fTgt, some hFn] : MetaM Expr)
        return (aCod, fTgt, relPrf)
    return (.arrow aDom aCod, fTgt, relPrf)
  | .forallE nm dom body bi =>
    let eTy ← liftM (inferType e >>= whnf : MetaM Expr)
    unless eTy == mkSort .zero do
      fail (.dependent "pi_not_prop")
    let (tgtProp, iffPrf) ← transferForallProp ctx nm dom body bi
    return (.propIff, tgtProp, iffPrf)
  | .proj typeName idx _ =>
    fail (.dependent s!"struct_proj:{typeName}.{idx}")
  | .lit (.natVal n) =>
    if let some rule := ctx.cfg.typeRules[``Nat]? then
      let aNat ← rule.mkAligned ctx.premEnv (mkConst ``Nat) #[]
      let litE := mkNatLit n
      let rPrf ← liftM (mkEqRefl litE : MetaM Expr)
      return (aNat, litE, rPrf)
    else
      fail (.noType "NatLit")
  | .lit (.strVal _) =>
    fail (.noType "String")
  | _ =>
    let fn := e.getAppFn
    let args := e.getAppArgs
    if let .const cName _ := fn then
      if let some simpleRec := ctx.cfg.simpleRecursorRules[cName]? then
        transferSimpleRecursor ctx fn args simpleRec
      else if let some rule := ctx.cfg.constRules[cName]? then
        let skip := ctx.cfg.countOuterArgs cName args
        if args.size < skip + rule.typeArity then
          fail (.dependent s!"partial_poly_const:{rule.displayName}")
        let tyArgs := args.extract skip (skip + rule.typeArity)
        let mut alignedTyArgs : Array AlignedType := #[]
        for ta in tyArgs do
          alignedTyArgs := alignedTyArgs.push (← alignType ctx ta)
        recordRuleDeps rule.cutRank rule.needsChoiceSel rule.premDecls
        let srcHead := mkAppRange fn 0 (skip + rule.typeArity) args
        let (aHeadTy, tgtHead, relHead) ← rule.mkRule ctx.premEnv srcHead alignedTyArgs
        let valArgs := args.extract (skip + rule.typeArity) args.size
        applyValueArgs ctx srcHead tgtHead relHead aHeadTy valArgs
      else
        let env ← liftM (getEnv : MetaM Environment)
        match env.find? cName with
        | some info =>
          match info.value? with
          | some body =>
            if exprHasConst body cName then
              fail (.noRule (ctx.cfg.cleanConstName cName))
            else
              let lvls := fn.constLevels!
              let unfolded := body.instantiateLevelParams info.levelParams lvls
              let expanded := mkAppN unfolded args
              let reduced ← liftM (Core.betaReduce expanded : MetaM Expr)
              transferTerm ctx reduced
          | none => fail (.noRule (ctx.cfg.cleanConstName cName))
        | none => fail (.noRule (ctx.cfg.cleanConstName cName))
    else if !args.isEmpty then
      let (aHeadTy, tgtHead, relHead) ← transferTerm ctx fn
      applyValueArgs ctx fn tgtHead relHead aHeadTy args
    else
      fail (.dependent "unsupported_expr")

/-- Apply relational `rel_app` across a spine of value arguments, then beta-clean the target term. -/
partial def applyValueArgs (ctx : LocalWalkCtx)
    (srcCur tgtCur relCur : Expr) (aCurTy : AlignedType) (valArgs : Array Expr) :
    TrM (AlignedType × Expr × Expr) := do
  let mut src := srcCur
  let mut tgt := tgtCur
  let mut rel := relCur
  let mut aTy := aCurTy
  for vArg in valArgs do
    let .arrow aDom aCod := aTy
      | fail (.dependent "app_non_arrow")
    let (_, vTgt, vRel) ← transferTerm ctx vArg
    let rDom ← liftM aDom.relExpr
    let rCod ← liftM aCod.relExpr
    rel ← liftM (mkAppOptM ``rel_app
      #[none, none, none, none, some rDom, some rCod,
        some src, some tgt, some vArg, some vTgt, some rel, some vRel] : MetaM Expr)
    src := mkApp src vArg
    tgt := mkApp tgt vTgt
    aTy := aCod
  let tgtClean ← liftM (betaClean tgt : MetaM Expr)
  return (aTy, tgtClean, rel)

/-- Transfer a `Prop`-valued universal quantifier or implication `∀ (nm : dom), body`. -/
partial def transferForallProp (ctx : LocalWalkCtx)
    (nm : Name) (dom body : Expr) (bi : BinderInfo) : TrM (Expr × Expr) := do
  if ctx.cfg.refuseShadowedBinders && !nm.isAnonymous && body.hasLooseBVars && ctx.activeBinderNames.contains nm then
    fail (.varCapture nm.toString)
  let dom := dom.consumeMData
  if let some hook := ctx.cfg.foreignTypeSetBinder? then
    if dom.constName? == some `Polyproof.HolInhabited.Set then
      let pFn := Expr.lam nm dom body .default
      return ← hook nm dom pFn fun srcSetExpr αFVar => do
        let eqvRefl ← liftM (mkAppM ``Equiv.refl #[αFVar] : MetaM Expr)
        let aVar : AlignedType := .equiv αFVar αFVar eqvRefl
        let ctx' : LocalWalkCtx := { ctx with
          typeVars := ctx.typeVars.insert αFVar.fvarId! aVar
          activeBinderNames := if nm.isAnonymous then ctx.activeBinderNames else ctx.activeBinderNames.insert nm
        }
        let (_, bodyTgt, bodyIff) ← transferTerm ctx' (body.instantiate1 srcSetExpr)
        return (bodyTgt, bodyIff)
  if let .sort (.succ u) := dom then
    return ← withLocalDecl nm bi dom fun αFVar => do
      let eqvRefl ← liftM (mkAppM ``Equiv.refl #[αFVar] : MetaM Expr)
      let aVar : AlignedType := .equiv αFVar αFVar eqvRefl
      let ctx' : LocalWalkCtx := { ctx with
        typeVars := ctx.typeVars.insert αFVar.fvarId! aVar
        activeBinderNames := if nm.isAnonymous then ctx.activeBinderNames else ctx.activeBinderNames.insert nm
      }
      let bodySrc := body.instantiate1 αFVar
      let (_, bodyTgt, bodyIff) ← transferTerm ctx' bodySrc
      let tgtForall ← liftM (mkForallFVars #[αFVar] bodyTgt : MetaM Expr)
      let pFn ← liftM (mkLambdaFVars #[αFVar] bodySrc : MetaM Expr)
      let qFn ← liftM (mkLambdaFVars #[αFVar] bodyTgt : MetaM Expr)
      let hFn ← liftM (mkLambdaFVars #[αFVar] bodyIff : MetaM Expr)
      let iffPrf := mkApp3 (mkConst ``rel_forall_type [u]) pFn qFn hFn
      return (tgtForall, iffPrf)
  let domSort ← liftM (inferType dom >>= whnf : MetaM Expr)
  if domSort == mkSort .zero then
    if body.hasLooseBVars then
      fail (.dependent "proof_dep_pi")
    let (_, domTgt, domIff) ← transferTerm ctx dom
    let (_, bodyTgt, bodyIff) ← transferTerm ctx body
    let tgtImp := Lean.mkForall nm bi domTgt bodyTgt
    let iffPrf ← liftM (mkAppM ``rel_imp #[domIff, bodyIff] : MetaM Expr)
    return (tgtImp, iffPrf)
  let aDom ← alignType ctx dom
  let bt ← AlignedType.biTotalExpr aDom
  let rDom ← liftM aDom.relExpr
  let ctxInnerNames := if nm.isAnonymous then ctx.activeBinderNames else ctx.activeBinderNames.insert nm
  withLocalDecl nm bi aDom.srcTy fun xSrc =>
  withLocalDecl nm bi aDom.tgtTy fun xTgt =>
  withLocalDecl (nm.appendAfter "_rel") .default (mkApp2 rDom xSrc xTgt) fun hRel => do
    let bodySrc := body.instantiate1 xSrc
    let ctx' : LocalWalkCtx := { ctx with
      valVars := ctx.valVars.insert xSrc.fvarId! (aDom, xTgt, hRel)
      activeBinderNames := ctxInnerNames
    }
    let (_, bodyTgt, bodyIff) ← transferTerm ctx' bodySrc
    let tgtForall ← liftM (mkForallFVars #[xTgt] bodyTgt : MetaM Expr)
    let pFn ← liftM (mkLambdaFVars #[xSrc] bodySrc : MetaM Expr)
    let qFn ← liftM (mkLambdaFVars #[xTgt] bodyTgt : MetaM Expr)
    let hFn ← liftM (mkLambdaFVars #[xSrc, xTgt, hRel] bodyIff : MetaM Expr)
    let iffPrf ← liftM (mkAppOptM ``rel_forall
      #[none, none, some rDom, some bt, some pFn, some qFn, some hFn] : MetaM Expr)
    return (tgtForall, iffPrf)

end

end Rsx.FromDedukti.Align
