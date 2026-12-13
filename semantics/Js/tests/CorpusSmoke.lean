import EsmetaIRCorpus

open EsmetaIR

def fail (message : String) : IO Unit :=
  throw (IO.userError message)

def assertBool (ok : Bool) (message : String) : IO Unit :=
  if ok then pure () else fail message

def fieldStrings (fields : List (String × Value)) : List String :=
  fields.map Prod.fst

def callCorpus (fname : String) (args : List Expr) : Except EvalError Value :=
  let caller := Inst.seq [
    .let_ "f" (.clo fname []),
    .call (.name "result") (.ref (.var (.name "f"))) args,
    .return_ (.ref (.var (.name "result")))
  ]
  match evalInst corpusProgram 1000 IrState.empty caller with
  | .error err => Except.error err
  | .ok (st, _) =>
    match st.returnValue with
    | some value => Except.ok value
    | none => Except.error EvalError.missingReturn

def main : IO Unit := do
  assertBool (corpusFunctions.length == 2998) "corpus function count"
  match corpusProgram.lookupFunc "NormalCompletion" with
  | none => fail "NormalCompletion missing from imported corpus"
  | some func =>
    assertBool (func.name == "NormalCompletion") "lookup returned wrong function"
    let caller := Inst.seq [
      .let_ "f" (.clo "NormalCompletion" []),
      .call (.name "result") (.ref (.var (.name "f"))) [.math 1],
      .return_ (.ref (.var (.name "result")))
    ]
    match evalInst corpusProgram 500 IrState.empty caller with
    | .error err => fail s!"NormalCompletion call failed: {repr err}"
    | .ok (st, flow) => do
      match flow with
      | .returned => pure ()
      | _ => fail "NormalCompletion did not return"
      match st.returnValue with
      | some (.addr a) =>
        match st.lookupHeap a with
        | some (.record typeName fields) => do
          assertBool (typeName == "CompletionRecord") "record type name"
          match lookupBy fields "Type", lookupBy fields "Target", lookupBy fields "Value" with
          | some (.enum "normal"), some (.enum "empty"), some (.math x) =>
            assertBool (MathNumber.eq x 1) "completion value"
          | _, _, _ => fail "completion record field values"
        | _ => fail "completion result is not a heap record"
      | _ => fail "completion result is not an address"
  let nan : Float := 0.0 / 0.0
  match callCorpus "Number::sameValue" [.number nan, .number nan] with
  | .ok (.bool true) => pure ()
  | _ => fail "imported Number::sameValue NaN reflexivity"
  match callCorpus "Number::sameValue" [.number (-0.0), .number (-0.0)] with
  | .ok (.bool true) => pure ()
  | _ => fail "imported Number::sameValue negative-zero reflexivity"
  match callCorpus "Number::sameValue" [.number 0.0, .number (-0.0)] with
  | .ok (.bool false) => pure ()
  | _ => fail "imported Number::sameValue signed-zero distinction"
  match callCorpus "Completion" [.record "NormalCompletion" []] with
  | .ok (.addr _) => pure ()
  | .ok _ => fail "imported Completion returned a non-address"
  | .error err => fail s!"imported Completion rejected subtype record: {repr err}"
  match callCorpus "Completion" [.record "CompletionRecord" []] with
  | .ok (.addr _) => pure ()
  | .ok _ => fail "imported Completion exact record returned a non-address"
  | .error err => fail s!"imported Completion rejected exact record: {repr err}"
  match callCorpus "Completion" [.bool true] with
  | .error .assertionFailure => pure ()
  | _ => fail "imported Completion type assertion was silently accepted"
  IO.println "CORPUS SMOKE PASS"

