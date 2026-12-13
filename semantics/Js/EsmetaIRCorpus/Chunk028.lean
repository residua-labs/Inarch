import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_2800 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateMiddleList[1,0].TemplateStrings",
  params := [{ name := "this", ty := corpusType_849, optional := false }, { name := "raw", ty := corpusType_19, optional := false }],
  retTy := corpusType_501,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TemplateStrings" [(.ref (.var (.name "raw")))]), (.let_ "front" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "TemplateString" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "raw")))]), (.let_ "last" (.list [(.ref (.var (.temp 1)))])), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "front"))), (.ref (.var (.name "last")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2801 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateSpans[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_850, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TV" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2802 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateSpans[0,0].SubstitutionEvaluation",
  params := [{ name := "this", ty := corpusType_850, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.assign (.var (.temp 0)) (.list [])), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2803 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateSpans[0,0].TemplateStrings",
  params := [{ name := "this", ty := corpusType_850, optional := false }, { name := "raw", ty := corpusType_19, optional := false }],
  retTy := corpusType_501,
  body := (.seq [(.call (.temp 0) (.clo "TemplateString" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.var (.name "raw")))]), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_2804 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateSpans[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_851, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "head" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "TV" []), (.let_ "tail" (.ref (.var (.temp 1)))), (.assign (.var (.temp 2)) (.variadic .concat [(.ref (.var (.name "head"))), (.ref (.var (.name "tail")))])), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2805 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateSpans[1,0].SubstitutionEvaluation",
  params := [{ name := "this", ty := corpusType_851, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "SubstitutionEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2806 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateSpans[1,0].TemplateStrings",
  params := [{ name := "this", ty := corpusType_851, optional := false }, { name := "raw", ty := corpusType_19, optional := false }],
  retTy := corpusType_501,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TemplateStrings" [(.ref (.var (.name "raw")))]), (.let_ "middle" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "TemplateString" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "raw")))]), (.let_ "tail" (.list [(.ref (.var (.temp 1)))])), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "middle"))), (.ref (.var (.name "tail")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2807 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TemplateString",
  params := [{ name := "templateToken", ty := corpusType_852, optional := false }, { name := "raw", ty := corpusType_19, optional := false }],
  retTy := corpusType_288,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "raw"))) (.bool true)) (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "templateToken"))) "TRV" []), (.let_ "string" (.ref (.var (.temp 0))))]) (.seq [(.sdoCall (.temp 1) (.ref (.var (.name "templateToken"))) "TV" []), (.let_ "string" (.ref (.var (.temp 1))))]) false), (.return_ (.ref (.var (.name "string"))))])
}

def corpusFunc_2808 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Term[0,0].CompileSubpattern",
  params := [{ name := "this", ty := corpusType_853, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileAssertion" [(.ref (.var (.name "rer")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2809 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Term[1,0].CompileSubpattern",
  params := [{ name := "this", ty := corpusType_854, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileAtom" [(.ref (.var (.name "rer"))), (.ref (.var (.name "direction")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2810 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Term[2,0].CompileSubpattern",
  params := [{ name := "this", ty := corpusType_855, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileAtom" [(.ref (.var (.name "rer"))), (.ref (.var (.name "direction")))]), (.let_ "m" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileQuantifier" []), (.let_ "q" (.ref (.var (.temp 1)))), (.assert (.unary .not (.binary .lt (.ref (.field (.var (.name "q")) (.str "Max"))) (.ref (.field (.var (.name "q")) (.str "Min")))))), (.call (.temp 2) (.clo "CountLeftCapturingParensBefore" []) [(.ref (.var (.name "this")))]), (.let_ "parenIndex" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "CountLeftCapturingParensWithin" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]), (.let_ "parenCount" (.ref (.var (.temp 3)))), (.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _m_, _q_, _parenIndex_, and _parenCount_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Return RepeatMatcher(_m_, _q_.[[Min]], _q_.[[Max]], _q_.[[Greedy]], _x_, _c_, _parenIndex_, _parenCount_)."))])
}

def corpusFunc_2811 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TestIntegrityLevel",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "level", ty := corpusType_801, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "IsExtensible" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "extensible" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "extensible"))) (.bool true)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), .nop, (.call (.temp 2) (.ref (.field (.var (.name "O")) (.str "OwnPropertyKeys"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "keys" (.ref (.var (.temp 2)))), (.assign (.var (.temp 4)) (.ref (.var (.name "keys")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "k" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.call (.temp 5) (.ref (.field (.var (.name "O")) (.str "GetOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "k")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "currentDesc" (.ref (.var (.temp 5)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "currentDesc"))) .undef)) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "currentDesc")) (.str "Configurable"))) (.bool true)) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.assign (.var (.temp 7)) (.binary .eq (.ref (.var (.name "level"))) (.enum "frozen"))), (.if_ (.ref (.var (.temp 7))) (.seq [(.call (.temp 8) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "currentDesc")))]), (.assign (.var (.temp 7)) (.binary .eq (.ref (.var (.temp 8))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 7))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "currentDesc")) (.str "Writable"))) (.bool true)) (.seq [(.call (.temp 9) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.call (.temp 10) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_2812 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ThisBigIntValue",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_165,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_41) (.seq [(.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_4) (.return_ (.ref (.var (.name "value")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "value")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "value"))) corpusType_0) (.exists (.field (.var (.name "value")) (.str "BigIntData")))) (.seq [(.assert (.typeCheck (.ref (.field (.var (.name "value")) (.str "BigIntData"))) corpusType_41)), (.assign (.var (.temp 1)) (.ref (.field (.var (.name "value")) (.str "BigIntData")))), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2813 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ThisBooleanValue",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_19) (.seq [(.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_4) (.return_ (.ref (.var (.name "value")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "value")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "value"))) corpusType_0) (.exists (.field (.var (.name "value")) (.str "BooleanData")))) (.seq [(.let_ "b" (.ref (.field (.var (.name "value")) (.str "BooleanData")))), (.assert (.typeCheck (.ref (.var (.name "b"))) corpusType_19)), (.if_ (.typeCheck (.ref (.var (.name "b"))) corpusType_4) (.return_ (.ref (.var (.name "b")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "b")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2814 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ThisNumberValue",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_856,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_42) (.seq [(.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_4) (.return_ (.ref (.var (.name "value")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "value")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "value"))) corpusType_0) (.exists (.field (.var (.name "value")) (.str "NumberData")))) (.seq [(.let_ "n" (.ref (.field (.var (.name "value")) (.str "NumberData")))), (.assert (.typeCheck (.ref (.var (.name "n"))) corpusType_42)), (.if_ (.typeCheck (.ref (.var (.name "n"))) corpusType_4) (.return_ (.ref (.var (.name "n")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "n")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2815 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ThisStringValue",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_353,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_21) (.seq [(.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_4) (.return_ (.ref (.var (.name "value")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "value")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "value"))) corpusType_0) (.exists (.field (.var (.name "value")) (.str "StringData")))) (.seq [(.let_ "s" (.ref (.field (.var (.name "value")) (.str "StringData")))), (.assert (.typeCheck (.ref (.var (.name "s"))) corpusType_21)), (.if_ (.typeCheck (.ref (.var (.name "s"))) corpusType_4) (.return_ (.ref (.var (.name "s")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "s")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2816 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ThisSymbolValue",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_857,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_211) (.seq [(.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_4) (.return_ (.ref (.var (.name "value")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "value")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "value"))) corpusType_0) (.exists (.field (.var (.name "value")) (.str "SymbolData")))) (.seq [(.let_ "s" (.ref (.field (.var (.name "value")) (.str "SymbolData")))), (.assert (.typeCheck (.ref (.var (.name "s"))) corpusType_211)), (.if_ (.typeCheck (.ref (.var (.name "s"))) corpusType_4) (.return_ (.ref (.var (.name "s")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "s")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2817 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ThrowCompletion",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_167,
  body := (.seq [(.assign (.var (.temp 0)) (.record "CompletionRecord" [("Type", (.enum "throw")), ("Value", (.ref (.var (.name "value")))), ("Target", (.enum "empty"))])), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2818 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ThrowStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_858, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "exprValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.name "exprValue")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2819 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TimeClip",
  params := [{ name := "time", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.if_ (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "time"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "time"))) corpusType_364))) (.typeCheck (.ref (.var (.name "time"))) corpusType_365))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .lt (.binary .mul (.math { num := 864, den := 100 }) (.binary .pow (.math { num := 10, den := 1 }) (.math { num := 15, den := 1 }))) (.unary .abs (.convert .toMath (.ref (.var (.name "time")))))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.call (.temp 0) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "time")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.return_ (.convert .toNumber (.ref (.var (.temp 0)))))])
}

def corpusFunc_2820 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TimeFromYear",
  params := [{ name := "y", ty := corpusType_342, optional := false }],
  retTy := corpusType_859,
  body := (.seq [(.call (.temp 0) (.clo "DayFromYear" []) [(.ref (.var (.name "y")))]), (.return_ (.binary .mul (.number (86400000.0 : Float)) (.ref (.var (.temp 0)))))])
}

def corpusFunc_2821 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TimeString",
  params := [{ name := "tv", ty := corpusType_341, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.call (.temp 0) (.clo "HourFromTime" []) [(.ref (.var (.name "tv")))]), (.call (.temp 1) (.clo "ToZeroPaddedDecimalString" []) [(.convert .toMath (.ref (.var (.temp 0)))), (.math { num := 2, den := 1 })]), (.let_ "hour" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MinFromTime" []) [(.ref (.var (.name "tv")))]), (.call (.temp 3) (.clo "ToZeroPaddedDecimalString" []) [(.convert .toMath (.ref (.var (.temp 2)))), (.math { num := 2, den := 1 })]), (.let_ "minute" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "SecFromTime" []) [(.ref (.var (.name "tv")))]), (.call (.temp 5) (.clo "ToZeroPaddedDecimalString" []) [(.convert .toMath (.ref (.var (.temp 4)))), (.math { num := 2, den := 1 })]), (.let_ "second" (.ref (.var (.temp 5)))), (.return_ (.variadic .concat [(.ref (.var (.name "hour"))), (.str ":"), (.ref (.var (.name "minute"))), (.str ":"), (.ref (.var (.name "second"))), (.codeUnit 32), (.str "GMT")]))])
}

def corpusFunc_2822 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TimeWithinDay",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_860,
  body := (.seq [(.return_ (.convert .toNumber (.binary .mod (.convert .toMath (.ref (.var (.name "t")))) (.convert .toMath (.number (86400000.0 : Float))))))])
}

def corpusFunc_2823 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TimeZoneString",
  params := [{ name := "tv", ty := corpusType_342, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.call (.temp 0) (.clo "SystemTimeZoneIdentifier" []) []), (.let_ "systemTimeZoneIdentifier" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsTimeZoneOffsetString" []) [(.ref (.var (.name "systemTimeZoneIdentifier")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "ParseTimeZoneOffsetString" []) [(.ref (.var (.name "systemTimeZoneIdentifier")))]), (.let_ "offsetNs" (.ref (.var (.temp 2))))]) (.seq [(.call (.temp 3) (.clo "GetNamedTimeZoneOffsetNanoseconds" []) [(.ref (.var (.name "systemTimeZoneIdentifier"))), (.convert .toBigInt (.binary .mul (.convert .toMath (.ref (.var (.name "tv")))) (.binary .pow (.math { num := 10, den := 1 }) (.math { num := 6, den := 1 }))))]), (.let_ "offsetNs" (.ref (.var (.temp 3))))]) false), (.assign (.var (.temp 4)) (.binary .div (.ref (.var (.name "offsetNs"))) (.binary .pow (.math { num := 10, den := 1 }) (.math { num := 6, den := 1 })))), (.if_ (.binary .lt (.ref (.var (.temp 4))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 4)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 4))))))) (.assign (.var (.temp 4)) (.unary .floor (.ref (.var (.temp 4))))) false), (.let_ "offset" (.convert .toNumber (.ref (.var (.temp 4))))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "offset"))) (.number (0.0 : Float))) (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "offset"))))) (.seq [(.let_ "offsetSign" (.str "+")), (.let_ "absOffset" (.ref (.var (.name "offset"))))]) (.seq [(.let_ "offsetSign" (.str "-")), (.let_ "absOffset" (.unary .neg (.ref (.var (.name "offset")))))]) false), (.call (.temp 5) (.clo "MinFromTime" []) [(.ref (.var (.name "absOffset")))]), (.call (.temp 6) (.clo "ToZeroPaddedDecimalString" []) [(.convert .toMath (.ref (.var (.temp 5)))), (.math { num := 2, den := 1 })]), (.let_ "offsetMin" (.ref (.var (.temp 6)))), (.call (.temp 7) (.clo "HourFromTime" []) [(.ref (.var (.name "absOffset")))]), (.call (.temp 8) (.clo "ToZeroPaddedDecimalString" []) [(.convert .toMath (.ref (.var (.temp 7)))), (.math { num := 2, den := 1 })]), (.let_ "offsetHour" (.ref (.var (.temp 8)))), (.expr (.yet "Let _tzName_ be an implementation-defined string that is either the empty String or the string-concatenation of the code unit 0x0020 (SPACE), the code unit 0x0028 (LEFT PARENTHESIS), an implementation-defined timezone name, and the code unit 0x0029 (RIGHT PARENTHESIS).")), (.return_ (.variadic .concat [(.ref (.var (.name "offsetSign"))), (.ref (.var (.name "offsetHour"))), (.ref (.var (.name "offsetMin"))), (.ref (.var (.name "tzName")))]))])
}

def corpusFunc_2824 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToBigInt",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_165,
  body := (.seq [(.call (.temp 0) (.clo "ToPrimitive" []) [(.ref (.var (.name "argument"))), (.enum "number")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "prim" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "prim")))) (.ref (.var (.global "Undefined")))) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "prim")))) (.ref (.var (.global "Null")))) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "prim")))) (.ref (.var (.global "Boolean")))) (.seq [(.if_ (.ref (.var (.name "prim"))) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bigint 1)]), (.return_ (.ref (.var (.temp 5))))]) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.bigint 0)]), (.return_ (.ref (.var (.temp 6))))]) false)]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "prim")))) (.ref (.var (.global "BigInt")))) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.name "prim")))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "prim")))) (.ref (.var (.global "Number")))) (.seq [(.call (.temp 8) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 9) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "prim")))) (.ref (.var (.global "String")))) (.seq [(.call (.temp 10) (.clo "StringToBigInt" []) [(.ref (.var (.name "prim")))]), (.let_ "n" (.ref (.var (.temp 10)))), (.if_ (.binary .eq (.ref (.var (.name "n"))) .undef) (.seq [(.call (.temp 11) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 12) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 11)))]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.call (.temp 13) (.clo "NormalCompletion" []) [(.ref (.var (.name "n")))]), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "prim")))) (.ref (.var (.global "Symbol")))) (.seq [(.call (.temp 14) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 15) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 14)))]), (.return_ (.ref (.var (.temp 15))))]) (.seq []) false), (.assert (.bool false))])
}

def corpusFunc_2825 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToBigInt64",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_165,
  body := (.seq [(.call (.temp 0) (.clo "ToBigInt" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "n" (.ref (.var (.temp 0)))), (.let_ "int64bit" (.binary .mod (.convert .toMath (.ref (.var (.name "n")))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 64, den := 1 })))), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "int64bit"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 63, den := 1 })))) (.seq [(.assign (.var (.temp 1)) (.convert .toBigInt (.binary .sub (.ref (.var (.name "int64bit"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 64, den := 1 }))))), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.assign (.var (.temp 3)) (.convert .toBigInt (.ref (.var (.name "int64bit"))))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2826 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToBigUint64",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_165,
  body := (.seq [(.call (.temp 0) (.clo "ToBigInt" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "n" (.ref (.var (.temp 0)))), (.let_ "int64bit" (.binary .mod (.convert .toMath (.ref (.var (.name "n")))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 64, den := 1 })))), (.assign (.var (.temp 1)) (.convert .toBigInt (.ref (.var (.name "int64bit"))))), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2827 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToBoolean",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Undefined")))) (.return_ (.bool false)) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Null")))) (.return_ (.bool false)) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Boolean")))) (.return_ (.ref (.var (.name "argument")))) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "BigInt")))) (.seq [(.if_ (.binary .eq (.ref (.var (.name "argument"))) (.bigint 0)) (.return_ (.bool false)) (.return_ (.bool true)) false)]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Number")))) (.seq [(.if_ (.binary .or (.binary .or (.binary .eq (.ref (.var (.name "argument"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "argument"))) (.number (-0.0 : Float)))) (.binary .eq (.ref (.var (.name "argument"))) (.number ((0.0 / 0.0) : Float)))) (.return_ (.bool false)) (.return_ (.bool true)) false)]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "String")))) (.seq [(.if_ (.binary .eq (.ref (.var (.name "argument"))) (.str "")) (.return_ (.bool false)) (.return_ (.bool true)) false)]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Symbol")))) (.return_ (.bool true)) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Object")))) (.return_ (.bool true)) (.seq []) false)])
}

def corpusFunc_2828 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToDateString",
  params := [{ name := "tv", ty := corpusType_607, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "tv"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.return_ (.str "Invalid Date"))]) (.seq []) false), (.call (.temp 0) (.clo "LocalTime" []) [(.ref (.var (.name "tv")))]), (.let_ "t" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "DateString" []) [(.ref (.var (.name "t")))]), (.call (.temp 2) (.clo "TimeString" []) [(.ref (.var (.name "t")))]), (.call (.temp 3) (.clo "TimeZoneString" []) [(.ref (.var (.name "tv")))]), (.return_ (.variadic .concat [(.ref (.var (.temp 1))), (.codeUnit 32), (.ref (.var (.temp 2))), (.ref (.var (.temp 3)))]))])
}

def corpusFunc_2829 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToIndex",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_424,
  body := (.seq [(.call (.temp 0) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "integer" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.binary .lt (.ref (.var (.name "integer"))) (.math { num := 0, den := 1 })) (.binary .lt (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 53, den := 1 })) (.math { num := 1, den := 1 })) (.ref (.var (.name "integer"))))) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "integer"))) corpusType_4) (.return_ (.ref (.var (.name "integer")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "integer")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2830 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToInt16",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_861,
  body := (.seq [(.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "number" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "number"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "number"))) corpusType_364))) (.typeCheck (.ref (.var (.name "number"))) corpusType_365))) (.binary .or (.binary .eq (.ref (.var (.name "number"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "number"))) (.number (-0.0 : Float))))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assign (.var (.temp 2)) (.convert .toMath (.ref (.var (.name "number"))))), (.if_ (.binary .lt (.ref (.var (.temp 2))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 2)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 2))))))) (.assign (.var (.temp 2)) (.unary .floor (.ref (.var (.temp 2))))) false), (.let_ "int" (.ref (.var (.temp 2)))), (.let_ "int16bit" (.binary .mod (.ref (.var (.name "int"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 16, den := 1 })))), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "int16bit"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 15, den := 1 })))) (.seq [(.assign (.var (.temp 3)) (.convert .toNumber (.binary .sub (.ref (.var (.name "int16bit"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 16, den := 1 }))))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.assign (.var (.temp 5)) (.convert .toNumber (.ref (.var (.name "int16bit"))))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2831 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToInt32",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_861,
  body := (.seq [(.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "number" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "number"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "number"))) corpusType_364))) (.typeCheck (.ref (.var (.name "number"))) corpusType_365))) (.binary .or (.binary .eq (.ref (.var (.name "number"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "number"))) (.number (-0.0 : Float))))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assign (.var (.temp 2)) (.convert .toMath (.ref (.var (.name "number"))))), (.if_ (.binary .lt (.ref (.var (.temp 2))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 2)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 2))))))) (.assign (.var (.temp 2)) (.unary .floor (.ref (.var (.temp 2))))) false), (.let_ "int" (.ref (.var (.temp 2)))), (.let_ "int32bit" (.binary .mod (.ref (.var (.name "int"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 32, den := 1 })))), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "int32bit"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 31, den := 1 })))) (.seq [(.assign (.var (.temp 3)) (.convert .toNumber (.binary .sub (.ref (.var (.name "int32bit"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 32, den := 1 }))))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.assign (.var (.temp 5)) (.convert .toNumber (.ref (.var (.name "int32bit"))))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2832 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToInt8",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_861,
  body := (.seq [(.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "number" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "number"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "number"))) corpusType_364))) (.typeCheck (.ref (.var (.name "number"))) corpusType_365))) (.binary .or (.binary .eq (.ref (.var (.name "number"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "number"))) (.number (-0.0 : Float))))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assign (.var (.temp 2)) (.convert .toMath (.ref (.var (.name "number"))))), (.if_ (.binary .lt (.ref (.var (.temp 2))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 2)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 2))))))) (.assign (.var (.temp 2)) (.unary .floor (.ref (.var (.temp 2))))) false), (.let_ "int" (.ref (.var (.temp 2)))), (.let_ "int8bit" (.binary .mod (.ref (.var (.name "int"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 8, den := 1 })))), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "int8bit"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 7, den := 1 })))) (.seq [(.assign (.var (.temp 3)) (.convert .toNumber (.binary .sub (.ref (.var (.name "int8bit"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 8, den := 1 }))))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.assign (.var (.temp 5)) (.convert .toNumber (.ref (.var (.name "int8bit"))))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2833 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToIntegerOrInfinity",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_862,
  body := (.seq [(.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "number" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.binary .or (.binary .eq (.ref (.var (.name "number"))) (.number ((0.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "number"))) (.number (0.0 : Float)))) (.binary .eq (.ref (.var (.name "number"))) (.number (-0.0 : Float)))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.math { num := 0, den := 1 })]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "number"))) (.number ((1.0 / 0.0) : Float))) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.infinity true)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "number"))) (.number ((-1.0 / 0.0) : Float))) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.infinity false)]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.assign (.var (.temp 4)) (.convert .toMath (.ref (.var (.name "number"))))), (.if_ (.binary .lt (.ref (.var (.temp 4))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 4)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 4))))))) (.assign (.var (.temp 4)) (.unary .floor (.ref (.var (.temp 4))))) false), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2834 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToLength",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_863,
  body := (.seq [(.call (.temp 0) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "len" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "len"))))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assign (.var (.temp 2)) (.convert .toNumber (.variadic .min [(.ref (.var (.name "len"))), (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 53, den := 1 })) (.math { num := 1, den := 1 }))]))), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2835 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToNumber",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_856,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "argument"))) corpusType_42) (.seq [(.if_ (.typeCheck (.ref (.var (.name "argument"))) corpusType_4) (.return_ (.ref (.var (.name "argument")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "argument")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .or (.typeCheck (.ref (.var (.name "argument"))) corpusType_211) (.typeCheck (.ref (.var (.name "argument"))) corpusType_41)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "argument"))) .undef) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.number ((0.0 / 0.0) : Float))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "argument"))) .null) (.binary .eq (.ref (.var (.name "argument"))) (.bool false))) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "argument"))) (.bool true)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.number (1.0 : Float))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "argument"))) corpusType_21) (.seq [(.call (.temp 6) (.clo "StringToNumber" []) [(.ref (.var (.name "argument")))]), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_4) (.return_ (.ref (.var (.temp 6)))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "argument"))) corpusType_0)), (.call (.temp 8) (.clo "ToPrimitive" []) [(.ref (.var (.name "argument"))), (.enum "number")]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "primValue" (.ref (.var (.temp 8)))), (.assert (.unary .not (.typeCheck (.ref (.var (.name "primValue"))) corpusType_0))), (.call (.temp 9) (.clo "ToNumber" []) [(.ref (.var (.name "primValue")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.return_ (.ref (.var (.temp 9)))) false)])
}

def corpusFunc_2836 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToNumeric",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_157,
  body := (.seq [(.call (.temp 0) (.clo "ToPrimitive" []) [(.ref (.var (.name "value"))), (.enum "number")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "primValue" (.ref (.var (.temp 0)))), (.if_ (.typeCheck (.ref (.var (.name "primValue"))) corpusType_41) (.seq [(.if_ (.typeCheck (.ref (.var (.name "primValue"))) corpusType_4) (.return_ (.ref (.var (.name "primValue")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "primValue")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "ToNumber" []) [(.ref (.var (.name "primValue")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2837 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToObject",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.let_ "intrinsics" (.ref (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")))), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Undefined")))) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Null")))) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Boolean")))) (.seq [(.call (.temp 4) (.clo "__NEW_OBJ__" []) []), (.assign (.field (.var (.temp 4)) (.str "Prototype")) (.ref (.field (.var (.name "intrinsics")) (.str "%Boolean.prototype%")))), (.assign (.field (.var (.temp 4)) (.str "BooleanData")) (.ref (.var (.name "argument")))), (.assign (.field (.var (.temp 4)) (.str "Extensible")) (.bool true)), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Number")))) (.seq [(.call (.temp 6) (.clo "__NEW_OBJ__" []) []), (.assign (.field (.var (.temp 6)) (.str "Prototype")) (.ref (.field (.var (.name "intrinsics")) (.str "%Number.prototype%")))), (.assign (.field (.var (.temp 6)) (.str "NumberData")) (.ref (.var (.name "argument")))), (.assign (.field (.var (.temp 6)) (.str "Extensible")) (.bool true)), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "String")))) (.seq [(.call (.temp 8) (.clo "__NEW_OBJ__" []) []), (.assign (.field (.var (.temp 8)) (.str "GetOwnProperty")) (.clo "Record[StringExoticObject].GetOwnProperty" [])), (.assign (.field (.var (.temp 8)) (.str "DefineOwnProperty")) (.clo "Record[StringExoticObject].DefineOwnProperty" [])), (.assign (.field (.var (.temp 8)) (.str "OwnPropertyKeys")) (.clo "Record[StringExoticObject].OwnPropertyKeys" [])), (.assign (.field (.var (.temp 8)) (.str "Prototype")) (.ref (.field (.var (.name "intrinsics")) (.str "%String.prototype%")))), (.assign (.field (.var (.temp 8)) (.str "StringData")) (.ref (.var (.name "argument")))), (.assign (.field (.var (.temp 8)) (.str "Extensible")) (.bool true)), (.assign (.field (.field (.var (.temp 8)) (.str "__MAP__")) (.str "length")) (.record "PropertyDescriptor" [("Value", (.convert .toNumber (.sizeOf (.ref (.var (.name "argument")))))), ("Writable", (.bool false)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Symbol")))) (.seq [(.call (.temp 10) (.clo "__NEW_OBJ__" []) []), (.assign (.field (.var (.temp 10)) (.str "Prototype")) (.ref (.field (.var (.name "intrinsics")) (.str "%Symbol.prototype%")))), (.assign (.field (.var (.temp 10)) (.str "SymbolData")) (.ref (.var (.name "argument")))), (.assign (.field (.var (.temp 10)) (.str "Extensible")) (.bool true)), (.call (.temp 11) (.clo "NormalCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "BigInt")))) (.seq [(.call (.temp 12) (.clo "__NEW_OBJ__" []) []), (.assign (.field (.var (.temp 12)) (.str "Prototype")) (.ref (.field (.var (.name "intrinsics")) (.str "%BigInt.prototype%")))), (.assign (.field (.var (.temp 12)) (.str "BigIntData")) (.ref (.var (.name "argument")))), (.assign (.field (.var (.temp 12)) (.str "Extensible")) (.bool true)), (.call (.temp 13) (.clo "NormalCompletion" []) [(.ref (.var (.temp 12)))]), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Object")))) (.seq [(.call (.temp 14) (.clo "NormalCompletion" []) [(.ref (.var (.name "argument")))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false)])
}

def corpusFunc_2838 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToPrimitive",
  params := [{ name := "input", ty := corpusType_11, optional := false }, { name := "preferredType", ty := corpusType_691, optional := true }],
  retTy := corpusType_3,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "input"))) corpusType_0) (.seq [(.call (.temp 0) (.clo "GetMethod" []) [(.ref (.var (.name "input"))), (.ref (.field (.var (.global "SYMBOL")) (.str "toPrimitive")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exoticToPrim" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "exoticToPrim"))) .undef)) (.seq [(.if_ (.unary .not (.exists (.var (.name "preferredType")))) (.seq [(.let_ "hint" (.str "default"))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "preferredType"))) (.enum "string")) (.seq [(.let_ "hint" (.str "string"))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "preferredType"))) (.enum "number"))), (.let_ "hint" (.str "number"))]) false)]) false), (.call (.temp 1) (.clo "Call" []) [(.ref (.var (.name "exoticToPrim"))), (.ref (.var (.name "input"))), (.list [(.ref (.var (.name "hint")))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "result"))) corpusType_0)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.unary .not (.exists (.var (.name "preferredType")))) (.seq [(.assign (.var (.name "preferredType")) (.enum "number"))]) (.seq []) false), (.call (.temp 5) (.clo "OrdinaryToPrimitive" []) [(.ref (.var (.name "input"))), (.ref (.var (.name "preferredType")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "input"))) corpusType_4) (.return_ (.ref (.var (.name "input")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "input")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2839 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToPropertyDescriptor",
  params := [{ name := "Obj", ty := corpusType_11, optional := false }],
  retTy := corpusType_864,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "Obj"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "desc" (.record "PropertyDescriptor" [])), (.call (.temp 2) (.clo "HasProperty" []) [(.ref (.var (.name "Obj"))), (.str "enumerable")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "hasEnumerable" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "hasEnumerable"))) (.bool true)) (.seq [(.call (.temp 3) (.clo "Get" []) [(.ref (.var (.name "Obj"))), (.str "enumerable")]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.call (.temp 4) (.clo "ToBoolean" []) [(.ref (.var (.temp 3)))]), (.let_ "enumerable" (.ref (.var (.temp 4)))), (.assign (.field (.var (.name "desc")) (.str "Enumerable")) (.ref (.var (.name "enumerable"))))]) (.seq []) false), (.call (.temp 5) (.clo "HasProperty" []) [(.ref (.var (.name "Obj"))), (.str "configurable")]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "hasConfigurable" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.ref (.var (.name "hasConfigurable"))) (.bool true)) (.seq [(.call (.temp 6) (.clo "Get" []) [(.ref (.var (.name "Obj"))), (.str "configurable")]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.call (.temp 7) (.clo "ToBoolean" []) [(.ref (.var (.temp 6)))]), (.let_ "configurable" (.ref (.var (.temp 7)))), (.assign (.field (.var (.name "desc")) (.str "Configurable")) (.ref (.var (.name "configurable"))))]) (.seq []) false), (.call (.temp 8) (.clo "HasProperty" []) [(.ref (.var (.name "Obj"))), (.str "value")]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "hasValue" (.ref (.var (.temp 8)))), (.if_ (.binary .eq (.ref (.var (.name "hasValue"))) (.bool true)) (.seq [(.call (.temp 9) (.clo "Get" []) [(.ref (.var (.name "Obj"))), (.str "value")]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 9)))), (.assign (.field (.var (.name "desc")) (.str "Value")) (.ref (.var (.name "value"))))]) (.seq []) false), (.call (.temp 10) (.clo "HasProperty" []) [(.ref (.var (.name "Obj"))), (.str "writable")]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.let_ "hasWritable" (.ref (.var (.temp 10)))), (.if_ (.binary .eq (.ref (.var (.name "hasWritable"))) (.bool true)) (.seq [(.call (.temp 11) (.clo "Get" []) [(.ref (.var (.name "Obj"))), (.str "writable")]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.call (.temp 12) (.clo "ToBoolean" []) [(.ref (.var (.temp 11)))]), (.let_ "writable" (.ref (.var (.temp 12)))), (.assign (.field (.var (.name "desc")) (.str "Writable")) (.ref (.var (.name "writable"))))]) (.seq []) false), (.call (.temp 13) (.clo "HasProperty" []) [(.ref (.var (.name "Obj"))), (.str "get")]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))) false), (.let_ "hasGet" (.ref (.var (.temp 13)))), (.if_ (.binary .eq (.ref (.var (.name "hasGet"))) (.bool true)) (.seq [(.call (.temp 14) (.clo "Get" []) [(.ref (.var (.name "Obj"))), (.str "get")]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 14))) corpusType_5) (.return_ (.ref (.var (.temp 14)))) (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value")))) false), (.let_ "getter" (.ref (.var (.temp 14)))), (.call (.temp 15) (.clo "IsCallable" []) [(.ref (.var (.name "getter")))]), (.if_ (.binary .and (.binary .eq (.ref (.var (.temp 15))) (.bool false)) (.unary .not (.binary .eq (.ref (.var (.name "getter"))) .undef))) (.seq [(.call (.temp 16) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 17) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 16)))]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false), (.assign (.field (.var (.name "desc")) (.str "Get")) (.ref (.var (.name "getter"))))]) (.seq []) false), (.call (.temp 18) (.clo "HasProperty" []) [(.ref (.var (.name "Obj"))), (.str "set")]), (.assert (.typeCheck (.ref (.var (.temp 18))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 18))) corpusType_5) (.return_ (.ref (.var (.temp 18)))) (.assign (.var (.temp 18)) (.ref (.field (.var (.temp 18)) (.str "Value")))) false), (.let_ "hasSet" (.ref (.var (.temp 18)))), (.if_ (.binary .eq (.ref (.var (.name "hasSet"))) (.bool true)) (.seq [(.call (.temp 19) (.clo "Get" []) [(.ref (.var (.name "Obj"))), (.str "set")]), (.assert (.typeCheck (.ref (.var (.temp 19))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 19))) corpusType_5) (.return_ (.ref (.var (.temp 19)))) (.assign (.var (.temp 19)) (.ref (.field (.var (.temp 19)) (.str "Value")))) false), (.let_ "setter" (.ref (.var (.temp 19)))), (.call (.temp 20) (.clo "IsCallable" []) [(.ref (.var (.name "setter")))]), (.if_ (.binary .and (.binary .eq (.ref (.var (.temp 20))) (.bool false)) (.unary .not (.binary .eq (.ref (.var (.name "setter"))) .undef))) (.seq [(.call (.temp 21) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 22) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 21)))]), (.return_ (.ref (.var (.temp 22))))]) (.seq []) false), (.assign (.field (.var (.name "desc")) (.str "Set")) (.ref (.var (.name "setter"))))]) (.seq []) false), (.if_ (.binary .or (.exists (.field (.var (.name "desc")) (.str "Get"))) (.exists (.field (.var (.name "desc")) (.str "Set")))) (.seq [(.if_ (.binary .or (.exists (.field (.var (.name "desc")) (.str "Value"))) (.exists (.field (.var (.name "desc")) (.str "Writable")))) (.seq [(.call (.temp 23) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 24) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 23)))]), (.return_ (.ref (.var (.temp 24))))]) (.seq []) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "desc"))) corpusType_4) (.return_ (.ref (.var (.name "desc")))) (.seq []) false), (.call (.temp 25) (.clo "NormalCompletion" []) [(.ref (.var (.name "desc")))]), (.return_ (.ref (.var (.temp 25))))])
}

def corpusFunc_2840 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToPropertyKey",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_865,
  body := (.seq [(.call (.temp 0) (.clo "ToPrimitive" []) [(.ref (.var (.name "argument"))), (.enum "string")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "key" (.ref (.var (.temp 0)))), (.if_ (.typeCheck (.ref (.var (.name "key"))) corpusType_211) (.seq [(.if_ (.typeCheck (.ref (.var (.name "key"))) corpusType_4) (.return_ (.ref (.var (.name "key")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "key")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "ToString" []) [(.ref (.var (.name "key")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2841 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToString",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_353,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "argument"))) corpusType_21) (.seq [(.if_ (.typeCheck (.ref (.var (.name "argument"))) corpusType_4) (.return_ (.ref (.var (.name "argument")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "argument")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "argument"))) corpusType_211) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "argument"))) .undef) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.str "undefined")]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "argument"))) .null) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.str "null")]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "argument"))) (.bool true)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.str "true")]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "argument"))) (.bool false)) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.str "false")]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "argument"))) corpusType_42) (.seq [(.call (.temp 7) (.clo "Number::toString" []) [(.ref (.var (.name "argument"))), (.math { num := 10, den := 1 })]), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_4) (.return_ (.ref (.var (.temp 7)))) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "argument"))) corpusType_41) (.seq [(.call (.temp 9) (.clo "BigInt::toString" []) [(.ref (.var (.name "argument"))), (.math { num := 10, den := 1 })]), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_4) (.return_ (.ref (.var (.temp 9)))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "argument"))) corpusType_0)), (.call (.temp 11) (.clo "ToPrimitive" []) [(.ref (.var (.name "argument"))), (.enum "string")]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.let_ "primValue" (.ref (.var (.temp 11)))), (.assert (.unary .not (.typeCheck (.ref (.var (.name "primValue"))) corpusType_0))), (.call (.temp 12) (.clo "ToString" []) [(.ref (.var (.name "primValue")))]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.return_ (.ref (.var (.temp 12)))) false)])
}

def corpusFunc_2842 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToUint16",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_861,
  body := (.seq [(.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "number" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "number"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "number"))) corpusType_364))) (.typeCheck (.ref (.var (.name "number"))) corpusType_365))) (.binary .or (.binary .eq (.ref (.var (.name "number"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "number"))) (.number (-0.0 : Float))))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assign (.var (.temp 2)) (.convert .toMath (.ref (.var (.name "number"))))), (.if_ (.binary .lt (.ref (.var (.temp 2))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 2)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 2))))))) (.assign (.var (.temp 2)) (.unary .floor (.ref (.var (.temp 2))))) false), (.let_ "int" (.ref (.var (.temp 2)))), (.let_ "int16bit" (.binary .mod (.ref (.var (.name "int"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 16, den := 1 })))), (.assign (.var (.temp 3)) (.convert .toNumber (.ref (.var (.name "int16bit"))))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2843 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToUint32",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_861,
  body := (.seq [(.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "number" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "number"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "number"))) corpusType_364))) (.typeCheck (.ref (.var (.name "number"))) corpusType_365))) (.binary .or (.binary .eq (.ref (.var (.name "number"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "number"))) (.number (-0.0 : Float))))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assign (.var (.temp 2)) (.convert .toMath (.ref (.var (.name "number"))))), (.if_ (.binary .lt (.ref (.var (.temp 2))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 2)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 2))))))) (.assign (.var (.temp 2)) (.unary .floor (.ref (.var (.temp 2))))) false), (.let_ "int" (.ref (.var (.temp 2)))), (.let_ "int32bit" (.binary .mod (.ref (.var (.name "int"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 32, den := 1 })))), (.assign (.var (.temp 3)) (.convert .toNumber (.ref (.var (.name "int32bit"))))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2844 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToUint8",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_861,
  body := (.seq [(.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "number" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "number"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "number"))) corpusType_364))) (.typeCheck (.ref (.var (.name "number"))) corpusType_365))) (.binary .or (.binary .eq (.ref (.var (.name "number"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "number"))) (.number (-0.0 : Float))))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assign (.var (.temp 2)) (.convert .toMath (.ref (.var (.name "number"))))), (.if_ (.binary .lt (.ref (.var (.temp 2))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 2)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 2))))))) (.assign (.var (.temp 2)) (.unary .floor (.ref (.var (.temp 2))))) false), (.let_ "int" (.ref (.var (.temp 2)))), (.let_ "int8bit" (.binary .mod (.ref (.var (.name "int"))) (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 8, den := 1 })))), (.assign (.var (.temp 3)) (.convert .toNumber (.ref (.var (.name "int8bit"))))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2845 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToUint8Clamp",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_861,
  body := (.seq [(.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "number" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "number"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.expr (.yet "Let _mv_ be the extended mathematical value of _number_.")), (.call (.temp 2) (.clo "__CLAMP__" []) [(.ref (.var (.name "mv"))), (.math { num := 0, den := 1 }), (.math { num := 255, den := 1 })]), (.let_ "clamped" (.ref (.var (.temp 2)))), (.let_ "f" (.unary .floor (.ref (.var (.name "clamped"))))), (.if_ (.binary .lt (.ref (.var (.name "clamped"))) (.binary .add (.ref (.var (.name "f"))) (.math { num := 5, den := 10 }))) (.seq [(.assign (.var (.temp 3)) (.convert .toNumber (.ref (.var (.name "f"))))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.binary .lt (.binary .add (.ref (.var (.name "f"))) (.math { num := 5, den := 10 })) (.ref (.var (.name "clamped")))) (.seq [(.assign (.var (.temp 5)) (.convert .toNumber (.binary .add (.ref (.var (.name "f"))) (.math { num := 1, den := 1 })))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.if_ (.binary .eq (.binary .mod (.ref (.var (.name "f"))) (.math { num := 2, den := 1 })) (.math { num := 0, den := 1 })) (.seq [(.assign (.var (.temp 7)) (.convert .toNumber (.ref (.var (.name "f"))))), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_4) (.return_ (.ref (.var (.temp 7)))) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.assign (.var (.temp 9)) (.convert .toNumber (.binary .add (.ref (.var (.name "f"))) (.math { num := 1, den := 1 })))), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_4) (.return_ (.ref (.var (.temp 9)))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_2846 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ToZeroPaddedDecimalString",
  params := [{ name := "n", ty := corpusType_22, optional := false }, { name := "minLength", ty := corpusType_22, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.expr (.yet "Let _S_ be the String representation of _n_, formatted as a decimal number.")), (.call (.temp 0) (.clo "StringPad" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "minLength"))), (.str "0"), (.enum "start")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2847 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TriggerPromiseReactions",
  params := [{ name := "reactions", ty := corpusType_866, optional := false }, { name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assign (.var (.temp 1)) (.ref (.var (.name "reactions")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "reaction" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.call (.temp 2) (.clo "NewPromiseReactionJob" []) [(.ref (.var (.name "reaction"))), (.ref (.var (.name "argument")))]), (.let_ "job" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "HostEnqueuePromiseJob" []) [(.ref (.field (.var (.name "job")) (.str "Job"))), (.ref (.field (.var (.name "job")) (.str "Realm")))]), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "unused"))])
}

def corpusFunc_2848 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TrimString",
  params := [{ name := "string", ty := corpusType_11, optional := false }, { name := "where", ty := corpusType_867, optional := false }],
  retTy := corpusType_353,
  body := (.seq [(.call (.temp 0) (.clo "RequireObjectCoercible" []) [(.ref (.var (.name "string")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "ToString" []) [(.ref (.var (.name "string")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "S" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "where"))) (.enum "start")) (.seq [(.let_ "T" (.trim (.ref (.var (.name "S"))) true))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "where"))) (.enum "end")) (.seq [(.let_ "T" (.trim (.ref (.var (.name "S"))) false))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "where"))) (.enum "start+end"))), (.let_ "T" (.trim (.trim (.ref (.var (.name "S"))) true) false))]) false)]) false), (.if_ (.typeCheck (.ref (.var (.name "T"))) corpusType_4) (.return_ (.ref (.var (.name "T")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "T")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2849 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_868, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.let_ "hasDuplicates" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasDuplicates"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2850 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_868, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2851 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_868, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2852 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_868, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "B" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "B"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "B")) (.str "Type"))) (.enum "throw"))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CatchClauseEvaluation" [(.ref (.field (.var (.name "B")) (.str "Value")))]), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "C" (.ref (.var (.temp 3))))]) (.seq [(.let_ "C" (.ref (.var (.name "B"))))]) false), (.call (.temp 4) (.clo "UpdateEmpty" []) [(.ref (.var (.name "C"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_2853 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_868, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2854 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_868, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2855 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_868, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2856 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_869, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.let_ "hasDuplicates" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasDuplicates"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2857 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_869, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2858 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_869, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2859 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_869, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "B" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "F" (.ref (.var (.temp 3)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "F"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "F")) (.str "Type"))) (.enum "normal"))) (.seq [(.assign (.var (.name "F")) (.ref (.var (.name "B"))))]) (.seq []) false), (.call (.temp 4) (.clo "UpdateEmpty" []) [(.ref (.var (.name "F"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_2860 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_869, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2861 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_869, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2862 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_869, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2863 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[2,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_870, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2864 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[2,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_870, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2865 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[2,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_870, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2866 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_870, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "B" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "B"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "B")) (.str "Type"))) (.enum "throw"))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CatchClauseEvaluation" [(.ref (.field (.var (.name "B")) (.str "Value")))]), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "C" (.ref (.var (.temp 3))))]) (.seq [(.let_ "C" (.ref (.var (.name "B"))))]) false), (.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Evaluation" []), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.let_ "F" (.ref (.var (.temp 5)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "F"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "F")) (.str "Type"))) (.enum "normal"))) (.seq [(.assign (.var (.name "F")) (.ref (.var (.name "C"))))]) (.seq []) false), (.call (.temp 6) (.clo "UpdateEmpty" []) [(.ref (.var (.name "F"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)])
}

def corpusFunc_2867 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_870, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2868 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[2,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_870, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.let_ "names3" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2"))), (.ref (.var (.name "names3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2869 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TryStatement[2,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_870, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations3" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2"))), (.ref (.var (.name "declarations3")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2870 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TypedArrayByteLength",
  params := [{ name := "taRecord", ty := corpusType_575, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.call (.temp 0) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool false))), (.let_ "O" (.ref (.field (.var (.name "taRecord")) (.str "Object")))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "O")) (.str "ByteLength"))) (.enum "auto"))) (.seq [(.return_ (.ref (.field (.var (.name "O")) (.str "ByteLength"))))]) (.seq []) false), (.call (.temp 1) (.clo "TypedArrayLength" []) [(.ref (.var (.name "taRecord")))]), (.let_ "length" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "O")))]), (.let_ "elementSize" (.ref (.var (.temp 2)))), .nop, (.return_ (.binary .mul (.ref (.var (.name "length"))) (.ref (.var (.name "elementSize")))))])
}

def corpusFunc_2871 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TypedArrayCreate",
  params := [{ name := "prototype", ty := corpusType_0, optional := false }],
  retTy := corpusType_33,
  body := (.seq [(.let_ "internalSlotsList" (.list [(.str "Prototype"), (.str "Extensible"), (.str "ViewedArrayBuffer"), (.str "TypedArrayName"), (.str "ContentType"), (.str "ByteLength"), (.str "ByteOffset"), (.str "ArrayLength")])), (.call (.temp 0) (.clo "MakeBasicObject" []) [(.ref (.var (.name "internalSlotsList")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "A")) (.str "PreventExtensions")) (.clo "Record[TypedArray].PreventExtensions" [])), (.assign (.field (.var (.name "A")) (.str "GetOwnProperty")) (.clo "Record[TypedArray].GetOwnProperty" [])), (.assign (.field (.var (.name "A")) (.str "HasProperty")) (.clo "Record[TypedArray].HasProperty" [])), (.assign (.field (.var (.name "A")) (.str "DefineOwnProperty")) (.clo "Record[TypedArray].DefineOwnProperty" [])), (.assign (.field (.var (.name "A")) (.str "Get")) (.clo "Record[TypedArray].Get" [])), (.assign (.field (.var (.name "A")) (.str "Set")) (.clo "Record[TypedArray].Set" [])), (.assign (.field (.var (.name "A")) (.str "Delete")) (.clo "Record[TypedArray].Delete" [])), (.assign (.field (.var (.name "A")) (.str "OwnPropertyKeys")) (.clo "Record[TypedArray].OwnPropertyKeys" [])), (.assign (.field (.var (.name "A")) (.str "Prototype")) (.ref (.var (.name "prototype")))), (.return_ (.ref (.var (.name "A"))))])
}

def corpusFunc_2872 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TypedArrayCreateFromConstructor",
  params := [{ name := "constructor", ty := corpusType_28, optional := false }, { name := "argumentList", ty := corpusType_117, optional := false }],
  retTy := corpusType_32,
  body := (.seq [(.call (.temp 0) (.clo "Construct" []) [(.ref (.var (.name "constructor"))), (.ref (.var (.name "argumentList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "newTypedArray" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ValidateTypedArray" []) [(.ref (.var (.name "newTypedArray"))), (.enum "seq-cst")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "taRecord" (.ref (.var (.temp 1)))), (.assert (.yet "_newTypedArray_ has all the internal slots mentioned in <emu-xref href=\"#sec-properties-of-typedarray-instances\" title></emu-xref>")), (.if_ (.binary .and (.binary .eq (.sizeOf (.ref (.var (.name "argumentList")))) (.math { num := 1, den := 1 })) (.typeCheck (.ref (.field (.var (.name "argumentList")) (.math { num := 0, den := 1 }))) corpusType_42)) (.seq [(.call (.temp 2) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.clo "TypedArrayLength" []) [(.ref (.var (.name "taRecord")))]), (.let_ "length" (.ref (.var (.temp 5)))), (.if_ (.binary .lt (.ref (.var (.name "length"))) (.convert .toMath (.ref (.field (.var (.name "argumentList")) (.math { num := 0, den := 1 }))))) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "newTypedArray"))) corpusType_4) (.return_ (.ref (.var (.name "newTypedArray")))) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.ref (.var (.name "newTypedArray")))]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_2873 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TypedArrayCreateSameType",
  params := [{ name := "exemplar", ty := corpusType_33, optional := false }, { name := "length", ty := corpusType_22, optional := false }],
  retTy := corpusType_32,
  body := (.seq [(.let_ "constructorObject" (.ref (.field (.field (.var (.global "TYPED_ARRAY")) (.ref (.field (.var (.name "exemplar")) (.str "TypedArrayName")))) (.str "Intrinsic")))), (.assert (.typeCheck (.ref (.var (.name "constructorObject"))) corpusType_28)), (.let_ "constructor" (.ref (.var (.name "constructorObject")))), (.call (.temp 0) (.clo "TypedArrayCreateFromConstructor" []) [(.ref (.var (.name "constructor"))), (.list [(.convert .toNumber (.ref (.var (.name "length"))))])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 0)))), (.assert (.binary .and (.exists (.field (.var (.name "result")) (.str "TypedArrayName"))) (.exists (.field (.var (.name "result")) (.str "ContentType"))))), (.assert (.binary .eq (.ref (.field (.var (.name "result")) (.str "ContentType"))) (.ref (.field (.var (.name "exemplar")) (.str "ContentType"))))), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2874 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TypedArrayElementSize",
  params := [{ name := "O", ty := corpusType_33, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.return_ (.ref (.field (.field (.var (.global "TYPED_ARRAY")) (.ref (.field (.var (.name "O")) (.str "TypedArrayName")))) (.str "ElementSize"))))])
}

def corpusFunc_2875 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TypedArrayElementType",
  params := [{ name := "O", ty := corpusType_33, optional := false }],
  retTy := corpusType_488,
  body := (.seq [(.return_ (.ref (.field (.field (.var (.global "TYPED_ARRAY")) (.ref (.field (.var (.name "O")) (.str "TypedArrayName")))) (.str "ElementType"))))])
}

def corpusFunc_2876 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TypedArrayGetElement",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "index", ty := corpusType_42, optional := false }],
  retTy := corpusType_871,
  body := (.seq [(.call (.temp 0) (.clo "IsValidIntegerIndex" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "index")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.return_ .undef)]) (.seq []) false), (.let_ "offset" (.ref (.field (.var (.name "O")) (.str "ByteOffset")))), (.call (.temp 1) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "O")))]), (.let_ "elementSize" (.ref (.var (.temp 1)))), (.let_ "byteIndexInBuffer" (.binary .add (.binary .mul (.convert .toMath (.ref (.var (.name "index")))) (.ref (.var (.name "elementSize")))) (.ref (.var (.name "offset"))))), (.call (.temp 2) (.clo "TypedArrayElementType" []) [(.ref (.var (.name "O")))]), (.let_ "elementType" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValueFromBuffer" []) [(.ref (.field (.var (.name "O")) (.str "ViewedArrayBuffer"))), (.ref (.var (.name "byteIndexInBuffer"))), (.ref (.var (.name "elementType"))), (.bool true), (.enum "unordered")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2877 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TypedArrayLength",
  params := [{ name := "taRecord", ty := corpusType_575, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.call (.temp 0) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool false))), (.let_ "O" (.ref (.field (.var (.name "taRecord")) (.str "Object")))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "O")) (.str "ArrayLength"))) (.enum "auto"))) (.seq [(.return_ (.ref (.field (.var (.name "O")) (.str "ArrayLength"))))]) (.seq []) false), (.call (.temp 1) (.clo "IsFixedLengthArrayBuffer" []) [(.ref (.field (.var (.name "O")) (.str "ViewedArrayBuffer")))]), (.assert (.binary .eq (.ref (.var (.temp 1))) (.bool false))), (.let_ "byteOffset" (.ref (.field (.var (.name "O")) (.str "ByteOffset")))), (.call (.temp 2) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "O")))]), (.let_ "elementSize" (.ref (.var (.temp 2)))), (.let_ "byteLength" (.ref (.field (.var (.name "taRecord")) (.str "CachedBufferByteLength")))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "byteLength"))) (.enum "detached")))), (.let_ "result" (.unary .floor (.binary .div (.binary .sub (.ref (.var (.name "byteLength"))) (.ref (.var (.name "byteOffset")))) (.ref (.var (.name "elementSize")))))), (.assert (.unary .not (.binary .lt (.ref (.var (.name "result"))) (.math { num := 0, den := 1 })))), (.return_ (.ref (.var (.name "result"))))])
}

def corpusFunc_2878 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TypedArraySetElement",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "index", ty := corpusType_42, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "O")) (.str "ContentType"))) (.enum "bigint")) (.seq [(.call (.temp 0) (.clo "ToBigInt" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "numValue" (.ref (.var (.temp 0))))]) (.seq [(.call (.temp 1) (.clo "ToNumber" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "numValue" (.ref (.var (.temp 1))))]) false), (.call (.temp 2) (.clo "IsValidIntegerIndex" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "index")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.let_ "offset" (.ref (.field (.var (.name "O")) (.str "ByteOffset")))), (.call (.temp 3) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "O")))]), (.let_ "elementSize" (.ref (.var (.temp 3)))), (.let_ "byteIndexInBuffer" (.binary .add (.binary .mul (.convert .toMath (.ref (.var (.name "index")))) (.ref (.var (.name "elementSize")))) (.ref (.var (.name "offset"))))), (.call (.temp 4) (.clo "TypedArrayElementType" []) [(.ref (.var (.name "O")))]), (.let_ "elementType" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "SetValueInBuffer" []) [(.ref (.field (.var (.name "O")) (.str "ViewedArrayBuffer"))), (.ref (.var (.name "byteIndexInBuffer"))), (.ref (.var (.name "elementType"))), (.ref (.var (.name "numValue"))), (.bool true), (.enum "unordered")])]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2879 : Func :=
{
  main := false,
  kind := .absOp,
  name := "TypedArraySpeciesCreate",
  params := [{ name := "exemplar", ty := corpusType_33, optional := false }, { name := "argumentList", ty := corpusType_117, optional := false }],
  retTy := corpusType_32,
  body := (.seq [(.let_ "constructorObject" (.ref (.field (.field (.var (.global "TYPED_ARRAY")) (.ref (.field (.var (.name "exemplar")) (.str "TypedArrayName")))) (.str "Intrinsic")))), (.assert (.typeCheck (.ref (.var (.name "constructorObject"))) corpusType_28)), (.let_ "defaultConstructor" (.ref (.var (.name "constructorObject")))), (.call (.temp 0) (.clo "SpeciesConstructor" []) [(.ref (.var (.name "exemplar"))), (.ref (.var (.name "defaultConstructor")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "constructor" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "TypedArrayCreateFromConstructor" []) [(.ref (.var (.name "constructor"))), (.ref (.var (.name "argumentList")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "ContentType"))) (.ref (.field (.var (.name "exemplar")) (.str "ContentType"))))) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2880 : Func :=
{
  main := false,
  kind := .absOp,
  name := "UTC",
  params := [{ name := "t", ty := corpusType_42, optional := false }],
  retTy := corpusType_859,
  body := (.seq [(.if_ (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "t"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "t"))) corpusType_364))) (.typeCheck (.ref (.var (.name "t"))) corpusType_365))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.call (.temp 0) (.clo "SystemTimeZoneIdentifier" []) []), (.let_ "systemTimeZoneIdentifier" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsTimeZoneOffsetString" []) [(.ref (.var (.name "systemTimeZoneIdentifier")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "ParseTimeZoneOffsetString" []) [(.ref (.var (.name "systemTimeZoneIdentifier")))]), (.let_ "offsetNs" (.ref (.var (.temp 2))))]) (.seq [(.call (.temp 3) (.clo "YearFromTime" []) [(.ref (.var (.name "t")))]), (.call (.temp 4) (.clo "MonthFromTime" []) [(.ref (.var (.name "t")))]), (.call (.temp 5) (.clo "DateFromTime" []) [(.ref (.var (.name "t")))]), (.call (.temp 6) (.clo "HourFromTime" []) [(.ref (.var (.name "t")))]), (.call (.temp 7) (.clo "MinFromTime" []) [(.ref (.var (.name "t")))]), (.call (.temp 8) (.clo "SecFromTime" []) [(.ref (.var (.name "t")))]), (.call (.temp 9) (.clo "msFromTime" []) [(.ref (.var (.name "t")))]), (.call (.temp 10) (.clo "GetNamedTimeZoneEpochNanoseconds" []) [(.ref (.var (.name "systemTimeZoneIdentifier"))), (.convert .toMath (.ref (.var (.temp 3)))), (.binary .add (.convert .toMath (.ref (.var (.temp 4)))) (.math { num := 1, den := 1 })), (.convert .toMath (.ref (.var (.temp 5)))), (.convert .toMath (.ref (.var (.temp 6)))), (.convert .toMath (.ref (.var (.temp 7)))), (.convert .toMath (.ref (.var (.temp 8)))), (.convert .toMath (.ref (.var (.temp 9)))), (.math { num := 0, den := 1 }), (.math { num := 0, den := 1 })]), (.let_ "possibleInstants" (.ref (.var (.temp 10)))), .nop, (.if_ (.unary .not (.binary .eq (.sizeOf (.ref (.var (.name "possibleInstants")))) (.math { num := 0, den := 1 }))) (.seq [(.let_ "disambiguatedInstant" (.ref (.field (.var (.name "possibleInstants")) (.math { num := 0, den := 1 }))))]) (.seq [.nop, (.expr (.yet "Let _possibleInstantsBefore_ be GetNamedTimeZoneEpochNanoseconds(_systemTimeZoneIdentifier_, ℝ(YearFromTime(_tBefore_)), ℝ(MonthFromTime(_tBefore_)) + 1, ℝ(DateFromTime(_tBefore_)), ℝ(HourFromTime(_tBefore_)), ℝ(MinFromTime(_tBefore_)), ℝ(SecFromTime(_tBefore_)), ℝ(msFromTime(_tBefore_)), 0, 0), where _tBefore_ is the largest integral Number < _t_ for which _possibleInstantsBefore_ is not empty (i.e., _tBefore_ represents the last local time before the transition).")), (.assign (.var (.temp 11)) (.ref (.var (.name "possibleInstantsBefore")))), (.let_ "disambiguatedInstant" (.ref (.field (.var (.temp 11)) (.binary .sub (.sizeOf (.ref (.var (.temp 11)))) (.math { num := 1, den := 1 })))))]) false), (.call (.temp 12) (.clo "GetNamedTimeZoneOffsetNanoseconds" []) [(.ref (.var (.name "systemTimeZoneIdentifier"))), (.ref (.var (.name "disambiguatedInstant")))]), (.let_ "offsetNs" (.ref (.var (.temp 12))))]) false), (.assign (.var (.temp 13)) (.binary .div (.ref (.var (.name "offsetNs"))) (.binary .pow (.math { num := 10, den := 1 }) (.math { num := 6, den := 1 })))), (.if_ (.binary .lt (.ref (.var (.temp 13))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 13)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 13))))))) (.assign (.var (.temp 13)) (.unary .floor (.ref (.var (.temp 13))))) false), (.let_ "offsetMs" (.ref (.var (.temp 13)))), (.return_ (.binary .sub (.ref (.var (.name "t"))) (.convert .toNumber (.ref (.var (.name "offsetMs"))))))])
}

def corpusFunc_2881 : Func :=
{
  main := false,
  kind := .absOp,
  name := "UTF16EncodeCodePoint",
  params := [{ name := "cp", ty := corpusType_872, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.assert (.unary .not (.binary .or (.binary .lt (.ref (.var (.name "cp"))) (.math { num := 0, den := 1 })) (.binary .lt (.math { num := 1114111, den := 1 }) (.ref (.var (.name "cp"))))))), (.if_ (.unary .not (.binary .lt (.math { num := 65535, den := 1 }) (.ref (.var (.name "cp"))))) (.seq [(.expr (.yet "return the String value consisting of the code unit whose numeric value is _cp_."))]) (.seq []) false), (.let_ "cu1" (.convert .toCodeUnit (.binary .add (.unary .floor (.binary .div (.binary .sub (.ref (.var (.name "cp"))) (.math { num := 65536, den := 1 })) (.math { num := 1024, den := 1 }))) (.math { num := 55296, den := 1 })))), (.let_ "cu2" (.convert .toCodeUnit (.binary .add (.binary .mod (.binary .sub (.ref (.var (.name "cp"))) (.math { num := 65536, den := 1 })) (.math { num := 1024, den := 1 })) (.math { num := 56320, den := 1 })))), (.return_ (.variadic .concat [(.ref (.var (.name "cu1"))), (.ref (.var (.name "cu2")))]))])
}

def corpusFunc_2882 : Func :=
{
  main := false,
  kind := .absOp,
  name := "UTF16SurrogatePairToCodePoint",
  params := [{ name := "lead", ty := corpusType_765, optional := false }, { name := "trail", ty := corpusType_765, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.assert (.binary .and (.binary .and (.unary .not (.binary .lt (.ref (.var (.name "lead"))) (.math { num := 55296, den := 1 }))) (.binary .lt (.ref (.var (.name "lead"))) (.math { num := 56320, den := 1 }))) (.binary .and (.unary .not (.binary .lt (.ref (.var (.name "trail"))) (.math { num := 56320, den := 1 }))) (.binary .lt (.ref (.var (.name "trail"))) (.math { num := 57344, den := 1 }))))), (.let_ "cp" (.binary .add (.binary .add (.binary .mul (.binary .sub (.ref (.var (.name "lead"))) (.math { num := 55296, den := 1 })) (.math { num := 1024, den := 1 })) (.binary .sub (.ref (.var (.name "trail"))) (.math { num := 56320, den := 1 }))) (.math { num := 65536, den := 1 }))), (.return_ (.ref (.var (.name "cp"))))])
}

def corpusFunc_2883 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_873, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2884 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_873, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "ref" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "ref"))) corpusType_203)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "IsUnresolvableReference" []) [(.ref (.var (.name "ref")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "ref")) (.str "Strict"))) (.bool false))), (.call (.temp 3) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "IsPropertyReference" []) [(.ref (.var (.name "ref")))]), (.if_ (.binary .eq (.ref (.var (.temp 4))) (.bool true)) (.seq [(.call (.temp 5) (.clo "IsPrivateReference" []) [(.ref (.var (.name "ref")))]), (.assert (.binary .eq (.ref (.var (.temp 5))) (.bool false))), (.call (.temp 6) (.clo "IsSuperReference" []) [(.ref (.var (.name "ref")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool true)) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.call (.temp 9) (.clo "ToObject" []) [(.ref (.field (.var (.name "ref")) (.str "Base")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "baseObj" (.ref (.var (.temp 9)))), (.if_ (.unary .not (.typeCheck (.ref (.field (.var (.name "ref")) (.str "ReferencedName"))) corpusType_91)) (.seq [(.call (.temp 10) (.clo "ToPropertyKey" []) [(.ref (.field (.var (.name "ref")) (.str "ReferencedName")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.assign (.field (.var (.name "ref")) (.str "ReferencedName")) (.ref (.var (.temp 10))))]) (.seq []) false), (.call (.temp 11) (.ref (.field (.var (.name "baseObj")) (.str "Delete"))) [(.ref (.var (.name "baseObj"))), (.ref (.field (.var (.name "ref")) (.str "ReferencedName")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.let_ "deleteStatus" (.ref (.var (.temp 11)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "deleteStatus"))) (.bool false)) (.binary .eq (.ref (.field (.var (.name "ref")) (.str "Strict"))) (.bool true))) (.seq [(.call (.temp 12) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 13) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 12)))]), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "deleteStatus"))) corpusType_4) (.return_ (.ref (.var (.name "deleteStatus")))) (.seq []) false), (.call (.temp 14) (.clo "NormalCompletion" []) [(.ref (.var (.name "deleteStatus")))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.let_ "base" (.ref (.field (.var (.name "ref")) (.str "Base")))), (.assert (.typeCheck (.ref (.var (.name "base"))) corpusType_125)), (.call (.temp 15) (.ref (.field (.var (.name "base")) (.str "DeleteBinding"))) [(.ref (.var (.name "base"))), (.ref (.field (.var (.name "ref")) (.str "ReferencedName")))]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.return_ (.ref (.var (.temp 15)))) false)])
}

def corpusFunc_2885 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_873, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2886 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_873, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2887 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_874, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2888 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_874, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "expr" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "expr")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2889 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_874, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2890 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[2,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_874, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2891 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[3,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_875, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2892 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[3,0].Evaluation",
  params := [{ name := "this", ty := corpusType_875, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "val" (.ref (.var (.temp 0)))), (.if_ (.typeCheck (.ref (.var (.name "val"))) corpusType_203) (.seq [(.call (.temp 1) (.clo "IsUnresolvableReference" []) [(.ref (.var (.name "val")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.str "undefined")]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "val")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "val")) (.ref (.var (.temp 3)))), (.if_ (.binary .eq (.ref (.var (.name "val"))) .undef) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.str "undefined")]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "val"))) .null) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.str "object")]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "val"))) corpusType_21) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.str "string")]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "val"))) corpusType_211) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [(.str "symbol")]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "val"))) corpusType_19) (.seq [(.call (.temp 8) (.clo "NormalCompletion" []) [(.str "boolean")]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "val"))) corpusType_42) (.seq [(.call (.temp 9) (.clo "NormalCompletion" []) [(.str "number")]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "val"))) corpusType_41) (.seq [(.call (.temp 10) (.clo "NormalCompletion" []) [(.str "bigint")]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "val"))) corpusType_0)), (.if_ (.bool false) (.seq [(.if_ (.exists (.field (.var (.name "val")) (.str "IsHTMLDDA"))) (.seq [(.call (.temp 11) (.clo "NormalCompletion" []) [(.str "undefined")]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "val")) (.str "Call"))) (.seq [(.call (.temp 12) (.clo "NormalCompletion" []) [(.str "function")]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.call (.temp 13) (.clo "NormalCompletion" []) [(.str "object")]), (.return_ (.ref (.var (.temp 13))))])
}

def corpusFunc_2893 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_875, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2894 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[3,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_875, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2895 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[4,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_876, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2896 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[4,0].Evaluation",
  params := [{ name := "this", ty := corpusType_876, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "expr" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "expr")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "ToNumber" []) [(.ref (.var (.temp 1)))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2897 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[4,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_876, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2898 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[4,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_876, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2899 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[5,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_877, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

end EsmetaIR
