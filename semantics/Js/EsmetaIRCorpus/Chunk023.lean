import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_2300 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryHasProperty",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "GetOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "hasOwn" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "hasOwn"))) .undef)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.ref (.field (.var (.name "O")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "parent" (.ref (.var (.temp 2)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "parent"))) .null)) (.seq [(.call (.temp 3) (.ref (.field (.var (.name "parent")) (.str "HasProperty"))) [(.ref (.var (.name "parent"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2301 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryIsExtensible",
  params := [{ name := "O", ty := corpusType_0, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.ref (.field (.var (.name "O")) (.str "Extensible"))))])
}

def corpusFunc_2302 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryObjectCreate",
  params := [{ name := "proto", ty := corpusType_319, optional := false }, { name := "additionalInternalSlotsList", ty := corpusType_318, optional := true }],
  retTy := corpusType_0,
  body := (.seq [(.let_ "internalSlotsList" (.list [(.str "Prototype"), (.str "Extensible")])), (.if_ (.exists (.var (.name "additionalInternalSlotsList"))) (.seq [(.call (.temp 0) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "internalSlotsList"))), (.ref (.var (.name "additionalInternalSlotsList")))])]), (.assign (.var (.name "internalSlotsList")) (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "MakeBasicObject" []) [(.ref (.var (.name "internalSlotsList")))]), (.let_ "O" (.ref (.var (.temp 1)))), (.assign (.field (.var (.name "O")) (.str "Prototype")) (.ref (.var (.name "proto")))), (.return_ (.ref (.var (.name "O"))))])
}

def corpusFunc_2303 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryOwnPropertyKeys",
  params := [{ name := "O", ty := corpusType_0, optional := false }],
  retTy := corpusType_107,
  body := (.seq [(.let_ "keys" (.list [])), (.assign (.var (.temp 1)) (.keys (.ref (.field (.var (.name "O")) (.str "__MAP__"))) true)), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "P" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.call (.temp 2) (.clo "__IS_ARRAY_INDEX__" []) [(.ref (.var (.name "P")))]), (.if_ (.ref (.var (.temp 2))) (.seq [(.push (.ref (.var (.name "P"))) (.ref (.var (.name "keys"))) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 4)) (.keys (.ref (.field (.var (.name "O")) (.str "__MAP__"))) false)), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "P" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.call (.temp 5) (.clo "__IS_ARRAY_INDEX__" []) [(.ref (.var (.name "P")))]), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "P"))) corpusType_21) (.unary .not (.ref (.var (.temp 5))))) (.seq [(.push (.ref (.var (.name "P"))) (.ref (.var (.name "keys"))) false)]) (.seq []) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 7)) (.keys (.ref (.field (.var (.name "O")) (.str "__MAP__"))) false)), (.assign (.var (.temp 6)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 6))) (.sizeOf (.ref (.var (.temp 7))))) (.seq [(.let_ "P" (.ref (.field (.var (.temp 7)) (.ref (.var (.temp 6)))))), (.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_211) (.seq [(.push (.ref (.var (.name "P"))) (.ref (.var (.name "keys"))) false)]) (.seq []) false), (.assign (.var (.temp 6)) (.binary .add (.ref (.var (.temp 6))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "keys"))))])
}

def corpusFunc_2304 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryPreventExtensions",
  params := [{ name := "O", ty := corpusType_0, optional := false }],
  retTy := corpusType_690,
  body := (.seq [(.assign (.field (.var (.name "O")) (.str "Extensible")) (.bool false)), (.return_ (.bool true))])
}

def corpusFunc_2305 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinarySet",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "GetOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "ownDesc" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "OrdinarySetWithOwnDescriptor" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V"))), (.ref (.var (.name "Receiver"))), (.ref (.var (.name "ownDesc")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2306 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinarySetPrototypeOf",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "V", ty := corpusType_319, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "current" (.ref (.field (.var (.name "O")) (.str "Prototype")))), (.call (.temp 0) (.clo "SameValue" []) [(.ref (.var (.name "V"))), (.ref (.var (.name "current")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.let_ "extensible" (.ref (.field (.var (.name "O")) (.str "Extensible")))), (.if_ (.binary .eq (.ref (.var (.name "extensible"))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.let_ "p" (.ref (.var (.name "V")))), (.let_ "done" (.bool false)), (.while_ (.binary .eq (.ref (.var (.name "done"))) (.bool false)) (.seq [(.if_ (.binary .eq (.ref (.var (.name "p"))) .null) (.seq [(.assign (.var (.name "done")) (.bool true))]) (.seq [(.call (.temp 1) (.clo "SameValue" []) [(.ref (.var (.name "p"))), (.ref (.var (.name "O")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool false))]) (.seq [(.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "p")) (.str "GetPrototypeOf"))) (.clo "Record[OrdinaryObject].GetPrototypeOf" []))) (.seq [(.assign (.var (.name "done")) (.bool true))]) (.seq [(.assign (.var (.name "p")) (.ref (.field (.var (.name "p")) (.str "Prototype"))))]) false)]) false)]) false)])), (.assign (.field (.var (.name "O")) (.str "Prototype")) (.ref (.var (.name "V")))), (.return_ (.bool true))])
}

def corpusFunc_2307 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinarySetWithOwnDescriptor",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }, { name := "ownDesc", ty := corpusType_459, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "ownDesc"))) .undef) (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "parent" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "parent"))) .null)) (.seq [(.call (.temp 1) (.ref (.field (.var (.name "parent")) (.str "Set"))) [(.ref (.var (.name "parent"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)]) (.seq []) false), (.assign (.var (.name "ownDesc")) (.record "PropertyDescriptor" [("Value", .undef), ("Writable", (.bool true)), ("Enumerable", (.bool true)), ("Configurable", (.bool true))]))]) (.seq []) false), (.call (.temp 2) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "ownDesc")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "ownDesc")) (.str "Writable"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "Receiver"))) corpusType_0)) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.ref (.field (.var (.name "Receiver")) (.str "GetOwnProperty"))) [(.ref (.var (.name "Receiver"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "existingDescriptor" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.ref (.var (.name "existingDescriptor"))) .undef) (.seq [(.assert (.unary .not (.exists (.field (.field (.var (.name "Receiver")) (.str "__MAP__")) (.ref (.var (.name "P"))))))), (.call (.temp 6) (.clo "CreateDataProperty" []) [(.ref (.var (.name "Receiver"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)]) (.seq []) false), (.call (.temp 7) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "existingDescriptor")))]), (.if_ (.binary .eq (.ref (.var (.temp 7))) (.bool true)) (.seq [(.call (.temp 8) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "existingDescriptor")) (.str "Writable"))) (.bool false)) (.seq [(.call (.temp 9) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.let_ "valueDesc" (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "V"))))])), (.call (.temp 10) (.ref (.field (.var (.name "Receiver")) (.str "DefineOwnProperty"))) [(.ref (.var (.name "Receiver"))), (.ref (.var (.name "P"))), (.ref (.var (.name "valueDesc")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.return_ (.ref (.var (.temp 10)))) false)]) (.seq []) false), (.call (.temp 11) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "ownDesc")))]), (.assert (.binary .eq (.ref (.var (.temp 11))) (.bool true))), (.let_ "setter" (.ref (.field (.var (.name "ownDesc")) (.str "Set")))), (.if_ (.binary .eq (.ref (.var (.name "setter"))) .undef) (.seq [(.call (.temp 12) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.call (.temp 13) (.clo "Call" []) [(.ref (.var (.name "setter"))), (.ref (.var (.name "Receiver"))), (.list [(.ref (.var (.name "V")))])]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))) false), (.call (.temp 14) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 14))))])
}

def corpusFunc_2308 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryToPrimitive",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "hint", ty := corpusType_691, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "hint"))) (.enum "string")) (.seq [(.let_ "methodNames" (.list [(.str "toString"), (.str "valueOf")]))]) (.seq [(.let_ "methodNames" (.list [(.str "valueOf"), (.str "toString")]))]) false), (.assign (.var (.temp 1)) (.ref (.var (.name "methodNames")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "name" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.call (.temp 2) (.clo "Get" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "name")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "method" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "IsCallable" []) [(.ref (.var (.name "method")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.call (.temp 4) (.clo "Call" []) [(.ref (.var (.name "method"))), (.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 4)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "result"))) corpusType_0)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2309 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ParenthesizedExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_692, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2310 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ParenthesizedExpression[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_692, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2311 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ParenthesizedExpression[0,0].NamedEvaluation",
  params := [{ name := "this", ty := corpusType_692, optional := false }, { name := "name", ty := corpusType_72, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.call (.temp 0) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool true))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "name")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2312 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ParseHexOctet",
  params := [{ name := "string", ty := corpusType_21, optional := false }, { name := "position", ty := corpusType_22, optional := false }],
  retTy := corpusType_693,
  body := (.seq [(.let_ "len" (.sizeOf (.ref (.var (.name "string"))))), (.assert (.unary .not (.binary .lt (.ref (.var (.name "len"))) (.binary .add (.ref (.var (.name "position"))) (.math { num := 2, den := 1 }))))), (.let_ "hexDigits" (.substring (.ref (.var (.name "string"))) (.ref (.var (.name "position"))) (some (.binary .add (.ref (.var (.name "position"))) (.math { num := 2, den := 1 }))))), (.let_ "parseResult" (.parse (.ref (.var (.name "hexDigits"))) (.grammarSymbol "HexDigits" [false]))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "parseResult"))) corpusType_114)) (.seq [(.return_ (.ref (.var (.name "parseResult"))))]) (.seq []) false), (.sdoCall (.temp 0) (.ref (.var (.name "parseResult"))) "MV" []), (.let_ "n" (.ref (.var (.temp 0)))), (.assert (.unary .not (.binary .or (.binary .lt (.ref (.var (.name "n"))) (.math { num := 0, den := 1 })) (.binary .lt (.math { num := 255, den := 1 }) (.ref (.var (.name "n"))))))), (.return_ (.ref (.var (.name "n"))))])
}

def corpusFunc_2313 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ParseJSON",
  params := [{ name := "text", ty := corpusType_21, optional := false }],
  retTy := corpusType_694,
  body := (.seq [(.expr (.yet "If StringToCodePoints(_text_) is not a valid JSON text as specified in ECMA-404, throw a *SyntaxError* exception.")), (.let_ "scriptString" (.variadic .concat [(.str "("), (.ref (.var (.name "text"))), (.str ");")])), (.let_ "script" (.parse (.ref (.var (.name "scriptString"))) (.grammarSymbol "Script" []))), .nop, (.assert (.typeCheck (.ref (.var (.name "script"))) corpusType_114)), (.sdoCall (.temp 0) (.ref (.var (.name "script"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "result" (.ref (.var (.temp 0)))), .nop, (.assert (.yet "_result_ is either a String, a Number, a Boolean, an Object that is defined by either an |ArrayLiteral| or an |ObjectLiteral|, or *null*")), (.assign (.var (.temp 1)) (.record "" [("ParseNode", (.ref (.var (.name "script")))), ("Value", (.ref (.var (.name "result"))))])), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2314 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ParseJSONModule",
  params := [{ name := "source", ty := corpusType_21, optional := false }],
  retTy := corpusType_695,
  body := (.seq [(.call (.temp 0) (.clo "ParseJSON" []) [(.ref (.var (.name "source")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "parseResult" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "CreateDefaultExportSyntheticModule" []) [(.ref (.field (.var (.name "parseResult")) (.str "Value")))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2315 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ParseModule",
  params := [{ name := "sourceText", ty := corpusType_289, optional := false }, { name := "realm", ty := corpusType_7, optional := false }, { name := "hostDefined", ty := corpusType_360, optional := false }],
  retTy := corpusType_696,
  body := (.seq [(.let_ "body" (.parse (.ref (.var (.name "sourceText"))) (.grammarSymbol "Module" []))), (.if_ (.typeCheck (.ref (.var (.name "body"))) corpusType_324) (.seq [(.return_ (.ref (.var (.name "body"))))]) (.seq []) false), (.sdoCall (.temp 0) (.ref (.var (.name "body"))) "ModuleRequests" []), (.let_ "requestedModules" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.var (.name "body"))) "ImportEntries" []), (.let_ "importEntries" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ImportedLocalNames" []) [(.ref (.var (.name "importEntries")))]), (.let_ "importedBoundNames" (.ref (.var (.temp 2)))), (.let_ "indirectExportEntries" (.list [])), (.let_ "localExportEntries" (.list [])), (.let_ "starExportEntries" (.list [])), (.sdoCall (.temp 3) (.ref (.var (.name "body"))) "ExportEntries" []), (.let_ "exportEntries" (.ref (.var (.temp 3)))), (.assign (.var (.temp 5)) (.ref (.var (.name "exportEntries")))), (.assign (.var (.temp 4)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 4))) (.sizeOf (.ref (.var (.temp 5))))) (.seq [(.let_ "ee" (.ref (.field (.var (.temp 5)) (.ref (.var (.temp 4)))))), (.if_ (.typeCheck (.ref (.var (.name "ee"))) corpusType_697) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "ee")) (.str "ModuleRequest"))) .null) (.seq [(.if_ (.unary .not (.contains (.ref (.var (.name "importedBoundNames"))) (.ref (.field (.var (.name "ee")) (.str "LocalName"))))) (.seq [(.push (.ref (.var (.name "ee"))) (.ref (.var (.name "localExportEntries"))) false)]) (.seq [.nop, (.expr (.yet "Let _ie_ be the element of _importEntries_ whose [[LocalName]] is _ee_.[[LocalName]].")), (.if_ (.binary .eq (.ref (.field (.var (.name "ie")) (.str "ImportName"))) (.enum "namespace-object")) (.seq [.nop, (.push (.record "ExportEntryRecord" [("ModuleRequest", (.ref (.field (.var (.name "ie")) (.str "ModuleRequest")))), ("ImportName", (.enum "all")), ("LocalName", .null), ("ExportName", (.ref (.field (.var (.name "ee")) (.str "ExportName"))))]) (.ref (.var (.name "indirectExportEntries"))) false)]) (.seq [.nop, (.push (.record "ExportEntryRecord" [("ModuleRequest", (.ref (.field (.var (.name "ie")) (.str "ModuleRequest")))), ("ImportName", (.ref (.field (.var (.name "ie")) (.str "ImportName")))), ("LocalName", .null), ("ExportName", (.ref (.field (.var (.name "ee")) (.str "ExportName"))))]) (.ref (.var (.name "indirectExportEntries"))) false)]) false)]) false)]) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "ee")) (.str "ImportName"))) (.enum "all-but-default")) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "ee")) (.str "ExportName"))) .null)), (.push (.ref (.var (.name "ee"))) (.ref (.var (.name "starExportEntries"))) false)]) (.seq [(.push (.ref (.var (.name "ee"))) (.ref (.var (.name "indirectExportEntries"))) false)]) false)]) false)]) (.seq []) false), (.assign (.var (.temp 4)) (.binary .add (.ref (.var (.temp 4))) (.math { num := 1, den := 1 })))])), (.sdoCall (.temp 6) (.ref (.var (.name "body"))) "Contains" [(.str "await")]), (.let_ "async" (.ref (.var (.temp 6)))), (.return_ (.record "SourceTextModuleRecord" [("Evaluate", (.clo "Record[CyclicModuleRecord].Evaluate" [])), ("ExecuteModule", (.clo "Record[SourceTextModuleRecord].ExecuteModule" [])), ("GetExportedNames", (.clo "Record[SourceTextModuleRecord].GetExportedNames" [])), ("InitializeEnvironment", (.clo "Record[SourceTextModuleRecord].InitializeEnvironment" [])), ("Link", (.clo "Record[CyclicModuleRecord].Link" [])), ("LoadRequestedModules", (.clo "Record[CyclicModuleRecord].LoadRequestedModules" [])), ("ResolveExport", (.clo "Record[SourceTextModuleRecord].ResolveExport" [])), ("Realm", (.ref (.var (.name "realm")))), ("Environment", (.enum "empty")), ("Namespace", (.enum "empty")), ("CycleRoot", (.enum "empty")), ("HasTLA", (.ref (.var (.name "async")))), ("AsyncEvaluationOrder", (.enum "unset")), ("TopLevelCapability", (.enum "empty")), ("AsyncParentModules", (.list [])), ("PendingAsyncDependencies", (.enum "empty")), ("Status", (.enum "new")), ("EvaluationError", (.enum "empty")), ("HostDefined", (.ref (.var (.name "hostDefined")))), ("ECMAScriptCode", (.ref (.var (.name "body")))), ("Context", (.enum "empty")), ("ImportMeta", (.enum "empty")), ("RequestedModules", (.ref (.var (.name "requestedModules")))), ("LoadedModules", (.list [])), ("ImportEntries", (.ref (.var (.name "importEntries")))), ("LocalExportEntries", (.ref (.var (.name "localExportEntries")))), ("IndirectExportEntries", (.ref (.var (.name "indirectExportEntries")))), ("StarExportEntries", (.ref (.var (.name "starExportEntries")))), ("DFSAncestorIndex", (.enum "empty"))]))])
}

def corpusFunc_2316 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ParsePattern",
  params := [{ name := "patternText", ty := corpusType_299, optional := false }, { name := "u", ty := corpusType_19, optional := false }, { name := "v", ty := corpusType_19, optional := false }],
  retTy := corpusType_698,
  body := (.seq [(.if_ (.binary .and (.binary .eq (.ref (.var (.name "v"))) (.bool true)) (.binary .eq (.ref (.var (.name "u"))) (.bool true))) (.seq [(.expr (.yet "Let _parseResult_ be a List containing one or more *SyntaxError* objects."))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "v"))) (.bool true)) (.seq [(.expr (.yet "Let _parseResult_ be ParseText(_patternText_, |Pattern[+UnicodeMode, +UnicodeSetsMode, +NamedCaptureGroups]|)."))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "u"))) (.bool true)) (.seq [(.expr (.yet "Let _parseResult_ be ParseText(_patternText_, |Pattern[+UnicodeMode, ~UnicodeSetsMode, +NamedCaptureGroups]|)."))]) (.seq [(.expr (.yet "Let _parseResult_ be ParseText(_patternText_, |Pattern[~UnicodeMode, ~UnicodeSetsMode, +NamedCaptureGroups]|)."))]) false)]) false)]) false), (.return_ (.ref (.var (.name "parseResult"))))])
}

def corpusFunc_2317 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ParseScript",
  params := [{ name := "sourceText", ty := corpusType_289, optional := false }, { name := "realm", ty := corpusType_7, optional := false }, { name := "hostDefined", ty := corpusType_360, optional := false }],
  retTy := corpusType_699,
  body := (.seq [(.let_ "script" (.parse (.ref (.var (.name "sourceText"))) (.grammarSymbol "Script" []))), (.if_ (.typeCheck (.ref (.var (.name "script"))) corpusType_324) (.seq [(.return_ (.ref (.var (.name "script"))))]) (.seq []) false), (.return_ (.record "ScriptRecord" [("Realm", (.ref (.var (.name "realm")))), ("ECMAScriptCode", (.ref (.var (.name "script")))), ("LoadedModules", (.list [])), ("HostDefined", (.ref (.var (.name "hostDefined"))))]))])
}

def corpusFunc_2318 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ParseText",
  params := [{ name := "sourceText", ty := corpusType_700, optional := false }, { name := "goalSymbol", ty := corpusType_701, optional := false }],
  retTy := corpusType_698,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "sourceText"))) corpusType_21) (.seq [(.call (.temp 0) (.clo "StringToCodePoints" []) [(.ref (.var (.name "sourceText")))]), (.assign (.var (.name "sourceText")) (.ref (.var (.temp 0))))]) (.seq []) false), (.expr (.yet "Attempt to parse _sourceText_ using _goalSymbol_ as the goal symbol, and analyse the parse result for any early error conditions. Parsing and early error detection may be interleaved in an implementation-defined manner.")), (.expr (.yet "If the parse succeeded and no early errors were found, return the Parse Node (an instance of _goalSymbol_) at the root of the parse tree resulting from the parse.")), (.expr (.yet "Return a List of one or more *SyntaxError* objects representing the parsing errors and/or early errors. If more than one parsing error or early error is present, the number and ordering of error objects in the list is implementation-defined, but at least one must be present."))])
}

def corpusFunc_2319 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ParseTimeZoneOffsetString",
  params := [{ name := "offsetString", ty := corpusType_21, optional := false }],
  retTy := corpusType_23,
  body := (.seq [(.let_ "parseResult" (.parse (.ref (.var (.name "offsetString"))) (.grammarSymbol "UTCOffset" []))), (.assert (.unary .not (.typeCheck (.ref (.var (.name "parseResult"))) corpusType_324))), (.assert (.yet "_parseResult_ contains a |ASCIISign| Parse Node")), (.expr (.yet "Let _parsedSign_ be the source text matched by the |ASCIISign| Parse Node contained within _parseResult_.")), (.if_ (.yet "_parsedSign_ is the single code point U+002D (HYPHEN-MINUS)") (.seq [(.let_ "sign" (.unary .neg (.math { num := 1, den := 1 })))]) (.seq [(.let_ "sign" (.math { num := 1, den := 1 }))]) false), .nop, (.assert (.yet "_parseResult_ contains an |Hour| Parse Node")), (.expr (.yet "Let _parsedHours_ be the source text matched by the |Hour| Parse Node contained within _parseResult_.")), (.call (.temp 0) (.clo "CodePointsToString" []) [(.ref (.var (.name "parsedHours")))]), (.call (.temp 1) (.clo "StringToNumber" []) [(.ref (.var (.temp 0)))]), (.let_ "hours" (.convert .toMath (.ref (.var (.temp 1))))), (.if_ (.yet "_parseResult_ does not contain a |MinuteSecond| Parse Node") (.seq [(.let_ "minutes" (.math { num := 0, den := 1 }))]) (.seq [(.expr (.yet "Let _parsedMinutes_ be the source text matched by the first |MinuteSecond| Parse Node contained within _parseResult_.")), (.call (.temp 2) (.clo "CodePointsToString" []) [(.ref (.var (.name "parsedMinutes")))]), (.call (.temp 3) (.clo "StringToNumber" []) [(.ref (.var (.temp 2)))]), (.let_ "minutes" (.convert .toMath (.ref (.var (.temp 3)))))]) false), (.if_ (.yet "_parseResult_ does not contain two |MinuteSecond| Parse Nodes") (.seq [(.let_ "seconds" (.math { num := 0, den := 1 }))]) (.seq [(.expr (.yet "Let _parsedSeconds_ be the source text matched by the second |MinuteSecond| Parse Node contained within _parseResult_.")), (.call (.temp 4) (.clo "CodePointsToString" []) [(.ref (.var (.name "parsedSeconds")))]), (.call (.temp 5) (.clo "StringToNumber" []) [(.ref (.var (.temp 4)))]), (.let_ "seconds" (.convert .toMath (.ref (.var (.temp 5)))))]) false), (.if_ (.yet "_parseResult_ does not contain a |TemporalDecimalFraction| Parse Node") (.seq [(.let_ "nanoseconds" (.math { num := 0, den := 1 }))]) (.seq [(.expr (.yet "Let _parsedFraction_ be the source text matched by the |TemporalDecimalFraction| Parse Node contained within _parseResult_.")), (.call (.temp 6) (.clo "CodePointsToString" []) [(.ref (.var (.name "parsedFraction")))]), (.let_ "fraction" (.variadic .concat [(.ref (.var (.temp 6))), (.str "000000000")])), (.let_ "nanosecondsString" (.substring (.ref (.var (.name "fraction"))) (.math { num := 1, den := 1 }) (some (.math { num := 10, den := 1 })))), (.call (.temp 7) (.clo "StringToNumber" []) [(.ref (.var (.name "nanosecondsString")))]), (.let_ "nanoseconds" (.convert .toMath (.ref (.var (.temp 7)))))]) false), (.return_ (.binary .mul (.ref (.var (.name "sign"))) (.binary .add (.binary .mul (.binary .add (.binary .mul (.binary .add (.binary .mul (.ref (.var (.name "hours"))) (.math { num := 60, den := 1 })) (.ref (.var (.name "minutes")))) (.math { num := 60, den := 1 })) (.ref (.var (.name "seconds")))) (.binary .pow (.math { num := 10, den := 1 }) (.math { num := 9, den := 1 }))) (.ref (.var (.name "nanoseconds"))))))])
}

def corpusFunc_2320 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Pattern[0,0].CompilePattern",
  params := [{ name := "this", ty := corpusType_702, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_703,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.enum "forward")]), (.let_ "m" (.ref (.var (.temp 0)))), (.return_ (.clo "Pattern[0,0].CompilePattern:clo0" ["rer", "m"]))])
}

def corpusFunc_2321 : Func :=
{
  main := false,
  kind := .clo,
  name := "Pattern[0,0].CompilePattern:clo0",
  params := [{ name := "Input", ty := corpusType_17, optional := false }, { name := "index", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.assert (.yet "_Input_ is a List of characters")), (.assert (.unary .not (.binary .or (.binary .lt (.ref (.var (.name "index"))) (.math { num := 0, den := 1 })) (.binary .lt (.sizeOf (.ref (.var (.name "Input")))) (.ref (.var (.name "index"))))))), (.expr (.yet "Let _c_ be a new MatcherContinuation with parameters (_y_) that captures nothing and performs the following steps when called:\n  1. Assert: _y_ is a Match State.\n  1. Return _y_.")), (.expr (.yet "Let _cap_ be a List of _rer_.[[CapturingGroupsCount]] *undefined* values, indexed 1 through _rer_.[[CapturingGroupsCount]].")), (.let_ "x" (.record "MatchState" [("Input", (.ref (.var (.name "Input")))), ("EndIndex", (.ref (.var (.name "index")))), ("Captures", (.ref (.var (.name "cap"))))])), (.call (.temp 0) (.ref (.var (.name "m"))) [(.ref (.var (.name "x"))), (.ref (.var (.name "c")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2322 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PerformEval",
  params := [{ name := "x", ty := corpusType_11, optional := false }, { name := "strictCaller", ty := corpusType_19, optional := false }, { name := "direct", ty := corpusType_19, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.assert (.yet "If _direct_ is *false*, then _strictCaller_ is also *false*")), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "x"))) corpusType_21)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "x"))) corpusType_4) (.return_ (.ref (.var (.name "x")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "x")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.let_ "evalRealm" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), .nop, (.call (.temp 1) (.clo "HostEnsureCanCompileStrings" []) [(.ref (.var (.name "evalRealm"))), (.list []), (.ref (.var (.name "x"))), (.ref (.var (.name "direct")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "inFunction" (.bool false)), (.let_ "inMethod" (.bool false)), (.let_ "inDerivedConstructor" (.bool false)), (.let_ "inClassFieldInitializer" (.bool false)), (.if_ (.binary .eq (.ref (.var (.name "direct"))) (.bool true)) (.seq [(.call (.temp 2) (.clo "GetThisEnvironment" []) []), (.let_ "thisEnvRec" (.ref (.var (.temp 2)))), (.if_ (.typeCheck (.ref (.var (.name "thisEnvRec"))) corpusType_170) (.seq [(.let_ "F" (.ref (.field (.var (.name "thisEnvRec")) (.str "FunctionObject")))), (.assign (.var (.name "inFunction")) (.bool true)), (.call (.temp 3) (.ref (.field (.var (.name "thisEnvRec")) (.str "HasSuperBinding"))) [(.ref (.var (.name "thisEnvRec")))]), (.assign (.var (.name "inMethod")) (.ref (.var (.temp 3)))), (.if_ (.binary .eq (.ref (.field (.var (.name "F")) (.str "ConstructorKind"))) (.enum "derived")) (.seq [(.assign (.var (.name "inDerivedConstructor")) (.bool true))]) (.seq []) false), (.let_ "classFieldInitializerName" (.ref (.field (.var (.name "F")) (.str "ClassFieldInitializerName")))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "classFieldInitializerName"))) (.enum "empty"))) (.seq [(.assign (.var (.name "inClassFieldInitializer")) (.bool true))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.let_ "script" (.parse (.ref (.var (.name "x"))) (.grammarSymbol "Script" []))), (.if_ (.typeCheck (.ref (.var (.name "script"))) corpusType_324) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.sdoCall (.temp 6) (.ref (.var (.name "script"))) "Contains" [(.grammarSymbol "ScriptBody" [])]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool false)) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.let_ "body" (.ref (.field (.var (.name "script")) (.str "ScriptBody")))), (.assign (.var (.temp 8)) (.binary .eq (.ref (.var (.name "inFunction"))) (.bool false))), (.if_ (.ref (.var (.temp 8))) (.seq [(.sdoCall (.temp 9) (.ref (.var (.name "body"))) "Contains" [(.grammarSymbol "NewTarget" [])]), (.assign (.var (.temp 8)) (.ref (.var (.temp 9))))]) (.seq []) false), (.if_ (.ref (.var (.temp 8))) (.seq [(.call (.temp 10) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 11) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.assign (.var (.temp 12)) (.binary .eq (.ref (.var (.name "inMethod"))) (.bool false))), (.if_ (.ref (.var (.temp 12))) (.seq [(.sdoCall (.temp 13) (.ref (.var (.name "body"))) "Contains" [(.grammarSymbol "SuperProperty" [])]), (.assign (.var (.temp 12)) (.ref (.var (.temp 13))))]) (.seq []) false), (.if_ (.ref (.var (.temp 12))) (.seq [(.call (.temp 14) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 15) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 14)))]), (.return_ (.ref (.var (.temp 15))))]) (.seq []) false), (.assign (.var (.temp 16)) (.binary .eq (.ref (.var (.name "inDerivedConstructor"))) (.bool false))), (.if_ (.ref (.var (.temp 16))) (.seq [(.sdoCall (.temp 17) (.ref (.var (.name "body"))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.assign (.var (.temp 16)) (.ref (.var (.temp 17))))]) (.seq []) false), (.if_ (.ref (.var (.temp 16))) (.seq [(.call (.temp 18) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 19) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 18)))]), (.return_ (.ref (.var (.temp 19))))]) (.seq []) false), (.assign (.var (.temp 20)) (.binary .eq (.ref (.var (.name "inClassFieldInitializer"))) (.bool true))), (.if_ (.ref (.var (.temp 20))) (.seq [(.sdoCall (.temp 21) (.ref (.var (.name "body"))) "ContainsArguments" []), (.assign (.var (.temp 20)) (.binary .eq (.ref (.var (.temp 21))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 20))) (.seq [(.call (.temp 22) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 23) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 22)))]), (.return_ (.ref (.var (.temp 23))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "strictCaller"))) (.bool true)) (.seq [(.let_ "strictEval" (.bool true))]) (.seq [(.sdoCall (.temp 24) (.ref (.var (.name "script"))) "ScriptIsStrict" []), (.let_ "strictEval" (.ref (.var (.temp 24))))]) false), (.let_ "runningContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), .nop, (.if_ (.binary .eq (.ref (.var (.name "direct"))) (.bool true)) (.seq [(.call (.temp 25) (.clo "NewDeclarativeEnvironment" []) [(.ref (.field (.var (.name "runningContext")) (.str "LexicalEnvironment")))]), (.let_ "lexEnv" (.ref (.var (.temp 25)))), (.let_ "varEnv" (.ref (.field (.var (.name "runningContext")) (.str "VariableEnvironment")))), (.let_ "privateEnv" (.ref (.field (.var (.name "runningContext")) (.str "PrivateEnvironment"))))]) (.seq [(.call (.temp 26) (.clo "NewDeclarativeEnvironment" []) [(.ref (.field (.var (.name "evalRealm")) (.str "GlobalEnv")))]), (.let_ "lexEnv" (.ref (.var (.temp 26)))), (.let_ "varEnv" (.ref (.field (.var (.name "evalRealm")) (.str "GlobalEnv")))), (.let_ "privateEnv" .null)]) false), (.if_ (.binary .eq (.ref (.var (.name "strictEval"))) (.bool true)) (.seq [(.assign (.var (.name "varEnv")) (.ref (.var (.name "lexEnv"))))]) (.seq []) false), .nop, (.let_ "evalContext" (.record "ExecutionContext" [])), (.assign (.field (.var (.name "evalContext")) (.str "Function")) .null), (.assign (.field (.var (.name "evalContext")) (.str "Realm")) (.ref (.var (.name "evalRealm")))), (.assign (.field (.var (.name "evalContext")) (.str "ScriptOrModule")) (.ref (.field (.var (.name "runningContext")) (.str "ScriptOrModule")))), (.assign (.field (.var (.name "evalContext")) (.str "VariableEnvironment")) (.ref (.var (.name "varEnv")))), (.assign (.field (.var (.name "evalContext")) (.str "LexicalEnvironment")) (.ref (.var (.name "lexEnv")))), (.assign (.field (.var (.name "evalContext")) (.str "PrivateEnvironment")) (.ref (.var (.name "privateEnv")))), (.push (.ref (.var (.name "evalContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.call (.temp 27) (.clo "EvalDeclarationInstantiation" []) [(.ref (.var (.name "body"))), (.ref (.var (.name "varEnv"))), (.ref (.var (.name "lexEnv"))), (.ref (.var (.name "privateEnv"))), (.ref (.var (.name "strictEval")))]), (.call (.temp 28) (.clo "Completion" []) [(.ref (.var (.temp 27)))]), (.let_ "result" (.ref (.var (.temp 28)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal"))) (.seq [(.sdoCall (.temp 29) (.ref (.var (.name "body"))) "Evaluation" []), (.call (.temp 30) (.clo "Completion" []) [(.ref (.var (.temp 29)))]), (.assign (.var (.name "result")) (.ref (.var (.temp 30))))]) (.seq []) false), (.if_ (.binary .and (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal"))) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Value"))) (.enum "empty"))) (.seq [(.call (.temp 31) (.clo "NormalCompletion" []) [.undef]), (.assign (.var (.name "result")) (.ref (.var (.temp 31))))]) (.seq []) false), (.pop (.temp 32) (.ref (.var (.global "EXECUTION_STACK"))) true), .nop, (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)])
}

def corpusFunc_2323 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PerformPromiseAll",
  params := [{ name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "constructor", ty := corpusType_28, optional := false }, { name := "resultCapability", ty := corpusType_111, optional := false }, { name := "promiseResolve", ty := corpusType_2, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.let_ "values" (.list [])), .nop, (.let_ "remainingElementsCount" (.record "" [("Value", (.math { num := 1, den := 1 }))])), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.bool true) (.seq [(.call (.temp 0) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.assign (.field (.var (.name "remainingElementsCount")) (.str "Value")) (.binary .sub (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .equal (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 1) (.clo "CreateArrayFromList" []) [(.ref (.var (.name "values")))]), (.let_ "valuesArray" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "Call" []) [(.ref (.field (.var (.name "resultCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.var (.name "valuesArray")))])]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false)]) (.seq []) false), (.assign (.var (.temp 3)) (.ref (.field (.var (.name "resultCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.push .undef (.ref (.var (.name "values"))) false), (.call (.temp 5) (.clo "Call" []) [(.ref (.var (.name "promiseResolve"))), (.ref (.var (.name "constructor"))), (.list [(.ref (.var (.name "next")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "nextPromise" (.ref (.var (.temp 5)))), (.let_ "fulfilledSteps" (.clo "PerformPromiseAll:clo0" ["values", "resultCapability", "remainingElementsCount"])), (.call (.temp 6) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "fulfilledSteps"))), (.math { num := 1, den := 1 }), (.str ""), (.list [(.str "AlreadyCalled"), (.str "Index")])]), (.let_ "onFulfilled" (.ref (.var (.temp 6)))), (.assign (.field (.var (.name "onFulfilled")) (.str "AlreadyCalled")) (.bool false)), (.assign (.field (.var (.name "onFulfilled")) (.str "Index")) (.ref (.var (.name "index")))), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))), (.assign (.field (.var (.name "remainingElementsCount")) (.str "Value")) (.binary .add (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 1, den := 1 }))), (.call (.temp 7) (.clo "Invoke" []) [(.ref (.var (.name "nextPromise"))), (.str "then"), (.list [(.ref (.var (.name "onFulfilled"))), (.ref (.field (.var (.name "resultCapability")) (.str "Reject")))])]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false)]))])
}

def corpusFunc_2324 : Func :=
{
  main := false,
  kind := .clo,
  name := "PerformPromiseAll:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "value") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "value"))]) (.let_ "value" .undef) false), (.let_ "F" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Function")))), (.if_ (.binary .eq (.ref (.field (.var (.name "F")) (.str "AlreadyCalled"))) (.bool true)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.assign (.field (.var (.name "F")) (.str "AlreadyCalled")) (.bool true)), (.let_ "thisIndex" (.ref (.field (.var (.name "F")) (.str "Index")))), (.assign (.field (.var (.name "values")) (.ref (.var (.name "thisIndex")))) (.ref (.var (.name "value")))), (.assign (.field (.var (.name "remainingElementsCount")) (.str "Value")) (.binary .sub (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .equal (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 1) (.clo "CreateArrayFromList" []) [(.ref (.var (.name "values")))]), (.let_ "valuesArray" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "Call" []) [(.ref (.field (.var (.name "resultCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.var (.name "valuesArray")))])]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2325 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PerformPromiseAllSettled",
  params := [{ name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "constructor", ty := corpusType_28, optional := false }, { name := "resultCapability", ty := corpusType_111, optional := false }, { name := "promiseResolve", ty := corpusType_2, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.let_ "values" (.list [])), .nop, (.let_ "remainingElementsCount" (.record "" [("Value", (.math { num := 1, den := 1 }))])), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.bool true) (.seq [(.call (.temp 0) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.assign (.field (.var (.name "remainingElementsCount")) (.str "Value")) (.binary .sub (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .equal (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 1) (.clo "CreateArrayFromList" []) [(.ref (.var (.name "values")))]), (.let_ "valuesArray" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "Call" []) [(.ref (.field (.var (.name "resultCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.var (.name "valuesArray")))])]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false)]) (.seq []) false), (.assign (.var (.temp 3)) (.ref (.field (.var (.name "resultCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.push .undef (.ref (.var (.name "values"))) false), (.call (.temp 5) (.clo "Call" []) [(.ref (.var (.name "promiseResolve"))), (.ref (.var (.name "constructor"))), (.list [(.ref (.var (.name "next")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "nextPromise" (.ref (.var (.temp 5)))), (.let_ "alreadyCalled" (.record "" [("Value", (.bool false))])), (.let_ "fulfilledSteps" (.clo "PerformPromiseAllSettled:clo0" ["values", "resultCapability", "remainingElementsCount"])), (.call (.temp 6) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "fulfilledSteps"))), (.math { num := 1, den := 1 }), (.str ""), (.list [(.str "AlreadyCalled"), (.str "Index")])]), (.let_ "onFulfilled" (.ref (.var (.temp 6)))), (.assign (.field (.var (.name "onFulfilled")) (.str "AlreadyCalled")) (.ref (.var (.name "alreadyCalled")))), (.assign (.field (.var (.name "onFulfilled")) (.str "Index")) (.ref (.var (.name "index")))), (.let_ "rejectedSteps" (.clo "PerformPromiseAllSettled:clo1" ["values", "resultCapability", "remainingElementsCount"])), (.call (.temp 7) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "rejectedSteps"))), (.math { num := 1, den := 1 }), (.str ""), (.list [(.str "AlreadyCalled"), (.str "Index")])]), (.let_ "onRejected" (.ref (.var (.temp 7)))), (.assign (.field (.var (.name "onRejected")) (.str "AlreadyCalled")) (.ref (.var (.name "alreadyCalled")))), (.assign (.field (.var (.name "onRejected")) (.str "Index")) (.ref (.var (.name "index")))), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))), (.assign (.field (.var (.name "remainingElementsCount")) (.str "Value")) (.binary .add (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 1, den := 1 }))), (.call (.temp 8) (.clo "Invoke" []) [(.ref (.var (.name "nextPromise"))), (.str "then"), (.list [(.ref (.var (.name "onFulfilled"))), (.ref (.var (.name "onRejected")))])]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false)]))])
}

def corpusFunc_2326 : Func :=
{
  main := false,
  kind := .clo,
  name := "PerformPromiseAllSettled:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "value") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "value"))]) (.let_ "value" .undef) false), (.let_ "F" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Function")))), (.if_ (.binary .eq (.ref (.field (.field (.var (.name "F")) (.str "AlreadyCalled")) (.str "Value"))) (.bool true)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.assign (.field (.field (.var (.name "F")) (.str "AlreadyCalled")) (.str "Value")) (.bool true)), (.call (.temp 1) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "obj" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "status"), (.str "fulfilled")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.call (.temp 3) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "value"), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.let_ "thisIndex" (.ref (.field (.var (.name "F")) (.str "Index")))), (.assign (.field (.var (.name "values")) (.ref (.var (.name "thisIndex")))) (.ref (.var (.name "obj")))), (.assign (.field (.var (.name "remainingElementsCount")) (.str "Value")) (.binary .sub (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .equal (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 4) (.clo "CreateArrayFromList" []) [(.ref (.var (.name "values")))]), (.let_ "valuesArray" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "Call" []) [(.ref (.field (.var (.name "resultCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.var (.name "valuesArray")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2327 : Func :=
{
  main := false,
  kind := .clo,
  name := "PerformPromiseAllSettled:clo1",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "error") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "error"))]) (.let_ "error" .undef) false), (.let_ "F" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Function")))), (.if_ (.binary .eq (.ref (.field (.field (.var (.name "F")) (.str "AlreadyCalled")) (.str "Value"))) (.bool true)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.assign (.field (.field (.var (.name "F")) (.str "AlreadyCalled")) (.str "Value")) (.bool true)), (.call (.temp 1) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "obj" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "status"), (.str "rejected")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.call (.temp 3) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "reason"), (.ref (.var (.name "error")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.let_ "thisIndex" (.ref (.field (.var (.name "F")) (.str "Index")))), (.assign (.field (.var (.name "values")) (.ref (.var (.name "thisIndex")))) (.ref (.var (.name "obj")))), (.assign (.field (.var (.name "remainingElementsCount")) (.str "Value")) (.binary .sub (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .equal (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 4) (.clo "CreateArrayFromList" []) [(.ref (.var (.name "values")))]), (.let_ "valuesArray" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "Call" []) [(.ref (.field (.var (.name "resultCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.var (.name "valuesArray")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2328 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PerformPromiseAny",
  params := [{ name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "constructor", ty := corpusType_28, optional := false }, { name := "resultCapability", ty := corpusType_111, optional := false }, { name := "promiseResolve", ty := corpusType_2, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.let_ "errors" (.list [])), .nop, (.let_ "remainingElementsCount" (.record "" [("Value", (.math { num := 1, den := 1 }))])), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.bool true) (.seq [(.call (.temp 0) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.assign (.field (.var (.name "remainingElementsCount")) (.str "Value")) (.binary .sub (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .equal (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%AggregateError.prototype%")]), (.let_ "aggregateError" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "CreateArrayFromList" []) [(.ref (.var (.name "errors")))]), (.call (.temp 3) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "aggregateError"))), (.str "errors"), (.record "PropertyDescriptor" [("Configurable", (.bool true)), ("Enumerable", (.bool false)), ("Writable", (.bool true)), ("Value", (.ref (.var (.temp 2))))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.clo "Call" []) [(.ref (.field (.var (.name "resultCapability")) (.str "Reject"))), .undef, (.list [(.ref (.var (.name "aggregateError")))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false)]) (.seq []) false), (.assign (.var (.temp 5)) (.ref (.field (.var (.name "resultCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.push .undef (.ref (.var (.name "errors"))) false), (.call (.temp 7) (.clo "Call" []) [(.ref (.var (.name "promiseResolve"))), (.ref (.var (.name "constructor"))), (.list [(.ref (.var (.name "next")))])]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "nextPromise" (.ref (.var (.temp 7)))), (.let_ "rejectedSteps" (.clo "PerformPromiseAny:clo0" ["errors", "resultCapability", "remainingElementsCount"])), (.call (.temp 8) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "rejectedSteps"))), (.math { num := 1, den := 1 }), (.str ""), (.list [(.str "AlreadyCalled"), (.str "Index")])]), (.let_ "onRejected" (.ref (.var (.temp 8)))), (.assign (.field (.var (.name "onRejected")) (.str "AlreadyCalled")) (.bool false)), (.assign (.field (.var (.name "onRejected")) (.str "Index")) (.ref (.var (.name "index")))), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))), (.assign (.field (.var (.name "remainingElementsCount")) (.str "Value")) (.binary .add (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 1, den := 1 }))), (.call (.temp 9) (.clo "Invoke" []) [(.ref (.var (.name "nextPromise"))), (.str "then"), (.list [(.ref (.field (.var (.name "resultCapability")) (.str "Resolve"))), (.ref (.var (.name "onRejected")))])]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false)]))])
}

def corpusFunc_2329 : Func :=
{
  main := false,
  kind := .clo,
  name := "PerformPromiseAny:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "error") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "error"))]) (.let_ "error" .undef) false), (.let_ "F" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Function")))), (.if_ (.binary .eq (.ref (.field (.var (.name "F")) (.str "AlreadyCalled"))) (.bool true)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.assign (.field (.var (.name "F")) (.str "AlreadyCalled")) (.bool true)), (.let_ "thisIndex" (.ref (.field (.var (.name "F")) (.str "Index")))), (.assign (.field (.var (.name "errors")) (.ref (.var (.name "thisIndex")))) (.ref (.var (.name "error")))), (.assign (.field (.var (.name "remainingElementsCount")) (.str "Value")) (.binary .sub (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .equal (.ref (.field (.var (.name "remainingElementsCount")) (.str "Value"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%AggregateError.prototype%")]), (.let_ "aggregateError" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "CreateArrayFromList" []) [(.ref (.var (.name "errors")))]), (.call (.temp 3) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "aggregateError"))), (.str "errors"), (.record "PropertyDescriptor" [("Configurable", (.bool true)), ("Enumerable", (.bool false)), ("Writable", (.bool true)), ("Value", (.ref (.var (.temp 2))))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.clo "Call" []) [(.ref (.field (.var (.name "resultCapability")) (.str "Reject"))), .undef, (.list [(.ref (.var (.name "aggregateError")))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)]) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2330 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PerformPromiseRace",
  params := [{ name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "constructor", ty := corpusType_28, optional := false }, { name := "resultCapability", ty := corpusType_111, optional := false }, { name := "promiseResolve", ty := corpusType_2, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.while_ (.bool true) (.seq [(.call (.temp 0) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.assign (.var (.temp 1)) (.ref (.field (.var (.name "resultCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "promiseResolve"))), (.ref (.var (.name "constructor"))), (.list [(.ref (.var (.name "next")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "nextPromise" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "Invoke" []) [(.ref (.var (.name "nextPromise"))), (.str "then"), (.list [(.ref (.field (.var (.name "resultCapability")) (.str "Resolve"))), (.ref (.field (.var (.name "resultCapability")) (.str "Reject")))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false)]))])
}

def corpusFunc_2331 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PerformPromiseThen",
  params := [{ name := "promise", ty := corpusType_122, optional := false }, { name := "onFulfilled", ty := corpusType_11, optional := false }, { name := "onRejected", ty := corpusType_11, optional := false }, { name := "resultCapability", ty := corpusType_111, optional := true }],
  retTy := corpusType_11,
  body := (.seq [(.call (.temp 0) (.clo "IsPromise" []) [(.ref (.var (.name "promise")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool true))), (.if_ (.unary .not (.exists (.var (.name "resultCapability")))) (.seq [(.assign (.var (.name "resultCapability")) .undef)]) (.seq []) false), (.call (.temp 1) (.clo "IsCallable" []) [(.ref (.var (.name "onFulfilled")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.let_ "onFulfilledJobCallback" (.enum "empty"))]) (.seq [(.call (.temp 2) (.clo "HostMakeJobCallback" []) [(.ref (.var (.name "onFulfilled")))]), (.let_ "onFulfilledJobCallback" (.ref (.var (.temp 2))))]) false), (.call (.temp 3) (.clo "IsCallable" []) [(.ref (.var (.name "onRejected")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool false)) (.seq [(.let_ "onRejectedJobCallback" (.enum "empty"))]) (.seq [(.call (.temp 4) (.clo "HostMakeJobCallback" []) [(.ref (.var (.name "onRejected")))]), (.let_ "onRejectedJobCallback" (.ref (.var (.temp 4))))]) false), (.let_ "fulfillReaction" (.record "PromiseReactionRecord" [("Capability", (.ref (.var (.name "resultCapability")))), ("Type", (.enum "fulfill")), ("Handler", (.ref (.var (.name "onFulfilledJobCallback"))))])), (.let_ "rejectReaction" (.record "PromiseReactionRecord" [("Capability", (.ref (.var (.name "resultCapability")))), ("Type", (.enum "reject")), ("Handler", (.ref (.var (.name "onRejectedJobCallback"))))])), (.if_ (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseState"))) (.enum "pending")) (.seq [(.push (.ref (.var (.name "fulfillReaction"))) (.ref (.field (.var (.name "promise")) (.str "PromiseFulfillReactions"))) false), (.push (.ref (.var (.name "rejectReaction"))) (.ref (.field (.var (.name "promise")) (.str "PromiseRejectReactions"))) false)]) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseState"))) (.enum "fulfilled")) (.seq [(.let_ "value" (.ref (.field (.var (.name "promise")) (.str "PromiseResult")))), (.call (.temp 5) (.clo "NewPromiseReactionJob" []) [(.ref (.var (.name "fulfillReaction"))), (.ref (.var (.name "value")))]), (.let_ "fulfillJob" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "HostEnqueuePromiseJob" []) [(.ref (.field (.var (.name "fulfillJob")) (.str "Job"))), (.ref (.field (.var (.name "fulfillJob")) (.str "Realm")))])]) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseState"))) (.enum "rejected"))), (.let_ "reason" (.ref (.field (.var (.name "promise")) (.str "PromiseResult")))), (.if_ (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseIsHandled"))) (.bool false)) (.seq [(.call (.temp 7) (.clo "HostPromiseRejectionTracker" []) [(.ref (.var (.name "promise"))), (.str "handle")])]) (.seq []) false), (.call (.temp 8) (.clo "NewPromiseReactionJob" []) [(.ref (.var (.name "rejectReaction"))), (.ref (.var (.name "reason")))]), (.let_ "rejectJob" (.ref (.var (.temp 8)))), (.call (.temp 9) (.clo "HostEnqueuePromiseJob" []) [(.ref (.field (.var (.name "rejectJob")) (.str "Job"))), (.ref (.field (.var (.name "rejectJob")) (.str "Realm")))])]) false)]) false), (.assign (.field (.var (.name "promise")) (.str "PromiseIsHandled")) (.bool true)), (.if_ (.binary .eq (.ref (.var (.name "resultCapability"))) .undef) (.seq [(.return_ .undef)]) (.seq []) false), (.return_ (.ref (.field (.var (.name "resultCapability")) (.str "Promise"))))])
}

def corpusFunc_2332 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PrepareForOrdinaryCall",
  params := [{ name := "F", ty := corpusType_73, optional := false }, { name := "newTarget", ty := corpusType_460, optional := false }],
  retTy := corpusType_113,
  body := (.seq [(.let_ "callerContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.let_ "calleeContext" (.record "ExecutionContext" [])), (.assign (.field (.var (.name "calleeContext")) (.str "Function")) (.ref (.var (.name "F")))), (.let_ "calleeRealm" (.ref (.field (.var (.name "F")) (.str "Realm")))), (.assign (.field (.var (.name "calleeContext")) (.str "Realm")) (.ref (.var (.name "calleeRealm")))), (.assign (.field (.var (.name "calleeContext")) (.str "ScriptOrModule")) (.ref (.field (.var (.name "F")) (.str "ScriptOrModule")))), (.call (.temp 0) (.clo "NewFunctionEnvironment" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "newTarget")))]), (.let_ "localEnv" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "calleeContext")) (.str "LexicalEnvironment")) (.ref (.var (.name "localEnv")))), (.assign (.field (.var (.name "calleeContext")) (.str "VariableEnvironment")) (.ref (.var (.name "localEnv")))), (.assign (.field (.var (.name "calleeContext")) (.str "PrivateEnvironment")) (.ref (.field (.var (.name "F")) (.str "PrivateEnvironment")))), .nop, (.push (.ref (.var (.name "calleeContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), .nop, (.return_ (.ref (.var (.name "calleeContext"))))])
}

def corpusFunc_2333 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PrepareForTailCall",
  params := [],
  retTy := corpusType_8,
  body := (.seq [(.assert (.bool true)), (.let_ "context" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.assign (.field (.var (.name "context")) (.str "LexicalEnvironment")) .undef), (.assign (.field (.var (.name "context")) (.str "VariableEnvironment")) .undef), (.assign (.field (.var (.name "context")) (.str "PrivateEnvironment")) .undef), (.return_ (.enum "unused"))])
}

def corpusFunc_2334 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[0,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_704, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2335 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_704, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "ResolveThisBinding" []) []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2336 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_704, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2337 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[0,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_704, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2338 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[0,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_704, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2339 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_705, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2340 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_705, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2341 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[1,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_705, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2342 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[10,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_706, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2343 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[10,0].Evaluation",
  params := [{ name := "this", ty := corpusType_706, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BodyText" []), (.call (.temp 1) (.clo "CodePointsToString" []) [(.ref (.var (.temp 0)))]), (.let_ "pattern" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "FlagText" []), (.call (.temp 3) (.clo "CodePointsToString" []) [(.ref (.var (.temp 2)))]), (.let_ "flags" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "RegExpCreate" []) [(.ref (.var (.name "pattern"))), (.ref (.var (.name "flags")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2344 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[10,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_706, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2345 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[10,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_706, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2346 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[10,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_706, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2347 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[11,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_707, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2348 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[11,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_707, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2349 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[11,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_707, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2350 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[11,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_707, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2351 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[12,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_708, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.let_ "expr" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ParenthesizedExpression" []))), (.sdoCall (.temp 0) (.ref (.var (.name "expr"))) "AssignmentTargetType" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2352 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[12,0].Evaluation",
  params := [{ name := "this", ty := corpusType_708, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "expr" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ParenthesizedExpression" []))), (.sdoCall (.temp 0) (.ref (.var (.name "expr"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2353 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[12,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_708, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "expr" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ParenthesizedExpression" []))), (.sdoCall (.temp 0) (.ref (.var (.name "expr"))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2354 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[12,0].HasName",
  params := [{ name := "this", ty := corpusType_708, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "expr" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ParenthesizedExpression" []))), (.sdoCall (.temp 0) (.ref (.var (.name "expr"))) "IsFunctionDefinition" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.var (.name "expr"))) "HasName" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2355 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[12,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_708, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "expr" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ParenthesizedExpression" []))), (.sdoCall (.temp 0) (.ref (.var (.name "expr"))) "IsFunctionDefinition" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2356 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[12,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_708, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2357 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[12,0].NamedEvaluation",
  params := [{ name := "this", ty := corpusType_708, optional := false }, { name := "name", ty := corpusType_72, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.let_ "expr" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ParenthesizedExpression" []))), (.sdoCall (.temp 0) (.ref (.var (.name "expr"))) "NamedEvaluation" [(.ref (.var (.name "name")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2358 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_709, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2359 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_709, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2360 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[2,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_709, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2361 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[2,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_709, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2362 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[3,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_710, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2363 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_710, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2364 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[3,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_710, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2365 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[3,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_710, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2366 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[4,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_711, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2367 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[4,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_711, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2368 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[4,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_711, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2369 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[4,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_711, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2370 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[5,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_712, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2371 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[5,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_712, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2372 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[5,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_712, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2373 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[6,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_713, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2374 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[6,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_713, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2375 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[6,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_713, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2376 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[7,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_714, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2377 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[7,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_714, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2378 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[7,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_714, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2379 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[8,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_715, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2380 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[8,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_715, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2381 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[8,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_715, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2382 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[9,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_716, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2383 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[9,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_716, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2384 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrimaryExpression[9,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_716, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2385 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PrivateElementFind",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_290, optional := false }],
  retTy := corpusType_717,
  body := (.seq [(.assign (.var (.temp 0)) (.ref (.field (.var (.name "O")) (.str "PrivateElements")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 2)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 2)))) (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 0)))))) (.seq [(.let_ "pe" (.ref (.field (.var (.temp 0)) (.ref (.var (.temp 1)))))), (.assign (.var (.temp 2)) (.binary .and (.typeCheck (.ref (.var (.name "pe"))) corpusType_292) (.binary .eq (.ref (.field (.var (.name "pe")) (.str "Key"))) (.ref (.var (.name "P")))))), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 2))) (.seq [(.return_ (.ref (.var (.name "pe"))))]) (.seq []) false), (.return_ (.enum "empty"))])
}

def corpusFunc_2386 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PrivateFieldAdd",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_290, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.if_ (.bool false) (.seq [(.call (.temp 0) (.clo "HostEnsureCanAddPrivateElement" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false)]) (.seq []) false), (.call (.temp 1) (.clo "PrivateElementFind" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.let_ "entry" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "entry"))) (.enum "empty"))) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.push (.record "PrivateElement" [("Key", (.ref (.var (.name "P")))), ("Kind", (.enum "field")), ("Value", (.ref (.var (.name "value"))))]) (.ref (.field (.var (.name "O")) (.str "PrivateElements"))) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2387 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PrivateGet",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_290, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "PrivateElementFind" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.let_ "entry" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "entry"))) (.enum "empty")) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.field (.var (.name "entry")) (.str "Kind"))) (.enum "field")) (.binary .eq (.ref (.field (.var (.name "entry")) (.str "Kind"))) (.enum "method"))) (.seq [(.assign (.var (.temp 3)) (.ref (.field (.var (.name "entry")) (.str "Value")))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.assert (.binary .eq (.ref (.field (.var (.name "entry")) (.str "Kind"))) (.enum "accessor"))), (.if_ (.binary .eq (.ref (.field (.var (.name "entry")) (.str "Get"))) .undef) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.let_ "getter" (.ref (.field (.var (.name "entry")) (.str "Get")))), (.call (.temp 7) (.clo "Call" []) [(.ref (.var (.name "getter"))), (.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)])
}

def corpusFunc_2388 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PrivateIdentifier[0,0].StringValue",
  params := [{ name := "this", ty := corpusType_718, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.variadic .concat [(.codeUnit 35), (.ref (.var (.temp 0)))]))])
}

def corpusFunc_2389 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PrivateMethodOrAccessorAdd",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "method", ty := corpusType_292, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "method")) (.str "Kind"))) (.enum "method")) (.binary .eq (.ref (.field (.var (.name "method")) (.str "Kind"))) (.enum "accessor")))), (.if_ (.bool false) (.seq [(.call (.temp 0) (.clo "HostEnsureCanAddPrivateElement" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false)]) (.seq []) false), (.call (.temp 1) (.clo "PrivateElementFind" []) [(.ref (.var (.name "O"))), (.ref (.field (.var (.name "method")) (.str "Key")))]), (.let_ "entry" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "entry"))) (.enum "empty"))) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.push (.ref (.var (.name "method"))) (.ref (.field (.var (.name "O")) (.str "PrivateElements"))) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2390 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PrivateSet",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_290, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.clo "PrivateElementFind" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.let_ "entry" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "entry"))) (.enum "empty")) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "entry")) (.str "Kind"))) (.enum "method")) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "entry")) (.str "Kind"))) (.enum "field")) (.seq [(.assign (.field (.var (.name "entry")) (.str "Value")) (.ref (.var (.name "value"))))]) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "entry")) (.str "Kind"))) (.enum "accessor"))), (.if_ (.binary .eq (.ref (.field (.var (.name "entry")) (.str "Set"))) .undef) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.let_ "setter" (.ref (.field (.var (.name "entry")) (.str "Set")))), (.call (.temp 7) (.clo "Call" []) [(.ref (.var (.name "setter"))), (.ref (.var (.name "O"))), (.list [(.ref (.var (.name "value")))])]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false)]) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_2391 : Func :=
{
  main := false,
  kind := .absOp,
  name := "PromiseResolve",
  params := [{ name := "C", ty := corpusType_0, optional := false }, { name := "x", ty := corpusType_11, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "IsPromise" []) [(.ref (.var (.name "x")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.call (.temp 1) (.clo "Get" []) [(.ref (.var (.name "x"))), (.str "constructor")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "xConstructor" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "SameValue" []) [(.ref (.var (.name "xConstructor"))), (.ref (.var (.name "C")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "x"))) corpusType_4) (.return_ (.ref (.var (.name "x")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "x")))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 4) (.clo "NewPromiseCapability" []) [(.ref (.var (.name "C")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "promiseCapability" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.var (.name "x")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.assign (.var (.temp 6)) (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_4) (.return_ (.ref (.var (.temp 6)))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2392 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinitionList[0,0].PropertyDefinitionNodes",
  params := [{ name := "this", ty := corpusType_719, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]))])
}

def corpusFunc_2393 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinitionList[0,0].PropertyNameList",
  params := [{ name := "this", ty := corpusType_719, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.let_ "propName" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "propName"))) (.enum "empty")) (.seq [(.return_ (.list []))]) (.seq []) false), (.return_ (.list [(.ref (.var (.name "propName")))]))])
}

def corpusFunc_2394 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinitionList[1,0].PropertyDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_720, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyDefinitionEvaluation" [(.ref (.var (.name "object")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "PropertyDefinitionEvaluation" [(.ref (.var (.name "object")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2395 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinitionList[1,0].PropertyDefinitionNodes",
  params := [{ name := "this", ty := corpusType_720, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyDefinitionNodes" []), (.let_ "head" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "head"))), (.list [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))])])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2396 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinitionList[1,0].PropertyNameList",
  params := [{ name := "this", ty := corpusType_720, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyNameList" []), (.let_ "list" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "PropName" []), (.let_ "propName" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "propName"))) (.enum "empty")) (.seq [(.return_ (.ref (.var (.name "list"))))]) (.seq []) false), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "list"))), (.list [(.ref (.var (.name "propName")))])])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2397 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinition[0,0].PropName",
  params := [{ name := "this", ty := corpusType_721, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2398 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinition[0,0].PropertyDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_721, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "propName" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "exprValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "exprValue")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "propValue" (.ref (.var (.temp 2)))), (.assert (.yet "_object_ is an ordinary, extensible object with no non-configurable properties")), (.call (.temp 3) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "object"))), (.ref (.var (.name "propName"))), (.ref (.var (.name "propValue")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2399 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "PropertyDefinition[2,0].PropName",
  params := [{ name := "this", ty := corpusType_722, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.return_ (.ref (.var (.temp 0))))])
}

end EsmetaIR
