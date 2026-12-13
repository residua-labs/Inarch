-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f via producer
import EsmetaIR

open EsmetaIR

-- The last six rows of artifacts/lean-r15-r1-esmeta-oracle.log.
def powOperands : List (Float × Float) :=
  [ (1.0, 0.0 / 0.0), (-1.0, 1.0 / 0.0), (2.0, -0.5)
  , (0.9999999999999999, -1.0), (-0.001, -3.0), (2.0, 32.0) ]

def codecWords : List UInt64 :=
  [ 0, 0x8000000000000000, 1, 0x8000000000000001, 0xfffffffffffff, 0x10000000000000
  , 0x3fefffffffffffff, 0x3ff0000000000000, 0x7fefffffffffffff
  , 0x7ff0000000000000, 0xfff0000000000000, 0x7ff8000000000000 ]

def parseWords (csv : String) : IO (List UInt64) :=
  (csv.splitOn ",").mapM fun word => do
    let some n := word.toNat? | throw (IO.userError s!"invalid oracle word: {word}")
    if n < 2 ^ 64 then pure (UInt64.ofNat n)
    else throw (IO.userError s!"oversized oracle word: {word}")

def main (args : List String) : IO Unit := do
  let (adapter, powCsv, conversionCsv, staticOraclePath) ← match args with
    | [adapter, powCsv, conversionCsv] => pure (adapter, powCsv, conversionCsv, none)
    | [adapter, powCsv, conversionCsv, oraclePath] => pure (adapter, powCsv, conversionCsv, some oraclePath)
    | _ => throw (IO.userError "expected a Java adapter path, two lists of oracle words, and optionally a numeric oracle fixture")
  let staticEntries ← match staticOraclePath with
    | none => pure none
    | some path =>
      match readNumberOracleData (← IO.FS.readFile path) with
      | .error e => throw (IO.userError e)
      | .ok entries => pure (some entries)
  let duplicateFixture := "r15-number-oracle-v1\nproducer test\nadapterSha256 test\njava test\npow 1 2 3\npow 1 2 3\n"
  match readNumberOracleData duplicateFixture with
  | .error _ => pure ()
  | .ok _ => throw (IO.userError "numeric oracle fixture accepted a duplicate request")
  let powers ← parseWords powCsv
  unless powers.length == powOperands.length do
    throw (IO.userError "Number power oracle row count mismatch")
  for word in codecWords do
    unless floatBinary64 (binary64Float word) == word do
      throw (IO.userError s!"binary64 round trip changed {word.toNat}")
  for (index, (lhs, rhs), expected) in (powOperands.zip powers).enum do
    let evaluate := fun program => evalExpr program 10 IrState.empty (.binary .pow (.number lhs) (.number rhs))
    let result ← match staticEntries with
      | some entries => pure (runWithStaticNumberOracleAcc evaluate { Program.empty with numberOracleResults := entries })
      | none => runWithJavaNumberOracle "java" ⟨adapter⟩ evaluate 1 Program.empty
    match result with
    | .ok (.number actual, _) =>
      unless floatBinary64 actual == expected do
        throw (IO.userError s!"Math.pow row {index}: got {floatBinary64 actual}, expected {expected}")
    | .error err => throw (IO.userError s!"Math.pow row {index}: {repr err}")
    | _ => throw (IO.userError s!"Math.pow row {index} returned a non-Number")
  IO.println s!"NUMBER POW DIFFERENTIAL PASS: {powOperands.length}/{powOperands.length}; binary64 {codecWords.length}/{codecWords.length}"

  -- The eight rows in the pinned R1NumberConversion producer log, in order.
  let halfway : MathNumber := .ofInt 18446744073709553665
  let hugeQuotient : MathNumber := { num := 10 ^ 400, den := 10 ^ 399 }
  let tinyNegative : MathNumber := { num := -1, den := 10 ^ 340 }
  let tinyPositive : MathNumber := { num := 1, den := 10 ^ 340 }
  let rows : List (COp × Expr) :=
    [ (.toNumber, .math halfway), (.toApproxNumber, .math halfway)
    , (.toNumber, .math hugeQuotient), (.toNumber, .math tinyNegative)
    , (.toNumber, .math tinyPositive), (.toNumber, .math { num := 10 ^ 400, den := 1 })
    , (.toNumber, .infinity true), (.toApproxNumber, .infinity false) ]
  let conversions ← parseWords conversionCsv
  unless conversions.length == rows.length do
    throw (IO.userError "Number conversion oracle row count mismatch")
  for (index, (op, operand), expected) in (rows.zip conversions).enum do
    let evaluate := fun program => evalExpr program 20 IrState.empty (.convert op operand)
    let result ← match staticEntries with
      | some entries => pure (runWithStaticNumberOracleAcc evaluate { Program.empty with numberOracleResults := entries })
      | none => runWithJavaNumberOracle "java" ⟨adapter⟩ evaluate 1 Program.empty
    match result with
    | .ok (.number actual, _) =>
      unless floatBinary64 actual == expected do
        throw (IO.userError s!"conversion row {index}: got {floatBinary64 actual}, expected {expected}")
    | .error err => throw (IO.userError s!"conversion row {index}: {repr err}")
    | _ => throw (IO.userError s!"conversion row {index} returned a non-Number")
  IO.println s!"NUMBER CONVERSION DIFFERENTIAL PASS: {rows.length}/{rows.length}"
