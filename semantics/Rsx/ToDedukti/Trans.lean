-- provenance: Deducteam/lean2dk@471208f18c29420e25750503648469fc95d2ac8f (Apache-2.0)
-- Dedukti/{TransM,Trans,Print}.lean via port over NDJSON-replayed Lean.Environment
import Lean
import Prelude
import Types
import NdjsonEnv

set_option autoImplicit false

namespace Rsx.ToDedukti

open Lean
open Lean.Meta

/-! ## `TransM` Context & State (`lean2dk/Dedukti/TransM.lean`) -/

private partial def levelContainsParam (l : Level) (n : Name) : Bool :=
  match l with
  | .zero => false
  | .succ v => levelContainsParam v n
  | .max v1 v2 => levelContainsParam v1 n || levelContainsParam v2 n
  | .imax v1 v2 => levelContainsParam v1 n || levelContainsParam v2 n
  | .param n' => n' == n
  | .mvar _ => false

private partial def exprContainsLvlParam (e : Expr) (n : Name) : Bool :=
  match e with
  | .forallE _ d b _ => exprContainsLvlParam d n || exprContainsLvlParam b n
  | .lam _ d b _ => exprContainsLvlParam d n || exprContainsLvlParam b n
  | .mdata _ b => exprContainsLvlParam b n
  | .letE _ t v b _ => exprContainsLvlParam t n || exprContainsLvlParam v n || exprContainsLvlParam b n
  | .app f a => exprContainsLvlParam f n || exprContainsLvlParam a n
  | .proj _ _ b => exprContainsLvlParam b n
  | .const _ lvls => lvls.any (levelContainsParam · n)
  | .sort l => levelContainsParam l n
  | _ => false

structure TransCtx where
  constSym : String := ""
  constNameOrig : Name := .anonymous
  noLVarNormalize : Bool := false
  env : Environment
  fvars : Array Expr := #[]
  fvarTypes : Std.HashMap Name DkExpr := {}
  lvars : Std.HashMap Name (Array Expr × Array Name × String) := {}
  lvlParams : Array Name := #[]

structure TransState where
  consts : Std.HashMap String DkConst := {}
  constOrder : Array String := #[]
  auxLvls : Std.HashMap String DkConst := {}
  auxLvlOrder : Array String := #[]
  lvlAuxCache : Std.HashMap (Level × List (Name × Nat)) String := {}
  fvarUserNames : Std.HashMap Name Name := {}
  numLvlAux : Nat := 0
  numLets : Nat := 0

abbrev TransM := ReaderT TransCtx (StateRefT TransState MetaM)

private def tthrow {α : Type} (msg : String) : TransM α := do
  throwError s!"{msg} (while translating {(← read).constNameOrig})"

private def recordConst (c : DkConst) : TransM Unit := do
  modify fun s =>
    let existed := s.consts.contains c.sym
    { s with
      consts := s.consts.insert c.sym c
      constOrder := if existed then s.constOrder else s.constOrder.push c.sym }

private def recordAuxLvl (sym : String) (c : DkConst) : TransM Unit := do
  modify fun s =>
    let existed := s.auxLvls.contains sym
    { s with
      auxLvls := s.auxLvls.insert sym c
      auxLvlOrder := if existed then s.auxLvlOrder else s.auxLvlOrder.push sym }

private def recordBinderUserName (id : Name) (userName : Name) : TransM Unit := do
  modify fun s => { s with fvarUserNames := s.fvarUserNames.insert id userName }

private def withLvlParams {α : Type} (params : List Name) (m : TransM α) : TransM α :=
  withReader (fun ctx => { ctx with lvlParams := params.toArray }) m

private def withNoLVarNormalize {α : Type} (m : TransM α) : TransM α :=
  withReader (fun ctx => { ctx with noLVarNormalize := true }) m

private def withResetCtx {α : Type} (m : TransM α) : TransM α :=
  withReader (fun ctx => { ctx with fvars := #[], fvarTypes := {}, lvars := {}, lvlParams := #[], noLVarNormalize := false }) m

private def withNewConstant {α : Type} (orig : Name) (m : TransM α) : TransM α := do
  let sym := encodeLeanName orig
  let savedLets := (← get).numLets
  modify fun s => { s with numLets := 0 }
  let res ← withReader (fun ctx => { ctx with constSym := sym, constNameOrig := orig }) m
  modify fun s => { s with numLets := savedLets }
  return res

/-! ## Level Translation (`lean2dk/Dedukti/Encoding.lean` + `Trans.lean:38–111`) -/

private partial def dkLevelToExpr (lv : DkLevel) : TransM DkExpr := do
  match lv with
  | .z => return .const "lvl.z"
  | .s a => return .app (.const "lvl.s") (← dkLevelToExpr a)
  | .max a b => return .appN (.const "lvl.max") [← dkLevelToExpr a, ← dkLevelToExpr b]
  | .imax a b => return .appN (.const "lvl.imax") [← dkLevelToExpr a, ← dkLevelToExpr b]
  | .var n i =>
    if (← read).noLVarNormalize then
      return .app (.const "normalize.maxS") (.var n)
    else
      return .appN (.const "lvl.var") [natToDkExpr i, .var n]
  | .inst a => return .app (.const "lvl.inst") (← dkLevelToExpr a)
  | .aux auxSym ps =>
    return .appN (.const s!"AuxLvls.{auxSym}") (ps.toList.map DkExpr.var)

private def fromLevelParam (p : Name) : TransM DkLevel := do
  let params := (← read).lvlParams
  let mut idx? : Option Nat := none
  for i in [:params.size] do
    if params[i]! == p then idx? := some i; break
  let some idx := idx? | tthrow s!"unknown_level_param:{p}"
  return .var p idx

private partial def fromLevelCore (useAux : Bool) (l : Level) : TransM DkLevel := do
  if let .param p := l then
    return ← fromLevelParam p
  if useAux && !(← read).noLVarNormalize then
    if let .zero := l then return .z
    let mut usedIdxs : Array (Name × Nat) := #[]
    let params := (← read).lvlParams
    for i in [:params.size] do
      let p := params[i]!
      if levelContainsParam l p then
        usedIdxs := usedIdxs.push (p, i)
    let usedParams := usedIdxs.map (·.1)
    let cacheKey := (l, usedIdxs.toList)
    let auxSym ← match (← get).lvlAuxCache[cacheKey]? with
      | some sym => pure sym
      | none =>
        let typ : DkExpr := usedParams.foldr (init := .const "lvl.Lvl") fun n curr =>
          .pi n (.const "lvl.Lvl") curr
        let valLvl : DkLevel ← match l with
          | .zero => pure .z
          | .succ a => pure (.s (← fromLevelCore true a))
          | .max a b => pure (.max (← fromLevelCore true a) (← fromLevelCore true b))
          | .imax a b => pure (.imax (← fromLevelCore true a) (← fromLevelCore true b))
          | .param p => fromLevelParam p
          | .mvar _ => tthrow "refused:level_mvar"
        let valBody ← dkLevelToExpr valLvl
        let val : DkExpr := usedParams.foldr (init := valBody) fun n curr =>
          .lam n curr (.const "lvl.Lvl")
        let k := (← get).numLvlAux
        let sym := s!"l_{k}"
        modify fun s => {
          s with
          numLvlAux := k + 1
          lvlAuxCache := s.lvlAuxCache.insert cacheKey sym
        }
        recordAuxLvl sym (.definable sym typ [{ vars := [], lhs := .const sym, rhs := val }])
        pure sym
    return .aux auxSym usedParams
  else
    match l with
    | .zero => return .z
    | .succ a => return .s (← fromLevelCore false a)
    | .max a b => return .max (← fromLevelCore false a) (← fromLevelCore false b)
    | .imax a b => return .imax (← fromLevelCore false a) (← fromLevelCore false b)
    | .param p => fromLevelParam p
    | .mvar _ => tthrow "refused:level_mvar"

private def fromLevel (l : Level) : TransM DkExpr := do
  dkLevelToExpr (← fromLevelCore true l)

private def leanLevelOfType (ty : Expr) : TransM Level := do
  let tySort ← whnf (← inferType ty)
  match tySort with
  | .sort l => return l
  | _ => tthrow s!"expected_sort_got:{tySort.ctorName}"

private def dkLevelOfType (ty : Expr) : TransM DkExpr := do
  fromLevel (← leanLevelOfType ty)

private partial def withDupLocalDeclsLoop {α : Type} (origVars acc : Array Expr)
    (k : Array Expr → TransM α) : TransM α := do
  if h : acc.size < origVars.size then
    let orig := origVars[acc.size]
    let origTy ← inferType orig
    let ty := origTy.replaceFVars origVars[:acc.size] acc
    withLocalDeclD `dup ty fun v =>
      withDupLocalDeclsLoop origVars (acc.push v) k
  else
    k acc

private def withDupLocalDecls {α : Type} (origVars : Array Expr)
    (k : Array Expr → TransM α) : TransM α :=
  withDupLocalDeclsLoop origVars #[] k

private def natLitToCtor : Nat → Expr
  | 0 => .const ``Nat.zero []
  | n + 1 => .app (.const ``Nat.succ []) (natLitToCtor n)

/-! ## Expression & Constant Translation (`lean2dk/Dedukti/Trans.lean:146–418`) -/

mutual

partial def ensureNatLitConst (n : Nat) : TransM String := do
  let sym := encodeNatLitSym n
  if (← get).consts.contains sym then return sym
  let ty ← withResetCtx do
    fromExprAsType (.const ``Nat [])
  let rhs ← withResetCtx do
    fromExpr (natLitToCtor n)
  recordConst (.definable sym ty [{ vars := [], lhs := .const sym, rhs }])
  return sym

partial def ensureProjConst (structName : Name) (idx : Nat) : TransM String := do
  let env := (← read).env
  let some (ConstantInfo.inductInfo iVal) := env.find? structName
    | tthrow s!"refused:invalid_proj:{structName}.{idx}"
  if iVal.ctors.length != 1 || iVal.numIndices != 0 || iVal.all.length > 1 then
    tthrow s!"refused:invalid_proj:{structName}.{idx}"
  let sym := encodeProjSym structName idx iVal.numParams
  if (← get).consts.contains sym then return sym
  let ctorName := iVal.ctors[0]!
  let some (ConstantInfo.ctorInfo cVal) := env.find? ctorName
    | tthrow s!"refused:missing_ctor:{ctorName}"
  if idx >= cVal.numFields then
    tthrow s!"refused:invalid_proj:{structName}.{idx}"
  -- Pre-register placeholder to break any accidental cycle, and ensure earlier projections exist
  for j in [:idx] do
    let _ ← ensureProjConst structName j
  recordConst (.static sym .type)
  let c ← withResetCtx $ withLvlParams iVal.levelParams do
    let lvls := iVal.levelParams.map Level.param
    let ctorTy := cVal.type.instantiateLevelParams cVal.levelParams lvls
    forallBoundedTelescope ctorTy (some (cVal.numParams + cVal.numFields)) fun ctorVars structApp => do
      let paramVars := ctorVars[:cVal.numParams].toArray
      let fieldVars := ctorVars[cVal.numParams:].toArray
      -- 1. Build `projSym` Dedukti type: `u_0:Lvl -> .. -> p_0:P_0 -> .. -> s:(S p_0..) -> F_idx[f_j := s.j]`
      let projType ← withLocalDeclD `s structApp fun sVar => do
        let rawFieldTy ← inferType fieldVars[idx]!
        let prevFields := fieldVars[:idx].toArray
        let projSubsts : Array Expr := (List.range idx).toArray.map fun j => .proj structName j sVar
        let retLeanTy := rawFieldTy.replaceFVars prevFields projSubsts
        let allDomVars := paramVars.push sVar
        withTypedFVars allDomVars do
          let retDk ← fromExprAsType retLeanTy
          let piParams ← allDomVars.foldrM (init := retDk) fun fv acc => do
            let fvId := fv.fvarId!.name
            let some domDk := (← read).fvarTypes[fvId]? | tthrow "missing_fvar_type"
            return .pi fvId domDk acc
          return iVal.levelParams.foldr (fun u acc => .pi u (.const "lvl.Lvl") acc) piParams
      -- 2. Build left-linearized projection rule:
      --    `[lvls, dupParams, ctorVars] Lp_idx_np_S (inst (maxS u)).. dupParams (C (inst (maxS u)).. paramVars fieldVars) --> fieldVars[idx]`
      let rule ← withDupLocalDecls paramVars fun dupParamVars => do
        let allRuleVars := dupParamVars ++ ctorVars
        withTypedFVars allRuleVars $ withNoLVarNormalize do
          let lvlArgs ← lvls.mapM fun l => do
            return .app (.const "lvl.inst") (← fromLevel l)
          let dupArgs := dupParamVars.toList.map fun v => DkExpr.var v.fvarId!.name
          let ctorAppLean := mkAppN (.const ctorName lvls) ctorVars
          let ctorAppDk ← fromExpr ctorAppLean
          let lhs := DkExpr.appN (.const sym) (lvlArgs ++ dupArgs ++ [ctorAppDk])
          let rhs := DkExpr.var fieldVars[idx]!.fvarId!.name
          let vars := iVal.levelParams ++ allRuleVars.toList.map (·.fvarId!.name)
          return { vars, lhs, rhs : DkRule }
      return DkConst.definable sym projType [rule]
  recordConst c
  return sym

partial def fromExpr (e : Expr) : TransM DkExpr := do
  match e with
  | .bvar _ => tthrow "unexpected_loose_bvar"
  | .sort lvl =>
    return .app (.const "enc.Sort") (← fromLevel lvl)
  | .const name lvls =>
    let sym := encodeLeanName name
    let lvlArgs ← lvls.mapM fun l => do
      return .app (.const "lvl.inst") (← fromLevel l)
    return .appN (.const sym) lvlArgs
  | .app fnc arg =>
    if (← read).noLVarNormalize && fnc.isLambda then
      return ← fromExpr (← Core.betaReduce e)
    return .app (← fromExpr fnc) (← fromExpr arg)
  | .lam _ _ _ _ =>
    lambdaTelescope e fun domVars bod => do
      let bodDk ← withTypedFVars domVars (fromExpr bod)
      let mut curr := bodDk
      let mut k := domVars.size
      while k > 0 do
        k := k - 1
        let v := domVars[k]!
        let decl ← getFVarLocalDecl v
        recordBinderUserName v.fvarId!.name decl.userName
        let domDk ← withTypedFVars domVars[:k].toArray (fromExprAsType decl.type)
        curr := .lam v.fvarId!.name curr domDk
      return curr
  | .forallE _ _ _ _ =>
    forallTelescope e fun domVars img => do
      let imgDk ← withTypedFVars domVars (fromExpr img)
      let mut s2 ← withTypedFVars domVars (leanLevelOfType img)
      let mut curr := imgDk
      let mut k := domVars.size
      while k > 0 do
        k := k - 1
        let v := domVars[k]!
        let decl ← getFVarLocalDecl v
        recordBinderUserName v.fvarId!.name decl.userName
        let dom := decl.type
        let (s1, s1Dk, s2Dk, s3Dk, domExprDk, domTyDk) ← withTypedFVars domVars[:k].toArray do
          let s1 ← leanLevelOfType dom
          let s3 : Level := .imax s1 s2
          pure (s1, ← fromLevel s1, ← fromLevel s2, ← fromLevel s3, ← fromExpr dom, ← fromExprAsType dom)
        curr := .appN (.const "enc.Pi") [s1Dk, s2Dk, s3Dk, domExprDk, .lam v.fvarId!.name curr domTyDk]
        s2 := .imax s1 s2
      return curr
  | .letE userName t val bod _ =>
    withLetDecl userName t val fun x => do
      let tSort ← inferType t
      let bodInst := bod.instantiate1 x
      let checkHas (doms : Array Expr) (p : Expr → Bool) : Bool :=
        p val || p t || p tSort || doms.any p
      let mut doms : Array Expr := #[]
      let mut usedFVars : NameSet := {}
      let ctxFVars := (← read).fvars
      let mut idx := ctxFVars.size
      while idx > 0 do
        idx := idx - 1
        let fv := ctxFVars[idx]!
        if checkHas doms (·.containsFVar fv.fvarId!) then
          doms := doms.push (← inferType fv)
          usedFVars := usedFVars.insert fv.fvarId!.name
      for (lvId, (fvDeps, _, _)) in (← read).lvars.toList do
        if checkHas doms (·.containsFVar ⟨lvId⟩) then
          for fv in fvDeps do
            if !usedFVars.contains fv.fvarId!.name then
              doms := doms.push (← inferType fv)
              usedFVars := usedFVars.insert fv.fvarId!.name
      let fvarsList := ctxFVars.toList.filter (fun fv => usedFVars.contains fv.fvarId!.name)
      let mut usedLvls : NameSet := {}
      for lp in (← read).lvlParams do
        if checkHas doms (exprContainsLvlParam · lp) then
          usedLvls := usedLvls.insert lp
      let lvlParamsList := (← read).lvlParams.toList.filter (usedLvls.contains ·)
      let letIdx := (← get).numLets
      modify fun s => { s with numLets := letIdx + 1 }
      let letSym := encodeLetSym (← read).constNameOrig letIdx
      let letConst ← withLvlParams lvlParamsList do
        let tTrans ← fromExprAsType t
        let typ ← fvarsList.foldrM (init := tTrans) fun fv acc => do
          let domTrans ← fromExprAsType (← inferType fv)
          return .pi fv.fvarId!.name domTrans acc
        let typ := lvlParamsList.foldr (fun n acc => .pi n (.const "lvl.Lvl") acc) typ
        let valTrans ← fromExpr val
        let vars := lvlParamsList ++ fvarsList.map (·.fvarId!.name)
        let lvlVars := lvlParamsList.map DkExpr.var
        let fvVars ← fvarsList.mapM fromExpr
        let lhs := DkExpr.appN (.const letSym) (lvlVars ++ fvVars)
        return DkConst.definable letSym typ [{ vars, lhs, rhs := valTrans }]
      recordConst letConst
      -- Build call `letAppDk` at current context levels + fvars, and wrap in `enc.let_in` for lossless ReadBack
      let lvlCallArgs ← lvlParamsList.mapM fun lp => do
        return .app (.const "lvl.inst") (← fromLevel (.param lp))
      let fvCallArgs := fvarsList.map (fun fv => DkExpr.var fv.fvarId!.name)
      let letAppDk := DkExpr.appN (.const letSym) (lvlCallArgs ++ fvCallArgs)
      let s1Dk ← dkLevelOfType t
      let tDk ← fromExpr t
      let tElDk := DkExpr.appN (.const "enc.El") [s1Dk, tDk]
      let newLVars := (← read).lvars.insert x.fvarId!.name (fvarsList.toArray, lvlParamsList.toArray, letSym)
      let (bSortDk, bTypeDk, bodDk) ← withReader (fun ctx => { ctx with lvars := newLVars }) do
        let bTy ← inferType bodInst
        let s2Dk ← dkLevelOfType bTy
        let bTyDk ← fromExpr bTy
        let bodDk ← fromExpr bodInst
        pure (s2Dk, bTyDk, bodDk)
      let dummyBinderId ← mkFreshId
      recordBinderUserName dummyBinderId userName
      return .appN (.const "enc.let_in") [s1Dk, bSortDk, tDk, bTypeDk, letAppDk, .lam dummyBinderId bodDk tElDk]
  | .lit (.strVal _) => tthrow "refused:str_literal"
  | .lit (.natVal n) =>
    if (← read).noLVarNormalize then
      fromExpr (natLitToCtor n)
    else
      let sym ← ensureNatLitConst n
      return .const sym
  | .proj structName idx s =>
    let sTy ← whnf (← inferType s)
    let .const indName lvls := sTy.getAppFn
      | tthrow s!"refused:invalid_proj_nonconst:{structName}.{idx}"
    let some (ConstantInfo.inductInfo iVal) := (← read).env.find? indName
      | tthrow s!"refused:invalid_proj_unknown:{indName}.{idx}"
    let params := sTy.getAppArgs[:iVal.numParams].toArray
    let projSym ← ensureProjConst indName idx
    let lvlArgs ← lvls.mapM fun l => do
      return .app (.const "lvl.inst") (← fromLevel l)
    let paramArgs ← params.toList.mapM fromExpr
    let sArg ← fromExpr s
    return .appN (.const projSym) (lvlArgs ++ paramArgs ++ [sArg])
  | e@(.fvar id) =>
    if (← read).fvars.any (fun fv => fv == e) then
      return .var id.name
    else
      match (← read).lvars[id.name]? with
      | some (fvars, lvlParams, letSym) =>
        let lvlArgs ← lvlParams.toList.mapM fun lp => do
          return .app (.const "lvl.inst") (← fromLevel (.param lp))
        let head := DkExpr.appN (.const letSym) lvlArgs
        return fvars.foldl (fun acc fv => .app acc (.var fv.fvarId!.name)) head
      | none => tthrow s!"unknown_fvar:{id.name}"
  | .mvar _ => tthrow "refused:mvar"
  | .mdata _ inner => fromExpr inner

partial def fromExprAsType (e : Expr) : TransM DkExpr := do
  let lvl ← dkLevelOfType e
  let eDk ← fromExpr e
  return .appN (.const "enc.El") [lvl, eDk]

partial def withTypedFVars {α : Type} (fvars : Array Expr) (m : TransM α) : TransM α := do
  let mut newTypes : Std.HashMap Name DkExpr := {}
  let mut accFVars : Array Expr := #[]
  for fv in fvars do
    let decl ← getFVarLocalDecl fv
    recordBinderUserName fv.fvarId!.name decl.userName
    let tyDk ← withReader (fun ctx => {
      ctx with
      fvars := ctx.fvars ++ accFVars
      fvarTypes := newTypes.fold (fun m k v => m.insert k v) ctx.fvarTypes
    }) (fromExprAsType decl.type)
    newTypes := newTypes.insert fv.fvarId!.name tyDk
    accFVars := accFVars.push fv
  withReader (fun ctx => {
    ctx with
    fvars := ctx.fvars ++ accFVars
    fvarTypes := newTypes.fold (fun m k v => m.insert k v) ctx.fvarTypes
  }) m

partial def translateConstantInfo (ci : ConstantInfo) : TransM DkConst := do
  withNewConstant ci.name $ withResetCtx $ withLvlParams ci.levelParams do
    let sym := (← read).constSym
    let nameOrig := (← read).constNameOrig
    let typeBody ← fromExprAsType ci.type
    let declTy := ci.levelParams.foldr (fun u acc => .pi u (.const "lvl.Lvl") acc) typeBody
    match ci with
    | .axiomInfo _ => return .static sym declTy
    | .inductInfo _ => return .static sym declTy
    | .ctorInfo _ => return .static sym declTy
    | .opaqueInfo _ => tthrow s!"refused:opaque_const:{nameOrig}"
    | .defnInfo val =>
      let vBody ← fromExpr val.value
      let vFull := ci.levelParams.foldr (fun u acc => .lam u acc (.const "lvl.Lvl")) vBody
      return .definable sym declTy [{ vars := [], lhs := .const sym, rhs := vFull }]
    | .thmInfo val =>
      let vBody ← fromExpr val.value
      let vFull := ci.levelParams.foldr (fun u acc => .lam u acc (.const "lvl.Lvl")) vBody
      return .definable sym declTy [{ vars := [], lhs := .const sym, rhs := vFull }]
    | .quotInfo val =>
      match val.kind with
      | .type | .ctor => return .static sym declTy
      | .ind | .lift =>
        forallTelescope ci.type fun domVars _ => do
          let lvls := ci.levelParams.map Level.param
          withDupLocalDecls domVars[:domVars.size - 1].toArray fun params => do
            withDupLocalDecls domVars[:2].toArray fun instParams => do
              let dom0Ty ← inferType domVars[0]!
              withLocalDeclD `qArg dom0Ty fun instArg => do
                let ctorAppLean := mkAppN (.const `Quot.mk [lvls[0]!]) (instParams.push instArg)
                let lhsLean := mkAppN (.const nameOrig lvls) (params.push ctorAppLean)
                let rhsLean := mkApp params[3]! instArg
                let allVars := params ++ instParams ++ #[instArg]
                let (lhs, rhs) ← withTypedFVars allVars $ withNoLVarNormalize do
                  pure (← fromExpr lhsLean, ← fromExpr rhsLean)
                let vars := ci.levelParams ++ allVars.toList.map (·.fvarId!.name)
                return .definable sym declTy [{ vars, lhs, rhs }]
    | .recInfo val =>
      let lvls := ci.levelParams.map Level.param
      let mut rules : List DkRule := []
      for r in val.rules do
        let rule ← lambdaTelescope r.rhs fun domVars bod => do
          let outType ← inferType bod
          let outArgs := outType.getAppArgs
          let idxArgsOrig := if outArgs.size > 1 then outArgs[:outArgs.size - 1].toArray else #[]
          let ctorAppOrig := outArgs[outArgs.size - 1]!
          -- Deducteam/lean2dk@8cb68863edbd9af3e1f626080a8f0ef8bc401240 uses
          -- the constructor's indices to avoid solving index equations in the checker.
          withDupLocalDecls domVars[:val.numParams].toArray fun newParamVars => do
            let replaceParams (e : Expr) : Expr :=
              e.replaceFVars domVars[:val.numParams].toArray newParamVars
            let ctorAppLean := replaceParams ctorAppOrig
            let idxArgsLean := idxArgsOrig.map replaceParams
            let lhsLean := mkAppN (.const nameOrig lvls)
              (domVars[:domVars.size - r.nfields].toArray ++ idxArgsLean ++ #[ctorAppLean])
            let (lhs, rhs) ← withTypedFVars (domVars ++ newParamVars) $ withNoLVarNormalize do
              pure (← fromExpr lhsLean, ← fromExpr bod)
            let vars := ci.levelParams ++ (domVars ++ newParamVars).toList.map (·.fvarId!.name)
            return { vars, lhs, rhs : DkRule }
        rules := rules ++ [rule]
      return .definable sym declTy rules

end

/-! ## Dependency-Ordered Dedukti Printer (`lean2dk/Dedukti/Print.lean`) -/

private def isPreludeSym (sym : String) : Bool :=
  sym.startsWith "bool." || sym.startsWith "nat." || sym.startsWith "lvl." ||
  sym.startsWith "sublvl." || sym.startsWith "normalize." || sym.startsWith "enc." ||
  sym.startsWith "AuxLvls."

private def needsFnParens : DkExpr → Bool
  | .lam .. | .pi .. => true
  | _ => false

private def needsArgParens : DkExpr → Bool
  | .app .. | .lam .. | .pi .. => true
  | _ => false

private def needsDomParens : DkExpr → Bool
  | .app .. | .lam .. | .pi .. => true
  | _ => false

private def printDkExpr (localModPrefix : String) (fvarUserNames : Std.HashMap Name Name)
    (lvlParamSet : NameSet) (lvl : Nat) (varMap : Std.HashMap Name String)
    (e : DkExpr) : Except String String := do
  match e with
  | .var n =>
    let some b := varMap[n]? | throw s!"unbound_dk_var:{n}"
    return b
  | .const sym =>
    if !localModPrefix.isEmpty && sym.startsWith localModPrefix then
      return sym.drop localModPrefix.length
    return sym
  | .type => return "Type"
  | .kind => return "Kind"
  | .app fn arg =>
    let fnS ← printDkExpr localModPrefix fvarUserNames lvlParamSet lvl varMap fn
    let argS ← printDkExpr localModPrefix fvarUserNames lvlParamSet lvl varMap arg
    let fnW := if needsFnParens fn then s!"({fnS})" else fnS
    let argW := if needsArgParens arg then s!"({argS})" else argS
    return s!"{fnW} {argW}"
  | .lam n bod typ =>
    let bSym :=
      if lvlParamSet.contains n then encodeLvlParam n
      else encodeBinderSym lvl (fvarUserNames[n]?.getD `x)
    let typS ← printDkExpr localModPrefix fvarUserNames lvlParamSet lvl varMap typ
    let typW := if match typ with | .pi .. | .lam .. => true | _ => false then s!"({typS})" else typS
    let bodS ← printDkExpr localModPrefix fvarUserNames lvlParamSet (lvl + 1) (varMap.insert n bSym) bod
    return s!"{bSym} : {typW} => {bodS}"
  | .pi n dom img =>
    let bSym :=
      if lvlParamSet.contains n then encodeLvlParam n
      else encodeBinderSym lvl (fvarUserNames[n]?.getD `x)
    let domS ← printDkExpr localModPrefix fvarUserNames lvlParamSet lvl varMap dom
    let domW := if needsDomParens dom then s!"({domS})" else domS
    let imgS ← printDkExpr localModPrefix fvarUserNames lvlParamSet (lvl + 1) (varMap.insert n bSym) img
    return s!"{bSym}:{domW} -> {imgS}"

private partial def collectDkSyms (localModPrefix : String) (e : DkExpr) (acc : Std.HashSet String) : Std.HashSet String :=
  match e with
  | .const sym =>
    if !localModPrefix.isEmpty && sym.startsWith localModPrefix then
      acc.insert (sym.drop localModPrefix.length)
    else if isPreludeSym sym then acc
    else acc.insert sym
  | .app f a => collectDkSyms localModPrefix a (collectDkSyms localModPrefix f acc)
  | .lam _ b t => collectDkSyms localModPrefix t (collectDkSyms localModPrefix b acc)
  | .pi _ d i => collectDkSyms localModPrefix i (collectDkSyms localModPrefix d acc)
  | _ => acc

private structure PrintSt where
  declared : Std.HashSet String := {}
  completed : Std.HashSet String := {}
  visiting : Std.HashSet String := {}
  lines : Array String := #[]

private partial def ensureComplete (localModPrefix : String)
    (fvarUserNames : Std.HashMap Name Name)
    (lvlParamsBySym : Std.HashMap String NameSet)
    (constMap : Std.HashMap String DkConst)
    (sym : String) : StateT PrintSt (Except String) Unit := do
  if (← get).completed.contains sym then return ()
  let some c := constMap[sym]? | return ()
  if (← get).visiting.contains sym then
    if (← get).declared.contains sym then return ()
    throw s!"refused:cyclic_type_dependency:{sym}"
  modify fun st => { st with visiting := st.visiting.insert sym }

  let printTypeOf (s : String) (ty : DkExpr) : Except String String := do
    let lps := lvlParamsBySym[s]?.getD {}
    printDkExpr localModPrefix fvarUserNames lps 0 {} ty

  let printRuleOf (s : String) (r : DkRule) : Except String String := do
    let lps := if r.vars.isEmpty then lvlParamsBySym[s]?.getD {} else {}
    let mut vmap : Std.HashMap Name String := {}
    let mut vnames : List String := []
    for i in [:r.vars.length] do
      let vn := s!"x{i}"
      vnames := vnames ++ [vn]
      vmap := vmap.insert r.vars[i]! vn
    let lhsS ← printDkExpr localModPrefix fvarUserNames lps r.vars.length vmap r.lhs
    let rhsS ← printDkExpr localModPrefix fvarUserNames lps r.vars.length vmap r.rhs
    return s!"[{String.intercalate ", " vnames}] {lhsS} --> {rhsS}."

  match c with
  | .static s ty =>
    for dep in (collectDkSyms localModPrefix ty {}).toList do
      if dep != s then ensureComplete localModPrefix fvarUserNames lvlParamsBySym constMap dep
    if !(← get).declared.contains s then
      let ln ← MonadLift.monadLift (printTypeOf s ty)
      modify fun st => { st with lines := st.lines.push s!"{s} : {ln}.", declared := st.declared.insert s }
    modify fun st => { st with completed := st.completed.insert s }
  | .definable s ty rules =>
    for dep in (collectDkSyms localModPrefix ty {}).toList do
      if dep != s then ensureComplete localModPrefix fvarUserNames lvlParamsBySym constMap dep
    if !(← get).declared.contains s then
      let ln ← MonadLift.monadLift (printTypeOf s ty)
      modify fun st => { st with lines := st.lines.push s!"def {s} : {ln}.", declared := st.declared.insert s }
    let mut ruleDeps : Std.HashSet String := {}
    for r in rules do
      ruleDeps := collectDkSyms localModPrefix r.rhs (collectDkSyms localModPrefix r.lhs ruleDeps)
    for dep in ruleDeps.toList do
      if dep != s then ensureComplete localModPrefix fvarUserNames lvlParamsBySym constMap dep
    for r in rules do
      let rln ← MonadLift.monadLift (printRuleOf s r)
      modify fun st => { st with lines := st.lines.push rln }
    modify fun st => { st with completed := st.completed.insert s }
  modify fun st => { st with visiting := st.visiting.erase sym }

private def printConstList (localModPrefix : String)
    (fvarUserNames : Std.HashMap Name Name)
    (lvlParamsBySym : Std.HashMap String NameSet)
    (constMap : Std.HashMap String DkConst) (order : Array String) : Except String String := do
  let (_, st) ← (do
    for sym in order do
      ensureComplete localModPrefix fvarUserNames lvlParamsBySym constMap sym
  : StateT PrintSt (Except String) Unit).run {}
  return String.intercalate "\n" st.lines.toList ++ "\n"

/-! ## End-to-End Cone Translation & Emission -/

structure EmittedBundle where
  preludePaths : Array System.FilePath
  auxLvlsPath : System.FilePath
  outDkPath : System.FilePath
  numConeConsts : Nat
  numDkConsts : Nat
  numAuxLvls : Nat

def emitConeToDir (env : Environment) (coneOrder : Array Name) (outDir : System.FilePath) :
    IO (Except String EmittedBundle) := do
  let preludePaths ← writePrelude outDir
  let ctx : TransCtx := { env }
  let coreCtx : Core.Context := { fileName := "<ndjson>", fileMap := default, maxHeartbeats := 0 }
  let coreState : Core.State := { env }
  let mut lvlParamsBySym : Std.HashMap String NameSet := {}
  for nm in coneOrder do
    if let some ci := env.find? nm then
      let s := ci.levelParams.foldl (fun acc u => acc.insert u) NameSet.empty
      lvlParamsBySym := lvlParamsBySym.insert (encodeLeanName nm) s
      if let .inductInfo iv := ci then
        if iv.ctors.length == 1 then
          if let some (ConstantInfo.ctorInfo cv) := env.find? iv.ctors[0]! then
            for j in [:cv.numFields] do
              lvlParamsBySym := lvlParamsBySym.insert (encodeProjSym nm j iv.numParams) s

  let act : MetaM (Except String TransState) := do
    try
      let (_, st) ← (do
        for nm in coneOrder do
          if let some ci := env.find? nm then
            let c ← translateConstantInfo ci
            recordConst c
      : TransM Unit).run ctx |>.run {}
      return .ok st
    catch ex =>
      let msg ← ex.toMessageData.toString
      return .error msg

  let (res, _) ← act.run'.toIO coreCtx coreState
  let st ← match res with
    | .ok st => pure st
    | .error e => return .error e

  -- Also register level parameter sets for `AuxLvls` symbols
  let mut auxLvlParams : Std.HashMap String NameSet := {}
  for ((_, usedIdxs), sym) in st.lvlAuxCache.toList do
    let s := usedIdxs.foldl (fun acc (u, _) => acc.insert u) NameSet.empty
    auxLvlParams := auxLvlParams.insert sym s

  let auxBody ← match printConstList "AuxLvls." st.fvarUserNames auxLvlParams st.auxLvls st.auxLvlOrder with
    | .ok b => pure b
    | .error e => return .error e
  let outBody ← match printConstList "" st.fvarUserNames lvlParamsBySym st.consts st.constOrder with
    | .ok b => pure b
    | .error e => return .error e

  let auxHeader := "#REQUIRE bool.\n#REQUIRE nat.\n#REQUIRE lvl.\n#REQUIRE sublvl.\n#REQUIRE normalize.\n#REQUIRE enc.\n\n"
  let outHeader := auxHeader ++ "#REQUIRE AuxLvls.\n\n"
  let auxPath := outDir / "AuxLvls.dk"
  let outPath := outDir / "Out.dk"
  IO.FS.writeFile auxPath (auxHeader ++ auxBody)
  IO.FS.writeFile outPath (outHeader ++ outBody)
  return .ok {
    preludePaths
    auxLvlsPath := auxPath
    outDkPath := outPath
    numConeConsts := coneOrder.size
    numDkConsts := st.constOrder.size
    numAuxLvls := st.auxLvlOrder.size
  }

end Rsx.ToDedukti
