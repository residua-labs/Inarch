import Lean.Meta.AppBuilder
import Lean.Meta.Constructions.CasesOn
import Lean.Meta.PProdN

-- provenance: Lean v4.36.0 Lean/Meta/Constructions/BRecOn.lean via below
namespace Rsx.FromDedukti.CoqE1.Fix

open Lean Meta

/-- The course-of-values entry for a subtraction-shaped function of a
strict child. The function's three constructor equations must be target
conversions. Recursion on its first argument consumes only the entry
for the predecessor, by the generated single-field below projection. -/
def subtermEntry (family : Name) (motive below major : Expr)
    (entry : Expr → MetaM (Option Expr)) : MetaM (Option Expr) := do
  let #[left, right] := major.getAppArgs | return none
  let .const fn ls := major.getAppFn | return none
  let some seed ← entry left | return none
  let .inductInfo ind ← getConstInfo family | return none
  let [zeroName, succName] := ind.ctors | return none
  let .ctorInfo zeroInfo ← getConstInfo zeroName | return none
  let .ctorInfo succInfo ← getConstInfo succName | return none
  unless ind.levelParams.isEmpty && ind.numParams == 0 && ind.numIndices == 0 &&
      zeroInfo.numFields == 0 && succInfo.numFields == 1 do return none
  let type := mkConst family
  let zero := mkConst zeroName
  let succ := mkConst succName
  let compute := mkApp2 (.const fn ls)
  let historyType (x : Expr) : MetaM Expr := mkAppM ``PProd #[mkApp motive x, mkApp below x]
  let subtractType ← withLocalDeclD `x type fun x => do
    withLocalDeclD `y type fun y => do
      unless ← withTransparency .all (do
        return (← isDefEq (compute zero y) zero) &&
          (← isDefEq (compute (mkApp succ x) zero) (mkApp succ x)) &&
          (← isDefEq (compute (mkApp succ x) (mkApp succ y)) (compute x y))) do
        return none
      let result ← mkForallFVars #[y] (← historyType (compute x y))
      let result ← mkArrow (← historyType x) result
      return some (← mkLambdaFVars #[x] result, ← getLevel result)
  let some (subtractMotive, level) := subtractType | return none
  let base ← withLocalDeclD `entry (← historyType zero) fun e =>
    withLocalDeclD `y type fun y => mkLambdaFVars #[e, y] e
  let step ← withLocalDeclD `pred type fun pred => do
    withLocalDeclD `ih (mkApp subtractMotive pred) fun ih => do
      let n := mkApp succ pred
      withLocalDeclD `entry (← historyType n) fun e => do
        withLocalDeclD `y type fun y => do
          let p ← withLocalDeclD `j type fun j => do
            mkLambdaFVars #[j] (← historyType (compute n j))
          let smaller ← mkPProdSndM e
          let next ← withLocalDeclD `j type fun j =>
            mkLambdaFVars #[j] (mkApp2 ih smaller j)
          let result := mkAppN (mkConst (mkCasesOnName family) [level]) #[p, y, e, next]
          mkLambdaFVars #[pred, ih, e, y] result
  return some (mkAppN (mkConst (mkRecName family) [level])
    #[subtractMotive, base, step, left, seed, right])

end Rsx.FromDedukti.CoqE1.Fix
