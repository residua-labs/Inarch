-- E4b census: classify theorems of the imported environment into
-- (1) statement and proof inside HOL's rules, (2) statement expressible in
-- HOL but proof outside, (3) statement itself not HOL-expressible.
-- Input args: <module-list-file> <out-tsv> [start] [count]
import Lean
open Lean

partial def lvlHeight : Level → Nat
  | .zero => 0
  | .succ l => lvlHeight l + 1
  | .max a b => max (lvlHeight a) (lvlHeight b)
  | .imax a b => max (lvlHeight a) (lvlHeight b)
  | .param _ => 0
  | .mvar _ => 0

partial def constsOf (e : Expr) (acc : Std.HashSet Name) : Std.HashSet Name :=
  match e with
  | .const n _ => acc.insert n
  | .app f x => constsOf x (constsOf f acc)
  | .lam _ d b _ => constsOf b (constsOf d acc)
  | .forallE _ d b _ => constsOf b (constsOf d acc)
  | .letE _ t v b _ => constsOf b (constsOf v (constsOf t acc))
  | .mdata _ b => constsOf b acc
  | .proj _ _ b => constsOf b acc
  | _ => acc

structure ScanHit where
  universeAboveBase : Bool := false
  typeFamily : Bool := false
  deriving Inhabited

/-- Strip parameter-metadata wrappers (elaboration artifacts). -/
partial def stripMeta : Expr → Expr
  | .mdata _ x => stripMeta x
  | .app (.const c _) x =>
    if c == ``outParam || c == ``semiOutParam then stripMeta x
    else .app (.const c []) x
  | e => e

partial def scanExpr (e : Expr) (hit : ScanHit) : ScanHit :=
  match e with
  | .sort l =>
    if lvlHeight l ≥ 2 then { hit with universeAboveBase := true } else hit
  | .app f x => scanExpr x (scanExpr f hit)
  | .lam _ d b _ => scanExpr b (scanExpr d hit)
  | .forallE _ d b _bi =>
    let hit := scanExpr d hit
    let hit := Id.run do
      let mut h := hit
      let mut cur := e
      let mut nonSortDom := false
      let mut finResult : Option Expr := none
      while true do
        match cur with
        | .forallE _ dd bb _ =>
          let d2 := stripMeta dd
          match d2 with
          | .sort _ => pure ()
          | _ => nonSortDom := true
          cur := bb
        | other => finResult := some other; break
      match finResult with
      | some (.sort l) =>
        if nonSortDom && lvlHeight l ≥ 1 then
          h := { h with typeFamily := true }
      | _ => pure ()
      return h
    scanExpr b hit
  | .letE _ t v b _ => scanExpr b (scanExpr v (scanExpr t hit))
  | .mdata _ b => scanExpr b hit
  | .proj _ _ b => scanExpr b hit
  | _ => hit

def numeralEncoding (n : Name) : Bool :=
  n == ``OfNat || n == ``OfNat.ofNat ||
  (match n with
   | .str _ s => s.startsWith "instOfNat"
   | _ => false)

def valueOf (ci : ConstantInfo) : Option Expr :=
  match ci with
  | .thmInfo i => some i.value
  | .defnInfo i => some i.value
  | .opaqueInfo i => some i.value
  | _ => ci.value?

/-- Strict violation scan of a constant's type and value. -/
def classifyConst (env : Environment) (n : Name) (aware : Bool) : Option String :=
  match env.find? n with
  | none => none
  | some ci =>
    let hit0 : ScanHit := {}
    let hit1 := scanExpr ci.type hit0
    let hit2 := match valueOf ci with
      | some v => scanExpr v hit1
      | none => hit1
    if hit2.typeFamily && !(aware && numeralEncoding n) then some "type_family"
    else if hit2.universeAboveBase then some "universe_above_base"
    else none

/-- Closure verdict: first violating constant in discovery order, or none.
Memoized per constant across seeds: violation existence in a closure is
seed-independent. -/
structure WalkState where
  memo : Std.HashMap Name (Option (Name × String)) := {}

partial def closureVerdict (env : Environment) (seed : Expr) (aware : Bool)
    (st : WalkState) : Option (Name × String) × WalkState := Id.run do
  let mut st := st
  let mut visited : Std.HashSet Name := {}
  let mut worklist : Array Name := (constsOf seed {}).toArray
  let mut pos : Nat := 0
  while pos < worklist.size do
    let c := worklist[pos]!
    pos := pos + 1
    if visited.contains c then continue
    visited := visited.insert c
    if let some memoized := st.memo[c]? then
      match memoized with
      | some hit => return (some hit, st)
      | none => continue
    match env.find? c with
    | none => continue
    | some ci =>
      if let some kind := classifyConst env c aware then
        return (some (c, kind), st)
      let mut cs := constsOf ci.type {}
      if let some v := valueOf ci then cs := constsOf v cs
      for n in cs do
        if !visited.contains n then worklist := worklist.push n
  return (none, st)

/-- Statement expressibility: embedded scan of the statement type plus a
one-level check of the type formers it references (their own telescopes). -/
def stmtVerdict (env : Environment) (ty : Expr) : Option String :=
  let hit := scanExpr ty {}
  if hit.typeFamily then some "type_family:embedded"
  else if hit.universeAboveBase then some "universe_above_base:embedded"
  else
    let cs := constsOf ty {}
    Id.run do
      for c in cs do
        match env.find? c with
        | some ci =>
          let h := scanExpr ci.type {}
          if h.typeFamily then return some s!"type_family:{c}"
          if h.universeAboveBase then return some s!"universe_above_base:{c}"
        | none => pure ()
      return none

def main (args : List String) : IO Unit := do
  let modFile := args.getD 0 "modules.txt"
  let outp := args.getD 1 "e4b-census.tsv"
  let start := (args.getD 2 "0").toNat!
  let count := (args.getD 3 "0").toNat!  -- 0 = all
  -- load all listed modules
  let modLines ← IO.FS.readFile modFile
  let mods := (modLines.splitOn "\n").filter (fun l => !l.isEmpty)
    |>.map fun m => { module := m.toName : Import }
  IO.println s!"e4b: importing {mods.length} modules"
  let env ← importModules mods.toArray {}
  IO.println s!"e4b: environment ready"
  -- collect theorem constants declared in the imported modules
  let mut thms : Array Name := #[]
  for midx in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[midx]!
    if !mod.toString.startsWith "Mathlib" then continue
    for ci in env.header.moduleData[midx]!.constants do
      match ci with
      | .thmInfo _ => thms := thms.push ci.name
      | _ => pure ()
  -- deterministic order
  thms := thms.qsort (fun a b => a.toString < b.toString)
  IO.println s!"e4b: {thms.size} theorems"
  let total := if count == 0 then thms.size else min count (thms.size - start)
  let mut st : WalkState := {}
  let mut c1 := 0; let mut c2 := 0; let mut c3 := 0
  let mut h ← IO.FS.Handle.mk outp IO.FS.Mode.write
  h.putStr "theorem\tclass\tstmt_verdict\tproof_verdict\n"
  for i in [:total] do
    let n := thms[start + i]!
    let some ci := env.find? n | continue
    let sv := stmtVerdict env ci.type
    match sv with
    | some v =>
      c3 := c3 + 1
      h.putStr s!"{n}\t3\t{v}\t\n"
    | none =>
      let seed := match valueOf ci with
        | some v => v
        | none => ci.type
      let (pv, st') := closureVerdict env seed true st
      st := st'
      match pv with
      | none =>
        c1 := c1 + 1
        h.putStr s!"{n}\t1\t\t\n"
      | some (c, kind) =>
        c2 := c2 + 1
        h.putStr s!"{n}\t2\t\t{kind}:{c}\n"
    if (i+1) % 500 == 0 then
      h.flush
      IO.println s!"e4b-progress {i+1}/{total} c1={c1} c2={c2} c3={c3}"
  h.flush
  IO.println s!"e4b-done total={total} c1={c1} c2={c2} c3={c3}"
