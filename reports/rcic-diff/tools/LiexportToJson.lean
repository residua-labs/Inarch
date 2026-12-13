/-
reports/rcic-diff/tools/LiexportToJson.lean — corpus (b) bridge.

Reads a `liexport1` text export (frozen contract: spec `13` §3-§7, field map
§8 of LEAN_EXPORT_FORMAT_V1) and re-serializes it as lean4export v3.1.0
ndjson, the stream form both legs of the differential consume (con-leche
and lean4checker --from-export).  The translation is field-isomorphic per
the frozen map: every token position has a documented JSON key, and the
`#META` producer token carries `exporter.name` (OriginalNdjson precedent:
`residua-liexport+<consumer tool>`).

Usage: lean --run LiexportToJson.lean <in.liexport> <out.ndjson>
Exit 0 on success; 1 with a `liexport2json: <reason>` line on stderr and no
output on any malformed input (escape, index, count or tag violations per
the contract's refusal rules).  No interpretation of declarations happens
here; field transport only.  JSON is emitted by plain concatenation (no
string interpolation) so literal braces cannot be mis-lexed.
-/

import Lean

/-- Unescape a §3 token payload: `~~ ~s ~t ~n ~r` are the only escapes;
anything else after `~` (or a trailing `~`) is malformed. -/
def unescapeTok (s : String) : Except String String := Id.run do
  let mut out := ""
  let cs := s.toList
  let mut i := 0
  while i < cs.length do
    let c := cs[i]!
    if c == '~' then
      if i + 1 >= cs.length then
        return .error "trailing ~ in escaped token"
      match cs[i + 1]! with
      | '~' => out := out.push '~'
      | 's' => out := out.push ' '
      | 't' => out := out.push '\t'
      | 'n' => out := out.push '\n'
      | 'r' => out := out.push '\r'
      | '0' => pure ()
      | c2  => return .error s!"bad escape after ~ in {s}"
      i := i + 2
    else
      out := out.push c
      i := i + 1
  return .ok out

/-- One lowercase hex digit. -/
def hexDig (n : Nat) : String :=
  let d := n % 16
  if d < 10 then toString d else String.mk [Char.ofNat ('a'.toNat + (d - 10))]

/-- JSON-escape a raw string (RFC 8259: quote, backslash, controls). -/
def jsonEsc (s : String) : String := Id.run do
  let mut out := "\""
  for c in s.toList do
    match c with
    | '"'  => out := out ++ "\\\""
    | '\\' => out := out ++ "\\\\"
    | '\n' => out := out ++ "\\n"
    | '\r' => out := out ++ "\\r"
    | '\t' => out := out ++ "\\t"
    | c =>
      if c.toNat < 32 then
        let n := c.toNat
        out := out ++ "\\u" ++ hexDig (n / 4096) ++ hexDig (n / 256) ++ hexDig (n / 16) ++ hexDig n
      else out := out.push c
  out ++ "\""

def parseNatTok (t : String) : Except String Nat :=
  if t.isEmpty || t.any (fun c => !c.isDigit) then .error s!"not a decimal token: {t}"
  else .ok t.toNat!

/-- Tokens of a line, split on single spaces (§1: no empty tokens). -/
def toks (l : String) : Except String (Array String) :=
  if l.isEmpty then .error "empty line"
  else if (l.splitOn " ").any String.isEmpty || l.front == ' ' || l.back == ' ' then
    .error s!"spacing in line: {l.take 40}"
  else .ok (l.splitOn " ").toArray

/-- Field cursor over a token array. -/
structure Cur where
  ts : Array String
  pos : Nat := 0

def Cur.next (c : Cur) : Except String String × Cur :=
  if c.pos < c.ts.size then (.ok c.ts[c.pos]!, { c with pos := c.pos + 1 })
  else (.error "unexpected end of line", c)

def Cur.nat (c : Cur) : Except String Nat × Cur :=
  let (r, c') := c.next
  match r with
  | .error e => (.error e, c')
  | .ok t => (parseNatTok t, c')

def Cur.done (c : Cur) : Bool := c.pos == c.ts.size

/-- Take `k` index tokens starting at the cursor. -/
def takeIdxList (c : Cur) (k : Nat) : Except String (Array Nat) × Cur := Id.run do
  let mut c := c
  let mut out := #[]
  for _ in [0:k] do
    let (r, c') := c.nat
    c := c'
    match r with
    | .error e => return (.error e, c)
    | .ok n => out := out.push n
  (.ok out, c)

def idxArr (a : Array Nat) : String :=
  "[" ++ ",".intercalate (a.map toString |>.toList) ++ "]"

def boolStr (n : Nat) : String := if n == 1 then "true" else "false"

/-- `{"<key>":<val>,...}` builders (plain concatenation). -/
def jstr (key : String) (v : String) : String := jsonEsc key ++ ":" ++ v
def jnum (key : String) (n : Nat) : String := jstr key (toString n)
def jbool (key : String) (b : Bool) : String := jstr key (if b then "true" else "false")
def jobj (body : String) : String := "{" ++ body ++ "}"
def jpair (a b : String) : String := a ++ "," ++ b
/-- Interning/expr record: `{"<inner>":{<body>},"<idxKey>":<idx>}`. -/
def jrec (inner body idxKey : String) (idx : Nat) : String :=
  jobj (jpair (jstr inner (jobj body)) (jnum idxKey idx))
/-- Declaration record: `{"<tag>":{<body>}}`. -/
def jdecl (tag body : String) : String := jobj (jstr tag (jobj body))

/-- binder info code → v3.1.0 JSON string. -/
def biStr : String → Except String String
  | "d" => .ok "default"
  | "i" => .ok "implicit"
  | "s" => .ok "strictImplicit"
  | "c" => .ok "instImplicit"
  | t   => .error s!"bad binder code {t}"

def safetyStr : String → Except String String
  | "0" => .ok "safe"
  | "1" => .ok "unsafe"
  | "2" => .ok "partial"
  | t   => .error s!"bad safety code {t}"

/-- hint token `o|a|r<H>` → v3.1.0 hints JSON. -/
def hintJson (t : String) : Except String String :=
  if t == "o" then .ok "\"opaque\""
  else if t == "a" then .ok "\"abbrev\""
  else if (t.get? 0 == some 'r') && ((t.drop 1).all (fun c => c.isDigit)) && (!((t.drop 1).isEmpty)) then
    .ok ("{\"regular\":" ++ (t.drop 1) ++ "}")
  else .error s!"bad hint token {t}"

/-- #ITY component line → v3.1.0 InductiveVal JSON object. -/
def parseITY (l : String) : Except String String := do
  let ts ← toks l
  let (rn, c) := (Cur.mk ts 1).nat
  let (rk, c) := c.nat
  let ni ← rn; let k ← rk
  let (rps, c) := takeIdxList c k
  let ps ← rps
  let (rt, c) := c.nat; let (rnp, c) := c.nat; let (rnidx, c) := c.nat
  let (rnn, c) := c.nat; let (risr, c) := c.nat; let (run, c) := c.nat
  let (risrefl, c) := c.nat; let (rm, c) := c.nat
  let t ← rt; let np ← rnp; let nidx ← rnidx; let nn ← rnn; let isr ← risr
  let un ← run; let isrefl ← risrefl; let m ← rm
  let (rall, c) := takeIdxList c m
  let all ← rall
  let (rnct, c) := c.nat
  let nct ← rnct
  let (rct, c) := takeIdxList c nct
  let cts ← rct
  if !c.done then throw "#ITY arity"
  return jobj (jpair (jpair (jpair (jpair (jpair (jpair (jpair (jpair (jpair (jpair
    (jnum "type" t) (jnum "numParams" np)) (jnum "numNested" nn)) (jnum "numIndices" nidx))
    (jnum "name" ni)) (jstr "levelParams" (idxArr ps))) (jbool "isUnsafe" (un == 1)))
    (jbool "isReflexive" (isrefl == 1))) (jbool "isRec" (isr == 1)))
    (jstr "ctors" (idxArr cts))) (jstr "all" (idxArr all)))

/-- #ICT component line → v3.1.0 ConstructorVal JSON object. -/
def parseICT (l : String) : Except String String := do
  let ts ← toks l
  let (rn, c) := (Cur.mk ts 1).nat
  let (rk, c) := c.nat
  let ni ← rn; let k ← rk
  let (rps, c) := takeIdxList c k
  let ps ← rps
  let (rt, c) := c.nat; let (rind, c) := c.nat; let (rcidx, c) := c.nat
  let (rnp, c) := c.nat; let (rnf, c) := c.nat; let (ru, c) := c.nat
  let t ← rt; let ind ← rind; let cidx ← rcidx; let np ← rnp; let nf ← rnf; let un ← ru
  if !c.done then throw "#ICT arity"
  return jobj (jpair (jpair (jpair (jpair (jpair (jpair (jpair
    (jnum "type" t) (jnum "numParams" np)) (jnum "numFields" nf)) (jnum "name" ni))
    (jstr "levelParams" (idxArr ps))) (jbool "isUnsafe" (un == 1)))
    (jnum "induct" ind)) (jnum "cidx" cidx))

/-- #IRC component line → v3.1.0 RecursorVal JSON object. -/
def parseIRC (l : String) : Except String String := do
  let ts ← toks l
  let (rn, c) := (Cur.mk ts 1).nat
  let (rk, c) := c.nat
  let ni ← rn; let k ← rk
  let (rps, c) := takeIdxList c k
  let ps ← rps
  let (rt, c) := c.nat; let (rnp, c) := c.nat; let (rnidx, c) := c.nat
  let (rnmot, c) := c.nat; let (rnmin, c) := c.nat; let (rkk, c) := c.nat
  let (ru, c) := c.nat; let (rm, c) := c.nat
  let t ← rt; let np ← rnp; let nidx ← rnidx; let nmot ← rnmot
  let nmin ← rnmin; let kk ← rkk; let un ← ru; let m ← rm
  let (rall, c) := takeIdxList c m
  let all ← rall
  let (rnr, c) := c.nat
  let nr ← rnr
  let mut rules := #[]
  let mut cc := c
  for _ in [0:nr] do
    let (r1, c2) := cc.nat; let (r2, c3) := c2.nat; let (r3, c4) := c3.nat
    cc := c4
    let ctor ← r1; let nf ← r2; let rhs ← r3
    rules := rules.push (jobj (jpair (jpair (jnum "rhs" rhs) (jnum "nfields" nf)) (jnum "ctor" ctor)))
  if !cc.done then throw "#IRC arity"
  let rulesStr := ",".intercalate rules.toList
  return jobj (jpair (jpair (jpair (jpair (jpair (jpair (jpair (jpair (jpair (jpair
    (jnum "type" t) (jstr "rules" ("[" ++ rulesStr ++ "]"))) (jnum "numParams" np))
    (jnum "numMotives" nmot)) (jnum "numMinors" nmin)) (jnum "numIndices" nidx))
    (jnum "name" ni)) (jstr "levelParams" (idxArr ps))) (jbool "k" (kk == 1)))
    (jbool "isUnsafe" (un == 1))) (jstr "all" (idxArr all)))

/-- Group state for an open #INDG (§7): remaining component counts and the
parsed v3.1.0 JSON objects collected so far.  Interning lines interleave in
dependency-first order (§0); the main loop processes them while a group is
open and this state tracks only the declaration components. -/
structure GrpSt where
  needT : Nat := 0
  needC : Nat := 0
  needR : Nat := 0
  itys : Array String := #[]
  icts : Array String := #[]
  ircs : Array String := #[]

/-- The v3.1.0 `{"inductive":{...}}` record for a completed group. -/
def emitIndg (g : GrpSt) : String :=
  let arr (a : Array String) : String := "[" ++ ",".intercalate a.toList ++ "]"
  jdecl "inductive" (jpair (jpair (jstr "types" (arr g.itys)) (jstr "ctors" (arr g.icts))) (jstr "recs" (arr g.ircs)))

def GrpSt.open (g : GrpSt) : Bool := g.needT + g.needC + g.needR > 0

def main (args : List String) : IO UInt32 := do
  match args with
  | [inp, outp] => do
    let txt ← IO.FS.readFile inp
    let mut lines := (txt.splitOn "\n").toArray
    if lines.size > 0 && lines.back! == "" then lines := lines.pop
    let mut k := 0
    let mut names := 1
    let mut levels := 1
    let mut exprs := 0
    let mut outArr : Array String := #[]
    let mut grp : GrpSt := {}
    let mut ln : Nat := 0
    let mut bad : Option String := none
    let h := lines[k]!
    k := k + 1
    ln := ln + 1
    match toks h with
    | .error e => bad := s!"line {ln}: {e}"
    | .ok ts =>
      if ts.size != 6 || ts[0]! != "#META" || ts[2]! != "liexport1" || !(ts[3]! == "1" || ts[3]! == "1.1") then
        bad := s!"line {ln}: bad #META header"
      else
        let leanObj := jobj (jpair (jstr "version" (jsonEsc ts[5]!)) (jstr "githash" (jsonEsc ts[4]!)))
        let fmtObj := jobj (jstr "version" "\"3.1.0\"")
        let expObj := jobj (jpair (jstr "version" "\"1\"") (jstr "name" (jsonEsc (ts[1]! ++ "+LiexportToJson"))))
        let meta := jobj (jstr "meta" (jobj (jpair (jpair (jstr "lean" leanObj) (jstr "format" fmtObj)) (jstr "exporter" expObj))))
        outArr := outArr.push meta
    while bad.isNone do
      if k >= lines.size then break
      let l := lines[k]!
      k := k + 1
      ln := ln + 1
      match toks l with
      | .error e => bad := s!"line {ln}: {e}"
      | .ok ts =>
        let first := ts[0]!
        if first.all (fun c => c.isDigit) then
          match parseNatTok first with
          | .error e => bad := s!"line {ln}: {e}"
          | .ok idx =>
            if ts.size < 2 then bad := s!"line {ln}: missing tag"
            else
              let tag := ts[1]!
              let c : Cur := ⟨ts, 2⟩
              match tag with
              | "#NS" =>
                if ts.size != 4 then bad := s!"line {ln}: #NS arity"
                else
                  match parseNatTok ts[2]! , unescapeTok ts[3]! with
                  | .ok pre, .ok str =>
                    if idx != names then bad := s!"line {ln}: name index {idx} != table size {names}"
                    else names := names + 1;
                      outArr := outArr.push (jrec "str" (jpair (jstr "str" (jsonEsc str)) (jnum "pre" pre)) "in" idx)
                  | .error e, _ => bad := s!"line {ln}: {e}"
                  | _, .error e => bad := s!"line {ln}: {e}"
              | "#NI" =>
                let (r1, c) := c.nat; let (r2, c) := c.nat
                match r1, r2 with
                | .ok pre, .ok num =>
                  if !c.done then bad := s!"line {ln}: #NI arity"
                  else if idx != names then bad := s!"line {ln}: name index {idx} != table size {names}"
                  else names := names + 1;
                    outArr := outArr.push (jrec "num" (jpair (jnum "pre" pre) (jnum "i" num)) "in" idx)
                | .error e, _ => bad := s!"line {ln}: {e}"
                | _, .error e => bad := s!"line {ln}: {e}"
              | "#US" =>
                let (r1, c) := c.nat
                match r1 with
                | .ok a =>
                  if !c.done then bad := s!"line {ln}: #US arity"
                  else if idx != levels then bad := s!"line {ln}: level index {idx} != table size {levels}"
                  else levels := levels + 1;
                    outArr := outArr.push (jobj (jpair (jnum "succ" a) (jnum "il" idx)))
                | .error e => bad := s!"line {ln}: {e}"
              | "#UM" | "#UIM" =>
                let (r1, c) := c.nat; let (r2, c) := c.nat
                match r1, r2 with
                | .ok a, .ok b =>
                  if !c.done then bad := s!"line {ln}: {tag} arity"
                  else if idx != levels then bad := s!"line {ln}: level index {idx} != table size {levels}"
                  else
                    let key := if tag == "#UM" then "max" else "imax"
                    levels := levels + 1;
                      outArr := outArr.push (jobj (jpair (jstr key ("[" ++ toString a ++ "," ++ toString b ++ "]")) (jnum "il" idx)))
                | .error e, _ => bad := s!"line {ln}: {e}"
                | _, .error e => bad := s!"line {ln}: {e}"
              | "#UP" =>
                let (r1, c) := c.nat
                match r1 with
                | .ok ni =>
                  if !c.done then bad := s!"line {ln}: #UP arity"
                  else if idx != levels then bad := s!"line {ln}: level index {idx} != table size {levels}"
                  else levels := levels + 1;
                    outArr := outArr.push (jobj (jpair (jnum "param" ni) (jnum "il" idx)))
                | .error e => bad := s!"line {ln}: {e}"
              | "#EV" =>
                let (r1, c) := c.nat
                match r1 with
                | .ok i =>
                  if !c.done then bad := s!"line {ln}: #EV arity"
                  else if idx != exprs then bad := s!"line {ln}: expr index {idx} != table size {exprs}"
                  else exprs := exprs + 1;
                    outArr := outArr.push (jobj (jpair (jnum "bvar" i) (jnum "ie" idx)))
                | .error e => bad := s!"line {ln}: {e}"
              | "#ES" =>
                let (r1, c) := c.nat
                match r1 with
                | .ok l =>
                  if !c.done then bad := s!"line {ln}: #ES arity"
                  else if idx != exprs then bad := s!"line {ln}: expr index {idx} != table size {exprs}"
                  else exprs := exprs + 1;
                    outArr := outArr.push (jobj (jpair (jnum "sort" l) (jnum "ie" idx)))
                | .error e => bad := s!"line {ln}: {e}"
              | "#EM" =>
                let (r1, c) := c.nat
                match r1 with
                | .ok x =>
                  if !c.done then bad := s!"line {ln}: #EM arity"
                  else if idx != exprs then bad := s!"line {ln}: expr index {idx} != table size {exprs}"
                  else exprs := exprs + 1;
                    outArr := outArr.push (jrec "mdata" (jpair (jnum "expr" x) (jstr "data" "{}")) "ie" idx)
                | .error e => bad := s!"line {ln}: {e}"
              | "#EC" =>
                let (r1, c) := c.nat
                match r1 with
                | .ok ni =>
                  let (rus, c) := takeIdxList c (ts.size - 3)
                  match rus with
                  | .ok us =>
                    if !c.done then bad := s!"line {ln}: #EC level refs"
                    else if idx != exprs then bad := s!"line {ln}: expr index {idx} != table size {exprs}"
                    else exprs := exprs + 1;
                      outArr := outArr.push (jrec "const" (jpair (jstr "us" (idxArr us)) (jnum "name" ni)) "ie" idx)
                  | .error e => bad := s!"line {ln}: {e}"
                | .error e => bad := s!"line {ln}: {e}"
              | "#EA" =>
                let (r1, c) := c.nat; let (r2, c) := c.nat
                match r1, r2 with
                | .ok f, .ok a =>
                  if !c.done then bad := s!"line {ln}: #EA arity"
                  else if idx != exprs then bad := s!"line {ln}: expr index {idx} != table size {exprs}"
                  else exprs := exprs + 1;
                    outArr := outArr.push (jrec "app" (jpair (jnum "fn" f) (jnum "arg" a)) "ie" idx)
                | .error e, _ => bad := s!"line {ln}: {e}"
                | _, .error e => bad := s!"line {ln}: {e}"
              | "#EL" | "#EP" =>
                let (rb, c) := c.next; let (r1, c) := c.nat; let (r2, c) := c.nat; let (r3, c) := c.nat
                match rb, r1, r2, r3 with
                | .ok b, .ok ni, .ok t, .ok o =>
                  match biStr b with
                  | .error e => bad := s!"line {ln}: {e}"
                  | .ok bi =>
                    if !c.done then bad := s!"line {ln}: {tag} arity"
                    else if idx != exprs then bad := s!"line {ln}: expr index {idx} != table size {exprs}"
                    else
                      let key := if tag == "#EL" then "lam" else "forallE"
                      exprs := exprs + 1;
                        outArr := outArr.push (jrec key (jpair (jpair (jpair (jnum "type" t) (jnum "name" ni)) (jnum "body" o)) (jstr "binderInfo" (jsonEsc bi))) "ie" idx)
                | .error e, _, _, _ => bad := s!"line {ln}: {e}"
                | _, .error e, _, _ => bad := s!"line {ln}: {e}"
                | _, _, .error e, _ => bad := s!"line {ln}: {e}"
                | _, _, _, .error e => bad := s!"line {ln}: {e}"
              | "#EZ" =>
                let (r1, c) := c.nat; let (r2, c) := c.nat; let (r3, c) := c.nat; let (r4, c) := c.nat; let (r5, c) := c.nat
                match r1, r2, r3, r4, r5 with
                | .ok ni, .ok t, .ok v, .ok o, .ok nd =>
                  if !c.done || nd > 1 then bad := s!"line {ln}: #EZ arity/flag"
                  else if idx != exprs then bad := s!"line {ln}: expr index {idx} != table size {exprs}"
                  else exprs := exprs + 1;
                    outArr := outArr.push (jrec "letE" (jpair (jpair (jpair (jpair (jnum "value" v) (jnum "type" t)) (jbool "nondep" (nd == 1))) (jnum "name" ni)) (jnum "body" o)) "ie" idx)
                | .error e, _, _, _, _ => bad := s!"line {ln}: {e}"
                | _, .error e, _, _, _ => bad := s!"line {ln}: {e}"
                | _, _, .error e, _, _ => bad := s!"line {ln}: {e}"
                | _, _, _, .error e, _ => bad := s!"line {ln}: {e}"
                | _, _, _, _, .error e => bad := s!"line {ln}: {e}"
              | "#EJ" =>
                let (r1, c) := c.nat; let (r2, c) := c.nat; let (r3, c) := c.nat
                match r1, r2, r3 with
                | .ok ni, .ok i, .ok x =>
                  if !c.done then bad := s!"line {ln}: #EJ arity"
                  else if idx != exprs then bad := s!"line {ln}: expr index {idx} != table size {exprs}"
                  else exprs := exprs + 1;
                    outArr := outArr.push (jrec "proj" (jpair (jpair (jnum "typeName" ni) (jnum "struct" x)) (jnum "idx" i)) "ie" idx)
                | .error e, _, _ => bad := s!"line {ln}: {e}"
                | _, .error e, _ => bad := s!"line {ln}: {e}"
                | _, _, .error e => bad := s!"line {ln}: {e}"
              | "#ELN" =>
                if ts.size != 3 then bad := s!"line {ln}: #ELN arity"
                else match parseNatTok ts[2]! with
                  | .error e => bad := s!"line {ln}: {e}"
                  | .ok _ =>
                    if idx != exprs then bad := s!"line {ln}: expr index {idx} != table size {exprs}"
                    else exprs := exprs + 1;
                      outArr := outArr.push (jobj (jpair (jstr "natVal" (jsonEsc ts[2]!)) (jnum "ie" idx)))
              | "#ELS" =>
                if ts.size != 3 then bad := s!"line {ln}: #ELS arity"
                else match unescapeTok ts[2]! with
                  | .error e => bad := s!"line {ln}: {e}"
                  | .ok str =>
                    if idx != exprs then bad := s!"line {ln}: expr index {idx} != table size {exprs}"
                    else exprs := exprs + 1;
                      outArr := outArr.push (jobj (jpair (jstr "strVal" (jsonEsc str)) (jnum "ie" idx)))
              | t => bad := s!"line {ln}: unknown interning tag {t}"
        else if first.get? 0 == some '#' then
          match first with
          | "#AX" =>
            let (rn, c) := (Cur.mk ts 1).nat
            match rn with
            | .ok ni =>
              let (rk, c) := c.nat
              match rk with
              | .ok kk =>
                let (rps, c) := takeIdxList c kk
                match rps with
                | .ok ps =>
                  let (rt, c) := c.nat; let (ru, c) := c.nat
                  match rt, ru with
                  | .ok t, .ok un =>
                    if !c.done || un > 1 then bad := s!"line {ln}: #AX arity"
                    else outArr := outArr.push ( (jdecl "axiom" (jpair (jpair (jnum "type" t) (jnum "name" ni)) (jpair (jstr "levelParams" (idxArr ps)) (jbool "isUnsafe" (un == 1))))))
                  | .error e, _ => bad := s!"line {ln}: {e}"
                  | _, .error e => bad := s!"line {ln}: {e}"
                | .error e => bad := s!"line {ln}: {e}"
              | .error e => bad := s!"line {ln}: {e}"
            | .error e => bad := s!"line {ln}: {e}"
          | "#DEF" =>
            let (rn, c) := (Cur.mk ts 1).nat
            match rn with
            | .ok ni =>
              let (rk, c) := c.nat
              match rk with
              | .ok kk =>
                let (rps, c) := takeIdxList c kk
                match rps with
                | .ok ps =>
                  let (rt, c) := c.nat; let (rv, c) := c.nat; let (rh, c) := c.next
                  let (rs, c) := c.next; let (rm, c) := c.nat
                  match rt, rv, rh, rs, rm with
                  | .ok t, .ok v, .ok h, .ok sf, .ok m =>
                    match hintJson h, safetyStr sf with
                    | .error e, _ => bad := s!"line {ln}: {e}"
                    | _, .error e => bad := s!"line {ln}: {e}"
                    | .ok hj, .ok sfs =>
                      let (rall, c) := takeIdxList c m
                      match rall with
                      | .ok all =>
                        if !c.done then bad := s!"line {ln}: #DEF arity"
                        else outArr := outArr.push (jdecl "def" (jpair (jpair (jpair (jpair (jpair (jpair
                            (jnum "value" v) (jnum "type" t)) (jstr "safety" (jsonEsc sfs))) (jnum "name" ni))
                            (jstr "levelParams" (idxArr ps))) (jstr "hints" hj)) (jstr "all" (idxArr all))))
                      | .error e => bad := s!"line {ln}: {e}"
                  | .error e, _, _, _, _ => bad := s!"line {ln}: {e}"
                  | _, .error e, _, _, _ => bad := s!"line {ln}: {e}"
                  | _, _, .error e, _, _ => bad := s!"line {ln}: {e}"
                  | _, _, _, .error e, _ => bad := s!"line {ln}: {e}"
                  | _, _, _, _, .error e => bad := s!"line {ln}: {e}"
                | .error e => bad := s!"line {ln}: {e}"
              | .error e => bad := s!"line {ln}: {e}"
            | .error e => bad := s!"line {ln}: {e}"
          | "#THM" =>
            let (rn, c) := (Cur.mk ts 1).nat
            match rn with
            | .ok ni =>
              let (rk, c) := c.nat
              match rk with
              | .ok kk =>
                let (rps, c) := takeIdxList c kk
                match rps with
                | .ok ps =>
                  let (rt, c) := c.nat; let (rv, c) := c.nat; let (rm, c) := c.nat
                  match rt, rv, rm with
                  | .ok t, .ok v, .ok m =>
                    let (rall, c) := takeIdxList c m
                    match rall with
                    | .ok all =>
                      if !c.done then bad := s!"line {ln}: #THM arity"
                      else outArr := outArr.push (jdecl "thm" (jpair (jpair (jpair (jnum "value" v) (jnum "type" t)) (jnum "name" ni)) (jpair (jstr "levelParams" (idxArr ps)) (jstr "all" (idxArr all)))))
                    | .error e => bad := s!"line {ln}: {e}"
                  | .error e, _, _ => bad := s!"line {ln}: {e}"
                  | _, .error e, _ => bad := s!"line {ln}: {e}"
                  | _, _, .error e => bad := s!"line {ln}: {e}"
                | .error e => bad := s!"line {ln}: {e}"
              | .error e => bad := s!"line {ln}: {e}"
            | .error e => bad := s!"line {ln}: {e}"
          | "#OPA" =>
            let (rn, c) := (Cur.mk ts 1).nat
            match rn with
            | .ok ni =>
              let (rk, c) := c.nat
              match rk with
              | .ok kk =>
                let (rps, c) := takeIdxList c kk
                match rps with
                | .ok ps =>
                  let (rt, c) := c.nat; let (rv, c) := c.nat; let (ru, c) := c.nat; let (rm, c) := c.nat
                  match rt, rv, ru, rm with
                  | .ok t, .ok v, .ok un, .ok m =>
                    let (rall, c) := takeIdxList c m
                    match rall with
                    | .ok all =>
                      if !c.done || un > 1 then bad := s!"line {ln}: #OPA arity"
                      else outArr := outArr.push (jdecl "opaque" (jpair (jpair (jpair (jnum "value" v) (jnum "type" t)) (jnum "name" ni)) (jpair (jpair (jstr "levelParams" (idxArr ps)) (jbool "isUnsafe" (un == 1))) (jstr "all" (idxArr all)))))
                    | .error e => bad := s!"line {ln}: {e}"
                  | .error e, _, _, _ => bad := s!"line {ln}: {e}"
                  | _, .error e, _, _ => bad := s!"line {ln}: {e}"
                  | _, _, .error e, _ => bad := s!"line {ln}: {e}"
                  | _, _, _, .error e => bad := s!"line {ln}: {e}"
                | .error e => bad := s!"line {ln}: {e}"
              | .error e => bad := s!"line {ln}: {e}"
            | .error e => bad := s!"line {ln}: {e}"
          | "#QUOT" =>
            let (rn, c) := (Cur.mk ts 1).nat
            match rn with
            | .ok ni =>
              let (rk, c) := c.nat
              match rk with
              | .ok kk =>
                let (rps, c) := takeIdxList c kk
                match rps with
                | .ok ps =>
                  let (rt, c) := c.nat; let (rkd, c) := c.nat
                  match rt, rkd with
                  | .ok t, .ok kd =>
                    let ks : String := match kd with | 0 => "type" | 1 => "ctor" | 2 => "lift" | 3 => "ind" | _ => "?"
                    if !c.done || ks == "?" then bad := s!"line {ln}: #QUOT arity/kind"
                    else outArr := outArr.push (jdecl "quot" (jpair (jpair (jnum "type" t) (jnum "name" ni)) (jpair (jstr "levelParams" (idxArr ps)) (jstr "kind" (jsonEsc ks)))))
                  | .error e, _ => bad := s!"line {ln}: {e}"
                  | _, .error e => bad := s!"line {ln}: {e}"
                | .error e => bad := s!"line {ln}: {e}"
              | .error e => bad := s!"line {ln}: {e}"
            | .error e => bad := s!"line {ln}: {e}"
          | "#INDG" =>
            let (rnt, c) := (Cur.mk ts 1).nat
            match rnt with
            | .ok nt =>
              let (rnc, c) := c.nat
              match rnc with
              | .ok nc =>
                let (rnr, c) := c.nat
                match rnr with
                | .ok nr =>
                  if !c.done then bad := s!"line {ln}: #INDG arity"
                  else if grp.open then bad := s!"line {ln}: #INDG inside #INDG"
                  else if nt + nc + nr == 0 then
                    outArr := outArr.push (emitIndg grp)
                  else
                    grp := { grp with needT := nt, needC := nc, needR := nr, itys := #[], icts := #[], ircs := #[] }
                | .error e => bad := s!"line {ln}: {e}"
              | .error e => bad := s!"line {ln}: {e}"
            | .error e => bad := s!"line {ln}: {e}"
          | "#ITY" | "#ICT" | "#IRC" =>
            if !grp.open then bad := s!"line {ln}: {first} outside #INDG"
            else if first == "#ITY" && grp.needT == 0 then bad := s!"line {ln}: #ITY after types phase"
            else if first == "#ICT" && (grp.needT > 0 || grp.needC == 0) then bad := s!"line {ln}: #ICT out of phase"
            else if first == "#IRC" && (grp.needT > 0 || grp.needC > 0 || grp.needR == 0) then bad := s!"line {ln}: #IRC out of phase"
            else
              let parsed : Except String String :=
                match first with
                | "#ITY" => parseITY l | "#ICT" => parseICT l | _ => parseIRC l
              match parsed with
              | .error e => bad := s!"line {ln}: {e}"
              | .ok js =>
                if first == "#ITY" then
                  grp := { grp with needT := grp.needT - 1, itys := grp.itys.push js }
                else if first == "#ICT" then
                  grp := { grp with needC := grp.needC - 1, icts := grp.icts.push js }
                else
                  grp := { grp with needR := grp.needR - 1, ircs := grp.ircs.push js }
                if !grp.open then outArr := outArr.push (emitIndg grp)
          | t =>
            if grp.open then bad := s!"line {ln}: declaration tag {t} inside #INDG"
            else bad := s!"line {ln}: unknown declaration tag {t}"
        else bad := s!"line {ln}: line does not start with index or #"
    if bad.isNone && grp.open then bad := some s!"line {ln}: EOF inside #INDG"
    match bad with
    | some e =>
      IO.eprintln s!"liexport2json: {e}"
      return 1
    | none =>
      if outArr.size <= 1 then IO.eprintln "liexport2json: empty body"; return 1
      IO.FS.withFile outp IO.FS.Mode.write fun fh =>
        for l in outArr do
          fh.putStrLn l
      IO.println s!"liexport2json: lines={outArr.size} names={names} levels={levels} exprs={exprs}"
      return 0
  | _ =>
    IO.eprintln "usage: LiexportToJson <in.liexport> <out.ndjson>"
    return 1
