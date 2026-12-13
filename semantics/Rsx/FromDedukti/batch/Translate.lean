import HolTables
import Reference
import Core

-- provenance: semantics/Rsx/FromDedukti/{HolLight,LayerLower,Preservation}.lean@HEAD
-- via import+port (term construction = InterpretationMap.term Preservation.lean:161
-- with the selection use-arguments of lowerLayer's resolve; decl pipeline =
-- HolLight.lowerDefinition with scope=none; exposeProofBinders = HolLight.lean:694
-- on the rsx Expr instead of Lean.Expr; Pool keeps flat SoA columns: tag,
-- children, loose range, level in topological children-before-parents order)

namespace Rsx.FromDedukti.Batch

open Rsx.FromDedukti (Term Command)
open Rsx (Expr Level lift instantiate)

/-! ## Interned node tables (liexport topological order + flat SoA columns)

Names by dotted path, levels and exprs by flat node. Indices: names and
levels are 1-based, exprs 0-based (matching lean4export/LiexportToJson).
Flat columns match `Arena.rsd` (`OC-03..06`, `dedukti-batch-1.md` §3):
`tag`, `child0..child2`, `looseRange`, `nodeLevel` (`1 + max child level`). -/

inductive Lv where
  | zero | succ (a : Nat) | max (a b : Nat) | imax (a b : Nat) | param (name : Nat)
  deriving DecidableEq, Repr, Hashable, Inhabited

inductive Nd where
  | bvar (i : Nat)
  | sort (lv : Nat)
  | const (name : Nat) (lvls : List Nat)
  | app (f a : Nat)
  | lam (dom name body : Nat)
  | pi (dom name body : Nat)
  | letE (ty val name body : Nat)
  | lit (n : Nat)
  deriving DecidableEq, Repr, Hashable, Inhabited

def ndTagBvar  : UInt8 := 0
def ndTagSort  : UInt8 := 1
def ndTagConst : UInt8 := 2
def ndTagApp   : UInt8 := 3
def ndTagLam   : UInt8 := 4
def ndTagPi    : UInt8 := 5
def ndTagLetE  : UInt8 := 6
def ndTagLit   : UInt8 := 7

structure Pool where
  nameId : Std.HashMap String Nat := {}
  nameRec : Array (Nat × String) := #[]
  levelId : Std.HashMap Lv Nat := {}
  levels : Array Lv := #[]
  exprId : Std.HashMap Nd Nat := {}
  exprs : Array Nd := #[]
  /-- Flat SoA columns over all expr node ids `0 .. exprBase + exprs.size - 1`. -/
  tags : Array UInt8 := #[]
  child0 : Array UInt32 := #[]
  child1 : Array UInt32 := #[]
  child2 : Array UInt32 := #[]
  looseRange : Array UInt32 := #[]
  nodeLevel : Array UInt32 := #[]
  maxNodeLevel : UInt32 := 0
  /-- Indices already emitted by a seeded prefix: new records continue
    at `base + array.size`. -/
  nameBase : Nat := 0
  levelBase : Nat := 0
  exprBase : Nat := 0
  deriving Inhabited

@[inline] private def u32Max (a b : UInt32) : UInt32 := if a >= b then a else b
@[inline] private def u32Pred (a : UInt32) : UInt32 := if a == 0 then 0 else a - 1

/-- Compute `(tag, c0, c1, c2, looseRange, nodeLevel)` for a node whose child
    expr indices are already present in `p.looseRange` and `p.nodeLevel`. -/
@[inline] def Pool.nodeCols (p : Pool) (nd : Nd) :
    UInt8 × UInt32 × UInt32 × UInt32 × UInt32 × UInt32 :=
  let lrAt (i : Nat) : UInt32 := p.looseRange.getD i 0
  let lvAt (i : Nat) : UInt32 := p.nodeLevel.getD i 0
  match nd with
  | .bvar i => (ndTagBvar, i.toUInt32, 0, 0, (i + 1).toUInt32, 0)
  | .sort lv => (ndTagSort, lv.toUInt32, 0, 0, 0, 0)
  | .const nm _ => (ndTagConst, nm.toUInt32, 0, 0, 0, 0)
  | .app f a =>
    (ndTagApp, f.toUInt32, a.toUInt32, 0,
     u32Max (lrAt f) (lrAt a), u32Max (lvAt f) (lvAt a) + 1)
  | .lam d nm b =>
    (ndTagLam, d.toUInt32, b.toUInt32, nm.toUInt32,
     u32Max (lrAt d) (u32Pred (lrAt b)), u32Max (lvAt d) (lvAt b) + 1)
  | .pi d nm b =>
    (ndTagPi, d.toUInt32, b.toUInt32, nm.toUInt32,
     u32Max (lrAt d) (u32Pred (lrAt b)), u32Max (lvAt d) (lvAt b) + 1)
  | .letE t v _ b =>
    let lr := u32Max (u32Max (lrAt t) (lrAt v)) (u32Pred (lrAt b))
    let lv := u32Max (u32Max (lvAt t) (lvAt v)) (lvAt b) + 1
    (ndTagLetE, t.toUInt32, v.toUInt32, b.toUInt32, lr, lv)
  | .lit n => (ndTagLit, n.toUInt32, 0, 0, 0, 0)

/-- Intern a dotted name path, emitting {str} records parents-first. -/
partial def Pool.internName (p : Pool) (path : String) : Pool × Nat :=
  if let some i := p.nameId[path]? then (p, i)
  else
    let comps := path.split (· == '.')
    let (p, parent, comp) := match comps.reverse with
      | comp :: rest =>
        if rest.isEmpty then (p, 0, comp)
        else
          let (p, parent) := p.internName (String.intercalate "." rest.reverse)
          (p, parent, comp)
      | [] => (p, 0, path)
    let idx := p.nameBase + p.nameRec.size + 1
    let ⟨nameId, nameRec, levelId, levels, exprId, exprs,
         tags, child0, child1, child2, looseRange, nodeLevel,
         maxNodeLevel, nameBase, levelBase, exprBase⟩ := p
    (⟨nameId.insert path idx, nameRec.push (parent, comp),
      levelId, levels, exprId, exprs,
      tags, child0, child1, child2, looseRange, nodeLevel,
      maxNodeLevel, nameBase, levelBase, exprBase⟩, idx)

/-- `Lv.zero` is pre-interned at index 0 and never emitted. -/
def Pool.internLevel (p : Pool) (lv : Lv) : Pool × Nat :=
  if lv == .zero then (p, 0)
  else if let some i := p.levelId[lv]? then (p, i)
  else
    let idx := p.levelBase + p.levels.size + 1
    let ⟨nameId, nameRec, levelId, levels, exprId, exprs,
         tags, child0, child1, child2, looseRange, nodeLevel,
         maxNodeLevel, nameBase, levelBase, exprBase⟩ := p
    (⟨nameId, nameRec, levelId.insert lv idx, levels.push lv,
      exprId, exprs, tags, child0, child1, child2, looseRange, nodeLevel,
      maxNodeLevel, nameBase, levelBase, exprBase⟩, idx)

def Pool.internExpr (p : Pool) (nd : Nd) : Pool × Nat :=
  if let some i := p.exprId[nd]? then (p, i)
  else
    let idx := p.exprBase + p.exprs.size
    let (tg, c0, c1, c2, lr, lv) := p.nodeCols nd
    let ⟨nameId, nameRec, levelId, levels, exprId, exprs,
         tags, child0, child1, child2, looseRange, nodeLevel,
         maxNodeLevel, nameBase, levelBase, exprBase⟩ := p
    (⟨nameId, nameRec, levelId, levels,
      exprId.insert nd idx, exprs.push nd,
      tags.push tg, child0.push c0, child1.push c1, child2.push c2,
      looseRange.push lr, nodeLevel.push lv,
      u32Max maxNodeLevel lv, nameBase, levelBase, exprBase⟩, idx)

/-- Binder name `dkBinder<depth>` for lam/pi/letE records. -/
def binderNamePath (depth : Nat) : String := s!"dkBinder{depth}"

def dkBinderNames (depth : Nat) : String := binderNamePath depth

/-- Naming under `binders` selection binders: outermost `dkSelection`,
    `dkSelects`, then `dkBinder<d>` for the record's own binders. -/
def selectionNames (binders : Nat) (depth : Nat) : String :=
  if binders == 2 then
    if depth == 0 then "dkSelection" else if depth == 1 then "dkSelects" else binderNamePath (depth - 2)
  else if binders == 1 then
    if depth == 0 then "dkSelection" else binderNamePath (depth - 1)
  else binderNamePath depth

/-- Naming under `selBinders` selection binders plus an optional `dkCuts` binder. -/
def outerNames (selBinders : Nat) (hasCut : Bool) (depth : Nat) : String :=
  if !hasCut then selectionNames selBinders depth
  else if depth < selBinders then selectionNames selBinders depth
  else if depth == selBinders then "dkCuts"
  else binderNamePath (depth - selBinders - 1)

/-- rsx Level → flat level node (purely linear `Pool × Nat`). -/
partial def levelNode (p : Pool) : Level → Pool × Nat
  | .zero => p.internLevel .zero
  | .succ a =>
    let (p, a) := levelNode p a
    p.internLevel (.succ a)
  | .max a b =>
    let (p, a) := levelNode p a
    let (p, b) := levelNode p b
    p.internLevel (.max a b)
  | .imax a b =>
    let (p, a) := levelNode p a
    let (p, b) := levelNode p b
    p.internLevel (.imax a b)
  | .param nm => p.internLevel (.param nm)

/-- layerSort: .type → Type 1 (Sort 2); .kind → Type 2 (Sort 3). -/
def layerSortLevel : Layer.SortName → Level
  | .type => .succ (.succ .zero)
  | .kind => .succ (.succ (.succ .zero))

/-! ## dk→Expr translation (InterpretationMap.term + use-arguments) -/

/-- The trailing selection arguments: arg i of k is `bvar (depth+binders-1-i)`.
    dkSelection sits at depth+binders-1, dkSelects at depth+binders-2. -/
def useArgs (binders depth k : Nat) : List (Expr Nat) :=
  (List.range k).map fun i => .bvar (depth + binders - 1 - i)

def appList : Expr Nat → List (Expr Nat) → Expr Nat :=
  List.foldl Expr.app

/-- Project `Cut_<targetRank>` from the caller's `dkCuts : Cut_<callerRank>` at `.bvar depth`. -/
def cutArgExpr (p : Pool) (callerRank targetRank depth : Nat) : Pool × Expr Nat :=
  if targetRank == callerRank then (p, .bvar depth)
  else
    let (p, ni) := p.internName s!"{partitionNamespace}.Premise.lift_{callerRank}_{targetRank}"
    (p, .app (.const ni []) (.bvar depth))

/-- InterpretationMap.term with inhabited resolution, selection use-arguments,
    and optional statement-cut bundle arguments (`callerRank > 0` means caller
    binds `dkCuts : Cut_<callerRank>` innermost among outer binders).
    Always returns `Pool` linearly (`Pool × Except String (Expr Nat)`) so `RC(p) == 1`. -/
partial def termWithCuts (p : Pool) (res : String → Option Resolved)
    (selBinders callerRank depth : Nat) : Layer.Term → Pool × Except String (Expr Nat)
  | .sort name => (p, .ok (.sort (layerSortLevel name)))
  | .bvar i => (p, .ok (.bvar i))
  | .const name =>
    match res name with
    | none => (p, .error s!"dk_uninterpreted_symbol {name}")
    | some (.node tag) =>
      if tag == "Prop" then (p, .ok (.sort .zero))
      else (p, .error s!"dk_unknown_node {tag}")
    | some (.constRef cname k cRank pRank) =>
      if pRank > 0 && callerRank < pRank then
        (p, .error s!"dk_cut_rank_underflow {name} {callerRank}<{pRank}")
      else if cRank > 0 && callerRank < cRank then
        (p, .error s!"dk_cut_rank_underflow {name} {callerRank}<{cRank}")
      else
        let (p, ni) := p.internName cname
        let totalOuter := selBinders + (if callerRank > 0 then 1 else 0)
        let (p, pre) := if pRank > 0 then
            let (p, ca) := cutArgExpr p callerRank pRank depth
            (p, [ca])
          else (p, [])
        let sel := useArgs totalOuter depth k
        let (p, post) := if cRank > 0 then
            let (p, ca) := cutArgExpr p callerRank cRank depth
            (p, [ca])
          else (p, [])
        (p, .ok (appList (.const ni []) (pre ++ sel ++ post)))
  | .app fn arg =>
    let (p, rf) := termWithCuts p res selBinders callerRank depth fn
    match rf with
    | .error e => (p, .error e)
    | .ok f =>
      let (p, ra) := termWithCuts p res selBinders callerRank depth arg
      match ra with
      | .error e => (p, .error e)
      | .ok a => (p, .ok (.app f a))
  | .lam dom body =>
    let (p, rd) := termWithCuts p res selBinders callerRank depth dom
    match rd with
    | .error e => (p, .error e)
    | .ok d =>
      let (p, rb) := termWithCuts p res selBinders callerRank (depth + 1) body
      match rb with
      | .error e => (p, .error e)
      | .ok b => (p, .ok (.lam d b))
  | .pi dom body =>
    let (p, rd) := termWithCuts p res selBinders callerRank depth dom
    match rd with
    | .error e => (p, .error e)
    | .ok d =>
      let (p, rb) := termWithCuts p res selBinders callerRank (depth + 1) body
      match rb with
      | .error e => (p, .error e)
      | .ok b => (p, .ok (.pi d b))

partial def term (p : Pool) (res : String → Option Resolved) (binders depth : Nat) :
    Layer.Term → Pool × Except String (Expr Nat) :=
  termWithCuts p res binders 0 depth

/-- Selection binder domains: `Selection` then `Selects dkSelection`. -/
def selDomain (p : Pool) : Pool × Expr Nat :=
  let (p, ni) := p.internName (inhabitedTarget "Selection")
  (p, .const ni [])

def selsDomain (p : Pool) : Pool × Expr Nat :=
  let (p, ni) := p.internName (inhabitedTarget "Selects")
  (p, .app (.const ni []) (.bvar 0))

/-- `(dkSelection : Selection) (dkSelects : Selects dkSelection)` pis/lams. -/
def wrapPi (p : Pool) (use : SelectionUse) (inner : Expr Nat) : Pool × Expr Nat := Id.run do
  match use with
  | .none => return (p, inner)
  | .operator =>
    let (p, sel) := selDomain p
    return (p, .pi sel inner)
  | .law =>
    let (p, sel) := selDomain p
    let (p, sels) := selsDomain p
    return (p, .pi sel (.pi sels inner))

def wrapLam (p : Pool) (use : SelectionUse) (inner : Expr Nat) : Pool × Expr Nat := Id.run do
  match use with
  | .none => return (p, inner)
  | .operator =>
    let (p, sel) := selDomain p
    return (p, .lam sel inner)
  | .law =>
    let (p, sel) := selDomain p
    let (p, sels) := selsDomain p
    return (p, .lam sel (.lam sels inner))

def wrapOuterPi (p : Pool) (use : SelectionUse) (cutRank : Nat) (inner : Expr Nat) : Pool × Expr Nat :=
  if cutRank == 0 then wrapPi p use inner
  else
    let (p, cutNi) := p.internName s!"{partitionNamespace}.Premise.Cut_{cutRank}"
    wrapPi p use (.pi (.const cutNi []) inner)

def wrapOuterLam (p : Pool) (use : SelectionUse) (cutRank : Nat) (inner : Expr Nat) : Pool × Expr Nat :=
  if cutRank == 0 then wrapLam p use inner
  else
    let (p, cutNi) := p.internName s!"{partitionNamespace}.Premise.Cut_{cutRank}"
    wrapLam p use (.lam (.const cutNi []) inner)

/-! ## exposeProofBinders (HolLight.lean:694)

Saturated `Prf x → x` and `imp p q → Π p, lift 0 1 q` in O(size) without
quadratic spine rebuilding. -/

private def appSpineGo (acc : List (Expr Nat)) : Expr Nat → Expr Nat × List (Expr Nat)
  | .app f a => appSpineGo (a :: acc) f
  | e => (e, acc)

def appSpine (e : Expr Nat) : Expr Nat × List (Expr Nat) := appSpineGo [] e

partial def expose (prfId impId : Nat) : Expr Nat → Expr Nat
  | .app (.const n ls) x =>
    if n == prfId then expose prfId impId x
    else .app (.const n ls) (expose prfId impId x)
  | .app (.app (.const n ls) x) y =>
    if n == impId then
      .pi (expose prfId impId x) (lift 0 1 (expose prfId impId y))
    else
      .app (.app (.const n ls) (expose prfId impId x)) (expose prfId impId y)
  | .app f a => .app (expose prfId impId f) (expose prfId impId a)
  | .lam d b => .lam (expose prfId impId d) (expose prfId impId b)
  | .pi d b => .pi (expose prfId impId d) (expose prfId impId b)
  | .letE t v b => .letE (expose prfId impId t) (expose prfId impId v)
      (expose prfId impId b)
  | e => e

/-! ## Expr → interned nodes (children before parents) -/

private def internLevelList (p : Pool) : List Level → List Nat → Pool × List Nat
  | [], rev => (p, rev.reverse)
  | l :: ls, rev =>
    let (p, lid) := levelNode p l
    internLevelList p ls (lid :: rev)

/-- Intern an `Expr Nat` bottom-up (strictly linear `Pool × Nat`, `RC(p) == 1`).
    `nameAt depth` gives the lam/pi/letE binder name for that depth. -/
partial def internE (p : Pool) (nameAt : Nat → String) (depth : Nat) :
    Expr Nat → Pool × Nat
  | .bvar i => p.internExpr (.bvar i)
  | .sort l =>
    let (p, l) := levelNode p l
    p.internExpr (.sort l)
  | .const n ls =>
    let (p, lids) := internLevelList p ls []
    p.internExpr (.const n lids)
  | .app f a =>
    let (p, f) := internE p nameAt depth f
    let (p, a) := internE p nameAt depth a
    p.internExpr (.app f a)
  | .lam d b =>
    let (p, ni) := p.internName (nameAt depth)
    let (p, d) := internE p nameAt depth d
    let (p, b) := internE p nameAt (depth + 1) b
    p.internExpr (.lam d ni b)
  | .pi d b =>
    let (p, ni) := p.internName (nameAt depth)
    let (p, d) := internE p nameAt depth d
    let (p, b) := internE p nameAt (depth + 1) b
    p.internExpr (.pi d ni b)
  | .letE t v b =>
    let (p, ni) := p.internName (nameAt depth)
    let (p, t) := internE p nameAt depth t
    let (p, v) := internE p nameAt depth v
    let (p, b) := internE p nameAt (depth + 1) b
    p.internExpr (.letE t v ni b)
  | .lit n => p.internExpr (.lit n)

end Rsx.FromDedukti.Batch
