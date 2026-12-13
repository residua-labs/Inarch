import EsmetaIR.Proofs.Binary
import EsmetaIR.Machine
import Lean

open EsmetaIR

run_cmd Lean.Elab.Command.liftCoreM do
  for (operator, reduction, evaluator) in [
      ("And", ``Proofs.binaryAnd, ``Proofs.evalBinaryAnd),
      ("Or", ``Proofs.binaryOr, ``Proofs.evalBinaryOr),
      ("Xor", ``Proofs.binaryXor, ``Proofs.evalBinaryXor),
      ("Equal", ``Proofs.binaryEqual, ``Proofs.evalBinaryEqual),
      ("Add", ``Proofs.binaryAdd, ``Proofs.evalBinaryAdd),
      ("Sub", ``Proofs.binarySub, ``Proofs.evalBinarySub),
      ("Mul", ``Proofs.binaryMul, ``Proofs.evalBinaryMul),
      ("Div", ``Proofs.binaryDiv, ``Proofs.evalBinaryDiv),
      ("Lt", ``Proofs.binaryLt, ``Proofs.evalBinaryLt),
      ("Mod", ``Proofs.binaryMod, ``Proofs.evalBinaryMod),
      ("BAnd", ``Proofs.binaryBAnd, ``Proofs.evalBinaryBAnd),
      ("BOr", ``Proofs.binaryBOr, ``Proofs.evalBinaryBOr),
      ("BXOr", ``Proofs.binaryBXOr, ``Proofs.evalBinaryBXOr),
      ("LShift", ``Proofs.binaryLShift, ``Proofs.evalBinaryLShift),
      ("RShift", ``Proofs.binaryRShift, ``Proofs.evalBinaryRShift)] do
    for name in [reduction, evaluator] do
      let some (.thmInfo _) := (← Lean.getEnv).find? name
        | throwError "expected a theorem for bop.{operator}"
      let axioms ← Lean.collectAxioms name
      unless axioms.all (fun dependency => dependency == ``propext || dependency == ``Quot.sound) do
        throwError "{name} uses an unapproved axiom: {axioms}"
    Lean.logInfo m!"R15 PROOF bop.{operator} {evaluator}"

private def containsMarker (marker : String) (present : Bool) : Expr :=
  .contains (.list [.str marker]) (.str (if present then marker else "absent"))

private def encodeResult : Value → Option String
  | .bool value => some s!"{value}"
  | .math value =>
    let normalized := value.normalize
    some s!"Math:{normalized.num}/{normalized.den}"
  | .number value => some s!"Number:{(floatBinary64 value).toNat}"
  | .bigint value => some s!"BigInt:{value}"
  | .infinity positive => some s!"Infinity:{positive}"
  | _ => none

private def evaluateBinaryCase (machine : Bool) (expression : Expr) : EvalResult := do
  if !machine then return ← evalExpr Program.empty 8 IrState.empty expression
  let entry : Func := ⟨true, .absOp, "Probe", [], .surface "Unknown", .return_ expression, false⟩
  let program := { Program.empty with funcs := [entry] }
  let finished ← runMachineFunction 20 8 program entry.name []
  let some ctx := finished.currentContext | throw (.infrastructureFailure "missing binary probe context")
  let some value := ctx.returnValue | throw (.infrastructureFailure "missing binary probe return")
  pure (value, finished.toIrState ctx)

private def runBinaryCases (machine : Bool) (operator : String) (op : BOp)
    (cases : List (String × Expr × Expr × List String)) : IO Unit := do
  for (label, left, right, allocations) in cases do
    let result ← match evaluateBinaryCase machine (.binary op left right) with
      | .ok (value, next) =>
        unless next.nextAddr == allocations.length do
          throw (IO.userError s!"{operator} allocated a different number of lists in {label}")
        for index in [:allocations.length] do
          let marker := allocations[index]!
          let some (.list [.str stored]) := next.lookupHeap index
            | throw (IO.userError s!"{operator} lost an allocated list in {label}")
          unless stored == marker do
            throw (IO.userError s!"{operator} changed allocation order in {label}")
        let some encoded := encodeResult value
          | throw (IO.userError s!"{operator} returned an unexpected value in {label}")
        pure encoded
      | .error .invalidBinaryOperation => pure "invalid-binary"
      | .error (.invalidCodeUnitLt unit numerator denominator first) =>
        pure s!"invalid-codeunit-lt:{unit}:Math:{numerator}/{denominator}:{first}"
      | .error (.unsupportedConstructor message) => pure message
      | .error error => throw (IO.userError s!"unexpected {operator} refusal in {label}: {repr error}")
    IO.println s!"{operator}\t{label}\t{result}\t{allocations.length}"

private def logicalCases (machine : Bool) (operator : String) (op : BOp) (trigger : Bool) : IO Unit := do
  let shortCircuit := Expr.bool trigger
  let evaluateRight := Expr.bool (!trigger)
  let leftFault := Expr.yet "left"
  let rightFault := Expr.yet "right"
  let scalar := Expr.str "scalar"
  let rightEffect := containsMarker "right" trigger
  let cases : List (String × Expr × Expr × List String) := [
    ("short-circuit", shortCircuit, rightFault, []),
    ("retain-left-effects", containsMarker "left" trigger, rightEffect, ["left"]),
    ("retain-both-effects", containsMarker "left" (!trigger), rightEffect, ["left", "right"]),
    (s!"both-{!trigger}", evaluateRight, evaluateRight, []),
    ("right-fault", evaluateRight, rightFault, []),
    ("left-fault", leftFault, rightFault, []),
    ("evaluate-before-type-fault", scalar, rightFault, []),
    ("bad-left", scalar, evaluateRight, []),
    ("bad-right", evaluateRight, scalar, [])]
  runBinaryCases machine operator op cases

private def xorCases (machine : Bool) : IO Unit :=
  runBinaryCases machine "Xor" .xor [
    ("false-false", .bool false, .bool false, []),
    ("false-true", .bool false, .bool true, []),
    ("true-false", .bool true, .bool false, []),
    ("true-true", .bool true, .bool true, []),
    ("retain-both-effects", containsMarker "left" true, containsMarker "right" false, ["left", "right"]),
    ("false-right-fault", .bool false, .yet "right", []),
    ("true-right-fault", .bool true, .yet "right", []),
    ("left-fault", .yet "left", .yet "right", []),
    ("evaluate-before-type-fault", .str "scalar", .yet "right", []),
    ("bad-left", .str "scalar", .bool false, []),
    ("bad-right", .bool false, .str "scalar", [])]

private def equalCases (machine : Bool) : IO Unit :=
  let one := Expr.math (MathNumber.ofInt 1)
  let large := Expr.bigint 9007199254740993
  let adjacent := Expr.bigint 9007199254740992
  let nan := Expr.number (binary64Float 0x7ff8000000000042)
  let positiveZero := Expr.number (binary64Float 0)
  let negativeZero := Expr.number (binary64Float 0x8000000000000000)
  let positiveInfinity := Expr.infinity true
  let negativeInfinity := Expr.infinity false
  runBinaryCases machine "Equal" .equal [
    ("math-same", one, .math { num := 100, den := 100 }, []),
    ("math-different", one, .math { num := 10001, den := 10000 }, []),
    ("number-same", .number 2.5, .number 2.5, []),
    ("number-different", .number 2.5, .number 2.25, []),
    ("signed-zero", negativeZero, positiveZero, []),
    ("nan", nan, nan, []),
    ("number-infinity", .number (binary64Float 0x7ff0000000000000),
      .number (binary64Float 0x7ff0000000000000), []),
    ("bigint-same", large, large, []),
    ("bigint-different", large, adjacent, []),
    ("infinity-same", negativeInfinity, negativeInfinity, []),
    ("infinity-different", positiveInfinity, negativeInfinity, []),
    ("math-positive-infinity", one, positiveInfinity, []),
    ("positive-infinity-math", positiveInfinity, one, []),
    ("math-negative-infinity", one, negativeInfinity, []),
    ("negative-infinity-math", negativeInfinity, one, []),
    ("mixed-numeric", one, .number 1, []),
    ("retain-both-effects", .sizeOf (.list [.str "left"]), .sizeOf (.list [.str "right"]),
      ["left", "right"]),
    ("left-fault", .yet "left", .yet "right", []),
    ("right-fault", one, .yet "right", []),
    ("evaluate-before-type-fault", .str "scalar", .yet "right", []),
    ("bad-left", .str "scalar", one, []),
    ("bad-right", one, .str "scalar", [])]

private def arithmeticCases (machine : Bool) (subtract : Bool) : IO Unit :=
  let one := Expr.math (MathNumber.ofInt 1)
  let fraction := Expr.math { num := 1, den := 8 }
  let wide := Expr.math (MathNumber.ofInt 123456789012345678901234567890123456789)
  let large := Expr.bigint 9007199254740993
  let negativeZero := Expr.number (binary64Float 0x8000000000000000)
  let positiveZero := Expr.number (binary64Float 0)
  let numberInf := Expr.number (binary64Float 0x7ff0000000000000)
  let numberNegInf := Expr.number (binary64Float 0xfff0000000000000)
  let largest := Expr.number (binary64Float 0x7fefffffffffffff)
  let numberNaN := Expr.number (binary64Float 0x7ff8000000000042)
  let positiveInfinity := Expr.infinity true
  let negativeInfinity := Expr.infinity false
  let (operator, op) := if subtract then ("Sub", BOp.sub) else ("Add", BOp.add)
  runBinaryCases machine operator op [
    ("decimal-fractions", .math { num := 12, den := 10 }, .math { num := -1, den := 8 }, []),
    ("wide-math-left", wide, fraction, []),
    ("wide-math-right", fraction, wide, []),
    ("number-rounding", .number 0.1, .number 0.2, []),
    ("number-negative-zero", negativeZero, if subtract then positiveZero else negativeZero, []),
    ("number-mixed-zero", negativeZero, if subtract then negativeZero else positiveZero, []),
    ("number-overflow", largest, if subtract then .number (binary64Float 0xffefffffffffffff) else largest, []),
    ("number-nan", numberNaN, .number 1, []),
    ("number-opposite-infinities", numberInf, numberNegInf, []),
    ("bigint-wide", large, .bigint 2, []),
    ("bigint-cancel", large, if subtract then large else .bigint (-9007199254740993), []),
    ("positive-infinity-math", positiveInfinity, one, []),
    ("math-positive-infinity", one, positiveInfinity, []),
    ("negative-infinity-math", negativeInfinity, one, []),
    ("math-negative-infinity", one, negativeInfinity, []),
    ("positive-infinities", positiveInfinity, positiveInfinity, []),
    ("negative-infinities", negativeInfinity, negativeInfinity, []),
    ("opposite-infinities", positiveInfinity, negativeInfinity, []),
    ("opposite-infinities-reversed", negativeInfinity, positiveInfinity, []),
    ("mixed-numeric", one, .number 1, []),
    ("retain-both-effects", .sizeOf (.list [.str "left"]), .sizeOf (.list [.str "right"]),
      ["left", "right"]),
    ("left-fault", .yet "left", .yet "right", []),
    ("right-fault", one, .yet "right", []),
    ("evaluate-before-type-fault", .str "scalar", .yet "right", []),
    ("bad-left", .str "scalar", one, []),
    ("bad-right", one, .str "scalar", [])]

private def multiplicationCases (machine : Bool) : IO Unit :=
  let one := Expr.math 1
  let negative := Expr.math { num := -1, den := 8 }
  let zero := Expr.math 0
  let wide := Expr.math (MathNumber.ofInt 123456789012345678901234567890123456789)
  let large := Expr.bigint 9007199254740993
  let negativeZero := Expr.number (binary64Float 0x8000000000000000)
  let numberInf := Expr.number (binary64Float 0x7ff0000000000000)
  let numberNegInf := Expr.number (binary64Float 0xfff0000000000000)
  let largest := Expr.number (binary64Float 0x7fefffffffffffff)
  let smallest := Expr.number (binary64Float 1)
  let numberNaN := Expr.number (binary64Float 0x7ff8000000000042)
  let positiveInfinity := Expr.infinity true
  let negativeInfinity := Expr.infinity false
  runBinaryCases machine "Mul" .mul [
    ("decimal-fractions", .math { num := 12, den := 10 }, negative, []),
    ("wide-math-left", wide, negative, []),
    ("wide-math-right", negative, wide, []),
    ("number-rounding", .number 0.1, .number 0.2, []),
    ("number-negative-zero", negativeZero, .number 2, []),
    ("number-both-negative-zero", negativeZero, negativeZero, []),
    ("number-overflow", largest, .number 2, []),
    ("number-negative-underflow", smallest, .number (-0.5), []),
    ("number-nan", numberNaN, .number 1, []),
    ("number-infinity-zero", numberInf, negativeZero, []),
    ("number-opposite-infinities", numberInf, numberNegInf, []),
    ("bigint-wide", large, .bigint 2, []),
    ("bigint-negative", large, .bigint (-2), []),
    ("bigint-zero", large, .bigint 0, []),
    ("positive-infinity-positive", positiveInfinity, one, []),
    ("positive-positive-infinity", one, positiveInfinity, []),
    ("positive-infinity-negative", positiveInfinity, negative, []),
    ("negative-positive-infinity", negative, positiveInfinity, []),
    ("negative-infinity-positive", negativeInfinity, one, []),
    ("positive-negative-infinity", one, negativeInfinity, []),
    ("negative-infinity-negative", negativeInfinity, negative, []),
    ("negative-negative-infinity", negative, negativeInfinity, []),
    ("positive-infinities", positiveInfinity, positiveInfinity, []),
    ("negative-infinities", negativeInfinity, negativeInfinity, []),
    ("opposite-infinities", positiveInfinity, negativeInfinity, []),
    ("opposite-infinities-reversed", negativeInfinity, positiveInfinity, []),
    ("infinity-zero", positiveInfinity, zero, []),
    ("zero-infinity", zero, negativeInfinity, []),
    ("mixed-numeric", one, .number 1, []),
    ("retain-both-effects", .sizeOf (.list [.str "left"]), .sizeOf (.list [.str "right"]),
      ["left", "right"]),
    ("left-fault", .yet "left", .yet "right", []),
    ("right-fault", one, .yet "right", []),
    ("evaluate-before-type-fault", .str "scalar", .yet "right", []),
    ("bad-left", .str "scalar", one, []),
    ("bad-right", one, .str "scalar", [])]

private def divisionCases (machine : Bool) : IO Unit :=
  let one := Expr.math 1
  let three := Expr.math 3
  let zero := Expr.math 0
  let large := Expr.bigint 9007199254740993
  let negativeZero := Expr.number (binary64Float 0x8000000000000000)
  let numberInf := Expr.number (binary64Float 0x7ff0000000000000)
  let largest := Expr.number (binary64Float 0x7fefffffffffffff)
  let smallest := Expr.number (binary64Float 1)
  let numberNaN := Expr.number (binary64Float 0x7ff8000000000042)
  let positiveInfinity := Expr.infinity true
  let negativeInfinity := Expr.infinity false
  runBinaryCases machine "Div" .div [
    ("finite", .math { num := 125, den := 10 }, .math { num := 2, den := 5 }, []),
    ("finite-wide", .math (MathNumber.ofInt 20000000000000000000000000000000000000002), .math 2, []),
    ("decimal128", one, three, []),
    ("decimal128-negative", .math 2, .math (MathNumber.ofInt (-3)), []),
    ("math-zero-dividend", zero, three, []),
    ("math-zero-divisor", one, zero, []),
    ("number-rounding", .number 0.1, .number 0.3, []),
    ("number-negative-zero", negativeZero, .number 2, []),
    ("number-negative-infinity", .number 1, negativeZero, []),
    ("number-positive-infinity", .number 1, .number 0, []),
    ("number-zero-zero", .number 0, negativeZero, []),
    ("number-infinity-infinity", numberInf, numberInf, []),
    ("number-underflow", smallest, .number (-2), []),
    ("number-overflow", largest, .number 0.5, []),
    ("number-nan", numberNaN, .number 1, []),
    ("bigint-wide", large, .bigint 2, []),
    ("bigint-negative-dividend", .bigint (-7), .bigint 3, []),
    ("bigint-negative-divisor", .bigint 7, .bigint (-3), []),
    ("bigint-zero-dividend", .bigint 0, large, []),
    ("bigint-zero-divisor", large, .bigint 0, []),
    ("infinity-math", positiveInfinity, one, []),
    ("math-infinity", one, negativeInfinity, []),
    ("infinity-infinity", positiveInfinity, negativeInfinity, []),
    ("mixed-numeric", one, .number 1, []),
    ("retain-both-effects", .sizeOf (.list [.str "left"]), .sizeOf (.list [.str "right"]),
      ["left", "right"]),
    ("left-fault", .yet "left", .yet "right", []),
    ("right-fault", one, .yet "right", []),
    ("evaluate-before-type-fault", .str "scalar", .yet "right", []),
    ("bad-left", .str "scalar", one, []),
    ("bad-right", one, .str "scalar", [])]

private def lessThanCases (machine : Bool) : IO Unit :=
  let one := Expr.math 1
  let fraction := Expr.math { num := 3, den := 2 }
  let large := Expr.bigint 9007199254740993
  let negativeZero := Expr.number (binary64Float 0x8000000000000000)
  let positiveZero := Expr.number (binary64Float 0)
  let numberNaN := Expr.number (binary64Float 0x7ff8000000000042)
  let positiveInfinity := Expr.infinity true
  let negativeInfinity := Expr.infinity false
  runBinaryCases machine "Lt" .lt [
    ("math-fractions", .math { num := -21, den := 10 }, .math { num := -2, den := 1 }, []),
    ("math-equal", fraction, .math { num := 15, den := 10 }, []),
    ("math-wide", .math (MathNumber.ofInt 123456789012345678901234567890123456788),
      .math (MathNumber.ofInt 123456789012345678901234567890123456789), []),
    ("finite-number", .number 0.1, .number 0.2, []),
    ("negative-positive-zero", negativeZero, positiveZero, []),
    ("positive-negative-zero", positiveZero, negativeZero, []),
    ("negative-negative-zero", negativeZero, negativeZero, []),
    ("number-nan-left", numberNaN, .number 1, []),
    ("number-nan-right", .number 1, numberNaN, []),
    ("number-negative-infinity", .number (binary64Float 0xfff0000000000000), .number 1, []),
    ("number-positive-infinity", .number 1, .number (binary64Float 0x7ff0000000000000), []),
    ("bigint-wide", .bigint 9007199254740992, large, []),
    ("bigint-negative", .bigint (-9007199254740993), .bigint (-9007199254740992), []),
    ("bigint-equal", large, large, []),
    ("negative-infinity-math", negativeInfinity, one, []),
    ("math-positive-infinity", one, positiveInfinity, []),
    ("positive-infinity-math", positiveInfinity, one, []),
    ("math-negative-infinity", one, negativeInfinity, []),
    ("negative-positive-infinity", negativeInfinity, positiveInfinity, []),
    ("positive-negative-infinity", positiveInfinity, negativeInfinity, []),
    ("positive-infinities", positiveInfinity, positiveInfinity, []),
    ("negative-infinities", negativeInfinity, negativeInfinity, []),
    ("codeunit-math", .codeUnit 55296, fraction, []),
    ("math-codeunit", fraction, .codeUnit 55296, []),
    ("mixed-numeric", one, .number 1, []),
    ("retain-both-effects", .sizeOf (.list [.str "left"]), .sizeOf (.list [.str "right"]),
      ["left", "right"]),
    ("left-fault", .yet "left", .yet "right", []),
    ("right-fault", one, .yet "right", []),
    ("evaluate-before-type-fault", .str "scalar", .yet "right", []),
    ("bad-left", .str "scalar", one, []),
    ("bad-right", one, .str "scalar", [])]

private def moduloCases (machine : Bool) : IO Unit :=
  let one := Expr.math 1
  let zero := Expr.math 0
  let large := Expr.bigint 9007199254740993
  let negativeZero := Expr.number (binary64Float 0x8000000000000000)
  let numberNaN := Expr.number (binary64Float 0x7ff8000000000042)
  let positiveInf := Expr.number (binary64Float 0x7ff0000000000000)
  let negativeInf := Expr.number (binary64Float 0xfff0000000000000)
  let smallest := Expr.number (binary64Float 1)
  let smallestNegative := Expr.number (binary64Float 0x8000000000000001)
  let largest := Expr.number (binary64Float 0x7fefffffffffffff)
  runBinaryCases machine "Mod" .mod [
    ("math-fraction", .math { num := 55, den := 10 }, .math { num := 125, den := 100 }, []),
    ("math-negative-dividend", .math { num := -57, den := 10 }, .math { num := 125, den := 100 }, []),
    ("math-negative-divisor", .math { num := 57, den := 10 }, .math { num := -125, den := 100 }, []),
    ("math-both-negative", .math { num := -57, den := 10 }, .math { num := -125, den := 100 }, []),
    ("math-wide", .math (MathNumber.ofInt 123456789012345678901234567890123456789), .math 3, []),
    ("math-zero-divisor", one, zero, []),
    ("number-positive", .number 5.75, .number 2.5, []),
    ("number-negative-dividend", .number (-5.75), .number 2.5, []),
    ("number-negative-divisor", .number 5.75, .number (-2.5), []),
    ("number-negative-zero", negativeZero, .number 2, []),
    ("number-negative-exact", .number (-6), .number 3, []),
    ("number-zero-divisor", .number 1, negativeZero, []),
    ("number-infinite-dividend", positiveInf, .number 2, []),
    ("number-infinite-divisor", .number (-1), positiveInf, []),
    ("number-negative-infinite-divisor", .number 1, negativeInf, []),
    ("number-nan-dividend", numberNaN, .number 1, []),
    ("number-nan-divisor", .number 1, numberNaN, []),
    ("number-aligned", largest, .number 0.875, []),
    ("number-underflow-positive-divisor", smallestNegative, .number 0.5, []),
    ("number-underflow-negative-divisor", smallest, .number (-0.5), []),
    ("bigint-wide", large, .bigint 7, []),
    ("bigint-negative-dividend", .bigint (-7), .bigint 3, []),
    ("bigint-negative-divisor", .bigint 7, .bigint (-3), []),
    ("bigint-zero-divisor", large, .bigint 0, []),
    ("infinity-math", .infinity true, one, []),
    ("math-infinity", one, .infinity false, []),
    ("mixed-numeric", one, .number 1, []),
    ("retain-both-effects", .sizeOf (.list [.str "left"]), .sizeOf (.list [.str "right"]),
      ["left", "right"]),
    ("left-fault", .yet "left", .yet "right", []),
    ("right-fault", one, .yet "right", []),
    ("evaluate-before-type-fault", .str "scalar", .yet "right", []),
    ("bad-left", .str "scalar", one, []),
    ("bad-right", one, .str "scalar", [])]

def main (args : List String) : IO Unit := do
  let machine := args == ["machine"]
  logicalCases machine "And" .and false
  logicalCases machine "Or" .or true
  xorCases machine
  equalCases machine
  arithmeticCases machine false
  arithmeticCases machine true
  multiplicationCases machine
  divisionCases machine
  lessThanCases machine
  moduloCases machine
