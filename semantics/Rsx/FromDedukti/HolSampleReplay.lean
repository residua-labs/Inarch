-- provenance: ours (searched: HolRuleWitness.lean, reports/polyproof/dedukti.recipe)
import HolRuleWitness
import HolSample
import HolTheoryProfile

set_option autoImplicit false
set_option maxHeartbeats 0

namespace Dedukti.HolSampleReplay

open Dedukti.HolRuleWitness (CheckedInterpretation)
open Rsx.FromDedukti (Command read)
open Rsx.FromDedukti.HolRewrites
open Rsx.FromDedukti.Layer (Term)

def replayProfile {env : Rsx.ResolvedEnv} (checked : CheckedInterpretation env) : IO Unit := do
  let theory := checked.theory.withoutConstant "choice"
  let rules := checked.hol.el.signature.rules
  let argument := elType (.const "bool")
  let encoded := elType (.app (.app (.const "fun") (.const "bool")) (.const "bool"))
  let explicit := Term.pi argument argument
  let .ok ⟨inferred, ⟨typing⟩⟩ := checkObject theory rules [] (.const "not")
    | throw (IO.userError "HOL not has no simple typing")
  let query (term : Term) : IO (ElQuery theory []) :=
    match checkElTyping theory [] term with
    | some ⟨formed⟩ => pure ⟨term, formed⟩
    | none => throw (IO.userError s!"Ill-formed HOL El query {repr term}")
  let first ← query encoded
  let second ← query explicit
  let mutant ← query (.const "Set")
  let _ := checkedElQueryProfile checked.hol.el.signature checked.hol.el.heads .nil typing
  let model := elQueryModel theory [] inferred
  let firstKey : Term := model.q first
  let secondKey : Term := model.q second
  unless firstKey == secondKey && model.evalRaw first && model.evalRaw second &&
      !model.evalRaw mutant && (model.rho (model.q mutant)).isSome do
    throw (IO.userError "HOL El profile diverged on the conversion pair or accepted the Set query")
  IO.println "HOL_EL_PROFILE subject=not equal_q=1 typed=2/2 typeMismatch=1/1"

def certifySlice {env : Rsx.ResolvedEnv} (checked : CheckedInterpretation env)
    (commands : Array Command) : Except String (Array SliceRow) :=
  replayHolSlice checked.theory 128 (fun wf typed =>
    match checked.certifyHol wf typed with
    | .ok _ => none
    | .error refusal => some refusal) commands

private def replayFile {env : Rsx.ResolvedEnv} (checked : CheckedInterpretation env)
    (path : System.FilePath) : IO Unit := do
  let rows ← match read (← IO.FS.readFile path) >>= certifySlice checked with
    | .ok rows => pure rows
    | .error error => throw (IO.userError s!"{path}: {error}")
  for row in rows do
    IO.println s!"HOL_IMAGE_SAMPLE	{path}	{row.name}	{if row.body then "body" else "premise"}"

private def checkShapeMutant {env : Rsx.ResolvedEnv} (checked : CheckedInterpretation env) :
    IO Unit := do
  let code := Term.app (.lam (.const "Set") (.bvar 0)) (.const "bool")
  let term := elType code
  let .ok ⟨typed⟩ := Rsx.FromDedukti.Layer.Reference.check checked.theory 128 [] term (.sort .type)
    | throw (IO.userError "The HOL shape mutant must be source typable")
  match checked.certifyHol .nil typed with
  | .error ⟨.term, [.arg]⟩ =>
    IO.println "HOL_SHAPE_MUTANT source_typable=1 refused=1 reason=not_hol_shaped site=term path=arg"
  | .error refusal => throw (IO.userError s!"Unexpected HOL shape mutant position {repr refusal}")
  | .ok _ => throw (IO.userError "The HOL shape mutant was admitted")

def run (signature theory : System.FilePath) (slices : List String) : IO Unit := do
  let some ⟨_, checked⟩ ← HolRuleWitness.replay signature (some theory)
    | throw (IO.userError "Missing checked HOL signature")
  replayProfile checked
  checkShapeMutant checked
  for slice in slices do
    replayFile checked slice

#print axioms certifySlice
#print axioms replayProfile

end Dedukti.HolSampleReplay
