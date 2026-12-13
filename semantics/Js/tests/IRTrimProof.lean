import EsmetaIR.Proofs.Trim
import Lean

open EsmetaIR

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (operand : Expr) (starting : Bool),
    evalExpr program (fuel + 1) state (.trim operand starting) =
      (evalExpr program fuel state operand).bind (fun
        | (.str text, next) =>
          let chars := text.toList
          let kept := if starting then chars.dropWhile strNumericWhiteSpace
            else (chars.reverse.dropWhile strNumericWhiteSpace).reverse
          .ok (.str (String.mk kept), next)
        | (.strUtf16 units, next) =>
          let whitespace := fun (unit : UInt16) => strNumericWhiteSpaceCode unit.toNat
          let kept := if starting then units.dropWhile whitespace
            else (units.reverse.dropWhile whitespace).reverse
          .ok (Value.ofUtf16String kept, next)
        | _ => .error (.typeMismatch "ETrim expects String")) :=
  Proofs.evalETrim

run_cmd Lean.Elab.Command.liftCoreM do
  let name := ``Proofs.evalETrim
  let some (.thmInfo _) := (← Lean.getEnv).find? name
    | throwError "expected a theorem for expr.ETrim"
  let axioms ← Lean.collectAxioms name
  unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
    throwError "{name} uses an unapproved axiom: {axioms}"
  Lean.logInfo m!"R15 PROOF expr.ETrim {name}"

def main : IO Unit := do
  let spaces := String.mk (([9, 10, 11, 12, 13, 32, 0xa0, 0x1680]
    ++ List.range' 0x2000 11 ++ [0x2028, 0x2029, 0x202f, 0x205f, 0x3000, 0xfeff]).map Char.ofNat)
  let untouched := String.mk ([0x85, 0x180e, 0x200b, 0x200c, 0x200d, 0x2060].map Char.ofNat)
  let nel := String.singleton (Char.ofNat 0x85)
  let inputs := ["", spaces, spaces ++ "😀" ++ spaces, untouched, " x y ",
    spaces ++ untouched ++ spaces, nel ++ spaces ++ nel]
  let vectors := inputs ++ (spaces.toList ++ untouched.toList).map String.singleton
  for (index, value) in vectors.enum do
    for starting in [true, false] do
      let .ok (.str trimmed, _) := evalExpr Program.empty 2 IrState.empty (.trim (.str value) starting)
        | throw (IO.userError "expected an ETrim string result")
      let encoded := String.intercalate "," (trimmed.toList.map (toString ∘ Char.toNat))
      IO.println s!"ETrim\t{index}\t{starting}\t{encoded}"
  match evalExpr (error := EvalError) Program.empty 2 IrState.empty (.trim .null true) with
  | .error (.typeMismatch "ETrim expects String") => IO.println "ETrim\tno-string"
  | _ => throw (IO.userError "expected an ETrim type fault")
