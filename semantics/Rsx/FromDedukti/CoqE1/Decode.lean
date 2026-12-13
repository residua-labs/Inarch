import Lean
import ByteReader

-- provenance: Deducteam/CoqInE@4883327df0d8 via export
/- CoqInE 4883327df0d8, encodings/{interfaces,private,fixpoint}/predicates*.dk
   and src/{translator,inductives}.ml (typed declaration and rewrite layout). -/

namespace Rsx.FromDedukti.CoqE1

open Lean

inductive SourceSort where
  | prop
  | set
  | sprop
  | type
  | variable (name : String)
  | explicit (level : Level)
  deriving Inhabited, Repr, BEq

inductive Cic where
  | sort (s : SourceSort)
  | levelArg (level : Option Level)
  | cumulArg (lower upper : Level)
  | symbol (name : String)
  | app (fn arg : Cic)
  | pi (name : Option String) (domain body : Cic) (annotation : Option Cic)
  | lam (name : String) (domain : Cic) (body : Cic)
  | letE (name : String) (type value body : Cic)
  | matchE (name : String) (sort : SourceSort) (args : List Cic)
  | primitiveProj (index : Nat) (struct : Cic)
  | fix (selected : Nat) (members : List (List String × Nat × Cic × Cic))
  deriving Inhabited, Repr

abbrev FixClause := List String × Nat × Cic × Cic

structure Refusal where
  cls : String
  detail : String
  deriving Repr, Inhabited

abbrev DecodeM := Except Refusal

def Spelling.target (file : String) (name : String) : Name := Id.run do
  let (home, stem) :=
    match name.splitOn "." with
    | namespaceName :: stem :: [] => (namespaceName, stem)
    | _ => (file, name)
  let parts := home.splitOn "__"
  let parts := if parts.head? == some "Coq" then parts else "Coq" :: parts
  return .str (parts.foldl Name.str .anonymous) stem

private def spine : Term → List Term → Term × List Term
  | .app f a, args => spine f (a :: args)
  | head, args => (head, args)

private def view (t : Term) : String × List Term :=
  match spine t [] with
  | (.name n, args) => (n, args)
  | (_, args) => ("", args)

private def stem (n : String) : String :=
  (n.splitOn ".").getLast!

def coqLevelParam (n : Nat) : Name := .num `coqUniverse n

def isCoqLevelParam : Name → Bool
  | .num `coqUniverse _ => true
  | _ => false

abbrev UniverseNames := List (String × Level)

structure UniverseBound where
  lower : Level
  upper : Name
  deriving Inhabited, BEq

structure UniverseTelescope where
  params : List Name
  names : UniverseNames
  bound : Option (String × UniverseBound)

structure Universes where
  levels : UniverseNames := []
  witness : Option (String × (Level × Level)) := none
  /-- Read a closed `Coq.type` / `sup` / `axiom` / `rule` numeral as that
  level. Off on the first attempt: a monomorphic `Type` stays a metavariable. -/
  closedCodes : Bool := false

/-- CoqInE `translator.ml`, `coq_Lvl` and `Std.cl`: Nat is the code space
    of universe indices. Its local variables name target level parameters. -/
private partial def levelCode (levels : UniverseNames) (t : Term) : DecodeM Level :=
  match view t with
  | ("Coq.z", []) | ("cic.z", []) => pure .zero
  | ("Coq.s", [n]) | ("cic.s", [n]) => .succ <$> levelCode levels n
  | ("Coq.max", [a, b]) | ("cic.m", [a, b]) => mkLevelMax <$> levelCode levels a <*> levelCode levels b
  | (n, []) =>
    if let some level := levels.lookup n then pure level
    else throw ⟨"universe_index", n⟩
  | (n, _) => throw ⟨"universe_index", n⟩

def levelDomain (t : Term) : Bool := t == .name "Coq.Nat"

private def universeBinders (type : Term) : DecodeM (UniverseNames × Term) := do
  let rec collect (seen : UniverseNames) (t : Term) : DecodeM (UniverseNames × Term) := do
    match t with
    | .pi n domain body =>
      if levelDomain domain then
        let some n := n | throw ⟨"universe_binder", "anonymous level binder"⟩
        if (seen.lookup n).isSome then throw ⟨"universe_binder", s!"repeated {n}"⟩
        collect ((n, .param (coqLevelParam seen.length)) :: seen) body
      else pure (seen.reverse, t)
    | _ => pure (seen.reverse, t)
  collect [] type

private def universeLambdas (params : List Name) (body : Term) : DecodeM (UniverseNames × Term) := do
  match params with
  | [] => pure ([], body)
  | param :: rest =>
    let .lam n (some domain) body := body | throw ⟨"universe_binder", "missing level lambda"⟩
    unless levelDomain domain do throw ⟨"universe_binder", n⟩
    let (names, body) ← universeLambdas rest body
    if (names.lookup n).isSome then throw ⟨"universe_binder", s!"repeated {n}"⟩
    return ((n, .param param) :: names, body)

private partial def termUses (n : String) : Term → Bool
  | .type => false
  | .name m => m == n
  | .app f a => termUses n f || termUses n a
  | .pi _ d b => termUses n d || termUses n b
  | .lam _ d b => (d.map (termUses n)).getD false || termUses n b
  | .letIn _ d v b => termUses n d || termUses n v || termUses n b

private def isMatcher (n : String) : Bool :=
  let s := stem n
  s.startsWith "match____" || (s.splitOn "__match____").length >= 2 ||
    s.startsWith "match_"

private def levelOfNat : Nat → Level
  | 0 => .zero
  | n + 1 => .succ (levelOfNat n)

private partial def explicitSort (levels : UniverseNames) (t : Term) : DecodeM Level :=
  match view t with
  | ("Coq.prop", []) | ("cic.prop", []) => pure .zero
  | ("Coq.set", []) => pure (.succ .zero)
  | ("Coq.type", [u]) | ("cic.type", [u]) => .succ <$> levelCode levels u
  | ("Coq.axiom", [s]) => .succ <$> explicitSort levels s
  | ("cic.succ", [s]) | ("cic.next", [s]) => .succ <$> explicitSort levels s
  | ("Coq.rule", [a, b]) | ("cic.rule", [a, b]) => mkLevelIMax <$> explicitSort levels a <*> explicitSort levels b
  | ("Coq.sup", [a, b]) | ("cic.max", [a, b]) => mkLevelMax <$> explicitSort levels a <*> explicitSort levels b
  | (n, _) =>
    if n.startsWith "univs.Type" then
      match (n.drop 10).toNat? with
      | some k => pure (levelOfNat (k + 1))
      | none => throw ⟨"universe_code", n⟩
    else throw ⟨"universe_code", n⟩

private def cumulDomain? (domain : Term) : Option (Term × Term) := do
  let ("Coq.eps", [claim]) := view domain | none
  let ("Coq.Cumul", [lower, upper]) := view claim | none
  return (lower, upper)

private def castUniverse (levels : UniverseNames) (sort code : Term) : DecodeM Level := do
  let ("Coq.univ", [inner, _, .name "Coq.I"]) := view code
    | throw ⟨"universe_constraint", "expected a universe code at the cast endpoint"⟩
  let level ← explicitSort levels inner
  unless (← explicitSort levels sort).isEquiv (.succ level) do
    throw ⟨"universe_constraint", "cast code has the wrong ambient universe"⟩
  return level

private def decodeBound (levels : UniverseNames) (lower upper : Term) : DecodeM UniverseBound := do
  let .succ lower ← explicitSort levels lower
    | throw ⟨"universe_constraint", "expected a Type lower bound"⟩
  let .succ (.param upper) ← explicitSort levels upper
    | throw ⟨"universe_constraint", "expected a Type parameter as upper bound"⟩
  unless (lower.substParams (fun p => if p == upper then some .zero else none)) == lower do
    throw ⟨"universe_constraint", "upper parameter occurs in lower bound"⟩
  return { lower, upper }

/-- `tsorts.ml` emits ordered level binders followed by constraint witnesses.
    Specialize a Type upper parameter to its lower bound so that the
    cumulative cast becomes conversion in the target kernel. -/
def universeTelescope (type : Term) : DecodeM (UniverseTelescope × Term) := do
  let (names, type) ← universeBinders type
  let params := names.mapIdx fun i _ => coqLevelParam i
  if let .pi name domain type := type then
    if let some (lower, upper) := cumulDomain? domain then
      let some name := name | throw ⟨"universe_constraint", "anonymous constraint witness"⟩
      if (names.lookup name).isSome then throw ⟨"universe_constraint", name⟩
      let bound ← decodeBound names lower upper
      return (⟨params, names, some (name, bound)⟩, type)
  return (⟨params, names, none⟩, type)

private def instantiateUniverses (names : UniverseNames) (witness : Option (String × UniverseBound)) :
    Universes :=
  match witness with
  | none => { levels := names }
  | some (name, bound) =>
    let levels := names.map fun (n, l) =>
      (n, if l == .param bound.upper then bound.lower else l)
    let endpoint := Level.succ bound.lower
    { levels, witness := some (name, (endpoint, endpoint)) }

def UniverseTelescope.typeUniverses (tel : UniverseTelescope) : Universes :=
  instantiateUniverses tel.names tel.bound

def UniverseTelescope.bodyUniverses (tel : UniverseTelescope) (body : Term) :
    DecodeM (Universes × Term) := do
  let (names, body) ← universeLambdas tel.params body
  let some (_, expected) := tel.bound | return (instantiateUniverses names none, body)
  let .lam name (some domain) body := body
    | throw ⟨"universe_constraint", "missing constraint lambda"⟩
  let some (lower, upper) := cumulDomain? domain
    | throw ⟨"universe_constraint", "missing constraint domain"⟩
  unless (names.lookup name).isNone && (← decodeBound names lower upper) == expected do
    throw ⟨"universe_constraint", "constraint lambda disagrees with declaration type"⟩
  return (instantiateUniverses names (some (name, expected)), body)

def Universes.instantiate (universes : Universes) (params : List Name) (levels : List Level) :
    Universes :=
  let replace := fun (u : Level) => u.instantiateParams params levels
  { levels := universes.levels.map fun (n, u) => (n, replace u)
    witness := universes.witness.map fun (n, l, u) => (n, replace l, replace u)
    closedCodes := universes.closedCodes }

/-- CoqInE `tsorts.ml` / `coq_Lvl` writes a monomorphic `Type` as a closed
numeral (`Coq.z`, `Coq.s`, `Coq.max`). The first attempt still infers it.
`closedCodes` reads the numeral, and falls back when the code is open. -/
private def sortCode (bound : List String) (levels : UniverseNames) (t : Term)
    (closedCodes : Bool := false) : DecodeM SourceSort := do
  match view t with
  | ("Coq.prop", []) | ("cic.prop", []) => pure .prop
  | ("Coq.set", []) => pure .set
  | ("Coq.sprop", []) => pure .sprop
  | ("Coq.type", [_]) | ("Coq.axiom", [_]) | ("Coq.rule", [_, _]) |
    ("Coq.sup", [_, _]) | ("cic.type", [_]) | ("cic.succ", [_]) |
    ("cic.next", [_]) | ("cic.rule", [_, _]) | ("cic.max", [_, _]) =>
    if !levels.isEmpty then
      return .explicit (← explicitSort levels t)
    if closedCodes then
      match explicitSort [] t with
      | .ok level => return .explicit level
      | .error _ => return .type
    return .type
  | (n, []) =>
    if bound.contains n then pure (.variable n)
    else if n.startsWith "Coq__Universes." then pure .type
    else if n.startsWith "univs.Type" then
      if closedCodes then
        match explicitSort [] t with
        | .ok level => return .explicit level
        | .error _ => return .type
      return .type
    else throw ⟨"universe_code", reprStr t⟩
  | _ => throw ⟨"universe_code", reprStr t⟩

private partial def unaryNat (t : Term) : DecodeM Nat :=
  match view t with
  | ("Coq.z", []) => pure 0
  | ("Coq.s", [n]) => (· + 1) <$> unaryNat n
  | _ => throw ⟨"projection_shape", reprStr t⟩

private partial def numeral (t : Term) : DecodeM Nat :=
  match view t with
  | ("Coq._S", [n]) => (· + 1) <$> numeral n
  | (n, []) =>
    if let some i := (n.drop 4).toString.toNat? then
      if n.startsWith "Coq." then pure i else throw ⟨"fix_shape", n⟩
    else throw ⟨"fix_shape", n⟩
  | _ => throw ⟨"fix_shape", reprStr t⟩

private def fixPackage (count : Nat) (t : Term) : DecodeM (List Term) :=
  match t with
  | .lam n none body =>
    let (head, items) := view body
    if n == head && items.length == count then pure items
    else throw ⟨"fix_shape", "Church package head or arity"⟩
  | _ => throw ⟨"fix_shape", "Church package arity"⟩

private def fixBinders : Nat → Term → DecodeM (List String × Term)
  | 0, body => pure ([], body)
  | count + 1, .lam recursive none body => do
    let (names, body) ← fixBinders count body
    if names.contains recursive then throw ⟨"fix_shape", "duplicate recursive binder"⟩
    return (recursive :: names, body)
  | _, _ => throw ⟨"fix_shape", "recursive binder"⟩

structure MatchShape where
  home : String
  inductiveName : String
  sortIndex : Nat
  numParams : Nat
  numIndices : Nat
  ctors : Array String
  deriving Repr, Inhabited, ToJson, FromJson

structure SourceDecl where
  name : String
  opaqueBody : Bool
  type : Option Term
  value : Option Term
  encoded : String
  rewriteFixMajor : Option Nat := none
  deriving Repr, Inhabited

structure IncludedInductiveAlias where
  triggerDecl : String
  lhsInd : String
  lhsCtors : Array String
  lhsMatcher : String
  shape : MatchShape
  deriving Repr, Inhabited

structure SourceModule where
  name : String
  decls : Array SourceDecl := #[]
  matchers : Std.HashMap String (DecodeM MatchShape) := {}
  groups : Std.HashMap String String := {}
  constructors : Std.HashSet String := {}
  constructorFamily : Std.HashMap String String := {}
  refusals : Std.HashMap String Refusal := {}
  deriving Inhabited

private def blankHashDirectives (raw : ByteArray) : ByteArray := Id.run do
  let mut out := ByteArray.empty
  let mut atLineStart := true
  let mut directive := false
  for b in raw do
    if atLineStart then
      if b == 35 then
        directive := true
        atLineStart := false
        out := out.push 32
      else
        directive := false
        atLineStart := b == 32 || b == 9 || b == 13 || b == 10
        out := out.push b
    else if directive then
      if b == 10 then
        directive := false
        atLineStart := true
        out := out.push b
      else
        out := out.push 32
    else
      atLineStart := b == 10
      out := out.push b
  return out

/-- Batch's grammar accepts the functional fragment. Coq matcher patterns
also use Dedukti bracket notation for forced indices. Present those terms as
parenthesized subterms to the reader. Keep the spans of the producer's
commands so the ledger can hash the original bytes of a witness. -/
def patternBytes (raw0 : ByteArray) : ByteArray × Array (Nat × Nat) := Id.run do
  let raw := blankHashDirectives raw0
  let mut out := ByteArray.empty
  let mut spans := #[]
  let mut start := none
  let mut i := 0
  let mut comments := 0
  let mut escaped := false
  while i < raw.size do
    let b := raw[i]!
    let next := raw[i + 1]?.getD 0
    if escaped then
      out := out.push b
      if b == 124 && next == 125 then
        out := out.push next
        escaped := false
        i := i + 1
    else if b == 40 && next == 59 then
      out := (out.push b).push next
      comments := comments + 1
      i := i + 1
    else if comments > 0 then
      out := out.push b
      if b == 59 && next == 41 then
        out := out.push next
        comments := comments - 1
        i := i + 1
    else if b == 123 && next == 124 then
      if start.isNone then start := some i
      out := (out.push b).push next
      escaped := true
      i := i + 1
    else
      out := out.push (if b == 123 then 40 else if b == 125 then 41 else b)
      if start.isNone && !(Char.ofNat b.toNat).isWhitespace then
        start := some i
      if b == 46 && (next == 0 || (Char.ofNat next.toNat).isWhitespace || next == 40) then
        spans := spans.push (start.getD i, i + 1)
        start := none
    i := i + 1
  return (out, spans)

private def telescope : Term → Array (Option String × Term) →
    Array (Option String × Term) × Term
  | .pi n domain body, binders => telescope body (binders.push (n, domain))
  | other, binders => (binders, other)

private def matcherHeader (decl : SourceDecl) :
    DecodeM (String × Nat × Nat × Nat × Nat) := do
  let some header := decl.type | throw ⟨"match_signature", "missing matcher type"⟩
  let (binders, body) := telescope header #[]
  let (termHead, termArgs) := view body
  unless (termHead == "Coq.Term" || termHead == "cic.Term") && termArgs.length == 2 do
    throw ⟨"match_signature", "result is not Term s (motive …)"⟩
  let (.name resultSort, result) := (termArgs[0]!, termArgs[1]!)
    | throw ⟨"match_signature", "result is not Term s (motive …)"⟩
  let (motive, resultArgs) := view result
  let sortType := if termHead == "Coq.Term" then "Coq.Sort" else "cic.Sort"
  let some sortIndex := binders.findIdx? (· == (some resultSort, .name sortType))
    | throw ⟨"match_signature", "missing sort parameter"⟩
  let some motiveIndex := binders.findIdx? (fun b => b.1 == some motive)
    | throw ⟨"match_signature", "missing motive parameter"⟩
  let some (_, majorType) := binders.back? | throw ⟨"match_signature", "missing major"⟩
  let (majorHead, majorArgs) := view majorType
  unless (majorHead == "Coq.Term" || majorHead == "cic.Term") && majorArgs.length == 2 do
    throw ⟨"match_signature", "major type"⟩
  let ind := majorArgs[1]!
  let (family, parameters) := view ind
  let numParams := motiveIndex - 1
  let numIndices := resultArgs.length - 1
  unless motiveIndex > sortIndex && !family.isEmpty && !resultArgs.isEmpty &&
      parameters.length == numParams + numIndices do
    throw ⟨"match_signature", "argument counts disagree"⟩
  return (family, sortIndex, numParams, numIndices,
    binders.size - motiveIndex - numIndices - 2)

private def unqualifyLocal (file n : String) : String :=
  let pfx := file ++ "."
  if n.startsWith pfx then
    String.ofList (n.toList.drop pfx.toList.length)
  else n

private def matcherRules (file : String) (decl : SourceDecl) (rules : Array (Term × Term)) :
    DecodeM MatchShape := do
  let (family, sortIndex, numParams, numIndices, numCtors) ← matcherHeader decl
  let branchStart := numParams + 2
  let arity := branchStart + numCtors + numIndices + 1
  let mut ctors : Array (Option String) := Array.replicate numCtors none
  for (lhs, rhs) in rules do
    let (_, args) := view lhs
    if args.length != arity then
      -- The exporter also emits motive-sort cast elimination at partial arity.
      unless args.length == branchStart && (view rhs).1 == decl.name do
        throw ⟨"match_rule", "partial rule is not motive-sort cast elimination"⟩
      continue
    let (ctor, fields) := view args.getLast!
    let (branch, applied) := view rhs
    let some branchIndex := (args.drop branchStart |>.take numCtors).idxOf? (.name branch)
      | throw ⟨"match_rule", "RHS does not select a branch"⟩
    unless !ctor.isEmpty && fields.length >= numParams &&
        fields.drop numParams == applied && ctors[branchIndex]!.isNone do
      throw ⟨"match_rule", "constructor, fields or branch order"⟩
    ctors := ctors.set! branchIndex (some ctor)
  unless ctors.all Option.isSome && (ctors.toList.eraseDups.length == ctors.size) do
    throw ⟨"match_rule", "missing constructor or duplicate coverage"⟩
  return { home := file, inductiveName := unqualifyLocal file family, sortIndex, numParams, numIndices
           ctors := ctors.map fun ctor => unqualifyLocal file (ctor.getD "") }

private def sameSourceSymbol (file localName n : String) : Bool :=
  n == localName || n == file ++ "." ++ localName

private def wrapLambdas : List (String × Term) → Term → Term
  | [], body => body
  | (name, domain) :: rest, body => .lam name (some domain) (wrapLambdas rest body)

private def bodySuffix? (name : String) : Option String :=
  if name.endsWith "_body" then
    let cs := name.toList
    some (String.ofList (cs.take (cs.length - 5)))
  else none

private partial def qualifyRecursiveReferences (localName qualified : String) : Term → Term
  | .type => .type
  | .name n =>
    if n == localName || n == qualified then .name qualified else .name n
  | .app f a => .app (qualifyRecursiveReferences localName qualified f)
      (qualifyRecursiveReferences localName qualified a)
  | .pi n d b =>
    let d := qualifyRecursiveReferences localName qualified d
    if n.any (· == localName) then .pi n d b
    else .pi n d (qualifyRecursiveReferences localName qualified b)
  | .lam n d b =>
    let d := d.map (qualifyRecursiveReferences localName qualified)
    if n == localName then .lam n d b
    else .lam n d (qualifyRecursiveReferences localName qualified b)
  | .letIn n d v b =>
    let d := qualifyRecursiveReferences localName qualified d
    let v := qualifyRecursiveReferences localName qualified v
    if n == localName then .letIn n d v b
    else .letIn n d v (qualifyRecursiveReferences localName qualified b)

private partial def substTerm (n : String) (r : Term) : Term → Term
  | .type => .type
  | .name x => if x == n then r else .name x
  | .app f a => .app (substTerm n r f) (substTerm n r a)
  | .pi x d b =>
    let d := substTerm n r d
    if x == some n then .pi x d b else .pi x d (substTerm n r b)
  | .lam x d b =>
    let d := d.map (substTerm n r)
    if x == n then .lam x d b else .lam x d (substTerm n r b)
  | .letIn x d v b =>
    let d := substTerm n r d
    let v := substTerm n r v
    if x == n then .letIn x d v b else .letIn x d v (substTerm n r b)

private partial def termBindersFree : Term → Bool
  | .type => true
  | .name _ => true
  | .app f a => termBindersFree f && termBindersFree a
  | _ => false

private partial def freeNames : List String → Term → List String
  | bound, .type => []
  | bound, .name n => if bound.contains n then [] else [n]
  | bound, .app f a => freeNames bound f ++ freeNames bound a
  | bound, .pi x d b =>
    freeNames bound d ++ freeNames ((x.toList) ++ bound) b
  | bound, .lam x d b =>
    (d.map (freeNames bound)).getD [] ++ freeNames (x :: bound) b
  | bound, .letIn x d v b =>
    freeNames bound d ++ freeNames bound v ++ freeNames (x :: bound) b

private partial def outerLambdas : Term → List (String × Option Term) × Term
  | .lam n d b =>
    let (bs, core) := outerLambdas b
    ((n, d) :: bs, core)
  | t => ([], t)

private partial def betaApplySimple? (value : Term) (args : List Term) : Option Term := do
  let (_, core) := outerLambdas value
  unless termBindersFree core do none
  let mut current := value
  let mut consumed := 0
  for arg in args do
    let .lam n _ body := current | break
    let later := match outerLambdas body with
      | (bs, _) => bs.map Prod.fst
    if (freeNames [] arg).any later.contains then none
    current := substTerm n arg body
    consumed := consumed + 1
  some ((args.drop consumed).foldl (fun f a => Term.app f a) current)

private partial def expandLocalHelpers (file : String) (decls : Array SourceDecl)
    (active : Std.HashSet String) : Nat → Term → Term
  | 0, t => t
  | fuel + 1, t =>
    let descend : Term → Term := fun
      | .type => .type
      | .name n => .name n
      | .app f a => .app (expandLocalHelpers file decls active fuel f)
        (expandLocalHelpers file decls active fuel a)
      | .pi n d b => .pi n (expandLocalHelpers file decls active fuel d)
        (expandLocalHelpers file decls active fuel b)
      | .lam n d b => .lam n (d.map (expandLocalHelpers file decls active fuel))
        (expandLocalHelpers file decls active fuel b)
      | .letIn n d v b => .letIn n (expandLocalHelpers file decls active fuel d)
        (expandLocalHelpers file decls active fuel v) (expandLocalHelpers file decls active fuel b)
    let t := descend t
    let (head, args) := view t
    if head.isEmpty then
      t
    else
      let helperName := if head.startsWith (file ++ ".") then
        String.ofList (head.toList.drop (file.length + 1))
      else if head.contains '.' then "" else head
      if helperName.isEmpty || !active.contains helperName then
        t
      else
        match decls.find? (·.name == helperName) with
        | none => t
        | some helper =>
          match helper.value with
          | none => t
          | some value =>
            let binderCount := (outerLambdas value).1.length
            if args.length < binderCount then t
            else
              match betaApplySimple? value args with
              | some expanded => expandLocalHelpers file decls active (fuel - 1) expanded
              | none => t

private def recursionHelperClosure (file baseName : String) (decls : Array SourceDecl) : Std.HashSet String := Id.run do
  let qualifiedBase := file ++ "." ++ baseName
  let usesBase (t : Term) : Bool := termUses baseName t || termUses qualifiedBase t
  let mut active : Std.HashSet String := {}
  for d in decls do
    if let some value := d.value then
      if usesBase value then active := active.insert d.name
  let mut changed := true
  while changed do
    changed := false
    for d in decls do
      if !active.contains d.name then
        if let some value := d.value then
          let mut found := false
          for helperName in active.toArray do
            if termUses helperName value || termUses (file ++ "." ++ helperName) value then
              found := true
          if found then
            active := active.insert d.name
            changed := true
  return active

private def analyzeRewriteRecursion (file : String) (decls : Array SourceDecl) (base bodyDecl : SourceDecl)
    (wrapperRule bodyRule : Term × Term) : Option (Bool × Nat × Term) := do
  let some baseType := base.type | none
  let (typeBinders, _) := telescope baseType #[]
  let (wlhs, wrhs) := wrapperRule
  let (blhs, brhs) := bodyRule
  let (bodyHead, bodyArgs) := view blhs
  unless sameSourceSymbol file bodyDecl.name bodyHead do none
  let mut vars : Array String := #[]
  for arg in bodyArgs do
    let .name v := arg | none
    vars := vars.push v
  if vars.isEmpty || vars.size > typeBinders.size then none
  unless vars.toList.eraseDups.length == vars.size do none
  for i in [:vars.size] do
    let some binder := typeBinders[i]? | none
    let some expected := binder.1 | none
    unless expected == vars[i]! do none
  let major := vars.size - 1
  let (wrapperHead, wrapperArgs) := view wlhs
  unless sameSourceSymbol file base.name wrapperHead do none
  unless wrapperArgs == bodyArgs do none
  let (filterHead, filterArgsList) := view wrhs
  unless (stem filterHead).startsWith "filter_" do none
  let filterArgs := filterArgsList.toArray
  if filterArgs.size < 2 then none
  unless filterArgs[filterArgs.size - 1]! == .name vars[major]! do none
  let (returnHead, returnArgs) := view filterArgs[filterArgs.size - 2]!
  unless sameSourceSymbol file bodyDecl.name returnHead do none
  let preMajor := (vars.extract 0 major).toList.map fun n => Term.name n
  unless returnArgs == preMajor do none
  let qualifiedBase := file ++ "." ++ base.name
  let active := recursionHelperClosure file base.name decls
  let active := active.erase base.name |>.erase bodyDecl.name
  let brhs := expandLocalHelpers file decls active 32 brhs
  let recursive := termUses base.name brhs || termUses qualifiedBase brhs
  if termUses bodyDecl.name brhs || termUses (file ++ "." ++ bodyDecl.name) brhs then none
  let brhs := qualifyRecursiveReferences base.name qualifiedBase brhs
  let binders := (typeBinders.extract 0 vars.size).toList.map fun b => (b.1.getD "", b.2)
  return (recursive, major, wrapLambdas binders brhs)

private def analyzeFilterIdentity (file : String) (decl : SourceDecl)
    (rules : Array (Term × Term)) : Option Term := do
  unless (stem decl.name).startsWith "filter_" do none
  if rules.isEmpty then none
  let some declType := decl.type | none
  let (binders, _) := telescope declType #[]
  if binders.size < 2 then none
  let some returnName := binders[binders.size - 2]!.1 | none
  let some zName := binders[binders.size - 1]!.1 | none
  for binder in binders do
    if binder.1.isNone then none
  for (lhs, rhs) in rules do
    let (head, args) := view lhs
    unless sameSourceSymbol file decl.name head do none
    unless args.length == binders.size do none
    let some major := args.getLast? | none
    unless rhs == .app (.name returnName) major do none
  let typed := binders.toList.map fun b => (b.1.getD "", b.2)
  return wrapLambdas typed (.app (.name returnName) (.name zName))

private def synthesizeKrajonoRewrites (file : String) (decls : Array SourceDecl)
    (rules : Std.HashMap String (Array (Term × Term))) : Array SourceDecl × Std.HashSet String := Id.run do
  let mut decls := decls
  let mut handled : Std.HashSet String := {}
  for bodyDecl in decls do
    let some baseName := bodySuffix? bodyDecl.name | continue
    let some base := decls.find? (·.name == baseName) | continue
    let some wrapperRules := rules[baseName]? | continue
    let some bodyRules := rules[bodyDecl.name]? | continue
    unless wrapperRules.size == 1 && bodyRules.size == 1 do continue
    if let some (recursive, major, wrapped) := analyzeRewriteRecursion file decls base bodyDecl wrapperRules[0]! bodyRules[0]! then
      let some baseIndex := decls.findIdx? (·.name == baseName) | continue
      let some bodyIndex := decls.findIdx? (·.name == bodyDecl.name) | continue
      decls := decls.set! baseIndex { base with value := some wrapped, rewriteFixMajor := if recursive then some major else none }
      decls := decls.set! bodyIndex { bodyDecl with value := some wrapped }
      handled := handled.insert baseName
      handled := handled.insert bodyDecl.name
  for i in [:decls.size] do
    let decl := decls[i]!
    if handled.contains decl.name then continue
    if let some rs := rules[decl.name]? then
      if analyzeFilterIdentity file decl rs |>.isSome then
        handled := handled.insert decl.name
  return (decls, handled)

private partial def printAppSpine : Term → List Term
  | .app f a => printAppSpine f ++ [a]
  | t => [t]

partial def printTerm : Term → String
  | .type => "Type"
  | .name n => n
  | t@(.app _ _) =>
    " ".intercalate ((printAppSpine t).map printAtom)
  | .pi x d b =>
    let binder := match x with
      | some x => x ++ " : " ++ printDomain d ++ " -> "
      | none => printDomain d ++ " -> "
    binder ++ printTerm b
  | .lam x d b =>
    let binder := match d with
      | some d => x ++ " : " ++ printDomain d ++ " => "
      | none => x ++ " => "
    binder ++ printTerm b
  | .letIn x d v b =>
    "(" ++ x ++ " : " ++ printTerm d ++ " := " ++ printTerm v ++ ") => " ++ printTerm b
where
  printAtom : Term → String
    | .type => "Type"
    | .name n => n
    | t => "(" ++ printTerm t ++ ")"
  printDomain : Term → String
    | t@(.pi _ _ _) => "(" ++ printTerm t ++ ")"
    | t@(.lam _ _ _) => "(" ++ printTerm t ++ ")"
    | t@(.letIn _ _ _ _) => "(" ++ printTerm t ++ ")"
    | t => printTerm t

def printBodyDeclaration (name : String) (body : Term) : String :=
  "def " ++ name ++ " := " ++ printTerm body ++ ".\n"

def readModule (file : String) (content : ByteArray) : Except String SourceModule := do
  let (bytes, spans) := patternBytes content
  let commands ← Batch.readBytes bytes |>.mapError (fun msg => s!"{file}: {msg}")
  unless commands.size == spans.size do
    throw s!"{file}: {commands.size} reader commands, {spans.size} exporter spans"
  let mut parsedDecls := #[]
  let mut names : Std.HashSet String := {}
  let mut rules : Std.HashMap String (Array (Term × Term)) := {}
  let mut guards : Std.HashSet String := {}
  for (cmd, (start, stop)) in commands.zip spans do
    match cmd with
    | .require _ => pure ()
    | .decl n opa domain value =>
      if names.contains n then throw s!"{file}: repeated declaration {n}"
      names := names.insert n
      let encoded := String.fromUTF8! (content.extract start stop)
      parsedDecls := parsedDecls.push { name := n, opaqueBody := opa, type := domain, value, encoded }
    | .rule _ lhs rhs =>
      match view lhs with
      | ("Coq.guarded?", [_, _, ctor]) =>
        let (n, _) := view ctor
        unless !n.isEmpty && rhs == .name "Coq.guarded" do
          throw s!"{file}: malformed constructor guard"
        guards := guards.insert n
      | (head, _) =>
        rules := rules.insert head ((rules[head]?.getD #[]).push (lhs, rhs))
  let synthesized := synthesizeKrajonoRewrites file parsedDecls rules
  let decls := synthesized.1
  let rewriteHandled := synthesized.2
  let mut result : SourceModule := { name := file, decls }
  for (head, rs) in rules.toArray do
    unless names.contains head do
      throw s!"{file}: rule head without declaration {head}, count={rs.size}"
  for decl in decls do
    if !isMatcher decl.name then
      if !rewriteHandled.contains decl.name then
        if let some rs := rules[decl.name]? then
          let recursive := rs.any fun (_, rhs) => termUses decl.name rhs
          let cls := if recursive then "rewrite_recursion" else "encoding_rule"
          let refusal : Refusal := ⟨cls, s!"{rs.size} non-matcher rewrites"⟩
          result := { result with refusals := result.refusals.insert decl.name refusal }
      continue
    if let .ok (family, _, _, _, _) := matcherHeader decl then
      result := { result with groups := result.groups.insert (unqualifyLocal file family) decl.name }
    let shapes := matcherRules file decl (rules[decl.name]?.getD #[]) >>= fun shape => do
      let stemName := stem decl.name
      let krajonoMatcher := stemName.startsWith "match_" && !stemName.startsWith "match____"
      for ctor in shape.ctors do
        unless guards.contains ctor || krajonoMatcher do
          throw ⟨"match_rule", s!"no guard for {ctor} in {decl.name}"⟩
      return shape
    if let .ok shape := shapes then
      for ctor in shape.ctors do
        result := { result with
          constructors := result.constructors.insert ctor
          constructorFamily := result.constructorFamily.insert ctor shape.inductiveName
        }
    result := { result with matchers := result.matchers.insert decl.name shapes }
  for decl in decls do
    if guards.contains decl.name && !result.constructorFamily.contains decl.name then
      if let some ty := decl.type then
        let (_, ret) := telescope ty #[]
        let (retHead, retArgs) := view ret
        if (retHead == "Coq.Term" || retHead == "cic.Term") && retArgs.length == 2 then
          let (fam, _) := view retArgs[1]!
          if !fam.isEmpty then
            result := { result with constructorFamily := result.constructorFamily.insert decl.name fam }
  return { result with constructors := result.constructors.union guards }

private def stripSuffix? (s suf : String) : Option String :=
  if s.endsWith suf then
    let cs := s.toList
    let scs := suf.toList
    some (String.ofList (cs.take (cs.length - scs.length)))
  else none

private def stripPrefix? (s pre : String) : Option String :=
  if s.startsWith pre then
    some (String.ofList (s.toList.drop pre.toList.length))
  else none

/-- CoqInE `Modules.translate_include` (`src/modules.ml:100-104`,
`src/inductives.ml:1027-1034`) stubs `Inductives.print_all_alias_symbols` as `()`,
emitting untyped scheme aliases `def <lhs>__rect := <mod>.<rhs>__rect.` (or `__ind`)
while omitting the included inductive, constructor, and matcher aliases. Reconstruct
them from the included module's matcher shape. -/
def includedInductiveAliases (mod : SourceModule) (importedMatchers : Std.HashMap String MatchShape) :
    Array IncludedInductiveAlias := Id.run do
  let mut declared : Std.HashSet String := {}
  for d in mod.decls do
    declared := declared.insert d.name
  let mut seenInds : Std.HashSet String := {}
  let mut out := #[]
  for d in mod.decls do
    if d.type.isSome || d.opaqueBody then continue
    let some (.name rhsSym) := d.value | continue
    let [rhsMod, rhsScheme] := rhsSym.splitOn "." | continue
    let mut matched : Option (String × String) := none
    for suf in ["__rect", "__ind"] do
      if matched.isNone then
        if let (some lInd, some rInd) := (stripSuffix? d.name suf, stripSuffix? rhsScheme suf) then
          matched := some (lInd, rInd)
    let some (lhsInd, rhsInd) := matched | continue
    if declared.contains lhsInd || seenInds.contains lhsInd then continue
    let parts := rhsInd.splitOn "__"
    let mut foundShape : Option (String × MatchShape) := none
    for k in [:parts.length] do
      if foundShape.isNone then
        let pfx := if k == 0 then "" else "__".intercalate (parts.take k) ++ "__"
        let base := "__".intercalate (parts.drop k)
        let key := rhsMod ++ "." ++ pfx ++ "match____" ++ base
        if let some shape := importedMatchers[key]? then
          foundShape := some (base, shape)
    let some (base, shape) := foundShape | continue
    let some lhsSubPrefix := stripSuffix? lhsInd base | continue
    let some origSubPrefix := stripSuffix? shape.inductiveName base | continue
    let mut lhsCtors := #[]
    let mut ok := true
    for origCtor in shape.ctors do
      match stripPrefix? origCtor origSubPrefix with
      | some ctorBase =>
        let c := lhsSubPrefix ++ ctorBase
        if declared.contains c then ok := false
        lhsCtors := lhsCtors.push c
      | none => ok := false
    if !ok then continue
    let lhsMatcher := lhsSubPrefix ++ "match____" ++ base
    if declared.contains lhsMatcher then continue
    seenInds := seenInds.insert lhsInd
    out := out.push { triggerDecl := d.name, lhsInd, lhsCtors, lhsMatcher, shape }
  return out

private def matchShape (matchers : Std.HashMap String MatchShape)
    (file n : String) : DecodeM MatchShape :=
  if let some shape := matchers[if n.contains '.' then n else file ++ "." ++ n]? then
    pure shape
  else throw ⟨"match_signature", n⟩

partial def decode (matchers : Std.HashMap String MatchShape) (file : String)
    (bound : List String) (t : Term) (universes : Universes := {}) : DecodeM Cic := do
  let (head, args) := view t
  let levels := universes.levels.filter fun (name, _) => !bound.contains name
  let recur := fun b t => decode matchers file b t universes
  if !bound.contains head then
    if (levels.lookup head).isSome || head == "Coq.z" || head == "Coq.s" || head == "Coq.max" then
      let level ← levelCode levels t
      -- CoqInE assigns numerals to global levels in tsorts.ml (set_universes).
      -- In a monomorphic declaration these are inferred, as in sortCode,
      -- unless this attempt is reading closed numerals.
      let concrete := !universes.levels.isEmpty || universes.closedCodes
      return .levelArg (if concrete then some level else none)
    if let some (name, lo, hi) := universes.witness then
      if head == name && args.isEmpty then return .cumulArg lo hi
    match head, args with
    | "Coq.Univ", [s] | "Coq.univ", [s, _, .name "Coq.I"] | "cic.Univ", [s] | "cic.univ", [s] =>
      return .sort (← sortCode bound levels s universes.closedCodes)
    | "Coq.Term", [s, a] | "cic.Term", [s, a] =>
      discard (sortCode bound levels s universes.closedCodes)
      return ← recur bound a
    | "cic.lift", [s, s', a] =>
      discard (sortCode bound levels s universes.closedCodes)
      discard (sortCode bound levels s' universes.closedCodes)
      return ← recur bound a
    | "Coq.prod", [s, s', result, .name "Coq.I", a, .lam n (some typed) b] =>
      discard (sortCode bound levels s universes.closedCodes)
      discard (sortCode bound levels s' universes.closedCodes)
      discard (sortCode bound levels result universes.closedCodes)
      -- CoqInE reduces `Term _ (univ' s _)` to `Univ s`, and `Term` of
      -- a product to a Dedukti product. The annotation may be reduced.
      let annotation ← if typed == .app (.app (.name "Coq.Term") s) a then
        pure none
      else
        some <$> recur bound typed
      return .pi (some n) (← recur bound a) (← recur (n :: bound) b) annotation
    | "cic.prod", [s, s', a, .lam n (some typed) b] =>
      discard (sortCode bound levels s universes.closedCodes)
      discard (sortCode bound levels s' universes.closedCodes)
      let annotation ← if typed == .app (.app (.name "cic.Term") s) a then
        pure none
      else
        some <$> recur bound typed
      return .pi (some n) (← recur bound a) (← recur (n :: bound) b) annotation
    | "Coq.proj", [index, struct] =>
      return .primitiveProj (← unaryNat index) (← recur bound struct)
    | "Coq.cast", [s, s', fromCode, toCode, .name proof, a] =>
      if proof != "Coq.I" then
        let .cumulArg lower upper ← recur bound (.name proof)
          | throw ⟨"universe_constraint", "unavailable cast witness"⟩
        -- Coq.dk's SubType rule compares the inner universe codes.
        unless (← castUniverse levels s fromCode).isEquiv lower &&
            (← castUniverse levels s' toCode).isEquiv upper do
          throw ⟨"universe_constraint", "cast witness has different endpoints"⟩
      else
        discard (sortCode bound levels s universes.closedCodes)
        discard (sortCode bound levels s' universes.closedCodes)
      return ← recur bound a
    | "Coq.fixproj", [_, count, signatures, bodies, selected] =>
      let count ← numeral count
      let selected ← numeral selected
      unless selected < count do throw ⟨"fix_shape", "projection out of range"⟩
      let clauses ← (← fixPackage count signatures).zip (← fixPackage count bodies) |>.mapM
        fun (signature, body) => do
          let ("Coq.SA", [position, _, arity]) := view signature
            | throw ⟨"fix_shape", "arity package"⟩
          let (recursive, body) ← fixBinders count body
          return (recursive, ← numeral position, ← recur bound arity,
            ← recur (recursive ++ bound) body)
      return .fix selected clauses
    | _, _ =>
      let fixedArity := if head == "Coq.fixproj" then 5 else if head == "Coq.cast" then 6 else if head == "Coq.proj" then 2 else 0
      if fixedArity != 0 && args.length > fixedArity then
        let (primary, suffix) := args.splitAt fixedArity
        let fn ← recur bound (primary.foldl Term.app (.name head))
        return (← suffix.mapM (recur bound)).foldl Cic.app fn
      if isMatcher head then
        let shape ← matchShape matchers file head
        unless shape.sortIndex == 0 || shape.sortIndex == shape.numParams do
          throw ⟨"match_signature", "interleaved sort and parameters"⟩
        let argv := args.toArray
        unless shape.sortIndex < argv.size do
          throw ⟨"match_signature", "missing sort operand"⟩
        let sort := argv[shape.sortIndex]!
        let rest := (argv.extract 0 shape.sortIndex ++
          argv.extract (shape.sortIndex + 1) argv.size).toList
        return .matchE head (← sortCode bound levels sort universes.closedCodes)
          (← rest.mapM (recur bound))
      if head.startsWith "Coq." then
        throw ⟨"encoding_symbol", head⟩
  match t with
  | .type => throw ⟨"encoding_symbol", "Dedukti Type"⟩
  | .name n => return .symbol n
  | .app f a => return .app (← recur bound f) (← recur bound a)
  | .pi n a b =>
    return .pi n (← recur bound a) (← recur (n.toList ++ bound) b) none
  | .lam n (some a) b =>
    return .lam n (← recur bound a) (← recur (n :: bound) b)
  | .lam n none _ => throw ⟨"binder_annotation", n⟩
  | .letIn n a v b =>
    return .letE n (← recur bound a) (← recur bound v) (← recur (n :: bound) b)

end Rsx.FromDedukti.CoqE1
