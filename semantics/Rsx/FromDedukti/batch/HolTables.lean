import Layer
import Reader
import LayerLower
import SourceLocalization
import HolSourceSignature
import Std.Data.HashSet
import Std.Data.HashMap

-- provenance: semantics/Rsx/FromDedukti/HolLight.lean@HEAD via import+port
-- (the private interpretation tables and rewrites of the inhabited/pointed
--  profile, mirrored so they produce structured names/uses instead of
--  printed Lean source)

namespace Rsx.FromDedukti.Batch

open Rsx.FromDedukti (Term Command)
open Rsx.FromDedukti.Layer (SortName)
open Rsx.FromDedukti.HolSourceSignature (localName)

def primitives : List (String × String) :=
  [("Set", "set"), ("bool", "bool"), ("fun", "arrow"), ("El", "elTy"),
   ("Prf", "prf"), ("eq", "eq"), ("all", "all"), ("imp", "imp"), ("not", "not"),
   ("T", "top"), ("F", "bot"), ("and", "and"), ("or", "or"), ("ex", "ex"),
   ("ex1", "ex1"), ("fun_ext", "fun_ext"), ("prop_ext", "prop_ext"),
   ("REFL", "refl"), ("MK_COMB", "mk_comb"), ("EQ_MP", "eq_mp"),
   ("top_intro", "top_intro"), ("and_intro", "and_intro"),
   ("and_elim1", "and_elim1"), ("and_elim2", "and_elim2"),
   ("ex_intro", "ex_intro"), ("ex_elim", "ex_elim"),
   ("or_intro1", "or_intro1"), ("or_intro2", "or_intro2"), ("or_elim", "or_elim")]

def target (name : String) : String := "Polyproof.HolLight." ++ name

def inhabitedTarget (name : String) : String := "Polyproof.HolInhabited." ++ name

def partitionNamespace : String := "Polyproof.HolPointed"

inductive SelectionUse where
  | none | operator | law
  deriving DecidableEq, Repr

def SelectionUse.binders : SelectionUse → Nat
  | .none => 0 | .operator => 1 | .law => 2

def SelectionUse.args : SelectionUse → Nat
  | .none => 0 | .operator => 1 | .law => 2

def SelectionUse.merge : SelectionUse → SelectionUse → SelectionUse
  | .law, _ | _, .law => .law
  | .operator, _ | _, .operator => .operator
  | .none, .none => .none

def SelectionUse.label : SelectionUse → String
  | .none => "none"
  | .operator => "operator"
  | .law => "law"

def SelectionUse.ofLabel : String → Option SelectionUse
  | "none" => some .none
  | "operator" => some .operator
  | "law" => some .law
  | _ => none

def foundationRealizations : List (String × String) :=
  [("T_def", "def_top"), ("{|/\\\\_def|}", "def_and"),
   ("{|==>_def|}", "def_imp"), ("!_def", "def_all"),
   ("?_def", "def_ex"), ("{|\\\\/_def|}", "def_or"), ("F_def", "def_false"),
   ("{|~_def|}", "def_not"), ("?!_def", "def_ex1")]

def partitionRealizations : List (String × String) :=
  foundationRealizations ++
    [("_FALSITY_", "bot"), ("_FALSITY__def", "def_falsity"), ("axiom_0", "eta"),
     ("ind", "ind"), ("axiom_6", "infinity")]

def theorySymbol (symbol : String) : String :=
  if symbol.startsWith "theory_hol." then symbol.drop 11 else symbol

def isTheoryPrimitive (defined : String → Bool) (name primitive : String) : Bool :=
  theorySymbol name == primitive && !defined name

def carrier (defined : String → Bool) : Layer.Term → Layer.Term
  | .const name =>
    if isTheoryPrimitive defined name "bool" then .const ""
    else .app (.const "theory_hol.El") (.const name)
  | .app (.app (.const head) a) b =>
    if isTheoryPrimitive defined head "fun" then
      .pi (carrier defined a) ((carrier defined b).lift 0 1)
    else .app (.const "theory_hol.El") (.app (.app (.const head) a) b)
  | other => .app (.const "theory_hol.El") other

def carrierPrimitives : List (String × String) :=
  [("eq", "eq"), ("all", "all"), ("ex", "ex"), ("ex1", "ex1"), ("REFL", "refl"),
   ("ex_intro", "ex_intro"), ("ex_elim", "ex_elim")]

def carrierBinaryPrimitives : List (String × String) :=
  [("fun_ext", "fun_ext"), ("MK_COMB", "mk_comb")]

def carrierPrefix : String := "%hol_carrier."

def exposeCarriers (defined : String → Bool) : Layer.Term → Layer.Term
  | .app (.const head) arg =>
    let arg := exposeCarriers defined arg
    if defined head then .app (.const head) arg
    else if theorySymbol head == "El" then carrier defined arg
    else match carrierPrimitives.lookup (theorySymbol head) with
      | some primitive => .app (.const (carrierPrefix ++ primitive)) (carrier defined arg)
      | none => .app (.const head) arg
  | .app (fn@(.app (.const head) a)) b =>
    let b := exposeCarriers defined b
    match if defined head then none else carrierBinaryPrimitives.lookup (theorySymbol head) with
    | some primitive =>
      .app (.app (.const (carrierPrefix ++ primitive)) (carrier defined (exposeCarriers defined a)))
        (carrier defined b)
    | none => .app (exposeCarriers defined fn) b
  | .app fn arg => .app (exposeCarriers defined fn) (exposeCarriers defined arg)
  | .lam domain body => .lam (exposeCarriers defined domain) (exposeCarriers defined body)
  | .pi domain body => .pi (exposeCarriers defined domain) (exposeCarriers defined body)
  | other => other

def inhabitedPrimitives : List (String × String) :=
  [("Set", "Set"), ("El", "El"), ("bool", "bool"), ("fun", "arrow"), ("Prf", "Prf"),
   ("el", "el"), ("eq", "eq"), ("all", "all"), ("ex", "ex"), ("ex1", "ex1"),
   ("fun_ext", "fun_ext"), ("REFL", "refl"), ("MK_COMB", "mk_comb"),
   ("ex_intro", "ex_intro"), ("ex_elim", "ex_elim")]

def typeDefinitionRealizations : List (String × (String × SelectionUse)) :=
  [("hol_typedef.point", ("witnessPoint", .none)), ("hol_typedef.make", ("subtype", .none)),
   ("hol_typedef.rep", ("rep", .none)), ("hol_typedef.abs", ("abs", .operator)),
   ("hol_typedef.absRep", ("absRep", .law)), ("hol_typedef.repAbs", ("repAbsEq", .law))]

def termDependencies (scope : List String) (deps : Std.HashSet String) :
    Term → Std.HashSet String
  | .type => deps
  | .name name => if scope.contains name then deps else deps.insert name
  | .app fn arg => termDependencies scope (termDependencies scope deps fn) arg
  | .pi binder domain body =>
    termDependencies (binder.toList ++ scope) (termDependencies scope deps domain) body
  | .lam binder domain body =>
    let deps := match domain with
      | some domain => termDependencies scope deps domain
      | none => deps
    termDependencies (binder :: scope) deps body
  | .letIn binder domain value body =>
    let deps := termDependencies scope (termDependencies scope deps domain) value
    termDependencies (binder :: scope) deps body

def primitiveSelectionUse (symbol : String) : SelectionUse :=
  let name := theorySymbol symbol
  if name == "choice" then .operator
  else ((typeDefinitionRealizations.lookup name).map (·.2)).getD .none

def dependencySelection (select : String → SelectionUse)
    (refs : Std.HashSet String) (direct : SelectionUse) : SelectionUse :=
  refs.fold (fun use symbol => use.merge (select symbol)) direct

/-- What a `.const symbol` becomes in the target, before use-arguments. -/
inductive Resolved where
  /-- A literal node (e.g. `Prop` for the bool carrier). -/
  | node (tag : String)
  /-- A target constant plus selection-use argument count and optional cut-bundle ranks. -/
  | constRef (name : String) (useArgs : Nat) (cutRank : Nat := 0) (projRank : Nat := 0)
  deriving Inhabited, Repr

/-- Inhabited-profile resolution (HolLight.interp inhabited=true),
    returning structured targets. `defined` covers the dk symbols already
    emitted in this stream; `selection` is the caller-visible use map;
    `cutRanks` and `premiseProj` supply optional ranked statement-cut arguments. -/
def resolve (defined : String → Bool) (selection : String → SelectionUse)
    (symbol : String)
    (cutRanks : String → Nat := fun _ => 0)
    (premiseProj : String → Option (Nat × Nat) := fun _ => none) : Option Resolved :=
  let name := theorySymbol symbol
  if let some (pRank, sRank) := premiseProj symbol then
    some (.constRef s!"{partitionNamespace}.Premise.proj_{localName symbol}"
      (selection symbol).args sRank pRank)
  else if defined symbol then
    some (.constRef s!"{partitionNamespace}.{localName symbol}"
      (selection symbol).args (cutRanks symbol) 0)
  else if name.isEmpty then some (.node "Prop")
  else if symbol.startsWith carrierPrefix then
    some (.constRef (target (symbol.drop carrierPrefix.length)) 0)
  else if name == "choice" then
    some (.constRef (inhabitedTarget "choose") SelectionUse.operator.args)
  else if let some (realization, use) := typeDefinitionRealizations.lookup name then
    some (.constRef (inhabitedTarget realization) use.args)
  else match inhabitedPrimitives.lookup name with
    | some primitive => some (.constRef (inhabitedTarget primitive) 0)
    | none => (primitives.lookup name).map fun primitive =>
        .constRef (target primitive) 0

/-- partitionRealization of bodyless declarations: the alias target and the
    number of selection arguments it applies. -/
def partitionRealization (name : String) : Option (String × Nat) := do
  if name == "axiom_1" then
    return (inhabitedTarget "select", SelectionUse.law.args)
  let primitive ← partitionRealizations.lookup name
  let namespaceName := if (["def_all", "def_ex", "def_ex1", "eta", "ind"].contains primitive)
    then inhabitedTarget else target
  return (namespaceName primitive, 0)

/-! ## Coverage rows (which translator form a statement exercises) -/

/-- Row label of `resolve` for coverage: the branch that resolves `name`,
    mirroring `resolve`'s branch order. -/
def resolveRow (defined : String → Bool) (symbol : String) : Option String :=
  let name := theorySymbol symbol
  if defined symbol then some "defined"
  else if name.isEmpty then some "prop"
  else if symbol.startsWith carrierPrefix then
    some ("carrier:" ++ symbol.drop carrierPrefix.length)
  else if name == "choice" then some "choice"
  else if (typeDefinitionRealizations.lookup name).isSome then some ("typedef:" ++ name)
  else if (inhabitedPrimitives.lookup name).isSome then some ("inhab:" ++ name)
  else if (primitives.lookup name).isSome then some ("prim:" ++ name)
  else none

/-- Row label of `partitionRealization` for coverage. -/
def partitionRow (name : String) : Option String :=
  if name == "axiom_1" then some "select"
  else partitionRealizations.lookup name

/-- hol2dk abbreviation kind of a record name (`typeN_J`, `termN_J`). -/
def abbrevKind (name : String) : Option String := do
  let digits := fun (w : String) => !w.isEmpty && w.toList.all Char.isDigit
  if name.startsWith "type" then
    match (name.drop 4).splitOn "_" with
    | [part, index] => if digits part && digits index then some "type" else none
    | _ => none
  else if name.startsWith "term" then
    match (name.drop 4).splitOn "_" with
    | [part, index] => if digits part && digits index then some "term" else none
    | _ => none
  else none

/-- Feature set of one statement's `Layer.Term` for the coverage table:
    the six layer constructors, plus the `resolve` row (and use-argument
    count) of every constant. Walk the `exposeCarriers`-ed term — what
    `term` actually consumes. -/
def stmtForms (defined : String → Bool) (sel : String → SelectionUse) :
    Layer.Term → Std.HashSet String → Std.HashSet String
  | .sort _, s => s.insert "term:sort"
  | .bvar _, s => s.insert "term:bvar"
  | .const n, s =>
    let s := s.insert "term:const"
    let s := match resolveRow defined n with
      | some row => s.insert ("res:" ++ row)
      | none => s.insert "res:unresolved"
    if defined n && (sel n).args > 0 then s.insert s!"useargs:{(sel n).args}"
    else s
  | .app f a, s => stmtForms defined sel a (stmtForms defined sel f (s.insert "term:app"))
  | .lam d b, s => stmtForms defined sel b (stmtForms defined sel d (s.insert "term:lam"))
  | .pi d b, s => stmtForms defined sel b (stmtForms defined sel d (s.insert "term:pi"))

/-- Canonical coverage rows: every reachable enumerable form of the table
    (`primitives` filtered to those not shadowed by `inhabitedPrimitives`). -/
def coverageRows : List String :=
  ["term:sort", "term:bvar", "term:const", "term:app", "term:lam", "term:pi",
   "localize:operator", "localize:law",
   "res:defined", "res:prop", "res:choice", "res:unresolved",
   "useargs:1", "useargs:2"]
    ++ (carrierPrimitives ++ carrierBinaryPrimitives).map
      (fun (_, p) => "res:carrier:" ++ p)
    ++ typeDefinitionRealizations.map (fun (n, _) => "res:typedef:" ++ n)
    ++ inhabitedPrimitives.map (fun (n, _) => "res:inhab:" ++ n)
    ++ (primitives.filter fun (n, _) => (inhabitedPrimitives.lookup n).isNone).map
      (fun (n, _) => "res:prim:" ++ n)
    ++ ["partition:select"]
    ++ partitionRealizations.map (fun (_, p) => "partition:" ++ p)
    ++ ["abbrev:type", "abbrev:term"]

/-- Per-declaration use computation, in emission order (theorySelection). -/
structure UseState where
  uses : Std.HashMap String SelectionUse := {}

def UseState.select (st : UseState) (symbol : String) : SelectionUse :=
  st.uses.getD symbol (primitiveSelectionUse symbol)

def UseState.declUse (st : UseState) (refs : Std.HashSet String)
    (direct : SelectionUse) : SelectionUse :=
  dependencySelection st.select refs direct

def UseState.register (st : UseState) (name : String) (use : SelectionUse) : UseState :=
  { st with uses := st.uses.insert name use }

/-- hol2dk's three implicit rule contexts (ruleContext). -/
def ruleContext (index : Nat) (args : List (String × Option Term)) :
    Except String (List (String × Term)) := do
  let [(a, aTy), (b, bTy)] := args | throw "dk_hol_rule_arity"
  let set := Term.name "Set"
  let elBool := Term.app (.name "El") (.name "bool")
  let (defaultA, defaultB) ← match index with
    | 0 => pure (set, set)
    | 1 => pure (elBool, elBool)
    | 2 => pure (set, .pi none (.app (.name "El") (.name a)) elBool)
    | _ => throw "dk_hol_unknown_rule"
  return [(a, aTy.getD defaultA), (b, bTy.getD defaultB)]

/-- proofRecordId. -/
def proofRecordId (name : String) : Option Nat := do
  guard (name.startsWith "lem")
  let digits := name.drop 3
  let id ← digits.toNat?
  guard (digits == toString id)
  return id

/-- isExportDependency. -/
def isExportDependency (name : String) : Bool :=
  let digits := fun (word : String) => !word.isEmpty && word.toList.all Char.isDigit
  (name.startsWith "lem" && digits (name.drop 3)) ||
    (["type", "term"].any fun stem => name.startsWith stem &&
      match (name.drop 4).splitOn "_" with
      | [part, index] => digits part && digits index
      | _ => false)

end Rsx.FromDedukti.Batch
