/- bench/cedar-perf/LeanEntry.lean — Lean 4.14.0 host for the `lean4`
   comparison column of the Cedar benchmark suite (LEAN-COLUMN-2026-11-20):
   the same 24-module engine source (`CedarEngine.rsd`), compiled by stock
   Lean 4.14.0 (`leanc -O3`) as an external baseline comparison. Concatenated
   verbatim after the engine file (`Init` is the implicit prelude), so the
   measured program text is the engine's plus this driver.

   Mirrors CedarHost.c's CLI ABI so Record.rsd drives every side alike:
     cedar_lean4 eval <in.jsonl> <out.jsonl> [maxLines]
     cedar_lean4 time <in.jsonl> <out.jsonl> <stats.json> [--repeat N] [--perreq N]
   getrusage is not reachable from Lean 4.14, so user_ns/sys_ns/cpu_ns/
   maxrss_kb are not written here: Record.rsd wraps each `time` call in
   `/usr/bin/time` and merges those fields into the stats JSON afterwards.
   closure_claim = 0. -/

namespace LeanHost

/-- The engine entry: one bundle line in, one response JSON text out.
    (zzzzzMain is the top-level entry of lrc/CedarEngine.rsd.) -/
partial def evalLine (line : String) : String :=
  String.mk (zzzzzMain line.toList)

/-- Number of `"decision":` occurrences in a response line (CedarHost.c
    counts them in the output file for the `requests` stat). -/
def countDecisions (resp : String) : Nat :=
  (resp.splitOn "\"decision\":").length - 1

/-- The `"requests":[` literal, as an array for indexed matching. -/
def reqPat : Array Char := "\"requests\":[".toList.toArray

/-- Pattern `pat` matches `cs` at index `i`. -/
def patMatchAt (cs pat : Array Char) (i : Nat) : Bool := Id.run do
  for j in [0 : pat.size] do
    if i + j >= cs.size then return false
    if cs[i + j]! != pat[j]! then return false
  return true

/-- First index at which `pat` occurs in `cs`, else none. -/
partial def findPat (cs pat : Array Char) (i : Nat) : Option Nat :=
  if i + pat.size > cs.size then none
  else if patMatchAt cs pat i then some i else findPat cs pat (i + 1)

/-- Mirror of CedarHost.c's element-boundary scan inside `"requests":[`:
    (p, depth, inStr, esc). Returns the index of the delimiter that ends
    the element, or none when the array itself closed (or the line is
    malformed). -/
partial def elemEnd (cs : Array Char) (p depth : Nat) (inStr esc : Bool) : Option Nat :=
  if p >= cs.size then none
  else
    let c := cs[p]!
    if esc then elemEnd cs (p + 1) depth inStr false
    else if inStr then
      if c == '\\' then elemEnd cs (p + 1) depth true true
      else if c == '"' then elemEnd cs (p + 1) depth false false
      else elemEnd cs (p + 1) depth true false
    else if c == '"' then elemEnd cs (p + 1) depth true false
    else if c == '{' || c == '[' then elemEnd cs (p + 1) (depth + 1) false false
    else if c == '}' || c == ']' then
      let d := depth - 1
      if d == 0 then none
      else if d == 1 then some p
      else elemEnd cs (p + 1) d false false
    else if c == ',' && depth == 1 then some p
    else elemEnd cs (p + 1) depth false false

/-- C: skip spaces and commas after an element. -/
partial def skipSep (cs : Array Char) (i : Nat) : Nat :=
  if i < cs.size && (cs[i]! == ' ' || cs[i]! == ',') then skipSep cs (i + 1) else i

/-- Collect up to `count` element (start, end) pairs from `estart`. -/
partial def collectElems (cs : Array Char) (estart count : Nat) (acc : List (Nat × Nat)) :
    List (Nat × Nat) :=
  if count == 0 || estart >= cs.size then acc.reverse
  else match elemEnd cs estart 1 false false with
    | none => acc.reverse
    | some ep =>
      -- ',' ends a primitive element (excluded); '}' or ']' is part of
      -- the structured element it closes.
      let e := if cs[ep]! == ',' then ep else ep + 1
      let next := skipSep cs (ep + 1)
      if next >= cs.size || cs[next]! == ']' then ((estart, e) :: acc).reverse
      else collectElems cs next (count - 1) ((estart, e) :: acc)

/-- The bundle prefix (chars through the `[` of `"requests"`) and the
    first `count` element slices, mirroring CedarHost.c's per-request
    rewrite. -/
partial def requestElems (cs : Array Char) (count : Nat) : Nat × List (Nat × Nat) :=
  match findPat cs reqPat 0 with
  | none => (0, [])
  | some pos =>
    let arr := pos + reqPat.size
    (arr, collectElems cs arr count [])

/-- One response line per input line, like CedarHost.c `eval` mode. -/
partial def runEval (inp outp : String) (maxLines : Nat) : IO Unit := do
  let h ← IO.FS.Handle.mk inp .read
  let o ← IO.FS.Handle.mk outp .write
  let mut n : Nat := 0
  while n < maxLines do
    let line ← h.getLine
    if line.isEmpty then break
    let t := line.dropRightWhile (fun c => c == '\n' || c == '\r')
    if t.isEmpty then continue
    o.putStrLn (evalLine t)
    n := n + 1

/-- The per-call body shared by batch and perreq modes: eval + write +
    latency record (the timed region of CedarHost.c's run_one call).
    IO.monoNanosNow is Nat on Lean 4.14. -/
partial def timeCall (o : IO.FS.Handle) (input : String) (lat : Array Nat) :
    IO (Array Nat × Nat) := do
  let t0 ← IO.monoNanosNow
  let resp := evalLine input
  o.putStrLn resp
  let lat := lat.push ((← IO.monoNanosNow) - t0)
  return (lat, countDecisions resp)

/-- CedarHost.c `time` mode: slurp the input, time each engine call
    (input marshal + eval + utf-8 write), then write the stats json.
    The rusage fields are merged by the caller (see file header). -/
partial def runTime (inp outp stats : String) (nrepeat perreq : Nat) : IO Unit := do
  let src ← IO.FS.readFile inp
  let lines := (src.splitOn "\n").map (·.dropRightWhile (· == '\r')) |>.filter (· != "")
  let o ← IO.FS.Handle.mk outp .write
  let mut lat : Array Nat := #[]
  let mut calls : Nat := 0
  let mut requests : Nat := 0
  let wall0 ← IO.monoNanosNow
  for _r in [0 : nrepeat] do
    for line in lines do
      if perreq == 0 then
        let (lat', reqs) ← timeCall o line lat
        lat := lat'; calls := calls + 1; requests := requests + reqs
      else
        let cs := line.toList.toArray
        let (prefixLen, elems) := requestElems cs perreq
        let pfx := (cs.extract 0 prefixLen).toList
        for (s, e) in elems do
          let one := String.mk (pfx ++ (cs.extract s e).toList ++ [']', '}'])
          let (lat', reqs) ← timeCall o one lat
          lat := lat'; calls := calls + 1; requests := requests + reqs
  let wallNs := (← IO.monoNanosNow) - wall0
  o.flush
  let sorted := lat.qsort (fun a b => a < b)
  let n := sorted.size
  let sum : Nat := sorted.foldl (· + ·) 0
  let p50 : Nat := if n == 0 then 0 else sorted[(n - 1) / 2]!
  let p99 : Nat := if n == 0 then 0 else sorted[(n * 99 + 99) / 100 - 1]!
  let txt := "{\n"
    ++ "  \"driver\": \"lean\",\n"
    ++ s!"  \"lines\": {lines.length},\n"
    ++ s!"  \"repeat\": {nrepeat},\n"
    ++ s!"  \"calls\": {calls},\n"
    ++ s!"  \"requests\": {requests},\n"
    ++ s!"  \"wall_ns\": {wallNs},\n"
    ++ "  \"lat_ns\": {\n"
    ++ s!"    \"n\": {n},\n"
    ++ s!"    \"min\": {if n == 0 then 0 else sorted[0]!},\n"
    ++ s!"    \"p50\": {p50},\n"
    ++ s!"    \"p99\": {p99},\n"
    ++ s!"    \"max\": {if n == 0 then 0 else sorted[n - 1]!},\n"
    ++ s!"    \"sum\": {sum},\n"
    ++ s!"    \"mean\": {if n == 0 then 0 else sum / n}\n"
    ++ "  }\n"
    ++ "}\n"
  IO.FS.writeFile stats txt
  IO.eprintln s!"lean_time calls={calls} wall_ns={wallNs}"

end LeanHost

partial def main (args : List String) : IO UInt32 := do
  match args with
  | "eval" :: inp :: outp :: rest =>
    let maxLines := (rest.getD 0 "").toNat?.getD (2 ^ 64 - 1)
    LeanHost.runEval inp outp maxLines
    return 0
  | "time" :: inp :: outp :: stats :: rest =>
    let flag (name : String) : Nat :=
      match rest.findIdx? (· == name) with
      | some i => (rest.getD (i + 1) "1").toNat?.getD 0
      | none => 0
    LeanHost.runTime inp outp stats ((flag "--repeat").max 1) (flag "--perreq")
    return 0
  | _ =>
    IO.eprintln "usage: cedar_lean4 <eval|time> <in.jsonl> <out.jsonl> [stats.json] [--repeat N] [--perreq N]"
    return 64
