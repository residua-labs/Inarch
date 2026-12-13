import EsmetaIR.Math
import EsmetaIR.Value
import Lean.Data.PersistentHashMap

namespace EsmetaIR

inductive BSet (α : Type) where
  | fin : List α -> BSet α
  | inf : BSet α

structure TySign where
  neg : Bool
  zero : Bool
  pos : Bool

structure TyGrammarSymbol where
  name : String
  params : List Bool

inductive TyInt where
  | set : List Int -> TyInt
  | sign : TySign -> TyInt

inductive TyMath where
  | int : TyInt -> TyMath
  | sign : TySign -> TyMath
  | set : List MathNumber -> TyMath

inductive TyFinNumber where
  | set : List Float -> TyFinNumber
  | int : TyInt -> TyFinNumber
  | sign : TySign -> TyFinNumber

structure TyInfinity where
  pos : List Bool

structure TyNumber where
  finite : TyFinNumber
  inf : TyInfinity
  nan : Bool

structure TyBool where
  set : List Bool

inductive TyAst where
  | top : TyAst
  | simple : List String -> TyAst
  | detail : String -> Nat -> TyAst

mutual
  inductive TyClo where
    | top : TyClo
    | set : List String -> TyClo
    | arrow : List TyValue -> TyValue -> TyClo

  inductive TyRecord where
    | top : TyRecord
    | elem : List (String × TyFieldMap) -> TyRecord

  inductive TyFieldMap where
    | mk : List (String × TyBinding) -> TyFieldMap

  inductive TyBinding where
    | mk : TyValue -> Bool -> TyBinding

  inductive TyMap where
    | top : TyMap
    | bot : TyMap
    | elem : TyValue -> TyValue -> TyMap

  inductive TyList where
    | top : TyList
    | bot : TyList
    | elem : TyValue -> TyList

  inductive TyValue where
    | top : TyValue
    | elem : TyClo -> BSet Nat -> TyRecord -> TyMap -> TyList -> TyAst ->
        BSet TyGrammarSymbol -> Bool -> BSet String -> TyMath -> TyInfinity ->
        TyNumber -> Bool -> BSet String -> TyBool -> Bool -> Bool -> TyValue
end

def tyValueElem
    (clo : TyClo := .set [])
    (cont : BSet Nat := .fin [])
    (record : TyRecord := .elem [])
    (map : TyMap := .bot)
    (list : TyList := .bot)
    (ast : TyAst := .simple [])
    (grammarSymbol : BSet TyGrammarSymbol := .fin [])
    (codeUnit : Bool := false)
    (enumv : BSet String := .fin [])
    (math : TyMath := .int (.set []))
    (infinity : TyInfinity := { pos := [] })
    (number : TyNumber := { finite := .int (.set []), inf := { pos := [] }, nan := false })
    (bigInt : Bool := false)
    (str : BSet String := .fin [])
    (bool : TyBool := { set := [] })
    (undef : Bool := false)
    (nullv : Bool := false) : TyValue :=
  .elem clo cont record map list ast grammarSymbol codeUnit enumv math infinity number bigInt str bool undef nullv

inductive EsmetaTy where
  | unknown : Option String -> EsmetaTy
  | value : TyValue -> EsmetaTy

inductive IrType where
  | surface : String -> IrType
  | esmeta : EsmetaTy -> String -> IrType

inductive Var where
  | global : String -> Var
  | name : String -> Var
  | temp : Nat -> Var

inductive UOp where
  | abs | floor | neg | not | bnot

inductive BOp where
  | eq | add | sub | mul | pow | div | mod | lt | equal
  | band | bor | bxor | lshift | rshift | and | or | xor

inductive VOp where
  | min | max | concat

mutual
  inductive COp where
    | toApproxNumber | toNumber | toBigInt | toMath | toCodeUnit
    | toStr : Option Expr -> COp

  inductive Ref where
    | field : Ref -> Expr -> Ref
    | var : Var -> Ref

  inductive Expr where
    | parse : Expr -> Expr -> Expr
    | grammarSymbol : String -> List Bool -> Expr
    | sourceText : Expr -> Expr
    | yet : String -> Expr
    | contains : Expr -> Expr -> Expr
    | substring : Expr -> Expr -> Option Expr -> Expr
    | trim : Expr -> Bool -> Expr
    | ref : Ref -> Expr
    | unary : UOp -> Expr -> Expr
    | binary : BOp -> Expr -> Expr -> Expr
    | variadic : VOp -> List Expr -> Expr
    | mathOp : MOp -> List Expr -> Expr
    | convert : COp -> Expr -> Expr
    | exists : Ref -> Expr
    | typeOf : Expr -> Expr
    | instanceOf : Expr -> Expr -> Expr
    | typeCheck : Expr -> IrType -> Expr
    | sizeOf : Expr -> Expr
    | clo : String -> List String -> Expr
    | cont : String -> Expr
    | debug : Expr -> Expr
    | random : Expr
    | syntactic : String -> List Bool -> Nat -> List (Option Expr) -> Expr
    | lexical : String -> Expr -> Expr
    | record : String -> List (String × Expr) -> Expr
    | map : IrType -> IrType -> List (Expr × Expr) -> Expr
    | list : List Expr -> Expr
    | copy : Expr -> Expr
    | keys : Expr -> Bool -> Expr
    | math : MathNumber -> Expr
    | infinity : Bool -> Expr
    | number : Float -> Expr
    | bigint : Int -> Expr
    | str : String -> Expr
    | bool : Bool -> Expr
    | undef : Expr
    | null : Expr
    | enum : String -> Expr
    | codeUnit : Nat -> Expr
end

inductive Inst where
  | expr : Expr -> Inst
  | let_ : String -> Expr -> Inst
  | assign : Ref -> Expr -> Inst
  | expand : Ref -> Expr -> Inst
  | delete : Ref -> Expr -> Inst
  | push : Expr -> Expr -> Bool -> Inst
  | pop : Var -> Expr -> Bool -> Inst
  | return_ : Expr -> Inst
  | assert : Expr -> Inst
  | print : Expr -> Inst
  | nop : Inst
  | seq : List Inst -> Inst
  | if_ : Expr -> Inst -> Inst -> Bool -> Inst
  | while_ : Expr -> Inst -> Inst
  | call : Var -> Expr -> List Expr -> Inst
  | sdoCall : Var -> Expr -> String -> List Expr -> Inst

inductive FuncKind where
  | absOp | numMeth | synDirOp | concMeth | internalMeth | builtin | clo | cont | aux

structure Param where
  name : String
  ty : IrType
  optional : Bool

structure Func where
  main : Bool
  kind : FuncKind
  name : String
  params : List Param
  retTy : IrType
  body : Inst
  hostBoundary : Bool := false

inductive RhsSymbol where
  | terminal : String -> RhsSymbol
  | nonterminal : String -> RhsSymbol

structure RhsShape where
  production : String
  rhsIdx : Nat
  children : List (String × Bool)
  symbols : List RhsSymbol

structure ParseOracleRequest where
  source : String
  production : String
  params : List Bool
  clearLoc : Bool
  codeNode : Option AstNodeId := none
  sourceUnits : Option (List UInt16) := none
deriving Repr, BEq, DecidableEq

inductive ParseObservation where
  | observed (request : ParseOracleRequest) (result : Option AstValue)
  | refused (reason : String)

structure FunctionTable where
  private mk ::
  entries : List Func
  private byName : Lean.PersistentHashMap String Func

def FunctionTable.ofList (entries : List Func) : FunctionTable :=
  ⟨entries, entries.reverse.foldl (fun index func => index.insert func.name func) {}⟩

def FunctionTable.empty : FunctionTable := ⟨[], {}⟩

instance : Coe (List Func) FunctionTable := ⟨FunctionTable.ofList⟩

structure AstTable (α : Type) where
  private mk ::
  private byId : Lean.PersistentHashMap AstNodeId α

def AstTable.ofList (entries : List (AstNodeId × α)) : AstTable α :=
  ⟨entries.reverse.foldl (fun index (id, value) => index.insert id value) {}⟩

def AstTable.empty : AstTable α := ⟨{}⟩

instance : Coe (List (AstNodeId × α)) (AstTable α) := ⟨AstTable.ofList⟩

def AstTable.find? (table : AstTable α) (id : AstNodeId) : Option α :=
  table.byId.find? id

structure Program where
  funcs : FunctionTable
  grammar : List RhsShape
  -- Exact requests and binary64 results supplied by the Java numeric host.
  numberOracleResults : List (NumberOracleRequest × UInt64) := []
  -- Exact parser requests and pinned-ESMeta AST results supplied by the parser
  -- producer. `none` is a producer-observed parse failure, which ESMeta's
  -- EParse represents as an empty error list.
  parseOracleResults : List (ParseOracleRequest × Option AstValue) := []
  -- Identity-keyed AST object graph supplied by snapshot/parser producers.
  -- Node ids are namespaced by artifact origin so independently interned
  -- forests can coexist in one replay program.
  astNodes : AstTable AstValue := .empty
  astParents : AstTable AstNodeId := .empty
  rejectAmbientGlobals : Bool := false

def Program.empty : Program := { funcs := .empty, grammar := [] }

def Program.lookupRhsShape (program : Program) (production : String) (rhsIdx : Nat) : Option RhsShape :=
  program.grammar.find? fun shape => shape.production == production && shape.rhsIdx == rhsIdx

def Program.lookupFunc (program : Program) (name : String) : Option Func :=
  program.funcs.byName.find? name

end EsmetaIR
