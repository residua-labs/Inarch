-- provenance: DeduktiRuleShapes.lean and the pinned hol2dk export
import SourceReduction
import LayerLower
import KindShape

set_option autoImplicit false

namespace Rsx.FromDedukti

private structure CheckedTheory where
  theory : Layer.Theory
  exactRules : HolRewrites.Exact theory
  confluent : TheoryProfile.Confluent theory
  signature : SignatureHasShape theory
  sortFree : SortFreeRewrites theory
  grades : HolRewrites.SignatureGrades 0 theory
  closed : HolRewrites.SignatureClosed theory
  definitionCount : Nat

private def verifySubjectReduction (checked : CheckedTheory) : Except String Unit := do
  let fuel := 128
  if ordered : HolRewrites.checkSignatureSorted checked.theory fuel = true then
    let elFun ← HolRewrites.checkRewriteKinding checked.theory fuel .elFun
    let prfImp ← HolRewrites.checkRewriteKinding checked.theory fuel .prfImp
    let prfAll ← HolRewrites.checkRewriteKinding checked.theory fuel .prfAll
    let kinding : (r : HolRewrites.Rewrite) → HolRewrites.RewriteKinding checked.theory r := fun
      | .elFun => elFun
      | .prfImp => prfImp
      | .prfAll => prfAll
    let _preserves : ∀ {Γ : Layer.Context} {t u T : Layer.Term}, Layer.LocalWf checked.theory Γ →
        Layer.Step checked.theory t u → Layer.HasTy checked.theory Γ t T → Layer.HasTy checked.theory Γ u T :=
      fun wf step typed => checked.exactRules.subjectReduction checked.closed
        (HolRewrites.signatureSorted_of_check ordered) checked.signature checked.sortFree kinding wf step typed
    let mutant := Layer.Entry.constant "unknown_type_mutant" (.const "unknown_type") :: checked.theory
    if HolRewrites.checkSignatureSorted mutant fuel then
      throw "dk_hol_unknown_signature_type_accepted"
    return ()
  else
    throw "dk_hol_signature_not_sorted"

private def checkedTheory (text : String) : Except String CheckedTheory := do
  let commands ← read text
  let theory ← elaborateLayerTheory commands
  let definitions := commands.foldl (fun n command => match command with
    | .decl _ _ _ (some _) => n + 1
    | _ => n) 0
  if rules : HolRewrites.check theory = true then
    if signature : checkSignatureShape theory = true then
      if sortFree : checkSortFreeRewrites theory = true then
        let shape : SignatureHasShape theory := signatureHasShape_of_check signature
        if grades : HolRewrites.checkSignatureGrades 0 theory = true then
          if closed : HolRewrites.checkSignatureClosed theory = true then
            let exact := HolRewrites.exact_of_check rules
            return ⟨theory, exact, exact.confluent, shape, sortFreeRewrites_of_check sortFree,
              HolRewrites.signatureGrades_of_check shape grades,
              HolRewrites.signatureClosed_of_check closed, definitions⟩
          else throw "dk_hol_signature_open_declaration"
        else throw "dk_hol_signature_grade_mismatch"
      else throw "dk_hol_rewrite_not_sort_free"
    else throw "dk_hol_signature_shape_mismatch"
  else throw "dk_hol_rewrite_template_mismatch"

def holRewriteShapesMain (args : List String) : IO Unit := do
  let [path] := args | throw (IO.userError "usage: DeduktiHolRewriteShapes <theory_hol.dk>")
  let text ← IO.FS.readFile path
  match checkedTheory text with
  | .ok checked =>
    let rules := checked.theory.countP fun
      | .rewrite _ => true
      | .constant _ _ => false
    let constants := checked.theory.length - rules
    if HolRewrites.checkSignatureClosed (.constant "open_signature_mutant" (.bvar 0) :: checked.theory) then
      throw (IO.userError "dk_hol_open_signature_mutant_accepted")
    match verifySubjectReduction checked with
    | .ok () =>
      IO.println s!"dedukti_hol_source_signature_sorted={constants}/{constants} dedukti_hol_source_rewrite_kinding={rules}/{rules} dedukti_hol_source_subject_reduction=1 dedukti_hol_sorting_mutants=1/1"
    | .error reason => throw (IO.userError reason)
    IO.println s!"dedukti_hol_signature_closed={constants}/{constants} dedukti_hol_open_signature_mutants=1/1"
    IO.println s!"dedukti_hol_signature_grades={constants}/{constants}"
    IO.println s!"dedukti_hol_rewrite_templates={rules} dedukti_hol_source_confluence=1"
    IO.println s!"dedukti_hol_signature_shapes={constants}/{constants} dedukti_hol_sort_free_rewrites={rules}/{rules} dedukti_hol_definitions={checked.definitionCount}"
  | .error reason => throw (IO.userError reason)

end Rsx.FromDedukti

def main (args : List String) : IO Unit := Rsx.FromDedukti.holRewriteShapesMain args
