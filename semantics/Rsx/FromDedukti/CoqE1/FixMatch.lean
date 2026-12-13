import Lean.Meta.AppBuilder
import Fix

-- provenance: Lean v4.36.0 Lean/Elab/PreDefinition/Structural/BRecOn.lean
-- via replaceRecApps and MatcherApp.addArg?
namespace Rsx.FromDedukti.CoqE1.Fix

open Lean Meta

/-- Represent a cumulative Prop alternative in `Type` using Lean's `PLift`.
Under products, adapt the result at each argument. A minor that inhabits an
already lifted proposition uses `PLift.up` with that exact proposition. -/
private partial def cumulativeMinor (expected value : Expr) : MetaM Expr := do
  let actual ← inferType value
  if ← checkpointDefEq (withTransparency .all (isDefEq expected actual)) then return value
  let expected ← withTransparency .all (whnf expected)
  match expected, ← withTransparency .all (whnf actual) with
  | .sort u, .sort v =>
    if (← normalizeLevel u) == .succ .zero && (← normalizeLevel v).isZero then
      return mkApp (.const ``PLift [.zero]) value
  | .forallE name domain body info, .forallE _ otherDomain _ _ =>
    if ← checkpointDefEq (withTransparency .all (isDefEq domain otherDomain)) then
      return ← withLocalDecl name info domain fun x => do
        mkLambdaFVars #[x] (← cumulativeMinor (body.instantiate1 x) (mkApp value x))
  | _, _ =>
    if expected.isAppOfArity ``PLift 1 then
      let prop := expected.appArg!
      if ← checkpointDefEq (withTransparency .all (isDefEq prop actual)) then
        return mkApp2 (.const ``PLift.up expected.getAppFn.constLevels!) prop value
  throwError "match_minor_cumulativity: expected {expected}, actual {actual}"

/-- Let data-valued alternatives constrain the shared sort before lifting
proof alternatives. This is used during elaboration of an unfolded use. -/
def applyUnfoldedMinors (matcher : Expr) (minors : Array Expr) : MetaM Expr := do
  let saved ← saveState
  try
    checkedApps matcher minors
  catch err =>
    restoreState saved
    let adapted ← forallBoundedTelescope (← inferType matcher) (some minors.size)
        (whnfType := true) fun expected _ => do
      unless expected.size == minors.size do throw err
      let positions := Array.range minors.size
      let dataValued ← positions.filterM fun i => do
        forallTelescopeReducing (← inferType minors[i]!) fun _ result => do
          let .sort u := result | return false
          return (← normalizeLevel u).isNeverZero
      let mut adapted := minors
      for i in dataValued ++ positions.filter (fun i => !dataValued.contains i) do
        adapted := adapted.set! i (← cumulativeMinor (← inferType expected[i]!) minors[i]!)
      return adapted
    checkedApps matcher adapted

private def belowArgs (guard : Guard) (major : Expr) : MetaM (Array Expr) := do
  let type ← whnf (← inferType major)
  let .inductInfo ind ← getConstInfo guard.family | fail "fix_shape" "history family"
  unless type.getAppFn.isConstOf guard.family do
    fail "fix_shape" "dependent match changes the history family"
  return (type.getAppArgs.extract ind.numParams (ind.numParams + ind.numIndices)).push major

private def historyAt (guard : Guard) (belows : Expr) (argument : Expr) (strict : Bool) : MetaM Expr := do
  let args ← belowArgs guard argument
  let history ← checkedApps belows args
  if strict then
    let some motive := guard.motive | fail "fix_shape" "missing history motive"
    mkAppM ``PProd #[← checkedApps motive args, history]
  else
    pure history

private def currentBelow (guard : Guard) (major : Expr) : Option Expr := do
  let (x, value) ← guard.currentHistory
  if x == major then some value else none

private def caseLevels (major : Expr) (level : Level) : MetaM (Name × List Level × List Level) := do
  let type ← whnf (← inferType major)
  let .const family ls := type.getAppFn | fail "match_shape" "history match type"
  let cases ← getConstInfo (mkCasesOnName family)
  return (cases.name, ← eliminationLevels cases ls level, ls)

/-- Pass `below` into a case split on either the current major or a strict
child. Only the history's children become eligible recursive calls. -/
private def splitHistory (lower : Scope → Cic → MetaM Expr) (scope : Scope) (guard : Guard)
    (belows : Expr) (shape : MatchShape) (paramsMotive indices : Array Expr) (major : Expr)
    (branches : Array Cic) : MetaM (Option Expr) := do
  let current := currentBelow guard major
  let history ← match current with
    | some history => pure (some history)
    | none => (← recursiveEntry guard major).mapM mkPProdSndM
  let some history := history | return none
  let params := paramsMotive.extract 0 shape.numParams
  let motive := paramsMotive[shape.numParams]!
  let (extended, level) ← belowMotive belows motive
  let (cases, levels, familyLevels) ← caseLevels major level
  let mut value ← checkedApps (.const cases levels) (params ++ #[extended] ++ indices ++ #[major])
  for i in [:shape.ctors.size] do
    let ctorName := scope.bodies.target shape.home shape.ctors[i]!
    let ctor ← checkedApps (.const ctorName familyLevels) params
    let branch ← forallTelescope (← inferType ctor) fun fields _ => do
      let specialized := mkAppN ctor fields
      let ctorArgs ← belowArgs guard specialized
      withLocalDeclD `history (← checkedApps belows ctorArgs) fun inner => do
        let guard ← guard.addBelow fields inner
        let guard := if current.isSome then { guard with currentHistory := some (specialized, inner) } else guard
        let body ← lowerApplied lower { scope with guard := some guard } branches[i]! fields.toList
        let expected ← checkedApps motive ctorArgs
        let body ← if scope.unfolding.isEmpty then do
          equal expected (← inferType body) "below match result"
          pure body
        else cumulativeMinor expected body
        mkLambdaFVars (fields.push inner) body
    value ← checkedApp value branch
  return some (← checkedApp value history)

private structure Carried where
  position : Nat
  strict : Bool
  history : Expr

private def withCarried (guard : Guard) (belows : Expr) (carried : Array Carried)
    (tail : Array Expr) (k : Guard → Array Expr → MetaM Expr) : MetaM Expr := do
  let rec go (i : Nat) (remaining : List Carried) (guard : Guard) (binders : Array Expr) := do
    match remaining with
    | [] => k guard binders
    | spec :: rest =>
      let arg := tail[spec.position]!
      let type ← historyAt guard belows arg spec.strict
      withLocalDeclD (.num `history i) type fun h => do
        let guard := if spec.strict then
          { guard with recursiveFields := guard.recursiveFields.push (arg, h) }
        else { guard with currentHistory := some (arg, h) }
        go (i + 1) rest guard (binders.push h)
  go 0 carried.toList guard #[]

/-- Extend a dependent motive with the histories of its trailing arguments.
For example, a match on an index may transport a vector of that length.
The new history is typed at the branch's vector, not at the original one. -/
private def carryHistory (lower : Scope → Cic → MetaM Expr) (scope : Scope) (guard : Guard)
    (belows : Expr) (shape : MatchShape) (paramsMotive indices : Array Expr) (major : Expr)
    (branches : Array Cic) (tail : Array Expr) : MetaM (Option Expr) := do
  let mut carried := #[]
  for i in [:tail.size] do
    let arg := tail[i]!
    if let some history := currentBelow guard arg then
      carried := carried.push ({ position := i, strict := false, history } : Carried)
    else if let some history ← recursiveEntry guard arg then
      carried := carried.push { position := i, strict := true, history }
  if carried.isEmpty then return none
  let params := paramsMotive.extract 0 shape.numParams
  let motive := paramsMotive[shape.numParams]!
  let (extended, level) ← forallTelescopeReducing (← inferType motive) fun majors _ => do
    let type ← checkedApps motive majors
    forallBoundedTelescope type (some tail.size) (whnfType := true) fun args result => do
      let body ← withCarried guard belows carried args fun _ histories =>
        mkForallFVars histories result
      let body ← mkForallFVars args body
      return (← mkLambdaFVars majors body, ← getLevel body)
  let (cases, levels, familyLevels) ← caseLevels major level
  let mut value ← checkedApps (.const cases levels) (params ++ #[extended] ++ indices ++ #[major])
  for i in [:shape.ctors.size] do
    let ctor ← checkedApps (.const (scope.bodies.target shape.home shape.ctors[i]!) familyLevels) params
    let branch ← forallTelescope (← inferType ctor) fun fields output => do
      let ctorIndices := output.getAppArgs.extract shape.numParams (shape.numParams + shape.numIndices)
      let target ← checkedApps motive (ctorIndices.push (mkAppN ctor fields))
      forallBoundedTelescope target (some tail.size) (whnfType := true) fun arguments expected => do
        let body ← withCarried guard belows carried arguments fun guard histories => do
          let body ← lowerApplied lower { scope with guard := some guard } branches[i]!
            (fields ++ arguments).toList
          equal expected (← inferType body) "history transport result"
          mkLambdaFVars histories body
        mkLambdaFVars (fields ++ arguments) body
    value ← checkedApp value branch
  return some (← checkedApps value (tail ++ carried.map (·.history)))

/-- A match on a specialized constructor keeps the corresponding recursive
fields in scope, including when an inner fix captures the outer constructor. -/
def lowerGuardedMatch (lower : Scope → Cic → MetaM Expr) (scope : Scope)
    (ind : InductiveVal) (shape : MatchShape) (paramsMotive indices : Array Expr)
    (major target : Expr) (branches : Array Cic) (tail : Array Expr) : MetaM (Option Expr) := do
  if (scope.guard.toList ++ scope.enclosing).any (fun guard =>
      guard.family == ind.name && guard.majorCtor == major) then
    let .const ctor _ := major.getAppFn | fail "fix_shape" "specialized constructor"
    let some branch := ind.ctors.idxOf? ctor | fail "fix_shape" "constructor branch"
    let fields := major.getAppArgs.toList.drop shape.numParams
    let value ← lowerApplied lower scope branches[branch]! fields
    equal target (← inferType value) "specialized branch result"
    return some (← checkedApps value tail)
  let some guard := scope.guard | return none
  let some belows := guard.belows | return none
  unless ind.numParams == shape.numParams do return none
  if guard.family == ind.name then
    if let some result ← splitHistory lower scope guard belows shape paramsMotive indices major branches then
      return some (← checkedApps result tail)
  unless guard.allowCarry do return none
  carryHistory lower scope guard belows shape paramsMotive indices major branches tail

end Rsx.FromDedukti.CoqE1.Fix
