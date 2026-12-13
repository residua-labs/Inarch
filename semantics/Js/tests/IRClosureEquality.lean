import EsmetaIR.Machine

open EsmetaIR

private def getPrototype : String := "Record[OrdinaryObject].GetPrototypeOf"
private def setPrototype : String := "OrdinarySetPrototypeOf"

private def program : Program :=
  let target (name : String) : Func :=
    ⟨false, .absOp, name, [], .surface "Unknown", .return_ .undef, false⟩
  { Program.empty with funcs := FunctionTable.ofList [target getPrototype, target setPrototype] }

private def compareExprs (label : String) (state : IrState) (left right : Expr) : IO Unit := do
  let comparison := Expr.binary .eq left right
  let .ok (.bool direct, _) := evalExpr program 20 state comparison
    | throw (IO.userError s!"closure comparison did not return Bool for {label}")
  let entry : Func := ⟨true, .absOp, "Probe", [], .surface "Unknown", .return_ comparison, false⟩
  let machineProgram := { program with funcs := FunctionTable.ofList (entry :: program.funcs.entries) }
  let .ok initialized := (initialMachine machineProgram "Probe" []).bind (·.absorbCurrentContext state)
    | throw (IO.userError s!"could not prepare machine comparison for {label}")
  let .ok finished := runMachine 20 20 machineProgram initialized
    | throw (IO.userError s!"machine comparison failed for {label}")
  let some (.bool machine) := finished.currentContext.bind ExecContext.returnValue
    | throw (IO.userError s!"machine comparison did not return Bool for {label}")
  unless direct == machine do
    throw (IO.userError s!"machine and direct equality disagree for {label}")
  IO.println s!"{label}\t{direct}"

private def compareValues (label : String) (state : IrState) (left right : Value) : IO Unit :=
  let bound := state.defineLocal "left" left |>.defineLocal "right" right
  compareExprs label bound (.ref (.var (.name "left"))) (.ref (.var (.name "right")))

def main : IO Unit := do
  let empty : Expr := .clo getPrototype []
  let state := IrState.empty.defineLocal "x" (.str "a") |>.defineLocal "y" (.str "b")
  compareExprs "separate-empty" state empty empty
  compareExprs "different-function" state empty (.clo setPrototype [])
  compareExprs "same-captures" state (.clo getPrototype ["x", "y"]) (.clo getPrototype ["y", "x"])
  let (withX, st) := state.allocCaptureEnv [("x", .str "a")]
  let (otherVal, st) := st.allocCaptureEnv [("x", .str "b")]
  let (otherKey, st) := st.allocCaptureEnv [("y", .str "a")]
  let (noCaptures, st) := st.allocCaptureEnv []
  let first : Value := .clo getPrototype withX
  compareValues "different-value" st first (.clo getPrototype otherVal)
  compareValues "different-key" st first (.clo getPrototype otherKey)
  compareValues "different-size" st (.clo getPrototype noCaptures) first
  let (same, st) := st.allocCaptureEnv [("x", .str "a")]
  let (outerLeft, st) := st.allocCaptureEnv [("x", first)]
  let (outerRight, st) := st.allocCaptureEnv [("x", .clo getPrototype same)]
  let (outerEmpty, st) := st.allocCaptureEnv [("x", .clo getPrototype noCaptures)]
  compareValues "nested-match" st (.clo getPrototype outerLeft) (.clo getPrototype outerRight)
  compareValues "nested-mismatch" st (.clo getPrototype outerLeft) (.clo getPrototype outerEmpty)
  compareExprs "scalar-closure" state (.str "a") empty
  compareExprs "closure-scalar" state empty (.str "a")
  let number (bits : UInt64) := Expr.number (binary64Float bits)
  compareExprs "nan-payload" IrState.empty (number 0x7ff8000000000001) (number 0x7ff8000000000002)
  compareExprs "signed-zero" IrState.empty (number 0x8000000000000000) (number 0)
  compareExprs "nan-and-infinity" IrState.empty (number 0x7ff8000000000001) (number 0x7ff0000000000000)
  compareExprs "equal-infinities" IrState.empty (number 0x7ff0000000000000) (number 0x7ff0000000000000)
  compareExprs "mixed-numeric-types" IrState.empty (number 0) (.math 0)
