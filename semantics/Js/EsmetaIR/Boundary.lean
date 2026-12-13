import EsmetaIR.Machine
import EsmetaIR.NumberOracleData

namespace EsmetaIR

inductive BoundaryClass where
  | hostOracle
  | unsupportedConstructor
  | extractionGap
  | infrastructureFault
  | semanticFault

def errorBoundaryClass : EvalError -> BoundaryClass
  | .hostBoundary _ => .hostOracle
  | .numberOracle _ => .hostOracle
  | .unsupportedConstructor _ => .unsupportedConstructor
  | .infrastructureFailure _ => .infrastructureFault
  | _ => .semanticFault

private def parseBinary64 (word : String) : Option UInt64 := do
  let n ← word.toNat?
  if n < 2 ^ 64 then some (UInt64.ofNat n) else none

private def parseJavaNumberReply (stdout : String) (request : List String) : Option UInt64 := do
  let words := stdout.trim.splitOn " "
  if words.dropLast == request then words.getLast?.bind parseBinary64 else none

abbrev ResolveNumberOracle := NumberOracleRequest → IO (Except EvalError UInt64)

/-- Per-case machine step cap for the corpus replay. Pinned ESMeta has no
step bound, so the cap must cover the reference case's own call count; the
base alone is below the pinned TypedArray case, which enters 2,364,499 calls. -/
def corpusMachineFuel (entered : Nat) : Nat := 24000000 + 32 * entered

/-- Number-oracle requests one corpus case may make. Pinned cases such as
`Array.prototype.lastIndexOf` with a 2,574-element length make one request per
canonical numeric index string. -/
def corpusNumberOracleBudget : Nat := 8192

private def requestJavaNumber (java : String) (adapter : System.FilePath)
    (request : NumberOracleRequest) : IO (Except EvalError UInt64) := do
  let args := numberOracleRequestParts request
  let output ← try
    IO.Process.output { cmd := java, args := #["-Xmx32m", adapter.toString] ++ args.toArray }
  catch err => return .error (.infrastructureFailure s!"numeric JVM: {err}")
  if output.exitCode != 0 then
    return .error (.infrastructureFailure s!"numeric JVM exit {output.exitCode}")
  let some bits := parseJavaNumberReply output.stdout args
    | return .error (.infrastructureFailure "numeric JVM response does not match the request")
  return .ok bits

private def requestJavaNumberLine (input output : IO.FS.Handle) : ResolveNumberOracle := fun request => do
  let args := numberOracleRequestParts request
  let line ← try
    input.putStr (String.intercalate " " args ++ "\n")
    input.flush
    output.getLine
  catch err => return .error (.infrastructureFailure s!"numeric JVM: {err}")
  let some bits := parseJavaNumberReply line args
    | return .error (.infrastructureFailure "numeric JVM response does not match the request")
  return .ok bits

/-- Reuse one numeric JVM within a replay. Dropping the stdin handle lets the
adapter finish on EOF, including when the replay throws. -/
def withJavaNumberOracle (java : String) (adapter : System.FilePath)
    (run : ResolveNumberOracle → IO Unit) : IO Unit := do
  let (result, child) ← do
    let server ← IO.Process.spawn {
      cmd := java
      args := #["-Xmx32m", adapter.toString, "--stdin"]
      stdin := .piped
      stdout := .piped }
    let (input, child) ← server.takeStdin
    let result ← try
      pure (.ok (← run (requestJavaNumberLine input child.stdout)))
    catch err => pure (.error err)
    pure (result, child)
  unless (← child.stdout.getLine).isEmpty do
    child.kill
    discard child.wait
    throw (IO.userError "numeric JVM emitted a surplus response")
  let status ← child.wait
  IO.ofExcept result
  unless status == 0 do throw (IO.userError s!"numeric JVM exit {status}")

/-- Resolve bounded numeric requests by replaying pure evaluation with replies,
returning the accumulated oracle receipts for reuse by later evaluations. -/
def runWithNumberOracleAcc (resolve : ResolveNumberOracle)
    (evaluate : Program → Except EvalError α) (remaining : Nat) (program : Program)
    : IO (Except EvalError α × Program) := do
  let result := evaluate program
  match result, remaining with
  | .error (.numberOracle request), remaining + 1 =>
    match ← resolve request with
    | .error error => return (.error error, program)
    | .ok bits =>
      runWithNumberOracleAcc resolve evaluate remaining
        { program with numberOracleResults := (request, bits) :: program.numberOracleResults }
  | _, _ => return (result, program)

private inductive NumberOracleMachineRun where
  | finished (result : Except (EvalError × MachineState) MachineState)
  | request (operand : NumberOracleRequest) (fuel : Nat) (state : MachineState)

private def machineUntilNumberOracle (exprFuel : Nat) (program : Program) :
    Nat → MachineState → NumberOracleMachineRun
  | 0, state => .finished (.error (.fuelExhausted, state))
  | fuel + 1, state =>
    match stepMachine program exprFuel state with
    | .error (.numberOracle request) => .request request (fuel + 1) state
    | .error error@(.unsupportedConstructor _) | .error error@(.invalidCodeUnitLt ..) =>
      -- A failed step has no committed state. It cannot account for pending
      -- observations when matching a terminal reference refusal.
      match state.parseReplay with
      | some (_ :: _) => .finished (.error (.hostBoundary "EParse.unused-observations", state))
      | _ =>
        if state.randomReplay.isEmpty then .finished (.error (error, state))
        else .finished (.error (.hostBoundary "ERandom.unused-observations", state))
    | .error error => .finished (.error (error, state))
    | .ok none => .finished (.ok state)
    | .ok (some next) => machineUntilNumberOracle exprFuel program fuel next

/-- Recorded numeric answers are keyed by the request alone. Machine fuel is
present in this wrapper only to make the independence explicit: changing the
machine budget cannot change the answer retrieved from the recorded table. -/
def recordedNumberOracleAnswerAtFuel (program : Program) (_machineFuel : Nat)
    (request : NumberOracleRequest) : Option UInt64 :=
  List.lookup request program.numberOracleResults

theorem recordedNumberOracleAnswerAtFuel_independent (program : Program)
    (low high : Nat) (request : NumberOracleRequest) :
    recordedNumberOracleAnswerAtFuel program low request =
      recordedNumberOracleAnswerAtFuel program high request := rfl

/-- Machine fuel is a lower bound rather than a semantic input. If the
deterministic numeric-oracle machine core finishes within one budget, every
larger budget follows the same step sequence and finishes with the same state. -/
theorem machineUntilNumberOracle_mono (exprFuel low high : Nat) (program : Program)
    (state result : MachineState) (hle : low ≤ high)
    (h : machineUntilNumberOracle exprFuel program low state = .finished (.ok result)) :
    machineUntilNumberOracle exprFuel program high state = .finished (.ok result) := by
  induction low generalizing high state result with
  | zero =>
      simp [machineUntilNumberOracle] at h
  | succ low ih =>
      cases high with
      | zero => omega
      | succ high =>
          have hle' : low ≤ high := Nat.succ_le_succ_iff.mp hle
          rw [machineUntilNumberOracle] at h
          rw [machineUntilNumberOracle]
          cases step : stepMachine program exprFuel state with
          | error error =>
            rw [step] at h
            cases hp : state.parseReplay with
            | none =>
              cases hr : state.randomReplay <;> cases error <;> simp [hp, hr] at h <;> contradiction
            | some parseRows =>
              cases parseRows with
              | nil =>
                cases hr : state.randomReplay <;> cases error <;> simp [hp, hr] at h <;> contradiction
              | cons =>
                cases error <;> simp [hp] at h <;> contradiction
          | ok next =>
            cases next with
            | none =>
              rw [step] at h
              simp at h
              simpa using h
            | some next =>
              rw [step] at h
              simp at h
              exact ih high next result hle' h

/-- A non-fuel machine error is also monotone in machine fuel. The exclusion
is exactly the cap case: expression/machine fuel exhaustion is not reused as a
cap-free legacy receipt. Other terminal errors are produced before the machine
budget can affect the step sequence, so every larger budget produces the same
terminal error. -/
theorem machineUntilNumberOracle_error_mono (exprFuel low high : Nat) (program : Program)
    (state errorState : MachineState) (error : EvalError)
    (hle : low ≤ high) (hnot : error ≠ .fuelExhausted)
    (h : machineUntilNumberOracle exprFuel program low state = .finished (.error (error, errorState))) :
    machineUntilNumberOracle exprFuel program high state = .finished (.error (error, errorState)) := by
  induction low generalizing high state errorState error with
  | zero =>
      rw [machineUntilNumberOracle] at h
      injection h with hp
      injection hp with hp
      have he : error = .fuelExhausted := (congrArg Prod.fst hp).symm
      exact False.elim (hnot he)
  | succ low ih =>
      cases high with
      | zero => omega
      | succ high =>
          have hle' : low ≤ high := Nat.succ_le_succ_iff.mp hle
          rw [machineUntilNumberOracle] at h
          rw [machineUntilNumberOracle]
          cases step : stepMachine program exprFuel state with
          | error stepError =>
            rw [step] at h
            cases stepError with
            | numberOracle request =>
              simp at h
            | fuelExhausted =>
              injection h with hp
              injection hp with hp
              have he : error = .fuelExhausted := (congrArg Prod.fst hp).symm
              exact False.elim (hnot he)
            | _ =>
              simpa using h
          | ok next =>
            cases next with
            | none =>
              rw [step] at h
              simp at h
            | some next =>
              rw [step] at h
              simp at h
              exact ih high next errorState error hle' hnot h

/-- Machine-fuel monotonicity for every machine-core terminal outcome except
fuel exhaustion. This is the exact cap-free receipt case: success is monotone,
and a terminal semantic/host error reached before any cap is monotone. -/
theorem machineUntilNumberOracle_finished_mono (exprFuel low high : Nat) (program : Program)
    (state : MachineState) (outcome : Except (EvalError × MachineState) MachineState)
    (hle : low ≤ high)
    (hnot : ∀ errorState, outcome ≠ .error (.fuelExhausted, errorState))
    (h : machineUntilNumberOracle exprFuel program low state = .finished outcome) :
    machineUntilNumberOracle exprFuel program high state = .finished outcome := by
  cases outcome with
  | ok result =>
    exact machineUntilNumberOracle_mono exprFuel low high program state result hle h
  | error errorState =>
    obtain ⟨error, failedState⟩ := errorState
    have herr : error ≠ .fuelExhausted := by
      intro fuel
      subst fuel
      exact hnot failedState rfl
    exact machineUntilNumberOracle_error_mono exprFuel low high program state failedState error hle herr h

/-- A fuel-independent numeric oracle is a function of the request alone.
This pure runner is the replay skeleton used by the dynamic IO wrapper: a
request pauses the machine, the answer is prepended to the oracle receipts,
and the machine resumes the same step with the fuel returned by that segment. -/
private def machineWithNumberOracleAnswers (oracle : NumberOracleRequest → UInt64)
    (machineFuel exprFuel : Nat) :
    Nat → Program → MachineState → Except (EvalError × MachineState) MachineState × Program
  | 0, program, state =>
    match machineUntilNumberOracle exprFuel program machineFuel state with
    | .finished result => (result, program)
    | .request request _ resume => (.error (.numberOracle request, resume), program)
  | remaining + 1, program, state =>
    match machineUntilNumberOracle exprFuel program machineFuel state with
    | .finished result => (result, program)
    | .request request fuel resume =>
      let bits := oracle request
      machineWithNumberOracleAnswers oracle fuel exprFuel remaining
        { program with numberOracleResults := (request, bits) :: program.numberOracleResults } resume

/-- If a machine segment reaches a numeric-oracle request within one budget,
every larger budget follows the same steps to that request and resumes from
the same committed state with at least as much remaining machine fuel. -/
theorem machineUntilNumberOracle_request_mono (exprFuel low high : Nat) (program : Program)
    (state resume : MachineState) (request : NumberOracleRequest) (lowFuel : Nat)
    (hle : low ≤ high)
    (h : machineUntilNumberOracle exprFuel program low state = .request request lowFuel resume) :
    ∃ highFuel, lowFuel ≤ highFuel ∧
      machineUntilNumberOracle exprFuel program high state = .request request highFuel resume := by
  induction low generalizing high state resume request lowFuel with
  | zero =>
      simp [machineUntilNumberOracle] at h
  | succ low ih =>
      cases high with
      | zero => omega
      | succ high =>
          have hle' : low ≤ high := Nat.succ_le_succ_iff.mp hle
          rw [machineUntilNumberOracle] at h
          rw [machineUntilNumberOracle]
          cases step : stepMachine program exprFuel state with
          | error error =>
            rw [step] at h
            cases error with
            | numberOracle request' =>
              injection h with hreq hfuel hresume
              subst hreq
              subst hfuel
              subst hresume
              refine ⟨high + 1, Nat.succ_le_succ hle', ?_⟩
              rfl
            | _ =>
              cases hp : state.parseReplay with
              | none =>
                cases hr : state.randomReplay <;> simp [hp, hr] at h
              | some parseRows =>
                cases parseRows with
                | nil =>
                  cases hr : state.randomReplay <;> simp [hp, hr] at h
                | cons =>
                  simp [hp] at h
          | ok next =>
            cases next with
            | none =>
              rw [step] at h
              simp at h
            | some next =>
              rw [step] at h
              simp at h
              exact ih high next resume request lowFuel hle' h

/-- Replay-level fuel monotonicity for a fuel-independent numeric oracle.
The oracle answer is a function of the request alone; when a low-budget run
pauses, `machineUntilNumberOracle_request_mono` shows that the same pause is
reached at the higher budget, and the same answer resumes the same machine
step with no machine fuel consumed by the oracle interaction. -/
theorem machineWithNumberOracleAnswers_mono (oracle : NumberOracleRequest → UInt64)
    (exprFuel low high remaining : Nat) (program finalProgram : Program)
    (state result : MachineState) (hle : low ≤ high)
    (h : machineWithNumberOracleAnswers oracle low exprFuel remaining program state =
      (.ok result, finalProgram)) :
    machineWithNumberOracleAnswers oracle high exprFuel remaining program state =
      (.ok result, finalProgram) := by
  induction remaining generalizing low high program state finalProgram result with
  | zero =>
      rw [machineWithNumberOracleAnswers] at h
      cases run : machineUntilNumberOracle exprFuel program low state with
      | finished outcome =>
        cases outcome with
        | error error =>
          rw [run] at h
          simp at h
        | ok finalState =>
          rw [run] at h
          simp at h
          obtain ⟨hresult, hprogram⟩ := h
          subst hresult
          subst hprogram
          have higher := machineUntilNumberOracle_mono exprFuel low high program state finalState hle run
          rw [machineWithNumberOracleAnswers, higher]
      | request request fuel resume =>
        rw [run] at h
        simp at h
  | succ available ih =>
      rw [machineWithNumberOracleAnswers] at h
      cases run : machineUntilNumberOracle exprFuel program low state with
      | finished outcome =>
        cases outcome with
        | error error =>
          rw [run] at h
          simp at h
        | ok finalState =>
          rw [run] at h
          simp at h
          obtain ⟨hresult, hprogram⟩ := h
          subst hresult
          subst hprogram
          have higher := machineUntilNumberOracle_mono exprFuel low high program state finalState hle run
          rw [machineWithNumberOracleAnswers, higher]
      | request request lowFuel resume =>
        rw [run] at h
        simp at h
        obtain ⟨highFuel, hfuels, higher⟩ :=
          machineUntilNumberOracle_request_mono exprFuel low high program state resume request lowFuel hle run
        rw [machineWithNumberOracleAnswers, higher]
        exact ih lowFuel highFuel
          { program with numberOracleResults := (request, oracle request) :: program.numberOracleResults }
          finalProgram resume result hfuels h

/-- Replay-level fuel monotonicity for terminal non-fuel errors under a
fuel-independent numeric oracle. This is the error half of the cap-free
receipt case; fuel exhaustion itself is excluded rather than reused. -/
theorem machineWithNumberOracleAnswers_error_mono (oracle : NumberOracleRequest → UInt64)
    (exprFuel low high remaining : Nat) (program finalProgram : Program)
    (state errorState : MachineState) (error : EvalError)
    (hle : low ≤ high) (hnot : error ≠ .fuelExhausted)
    (h : machineWithNumberOracleAnswers oracle low exprFuel remaining program state =
      (.error (error, errorState), finalProgram)) :
    machineWithNumberOracleAnswers oracle high exprFuel remaining program state =
      (.error (error, errorState), finalProgram) := by
  induction remaining generalizing low high program state finalProgram errorState error with
  | zero =>
      rw [machineWithNumberOracleAnswers] at h
      cases run : machineUntilNumberOracle exprFuel program low state with
      | finished outcome =>
        cases outcome with
        | error segmentErrorState =>
          obtain ⟨segmentError, segmentState⟩ := segmentErrorState
          rw [run] at h
          simp at h
          obtain ⟨⟨he, hs⟩, hprogram⟩ := h
          subst error
          subst errorState
          subst finalProgram
          have higher := machineUntilNumberOracle_error_mono exprFuel low high program state segmentState segmentError hle hnot run
          rw [machineWithNumberOracleAnswers, higher]
        | ok finalState =>
          rw [run] at h
          simp at h
      | request request fuel resume =>
        rw [run] at h
        simp at h
        obtain ⟨⟨he, hs⟩, hprogram⟩ := h
        subst error
        subst errorState
        subst finalProgram
        obtain ⟨highFuel, hfuels, higher⟩ :=
          machineUntilNumberOracle_request_mono exprFuel low high program state resume request fuel hle run
        rw [machineWithNumberOracleAnswers, higher]
  | succ available ih =>
      rw [machineWithNumberOracleAnswers] at h
      cases run : machineUntilNumberOracle exprFuel program low state with
      | finished outcome =>
        cases outcome with
        | error segmentErrorState =>
          obtain ⟨segmentError, segmentState⟩ := segmentErrorState
          rw [run] at h
          simp at h
          obtain ⟨⟨he, hs⟩, hprogram⟩ := h
          subst error
          subst errorState
          subst finalProgram
          have higher := machineUntilNumberOracle_error_mono exprFuel low high program state segmentState segmentError hle hnot run
          rw [machineWithNumberOracleAnswers, higher]
        | ok finalState =>
          rw [run] at h
          simp at h
      | request request lowFuel resume =>
        rw [run] at h
        simp at h
        obtain ⟨highFuel, hfuels, higher⟩ :=
          machineUntilNumberOracle_request_mono exprFuel low high program state resume request lowFuel hle run
        rw [machineWithNumberOracleAnswers, higher]
        exact ih lowFuel highFuel
          { program with numberOracleResults := (request, oracle request) :: program.numberOracleResults }
          finalProgram resume errorState error hfuels hnot h

/-- Replay-level fuel monotonicity for every cap-free terminal outcome. The
oracle answer is a function of the request alone; oracle interactions resume
the same step without consuming machine fuel. Fuel exhaustion is outside the
legacy receipt reuse domain, so it is excluded explicitly. -/
theorem machineWithNumberOracleAnswers_finished_mono (oracle : NumberOracleRequest → UInt64)
    (exprFuel low high remaining : Nat) (program finalProgram : Program)
    (state : MachineState) (outcome : Except (EvalError × MachineState) MachineState)
    (hle : low ≤ high)
    (hnot : ∀ errorState, outcome ≠ .error (.fuelExhausted, errorState))
    (h : machineWithNumberOracleAnswers oracle low exprFuel remaining program state =
      (outcome, finalProgram)) :
    machineWithNumberOracleAnswers oracle high exprFuel remaining program state =
      (outcome, finalProgram) := by
  cases outcome with
  | ok result =>
    exact machineWithNumberOracleAnswers_mono oracle exprFuel low high remaining program finalProgram state result hle h
  | error errorState =>
    obtain ⟨error, failedState⟩ := errorState
    have herr : error ≠ .fuelExhausted := by
      intro fuel
      subst fuel
      exact hnot failedState rfl
    exact machineWithNumberOracleAnswers_error_mono oracle exprFuel low high remaining program finalProgram state failedState error hle herr h

/-- Preserve the last committed state when a machine step fails. Numeric
requests resume that same step, so a retry never consumes its machine fuel. -/
def runMachineWithNumberOracleStateAcc (resolve : ResolveNumberOracle)
    (machineFuel exprFuel remaining : Nat) (program : Program) (state : MachineState)
    : IO (Except (EvalError × MachineState) MachineState × Program) := do
  match machineUntilNumberOracle exprFuel program machineFuel state, remaining with
  | .finished result, _ => return (result, program)
  | .request request _ resume, 0 => return (.error (.numberOracle request, resume), program)
  | .request request fuel resume, available + 1 =>
    match ← resolve request with
    | .error error => return (.error (error, resume), program)
    | .ok bits =>
      let next := { program with numberOracleResults := (request, bits) :: program.numberOracleResults }
      runMachineWithNumberOracleStateAcc resolve fuel exprFuel available next resume

def runMachineWithNumberOracleAcc (resolve : ResolveNumberOracle)
    (machineFuel exprFuel remaining : Nat) (program : Program) (state : MachineState)
    : IO (Except EvalError MachineState × Program) := do
  let (result, next) ← runMachineWithNumberOracleStateAcc resolve machineFuel exprFuel remaining program state
  return (result.mapError Prod.fst, next)

/-- Resolve requests using an independent JVM invocation for each reply. -/
def runWithJavaNumberOracleAcc (java : String) (adapter : System.FilePath)
    (evaluate : Program → Except EvalError α) (remaining : Nat) (program : Program)
    : IO (Except EvalError α × Program) :=
  runWithNumberOracleAcc (requestJavaNumber java adapter) evaluate remaining program

/-- Static numeric-oracle mode: the producer answers are already input data in
`Program.numberOracleResults`. A request absent from that input is a named
host-boundary refusal; unlike dynamic mode, no JVM is invoked. -/
def runWithStaticNumberOracleAcc (evaluate : Program → Except EvalError α) (program : Program)
    : Except EvalError α :=
  match evaluate program with
  | .error (.numberOracle request) =>
    .error (.hostBoundary s!"number-oracle-missing:{renderNumberOracleRequestKey request}")
  | result => result

/-- Resolve bounded numeric requests by replaying pure evaluation with JVM replies. -/
def runWithJavaNumberOracle (java : String) (adapter : System.FilePath)
    (evaluate : Program → Except EvalError α) (remaining : Nat) (program : Program) : IO (Except EvalError α) := do
  let (result, _) ← runWithJavaNumberOracleAcc java adapter evaluate remaining program
  return result

theorem eyet_never_silent_success
    (program : Program) (fuel : Nat) (st : IrState) (message : String) (value : Value) (st' : IrState) :
    evalExpr program fuel st (.yet message) ≠ Except.ok (value, st') := by
  cases fuel <;> simp [evalExpr]

theorem random_never_silent_success
    (program : Program) (fuel : Nat) (st : IrState) (value : Value) (st' : IrState)
    (missing : st.randomReplay = []) :
    evalExpr program fuel st .random ≠ Except.ok (value, st') := by
  cases fuel <;> simp [evalExpr, missing]

end EsmetaIR
