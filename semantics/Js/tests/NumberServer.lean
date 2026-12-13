import EsmetaIR.Boundary

open EsmetaIR

private def cases : List (NumberOracleRequest × UInt64) :=
  [(.pow 4611686018427387904 4613937818241073152, 4620693217682128896),
   (.fromMath 1 2, 4602678819172646912),
   (.pow 9223372036854775808 4613937818241073152, 9223372036854775808)]

private def checkResult (resolve : ResolveNumberOracle) (request : NumberOracleRequest) (expected : UInt64) : IO Unit := do
  match ← resolve request with
  | .ok bits =>
    unless bits == expected do throw (IO.userError s!"unexpected response {bits}")
  | .error error => throw (IO.userError (repr error).pretty)

def main (args : List String) : IO Unit := do
  let [java, adapter, scenario] := args | throw (IO.userError "java, adapter, and scenario required")
  let some (firstRequest, firstBits) := cases.head? | throw (IO.userError "no cases")
  match scenario with
  | "values" =>
    withJavaNumberOracle java ⟨adapter⟩ fun resolve =>
      for (request, expected) in cases do
        checkResult resolve request expected
    IO.println s!"NUMBER SERVER matched={cases.length}/{cases.length}"
  | "wrong-echo" =>
    withJavaNumberOracle java ⟨adapter⟩ fun resolve => do
      match ← resolve firstRequest with
      | .error (.infrastructureFailure "numeric JVM response does not match the request") => pure ()
      | _ => throw (IO.userError "accepted a reply for another request")
    IO.println "NUMBER SERVER refused=wrong-echo"
  | "surplus" | "exit" | "body-failure" =>
    let expected := if scenario == "surplus" then "numeric JVM emitted a surplus response"
      else if scenario == "exit" then "numeric JVM exit 7" else "numeric replay interrupted"
    let outcome ← try
      withJavaNumberOracle java ⟨adapter⟩ fun resolve => do
        checkResult resolve firstRequest firstBits
        if scenario == "body-failure" then throw (IO.userError expected)
      pure none
    catch error => pure (some (toString error))
    unless outcome == some expected do throw (IO.userError s!"unexpected lifecycle result {outcome}")
    IO.println s!"NUMBER SERVER refused={scenario}"
  | _ => throw (IO.userError s!"unknown scenario {scenario}")
