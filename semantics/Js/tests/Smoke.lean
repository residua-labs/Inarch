import EsmetaIR

open EsmetaIR

def fail (message : String) : IO Unit := throw (IO.userError message)

def assertBool (condition : Bool) (message : String) : IO Unit :=
  if condition then pure () else fail message

def expectMath (result : EvalResult) (expected : MathNumber) (message : String) : IO Unit := do
  match result with
  | .ok (.math actual, _) => assertBool (MathNumber.eq actual expected) message
  | .ok _ => fail s!"{message}: expected math success"
  | .error _ => fail s!"{message}: unexpected evaluation error"

def arithmeticTest : IO Unit := do
  let expr := Expr.binary .add (.math 1) (.math 2)
  expectMath (evalExpr Program.empty 100 IrState.empty expr) 3 "math addition"

def booleanTest : IO Unit := do
  let expr := Expr.binary .and (.bool true) (.unary .not (.bool false))
  match evalExpr Program.empty 100 IrState.empty expr with
  | .ok (.bool true, _) => pure ()
  | _ => fail "boolean operators failed"

def invalidTypeTest : IO Unit := do
  let expr := Expr.binary .add (.bool true) (.math 1)
  match evalExpr (error := EvalError) Program.empty 100 IrState.empty expr with
  | .error .invalidBinaryOperation => pure ()
  | _ => fail "type fault was not preserved"

def eyetTest : IO Unit := do
  let program := Inst.expr (.yet "deliberate gap")
  match evalInst Program.empty 100 IrState.empty program with
  | .error (.unsupportedConstructor _) => pure ()
  | _ => fail "EYet was silently accepted"

def listMutationTest : IO Unit := do
  let xs := Ref.var (.name "xs")
  let program := Inst.seq [
    .let_ "xs" (.list [.math 1]),
    .push (.math 2) (.ref xs) false,
    .pop (.name "x") (.ref xs) false,
    .return_ (.ref (.var (.name "x")))
  ]
  match evalInst Program.empty 200 IrState.empty program with
  | .ok (st, .returned) => do
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 2) "list pop result"
    | _ => fail "list pop result missing"
    match st.lookupLocal "xs" with
    | some (.addr a) =>
      match st.lookupHeap a with
      | some (.list values) =>
        match values with
        | [.math leftover] => assertBool (MathNumber.eq leftover 1) "list heap remainder"
        | _ => fail "list heap remainder has wrong shape"
      | _ => fail "list heap object missing"
    | _ => fail "xs binding missing"
  | _ => fail "list mutation program failed"
  let (addr, st) := IrState.empty.alloc (.list [.math 10, .math 11, .math 12, .math 13, .math 14, .math 15])
  let st := st.defineLocal "xs" addr
  let read := Expr.ref (.field xs (.math { num := 4, den := 2 }))
  expectMath (evalExpr Program.empty 100 st read) 12 "unnormalized integral list index"

def whileTest : IO Unit := do
  let x := Ref.var (.name "x")
  let xExpr := Expr.ref x
  let increment := Inst.assign x (.binary .add xExpr (.math 1))
  let program := Inst.seq [
    .let_ "x" (.math 0),
    .while_ (.binary .lt xExpr (.math 3)) increment,
    .return_ xExpr
  ]
  match evalInst Program.empty 300 IrState.empty program with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 3) "while-loop result"
    | _ => fail "while-loop result missing"
  | _ => fail "while-loop failed"

def nonCallableFaultTest : IO Unit := do
  let program := Inst.seq [
    .let_ "f" (.math 1),
    .call (.name "x") (.ref (.var (.name "f"))) []
  ]
  match evalInst Program.empty 100 IrState.empty program with
  | .error .notCallable => pure ()
  | _ => fail "non-callable ICall target was silently accepted"

def hostBoundaryTest : IO Unit := do
  let host : Func := {
    main := false
    kind := .absOp
    name := "hostTest"
    params := []
    retTy := .surface "Value"
    body := .return_ .undef
    hostBoundary := true
  }
  match invokeFunction Program.empty 10 IrState.empty host [] [] (.temp 1) with
  | .error (.hostBoundary name) => assertBool (name == host.name) "big-step host boundary name"
  | _ => fail "big-step evaluated a function marked as host-defined"
  let defaultHost : Func := { host with
    name := "HostEnsureCanCompileStrings"
    body := .return_ (.enum "unused")
  }
  match invokeFunction Program.empty 10 IrState.empty defaultHost [] [] (.temp 1) with
  | .ok (st, .normal) =>
    match st.lookupLocal "%1" with
    | some (.enum "unused") => pure ()
    | _ => fail "default host implementation result missing"
  | _ => fail "default HostEnsureCanCompileStrings was refused"
  match evalExpr (error := EvalError) Program.empty 100 IrState.empty .random with
  | .error (.hostBoundary _) => pure ()
  | _ => fail "ERandom was not classified as a host boundary"
  assertBool (floatNegativeZero (binary64Float 0x8000000000000000)) "JVM reply lost signed zero"
  let left : UInt64 := 0x3ff0000000000000
  let right : UInt64 := 0x7ff8000000000000
  let expr := Expr.binary .pow (.number 1.0) (.number (0.0 / 0.0))
  let unrelated := { Program.empty with numberOracleResults := [(.pow right left, left)] }
  match evalExpr (error := EvalError) unrelated 100 IrState.empty expr with
  | .error (.numberOracle (.pow l r)) =>
    assertBool (l == left && r == right) "Math.pow request lost operand identity"
  | _ => fail "Number power accepted without a matching JVM reply"
  let replay := { unrelated with numberOracleResults := unrelated.numberOracleResults ++ [(.pow left right, right)] }
  match evalExpr replay 100 IrState.empty expr with
  | .ok (.number result, _) => assertBool result.isNaN "Number power ignored its JVM reply"
  | _ => fail "Number power did not consume its JVM reply"
  let roundingInput : Int := 18446744073709553665
  let conversion := Expr.convert .toNumber (.math (.ofInt roundingInput))
  match evalExpr (error := EvalError) Program.empty 100 IrState.empty conversion with
  | .error (.numberOracle (.fromMath num den)) =>
    assertBool (num == roundingInput && den == 1) "Math-to-Number request lost exact operands"
  | _ => fail "Math-to-Number rounded its operands without a JVM reply"
  let missingEvaluate := fun program => evalExpr program 100 IrState.empty conversion
  match runWithStaticNumberOracleAcc missingEvaluate Program.empty with
  | .error (.hostBoundary message) =>
    assertBool (message == "number-oracle-missing:decimal:18446744073709553665:1") "static numeric oracle missing-request boundary lost its exact key"
  | _ => fail "static numeric oracle accepted a missing request"
  let signedFixture := "r15-number-oracle-v1\nproducer test\nadapterSha256 test\njava test\ndecimal - 1 2 3\ndecimal + 1 2 4\n"
  match readNumberOracleData signedFixture with
  | .error e => fail s!"numeric oracle fixture rejected signed decimal input: {e}"
  | .ok entries => do
    assertBool (List.lookup (.fromMath (-1) 2) entries == some (3 : UInt64)) "numeric oracle fixture lost a negative decimal numerator"
    assertBool (List.lookup (.fromMath 1 2) entries == some (4 : UInt64)) "numeric oracle fixture lost a positive decimal numerator"
  let duplicateFixture := "r15-number-oracle-v1\nproducer test\nadapterSha256 test\njava test\npow 1 2 3\npow 1 2 3\n"
  match readNumberOracleData duplicateFixture with
  | .error _ => pure ()
  | .ok _ => fail "numeric oracle fixture accepted a duplicate request"
  let infinities : List (COp × Bool × UInt64) :=
    [(.toNumber, true, 0x7ff0000000000000), (.toApproxNumber, false, 0xfff0000000000000)]
  for (op, sign, expected) in infinities do
    match evalExpr Program.empty 100 IrState.empty (.convert op (.infinity sign)) with
    | .ok (.number value, _) => assertBool (floatBinary64 value == expected) "Infinity conversion sign"
    | _ => fail "Math infinity conversion refused"

def mutantSensitivityTest : IO Unit := do
  let wrongArithmetic := Expr.binary .sub (.math 1) (.math 2)
  match evalExpr Program.empty 100 IrState.empty wrongArithmetic with
  | .ok (.math actual, _) => assertBool (!MathNumber.eq actual 3) "mutant comparator failed to distinguish subtraction from addition"
  | _ => fail "mutant arithmetic unexpectedly failed"


def assertPreservationTest : IO Unit := do
  match evalInst Program.empty 100 IrState.empty (.assert (.bool false)) with
  | .error .assertionFailure => pure ()
  | _ => fail "false assertion was swallowed"

def assertPositiveTest : IO Unit := do
  match evalInst Program.empty 100 IrState.empty (.assert (.bool true)) with
  | .ok (_, .normal) => pure ()
  | _ => fail "true assertion did not continue normally"

def assertUnsupportedSkippedTest : IO Unit := do
  match evalInst Program.empty 100 IrState.empty (.assert (.yet "editorial invariant")) with
  | .ok (_, .normal) => pure ()
  | _ => fail "assertion-local EYet was not skipped"
  match evalInst Program.empty 100 IrState.empty (.assert (.substring (.str "abc") (.math 0) none)) with
  | .error .assertionFailure => pure ()
  | _ => fail "non-boolean substring assertion was accepted"

def fuelTest : IO Unit := do
  match evalInst Program.empty 0 IrState.empty .nop with
  | .error .fuelExhausted => pure ()
  | _ => fail "zero fuel was not preserved as exhaustion"

def ifTest : IO Unit := do
  let program := Inst.seq [
    .if_ (.bool true) (.let_ "x" (.math 1)) (.let_ "x" (.math 2)) false,
    .return_ (.ref (.var (.name "x")))
  ]
  match evalInst Program.empty 150 IrState.empty program with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 1) "if selected wrong branch"
    | _ => fail "if result missing"
  | _ => fail "if instruction failed"

def fieldMutationTest : IO Unit := do
  let r := Ref.var (.name "r")
  let fieldRef := Ref.field r (.str "x")
  let program := Inst.seq [
    .let_ "r" (.record "R" [("x", .math 1)]),
    .assign fieldRef (.math 2),
    .return_ (.ref fieldRef)
  ]
  match evalInst Program.empty 250 IrState.empty program with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 2) "record field mutation result"
    | _ => fail "record field mutation result missing"
  | _ => fail "record field mutation failed"


def shortCircuitTest : IO Unit := do
  let andExpr := Expr.binary .and (.bool false) (.yet "must not evaluate")
  match evalExpr Program.empty 100 IrState.empty andExpr with
  | .ok (.bool false, _) => pure ()
  | _ => fail "and did not short-circuit false"
  let orExpr := Expr.binary .or (.bool true) (.yet "must not evaluate")
  match evalExpr Program.empty 100 IrState.empty orExpr with
  | .ok (.bool true, _) => pure ()
  | _ => fail "or did not short-circuit true"

def closureCallTest : IO Unit := do
  let x := Ref.var (.name "x")
  let callee : Func := {
    main := false
    kind := .clo
    name := "callee"
    params := [{ name := "x", ty := .surface "Math", optional := false }]
    retTy := .surface "Math"
    body := .return_ (.binary .add (.ref x) (.math 1))
  }
  let program : Program := { funcs := [callee], grammar := [] }
  let main := Inst.seq [
    .let_ "f" (.clo "callee" []),
    .call (.name "y") (.ref (.var (.name "f"))) [.math 2],
    .return_ (.ref (.var (.name "y")))
  ]
  match evalInst program 300 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 3) "closure call result"
    | _ => fail "closure call result missing"
  | _ => fail "closure call failed"

def closureCaptureTest : IO Unit := do
  let x := Ref.var (.name "x")
  let callee : Func := {
    main := false
    kind := .clo
    name := "captureCallee"
    params := []
    retTy := .surface "Math"
    body := .return_ (.ref x)
  }
  let program : Program := { funcs := [callee], grammar := [] }
  let main := Inst.seq [
    .let_ "x" (.math 10),
    .let_ "f" (.clo "captureCallee" ["x"]),
    .assign x (.math 20),
    .call (.name "y") (.ref (.var (.name "f"))) [],
    .return_ (.ref (.var (.name "y")))
  ]
  match evalInst program 300 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 10) "closure must capture by value"
    | _ => fail "closure capture result missing"
  | _ => fail "closure capture call failed"

def arityFaultTest : IO Unit := do
  let callee : Func := {
    main := false
    kind := .clo
    name := "arityCallee"
    params := [{ name := "x", ty := .surface "Math", optional := false }]
    retTy := .surface "Math"
    body := .return_ (.ref (.var (.name "x")))
  }
  let program : Program := { funcs := [callee], grammar := [] }
  let main := Inst.seq [
    .let_ "f" (.clo "arityCallee" []),
    .call (.name "y") (.ref (.var (.name "f"))) []
  ]
  match evalInst program 300 IrState.empty main with
  | .error .arityMismatch => pure ()
  | _ => fail "missing required argument did not produce arityMismatch"


def closureArgumentOrderTest : IO Unit := do
  let x := Ref.var (.name "x")
  let y := Ref.var (.name "y")
  let callee : Func := {
    main := false
    kind := .clo
    name := "subCallee"
    params := [
      { name := "x", ty := .surface "Math", optional := false },
      { name := "y", ty := .surface "Math", optional := false }
    ]
    retTy := .surface "Math"
    body := .return_ (.binary .sub (.ref x) (.ref y))
  }
  let program : Program := { funcs := [callee], grammar := [] }
  let main := Inst.seq [
    .let_ "f" (.clo "subCallee" []),
    .call (.name "z") (.ref (.var (.name "f"))) [.math 10, .math 3],
    .return_ (.ref (.var (.name "z")))
  ]
  match evalInst program 300 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 7) "call argument order"
    | _ => fail "ordered call result missing"
  | _ => fail "ordered call failed"

def callerLocalsRestoredTest : IO Unit := do
  let x := Ref.var (.name "x")
  let callee : Func := {
    main := false
    kind := .clo
    name := "shadowCallee"
    params := [{ name := "x", ty := .surface "Math", optional := false }]
    retTy := .surface "Math"
    body := .return_ (.ref x)
  }
  let program : Program := { funcs := [callee], grammar := [] }
  let main := Inst.seq [
    .let_ "x" (.math 5),
    .let_ "f" (.clo "shadowCallee" []),
    .call (.name "z") (.ref (.var (.name "f"))) [.math 2],
    .return_ (.ref x)
  ]
  match evalInst program 300 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 5) "caller local x was not restored"
    | _ => fail "restored local result missing"
  | _ => fail "caller-local restoration call failed"

def recursiveClosureTest : IO Unit := do
  let n := Ref.var (.name "n")
  let recRef := Ref.var (.name "rec")
  let facBody := Inst.seq [
    .if_ (.binary .lt (.ref n) (.math 2))
      (.return_ (.math 1))
      (.seq [
        .let_ "self" (.clo "fac" []),
        .call (.name "rec") (.ref (.var (.name "self"))) [.binary .sub (.ref n) (.math 1)],
        .return_ (.binary .mul (.ref n) (.ref recRef))
      ])
      false
  ]
  let fac : Func := {
    main := false
    kind := .clo
    name := "fac"
    params := [{ name := "n", ty := .surface "Math", optional := false }]
    retTy := .surface "Math"
    body := facBody
  }
  let program : Program := { funcs := [fac], grammar := [] }
  let main := Inst.seq [
    .let_ "f" (.clo "fac" []),
    .call (.name "z") (.ref (.var (.name "f"))) [.math 5],
    .return_ (.ref (.var (.name "z")))
  ]
  match evalInst program 1000 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 120) "recursive closure result"
    | _ => fail "recursive closure result missing"
  | .error err => fail s!"recursive closure failed: {repr err}"
  | _ => fail "recursive closure did not return"


def infinityArithmeticTest : IO Unit := do
  match binaryOp .add (.infinity true) (.math 1) with
  | .ok (.infinity true) => pure ()
  | _ => fail "positive infinity addition"
  match binaryOp .sub (.math 1) (.infinity true) with
  | .ok (.infinity false) => pure ()
  | _ => fail "positive infinity subtraction"
  match binaryOp .mul (.infinity false) (.math 2) with
  | .ok (.infinity false) => pure ()
  | _ => fail "negative infinity multiplication"
  match binaryOp .mul (.infinity true) (.math 0) with
  | .error .invalidBinaryOperation => pure ()
  | _ => fail "zero times infinity was accepted"
  match binaryOp .lt (.infinity false) (.infinity true) with
  | .ok (.bool true) => pure ()
  | _ => fail "infinity comparison"

def numericEqualDomainTest : IO Unit := do
  match binaryOp .equal (.infinity true) (.math 1) with
  | .ok (.bool false) => pure ()
  | _ => fail "infinity/math numeric equality"
  match binaryOp .equal (.math 1) (.bigint 1) with
  | .error .invalidBinaryOperation => pure ()
  | _ => fail "cross-domain numeric equality was accepted"

def infinityMinMaxTest : IO Unit := do
  match variadicOp .min [.math 1, .infinity false, .math 2] with
  | .ok (.infinity false) => pure ()
  | _ => fail "min negative infinity"
  match variadicOp .max [.math 1, .infinity true, .math 2] with
  | .ok (.infinity true) => pure ()
  | _ => fail "max positive infinity"
  match variadicOp .min [.infinity true] with
  | .ok (.infinity true) => pure ()
  | _ => fail "all-positive-infinity min"
  match variadicOp .max [.infinity false] with
  | .ok (.infinity false) => pure ()
  | _ => fail "all-negative-infinity max"

def variadicConcatTest : IO Unit := do
  match variadicOp .concat [.str "a", .codeUnit 10, .str "b", .codeUnit 32] with
  | .ok (.str "a\nb ") => pure ()
  | _ => fail "variadic concat dropped or reordered code units"
  match variadicOp .concat [] with
  | .error .invalidVariadicOperation => pure ()
  | _ => fail "empty variadic concat was accepted"
  match variadicOp .concat [.codeUnit 0xd800] with
  | .ok (.strUtf16 [unit]) =>
    assertBool (unit.toNat == 0xd800) "unpaired surrogate concat changed its code unit"
  | _ => fail "unpaired surrogate concat lost its code unit"

def negativeZeroLtTest : IO Unit := do
  match binaryOp .lt (.number (-0.0)) (.number 0.0) with
  | .ok (.bool true) => pure ()
  | _ => fail "ESMeta negative-zero less-than edge"

def astFieldAccessTest : IO Unit := do
  let shapeB := RhsShape.mk "B" 0 [("C", true), ("D", false)] []
  let program : Program := { funcs := .empty, grammar := [shapeB] }
  let children := [some (.lexical "C" "x" none), some (.lexical "D" "y" none)]
  let st0 := IrState.empty.defineLocal "ast" (.ast (.syntactic "B" [] 0 children none none))
  match evalExpr program 100 st0 (.ref (.field (.var (.name "ast")) (.str "C"))) with
  | .ok (.ast (.lexical "C" "x" _), _) => pure ()
  | _ => fail "AST named child field access"
  match evalExpr program 100 st0 (.ref (.field (.var (.name "ast")) (.math { num := 2, den := 2 }))) with
  | .ok (.ast (.lexical "D" "y" _), _) => pure ()
  | _ => fail "AST integral math index"
  match evalExpr program 100 st0 (.instanceOf (Expr.lexical "C" (.str "x")) (.grammarSymbol "C" [])) with
  | .ok (.bool true, _) => pure ()
  | _ => fail "lexical AST instance-of name comparison"
  match evalExpr program 100 st0 (.instanceOf (Expr.lexical "C" (.str "x")) (.grammarSymbol "D" [])) with
  | .ok (.bool false, _) => pure ()
  | _ => fail "lexical AST instance-of different name"

def sdoExactSubIdxTest : IO Unit := do
  let shapeB := RhsShape.mk "B" 0 [("C", true)] []
  let exact : Func := {
    main := false
    kind := .synDirOp
    name := "B[0,1].Eval"
    params := [{ name := "this", ty := .surface "AST", optional := false }]
    retTy := .surface "Math"
    body := .return_ (.math 42)
  }
  let defaultFunc : Func := {
    main := false
    kind := .synDirOp
    name := "DEFAULT:Eval"
    params := [{ name := "this", ty := .surface "AST", optional := false }]
    retTy := .surface "Math"
    body := .return_ (.math 7)
  }
  let program : Program := { funcs := [exact, defaultFunc], grammar := [shapeB] }
  let astExpr := Expr.syntactic "B" [] 0 [some (.lexical "C" (.str "x"))]
  let main := Inst.seq [
    .let_ "ast" astExpr,
    .sdoCall (.name "result") (.ref (.var (.name "ast"))) "Eval" [],
    .return_ (.ref (.var (.name "result")))
  ]
  match evalInst program 300 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 42) "exact SDO subindex dispatch"
    | _ => fail "exact SDO result missing"
  | _ => fail "exact SDO dispatch failed"

def sdoChainExactTest : IO Unit := do
  let shapeA := RhsShape.mk "A" 0 [("B", false)] []
  let shapeB := RhsShape.mk "B" 0 [("C", true)] []
  let exact : Func := {
    main := false
    kind := .synDirOp
    name := "B[0,0].Eval"
    params := [{ name := "this", ty := .surface "AST", optional := false }]
    retTy := .surface "Math"
    body := .return_ (.math 42)
  }
  let program : Program := { funcs := [exact], grammar := [shapeA, shapeB] }
  let child := Expr.syntactic "B" [] 0 [none]
  let astExpr := Expr.syntactic "A" [] 0 [some child]
  let main := Inst.seq [
    .let_ "ast" astExpr,
    .sdoCall (.name "result") (.ref (.var (.name "ast"))) "Eval" [],
    .return_ (.ref (.var (.name "result")))
  ]
  match evalInst program 300 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 42) "chain SDO dispatch"
    | _ => fail "chain SDO result missing"
  | _ => fail "chain SDO dispatch failed"

def sdoDefaultTest : IO Unit := do
  let shapeB := RhsShape.mk "B" 0 [("C", true)] []
  let defaultFunc : Func := {
    main := false
    kind := .synDirOp
    name := "DEFAULT:Eval"
    params := [{ name := "this", ty := .surface "AST", optional := false }]
    retTy := .surface "Math"
    body := .return_ (.math 7)
  }
  let program : Program := { funcs := [defaultFunc], grammar := [shapeB] }
  let astExpr := Expr.syntactic "B" [] 0 [none]
  let main := Inst.seq [
    .let_ "ast" astExpr,
    .sdoCall (.name "result") (.ref (.var (.name "ast"))) "Eval" [],
    .return_ (.ref (.var (.name "result")))
  ]
  match evalInst program 300 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 7) "default SDO dispatch"
    | _ => fail "default SDO result missing"
  | _ => fail "default SDO dispatch failed"

def sdoFaultTest : IO Unit := do
  let shapeB := RhsShape.mk "B" 0 [("C", true)] []
  let program : Program := { funcs := .empty, grammar := [shapeB] }
  let badAst := Expr.syntactic "B" [] 0 []
  let bad := Inst.sdoCall (.name "result") badAst "Eval" []
  match evalInst program 200 IrState.empty bad with
  | .error (.infrastructureFailure _) => pure ()
  | _ => fail "malformed AST child count was not rejected"
  let lexical := Inst.sdoCall (.name "result") (.lexical "NumberToken" (.str "1")) "MV" []
  match evalInst program 200 IrState.empty lexical with
  | .error .invalidField => pure ()
  | _ => fail "lexical SDO without a resolver was not an invalid field"

def sdoSubIdxBitOrderTest : IO Unit := do
  let shapeD := RhsShape.mk "D" 0 [("C", true), ("E", true)] []
  let exact : Func := {
    main := false
    kind := .synDirOp
    name := "D[0,2].Eval"
    params := [{ name := "this", ty := .surface "AST", optional := false }]
    retTy := .surface "Math"
    body := .return_ (.math 22)
  }
  let wrong : Func := {
    main := false
    kind := .synDirOp
    name := "D[0,1].Eval"
    params := [{ name := "this", ty := .surface "AST", optional := false }]
    retTy := .surface "Math"
    body := .return_ (.math 11)
  }
  let program : Program := { funcs := [exact, wrong], grammar := [shapeD] }
  let astExpr := Expr.syntactic "D" [] 0 [some (.lexical "C" (.str "x")), none]
  let main := Inst.seq [
    .let_ "ast" astExpr,
    .sdoCall (.name "result") (.ref (.var (.name "ast"))) "Eval" [],
    .return_ (.ref (.var (.name "result")))
  ]
  match evalInst program 300 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 22) "SDO optional-mask bit order"
    | _ => fail "bit-order SDO result missing"
  | _ => fail "bit-order SDO dispatch failed"

def sdoLexicalTest : IO Unit := do
  let mvFunc : Func := {
    main := false
    kind := .synDirOp
    name := "NumberToken[0,0].MV"
    params := [{ name := "this", ty := .surface "AST", optional := false }]
    retTy := .surface "Math"
    body := .return_ (.math 42)
  }
  let chainFunc : Func := { mvFunc with name := "Lex[0,0].M", body := .return_ (.math 42) }
  let defaultFunc : Func := { mvFunc with name := "DEFAULT:LexicalDefault", body := .return_ (.math 44) }
  let hostOverrideFunc : Func := { mvFunc with name := "NumericLiteral[0,0].MV", body := .return_ (.math 42) }
  let shapeW := RhsShape.mk "Wrap" 0 [("Lex", false)] []
  let program : Program := { funcs := [mvFunc, chainFunc, defaultFunc, hostOverrideFunc], grammar := [shapeW] }
  let direct := Inst.seq [
    .sdoCall (.name "result") (.lexical "NumberToken" (.str "1")) "MV" [],
    .return_ (.ref (.var (.name "result")))
  ]
  match evalInst program 300 IrState.empty direct with
  | .error .invalidField => pure ()
  | _ => fail "direct lexical SDO incorrectly dispatched an IR resolver"
  let hostDirect := Inst.seq [
    .sdoCall (.name "result") (.lexical "NumericLiteral" (.str "1")) "MV" [],
    .return_ (.ref (.var (.name "result")))
  ]
  match evalInst program 300 IrState.empty hostDirect with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 1) "direct lexical host semantics must not be overridden"
    | _ => fail "direct lexical host result missing"
  | _ => fail "direct lexical host semantics failed"
  let chainAst := Expr.syntactic "Wrap" [] 0 [some (.lexical "Lex" (.str "x"))]
  let chained := Inst.seq [
    .sdoCall (.name "result") chainAst "M" [],
    .return_ (.ref (.var (.name "result")))
  ]
  match evalInst program 300 IrState.empty chained with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.math actual) => assertBool (MathNumber.eq actual 42) "lexical chain SDO result"
    | _ => fail "lexical chain SDO result missing"
  | _ => fail "lexical chain SDO dispatch failed"
  let byDefault := Inst.seq [
    .sdoCall (.name "result") (.lexical "OtherToken" (.str "0")) "LexicalDefault" [],
    .return_ (.ref (.var (.name "result")))
  ]
  match evalInst program 300 IrState.empty byDefault with
  | .error .invalidField => pure ()
  | _ => fail "direct lexical SDO incorrectly used a default IR resolver"

def keysInsertionOrderTest : IO Unit := do
  let program : Program := { funcs := .empty, grammar := [] }
  let recExpr := Expr.record "PropertyDescriptor" [
    ("Enumerable", .bool false), ("Set", .math 1), ("Configurable", .bool false), ("Get", .math 2)]
  let main := Inst.seq [
    .let_ "rec" recExpr,
    .let_ "ks" (.keys (.ref (.var (.name "rec"))) false),
    .return_ (.ref (.var (.name "ks")))
  ]
  match evalInst program 200 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.addr a) =>
      match st.lookupHeap a with
      | some (.list [.str "Set", .str "Get", .str "Enumerable", .str "Configurable"]) => pure ()
      | _ => fail "keys did not follow scala hash iteration order"
    | _ => fail "keys result missing"
  | _ => fail "keys insertion-order evaluation failed"

def keysIntSortedTest : IO Unit := do
  let entries := [
    (.fromMath 1 1, floatBinary64 1.0),
    (.fromMath 2 1, floatBinary64 2.0),
    (.fromMath 10 1, floatBinary64 10.0),
    (.fromMath (-1) 1, floatBinary64 (-1.0))]
  let program : Program := { Program.empty with numberOracleResults := entries }
  let mapExpr := Expr.map (.surface "String") (.surface "ESValue") [
    (.str "10", .bool true),
    (.str "x", .bool true),
    (.str "2", .bool true),
    (.str "-1", .bool true),
    (.str "01", .bool true),
    (.str "1", .bool true)]
  let main := Inst.seq [
    .let_ "map" mapExpr,
    .let_ "ks" (.keys (.ref (.var (.name "map"))) true),
    .return_ (.ref (.var (.name "ks")))
  ]
  match evalInst program 300 IrState.empty main with
  | .ok (st, .returned) =>
    match st.returnValue with
    | some (.addr a) =>
      match st.lookupHeap a with
      | some (.list [.str "-1", .str "1", .str "2", .str "10"]) => pure ()
      | _ => fail "keys-int did not sort canonical numeric keys and drop noncanonical keys"
    | _ => fail "keys-int result missing"
  | _ => fail "keys-int evaluation failed"

def numericIeeeEdgeTest : IO Unit := do
  let nan : Float := 0.0 / 0.0
  match binaryOp .eq (.number nan) (.number nan) with
  | .ok (.bool true) => pure ()
  | _ => fail "Double.equals NaN equality"
  match binaryOp .eq (.number 0.0) (.number (-0.0)) with
  | .ok (.bool false) => pure ()
  | _ => fail "Double.equals signed-zero inequality"
  match binaryOp .eq (.number (-0.0)) (.number (-0.0)) with
  | .ok (.bool true) => pure ()
  | _ => fail "Double.equals negative-zero reflexivity"
  match binaryOp .lt (.number (-0.0)) (.number (-0.0)) with
  | .ok (.bool false) => pure ()
  | _ => fail "negative-zero less-than itself"
  match binaryOp .lt (.number (-0.0)) (.number 0.0) with
  | .ok (.bool true) => pure ()
  | _ => fail "negative-zero less-than positive-zero edge"

def astIdentityEqualityTest : IO Unit := do
  let firstId : AstNodeId := { origin := "smoke", index := 1 }
  let secondId : AstNodeId := { origin := "smoke", index := 2 }
  let first : AstValue := .lexical "IdentifierName" "i" (some firstId)
  let second : AstValue := .lexical "IdentifierName" "i" (some secondId)
  let otherOrigin : AstValue := .lexical "IdentifierName" "i" (some { firstId with origin := "other" })
  match binaryOp .eq (.ast first) (.ast second) with
  | .ok (.bool false) => pure ()
  | _ => fail "AST identity merged distinct equal-shaped nodes"
  match binaryOp .eq (.ast first) (.ast first) with
  | .ok (.bool true) => pure ()
  | _ => fail "AST identity rejected an alias"
  match binaryOp .eq (.ast first) (.ast otherOrigin) with
  | .ok (.bool false) => pure ()
  | _ => fail "AST identity merged two namespaces"
  let anonymous : AstValue := .lexical "IdentifierName" "i" none
  match binaryOp .eq (.ast first) (.ast anonymous) with
  | .error (.unsupportedConstructor "bop.Eq.ast-identity") => pure ()
  | _ => fail "AST equality accepted a node without identity"
  match binaryOp .eq (.grammarSymbol (.mk "Script" [])) (.grammarSymbol (.mk "Script" [])) with
  | .ok (.bool true) => pure ()
  | _ => fail "grammar symbol value equality"

def sdoEvaluationOrderFaultTest : IO Unit := do
  let inst := Inst.sdoCall (.name "result") (.math 1) "Eval" [.yet "argument must not be reached"]
  match evalInst Program.empty 100 IrState.empty inst with
  | .error (.typeMismatch _) => pure ()
  | _ => fail "ISdoCall did not classify the base before evaluating arguments"

def exactNumericOperatorTest : IO Unit := do
  let negThreeHalves : MathNumber := { num := -3, den := 2 }
  match unaryOp .floor (.math negThreeHalves) with
  | .ok (.math x) => assertBool (MathNumber.eq x (MathNumber.ofInt (-2))) "floor of negative non-integer"
  | _ => fail "floor of negative non-integer failed"
  -- The pinned oracle returns 0.5 and -0.125 for these unreduced quotients.
  let terminatingRows : List (Int × Int × MathNumber) :=
    [(3, 6, { num := 5, den := 10 }), (-3, 24, { num := -125, den := 1000 })]
  for (lhs, rhs, expected) in terminatingRows do
    match binaryOp .div (.math (.ofInt lhs)) (.math (.ofInt rhs)) with
    | .ok (.math actual) =>
      assertBool (MathNumber.eq actual expected) s!"terminating Math division {lhs}/{rhs}"
    | _ => fail s!"terminating Math division refused {lhs}/{rhs}"
  match binaryOp .div (.math 1) (.math 0) with
  | .error .invalidBinaryOperation => pure ()
  | _ => fail "Math division by zero must give an arithmetic fault"
  -- The pinned oracle prints false here after DECIMAL128 rounding.
  let roundedDifference := Expr.binary .equal
    (.binary .mul (.binary .div (.math 1) (.math 3)) (.math 3)) (.math 1)
  match evalExpr Program.empty 100 IrState.empty roundedDifference with
  | .ok (.bool false, _) => pure ()
  | _ => fail "Math division must round a repeating decimal before subsequent arithmetic"

  let seven := MathNumber.ofInt 7
  let negSeven := MathNumber.ofInt (-7)
  let two := MathNumber.ofInt 2
  let negTwo := MathNumber.ofInt (-2)
  let modCases := [
    (MathNumber.modPositiveSign seven two, 1),
    (MathNumber.modPositiveSign negSeven two, 1),
    (MathNumber.modPositiveSign seven negTwo, -1),
    (MathNumber.modPositiveSign negSeven negTwo, -1)
  ]
  for (actual, expected) in modCases do
    assertBool (MathNumber.eq actual (MathNumber.ofInt expected)) "mathematical modulo sign adjustment"
  let rationalMod := MathNumber.modPositiveSign { num := -7, den := 2 } two
  assertBool (MathNumber.eq rationalMod { num := 1, den := 2 }) "rational mathematical modulo"
  match binaryOp .div (.bigint (-7)) (.bigint 2) with
  | .ok (.bigint x) => assertBool (x == -3) "bigint truncating division"
  | _ => fail "bigint division failed"
  match binaryOp .mod (.bigint (-7)) (.bigint 2) with
  | .ok (.bigint x) => assertBool (x == 1) "bigint positive-divisor modulo"
  | _ => fail "bigint positive-divisor modulo failed"
  match binaryOp .mod (.bigint 7) (.bigint (-2)) with
  | .ok (.bigint x) => assertBool (x == -1) "bigint negative-divisor modulo"
  | _ => fail "bigint negative-divisor modulo failed"
  match binaryOp .pow (.bigint 2) (.bigint 4294967297) with
  | .ok (.bigint x) => assertBool (x == 2) "bigint exponent Int32 wrapping"
  | _ => fail "bigint exponentiation failed"
  match binaryOp .pow (.math 2) (.math { num := 4, den := 2 }) with
  | .ok (.math x) => assertBool (MathNumber.eq x 4) "unnormalized integral math exponent"
  | _ => fail "math exponentiation failed"
  match binaryOp .mod (.number (-7.0)) (.number 2.0) with
  | .ok (.number x) => assertBool (x == 1.0) "Number modulo sign adjustment"
  | _ => fail "Number modulo failed"
  let bitwiseCases := [
    (binaryOp .band (.bigint (-1)) (.bigint 6), 6),
    (binaryOp .bor (.bigint 6) (.bigint 3), 7),
    (binaryOp .bxor (.bigint 6) (.bigint 3), 5),
    (binaryOp .lshift (.bigint 3) (.bigint 2), 12),
    (binaryOp .lshift (.bigint 8) (.bigint (-1)), 4),
    (binaryOp .rshift (.bigint (-7)) (.bigint 1), -4)
  ]
  for (actual, expected) in bitwiseCases do
    match actual with
    | .ok (.bigint x) => assertBool (x == expected) "bigint bitwise/shift result"
    | _ => fail "bigint bitwise/shift failed"
  match unaryOp .bnot (.bigint 1) with
  | .ok (.bigint x) => assertBool (x == -2) "bigint bitwise negation"
  | _ => fail "bigint bitwise negation failed"
  match unaryOp .bnot (.math (MathNumber.ofInt 1)) with
  | .ok (.math x) => assertBool (MathNumber.eq x (MathNumber.ofInt (-2))) "math bitwise negation"
  | _ => fail "math bitwise negation failed"
  match unaryOp .bnot (.math (MathNumber.ofInt 4294967296)) with
  | .ok (.math x) => assertBool (MathNumber.eq x (MathNumber.ofInt (-1))) "math bitwise negation Int32 wrap"
  | _ => fail "math bitwise negation Int32 wrap failed"
  match evalExpr Program.empty 100 IrState.empty (.convert .toBigInt (.math { num := 20, den := 10 })) with
  | .ok (.bigint x, _) => assertBool (x == 2) "unnormalized integral ToBigInt"
  | _ => fail "unnormalized integral ToBigInt failed"
  match binaryOp .band (.math (MathNumber.ofInt (-1))) (.math 6) with
  | .ok (.math x) => assertBool (MathNumber.eq x 6) "math bitwise negative operand"
  | _ => fail "math bitwise negative operand failed"
  match binaryOp .bor (.math (MathNumber.ofInt (-1))) (.math 0) with
  | .ok (.math x) => assertBool (MathNumber.eq x (MathNumber.ofInt (-1))) "math bitwise negative result"
  | _ => fail "math bitwise negative result failed"
  match binaryOp .rshift (.math 4) (.math (MathNumber.ofInt 4294967297)) with
  | .ok (.math x) => assertBool (MathNumber.eq x 2) "math right-shift count must wrap to Int32"
  | _ => fail "math right shift with a wrapped count"


def expectTypeMembership (label : String) (ty : TyValue) (st : IrState) (value : Value) (expected : Bool) : IO Unit := do
  match esmetaTypeCheck st (.value ty) value with
  | .ok actual => assertBool (actual == expected) label
  | .error err => fail s!"{label}: unexpected type-check error {repr err}"

def structuredTypeScalarTest : IO Unit := do
  let st := IrState.empty
  let intMath := tyValueElem (math := .int (.set [1, 2, 3]))
  expectTypeMembership "math integer finite-set positive" intMath st (.math 2) true
  expectTypeMembership "math integer finite-set negative" intMath st (.math 4) false
  expectTypeMembership "math integer finite-set rejects fraction" intMath st (.math { num := 3, den := 2 }) false
  let posNumber := tyValueElem (number := { finite := .sign { neg := false, zero := false, pos := true }, inf := { pos := [] }, nan := false })
  expectTypeMembership "number positive-sign positive" posNumber st (.number 1.5) true
  expectTypeMembership "number positive-sign rejects zero" posNumber st (.number 0.0) false
  let infinityOnly := tyValueElem (infinity := { pos := [true] })
  expectTypeMembership "positive infinity finite-set" infinityOnly st (.infinity true) true
  expectTypeMembership "negative infinity finite-set" infinityOnly st (.infinity false) false
  let trueOnly := tyValueElem (bool := { set := [true] })
  expectTypeMembership "boolean finite-set positive" trueOnly st (.bool true) true
  expectTypeMembership "boolean finite-set negative" trueOnly st (.bool false) false
  let enumSet := tyValueElem (enumv := .fin ["unused"])
  expectTypeMembership "enum finite-set positive" enumSet st (.enum "unused") true
  expectTypeMembership "enum finite-set negative" enumSet st (.enum "used") false
  let bigIntOnly := tyValueElem (bigInt := true)
  expectTypeMembership "bigint flag positive" bigIntOnly st (.bigint 3) true
  expectTypeMembership "bigint flag rejects number" bigIntOnly st (.number 3.0) false

def structuredTypeHeapTest : IO Unit := do
  let typeOfProbes : List (Expr × String) := [
    (.record "Symbol" [("Description", .str "hello")], "Symbol"),
    (.record "Object" [], "Object"),
    (.record "Int8Array" [], "Object"),
    (.list [], "SpecType"),
    (.map (.surface "String") (.surface "Number") [], "SpecType"),
    (.record "CompletionRecord" [], "SpecType"),
    (.record "SymbolObject" [], "Object")
  ]
  for (expr, expected) in typeOfProbes do
    match evalExpr Program.empty 100 IrState.empty (.typeOf expr) with
    | .ok (.str actual, st) =>
      assertBool (actual == expected) s!"heap typeof expected {expected}, got {actual}"
      assertBool (st.nextAddr == 1) "typeof preserves operand allocation"
    | _ => fail s!"heap typeof failed for {expected} probe"
  let dangling := IrState.empty.defineLocal "missing" (.addr 0)
  match evalExpr (error := EvalError) Program.empty 100 dangling (.typeOf (.ref (.var (.name "missing")))) with
  | .error (.infrastructureFailure "ETypeOf.dangling-heap-address") => pure ()
  | _ => fail "typeof treated an invalid address as a value"
  let positiveMath := tyValueElem (math := .sign { neg := false, zero := false, pos := true })
  let listTy := tyValueElem (list := .elem positiveMath)
  let (listAddr, st1) := IrState.empty.alloc (.list [.math 1, .math 2])
  expectTypeMembership "list recursive containment positive" listTy st1 listAddr true
  let (badListAddr, st2) := st1.alloc (.list [.math 1, .math (MathNumber.ofInt (-1))])
  expectTypeMembership "list recursive containment negative" listTy st2 badListAddr false
  let recordTy := tyValueElem (record := .elem [("R", .mk [("x", .mk positiveMath false)])])
  let (recordAddr, st3) := st2.alloc (.record "R" [("x", .math 1)])
  expectTypeMembership "record exact-type field positive" recordTy st3 recordAddr true
  let (badRecordAddr, st4) := st3.alloc (.record "R" [("x", .math (MathNumber.ofInt (-1)))])
  expectTypeMembership "record exact-type field negative" recordTy st4 badRecordAddr false
  let (missingRecordAddr, st5) := st4.alloc (.record "R" [])
  expectTypeMembership "record required missing field" recordTy st5 missingRecordAddr false
  let completionTy := tyValueElem (record := .elem [("CompletionRecord", .mk [])])
  let (normalCompletionAddr, st6) := st5.alloc (.record "NormalCompletion" [])
  expectTypeMembership "record manual-model subtype positive" completionTy st6 normalCompletionAddr true
  let (unrelatedAddr, st7) := st6.alloc (.record "SubR" [("x", .math 1)])
  expectTypeMembership "unrelated record names have no relation" recordTy st7 unrelatedAddr false
  let (sibling, st8) := st7.alloc (.record "BreakCompletion" [("Type", .enum "normal"), ("Value", .undef), ("Target", .enum "empty")])
  let tagTy := tyValueElem (enumv := .fin ["normal"])
  let overlap := tyValueElem (record := .elem [("NormalCompletion", .mk [("Type", .mk tagTy false)])])
  match esmetaTypeCheck st8 (.value overlap) sibling with
  | .error (.unsupportedConstructor "typeCheck.record-fieldmap-non-top-overlap") => pure ()
  | _ => fail "record with overlapping non-top refinements must produce the named boundary"

def astParentLinkTest : IO Unit := do
  let parentId : AstNodeId := { origin := "smoke", index := 0 }
  let childId : AstNodeId := { origin := "smoke", index := 1 }
  let child : AstValue := .syntactic "Child" [] 0 [] none (some childId)
  let parent : AstValue := .syntactic "Parent" [] 0 [some child] none (some parentId)
  let program : Program := { Program.empty with
    astNodes := [(childId, child), (parentId, parent)]
    astParents := [(childId, parentId)] }
  let st := IrState.empty.defineLocal "ast" (.ast child)
  match evalExpr program 100 st (.ref (.field (.var (.name "ast")) (.str "parent"))) with
  | .ok (.ast actual, _) =>
    unless actual.nodeId == some parentId do fail "AST parent-link returned the wrong object"
  | _ => fail "AST parent-link lookup failed"
  let rootState := IrState.empty.defineLocal "ast" (.ast parent)
  match evalExpr (error := EvalError) program 100 rootState (.ref (.field (.var (.name "ast")) (.str "parent"))) with
  | .error .invalidField => pure ()
  | _ => fail "AST root parent must remain invalidField"

def structuredTypeFaultTest : IO Unit := do
  match esmetaTypeCheck IrState.empty (.unknown (some "ExampleUnknown")) (.bool true) with
  | .error (.unsupportedConstructor _) => pure ()
  | _ => fail "UnknownTy did not remain an explicit unsupported boundary"
  let astTy := tyValueElem (ast := .simple ["Expression"])
  let leaf : AstValue := .syntactic "Expression" [] 0 [] none none
  let chained : AstValue := .syntactic "ChainParent" [] 0 [some leaf] none none
  expectTypeMembership "AST chain production type positive" astTy IrState.empty (.ast chained) true
  expectTypeMembership "AST chain production type negative" astTy IrState.empty (.ast (.syntactic "Other" [] 0 [] none none)) false
  let detailTy := tyValueElem (ast := .detail "Expression" 2)
  expectTypeMembership "AST detail positive" detailTy IrState.empty (.ast (.syntactic "Expression" [] 2 [] none none)) true
  expectTypeMembership "AST detail negative" detailTy IrState.empty (.ast (.syntactic "Expression" [] 1 [] none none)) false

def unsupportedClassificationTest : IO Unit := do
  let probes := [
    binaryOp .band (.number 7.0) (.number 2.0),
    binaryOp .pow (.math 2) (.math { num := 1, den := 2 })
  ]
  for probe in probes do
    match probe with
    | .error (.unsupportedConstructor _) => pure ()
    | _ => fail "defined-but-unimplemented numeric subdomain was misclassified"

def expectToStrConversion (label : String) (valueExpr : Expr) (radixExpr : Option Expr) (expected : String) : IO Unit := do
  match evalExpr Program.empty 200 IrState.empty (.convert (.toStr radixExpr) valueExpr) with
  | .ok (.str actual, _) =>
    unless actual == expected do
      fail s!"{label}: expected {expected}, got {actual}"
  | .ok _ => fail s!"{label}: non-string result"
  | .error err => fail s!"{label}: conversion rejected with {repr err}"


def stringToNumberConversionTest : IO Unit := do
  let entries : List (NumberOracleRequest × UInt64) := [
    (.fromMath 0 1, 0x0),
    (.fromMath 1 1, 0x3ff0000000000000),
    (.fromMath 7 1, 0x401c000000000000),
    (.fromMath 15 1, 0x402e000000000000),
    (.fromMath 3 2, 0x3ff8000000000000),
    (.fromMath 1 2, 0x3fe0000000000000),
    (.fromMath 100 1, 0x4059000000000000),
    (.fromMath 1 100, 0x3f847ae147ae147b)
  ]
  let program : Program := { Program.empty with numberOracleResults := entries }
  let cases : List (String × UInt64) := [
    ("", 0x0),
    (" 7 ", 0x401c000000000000),
    ("0x7", 0x401c000000000000),
    ("0Xf", 0x402e000000000000),
    ("1.5", 0x3ff8000000000000),
    (".5", 0x3fe0000000000000),
    ("1e2", 0x4059000000000000),
    ("1e-2", 0x3f847ae147ae147b),
    ("-0", 0x8000000000000000),
    ("Infinity", 0x7ff0000000000000),
    ("-Infinity", 0xfff0000000000000),
    ("abc", 0x7ff8000000000000),
    ("--1", 0x3ff0000000000000)
  ]
  for (input, expected) in cases do
    match evalExpr program 100 IrState.empty (.convert .toNumber (.str input)) with
    | .ok (.number actual, _) =>
      unless floatBinary64 actual == expected do
        fail s!"StringToNumber {input}: expected {expected}, got {floatBinary64 actual}"
    | .ok _ => fail s!"StringToNumber {input}: non-number result"
    | .error err => fail s!"StringToNumber {input}: rejected with {repr err}"

def numberToStringConversionTest : IO Unit := do
  expectToStrConversion "decimal half" (.number 0.5) none "0.5"
  expectToStrConversion "decimal negative half" (.number (-0.5)) none "-0.5"
  expectToStrConversion "decimal tenth" (.number 0.1) none "0.1"
  expectToStrConversion "decimal third" (.number (1.0 / 3.0)) none "0.3333333333333333"
  expectToStrConversion "decimal positional exponent boundary" (.number 100000000000000000000.0) none "100000000000000000000"
  expectToStrConversion "decimal exponential positive boundary" (.number 1000000000000000000000.0) none "1e+21"
  expectToStrConversion "decimal exponential negative boundary" (.number 0.0000001) none "1e-7"
  expectToStrConversion "decimal zero" (.number 0.0) none "0"
  expectToStrConversion "number radix16 byte" (.number 255.0) (some (.math (.ofInt 16))) "ff"
  expectToStrConversion "bigint radix16 byte" (.bigint 255) (some (.math (.ofInt 16))) "ff"
  expectToStrConversion "string identity" (.str "already") none "already"
  expectToStrConversion "positive Number infinity" (.number (1.0 / 0.0)) none "Infinity"
  expectToStrConversion "negative Number infinity" (.number (-1.0 / 0.0)) none "-Infinity"
  for positive in [true, false] do
    match evalExpr (error := EvalError) Program.empty 200 IrState.empty (.convert (.toStr none) (.infinity positive)) with
    | .error .invalidConversion => pure ()
    | _ => fail "ToStr accepted Math infinity"

def sourceTextTest : IO Unit := do
  let shape : RhsShape := { production := "Outer", rhsIdx := 0, children := [("Inner", false)], symbols := [RhsSymbol.terminal "(", RhsSymbol.nonterminal "Inner", RhsSymbol.terminal ")"] }
  let inner : RhsShape := { production := "Inner", rhsIdx := 0, children := [("Lex", false)], symbols := [RhsSymbol.nonterminal "Lex"] }
  let program : Program := { funcs := .empty, grammar := [shape, inner] }
  let astExpr := Expr.syntactic "Outer" [] 0 [some (Expr.syntactic "Inner" [] 0 [some (Expr.lexical "Lex" (.str "x"))])]
  match evalExpr program 100 IrState.empty (.sourceText astExpr) with
  | .ok (.str "( x )", _) => pure ()
  | _ => fail "ESourceText grammar-aware stringification failed"
  let captured := AstValue.syntactic "Outer" [] 0 [some (.lexical "Lex" "ignored" none)] (some "exactly\n  spaced") none
  let st := IrState.empty.defineLocal "ast" (.ast captured)
  match evalExpr program 100 st (.sourceText (.ref (.var (.name "ast")))) with
  | .ok (.str "exactly\n  spaced", _) => pure ()
  | _ => fail "ESourceText captured source text was not preserved"
  match evalExpr (error := EvalError) program 100 IrState.empty (.sourceText .undef) with
  | .error (.typeMismatch _) => pure ()
  | _ => fail "ESourceText non-AST type fault was not preserved"


def parseOracleTest : IO Unit := do
  let parsed : AstValue := .syntactic "Identifier" [] 0 [some (.lexical "IdentifierName \\ (ReservedWord)" "x" none)] none none
  let stringRequest : ParseOracleRequest := { source := "x", production := "Identifier", params := [], clearLoc := true }
  let program : Program := { Program.empty with parseOracleResults := [(stringRequest, some parsed)] }
  match evalExpr program 100 IrState.empty (.parse (.str "x") (.grammarSymbol "Identifier" [])) with
  | .ok (.ast actual, _) =>
    match actual, parsed with
    | .syntactic an aa ar _ _ _, .syntactic en ea er _ _ _ =>
      unless an == en && aa == ea && ar == er do fail "EParse string oracle result was not returned"
    | _, _ => fail "EParse string oracle result shape changed"
  | _ => fail "EParse string oracle success was rejected"

  let cover : AstValue := .syntactic "Cover" [false, true] 0 [] (some " a + b ") none
  let astRequest : ParseOracleRequest := { source := " a + b ", production := "Target", params := [false, true], clearLoc := false }
  let targetAst : AstValue := .syntactic "Target" [false, true] 0 [] (some " a + b ") none
  let astProgram : Program := { Program.empty with parseOracleResults := [(astRequest, some targetAst)] }
  let st := IrState.empty.defineLocal "cover" (.ast cover)
  match evalExpr astProgram 100 st (.parse (.ref (.var (.name "cover"))) (.grammarSymbol "Target" [])) with
  | .ok (.ast (.syntactic "Target" [false, true] 0 _ _ _), _) => pure ()
  | _ => fail "EParse AST oracle key did not preserve exact source and input grammar args"
  let overrideRequest : ParseOracleRequest := { source := " a + b ", production := "Target", params := [true], clearLoc := false }
  let overrideProgram : Program := { Program.empty with parseOracleResults := [(overrideRequest, some targetAst)] }
  match evalExpr overrideProgram 100 st (.parse (.ref (.var (.name "cover"))) (.grammarSymbol "Target" [true])) with
  | .ok (.ast (.syntactic "Target" _ 0 _ _ _), _) => pure ()
  | _ => fail "EParse explicit grammar args did not override input AST args"

  let failureProgram : Program := { Program.empty with parseOracleResults := [(stringRequest, none)] }
  match evalExpr failureProgram 100 IrState.empty (.parse (.str "x") (.grammarSymbol "Identifier" [])) with
  | .ok (.addr addr, st1) =>
    match st1.lookupHeap addr with
    | some (.list []) => pure ()
    | _ => fail "EParse producer parse failure did not allocate an empty error list"
  | _ => fail "EParse producer parse failure was misclassified"
  match evalExpr Program.empty 100 IrState.empty (.parse .undef (.grammarSymbol "Identifier" [])) with
  | .ok (.addr addr, st1) =>
    match st1.lookupHeap addr with
    | some (.list []) => pure ()
    | _ => fail "EParse invalid parse source did not allocate an empty error list"
  | _ => fail "EParse invalid parse source was misclassified"
  match evalExpr (error := EvalError) Program.empty 100 IrState.empty (.parse (.str "x") (.grammarSymbol "Identifier" [])) with
  | .error (.hostBoundary _) => pure ()
  | _ => fail "EParse missing oracle result was silently accepted"


def mathCanonicalTest : IO Unit := do
  let half := MathNumber.add { num := 1, den := 4 } { num := 1, den := 4 }
  assertBool (half.num == 1 && half.den == 2) "Math addition did not canonicalize a repeated common factor"
  let product := MathNumber.mul { num := 2, den := 3 } { num := 3, den := 4 }
  assertBool (product.num == 1 && product.den == 2) "Math multiplication did not canonicalize cross-cancelling factors"
  let quotient := MathNumber.div { num := 2, den := 3 } { num := 4, den := 5 }
  assertBool (quotient.num == 5 && quotient.den == 6) "Math division did not canonicalize cross-cancelling factors"
  match mathOfBinary64 0.5 with
  | some x => assertBool (x.num == 1 && x.den == 2) "exact binary64 conversion did not canonicalize a power-of-two denominator"
  | none => fail "exact binary64 conversion rejected one-half"
  let conversion := Expr.convert .toNumber (.binary .div (.math 2) (.math 2))
  match evalExpr (error := EvalError) Program.empty 100 IrState.empty conversion with
  | .error (.numberOracle (.fromMath num den)) =>
    assertBool (num == 1 && den == 1) "Math-to-Number oracle key used an unnormalized quotient"
  | _ => fail "Math-to-Number accepted a quotient without a JVM reply"
  let literalConversion := Expr.convert .toNumber (.math { num := 2, den := 2 })
  match evalExpr (error := EvalError) Program.empty 100 IrState.empty literalConversion with
  | .error (.numberOracle (.fromMath num den)) =>
    assertBool (num == 1 && den == 1) "Math-to-Number oracle key used an unnormalized literal"
  | _ => fail "Math-to-Number accepted an unnormalized literal without a JVM reply"
  let unreducedTerminating := Expr.convert .toNumber (.math { num := 3, den := 6 })
  match evalExpr (error := EvalError) Program.empty 100 IrState.empty unreducedTerminating with
  | .error (.numberOracle (.fromMath num den)) =>
    assertBool (num == 1 && den == 2) "Math-to-Number treated an unreduced terminating denominator as non-terminating"
  | _ => fail "Math-to-Number accepted an unreduced terminating literal without a JVM reply"

def exactMathConversionTest : IO Unit := do
  match evalExpr Program.empty 50 IrState.empty (.convert .toMath (.number 0.1)) with
  | .ok (.math value, _) =>
    unless MathNumber.eq value { num := 3602879701896397, den := 36028797018963968 } do
      fail "binary64 0.1 was not converted to its exact binary rational"
  | _ => fail "finite binary64 ToMath was rejected"
  match evalExpr Program.empty 50 IrState.empty (.convert .toMath (.number (-0.5))) with
  | .ok (.math value, _) =>
    unless MathNumber.eq value { num := -1, den := 2 } do
      fail "negative finite binary64 ToMath lost its exact value"
  | _ => fail "negative finite binary64 ToMath was rejected"
  match evalExpr (error := EvalError) Program.empty 50 IrState.empty (.convert .toMath (.number (1.0 / 0.0))) with
  | .error .invalidConversion => pure ()
  | _ => fail "nonfinite binary64 ToMath was misclassified"

def numericValueLexicalTest : IO Unit := do
  let eval (text : String) : Except EvalError Value :=
    match evalLexicalSdo Program.empty IrState.empty "NumericLiteral" "NumericValue" text with
    | .ok (value, _) => .ok value
    | .error error => .error error
  -- ESMeta NumericValue is Number(Math(text).toDouble); 10e10000 rounds to
  -- +Infinity, the pinned S9.3.1_A6 literal that used to be refused.
  match eval "10e10000" with
  | .ok (.number value) =>
    assertBool (value.isInf && value > 0) "large positive decimal literal did not round to +Infinity"
  | _ => fail "large positive decimal literal was not a Number"
  match eval "10E10000" with
  | .ok (.number value) =>
    assertBool (value.isInf && value > 0) "large uppercase-exponent decimal literal did not round to +Infinity"
  | _ => fail "large uppercase-exponent decimal literal was not a Number"
  match eval "0x10" with
  | .ok (.number value) => assertBool (value == 16.0) "hexadecimal NumericValue did not stay exact"
  | _ => fail "hexadecimal NumericValue was not a Number"
  match eval "123n" with
  | .ok (.bigint value) => assertBool (value == 123) "BigInt NumericValue did not stay exact"
  | _ => fail "BigInt NumericValue was not a BigInt"

def corpusBoundTest : IO Unit := do
  assertBool (corpusMachineFuel 2364499 == 24000000 + 32 * 2364499)
    "corpus machine fuel did not cover the reference call count"
  let requestN (program : Program) : Except EvalError Unit :=
    let n := program.numberOracleResults.length
    if n < 600 then .error (.numberOracle (.fromMath (Int.ofNat n) 1)) else .ok ()
  let resolve : ResolveNumberOracle := fun _ => pure (.ok 0x0)
  let (result, program) ← runWithNumberOracleAcc resolve requestN corpusNumberOracleBudget Program.empty
  match result with
  | .ok () =>
    assertBool (program.numberOracleResults.length == 600)
      "corpus number oracle budget did not admit 600 distinct requests"
  | .error error => fail s!"corpus number oracle budget rejected a pinned request count: {repr error}"

def main : IO Unit := do
  let tests : List (IO Unit) := [
    arithmeticTest,
    booleanTest,
    invalidTypeTest,
    eyetTest,
    listMutationTest,
    whileTest,
    nonCallableFaultTest,
    hostBoundaryTest,
    mutantSensitivityTest,
    shortCircuitTest,
    closureCallTest,
    closureCaptureTest,
    arityFaultTest,
    closureArgumentOrderTest,
    callerLocalsRestoredTest,
    recursiveClosureTest,
    infinityArithmeticTest,
    numericEqualDomainTest,
    infinityMinMaxTest,
    variadicConcatTest,
    negativeZeroLtTest,
    assertPreservationTest,
    assertPositiveTest,
    assertUnsupportedSkippedTest,
    fuelTest,
    ifTest,
    fieldMutationTest,
    astFieldAccessTest,
    astParentLinkTest,
    sdoExactSubIdxTest,
    sdoChainExactTest,
    sdoDefaultTest,
    sdoFaultTest,
    sdoSubIdxBitOrderTest,
    sdoLexicalTest,
    keysInsertionOrderTest,
    keysIntSortedTest,
    numericIeeeEdgeTest,
    astIdentityEqualityTest,
    sdoEvaluationOrderFaultTest,
    exactNumericOperatorTest,
    unsupportedClassificationTest,
    stringToNumberConversionTest,
    numberToStringConversionTest,
    numericValueLexicalTest,
    corpusBoundTest,
    mathCanonicalTest,
    exactMathConversionTest,
    sourceTextTest,
    parseOracleTest,
    structuredTypeScalarTest,
    structuredTypeHeapTest,
    structuredTypeFaultTest
  ]
  for test in tests do test
  IO.println s!"SMOKE PASS: {tests.length}/{tests.length}"
