import EsmetaIR.Proofs.Refusal
import Lean

open EsmetaIR Lean

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (message : String),
    evalExpr program (fuel + 1) state (.yet message) =
      .error (.unsupportedConstructor ("EYet:" ++ message)) :=
  Proofs.evalEYet

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalEYet
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.EYet"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.EYet {name}"

private def hexByte (byte : UInt8) : List Char :=
  let digits := Nat.toDigits 16 byte.toNat
  if byte < 16 then '0' :: digits else digits

def main (args : List String) : IO Unit := do
  let [path] := args | throw (IO.userError "expected the EYet witness array")
  let input ← IO.FS.readFile ⟨path⟩
  let operands : List String ← IO.ofExcept (Json.parse input >>= fromJson?)
  let marker := Value.str "literal proof input"
  let state := { IrState.empty with
    globals := [("LITERAL_PROOF_GLOBAL", marker)]
    locals := [("literalProofLocal", marker)]
    heap := dynamicHeapOf [(0, .list [marker])]
    nextAddr := 1 }
  for message in operands do
    let .error (.unsupportedConstructor reason) := evalExpr (error := EvalError) Program.empty 1 state (.yet message)
      | throw (IO.userError "expected an EYet refusal")
    let some payload := reason.dropPrefix? "EYet:"
      | throw (IO.userError "unexpected EYet refusal category")
    let encoded := String.mk (payload.toString.toUTF8.data.toList.flatMap hexByte)
    IO.println s!"EYet\tmetalanguage\t{encoded}"
