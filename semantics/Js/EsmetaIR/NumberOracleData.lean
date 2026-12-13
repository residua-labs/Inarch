-- provenance: esmeta@e7f40a8742725884f3bdb31ad17bd70efedfa71f via producer
import EsmetaIR.Syntax

namespace EsmetaIR

private def natOf? (s : String) : Option Nat := s.toNat?

private def u64Of? (s : String) : Option UInt64 := do
  let n ← s.toNat?
  if n < 2 ^ 64 then some (UInt64.ofNat n) else none

private def intOfSigned? (sign abs : String) : Option Int := do
  let n ← abs.toNat?
  match sign with
  | "+" => some (Int.ofNat n)
  | "-" => some (Int.negOfNat n)
  | _ => none

def numberOracleRequestParts : NumberOracleRequest -> List String
  | .pow l r => ["pow", toString l.toNat, toString r.toNat]
  | .fromMath n d => ["decimal", toString n, toString d]
  | .mathOp operation operands => operation.name :: operands.map (fun operand => toString operand.toNat)

private def requestKey (request : NumberOracleRequest) : String :=
  String.intercalate " " (numberOracleRequestParts request)

private def parseOracleLine (line : String) : Except String (Option (NumberOracleRequest × UInt64)) := do
  let ws := line.trim
  if ws.isEmpty || ws.startsWith "#" then return none
  let parts := ws.splitOn " "
  match parts with
  | ["pow", l, r, out] => do
    let some lv := u64Of? l | throw s!"number oracle bad pow lhs: {line}"
    let some rv := u64Of? r | throw s!"number oracle bad pow rhs: {line}"
    let some ov := u64Of? out | throw s!"number oracle bad pow result: {line}"
    return some (.pow lv rv, ov)
  | ["decimal", sign, absnum, den, out] => do
    let some num := intOfSigned? sign absnum | throw s!"number oracle bad decimal numerator: {line}"
    let some dn := natOf? den | throw s!"number oracle bad decimal denominator: {line}"
    if dn == 0 then throw s!"number oracle zero denominator: {line}"
    let some ov := u64Of? out | throw s!"number oracle bad decimal result: {line}"
    return some (.fromMath num (Int.ofNat dn), ov)
  | _ => throw s!"number oracle malformed line: {line}"

/-- Load the versioned numeric host-oracle fixture. The producer is a JVM on a
producer host; consumers treat the answers as immutable input data and never
invoke Java. Duplicate requests are rejected even when they agree. -/
def readNumberOracleData (text : String) : Except String (List (NumberOracleRequest × UInt64)) := do
  let lines := text.splitOn "\n"
  match lines with
  | header :: producerLine :: adapterLine :: javaLine :: rest => do
    unless header.trim == "r15-number-oracle-v1" do throw "number oracle format"
    unless producerLine.trim.startsWith "producer " do throw "number oracle producer header"
    unless adapterLine.trim.startsWith "adapterSha256 " do throw "number oracle adapter header"
    unless javaLine.trim.startsWith "java " do throw "number oracle java header"
    let mut out : List (NumberOracleRequest × UInt64) := []
    for line in rest do
      match ← parseOracleLine line with
      | none => pure ()
      | some (request, bits) =>
        if out.any (fun (existing, _) => existing == request) then
          throw s!"number oracle duplicate request: {requestKey request}"
        out := out ++ [(request, bits)]
    return out
  | _ => throw "number oracle truncated header"

def renderNumberOracleRequestKey (request : NumberOracleRequest) : String :=
  String.intercalate ":" (numberOracleRequestParts request)

end EsmetaIR
