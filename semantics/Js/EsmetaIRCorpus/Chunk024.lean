import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_2400 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinition[2,0].PropertyDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_722, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "propKey" (.ref (.var (.temp 0)))), (.if_ (.bool false) (.seq [(.let_ "isProtoSetter" (.bool false))]) (.seq [(.assign (.var (.temp 1)) (.binary .eq (.ref (.var (.name "propKey"))) (.str "__proto__"))), (.if_ (.ref (.var (.temp 1))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsComputedPropertyKey" []), (.assign (.var (.temp 1)) (.binary .eq (.ref (.var (.temp 2))) (.bool false)))]) (.seq []) false), (.if_ (.ref (.var (.temp 1))) (.seq [(.let_ "isProtoSetter" (.bool true))]) (.seq [(.let_ "isProtoSetter" (.bool false))]) false)]) false), (.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.if_ (.binary .and (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.binary .eq (.ref (.var (.name "isProtoSetter"))) (.bool false))) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "propKey")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "propValue" (.ref (.var (.temp 4))))]) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "exprValueRef" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "GetValue" []) [(.ref (.var (.name "exprValueRef")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "propValue" (.ref (.var (.temp 6))))]) false), (.if_ (.binary .eq (.ref (.var (.name "isProtoSetter"))) (.bool true)) (.seq [(.if_ (.binary .or (.typeCheck (.ref (.var (.name "propValue"))) corpusType_0) (.binary .eq (.ref (.var (.name "propValue"))) .null)) (.seq [(.call (.temp 7) (.ref (.field (.var (.name "object")) (.str "SetPrototypeOf"))) [(.ref (.var (.name "object"))), (.ref (.var (.name "propValue")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_6)), (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value"))))]) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.assert (.yet "_object_ is an ordinary, extensible object with no non-configurable properties")), (.call (.temp 9) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "object"))), (.ref (.var (.name "propKey"))), (.ref (.var (.name "propValue")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_6)), (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))), (.call (.temp 10) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_2401 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinition[3,0].Contains",
  params := [{ name := "this", ty := corpusType_723, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "symbol"))) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2402 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinition[3,0].PropertyDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_723, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MethodDefinitionEvaluation" [(.ref (.var (.name "object"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2403 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinition[4,0].PropName",
  params := [{ name := "this", ty := corpusType_724, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.return_ (.enum "empty"))])
}

def corpusFunc_2404 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinition[4,0].PropertyDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_724, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprValue" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprValue")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "fromValue" (.ref (.var (.temp 1)))), (.let_ "excludedNames" (.list [])), (.call (.temp 2) (.clo "CopyDataProperties" []) [(.ref (.var (.name "object"))), (.ref (.var (.name "fromValue"))), (.ref (.var (.name "excludedNames")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2405 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyName[0,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_725, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2406 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyName[0,0].IsComputedPropertyKey",
  params := [{ name := "this", ty := corpusType_725, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2407 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyName[1,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_726, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Contains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2408 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyName[1,0].IsComputedPropertyKey",
  params := [{ name := "this", ty := corpusType_726, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2409 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertySetParameterList[0,0].ExpectedArgumentCount",
  params := [{ name := "this", ty := corpusType_727, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasInitializer" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.math { num := 0, den := 1 }))]) (.seq []) false), (.return_ (.math { num := 1, den := 1 }))])
}

def corpusFunc_2410 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ProxyCreate",
  params := [{ name := "target", ty := corpusType_11, optional := false }, { name := "handler", ty := corpusType_11, optional := false }],
  retTy := corpusType_728,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "target"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "MakeBasicObject" []) [(.list [(.str "ProxyHandler"), (.str "ProxyTarget")])]), (.let_ "P" (.ref (.var (.temp 4)))), (.assign (.field (.var (.name "P")) (.str "GetPrototypeOf")) (.clo "Record[ProxyExoticObject].GetPrototypeOf" [])), (.assign (.field (.var (.name "P")) (.str "SetPrototypeOf")) (.clo "Record[ProxyExoticObject].SetPrototypeOf" [])), (.assign (.field (.var (.name "P")) (.str "IsExtensible")) (.clo "Record[ProxyExoticObject].IsExtensible" [])), (.assign (.field (.var (.name "P")) (.str "PreventExtensions")) (.clo "Record[ProxyExoticObject].PreventExtensions" [])), (.assign (.field (.var (.name "P")) (.str "GetOwnProperty")) (.clo "Record[ProxyExoticObject].GetOwnProperty" [])), (.assign (.field (.var (.name "P")) (.str "DefineOwnProperty")) (.clo "Record[ProxyExoticObject].DefineOwnProperty" [])), (.assign (.field (.var (.name "P")) (.str "HasProperty")) (.clo "Record[ProxyExoticObject].HasProperty" [])), (.assign (.field (.var (.name "P")) (.str "Get")) (.clo "Record[ProxyExoticObject].Get" [])), (.assign (.field (.var (.name "P")) (.str "Set")) (.clo "Record[ProxyExoticObject].Set" [])), (.assign (.field (.var (.name "P")) (.str "Delete")) (.clo "Record[ProxyExoticObject].Delete" [])), (.assign (.field (.var (.name "P")) (.str "OwnPropertyKeys")) (.clo "Record[ProxyExoticObject].OwnPropertyKeys" [])), (.call (.temp 5) (.clo "IsCallable" []) [(.ref (.var (.name "target")))]), (.if_ (.binary .eq (.ref (.var (.temp 5))) (.bool true)) (.seq [(.assign (.field (.var (.name "P")) (.str "Call")) (.clo "Record[ProxyExoticObject].Call" [])), (.call (.temp 6) (.clo "IsConstructor" []) [(.ref (.var (.name "target")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool true)) (.seq [(.assign (.field (.var (.name "P")) (.str "Construct")) (.clo "Record[ProxyExoticObject].Construct" []))]) (.seq []) false)]) (.seq []) false), (.assign (.field (.var (.name "P")) (.str "ProxyTarget")) (.ref (.var (.name "target")))), (.assign (.field (.var (.name "P")) (.str "ProxyHandler")) (.ref (.var (.name "handler")))), (.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_4) (.return_ (.ref (.var (.name "P")))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.name "P")))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2411 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PutValue",
  params := [{ name := "V", ty := corpusType_385, optional := false }, { name := "W", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "V"))) corpusType_203)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "IsUnresolvableReference" []) [(.ref (.var (.name "V")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "V")) (.str "Strict"))) (.bool true)) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.clo "GetGlobalObject" []) []), (.let_ "globalObj" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "Set" []) [(.ref (.var (.name "globalObj"))), (.ref (.field (.var (.name "V")) (.str "ReferencedName"))), (.ref (.var (.name "W"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.clo "IsPropertyReference" []) [(.ref (.var (.name "V")))]), (.if_ (.binary .eq (.ref (.var (.temp 8))) (.bool true)) (.seq [(.call (.temp 9) (.clo "ToObject" []) [(.ref (.field (.var (.name "V")) (.str "Base")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "baseObj" (.ref (.var (.temp 9)))), (.call (.temp 10) (.clo "IsPrivateReference" []) [(.ref (.var (.name "V")))]), (.if_ (.binary .eq (.ref (.var (.temp 10))) (.bool true)) (.seq [(.call (.temp 11) (.clo "PrivateSet" []) [(.ref (.var (.name "baseObj"))), (.ref (.field (.var (.name "V")) (.str "ReferencedName"))), (.ref (.var (.name "W")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.return_ (.ref (.var (.temp 11)))) false)]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.field (.var (.name "V")) (.str "ReferencedName"))) corpusType_91)) (.seq [(.call (.temp 12) (.clo "ToPropertyKey" []) [(.ref (.field (.var (.name "V")) (.str "ReferencedName")))]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))) false), (.assign (.field (.var (.name "V")) (.str "ReferencedName")) (.ref (.var (.temp 12))))]) (.seq []) false), (.call (.temp 14) (.clo "GetThisValue" []) [(.ref (.var (.name "V")))]), (.call (.temp 13) (.ref (.field (.var (.name "baseObj")) (.str "Set"))) [(.ref (.var (.name "baseObj"))), (.ref (.field (.var (.name "V")) (.str "ReferencedName"))), (.ref (.var (.name "W"))), (.ref (.var (.temp 14)))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))) false), (.let_ "succeeded" (.ref (.var (.temp 13)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "succeeded"))) (.bool false)) (.binary .eq (.ref (.field (.var (.name "V")) (.str "Strict"))) (.bool true))) (.seq [(.call (.temp 15) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 16) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 15)))]), (.return_ (.ref (.var (.temp 16))))]) (.seq []) false), (.call (.temp 17) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false), (.let_ "base" (.ref (.field (.var (.name "V")) (.str "Base")))), (.assert (.typeCheck (.ref (.var (.name "base"))) corpusType_125)), (.call (.temp 18) (.ref (.field (.var (.name "base")) (.str "SetMutableBinding"))) [(.ref (.var (.name "base"))), (.ref (.field (.var (.name "V")) (.str "ReferencedName"))), (.ref (.var (.name "W"))), (.ref (.field (.var (.name "V")) (.str "Strict")))]), (.assert (.typeCheck (.ref (.var (.temp 18))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 18))) corpusType_5) (.return_ (.ref (.var (.temp 18)))) (.return_ (.ref (.var (.temp 18)))) false)])
}

def corpusFunc_2412 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "QuantifierPrefix[0,0].CompileQuantifierPrefix",
  params := [{ name := "this", ty := corpusType_729, optional := false }],
  retTy := corpusType_730,
  body := (.seq [(.return_ (.record "" [("Min", (.math { num := 0, den := 1 })), ("Max", (.infinity true))]))])
}

def corpusFunc_2413 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "QuantifierPrefix[1,0].CompileQuantifierPrefix",
  params := [{ name := "this", ty := corpusType_731, optional := false }],
  retTy := corpusType_730,
  body := (.seq [(.return_ (.record "" [("Min", (.math { num := 1, den := 1 })), ("Max", (.infinity true))]))])
}

def corpusFunc_2414 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "QuantifierPrefix[2,0].CompileQuantifierPrefix",
  params := [{ name := "this", ty := corpusType_732, optional := false }],
  retTy := corpusType_730,
  body := (.seq [(.return_ (.record "" [("Min", (.math { num := 0, den := 1 })), ("Max", (.math { num := 1, den := 1 }))]))])
}

def corpusFunc_2415 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "QuantifierPrefix[3,0].CompileQuantifierPrefix",
  params := [{ name := "this", ty := corpusType_733, optional := false }],
  retTy := corpusType_730,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "i" (.ref (.var (.temp 0)))), (.return_ (.record "" [("Min", (.ref (.var (.name "i")))), ("Max", (.ref (.var (.name "i"))))]))])
}

def corpusFunc_2416 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "QuantifierPrefix[4,0].CompileQuantifierPrefix",
  params := [{ name := "this", ty := corpusType_734, optional := false }],
  retTy := corpusType_730,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "i" (.ref (.var (.temp 0)))), (.return_ (.record "" [("Min", (.ref (.var (.name "i")))), ("Max", (.infinity true))]))])
}

def corpusFunc_2417 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "QuantifierPrefix[5,0].CompileQuantifierPrefix",
  params := [{ name := "this", ty := corpusType_735, optional := false }],
  retTy := corpusType_730,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "i" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.let_ "j" (.ref (.var (.temp 1)))), (.return_ (.record "" [("Min", (.ref (.var (.name "i")))), ("Max", (.ref (.var (.name "j"))))]))])
}

def corpusFunc_2418 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Quantifier[0,0].CompileQuantifier",
  params := [{ name := "this", ty := corpusType_736, optional := false }],
  retTy := corpusType_737,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileQuantifierPrefix" []), (.let_ "qp" (.ref (.var (.temp 0)))), (.return_ (.record "" [("Min", (.ref (.field (.var (.name "qp")) (.str "Min")))), ("Max", (.ref (.field (.var (.name "qp")) (.str "Max")))), ("Greedy", (.bool true))]))])
}

def corpusFunc_2419 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Quantifier[1,0].CompileQuantifier",
  params := [{ name := "this", ty := corpusType_738, optional := false }],
  retTy := corpusType_737,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileQuantifierPrefix" []), (.let_ "qp" (.ref (.var (.temp 0)))), (.return_ (.record "" [("Min", (.ref (.field (.var (.name "qp")) (.str "Min")))), ("Max", (.ref (.field (.var (.name "qp")) (.str "Max")))), ("Greedy", (.bool false))]))])
}

def corpusFunc_2420 : Func :=
{
  main := false,
  kind := .absOp,
  name := "QuoteJSONString",
  params := [{ name := "value", ty := corpusType_21, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.let_ "product" (.variadic .concat [(.codeUnit 34)])), (.expr (.yet "For each code point _C_ of StringToCodePoints(_value_), do\n  1. If _C_ is listed in the “Code Point” column of <emu-xref href=\"#table-json-single-character-escapes\"></emu-xref>, then\n    1. Set _product_ to the string-concatenation of _product_ and the escape sequence for _C_ as specified in the “Escape Sequence” column of the corresponding row.\n  1. Else if _C_ has a numeric value less than 0x0020 (SPACE) or _C_ has the same numeric value as a leading surrogate or trailing surrogate, then\n    1. Let _unit_ be the code unit whose numeric value is the numeric value of _C_.\n    1. Set _product_ to the string-concatenation of _product_ and UnicodeEscape(_unit_).\n  1. Else,\n    1. Set _product_ to the string-concatenation of _product_ and UTF16EncodeCodePoint(_C_).")), (.assign (.var (.name "product")) (.variadic .concat [(.ref (.var (.name "product"))), (.codeUnit 34)])), (.return_ (.ref (.var (.name "product"))))])
}

def corpusFunc_2421 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RawBytesToNumeric",
  params := [{ name := "type", ty := corpusType_488, optional := false }, { name := "rawBytes", ty := corpusType_155, optional := false }, { name := "isLittleEndian", ty := corpusType_19, optional := false }],
  retTy := corpusType_302,
  body := (.seq [(.call (.name "__info__") (.clo "__GET_TYPED_ARRAY_INFO_FROM_TYPE__" []) [(.ref (.var (.name "type")))]), (.let_ "elementSize" (.ref (.field (.var (.name "__info__")) (.str "ElementSize")))), (.if_ (.binary .eq (.ref (.var (.name "isLittleEndian"))) (.bool false)) (.seq [(.expr (.yet "reverse the order of the elements of _rawBytes_."))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "type"))) (.enum "float16")) (.seq [(.expr (.yet "Let _value_ be the byte elements of _rawBytes_ concatenated and interpreted as a little-endian bit string encoding of an IEEE 754-2019 binary16 value.")), (.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_739) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.convert .toNumber (.ref (.var (.name "value")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "type"))) (.enum "float32")) (.seq [(.expr (.yet "Let _value_ be the byte elements of _rawBytes_ concatenated and interpreted as a little-endian bit string encoding of an IEEE 754-2019 binary32 value.")), (.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_739) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.convert .toNumber (.ref (.var (.name "value")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "type"))) (.enum "float64")) (.seq [(.expr (.yet "Let _value_ be the byte elements of _rawBytes_ concatenated and interpreted as a little-endian bit string encoding of an IEEE 754-2019 binary64 value.")), (.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_739) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.convert .toNumber (.ref (.var (.name "value")))))]) (.seq []) false), (.call (.temp 0) (.clo "IsUnsignedElementType" []) [(.ref (.var (.name "type")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.let_ "intValue" (.math { num := 0, den := 1 })), (.let_ "idx" (.binary .sub (.sizeOf (.ref (.var (.name "rawBytes")))) (.math { num := 1, den := 1 }))), (.while_ (.binary .lt (.math { num := (-1 : Int), den := 1 }) (.ref (.var (.name "idx")))) (.seq [(.assign (.var (.name "intValue")) (.binary .add (.binary .lshift (.ref (.var (.name "intValue"))) (.math { num := 8, den := 1 })) (.ref (.field (.var (.name "rawBytes")) (.ref (.var (.name "idx"))))))), (.assign (.var (.name "idx")) (.binary .sub (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))]))]) (.seq [(.let_ "intValue" (.math { num := 0, den := 1 })), (.let_ "idx" (.binary .sub (.sizeOf (.ref (.var (.name "rawBytes")))) (.math { num := 1, den := 1 }))), (.while_ (.binary .lt (.math { num := (-1 : Int), den := 1 }) (.ref (.var (.name "idx")))) (.seq [(.assign (.var (.name "intValue")) (.binary .add (.binary .lshift (.ref (.var (.name "intValue"))) (.math { num := 8, den := 1 })) (.ref (.field (.var (.name "rawBytes")) (.ref (.var (.name "idx"))))))), (.assign (.var (.name "idx")) (.binary .sub (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .lt (.binary .sub (.binary .lshift (.math { num := 1, den := 1 }) (.binary .sub (.binary .mul (.math { num := 8, den := 1 }) (.ref (.var (.name "elementSize")))) (.math { num := 1, den := 1 }))) (.math { num := 1, den := 1 })) (.ref (.var (.name "intValue")))) (.assign (.var (.name "intValue")) (.binary .sub (.ref (.var (.name "intValue"))) (.binary .lshift (.math { num := 1, den := 1 }) (.binary .mul (.math { num := 8, den := 1 }) (.ref (.var (.name "elementSize"))))))) (.seq []) false)]) false), (.call (.temp 1) (.clo "IsBigIntElementType" []) [(.ref (.var (.name "type")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.convert .toBigInt (.ref (.var (.name "intValue")))))]) (.seq []) false), (.return_ (.convert .toNumber (.ref (.var (.name "intValue")))))])
}

def corpusFunc_2422 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ArgumentsExoticObject].DefineOwnProperty",
  params := [{ name := "args", ty := corpusType_334, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_740,
  body := (.seq [(.let_ "map" (.ref (.field (.var (.name "args")) (.str "ParameterMap")))), (.call (.temp 0) (.clo "HasOwnProperty" []) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "isMapped" (.ref (.var (.temp 0)))), (.let_ "newArgDesc" (.ref (.var (.name "Desc")))), (.assign (.var (.temp 1)) (.binary .eq (.ref (.var (.name "isMapped"))) (.bool true))), (.if_ (.ref (.var (.temp 1))) (.seq [(.call (.temp 2) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "Desc")))]), (.assign (.var (.temp 1)) (.binary .eq (.ref (.var (.temp 2))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 1))) (.seq [(.if_ (.binary .and (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Value")))) (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Writable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Writable"))) (.bool false)))) (.seq [(.assign (.var (.name "newArgDesc")) (.copy (.ref (.var (.name "Desc"))))), (.call (.temp 3) (.clo "Get" []) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.assign (.field (.var (.name "newArgDesc")) (.str "Value")) (.ref (.var (.temp 3))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 4) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "args"))), (.ref (.var (.name "P"))), (.ref (.var (.name "newArgDesc")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.let_ "allowed" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "allowed"))) (.bool false)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "isMapped"))) (.bool true)) (.seq [(.call (.temp 6) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "Desc")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool true)) (.seq [(.call (.temp 7) (.ref (.field (.var (.name "map")) (.str "Delete"))) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_6)), (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value"))))]) (.seq [(.if_ (.exists (.field (.var (.name "Desc")) (.str "Value"))) (.seq [(.assert (.yet "The following Set will succeed, since formal parameters mapped by arguments objects are always writable")), (.call (.temp 8) (.clo "Set" []) [(.ref (.var (.name "map"))), (.ref (.var (.name "P"))), (.ref (.field (.var (.name "Desc")) (.str "Value"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_6)), (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value"))))]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Writable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Writable"))) (.bool false))) (.seq [(.call (.temp 9) (.ref (.field (.var (.name "map")) (.str "Delete"))) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_6)), (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value"))))]) (.seq []) false)]) false)]) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_2423 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ArgumentsExoticObject].Delete",
  params := [{ name := "args", ty := corpusType_334, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.let_ "map" (.ref (.field (.var (.name "args")) (.str "ParameterMap")))), (.call (.temp 0) (.clo "HasOwnProperty" []) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "isMapped" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "OrdinaryDelete" []) [(.ref (.var (.name "args"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "result"))) (.bool true)) (.binary .eq (.ref (.var (.name "isMapped"))) (.bool true))) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "map")) (.str "Delete"))) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value"))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2424 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ArgumentsExoticObject].Get",
  params := [{ name := "args", ty := corpusType_334, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.let_ "map" (.ref (.field (.var (.name "args")) (.str "ParameterMap")))), (.call (.temp 0) (.clo "HasOwnProperty" []) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "isMapped" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "isMapped"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "OrdinaryGet" []) [(.ref (.var (.name "args"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)]) (.seq []) false), (.assert (.yet "_map_ contains a formal parameter mapping for _P_")), (.call (.temp 2) (.clo "Get" []) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2425 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ArgumentsExoticObject].GetOwnProperty",
  params := [{ name := "args", ty := corpusType_334, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_741,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryGetOwnProperty" []) [(.ref (.var (.name "args"))), (.ref (.var (.name "P")))]), (.let_ "desc" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "desc"))) .undef) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "map" (.ref (.field (.var (.name "args")) (.str "ParameterMap")))), (.call (.temp 2) (.clo "HasOwnProperty" []) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "isMapped" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "isMapped"))) (.bool true)) (.seq [(.call (.temp 3) (.clo "Get" []) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.assign (.field (.var (.name "desc")) (.str "Value")) (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "desc"))) corpusType_4) (.return_ (.ref (.var (.name "desc")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "desc")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2426 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ArgumentsExoticObject].Set",
  params := [{ name := "args", ty := corpusType_334, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "SameValue" []) [(.ref (.var (.name "args"))), (.ref (.var (.name "Receiver")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.let_ "isMapped" (.bool false))]) (.seq [(.let_ "map" (.ref (.field (.var (.name "args")) (.str "ParameterMap")))), (.call (.temp 1) (.clo "HasOwnProperty" []) [(.ref (.var (.name "map"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "isMapped" (.ref (.var (.temp 1))))]) false), (.if_ (.binary .eq (.ref (.var (.name "isMapped"))) (.bool true)) (.seq [(.assert (.yet "The following Set will succeed, since formal parameters mapped by arguments objects are always writable")), (.call (.temp 2) (.clo "Set" []) [(.ref (.var (.name "map"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value"))))]) (.seq []) false), (.call (.temp 3) (.clo "OrdinarySet" []) [(.ref (.var (.name "args"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2427 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[Array].DefineOwnProperty",
  params := [{ name := "A", ty := corpusType_66, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "P"))) (.str "length")) (.seq [(.call (.temp 0) (.clo "ArraySetLength" []) [(.ref (.var (.name "A"))), (.ref (.var (.name "Desc")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)]) (.seq []) false), (.call (.temp 1) (.clo "__IS_ARRAY_INDEX__" []) [(.ref (.var (.name "P")))]), (.if_ (.ref (.var (.temp 1))) (.seq [(.call (.temp 2) (.clo "OrdinaryGetOwnProperty" []) [(.ref (.var (.name "A"))), (.str "length")]), (.let_ "lengthDesc" (.ref (.var (.temp 2)))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "lengthDesc"))) .undef))), (.call (.temp 3) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "lengthDesc")))]), (.assert (.binary .eq (.ref (.var (.temp 3))) (.bool true))), (.assert (.binary .eq (.ref (.field (.var (.name "lengthDesc")) (.str "Configurable"))) (.bool false))), (.let_ "length" (.ref (.field (.var (.name "lengthDesc")) (.str "Value")))), (.assert (.typeCheck (.ref (.var (.name "length"))) corpusType_742)), (.call (.temp 4) (.clo "ToUint32" []) [(.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.let_ "index" (.ref (.var (.temp 4)))), (.if_ (.binary .and (.unary .not (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "length"))))) (.binary .eq (.ref (.field (.var (.name "lengthDesc")) (.str "Writable"))) (.bool false))) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "A"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Desc")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))), (.let_ "succeeded" (.ref (.var (.temp 6)))), (.if_ (.binary .eq (.ref (.var (.name "succeeded"))) (.bool false)) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "length"))))) (.seq [(.assign (.field (.var (.name "lengthDesc")) (.str "Value")) (.binary .add (.ref (.var (.name "index"))) (.number (1.0 : Float)))), (.call (.temp 8) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "A"))), (.str "length"), (.ref (.var (.name "lengthDesc")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_6)), (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))), (.assign (.var (.name "succeeded")) (.ref (.var (.temp 8)))), (.assert (.binary .eq (.ref (.var (.name "succeeded"))) (.bool true)))]) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.call (.temp 10) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "A"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Desc")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.return_ (.ref (.var (.temp 10)))) false)])
}

def corpusFunc_2428 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[BoundFunctionExoticObject].Call",
  params := [{ name := "F", ty := corpusType_479, optional := false }, { name := "thisArgument", ty := corpusType_11, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.let_ "target" (.ref (.field (.var (.name "F")) (.str "BoundTargetFunction")))), (.let_ "boundThis" (.ref (.field (.var (.name "F")) (.str "BoundThis")))), (.let_ "boundArgs" (.ref (.field (.var (.name "F")) (.str "BoundArguments")))), (.call (.temp 0) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "boundArgs"))), (.ref (.var (.name "argumentsList")))])]), (.let_ "args" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "Call" []) [(.ref (.var (.name "target"))), (.ref (.var (.name "boundThis"))), (.ref (.var (.name "args")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2429 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[BoundFunctionExoticObject].Construct",
  params := [{ name := "F", ty := corpusType_479, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }, { name := "newTarget", ty := corpusType_28, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.let_ "target" (.ref (.field (.var (.name "F")) (.str "BoundTargetFunction")))), (.call (.temp 0) (.clo "IsConstructor" []) [(.ref (.var (.name "target")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool true))), (.let_ "boundArgs" (.ref (.field (.var (.name "F")) (.str "BoundArguments")))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "boundArgs"))), (.ref (.var (.name "argumentsList")))])]), (.let_ "args" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "SameValue" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "newTarget")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.assign (.var (.name "newTarget")) (.ref (.var (.name "target"))))]) (.seq []) false), (.call (.temp 3) (.clo "Construct" []) [(.ref (.var (.name "target"))), (.ref (.var (.name "args"))), (.ref (.var (.name "newTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2430 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[BuiltinFunctionObject].Call",
  params := [{ name := "F", ty := corpusType_199, optional := false }, { name := "thisArgument", ty := corpusType_11, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "BuiltinCallOrConstruct" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "thisArgument"))), (.ref (.var (.name "argumentsList"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2431 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[BuiltinFunctionObject].Construct",
  params := [{ name := "F", ty := corpusType_199, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }, { name := "newTarget", ty := corpusType_28, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.call (.temp 0) (.clo "BuiltinCallOrConstruct" []) [(.ref (.var (.name "F"))), (.enum "uninitialized"), (.ref (.var (.name "argumentsList"))), (.ref (.var (.name "newTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 0)))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_0)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2432 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[CyclicModuleRecord].Evaluate",
  params := [{ name := "module", ty := corpusType_142, optional := false }],
  retTy := corpusType_122,
  body := (.seq [(.assert (.yet "This call to Evaluate is not happening at the same time as another call to Evaluate within the surrounding agent")), (.assert (.binary .or (.binary .or (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "linked")) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating-async"))) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated")))), (.if_ (.binary .or (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating-async")) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated"))) (.seq [(.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "module")) (.str "CycleRoot"))) (.enum "empty"))) (.seq [(.assign (.var (.name "module")) (.ref (.field (.var (.name "module")) (.str "CycleRoot"))))]) (.seq [(.assert (.binary .and (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated")) (.binary .and (.typeCheck (.ref (.field (.var (.name "module")) (.str "EvaluationError"))) corpusType_4) (.binary .eq (.ref (.field (.field (.var (.name "module")) (.str "EvaluationError")) (.str "Type"))) (.enum "throw")))))]) false)]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "module")) (.str "TopLevelCapability"))) (.enum "empty"))) (.seq [(.return_ (.ref (.field (.field (.var (.name "module")) (.str "TopLevelCapability")) (.str "Promise"))))]) (.seq []) false), (.let_ "stack" (.list [])), (.call (.temp 0) (.clo "NewPromiseCapability" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "capability" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "module")) (.str "TopLevelCapability")) (.ref (.var (.name "capability")))), (.call (.temp 1) (.clo "InnerModuleEvaluation" []) [(.ref (.var (.name "module"))), (.ref (.var (.name "stack"))), (.math { num := 0, den := 1 })]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "result" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.var (.temp 4)) (.ref (.var (.name "stack")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "m" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.typeCheck (.ref (.var (.name "m"))) corpusType_142) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "m")) (.str "Status"))) (.enum "evaluating"))), (.assign (.field (.var (.name "m")) (.str "Status")) (.enum "evaluated")), (.assign (.field (.var (.name "m")) (.str "EvaluationError")) (.ref (.var (.name "result"))))]) (.seq []) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated"))), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "EvaluationError"))) (.ref (.var (.name "result"))))), (.call (.temp 5) (.clo "Call" []) [(.ref (.field (.var (.name "capability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "result")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value"))))]) (.seq [(.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating-async")) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated")))), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "EvaluationError"))) (.enum "empty"))), (.if_ (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated")) (.seq [(.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "module")) (.str "AsyncEvaluationOrder"))) (.enum "unset")) (.binary .eq (.ref (.field (.var (.name "module")) (.str "AsyncEvaluationOrder"))) (.enum "done")))), .nop, (.call (.temp 6) (.clo "Call" []) [(.ref (.field (.var (.name "capability")) (.str "Resolve"))), .undef, (.list [.undef])]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value"))))]) (.seq []) false), (.assert (.binary .eq (.sizeOf (.ref (.var (.name "stack")))) (.math { num := 0, den := 1 })))]) false), (.return_ (.ref (.field (.var (.name "capability")) (.str "Promise"))))])
}

def corpusFunc_2433 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[CyclicModuleRecord].Link",
  params := [{ name := "module", ty := corpusType_142, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.assert (.binary .or (.binary .or (.binary .or (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "unlinked")) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "linked"))) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating-async"))) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated")))), (.let_ "stack" (.list [])), (.call (.temp 0) (.clo "InnerModuleLinking" []) [(.ref (.var (.name "module"))), (.ref (.var (.name "stack"))), (.math { num := 0, den := 1 })]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "result" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.var (.temp 3)) (.ref (.var (.name "stack")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "m" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.if_ (.typeCheck (.ref (.var (.name "m"))) corpusType_142) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "m")) (.str "Status"))) (.enum "linking"))), (.assign (.field (.var (.name "m")) (.str "Status")) (.enum "unlinked"))]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "unlinked"))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)]) (.seq []) false), (.assert (.binary .or (.binary .or (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "linked")) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating-async"))) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated")))), (.assert (.binary .eq (.sizeOf (.ref (.var (.name "stack")))) (.math { num := 0, den := 1 }))), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2434 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[CyclicModuleRecord].LoadRequestedModules",
  params := [{ name := "module", ty := corpusType_142, optional := false }, { name := "hostDefined", ty := corpusType_360, optional := true }],
  retTy := corpusType_122,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "hostDefined")))) (.seq [(.assign (.var (.name "hostDefined")) (.enum "empty"))]) (.seq []) false), (.call (.temp 0) (.clo "NewPromiseCapability" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "pc" (.ref (.var (.temp 0)))), (.let_ "state" (.record "GraphLoadingStateRecord" [("IsLoading", (.bool true)), ("PendingModulesCount", (.math { num := 1, den := 1 })), ("Visited", (.list [])), ("PromiseCapability", (.ref (.var (.name "pc")))), ("HostDefined", (.ref (.var (.name "hostDefined"))))])), (.call (.temp 1) (.clo "InnerModuleLoading" []) [(.ref (.var (.name "state"))), (.ref (.var (.name "module")))]), (.return_ (.ref (.field (.var (.name "pc")) (.str "Promise"))))])
}

def corpusFunc_2435 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[DeclarativeEnvironmentRecord].CreateImmutableBinding",
  params := [{ name := "envRec", ty := corpusType_189, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "S", ty := corpusType_19, optional := false }],
  retTy := corpusType_743,
  body := (.seq [(.assert (.unary .not (.exists (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N"))))))), (.assign (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.record "ImmutableBinding" [("__INITIALIZED__", (.bool false)), ("__MUTABLE__", (.bool false)), ("__STRICT__", (.ref (.var (.name "S"))))])), (.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2436 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[DeclarativeEnvironmentRecord].CreateMutableBinding",
  params := [{ name := "envRec", ty := corpusType_189, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "D", ty := corpusType_19, optional := false }],
  retTy := corpusType_743,
  body := (.seq [(.assert (.unary .not (.exists (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N"))))))), (.assign (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.record "MutableBinding" [("__INITIALIZED__", (.bool false)), ("__MUTABLE__", (.bool true)), ("__STRICT__", (.bool false))])), (.if_ (.binary .eq (.ref (.var (.name "D"))) (.bool true)) (.assign (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__MAYBE_DELETED__")) (.bool true)) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2437 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[DeclarativeEnvironmentRecord].DeleteBinding",
  params := [{ name := "envRec", ty := corpusType_189, optional := false }, { name := "N", ty := corpusType_21, optional := false }],
  retTy := corpusType_740,
  body := (.seq [(.assert (.exists (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))))), (.if_ (.unary .not (.exists (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__MAYBE_DELETED__")))) (.seq [(.call (.name "__comp__") (.clo "NormalCompletion" []) [(.bool false)]), (.seq [(.if_ (.typeCheck (.ref (.var (.name "__comp__"))) corpusType_4) (.return_ (.ref (.var (.name "__comp__")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "__comp__")))]), (.return_ (.ref (.var (.temp 0))))])]) (.seq []) false), (.delete (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))), (.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2438 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[DeclarativeEnvironmentRecord].GetBindingValue",
  params := [{ name := "envRec", ty := corpusType_189, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "S", ty := corpusType_19, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.assert (.exists (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))))), (.if_ (.unary .not (.ref (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__INITIALIZED__")))) (.seq [(.call (.name "__errObj__") (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.name "__comp__") (.clo "ThrowCompletion" []) [(.ref (.var (.name "__errObj__")))]), (.seq [(.if_ (.typeCheck (.ref (.var (.name "__comp__"))) corpusType_4) (.return_ (.ref (.var (.name "__comp__")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "__comp__")))]), (.return_ (.ref (.var (.temp 0))))])]) (.seq []) false), (.assign (.var (.temp 1)) (.ref (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__BOUND_VALUE__")))), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2439 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[DeclarativeEnvironmentRecord].HasBinding",
  params := [{ name := "envRec", ty := corpusType_189, optional := false }, { name := "N", ty := corpusType_21, optional := false }],
  retTy := corpusType_740,
  body := (.seq [(.if_ (.exists (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N"))))) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2440 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[DeclarativeEnvironmentRecord].HasSuperBinding",
  params := [{ name := "envRec", ty := corpusType_189, optional := false }],
  retTy := corpusType_744,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2441 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[DeclarativeEnvironmentRecord].HasThisBinding",
  params := [{ name := "envRec", ty := corpusType_189, optional := false }],
  retTy := corpusType_744,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2442 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[DeclarativeEnvironmentRecord].InitializeBinding",
  params := [{ name := "envRec", ty := corpusType_189, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "V", ty := corpusType_11, optional := false }],
  retTy := corpusType_743,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__INITIALIZED__"))) (.bool false))), (.assign (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__BOUND_VALUE__")) (.ref (.var (.name "V")))), (.assign (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__INITIALIZED__")) (.bool true)), (.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2443 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[DeclarativeEnvironmentRecord].SetMutableBinding",
  params := [{ name := "envRec", ty := corpusType_189, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "S", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.if_ (.unary .not (.exists (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))))) (.seq [(.if_ (.binary .eq (.ref (.var (.name "S"))) (.bool true)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.ref (.field (.var (.name "envRec")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "envRec"))), (.ref (.var (.name "N"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.call (.temp 3) (.ref (.field (.var (.name "envRec")) (.str "InitializeBinding"))) [(.ref (.var (.name "envRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__STRICT__"))) (.bool true)) (.seq [(.assign (.var (.name "S")) (.bool true))]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__INITIALIZED__"))) (.bool true))) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq [(.if_ (.typeCheck (.ref (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N"))))) corpusType_745) (.seq [(.assign (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__BOUND_VALUE__")) (.ref (.var (.name "V"))))]) (.seq [(.assert (.bool true)), (.if_ (.binary .eq (.ref (.var (.name "S"))) (.bool true)) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false)]) false)]) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_2444 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[DeclarativeEnvironmentRecord].WithBaseObject",
  params := [{ name := "envRec", ty := corpusType_189, optional := false }],
  retTy := corpusType_746,
  body := (.seq [(.return_ .undef)])
}

def corpusFunc_2445 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ECMAScriptFunctionObject].Call",
  params := [{ name := "F", ty := corpusType_73, optional := false }, { name := "thisArgument", ty := corpusType_11, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.let_ "callerContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.call (.temp 0) (.clo "PrepareForOrdinaryCall" []) [(.ref (.var (.name "F"))), .undef]), (.let_ "calleeContext" (.ref (.var (.temp 0)))), (.assert (.binary .eq (.ref (.var (.name "calleeContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 }))))), (.if_ (.binary .eq (.ref (.field (.var (.name "F")) (.str "IsClassConstructor"))) (.bool true)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.let_ "error" (.ref (.var (.temp 1)))), .nop, (.pop (.temp 2) (.ref (.var (.global "EXECUTION_STACK"))) true), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.name "error")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.clo "OrdinaryCallBindThis" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "calleeContext"))), (.ref (.var (.name "thisArgument")))]), (.call (.temp 6) (.clo "OrdinaryCallEvaluateBody" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "argumentsList")))]), (.call (.temp 7) (.clo "Completion" []) [(.ref (.var (.temp 6)))]), (.let_ "result" (.ref (.var (.temp 7)))), (.pop (.temp 8) (.ref (.var (.global "EXECUTION_STACK"))) true), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "return"))) (.seq [(.assign (.var (.temp 9)) (.ref (.field (.var (.name "result")) (.str "Value")))), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_4) (.return_ (.ref (.var (.temp 9)))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.assert (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "throw")))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)])
}

def corpusFunc_2446 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ECMAScriptFunctionObject].Construct",
  params := [{ name := "F", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }, { name := "newTarget", ty := corpusType_28, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.let_ "callerContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.let_ "kind" (.ref (.field (.var (.name "F")) (.str "ConstructorKind")))), (.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "base")) (.seq [(.call (.temp 0) (.clo "OrdinaryCreateFromConstructor" []) [(.ref (.var (.name "newTarget"))), (.str "%Object.prototype%")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "thisArgument" (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "PrepareForOrdinaryCall" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "newTarget")))]), (.let_ "calleeContext" (.ref (.var (.temp 1)))), (.assert (.binary .eq (.ref (.var (.name "calleeContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 }))))), (.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "base")) (.seq [(.call (.temp 2) (.clo "OrdinaryCallBindThis" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "calleeContext"))), (.ref (.var (.name "thisArgument")))]), (.call (.temp 3) (.clo "InitializeInstanceElements" []) [(.ref (.var (.name "thisArgument"))), (.ref (.var (.name "F")))]), (.call (.temp 4) (.clo "Completion" []) [(.ref (.var (.temp 3)))]), (.let_ "initializeResult" (.ref (.var (.temp 4)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "initializeResult"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "initializeResult")) (.str "Type"))) (.enum "normal")))) (.seq [(.pop (.temp 5) (.ref (.var (.global "EXECUTION_STACK"))) true), (.assert (.typeCheck (.ref (.var (.name "initializeResult"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "initializeResult"))) corpusType_5) (.return_ (.ref (.var (.name "initializeResult")))) (.return_ (.ref (.var (.name "initializeResult")))) false)]) (.seq []) false)]) (.seq []) false), (.let_ "constructorEnv" (.ref (.field (.var (.name "calleeContext")) (.str "LexicalEnvironment")))), (.call (.temp 6) (.clo "OrdinaryCallEvaluateBody" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "argumentsList")))]), (.call (.temp 7) (.clo "Completion" []) [(.ref (.var (.temp 6)))]), (.let_ "result" (.ref (.var (.temp 7)))), (.pop (.temp 8) (.ref (.var (.global "EXECUTION_STACK"))) true), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "throw"))) (.seq [(.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)]) (.seq []) false), (.assert (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "return")))), (.if_ (.typeCheck (.ref (.field (.var (.name "result")) (.str "Value"))) corpusType_0) (.seq [(.assign (.var (.temp 9)) (.ref (.field (.var (.name "result")) (.str "Value")))), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_4) (.return_ (.ref (.var (.temp 9)))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "base")) (.seq [(.if_ (.typeCheck (.ref (.var (.name "thisArgument"))) corpusType_4) (.return_ (.ref (.var (.name "thisArgument")))) (.seq []) false), (.call (.temp 11) (.clo "NormalCompletion" []) [(.ref (.var (.name "thisArgument")))]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Value"))) .undef)) (.seq [(.call (.temp 12) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 13) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 12)))]), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false), (.call (.temp 14) (.ref (.field (.var (.name "constructorEnv")) (.str "GetThisBinding"))) [(.ref (.var (.name "constructorEnv")))]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 14))) corpusType_5) (.return_ (.ref (.var (.temp 14)))) (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value")))) false), (.let_ "thisBinding" (.ref (.var (.temp 14)))), (.assert (.typeCheck (.ref (.var (.name "thisBinding"))) corpusType_0)), (.if_ (.typeCheck (.ref (.var (.name "thisBinding"))) corpusType_4) (.return_ (.ref (.var (.name "thisBinding")))) (.seq []) false), (.call (.temp 15) (.clo "NormalCompletion" []) [(.ref (.var (.name "thisBinding")))]), (.return_ (.ref (.var (.temp 15))))])
}

def corpusFunc_2447 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[FunctionEnvironmentRecord].GetThisBinding",
  params := [{ name := "envRec", ty := corpusType_170, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "envRec")) (.str "ThisBindingStatus"))) (.enum "lexical")))), (.if_ (.binary .eq (.ref (.field (.var (.name "envRec")) (.str "ThisBindingStatus"))) (.enum "uninitialized")) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assign (.var (.temp 2)) (.ref (.field (.var (.name "envRec")) (.str "ThisValue")))), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2448 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[FunctionEnvironmentRecord].HasSuperBinding",
  params := [{ name := "envRec", ty := corpusType_170, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "envRec")) (.str "ThisBindingStatus"))) (.enum "lexical")) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.field (.var (.name "envRec")) (.str "FunctionObject")) (.str "HomeObject"))) .undef) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_2449 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[FunctionEnvironmentRecord].HasThisBinding",
  params := [{ name := "envRec", ty := corpusType_170, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "envRec")) (.str "ThisBindingStatus"))) (.enum "lexical")) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_2450 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].CreateImmutableBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "S", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "DclRec" (.ref (.field (.var (.name "envRec")) (.str "DeclarativeRecord")))), (.call (.temp 0) (.ref (.field (.var (.name "DclRec")) (.str "HasBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.ref (.field (.var (.name "DclRec")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "S")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2451 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].CreateMutableBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "D", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "DclRec" (.ref (.field (.var (.name "envRec")) (.str "DeclarativeRecord")))), (.call (.temp 0) (.ref (.field (.var (.name "DclRec")) (.str "HasBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.ref (.field (.var (.name "DclRec")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "D")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2452 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].DeleteBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.let_ "DclRec" (.ref (.field (.var (.name "envRec")) (.str "DeclarativeRecord")))), (.call (.temp 0) (.ref (.field (.var (.name "DclRec")) (.str "HasBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.call (.temp 1) (.ref (.field (.var (.name "DclRec")) (.str "DeleteBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "ObjRec" (.ref (.field (.var (.name "envRec")) (.str "ObjectRecord")))), (.let_ "globalObject" (.ref (.field (.var (.name "ObjRec")) (.str "BindingObject")))), (.call (.temp 2) (.clo "HasOwnProperty" []) [(.ref (.var (.name "globalObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "existingProp" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "existingProp"))) (.bool true)) (.seq [(.call (.temp 3) (.ref (.field (.var (.name "ObjRec")) (.str "DeleteBinding"))) [(.ref (.var (.name "ObjRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2453 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].GetBindingValue",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "S", ty := corpusType_19, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.let_ "DclRec" (.ref (.field (.var (.name "envRec")) (.str "DeclarativeRecord")))), (.call (.temp 0) (.ref (.field (.var (.name "DclRec")) (.str "HasBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.call (.temp 1) (.ref (.field (.var (.name "DclRec")) (.str "GetBindingValue"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "S")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)]) (.seq []) false), (.let_ "ObjRec" (.ref (.field (.var (.name "envRec")) (.str "ObjectRecord")))), (.call (.temp 2) (.ref (.field (.var (.name "ObjRec")) (.str "GetBindingValue"))) [(.ref (.var (.name "ObjRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "S")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2454 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].GetThisBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }],
  retTy := corpusType_747,
  body := (.seq [(.assign (.var (.temp 0)) (.ref (.field (.var (.name "envRec")) (.str "GlobalThisValue")))), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2455 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].HasBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.let_ "DclRec" (.ref (.field (.var (.name "envRec")) (.str "DeclarativeRecord")))), (.call (.temp 0) (.ref (.field (.var (.name "DclRec")) (.str "HasBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "ObjRec" (.ref (.field (.var (.name "envRec")) (.str "ObjectRecord")))), (.call (.temp 2) (.ref (.field (.var (.name "ObjRec")) (.str "HasBinding"))) [(.ref (.var (.name "ObjRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2456 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].HasSuperBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }],
  retTy := corpusType_744,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2457 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].HasThisBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }],
  retTy := corpusType_690,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2458 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].InitializeBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "V", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "DclRec" (.ref (.field (.var (.name "envRec")) (.str "DeclarativeRecord")))), (.call (.temp 0) (.ref (.field (.var (.name "DclRec")) (.str "HasBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.call (.temp 1) (.ref (.field (.var (.name "DclRec")) (.str "InitializeBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assert (.yet "If the binding exists, it must be in the Object Environment Record")), (.let_ "ObjRec" (.ref (.field (.var (.name "envRec")) (.str "ObjectRecord")))), (.call (.temp 2) (.ref (.field (.var (.name "ObjRec")) (.str "InitializeBinding"))) [(.ref (.var (.name "ObjRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2459 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].SetMutableBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "S", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "DclRec" (.ref (.field (.var (.name "envRec")) (.str "DeclarativeRecord")))), (.call (.temp 0) (.ref (.field (.var (.name "DclRec")) (.str "HasBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.call (.temp 1) (.ref (.field (.var (.name "DclRec")) (.str "SetMutableBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "V"))), (.ref (.var (.name "S")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)]) (.seq []) false), (.let_ "ObjRec" (.ref (.field (.var (.name "envRec")) (.str "ObjectRecord")))), (.call (.temp 2) (.ref (.field (.var (.name "ObjRec")) (.str "SetMutableBinding"))) [(.ref (.var (.name "ObjRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "V"))), (.ref (.var (.name "S")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2460 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[GlobalEnvironmentRecord].WithBaseObject",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }],
  retTy := corpusType_746,
  body := (.seq [(.return_ .undef)])
}

def corpusFunc_2461 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ImmutablePrototypeExoticObject].SetPrototypeOf",
  params := [{ name := "O", ty := corpusType_748, optional := false }, { name := "V", ty := corpusType_319, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "SetImmutablePrototype" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2462 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ModuleEnvironmentRecord].GetBindingValue",
  params := [{ name := "envRec", ty := corpusType_326, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "S", ty := corpusType_19, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.assert (.binary .eq (.ref (.var (.name "S"))) (.bool true))), (.assert (.exists (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))))), (.if_ (.yet "the binding for _N_ is an indirect binding") (.seq [(.expr (.yet "Let _M_ and _N2_ be the indirection values provided when this binding for _N_ was created.")), (.let_ "targetEnv" (.ref (.field (.var (.name "M")) (.str "Environment")))), (.if_ (.binary .eq (.ref (.var (.name "targetEnv"))) (.enum "empty")) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.ref (.field (.var (.name "targetEnv")) (.str "GetBindingValue"))) [(.ref (.var (.name "targetEnv"))), (.ref (.var (.name "N2"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.if_ (.unary .not (.ref (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__INITIALIZED__")))) (.seq [(.call (.name "__errObj__") (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.name "__comp__") (.clo "ThrowCompletion" []) [(.ref (.var (.name "__errObj__")))]), (.seq [(.if_ (.typeCheck (.ref (.var (.name "__comp__"))) corpusType_4) (.return_ (.ref (.var (.name "__comp__")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "__comp__")))]), (.return_ (.ref (.var (.temp 3))))])]) (.seq []) false), (.assign (.var (.temp 4)) (.ref (.field (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N")))) (.str "__BOUND_VALUE__")))), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2463 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ModuleEnvironmentRecord].GetThisBinding",
  params := [{ name := "envRec", ty := corpusType_326, optional := false }],
  retTy := corpusType_749,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2464 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ModuleEnvironmentRecord].HasThisBinding",
  params := [{ name := "envRec", ty := corpusType_326, optional := false }],
  retTy := corpusType_690,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2465 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].DefineOwnProperty",
  params := [{ name := "O", ty := corpusType_490, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_211) (.seq [(.call (.temp 0) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Desc")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.ref (.field (.var (.name "O")) (.str "GetOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "current" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "current"))) .undef) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Configurable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Configurable"))) (.bool true))) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Enumerable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Enumerable"))) (.bool false))) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "Desc")))]), (.if_ (.binary .eq (.ref (.var (.temp 5))) (.bool true)) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Writable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Writable"))) (.bool false))) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Value"))) (.seq [(.call (.temp 8) (.clo "SameValue" []) [(.ref (.field (.var (.name "Desc")) (.str "Value"))), (.ref (.field (.var (.name "current")) (.str "Value")))]), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_4) (.return_ (.ref (.var (.temp 8)))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_2466 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].Delete",
  params := [{ name := "O", ty := corpusType_490, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_740,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_211) (.seq [(.call (.temp 0) (.clo "OrdinaryDelete" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.let_ "exports" (.ref (.field (.var (.name "O")) (.str "Exports")))), (.if_ (.contains (.ref (.var (.name "exports"))) (.ref (.var (.name "P")))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2467 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].Get",
  params := [{ name := "O", ty := corpusType_490, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_211) (.seq [(.call (.temp 0) (.clo "OrdinaryGet" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.let_ "exports" (.ref (.field (.var (.name "O")) (.str "Exports")))), (.if_ (.unary .not (.contains (.ref (.var (.name "exports"))) (.ref (.var (.name "P"))))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "m" (.ref (.field (.var (.name "O")) (.str "Module")))), (.call (.temp 2) (.ref (.field (.var (.name "m")) (.str "ResolveExport"))) [(.ref (.var (.name "m"))), (.ref (.var (.name "P")))]), (.let_ "binding" (.ref (.var (.temp 2)))), (.assert (.typeCheck (.ref (.var (.name "binding"))) corpusType_491)), (.let_ "targetModule" (.ref (.field (.var (.name "binding")) (.str "Module")))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "targetModule"))) .undef))), (.if_ (.binary .eq (.ref (.field (.var (.name "binding")) (.str "BindingName"))) (.enum "namespace")) (.seq [(.call (.temp 3) (.clo "GetModuleNamespace" []) [(.ref (.var (.name "targetModule")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.let_ "targetEnv" (.ref (.field (.var (.name "targetModule")) (.str "Environment")))), (.if_ (.binary .eq (.ref (.var (.name "targetEnv"))) (.enum "empty")) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.call (.temp 7) (.ref (.field (.var (.name "targetEnv")) (.str "GetBindingValue"))) [(.ref (.var (.name "targetEnv"))), (.ref (.field (.var (.name "binding")) (.str "BindingName"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)])
}

def corpusFunc_2468 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].GetOwnProperty",
  params := [{ name := "O", ty := corpusType_490, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_750,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_211) (.seq [(.call (.temp 0) (.clo "OrdinaryGetOwnProperty" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "exports" (.ref (.field (.var (.name "O")) (.str "Exports")))), (.if_ (.unary .not (.contains (.ref (.var (.name "exports"))) (.ref (.var (.name "P"))))) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.ref (.field (.var (.name "O")) (.str "Get"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 3)))), (.assign (.var (.temp 4)) (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "value")))), ("Writable", (.bool true)), ("Enumerable", (.bool true)), ("Configurable", (.bool false))])), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2469 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].GetPrototypeOf",
  params := [{ name := "this", ty := corpusType_490, optional := false }],
  retTy := corpusType_751,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.null]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2470 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].HasProperty",
  params := [{ name := "O", ty := corpusType_490, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_740,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_211) (.seq [(.call (.temp 0) (.clo "OrdinaryHasProperty" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.let_ "exports" (.ref (.field (.var (.name "O")) (.str "Exports")))), (.if_ (.contains (.ref (.var (.name "exports"))) (.ref (.var (.name "P")))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2471 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].IsExtensible",
  params := [{ name := "this", ty := corpusType_490, optional := false }],
  retTy := corpusType_752,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2472 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].OwnPropertyKeys",
  params := [{ name := "O", ty := corpusType_490, optional := false }],
  retTy := corpusType_753,
  body := (.seq [(.let_ "exports" (.ref (.field (.var (.name "O")) (.str "Exports")))), (.call (.temp 0) (.clo "OrdinaryOwnPropertyKeys" []) [(.ref (.var (.name "O")))]), (.let_ "symbolKeys" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "exports"))), (.ref (.var (.name "symbolKeys")))])]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2473 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].PreventExtensions",
  params := [{ name := "this", ty := corpusType_490, optional := false }],
  retTy := corpusType_754,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2474 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].Set",
  params := [{ name := "this", ty := corpusType_490, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_752,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2475 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ModuleNamespaceExoticObject].SetPrototypeOf",
  params := [{ name := "O", ty := corpusType_490, optional := false }, { name := "V", ty := corpusType_319, optional := false }],
  retTy := corpusType_740,
  body := (.seq [(.call (.temp 0) (.clo "SetImmutablePrototype" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2476 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ObjectEnvironmentRecord].CreateMutableBinding",
  params := [{ name := "envRec", ty := corpusType_383, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "D", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "bindingObject" (.ref (.field (.var (.name "envRec")) (.str "BindingObject")))), (.call (.temp 0) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "bindingObject"))), (.ref (.var (.name "N"))), (.record "PropertyDescriptor" [("Value", .undef), ("Writable", (.bool true)), ("Enumerable", (.bool true)), ("Configurable", (.ref (.var (.name "D"))))])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2477 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ObjectEnvironmentRecord].DeleteBinding",
  params := [{ name := "envRec", ty := corpusType_383, optional := false }, { name := "N", ty := corpusType_21, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.let_ "bindingObject" (.ref (.field (.var (.name "envRec")) (.str "BindingObject")))), (.call (.temp 0) (.ref (.field (.var (.name "bindingObject")) (.str "Delete"))) [(.ref (.var (.name "bindingObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2478 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ObjectEnvironmentRecord].GetBindingValue",
  params := [{ name := "envRec", ty := corpusType_383, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "S", ty := corpusType_19, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.let_ "bindingObject" (.ref (.field (.var (.name "envRec")) (.str "BindingObject")))), (.call (.temp 0) (.clo "HasProperty" []) [(.ref (.var (.name "bindingObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "value"))) (.bool false)) (.seq [(.if_ (.binary .eq (.ref (.var (.name "S"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "Get" []) [(.ref (.var (.name "bindingObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_2479 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ObjectEnvironmentRecord].HasBinding",
  params := [{ name := "envRec", ty := corpusType_383, optional := false }, { name := "N", ty := corpusType_21, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.let_ "bindingObject" (.ref (.field (.var (.name "envRec")) (.str "BindingObject")))), (.call (.temp 0) (.clo "HasProperty" []) [(.ref (.var (.name "bindingObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "foundBinding" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "foundBinding"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "envRec")) (.str "IsWithEnvironment"))) (.bool false)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "Get" []) [(.ref (.var (.name "bindingObject"))), (.ref (.field (.var (.global "SYMBOL")) (.str "unscopables")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "unscopables" (.ref (.var (.temp 3)))), (.if_ (.typeCheck (.ref (.var (.name "unscopables"))) corpusType_0) (.seq [(.call (.temp 4) (.clo "Get" []) [(.ref (.var (.name "unscopables"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.call (.temp 5) (.clo "ToBoolean" []) [(.ref (.var (.temp 4)))]), (.let_ "blocked" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.ref (.var (.name "blocked"))) (.bool true)) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2480 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ObjectEnvironmentRecord].HasSuperBinding",
  params := [{ name := "envRec", ty := corpusType_383, optional := false }],
  retTy := corpusType_744,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2481 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ObjectEnvironmentRecord].HasThisBinding",
  params := [{ name := "envRec", ty := corpusType_383, optional := false }],
  retTy := corpusType_744,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2482 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ObjectEnvironmentRecord].InitializeBinding",
  params := [{ name := "envRec", ty := corpusType_383, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "V", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "envRec")) (.str "SetMutableBinding"))) [(.ref (.var (.name "envRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "V"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2483 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ObjectEnvironmentRecord].SetMutableBinding",
  params := [{ name := "envRec", ty := corpusType_383, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "S", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "bindingObject" (.ref (.field (.var (.name "envRec")) (.str "BindingObject")))), (.call (.temp 0) (.clo "HasProperty" []) [(.ref (.var (.name "bindingObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "stillExists" (.ref (.var (.temp 0)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "stillExists"))) (.bool false)) (.binary .eq (.ref (.var (.name "S"))) (.bool true))) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "Set" []) [(.ref (.var (.name "bindingObject"))), (.ref (.var (.name "N"))), (.ref (.var (.name "V"))), (.ref (.var (.name "S")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2484 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[ObjectEnvironmentRecord].WithBaseObject",
  params := [{ name := "envRec", ty := corpusType_383, optional := false }],
  retTy := corpusType_460,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "envRec")) (.str "IsWithEnvironment"))) (.bool true)) (.seq [(.return_ (.ref (.field (.var (.name "envRec")) (.str "BindingObject"))))]) (.seq []) false), (.return_ .undef)])
}

def corpusFunc_2485 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].DefineOwnProperty",
  params := [{ name := "O", ty := corpusType_335, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Desc")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2486 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].Delete",
  params := [{ name := "O", ty := corpusType_335, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryDelete" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2487 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].Get",
  params := [{ name := "O", ty := corpusType_335, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryGet" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2488 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].GetOwnProperty",
  params := [{ name := "O", ty := corpusType_335, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_741,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryGetOwnProperty" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2489 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].GetPrototypeOf",
  params := [{ name := "O", ty := corpusType_335, optional := false }],
  retTy := corpusType_755,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryGetPrototypeOf" []) [(.ref (.var (.name "O")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2490 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].HasProperty",
  params := [{ name := "O", ty := corpusType_335, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryHasProperty" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2491 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].IsExtensible",
  params := [{ name := "O", ty := corpusType_335, optional := false }],
  retTy := corpusType_740,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryIsExtensible" []) [(.ref (.var (.name "O")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2492 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].OwnPropertyKeys",
  params := [{ name := "O", ty := corpusType_335, optional := false }],
  retTy := corpusType_753,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryOwnPropertyKeys" []) [(.ref (.var (.name "O")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2493 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].PreventExtensions",
  params := [{ name := "O", ty := corpusType_335, optional := false }],
  retTy := corpusType_754,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryPreventExtensions" []) [(.ref (.var (.name "O")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2494 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].Set",
  params := [{ name := "O", ty := corpusType_335, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "OrdinarySet" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2495 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[OrdinaryObject].SetPrototypeOf",
  params := [{ name := "O", ty := corpusType_335, optional := false }, { name := "V", ty := corpusType_319, optional := false }],
  retTy := corpusType_740,
  body := (.seq [(.call (.temp 0) (.clo "OrdinarySetPrototypeOf" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "V")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2496 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].Call",
  params := [{ name := "O", ty := corpusType_480, optional := false }, { name := "thisArgument", ty := corpusType_11, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "apply")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.clo "Call" []) [(.ref (.var (.name "target"))), (.ref (.var (.name "thisArgument"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "CreateArrayFromList" []) [(.ref (.var (.name "argumentsList")))]), (.let_ "argArray" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target"))), (.ref (.var (.name "thisArgument"))), (.ref (.var (.name "argArray")))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_2497 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].Construct",
  params := [{ name := "O", ty := corpusType_480, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }, { name := "newTarget", ty := corpusType_28, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.call (.temp 1) (.clo "IsConstructor" []) [(.ref (.var (.name "target")))]), (.assert (.binary .eq (.ref (.var (.temp 1))) (.bool true))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 2) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "construct")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 3) (.clo "Construct" []) [(.ref (.var (.name "target"))), (.ref (.var (.name "argumentsList"))), (.ref (.var (.name "newTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.call (.temp 4) (.clo "CreateArrayFromList" []) [(.ref (.var (.name "argumentsList")))]), (.let_ "argArray" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target"))), (.ref (.var (.name "argArray"))), (.ref (.var (.name "newTarget")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "newObj" (.ref (.var (.temp 5)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "newObj"))) corpusType_0)) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "newObj"))) corpusType_4) (.return_ (.ref (.var (.name "newObj")))) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.ref (.var (.name "newObj")))]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_2498 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].DefineOwnProperty",
  params := [{ name := "O", ty := corpusType_480, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "defineProperty")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "target")) (.str "DefineOwnProperty"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Desc")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "FromPropertyDescriptor" []) [(.ref (.var (.name "Desc")))]), (.let_ "descObj" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target"))), (.ref (.var (.name "P"))), (.ref (.var (.name "descObj")))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.call (.temp 5) (.clo "ToBoolean" []) [(.ref (.var (.temp 4)))]), (.let_ "booleanTrapResult" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.ref (.var (.name "booleanTrapResult"))) (.bool false)) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.call (.temp 7) (.ref (.field (.var (.name "target")) (.str "GetOwnProperty"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "targetDesc" (.ref (.var (.temp 7)))), (.call (.temp 8) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "extensibleTarget" (.ref (.var (.temp 8)))), (.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Configurable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Configurable"))) (.bool false))) (.seq [(.let_ "settingConfigFalse" (.bool true))]) (.seq [(.let_ "settingConfigFalse" (.bool false))]) false), (.if_ (.binary .eq (.ref (.var (.name "targetDesc"))) .undef) (.seq [(.if_ (.binary .eq (.ref (.var (.name "extensibleTarget"))) (.bool false)) (.seq [(.call (.temp 9) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 10) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "settingConfigFalse"))) (.bool true)) (.seq [(.call (.temp 11) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 12) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 11)))]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false)]) (.seq [(.call (.temp 13) (.clo "IsCompatiblePropertyDescriptor" []) [(.ref (.var (.name "extensibleTarget"))), (.ref (.var (.name "Desc"))), (.ref (.var (.name "targetDesc")))]), (.if_ (.binary .eq (.ref (.var (.temp 13))) (.bool false)) (.seq [(.call (.temp 14) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 15) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 14)))]), (.return_ (.ref (.var (.temp 15))))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "settingConfigFalse"))) (.bool true)) (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Configurable"))) (.bool true))) (.seq [(.call (.temp 16) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 17) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 16)))]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false), (.call (.temp 18) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "targetDesc")))]), (.if_ (.binary .and (.binary .eq (.ref (.var (.temp 18))) (.bool true)) (.binary .and (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Configurable"))) (.bool false)) (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Writable"))) (.bool true)))) (.seq [(.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Writable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Writable"))) (.bool false))) (.seq [(.call (.temp 19) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 20) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 19)))]), (.return_ (.ref (.var (.temp 20))))]) (.seq []) false)]) (.seq []) false)]) false), (.call (.temp 21) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 21))))])
}

def corpusFunc_2499 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].Delete",
  params := [{ name := "O", ty := corpusType_480, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "deleteProperty")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "target")) (.str "Delete"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.call (.temp 4) (.clo "ToBoolean" []) [(.ref (.var (.temp 3)))]), (.let_ "booleanTrapResult" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "booleanTrapResult"))) (.bool false)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.ref (.field (.var (.name "target")) (.str "GetOwnProperty"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "targetDesc" (.ref (.var (.temp 6)))), (.if_ (.binary .eq (.ref (.var (.name "targetDesc"))) .undef) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Configurable"))) (.bool false)) (.seq [(.call (.temp 8) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 9) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.call (.temp 10) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.let_ "extensibleTarget" (.ref (.var (.temp 10)))), (.if_ (.binary .eq (.ref (.var (.name "extensibleTarget"))) (.bool false)) (.seq [(.call (.temp 11) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 12) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 11)))]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.call (.temp 13) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 13))))])
}

end EsmetaIR
