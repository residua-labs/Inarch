import TargetRecord
import Lean.Util.FoldConsts
import Lean.Util.ReplaceExpr

-- provenance: Lean v4.36.0 Lean/Replay.lean via import, and kernel/inductive.cpp
-- via the constructor-prefix convention of the nested-inductive construction
namespace Rsx.FromDedukti.CoqE1.NestedImage

open Lean

abbrev Renames := Std.HashMap Name Name

private partial def renameExpr (name : Name → Name) (e : Expr) : Expr :=
  e.replace fun
    | .const n ls => if name n == n then none else some (.const (name n) ls)
    | .proj n i body =>
      if name n == n then none else some (.proj (name n) i (renameExpr name body))
    | _ => none

private def renameConstant (name : Name → Name) (ci : ConstantInfo) : ConstantInfo :=
  let expr := renameExpr name
  match ci with
  | .defnInfo v => .defnInfo
      { v with name := name v.name, type := expr v.type, value := expr v.value, all := v.all.map name }
  | .thmInfo v => .thmInfo
      { v with name := name v.name, type := expr v.type, value := expr v.value, all := v.all.map name }
  | .opaqueInfo v => .opaqueInfo
      { v with name := name v.name, type := expr v.type, value := expr v.value, all := v.all.map name }
  | .inductInfo v => .inductInfo
      { v with name := name v.name, type := expr v.type, all := v.all.map name, ctors := v.ctors.map name }
  | .ctorInfo v => .ctorInfo
      { v with name := name v.name, type := expr v.type, induct := name v.induct }
  | .recInfo v => .recInfo
      { v with
        name := name v.name
        type := expr v.type
        all := v.all.map name
        rules := v.rules.map fun rule => { rule with ctor := name rule.ctor, rhs := expr rule.rhs } }
  | .axiomInfo v => .axiomInfo { v with name := name v.name, type := expr v.type }
  | .quotInfo _ => ci

private def dependencies (ci : ConstantInfo) : NameSet :=
  let uses := ci.getUsedConstantsAsSet
  match ci with
  | .inductInfo v => uses ++ .ofList v.all
  | .ctorInfo v => uses.insert v.induct
  | .recInfo v => v.rules.foldl (fun acc rule =>
      (acc.insert rule.ctor) ++ rule.rhs.getUsedConstantsAsSet) uses
  | _ => uses

private def affectedNames (env : Environment) (base : Array Name) : Array Name := Id.run do
  let reverse := env.constants.fold (init := ({} : Std.HashMap Name (Array Name))) fun index name ci =>
    if !((`Coq).isPrefixOf name) then index else
      (dependencies ci).foldl (init := index) fun index used =>
        if (`Coq).isPrefixOf used then
          index.insert used ((index[used]?.getD #[]).push name)
        else index
  let mut pending := base
  let mut visited : NameSet := {}
  let mut affected := #[]
  while let some name := pending.back? do
    pending := pending.pop
    unless visited.contains name do
      visited := visited.insert name
      affected := affected.push name
      pending := pending ++ reverse[name]?.getD #[]
  return affected

/-- Replay a disjoint image of the admitted constants affected by a legacy
container. The Lean kernel generates the inductives and recursors anew and
compares them to the renamed originals. Existing declaration targets remain
valid. The output names give the source resolver a coherent vocabulary. -/
def replay (env : Environment) (containers : Array Name) : IO (Environment × Renames) := do
  if containers.isEmpty then return (env, {})
  for name in containers do
    let some (.inductInfo info) := env.find? name
      | throw (IO.userError s!"unknown nested container: {name}")
    unless (`Coq).isPrefixOf name && info.numParams > 0 &&
        info.ctors.any (fun ctor => !name.isPrefixOf ctor) do
      throw (IO.userError s!"container has no legacy constructor prefix: {name}")
  let affected := affectedNames env containers
  let mut names : Renames := {}
  for old in affected do
    names := names.insert old (`CoqNestedImage ++ old)
  for old in affected do
    if let some (.inductInfo info) := env.find? old then
      for (ctor, index) in info.ctors.zipIdx do
        unless old.isPrefixOf ctor do
          names := names.insert ctor (.num (.str names[old]! "_ctor") index)
  let mut copies : Std.HashMap Name ConstantInfo := {}
  for old in affected do
    let some info := env.find? old | throw (IO.userError s!"missing vocabulary declaration: {old}")
    if let .axiomInfo _ := info then
      throw (IO.userError s!"nested vocabulary contains an axiom: {old}")
    let copy := renameConstant (fun n => names[n]?.getD n) info
    if let some previous := env.find? copy.name then
      unless previous == copy do throw (IO.userError s!"nested vocabulary conflict: {copy.name}")
    else
      if copies.contains copy.name then throw (IO.userError s!"nested vocabulary collision: {copy.name}")
      copies := copies.insert copy.name copy
  let orderedNames := copies.toArray.map Prod.fst |>.qsort Name.quickLt
  let previous : PrevModule := { constMap := copies, orderedNames }
  let env ← orderedNames.foldlM (replayPrevTarget previous) env
  for (name, copy) in copies do
    unless env.find? name == some copy do
      throw (IO.userError s!"nested vocabulary replay does not match {name}")
  return (env, names)

end Rsx.FromDedukti.CoqE1.NestedImage
