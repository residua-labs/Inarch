import EsmetaIRCorpus
open EsmetaIR

-- Independent auditor walker: emits an ESMeta-tag token stream for every
-- compiled corpus function, in Lean constructor-argument order.

abbrev Toks := Array String

def strTok (s : String) : String := "S" ++ ",".intercalate (s.toList.map (fun c => toString c.toNat))
def boolTok (b : Bool) : String := if b then "B1" else "B0"

partial def normMant (m : Nat) (e : Int) : Nat × Int :=
  if m != 0 && m % 2 == 0 then normMant (m / 2) (e + 1) else (m, e)

def floatTok (x : Float) : String :=
  if x.isNaN then "Fnan"
  else if x.isInf then (if x > 0.0 then "F+inf" else "F-inf")
  else if x == 0.0 then (if 1.0 / x < 0.0 then "F-0" else "F+0")
  else
    let neg := x < 0.0
    let ax := if neg then -x else x
    let (m, e) := ax.frExp
    let mant := (m.scaleB 53).toUInt64.toNat
    let (mm, ee) := normMant mant (e - 53)
    s!"F{if neg then "-" else "+"}{mm}p{ee}"

def mathTok (q : MathNumber) : String :=
  let g : Int := Int.ofNat (Int.gcd q.num q.den)
  let n := q.num / g
  let d := q.den / g
  let (n, d) := if d < 0 then (-n, -d) else (n, d)
  s!"Q{n}/{d}"

def varT (acc : Toks) : Var → Toks
  | .global n => (acc.push "Global").push (strTok n)
  | .name n => (acc.push "Name").push (strTok n)
  | .temp i => (acc.push "Temp").push s!"I{i}"

def uopT : UOp → String
  | .abs => "Abs" | .floor => "Floor" | .neg => "Neg" | .not => "Not" | .bnot => "BNot"

def bopT : BOp → String
  | .eq => "Eq" | .add => "Add" | .sub => "Sub" | .mul => "Mul" | .pow => "Pow"
  | .div => "Div" | .mod => "Mod" | .lt => "Lt" | .equal => "Equal" | .band => "BAnd"
  | .bor => "BOr" | .bxor => "BXOr" | .lshift => "LShift" | .rshift => "RShift"
  | .and => "And" | .or => "Or" | .xor => "Xor"

def vopT : VOp → String | .min => "Min" | .max => "Max" | .concat => "Concat"

def mopT : MOp → String
  | .expm1 => "Expm1" | .log10 => "Log10" | .log2 => "Log2" | .cos => "Cos" | .cbrt => "Cbrt"
  | .exp => "Exp" | .cosh => "Cosh" | .sinh => "Sinh" | .tanh => "Tanh" | .acos => "Acos"
  | .acosh => "Acosh" | .asinh => "Asinh" | .atanh => "Atanh" | .asin => "Asin"
  | .atan2 => "Atan2" | .atan => "Atan" | .log => "Log" | .sin => "Sin" | .sqrt => "Sqrt" | .tan => "Tan"

def signT (acc : Toks) (x : TySign) : Toks :=
  ((acc.push "Sign").push (boolTok x.neg)).push (boolTok x.zero) |>.push (boolTok x.pos)

def intSetT (acc : Toks) (xs : List Int) : Toks :=
  xs.foldl (fun a x => a.push s!"I{x}") (acc.push s!"L{xs.length}")

def stringSetT (acc : Toks) (xs : List String) : Toks :=
  xs.foldl (fun a x => a.push (strTok x)) (acc.push s!"L{xs.length}")

def tyIntT (acc : Toks) : TyInt → Toks
  | .set xs => intSetT (acc.push "IntSetTy") xs
  | .sign sg => signT (acc.push "IntSignTy") sg

def mathSetT (acc : Toks) (xs : List MathNumber) : Toks :=
  xs.foldl (fun a x => a.push (mathTok x)) (acc.push s!"L{xs.length}")

def tyMathT (acc : Toks) : TyMath → Toks
  | .int i => tyIntT (acc.push "MathIntTy") i
  | .sign sg => signT (acc.push "MathSignTy") sg
  | .set xs => mathSetT (acc.push "MathSetTy") xs

def floatSetT (acc : Toks) (xs : List Float) : Toks :=
  xs.foldl (fun a x => a.push (floatTok x)) (acc.push s!"L{xs.length}")

def tyFinNumberT (acc : Toks) : TyFinNumber → Toks
  | .set xs => floatSetT (acc.push "FinNumberSetTy") xs
  | .int i => tyIntT (acc.push "FinNumberIntTy") i
  | .sign sg => signT (acc.push "FinNumberSignTy") sg

def boolListT (acc : Toks) (xs : List Bool) : Toks :=
  xs.foldl (fun a x => a.push (boolTok x)) (acc.push s!"L{xs.length}")

def tyInfinityT (acc : Toks) (x : TyInfinity) : Toks :=
  boolListT (acc.push "InfinityTy") x.pos

def tyNumberT (acc : Toks) (x : TyNumber) : Toks :=
  let acc := tyFinNumberT (acc.push "NumberTy") x.finite
  let acc := tyInfinityT acc x.inf
  acc.push (boolTok x.nan)

def tyBoolT (acc : Toks) (x : TyBool) : Toks :=
  boolListT (acc.push "BoolTy") x.set

def intBSetT (acc : Toks) : BSet Nat → Toks
  | .inf => acc.push "Inf"
  | .fin xs =>
      xs.foldl (fun a x => a.push s!"I{x}") ((acc.push "Fin").push s!"L{xs.length}")

def stringBSetT (acc : Toks) : BSet String → Toks
  | .inf => acc.push "Inf"
  | .fin xs =>
      xs.foldl (fun a x => a.push (strTok x)) ((acc.push "Fin").push s!"L{xs.length}")

def grammarSymbolBSetT (acc : Toks) : BSet TyGrammarSymbol → Toks
  | .inf => acc.push "Inf"
  | .fin xs =>
      xs.foldl (fun a x => boolListT ((a.push "GS").push (strTok x.name)) x.params)
        ((acc.push "Fin").push s!"L{xs.length}")

def tyAstT (acc : Toks) : TyAst → Toks
  | .top => acc.push "Top"
  | .simple xs => stringSetT (acc.push "Simple") xs
  | .detail n i => ((acc.push "Detail").push (strTok n)).push s!"I{i}"

mutual
partial def tyCloT (acc : Toks) : TyClo → Toks
  | .top => acc.push "CloTopTy"
  | .set xs => stringSetT (acc.push "CloSetTy") xs
  | .arrow params ret =>
      let acc := params.foldl tyValueT ((acc.push "CloArrowTy").push s!"L{params.length}")
      tyValueT acc ret

partial def tyRecordT (acc : Toks) : TyRecord → Toks
  | .top => acc.push "Top"
  | .elem xs =>
      xs.foldl (fun a kv => tyFieldMapT ((a.push "T2").push (strTok kv.1)) kv.2)
        ((acc.push "Elem").push s!"L{xs.length}")

partial def tyFieldMapT (acc : Toks) : TyFieldMap → Toks
  | .mk xs =>
      xs.foldl (fun a kv => tyBindingT ((a.push "T2").push (strTok kv.1)) kv.2)
        ((acc.push "FieldMap").push s!"L{xs.length}")

partial def tyBindingT (acc : Toks) : TyBinding → Toks
  | .mk v absent => (tyValueT (acc.push "Binding") v).push (boolTok absent)

partial def tyMapT (acc : Toks) : TyMap → Toks
  | .top => acc.push "Top"
  | .bot => acc.push "Bot"
  | .elem k v => tyValueT (tyValueT (acc.push "Elem") k) v

partial def tyListT (acc : Toks) : TyList → Toks
  | .top => acc.push "Top"
  | .bot => acc.push "Bot"
  | .elem v => tyValueT (acc.push "Elem") v

partial def tyValueT (acc : Toks) : TyValue → Toks
  | .top => acc.push "ValueTopTy"
  | .elem clo cont record map list ast grammarSymbol codeUnit enumv math infinity number bigInt str bool undef nullv =>
      let acc := tyCloT (acc.push "ValueElemTy") clo
      let acc := intBSetT acc cont
      let acc := tyRecordT acc record
      let acc := tyMapT acc map
      let acc := tyListT acc list
      let acc := tyAstT acc ast
      let acc := grammarSymbolBSetT acc grammarSymbol
      let acc := acc.push (boolTok codeUnit)
      let acc := stringBSetT acc enumv
      let acc := tyMathT acc math
      let acc := tyInfinityT acc infinity
      let acc := tyNumberT acc number
      let acc := acc.push (boolTok bigInt)
      let acc := stringBSetT acc str
      let acc := tyBoolT acc bool
      let acc := acc.push (boolTok undef)
      acc.push (boolTok nullv)
end

def esmetaTyT (acc : Toks) : EsmetaTy → Toks
  | .unknown none => (acc.push "UnknownTy").push "None"
  | .unknown (some msg) => ((acc.push "UnknownTy").push "Some").push (strTok msg)
  | .value v => tyValueT acc v

def tyT (acc : Toks) : IrType → Toks
  | .esmeta payload s => (esmetaTyT (acc.push "TY") payload).push (strTok s)
  | .surface s => (acc.push "SURFACE").push (strTok s)

def boolsT (acc : Toks) (bs : List Bool) : Toks :=
  bs.foldl (fun a b => a.push (boolTok b)) (acc.push s!"L{bs.length}")

mutual
partial def copT (acc : Toks) : COp → Toks
  | .toApproxNumber => acc.push "ToApproxNumber"
  | .toNumber => acc.push "ToNumber"
  | .toBigInt => acc.push "ToBigInt"
  | .toMath => acc.push "ToMath"
  | .toCodeUnit => acc.push "ToCodeUnit"
  | .toStr r => optT (acc.push "ToStr") r

partial def optT (acc : Toks) : Option Expr → Toks
  | none => acc.push "None"
  | some e => exprT (acc.push "Some") e

partial def listT (acc : Toks) (es : List Expr) : Toks :=
  es.foldl exprT (acc.push s!"L{es.length}")

partial def refT (acc : Toks) : Ref → Toks
  | .field b e => exprT (refT (acc.push "Field") b) e
  | .var v => varT acc v

partial def exprT (acc : Toks) : Expr → Toks
  | .parse c r => exprT (exprT (acc.push "EParse") c) r
  | .grammarSymbol n ps => boolsT ((acc.push "EGrammarSymbol").push (strTok n)) ps
  | .sourceText e => exprT (acc.push "ESourceText") e
  | .yet m => (acc.push "EYet").push (strTok m)
  | .contains l e => exprT (exprT (acc.push "EContains") l) e
  | .substring e f t => optT (exprT (exprT (acc.push "ESubstring") e) f) t
  | .trim e b => (exprT (acc.push "ETrim") e).push (boolTok b)
  | .ref r => refT (acc.push "ERef") r
  | .unary op e => exprT ((acc.push "EUnary").push (uopT op)) e
  | .binary op l r => exprT (exprT ((acc.push "EBinary").push (bopT op)) l) r
  | .variadic op es => listT ((acc.push "EVariadic").push (vopT op)) es
  | .mathOp op es => listT ((acc.push "EMathOp").push (mopT op)) es
  | .convert op e => exprT (copT (acc.push "EConvert") op) e
  | .exists r => refT (acc.push "EExists") r
  | .typeOf e => exprT (acc.push "ETypeOf") e
  | .instanceOf b t => exprT (exprT (acc.push "EInstanceOf") b) t
  | .typeCheck e ty => tyT (exprT (acc.push "ETypeCheck") e) ty
  | .sizeOf e => exprT (acc.push "ESizeOf") e
  | .clo f caps =>
      caps.foldl (fun a n => (a.push "Name").push (strTok n))
        (((acc.push "EClo").push (strTok f)).push s!"L{caps.length}")
  | .cont f => (acc.push "ECont").push (strTok f)
  | .debug e => exprT (acc.push "EDebug") e
  | .random => acc.push "ERandom"
  | .syntactic n args idx ch =>
      ch.foldl optT (((boolsT ((acc.push "ESyntactic").push (strTok n)) args).push s!"I{idx}").push s!"L{ch.length}")
  | .lexical n e => exprT ((acc.push "ELexical").push (strTok n)) e
  | .record tn ps =>
      ps.foldl (fun a kv => exprT ((a.push "T2").push (strTok kv.1)) kv.2)
        (((acc.push "ERecord").push (strTok tn)).push s!"L{ps.length}")
  | .map kt vt ps =>
      ps.foldl (fun a kv => exprT (exprT (a.push "T2") kv.1) kv.2)
        ((tyT (tyT ((acc.push "EMap").push "T2") kt) vt).push s!"L{ps.length}")
  | .list es => listT (acc.push "EList") es
  | .copy e => exprT (acc.push "ECopy") e
  | .keys e b => (exprT (acc.push "EKeys") e).push (boolTok b)
  | .math q => (acc.push "EMath").push (mathTok q)
  | .infinity b => (acc.push "EInfinity").push (boolTok b)
  | .number x => (acc.push "ENumber").push (floatTok x)
  | .bigint z => (acc.push "EBigInt").push s!"Z{z}"
  | .str s => (acc.push "EStr").push (strTok s)
  | .bool b => (acc.push "EBool").push (boolTok b)
  | .undef => acc.push "EUndef"
  | .null => acc.push "ENull"
  | .enum n => (acc.push "EEnum").push (strTok n)
  | .codeUnit c => (acc.push "ECodeUnit").push s!"C{c}"
end

partial def instT (acc : Toks) : Inst → Toks
  | .expr e => exprT (acc.push "IExpr") e
  | .let_ n e => exprT (((acc.push "ILet").push "Name").push (strTok n)) e
  | .assign r e => exprT (refT (acc.push "IAssign") r) e
  | .expand r e => exprT (refT (acc.push "IExpand") r) e
  | .delete r e => exprT (refT (acc.push "IDelete") r) e
  | .push el l f => (exprT (exprT (acc.push "IPush") el) l).push (boolTok f)
  | .pop v l f => (exprT (varT (acc.push "IPop") v) l).push (boolTok f)
  | .return_ e => exprT (acc.push "IReturn") e
  | .assert e => exprT (acc.push "IAssert") e
  | .print e => exprT (acc.push "IPrint") e
  | .nop => acc.push "INop"
  | .seq is => is.foldl instT ((acc.push "ISeq").push s!"L{is.length}")
  | .if_ c t e b => (instT (instT (exprT (acc.push "IIf") c) t) e).push (boolTok b)
  | .while_ c b => instT (exprT (acc.push "IWhile") c) b
  | .call v f as => listT (exprT (varT (acc.push "ICall") v) f) as
  | .sdoCall v b op as => listT ((exprT (varT (acc.push "ISdoCall") v) b).push (strTok op)) as

def kindT : FuncKind → String
  | .absOp => "AbsOp" | .numMeth => "NumMeth" | .synDirOp => "SynDirOp" | .concMeth => "ConcMeth"
  | .internalMeth => "InternalMeth" | .builtin => "Builtin" | .clo => "Clo" | .cont => "Cont" | .aux => "Aux"

def funcT (f : Func) : Toks :=
  let acc : Toks := #["Func", boolTok f.main, kindT f.kind, strTok f.name, s!"L{f.params.length}"]
  let acc := f.params.foldl (fun a p =>
    (tyT (((a.push "Param").push "Name").push (strTok p.name)) p.ty).push (boolTok p.optional)) acc
  let acc := tyT acc f.retTy
  instT acc f.body

def main (args : List String) : IO Unit := do
  let out := args.headD "lean-tokens.txt"
  let h ← IO.FS.Handle.mk out .write
  for f in corpusFunctions do
    h.putStrLn (" ".intercalate (funcT f).toList)
  IO.println s!"wrote {corpusFunctions.length} functions to {out}"
