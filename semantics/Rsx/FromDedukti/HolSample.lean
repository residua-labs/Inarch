-- provenance: ours (searched: LayerLower.lean, Reference.lean, proofs/polyproof/HolCone.ml)
import HolShape
import LayerLower
import Reference
import Std.Data.HashMap

set_option autoImplicit false

namespace Rsx.FromDedukti.HolRewrites

open Layer (Context LocalWf)
open Rsx.FromDedukti (Command elaborateLayer)

/-- Expose hol2dk's transparent definitions before checking the frozen layer,
    which has no declaration-level delta rule. The flag keeps ordinary source
    beta redexes in the sample. -/
private def exposeAbbreviations (aliases : Std.HashMap String Layer.Term) :
    Layer.Term → Layer.Term × Bool
  | .const name =>
    match aliases[name]? with
    | some term => (term, true)
    | none => (.const name, false)
  | .app fn arg =>
    let (fn, exposed) := exposeAbbreviations aliases fn
    let arg := (exposeAbbreviations aliases arg).1
    match exposed, fn with
    | true, .lam _ body => (body.instantiate arg, true)
    | _, _ => (.app fn arg, exposed)
  | .lam domain body => (.lam (exposeAbbreviations aliases domain).1
      (exposeAbbreviations aliases body).1, false)
  | .pi domain body => (.pi (exposeAbbreviations aliases domain).1
      (exposeAbbreviations aliases body).1, false)
  | term => (term, false)

/-- Turn references to statements in the slice prefix into open hypotheses.
    Exported binders were already resolved by `elaborateLayer`. -/
private def bindPremises (positions : Std.HashMap String Nat) (size depth : Nat) :
    Layer.Term → Layer.Term
  | .const name => match positions[name]? with
    | some index => .bvar (depth + (size - 1 - index))
    | none => .const name
  | .app fn arg =>
    .app (bindPremises positions size depth fn) (bindPremises positions size depth arg)
  | .lam domain body =>
    .lam (bindPremises positions size depth domain) (bindPremises positions size (depth + 1) body)
  | .pi domain body =>
    .pi (bindPremises positions size depth domain) (bindPremises positions size (depth + 1) body)
  | term => term

structure SliceRow where
  name : String
  body : Bool
  deriving Repr

abbrev SliceInspector (theory : Layer.Theory) :=
  {Γ : Context} → {t A : Layer.Term} → LocalWf theory Γ → Layer.HasTy theory Γ t A → Option ShapeRefusal

private def checkSliceTerm (theory : Layer.Theory) (fuel : Nat) (Γ : Context)
    (term expected : Layer.Term) (name : String) :
    Except String (PLift (Layer.HasTy theory Γ term expected)) :=
  (Layer.Reference.check theory fuel Γ term expected).mapError fun error =>
    s!"{name}: source_typing {repr error}\ncontext={repr Γ} term={repr term} expected={repr expected}"

private def inspectSliceTerm (theory : Layer.Theory) (fuel : Nat) (inspect : SliceInspector theory)
    {Γ : Context} (wf : LocalWf theory Γ) (term expected : Layer.Term) (name : String) :
    Except String (PLift (Layer.HasTy theory Γ term expected)) := do
  let typed ← checkSliceTerm theory fuel Γ term expected name
  if let some refusal := inspect wf typed.down then
    let inferred := (Layer.Reference.infer theory fuel Γ term).map fun result => result.val
    throw s!"{name}: {refusal.reason} {repr refusal}\ncontext={repr Γ} term={repr term} expected={repr expected} inferred={repr inferred}"
  return typed

-- The caller supplies a checked base signature. A declaration with a body
-- is replayed before its statement joins the prefix. A bodyless declaration
-- is an explicit premise of the slice.
def replayHolSlice (theory : Layer.Theory) (fuel : Nat) (inspect : SliceInspector theory)
    (commands : Array Command) : Except String (Array SliceRow) := do
  let mut aliases : Std.HashMap String Layer.Term := {}
  let mut positions : Std.HashMap String Nat := {}
  let mut ctx : {Γ : Context // LocalWf theory Γ} := ⟨[], .nil⟩
  let mut rows := #[]
  for command in commands do
    match command with
    | .decl name isTheorem annotation value =>
      unless (theory.lookup name).isNone && !positions.contains name && !aliases.contains name do
        throw s!"{name}: duplicate_slice_declaration"
      let elaborate := fun syntaxTerm => (elaborateLayer [] syntaxTerm).map fun result =>
        (exposeAbbreviations aliases result).1
      match annotation, value with
      | none, some value =>
        let term ← elaborate value
        unless term.isScoped 0 do throw s!"{name}: open_abbreviation"
        aliases := aliases.insert name term
      | some annotation, value =>
        let current := ctx
        let lower := fun syntaxTerm =>
          (elaborate syntaxTerm).map (bindPremises positions current.val.length 0)
        let A ← lower annotation
        let ⟨formation⟩ ← inspectSliceTerm theory fuel inspect current.property A (.sort .type) (name ++ "/type")
        let body ← value.mapM elaborate
        if let some term := body then
          let t := bindPremises positions current.val.length 0 term
          let _ ← inspectSliceTerm theory fuel inspect current.property t A (name ++ "/body")
        rows := rows.push ⟨name, body.isSome⟩
        match isTheorem, body with
        | false, some term => aliases := aliases.insert name term
        | _, _ =>
          positions := positions.insert name current.val.length
          ctx := ⟨A :: current.val, .cons current.property formation⟩
      | none, none => throw s!"{name}: missing_slice_declaration"
    | .require name => throw s!"{name}: unflattened_slice_module"
    | .rule _ _ _ => throw "unexpected_slice_rewrite"
  return rows

#print axioms replayHolSlice

end Rsx.FromDedukti.HolRewrites
