import EsmetaIR.Proofs.ExprInst
import Lean

open EsmetaIR

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (operand : Expr),
    evalInst program (fuel + 1) state (.expr operand) =
      match evalExpr program fuel state operand with
      | .error fault => .error fault
      | .ok (_, next) => .ok (next, .normal) :=
  Proofs.evalIExpr

example (program : Program) (state : IrState) (operand : Expr) :
    evalInst program 0 state (.expr operand) = .error .fuelExhausted := by
  rw [evalInst]

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (name : String) (operand : Expr),
    evalInst program (fuel + 1) state (.let_ name operand) =
      match evalExpr program fuel state operand with
      | .error fault => .error fault
      | .ok (value, next) =>
        .ok ({ next with locals := insertBy next.locals name value }, .normal) :=
  Proofs.evalILet

example (program : Program) (state : IrState) (name : String) (operand : Expr) :
    evalInst program 0 state (.let_ name operand) = .error .fuelExhausted := by
  rw [evalInst]

example : ∀ (program : Program) (fuel : Nat) (state : IrState),
    evalInst program (fuel + 1) state .nop = .ok (state, .normal) :=
  Proofs.evalINop

example (program : Program) (state : IrState) :
    evalInst program 0 state .nop = .error .fuelExhausted := by
  rw [evalInst]

example : ∀ (program : Program) (fuel : Nat) (state : IrState) (operand : Expr),
    evalInst program (fuel + 1) state (.return_ operand) =
      match evalExpr program fuel state operand with
      | .error fault => .error fault
      | .ok (value, next) => .ok ({ next with returnValue := some value }, .returned) :=
  Proofs.evalIReturn

example (program : Program) (state : IrState) (operand : Expr) :
    evalInst program 0 state (.return_ operand) = .error .fuelExhausted := by
  rw [evalInst]

example (program : Program) (fuel : Nat) (state : IrState) (cond : Expr)
    (thenInst elseInst : Inst) (abrupt : Bool) :
    evalInst program (fuel + 1) state (.if_ cond thenInst elseInst abrupt) =
      match evalExpr program fuel state cond with
      | .error fault => .error fault
      | .ok (.bool true, next) => evalInst program fuel next thenInst
      | .ok (.bool false, next) => evalInst program fuel next elseInst
      | .ok (_, _) => .error (.typeMismatch "IIf condition is not Boolean") :=
  Proofs.evalIIf program fuel state cond thenInst elseInst abrupt

example (program : Program) (state : IrState) (cond : Expr) (thenInst elseInst : Inst) (abrupt : Bool) :
    evalInst program 0 state (.if_ cond thenInst elseInst abrupt) = .error .fuelExhausted := by
  rw [evalInst]

example (program : Program) (fuel : Nat) (state : IrState) (cond : Expr) (body : Inst) :
    evalInst program (fuel + 1) state (.while_ cond body) =
      match evalExpr program fuel state cond with
      | .error fault => .error fault
      | .ok (.bool false, next) => .ok (next, .normal)
      | .ok (.bool true, next) =>
        match evalInst program fuel next body with
        | .error fault => .error fault
        | .ok (afterBody, .returned) => .ok (afterBody, .returned)
        | .ok (afterBody, .normal) => evalInst program fuel afterBody (.while_ cond body)
      | .ok (_, _) => .error (.typeMismatch "IWhile condition is not Boolean") :=
  Proofs.evalIWhile program fuel state cond body

example (program : Program) (state : IrState) (cond : Expr) (body : Inst) :
    evalInst program 0 state (.while_ cond body) = .error .fuelExhausted := by
  rw [evalInst]

example (program : Program) (fuel : Nat) (state : IrState) (instructions : List Inst) :
    evalInst program (fuel + 1) state (.seq instructions) =
      match fuel, instructions with
      | 0, _ => .error .fuelExhausted
      | _ + 1, [] => .ok (state, .normal)
      | stepFuel + 1, first :: rest =>
        match evalInst program stepFuel state first with
        | .error fault => .error fault
        | .ok (next, .returned) => .ok (next, .returned)
        | .ok (next, .normal) => evalInstList program stepFuel next rest :=
  Proofs.evalISeq program fuel state instructions

example (program : Program) (state : IrState) (instructions : List Inst) :
    evalInst program 0 state (.seq instructions) = .error .fuelExhausted := by
  rw [evalInst]

example (program : Program) (state : IrState) (element target : Expr) (front : Bool) :
    evalInst program 0 state (.push element target front) = .error .fuelExhausted := by
  rw [evalInst]

example (program : Program) (state : IrState) (target : Ref) (operand : Expr) :
    evalInst program 0 state (.assign target operand) = .error .fuelExhausted := by
  rw [evalInst]

example (program : Program) (state : IrState) (owner : Ref) (key : Expr) :
    evalInst program 0 state (.expand owner key) = .error .fuelExhausted := by
  rw [evalInst]

example (program : Program) (state : IrState) (owner : Ref) (key : Expr) :
    evalInst program 0 state (.delete owner key) = .error .fuelExhausted := by
  rw [evalInst]

run_cmd Lean.Elab.Command.liftCoreM do
  for (constructor, name) in [("IExpr", ``Proofs.evalIExpr), ("ILet", ``Proofs.evalILet),
      ("INop", ``Proofs.evalINop), ("IReturn", ``Proofs.evalIReturn), ("IIf", ``Proofs.evalIIf),
      ("IWhile", ``Proofs.evalIWhile), ("ISeq", ``Proofs.evalISeq), ("IPush", ``Proofs.evalIPush),
      ("IPop", ``Proofs.evalIPop), ("IAssign", ``Proofs.evalIAssign), ("IExpand", ``Proofs.evalIExpand),
      ("IDelete", ``Proofs.evalIDelete)] do
    let some (.thmInfo _) := (← Lean.getEnv).find? name
      | throwError "expected a theorem for inst.{constructor}"
    let axioms ← Lean.collectAxioms name
    unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
      throwError "{name} uses an unapproved axiom: {axioms}"
    Lean.logInfo m!"R15 PROOF inst.{constructor} {name}"

def expressionCases : IO Unit := do
  let state := { IrState.empty with
    heap := dynamicHeapOf [(0, .list [.str "seed"])]
    nextAddr := 1
    returnValue := some (.str "saved") }
  let .ok (afterScalar, .normal) := evalInst Program.empty 24 state (.expr (.str "discard"))
    | throw (IO.userError "IExpr did not finish normally for a scalar")
  let some (.list [.str "seed"]) := afterScalar.lookupHeap 0
    | throw (IO.userError "IExpr changed the seed cell")
  unless afterScalar.nextAddr == state.nextAddr && afterScalar.returnValue.any (scalarValueEq (.str "saved")) do
    throw (IO.userError "IExpr changed the scalar instruction state")
  IO.println "IExpr\tscalar\t0"

  let operand := Expr.list [.list [.str "left"], .list [.str "right"]]
  let .ok (afterLists, .normal) := evalInst Program.empty 24 state (.expr operand)
    | throw (IO.userError "IExpr did not finish normally for a nested list")
  let some (.list [.str "left"]) := afterLists.lookupHeap 1
    | throw (IO.userError "IExpr lost the first operand allocation")
  let some (.list [.str "right"]) := afterLists.lookupHeap 2
    | throw (IO.userError "IExpr lost the second operand allocation")
  let some (.list [.addr 1, .addr 2]) := afterLists.lookupHeap 3
    | throw (IO.userError "IExpr lost the returned allocation")
  unless afterLists.nextAddr == state.nextAddr + 3 && afterLists.returnValue.any (scalarValueEq (.str "saved")) do
    throw (IO.userError "IExpr changed the allocation count or return slot")
  IO.println "IExpr\tnested\t3"

  let failure := Expr.list [.yet "expression instruction fault", .yet "suffix evaluated"]
  match evalInst Program.empty 24 state (.expr failure) with
  | .error (.unsupportedConstructor "EYet:expression instruction fault") =>
    IO.println "IExpr\tfault\texpression instruction fault"
  | _ => throw (IO.userError "IExpr did not propagate the first operand fault")

def letCases : IO Unit := do
  let state := { IrState.empty with
    globals := [("target", .str "global")]
    locals := [("other", .str "neighbor")]
    returnValue := some (.str "saved") }
  let .ok (defined, .normal) := evalInst Program.empty 24 state (.let_ "target" (.str "original"))
    | throw (IO.userError "ILet did not define a local")
  let some (.str "original") := defined.lookupLocal "target"
    | throw (IO.userError "ILet defined the wrong value")
  unless defined.locals.length == 2 && defined.nextAddr == 0 do
    throw (IO.userError "ILet changed cardinality or allocated for a scalar")
  IO.println "ILet\tdefine\toriginal"

  let value := Expr.list [.ref (.var (.name "target")), .str "later"]
  let .ok (replaced, .normal) := evalInst Program.empty 24 defined (.let_ "target" value)
    | throw (IO.userError "ILet did not replace a local")
  let some (.addr address) := replaced.lookupLocal "target"
    | throw (IO.userError "ILet lost the new address")
  let some (.list [.str "original", .str "later"]) := replaced.lookupHeap address
    | throw (IO.userError "ILet lost an allocation or read the binding after replacement")
  let some (.str "neighbor") := replaced.lookupLocal "other"
    | throw (IO.userError "ILet changed a distinct binding")
  let some (.str "global") := replaced.lookupGlobal "target"
    | throw (IO.userError "ILet changed the same-named global")
  unless replaced.locals.length == 2 && address == 0 && replaced.nextAddr == 1 &&
      replaced.returnValue.any (scalarValueEq (.str "saved")) do
    throw (IO.userError "ILet changed the allocation count or return slot")
  IO.println "ILet\treplace\toriginal,later"

  match evalInst Program.empty 24 replaced (.let_ "target" (.yet "let operand fault")) with
  | .error (.unsupportedConstructor "EYet:let operand fault") =>
    IO.println "ILet\tfault\tlet operand fault"
  | _ => throw (IO.userError "ILet did not propagate the operand fault")

def nopCases : IO Unit := do
  let .ok (empty, .normal) := evalInst Program.empty 1 IrState.empty .nop
    | throw (IO.userError "INop did not finish normally")
  unless empty.locals.isEmpty && empty.nextAddr == 0 && empty.returnValue.isNone do
    throw (IO.userError "INop changed the empty state")
  IO.println "INop\tempty\t0"

  let state := { IrState.empty with
    locals := [("nopLocal", .str "local")]
    globals := [("NOP_GLOBAL", .str "global")]
    heap := dynamicHeapOf [(0, .list [.str "heap"])]
    nextAddr := 1
    stdout := ["earlier"]
    returnValue := some (.str "saved") }
  let .ok (after, .normal) := evalInst Program.empty 1 state .nop
    | throw (IO.userError "INop did not finish normally from the seeded state")
  let some (.list [.str "heap"]) := after.lookupHeap 0
    | throw (IO.userError "INop changed the seeded heap")
  let some (.str "local") := after.lookupLocal "nopLocal"
    | throw (IO.userError "INop changed the seeded local")
  let some (.str "global") := after.lookupGlobal "NOP_GLOBAL"
    | throw (IO.userError "INop changed the seeded global")
  unless after.nextAddr == 1 && after.stdout == [("earlier" : IrText)] &&
      after.returnValue.any (scalarValueEq (.str "saved")) do
    throw (IO.userError "INop changed the seeded counters or return slot")
  IO.println "INop\tseeded\t1"

def returnCases : IO Unit := do
  let state := { IrState.empty with
    locals := [("input", .str "returned")]
    returnValue := some (.str "old") }
  let .ok (scalar, .returned) :=
    evalInst Program.empty 24 state (.return_ (.ref (.var (.name "input"))))
    | throw (IO.userError "IReturn did not finish with return control")
  unless scalar.returnValue.any (scalarValueEq (.str "returned")) && scalar.nextAddr == 0 do
    throw (IO.userError "IReturn did not replace the return slot with the scalar")
  IO.println "IReturn\tscalar\treturned"

  let operand := Expr.list [.list [.str "nested"]]
  let .ok (allocated, .returned) := evalInst Program.empty 24 scalar (.return_ operand)
    | throw (IO.userError "IReturn did not return its allocation")
  let some (.addr address) := allocated.returnValue
    | throw (IO.userError "IReturn lost the allocated address")
  let some (.list [.addr 0]) := allocated.lookupHeap address
    | throw (IO.userError "IReturn lost the outer allocation")
  let some (.list [.str "nested"]) := allocated.lookupHeap 0
    | throw (IO.userError "IReturn lost the inner allocation")
  unless address == 1 && allocated.nextAddr == 2 do
    throw (IO.userError "IReturn changed the allocation count")
  IO.println "IReturn\tallocate\t2"

  match evalInst Program.empty 24 allocated (.return_ (.yet "return operand fault")) with
  | .error (.unsupportedConstructor "EYet:return operand fault") =>
    IO.println "IReturn\tfault\treturn operand fault"
  | _ => throw (IO.userError "IReturn did not propagate its operand fault")

  let .ok (finished, .returned) :=
    evalInstList Program.empty 24 state [.return_ (.str "first"), .return_ (.str "suffix")]
    | throw (IO.userError "IReturn did not end the instruction list")
  unless finished.returnValue.any (scalarValueEq (.str "first")) do
    throw (IO.userError "IReturn evaluated the unreachable suffix")
  IO.println "IReturn\tsuffix\tfirst"

def ifCases : IO Unit := do
  let condition := Expr.contains (.list [.str "condition"]) (.str "condition")
  let unreachable := Inst.expr (.yet "unselected branch")
  let selected := Inst.if_ condition (.return_ (.str "then")) unreachable false
  let .ok (returned, .returned) := evalInstList Program.empty 24 IrState.empty
      [selected, .expr (.yet "unreachable suffix")]
    | throw (IO.userError "IIf did not return from the true branch")
  let some (.list [.str "condition"]) := returned.lookupHeap 0
    | throw (IO.userError "IIf lost the condition allocation")
  unless returned.nextAddr == 1 && returned.returnValue.any (scalarValueEq (.str "then")) do
    throw (IO.userError "IIf changed the condition allocation count or return value")
  IO.println "IIf\ttrue\tthen:1"

  let selected := Inst.if_ (.bool false) unreachable (.let_ "choice" (.str "else")) false
  let .ok (continued, .returned) := evalInstList Program.empty 24 IrState.empty
      [selected, .return_ (.ref (.var (.name "choice")))]
    | throw (IO.userError "IIf did not continue after the false branch")
  unless continued.nextAddr == 0 && continued.returnValue.any (scalarValueEq (.str "else")) do
    throw (IO.userError "IIf lost the binding from the false branch")
  IO.println "IIf\tfalse\telse:0"

  match evalInst Program.empty 24 IrState.empty (.if_ (.str "condition") unreachable unreachable false) with
  | .error (.typeMismatch "IIf condition is not Boolean") => IO.println "IIf\tnon-boolean\tno-boolean"
  | _ => throw (IO.userError "IIf did not reject a non-Boolean condition")

  let fault := Inst.expr (.yet "selected branch fault")
  match evalInst Program.empty 24 IrState.empty (.if_ (.yet "condition fault") unreachable fault false) with
  | .error (.unsupportedConstructor "EYet:condition fault") => IO.println "IIf\tcondition-fault\tcondition fault"
  | _ => throw (IO.userError "IIf did not propagate the condition fault")

  match evalInst Program.empty 24 IrState.empty (.if_ (.bool false) unreachable fault false) with
  | .error (.unsupportedConstructor "EYet:selected branch fault") =>
    IO.println "IIf\tbranch-fault\tselected branch fault"
  | _ => throw (IO.userError "IIf did not propagate the selected branch fault")

def whileCases : IO Unit := do
  let condition := Expr.contains (.list [.bool false]) (.bool true)
  let fault := Inst.expr (.yet "loop body fault")
  let .ok (skipped, .normal) := evalInst Program.empty 24 IrState.empty (.while_ condition fault)
    | throw (IO.userError "IWhile did not skip the body after a false condition")
  let some (.list [.bool false]) := skipped.lookupHeap 0
    | throw (IO.userError "IWhile lost the false condition allocation")
  unless skipped.nextAddr == 1 && skipped.returnValue.isNone do
    throw (IO.userError "IWhile changed the allocation count or return slot")
  IO.println "IWhile\tskip\t1"

  let running := Expr.ref (.var (.name "running"))
  let condition := Expr.contains (.list [running]) (.bool true)
  let .ok (continued, .returned) := evalInstList Program.empty 24 IrState.empty
      [.let_ "running" (.bool true),
       .while_ condition (.let_ "running" (.bool false)), .return_ running]
    | throw (IO.userError "IWhile did not continue after reevaluating the condition")
  let (some (.list [.bool true]), some (.list [.bool false])) :=
      (continued.lookupHeap 0, continued.lookupHeap 1)
    | throw (IO.userError "IWhile did not preserve both condition allocations")
  unless continued.nextAddr == 2 && continued.returnValue.any (scalarValueEq (.bool false)) do
    throw (IO.userError "IWhile did not carry the body state into its second condition")
  IO.println "IWhile\trecheck\tfalse:2"

  let condition := Expr.contains (.list [.bool true]) (.bool true)
  let .ok (returned, .returned) := evalInstList Program.empty 24 IrState.empty
      [.while_ condition (.return_ (.str "done")), fault]
    | throw (IO.userError "IWhile did not stop on return control from the body")
  unless returned.nextAddr == 1 && returned.returnValue.any (scalarValueEq (.str "done")) do
    throw (IO.userError "IWhile evaluated the condition again or lost the return value")
  IO.println "IWhile\treturn\tdone:1"

  match evalInst Program.empty 24 IrState.empty (.while_ (.str "condition") fault) with
  | .error (.typeMismatch "IWhile condition is not Boolean") => IO.println "IWhile\tnon-boolean\tno-boolean"
  | _ => throw (IO.userError "IWhile did not reject a non-Boolean condition")

  match evalInst Program.empty 24 IrState.empty (.while_ (.yet "loop condition fault") fault) with
  | .error (.unsupportedConstructor "EYet:loop condition fault") =>
    IO.println "IWhile\tcondition-fault\tloop condition fault"
  | _ => throw (IO.userError "IWhile did not propagate the condition fault")

  match evalInst Program.empty 24 IrState.empty (.while_ (.bool true) fault) with
  | .error (.unsupportedConstructor "EYet:loop body fault") => IO.println "IWhile\tbody-fault\tloop body fault"
  | _ => throw (IO.userError "IWhile did not propagate the body fault")

def sequenceCases : IO Unit := do
  let initial := IrState.empty.defineLocal "marker" (.str "unchanged")
  let .ok (empty, .normal) := evalInst Program.empty 24 initial (.seq [])
    | throw (IO.userError "ISeq did not leave the empty sequence normally")
  unless empty.nextAddr == 0 && empty.returnValue.isNone &&
      (lookupBy empty.locals "marker").any (scalarValueEq (.str "unchanged")) do
    throw (IO.userError "ISeq changed the state of an empty sequence")
  IO.println "ISeq\tempty\tunchanged"

  let prefixRef := Expr.ref (.var (.name "prefix"))
  let result := Expr.ref (.var (.name "result"))
  let ordered := Inst.seq [.let_ "prefix" (.list [.str "seed"]),
    .seq [.let_ "result" (.list [prefixRef, .str "last"])], .return_ result]
  let .ok (state, .returned) := evalInst Program.empty 24 IrState.empty ordered
    | throw (IO.userError "ISeq failed to carry a definition into a nested sequence")
  let (some (.list [.str "seed"]), some (.list [.addr 0, .str "last"])) :=
      (state.lookupHeap 0, state.lookupHeap 1)
    | throw (IO.userError "ISeq changed the order or contents of allocated lists")
  unless state.nextAddr == 2 && state.returnValue.any (scalarValueEq (.addr 1)) do
    throw (IO.userError "ISeq lost the returned address")
  IO.println "ISeq\tordered\t2"

  let suffix := Inst.expr (.yet "sequence suffix")
  let returned := Inst.seq [.seq [.return_ (.str "first"), suffix], suffix]
  let .ok (state, .returned) := evalInst Program.empty 24 IrState.empty returned
    | throw (IO.userError "ISeq visited an unreachable suffix")
  unless state.returnValue.any (scalarValueEq (.str "first")) do
    throw (IO.userError "ISeq lost the return from a nested sequence")
  IO.println "ISeq\treturn\tfirst"

  let fault := Inst.seq [.let_ "prefix" (.list [.str "seed"]),
    .expr (.yet "sequence first fault"), suffix]
  match evalInst Program.empty 24 IrState.empty fault with
  | .error (.unsupportedConstructor "EYet:sequence first fault") =>
    IO.println "ISeq\tfault\tsequence first fault"
  | _ => throw (IO.userError "ISeq did not stop at the first fault")

def pushCases : IO Unit := do
  let target := Expr.ref (.var (.name "target"))
  let initial := { IrState.empty with
    heap := dynamicHeapOf [(0, .list [.str "left", .str "right"])]
    locals := [("target", .addr 0)]
    nextAddr := 1 }
  let .ok (front, .normal) := evalInst Program.empty 24 initial (.push (.str "first") target true)
    | throw (IO.userError "IPush front failed")
  let some (.list [.str "first", .str "left", .str "right"]) := front.lookupHeap 0
    | throw (IO.userError "IPush did not prepend")
  unless front.nextAddr == 1 do throw (IO.userError "IPush front allocated")
  IO.println "IPush\tfront\tfirst,left,right"

  let .ok (back, .normal) := evalInst Program.empty 24 initial (.push (.str "last") target false)
    | throw (IO.userError "IPush back failed")
  let some (.list [.str "left", .str "right", .str "last"]) := back.lookupHeap 0
    | throw (IO.userError "IPush did not append")
  unless back.nextAddr == 1 do throw (IO.userError "IPush back allocated")
  IO.println "IPush\tback\tleft,right,last"

  let allocated := Inst.push (.list [.str "element"]) (.list [.str "seed"]) true
  let .ok (state, .normal) := evalInst Program.empty 24 IrState.empty allocated
    | throw (IO.userError "IPush failed for newly allocated operands")
  let (some (.list [.str "element"]), some (.list [.addr 0, .str "seed"])) :=
    (state.lookupHeap 0, state.lookupHeap 1)
    | throw (IO.userError "IPush evaluated operands out of order")
  unless state.nextAddr == 2 do throw (IO.userError "IPush changed operand allocations")
  IO.println "IPush\tallocation-order\t2"

  match evalInst Program.empty 24 initial (.push (.yet "push element fault") (.yet "push target fault") true) with
  | .error (.unsupportedConstructor "EYet:push element fault") => IO.println "IPush\tfault-order\telement"
  | _ => throw (IO.userError "IPush did not propagate the element fault")
  match evalInst Program.empty 24 initial (.push (.str "item") (.str "target") true) with
  | .error (.typeMismatch "IPush expects list address") => IO.println "IPush\tnon-address\trefuse"
  | _ => throw (IO.userError "IPush accepted a non-address target")
  match evalInst Program.empty 24 initial (.push (.str "item") (.record "" []) true) with
  | .error (.typeMismatch "IPush expects list") => IO.println "IPush\tnon-list\trefuse"
  | _ => throw (IO.userError "IPush accepted a non-list target")

private def checkPopReplay : IO Unit := do
  let (.addr address, seeded) := IrState.empty.alloc (.list [.str "left", .str "right"])
    | throw (IO.userError "IPop expected a dynamic address")
  let seeded := seeded.defineLocal "source" (.addr address) |>.defineLocal "popped" (.str "previous")
  let target : Expr := .ref (.var (.name "source"))
  let .ok (front, .normal) := evalInst Program.empty 20 seeded (.pop (.name "popped") target true)
    | throw (IO.userError "IPop front failed")
  unless front.nextAddr == seeded.nextAddr do throw (IO.userError "IPop front allocated")
  let some (.str "left") := front.lookupLocal "popped" | throw (IO.userError "IPop front result differs")
  let some (.list [.str "right"]) := front.lookupAddress (.dynamic address)
    | throw (IO.userError "IPop front list differs")
  IO.println "IPop\tfront-name\tleft\tright"

  let seeded := seeded.defineLocal "%7" (.str "previous")
  let .ok (back, .normal) := evalInst Program.empty 20 seeded (.pop (.temp 7) target false)
    | throw (IO.userError "IPop back failed")
  unless back.nextAddr == seeded.nextAddr do throw (IO.userError "IPop back allocated")
  let some (.str "right") := back.lookupLocal "%7" | throw (IO.userError "IPop back result differs")
  let some (.list [.str "left"]) := back.lookupAddress (.dynamic address)
    | throw (IO.userError "IPop back list differs")
  IO.println "IPop\tback-temp\tright\tleft"

  let pop := fun expr front => evalInst Program.empty 20 IrState.empty (.pop (.name "popped") expr front)
  let .ok (allocated, .normal) := pop (.list [.str "only"]) true
    | throw (IO.userError "IPop newly allocated list failed")
  let some (.str "only") := allocated.lookupLocal "popped" | throw (IO.userError "IPop allocated value differs")
  let some (.list []) := allocated.lookupAddress (.dynamic 0) | throw (IO.userError "IPop allocated list differs")
  unless allocated.nextAddr == 1 do throw (IO.userError "IPop operand allocation differs")
  IO.println "IPop\tallocated\tonly\t1"

  match pop (.list []) false with
  | .error .invalidField => IO.println "IPop\tempty\trefuse"
  | _ => throw (IO.userError "IPop accepted an empty list")
  match pop (.str "invalid target") true with
  | .error (.typeMismatch "IPop expects list address") => IO.println "IPop\tnon-address\trefuse"
  | _ => throw (IO.userError "IPop accepted a non-address target")
  match pop (.record "" []) true with
  | .error (.typeMismatch "IPop expects list") => IO.println "IPop\tnon-list\trefuse"
  | _ => throw (IO.userError "IPop accepted a record target")

def assignmentCases : IO Unit := do
  let initial := { IrState.empty with
    heap := dynamicHeapOf [(0, .list [.str "left", .str "right"])]
    locals := [("x", .str "old"), ("%7", .str "old"), ("target", .addr 0)]
    globals := [("x", .str "old-global")]
    nextAddr := 1 }
  let .ok (localWrite, .normal) := evalInst Program.empty 24 initial (.assign (.var (.name "x")) (.str "new"))
    | throw (IO.userError "IAssign local failed")
  let (some (.str "new"), some (.str "old-global")) := (localWrite.lookupLocal "x", localWrite.lookupGlobal "x")
    |     throw (IO.userError "IAssign changed the wrong local scope")
  IO.println "IAssign\tlocal\tnew"
  let .ok (tempWrite, .normal) := evalInst Program.empty 24 initial (.assign (.var (.temp 7)) (.str "temp"))
    | throw (IO.userError "IAssign temporary failed")
  let some (.str "temp") := tempWrite.lookupLocal "%7" | throw (IO.userError "IAssign changed the wrong temporary")
  IO.println "IAssign\ttemp\ttemp"
  let .ok (globalWrite, .normal) := evalInst Program.empty 24 initial (.assign (.var (.global "x")) (.str "global"))
    | throw (IO.userError "IAssign global failed")
  let (some (.str "global"), some (.str "old")) := (globalWrite.lookupGlobal "x", globalWrite.lookupLocal "x")
    |     throw (IO.userError "IAssign changed the wrong global scope")
  IO.println "IAssign\tglobal\tglobal"

  let target := Ref.var (.name "target")
  let index := Expr.sizeOf (.list [.str "key"])
  let .ok (fieldWrite, .normal) := evalInst Program.empty 24 initial
      (.assign (.field target index) (.list [.str "payload"]))
    | throw (IO.userError "IAssign field failed")
  let (some (.list [.str "left", .addr 2]), some (.list [.str "key"]), some (.list [.str "payload"])) :=
      (fieldWrite.lookupHeap 0, fieldWrite.lookupHeap 1, fieldWrite.lookupHeap 2)
    | throw (IO.userError "IAssign field lost operand effects or changed their order")
  unless fieldWrite.nextAddr == 3 do throw (IO.userError "IAssign field allocated an extra object")
  IO.println "IAssign\tfield-order\t2"

  match evalInst Program.empty 24 initial
      (.assign (.field (.var (.name "missing")) (.yet "field fault")) (.yet "rhs fault")) with
  | .error (.unknownVariable "missing") => IO.println "IAssign\tbase-fault\tmissing"
  | _ => throw (IO.userError "IAssign did not propagate base lookup failure")
  match evalInst Program.empty 24 initial (.assign (.field target (.yet "field fault")) (.yet "rhs fault")) with
  | .error (.unsupportedConstructor "EYet:field fault") => IO.println "IAssign\tfield-fault\tfield"
  | _ => throw (IO.userError "IAssign did not propagate field evaluation failure")
  match evalInst Program.empty 24 initial (.assign (.field (.var (.name "x")) (.str "key")) (.yet "rhs fault")) with
  | .error (.unsupportedConstructor "EYet:rhs fault") => IO.println "IAssign\trhs-fault\trhs"
  | _ => throw (IO.userError "IAssign validated the target before evaluating the RHS")

def expansionCases : IO Unit := do
  let (record, seeded) := IrState.empty.alloc (.record "R" [("x", .str "keep")])
  let (list, seeded) := seeded.alloc (.list [])
  let state := ((seeded.defineLocal "owner" record).defineLocal "list" list).defineLocal "scalar" (.str "text")
  let owner := Ref.var (.name "owner")
  let key := Expr.substring (.str "xy") (.sizeOf (.list [.str "key"])) none
  let .ok (expanded, .normal) := evalInst Program.empty 24 state (.expand owner key)
    | throw (IO.userError "IExpand failed to insert a new field")
  let some (.record "R" fields) := expanded.lookupHeap 0
    | throw (IO.userError "IExpand changed the record type")
  let some .undef := lookupBy fields "y" | throw (IO.userError "IExpand did not initialize the field")
  let some (.str "keep") := lookupBy fields "x" | throw (IO.userError "IExpand replaced another field")
  let some (.list [.str "key"]) := expanded.lookupHeap 2
    | throw (IO.userError "IExpand discarded the field evaluation state")
  unless fields.length == 2 && expanded.nextAddr == state.nextAddr + 1 do
    throw (IO.userError "IExpand changed the record or allocation domain")
  IO.println "IExpand\tnew-with-effects\tundefined\t1"
  let .ok (existing, .normal) := evalInst Program.empty 24 expanded (.expand owner (.str "x"))
    | throw (IO.userError "IExpand failed for an existing field")
  let some (.record "R" fields) := existing.lookupHeap 0
    | throw (IO.userError "IExpand changed the existing record type")
  let some (.str "keep") := lookupBy fields "x" | throw (IO.userError "IExpand clobbered the existing field")
  let some .undef := lookupBy fields "y" | throw (IO.userError "IExpand removed the new field")
  unless fields.length == 2 && existing.nextAddr == expanded.nextAddr do
    throw (IO.userError "IExpand changed the existing record or allocation domain")
  IO.println "IExpand\texisting\tkeep"
  match evalInst Program.empty 24 state (.expand (.var (.name "list")) (.str "x")) with
  | .error .invalidReferenceBase => IO.println "IExpand\trecord-only\trefuse"
  | _ => throw (IO.userError "IExpand accepted a list owner")
  match evalInst Program.empty 24 state (.expand owner (.bool false)) with
  | .error .invalidReferenceBase => IO.println "IExpand\tstring-only\trefuse"
  | _ => throw (IO.userError "IExpand accepted a non-String field")
  match evalInst Program.empty 24 state (.expand (.var (.name "missing")) (.yet "field fault")) with
  | .error (.unknownVariable "missing") => IO.println "IExpand\tbase-first\tmissing"
  | _ => throw (IO.userError "IExpand evaluated the field before the owner")
  match evalInst Program.empty 24 state (.expand (.var (.name "scalar")) (.yet "field fault")) with
  | .error (.unsupportedConstructor "EYet:field fault") => IO.println "IExpand\tfield-before-check\tfield"
  | _ => throw (IO.userError "IExpand validated the owner before evaluating the field")

def deletionCases : IO Unit := do
  let (map, seeded) := IrState.empty.alloc (.map [(.str "x", .str "keep"), (.str "y", .str "remove")])
  let (record, seeded) := seeded.alloc (.record "R" [])
  let state := ((seeded.defineLocal "map" map).defineLocal "record" record).defineLocal "scalar" (.str "text")
  let owner := Ref.var (.name "map")
  let key := Expr.substring (.str "xy") (.sizeOf (.list [.str "key"])) none
  let .ok (deleted, .normal) := evalInst Program.empty 24 state (.delete owner key)
    | throw (IO.userError "IDelete failed to remove a key")
  let some (.map [(.str "x", .str "keep")]) := deleted.lookupHeap 0
    | throw (IO.userError "IDelete changed the map outside the removed key")
  let some (.list [.str "key"]) := deleted.lookupHeap 2
    | throw (IO.userError "IDelete discarded the key evaluation state")
  unless deleted.nextAddr == state.nextAddr + 1 do
    throw (IO.userError "IDelete changed the allocation domain")
  IO.println "IDelete	present-with-effects	keep	1"
  let .ok (absent, .normal) := evalInst Program.empty 24 deleted (.delete owner (.str "y"))
    | throw (IO.userError "IDelete refused a missing key")
  let some (.map [(.str "x", .str "keep")]) := absent.lookupHeap 0
    | throw (IO.userError "IDelete changed the map for a missing key")
  unless absent.nextAddr == deleted.nextAddr do throw (IO.userError "IDelete allocated for a missing key")
  IO.println "IDelete	absent	keep"
  match evalInst Program.empty 24 state (.delete (.var (.name "record")) (.str "y")) with
  | .error .invalidReferenceBase => IO.println "IDelete	map-only	refuse"
  | _ => throw (IO.userError "IDelete accepted a record owner")
  match evalInst Program.empty 24 state (.delete (.var (.name "scalar")) (.str "y")) with
  | .error .invalidReferenceBase => IO.println "IDelete	address-only	refuse"
  | _ => throw (IO.userError "IDelete accepted a non-address owner")
  match evalInst Program.empty 24 state (.delete (.var (.name "missing")) (.yet "key fault")) with
  | .error (.unknownVariable "missing") => IO.println "IDelete	base-first	missing"
  | _ => throw (IO.userError "IDelete evaluated the key before the owner")
  match evalInst Program.empty 24 state (.delete (.var (.name "scalar")) (.yet "key fault")) with
  | .error (.unsupportedConstructor "EYet:key fault") => IO.println "IDelete	key-before-check	key"
  | _ => throw (IO.userError "IDelete validated the owner before evaluating the key")

def main : IO Unit := do
  expressionCases
  letCases
  nopCases
  returnCases
  ifCases
  whileCases
  sequenceCases
  pushCases
  checkPopReplay
  assignmentCases
  expansionCases
  deletionCases
