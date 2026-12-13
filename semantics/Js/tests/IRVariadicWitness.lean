import EsmetaIR

open EsmetaIR

def listSize (count : Nat) : Expr :=
  .sizeOf (.list (List.replicate count (.math (.ofInt 0))))

def readNat (text : String) : IO Nat := do
  let some number := text.toNat? | throw (IO.userError s!"expected a natural operand, got {text}")
  pure number

def operand (text : String) : IO Expr := do
  if text == "+inf" then return .infinity true
  if text == "-inf" then return .infinity false
  if text == "null" then return .null
  if text.startsWith "yet:" then return .yet (text.drop 4)
  if text.startsWith "list-size:" then return listSize (← readNat (text.drop 10))
  if text.startsWith "str:" then
    let units := text.drop 4
    if units.isEmpty then return .str ""
    let values ← (units.splitOn ",").mapM readNat
    match Value.ofUtf16String (values.map UInt16.ofNat) with
    | .str value => return .str value
    | _ => throw (IO.userError s!"use a substring operand for isolated units: {text}")
  if text.startsWith "code:" then return .codeUnit (← readNat (text.drop 5))
  if text.startsWith "slice:" then
    let [start, stop] := (text.drop 6).splitOn ","
      | throw (IO.userError s!"unexpected substring operand {text}")
    return .substring (.str "a😀z") (.math (.ofInt (← readNat start)))
      (some (.math (.ofInt (← readNat stop))))
  if text.startsWith "allocate-slice:" then
    return .substring (.str "abcde") (listSize (← readNat (text.drop 15))) (some (.math (.ofInt 5)))
  match parseStringNumericLiteral text with
  | .exact value negative => pure (.math (if negative then value.neg else value))
  | _ => throw (IO.userError s!"unexpected variadic operand {text}")

def strResult (units : List UInt16) (allocated : Nat) : String :=
  s!"str:{String.intercalate "," (units.map (fun unit => toString unit.toNat))}|alloc:{allocated}"

def encode (value : Except EvalError (Value × Nat)) : IO String :=
  match value with
  | .ok (.math x, allocated) =>
    let canonical := x.normalize
    pure s!"math:{canonical.num}/{canonical.den}|alloc:{allocated}"
  | .ok (.str text, allocated) => pure (strResult (stringToUtf16 text) allocated)
  | .ok (.strUtf16 units, allocated) => pure (strResult units allocated)
  | .ok (.infinity positive, allocated) => pure s!"infinity:{positive}|alloc:{allocated}"
  | .error .invalidVariadicOperation => pure "invalid-variadic"
  | .error (.unsupportedConstructor reason) =>
    if reason.startsWith "EYet:" then pure ("not-supported:metalanguage/" ++ reason.drop 5)
    else pure s!"unsupported:{reason}"
  | .error fault => pure s!"fault:{repr fault}"
  | .ok _ => throw (IO.userError "unexpected variadic result kind")

def main (args : List String) : IO Unit := do
  let [input] := args | throw (IO.userError "expected variadic probe file")
  for line in ← IO.FS.lines input do
    let label :: operator :: inputs := line.splitOn "\t"
      | throw (IO.userError "invalid variadic probe")
    let op ← match operator with
      | "Min" => pure VOp.min
      | "Max" => pure VOp.max
      | "Concat" => pure VOp.concat
      | _ => throw (IO.userError s!"unexpected variadic operator {operator}")
    let expr := Expr.variadic op (← inputs.mapM operand)
    let entry : Func := ⟨true, .absOp, "Probe", [], .surface "Math", .return_ expr, false⟩
    let program := { Program.empty with funcs := [entry] }
    let direct := (evalExpr program 32 IrState.empty expr).map fun (value, state) => (value, state.nextAddr)
    let .ok state := initialMachine program "Probe" []
      | throw (IO.userError "missing machine entry")
    let replay := runMachine 5 32 program state
    let result ← match replay with
      | .error fault => encode (.error fault)
      | .ok finished =>
        let some value := finished.currentContext.bind ExecContext.returnValue
          | throw (IO.userError "missing machine return")
        encode (.ok (value, finished.nextAddr))
    IO.println s!"{label}\t{← encode direct}\t{result}"
