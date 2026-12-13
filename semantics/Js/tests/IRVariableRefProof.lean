import EsmetaIR.Proofs.VariableRef
import Lean

open EsmetaIR

example (program : Program) (fuel : Nat) (state : IrState) (name : String) :
    evalRef program (fuel + 1) state (.var (.name name)) =
      match lookupBy state.locals name with
      | some value => .ok (value, state)
      | none => .error (.unknownVariable name) :=
  Proofs.evalNameRef program fuel state name

example (program : Program) (fuel : Nat) (state : IrState) (index : Nat) :
    evalRef program (fuel + 1) state (.var (.temp index)) =
      match lookupBy state.locals ("%" ++ toString index) with
      | some value => .ok (value, state)
      | none => .error (.unknownVariable ("%" ++ toString index)) :=
  Proofs.evalTempRef program fuel state index

example (program : Program) (fuel : Nat) (state : IrState) (name : String) :
    evalRef program (fuel + 1) state (.var (.global name)) =
      if program.rejectAmbientGlobals then .error (.unsupportedConstructor "retained.missing-global-state")
      else match lookupBy state.globals name with
        | some value => .ok (value, state)
        | none => .error (.unknownVariable name) :=
  Proofs.evalGlobalRef program fuel state name

example (program : Program) (state : IrState) (reference : Var) :
    evalRef program 0 state (.var reference) = .error .fuelExhausted := by
  rw [evalRef] <;> rfl

example (program : Program) (state : IrState) (base : Ref) (key : Expr) :
    evalRef program 0 state (.field base key) = .error .fuelExhausted := by
  rw [evalRef] <;> rfl

example (program : Program) (state : IrState) (reference : Ref) :
    evalExpr program 0 state (.ref reference) = .error .fuelExhausted := by
  rw [evalExpr] <;> rfl

run_cmd Lean.Elab.Command.liftCoreM do
  for (constructor, name) in [("ref.Name", ``Proofs.evalNameRef), ("ref.Temp", ``Proofs.evalTempRef),
      ("ref.Global", ``Proofs.evalGlobalRef), ("ref.Field", ``Proofs.evalFieldRef),
      ("expr.ERef", ``Proofs.evalERef)] do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "expected a theorem for {constructor}"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
    Lean.logInfo m!"R15 PROOF {constructor} {name}"

def checkVariable (state : IrState) (kind : String) (reference : Var) (expected : String) : IO Unit := do
  let .ok (.str actual, next) := evalRef (error := EvalError) Program.empty 1 state (.var reference)
    | throw (IO.userError s!"{kind} did not read the stored string")
  unless actual == expected && next.nextAddr == state.nextAddr && next.returnValue.isNone &&
      next.locals.length == state.locals.length && next.globals.length == state.globals.length do
    throw (IO.userError s!"{kind} read the wrong slot or changed state")
  IO.println s!"{kind}\tpresent\t{actual}"

def checkMissing (state : IrState) (kind : String) (reference : Var) (expected : String) : IO Unit := do
  let .error (.unknownVariable actual) := evalRef (error := EvalError) Program.empty 1 state (.var reference)
    | throw (IO.userError s!"{kind} resolved a missing reference")
  unless actual == expected do
    throw (IO.userError s!"{kind} reported the wrong missing slot")
  IO.println s!"{kind}\tmissing\tunknown-variable"

def checkFields (kind : String) (evaluate : IrState → Ref → EvalResult) : IO Unit := do
  let (listAddr, state) := IrState.empty.alloc (.list [.str "left", .str "right"])
  let (outerAddr, state) := state.alloc (.list [listAddr])
  let state := state.defineLocal "target" listAddr |>.defineLocal "outer" outerAddr
  let target := Ref.var (.name "target")
  let missing := Ref.var (.name "missing")
  let nested := Ref.field (.var (.name "outer")) (.sizeOf (.list []))
  let fault := Expr.yet "field-key"
  let witnesses := [
    ("present", Ref.field target (.math 1)),
    ("effects", Ref.field nested (.sizeOf (.list [.str "key"]))),
    ("base-fault", Ref.field missing fault),
    ("key-fault", Ref.field target fault),
    ("absent", Ref.field target (.math 2))]
  for (label, field) in witnesses do
    let (result, allocated) ← match evaluate state field with
      | .ok (.str "right", next) =>
        let added := next.nextAddr - state.nextAddr
        if label == "effects" then
          match next.lookupHeap state.nextAddr, next.lookupHeap (state.nextAddr + 1) with
          | some (.list []), some (.list [.str "key"]) => pure ()
          | _, _ => throw (IO.userError "Field operand allocations differ")
        pure ("right", added)
      | .error (.unknownVariable "missing") => pure ("unknown-variable", 0)
      | .error (.unsupportedConstructor "EYet:field-key") => pure ("EYet:field-key", 0)
      | .error .invalidField => pure ("invalid-field", 0)
      | _ => throw (IO.userError s!"unexpected Field result for {label}")
    IO.println s!"{kind}\t{label}\t{result}\t{allocated}"

def main : IO Unit := do
  let state := IrState.empty
    |>.defineLocal "shared" (.str "local")
    |>.assignGlobal "shared" (.str "global")
    |>.assignGlobal "globalOnly" (.str "global")
    |>.defineLocal "localOnly" (.str "local")
    |>.defineLocal "%7" (.str "temporary")
    |>.defineLocal "slot7" (.str "named")
    |>.defineLocal "slot8" (.str "named")
  checkVariable state "Name" (.name "shared") "local"
  checkMissing state "Name" (.name "globalOnly") "globalOnly"
  checkVariable state "Global" (.global "shared") "global"
  checkMissing state "Global" (.global "localOnly") "localOnly"
  checkVariable state "Temp" (.temp 7) "temporary"
  checkMissing state "Temp" (.temp 8) "%8"
  checkFields "Field" (evalRef Program.empty 16)
  checkFields "ERef" (fun state reference => evalExpr Program.empty 17 state (.ref reference))
  match evalRef (error := EvalError) { Program.empty with rejectAmbientGlobals := true } 1 state (.var (.global "shared")) with
  | .error (.unsupportedConstructor "retained.missing-global-state") => pure ()
  | _ => throw (IO.userError "Global read ambient state in a retained replay")
