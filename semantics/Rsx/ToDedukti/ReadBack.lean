-- provenance: DK-ALIGN-0 Item E4 ReadBack over semantics/Rsx/FromDedukti/batch/ByteReader.lean
-- (interprets lean2dk's enc/lvl/AuxLvls encoding back into Lean.Expr to verify statement_q & proof_q)
import Lean
import Reader
import ByteReader
import Types
import NdjsonEnv

set_option autoImplicit false

namespace Rsx.ToDedukti

open Lean (Name Level Expr ConstantInfo mkAppN)
open Rsx.FromDedukti (Term Command)
open Rsx.FromDedukti.Batch (readBytes)

/-! ## Spine & Substitution Helpers over `Rsx.FromDedukti.Term` -/

private def unwrapSpine (t : Term) : Term × Array Term := Id.run do
  let mut cur := t
  let mut rev : Array Term := #[]
  while true do
    match cur with
    | .app f a => rev := rev.push a; cur := f
    | _ => break
  return (cur, rev.reverse)

private partial def substTermVars (vmap : Std.HashMap String Term) (t : Term) : Term :=
  match t with
  | .type => .type
  | .name s => vmap[s]?.getD (.name s)
  | .app f a => .app (substTermVars vmap f) (substTermVars vmap a)
  | .lam b dom body =>
    let vmap' := vmap.erase b
    .lam b (dom.map (substTermVars vmap)) (substTermVars vmap' body)
  | .pi b dom body =>
    let vmap' := match b with | some x => vmap.erase x | none => vmap
    .pi b (substTermVars vmap dom) (substTermVars vmap' body)
  | .letIn b dom val body =>
    let vmap' := vmap.erase b
    .letIn b (substTermVars vmap dom) (substTermVars vmap val) (substTermVars vmap' body)

private partial def termEq (a b : Term) : Bool :=
  match a, b with
  | .type, .type => true
  | .name x, .name y => x == y
  | .app f1 a1, .app f2 a2 => termEq f1 f2 && termEq a1 a2
  | .lam b1 d1 x1, .lam b2 d2 x2 =>
    b1 == b2 &&
    (match d1, d2 with | none, none => true | some u, some v => termEq u v | _, _ => false) &&
    termEq x1 x2
  | .pi b1 d1 x1, .pi b2 d2 x2 => b1 == b2 && termEq d1 d2 && termEq x1 x2
  | .letIn b1 d1 v1 x1, .letIn b2 d2 v2 x2 =>
    b1 == b2 && termEq d1 d2 && termEq v1 v2 && termEq x1 x2
  | _, _ => false

private partial def replaceSubterm (target replacement : Term) (t : Term) : Term :=
  if termEq t target then replacement
  else match t with
  | .type => .type
  | .name s => .name s
  | .app f a => .app (replaceSubterm target replacement f) (replaceSubterm target replacement a)
  | .lam b dom body =>
    .lam b (dom.map (replaceSubterm target replacement)) (replaceSubterm target replacement body)
  | .pi b dom body =>
    .pi b (replaceSubterm target replacement dom) (replaceSubterm target replacement body)
  | .letIn b dom val body =>
    .letIn b (replaceSubterm target replacement dom)
      (replaceSubterm target replacement val) (replaceSubterm target replacement body)

/-! ## Read-Back Environment Extracted from `AuxLvls.dk` + `Out.dk` -/

structure ReadBackEnv where
  auxLvlRhs : Std.HashMap String Term := {}
  letRules : Std.HashMap String (Array String × Term) := {}
  declTypes : Std.HashMap String Term := {}
  declValues : Std.HashMap String Term := {}

def loadReadBackEnv (auxPath outPath : System.FilePath) : IO (Except String ReadBackEnv) := do
  let auxBytes ← IO.FS.readBinFile auxPath
  let outBytes ← IO.FS.readBinFile outPath
  let auxCmds ← match readBytes auxBytes with
    | .ok cs => pure cs
    | .error e => return .error s!"readback_parse_aux:{e}"
  let outCmds ← match readBytes outBytes with
    | .ok cs => pure cs
    | .error e => return .error s!"readback_parse_out:{e}"
  let mut rb : ReadBackEnv := {}
  for cmd in auxCmds do
    if let .rule [] (.name sym) rhs := cmd then
      rb := { rb with auxLvlRhs := rb.auxLvlRhs.insert sym rhs }
  for cmd in outCmds do
    match cmd with
    | .decl sym _ (some ty) val? =>
      rb := { rb with declTypes := rb.declTypes.insert sym ty }
      if let some v := val? then
        rb := { rb with declValues := rb.declValues.insert sym v }
    | .rule ctx lhs rhs =>
      let (head, args) := unwrapSpine lhs
      if let .name sym := head then
        if ctx.isEmpty && args.isEmpty then
          rb := { rb with declValues := rb.declValues.insert sym rhs }
        else if isLetSym sym then
          let pnames ← match args.toList.mapM (fun a => match a with | .name v => some v | _ => none) with
            | some vs => pure vs.toArray
            | none => return .error s!"readback_bad_let_lhs:{sym}"
          rb := { rb with letRules := rb.letRules.insert sym (pnames, rhs) }
    | _ => pure ()
  return .ok rb

/-! ## Level & Expression Decoders (Inverse of `lean2dk`'s `Encoding` + `Trans`) -/

private partial def decodeLevel (rb : ReadBackEnv) (lvlEnv : Std.HashMap String Level)
    (t : Term) : Except String Level := do
  let (head, args) := unwrapSpine t
  match head with
  | .name "lvl.z" => return .zero
  | .name "lvl.s" =>
    if args.size != 1 then throw "readback_bad_lvl_s"
    return .succ (← decodeLevel rb lvlEnv args[0]!)
  | .name "lvl.max" =>
    if args.size != 2 then throw "readback_bad_lvl_max"
    return .max (← decodeLevel rb lvlEnv args[0]!) (← decodeLevel rb lvlEnv args[1]!)
  | .name "lvl.imax" =>
    if args.size != 2 then throw "readback_bad_lvl_imax"
    return .imax (← decodeLevel rb lvlEnv args[0]!) (← decodeLevel rb lvlEnv args[1]!)
  | .name "lvl.var" =>
    if args.size != 2 then throw "readback_bad_lvl_var"
    decodeLevel rb lvlEnv args[1]!
  | .name "lvl.inst" =>
    if args.size != 1 then throw "readback_bad_lvl_inst"
    decodeLevel rb lvlEnv args[0]!
  | .name "normalize.maxS" =>
    if args.size != 1 then throw "readback_bad_maxS"
    decodeLevel rb lvlEnv args[0]!
  | .name sym =>
    if let some lv := lvlEnv[sym]? then
      return lv
    if sym.startsWith "AuxLvls." || rb.auxLvlRhs.contains sym then
      let short := if sym.startsWith "AuxLvls." then sym.drop 8 else sym
      let some rhsLam := rb.auxLvlRhs[short]?
        | throw s!"readback_missing_auxlvl:{short}"
      let mut cur := rhsLam
      let mut subEnv := lvlEnv
      for a in args do
        let aLvl ← decodeLevel rb lvlEnv a
        match cur with
        | .lam p _ body =>
          subEnv := subEnv.insert p aLvl
          cur := body
        | _ => throw s!"readback_auxlvl_arity:{short}"
      return ← decodeLevel rb subEnv cur
    if let some p := decodeLvlParam sym then
      return .param p
    throw s!"readback_unknown_lvl_sym:{sym}"
  | _ => throw "readback_bad_lvl_term"

private def isLvlInstTerm (t : Term) : Option Term :=
  match t with
  | .app (.name "lvl.inst") inner => some inner
  | _ => none

private def unwrapElDomain (t : Term) : Except String Term := do
  let (head, args) := unwrapSpine t
  match head with
  | .name "enc.El" =>
    if args.size != 2 then throw "readback_bad_El_arity"
    return args[1]!
  | _ => throw s!"readback_expected_enc_El"

private partial def decodeExpr (rb : ReadBackEnv) (lvlEnv : Std.HashMap String Level)
    (bvars : Array String) (t : Term) : Except String Expr := do
  match t with
  | .lam x (some domEl) body =>
    let domRaw ← unwrapElDomain domEl
    let dom ← decodeExpr rb lvlEnv bvars domRaw
    let body' ← decodeExpr rb lvlEnv (bvars.push x) body
    return .lam (decodeBinderUserName x) dom body' .default
  | .lam _ none _ => throw "readback_untyped_lam"
  | .type => throw "readback_unexpected_Type"
  | .pi _ _ _ => throw "readback_unexpected_raw_pi_inside_expr"
  | .letIn x domEl val body =>
    let domRaw ← unwrapElDomain domEl
    let dom ← decodeExpr rb lvlEnv bvars domRaw
    let val' ← decodeExpr rb lvlEnv bvars val
    let body' ← decodeExpr rb lvlEnv (bvars.push x) body
    return .letE (decodeBinderUserName x) dom val' body' false
  | _ =>
    let (head, args) := unwrapSpine t
    match head with
    | .name "enc.Sort" =>
      if args.size != 1 then throw "readback_bad_Sort"
      return .sort (← decodeLevel rb lvlEnv args[0]!)
    | .name "enc.Pi" =>
      if args.size != 5 then throw "readback_bad_Pi"
      let dom ← decodeExpr rb lvlEnv bvars args[3]!
      let .lam x _ body := args[4]!
        | throw "readback_Pi_expected_lam"
      let body' ← decodeExpr rb lvlEnv (bvars.push x) body
      return .forallE (decodeBinderUserName x) dom body' .default
    | .name "enc.let_in" =>
      if args.size != 6 then throw "readback_bad_let_in"
      let domTerm := args[2]!
      let letAppTerm := args[4]!
      let .lam x _ bodyTerm := args[5]!
        | throw "readback_let_in_expected_lam"
      let (lHead, lArgs) := unwrapSpine letAppTerm
      let .name letSym := lHead
        | throw "readback_let_in_bad_head"
      let some (pvars, letRhs) := rb.letRules[letSym]?
        | throw s!"readback_missing_let_rule:{letSym}"
      if pvars.size != lArgs.size then
        throw s!"readback_let_arity_mismatch:{letSym}"
      let mut vmap : Std.HashMap String Term := {}
      for i in [:pvars.size] do
        let a := match isLvlInstTerm lArgs[i]! with
          | some inner => inner
          | none => lArgs[i]!
        vmap := vmap.insert pvars[i]! a
      let valTerm := substTermVars vmap letRhs
      let dom' ← decodeExpr rb lvlEnv bvars domTerm
      let val' ← decodeExpr rb lvlEnv bvars valTerm
      let restoredBody := replaceSubterm letAppTerm (.name x) bodyTerm
      let body' ← decodeExpr rb lvlEnv (bvars.push x) restoredBody
      return .letE (decodeBinderUserName x) dom' val' body' false
    | .name sym =>
      -- 1. Check local bound variables (innermost first)
      let mut bvarIdx? : Option Nat := none
      let mut k := bvars.size
      while k > 0 do
        k := k - 1
        if bvars[k]! == sym then
          bvarIdx? := some (bvars.size - 1 - k)
          break
      if let some bi := bvarIdx? then
        let decodedArgs ← args.toList.mapM (decodeExpr rb lvlEnv bvars)
        return mkAppN (.bvar bi) decodedArgs.toArray
      -- 2. Check small `Nat` literal symbol `Ln_<n>`
      if let some n := decodeNatLitSym sym then
        let decodedArgs ← args.toList.mapM (decodeExpr rb lvlEnv bvars)
        return mkAppN (.lit (.natVal n)) decodedArgs.toArray
      -- 3. Check synthesized `.proj` symbol `Lp_<idx>_<numParams>_<Lz_S>`
      if let some (idx, numParams, structName) := decodeProjSym sym then
        let mut pos := 0
        while pos < args.size && (isLvlInstTerm args[pos]!).isSome do
          pos := pos + 1
        if pos + numParams >= args.size then
          throw s!"readback_proj_underapplied:{sym}"
        let majorTerm := args[pos + numParams]!
        let majorExpr ← decodeExpr rb lvlEnv bvars majorTerm
        let mut cur : Expr := .proj structName idx majorExpr
        for j in [pos + numParams + 1 : args.size] do
          cur := .app cur (← decodeExpr rb lvlEnv bvars args[j]!)
        return cur
      -- 4. Regular Lean constant `Lz_...`
      if let some cName := decodeLeanName sym then
        let mut lvls : List Level := []
        let mut pos := 0
        while pos < args.size do
          match isLvlInstTerm args[pos]! with
          | some inner =>
            lvls := lvls ++ [← decodeLevel rb lvlEnv inner]
            pos := pos + 1
          | none => break
        let mut cur : Expr := .const cName lvls
        for j in [pos : args.size] do
          cur := .app cur (← decodeExpr rb lvlEnv bvars args[j]!)
        return cur
      throw s!"readback_unrecognized_symbol:{sym}"
    | other =>
      let headExpr ← decodeExpr rb lvlEnv bvars other
      let decodedArgs ← args.toList.mapM (decodeExpr rb lvlEnv bvars)
      return mkAppN headExpr decodedArgs.toArray

/-! ## Theorem Read-Back & `q` Comparison -/

structure ReadBackRow where
  thmName : Name
  origStmtQ : String
  backStmtQ : String
  origProofQ : String
  backProofQ : String
  equalStmtQ : Bool
  equalProofQ : Bool

def sourceDeclaration (ps : ParseState) (thmName : Name) :
    Except String (ConstantInfo × Expr) := do
  let some ci := ps.constMap[thmName]?
    | throw s!"readback_missing_in_ndjson:{thmName}"
  match ci with
  | .thmInfo v => return (ci, v.value)
  | .defnInfo v => return (ci, v.value)
  | _ => throw s!"readback_not_thm_or_def:{thmName}"

def readBackTheorem (rb : ReadBackEnv) (ps : ParseState) (thmName : Name) :
    Except String ReadBackRow := do
  let (ci, origVal) ← sourceDeclaration ps thmName
  let sym := encodeLeanName thmName
  let some dkType := rb.declTypes[sym]?
    | throw s!"readback_missing_dk_decl:{sym}"
  let some dkVal := rb.declValues[sym]?
    | throw s!"readback_missing_dk_rule:{sym}"

  -- Peel leading `Lv_<u> : lvl.Lvl -> ...` from `dkType`
  let mut curTy := dkType
  let mut lvlEnvTy : Std.HashMap String Level := {}
  while true do
    match curTy with
    | .pi (some b) (.name "lvl.Lvl") rest =>
      let some p := decodeLvlParam b | throw s!"readback_bad_lvl_binder:{b}"
      lvlEnvTy := lvlEnvTy.insert b (.param p)
      curTy := rest
    | _ => break
  let rawStmtTerm ← unwrapElDomain curTy
  let backStmt ← decodeExpr rb lvlEnvTy #[] rawStmtTerm

  -- Peel leading `Lv_<u> : lvl.Lvl => ...` from `dkVal`
  let mut curVal := dkVal
  let mut lvlEnvVal : Std.HashMap String Level := {}
  while true do
    match curVal with
    | .lam b (some (.name "lvl.Lvl")) rest =>
      let some p := decodeLvlParam b | throw s!"readback_bad_val_lvl_binder:{b}"
      lvlEnvVal := lvlEnvVal.insert b (.param p)
      curVal := rest
    | _ => break
  let backProof ← decodeExpr rb lvlEnvVal #[] curVal

  let origStmtQ := exprQ ci.type
  let backStmtQ := exprQ backStmt
  let origProofQ := exprQ origVal
  let backProofQ := exprQ backProof
  return {
    thmName
    origStmtQ
    backStmtQ
    origProofQ
    backProofQ
    equalStmtQ := origStmtQ == backStmtQ
    equalProofQ := origProofQ == backProofQ
  }

end Rsx.ToDedukti
