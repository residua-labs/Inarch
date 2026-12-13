-- provenance: ours (searched: Lean 4.36 Lean.Meta/Lean.Environment; drives TransferMeta's single walker
-- with the HOL Light rule table of HolRulesE1 over HolLight.Statements; kernel addDeclCore per theorem)
import Lean
import TransferMeta
import Sha256
import Lib.Trellis.Store

set_option autoImplicit false
set_option maxRecDepth 4096

open Lean Meta

namespace Rsx.FromDedukti.Align.RunE1

def hp (s : String) : Name := (`Polyproof.HolPointed).str s
def stmtN (s : String) : Name := (`Polyproof.HolPointed.Stmt).str s
def witN (w : Nat) : Name := (`Polyproof.HolPointed.Witness).str s!"lem{w}"
def ruleN (s : String) : Name := (`Rsx.FromDedukti.Align.HolE1).str s
def e2RuleN (s : String) : Name := (`Rsx.FromDedukti.Align.HolE2).str s
def elN : Name := `Polyproof.HolInhabited.El

/-- One row of the machine-readable alignment table.  `key` is the Lean-side
foreign key exactly as `Name.toString` prints it; `hol` is the HOL Light symbol
carried by the Dedukti stream; the two target columns quote the pinned upstream
mapping when one exists. -/
structure AlignmentRow where
  kind : String
  key : String
  hol : String
  leanTarget : String
  coqTarget : String
  implementation : String
  status : String
  deriving Inhabited

structure AlignmentTable where
  rows : Array AlignmentRow
  activeTypes : Std.HashMap String AlignmentRow
  activeConsts : Std.HashMap String AlignmentRow
  text : String
  contentQ : String
  path : String

def utf8Bytes (s : String) : List Int :=
  s.toUTF8.toList.map fun b => Int.ofNat b.toNat

def rawStoreQ (s : String) : String :=
  let h := Lib.Trellis.Store.qFast "" (utf8Bytes s)
  if h.ok then Lib.Sha256.hexOf h.bytes else "q_invalid"

/-- Parse the tab-separated alignment table.  Rows marked `active` are the only
alignments the importer may apply; `missing` and `obstructed` rows are census
inputs, never fallbacks to hand-written registration. -/
def parseAlignmentTable (path text : String) : IO AlignmentTable := do
  let mut rows : Array AlignmentRow := #[]
  let mut activeTypes : Std.HashMap String AlignmentRow := {}
  let mut activeConsts : Std.HashMap String AlignmentRow := {}
  let mut idx := 0
  for rawLine in text.splitOn "\n" do
    idx := idx + 1
    let line := rawLine.trimAsciiEnd.toString
    if line.isEmpty || line.startsWith "#" then continue
    if line == "kind\tkey\thol\tlean_target\tcoq_target\timplementation\tstatus" then continue
    match line.splitOn "\t" with
    | [kind, key, hol, leanTarget, coqTarget, implementation, status] =>
      let row : AlignmentRow := { kind, key, hol, leanTarget, coqTarget, implementation, status }
      rows := rows.push row
      if status == "active" then
        if kind == "type" then
          if activeTypes.contains key then throw (IO.userError s!"duplicate active type alignment row: {key}")
          activeTypes := activeTypes.insert key row
        else if kind == "const" then
          if activeConsts.contains key then throw (IO.userError s!"duplicate active constant alignment row: {key}")
          activeConsts := activeConsts.insert key row
        else
          throw (IO.userError s!"unknown alignment kind at {path}:{idx}: {kind}")
      else
        unless status == "missing" || status == "obstructed" do
          throw (IO.userError s!"unknown alignment status at {path}:{idx}: {status}")
    | _ => throw (IO.userError s!"malformed alignment row at {path}:{idx}")
  let out : AlignmentTable := {
    rows := rows, activeTypes := activeTypes, activeConsts := activeConsts, text := text,
    contentQ := rawStoreQ text, path := path }
  return out

def alignmentTableCandidates : Array String := #[
  "semantics/Rsx/FromDedukti/align/hol-light-alignment.tsv",
  "align/hol-light-alignment.tsv",
  "hol-light-alignment.tsv"]

def loadAlignmentTable (explicit : Option String) : IO AlignmentTable := do
  let path ← match explicit with
    | some path => pure path
    | none => do
      let mut found : Option String := none
      for candidate in alignmentTableCandidates do
        if ← (System.FilePath.mk candidate).pathExists then
          found := some candidate
          break
      match found with
      | some path => pure path
      | none => throw (IO.userError "alignment table hol-light-alignment.tsv not found")
  parseAlignmentTable path (← IO.FS.readFile path)

/-- The table is authoritative: an implementation present in this file but absent
or inactive in the table is not visible to the transfer walker. -/
def applyAlignmentTable (cfg : TransferConfig) (table : AlignmentTable) : TransferConfig := Id.run do
  let mut typeRules : Std.HashMap Name TypeRule := {}
  for (key, rule) in cfg.typeRules.toArray do
    if table.activeTypes.contains key.toString then
      typeRules := typeRules.insert key rule
  let mut constRules : Std.HashMap Name ConstRule := {}
  for (key, rule) in cfg.constRules.toArray do
    if table.activeConsts.contains key.toString then
      constRules := constRules.insert key rule
  return { cfg with typeRules := typeRules, constRules := constRules }

/-- Characterising theorems the E1 rules take as hypotheses. -/
def charNames : Array String := #[
  "num_INDUCTION", "NOT_SUC", "SUC_INJ", "ARITH_ZERO", "ARITH_SUC", "ADD_CLAUSES", "BIT0", "BIT1",
  "BIT0_THM", "BIT1_THM", "MULT_CLAUSES", "EXP", "PRE", "SUB", "LE", "LT", "DIVISION", "DIV_ZERO",
  "MOD_ZERO", "COND_CLAUSES", "IN", "list_INDUCT", "NOT_CONS_NIL", "CONS_11", "APPEND", "LENGTH"]

/-- Typedef witnesses introduced at each cut rank, starting with rank one. -/
def witnessesByRank : Array (Array Nat) := #[
  #[15720, 44531, 71366],
  #[1108598, 1312006, 7541697, 7569539, 7611224, 7857821],
  #[1116656, 1119082, 1120645, 1289540, 1366982, 7553055, 7863331, 7866650],
  #[1386731],
  #[2316973]]

def numPrems : Array Name := #[stmtN "num_INDUCTION", stmtN "NOT_SUC", stmtN "SUC_INJ"]
def listPrems : Array Name := #[stmtN "list_INDUCT", stmtN "NOT_CONS_NIL", stmtN "CONS_11"]

/-- Decode `dkEsc_123_124_43_124_125` → `{|+|}` and strip `dk_`. -/
def cleanHol (n : Name) : String :=
  match n with
  | .str (.str (.str .anonymous "Polyproof") "HolPointed") s =>
    if s.startsWith "dkEsc_" then
      String.ofList <| ((s.drop 6).toString.splitOn "_").filterMap fun t => t.toNat?.map Char.ofNat
    else if s.startsWith "dk_" then (s.drop 3).toString else s
  | _ => n.toString

def prem (pe : PremiseEnv) (s : String) : TrM Expr := liftM (pe.getPremise (stmtN s) : MetaM Expr)

/-- Remove only the head chain of target-level `let` bindings.  Full recursive
zeta reduction inlines the large cart equivalences throughout the rule type and
makes the interpreter exceed its memory threshold. -/
partial def zetaHead : Expr → Expr
  | .letE _ _ v b _ => zetaHead (b.instantiate1 v)
  | e => e

def applyRule (n : Name) (args : Array Expr) : TrM (Expr × Expr) := do
  let prf ← liftM (mkAppM n args : MetaM Expr)
  let ty ← liftM (inferType prf >>= instantiateMVars : MetaM Expr)
  let .app _ target := zetaHead ty | throwError "transfer rule {n} has no target application"
  return (prf, target)

def ruleProof (n : String) (args : Array Expr) : TrM (Expr × Expr) :=
  applyRule (ruleN n) args

def holSelE : Expr := mkConst (ruleN "holSel")
def holSelValidE : Expr := mkConst (ruleN "holSel_valid")

/-- Aligned `num` at cut `c1`. -/
def numAT (pe : PremiseEnv) (c1 : Expr) : TrM AlignedType := do
  recordRuleDeps 1 true numPrems
  let tc := mkApp3 (mkConst (hp "dk_num")) holSelE holSelValidE c1
  let e ← liftM (mkAppM (ruleN "numEquiv") #[c1, ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC",
    ← prem pe "SUC_INJ"] : MetaM Expr)
  return .equiv (mkApp (mkConst elN) tc) (mkConst ``Nat) e

/-- Element equivalence of a list element type and the proof that its relation is `EquivRel`. -/
partial def elemEquiv (a : AlignedType) : TrM (Expr × Expr) := do
  match a with
  | .equiv _ _ e =>
    let r ← liftM (a.relExpr : MetaM Expr)
    let ty ← liftM (inferType e >>= whnf : MetaM Expr)
    let src := ty.appFn!.appArg!
    let tgt := ty.appArg!
    let hr ← liftM (withLocalDeclD `x src fun x => withLocalDeclD `y tgt fun y =>
      mkLambdaFVars #[x, y] (mkApp (mkConst ``Iff.refl) (mkApp2 r x y)) : MetaM Expr)
    return (e, hr)
  | .propIff =>
    return (← liftM (mkAppM ``Equiv.refl #[mkSort .zero] : MetaM Expr),
            mkConst (ruleN "iff_iff_equivRel_refl"))
  | .arrow d c => do
    let (ed, _) ← elemEquiv d
    let (ec, _) ← elemEquiv c
    let eac ← liftM (mkAppM ``Equiv.arrowCongr #[ed, ec] : MetaM Expr)
    let r ← liftM (a.relExpr : MetaM Expr)
    let ty ← liftM (inferType eac >>= whnf : MetaM Expr)
    let src := ty.appFn!.appArg!
    let tgt := ty.appArg!
    let hr ← liftM (withLocalDeclD `x src fun x => withLocalDeclD `y tgt fun y =>
      mkLambdaFVars #[x, y] (mkApp (mkConst ``Iff.refl) (mkApp2 r x y)) : MetaM Expr)
    return (eac, hr)
  | _ => fail (.notBiTotal "list_element_not_equiv")

def listAT (pe : PremiseEnv) (c3 aCode : Expr) (a : AlignedType) : TrM AlignedType := do
  recordRuleDeps 3 true listPrems
  let (eA, _) ← elemEquiv a
  let e ← liftM (mkAppM (ruleN "listEquiv") #[c3, ← prem pe "list_INDUCT", ← prem pe "NOT_CONS_NIL",
    ← prem pe "CONS_11", aCode, eA] : MetaM Expr)
  let tc := mkApp4 (mkConst (hp "dk_list")) holSelE holSelValidE c3 aCode
  return .equiv (mkApp (mkConst elN) tc) (mkApp (mkConst ``List [.zero]) a.tgtTy) e

def arr (a b : AlignedType) : AlignedType := .arrow a b

def optionPrems : Array String := #["option_INDUCT", "option_DISTINCT", "option_INJ"]

def intPrems : Array String := #["num_INDUCTION", "NOT_SUC", "SUC_INJ", "ADD_CLAUSES",
  "INT_IMAGE", "INT_OF_NUM_EQ", "INT_NEG_NEG", "INT_NEG_0", "INT_OF_NUM_ADD", "INT_ADD_LINV"]

def realPrems : Array String := #["REAL_ADD_ASSOC", "REAL_ADD_LID", "REAL_ADD_LINV",
  "REAL_MUL_ASSOC", "REAL_MUL_SYM", "REAL_MUL_LID", "REAL_MUL_LINV", "REAL_INV_0", "REAL_ADD_LDISTRIB",
  "REAL_LE_REFL", "REAL_LE_ANTISYM", "REAL_LE_TRANS", "REAL_LE_TOTAL", "REAL_LT_LE", "REAL_LE_RADD",
  "REAL_LT_01", "REAL_LT_MUL", "REAL_COMPLETE"]

def realArgs (pe : PremiseEnv) (c : Expr) : TrM (Array Expr) := do
  let prems ← realPrems.mapM (prem pe)
  let laws ← liftM (mkAppM ((e2RuleN "RealLaws").str "mk") prems : MetaM Expr)
  return #[c, laws]

def realAT (args : Array Expr) : TrM AlignedType := do
  let tc := mkApp3 (mkConst (hp "dk_Real")) holSelE holSelValidE args[0]!
  let e ← liftM (mkAppM (e2RuleN "realEquiv") args : MetaM Expr)
  return .equiv (mkApp (mkConst elN) tc) (mkConst (Name.mkSimple "Real")) e

/-- Batch 17: premise bundle for the `nadd` typedef alignment — the twelve
premises of `rel_is_nadd`/`naddEquiv`. -/
def naddPrems : Array String := #["num_INDUCTION", "NOT_SUC", "SUC_INJ", "ADD_CLAUSES",
  "MULT_CLAUSES", "LE", "FST", "SND", "PAIR", "PRE", "SUB", "dist"]

def naddArgs (pe : PremiseEnv) (c : Expr) : TrM (Array Expr) := do
  return #[c] ++ (← naddPrems.mapM (prem pe))

/-- `nadd_rinv` additionally needs the DIV premises (`rel_div`). -/
def rinvPrems : Array String := naddPrems ++ #["LT", "DIVISION", "DIV_ZERO", "MOD_ZERO"]

def rinvArgs (pe : PremiseEnv) (c : Expr) : TrM (Array Expr) := do
  return #[c] ++ (← rinvPrems.mapM (prem pe))

/-- `nadd_inv` additionally needs COND_CLAUSES (its guard is a conditional). -/
def invPrems : Array String := rinvPrems ++ #["COND_CLAUSES"]

def invArgs (pe : PremiseEnv) (c : Expr) : TrM (Array Expr) := do
  return #[c] ++ (← invPrems.mapM (prem pe))

/-- `nadd` typecode alignment, ported typedef shape: HOL Light `realax.ml`
`new_basic_type_definition "nadd"` — the target is the Lean subtype of the
ported native predicate `IsNaddNative`. -/
def naddAT (args : Array Expr) : TrM AlignedType := do
  let tc := mkApp3 (mkConst (hp "dk_nadd")) holSelE holSelValidE args[0]!
  let e ← liftM (mkAppM (e2RuleN "naddEquiv") args : MetaM Expr)
  let tgt ← liftM (mkAppM ``Subtype #[mkConst (e2RuleN "IsNaddNative")] : MetaM Expr)
  return .equiv (mkApp (mkConst elN) tc) tgt e

/-- Build an `.equiv` aligned type from a typecode and an equivalence whose
target type is inferred from the equivalence itself. -/
def equivATFrom (tc e : Expr) : TrM AlignedType := do
  let ty ← liftM (inferType e >>= whnf : MetaM Expr)
  return .equiv (mkApp (mkConst elN) tc) ty.appArg! e

/-- Batch 18 finite-image/cart premise bundle.  The first thirteen are exactly
`rel_dimindex`'s premises; the last two are the numseg interval rule. -/
def finiteImagePrems : Array String := #["IN", "NOT_IN_EMPTY", "IN_INSERT", "FINITE_INDUCT",
  "FINITE_RULES", "IN_UNIV", "num_INDUCTION", "NOT_SUC", "SUC_INJ", "CARD", "COND_CLAUSES",
  "ADD_CLAUSES", "BIT1_THM", "LE", "IN_NUMSEG"]

def finiteImageArgs (pe : PremiseEnv) (c : Expr) (a : AlignedType) (aCode : Expr) : TrM (Array Expr) := do
  let prems ← finiteImagePrems.mapM (prem pe)
  let r ← liftM (a.relExpr : MetaM Expr)
  let bt ← AlignedType.biTotalExpr a
  let bu ← AlignedType.biUniqueExpr a
  return #[c] ++ prems ++ #[aCode, r, bt, bu]

def finiteImageAT (args : Array Expr) : TrM AlignedType := do
  let tc := mkApp4 (mkConst (hp "dk_finite_image")) holSelE holSelValidE args[0]! args[16]!
  let e ← liftM (mkAppM (e2RuleN "finiteImageEquiv") args : MetaM Expr)
  equivATFrom tc e

def cartArgs (pe : PremiseEnv) (c : Expr) (aCode bCode eA eB : Expr) : TrM (Array Expr) := do
  let prems ← finiteImagePrems.mapM (prem pe)
  return #[c] ++ prems ++ #[aCode, bCode, eA, eB]

def cartAT (args : Array Expr) : TrM AlignedType := do
  let tc := mkApp5 (mkConst (hp "dk_cart")) holSelE holSelValidE args[0]! args[16]! args[17]!
  let e ← liftM (mkAppM (e2RuleN "cartEquiv") args : MetaM Expr)
  equivATFrom tc e

/-- Batch 19 finite-sum arguments: the finite-image premise bundle, both type
codes, their relations, and bi-total/bi-unique witnesses. -/
def finiteSumArgs (pe : PremiseEnv) (c : Expr) (a b : AlignedType) (aCode bCode : Expr) :
    TrM (Array Expr) := do
  let prems ← finiteImagePrems.mapM (prem pe)
  let ra ← liftM (a.relExpr : MetaM Expr)
  let rb ← liftM (b.relExpr : MetaM Expr)
  let ta ← AlignedType.biTotalExpr a
  let ua ← AlignedType.biUniqueExpr a
  let tb ← AlignedType.biTotalExpr b
  let ub ← AlignedType.biUniqueExpr b
  return #[c] ++ prems ++ #[aCode, bCode, ra, rb, ta, ua, tb, ub]

def finiteSumAT (args : Array Expr) : TrM AlignedType := do
  let tc := mkApp5 (mkConst (hp "dk_finite_sum")) holSelE holSelValidE args[0]! args[16]! args[17]!
  let e ← liftM (mkAppM (e2RuleN "finiteSumEquiv") args : MetaM Expr)
  equivATFrom tc e

/-- Arguments of `finiteSumIndexEquiv` when both finite-sum factor types are
already aligned by equivalences. -/
def finiteSumIndexEquivArgs (pe : PremiseEnv) (c2 mCode nCode eM eN : Expr) : TrM (Array Expr) := do
  let prems ← finiteImagePrems.mapM (prem pe)
  return #[c2] ++ prems ++ #[mCode, nCode, eM, eN]

def finiteSumTypeCode (c2 mCode nCode : Expr) : Expr :=
  mkApp5 (mkConst (hp "dk_finite_sum")) holSelE holSelValidE c2 mCode nCode

/-! ### Batch 23 helpers: `recspace`, `tybit0`, `tybit1`

Ported from HOL Light `ind_types.ml` (commit 3170739521d8, lines 166-392:
the `recspace` typedef, `ZRECSPACE`/`ZBOT`/`ZCONSTR`, and the `INJ`/`NUM`
injection helpers) and `cart.ml` lines 73-107 (`tybit0`/`tybit1` as copy types
of `finite_sum` shapes), with the copy-type inverse from Deducteam/
lean-hollight `HOLLight/mapping.lean` lines 1847-1891 and 5480-5605. -/

/-- Aligned `recspace A` at cut `c2` with element equivalence `e`. -/
def recspaceAT (pe : PremiseEnv) (c2 aCode e : Expr) : TrM AlignedType := do
  recordRuleDeps 2 true numPrems
  let tc := mkApp4 (mkConst (hp "dk_recspace")) holSelE holSelValidE c2 aCode
  let ev ← liftM (mkAppM (e2RuleN "recspaceEquiv") #[c2, ← prem pe "num_INDUCTION",
    ← prem pe "NOT_SUC", ← prem pe "SUC_INJ", aCode, e] : MetaM Expr)
  equivATFrom tc ev

/-- Arguments of `recspaceEquiv` and the recspace constructor rules. -/
def recspaceRuleArgs (pe : PremiseEnv) (c2 aCode e : Expr) : TrM (Array Expr) := do
  return #[c2, ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC", ← prem pe "SUC_INJ", aCode, e]

/-- Aligned `finite_sum M N` from index equivalences (no arg relations). -/
def finiteSumIndexAT (pe : PremiseEnv) (c2 mCode nCode eM eN : Expr) : TrM AlignedType := do
  let tc := finiteSumTypeCode c2 mCode nCode
  let args ← finiteSumIndexEquivArgs pe c2 mCode nCode eM eN
  let ev ← liftM (mkAppM (e2RuleN "finiteSumIndexEquiv") args : MetaM Expr)
  equivATFrom tc ev

/-- Arguments of `tybit0Equiv`/`rel_mktybit0`: the finite-image premise
bundle, the copy-type premises, the type code, and the element equivalence. -/
def tybit0RuleArgs (pe : PremiseEnv) (c3 aCode e : Expr) : TrM (Array Expr) := do
  let prems ← finiteImagePrems.mapM (prem pe)
  return #[c3] ++ prems ++ #[← prem pe "tybit0_INDUCT", ← prem pe "tybit0_RECURSION", aCode, e]

/-- Aligned `tybit0 A` at cut `c3`. -/
def tybit0AT (pe : PremiseEnv) (c3 aCode e : Expr) : TrM AlignedType := do
  recordRuleDeps 3 true ((finiteImagePrems ++ #["tybit0_INDUCT", "tybit0_RECURSION"]).map stmtN)
  let tc := mkApp4 (mkConst (hp "dk_tybit0")) holSelE holSelValidE c3 aCode
  let args ← tybit0RuleArgs pe c3 aCode e
  let ev ← liftM (mkAppM (e2RuleN "tybit0Equiv") args : MetaM Expr)
  equivATFrom tc ev

/-- Arguments of `tybit1Equiv`/`rel_mktybit1`: the finite-image premise
bundle, the copy-type and unit premises, the type code, and the element
equivalence. -/
def tybit1RuleArgs (pe : PremiseEnv) (c3 aCode e : Expr) : TrM (Array Expr) := do
  let prems ← finiteImagePrems.mapM (prem pe)
  return #[c3] ++ prems ++ #[← prem pe "tybit1_INDUCT", ← prem pe "tybit1_RECURSION",
    ← prem pe "one_INDUCT", aCode, e]

/-- Aligned `tybit1 A` at cut `c3`. -/
def tybit1AT (pe : PremiseEnv) (c3 aCode e : Expr) : TrM AlignedType := do
  recordRuleDeps 3 true
    ((finiteImagePrems ++ #["tybit1_INDUCT", "tybit1_RECURSION", "one_INDUCT"]).map stmtN)
  let tc := mkApp4 (mkConst (hp "dk_tybit1")) holSelE holSelValidE c3 aCode
  let args ← tybit1RuleArgs pe c3 aCode e
  let ev ← liftM (mkAppM (e2RuleN "tybit1Equiv") args : MetaM Expr)
  equivATFrom tc ev

def pastePrems : Array String := finiteImagePrems ++ #["PRE", "SUB"]

/-- Arguments of `rel_fstcart`/`rel_sndcart`: the finite-image/cart premise
bundle, three type codes, and three equivalences. -/
def cartReindexRuleArgs (pe : PremiseEnv) (c aCode mCode nCode eA eM eN : Expr) :
    TrM (Array Expr) := do
  let prems ← finiteImagePrems.mapM (prem pe)
  return #[c] ++ prems ++ #[aCode, mCode, nCode, eA, eM, eN]

/-- Arguments of `rel_pastecart`: the finite-image/cart premise bundle, the
subtraction premises, three type codes, and three equivalences. -/
def pastecartRuleArgs (pe : PremiseEnv) (c aCode mCode nCode eA eM eN : Expr) :
    TrM (Array Expr) := do
  let prems ← finiteImagePrems.mapM (prem pe)
  return #[c] ++ prems ++ #[← prem pe "PRE", ← prem pe "SUB", aCode, mCode, nCode, eA, eM, eN]

/-- `hreal` typecode alignment: the target is the Lean subtype of native
`nadd_eq` equivalence classes. -/
def hrealAT (args : Array Expr) : TrM AlignedType := do
  let tc := mkApp3 (mkConst (hp "dk_hreal")) holSelE holSelValidE args[0]!
  let e ← liftM (mkAppM (e2RuleN "hrealEquiv") args : MetaM Expr)
  let tgt ← liftM (mkAppM ``Subtype #[mkConst (e2RuleN "IsHrealClassNative")] : MetaM Expr)
  return .equiv (mkApp (mkConst elN) tc) tgt e

/-- Construct the underlying `nadd` aligned type one cut rank below a cut-3
`hreal` typecode. -/
def hrealNaddAT (pe : PremiseEnv) (c3 : Expr) : TrM AlignedType := do
  let c2 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_2) c3
  naddAT (← naddArgs pe c2)

def intLawArgs (pe : PremiseEnv) (c : Expr) : TrM (Array Expr) := do
  return #[c, ← liftM (mkAppM ((e2RuleN "IntLaws").str "mk") (← intPrems.mapM (prem pe)) : MetaM Expr)]

def intAT (args : Array Expr) : TrM AlignedType := do
  let tc := mkApp3 (mkConst (hp "dk_int")) holSelE holSelValidE args[0]!
  let e ← liftM (mkAppM (e2RuleN "intIso") args : MetaM Expr)
  return .equiv (mkApp (mkConst elN) tc) (mkConst ``Int) e

def intCastPrems : Array String := #["REAL_OF_NUM_SUC", "REAL_OF_INT_CLAUSES"]

def intCastArgs (pe : PremiseEnv) (c : Expr) : TrM (Array Expr) := do
  let r ← realArgs pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_4) c)
  return (← intLawArgs pe c) ++ #[r[1]!] ++ (← intCastPrems.mapM (prem pe))

def intBin (name : String) (predicate : Bool) : ConstRule :=
  { keyName := hp ("dk_" ++ name), displayName := name, typeArity := 0, cutRank := 5,
    needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems).map stmtN,
    mkRule := fun pe src _ => do
      let args ← intCastArgs pe src.getAppArgs[2]!
      let i ← intAT (args.extract 0 2)
      let (prf, tgt) ← applyRule (e2RuleN ("rel_" ++ name)) args
      return (arr i (arr i (if predicate then .propIff else i)), tgt, prf) }

def realBin (name : String) (predicate : Bool) (prems : Array String := #[]) : ConstRule :=
  { keyName := hp ("dk_" ++ name), displayName := name, typeArity := 0, cutRank := 4,
    needsChoiceSel := true, premDecls := (realPrems ++ prems).map stmtN,
    mkRule := fun pe src _ => do
      let args ← realArgs pe src.getAppArgs[2]!
      let r ← realAT args
      let (prf, tgt) ← applyRule (e2RuleN ("rel_" ++ name)) (args ++ (← prems.mapM (prem pe)))
      return (arr r (arr r (if predicate then .propIff else r)), tgt, prf) }

def realUn (name : String) (prems : Array String := #[]) : ConstRule :=
  { keyName := hp ("dk_" ++ name), displayName := name, typeArity := 0, cutRank := 4,
    needsChoiceSel := true, premDecls := (realPrems ++ prems).map stmtN,
    mkRule := fun pe src _ => do
      let args ← realArgs pe src.getAppArgs[2]!
      let r ← realAT args
      let (prf, tgt) ← applyRule (e2RuleN ("rel_" ++ name)) (args ++ (← prems.mapM (prem pe)))
      return (arr r r, tgt, prf) }

def prodPrems : Array String := #["FST", "SND", "PAIR"]

def prodArgs (pe : PremiseEnv) (src : Expr) (as : Array AlignedType) : TrM (Array Expr) := do
  let xs := src.getAppArgs
  let a := as[0]!
  let b := as[1]!
  return #[xs[2]!, ← prem pe "FST", ← prem pe "SND", ← prem pe "PAIR", xs[3]!, xs[4]!,
    ← a.biTotalExpr, ← a.biUniqueExpr, ← b.biTotalExpr, ← b.biUniqueExpr]

def prodAT (tc : Expr) (as : Array AlignedType) (args : Array Expr) : TrM AlignedType := do
  let e ← liftM (mkAppM (e2RuleN "prodEquiv") args : MetaM Expr)
  let native := mkApp2 (mkConst ``Prod [.zero, .zero]) as[0]!.tgtTy as[1]!.tgtTy
  return .equiv (mkApp (mkConst elN) tc) native e

/-- Batch 20: the positive-real `treal` carrier is the product of the aligned
`hreal` carrier with itself (`realax.ml`; Deducteam/lean-hollight mapping). -/
def trealAT (pe : PremiseEnv) (c3 : Expr) : TrM AlignedType := do
  let hr ← hrealAT (← naddArgs pe c3)
  let c1 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_1) c3
  let hcode := mkApp3 (mkConst (hp "dk_hreal")) holSelE holSelValidE c3
  let pcode := mkAppN (mkConst (hp "dk_prod")) #[holSelE, holSelValidE, c1, hcode, hcode]
  let pa ← prodArgs pe pcode #[hr, hr]
  prodAT pcode #[hr, hr] pa

/-- Register one `treal` constant.  Shape 0 is `num → treal`, 1 is
`treal → treal`, 2 is `treal → treal → treal`, and 3 is
`treal → treal → Prop`. -/
def trealRule (nm : String) (shape : Nat) : ConstRule :=
  { keyName := hp ("dk_" ++ nm), displayName := nm, typeArity := 0, cutRank := 3,
    needsChoiceSel := true, premDecls := naddPrems.map stmtN,
    mkRule := fun pe src _ => do
      let c := src.getAppArgs[2]!
      let args ← naddArgs pe c
      let tr ← trealAT pe c
      let (prf, tgt) ← applyRule (e2RuleN ("rel_" ++ nm)) args
      if shape == 0 then
        let n ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_1) c)
        return (arr n tr, tgt, prf)
      else if shape == 1 then
        return (arr tr tr, tgt, prf)
      else if shape == 2 then
        return (arr tr (arr tr tr), tgt, prf)
      else
        return (arr tr (arr tr .propIff), tgt, prf) }

/-- Number of leading `dkSelection`/`dkSelects`/`dkCuts` binders of a constant. -/
def outerCount (env : Environment) (n : Name) : Nat := Id.run do
  let some ci := env.find? n | return 0
  let mut t := ci.type
  let mut k := 0
  repeat
    match t with
    | .forallE nm _ b _ =>
      if nm == `dkSelection || nm == `dkSelects || nm == `dkCuts then k := k + 1; t := b
      else break
    | _ => break
  return k

def numBin (nm : String) (prems : Array String) (rel : Bool) : ConstRule :=
  { keyName := hp nm, displayName := nm, typeArity := 0, cutRank := 1, needsChoiceSel := true,
    premDecls := (numPrems ++ prems.map stmtN)
    mkRule := fun pe src _ => do
      let c1 := src.getAppArgs[2]!
      let n ← numAT pe c1
      let mut args := #[c1, ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC", ← prem pe "SUC_INJ"]
      for p in prems do args := args.push (← prem pe p)
      let (prf, tgt) ← ruleProof s!"rel_{nm.toLower}" args
      return (if rel then arr n (arr n .propIff) else arr n (arr n n), tgt, prf) }

/-- The rule table. Loading HolRulesE2 enables its additional alignments. -/
def holConfig (env : Environment) (refuseCapture : Bool := false) : TransferConfig := Id.run do
  let mut ty : Std.HashMap Name TypeRule := {}
  ty := ty.insert `Polyproof.HolInhabited.bool
    { keyName := `Polyproof.HolInhabited.bool, displayName := "bool", typeArity := 0,
      mkAligned := fun _ _ _ => pure .propIff }
  ty := ty.insert `Polyproof.HolInhabited.arrow
    { keyName := `Polyproof.HolInhabited.arrow, displayName := "fun", typeArity := 2,
      mkAligned := fun _ _ as => pure (.arrow as[0]! as[1]!) }
  ty := ty.insert (hp "dk_num")
    { keyName := hp "dk_num", displayName := "num", typeArity := 0, cutRank := 1,
      needsChoiceSel := true, premDecls := numPrems,
      mkAligned := fun pe tc _ => numAT pe tc.getAppArgs[2]! }
  ty := ty.insert (hp "dk_list")
    { keyName := hp "dk_list", displayName := "list", typeArity := 1, cutRank := 3,
      needsChoiceSel := true, premDecls := listPrems,
      mkAligned := fun pe tc as => listAT pe tc.getAppArgs[2]! tc.getAppArgs[3]! as[0]! }
  if env.contains (e2RuleN "prodEquiv") then
    let key := hp "dk_prod"
    ty := ty.insert key
      { keyName := key, displayName := "prod", typeArity := 2, cutRank := 1,
        needsChoiceSel := true, premDecls := prodPrems.map stmtN,
        mkAligned := fun pe tc as => do prodAT tc as (← prodArgs pe tc as) }
  if env.contains (e2RuleN "unitEquiv") then
    let key := hp "dk_1"
    ty := ty.insert key
      { keyName := key, displayName := "1", typeArity := 0, cutRank := 1,
        needsChoiceSel := true, premDecls := #[stmtN "one_INDUCT"],
        mkAligned := fun pe tc _ => do
          let e ← liftM (mkAppM (e2RuleN "unitEquiv")
            #[tc.getAppArgs[2]!, ← prem pe "one_INDUCT"] : MetaM Expr)
          return .equiv (mkApp (mkConst elN) tc) (mkConst ``Unit) e }

  if env.contains (e2RuleN "optionEquiv") then
    let key := hp "dk_option"
    ty := ty.insert key
      { keyName := key, displayName := "option", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := optionPrems.map stmtN,
        mkAligned := fun pe tc as => do
          let xs := tc.getAppArgs
          let a := as[0]!
          let prems ← optionPrems.mapM (prem pe)
          let e ← liftM (mkAppM (e2RuleN "optionEquiv")
            (#[xs[2]!] ++ prems ++ #[xs[3]!, ← a.biTotalExpr, ← a.biUniqueExpr]) : MetaM Expr)
          return .equiv (mkApp (mkConst elN) tc) (mkApp (mkConst ``Option [.zero]) a.tgtTy) e }
  if env.contains (e2RuleN "intEquiv") then
    let key := hp "dk_int"
    ty := ty.insert key
      { keyName := key, displayName := "int", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := intPrems.map stmtN,
        mkAligned := fun pe tc _ => do
          let prems ← intPrems.mapM (prem pe)
          let e ← liftM (mkAppM (e2RuleN "intEquiv") (#[tc.getAppArgs[2]!] ++ prems) : MetaM Expr)
          return .equiv (mkApp (mkConst elN) tc) (mkConst ``Int) e }
  if env.contains (e2RuleN "realEquiv") then
    let key := hp "dk_Real"
    ty := ty.insert key
      { keyName := key, displayName := "Real", typeArity := 0, cutRank := 4,
        needsChoiceSel := true, premDecls := realPrems.map stmtN,
        mkAligned := fun pe tc _ => do
          let args ← realArgs pe tc.getAppArgs[2]!
          realAT args }
  if env.contains (e2RuleN "naddEquiv") then
    let key := hp "dk_nadd"
    ty := ty.insert key
      { keyName := key, displayName := "nadd", typeArity := 0, cutRank := 2,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkAligned := fun pe tc _ => do
          let args ← naddArgs pe tc.getAppArgs[2]!
          naddAT args }
  if env.contains (e2RuleN "hrealEquiv") then
    let key := hp "dk_hreal"
    ty := ty.insert key
      { keyName := key, displayName := "hreal", typeArity := 0, cutRank := 3,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkAligned := fun pe tc _ => do
          let args ← naddArgs pe tc.getAppArgs[2]!
          hrealAT args }
  if env.contains (e2RuleN "finiteImageEquiv") then
    let key := hp "dk_finite_image"
    ty := ty.insert key
      { keyName := key, displayName := "finite_image", typeArity := 1, cutRank := 2,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkAligned := fun pe tc as => do
          let args ← finiteImageArgs pe tc.getAppArgs[2]! as[0]! tc.getAppArgs[3]!
          finiteImageAT args }
  if env.contains (e2RuleN "finiteSumEquiv") then
    let key := hp "dk_finite_sum"
    ty := ty.insert key
      { keyName := key, displayName := "finite_sum", typeArity := 2, cutRank := 2,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkAligned := fun pe tc as => do
          let args ← finiteSumArgs pe tc.getAppArgs[2]! as[0]! as[1]! tc.getAppArgs[3]! tc.getAppArgs[4]!
          finiteSumAT args }
  if env.contains (e2RuleN "cartEquiv") then
    let key := hp "dk_cart"
    ty := ty.insert key
      { keyName := key, displayName := "cart", typeArity := 2, cutRank := 3,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkAligned := fun pe tc as => do
          let (eA, _) ← elemEquiv as[0]!
          let (eB, _) ← elemEquiv as[1]!
          let args ← cartArgs pe tc.getAppArgs[2]! tc.getAppArgs[3]! tc.getAppArgs[4]! eA eB
          cartAT args }
  if env.contains (e2RuleN "recspaceEquiv") then
    let key := hp "dk_recspace"
    ty := ty.insert key
      { keyName := key, displayName := "recspace", typeArity := 1, cutRank := 2,
        needsChoiceSel := true, premDecls := numPrems,
        mkAligned := fun pe tc as => do
          let (e, _) ← elemEquiv as[0]!
          recspaceAT pe tc.getAppArgs[2]! tc.getAppArgs[3]! e }
  if env.contains (e2RuleN "tybit0Equiv") then
    let key := hp "dk_tybit0"
    ty := ty.insert key
      { keyName := key, displayName := "tybit0", typeArity := 1, cutRank := 3,
        needsChoiceSel := true,
        premDecls := (finiteImagePrems ++ #["tybit0_INDUCT", "tybit0_RECURSION"]).map stmtN,
        mkAligned := fun pe tc as => do
          let (e, _) ← elemEquiv as[0]!
          tybit0AT pe tc.getAppArgs[2]! tc.getAppArgs[3]! e }
  if env.contains (e2RuleN "tybit1Equiv") then
    let key := hp "dk_tybit1"
    ty := ty.insert key
      { keyName := key, displayName := "tybit1", typeArity := 1, cutRank := 3,
        needsChoiceSel := true,
        premDecls := (finiteImagePrems ++ #["tybit1_INDUCT", "tybit1_RECURSION", "one_INDUCT"]).map stmtN,
        mkAligned := fun pe tc as => do
          let (e, _) ← elemEquiv as[0]!
          tybit1AT pe tc.getAppArgs[2]! tc.getAppArgs[3]! e }
  let mut cr : Std.HashMap Name ConstRule := {}
  let logic (n : Name) (a : AlignedType) (p : Name) : ConstRule :=
    { keyName := n, displayName := n.toString, typeArity := 0,
      mkRule := fun _ _ _ => return (a, mkConst n, mkConst p) }
  cr := cr.insert ``And (logic ``And (arr .propIff (arr .propIff .propIff)) ``rel_and_fn)
  cr := cr.insert ``Or (logic ``Or (arr .propIff (arr .propIff .propIff)) ``rel_or_fn)
  cr := cr.insert ``True (logic ``True .propIff ``rel_top)
  cr := cr.insert ``False (logic ``False .propIff ``rel_bot)
  cr := cr.insert ``Eq
    { keyName := ``Eq, displayName := "=", typeArity := 1,
      mkRule := fun _ _ as => do
        let a := as[0]!
        let bu ← AlignedType.biUniqueExpr a
        let prf ← liftM (mkAppM ``rel_eq_fn #[bu] : MetaM Expr)
        let lvl ← liftM (getLevel a.tgtTy : MetaM Level)
        return (arr a (arr a .propIff), mkApp (mkConst ``Eq [lvl]) a.tgtTy, prf) }
  cr := cr.insert ``Exists
    { keyName := ``Exists, displayName := "∃", typeArity := 1,
      mkRule := fun _ _ as => do
        let a := as[0]!
        let bt ← AlignedType.biTotalExpr a
        let prf ← liftM (mkAppM ``rel_ex_fn #[bt] : MetaM Expr)
        let lvl ← liftM (getLevel a.tgtTy : MetaM Level)
        return (arr (arr a .propIff) .propIff, mkApp (mkConst ``Exists [lvl]) a.tgtTy, prf) }
  let numUn (nm rule : String) (prems : Array String) : ConstRule :=
    { keyName := hp nm, displayName := nm, typeArity := 0, cutRank := 1, needsChoiceSel := true,
      premDecls := numPrems ++ prems.map stmtN
      mkRule := fun pe src _ => do
        let c1 := src.getAppArgs[2]!
        let n ← numAT pe c1
        let mut args := #[c1, ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC", ← prem pe "SUC_INJ"]
        for p in prems do args := args.push (← prem pe p)
        let (prf, tgt) ← ruleProof rule args
        return (arr n n, tgt, prf) }
  cr := cr.insert (hp "dk_SUC") (numUn "dk_SUC" "rel_suc" #[])
  cr := cr.insert (hp "dk_PRE") (numUn "dk_PRE" "rel_pre" #["PRE"])
  cr := cr.insert (hp "dk_NUMERAL") (numUn "dk_NUMERAL" "rel_numeral" #["ARITH_ZERO", "ARITH_SUC"])
  cr := cr.insert (hp "dk_BIT0") (numUn "dk_BIT0" "rel_bit0" #["ADD_CLAUSES", "BIT0"])
  cr := cr.insert (hp "dk_BIT1") (numUn "dk_BIT1" "rel_bit1" #["ADD_CLAUSES", "BIT1"])
  cr := cr.insert (hp "dk__0")
    { keyName := hp "dk__0", displayName := "_0", typeArity := 0, cutRank := 1, needsChoiceSel := true,
      premDecls := numPrems ++ #[stmtN "ARITH_ZERO", stmtN "ARITH_SUC"]
      mkRule := fun pe src _ => do
        let c1 := src.getAppArgs[2]!
        let n ← numAT pe c1
        let (prf, tgt) ← ruleProof "rel_zero" #[c1, ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC",
          ← prem pe "SUC_INJ", ← prem pe "ARITH_ZERO", ← prem pe "ARITH_SUC"]
        return (n, tgt, prf) }
  let bin (key rule : String) (prems : Array String) (rel : Bool) : ConstRule :=
    { numBin key prems rel with mkRule := fun pe src _ => do
        let c1 := src.getAppArgs[2]!
        let n ← numAT pe c1
        let mut args := #[c1, ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC", ← prem pe "SUC_INJ"]
        for p in prems do args := args.push (← prem pe p)
        let (prf, tgt) ← ruleProof rule args
        return (if rel then arr n (arr n .propIff) else arr n (arr n n), tgt, prf) }
  cr := cr.insert (hp "dkEsc_123_124_43_124_125") (bin "dkEsc_123_124_43_124_125" "rel_add" #["ADD_CLAUSES"] false)
  cr := cr.insert (hp "dkEsc_123_124_42_124_125")
    (bin "dkEsc_123_124_42_124_125" "rel_mul" #["ADD_CLAUSES", "MULT_CLAUSES"] false)
  cr := cr.insert (hp "dkEsc_123_124_45_124_125") (bin "dkEsc_123_124_45_124_125" "rel_sub" #["PRE", "SUB"] false)
  cr := cr.insert (hp "dk_EXP")
    (bin "dk_EXP" "rel_exp" #["ADD_CLAUSES", "BIT1_THM", "MULT_CLAUSES", "EXP"] false)
  cr := cr.insert (hp "dkEsc_123_124_60_61_124_125") (bin "dkEsc_123_124_60_61_124_125" "rel_le" #["LE"] true)
  cr := cr.insert (hp "dkEsc_123_124_60_124_125") (bin "dkEsc_123_124_60_124_125" "rel_lt" #["LT"] true)
  let dm := #["ADD_CLAUSES", "MULT_CLAUSES", "LT", "DIVISION", "DIV_ZERO", "MOD_ZERO"]
  cr := cr.insert (hp "dk_DIV") (bin "dk_DIV" "rel_div" dm false)
  cr := cr.insert (hp "dk_MOD") (bin "dk_MOD" "rel_mod" dm false)
  for (nm, rule, prems, isRel) in [
      ("dk_MAX", "rel_max", #["LE", "COND_CLAUSES", "MAX"], false),
      ("dk_MIN", "rel_min", #["LE", "COND_CLAUSES", "MIN"], false),
      ("dk_FACT", "rel_fact", #["ADD_CLAUSES", "BIT1_THM", "MULT_CLAUSES", "FACT"], false)] do
    if env.contains (e2RuleN rule) then
      cr := cr.insert (hp nm)
        { keyName := hp nm, displayName := nm, typeArity := 0, cutRank := 1, needsChoiceSel := true,
          premDecls := (numPrems ++ prems.map stmtN),
          mkRule := fun pe src _ => do
            let c1 := src.getAppArgs[2]!
            let n ← numAT pe c1
            let mut args := #[c1, ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC", ← prem pe "SUC_INJ"]
            for pr in prems do args := args.push (← prem pe pr)
            let (prf, tgt) ← applyRule (e2RuleN rule) args
            return (if isRel then arr n (arr n .propIff) else
              (if nm == "dk_FACT" then arr n n else arr n (arr n n)), tgt, prf) }

  if env.contains (e2RuleN "rel_choose_op") then
    cr := cr.insert `Polyproof.HolInhabited.choose
      { keyName := `Polyproof.HolInhabited.choose, displayName := "choose", typeArity := 1,
        needsChoiceSel := true,
        mkRule := fun _ src as => do
          let a := as[0]!
          let (prf, tgt) ← applyRule (e2RuleN "rel_choose_op") #[src.getAppArgs[1]!, ← a.biTotalExpr]
          return (arr (arr a .propIff) a, tgt, prf) }
  if env.contains (e2RuleN "rel_gabs") then
    cr := cr.insert (hp "dk_GABS")
      { keyName := hp "dk_GABS", displayName := "GABS", typeArity := 1, needsChoiceSel := true,
        premDecls := #[stmtN "GABS_DEF"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let (prf, tgt) ← applyRule (e2RuleN "rel_gabs") #[← prem pe "GABS_DEF", src.getAppArgs[1]!,
            ← a.biTotalExpr]
          return (arr (arr a .propIff) a, tgt, prf) }
  for (nm, rule, prems, shape) in [
      ("dk_HD", "rel_hd", #["HD"], 0),
      ("dk_TL", "rel_tl", #["TL"], 1)] do
    if env.contains (e2RuleN rule) then
      cr := cr.insert (hp nm)
        { keyName := hp nm, displayName := nm, typeArity := 1, cutRank := 3, needsChoiceSel := true,
          premDecls := listPrems ++ prems.map stmtN,
          mkRule := fun pe src as => do
            let a := as[0]!
            let xs := src.getAppArgs
            let l ← listAT pe xs[2]! xs[3]! a
            let (e, _) ← elemEquiv a
            let mut args := #[xs[2]!, ← prem pe "list_INDUCT", ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11"]
            for pr in prems do args := args.push (← prem pe pr)
            args := args.push xs[3]!
            args := args.push e
            let (prf, tgt) ← applyRule (e2RuleN rule) args
            return (if shape == 0 then arr l a else arr l l, tgt, prf) }
  -- Batch24: ALLPAIRS (two-list quantifier, Cut_3) and FINREC (num-indexed recursion, Cut_1)
  if env.contains (e2RuleN "rel_allpairs") then
    cr := cr.insert (hp "dk_ALLPAIRS")
      { keyName := hp "dk_ALLPAIRS", displayName := "ALLPAIRS", typeArity := 2, cutRank := 3,
        needsChoiceSel := true,
        premDecls := listPrems ++ #["ALL", "ALLPAIRS"].map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let m ← listAT pe xs[2]! xs[4]! b
          let (ea, ha) ← elemEquiv a
          let (eb, hb) ← elemEquiv b
          let (prf, tgt) ← applyRule (e2RuleN "rel_allpairs") #[xs[2]!,
            ← prem pe "list_INDUCT", ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11",
            ← prem pe "ALL", ← prem pe "ALLPAIRS", xs[3]!, xs[4]!, ea, eb, ha, hb]
          return (arr (arr a (arr b .propIff)) (arr l (arr m .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_finrec") then
    cr := cr.insert (hp "dk_FINREC")
      { keyName := hp "dk_FINREC", displayName := "FINREC", typeArity := 2, cutRank := 1,
        needsChoiceSel := true,
        premDecls := numPrems ++ #["IN", "NOT_IN_EMPTY", "IN_DELETE", "FINREC"].map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let xs := src.getAppArgs
          let n ← numAT pe xs[2]!
          let (ea, ha) ← elemEquiv a
          let (eb, hb) ← elemEquiv b
          let (prf, tgt) ← applyRule (e2RuleN "rel_finrec") #[xs[2]!,
            ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC", ← prem pe "SUC_INJ",
            ← prem pe "IN", ← prem pe "NOT_IN_EMPTY", ← prem pe "IN_DELETE",
            ← prem pe "FINREC", xs[3]!, xs[4]!, ea, eb, ha, hb]
          return (arr (arr a (arr b b))
            (arr b (arr (arr a .propIff) (arr b (arr n .propIff)))), tgt, prf) }
  if env.contains (e2RuleN "rel_last") then
    cr := cr.insert (hp "dk_LAST")
      { keyName := hp "dk_LAST", displayName := "LAST", typeArity := 1, cutRank := 3, needsChoiceSel := true,
        premDecls := listPrems ++ #[stmtN "COND_CLAUSES", stmtN "LAST"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, _) ← elemEquiv a
          let (prf, tgt) ← applyRule (e2RuleN "rel_last") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "COND_CLAUSES", ← prem pe "LAST",
            xs[3]!, e]
          return (arr l a, tgt, prf) }
  for (nm, rule) in [("has_sup", "rel_has_sup"), ("has_inf", "rel_has_inf")] do
    if env.contains (e2RuleN rule) then
      let key := hp ("dk_" ++ nm)
      let prems := #["IN", nm]
      cr := cr.insert key
        { keyName := key, displayName := nm, typeArity := 0, cutRank := 4,
          needsChoiceSel := true, premDecls := (realPrems ++ prems).map stmtN,
          mkRule := fun pe src _ => do
            let args ← realArgs pe src.getAppArgs[2]!
            let r ← realAT args
            let (prf, tgt) ← applyRule (e2RuleN rule) (args ++ (← prems.mapM (prem pe)))
            return (arr (arr r .propIff) (arr r .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_minimal") then
    cr := cr.insert (hp "dk_minimal")
      { keyName := hp "dk_minimal", displayName := "minimal", typeArity := 0, cutRank := 1,
        needsChoiceSel := true, premDecls := (numPrems ++ #[stmtN "minimal"]),
        mkRule := fun pe src _ => do
          let c1 := src.getAppArgs[2]!
          let n ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_minimal") #[c1, ← prem pe "num_INDUCTION",
            ← prem pe "NOT_SUC", ← prem pe "SUC_INJ", ← prem pe "minimal"]
          return (arr (arr n .propIff) n, tgt, prf) }
  if env.contains (e2RuleN "rel_geq") then
    cr := cr.insert (hp "dk_GEQ")
      { keyName := hp "dk_GEQ", displayName := "GEQ", typeArity := 1,
        mkRule := fun _ src as => do
          let a := as[0]!
          let (prf, tgt) ← applyRule (e2RuleN "rel_geq") #[src.getAppArgs[0]!, ← a.biTotalExpr, ← a.biUniqueExpr]
          return (arr a (arr a .propIff), tgt, prf) }
  for (nm, rule, premNm) in [
      ("dkEsc_123_124_62_61_124_125", "rel_num_geq", "LE"),
      ("dkEsc_123_124_62_124_125", "rel_num_gt", "LT")] do
    if env.contains (e2RuleN rule) then
      cr := cr.insert (hp nm)
        { keyName := hp nm, displayName := nm, typeArity := 0, cutRank := 1, needsChoiceSel := true,
          premDecls := numPrems ++ #[stmtN premNm],
          mkRule := fun pe src _ => do
            let c1 := src.getAppArgs[2]!
            let n ← numAT pe c1
            let (prf, tgt) ← applyRule (e2RuleN rule) #[c1, ← prem pe "num_INDUCTION",
              ← prem pe "NOT_SUC", ← prem pe "SUC_INJ", ← prem pe premNm]
            return (arr n (arr n .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_el") then
    cr := cr.insert (hp "dk_EL")
      { keyName := hp "dk_EL", displayName := "EL", typeArity := 1, cutRank := 3, needsChoiceSel := true,
        premDecls := numPrems ++ listPrems ++ #[stmtN "HD", stmtN "TL", stmtN "EL"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let n ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_1) xs[2]!)
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, _) ← elemEquiv a
          let (prf, tgt) ← applyRule (e2RuleN "rel_el") #[xs[2]!, ← prem pe "num_INDUCTION",
            ← prem pe "NOT_SUC", ← prem pe "SUC_INJ", ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "HD", ← prem pe "TL",
            ← prem pe "EL", xs[3]!, e]
          return (arr n (arr l a), tgt, prf) }
  if env.contains (e2RuleN "rel_butlast") then
    cr := cr.insert (hp "dk_BUTLAST")
      { keyName := hp "dk_BUTLAST", displayName := "BUTLAST", typeArity := 1, cutRank := 3, needsChoiceSel := true,
        premDecls := listPrems ++ #[stmtN "COND_CLAUSES", stmtN "BUTLAST"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, _) ← elemEquiv a
          let (prf, tgt) ← applyRule (e2RuleN "rel_butlast") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "COND_CLAUSES",
            ← prem pe "BUTLAST", xs[3]!, e]
          return (arr l l, tgt, prf) }
  if env.contains (e2RuleN "rel_zip") then
    cr := cr.insert (hp "dk_ZIP")
      { keyName := hp "dk_ZIP", displayName := "ZIP", typeArity := 2, cutRank := 3, needsChoiceSel := true,
        premDecls := listPrems ++ prodPrems.map stmtN ++ #[stmtN "ZIP"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let xs := src.getAppArgs
          let la ← listAT pe xs[2]! xs[3]! a
          let lb ← listAT pe xs[2]! xs[4]! b
          let c1 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_1) xs[2]!
          let prodCode := mkAppN (mkConst (hp "dk_prod")) #[holSelE, holSelValidE, c1, xs[3]!, xs[4]!]
          let pr ← prodAT prodCode #[a, b] (← prodArgs pe prodCode #[a, b])
          let lp ← listAT pe xs[2]! prodCode pr
          let (ea, _) ← elemEquiv a
          let (eb, _) ← elemEquiv b
          let (prf, tgt) ← applyRule (e2RuleN "rel_zip") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "FST", ← prem pe "SND",
            ← prem pe "PAIR", ← prem pe "ZIP", xs[3]!, xs[4]!, ea, eb]
          return (arr la (arr lb lp), tgt, prf) }
  if env.contains (e2RuleN "rel_int_mod") then
    for (nm, tgt) in [("dk_int_mod", "rel_int_mod"), ("dk_num_mod", "rel_num_mod")] do
      let key := hp nm
      cr := cr.insert key
        { keyName := key, displayName := nm, typeArity := 0, cutRank := 5,
          needsChoiceSel := true,
          premDecls := (intPrems ++ realPrems ++ intCastPrems ++ #["real_sub", "int_divides"]).map stmtN,
          mkRule := fun pe src _ => do
            let args ← intCastArgs pe src.getAppArgs[2]!
            let i ← intAT (args.extract 0 2)
            let c1 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_1) src.getAppArgs[2]!
            let n ← numAT pe c1
            let (prf, tgtE) ← applyRule (e2RuleN tgt)
              (args ++ #[← prem pe "real_sub", ← prem pe "int_divides"])
            let base := if nm == "dk_num_mod" then n else i
            return (arr base (arr base (arr base .propIff)), tgtE, prf) }
  if env.contains (e2RuleN "rel_cong") then
    let key := hp "dkEsc_123_124_61_61_124_125"
    cr := cr.insert key
      { keyName := key, displayName := "{|==|}", typeArity := 1, cutRank := 0,
        needsChoiceSel := false, premDecls := #[],
        mkRule := fun _ src as => do
          let a := as[0]!
          let tc := src.getAppArgs[0]!
          let rE ← liftM (a.relExpr : MetaM Expr)
          let (prf, tgtE) ← applyRule (e2RuleN "rel_cong") #[tc, rE]
          return (arr a (arr a (arr (arr a (arr a .propIff)) .propIff)), tgtE, prf) }
  if env.contains (e2RuleN "rel_int_coprime") then
    for (nm, tgt, comp) in [("dk_int_coprime", "rel_int_coprime", "dk_int"), ("dk_num_coprime", "rel_num_coprime", "dk_num")] do
      let key := hp nm
      cr := cr.insert key
        { keyName := key, displayName := nm, typeArity := 0, cutRank := 5,
          needsChoiceSel := true,
          premDecls := (intPrems ++ realPrems ++ intCastPrems ++ #["FST", "SND", "PAIR", "BIT1_THM"]).map stmtN,
          mkRule := fun pe src _ => do
            let c5 := src.getAppArgs[2]!
            let args ← intCastArgs pe c5
            let i ← intAT (args.extract 0 2)
            let c1 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_1) c5
            let n ← numAT pe c1
            let compAT ← pure (if comp == "dk_int" then i else n)
            let compCut ← pure (if comp == "dk_int" then c5 else c1)
            let code := mkApp3 (mkConst (hp comp)) holSelE holSelValidE compCut
            let pairCode := mkAppN (mkConst (hp "dk_prod")) #[holSelE, holSelValidE, c1, code, code]
            let pa ← prodArgs pe pairCode #[compAT, compAT]
            let pt ← prodAT pairCode #[compAT, compAT] pa
            let extra ← #["FST", "SND", "PAIR", "ADD_CLAUSES", "BIT1_THM"].mapM (prem pe)
            let (prf, tgtE) ← applyRule (e2RuleN tgt) (args ++ extra)
            return (arr pt .propIff, tgtE, prf) }
  -- Batch24: int_gcd / int_lcm (choice-eliminated pair argument, Cut_5)
  if env.contains (e2RuleN "rel_int_gcd") && env.contains (e2RuleN "rel_int_lcm") then
    for (nm, tgt, extra) in [("dk_int_gcd", "rel_int_gcd",
        #["FST", "SND", "PAIR", "int_divides", "INT_GCD_EXISTS_POS"]),
        ("dk_int_lcm", "rel_int_lcm",
        #["FST", "SND", "PAIR", "int_divides", "INT_GCD_EXISTS_POS", "COND_CLAUSES", "real_abs",
          "INT_LCM_POS", "INT_MUL_LCM_GCD", "INT_LCM"])] do
      let key := hp nm
      cr := cr.insert key
        { keyName := key, displayName := nm, typeArity := 0, cutRank := 5,
          needsChoiceSel := true,
          premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
          mkRule := fun pe src _ => do
            let c5 := src.getAppArgs[2]!
            let args ← intCastArgs pe c5
            let i ← intAT (args.extract 0 2)
            let c1 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_1) c5
            let code := mkApp3 (mkConst (hp "dk_int")) holSelE holSelValidE c5
            let pairCode := mkAppN (mkConst (hp "dk_prod")) #[holSelE, holSelValidE, c1, code, code]
            let pa ← prodArgs pe pairCode #[i, i]
            let pt ← prodAT pairCode #[i, i] pa
            let extraE ← extra.mapM (prem pe)
            let (prf, tgtE) ← applyRule (e2RuleN tgt) (args ++ extraE)
            return (arr pt i, tgtE, prf) }
  if env.contains (e2RuleN "rel_prime") then
    cr := cr.insert (hp "dk_prime")
      { keyName := hp "dk_prime", displayName := "prime", typeArity := 0, cutRank := 5,
        needsChoiceSel := true,
        premDecls := numPrems ++ #[stmtN "ADD_CLAUSES", stmtN "MULT_CLAUSES", stmtN "divides",
          stmtN "BIT1_THM", stmtN "prime"],
        mkRule := fun pe src _ => do
          let c5 := src.getAppArgs[2]!
          let n ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_1) c5)
          let (prf, tgt) ← applyRule (e2RuleN "rel_prime") #[c5, ← prem pe "num_INDUCTION",
            ← prem pe "NOT_SUC", ← prem pe "SUC_INJ", ← prem pe "ADD_CLAUSES",
            ← prem pe "MULT_CLAUSES", ← prem pe "divides", ← prem pe "BIT1_THM", ← prem pe "prime"]
          return (arr n .propIff, tgt, prf) }
  if env.contains (e2RuleN "rel_num_of_int") then
    cr := cr.insert (hp "dk_num_of_int")
      { keyName := hp "dk_num_of_int", displayName := "num_of_int", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ #["num_of_int"]).map stmtN,
        mkRule := fun pe src _ => do
          let c5 := src.getAppArgs[2]!
          let largs ← intLawArgs pe c5
          let i ← intAT (largs.extract 0 2)
          let c1 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_1) c5
          let n ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_num_of_int")
            (largs.push (← prem pe "num_of_int"))
          return (arr i n, tgt, prf) }
  cr := cr.insert (hp "dk_COND")
    { keyName := hp "dk_COND", displayName := "COND", typeArity := 1, needsChoiceSel := true,
      premDecls := #[stmtN "COND_CLAUSES"]
      mkRule := fun pe src as => do
        let a := as[0]!
        let aCode := src.getAppArgs.back!
        let (prf, tgt) ← ruleProof "rel_cond" #[← prem pe "COND_CLAUSES", aCode, ← liftM (a.relExpr : MetaM Expr)]
        return (arr .propIff (arr a (arr a a)), tgt, prf) }
  cr := cr.insert (hp "dk_IN")
    { keyName := hp "dk_IN", displayName := "IN", typeArity := 1, needsChoiceSel := true,
      premDecls := #[stmtN "IN"]
      mkRule := fun pe src as => do
        let a := as[0]!
        let aCode := src.getAppArgs.back!
        let (prf, tgt) ← ruleProof "rel_in" #[← prem pe "IN", aCode, ← liftM (a.relExpr : MetaM Expr)]
        return (arr a (arr (arr a .propIff) .propIff), tgt, prf) }
  for name in #["real_le", "real_lt"] do
    if env.contains (e2RuleN ("rel_" ++ name)) then
      let rule := realBin name true
      cr := cr.insert rule.keyName rule
  for name in #["real_ge", "real_gt"] do
    if env.contains (e2RuleN ("rel_" ++ name)) then
      let rule := realBin name true #[name]
      cr := cr.insert rule.keyName rule
  for name in #["real_add", "real_mul"] do
    if env.contains (e2RuleN ("rel_" ++ name)) then
      let rule := realBin name false
      cr := cr.insert rule.keyName rule
  if env.contains (e2RuleN "rel_real_sub") then
    let rule := realBin "real_sub" false #["real_sub"]
    cr := cr.insert rule.keyName rule
  for name in #["real_neg", "real_inv"] do
    if env.contains (e2RuleN ("rel_" ++ name)) then
      let rule := realUn name
      cr := cr.insert rule.keyName rule
  if env.contains (e2RuleN "rel_real_div") then
    let rule := realBin "real_div" false #["real_div"]
    cr := cr.insert rule.keyName rule
  if env.contains (e2RuleN "rel_sqrt") then
    let rule := realUn "sqrt" #["num_INDUCTION", "NOT_SUC", "SUC_INJ",
      "ARITH_ZERO", "ARITH_SUC", "ADD_CLAUSES", "BIT0", "BIT1", "real_pow", "SQRT_WORKS", "SQRT_NEG"]
    cr := cr.insert rule.keyName rule
  if env.contains (e2RuleN "rel_real_sgn") then
    let rule := realUn "real_sgn" #["COND_CLAUSES", "real_sgn"]
    cr := cr.insert rule.keyName rule
  if env.contains (e2RuleN "rel_real_abs") then
    let rule := realUn "real_abs" #["COND_CLAUSES", "real_abs"]
    cr := cr.insert rule.keyName rule
  if env.contains (e2RuleN "rel_real_of_num") then
    let key := hp "dk_real_of_num"
    let prems := #["num_INDUCTION", "NOT_SUC", "SUC_INJ", "REAL_OF_NUM_SUC"]
    cr := cr.insert key
      { keyName := key, displayName := "real_of_num", typeArity := 0, cutRank := 4,
        needsChoiceSel := true, premDecls := (realPrems ++ prems).map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← realArgs pe c
          let r ← realAT args
          let n ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_4_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_real_of_num") (args ++ (← prems.mapM (prem pe)))
          return (arr n r, tgt, prf) }
  if env.contains (e2RuleN "rel_dest_nadd") then
    let key := hp "dk_dest_nadd"
    cr := cr.insert key
      { keyName := key, displayName := "dest_nadd", typeArity := 0, cutRank := 2,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let na ← naddAT args
          let n1 ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_dest_nadd") args
          return (arr na (arr n1 n1), tgt, prf) }
  if env.contains (e2RuleN "rel_mk_nadd") then
    let key := hp "dk_mk_nadd"
    cr := cr.insert key
      { keyName := key, displayName := "mk_nadd", typeArity := 0, cutRank := 2,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let na ← naddAT args
          let n1 ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_mk_nadd") args
          return (arr (arr n1 n1) na, tgt, prf) }
  if env.contains (e2RuleN "rel_nadd_add") then
    let key := hp "dk_nadd_add"
    cr := cr.insert key
      { keyName := key, displayName := "nadd_add", typeArity := 0, cutRank := 2,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let na ← naddAT args
          let (prf, tgt) ← applyRule (e2RuleN "rel_nadd_add") args
          return (arr na (arr na na), tgt, prf) }
  if env.contains (e2RuleN "rel_nadd_of_num") then
    let key := hp "dk_nadd_of_num"
    cr := cr.insert key
      { keyName := key, displayName := "nadd_of_num", typeArity := 0, cutRank := 2,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let na ← naddAT args
          let n1 ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_nadd_of_num") args
          return (arr n1 na, tgt, prf) }
  if env.contains (e2RuleN "rel_nadd_mul") then
    let key := hp "dk_nadd_mul"
    cr := cr.insert key
      { keyName := key, displayName := "nadd_mul", typeArity := 0, cutRank := 2,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let na ← naddAT args
          let (prf, tgt) ← applyRule (e2RuleN "rel_nadd_mul") args
          return (arr na (arr na na), tgt, prf) }
  if env.contains (e2RuleN "rel_nadd_rinv") then
    let key := hp "dk_nadd_rinv"
    cr := cr.insert key
      { keyName := key, displayName := "nadd_rinv", typeArity := 0, cutRank := 2,
        needsChoiceSel := true, premDecls := rinvPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← rinvArgs pe c
          let na ← naddAT (← naddArgs pe c)
          let n1 ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_nadd_rinv") args
          return (arr na (arr n1 n1), tgt, prf) }
  if env.contains (e2RuleN "rel_nadd_inv") then
    let key := hp "dk_nadd_inv"
    cr := cr.insert key
      { keyName := key, displayName := "nadd_inv", typeArity := 0, cutRank := 2,
        needsChoiceSel := true, premDecls := invPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← invArgs pe c
          let na ← naddAT (← naddArgs pe c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_nadd_inv") args
          return (arr na na, tgt, prf) }
  if env.contains (e2RuleN "rel_nadd_eq") then
    let key := hp "dk_nadd_eq"
    cr := cr.insert key
      { keyName := key, displayName := "nadd_eq", typeArity := 0, cutRank := 2,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let na ← naddAT args
          let (prf, tgt) ← applyRule (e2RuleN "rel_nadd_eq") args
          return (arr na (arr na .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_nadd_le") then
    let key := hp "dk_nadd_le"
    cr := cr.insert key
      { keyName := key, displayName := "nadd_le", typeArity := 0, cutRank := 2,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let na ← naddAT args
          let (prf, tgt) ← applyRule (e2RuleN "rel_nadd_le") args
          return (arr na (arr na .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_dest_finite_image") then
    let key := hp "dk_dest_finite_image"
    cr := cr.insert key
      { keyName := key, displayName := "dest_finite_image", typeArity := 1, cutRank := 2,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let c := src.getAppArgs[2]!
          let args ← finiteImageArgs pe c a src.getAppArgs[3]!
          let fi ← finiteImageAT args
          let n1 ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_dest_finite_image") args
          return (arr fi n1, tgt, prf) }
  if env.contains (e2RuleN "rel_finite_index") then
    let key := hp "dk_finite_index"
    cr := cr.insert key
      { keyName := key, displayName := "finite_index", typeArity := 1, cutRank := 2,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let c := src.getAppArgs[2]!
          let args ← finiteImageArgs pe c a src.getAppArgs[3]!
          let fi ← finiteImageAT args
          let n1 ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_finite_index") args
          return (arr n1 fi, tgt, prf) }
  if env.contains (e2RuleN "rel_dest_finite_sum") then
    let key := hp "dk_dest_finite_sum"
    cr := cr.insert key
      { keyName := key, displayName := "dest_finite_sum", typeArity := 2, cutRank := 2,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!; let b := as[1]!
          let c := src.getAppArgs[2]!
          let args ← finiteSumArgs pe c a b src.getAppArgs[3]! src.getAppArgs[4]!
          let fs ← finiteSumAT args
          let n1 ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_dest_finite_sum") args
          return (arr fs n1, tgt, prf) }
  if env.contains (e2RuleN "rel_mk_finite_sum") then
    let key := hp "dk_mk_finite_sum"
    cr := cr.insert key
      { keyName := key, displayName := "mk_finite_sum", typeArity := 2, cutRank := 2,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!; let b := as[1]!
          let c := src.getAppArgs[2]!
          let args ← finiteSumArgs pe c a b src.getAppArgs[3]! src.getAppArgs[4]!
          let fs ← finiteSumAT args
          let n1 ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_mk_finite_sum") args
          return (arr n1 fs, tgt, prf) }
  if env.contains (e2RuleN "rel_dest_cart") then
    let key := hp "dk_dest_cart"
    cr := cr.insert key
      { keyName := key, displayName := "dest_cart", typeArity := 2, cutRank := 3,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!; let b := as[1]!
          let c := src.getAppArgs[2]!
          let (eA, _) ← elemEquiv a
          let (eB, _) ← elemEquiv b
          let args ← cartArgs pe c src.getAppArgs[3]! src.getAppArgs[4]! eA eB
          let ca ← cartAT args
          let c2 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_2) c
          let fi ← finiteImageAT (← finiteImageArgs pe c2 b src.getAppArgs[4]!)
          let (prf, tgt) ← applyRule (e2RuleN "rel_dest_cart") args
          return (arr ca (arr fi a), tgt, prf) }
  if env.contains (e2RuleN "rel_mk_cart") then
    let key := hp "dk_mk_cart"
    cr := cr.insert key
      { keyName := key, displayName := "mk_cart", typeArity := 2, cutRank := 3,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!; let b := as[1]!
          let c := src.getAppArgs[2]!
          let (eA, _) ← elemEquiv a
          let (eB, _) ← elemEquiv b
          let args ← cartArgs pe c src.getAppArgs[3]! src.getAppArgs[4]! eA eB
          let ca ← cartAT args
          let c2 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_2) c
          let fi ← finiteImageAT (← finiteImageArgs pe c2 b src.getAppArgs[4]!)
          let (prf, tgt) ← applyRule (e2RuleN "rel_mk_cart") args
          return (arr (arr fi a) ca, tgt, prf) }
  if env.contains (e2RuleN "rel_lambda") then
    let key := hp "dk_lambda"
    cr := cr.insert key
      { keyName := key, displayName := "lambda", typeArity := 2, cutRank := 3,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!; let b := as[1]!
          let c := src.getAppArgs[2]!
          let (eA, _) ← elemEquiv a
          let (eB, _) ← elemEquiv b
          let args ← cartArgs pe c src.getAppArgs[3]! src.getAppArgs[4]! eA eB
          let ca ← cartAT args
          let n1 ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_lambda") args
          return (arr (arr n1 a) ca, tgt, prf) }
  if env.contains (e2RuleN "rel_pastecart") then
    let key := hp "dk_pastecart"
    cr := cr.insert key
      { keyName := key, displayName := "pastecart", typeArity := 3, cutRank := 3,
        needsChoiceSel := true, premDecls := pastePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!; let m := as[1]!; let n := as[2]!
          let c := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!; let mCode := src.getAppArgs[4]!; let nCode := src.getAppArgs[5]!
          let (eA, _) ← elemEquiv a
          let (eM, _) ← elemEquiv m
          let (eN, _) ← elemEquiv n
          let c2 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_2) c
          let fsArgs ← finiteSumIndexEquivArgs pe c2 mCode nCode eM eN
          let eSum ← liftM (mkAppM (e2RuleN "finiteSumIndexEquiv") fsArgs : MetaM Expr)
          let sumCode := finiteSumTypeCode c2 mCode nCode
          let cartM ← cartAT (← cartArgs pe c aCode mCode eA eM)
          let cartN ← cartAT (← cartArgs pe c aCode nCode eA eN)
          let cartSum ← cartAT (← cartArgs pe c aCode sumCode eA eSum)
          let args ← pastecartRuleArgs pe c aCode mCode nCode eA eM eN
          let (prf, tgt) ← applyRule (e2RuleN "rel_pastecart") args
          return (arr cartM (arr cartN cartSum), tgt, prf) }
  if env.contains (e2RuleN "rel_fstcart") then
    let key := hp "dk_fstcart"
    cr := cr.insert key
      { keyName := key, displayName := "fstcart", typeArity := 3, cutRank := 3,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!; let m := as[1]!; let n := as[2]!
          let c := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!; let mCode := src.getAppArgs[4]!; let nCode := src.getAppArgs[5]!
          let (eA, _) ← elemEquiv a
          let (eM, _) ← elemEquiv m
          let (eN, _) ← elemEquiv n
          let c2 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_2) c
          let eSum ← liftM (mkAppM (e2RuleN "finiteSumIndexEquiv")
            (← finiteSumIndexEquivArgs pe c2 mCode nCode eM eN) : MetaM Expr)
          let sumCode := finiteSumTypeCode c2 mCode nCode
          let cartM ← cartAT (← cartArgs pe c aCode mCode eA eM)
          let cartSum ← cartAT (← cartArgs pe c aCode sumCode eA eSum)
          let args ← cartReindexRuleArgs pe c aCode mCode nCode eA eM eN
          let (prf, tgt) ← applyRule (e2RuleN "rel_fstcart") args
          return (arr cartSum cartM, tgt, prf) }
  if env.contains (e2RuleN "rel_sndcart") then
    let key := hp "dk_sndcart"
    cr := cr.insert key
      { keyName := key, displayName := "sndcart", typeArity := 3, cutRank := 3,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!; let m := as[1]!; let n := as[2]!
          let c := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!; let mCode := src.getAppArgs[4]!; let nCode := src.getAppArgs[5]!
          let (eA, _) ← elemEquiv a
          let (eM, _) ← elemEquiv m
          let (eN, _) ← elemEquiv n
          let c2 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_2) c
          let eSum ← liftM (mkAppM (e2RuleN "finiteSumIndexEquiv")
            (← finiteSumIndexEquivArgs pe c2 mCode nCode eM eN) : MetaM Expr)
          let sumCode := finiteSumTypeCode c2 mCode nCode
          let cartN ← cartAT (← cartArgs pe c aCode nCode eA eN)
          let cartSum ← cartAT (← cartArgs pe c aCode sumCode eA eSum)
          let args ← cartReindexRuleArgs pe c aCode mCode nCode eA eM eN
          let (prf, tgt) ← applyRule (e2RuleN "rel_sndcart") args
          return (arr cartSum cartN, tgt, prf) }
  if env.contains (e2RuleN "rel_PCROSS") then
    let key := hp "dk_PCROSS"
    cr := cr.insert key
      { keyName := key, displayName := "PCROSS", typeArity := 3, cutRank := 3,
        needsChoiceSel := true, premDecls := pastePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!; let m := as[1]!; let n := as[2]!
          let c := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!; let mCode := src.getAppArgs[4]!; let nCode := src.getAppArgs[5]!
          let (eA, _) ← elemEquiv a
          let (eM, _) ← elemEquiv m
          let (eN, _) ← elemEquiv n
          let c2 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_2) c
          let eSum ← liftM (mkAppM (e2RuleN "finiteSumIndexEquiv")
            (← finiteSumIndexEquivArgs pe c2 mCode nCode eM eN) : MetaM Expr)
          let sumCode := finiteSumTypeCode c2 mCode nCode
          let cartM ← cartAT (← cartArgs pe c aCode mCode eA eM)
          let cartN ← cartAT (← cartArgs pe c aCode nCode eA eN)
          let cartSum ← cartAT (← cartArgs pe c aCode sumCode eA eSum)
          let args ← pastecartRuleArgs pe c aCode mCode nCode eA eM eN
          let (prf, tgt) ← applyRule (e2RuleN "rel_PCROSS") args
          return (arr (arr cartM .propIff) (arr (arr cartN .propIff) (arr cartSum .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_cart_apply") then
    let key := hp "dkEsc_123_124_36_124_125"
    cr := cr.insert key
      { keyName := key, displayName := "{|$|}", typeArity := 2, cutRank := 3,
        needsChoiceSel := true, premDecls := finiteImagePrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!; let b := as[1]!
          let c := src.getAppArgs[2]!
          let (eA, _) ← elemEquiv a
          let (eB, _) ← elemEquiv b
          let args ← cartArgs pe c src.getAppArgs[3]! src.getAppArgs[4]! eA eB
          let ca ← cartAT args
          let c1 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1)
            (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_2) c)
          let n1 ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_cart_apply") args
          return (arr ca (arr n1 a), tgt, prf) }
  if env.contains (e2RuleN "rel_dest_hreal") then
    let key := hp "dk_dest_hreal"
    cr := cr.insert key
      { keyName := key, displayName := "dest_hreal", typeArity := 0, cutRank := 3,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let hr ← hrealAT args
          let na ← hrealNaddAT pe c
          let (prf, tgt) ← applyRule (e2RuleN "rel_dest_hreal") args
          return (arr hr (arr na .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_mk_hreal") then
    let key := hp "dk_mk_hreal"
    cr := cr.insert key
      { keyName := key, displayName := "mk_hreal", typeArity := 0, cutRank := 3,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let hr ← hrealAT args
          let na ← hrealNaddAT pe c
          let (prf, tgt) ← applyRule (e2RuleN "rel_mk_hreal") args
          return (arr (arr na .propIff) hr, tgt, prf) }
  if env.contains (e2RuleN "rel_hreal_of_num") then
    let key := hp "dk_hreal_of_num"
    cr := cr.insert key
      { keyName := key, displayName := "hreal_of_num", typeArity := 0, cutRank := 3,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let hr ← hrealAT args
          let n1 ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_hreal_of_num") args
          return (arr n1 hr, tgt, prf) }
  if env.contains (e2RuleN "rel_hreal_add") then
    let key := hp "dk_hreal_add"
    cr := cr.insert key
      { keyName := key, displayName := "hreal_add", typeArity := 0, cutRank := 3,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let hr ← hrealAT args
          let (prf, tgt) ← applyRule (e2RuleN "rel_hreal_add") args
          return (arr hr (arr hr hr), tgt, prf) }
  if env.contains (e2RuleN "rel_hreal_mul") then
    let key := hp "dk_hreal_mul"
    cr := cr.insert key
      { keyName := key, displayName := "hreal_mul", typeArity := 0, cutRank := 3,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let hr ← hrealAT args
          let (prf, tgt) ← applyRule (e2RuleN "rel_hreal_mul") args
          return (arr hr (arr hr hr), tgt, prf) }
  if env.contains (e2RuleN "rel_hreal_le") then
    let key := hp "dk_hreal_le"
    cr := cr.insert key
      { keyName := key, displayName := "hreal_le", typeArity := 0, cutRank := 3,
        needsChoiceSel := true, premDecls := naddPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← naddArgs pe c
          let hr ← hrealAT args
          let (prf, tgt) ← applyRule (e2RuleN "rel_hreal_le") args
          return (arr hr (arr hr .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_hreal_inv") then
    let key := hp "dk_hreal_inv"
    cr := cr.insert key
      { keyName := key, displayName := "hreal_inv", typeArity := 0, cutRank := 3,
        needsChoiceSel := true, premDecls := invPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← invArgs pe c
          let hr ← hrealAT (← naddArgs pe c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_hreal_inv") args
          return (arr hr hr, tgt, prf) }
  for (nm, shape) in [("treal_of_num", 0), ("treal_neg", 1), ("treal_add", 2),
      ("treal_mul", 2), ("treal_le", 3), ("treal_eq", 3)] do
    if env.contains (e2RuleN ("rel_" ++ nm)) then
      let rule := trealRule nm shape
      cr := cr.insert rule.keyName rule
  if env.contains (e2RuleN "rel_treal_inv") then
    let key := hp "dk_treal_inv"
    cr := cr.insert key
      { keyName := key, displayName := "treal_inv", typeArity := 0, cutRank := 3,
        needsChoiceSel := true, premDecls := invPrems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← invArgs pe c
          let tr ← trealAT pe c
          let (prf, tgt) ← applyRule (e2RuleN "rel_treal_inv") args
          return (arr tr tr, tgt, prf) }
  if env.contains (e2RuleN "rel_real_pow") then
    let key := hp "dk_real_pow"
    let prems := #["num_INDUCTION", "NOT_SUC", "SUC_INJ", "real_pow"]
    cr := cr.insert key
      { keyName := key, displayName := "real_pow", typeArity := 0, cutRank := 4,
        needsChoiceSel := true, premDecls := (realPrems ++ prems).map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← realArgs pe c
          let r ← realAT args
          let n ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_4_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_real_pow") (args ++ (← prems.mapM (prem pe)))
          return (arr r (arr n r), tgt, prf) }
  for name in #["sup", "inf"] do
    if env.contains (e2RuleN ("rel_" ++ name)) then
      let key := hp ("dk_" ++ name)
      let prems := #["IN", name]
      cr := cr.insert key
        { keyName := key, displayName := name, typeArity := 0, cutRank := 4,
          needsChoiceSel := true, premDecls := (realPrems ++ prems).map stmtN,
          mkRule := fun pe src _ => do
            let args ← realArgs pe src.getAppArgs[2]!
            let r ← realAT args
            let (prf, tgt) ← applyRule (e2RuleN ("rel_" ++ name)) (args ++ (← prems.mapM (prem pe)))
            return (arr (arr r .propIff) r, tgt, prf) }
  if env.contains (e2RuleN "rel_sum") then
    let key := hp "dk_sum"
    let prems := #["COND_CLAUSES", "IN", "NOT_IN_EMPTY", "IN_INSERT", "FINITE_INDUCT", "FINITE_RULES",
      "SUM_CLAUSES", "SUM_SUPPORT", "IN_SUPPORT", "NEUTRAL_REAL_ADD", "SUM_DEGENERATE", "IN_ELIM_THM"]
    cr := cr.insert key
      { keyName := key, displayName := "sum", typeArity := 1, cutRank := 4,
        needsChoiceSel := true, premDecls := (realPrems ++ prems).map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let args ← realArgs pe src.getAppArgs[2]!
          let r ← realAT args
          let rel ← liftM (a.relExpr : MetaM Expr)
          let prems ← prems.mapM (prem pe)
          let (prf, tgt) ← applyRule (e2RuleN "rel_sum")
            (args ++ prems ++ #[src.getAppArgs.back!, rel, ← a.biTotalExpr, ← a.biUniqueExpr])
          return (arr (arr a .propIff) (arr (arr a r) r), tgt, prf) }
  if env.contains (e2RuleN "rel_wf") then
    cr := cr.insert (hp "dk_WF")
      { keyName := hp "dk_WF", displayName := "WF", typeArity := 1,
        premDecls := #[stmtN "WF_IND"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let bt ← AlignedType.biTotalExpr a
          let bu ← AlignedType.biUniqueExpr a
          let (prf, tgt) ← applyRule (e2RuleN "rel_wf") #[← prem pe "WF_IND",
            src.getAppArgs.back!, r, bt, bu]
          return (arr (arr a (arr a .propIff)) .propIff, tgt, prf) }
  if env.contains (e2RuleN "rel_num_divides") then
    cr := cr.insert (hp "dk_num_divides")
      { keyName := hp "dk_num_divides", displayName := "num_divides", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := numPrems ++ #["ADD_CLAUSES", "MULT_CLAUSES", "divides"].map stmtN,
        mkRule := fun pe src _ => do
          let c5 := src.getAppArgs[2]!
          let c1 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_1) c5
          let n ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_num_divides") #[c5, ← prem pe "num_INDUCTION",
            ← prem pe "NOT_SUC", ← prem pe "SUC_INJ", ← prem pe "ADD_CLAUSES",
            ← prem pe "MULT_CLAUSES", ← prem pe "divides"]
          return (arr n (arr n .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_image") then
    cr := cr.insert (hp "dk_IMAGE")
      { keyName := hp "dk_IMAGE", displayName := "IMAGE", typeArity := 2,
        premDecls := #["IN", "IN_IMAGE"].map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let srcArgs := src.getAppArgs
          let ra ← liftM (a.relExpr : MetaM Expr)
          let rb ← liftM (b.relExpr : MetaM Expr)
          let bt ← AlignedType.biTotalExpr a
          let bu ← AlignedType.biUniqueExpr b
          let (prf, tgt) ← applyRule (e2RuleN "rel_image") #[← prem pe "IN", ← prem pe "IN_IMAGE",
            srcArgs[0]!, srcArgs[1]!, ra, rb, bt, bu]
          return (arr (arr a b) (arr (arr a .propIff) (arr b .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_gspec") then
    let key := hp "dk_GSPEC"
    cr := cr.insert key
      { keyName := key, displayName := "GSPEC", typeArity := 1, premDecls := #[stmtN "GSPEC"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let (prf, tgt) ← applyRule (e2RuleN "rel_gspec") #[← prem pe "GSPEC", src.getAppArgs.back!, r]
          let p := arr a .propIff
          return (arr p p, tgt, prf) }
  for name in #["int_le", "int_lt"] do
    if env.contains (e2RuleN ("rel_" ++ name)) then
      let rule := intBin name true
      cr := cr.insert rule.keyName rule
  for name in #["int_ge", "int_gt"] do
    if env.contains (e2RuleN ("rel_" ++ name)) then
      let key := hp ("dk_" ++ name)
      let extra := #[name.replace "int_" "real_", name]
      cr := cr.insert key
        { keyName := key, displayName := name, typeArity := 0, cutRank := 5,
          needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
          mkRule := fun pe src _ => do
            let args ← intCastArgs pe src.getAppArgs[2]!
            let i ← intAT (args.extract 0 2)
            let (prf, tgt) ← applyRule (e2RuleN ("rel_" ++ name)) (args ++ (← extra.mapM (prem pe)))
            return (arr i (arr i .propIff), tgt, prf) }
  for name in #["int_mul", "int_add"] do
    if env.contains (e2RuleN ("rel_" ++ name)) then
      let rule := intBin name false
      cr := cr.insert rule.keyName rule

  if env.contains (e2RuleN "rel_int_of_num") then
    let key := hp "dk_int_of_num"
    cr := cr.insert key
      { keyName := key, displayName := "int_of_num", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems).map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← intLawArgs pe c
          let i ← intAT (args.extract 0 2)
          let n ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_int_of_num") args
          return (arr n i, tgt, prf) }

  if env.contains (e2RuleN "rel_int_neg") then
    let key := hp "dk_int_neg"
    cr := cr.insert key
      { keyName := key, displayName := "int_neg", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems).map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← intCastArgs pe c
          let i ← intAT (args.extract 0 2)
          let (prf, tgt) ← applyRule (e2RuleN "rel_int_neg") args
          return (arr i i, tgt, prf) }

  if env.contains (e2RuleN "rel_int_pow") then
    let key := hp "dk_int_pow"
    cr := cr.insert key
      { keyName := key, displayName := "int_pow", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ #["real_pow"]).map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← intCastArgs pe c
          let i ← intAT (args.extract 0 2)
          let n ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_1) c)
          let (prf, tgt) ← applyRule (e2RuleN "rel_int_pow") (args.push (← prem pe "real_pow"))
          return (arr i (arr n i), tgt, prf) }

  if env.contains (e2RuleN "rel_int_abs") then
    let key := hp "dk_int_abs"
    let extra := #["COND_CLAUSES", "real_abs"]
    cr := cr.insert key
      { keyName := key, displayName := "int_abs", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
        mkRule := fun pe src _ => do
          let args ← intCastArgs pe src.getAppArgs[2]!
          let i ← intAT (args.extract 0 2)
          let (prf, tgt) ← applyRule (e2RuleN "rel_int_abs") (args ++ (← extra.mapM (prem pe)))
          return (arr i i, tgt, prf) }

  if env.contains (e2RuleN "rel_int_sub") then
    let key := hp "dk_int_sub"
    let extra := #["real_sub"]
    cr := cr.insert key
      { keyName := key, displayName := "int_sub", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
        mkRule := fun pe src _ => do
          let args ← intCastArgs pe src.getAppArgs[2]!
          let i ← intAT (args.extract 0 2)
          let (prf, tgt) ← applyRule (e2RuleN "rel_int_sub") (args ++ (← extra.mapM (prem pe)))
          return (arr i (arr i i), tgt, prf) }

  if env.contains (e2RuleN "rel_rem") then
    let key := hp "dk_rem"
    let extra := #["COND_CLAUSES", "real_abs", "INT_DIVISION", "INT_DIV_0", "INT_REM_0"]
    cr := cr.insert key
      { keyName := key, displayName := "rem", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
        mkRule := fun pe src _ => do
          let args ← intCastArgs pe src.getAppArgs[2]!
          let i ← intAT (args.extract 0 2)
          let (prf, tgt) ← applyRule (e2RuleN "rel_rem") (args ++ (← extra.mapM (prem pe)))
          return (arr i (arr i i), tgt, prf) }

  if env.contains (e2RuleN "rel_div") then
    let key := hp "dk_div"
    let extra := #["COND_CLAUSES", "real_abs", "INT_DIVISION", "INT_DIV_0", "INT_REM_0"]
    cr := cr.insert key
      { keyName := key, displayName := "div", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
        mkRule := fun pe src _ => do
          let args ← intCastArgs pe src.getAppArgs[2]!
          let i ← intAT (args.extract 0 2)
          let (prf, tgt) ← applyRule (e2RuleN "rel_div") (args ++ (← extra.mapM (prem pe)))
          return (arr i (arr i i), tgt, prf) }

  if env.contains (e2RuleN "rel_real_zpow") then
    let key := hp "dk_real_zpow"
    let extra := #["real_pow", "COND_CLAUSES", "INT_OF_NUM_OF_INT", "real_zpow"]
    cr := cr.insert key
      { keyName := key, displayName := "real_zpow", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let args ← intCastArgs pe c
          let i ← intAT (args.extract 0 2)
          let c4 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_4) c
          let r ← realAT #[c4, args[2]!]
          let (prf, tgt) ← applyRule (e2RuleN "rel_real_zpow") (args ++ (← extra.mapM (prem pe)))
          return (arr r (arr i r), tgt, prf) }

  if env.contains (e2RuleN "rel_int_divides") then
    let key := hp "dk_int_divides"
    let extra := #["int_divides"]
    cr := cr.insert key
      { keyName := key, displayName := "int_divides", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
        mkRule := fun pe src _ => do
          let args ← intCastArgs pe src.getAppArgs[2]!
          let i ← intAT (args.extract 0 2)
          let (prf, tgt) ← applyRule (e2RuleN "rel_int_divides") (args ++ (← extra.mapM (prem pe)))
          return (arr i (arr i .propIff), tgt, prf) }

  if env.contains (e2RuleN "rel_dist") then
    let key := hp "dk_dist"
    let extra := prodPrems ++ #["PRE", "SUB", "ADD_CLAUSES", "dist"]
    cr := cr.insert key
      { keyName := key, displayName := "dist", typeArity := 0, cutRank := 1,
        needsChoiceSel := true, premDecls := numPrems ++ extra.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let n ← numAT pe c
          let code := mkApp3 (mkConst (hp "dk_num")) holSelE holSelValidE c
          let pairCode := mkAppN (mkConst (hp "dk_prod")) #[holSelE, holSelValidE, c, code, code]
          let pa ← prodArgs pe pairCode #[n, n]
          let nt ← prodAT pairCode #[n, n] pa
          let prems ← (numPrems ++ extra.map stmtN).mapM fun premise =>
            liftM (pe.getPremise premise : MetaM Expr)
          let (prf, tgt) ← applyRule (e2RuleN "rel_dist") (#[c] ++ prems)
          return (arr nt n, tgt, prf) }

  if env.contains (e2RuleN "rel_psubset") then
    let key := hp "dk_PSUBSET"
    let prems := #["IN", "SUBSET", "PSUBSET"]
    cr := cr.insert key
      { keyName := key, displayName := "PSUBSET", typeArity := 1, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let (prf, tgt) ← applyRule (e2RuleN "rel_psubset")
            ((← prems.mapM (prem pe)) ++ #[src.getAppArgs.back!, r, ← a.biTotalExpr])
          let p := arr a .propIff
          return (arr p (arr p .propIff), tgt, prf) }

  if env.contains (e2RuleN "rel_int_sgn") then
    let key := hp "dk_int_sgn"
    let extra := #["COND_CLAUSES", "real_sgn"]
    cr := cr.insert key
      { keyName := key, displayName := "int_sgn", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
        mkRule := fun pe src _ => do
          let args ← intCastArgs pe src.getAppArgs[2]!
          let i ← intAT (args.extract 0 2)
          let (prf, tgt) ← applyRule (e2RuleN "rel_int_sgn") (args ++ (← extra.mapM (prem pe)))
          return (arr i i, tgt, prf) }

  if env.contains (e2RuleN "rel_real_max") then
    let rule := realBin "real_max" false #["COND_CLAUSES", "real_max"]
    cr := cr.insert rule.keyName rule

  if env.contains (e2RuleN "rel_real_min") then
    let rule := realBin "real_min" false #["COND_CLAUSES", "real_min"]
    cr := cr.insert rule.keyName rule

  if env.contains (e2RuleN "rel_real_of_int") then
    let key := hp "dk_real_of_int"
    cr := cr.insert key
      { keyName := key, displayName := "real_of_int", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems).map stmtN,
        mkRule := fun pe src _ => do
          let args ← intCastArgs pe src.getAppArgs[2]!
          let i ← intAT (args.extract 0 2)
          let c4 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_4) args[0]!
          let r ← realAT #[c4, args[2]!]
          let (prf, tgt) ← applyRule (e2RuleN "rel_real_of_int") args
          return (arr i r, tgt, prf) }

  if env.contains (e2RuleN "rel_polynomial_function") then
    let key := hp "dk_polynomial_function"
    let prems := #["num_INDUCTION", "NOT_SUC", "SUC_INJ", "LE", "IN_NUMSEG", "real_pow", "COND_CLAUSES", "IN",
      "NOT_IN_EMPTY", "IN_INSERT", "FINITE_INDUCT", "FINITE_RULES", "SUM_CLAUSES", "SUM_SUPPORT", "IN_SUPPORT", "NEUTRAL_REAL_ADD", "SUM_DEGENERATE", "IN_ELIM_THM", "polynomial_function"]
    cr := cr.insert key
      { keyName := key, displayName := "polynomial_function", typeArity := 0, cutRank := 4,
        needsChoiceSel := true, premDecls := (realPrems ++ prems).map stmtN,
        mkRule := fun pe src _ => do
          let args ← realArgs pe src.getAppArgs[2]!
          let r ← realAT args
          let (prf, tgt) ← applyRule (e2RuleN "rel_polynomial_function") (args ++ (← prems.mapM (prem pe)))
          return (arr (arr r r) .propIff, tgt, prf) }

  if env.contains (e2RuleN "rel_pairwise") then
    let key := hp "dk_pairwise"
    let prems := #["IN", "pairwise"]
    cr := cr.insert key
      { keyName := key, displayName := "pairwise", typeArity := 1,
        premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let (prf, tgt) ← applyRule (e2RuleN "rel_pairwise")
            (args ++ #[src.getAppArgs.back!, r, ← a.biTotalExpr, ← a.biUniqueExpr])
          return (arr (arr a (arr a .propIff)) (arr (arr a .propIff) .propIff), tgt, prf) }

  if env.contains (e2RuleN "rel_union_of") then
    let key := hp "dk_UNION_OF"
    let prems := #["IN", "IN_UNIONS", "UNION_OF"]
    cr := cr.insert key
      { keyName := key, displayName := "UNION_OF", typeArity := 1,
        premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let s := arr a .propIff
          let f := arr s .propIff
          let r ← liftM (a.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let (prf, tgt) ← applyRule (e2RuleN "rel_union_of")
            (args ++ #[src.getAppArgs.back!, r, ← a.biTotalExpr, ← a.biUniqueExpr])
          return (arr (arr f .propIff) (arr f f), tgt, prf) }

  if env.contains (e2RuleN "rel_intersection_of") then
    let key := hp "dk_INTERSECTION_OF"
    let prems := #["IN", "IN_INTERS", "INTERSECTION_OF"]
    cr := cr.insert key
      { keyName := key, displayName := "INTERSECTION_OF", typeArity := 1,
        premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let s := arr a .propIff
          let f := arr s .propIff
          let r ← liftM (a.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let (prf, tgt) ← applyRule (e2RuleN "rel_intersection_of")
            (args ++ #[src.getAppArgs.back!, r, ← a.biTotalExpr, ← a.biUniqueExpr])
          return (arr (arr f .propIff) (arr f f), tgt, prf) }

  if env.contains (e2RuleN "rel_arbitrary") then
    let key := hp "dk_ARBITRARY"
    let prems := #["ARBITRARY"]
    cr := cr.insert key
      { keyName := key, displayName := "ARBITRARY", typeArity := 1,
        premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let (prf, tgt) ← applyRule (e2RuleN "rel_arbitrary")
            #[← prem pe "ARBITRARY", src.getAppArgs.back!, r]
          return (arr (arr (arr a .propIff) .propIff) .propIff, tgt, prf) }

  if env.contains (e2RuleN "rel_int_max") then
    let key := hp "dk_int_max"
    let extra := #["COND_CLAUSES", "real_max"]
    cr := cr.insert key
      { keyName := key, displayName := "int_max", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
        mkRule := fun pe src _ => do
          let args ← intCastArgs pe src.getAppArgs[2]!
          let i ← intAT (args.extract 0 2)
          let (prf, tgt) ← applyRule (e2RuleN "rel_int_max") (args ++ (← extra.mapM (prem pe)))
          return (arr i (arr i i), tgt, prf) }

  if env.contains (e2RuleN "rel_int_min") then
    let key := hp "dk_int_min"
    let extra := #["COND_CLAUSES", "real_min"]
    cr := cr.insert key
      { keyName := key, displayName := "int_min", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems ++ extra).map stmtN,
        mkRule := fun pe src _ => do
          let args ← intCastArgs pe src.getAppArgs[2]!
          let i ← intAT (args.extract 0 2)
          let (prf, tgt) ← applyRule (e2RuleN "rel_int_min") (args ++ (← extra.mapM (prem pe)))
          return (arr i (arr i i), tgt, prf) }

  if env.contains (e2RuleN "rel_restriction") then
    let key := hp "dk_RESTRICTION"
    let prems := #["IN", "COND_CLAUSES", "ARB", "RESTRICTION"]
    cr := cr.insert key
      { keyName := key, displayName := "RESTRICTION", typeArity := 2,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let s ← liftM (b.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let xs := src.getAppArgs
          let (prf, tgt) ← applyRule (e2RuleN "rel_restriction")
            (args ++ #[xs[xs.size - 2]!, xs.back!, r, s, ← b.biTotalExpr])
          return (arr (arr a .propIff) (arr (arr a b) (arr a b)), tgt, prf) }

  if env.contains (e2RuleN "rel_cartesian_product") then
    let key := hp "dk_cartesian_product"
    let prems := #["IN", "ARB", "IN_EXTENSIONAL", "IN_CARTESIAN_PRODUCT"]
    cr := cr.insert key
      { keyName := key, displayName := "cartesian_product", typeArity := 2,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[1]!
          let b := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let s ← liftM (b.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let xs := src.getAppArgs
          let (prf, tgt) ← applyRule (e2RuleN "rel_cartesian_product")
            (args ++ #[xs[xs.size - 2]!, xs.back!, r, s,
              ← a.biTotalExpr, ← b.biTotalExpr, ← b.biUniqueExpr])
          return (arr (arr a .propIff) (arr (arr a (arr b .propIff)) (arr (arr a b) .propIff)), tgt, prf) }

  if env.contains (e2RuleN "rel_int_of_real") then
    let key := hp "dk_int_of_real"
    cr := cr.insert key
      { keyName := key, displayName := "int_of_real", typeArity := 0, cutRank := 5,
        needsChoiceSel := true, premDecls := (intPrems ++ realPrems ++ intCastPrems).map stmtN,
        mkRule := fun pe src _ => do
          let args ← intCastArgs pe src.getAppArgs[2]!
          let i ← intAT (args.extract 0 2)
          let c4 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_5_4) args[0]!
          let r ← realAT #[c4, args[2]!]
          let (prf, tgt) ← applyRule (e2RuleN "rel_int_of_real") args
          return (arr r i, tgt, prf) }

  if env.contains (e2RuleN "rel_map") then
    let key := hp "dk_MAP"
    cr := cr.insert key
      { keyName := key, displayName := "MAP", typeArity := 2, cutRank := 3,
        needsChoiceSel := true, premDecls := listPrems ++ #[stmtN "MAP"],
        mkRule := fun pe src as => do
          let xs := src.getAppArgs
          let a := as[0]!
          let b := as[1]!
          let c := xs[2]!
          let la ← listAT pe c xs[3]! a
          let lb ← listAT pe c xs[4]! b
          let (ea, ha) ← elemEquiv a
          let (eb, hb) ← elemEquiv b
          let (prf, tgt) ← applyRule (e2RuleN "rel_map") #[c, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "MAP",
            xs[3]!, xs[4]!, ea, eb, ha, hb]
          return (arr (arr a b) (arr la lb), tgt, prf) }

  if env.contains (e2RuleN "rel_all") then
    let key := hp "dk_ALL"
    cr := cr.insert key
      { keyName := key, displayName := "ALL", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := listPrems ++ #[stmtN "ALL"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, h) ← elemEquiv a
          let (prf, tgt) ← applyRule (e2RuleN "rel_all") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "ALL", xs[3]!, e, h]
          return (arr (arr a .propIff) (arr l .propIff), tgt, prf) }

  if env.contains (e2RuleN "rel_i") then
    cr := cr.insert (hp "dk_I")
      { keyName := hp "dk_I", displayName := "I", typeArity := 1,
        premDecls := #[stmtN "I_DEF"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let (prf, tgt) ← applyRule (e2RuleN "rel_i") #[← prem pe "I_DEF", src.getAppArgs.back!, r]
          return (arr a a, tgt, prf) }

  if env.contains (e2RuleN "rel_one") then
    cr := cr.insert (hp "dk_one")
      { keyName := hp "dk_one", displayName := "one", typeArity := 0, cutRank := 1,
        needsChoiceSel := true, premDecls := #[stmtN "one_INDUCT"],
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let tc := mkApp3 (mkConst (hp "dk_1")) holSelE holSelValidE c
          let e ← liftM (mkAppM (e2RuleN "unitEquiv") #[c, ← prem pe "one_INDUCT"] : MetaM Expr)
          let u : AlignedType := .equiv (mkApp (mkConst elN) tc) (mkConst ``Unit) e
          let (prf, tgt) ← applyRule (e2RuleN "rel_one") #[c, ← prem pe "one_INDUCT"]
          return (u, tgt, prf) }

  -- Batch 23: the recspace constructors, the Z-encoding injectors, and the
  -- `tybit0`/`tybit1` copy-type constructors, from HOL Light `ind_types.ml`
  -- lines 166-392, `cart.ml` lines 73-107, and lean-hollight
  -- `HOLLight/mapping.lean` lines 1847-1891 and 5480-5605.
  if env.contains (e2RuleN "rel_BOTTOM") then
    cr := cr.insert (hp "dk_BOTTOM")
      { keyName := hp "dk_BOTTOM", displayName := "BOTTOM", typeArity := 1, cutRank := 2,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c2 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let rs ← recspaceAT pe c2 aCode e
          let (prf, tgt) ← applyRule (e2RuleN "rel_BOTTOM") (← recspaceRuleArgs pe c2 aCode e)
          return (rs, tgt, prf) }
  if env.contains (e2RuleN "rel_CONSTR") then
    cr := cr.insert (hp "dk_CONSTR")
      { keyName := hp "dk_CONSTR", displayName := "CONSTR", typeArity := 1, cutRank := 2,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c2 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let n ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c2)
          let rs ← recspaceAT pe c2 aCode e
          let (prf, tgt) ← applyRule (e2RuleN "rel_CONSTR") (← recspaceRuleArgs pe c2 aCode e)
          return (arr n (arr as[0]! (arr (arr n rs) rs)), tgt, prf) }
  if env.contains (e2RuleN "rel__mk_rec") then
    cr := cr.insert (hp "dk__mk_rec")
      { keyName := hp "dk__mk_rec", displayName := "_mk_rec", typeArity := 1, cutRank := 2,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c2 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let n ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c2)
          let rs ← recspaceAT pe c2 aCode e
          let (prf, tgt) ← applyRule (e2RuleN "rel__mk_rec") (← recspaceRuleArgs pe c2 aCode e)
          return (arr (arr n (arr as[0]! .propIff)) rs, tgt, prf) }
  if env.contains (e2RuleN "rel__dest_rec") then
    cr := cr.insert (hp "dk__dest_rec")
      { keyName := hp "dk__dest_rec", displayName := "_dest_rec", typeArity := 1, cutRank := 2,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c2 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let n ← numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_2_1) c2)
          let rs ← recspaceAT pe c2 aCode e
          let (prf, tgt) ← applyRule (e2RuleN "rel__dest_rec") (← recspaceRuleArgs pe c2 aCode e)
          return (arr rs (arr n (arr as[0]! .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_ZRECSPACE") then
    cr := cr.insert (hp "dk_ZRECSPACE")
      { keyName := hp "dk_ZRECSPACE", displayName := "ZRECSPACE", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c1 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let n ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_ZRECSPACE") (← recspaceRuleArgs pe c1 aCode e)
          return (arr (arr n (arr as[0]! .propIff)) .propIff, tgt, prf) }
  if env.contains (e2RuleN "rel_ZBOT") then
    cr := cr.insert (hp "dk_ZBOT")
      { keyName := hp "dk_ZBOT", displayName := "ZBOT", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c1 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let n ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_ZBOT") (← recspaceRuleArgs pe c1 aCode e)
          return (arr n (arr as[0]! .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_ZCONSTR") then
    cr := cr.insert (hp "dk_ZCONSTR")
      { keyName := hp "dk_ZCONSTR", displayName := "ZCONSTR", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c1 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let n ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_ZCONSTR") (← recspaceRuleArgs pe c1 aCode e)
          return (arr n (arr as[0]! (arr (arr n (arr n (arr as[0]! .propIff)))
            (arr n (arr as[0]! .propIff)))), tgt, prf) }
  if env.contains (e2RuleN "rel_INJN") then
    cr := cr.insert (hp "dk_INJN")
      { keyName := hp "dk_INJN", displayName := "INJN", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c1 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let n ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_INJN") (← recspaceRuleArgs pe c1 aCode e)
          return (arr n (arr n (arr as[0]! .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_INJA") then
    cr := cr.insert (hp "dk_INJA")
      { keyName := hp "dk_INJA", displayName := "INJA", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c1 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let n ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_INJA") (← recspaceRuleArgs pe c1 aCode e)
          return (arr as[0]! (arr n (arr as[0]! .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_INJF") then
    cr := cr.insert (hp "dk_INJF")
      { keyName := hp "dk_INJF", displayName := "INJF", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c1 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let n ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_INJF") (← recspaceRuleArgs pe c1 aCode e)
          return (arr (arr n (arr n (arr as[0]! .propIff))) (arr n (arr as[0]! .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_INJP") then
    cr := cr.insert (hp "dk_INJP")
      { keyName := hp "dk_INJP", displayName := "INJP", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := numPrems,
        mkRule := fun pe src as => do
          let c1 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let n ← numAT pe c1
          let (prf, tgt) ← applyRule (e2RuleN "rel_INJP") (← recspaceRuleArgs pe c1 aCode e)
          return (arr (arr n (arr as[0]! .propIff))
            (arr (arr n (arr as[0]! .propIff)) (arr n (arr as[0]! .propIff))), tgt, prf) }
  for (nm, rule, shape) in [
      ("dk_NUMFST", "rel_NUMFST", fun n => arr n n),
      ("dk_NUMSND", "rel_NUMSND", fun n => arr n n),
      ("dk_NUMRIGHT", "rel_NUMRIGHT", fun n => arr n n),
      ("dk_NUMLEFT", "rel_NUMLEFT", fun n => arr n .propIff),
      ("dk_NUMPAIR", "rel_NUMPAIR", fun n => arr n (arr n n)),
      ("dk_NUMSUM", "rel_NUMSUM", fun n => arr .propIff (arr n n))] do
    if env.contains (e2RuleN rule) then
      cr := cr.insert (hp nm)
        { keyName := hp nm, displayName := nm, typeArity := 0, cutRank := 1,
          needsChoiceSel := true, premDecls := numPrems,
          mkRule := fun pe src _ => do
            let c1 := src.getAppArgs[2]!
            let n ← numAT pe c1
            let (prf, tgt) ← applyRule (e2RuleN rule)
              #[c1, ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC", ← prem pe "SUC_INJ"]
            return (shape n, tgt, prf) }
  if env.contains (e2RuleN "rel_mktybit0") then
    cr := cr.insert (hp "dk_mktybit0")
      { keyName := hp "dk_mktybit0", displayName := "mktybit0", typeArity := 1, cutRank := 3,
        needsChoiceSel := true,
        premDecls := (finiteImagePrems ++ #["tybit0_INDUCT", "tybit0_RECURSION"]).map stmtN,
        mkRule := fun pe src as => do
          let c3 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let c2 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_2) c3
          let fs ← finiteSumIndexAT pe c2 aCode aCode e e
          let t0 ← tybit0AT pe c3 aCode e
          let (prf, tgt) ← applyRule (e2RuleN "rel_mktybit0") (← tybit0RuleArgs pe c3 aCode e)
          return (arr fs t0, tgt, prf) }
  if env.contains (e2RuleN "rel_mktybit1") then
    cr := cr.insert (hp "dk_mktybit1")
      { keyName := hp "dk_mktybit1", displayName := "mktybit1", typeArity := 1, cutRank := 3,
        needsChoiceSel := true,
        premDecls := (finiteImagePrems ++
          #["tybit1_INDUCT", "tybit1_RECURSION", "one_INDUCT"]).map stmtN,
        mkRule := fun pe src as => do
          let c3 := src.getAppArgs[2]!
          let aCode := src.getAppArgs[3]!
          let (e, _) ← elemEquiv as[0]!
          let c2 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_2) c3
          let c1 := mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_1) c3
          let mCode := finiteSumTypeCode c2 aCode aCode
          let nCode := mkApp3 (mkConst (hp "dk_1")) holSelE holSelValidE c1
          let eM ← liftM (mkAppM (e2RuleN "finiteSumIndexEquiv")
            (← finiteSumIndexEquivArgs pe c2 aCode aCode e e) : MetaM Expr)
          let eN ← liftM (mkAppM (e2RuleN "unitEquiv") #[c1, ← prem pe "one_INDUCT"] : MetaM Expr)
          let fs ← finiteSumIndexAT pe c2 mCode nCode eM eN
          let t1 ← tybit1AT pe c3 aCode e
          let (prf, tgt) ← applyRule (e2RuleN "rel_mktybit1") (← tybit1RuleArgs pe c3 aCode e)
          return (arr fs t1, tgt, prf) }

  for (nm, rule, disp, outIdx) in [("dk_FST", "rel_fst", "FST", 0), ("dk_SND", "rel_snd", "SND", 1)] do
    if env.contains (e2RuleN rule) then
      cr := cr.insert (hp nm)
        { keyName := hp nm, displayName := disp, typeArity := 2, cutRank := 1,
          needsChoiceSel := true, premDecls := prodPrems.map stmtN,
          mkRule := fun pe src as => do
            let args ← prodArgs pe src as
            let ptc := mkAppN (mkConst (hp "dk_prod")) (src.getAppArgs.extract 0 5)
            let pr ← prodAT ptc as args
            let (prf, tgt) ← applyRule (e2RuleN rule) args
            return (arr pr as[outIdx]!, tgt, prf) }

  if env.contains (e2RuleN "rel_none") then
    cr := cr.insert (hp "dk_NONE")
      { keyName := hp "dk_NONE", displayName := "NONE", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := optionPrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let prems ← optionPrems.mapM (prem pe)
          let args := #[xs[2]!] ++ prems ++ #[xs[3]!, ← a.biTotalExpr, ← a.biUniqueExpr]
          let e ← liftM (mkAppM (e2RuleN "optionEquiv") args : MetaM Expr)
          let tc := mkApp4 (mkConst (hp "dk_option")) holSelE holSelValidE xs[2]! xs[3]!
          let ot : AlignedType := .equiv (mkApp (mkConst elN) tc)
            (mkApp (mkConst ``Option [.zero]) a.tgtTy) e
          let (prf, tgt) ← applyRule (e2RuleN "rel_none") args
          return (ot, tgt, prf) }

  if env.contains (e2RuleN "rel_some") then
    cr := cr.insert (hp "dk_SOME")
      { keyName := hp "dk_SOME", displayName := "SOME", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := optionPrems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let prems ← optionPrems.mapM (prem pe)
          let args := #[xs[2]!] ++ prems ++ #[xs[3]!, ← a.biTotalExpr, ← a.biUniqueExpr]
          let e ← liftM (mkAppM (e2RuleN "optionEquiv") args : MetaM Expr)
          let tc := mkApp4 (mkConst (hp "dk_option")) holSelE holSelValidE xs[2]! xs[3]!
          let ot : AlignedType := .equiv (mkApp (mkConst elN) tc)
            (mkApp (mkConst ``Option [.zero]) a.tgtTy) e
          let (prf, tgt) ← applyRule (e2RuleN "rel_some") args
          return (arr a ot, tgt, prf) }

  if env.contains (e2RuleN "rel_mem") then
    cr := cr.insert (hp "dk_MEM")
      { keyName := hp "dk_MEM", displayName := "MEM", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := listPrems ++ #[stmtN "MEM"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, h) ← elemEquiv a
          let (prf, tgt) ← applyRule (e2RuleN "rel_mem") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "MEM", xs[3]!, e, h]
          return (arr a (arr l .propIff), tgt, prf) }

  if env.contains (e2RuleN "rel_set_of_list") then
    let prems := #["IN", "NOT_IN_EMPTY", "IN_INSERT", "set_of_list"]
    cr := cr.insert (hp "dk_set_of_list")
      { keyName := hp "dk_set_of_list", displayName := "set_of_list", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := listPrems ++ prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, h) ← elemEquiv a
          let args ← prems.mapM (prem pe)
          let (prf, tgt) ← applyRule (e2RuleN "rel_set_of_list")
            (#[xs[2]!, ← prem pe "list_INDUCT", ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11"] ++
              args ++ #[xs[3]!, e, h])
          return (arr l (arr a .propIff), tgt, prf) }

  if env.contains (e2RuleN "rel_list_of_set") then
    let prems := #["LENGTH", "IN", "NOT_IN_EMPTY", "IN_INSERT", "set_of_list", "CARD", "list_of_set"]
    cr := cr.insert (hp "dk_list_of_set")
      { keyName := hp "dk_list_of_set", displayName := "list_of_set", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := numPrems ++ listPrems ++ prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, h) ← elemEquiv a
          let args ← prems.mapM (prem pe)
          let (prf, tgt) ← applyRule (e2RuleN "rel_list_of_set")
            (#[xs[2]!, ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC", ← prem pe "SUC_INJ",
              ← prem pe "list_INDUCT", ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11"] ++
              args ++ #[xs[3]!, e, h])
          return (arr (arr a .propIff) l, tgt, prf) }

  if env.contains (e2RuleN "rel_reverse") then
    cr := cr.insert (hp "dk_REVERSE")
      { keyName := hp "dk_REVERSE", displayName := "REVERSE", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := listPrems ++ #[stmtN "APPEND", stmtN "REVERSE"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, _) ← elemEquiv a
          let (prf, tgt) ← applyRule (e2RuleN "rel_reverse") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "APPEND", ← prem pe "REVERSE", xs[3]!, e]
          return (arr l l, tgt, prf) }

  if env.contains (e2RuleN "rel_all2") then
    cr := cr.insert (hp "dk_ALL2")
      { keyName := hp "dk_ALL2", displayName := "ALL2", typeArity := 2, cutRank := 3,
        needsChoiceSel := true, premDecls := listPrems ++ #[stmtN "ALL2"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let xs := src.getAppArgs
          let la ← listAT pe xs[2]! xs[3]! a
          let lb ← listAT pe xs[2]! xs[4]! b
          let (ea, ha) ← elemEquiv a
          let (eb, hb) ← elemEquiv b
          let (prf, tgt) ← applyRule (e2RuleN "rel_all2") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "ALL2",
            xs[3]!, xs[4]!, ea, eb, ha, hb]
          return (arr (arr a (arr b .propIff)) (arr la (arr lb .propIff)), tgt, prf) }

  if env.contains (e2RuleN "rel_filter") then
    cr := cr.insert (hp "dk_FILTER")
      { keyName := hp "dk_FILTER", displayName := "FILTER", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := listPrems ++ #[stmtN "COND_CLAUSES", stmtN "FILTER"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, h) ← elemEquiv a
          let (prf, tgt) ← applyRule (e2RuleN "rel_filter") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "COND_CLAUSES", ← prem pe "FILTER", xs[3]!, e, h]
          return (arr (arr a .propIff) (arr l l), tgt, prf) }

  if env.contains (e2RuleN "rel_ex_list") then
    cr := cr.insert (hp "dk_EX")
      { keyName := hp "dk_EX", displayName := "EX", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := listPrems ++ #[stmtN "EX"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, h) ← elemEquiv a
          let (prf, tgt) ← applyRule (e2RuleN "rel_ex_list") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "EX", xs[3]!, e, h]
          return (arr (arr a .propIff) (arr l .propIff), tgt, prf) }

  if env.contains (e2RuleN "rel_pairwise_list") then
    cr := cr.insert (hp "dk_PAIRWISE")
      { keyName := hp "dk_PAIRWISE", displayName := "PAIRWISE", typeArity := 1, cutRank := 3,
        needsChoiceSel := true, premDecls := listPrems ++ #[stmtN "ALL", stmtN "PAIRWISE"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let xs := src.getAppArgs
          let l ← listAT pe xs[2]! xs[3]! a
          let (e, h) ← elemEquiv a
          let (prf, tgt) ← applyRule (e2RuleN "rel_pairwise_list") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "ALL", ← prem pe "PAIRWISE", xs[3]!, e, h]
          return (arr (arr a (arr a .propIff)) (arr l .propIff), tgt, prf) }

  if env.contains (e2RuleN "rel_itlist") then
    cr := cr.insert (hp "dk_ITLIST")
      { keyName := hp "dk_ITLIST", displayName := "ITLIST", typeArity := 2, cutRank := 3,
        needsChoiceSel := true, premDecls := listPrems ++ #[stmtN "ITLIST"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let xs := src.getAppArgs
          let la ← listAT pe xs[2]! xs[3]! a
          let (ea, ha) ← elemEquiv a
          let sb ← liftM (b.relExpr : MetaM Expr)
          let (prf, tgt) ← applyRule (e2RuleN "rel_itlist") #[xs[2]!, ← prem pe "list_INDUCT",
            ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "ITLIST",
            xs[3]!, xs[4]!, ea, sb, ha]
          return (arr (arr a (arr b b)) (arr la (arr b b)), tgt, prf) }

  if env.contains (e2RuleN "rel_extensional") then
    let key := hp "dk_EXTENSIONAL"
    let prems := #["IN", "ARB", "IN_EXTENSIONAL"]
    cr := cr.insert key
      { keyName := key, displayName := "EXTENSIONAL", typeArity := 2,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let s ← liftM (b.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let xs := src.getAppArgs
          let (prf, tgt) ← applyRule (e2RuleN "rel_extensional")
            (args ++ #[xs[xs.size - 2]!, xs.back!, r, s,
              ← a.biTotalExpr, ← b.biTotalExpr, ← b.biUniqueExpr])
          return (arr (arr a .propIff) (arr (arr a b) .propIff), tgt, prf) }

  if env.contains (e2RuleN "rel_arb") then
    let key := hp "dk_ARB"
    cr := cr.insert key
      { keyName := key, displayName := "ARB", typeArity := 1,
        needsChoiceSel := true, premDecls := #[stmtN "ARB"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let (prf, tgt) ← applyRule (e2RuleN "rel_arb")
            #[← prem pe "ARB", src.getAppArgs.back!, ← a.biTotalExpr]
          return (a, tgt, prf) }

  if env.contains (e2RuleN "rel_monoidal") then
    let key := hp "dk_monoidal"
    let prems := #["neutral", "monoidal"]
    cr := cr.insert key
      { keyName := key, displayName := "monoidal", typeArity := 1,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let (prf, tgt) ← applyRule (e2RuleN "rel_monoidal")
            (args ++ #[src.getAppArgs.back!, r, ← a.biTotalExpr, ← a.biUniqueExpr])
          return (arr (arr a (arr a a)) .propIff, tgt, prf) }

  if env.contains (e2RuleN "rel_ITSET") then
    let key := hp "dk_ITSET"
    let prems := #["IN", "NOT_IN_EMPTY", "IN_INSERT", "FINITE_INDUCT", "FINITE_RULES",
      "COND_CLAUSES", "ITSET"]
    cr := cr.insert key
      { keyName := key, displayName := "ITSET", typeArity := 2,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let s ← liftM (b.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let xs := src.getAppArgs
          let (prf, tgt) ← applyRule (e2RuleN "rel_ITSET")
            (args ++ #[xs[xs.size - 2]!, xs.back!, r, s, ← a.biTotalExpr, ← a.biUniqueExpr,
              ← b.biTotalExpr, ← b.biUniqueExpr])
          return (arr (arr a (arr b b)) (arr (arr a .propIff) (arr b b)), tgt, prf) }

  if env.contains (e2RuleN "rel_iterate") then
    let key := hp "dk_iterate"
    let prems := #["IN", "NOT_IN_EMPTY", "IN_INSERT", "FINITE_INDUCT", "FINITE_RULES",
      "COND_CLAUSES", "neutral", "IN_SUPPORT", "ITSET", "iterate"]
    cr := cr.insert key
      { keyName := key, displayName := "iterate", typeArity := 2,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let s ← liftM (b.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let xs := src.getAppArgs
          let (prf, tgt) ← applyRule (e2RuleN "rel_iterate")
            (args ++ #[xs[xs.size - 2]!, xs.back!, r, s, ← a.biTotalExpr, ← a.biUniqueExpr,
              ← b.biTotalExpr, ← b.biUniqueExpr])
          return (arr (arr b (arr b b)) (arr (arr a .propIff) (arr (arr a b) b)), tgt, prf) }

  if env.contains (e2RuleN "rel_neutral") then
    let key := hp "dk_neutral"
    let prems := #["neutral"]
    cr := cr.insert key
      { keyName := key, displayName := "neutral", typeArity := 1,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let (prf, tgt) ← applyRule (e2RuleN "rel_neutral")
            (args ++ #[src.getAppArgs.back!, r, ← a.biTotalExpr, ← a.biUniqueExpr])
          return (arr (arr a (arr a a)) a, tgt, prf) }

  if env.contains (e2RuleN "rel_support") then
    let key := hp "dk_support"
    let prems := #["IN", "neutral", "IN_SUPPORT"]
    cr := cr.insert key
      { keyName := key, displayName := "support", typeArity := 2,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let s ← liftM (b.relExpr : MetaM Expr)
          let args ← prems.mapM (prem pe)
          let xs := src.getAppArgs
          let (prf, tgt) ← applyRule (e2RuleN "rel_support")
            (args ++ #[xs[xs.size - 2]!, xs.back!, r, s, ← b.biTotalExpr, ← b.biUniqueExpr])
          let pred := arr a .propIff
          return (arr (arr b (arr b b)) (arr (arr a b) (arr pred pred)), tgt, prf) }

  if env.contains (e2RuleN "rel_setspec") then
    let key := hp "dk_SETSPEC"
    cr := cr.insert key
      { keyName := key, displayName := "SETSPEC", typeArity := 1, premDecls := #[stmtN "SETSPEC"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let u ← a.biUniqueExpr
          let (prf, tgt) ← applyRule (e2RuleN "rel_setspec") #[← prem pe "SETSPEC", src.getAppArgs.back!, r, u]
          return (arr a (arr .propIff (arr a .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_comp") then
    let key := hp "dk_o"
    cr := cr.insert key
      { keyName := key, displayName := "o", typeArity := 3, premDecls := #[stmtN "o_DEF"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let d := as[2]!
          let rs ← as.mapM (fun t => liftM (t.relExpr : MetaM Expr))
          let (prf, tgt) ← applyRule (e2RuleN "rel_comp")
            (#[← prem pe "o_DEF"] ++ src.getAppArgs ++ rs)
          return (arr (arr b d) (arr (arr a b) (arr a d)), tgt, prf) }
  if env.contains (e2RuleN "rel_infinite") then
    let key := hp "dk_INFINITE"
    let prems := #["IN", "NOT_IN_EMPTY", "IN_INSERT", "FINITE_INDUCT", "FINITE_RULES", "INFINITE"]
    cr := cr.insert key
      { keyName := key, displayName := "INFINITE", typeArity := 1, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let (prf, tgt) ← applyRule (e2RuleN "rel_infinite")
            ((← prems.mapM (prem pe)) ++ #[src.getAppArgs.back!, r, ← a.biTotalExpr, ← a.biUniqueExpr])
          return (arr (arr a .propIff) .propIff, tgt, prf) }
  if env.contains (e2RuleN "rel_disjoint") then
    let key := hp "dk_DISJOINT"
    cr := cr.insert key
      { keyName := key, displayName := "DISJOINT", typeArity := 1, premDecls := #["IN", "IN_DISJOINT"].map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let (prf, tgt) ← applyRule (e2RuleN "rel_disjoint")
            #[← prem pe "IN", ← prem pe "IN_DISJOINT", src.getAppArgs.back!, r, ← a.biTotalExpr]
          let p := arr a .propIff
          return (arr p (arr p .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_subset") then
    cr := cr.insert (hp "dk_SUBSET")
      { keyName := hp "dk_SUBSET", displayName := "SUBSET", typeArity := 1,
        premDecls := #["IN", "SUBSET"].map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let bt ← AlignedType.biTotalExpr a
          let (prf, tgt) ← applyRule (e2RuleN "rel_subset") #[← prem pe "IN", ← prem pe "SUBSET",
            src.getAppArgs.back!, r, bt]
          let s := arr a .propIff
          return (arr s (arr s .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_finite") then
    cr := cr.insert (hp "dk_FINITE")
      { keyName := hp "dk_FINITE", displayName := "FINITE", typeArity := 1,
        premDecls := #["IN", "NOT_IN_EMPTY", "IN_INSERT", "FINITE_INDUCT", "FINITE_RULES"].map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let bt ← AlignedType.biTotalExpr a
          let bu ← AlignedType.biUniqueExpr a
          let (prf, tgt) ← applyRule (e2RuleN "rel_finite") #[← prem pe "IN", ← prem pe "NOT_IN_EMPTY",
            ← prem pe "IN_INSERT", ← prem pe "FINITE_INDUCT", ← prem pe "FINITE_RULES",
            src.getAppArgs.back!, r, bt, bu]
          return (arr (arr a .propIff) .propIff, tgt, prf) }
  if env.contains (e2RuleN "rel_nsum") then
    let prems := #["num_INDUCTION", "NOT_SUC", "SUC_INJ", "ADD_CLAUSES", "COND_CLAUSES", "IN",
      "NOT_IN_EMPTY", "IN_INSERT", "FINITE_INDUCT", "FINITE_RULES", "NSUM_CLAUSES", "NSUM_SUPPORT",
      "IN_SUPPORT", "NEUTRAL_ADD", "NSUM_DEGENERATE", "IN_ELIM_THM"]
    cr := cr.insert (hp "dk_nsum")
      { keyName := hp "dk_nsum", displayName := "nsum", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let c := src.getAppArgs[2]!
          let n ← numAT pe c
          let args ← prems.mapM (prem pe)
          let r ← liftM (a.relExpr : MetaM Expr)
          let bt ← AlignedType.biTotalExpr a
          let bu ← AlignedType.biUniqueExpr a
          let (prf, tgt) ← applyRule (e2RuleN "rel_nsum") (#[c] ++ args ++ #[src.getAppArgs.back!, r, bt, bu])
          return (arr (arr a .propIff) (arr (arr a n) n), tgt, prf) }
  if env.contains (e2RuleN "rel_card") then
    let prems := #["num_INDUCTION", "NOT_SUC", "SUC_INJ", "CARD"]
    cr := cr.insert (hp "dk_CARD")
      { keyName := hp "dk_CARD", displayName := "CARD", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let c := src.getAppArgs[2]!
          let n ← numAT pe c
          let args ← prems.mapM (prem pe)
          let r ← liftM (a.relExpr : MetaM Expr)
          let bt ← AlignedType.biTotalExpr a
          let bu ← AlignedType.biUniqueExpr a
          let (prf, tgt) ← applyRule (e2RuleN "rel_card") (#[c] ++ args ++ #[src.getAppArgs.back!, r, bt, bu])
          return (arr (arr a .propIff) n, tgt, prf) }
  if env.contains (e2RuleN "rel_admissible") then
    let key := hp "dk_admissible"
    cr := cr.insert key
      { keyName := key, displayName := "admissible", typeArity := 5, cutRank := 0,
        needsChoiceSel := false, premDecls := #[],
        mkRule := fun _ src as => do
          let a := as[0]!; let b := as[1]!; let c := as[2]!; let d := as[3]!; let e := as[4]!
          let tcs := src.getAppArgs
          let mut evArgs : Array Expr := #[]
          for i in [:5] do
            evArgs := evArgs.push tcs[i]!
          for aT in [a, b, c, d, e] do
            evArgs := evArgs.push (← AlignedType.biTotalExpr aT)
            evArgs := evArgs.push (← AlignedType.biUniqueExpr aT)
          let (prf, tgtE) ← applyRule (e2RuleN "rel_admissible") evArgs
          let arrT (x y : AlignedType) := arr x y
          let rTy := arrT c (arrT a .propIff)
          let sTy := arrT (arrT c b) (arrT e .propIff)
          let fTy := arrT e a
          let gTy := arrT (arrT c b) (arrT e d)
          return (arrT rTy (arrT sTy (arrT fTy (arrT gTy .propIff))), tgtE, prf) }
  if env.contains (e2RuleN "rel_tailadmissible") then
    let key := hp "dk_tailadmissible"
    cr := cr.insert key
      { keyName := key, displayName := "tailadmissible", typeArity := 3, cutRank := 0,
        needsChoiceSel := true, premDecls := #[stmtN "COND_CLAUSES"],
        mkRule := fun pe src as => do
          let a := as[0]!; let b := as[1]!; let c := as[2]!
          let xs := src.getAppArgs
          let ra ← liftM (a.relExpr : MetaM Expr)
          let rb ← liftM (b.relExpr : MetaM Expr)
          let rc ← liftM (c.relExpr : MetaM Expr)
          let ta ← AlignedType.biTotalExpr a
          let tb ← AlignedType.biTotalExpr b
          let tc ← AlignedType.biTotalExpr c
          let ua ← AlignedType.biUniqueExpr a
          let ub ← AlignedType.biUniqueExpr b
          let uc ← AlignedType.biUniqueExpr c
          let (prf, tgtE) ← applyRule (e2RuleN "rel_tailadmissible")
            #[← prem pe "COND_CLAUSES", xs[xs.size - 3]!, xs[xs.size - 2]!, xs[xs.size - 1]!,
              ra, rb, rc, ta, ua, tb, ub, tc, uc]
          let arrT (x y : AlignedType) := arr x y
          let rTy := arrT a (arrT a .propIff)
          let pTy := arrT (arrT a b) (arrT c .propIff)
          let fTy := arrT c a
          let gTy := arrT (arrT a b) (arrT c b)
          return (arrT rTy (arrT pTy (arrT fTy (arrT gTy .propIff))), tgtE, prf) }
  if env.contains (e2RuleN "rel_superadmissible") then
    let key := hp "dk_superadmissible"
    cr := cr.insert key
      { keyName := key, displayName := "superadmissible", typeArity := 3, cutRank := 0,
        needsChoiceSel := true, premDecls := #[stmtN "COND_CLAUSES"],
        mkRule := fun pe src as => do
          let a := as[0]!; let b := as[1]!; let c := as[2]!
          let xs := src.getAppArgs
          let ra ← liftM (a.relExpr : MetaM Expr)
          let rb ← liftM (b.relExpr : MetaM Expr)
          let rc ← liftM (c.relExpr : MetaM Expr)
          let ta ← AlignedType.biTotalExpr a
          let tb ← AlignedType.biTotalExpr b
          let tc ← AlignedType.biTotalExpr c
          let ua ← AlignedType.biUniqueExpr a
          let ub ← AlignedType.biUniqueExpr b
          let uc ← AlignedType.biUniqueExpr c
          let (prf, tgtE) ← applyRule (e2RuleN "rel_superadmissible")
            #[← prem pe "COND_CLAUSES", xs[xs.size - 3]!, xs[xs.size - 2]!, xs[xs.size - 1]!,
              ra, rb, rc, ta, ua, tb, ub, tc, uc]
          let arrT (x y : AlignedType) := arr x y
          let rTy := arrT a (arrT a .propIff)
          let pTy := arrT (arrT a b) (arrT c .propIff)
          let fTy := arrT c a
          let gTy := arrT (arrT a b) (arrT c b)
          return (arrT rTy (arrT pTy (arrT fTy (arrT gTy .propIff))), tgtE, prf) }
  if env.contains (e2RuleN "rel_dimindex") then
    let prems := #["IN", "NOT_IN_EMPTY", "IN_INSERT", "FINITE_INDUCT", "FINITE_RULES", "IN_UNIV",
      "num_INDUCTION", "NOT_SUC", "SUC_INJ", "CARD", "COND_CLAUSES", "ADD_CLAUSES", "BIT1_THM"]
    cr := cr.insert (hp "dk_dimindex")
      { keyName := hp "dk_dimindex", displayName := "dimindex", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let c := src.getAppArgs[2]!
          let n ← numAT pe c
          let args ← prems.mapM (prem pe)
          let r ← liftM (a.relExpr : MetaM Expr)
          let bt ← AlignedType.biTotalExpr a
          let bu ← AlignedType.biUniqueExpr a
          let (prf, tgt) ← applyRule (e2RuleN "rel_dimindex") (#[c] ++ args ++ #[src.getAppArgs.back!, r, bt, bu])
          return (arr (arr a .propIff) n, tgt, prf) }
  if env.contains (e2RuleN "rel_MATCH") then
    cr := cr.insert (hp "dk__MATCH")
      { keyName := hp "dk__MATCH", displayName := "_MATCH", typeArity := 2, cutRank := 0,
        needsChoiceSel := true, premDecls := #[stmtN "COND_CLAUSES"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let xs := src.getAppArgs
          let ra ← liftM (a.relExpr : MetaM Expr)
          let rb ← liftM (b.relExpr : MetaM Expr)
          let ta ← AlignedType.biTotalExpr a
          let tb ← AlignedType.biTotalExpr b
          let ua ← AlignedType.biUniqueExpr a
          let ub ← AlignedType.biUniqueExpr b
          let (prf, tgt) ← applyRule (e2RuleN "rel_MATCH") #[← prem pe "COND_CLAUSES",
            xs[xs.size - 2]!, xs[xs.size - 1]!, ra, rb, ta, tb, ua, ub]
          return (arr a (arr (arr a (arr b .propIff)) b), tgt, prf) }
  if env.contains (e2RuleN "rel_SEQPATTERN") then
    cr := cr.insert (hp "dk__SEQPATTERN")
      { keyName := hp "dk__SEQPATTERN", displayName := "_SEQPATTERN", typeArity := 2, cutRank := 0,
        needsChoiceSel := true, premDecls := #[stmtN "COND_CLAUSES"],
        mkRule := fun pe src as => do
          let a := as[0]!
          let b := as[1]!
          let xs := src.getAppArgs
          let ra ← liftM (a.relExpr : MetaM Expr)
          let rb ← liftM (b.relExpr : MetaM Expr)
          let tb ← AlignedType.biTotalExpr b
          let (prf, tgt) ← applyRule (e2RuleN "rel_SEQPATTERN") #[← prem pe "COND_CLAUSES",
            xs[xs.size - 2]!, xs[xs.size - 1]!, ra, rb, tb]
          return (arr (arr a (arr b .propIff)) (arr (arr a (arr b .propIff)) (arr a (arr b .propIff))), tgt, prf) }
  if env.contains (e2RuleN "rel_GUARDED_PATTERN") then
    cr := cr.insert (hp "dk__GUARDED_PATTERN")
      { keyName := hp "dk__GUARDED_PATTERN", displayName := "_GUARDED_PATTERN", typeArity := 0, cutRank := 0,
        mkRule := fun pe _ _ => do
          let (prf, tgt) ← applyRule (e2RuleN "rel_GUARDED_PATTERN") #[]
          return (arr .propIff (arr .propIff (arr .propIff .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_UNGUARDED_PATTERN") then
    cr := cr.insert (hp "dk__UNGUARDED_PATTERN")
      { keyName := hp "dk__UNGUARDED_PATTERN", displayName := "_UNGUARDED_PATTERN", typeArity := 0, cutRank := 0,
        mkRule := fun pe _ _ => do
          let (prf, tgt) ← applyRule (e2RuleN "rel_UNGUARDED_PATTERN") #[]
          return (arr .propIff (arr .propIff .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_numseg") then
    let key := hp "dkEsc_123_124_46_46_124_125"
    let prems := #["num_INDUCTION", "NOT_SUC", "SUC_INJ", "LE", "IN", "IN_NUMSEG"]
    cr := cr.insert key
      { keyName := key, displayName := "{|..|}", typeArity := 0, cutRank := 1,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let n ← numAT pe c
          let args ← prems.mapM (prem pe)
          let (prf, tgt) ← applyRule (e2RuleN "rel_numseg") (#[c] ++ args)
          return (arr n (arr n (arr n .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_empty") then
    cr := cr.insert (hp "dk_EMPTY")
      { keyName := hp "dk_EMPTY", displayName := "EMPTY", typeArity := 1,
        premDecls := #["IN", "NOT_IN_EMPTY"].map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let (prf, tgt) ← applyRule (e2RuleN "rel_empty") #[← prem pe "IN", ← prem pe "NOT_IN_EMPTY",
            src.getAppArgs.back!, r]
          return (arr a .propIff, tgt, prf) }
  if env.contains (e2RuleN "rel_insert") then
    cr := cr.insert (hp "dk_INSERT")
      { keyName := hp "dk_INSERT", displayName := "INSERT", typeArity := 1,
        premDecls := #["IN", "IN_INSERT"].map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let bu ← AlignedType.biUniqueExpr a
          let (prf, tgt) ← applyRule (e2RuleN "rel_insert") #[← prem pe "IN", ← prem pe "IN_INSERT",
            src.getAppArgs.back!, r, bu]
          let s := arr a .propIff
          return (arr a (arr s s), tgt, prf) }
  let e2SetBin (nm rule law : String) : ConstRule :=
    { keyName := hp ("dk_" ++ nm), displayName := nm, typeArity := 1,
      premDecls := #["IN", law].map stmtN,
      mkRule := fun pe src as => do
        let a := as[0]!
        let r ← liftM (a.relExpr : MetaM Expr)
        let (prf, tgt) ← applyRule (e2RuleN rule) #[← prem pe "IN", ← prem pe law,
          src.getAppArgs.back!, r]
        let s := arr a .propIff
        return (arr s (arr s s), tgt, prf) }
  for (nm, rule, law) in [("UNION", "rel_union", "IN_UNION"), ("INTER", "rel_inter", "IN_INTER"),
      ("DIFF", "rel_diff", "IN_DIFF")] do
    if env.contains (e2RuleN rule) then
      let spec := e2SetBin nm rule law
      cr := cr.insert spec.keyName spec
  for (nm, rule, law) in [("UNIONS", "rel_unions", "IN_UNIONS"), ("INTERS", "rel_inters", "IN_INTERS")] do
    if env.contains (e2RuleN rule) then
      let key := hp ("dk_" ++ nm)
      cr := cr.insert key
        { keyName := key, displayName := nm, typeArity := 1, premDecls := #["IN", law].map stmtN,
          mkRule := fun pe src as => do
            let a := as[0]!
            let r ← liftM (a.relExpr : MetaM Expr)
            let bt ← AlignedType.biTotalExpr a
            let bu ← AlignedType.biUniqueExpr a
            let (prf, tgt) ← applyRule (e2RuleN rule) #[← prem pe "IN", ← prem pe law,
              src.getAppArgs.back!, r, bt, bu]
            let s := arr a .propIff
            return (arr (arr s .propIff) s, tgt, prf) }
  if env.contains (e2RuleN "rel_delete") then
    cr := cr.insert (hp "dk_DELETE")
      { keyName := hp "dk_DELETE", displayName := "DELETE", typeArity := 1,
        premDecls := #["IN", "IN_DELETE"].map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let bu ← AlignedType.biUniqueExpr a
          let (prf, tgt) ← applyRule (e2RuleN "rel_delete") #[← prem pe "IN", ← prem pe "IN_DELETE",
            src.getAppArgs.back!, r, bu]
          let s := arr a .propIff
          return (arr s (arr a s), tgt, prf) }
  if env.contains (e2RuleN "rel_univ") then
    cr := cr.insert (hp "dk_UNIV")
      { keyName := hp "dk_UNIV", displayName := "UNIV", typeArity := 1,
        premDecls := #["IN", "IN_UNIV"].map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let r ← liftM (a.relExpr : MetaM Expr)
          let (prf, tgt) ← applyRule (e2RuleN "rel_univ") #[← prem pe "IN", ← prem pe "IN_UNIV",
            src.getAppArgs.back!, r]
          return (arr a .propIff, tgt, prf) }
  if env.contains (e2RuleN "rel_hasSize") then
    let prems := #["num_INDUCTION", "NOT_SUC", "SUC_INJ", "IN", "NOT_IN_EMPTY", "IN_INSERT",
      "FINITE_INDUCT", "FINITE_RULES", "COND_CLAUSES", "CARD_CLAUSES", "HAS_SIZE"]
    cr := cr.insert (hp "dk_HAS_SIZE")
      { keyName := hp "dk_HAS_SIZE", displayName := "HAS_SIZE", typeArity := 1, cutRank := 1,
        needsChoiceSel := true, premDecls := prems.map stmtN,
        mkRule := fun pe src as => do
          let a := as[0]!
          let c := src.getAppArgs[2]!
          let n ← numAT pe c
          let args ← prems.mapM (prem pe)
          let r ← liftM (a.relExpr : MetaM Expr)
          let bt ← AlignedType.biTotalExpr a
          let bu ← AlignedType.biUniqueExpr a
          let (prf, tgt) ← applyRule (e2RuleN "rel_hasSize")
            (#[c] ++ args ++ #[src.getAppArgs.back!, r, bt, bu])
          return (arr (arr a .propIff) (arr n .propIff), tgt, prf) }
  if env.contains (e2RuleN "rel_even") then
    let key := hp "dk_EVEN"
    cr := cr.insert key
      { keyName := key, displayName := "EVEN", typeArity := 0, cutRank := 1, needsChoiceSel := true,
        premDecls := numPrems ++ #[stmtN "EVEN"],
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let n ← numAT pe c
          let (prf, tgt) ← applyRule (e2RuleN "rel_even") #[c, ← prem pe "num_INDUCTION",
            ← prem pe "NOT_SUC", ← prem pe "SUC_INJ", ← prem pe "EVEN"]
          return (arr n .propIff, tgt, prf) }
  if env.contains (e2RuleN "rel_odd") then
    let key := hp "dk_ODD"
    cr := cr.insert key
      { keyName := key, displayName := "ODD", typeArity := 0, cutRank := 1, needsChoiceSel := true,
        premDecls := numPrems ++ #[stmtN "ODD"],
        mkRule := fun pe src _ => do
          let c := src.getAppArgs[2]!
          let n ← numAT pe c
          let (prf, tgt) ← applyRule (e2RuleN "rel_odd") #[c, ← prem pe "num_INDUCTION",
            ← prem pe "NOT_SUC", ← prem pe "SUC_INJ", ← prem pe "ODD"]
          return (arr n .propIff, tgt, prf) }
  if env.contains (e2RuleN "rel_pair") then
    let key := hp "dk_pair"
    cr := cr.insert key
      { keyName := key, displayName := "pair", typeArity := 2, cutRank := 1, needsChoiceSel := true,
        premDecls := prodPrems.map stmtN,
        mkRule := fun pe src as => do
          let args ← prodArgs pe src as
          let tc := mkAppN (mkConst (hp "dk_prod")) src.getAppArgs
          let p ← prodAT tc as args
          let (prf, tgt) ← applyRule (e2RuleN "rel_pair") args
          return (arr as[0]! (arr as[1]! p), tgt, prf) }
  if env.contains (e2RuleN "rel_cross") then
    let key := hp "dk_CROSS"
    cr := cr.insert key
      { keyName := key, displayName := "CROSS", typeArity := 2, cutRank := 1, needsChoiceSel := true,
        premDecls := (prodPrems ++ #["IN", "IN_CROSS"]).map stmtN,
        mkRule := fun pe src as => do
          let args ← prodArgs pe src as
          let tc := mkAppN (mkConst (hp "dk_prod")) src.getAppArgs
          let pair ← prodAT tc as args
          let (prf, tgt) ← applyRule (e2RuleN "rel_cross") (args ++ #[← prem pe "IN", ← prem pe "IN_CROSS"])
          return (arr (arr as[0]! .propIff) (arr (arr as[1]! .propIff) (arr pair .propIff)), tgt, prf) }
  if env.contains (e2RuleN "rel_disjoint_union") then
    let key := hp "dk_disjoint_union"
    cr := cr.insert key
      { keyName := key, displayName := "disjoint_union", typeArity := 2, cutRank := 1,
        needsChoiceSel := true, premDecls := ((#["GSPEC", "SETSPEC"] ++ prodPrems).map stmtN),
        mkRule := fun pe src as => do
          let xs := src.getAppArgs
          let a := as[0]!; let k := as[1]!
          let c := xs[2]!
          let hfst ← prem pe "FST"; let hsnd ← prem pe "SND"; let hpair ← prem pe "PAIR"
          let abt ← a.biTotalExpr; let abu ← a.biUniqueExpr
          let kbt ← k.biTotalExpr; let kbu ← k.biUniqueExpr
          let targs := #[c, hfst, hsnd, hpair, xs[3]!, xs[4]!, abt, abu, kbt, kbu]
          let args := #[← prem pe "GSPEC", ← prem pe "SETSPEC"] ++ targs
          let pargs := #[c, hfst, hsnd, hpair, xs[4]!, xs[3]!, kbt, kbu, abt, abu]
          let ptc := mkAppN (mkConst (hp "dk_prod")) #[xs[0]!, xs[1]!, c, xs[4]!, xs[3]!]
          let pair ← prodAT ptc #[k, a] pargs
          let (prf, tgt) ← applyRule (e2RuleN "rel_disjoint_union") args
          return (arr (arr k .propIff) (arr (arr k (arr a .propIff)) (arr pair .propIff)), tgt, prf) }
  let listRule (nm : String) (prems : Array String)
      (shape : AlignedType → AlignedType → AlignedType → AlignedType) (useHr : Bool) : ConstRule :=
    { keyName := hp nm, displayName := nm, typeArity := 1, cutRank := 3, needsChoiceSel := true,
      premDecls := listPrems ++ prems.map stmtN
      mkRule := fun pe src as => do
        let a := as[0]!
        let c3 := src.getAppArgs[2]!
        let aCode := src.getAppArgs[3]!
        let l ← listAT pe c3 aCode a
        let (eA, hr) ← elemEquiv a
        let n ← if nm == "dk_LENGTH" then
          numAT pe (mkApp (mkConst `Polyproof.HolPointed.Premise.lift_3_1) c3)
        else pure .propIff
        let base := #[c3]
        let rest ← if nm == "dk_LENGTH" then
            pure #[← prem pe "num_INDUCTION", ← prem pe "NOT_SUC", ← prem pe "SUC_INJ",
              ← prem pe "list_INDUCT", ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11", ← prem pe "LENGTH"]
          else do
            let mut r := #[← prem pe "list_INDUCT", ← prem pe "NOT_CONS_NIL", ← prem pe "CONS_11"]
            for p in prems do r := r.push (← prem pe p)
            pure r
        let tail := if useHr then #[aCode, eA, hr] else #[aCode, eA]
        let (prf, tgt) ← ruleProof s!"rel_{(nm.drop 3).toString.toLower}" (base ++ rest ++ tail)
        return (shape a l n, tgt, prf) }
  cr := cr.insert (hp "dk_NIL") (listRule "dk_NIL" #[] (fun _ l _ => l) false)
  cr := cr.insert (hp "dk_CONS") (listRule "dk_CONS" #[] (fun a l _ => arr a (arr l l)) true)
  cr := cr.insert (hp "dk_APPEND") (listRule "dk_APPEND" #["APPEND"] (fun _ l _ => arr l (arr l l)) false)
  cr := cr.insert (hp "dk_LENGTH") (listRule "dk_LENGTH" #["num_INDUCTION", "NOT_SUC", "SUC_INJ", "LENGTH"]
    (fun _ l n => arr l n) false)
  return {
    typeRules := ty, constRules := cr
    cleanTypeName := cleanHol, cleanConstName := cleanHol
    countOuterArgs := fun n _ => if n == `Polyproof.HolInhabited.choose then 1 else outerCount env n
    unwrapTypeCarrier? := fun e =>
      if e.isAppOfArity elN 1 then some e.appArg! else none
    foreignTypeSetBinder? := some fun nm _ pFn k => do
      withLocalDeclD nm (mkSort (.succ .zero)) fun α => do
      withLocalDecl `inst .instImplicit (mkApp (mkConst ``Inhabited [.succ .zero]) α) fun inst => do
        let point := mkApp2 (mkConst ``Inhabited.default [.succ .zero]) α inst
        let setE := mkApp2 (mkConst `Polyproof.HolInhabited.Set.mk) α point
        let (bodyTgt, bodyIff) ← k setE α
        let q ← liftM (mkLambdaFVars #[α, inst] bodyTgt : MetaM Expr)
        let h ← liftM (mkLambdaFVars #[α, inst] bodyIff : MetaM Expr)
        let tgt ← liftM (mkForallFVars #[α, inst] bodyTgt : MetaM Expr)
        let prf := mkApp3 (mkConst (ruleN "rel_forall_holSet")) pFn q h
        return (tgt, prf)
    specialTerm? := fun pe e => do
      unless e.isAppOfArity (hp "dk_NUMERAL") 4 do return none
      let c1 := e.getAppArgs[2]!
      let rec spine (b : Expr) (fuel : Nat) : TrM (Option (Nat × Expr)) := do
        match fuel with
        | 0 => return none
        | fuel + 1 =>
        if b.isAppOfArity (hp "dk__0") 3 then
          return some (0, ← liftM (mkAppM (ruleN "rel_numeral_zero")
            #[c1, ← prem pe "num_INDUCTION", ← prem pe "NOT_SUC", ← prem pe "SUC_INJ"] : MetaM Expr))
        let isB0 := b.isAppOfArity (hp "dk_BIT0") 4
        let isB1 := b.isAppOfArity (hp "dk_BIT1") 4
        unless isB0 || isB1 do return none
        let inner := b.appArg!
        let some (k, hk) ← spine inner fuel | return none
        let out := if isB0 then k + k else k + k + 1
        let hOut ← liftM (mkEqRefl (mkNatLit out) : MetaM Expr)
        let prf ← liftM (mkAppOptM (ruleN (if isB0 then "rel_numeral_bit0" else "rel_numeral_bit1"))
          #[some c1, some (← prem pe "num_INDUCTION"), some (← prem pe "NOT_SUC"), some (← prem pe "SUC_INJ"),
            some (← prem pe "ADD_CLAUSES"), some (← prem pe (if isB0 then "BIT0_THM" else "BIT1_THM")),
            some inner, some (mkNatLit k), some (mkNatLit out), some hk, some hOut] : MetaM Expr)
        return some (out, prf)
      let some (n, prf) ← spine e.appArg! 200 | return none
      recordRuleDeps 1 true (numPrems ++ #[stmtN "ADD_CLAUSES", stmtN "BIT0_THM", stmtN "BIT1_THM"])
      return some (← numAT pe c1, mkNatLit n, prf)
    refuseShadowedBinders := refuseCapture }

/-- Unfold the HOL logic abbreviations into native Lean connectives (definitional). -/
def logicAbbrevs : NameSet := NameSet.empty
  |>.insert `Polyproof.HolInhabited.all |>.insert `Polyproof.HolInhabited.ex
  |>.insert `Polyproof.HolInhabited.ex1 |>.insert `Polyproof.HolInhabited.eq
  |>.insert `Polyproof.HolInhabited.Prf |>.insert `Polyproof.HolLight.all
  |>.insert `Polyproof.HolLight.ex |>.insert `Polyproof.HolLight.ex1 |>.insert `Polyproof.HolLight.eq
  |>.insert `Polyproof.HolLight.imp |>.insert `Polyproof.HolLight.not |>.insert `Polyproof.HolLight.and
  |>.insert `Polyproof.HolLight.or |>.insert `Polyproof.HolLight.top |>.insert `Polyproof.HolLight.bot
  |>.insert `Polyproof.HolLight.prf

def unfoldLogic (e : Expr) : MetaM Expr :=
  Core.transform e (pre := fun e => do
    let .const n ls := e.getAppFn | return .continue
    unless logicAbbrevs.contains n do return .continue
    let some ci := (← getEnv).find? n | return .continue
    let some v := ci.value? | return .continue
    return .visit ((v.instantiateLevelParams ci.levelParams ls).betaRev e.getAppRevArgs))

structure Row where
  rid : String
  name : String
  sourceQ : String
  sel : String
  rank : Nat

def readManifest (path : String) : IO (Array Row) := do
  let mut out := #[]
  for line in ← IO.FS.lines path do
    match line.splitOn "\t" with
    | ["thm", rid, name, _, q, sel, rk] => out := out.push ⟨rid, name, q, sel, rk.toNat!⟩
    | _ => pure ()
  return out

def mkCut (wits : Std.HashMap Nat Expr) (r : Nat) : Expr := Id.run do
  let w (n : Nat) := wits[n]!
  let mut c := mkAppN (mkConst (ruleN "mkCut_1")) ((witnessesByRank[0]!).map w)
  for k in [2:r+1] do
    c := mkAppN (mkConst (ruleN s!"mkCut_{k}")) (#[c] ++ (witnessesByRank[k-1]!).map w)
  return c

/-- Collect every constant name mentioned anywhere in an expression. -/
partial def collectConstNames (e : Expr) (acc : Std.HashSet Name := {}) : Std.HashSet Name :=
  match e with
  | .const n _ => acc.insert n
  | .app f a => collectConstNames a (collectConstNames f acc)
  | .lam _ d b _ => collectConstNames b (collectConstNames d acc)
  | .forallE _ d b _ => collectConstNames b (collectConstNames d acc)
  | .letE _ t v b _ => collectConstNames b (collectConstNames v (collectConstNames t acc))
  | .mdata _ x => collectConstNames x acc
  | .proj _ _ x => collectConstNames x acc
  | _ => acc

/-- Canonical premise order: the historical hand-maintained list. Mechanically derived
premises keep this relative order, so exports of rows from earlier batches are unchanged.
Premises that no rule declares yet sort after it in first-discovery order. -/
def canonicalPremOrder : Array Name :=
  (charNames ++ #["WF_IND", "divides", "IN_IMAGE", "SUBSET", "NOT_IN_EMPTY", "IN_INSERT",
    "FINITE_INDUCT", "FINITE_RULES", "NSUM_CLAUSES", "NSUM_SUPPORT", "IN_SUPPORT",
    "NEUTRAL_ADD", "NSUM_DEGENERATE", "IN_ELIM_THM", "CARD", "IN_NUMSEG", "IN_UNION", "IN_INTER", "IN_UNIONS", "IN_DELETE", "IN_UNIV",
    "CARD_CLAUSES", "HAS_SIZE", "IN_DIFF", "IN_INTERS", "EVEN", "IN_CROSS"] ++
    prodPrems ++ optionPrems ++ (intPrems.extract 4 intPrems.size) ++ realPrems ++
    #["REAL_OF_NUM_SUC", "real_pow", "real_sub", "real_abs", "real_div",
      "SUM_CLAUSES", "SUM_SUPPORT", "NEUTRAL_REAL_ADD", "SUM_DEGENERATE",
      "SQRT_WORKS", "SQRT_NEG", "sup", "inf", "ODD", "real_sgn", "GSPEC", "SETSPEC", "o_DEF", "INFINITE", "IN_DISJOINT", "REAL_OF_INT_CLAUSES",
      "INT_DIVISION", "INT_DIV_0", "INT_REM_0",
      "INT_OF_NUM_OF_INT", "real_zpow", "int_divides",
      "dist", "PSUBSET",
      "real_max", "real_min",
      "polynomial_function",
      "pairwise",
      "UNION_OF",
      "INTERSECTION_OF",
      "ARBITRARY",
      "ARB", "RESTRICTION",
      "IN_EXTENSIONAL", "IN_CARTESIAN_PRODUCT",
      "MAP",
      "ALL",
      "I_DEF", "one", "MAX", "MIN", "FACT",
      "real_ge", "real_gt", "int_ge", "int_gt",
      "MEM", "set_of_list", "REVERSE", "ALL2", "FILTER", "PAIRWISE", "EX", "ITLIST",
      "neutral", "monoidal",
      "ITSET", "iterate", "one_INDUCT",
      "HD", "TL", "LAST", "GABS_DEF", "minimal", "num_of_int", "has_sup", "has_inf"]).map stmtN

/-- Derive a row's premise list mechanically: the structural base (charNames) union the
`premDecls` of the alignment rule of every constant the statement mentions, in canonical
order. New batches then need no hand edit here; registering a rule with its premDecls is
enough. -/
def rowPremises (cfg : TransferConfig) (body : Expr) : Array Name := Id.run do
  let mentioned := collectConstNames body
  let mut needed : Std.HashSet Name := {}
  for p in canonicalPremOrder do
    if (charNames.map stmtN).contains p then
      needed := needed.insert p
  for c in mentioned.toArray do
    if let some rule := cfg.constRules[c]? then
      for pd in rule.premDecls do
        needed := needed.insert pd
    if let some trule := cfg.typeRules[c]? then
      for pd in trule.premDecls do
        needed := needed.insert pd
  let mut out : Array Name := #[]
  for p in canonicalPremOrder do
    if needed.contains p then
      out := out.push p
  for p in needed.toArray do
    if !canonicalPremOrder.contains p && !out.contains p then
      out := out.push p
  return out

/-- One theorem: `∀ premises, Stmt.T → S'` and `S'`. -/
def transferOne (cfg : TransferConfig) (row : Row) :
    MetaM (Except Refusal (Expr × Expr × Expr)) := do
  let sName := stmtN row.name
  let some ci := (← getEnv).find? sName | throwError "missing {sName}"
  let some body0 := ci.value? | throwError "no value {sName}"
  let names := rowPremises cfg body0
  let premTys := names.map fun n => (n, mkConst n)
  let witAll := witnessesByRank.flatten
  withLocalDeclsD (premTys.map fun (n, t) => (n.updatePrefix .anonymous, fun _ => pure t)) fun premFVs =>
  withLocalDeclsD (witAll.map fun w => (Name.mkSimple s!"w{w}", fun _ => pure (mkConst (witN w)))) fun witFVs =>
  withLocalDeclD `hS (mkConst sName) fun hS => do
    let mut premMap : Std.HashMap Name Expr := {}
    for i in [:premTys.size] do premMap := premMap.insert premTys[i]!.1 premFVs[i]!
    let mut wits : Std.HashMap Nat Expr := {}
    for i in [:witAll.size] do wits := wits.insert witAll[i]! witFVs[i]!
    -- peel selection and cut binders
    let mut body := body0
    let mut args : Array Expr := #[]
    repeat
      match body with
      | .forallE `dkSelection _ b _ => body := b.instantiate1 holSelE; args := args.push holSelE
      | .forallE `dkSelects _ b _ => body := b.instantiate1 holSelValidE; args := args.push holSelValidE
      | .forallE `dkCuts _ b _ =>
        let c := mkCut wits row.rank; body := b.instantiate1 c; args := args.push c
      | _ => break
    let hInst := mkAppN hS args
    let sU ← Core.betaReduce (← unfoldLogic body)
    let pe : PremiseEnv := {
      getPremise := fun n => match premMap[n]? with
        | some e => pure e
        | none => throwError "no premise {n}"
      getCut := fun r => pure (mkCut wits r) }
    let ctx : LocalWalkCtx := { cfg, premEnv := pe }
    let (res, st) ← (transferTerm ctx sU).run.run {}
    match res with
    | .error r => return .error r
    | .ok (_, sTgt, iffPrf) =>
      let sTgt ← Core.betaReduce (← instantiateMVars sTgt)
      let proof := mkApp (mkApp3 (mkConst ``Iff.mp) sU sTgt (← instantiateMVars iffPrf)) hInst
      let usedPrem := premTys.filterMap fun (n, _) =>
        if st.usedPremSet.contains n then premMap[n]? else none
      let usedWit := if row.rank == 0 then #[] else
        (witnessesByRank.extract 0 row.rank).flatten.map fun w => wits[w]!
      let deps := usedWit ++ usedPrem
      if sTgt.hasFVar then
        -- Conjugated operators can retain the proof parameters of their
        -- equivalences. Bind them in the exported statement itself.
        let nativeDeps := deps.filter fun h => sTgt.containsFVar h.fvarId!
        let transferDeps := deps.filter fun h => !sTgt.containsFVar h.fvarId!
        let native ← mkForallFVars nativeDeps sTgt
        let proof ← mkLambdaFVars nativeDeps proof
        let ty ← mkForallFVars (transferDeps.push hS) native
        let val ← mkLambdaFVars (transferDeps.push hS) proof
        return .ok (native, ty, val)
      let hyps := deps.push hS
      let ty ← mkForallFVars hyps sTgt
      let val ← mkLambdaFVars hyps proof
      return .ok (sTgt, ty, val)

def addDeclK (d : Declaration) : CoreM (Except String Unit) := do
  match (← getEnv).addDeclCore 20000000 10000 d none with
  | .ok env => setEnv env; return .ok ()
  | .error ex => return .error (← (ex.toMessageData {}).toString).trimAscii.toString

/-- A structural statement key. Erase metadata and binder names, and replace a
universe parameter by its ordinal in the declaration. Universe constructors,
constant names and argument order stay in the key. -/
partial def encodeName : Name → Json
  | .anonymous => .arr #[]
  | .str p s => .arr #[encodeName p, toJson s]
  | .num p i => .arr #[encodeName p, toJson i]

partial def encodeLevel (ps : List Name) : Level → Json
  | .zero => .arr #[toJson "zero"]
  | .succ l => .arr #[toJson "succ", encodeLevel ps l]
  | .max l r => .arr #[toJson "max", encodeLevel ps l, encodeLevel ps r]
  | .imax l r => .arr #[toJson "imax", encodeLevel ps l, encodeLevel ps r]
  | .param n =>
    if ps.contains n then .arr #[toJson "param", toJson (ps.idxOf n)]
    else .arr #[toJson "undeclared_param", encodeName n]
  | .mvar n => .arr #[toJson "mvar", encodeName n.name]

partial def encodeStmt (ps : List Name) : Expr → Json
  | .bvar i => .arr #[toJson "bound", toJson i]
  | .fvar i => .arr #[toJson "free", encodeName i.name]
  | .mvar i => .arr #[toJson "meta", encodeName i.name]
  | .sort l => .arr #[toJson "sort", encodeLevel ps l]
  | .const n ls => .arr #[toJson "const", encodeName n, .arr (ls.toArray.map (encodeLevel ps))]
  | .app f x => .arr #[toJson "app", encodeStmt ps f, encodeStmt ps x]
  | .lam _ d b _ => .arr #[toJson "lam", encodeStmt ps d, encodeStmt ps b]
  | .forallE _ d b _ => .arr #[toJson "pi", encodeStmt ps d, encodeStmt ps b]
  | .letE _ t v b _ => .arr #[toJson "let", encodeStmt ps t, encodeStmt ps v, encodeStmt ps b]
  | .lit (.natVal n) => .arr #[toJson "nat", toJson n]
  | .lit (.strVal s) => .arr #[toJson "string", toJson s]
  | .mdata _ e => encodeStmt ps e
  | .proj n i e => .arr #[toJson "proj", encodeName n, toJson i, encodeStmt ps e]

def statementKey (ps : List Name) (e : Expr) : String :=
  (Json.arr #[toJson "native-statement-v1", toJson ps.length, encodeStmt ps e]).compress

def clean (s : String) : String :=
  String.intercalate " " (((s.split fun c => c == '\n' || c == '\t' || c == ' ').map String.Slice.toString).filter (· ≠ "")).toList

/-- A rule with its proof and hypothesis telescope held fixed, changing only the
native function it claims to relate to the foreign function. -/
def changedRuleType (name : Name) (flip : Bool) (twin : Expr) : MetaM Expr := do
  let ci ← getConstInfo name
  forallTelescope ci.type fun xs rel => do
    let native := rel.appArg!
    let native' ← if flip then
      lambdaTelescope native fun args body => do
        unless args.size == 2 do throwError "expected a binary twin for {name}"
        mkLambdaFVars #[args[1]!, args[0]!] body
      else pure twin
    mkForallFVars xs (mkApp rel.appFn! native')

def checkRefusal (name : Name) (type value : Expr) : CoreM String := do
  let decl := Declaration.thmDecl { name, levelParams := [], type, value, all := [name] }
  match (← getEnv).addDeclCore 20000000 10000 decl none with
  | .ok _ => throwError "control accepted by the kernel: {name}"
  | .error (.declTypeMismatch ..) => return s!"{name}\tkernel_refused\tdeclTypeMismatch"
  | .error ex => throwError "unexpected kernel refusal for {name}: {ex.toMessageData {}}"

/-- In the target of ADD_SYM, a faulty substitution captures the outer variable
under the inner binder. Recheck the original proof with that changed target. -/
def captureAddSym (s : Expr) : Except String Expr := do
  let .forallE a da (.forallE b db body ib) ia := s
    | throw "expected the two Nat binders of ADD_SYM"
  let captured := body.replace fun e => if e == mkBVar 1 then some (mkBVar 0) else none
  if captured == body then throw "capture control did not change ADD_SYM"
  return .forallE a da (.forallE b db captured ib) ia

def runControls (cfg : TransferConfig) (rows : Array Row) : CoreM (Array String) := do
  let mut lines := #["control\tstatus\tdiagnostic"]
  let divTwin ← (do
    withLocalDeclD `m (mkConst ``Nat) fun m =>
    withLocalDeclD `n (mkConst ``Nat) fun n => do
      let atZero ← mkEq n (mkNatLit 0)
      let d ← mkAppM ``Nat.div #[m, n]
      let dec ← mkAppM ``Nat.decEq #[n, mkNatLit 0]
      let ifDiv ← mkAppOptM ``ite #[some (mkConst ``Nat), some atZero, some dec, some (mkNatLit 1), some d]
      mkLambdaFVars #[m, n] ifDiv : MetaM Expr).run' {}
  for (control, rule, swap, twin) in
      [("le_lt", "rel_le", false, mkConst ``Nat.lt),
       ("div_zero", "rel_div", false, divTwin),
       ("swapped_sub", "rel_sub", true, mkConst ``Nat.sub)] do
    let n := ruleN rule
    let type ← (changedRuleType n swap twin).run' {}
    let ci ← getConstInfo n
    if type == ci.type then
      throwError "control did not change {n}"
    lines := lines.push (← checkRefusal ((`HolLight.E1Control).str control) type (mkConst n))
  let some row := rows.find? (fun x => x.name == "ADD_SYM")
    | throwError "control ADD_SYM is absent from manifest"
  let res ← (transferOne cfg row).run' {}
  let .ok (target, type, value) := res | throwError "control needs the clean ADD_SYM proof"
  let .ok captured := captureAddSym target | throwError "could not capture ADD_SYM binder"
  let mutated := type.replace fun e => if e == target then some captured else none
  if mutated == type then throwError "capture control did not change the transfer"
  lines := lines.push (← checkRefusal `HolLight.E1Control.capture mutated value)
  return lines

unsafe def runImpl (args : List String) : IO UInt32 := do
  let (tableArg, args) := match args with
    | "--alignment-table" :: path :: rest => (some path, rest)
    | _ => (none, args)
  let (e2, args) := match args with
    | "--e2" :: rest => (true, rest)
    | _ => (false, args)
  let stage := if e2 then "E2" else "E1"
  let filePrefix := stage.toLower
  let manifest :: outDir :: mode :: names := args | do
    IO.eprintln "usage: RunAlignE1 [--alignment-table TABLE] [--e2] MANIFEST OUTDIR sample|export-sample|all|controls|inventory [NAME...]"; return 2
  initSearchPath (← findSysroot)
  let t0 ← IO.monoNanosNow
  let imports : Array Import := #[{ module := `Init }, { module := `Std }, { module := `HolRulesE1 },
    { module := `TransferMeta }]
  let imports := if e2 then imports.push { module := `HolRulesE2 } else imports
  let env0 ← importModules imports {} (leakEnv := true)
  IO.eprintln s!"{stage}_RUN imported modules"
  let env0 := env0.setMainModule ((`HolLight).str s!"{stage}Transfers")
  let rows ← readManifest manifest
  IO.eprintln s!"{stage}_RUN read manifest ({rows.size} rows)"
  if mode == "inventory" then
    let cfg := holConfig env0
    let mut entries : Array String := #[]
    for (key, rule) in cfg.typeRules.toArray do
      entries := entries.push s!"type\t{key}\t{cfg.cleanTypeName key}\t{rule.typeArity}"
    for (key, rule) in cfg.constRules.toArray do
      entries := entries.push s!"const\t{key}\t{cfg.cleanConstName key}\t{rule.typeArity}"
    let mut lines : Array String := #["kind\tkey\thol\tarity"]
    for entry in entries.qsort (· < ·) do
      lines := lines.push entry
    IO.FS.createDirAll outDir
    IO.FS.writeFile (outDir ++ s!"/{filePrefix}-alignment-inventory.tsv") (String.intercalate "\n" lines.toList ++ "\n")
    IO.println s!"{stage}_INVENTORY types={cfg.typeRules.size} consts={cfg.constRules.size}"
    return 0
  let table ← loadAlignmentTable tableArg
  IO.eprintln s!"{stage}_RUN alignment table {table.path} rows={table.rows.size} active_types={table.activeTypes.size} active_consts={table.activeConsts.size} content_q={table.contentQ}"
  if mode == "controls" then
    let cfg := applyAlignmentTable (holConfig env0) table
    let (lines, _) ← (runControls cfg rows).toIO
      { fileName := "RunAlignE1", fileMap := default } { env := env0 }
    IO.FS.createDirAll outDir
    IO.FS.writeFile (outDir ++ s!"/{filePrefix}-controls.tsv") (String.intercalate "\n" lines.toList ++ "\n")
    return 0
  let sampled := mode == "sample" || mode == "export-sample"
  unless mode == "all" || sampled do
    throw (IO.userError s!"unknown mode {mode}")
  let rows := if sampled then rows.filter fun r => names.contains r.name else rows
  if sampled && rows.size != names.length then
    throw (IO.userError "sample has an absent or duplicate theorem name")
  let ctxC : Core.Context := {
    fileName := "RunAlignE1"
    fileMap := default
    maxHeartbeats := 20000000
    options := maxRecDepth.set {} 10000 }
  let action : CoreM (Array String × Nat × Array String) := do
    -- core overlap index
    let mut coreIdx : Std.HashMap String (Array Name) := {}
    if mode == "all" then
      let env ← getEnv
      for (n, ci) in env.constants.map₁.toList do
        if let .thmInfo t := ci then
          unless t.levelParams.isEmpty do continue
          if let some mi := env.getModuleIdxFor? n then
            let mn := env.header.moduleNames[mi.toNat]!
            if mn.getRoot == `Init || mn.getRoot == `Std then
              let key := statementKey t.levelParams t.type
              coreIdx := coreIdx.insert key ((coreIdx[key]?.getD #[]).push n)
    if mode == "all" then
      liftM (IO.eprintln s!"{stage}_RUN indexed {coreIdx.size} core statement keys")
    let cfg := applyAlignmentTable (holConfig (← getEnv)) table
    let mut lines : Array String := #["name\trecord_id\tstatus\tpremises\taxioms\tcore_overlap\tS'_q\tS'\tsource_q"]
    let mut usable := 0
    let mut checked := 0
    let mut ruleUse : Std.HashMap Name Nat := {}
    let mut ruleMention : Std.HashMap Name Nat := {}
    for row in rows do
      if mode == "all" && checked % 256 == 0 then
        liftM (IO.eprintln s!"{stage}_RUN checked {checked}/{rows.size} rows, usable={usable}")
      checked := checked + 1
      if mode == "sample" then liftM (IO.eprintln s!"{stage}_SAMPLE {row.name}")
      if mode == "all" || mode == "export-sample" then
        if let some ci := (← getEnv).find? (stmtN row.name) then
          if let some body := ci.value? then
            for cname in (collectConstNames body).toArray do
              if (cfg.constRules[cname]?).isSome then
                ruleMention := ruleMention.insert cname ((ruleMention[cname]?).getD 0 + 1)
      let r : Except String (Except Refusal (Expr × Expr × Expr)) ←
        try pure (Except.ok (← withCurrHeartbeats ((transferOne cfg row).run' {})))
        catch e => pure (Except.error (← e.toMessageData.toString))
      match r with
      | .error msg => lines := lines.push s!"{row.name}\t{row.rid}\terror:{clean msg |>.take 300}\t-\t-\t-\t-\t-\t{row.sourceQ}"
      | .ok (.error ref) => lines := lines.push s!"{row.name}\t{row.rid}\trefuse:{ref.tag}\t-\t-\t-\t-\t-\t{row.sourceQ}"
      | .ok (.ok (sTgt, ty, val)) =>
        let nNative := (`HolLight.NativeStmt).str row.name
        let nTr := (`HolLight.Transfer).str row.name
        let prior ← getEnv
        let h := getMaxHeight prior sTgt + 1
        let d1 ← addDeclK (.defnDecl {
          name := nNative, levelParams := [], type := mkSort .zero,
          value := sTgt, hints := .regular h, safety := .safe, all := [nNative] })
        let tyN := ty.replace fun x => if x == sTgt then some (mkConst nNative) else none
        let d2 ← match d1 with
          | .error e => pure (Except.error e)
          | .ok () => addDeclK (.thmDecl {
              name := nTr, levelParams := [], type := tyN, value := val,
              all := [nTr] })
        match d2 with
        | .error e =>
          setEnv prior
          lines := lines.push s!"{row.name}\t{row.rid}\tkernel:{clean e |>.take 300}\t-\t-\t-\t-\t-\t{row.sourceQ}"
        | .ok () =>
          let ax ← collectAxioms nTr
          unless ax.all (fun n => n == `propext || n == `Quot.sound || n == `Classical.choice) do
            throwError "untrusted axiom in {nTr}: {ax}"
          usable := usable + 1
          if let some ci := (← getEnv).find? (stmtN row.name) then
            if let some body := ci.value? then
              for cname in (collectConstNames body).toArray do
                if (cfg.constRules[cname]?).isSome then
                  ruleUse := ruleUse.insert cname ((ruleUse[cname]?).getD 0 + 1)
          let nPrem := ty.getForallBinderNames.length - 1
          let key := statementKey [] sTgt
          let q := rawStoreQ key
          let hits := (coreIdx[key]?.getD #[]).map toString |>.qsort (· < ·)
          let ov := if hits.isEmpty then "-" else String.intercalate "," hits.toList
          let pp ← (Meta.ppExpr sTgt).run' {}
          lines := lines.push s!"{row.name}\t{row.rid}\tusable\t{nPrem}\t{ax.toList}\t{ov}\t{q}\t{clean (toString pp)}\t{row.sourceQ}"
    let mut ruLines : Array String := #["rule\tusable_rows\tmentioned_rows"]
    let mut ruNames : Array Name := #[]
    for (n, _) in ruleMention.toArray do ruNames := ruNames.push n
    for (n, _) in ruleUse.toArray do unless ruleMention.contains n do ruNames := ruNames.push n
    for n in ruNames.qsort (·.toString < ·.toString) do
      ruLines := ruLines.push s!"{n}\t{(ruleUse[n]?).getD 0}\t{(ruleMention[n]?).getD 0}"
    return (lines, usable, ruLines)
  let ((lines, usable, ruLines), st) ← action.toIO ctxC { env := env0 }
  IO.FS.createDirAll outDir
  IO.FS.writeFile (outDir ++ s!"/{filePrefix}-{mode}.tsv") (String.intercalate "\n" lines.toList ++ "\n")
  if mode == "all" || mode == "export-sample" then
    IO.FS.writeFile (outDir ++ s!"/{filePrefix}-ruleuse.tsv") (String.intercalate "\n" ruLines.toList ++ "\n")
    for line in ruLines do
      let cols := line.splitOn "\t"
      if cols.length == 3 && cols[1]! == "0" && cols[2]! != "0" && cols[0]! != "rule" then
        IO.eprintln s!"UNUSED-RULE {cols[0]!} mentioned={cols[2]!} usable=0"
  if mode == "all" then
    let mut matched := #[lines[0]!]
    let mut unmatched := #[lines[0]!]
    for line in lines.extract 1 lines.size do
      let cols := line.splitOn "\t"
      if cols[2]? == some "usable" then
        if cols[5]? == some "-" then unmatched := unmatched.push line
        else matched := matched.push line
    IO.FS.writeFile (outDir ++ s!"/{filePrefix}-overlap.tsv") (String.intercalate "\n" matched.toList ++ "\n")
    IO.FS.writeFile (outDir ++ s!"/{filePrefix}-other.tsv") (String.intercalate "\n" unmatched.toList ++ "\n")
  if mode == "all" || mode == "export-sample" then
    IO.FS.createDirAll (outDir ++ "/l436/HolLight")
    writeModule st.env (outDir ++ s!"/l436/HolLight/{stage}Transfers.olean") (writeIR := false)
  let t1 ← IO.monoNanosNow
  let cfg := applyAlignmentTable (holConfig env0) table
  IO.println s!"{stage}_RUN mode={mode} thms={rows.size} usable={usable} rules={cfg.constRules.size} types={cfg.typeRules.size} alignment_rows={table.rows.size} alignment_q={table.contentQ} ms={(t1 - t0) / 1000000}"
  return 0

@[implemented_by runImpl]
opaque run (args : List String) : IO UInt32

end Rsx.FromDedukti.Align.RunE1

def main (args : List String) : IO UInt32 := Rsx.FromDedukti.Align.RunE1.run args
