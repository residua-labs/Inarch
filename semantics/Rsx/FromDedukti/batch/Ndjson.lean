import Translate

-- provenance: reports/rcic-diff/tools/LiexportToJson.lean@HEAD via port
-- (NDJSON 3.1.0 record shapes of residua-liexport/lean4export; this module
--  also parses them for prefix seeding and old-statement splicing)

namespace Rsx.FromDedukti.Batch

/-! ## JSON helpers -/

def jsonEsc (s : String) : String := Id.run do
  let mut out := "\""
  for c in s.toList do
    match c with
    | '"' => out := out ++ "\\\""
    | '\\' => out := out ++ "\\\\"
    | '\n' => out := out ++ "\\n"
    | '\r' => out := out ++ "\\r"
    | '\t' => out := out ++ "\\t"
    | c =>
      if c.toNat < 0x20 then out := out ++ s!"\\u{Nat.toDigits 16 c.toNat |>.leftpad 4 '0'}"
      else out := out.push c
  return out ++ "\""

private def jstr (key v : String) : String := jsonEsc key ++ ":" ++ v
private def idxArr (a : List Nat) : String := "[" ++ String.intercalate "," (a.map toString) ++ "]"

/-! ## Emitters -/

/-- `{"str":{"str":"C","pre":P},"in":I}` -/
def emitNameRec (parent : Nat) (comp : String) (idx : Nat) : String :=
  "{\"str\":{\"str\":" ++ jsonEsc comp ++ ",\"pre\":" ++ toString parent ++
    "},\"in\":" ++ toString idx ++ "}"

/-- `{"num":{"pre":P,"i":N},"in":I}` -/
def emitNameNum (parent num idx : Nat) : String :=
  "{\"num\":{\"pre\":" ++ toString parent ++ ",\"i\":" ++ toString num ++
    "},\"in\":" ++ toString idx ++ "}"

/-- Level record. `zero` is index 0 implicitly and never emitted. -/
def emitLevelRec : Lv → Nat → String
  | .zero, _ => ""
  | .succ a, i => "{\"succ\":" ++ toString a ++ ",\"il\":" ++ toString i ++ "}"
  | .max a b, i => "{\"max\":[" ++ toString a ++ "," ++ toString b ++ "],\"il\":" ++ toString i ++ "}"
  | .imax a b, i => "{\"imax\":[" ++ toString a ++ "," ++ toString b ++ "],\"il\":" ++ toString i ++ "}"
  | .param n, i => "{\"param\":" ++ toString n ++ ",\"il\":" ++ toString i ++ "}"

/-- Expr record. `Nd.lam/pi/letE` carry the binder-name index. -/
def emitExprRec : Nd → Nat → String
  | .bvar i, idx => "{\"bvar\":" ++ toString i ++ ",\"ie\":" ++ toString idx ++ "}"
  | .sort l, idx => "{\"sort\":" ++ toString l ++ ",\"ie\":" ++ toString idx ++ "}"
  | .const n us, idx => "{\"const\":{\"us\":" ++ idxArr us ++ ",\"name\":" ++ toString n ++
      "},\"ie\":" ++ toString idx ++ "}"
  | .app f a, idx => "{\"app\":{\"fn\":" ++ toString f ++ ",\"arg\":" ++ toString a ++
      "},\"ie\":" ++ toString idx ++ "}"
  | .lam d n b, idx => "{\"lam\":{\"type\":" ++ toString d ++ ",\"name\":" ++ toString n ++
      ",\"body\":" ++ toString b ++ ",\"binderInfo\":\"default\"},\"ie\":" ++ toString idx ++ "}"
  | .pi d n b, idx => "{\"forallE\":{\"type\":" ++ toString d ++ ",\"name\":" ++ toString n ++
      ",\"body\":" ++ toString b ++ ",\"binderInfo\":\"default\"},\"ie\":" ++ toString idx ++ "}"
  | .letE t v n b, idx => "{\"letE\":{\"value\":" ++ toString v ++ ",\"type\":" ++ toString t ++
      ",\"nondep\":true,\"name\":" ++ toString n ++ ",\"body\":" ++ toString b ++
      "},\"ie\":" ++ toString idx ++ "}"
  | .lit n, idx => "{\"natVal\":\"" ++ toString n ++ "\",\"ie\":" ++ toString idx ++ "}"

def emitThm (value ty name : Nat) (levelParams : List Nat := []) : String :=
  "{\"thm\":{\"value\":" ++ toString value ++ ",\"type\":" ++ toString ty ++
    ",\"name\":" ++ toString name ++ ",\"levelParams\":" ++ idxArr levelParams ++
    ",\"all\":[" ++ toString name ++ "]}}"

def emitDef (value ty name : Nat) (hints := "{\"regular\":1}") (levelParams : List Nat := []) : String :=
  "{\"def\":{\"value\":" ++ toString value ++ ",\"type\":" ++ toString ty ++
    ",\"safety\":\"safe\",\"name\":" ++ toString name ++
    ",\"levelParams\":" ++ idxArr levelParams ++ ",\"hints\":" ++ hints ++
    ",\"all\":[" ++ toString name ++ "]}}"

def emitAxiom (ty name : Nat) : String :=
  "{\"axiom\":{\"type\":" ++ toString ty ++ ",\"name\":" ++ toString name ++
    ",\"levelParams\":[],\"isUnsafe\":false}}"

def emitMeta : String :=
  "{\"meta\":{\"lean\":{\"version\":\"4.14.0\",\"githash\":\"410fab7284703f41660ca2454218dcca9b2ec896\"},\"format\":{\"version\":\"3.1.0\"},\"exporter\":{\"version\":\"1\",\"name\":\"residua-dedukti-batch+Ndjson\"}}}"

inductive J where
  | obj : List (String × J) → J
  | arr : Array J → J
  | str : String → J
  | num : Nat → J
  | bool : Bool → J
  | null : J
  deriving Inhabited, Repr

def J.get? : J → String → Option J
  | .obj kvs, k => kvs.lookup k
  | _, _ => none

def J.nat? : J → Option Nat
  | .num n => some n
  | _ => none

def J.str? : J → Option String
  | .str s => some s
  | _ => none

def J.arr? : J → Option (Array J)
  | .arr a => some a
  | _ => none

/-- A bounded JSON parser sufficient for export records (one line each). -/
partial def parseJson (s : String) : Except String J := do
  let chars := s.toList.toArray
  let rec skip (i : Nat) : Nat :=
    if i < chars.size && (chars[i]! == ' ' || chars[i]! == '\t' || chars[i]! == '\n' ||
        chars[i]! == '\r') then skip (i + 1) else i
  let rec string (i : Nat) : Except String (String × Nat) := do
    if i >= chars.size || chars[i]! != '"' then throw "expected string"
    let mut j := i + 1
    let mut out := ""
    while j < chars.size do
      let c := chars[j]!
      if c == '"' then return (out, j + 1)
      else if c == '\\' then
        if j + 1 >= chars.size then throw "bad escape"
        match chars[j + 1]! with
        | 'n' => out := out.push '\n'; j := j + 2
        | 't' => out := out.push '\t'; j := j + 2
        | 'r' => out := out.push '\r'; j := j + 2
        | '"' => out := out.push '"'; j := j + 2
        | '\\' => out := out.push '\\'; j := j + 2
        | '/' => out := out.push '/'; j := j + 2
        | 'u' =>
          let hex := String.mk (chars.toList.drop (j + 2) |>.take 4)
          let n := hex.toList.foldl (fun acc c => acc * 16 + (if c.isDigit then c.toNat - '0'.toNat else c.toLower.toNat - 'a'.toNat + 10)) 0
          out := out.push (Char.ofNat n); j := j + 6
        | _ => throw "bad escape"
      else out := out.push c; j := j + 1
    throw "unterminated string"
  let rec value (i : Nat) : Except String (J × Nat) := do
    let i := skip i
    if i >= chars.size then throw "eof"
    match chars[i]! with
    | '{' =>
      let mut j := skip (i + 1)
      let mut kvs : List (String × J) := []
      if j < chars.size && chars[j]! == '}' then return (.obj [], j + 1)
      while true do
        let (k, j') ← string j
        j := skip j'
        if j >= chars.size || chars[j]! != ':' then throw "expected :"
        let (v, j'') ← value (j + 1)
        kvs := (k, v) :: kvs
        j := skip j''
        if j < chars.size && chars[j]! == ',' then j := skip (j + 1)
        else if j < chars.size && chars[j]! == '}' then
          return (.obj kvs.reverse, j + 1)
        else throw "expected , or }"
      throw "unreachable"
    | '[' =>
      let mut j := skip (i + 1)
      let mut elems : Array J := #[]
      if j < chars.size && chars[j]! == ']' then return (.arr elems, j + 1)
      while true do
        let (v, j') ← value j
        elems := elems.push v
        j := skip j'
        if j < chars.size && chars[j]! == ',' then j := j + 1
        else if j < chars.size && chars[j]! == ']' then
          return (.arr elems, j + 1)
        else throw "expected , or ]"
      throw "unreachable"
    | '"' => do
      let (str, j) ← string i
      return (.str str, j)
    | 't' =>
      if s.drop i |>.startsWith "true" then return (.bool true, i + 4) else throw "bad lit"
    | 'f' =>
      if s.drop i |>.startsWith "false" then return (.bool false, i + 5) else throw "bad lit"
    | 'n' =>
      if s.drop i |>.startsWith "null" then return (.null, i + 4) else throw "bad lit"
    | _ =>
      let mut j := i
      while j < chars.size && (chars[j]!.isDigit || chars[j]! == '-') do j := j + 1
      match (String.mk (chars.toList.drop i |>.take (j - i))).toNat? with
      | some n => return (.num n, j)
      | none => throw s!"bad number at {i}"
  (·.1) <$> value 0

/-- Raw flat node with OLD indices (name/level ids as exported). -/
inductive OldNd where
  | bvar (i : Nat)
  | sort (lv : Nat)
  | const (name : Nat) (us : List Nat)
  | app (f a : Nat)
  | lam (dom name body : Nat)
  | pi (dom name body : Nat)
  | letE (ty val name body : Nat)
  | lit (n : Nat)
  | proj (typeName : Nat) (idx : Nat) (struct : Nat)
  | strVal (s : String)
  | mdata (expr : Nat)
  deriving Inhabited, Repr

/-- Tables of an old/prefix NDJSON file, indexed by the declared `in`/`il`/`ie`
    values (cone files have non-contiguous, unordered indices). -/
structure OldPool where
  names : Std.HashMap Nat (Nat × String) := {}  -- in → (preIdx, comp); 0 = anon
  levels : Std.HashMap Nat Lv := {}             -- il → node (level 0 = zero implicit)
  exprs : Std.HashMap Nat OldNd := {}           -- ie → node
  decls : Array String := #[]                   -- raw decl lines for pass-through
  lines : Array String := #[]                   -- all non-meta raw lines (interleaved
  -- pool records and decls, emitted verbatim so old indices stay live)
  deriving Inhabited

/-- Dotted path of an interned old name. -/
partial def OldPool.namePath (o : OldPool) (idx : Nat) : Except String String := do
  if idx == 0 then return ""
  let mut acc : List String := []
  let mut i := idx
  let mut fuel := 1000
  while i != 0 && fuel > 0 do
    fuel := fuel - 1
    let some (p, c) := o.names[i]? | throw s!"ndjson_bad_name {i}"
    acc := c :: acc
    i := p
  return String.intercalate "." acc

/-- Level record body → `Lv` (`il` handled by the caller). -/
def parseLv (j : J) : Option Lv :=
  if let some a := (j.get? "succ").bind J.nat? then some (.succ a)
  else if let some arr := (j.get? "max").bind J.arr? then
    match arr[0]?.bind J.nat?, arr[1]?.bind J.nat? with
    | some a, some b => some (.max a b)
    | _, _ => none
  else if let some arr := (j.get? "imax").bind J.arr? then
    match arr[0]?.bind J.nat?, arr[1]?.bind J.nat? with
    | some a, some b => some (.imax a b)
    | _, _ => none
  else if let some n := (j.get? "param").bind J.nat? then some (.param n)
  else none

/-- Expr record body → `OldNd` (`ie` handled by the caller). -/
def parseOldNd (j : J) : Option OldNd :=
  if let some i := (j.get? "bvar").bind J.nat? then some (.bvar i)
  else if let some l := (j.get? "sort").bind J.nat? then some (.sort l)
  else if let some r := j.get? "const" then
    match (r.get? "name").bind J.nat? with
    | some n =>
      let us := ((r.get? "us").bind J.arr?).map
        (fun a => a.toList.filterMap J.nat?) |>.getD []
      some (.const n us)
    | none => none
  else if let some r := j.get? "app" then
    match (r.get? "fn").bind J.nat?, (r.get? "arg").bind J.nat? with
    | some f, some a => some (.app f a)
    | _, _ => none
  else if let some r := j.get? "lam" then
    match (r.get? "type").bind J.nat?, (r.get? "name").bind J.nat?,
        (r.get? "body").bind J.nat? with
    | some d, some n, some b => some (.lam d n b)
    | _, _, _ => none
  else if let some r := j.get? "forallE" then
    match (r.get? "type").bind J.nat?, (r.get? "name").bind J.nat?,
        (r.get? "body").bind J.nat? with
    | some d, some n, some b => some (.pi d n b)
    | _, _, _ => none
  else if let some r := j.get? "letE" then
    match (r.get? "value").bind J.nat?, (r.get? "type").bind J.nat?,
        (r.get? "name").bind J.nat?, (r.get? "body").bind J.nat? with
    | some v, some t, some n, some b => some (.letE t v n b)
    | _, _, _, _ => none
  else if let some r := j.get? "proj" then
    match (r.get? "typeName").bind J.nat?, (r.get? "idx").bind J.nat?,
        (r.get? "struct").bind J.nat? with
    | some tn, some i, some st => some (.proj tn i st)
    | _, _, _ => none
  else if let some r := j.get? "mdata" then
    match (r.get? "expr").bind J.nat? with
    | some x => some (.mdata x)
    | none => none
  else if let some s := (j.get? "natVal").bind J.str? then
    match s.toNat? with
    | some n => some (.lit n)
    | none => none
  else if let some s := (j.get? "strVal").bind J.str? then some (.strVal s)
  else none

/-- Fold one NDJSON line into the pool tables. -/
def OldPool.line (o : OldPool) (line : String) : Except String OldPool := do
  let j ← parseJson line
  if j.get? "meta" |>.isSome then return o
  let o := { o with lines := o.lines.push line.trimRight }
  if let some r := j.get? "str" then
    let some str := (r.get? "str").bind J.str? | throw "ndjson_str_field"
    let some pre := (r.get? "pre").bind J.nat? | throw "ndjson_pre_field"
    let some i := (j.get? "in").bind J.nat? | throw "ndjson_in_field"
    return { o with names := o.names.insert i (pre, str) }
  else if let some r := j.get? "num" then
    let some pre := (r.get? "pre").bind J.nat? | throw "ndjson_pre_field"
    let some i := (r.get? "i").bind J.nat? | throw "ndjson_i_field"
    let some n := (j.get? "in").bind J.nat? | throw "ndjson_in_field"
    -- num records share the `in` index space with str records
    return { o with names := o.names.insert n (pre, toString i) }
  else if let some i := (j.get? "il").bind J.nat? then
    let some nd := parseLv j | throw "ndjson_level_node"
    return { o with levels := o.levels.insert i nd }
  else if let some ie := (j.get? "ie").bind J.nat? then
    let some nd := parseOldNd j | throw "ndjson_expr_node"
    return { o with exprs := o.exprs.insert ie nd }
  else
    -- decl records and anything else: keep the raw line for pass-through
    return { o with decls := o.decls.push line }

/-- Load a whole NDJSON file into OldPool. -/
def OldPool.load (path : System.FilePath) : IO (Except String OldPool) := do
  let mut pool : OldPool := {}
  let stream ← IO.FS.Handle.mk path .read
  let mut bad : Option String := none
  repeat
    let line ← stream.getLine
    if line.isEmpty then break
    match pool.line line with
    | .ok p => pool := p
    | .error e => bad := some e; break
  match bad with
  | some e => return .error e
  | none => return .ok pool

/-- Remap state for splicing old exprs into the live Pool: old idx → new idx. -/
structure Splice where
  pool : Pool
  names : Std.HashMap Nat Nat := {}      -- old name idx → new idx
  levels : Std.HashMap Nat Nat := {}     -- old level idx → new level idx
  exprs : Std.HashMap Nat Nat := {}      -- old expr idx → new expr idx
  deriving Inhabited

/-- Old level idx → rsx Level (param unsupported: never in our data). -/
partial def oldLevel (o : OldPool) (idx : Nat) : Except String Level := do
  if idx == 0 then return .zero
  match o.levels[idx]? with
  | some .zero => return .zero
  | some (.succ a) => return .succ (← oldLevel o a)
  | some (.max a b) => return .max (← oldLevel o a) (← oldLevel o b)
  | some (.imax a b) => return .imax (← oldLevel o a) (← oldLevel o b)
  | some (.param _) => throw "ndjson_level_param"
  | none => throw s!"ndjson_bad_level {idx}"

/-- Old level idx → pool-interned level idx (`param` name payloads are
    interned too — cone statements carry level-parametric consts like
    `funext.{u}`). -/
partial def oldLevelNode (o : OldPool) (p : Pool) (idx : Nat) :
    Except String (Pool × Nat) := do
  if idx == 0 then return (p, 0)
  match o.levels[idx]? with
  | some .zero => return (p, 0)
  | some (.succ a) =>
    let (p, ai) ← oldLevelNode o p a
    return p.internLevel (.succ ai)
  | some (.max a b) =>
    let (p, ai) ← oldLevelNode o p a
    let (p, bi) ← oldLevelNode o p b
    return p.internLevel (.max ai bi)
  | some (.imax a b) =>
    let (p, ai) ← oldLevelNode o p a
    let (p, bi) ← oldLevelNode o p b
    return p.internLevel (.imax ai bi)
  | some (.param n) =>
    let path ← o.namePath n
    let (p, ni) := p.internName path
    return p.internLevel (.param ni)
  | none => throw s!"ndjson_bad_level {idx}"

/-- Direct child expr indices of an old node (mdata is transparent). -/
def OldNd.children : OldNd → List Nat
  | .bvar _ | .sort _ | .const _ _ | .lit _ | .strVal _ => []
  | .app f a => [f, a]
  | .lam d _ b | .pi d _ b => [d, b]
  | .letE t v _ b => [t, v, b]
  | .proj _ _ s => [s]
  | .mdata x => [x]

/-- Post-order (children-first) traversal from `start`, explicit stack —
    the recursive version overflowed the interpreter stack on deep
    statements, and `ie` order is not guaranteed deps-first. -/
partial def exprPostOrder (o : OldPool) (start : Nat) : List Nat := Id.run do
  let mut seen : Std.HashSet Nat := {}
  let mut wl : List (Nat × Bool) := [(start, false)]
  let mut order : List Nat := []
  while true do
    match wl with
    | [] => break
    | (i, done) :: rest =>
      wl := rest
      if done then order := i :: order
      else if seen.contains i then continue
      else
        seen := seen.insert i
        wl := (i, true) :: wl
        match o.exprs[i]? with
        | none => pure ()
        | some nd => wl := (nd.children.map (·, false)) ++ wl
  return order

/-- Intern one old node whose children are already in `st.exprs`. -/
def spliceNode (o : OldPool) (st : Splice) (idx : Nat) :
    Except String Splice := do
  if st.exprs.contains idx then return st
  let some nd := o.exprs[idx]? | throw s!"ndjson_bad_expr {idx}"
  let k (f : Nat) : Except String Nat :=
    match st.exprs[f]? with
    | some v => .ok v
    | none => .error s!"ndjson_splice_child {f}"
  match nd with
  | .bvar i =>
    let (pool, e) := st.pool.internExpr (.bvar i)
    return { st with exprs := st.exprs.insert idx e, pool }
  | .sort l =>
    let (pool, li) ← oldLevelNode o st.pool l
    let (pool, e) := pool.internExpr (.sort li)
    return { st with exprs := st.exprs.insert idx e, pool }
  | .const n us =>
    let path ← o.namePath n
    let (pool0, ni) := st.pool.internName path
    let mut p2 := pool0
    let mut lids : List Nat := []
    for u in us do
      let (pool', li) ← oldLevelNode o p2 u
      p2 := pool'; lids := lids ++ [li]
    let (pool, e) := p2.internExpr (.const ni lids)
    return { st with exprs := st.exprs.insert idx e, pool }
  | .app f a =>
    let (pool, e) := st.pool.internExpr (.app (← k f) (← k a))
    return { st with exprs := st.exprs.insert idx e, pool }
  | .lam d n b =>
    let path ← o.namePath n
    let (pool, ni) := st.pool.internName path
    let (pool, e) := pool.internExpr (.lam (← k d) ni (← k b))
    return { st with exprs := st.exprs.insert idx e, pool }
  | .pi d n b =>
    let path ← o.namePath n
    let (pool, ni) := st.pool.internName path
    let (pool, e) := pool.internExpr (.pi (← k d) ni (← k b))
    return { st with exprs := st.exprs.insert idx e, pool }
  | .letE t v n b =>
    let path ← o.namePath n
    let (pool, ni) := st.pool.internName path
    let (pool, e) := pool.internExpr (.letE (← k t) (← k v) ni (← k b))
    return { st with exprs := st.exprs.insert idx e, pool }
  | .lit n =>
    let (pool, e) := st.pool.internExpr (.lit n)
    return { st with exprs := st.exprs.insert idx e, pool }
  | .mdata x =>
    return { st with exprs := st.exprs.insert idx (← k x) }
  | .proj _ _ _ | .strVal _ =>
    throw s!"ndjson_unspliceable_expr {idx}"

/-- Splice old expr `idx` into the live pool. Iterative post-order walk —
    each node's children are interned before it. -/
partial def spliceExpr (o : OldPool) (st : Splice) (idx : Nat) :
    Except String Splice := do
  let mut st := st
  for i in (exprPostOrder o idx).reverse do
    st ← spliceNode o st i
  return st

end Rsx.FromDedukti.Batch
