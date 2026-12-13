import EsmetaIR.Eval

namespace EsmetaIR

/-- Shared machine state. Contexts are stored by identity so a captured call-stack
frame observes later mutations of the reactivated caller context, matching the
mutable Context objects used by the pinned ESMeta interpreter. -/
structure MachineState where
  globals : List (String × Value)
  heap : Lean.PersistentHashMap Nat Obj
  namedHeap : Lean.PersistentHashMap String Obj
  nextAddr : Nat
  nextAstNode : Nat := 0
  stdout : List IrText
  captureEnvs : CaptureEnvironments
  contEnvs : List (Nat × ContCapture)
  nextContEnv : Nat
  contexts : Lean.PersistentHashMap Nat ExecContext
  nextContext : Nat
  currentContextId : Nat
  callStack : List MachineFrame
  parseReplay : Option (List ParseObservation) := none
  randomReplay : List UInt64 := []

def MachineState.lookupContext (ms : MachineState) (contextId : Nat) : Option ExecContext :=
  ms.contexts.find? contextId

def MachineState.currentContext (ms : MachineState) : Option ExecContext :=
  ms.lookupContext ms.currentContextId

def MachineState.updateContext (ms : MachineState) (contextId : Nat) (ctx : ExecContext) : MachineState :=
  { ms with contexts := ms.contexts.insert contextId ctx }

def MachineState.allocContext (ms : MachineState) (ctx : ExecContext) : Nat × MachineState :=
  let contextId := ms.nextContext
  (contextId, { ms with contexts := ms.contexts.insert contextId ctx, nextContext := contextId + 1 })

def MachineState.toIrState (ms : MachineState) (ctx : ExecContext) : IrState where
  globals := ms.globals
  locals := ctx.locals
  heap := ms.heap
  namedHeap := ms.namedHeap
  nextAddr := ms.nextAddr
  nextAstNode := ms.nextAstNode
  stdout := ms.stdout
  returnValue := ctx.returnValue
  captureEnvs := ms.captureEnvs
  contEnvs := ms.contEnvs
  nextContEnv := ms.nextContEnv
  machineCallStack := ms.callStack
  captureContinuations := true
  parseReplay := ms.parseReplay
  randomReplay := ms.randomReplay

def MachineState.absorb (ms : MachineState) (st : IrState) : MachineState :=
  { ms with
    globals := st.globals
    heap := st.heap
    namedHeap := st.namedHeap
    nextAddr := st.nextAddr
    nextAstNode := st.nextAstNode
    stdout := st.stdout
    captureEnvs := st.captureEnvs
    contEnvs := st.contEnvs
    nextContEnv := st.nextContEnv
    parseReplay := st.parseReplay
    randomReplay := st.randomReplay }

def ExecContext.absorb (ctx : ExecContext) (st : IrState) : ExecContext :=
  { ctx with locals := st.locals, returnValue := st.returnValue }

def MachineState.absorbCurrentContext (ms : MachineState) (st : IrState) : Except EvalError MachineState := do
  match ms.currentContext with
  | none => Except.error (EvalError.infrastructureFailure s!"missing current context {ms.currentContextId}")
  | some ctx => Except.ok ((ms.absorb st).updateContext ms.currentContextId (ctx.absorb st))

def assignVarContext (ctx : ExecContext) : Var -> Value -> ExecContext
  | .name name, value => { ctx with locals := insertBy ctx.locals name value }
  | .global _, _ => ctx
  | .temp index, value => { ctx with locals := insertBy ctx.locals s!"%{index}" value }

def initialContext (func : Func) (captured : List (String × Value)) (argValues : List Value) : Except EvalError ExecContext := do
  requireInternalFunction func
  let paramEntries ← bindParams func.params argValues
  Except.ok {
    func := func
    locals := mergeLocalEntries paramEntries captured
    control := [func.body]
    returnValue := none
  }

def bindParamsCont : List Param -> List Value -> Except EvalError (List (String × Value))
  | [], _ => Except.ok []
  | param :: restParams, [] =>
    if param.optional then bindParamsCont restParams [] else Except.error EvalError.arityMismatch
  | param :: restParams, arg :: restArgs => do
    let tail ← bindParamsCont restParams restArgs
    Except.ok ((param.name, arg) :: tail)

def initialMachineEnv (program : Program) (fname : String) (argValues : List Value) (captured : List (String × Value)) : Except EvalError MachineState := do
  match program.lookupFunc fname with
  | none => Except.error (EvalError.missingFunction fname)
  | some func => do
    let ctx ← initialContext func captured argValues
    let empty : MachineState := {
      globals := []
      heap := {}
      namedHeap := {}
      nextAddr := 0
      stdout := []
      captureEnvs := .empty
      contEnvs := []
      nextContEnv := 0
      contexts := {}
      nextContext := 0
      currentContextId := 0
      callStack := []
    }
    let (contextId, ms) := empty.allocContext ctx
    Except.ok { ms with currentContextId := contextId }

def pushMachineCall (ms : MachineState) (func : Func) (captured : List (String × Value)) (argValues : List Value) (lhs : Var) : Except EvalError MachineState := do
  let callee ← initialContext func captured argValues
  let (calleeId, ms1) := ms.allocContext callee
  Except.ok { ms1 with
    currentContextId := calleeId
    callStack := { contextId := ms.currentContextId, lhs := lhs } :: ms1.callStack }

def cloneFrames (ms : MachineState) : List MachineFrame -> Except EvalError (List MachineFrame × MachineState)
  | [] => Except.ok ([], ms)
  | frame :: rest => do
    match ms.lookupContext frame.contextId with
    | none => Except.error (EvalError.infrastructureFailure s!"missing captured context {frame.contextId}")
    | some ctx => do
      let (newId, ms1) := ms.allocContext ctx
      let (tail, ms2) ← cloneFrames ms1 rest
      Except.ok ({ contextId := newId, lhs := frame.lhs } :: tail, ms2)

def invokeMachineCont (ms : MachineState) (func : Func) (capture : ContCapture) (argValues : List Value) : Except EvalError MachineState := do
  requireInternalFunction func
  let paramEntries ← bindParamsCont func.params argValues
  let callee := {
    func := func
    locals := mergeLocalEntries paramEntries capture.locals
    control := [func.body]
    returnValue := none
  }
  let (copiedStack, ms1) ← cloneFrames ms capture.callStack
  let (calleeId, ms2) := ms1.allocContext callee
  Except.ok { ms2 with currentContextId := calleeId, callStack := copiedStack }

def stepPrimitive (program : Program) (exprFuel : Nat) (ms : MachineState) (ctx : ExecContext) (inst : Inst) (rest : List Inst) : Except EvalError MachineState := do
  let ir := ms.toIrState ctx
  let (st1, flow) ← evalInst program exprFuel ir inst
  let ms1 ← ms.absorbCurrentContext st1
  match ms1.currentContext with
  | none => Except.error (EvalError.infrastructureFailure "current context disappeared")
  | some ctx1 =>
    match flow with
    | .returned => Except.ok (ms1.updateContext ms.currentContextId { ctx1 with control := [] })
    | .normal => Except.ok (ms1.updateContext ms.currentContextId { ctx1 with control := rest })

def stepCallTarget (program : Program) (ms : MachineState) (st2 : IrState) (callable : Value) (argValues : List Value) (lhs : Var) : Except EvalError MachineState := do
  let ms2 ← ms.absorbCurrentContext st2
  match callable with
  | .clo fname captureId =>
    match program.lookupFunc fname with
    | none => Except.error (EvalError.missingFunction fname)
    | some func =>
      match st2.lookupCaptureEnv captureId with
      | none => Except.error (EvalError.infrastructureFailure s!"missing capture environment {captureId}")
      | some captured => pushMachineCall ms2 func captured argValues lhs
  | .cont fname _ captureId =>
    match program.lookupFunc fname with
    | none => Except.error (EvalError.missingFunction fname)
    | some func =>
      match lookupBy st2.contEnvs captureId with
      | none => Except.error (EvalError.infrastructureFailure s!"missing continuation capture {captureId}")
      | some capture => invokeMachineCont ms2 func capture argValues
  | _ => Except.error EvalError.notCallable

def updateCurrentControl (ms : MachineState) (control : List Inst) : MachineState :=
  match ms.currentContext with
  | none => ms
  | some ctx => ms.updateContext ms.currentContextId { ctx with control := control }

def stepMachine (program : Program) (exprFuel : Nat) (ms : MachineState) : Except EvalError (Option MachineState) := do
  match ms.currentContext with
  | none => Except.error (EvalError.infrastructureFailure s!"missing current context {ms.currentContextId}")
  | some ctx =>
    match ctx.control with
    | [] =>
      match ms.callStack with
      | [] => Except.ok none
      | frame :: restStack =>
        match ctx.returnValue with
        | none => Except.error EvalError.missingReturn
        | some result => do
          match ms.lookupContext frame.contextId with
          | none => Except.error (EvalError.infrastructureFailure s!"missing caller context {frame.contextId}")
          | some caller0 =>
            -- The caller context is a mutable object in ESMeta. Its control may
            -- have advanced since the frame was captured; consume the call node
            -- at its current cursor rather than restoring an immutable snapshot.
            let callerAtNext := { caller0 with control := caller0.control.drop 1 }
            match frame.lhs with
            | .global name =>
              Except.ok (some { ms with
                globals := insertBy ms.globals name result
                currentContextId := frame.contextId
                callStack := restStack
                contexts := ms.contexts.insert frame.contextId callerAtNext })
            | _ =>
              let caller := assignVarContext callerAtNext frame.lhs result
              Except.ok (some { ms with
                currentContextId := frame.contextId
                callStack := restStack
                contexts := ms.contexts.insert frame.contextId caller })
    | inst :: rest =>
      match inst with
      | .seq insts => Except.ok (some (updateCurrentControl ms (insts ++ rest)))
      | .if_ cond thenInst elseInst _ => do
        let ir := ms.toIrState ctx
        let (condValue, st1) ← evalExpr program exprFuel ir cond
        let ms1 ← ms.absorbCurrentContext st1
        match condValue with
        | .bool true => Except.ok (some (updateCurrentControl ms1 (thenInst :: rest)))
        | .bool false => Except.ok (some (updateCurrentControl ms1 (elseInst :: rest)))
        | _ => Except.error (EvalError.typeMismatch "IIf condition is not Boolean")
      | .while_ cond body => do
        let ir := ms.toIrState ctx
        let (condValue, st1) ← evalExpr program exprFuel ir cond
        let ms1 ← ms.absorbCurrentContext st1
        match condValue with
        | .bool false => Except.ok (some (updateCurrentControl ms1 rest))
        | .bool true => Except.ok (some (updateCurrentControl ms1 (body :: inst :: rest)))
        | _ => Except.error (EvalError.typeMismatch "IWhile condition is not Boolean")
      | .call lhs fexpr args => do
        let ir := ms.toIrState ctx
        let (callable, st1) ← evalCallable program exprFuel ir fexpr
        let (argValues, st2) ← evalExprList program exprFuel st1 args
        let ms1 ← stepCallTarget program ms st2 callable argValues lhs
        Except.ok (some ms1)
      | .sdoCall lhs baseExpr method args => do
        let ir := ms.toIrState ctx
        let (baseValue, st1) ← evalExpr program exprFuel ir baseExpr
        match baseValue with
        | .ast (.lexical name text _) => do
          let (value, st2) ← evalLexicalSdo program st1 name method text
          let ms1 ← ms.absorbCurrentContext st2
          match ms1.currentContext with
          | none => Except.error (EvalError.infrastructureFailure s!"missing current context {ms1.currentContextId}")
          | some ctx1 =>
            match lhs with
            | .global globalName =>
              Except.ok (some { ms1 with
                globals := insertBy ms1.globals globalName value
                contexts := ms1.contexts.insert ms1.currentContextId { ctx1 with control := rest } })
            | _ =>
              let ctx2 := assignVarContext { ctx1 with control := rest } lhs value
              Except.ok (some (ms1.updateContext ms1.currentContextId ctx2))
        | .ast astValue => do
          let resolved ← resolveSdo program method astValue
          match resolved with
          | none => Except.error EvalError.invalidField
          | some (ast0, func) => do
            let (argValues, st2) ← evalExprList program exprFuel st1 args
            let ms1 ← ms.absorbCurrentContext st2
            let ms2 ← pushMachineCall ms1 func [] ((.ast ast0) :: argValues) lhs
            Except.ok (some ms2)
        | _ => Except.error (EvalError.typeMismatch "ISdoCall expects AST base")
      | _ => do
        let ms1 ← stepPrimitive program exprFuel ms ctx inst rest
        Except.ok (some ms1)

def runMachine (machineFuel exprFuel : Nat) (program : Program) (ms : MachineState) : Except EvalError MachineState :=
  match machineFuel with
  | 0 => Except.error EvalError.fuelExhausted
  | fuel + 1 =>
    match stepMachine program exprFuel ms with
    | .error error => Except.error error
    | .ok none => Except.ok ms
    | .ok (some ms1) => runMachine fuel exprFuel program ms1

def initialMachine (program : Program) (fname : String) (argValues : List Value) : Except EvalError MachineState :=
  initialMachineEnv program fname argValues []

def runMachineFunction (machineFuel exprFuel : Nat) (program : Program) (fname : String) (args : List Value) : Except EvalError MachineState := do
  let ms ← initialMachine program fname args
  runMachine machineFuel exprFuel program ms

end EsmetaIR
