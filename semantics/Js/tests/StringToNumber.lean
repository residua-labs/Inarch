-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f via producer
import EsmetaIR

open EsmetaIR

private def stringHexDigitValue? (c : Char) : Option Nat :=
  let n := c.toNat
  if 0x30 <= n && n <= 0x39 then some (n - 0x30)
  else if 0x61 <= n && n <= 0x66 then some (n - 0x61 + 10)
  else if 0x41 <= n && n <= 0x46 then some (n - 0x41 + 10)
  else none

private def parseHexDigits : List Char -> Nat -> Option Nat
  | [], acc => some acc
  | c :: cs, acc => do
    let digit ← stringHexDigitValue? c
    parseHexDigits cs (acc * 16 + digit)

private partial def decodePackedGo : List Char -> List Char -> Option (List Char)
  | [], acc => some acc.reverse
  | cs, acc =>
    let group := cs.take 6
    if group.length != 6 then none
    else match parseHexDigits group 0 with
      | none => none
      | some cp => decodePackedGo (cs.drop 6) (Char.ofNat cp :: acc)

private def decodePacked (packed : String) : Option String :=
  if packed.isEmpty then some ""
  else (decodePackedGo packed.toList []).map String.mk

private def u64Of? (s : String) : Option UInt64 := do
  let n ← s.toNat?
  if n < 2 ^ 64 then some (UInt64.ofNat n) else none

private def parseStringOracleLine (line : String) : Except String (Option (String × UInt64)) := do
  if line.isEmpty then return none
  match line.splitOn "\t" with
  | [packed, bits] => do
    let some input := decodePacked packed | throw s!"string oracle bad packed input: {line}"
    let some expected := u64Of? bits | throw s!"string oracle bad result bits: {line}"
    return some (input, expected)
  | _ => throw s!"string oracle malformed line: {line}"

private def readStringNumberOracleData (text : String) : Except String (List (String × UInt64)) := do
  match text.splitOn "\n" with
  | header :: producerLine :: shaLine :: javaLine :: rest => do
    unless header.trim == "r15-string-number-oracle-v1" do throw "string oracle format"
    unless producerLine.trim.startsWith "producer " do throw "string oracle producer header"
    unless shaLine.trim.startsWith "producerSha256 " do throw "string oracle producer sha header"
    unless javaLine.trim.startsWith "java " do throw "string oracle java header"
    let mut out : List (String × UInt64) := []
    for line in rest do
      match ← parseStringOracleLine line with
      | none => pure ()
      | some row =>
        if out.any (fun (existing, _) => existing == row.1) then throw "string oracle duplicate input"
        out := out ++ [row]
    return out
  | _ => throw "string oracle truncated header"

def main (args : List String) : IO Unit := do
  let [numericPath, stringPath] := args
    | throw (IO.userError "expected numeric oracle fixture and string oracle fixture")
  let numericEntries ← match readNumberOracleData (← IO.FS.readFile numericPath) with
    | .error e => throw (IO.userError e)
    | .ok entries => pure entries
  let rows ← match readStringNumberOracleData (← IO.FS.readFile stringPath) with
    | .error e => throw (IO.userError e)
    | .ok rows => pure rows
  for (input, expected) in rows do
    let evaluate := fun program => evalExpr program 100 IrState.empty (.convert .toNumber (.str input))
    match runWithStaticNumberOracleAcc evaluate { Program.empty with numberOracleResults := numericEntries } with
    | .ok (.number actual, _) =>
      unless floatBinary64 actual == expected do
        throw (IO.userError s!"StringToNumber {input.toList.map Char.toNat}: got {floatBinary64 actual}, expected {expected}")
    | .error err => throw (IO.userError s!"StringToNumber {input.toList.map Char.toNat}: {repr err}")
    | _ => throw (IO.userError "StringToNumber returned a non-Number")
  IO.println s!"STRING TO NUMBER DIFFERENTIAL PASS: {rows.length}/{rows.length}"
