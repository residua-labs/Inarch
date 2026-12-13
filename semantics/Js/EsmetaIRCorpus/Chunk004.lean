import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_400 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[5,0].Contains",
  params := [{ name := "this", ty := corpusType_208, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Contains" [(.ref (.var (.name "symbol")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_401 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[5,0].Evaluation",
  params := [{ name := "this", ty := corpusType_208, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "baseReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "baseValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.let_ "strict" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "EvaluatePropertyAccessWithIdentifierKey" []) [(.ref (.var (.name "baseValue"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "strict")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_402 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[5,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_208, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_403 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[6,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_209, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_404 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[6,0].Evaluation",
  params := [{ name := "this", ty := corpusType_209, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "tagRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "tagRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "tagFunc" (.ref (.var (.temp 1)))), (.let_ "thisCall" (.ref (.var (.name "this")))), (.call (.temp 2) (.clo "IsInTailPosition" []) [(.ref (.var (.name "thisCall")))]), (.let_ "tailCall" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "EvaluateCall" []) [(.ref (.var (.name "tagFunc"))), (.ref (.var (.name "tagRef"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "tailCall")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_405 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[6,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_209, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "this"))) (.ref (.var (.name "call")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_406 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[7,0].AllPrivateIdentifiersValid",
  params := [{ name := "this", ty := corpusType_210, optional := false }, { name := "names", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringValue" []), (.if_ (.contains (.ref (.var (.name "names"))) (.ref (.var (.temp 0)))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "AllPrivateIdentifiersValid" [(.ref (.var (.name "names")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_407 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[7,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_210, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "simple"))])
}

def corpusFunc_408 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[7,0].Evaluation",
  params := [{ name := "this", ty := corpusType_210, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "baseReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "baseValue" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringValue" []), (.let_ "fieldNameString" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "MakePrivateReference" []) [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "fieldNameString")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_409 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[7,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_210, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_410 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CanBeHeldWeakly",
  params := [{ name := "v", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "v"))) corpusType_0) (.seq [(.return_ (.bool true))]) (.seq []) false), (.assign (.var (.temp 0)) (.typeCheck (.ref (.var (.name "v"))) corpusType_211)), (.if_ (.ref (.var (.temp 0))) (.seq [(.call (.temp 1) (.clo "KeyForSymbol" []) [(.ref (.var (.name "v")))]), (.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.temp 1))) .undef))]) (.seq []) false), (.if_ (.ref (.var (.temp 0))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_411 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CanDeclareGlobalFunction",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.let_ "ObjRec" (.ref (.field (.var (.name "envRec")) (.str "ObjectRecord")))), (.let_ "globalObject" (.ref (.field (.var (.name "ObjRec")) (.str "BindingObject")))), (.call (.temp 0) (.ref (.field (.var (.name "globalObject")) (.str "GetOwnProperty"))) [(.ref (.var (.name "globalObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "existingProp" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "existingProp"))) .undef) (.seq [(.call (.temp 1) (.clo "IsExtensible" []) [(.ref (.var (.name "globalObject")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "existingProp")) (.str "Configurable"))) (.bool true)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.expr (.yet "If IsDataDescriptor(_existingProp_) is *true* and _existingProp_ has attribute values { [[Writable]]: *true*, [[Enumerable]]: *true* }, return *true*.")), (.call (.temp 3) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_412 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CanDeclareGlobalVar",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.let_ "ObjRec" (.ref (.field (.var (.name "envRec")) (.str "ObjectRecord")))), (.let_ "globalObject" (.ref (.field (.var (.name "ObjRec")) (.str "BindingObject")))), (.call (.temp 0) (.clo "HasOwnProperty" []) [(.ref (.var (.name "globalObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "hasProperty" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasProperty"))) (.bool true)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "IsExtensible" []) [(.ref (.var (.name "globalObject")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_413 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CanonicalNumericIndexString",
  params := [{ name := "argument", ty := corpusType_21, optional := false }],
  retTy := corpusType_213,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "argument"))) (.str "-0")) (.seq [(.return_ (.number (-0.0 : Float)))]) (.seq []) false), (.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "n" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToString" []) [(.ref (.var (.name "n")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.ref (.var (.name "argument")))) (.seq [(.return_ (.ref (.var (.name "n"))))]) (.seq []) false), (.return_ .undef)])
}

def corpusFunc_414 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Canonicalize",
  params := [{ name := "rer", ty := corpusType_25, optional := false }, { name := "ch", ty := corpusType_214, optional := false }],
  retTy := corpusType_214,
  body := (.seq [(.call (.temp 0) (.clo "HasEitherUnicodeFlag" []) [(.ref (.var (.name "rer")))]), (.if_ (.binary .and (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.binary .eq (.ref (.field (.var (.name "rer")) (.str "IgnoreCase"))) (.bool true))) (.seq [(.expr (.yet "If the file <a href=\"https://unicode.org/Public/UCD/latest/ucd/CaseFolding.txt\"><code>CaseFolding.txt</code></a> of the Unicode Character Database provides a simple or common case folding mapping for _ch_, return the result of applying that mapping to _ch_.")), (.return_ (.ref (.var (.name "ch"))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "rer")) (.str "IgnoreCase"))) (.bool false)) (.seq [(.return_ (.ref (.var (.name "ch"))))]) (.seq []) false), (.assert (.yet "_ch_ is a UTF-16 code unit")), (.expr (.yet "Let _cp_ be the code point whose numeric value is the numeric value of _ch_.")), (.expr (.yet "Let _u_ be toUppercase(« _cp_ »), according to the Unicode Default Case Conversion algorithm.")), (.call (.temp 1) (.clo "CodePointsToString" []) [(.ref (.var (.name "u")))]), (.let_ "uStr" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .equal (.sizeOf (.ref (.var (.name "uStr")))) (.math { num := 1, den := 1 }))) (.seq [(.return_ (.ref (.var (.name "ch"))))]) (.seq []) false), (.expr (.yet "Let _cu_ be _uStr_'s single code unit element.")), (.if_ (.binary .and (.unary .not (.binary .lt (.convert .toMath (.ref (.var (.name "ch")))) (.math { num := 128, den := 1 }))) (.binary .lt (.convert .toMath (.ref (.var (.name "cu")))) (.math { num := 128, den := 1 }))) (.seq [(.return_ (.ref (.var (.name "ch"))))]) (.seq []) false), (.return_ (.ref (.var (.name "cu"))))])
}

def corpusFunc_415 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CanonicalizeKeyedCollectionKey",
  params := [{ name := "key", ty := corpusType_11, optional := false }],
  retTy := corpusType_11,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "key"))) (.number (-0.0 : Float))) (.seq [(.return_ (.number (0.0 : Float)))]) (.seq []) false), (.return_ (.ref (.var (.name "key"))))])
}

def corpusFunc_416 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[0,0].CaseBlockEvaluation",
  params := [{ name := "this", ty := corpusType_215, optional := false }, { name := "input", ty := corpusType_11, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_417 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_215, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_418 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_215, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_419 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_215, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_420 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_215, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_421 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_215, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_422 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_215, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_423 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_215, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_424 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_215, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_425 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[0,1].CaseBlockEvaluation",
  params := [{ name := "this", ty := corpusType_215, optional := false }, { name := "input", ty := corpusType_11, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "V" .undef), (.call (.temp 0) (.clo "__GET_ITEMS__" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.grammarSymbol "CaseClause" []), (.grammarSymbol "CaseClauses" [])]), (.let_ "A" (.ref (.var (.temp 0)))), (.let_ "found" (.bool false)), (.assign (.var (.temp 2)) (.ref (.var (.name "A")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "CaseClauseIsSelected" []) [(.ref (.var (.name "C"))), (.ref (.var (.name "input")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "found")) (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.let_ "R" (.ref (.var (.temp 5)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 6) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_426 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,0].CaseBlockEvaluation",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "input", ty := corpusType_11, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "V" .undef), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.call (.temp 0) (.clo "__GET_ITEMS__" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.grammarSymbol "CaseClause" []), (.grammarSymbol "CaseClauses" [])]), (.let_ "A" (.ref (.var (.temp 0))))]) (.seq [(.let_ "A" (.list []))]) false), (.let_ "found" (.bool false)), (.assign (.var (.temp 2)) (.ref (.var (.name "A")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "CaseClauseIsSelected" []) [(.ref (.var (.name "C"))), (.ref (.var (.name "input")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "found")) (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.let_ "R" (.ref (.var (.temp 5)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 6) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.let_ "foundInB" (.bool false)), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.call (.temp 7) (.clo "__GET_ITEMS__" []) [(.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.grammarSymbol "CaseClause" []), (.grammarSymbol "CaseClauses" [])]), (.let_ "B" (.ref (.var (.temp 7))))]) (.seq [(.let_ "B" (.list []))]) false), (.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool false)) (.seq [(.assign (.var (.temp 9)) (.ref (.var (.name "B")))), (.assign (.var (.temp 8)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 8))) (.sizeOf (.ref (.var (.temp 9))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 9)) (.ref (.var (.temp 8)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool false)) (.seq [(.call (.temp 10) (.clo "CaseClauseIsSelected" []) [(.ref (.var (.name "C"))), (.ref (.var (.name "input")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.assign (.var (.name "foundInB")) (.ref (.var (.temp 10))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool true)) (.seq [(.sdoCall (.temp 11) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 12) (.clo "Completion" []) [(.ref (.var (.temp 11)))]), (.let_ "R" (.ref (.var (.temp 12)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 13) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.return_ (.ref (.var (.temp 13)))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 8)) (.binary .add (.ref (.var (.temp 8))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 14) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.sdoCall (.temp 15) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 16) (.clo "Completion" []) [(.ref (.var (.temp 15)))]), (.let_ "defaultR" (.ref (.var (.temp 16)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "defaultR")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "defaultR")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "defaultR"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "defaultR")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 17) (.clo "UpdateEmpty" []) [(.ref (.var (.name "defaultR"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_5) (.return_ (.ref (.var (.temp 17)))) (.return_ (.ref (.var (.temp 17)))) false)]) (.seq []) false), .nop, (.assign (.var (.temp 19)) (.ref (.var (.name "B")))), (.assign (.var (.temp 18)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 18))) (.sizeOf (.ref (.var (.temp 19))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 19)) (.ref (.var (.temp 18)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.sdoCall (.temp 20) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 21) (.clo "Completion" []) [(.ref (.var (.temp 20)))]), (.let_ "R" (.ref (.var (.temp 21)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 22) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 22))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 22))) corpusType_5) (.return_ (.ref (.var (.temp 22)))) (.return_ (.ref (.var (.temp 22)))) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 18)) (.binary .add (.ref (.var (.temp 18))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 23) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 23))))])
}

def corpusFunc_427 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_428 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_429 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_430 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "has" (.bool false)), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 2))))]) (.seq []) false), (.return_ (.ref (.var (.name "has"))))])
}

def corpusFunc_431 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "names1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "names3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2"))), (.ref (.var (.name "names3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_432 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "declarations1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "declarations3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2"))), (.ref (.var (.name "declarations3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_433 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "names1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.let_ "names3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "names3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2"))), (.ref (.var (.name "names3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_434 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "declarations1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "declarations3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2"))), (.ref (.var (.name "declarations3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_435 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,1].CaseBlockEvaluation",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "input", ty := corpusType_11, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "V" .undef), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.call (.temp 0) (.clo "__GET_ITEMS__" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.grammarSymbol "CaseClause" []), (.grammarSymbol "CaseClauses" [])]), (.let_ "A" (.ref (.var (.temp 0))))]) (.seq [(.let_ "A" (.list []))]) false), (.let_ "found" (.bool false)), (.assign (.var (.temp 2)) (.ref (.var (.name "A")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "CaseClauseIsSelected" []) [(.ref (.var (.name "C"))), (.ref (.var (.name "input")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "found")) (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.let_ "R" (.ref (.var (.temp 5)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 6) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.let_ "foundInB" (.bool false)), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.call (.temp 7) (.clo "__GET_ITEMS__" []) [(.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.grammarSymbol "CaseClause" []), (.grammarSymbol "CaseClauses" [])]), (.let_ "B" (.ref (.var (.temp 7))))]) (.seq [(.let_ "B" (.list []))]) false), (.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool false)) (.seq [(.assign (.var (.temp 9)) (.ref (.var (.name "B")))), (.assign (.var (.temp 8)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 8))) (.sizeOf (.ref (.var (.temp 9))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 9)) (.ref (.var (.temp 8)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool false)) (.seq [(.call (.temp 10) (.clo "CaseClauseIsSelected" []) [(.ref (.var (.name "C"))), (.ref (.var (.name "input")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.assign (.var (.name "foundInB")) (.ref (.var (.temp 10))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool true)) (.seq [(.sdoCall (.temp 11) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 12) (.clo "Completion" []) [(.ref (.var (.temp 11)))]), (.let_ "R" (.ref (.var (.temp 12)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 13) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.return_ (.ref (.var (.temp 13)))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 8)) (.binary .add (.ref (.var (.temp 8))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 14) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.sdoCall (.temp 15) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 16) (.clo "Completion" []) [(.ref (.var (.temp 15)))]), (.let_ "defaultR" (.ref (.var (.temp 16)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "defaultR")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "defaultR")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "defaultR"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "defaultR")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 17) (.clo "UpdateEmpty" []) [(.ref (.var (.name "defaultR"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_5) (.return_ (.ref (.var (.temp 17)))) (.return_ (.ref (.var (.temp 17)))) false)]) (.seq []) false), .nop, (.assign (.var (.temp 19)) (.ref (.var (.name "B")))), (.assign (.var (.temp 18)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 18))) (.sizeOf (.ref (.var (.temp 19))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 19)) (.ref (.var (.temp 18)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.sdoCall (.temp 20) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 21) (.clo "Completion" []) [(.ref (.var (.temp 20)))]), (.let_ "R" (.ref (.var (.temp 21)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 22) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 22))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 22))) corpusType_5) (.return_ (.ref (.var (.temp 22)))) (.return_ (.ref (.var (.temp 22)))) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 18)) (.binary .add (.ref (.var (.temp 18))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 23) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 23))))])
}

def corpusFunc_436 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,1].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_437 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,1].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_438 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,1].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_439 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,1].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "has" (.bool false)), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 2))))]) (.seq []) false), (.return_ (.ref (.var (.name "has"))))])
}

def corpusFunc_440 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,1].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "names1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "names3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2"))), (.ref (.var (.name "names3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_441 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,1].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "declarations1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "declarations3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2"))), (.ref (.var (.name "declarations3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_442 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,1].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "names1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.let_ "names3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "names3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2"))), (.ref (.var (.name "names3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_443 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,1].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "declarations1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "declarations3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2"))), (.ref (.var (.name "declarations3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_444 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,2].CaseBlockEvaluation",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "input", ty := corpusType_11, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "V" .undef), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.call (.temp 0) (.clo "__GET_ITEMS__" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.grammarSymbol "CaseClause" []), (.grammarSymbol "CaseClauses" [])]), (.let_ "A" (.ref (.var (.temp 0))))]) (.seq [(.let_ "A" (.list []))]) false), (.let_ "found" (.bool false)), (.assign (.var (.temp 2)) (.ref (.var (.name "A")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "CaseClauseIsSelected" []) [(.ref (.var (.name "C"))), (.ref (.var (.name "input")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "found")) (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.let_ "R" (.ref (.var (.temp 5)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 6) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.let_ "foundInB" (.bool false)), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.call (.temp 7) (.clo "__GET_ITEMS__" []) [(.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.grammarSymbol "CaseClause" []), (.grammarSymbol "CaseClauses" [])]), (.let_ "B" (.ref (.var (.temp 7))))]) (.seq [(.let_ "B" (.list []))]) false), (.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool false)) (.seq [(.assign (.var (.temp 9)) (.ref (.var (.name "B")))), (.assign (.var (.temp 8)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 8))) (.sizeOf (.ref (.var (.temp 9))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 9)) (.ref (.var (.temp 8)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool false)) (.seq [(.call (.temp 10) (.clo "CaseClauseIsSelected" []) [(.ref (.var (.name "C"))), (.ref (.var (.name "input")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.assign (.var (.name "foundInB")) (.ref (.var (.temp 10))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool true)) (.seq [(.sdoCall (.temp 11) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 12) (.clo "Completion" []) [(.ref (.var (.temp 11)))]), (.let_ "R" (.ref (.var (.temp 12)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 13) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.return_ (.ref (.var (.temp 13)))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 8)) (.binary .add (.ref (.var (.temp 8))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 14) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.sdoCall (.temp 15) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 16) (.clo "Completion" []) [(.ref (.var (.temp 15)))]), (.let_ "defaultR" (.ref (.var (.temp 16)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "defaultR")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "defaultR")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "defaultR"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "defaultR")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 17) (.clo "UpdateEmpty" []) [(.ref (.var (.name "defaultR"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_5) (.return_ (.ref (.var (.temp 17)))) (.return_ (.ref (.var (.temp 17)))) false)]) (.seq []) false), .nop, (.assign (.var (.temp 19)) (.ref (.var (.name "B")))), (.assign (.var (.temp 18)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 18))) (.sizeOf (.ref (.var (.temp 19))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 19)) (.ref (.var (.temp 18)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.sdoCall (.temp 20) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 21) (.clo "Completion" []) [(.ref (.var (.temp 20)))]), (.let_ "R" (.ref (.var (.temp 21)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 22) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 22))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 22))) corpusType_5) (.return_ (.ref (.var (.temp 22)))) (.return_ (.ref (.var (.temp 22)))) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 18)) (.binary .add (.ref (.var (.temp 18))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 23) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 23))))])
}

def corpusFunc_445 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,2].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_446 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,2].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_447 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,2].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_448 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,2].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "has" (.bool false)), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 2))))]) (.seq []) false), (.return_ (.ref (.var (.name "has"))))])
}

def corpusFunc_449 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,2].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "names1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "names3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2"))), (.ref (.var (.name "names3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_450 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,2].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "declarations1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "declarations3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2"))), (.ref (.var (.name "declarations3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_451 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,2].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "names1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.let_ "names3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "names3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2"))), (.ref (.var (.name "names3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_452 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,2].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "declarations1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "declarations3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2"))), (.ref (.var (.name "declarations3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_453 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,3].CaseBlockEvaluation",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "input", ty := corpusType_11, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "V" .undef), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.call (.temp 0) (.clo "__GET_ITEMS__" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.grammarSymbol "CaseClause" []), (.grammarSymbol "CaseClauses" [])]), (.let_ "A" (.ref (.var (.temp 0))))]) (.seq [(.let_ "A" (.list []))]) false), (.let_ "found" (.bool false)), (.assign (.var (.temp 2)) (.ref (.var (.name "A")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "CaseClauseIsSelected" []) [(.ref (.var (.name "C"))), (.ref (.var (.name "input")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "found")) (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.let_ "R" (.ref (.var (.temp 5)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 6) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.let_ "foundInB" (.bool false)), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.call (.temp 7) (.clo "__GET_ITEMS__" []) [(.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.grammarSymbol "CaseClause" []), (.grammarSymbol "CaseClauses" [])]), (.let_ "B" (.ref (.var (.temp 7))))]) (.seq [(.let_ "B" (.list []))]) false), (.if_ (.binary .eq (.ref (.var (.name "found"))) (.bool false)) (.seq [(.assign (.var (.temp 9)) (.ref (.var (.name "B")))), (.assign (.var (.temp 8)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 8))) (.sizeOf (.ref (.var (.temp 9))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 9)) (.ref (.var (.temp 8)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool false)) (.seq [(.call (.temp 10) (.clo "CaseClauseIsSelected" []) [(.ref (.var (.name "C"))), (.ref (.var (.name "input")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.assign (.var (.name "foundInB")) (.ref (.var (.temp 10))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool true)) (.seq [(.sdoCall (.temp 11) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 12) (.clo "Completion" []) [(.ref (.var (.temp 11)))]), (.let_ "R" (.ref (.var (.temp 12)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 13) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.return_ (.ref (.var (.temp 13)))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 8)) (.binary .add (.ref (.var (.temp 8))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "foundInB"))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 14) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.sdoCall (.temp 15) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 16) (.clo "Completion" []) [(.ref (.var (.temp 15)))]), (.let_ "defaultR" (.ref (.var (.temp 16)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "defaultR")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "defaultR")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "defaultR"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "defaultR")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 17) (.clo "UpdateEmpty" []) [(.ref (.var (.name "defaultR"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_5) (.return_ (.ref (.var (.temp 17)))) (.return_ (.ref (.var (.temp 17)))) false)]) (.seq []) false), .nop, (.assign (.var (.temp 19)) (.ref (.var (.name "B")))), (.assign (.var (.temp 18)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 18))) (.sizeOf (.ref (.var (.temp 19))))) (.seq [(.let_ "C" (.ref (.field (.var (.temp 19)) (.ref (.var (.temp 18)))))), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_216) (.seq [(.sdoCall (.temp 20) (.ref (.var (.name "C"))) "Evaluation" []), (.call (.temp 21) (.clo "Completion" []) [(.ref (.var (.temp 20)))]), (.let_ "R" (.ref (.var (.temp 21)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "R")) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "R")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 22) (.clo "UpdateEmpty" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 22))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 22))) corpusType_5) (.return_ (.ref (.var (.temp 22)))) (.return_ (.ref (.var (.temp 22)))) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 18)) (.binary .add (.ref (.var (.temp 18))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 23) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 23))))])
}

def corpusFunc_454 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,3].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_455 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,3].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_456 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,3].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 })))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_457 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,3].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_217, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "has" (.bool false)), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.assign (.var (.name "has")) (.ref (.var (.temp 2))))]) (.seq []) false), (.return_ (.ref (.var (.name "has"))))])
}

def corpusFunc_458 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,3].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "names1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "names3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2"))), (.ref (.var (.name "names3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_459 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,3].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "declarations1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "declarations3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2"))), (.ref (.var (.name "declarations3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_460 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,3].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "names1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.let_ "names3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "names3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2"))), (.ref (.var (.name "names3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_461 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseBlock[1,3].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_217, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0))))]) (.seq [(.let_ "declarations1" (.list []))]) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations3" (.ref (.var (.temp 2))))]) (.seq [(.let_ "declarations3" (.list []))]) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2"))), (.ref (.var (.name "declarations3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_462 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CaseClauseIsSelected",
  params := [{ name := "C", ty := corpusType_216, optional := false }, { name := "input", ty := corpusType_11, optional := false }],
  retTy := corpusType_218,
  body := (.seq [(.assert (.yet "_C_ is an instance of the production <emu-grammar>CaseClause : `case` Expression `:` StatementList?</emu-grammar>")), (.sdoCall (.temp 0) (.ref (.field (.var (.name "C")) (.str "Expression"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "clauseSelector" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsStrictlyEqual" []) [(.ref (.var (.name "input"))), (.ref (.var (.name "clauseSelector")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_463 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_219, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_464 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_219, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_465 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_219, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_466 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_219, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_467 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_219, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_468 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_219, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_469 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_219, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_470 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_219, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_471 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_219, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_472 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,1].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_219, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_473 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,1].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_219, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_474 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,1].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_219, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_475 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_219, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_476 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,1].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_219, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_477 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,1].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_219, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_478 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,1].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_219, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_479 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,1].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_219, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_480 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClause[0,1].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_219, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_481 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClauses[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_220, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.let_ "hasDuplicates" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasDuplicates"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_482 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClauses[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_220, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_483 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClauses[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_220, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_484 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClauses[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_220, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.let_ "has" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_485 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClauses[1,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_220, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_486 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClauses[1,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_220, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_487 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClauses[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_220, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_488 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CaseClauses[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_220, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_489 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Catch[0,0].CatchClauseEvaluation",
  params := [{ name := "this", ty := corpusType_221, optional := false }, { name := "thrownValue", ty := corpusType_11, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.let_ "oldEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "oldEnv")))]), (.let_ "catchEnv" (.ref (.var (.temp 0)))), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.assign (.var (.temp 2)) (.ref (.var (.temp 3)))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "argName" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.call (.temp 4) (.ref (.field (.var (.name "catchEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "catchEnv"))), (.ref (.var (.name "argName"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "catchEnv")))), (.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "thrownValue"))), (.ref (.var (.name "catchEnv")))]), (.call (.temp 6) (.clo "Completion" []) [(.ref (.var (.temp 5)))]), (.let_ "status" (.ref (.var (.temp 6)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false), (.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 8) (.clo "Completion" []) [(.ref (.var (.temp 7)))]), (.let_ "B" (.ref (.var (.temp 8)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "B"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "B"))) corpusType_5) (.return_ (.ref (.var (.name "B")))) (.return_ (.ref (.var (.name "B")))) false)])
}

def corpusFunc_490 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Catch[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_221, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_491 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Catch[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_221, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_492 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Catch[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_221, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_493 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Catch[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_221, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_494 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Catch[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_221, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_495 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Catch[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_221, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_496 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Catch[1,0].CatchClauseEvaluation",
  params := [{ name := "this", ty := corpusType_222, optional := false }, { name := "thrownValue", ty := corpusType_11, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_497 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_223, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.expr (.yet "Return the ten-element CharSet containing the characters `0`, `1`, `2`, `3`, `4`, `5`, `6`, `7`, `8`, and `9`."))])
}

def corpusFunc_498 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[0,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_223, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_499 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_224, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.expr (.yet "Let _S_ be the CharSet returned by <emu-grammar>CharacterClassEscape :: `d`</emu-grammar>.")), (.call (.temp 0) (.clo "CharacterComplement" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "S")))]), (.return_ (.ref (.var (.temp 0))))])
}

end EsmetaIR
