import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_700 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateAsyncFromSyncIterator",
  params := [{ name := "syncIteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_55,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncFromSyncIteratorPrototype%"))), (.list [(.str "SyncIteratorRecord")])]), (.let_ "asyncIterator" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "asyncIterator")) (.str "SyncIteratorRecord")) (.ref (.var (.name "syncIteratorRecord")))), (.call (.temp 1) (.clo "Get" []) [(.ref (.var (.name "asyncIterator"))), (.str "next")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "nextMethod" (.ref (.var (.temp 1)))), (.let_ "iteratorRecord" (.record "IteratorRecord" [("Iterator", (.ref (.var (.name "asyncIterator")))), ("NextMethod", (.ref (.var (.name "nextMethod")))), ("Done", (.bool false))])), (.return_ (.ref (.var (.name "iteratorRecord"))))])
}

def corpusFunc_701 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateBuiltinFunction",
  params := [{ name := "behaviour", ty := corpusType_316, optional := false }, { name := "length", ty := corpusType_317, optional := false }, { name := "name", ty := corpusType_72, optional := false }, { name := "additionalInternalSlotsList", ty := corpusType_318, optional := false }, { name := "realm", ty := corpusType_7, optional := true }, { name := "prototype", ty := corpusType_319, optional := true }, { name := "prefix", ty := corpusType_21, optional := true }, { name := "async", ty := corpusType_19, optional := true }],
  retTy := corpusType_199,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "realm")))) (.seq [(.assign (.var (.name "realm")) (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm"))))]) (.seq []) false), (.if_ (.unary .not (.exists (.var (.name "prototype")))) (.seq [(.assign (.var (.name "prototype")) (.ref (.field (.field (.var (.name "realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))))]) (.seq []) false), (.if_ (.unary .not (.exists (.var (.name "async")))) (.seq [(.assign (.var (.name "async")) (.bool false))]) (.seq []) false), (.let_ "internalSlotsList" (.list [(.str "Prototype"), (.str "Extensible"), (.str "Realm"), (.str "InitialName"), (.str "Async")])), (.call (.name "_") (.clo "__APPEND_LIST__" []) [(.ref (.var (.name "internalSlotsList"))), (.ref (.var (.name "additionalInternalSlotsList")))]), (.call (.name "func") (.clo "__NEW_OBJ__" []) []), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.sizeOf (.ref (.var (.name "internalSlotsList"))))) (.seq [(.expand (.var (.name "func")) (.ref (.field (.var (.name "internalSlotsList")) (.ref (.var (.name "idx")))))), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))])), (.expand (.var (.name "func")) (.str "InitialName")), (.assign (.field (.var (.name "func")) (.str "Call")) (.clo "Record[BuiltinFunctionObject].Call" [])), (.assign (.field (.var (.name "func")) (.str "__CODE__")) (.ref (.var (.name "behaviour")))), (.assign (.field (.var (.name "func")) (.str "Async")) (.ref (.var (.name "async")))), (.assign (.field (.var (.name "func")) (.str "Prototype")) (.ref (.var (.name "prototype")))), (.assign (.field (.var (.name "func")) (.str "Extensible")) (.bool true)), (.assign (.field (.var (.name "func")) (.str "Realm")) (.ref (.var (.name "realm")))), (.assign (.field (.var (.name "func")) (.str "InitialName")) .null), (.call (.temp 0) (.clo "SetFunctionLength" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "length")))]), (.if_ (.unary .not (.exists (.var (.name "prefix")))) (.seq [(.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "name")))])]) (.seq [(.call (.temp 2) (.clo "SetFunctionName" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "name"))), (.ref (.var (.name "prefix")))])]) false), (.return_ (.ref (.var (.name "func"))))])
}

def corpusFunc_702 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateByteDataBlock",
  params := [{ name := "size", ty := corpusType_22, optional := false }],
  retTy := corpusType_320,
  body := (.seq [(.if_ (.binary .lt (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 53, den := 1 })) (.math { num := 1, den := 1 })) (.ref (.var (.name "size")))) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .lt (.math { num := 4294967296, den := 1 }) (.ref (.var (.name "size")))) (.seq [(.call (.name "__errObj__") (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.name "__comp__") (.clo "ThrowCompletion" []) [(.ref (.var (.name "__errObj__")))]), (.seq [(.if_ (.typeCheck (.ref (.var (.name "__comp__"))) corpusType_4) (.return_ (.ref (.var (.name "__comp__")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "__comp__")))]), (.return_ (.ref (.var (.temp 2))))])]) (.seq []) false), (.let_ "db" (.list [])), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.ref (.var (.name "size")))) (.seq [(.push (.math { num := 0, den := 1 }) (.ref (.var (.name "db"))) false), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))])), .nop, (.if_ (.typeCheck (.ref (.var (.name "db"))) corpusType_4) (.return_ (.ref (.var (.name "db")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "db")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_703 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateDataProperty",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.let_ "newDesc" (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "V")))), ("Writable", (.bool true)), ("Enumerable", (.bool true)), ("Configurable", (.bool true))])), (.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "DefineOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "newDesc")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_704 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateDataPropertyOrThrow",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.clo "CreateDataProperty" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "success" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "success"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_705 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateDefaultExportSyntheticModule",
  params := [{ name := "defaultExport", ty := corpusType_11, optional := false }],
  retTy := corpusType_321,
  body := (.seq [(.let_ "realm" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), (.let_ "setDefaultExport" (.clo "CreateDefaultExportSyntheticModule:clo0" ["defaultExport"])), (.return_ (.record "SyntheticModuleRecord" [("Realm", (.ref (.var (.name "realm")))), ("Environment", (.enum "empty")), ("Namespace", (.enum "empty")), ("HostDefined", .undef), ("ExportNames", (.list [(.str "default")])), ("EvaluationSteps", (.ref (.var (.name "setDefaultExport"))))]))])
}

def corpusFunc_706 : Func :=
{
  main := false,
  kind := .clo,
  name := "CreateDefaultExportSyntheticModule:clo0",
  params := [{ name := "module", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "SetSyntheticModuleExport" []) [(.ref (.var (.name "module"))), (.str "default"), (.ref (.var (.name "defaultExport")))]), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "unused")]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_707 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateDynamicFunction",
  params := [{ name := "constructor", ty := corpusType_28, optional := false }, { name := "newTarget", ty := corpusType_201, optional := false }, { name := "kind", ty := corpusType_322, optional := false }, { name := "parameterArgs", ty := corpusType_117, optional := false }, { name := "bodyArg", ty := corpusType_11, optional := false }],
  retTy := corpusType_323,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "newTarget"))) .undef) (.seq [(.assign (.var (.name "newTarget")) (.ref (.var (.name "constructor"))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "normal")) (.seq [(.let_ "prefix" (.str "function")), (.let_ "exprSym" (.grammarSymbol "FunctionExpression" [])), (.let_ "bodySym" (.grammarSymbol "FunctionBody" [false, false])), (.let_ "parameterSym" (.grammarSymbol "FormalParameters" [false, false])), (.let_ "fallbackProto" (.str "%Function.prototype%"))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "generator")) (.seq [(.let_ "prefix" (.str "function*")), (.let_ "exprSym" (.grammarSymbol "GeneratorExpression" [])), (.let_ "bodySym" (.grammarSymbol "GeneratorBody" [])), (.let_ "parameterSym" (.grammarSymbol "FormalParameters" [true, false])), (.let_ "fallbackProto" (.str "%GeneratorFunction.prototype%"))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "async")) (.seq [(.let_ "prefix" (.str "async function")), (.let_ "exprSym" (.grammarSymbol "AsyncFunctionExpression" [])), (.let_ "bodySym" (.grammarSymbol "AsyncFunctionBody" [])), (.let_ "parameterSym" (.grammarSymbol "FormalParameters" [false, true])), (.let_ "fallbackProto" (.str "%AsyncFunction.prototype%"))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "kind"))) (.enum "async-generator"))), (.let_ "prefix" (.str "async function*")), (.let_ "exprSym" (.grammarSymbol "AsyncGeneratorExpression" [])), (.let_ "bodySym" (.grammarSymbol "AsyncGeneratorBody" [])), (.let_ "parameterSym" (.grammarSymbol "FormalParameters" [true, true])), (.let_ "fallbackProto" (.str "%AsyncGeneratorFunction.prototype%"))]) false)]) false)]) false), (.let_ "argCount" (.sizeOf (.ref (.var (.name "parameterArgs"))))), (.let_ "parameterStrings" (.list [])), (.assign (.var (.temp 1)) (.ref (.var (.name "parameterArgs")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "arg" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.call (.temp 2) (.clo "ToString" []) [(.ref (.var (.name "arg")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.push (.ref (.var (.temp 2))) (.ref (.var (.name "parameterStrings"))) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.call (.temp 3) (.clo "ToString" []) [(.ref (.var (.name "bodyArg")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "bodyString" (.ref (.var (.temp 3)))), (.let_ "currentRealm" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), (.call (.temp 4) (.clo "HostEnsureCanCompileStrings" []) [(.ref (.var (.name "currentRealm"))), (.ref (.var (.name "parameterStrings"))), (.ref (.var (.name "bodyString"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "P" (.str "")), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "argCount")))) (.seq [(.assign (.var (.name "P")) (.ref (.field (.var (.name "parameterStrings")) (.math { num := 0, den := 1 })))), (.let_ "k" (.math { num := 1, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "k"))) (.ref (.var (.name "argCount")))) (.seq [(.let_ "nextArgString" (.ref (.field (.var (.name "parameterStrings")) (.ref (.var (.name "k")))))), (.assign (.var (.name "P")) (.variadic .concat [(.ref (.var (.name "P"))), (.str ","), (.ref (.var (.name "nextArgString")))])), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.let_ "bodyParseString" (.variadic .concat [(.codeUnit 10), (.ref (.var (.name "bodyString"))), (.codeUnit 10)])), (.let_ "sourceString" (.variadic .concat [(.ref (.var (.name "prefix"))), (.str " anonymous("), (.ref (.var (.name "P"))), (.codeUnit 10), (.str ") {"), (.ref (.var (.name "bodyParseString"))), (.str "}")])), (.call (.temp 5) (.clo "StringToCodePoints" []) [(.ref (.var (.name "sourceString")))]), (.let_ "sourceText" (.ref (.var (.temp 5)))), (.let_ "parameters" (.parse (.ref (.var (.name "P"))) (.ref (.var (.name "parameterSym"))))), (.if_ (.typeCheck (.ref (.var (.name "parameters"))) corpusType_324) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.let_ "body" (.parse (.ref (.var (.name "bodyParseString"))) (.ref (.var (.name "bodySym"))))), (.if_ (.typeCheck (.ref (.var (.name "body"))) corpusType_324) (.seq [(.call (.temp 8) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 9) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), .nop, .nop, (.let_ "expr" (.parse (.ref (.var (.name "sourceText"))) (.ref (.var (.name "exprSym"))))), (.if_ (.typeCheck (.ref (.var (.name "expr"))) corpusType_324) (.seq [(.call (.temp 10) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 11) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.call (.temp 12) (.clo "GetPrototypeFromConstructor" []) [(.ref (.var (.name "newTarget"))), (.ref (.var (.name "fallbackProto")))]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))) false), (.let_ "proto" (.ref (.var (.temp 12)))), (.let_ "env" (.ref (.field (.var (.name "currentRealm")) (.str "GlobalEnv")))), (.let_ "privateEnv" .null), (.call (.temp 13) (.clo "OrdinaryFunctionCreate" []) [(.ref (.var (.name "proto"))), (.ref (.var (.name "sourceText"))), (.ref (.var (.name "parameters"))), (.ref (.var (.name "body"))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "F" (.ref (.var (.temp 13)))), (.call (.temp 14) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.str "anonymous")]), (.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "generator")) (.seq [(.call (.temp 15) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 15)))), (.call (.temp 16) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 16))) corpusType_6)), (.assign (.var (.temp 16)) (.ref (.field (.var (.temp 16)) (.str "Value"))))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "async-generator")) (.seq [(.call (.temp 17) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 17)))), (.call (.temp 18) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 18))) corpusType_6)), (.assign (.var (.temp 18)) (.ref (.field (.var (.temp 18)) (.str "Value"))))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "normal")) (.seq [(.call (.temp 19) (.clo "MakeConstructor" []) [(.ref (.var (.name "F")))])]) (.seq []) false)]) false)]) false), .nop, (.if_ (.typeCheck (.ref (.var (.name "F"))) corpusType_4) (.return_ (.ref (.var (.name "F")))) (.seq []) false), (.call (.temp 20) (.clo "NormalCompletion" []) [(.ref (.var (.name "F")))]), (.return_ (.ref (.var (.temp 20))))])
}

def corpusFunc_708 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateForInIterator",
  params := [{ name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_325,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%ForInIteratorPrototype%"))), (.list [(.str "Object"), (.str "ObjectWasVisited"), (.str "VisitedKeys"), (.str "RemainingKeys")])]), (.let_ "iterator" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "iterator")) (.str "Object")) (.ref (.var (.name "object")))), (.assign (.field (.var (.name "iterator")) (.str "ObjectWasVisited")) (.bool false)), (.assign (.field (.var (.name "iterator")) (.str "VisitedKeys")) (.list [])), (.assign (.field (.var (.name "iterator")) (.str "RemainingKeys")) (.list [])), (.return_ (.ref (.var (.name "iterator"))))])
}

def corpusFunc_709 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateGlobalFunctionBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "D", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "ObjRec" (.ref (.field (.var (.name "envRec")) (.str "ObjectRecord")))), (.let_ "globalObject" (.ref (.field (.var (.name "ObjRec")) (.str "BindingObject")))), (.call (.temp 0) (.ref (.field (.var (.name "globalObject")) (.str "GetOwnProperty"))) [(.ref (.var (.name "globalObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "existingProp" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "existingProp"))) .undef) (.binary .eq (.ref (.field (.var (.name "existingProp")) (.str "Configurable"))) (.bool true))) (.seq [(.let_ "desc" (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "V")))), ("Writable", (.bool true)), ("Enumerable", (.bool true)), ("Configurable", (.ref (.var (.name "D"))))]))]) (.seq [(.let_ "desc" (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "V"))))]))]) false), (.call (.temp 1) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "globalObject"))), (.ref (.var (.name "N"))), (.ref (.var (.name "desc")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "Set" []) [(.ref (.var (.name "globalObject"))), (.ref (.var (.name "N"))), (.ref (.var (.name "V"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_710 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateGlobalVarBinding",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "D", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "ObjRec" (.ref (.field (.var (.name "envRec")) (.str "ObjectRecord")))), (.let_ "globalObject" (.ref (.field (.var (.name "ObjRec")) (.str "BindingObject")))), (.call (.temp 0) (.clo "HasOwnProperty" []) [(.ref (.var (.name "globalObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "hasProperty" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsExtensible" []) [(.ref (.var (.name "globalObject")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "extensible" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "hasProperty"))) (.bool false)) (.binary .eq (.ref (.var (.name "extensible"))) (.bool true))) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "ObjRec")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "ObjRec"))), (.ref (.var (.name "N"))), (.ref (.var (.name "D")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.call (.temp 3) (.ref (.field (.var (.name "ObjRec")) (.str "InitializeBinding"))) [(.ref (.var (.name "ObjRec"))), (.ref (.var (.name "N"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false)]) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_711 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateImportBinding",
  params := [{ name := "envRec", ty := corpusType_326, optional := false }, { name := "N", ty := corpusType_21, optional := false }, { name := "M", ty := corpusType_327, optional := false }, { name := "N2", ty := corpusType_21, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.unary .not (.exists (.field (.field (.var (.name "envRec")) (.str "__MAP__")) (.ref (.var (.name "N"))))))), (.assert (.yet "When _M_.[[Environment]] is instantiated, it will have a direct binding for _N2_")), (.expr (.yet "Create an immutable indirect binding in _envRec_ for _N_ that references _M_ and _N2_ as its target binding and record that the binding is initialized.")), (.return_ (.enum "unused"))])
}

def corpusFunc_712 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateIntrinsics",
  params := [{ name := "realmRec", ty := corpusType_7, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assign (.field (.var (.name "realmRec")) (.str "Intrinsics")) (.record "" [])), (.assign (.field (.var (.name "realmRec")) (.str "Intrinsics")) (.ref (.var (.global "INTRINSICS")))), (.call (.temp 0) (.clo "AddRestrictedFunctionProperties" []) [(.ref (.field (.field (.var (.name "realmRec")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "realmRec")))]), (.return_ (.enum "unused"))])
}

def corpusFunc_713 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateIteratorFromClosure",
  params := [{ name := "closure", ty := corpusType_115, optional := false }, { name := "generatorBrand", ty := corpusType_137, optional := false }, { name := "generatorPrototype", ty := corpusType_0, optional := false }, { name := "extraSlots", ty := corpusType_318, optional := true }],
  retTy := corpusType_328,
  body := (.seq [.nop, (.if_ (.unary .not (.exists (.var (.name "extraSlots")))) (.seq [(.assign (.var (.name "extraSlots")) (.list []))]) (.seq []) false), (.call (.temp 0) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "extraSlots"))), (.list [(.str "GeneratorState"), (.str "GeneratorContext"), (.str "GeneratorBrand")])])]), (.let_ "internalSlotsList" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "OrdinaryObjectCreate" []) [(.ref (.var (.name "generatorPrototype"))), (.ref (.var (.name "internalSlotsList")))]), (.let_ "generator" (.ref (.var (.temp 1)))), (.assign (.field (.var (.name "generator")) (.str "GeneratorBrand")) (.ref (.var (.name "generatorBrand")))), (.assign (.field (.var (.name "generator")) (.str "GeneratorState")) (.enum "suspended-start")), (.let_ "callerContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.let_ "calleeContext" (.record "ExecutionContext" [])), (.assign (.field (.var (.name "calleeContext")) (.str "Function")) .null), (.assign (.field (.var (.name "calleeContext")) (.str "Realm")) (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), (.assign (.field (.var (.name "calleeContext")) (.str "ScriptOrModule")) (.ref (.field (.var (.name "callerContext")) (.str "ScriptOrModule")))), .nop, (.push (.ref (.var (.name "calleeContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.call (.temp 2) (.clo "GeneratorStart" []) [(.ref (.var (.name "generator"))), (.ref (.var (.name "closure")))]), (.pop (.temp 3) (.ref (.var (.global "EXECUTION_STACK"))) true), (.return_ (.ref (.var (.name "generator"))))])
}

def corpusFunc_714 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateIteratorResultObject",
  params := [{ name := "value", ty := corpusType_11, optional := false }, { name := "done", ty := corpusType_19, optional := false }],
  retTy := corpusType_329,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "obj" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "value"), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.call (.temp 2) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "done"), (.ref (.var (.name "done")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.return_ (.ref (.var (.name "obj"))))])
}

def corpusFunc_715 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateJSONParseRecord",
  params := [{ name := "parseNode", ty := corpusType_114, optional := false }, { name := "key", ty := corpusType_21, optional := false }, { name := "val", ty := corpusType_11, optional := false }],
  retTy := corpusType_330,
  body := (.seq [(.call (.temp 0) (.clo "ShallowestContainedJSONValue" []) [(.ref (.var (.name "parseNode")))]), (.let_ "typedValNode" (.ref (.var (.temp 0)))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "typedValNode"))) (.enum "empty")))), (.let_ "elements" (.list [])), (.let_ "entries" (.list [])), (.if_ (.typeCheck (.ref (.var (.name "val"))) corpusType_0) (.seq [(.call (.temp 1) (.clo "IsArray" []) [(.ref (.var (.name "val")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "isArray" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "isArray"))) (.bool true)) (.seq [(.assert (.typeCheck (.ref (.var (.name "typedValNode"))) corpusType_89)), (.sdoCall (.temp 2) (.ref (.var (.name "typedValNode"))) "JSONArrayLiteralContentNodes" []), (.let_ "contentNodes" (.ref (.var (.temp 2)))), (.let_ "len" (.sizeOf (.ref (.var (.name "contentNodes"))))), (.call (.temp 3) (.clo "LengthOfArrayLike" []) [(.ref (.var (.name "val")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.let_ "valLen" (.ref (.var (.temp 3)))), (.assert (.binary .eq (.ref (.var (.name "valLen"))) (.ref (.var (.name "len"))))), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "len")))) (.seq [(.call (.temp 4) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "index"))))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.let_ "propName" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "Get" []) [(.ref (.var (.name "val"))), (.ref (.var (.name "propName")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.call (.temp 6) (.clo "CreateJSONParseRecord" []) [(.ref (.field (.var (.name "contentNodes")) (.ref (.var (.name "index"))))), (.ref (.var (.name "propName"))), (.ref (.var (.temp 5)))]), (.let_ "elementParseRecord" (.ref (.var (.temp 6)))), (.push (.ref (.var (.name "elementParseRecord"))) (.ref (.var (.name "elements"))) false), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))]))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "typedValNode"))) corpusType_88)), (.sdoCall (.temp 7) (.ref (.var (.name "typedValNode"))) "PropertyDefinitionNodes" []), (.let_ "propertyNodes" (.ref (.var (.temp 7)))), .nop, (.call (.temp 8) (.clo "EnumerableOwnProperties" []) [(.ref (.var (.name "val"))), (.enum "key")]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_6)), (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))), (.let_ "keys" (.ref (.var (.temp 8)))), (.assign (.var (.temp 10)) (.ref (.var (.name "keys")))), (.assign (.var (.temp 9)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 9))) (.sizeOf (.ref (.var (.temp 10))))) (.seq [(.let_ "P" (.ref (.field (.var (.temp 10)) (.ref (.var (.temp 9)))))), (.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_21) (.seq [.nop, (.let_ "propertyDefinition" (.enum "empty")), (.assign (.var (.temp 12)) (.ref (.var (.name "propertyNodes")))), (.assign (.var (.temp 11)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 11))) (.sizeOf (.ref (.var (.temp 12))))) (.seq [(.let_ "propertyNode" (.ref (.field (.var (.temp 12)) (.ref (.var (.temp 11)))))), (.if_ (.typeCheck (.ref (.var (.name "propertyNode"))) corpusType_114) (.seq [(.sdoCall (.temp 13) (.ref (.var (.name "propertyNode"))) "PropName" []), (.let_ "propName" (.ref (.var (.temp 13)))), (.if_ (.binary .eq (.ref (.var (.name "propName"))) (.ref (.var (.name "P")))) (.seq [(.assign (.var (.name "propertyDefinition")) (.ref (.var (.name "propertyNode"))))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 11)) (.binary .add (.ref (.var (.temp 11))) (.math { num := 1, den := 1 })))])), (.assert (.yet "_propertyDefinition_ is <emu-grammar>PropertyDefinition : PropertyName `:` AssignmentExpression</emu-grammar>")), (.let_ "propertyValueNode" (.ref (.field (.var (.name "propertyDefinition")) (.str "AssignmentExpression")))), (.call (.temp 14) (.clo "Get" []) [(.ref (.var (.name "val"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_6)), (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value")))), (.call (.temp 15) (.clo "CreateJSONParseRecord" []) [(.ref (.var (.name "propertyValueNode"))), (.ref (.var (.name "P"))), (.ref (.var (.temp 14)))]), (.let_ "entryParseRecord" (.ref (.var (.temp 15)))), (.push (.ref (.var (.name "entryParseRecord"))) (.ref (.var (.name "entries"))) false)]) (.seq []) false), (.assign (.var (.temp 9)) (.binary .add (.ref (.var (.temp 9))) (.math { num := 1, den := 1 })))]))]) false)]) (.seq [(.assert (.unary .not (.binary .or (.typeCheck (.ref (.var (.name "typedValNode"))) corpusType_89) (.typeCheck (.ref (.var (.name "typedValNode"))) corpusType_88))))]) false), (.return_ (.record "JSONParseRecord" [("ParseNode", (.ref (.var (.name "typedValNode")))), ("Key", (.ref (.var (.name "key")))), ("Value", (.ref (.var (.name "val")))), ("Elements", (.ref (.var (.name "elements")))), ("Entries", (.ref (.var (.name "entries"))))]))])
}

def corpusFunc_716 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateListFromArrayLike",
  params := [{ name := "obj", ty := corpusType_11, optional := false }, { name := "validElementTypes", ty := corpusType_331, optional := true }],
  retTy := corpusType_332,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "validElementTypes")))) (.seq [(.assign (.var (.name "validElementTypes")) (.enum "all"))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "obj"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "LengthOfArrayLike" []) [(.ref (.var (.name "obj")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "len" (.ref (.var (.temp 2)))), (.let_ "list" (.list [])), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "len")))) (.seq [(.call (.temp 3) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "index"))))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.let_ "indexName" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "Get" []) [(.ref (.var (.name "obj"))), (.ref (.var (.name "indexName")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 4)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "validElementTypes"))) (.enum "property-key")) (.unary .not (.typeCheck (.ref (.var (.name "next"))) corpusType_91))) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.push (.ref (.var (.name "next"))) (.ref (.var (.name "list"))) false), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "list"))) corpusType_4) (.return_ (.ref (.var (.name "list")))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.name "list")))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_717 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateListIteratorRecord",
  params := [{ name := "list", ty := corpusType_117, optional := false }],
  retTy := corpusType_55,
  body := (.seq [(.let_ "closure" (.clo "CreateListIteratorRecord:clo0" ["list"])), (.call (.temp 0) (.clo "CreateIteratorFromClosure" []) [(.ref (.var (.name "closure"))), (.enum "empty"), (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Iterator.prototype%")))]), (.let_ "iterator" (.ref (.var (.temp 0)))), (.return_ (.record "IteratorRecord" [("Iterator", (.ref (.var (.name "iterator")))), ("NextMethod", (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorPrototype.next%")))), ("Done", (.bool false))]))])
}

def corpusFunc_718 : Func :=
{
  main := false,
  kind := .clo,
  name := "CreateListIteratorRecord:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.assign (.var (.temp 1)) (.ref (.var (.name "list")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "E" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.call (.temp 2) (.clo "CreateIteratorResultObject" []) [(.ref (.var (.name "E"))), (.bool false)]), (.call (.temp 3) (.clo "GeneratorYield" []) [(.ref (.var (.temp 2)))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.call (.temp 4) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_719 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateMapIterator",
  params := [{ name := "map", ty := corpusType_11, optional := false }, { name := "kind", ty := corpusType_315, optional := false }],
  retTy := corpusType_333,
  body := (.seq [(.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "map"))), (.str "MapData")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "closure" (.clo "CreateMapIterator:clo0" ["map", "kind"])), (.call (.temp 1) (.clo "CreateIteratorFromClosure" []) [(.ref (.var (.name "closure"))), (.str "%MapIteratorPrototype%"), (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%MapIteratorPrototype%")))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_720 : Func :=
{
  main := false,
  kind := .clo,
  name := "CreateMapIterator:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.let_ "entries" (.ref (.field (.var (.name "map")) (.str "MapData")))), (.let_ "index" (.math { num := 0, den := 1 })), (.let_ "numEntries" (.sizeOf (.ref (.var (.name "entries"))))), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "numEntries")))) (.seq [(.let_ "e" (.ref (.field (.var (.name "entries")) (.ref (.var (.name "index")))))), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "e")) (.str "Key"))) (.enum "empty"))) (.seq [(.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "key")) (.seq [(.let_ "result" (.ref (.field (.var (.name "e")) (.str "Key"))))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "value")) (.seq [(.let_ "result" (.ref (.field (.var (.name "e")) (.str "Value"))))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "kind"))) (.enum "key+value"))), (.call (.temp 0) (.clo "CreateArrayFromList" []) [(.list [(.ref (.field (.var (.name "e")) (.str "Key"))), (.ref (.field (.var (.name "e")) (.str "Value")))])]), (.let_ "result" (.ref (.var (.temp 0))))]) false)]) false), (.call (.temp 1) (.clo "CreateIteratorResultObject" []) [(.ref (.var (.name "result"))), (.bool false)]), (.call (.temp 2) (.clo "GeneratorYield" []) [(.ref (.var (.temp 1)))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), .nop, (.assign (.var (.name "numEntries")) (.sizeOf (.ref (.var (.name "entries")))))]) (.seq []) false)])), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_721 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateMappedArgumentsObject",
  params := [{ name := "func", ty := corpusType_0, optional := false }, { name := "formals", ty := corpusType_114, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }, { name := "env", ty := corpusType_125, optional := false }],
  retTy := corpusType_334,
  body := (.seq [(.assert (.yet "_formals_ does not contain a rest parameter, any binding patterns, or any initializers. It may contain duplicate identifiers")), (.let_ "len" (.sizeOf (.ref (.var (.name "argumentsList"))))), (.call (.temp 0) (.clo "MakeBasicObject" []) [(.list [(.str "Prototype"), (.str "Extensible"), (.str "ParameterMap")])]), (.let_ "obj" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "obj")) (.str "GetOwnProperty")) (.clo "Record[ArgumentsExoticObject].GetOwnProperty" [])), (.assign (.field (.var (.name "obj")) (.str "DefineOwnProperty")) (.clo "Record[ArgumentsExoticObject].DefineOwnProperty" [])), (.assign (.field (.var (.name "obj")) (.str "Get")) (.clo "Record[ArgumentsExoticObject].Get" [])), (.assign (.field (.var (.name "obj")) (.str "Set")) (.clo "Record[ArgumentsExoticObject].Set" [])), (.assign (.field (.var (.name "obj")) (.str "Delete")) (.clo "Record[ArgumentsExoticObject].Delete" [])), (.assign (.field (.var (.name "obj")) (.str "Prototype")) (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))), (.call (.temp 1) (.clo "OrdinaryObjectCreate" []) [.null]), (.let_ "map" (.ref (.var (.temp 1)))), (.assign (.field (.var (.name "obj")) (.str "ParameterMap")) (.ref (.var (.name "map")))), (.sdoCall (.temp 2) (.ref (.var (.name "formals"))) "BoundNames" []), (.let_ "parameterNames" (.ref (.var (.temp 2)))), (.let_ "numberOfParameters" (.sizeOf (.ref (.var (.name "parameterNames"))))), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "len")))) (.seq [(.let_ "val" (.ref (.field (.var (.name "argumentsList")) (.ref (.var (.name "index")))))), (.call (.temp 3) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "index"))))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.ref (.var (.temp 3))), (.ref (.var (.name "val")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))])), (.call (.temp 5) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "length"), (.record "PropertyDescriptor" [("Value", (.convert .toNumber (.ref (.var (.name "len"))))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.let_ "mappedNames" (.list [])), (.assign (.var (.name "index")) (.binary .sub (.ref (.var (.name "numberOfParameters"))) (.math { num := 1, den := 1 }))), (.while_ (.unary .not (.binary .lt (.ref (.var (.name "index"))) (.math { num := 0, den := 1 }))) (.seq [(.let_ "name" (.ref (.field (.var (.name "parameterNames")) (.ref (.var (.name "index")))))), (.if_ (.unary .not (.contains (.ref (.var (.name "mappedNames"))) (.ref (.var (.name "name"))))) (.seq [(.push (.ref (.var (.name "name"))) (.ref (.var (.name "mappedNames"))) false), (.if_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "len")))) (.seq [(.call (.temp 6) (.clo "MakeArgGetter" []) [(.ref (.var (.name "name"))), (.ref (.var (.name "env")))]), (.let_ "g" (.ref (.var (.temp 6)))), (.call (.temp 7) (.clo "MakeArgSetter" []) [(.ref (.var (.name "name"))), (.ref (.var (.name "env")))]), (.let_ "p" (.ref (.var (.temp 7)))), (.call (.temp 9) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "index"))))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_6)), (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))), (.call (.temp 8) (.ref (.field (.var (.name "map")) (.str "DefineOwnProperty"))) [(.ref (.var (.name "map"))), (.ref (.var (.temp 9))), (.record "PropertyDescriptor" [("Set", (.ref (.var (.name "p")))), ("Get", (.ref (.var (.name "g")))), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_6)), (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value"))))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.name "index")) (.binary .sub (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))])), (.call (.temp 10) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.ref (.field (.var (.global "SYMBOL")) (.str "iterator"))), (.record "PropertyDescriptor" [("Value", (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Array.prototype.values%")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_6)), (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))), (.call (.temp 11) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "callee"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "func")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_6)), (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))), (.return_ (.ref (.var (.name "obj"))))])
}

def corpusFunc_722 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateNonEnumerableDataPropertyOrThrow",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .and (.typeCheck (.ref (.var (.name "O"))) corpusType_335) (.ref (.field (.var (.name "O")) (.str "Extensible"))))), (.let_ "newDesc" (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "V")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])), (.call (.temp 0) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "newDesc")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.return_ (.enum "unused"))])
}

def corpusFunc_723 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreatePerIterationEnvironment",
  params := [{ name := "perIterationBindings", ty := corpusType_54, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.if_ (.unary .not (.binary .eq (.sizeOf (.ref (.var (.name "perIterationBindings")))) (.math { num := 0, den := 1 }))) (.seq [(.let_ "lastIterationEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "outer" (.ref (.field (.var (.name "lastIterationEnv")) (.str "OuterEnv")))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "outer"))) .null))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "outer")))]), (.let_ "thisIterationEnv" (.ref (.var (.temp 0)))), (.assign (.var (.temp 2)) (.ref (.var (.name "perIterationBindings")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "bn" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.call (.temp 3) (.ref (.field (.var (.name "thisIterationEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "thisIterationEnv"))), (.ref (.var (.name "bn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.ref (.field (.var (.name "lastIterationEnv")) (.str "GetBindingValue"))) [(.ref (.var (.name "lastIterationEnv"))), (.ref (.var (.name "bn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "lastValue" (.ref (.var (.temp 4)))), (.call (.temp 5) (.ref (.field (.var (.name "thisIterationEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "thisIterationEnv"))), (.ref (.var (.name "bn"))), (.ref (.var (.name "lastValue")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "thisIterationEnv"))))]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_724 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateRegExpStringIterator",
  params := [{ name := "R", ty := corpusType_0, optional := false }, { name := "S", ty := corpusType_21, optional := false }, { name := "global", ty := corpusType_19, optional := false }, { name := "fullUnicode", ty := corpusType_19, optional := false }],
  retTy := corpusType_0,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%RegExpStringIteratorPrototype%"))), (.list [(.str "IteratingRegExp"), (.str "IteratedString"), (.str "Global"), (.str "Unicode"), (.str "Done")])]), (.let_ "iterator" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "iterator")) (.str "IteratingRegExp")) (.ref (.var (.name "R")))), (.assign (.field (.var (.name "iterator")) (.str "IteratedString")) (.ref (.var (.name "S")))), (.assign (.field (.var (.name "iterator")) (.str "Global")) (.ref (.var (.name "global")))), (.assign (.field (.var (.name "iterator")) (.str "Unicode")) (.ref (.var (.name "fullUnicode")))), (.assign (.field (.var (.name "iterator")) (.str "Done")) (.bool false)), (.return_ (.ref (.var (.name "iterator"))))])
}

def corpusFunc_725 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateResolvingFunctions",
  params := [{ name := "toResolve", ty := corpusType_122, optional := false }],
  retTy := corpusType_336,
  body := (.seq [(.let_ "promiseOrEmpty" (.record "" [("Value", (.ref (.var (.name "toResolve"))))])), (.let_ "resolveSteps" (.clo "CreateResolvingFunctions:clo0" ["promiseOrEmpty"])), (.call (.temp 0) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "resolveSteps"))), (.math { num := 1, den := 1 }), (.str ""), (.list [])]), (.let_ "resolve" (.ref (.var (.temp 0)))), (.let_ "rejectSteps" (.clo "CreateResolvingFunctions:clo1" ["promiseOrEmpty"])), (.call (.temp 1) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "rejectSteps"))), (.math { num := 1, den := 1 }), (.str ""), (.list [])]), (.let_ "reject" (.ref (.var (.temp 1)))), (.return_ (.record "" [("Resolve", (.ref (.var (.name "resolve")))), ("Reject", (.ref (.var (.name "reject"))))]))])
}

def corpusFunc_726 : Func :=
{
  main := false,
  kind := .clo,
  name := "CreateResolvingFunctions:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "resolution") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "resolution"))]) (.let_ "resolution" .undef) false), (.if_ (.binary .eq (.ref (.field (.var (.name "promiseOrEmpty")) (.str "Value"))) (.enum "empty")) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.let_ "promise" (.ref (.field (.var (.name "promiseOrEmpty")) (.str "Value")))), (.assign (.field (.var (.name "promiseOrEmpty")) (.str "Value")) (.enum "empty")), (.call (.temp 1) (.clo "SameValue" []) [(.ref (.var (.name "resolution"))), (.ref (.var (.name "promise")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.let_ "selfResolutionError" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "RejectPromise" []) [(.ref (.var (.name "promise"))), (.ref (.var (.name "selfResolutionError")))]), (.call (.temp 4) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "resolution"))) corpusType_0)) (.seq [(.call (.temp 5) (.clo "FulfillPromise" []) [(.ref (.var (.name "promise"))), (.ref (.var (.name "resolution")))]), (.call (.temp 6) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.call (.temp 7) (.clo "Get" []) [(.ref (.var (.name "resolution"))), (.str "then")]), (.call (.temp 8) (.clo "Completion" []) [(.ref (.var (.temp 7)))]), (.let_ "then" (.ref (.var (.temp 8)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "then"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "then")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 9) (.clo "RejectPromise" []) [(.ref (.var (.name "promise"))), (.ref (.field (.var (.name "then")) (.str "Value")))]), (.call (.temp 10) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.let_ "thenAction" (.ref (.field (.var (.name "then")) (.str "Value")))), (.call (.temp 11) (.clo "IsCallable" []) [(.ref (.var (.name "thenAction")))]), (.if_ (.binary .eq (.ref (.var (.temp 11))) (.bool false)) (.seq [(.call (.temp 12) (.clo "FulfillPromise" []) [(.ref (.var (.name "promise"))), (.ref (.var (.name "resolution")))]), (.call (.temp 13) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false), (.call (.temp 14) (.clo "HostMakeJobCallback" []) [(.ref (.var (.name "thenAction")))]), (.let_ "thenJobCallback" (.ref (.var (.temp 14)))), (.call (.temp 15) (.clo "NewPromiseResolveThenableJob" []) [(.ref (.var (.name "promise"))), (.ref (.var (.name "resolution"))), (.ref (.var (.name "thenJobCallback")))]), (.let_ "job" (.ref (.var (.temp 15)))), (.call (.temp 16) (.clo "HostEnqueuePromiseJob" []) [(.ref (.field (.var (.name "job")) (.str "Job"))), (.ref (.field (.var (.name "job")) (.str "Realm")))]), (.call (.temp 17) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 17))))])
}

def corpusFunc_727 : Func :=
{
  main := false,
  kind := .clo,
  name := "CreateResolvingFunctions:clo1",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "reason") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "reason"))]) (.let_ "reason" .undef) false), (.if_ (.binary .eq (.ref (.field (.var (.name "promiseOrEmpty")) (.str "Value"))) (.enum "empty")) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.let_ "promise" (.ref (.field (.var (.name "promiseOrEmpty")) (.str "Value")))), (.assign (.field (.var (.name "promiseOrEmpty")) (.str "Value")) (.enum "empty")), (.call (.temp 1) (.clo "RejectPromise" []) [(.ref (.var (.name "promise"))), (.ref (.var (.name "reason")))]), (.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_728 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateSetIterator",
  params := [{ name := "set", ty := corpusType_11, optional := false }, { name := "kind", ty := corpusType_337, optional := false }],
  retTy := corpusType_333,
  body := (.seq [(.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "set"))), (.str "SetData")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "closure" (.clo "CreateSetIterator:clo0" ["set", "kind"])), (.call (.temp 1) (.clo "CreateIteratorFromClosure" []) [(.ref (.var (.name "closure"))), (.str "%SetIteratorPrototype%"), (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%SetIteratorPrototype%")))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_729 : Func :=
{
  main := false,
  kind := .clo,
  name := "CreateSetIterator:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.let_ "index" (.math { num := 0, den := 1 })), (.let_ "entries" (.ref (.field (.var (.name "set")) (.str "SetData")))), (.let_ "numEntries" (.sizeOf (.ref (.var (.name "entries"))))), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "numEntries")))) (.seq [(.let_ "e" (.ref (.field (.var (.name "entries")) (.ref (.var (.name "index")))))), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "e"))) (.enum "empty"))) (.seq [(.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "key+value")) (.seq [(.call (.temp 0) (.clo "CreateArrayFromList" []) [(.list [(.ref (.var (.name "e"))), (.ref (.var (.name "e")))])]), (.let_ "result" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "CreateIteratorResultObject" []) [(.ref (.var (.name "result"))), (.bool false)]), (.call (.temp 2) (.clo "GeneratorYield" []) [(.ref (.var (.temp 1)))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false)]) (.seq [(.assert (.binary .eq (.ref (.var (.name "kind"))) (.enum "value"))), (.call (.temp 3) (.clo "CreateIteratorResultObject" []) [(.ref (.var (.name "e"))), (.bool false)]), (.call (.temp 4) (.clo "GeneratorYield" []) [(.ref (.var (.temp 3)))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false)]) false), .nop, (.assign (.var (.name "numEntries")) (.sizeOf (.ref (.var (.name "entries")))))]) (.seq []) false)])), (.call (.temp 5) (.clo "NormalCompletion" []) [(.enum "unused")]), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_730 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateSharedByteDataBlock",
  params := [{ name := "size", ty := corpusType_22, optional := false }],
  retTy := corpusType_338,
  body := (.seq [(.expr (.yet "Let _db_ be a new Shared Data Block value consisting of _size_ bytes. If it is impossible to create such a Shared Data Block, throw a *RangeError* exception.")), (.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.let_ "execution" (.ref (.field (.var (.name "AR")) (.str "CandidateExecution")))), (.expr (.yet "Let _eventsRecord_ be the Agent Events Record of _execution_.[[EventsRecords]] whose [[AgentSignifier]] is AgentSignifier().")), (.let_ "zero" (.list [(.math { num := 0, den := 1 })])), (.expr (.yet "For each index _i_ of _db_, do\n  1. Append WriteSharedMemory { [[Order]]: ~init~, [[NoTear]]: *true*, [[Block]]: _db_, [[ByteIndex]]: _i_, [[ElementSize]]: 1, [[Payload]]: _zero_ } to _eventsRecord_.[[EventList]].")), (.if_ (.typeCheck (.ref (.var (.name "db"))) corpusType_4) (.return_ (.ref (.var (.name "db")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "db")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_731 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateUnmappedArgumentsObject",
  params := [{ name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_335,
  body := (.seq [(.let_ "len" (.sizeOf (.ref (.var (.name "argumentsList"))))), (.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%"))), (.list [(.str "ParameterMap")])]), (.let_ "obj" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "obj")) (.str "ParameterMap")) .undef), (.call (.temp 1) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "length"), (.record "PropertyDescriptor" [("Value", (.convert .toNumber (.ref (.var (.name "len"))))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "len")))) (.seq [(.let_ "val" (.ref (.field (.var (.name "argumentsList")) (.ref (.var (.name "index")))))), (.call (.temp 2) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "index"))))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.call (.temp 3) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.ref (.var (.temp 2))), (.ref (.var (.name "val")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))])), (.call (.temp 4) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.ref (.field (.var (.global "SYMBOL")) (.str "iterator"))), (.record "PropertyDescriptor" [("Value", (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Array.prototype.values%")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.call (.temp 5) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "callee"), (.record "PropertyDescriptor" [("Get", (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%ThrowTypeError%")))), ("Set", (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%ThrowTypeError%")))), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.return_ (.ref (.var (.name "obj"))))])
}

def corpusFunc_732 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DEFAULT:AllPrivateIdentifiersValid",
  params := [{ name := "this", ty := corpusType_114, optional := false }, { name := "names", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.assign (.var (.temp 1)) (.ref (.var (.name "this")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 2)) (.sizeOf (.ref (.var (.temp 1))))), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.ref (.var (.temp 2)))) (.seq [(.if_ (.exists (.field (.var (.temp 1)) (.ref (.var (.temp 0))))) (.seq [(.let_ "child" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.instanceOf (.ref (.var (.name "child"))) (.grammarSymbol "" [])) (.seq [(.sdoCall (.temp 3) (.ref (.var (.name "child"))) "AllPrivateIdentifiersValid" [(.ref (.var (.name "names")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.bool true))])
}

def corpusFunc_733 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DEFAULT:Contains",
  params := [{ name := "this", ty := corpusType_114, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.assign (.var (.temp 1)) (.ref (.var (.name "this")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 2)) (.sizeOf (.ref (.var (.temp 1))))), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.ref (.var (.temp 2)))) (.seq [(.if_ (.exists (.field (.var (.temp 1)) (.ref (.var (.temp 0))))) (.seq [(.let_ "child" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.instanceOf (.ref (.var (.name "child"))) (.ref (.var (.name "symbol")))) (.return_ (.bool true)) (.seq []) false), (.if_ (.instanceOf (.ref (.var (.name "child"))) (.grammarSymbol "" [])) (.seq [(.sdoCall (.name "result") (.ref (.var (.name "child"))) "Contains" [(.ref (.var (.name "symbol")))]), (.let_ "contained" (.ref (.var (.name "result")))), (.if_ (.binary .eq (.ref (.var (.name "contained"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.bool false))])
}

def corpusFunc_734 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DEFAULT:ContainsArguments",
  params := [{ name := "this", ty := corpusType_114, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.assign (.var (.temp 1)) (.ref (.var (.name "this")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 2)) (.sizeOf (.ref (.var (.temp 1))))), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.ref (.var (.temp 2)))) (.seq [(.if_ (.exists (.field (.var (.temp 1)) (.ref (.var (.temp 0))))) (.seq [(.let_ "child" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.instanceOf (.ref (.var (.name "child"))) (.grammarSymbol "" [])) (.seq [(.sdoCall (.temp 3) (.ref (.var (.name "child"))) "ContainsArguments" []), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.bool false))])
}

def corpusFunc_735 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DateFromTime",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_340,
  body := (.seq [(.call (.temp 0) (.clo "InLeapYear" []) [(.ref (.var (.name "t")))]), (.let_ "inLeapYear" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "DayWithinYear" []) [(.ref (.var (.name "t")))]), (.let_ "dayWithinYear" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MonthFromTime" []) [(.ref (.var (.name "t")))]), (.let_ "month" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (0.0 : Float))) (.seq [(.return_ (.binary .add (.ref (.var (.name "dayWithinYear"))) (.number (1.0 : Float))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (1.0 : Float))) (.seq [(.return_ (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (30.0 : Float))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (2.0 : Float))) (.seq [(.return_ (.binary .sub (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (58.0 : Float))) (.ref (.var (.name "inLeapYear")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (3.0 : Float))) (.seq [(.return_ (.binary .sub (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (89.0 : Float))) (.ref (.var (.name "inLeapYear")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (4.0 : Float))) (.seq [(.return_ (.binary .sub (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (119.0 : Float))) (.ref (.var (.name "inLeapYear")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (5.0 : Float))) (.seq [(.return_ (.binary .sub (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (150.0 : Float))) (.ref (.var (.name "inLeapYear")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (6.0 : Float))) (.seq [(.return_ (.binary .sub (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (180.0 : Float))) (.ref (.var (.name "inLeapYear")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (7.0 : Float))) (.seq [(.return_ (.binary .sub (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (211.0 : Float))) (.ref (.var (.name "inLeapYear")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (8.0 : Float))) (.seq [(.return_ (.binary .sub (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (242.0 : Float))) (.ref (.var (.name "inLeapYear")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (9.0 : Float))) (.seq [(.return_ (.binary .sub (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (272.0 : Float))) (.ref (.var (.name "inLeapYear")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "month"))) (.number (10.0 : Float))) (.seq [(.return_ (.binary .sub (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (303.0 : Float))) (.ref (.var (.name "inLeapYear")))))]) (.seq []) false), (.assert (.binary .eq (.ref (.var (.name "month"))) (.number (11.0 : Float)))), (.return_ (.binary .sub (.binary .sub (.ref (.var (.name "dayWithinYear"))) (.number (333.0 : Float))) (.ref (.var (.name "inLeapYear")))))])
}

def corpusFunc_736 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DateString",
  params := [{ name := "tv", ty := corpusType_341, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.expr (.yet "Let _weekday_ be the Name of the entry in <emu-xref href=\"#sec-todatestring-day-names\"></emu-xref> with the Number WeekDay(_tv_).")), (.expr (.yet "Let _month_ be the Name of the entry in <emu-xref href=\"#sec-todatestring-month-names\"></emu-xref> with the Number MonthFromTime(_tv_).")), (.call (.temp 0) (.clo "DateFromTime" []) [(.ref (.var (.name "tv")))]), (.call (.temp 1) (.clo "ToZeroPaddedDecimalString" []) [(.convert .toMath (.ref (.var (.temp 0)))), (.math { num := 2, den := 1 })]), (.let_ "day" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "YearFromTime" []) [(.ref (.var (.name "tv")))]), (.let_ "yv" (.ref (.var (.temp 2)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "yv"))) (.number (0.0 : Float))) (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "yv"))))) (.seq [(.let_ "yearSign" (.str ""))]) (.seq [(.let_ "yearSign" (.str "-"))]) false), (.call (.temp 3) (.clo "ToZeroPaddedDecimalString" []) [(.unary .abs (.convert .toMath (.ref (.var (.name "yv"))))), (.math { num := 4, den := 1 })]), (.let_ "paddedYear" (.ref (.var (.temp 3)))), (.return_ (.variadic .concat [(.ref (.var (.name "weekday"))), (.codeUnit 32), (.ref (.var (.name "month"))), (.codeUnit 32), (.ref (.var (.name "day"))), (.codeUnit 32), (.ref (.var (.name "yearSign"))), (.ref (.var (.name "paddedYear")))]))])
}

def corpusFunc_737 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Day",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.return_ (.convert .toNumber (.unary .floor (.convert .toMath (.binary .div (.ref (.var (.name "t"))) (.number (86400000.0 : Float)))))))])
}

def corpusFunc_738 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DayFromYear",
  params := [{ name := "y", ty := corpusType_342, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.let_ "ry" (.convert .toMath (.ref (.var (.name "y"))))), .nop, (.let_ "numYears1" (.binary .sub (.ref (.var (.name "ry"))) (.math { num := 1970, den := 1 }))), (.let_ "numYears4" (.unary .floor (.binary .div (.binary .sub (.ref (.var (.name "ry"))) (.math { num := 1969, den := 1 })) (.math { num := 4, den := 1 })))), (.let_ "numYears100" (.unary .floor (.binary .div (.binary .sub (.ref (.var (.name "ry"))) (.math { num := 1901, den := 1 })) (.math { num := 100, den := 1 })))), (.let_ "numYears400" (.unary .floor (.binary .div (.binary .sub (.ref (.var (.name "ry"))) (.math { num := 1601, den := 1 })) (.math { num := 400, den := 1 })))), (.return_ (.convert .toNumber (.binary .add (.binary .sub (.binary .add (.binary .mul (.math { num := 365, den := 1 }) (.ref (.var (.name "numYears1")))) (.ref (.var (.name "numYears4")))) (.ref (.var (.name "numYears100")))) (.ref (.var (.name "numYears400"))))))])
}

def corpusFunc_739 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DayWithinYear",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_343,
  body := (.seq [(.call (.temp 0) (.clo "Day" []) [(.ref (.var (.name "t")))]), (.call (.temp 1) (.clo "YearFromTime" []) [(.ref (.var (.name "t")))]), (.call (.temp 2) (.clo "DayFromYear" []) [(.ref (.var (.temp 1)))]), (.return_ (.binary .sub (.ref (.var (.temp 0))) (.ref (.var (.temp 2)))))])
}

def corpusFunc_740 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DaysInYear",
  params := [{ name := "y", ty := corpusType_342, optional := false }],
  retTy := corpusType_344,
  body := (.seq [(.let_ "ry" (.convert .toMath (.ref (.var (.name "y"))))), (.if_ (.binary .equal (.binary .mod (.ref (.var (.name "ry"))) (.math { num := 400, den := 1 })) (.math { num := 0, den := 1 })) (.seq [(.return_ (.number (366.0 : Float)))]) (.seq []) false), (.if_ (.binary .equal (.binary .mod (.ref (.var (.name "ry"))) (.math { num := 100, den := 1 })) (.math { num := 0, den := 1 })) (.seq [(.return_ (.number (365.0 : Float)))]) (.seq []) false), (.if_ (.binary .equal (.binary .mod (.ref (.var (.name "ry"))) (.math { num := 4, den := 1 })) (.math { num := 0, den := 1 })) (.seq [(.return_ (.number (366.0 : Float)))]) (.seq []) false), (.return_ (.number (365.0 : Float)))])
}

def corpusFunc_741 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DebuggerStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_345, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_742 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DecimalBigIntegerLiteral[0,0].NumericValue",
  params := [{ name := "this", ty := corpusType_346, optional := false }],
  retTy := corpusType_302,
  body := (.seq [(.return_ (.bigint 0))])
}

def corpusFunc_743 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DecimalBigIntegerLiteral[1,0].NumericValue",
  params := [{ name := "this", ty := corpusType_347, optional := false }],
  retTy := corpusType_302,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.convert .toBigInt (.ref (.var (.temp 0)))))])
}

def corpusFunc_744 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DecimalBigIntegerLiteral[1,1].NumericValue",
  params := [{ name := "this", ty := corpusType_347, optional := false }],
  retTy := corpusType_302,
  body := (.seq [(.let_ "n" (.sizeOf (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.let_ "mv" (.binary .add (.binary .mul (.ref (.var (.temp 0))) (.binary .pow (.math { num := 10, den := 1 }) (.ref (.var (.name "n"))))) (.ref (.var (.temp 1))))), (.return_ (.convert .toBigInt (.ref (.var (.name "mv")))))])
}

def corpusFunc_745 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DecimalBigIntegerLiteral[2,0].NumericValue",
  params := [{ name := "this", ty := corpusType_348, optional := false }],
  retTy := corpusType_302,
  body := (.seq [(.let_ "n" (.sizeOf (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "MV" []), (.let_ "mv" (.binary .add (.binary .mul (.ref (.var (.temp 0))) (.binary .pow (.math { num := 10, den := 1 }) (.ref (.var (.name "n"))))) (.ref (.var (.temp 1))))), (.return_ (.convert .toBigInt (.ref (.var (.name "mv")))))])
}

def corpusFunc_746 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DecimalEscape[0,0].CapturingGroupNumber",
  params := [{ name := "this", ty := corpusType_349, optional := false }],
  retTy := corpusType_350,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_747 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DecimalEscape[0,1].CapturingGroupNumber",
  params := [{ name := "this", ty := corpusType_349, optional := false }],
  retTy := corpusType_350,
  body := (.seq [(.let_ "n" (.sizeOf (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.return_ (.binary .add (.binary .mul (.ref (.var (.temp 0))) (.binary .pow (.math { num := 10, den := 1 }) (.ref (.var (.name "n"))))) (.ref (.var (.temp 1)))))])
}

def corpusFunc_748 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Declaration[1,0].DeclarationPart",
  params := [{ name := "this", ty := corpusType_351, optional := false }],
  retTy := corpusType_114,
  body := (.seq [(.return_ (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))])
}

def corpusFunc_749 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Declaration[2,0].DeclarationPart",
  params := [{ name := "this", ty := corpusType_352, optional := false }],
  retTy := corpusType_114,
  body := (.seq [(.return_ (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))])
}

def corpusFunc_750 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Decode",
  params := [{ name := "string", ty := corpusType_21, optional := false }, { name := "preserveEscapeSet", ty := corpusType_21, optional := false }],
  retTy := corpusType_353,
  body := (.seq [(.let_ "len" (.sizeOf (.ref (.var (.name "string"))))), (.let_ "R" (.str "")), (.let_ "k" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "k"))) (.ref (.var (.name "len")))) (.seq [(.let_ "C" (.ref (.field (.var (.name "string")) (.ref (.var (.name "k")))))), (.let_ "S" (.ref (.var (.name "C")))), (.if_ (.binary .eq (.ref (.var (.name "C"))) (.codeUnit 37)) (.seq [(.if_ (.binary .lt (.ref (.var (.name "len"))) (.binary .add (.ref (.var (.name "k"))) (.math { num := 3, den := 1 }))) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%URIError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "escape" (.substring (.ref (.var (.name "string"))) (.ref (.var (.name "k"))) (some (.binary .add (.ref (.var (.name "k"))) (.math { num := 3, den := 1 }))))), (.call (.temp 2) (.clo "ParseHexOctet" []) [(.ref (.var (.name "string"))), (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 }))]), (.let_ "B" (.ref (.var (.temp 2)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "B"))) corpusType_23)) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%URIError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 2, den := 1 }))), (.expr (.yet "Let _n_ be the number of leading 1 bits in _B_.")), (.if_ (.binary .equal (.ref (.var (.name "n"))) (.math { num := 0, den := 1 })) (.seq [(.let_ "asciiChar" (.convert .toCodeUnit (.ref (.var (.name "B"))))), (.if_ (.contains (.ref (.var (.name "preserveEscapeSet"))) (.ref (.var (.name "asciiChar")))) (.seq [(.assign (.var (.name "S")) (.ref (.var (.name "escape"))))]) (.seq [(.assign (.var (.name "S")) (.ref (.var (.name "asciiChar"))))]) false)]) (.seq [(.if_ (.binary .or (.binary .equal (.ref (.var (.name "n"))) (.math { num := 1, den := 1 })) (.binary .lt (.math { num := 4, den := 1 }) (.ref (.var (.name "n"))))) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%URIError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.let_ "Octets" (.list [(.ref (.var (.name "B")))])), (.let_ "j" (.math { num := 1, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "j"))) (.ref (.var (.name "n")))) (.seq [(.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .lt (.ref (.var (.name "len"))) (.binary .add (.ref (.var (.name "k"))) (.math { num := 3, den := 1 }))) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%URIError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "string")) (.ref (.var (.name "k"))))) (.codeUnit 37))) (.seq [(.call (.temp 9) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%URIError.prototype%")]), (.call (.temp 10) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.call (.temp 11) (.clo "ParseHexOctet" []) [(.ref (.var (.name "string"))), (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 }))]), (.let_ "continuationByte" (.ref (.var (.temp 11)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "continuationByte"))) corpusType_23)) (.seq [(.call (.temp 12) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%URIError.prototype%")]), (.call (.temp 13) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 12)))]), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false), (.push (.ref (.var (.name "continuationByte"))) (.ref (.var (.name "Octets"))) false), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 2, den := 1 }))), (.assign (.var (.name "j")) (.binary .add (.ref (.var (.name "j"))) (.math { num := 1, den := 1 })))])), (.assert (.binary .eq (.sizeOf (.ref (.var (.name "Octets")))) (.ref (.var (.name "n"))))), (.expr (.yet "If _Octets_ does not contain a valid UTF-8 encoding of a Unicode code point, throw a *URIError* exception.")), (.expr (.yet "Let _V_ be the code point obtained by applying the UTF-8 transformation to _Octets_, that is, from a List of octets into a 21-bit value.")), (.call (.temp 14) (.clo "UTF16EncodeCodePoint" []) [(.ref (.var (.name "V")))]), (.assign (.var (.name "S")) (.ref (.var (.temp 14))))]) false)]) (.seq []) false), (.assign (.var (.name "R")) (.variadic .concat [(.ref (.var (.name "R"))), (.ref (.var (.name "S")))])), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.return_ (.ref (.var (.name "R")))) (.seq []) false), (.call (.temp 15) (.clo "NormalCompletion" []) [(.ref (.var (.name "R")))]), (.return_ (.ref (.var (.temp 15))))])
}

def corpusFunc_751 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DecodeFinalBase64Chunk",
  params := [{ name := "chunk", ty := corpusType_354, optional := false }, { name := "throwOnExtraBits", ty := corpusType_19, optional := false }],
  retTy := corpusType_355,
  body := (.seq [(.let_ "chunkLength" (.sizeOf (.ref (.var (.name "chunk"))))), (.if_ (.binary .equal (.ref (.var (.name "chunkLength"))) (.math { num := 2, den := 1 })) (.seq [(.assign (.var (.name "chunk")) (.variadic .concat [(.ref (.var (.name "chunk"))), (.str "AA")]))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "chunkLength"))) (.math { num := 3, den := 1 }))), (.assign (.var (.name "chunk")) (.variadic .concat [(.ref (.var (.name "chunk"))), (.str "A")]))]) false), (.call (.temp 0) (.clo "DecodeFullLengthBase64Chunk" []) [(.ref (.var (.name "chunk")))]), (.let_ "bytes" (.ref (.var (.temp 0)))), (.if_ (.binary .equal (.ref (.var (.name "chunkLength"))) (.math { num := 2, den := 1 })) (.seq [(.if_ (.binary .and (.binary .eq (.ref (.var (.name "throwOnExtraBits"))) (.bool true)) (.unary .not (.binary .equal (.ref (.field (.var (.name "bytes")) (.math { num := 1, den := 1 }))) (.math { num := 0, den := 1 })))) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.assign (.var (.temp 3)) (.list [(.ref (.field (.var (.name "bytes")) (.math { num := 0, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "throwOnExtraBits"))) (.bool true)) (.unary .not (.binary .equal (.ref (.field (.var (.name "bytes")) (.math { num := 2, den := 1 }))) (.math { num := 0, den := 1 })))) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.assign (.var (.temp 7)) (.list [(.ref (.field (.var (.name "bytes")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "bytes")) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_4) (.return_ (.ref (.var (.temp 7)))) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_752 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DecodeFullLengthBase64Chunk",
  params := [{ name := "chunk", ty := corpusType_356, optional := false }],
  retTy := corpusType_357,
  body := (.seq [(.expr (.yet "Let _byteSequence_ be the unique sequence of 3 bytes resulting from decoding _chunk_ as base64 (i.e., the sequence such that applying the base64 encoding specified in section 4 of <a href=\"https://datatracker.ietf.org/doc/html/rfc4648\">RFC 4648</a> to _byteSequence_ would produce _chunk_).")), (.expr (.yet "Return a List whose elements are the elements of _byteSequence_, in order."))])
}

def corpusFunc_753 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_358, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_754 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_358, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_755 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_358, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_756 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_358, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_757 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_358, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_758 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_358, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_759 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_358, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_760 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_358, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_761 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_358, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_762 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,1].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_358, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_763 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,1].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_358, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_764 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,1].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_358, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_765 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_358, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_766 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,1].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_358, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_767 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,1].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_358, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_768 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,1].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_358, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_769 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,1].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_358, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_770 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DefaultClause[0,1].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_358, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_771 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DefineField",
  params := [{ name := "receiver", ty := corpusType_0, optional := false }, { name := "fieldRecord", ty := corpusType_293, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "fieldName" (.ref (.field (.var (.name "fieldRecord")) (.str "Name")))), (.let_ "initializer" (.ref (.field (.var (.name "fieldRecord")) (.str "Initializer")))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "initializer"))) (.enum "empty"))) (.seq [(.call (.temp 0) (.clo "Call" []) [(.ref (.var (.name "initializer"))), (.ref (.var (.name "receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "initValue" (.ref (.var (.temp 0))))]) (.seq [(.let_ "initValue" .undef)]) false), (.if_ (.typeCheck (.ref (.var (.name "fieldName"))) corpusType_290) (.seq [(.call (.temp 1) (.clo "PrivateFieldAdd" []) [(.ref (.var (.name "receiver"))), (.ref (.var (.name "fieldName"))), (.ref (.var (.name "initValue")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq [(.assert (.typeCheck (.ref (.var (.name "fieldName"))) corpusType_91)), (.call (.temp 2) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "receiver"))), (.ref (.var (.name "fieldName"))), (.ref (.var (.name "initValue")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false)]) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_772 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DefineMethodProperty",
  params := [{ name := "homeObject", ty := corpusType_0, optional := false }, { name := "key", ty := corpusType_72, optional := false }, { name := "closure", ty := corpusType_2, optional := false }, { name := "enumerable", ty := corpusType_19, optional := false }],
  retTy := corpusType_136,
  body := (.seq [(.assert (.yet "_homeObject_ is an ordinary, extensible object")), (.if_ (.typeCheck (.ref (.var (.name "key"))) corpusType_290) (.seq [(.assign (.var (.temp 0)) (.record "PrivateElement" [("Key", (.ref (.var (.name "key")))), ("Kind", (.enum "method")), ("Value", (.ref (.var (.name "closure"))))])), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "desc" (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "closure")))), ("Writable", (.bool true)), ("Enumerable", (.ref (.var (.name "enumerable")))), ("Configurable", (.bool true))])), (.call (.temp 2) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "homeObject"))), (.ref (.var (.name "key"))), (.ref (.var (.name "desc")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), .nop, (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_773 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DefinePropertyOrThrow",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "DefineOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "desc")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "success" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "success"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_774 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DeletePropertyOrThrow",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "Delete"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "success" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "success"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_775 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DetachArrayBuffer",
  params := [{ name := "arrayBuffer", ty := corpusType_359, optional := false }, { name := "key", ty := corpusType_360, optional := true }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool false))), (.if_ (.unary .not (.exists (.var (.name "key")))) (.seq [(.assign (.var (.name "key")) .undef)]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferDetachKey"))) (.ref (.var (.name "key"))))) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.assign (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferData")) .null), (.assign (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferByteLength")) (.math { num := 0, den := 1 })), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_776 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Disjunction[1,0].CompileSubpattern",
  params := [{ name := "this", ty := corpusType_361, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.ref (.var (.name "direction")))]), (.let_ "m1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.ref (.var (.name "direction")))]), (.let_ "m2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MatchTwoAlternatives" []) [(.ref (.var (.name "m1"))), (.ref (.var (.name "m2")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_777 : Func :=
{
  main := false,
  kind := .absOp,
  name := "DoWait",
  params := [{ name := "mode", ty := corpusType_362, optional := false }, { name := "typedArray", ty := corpusType_11, optional := false }, { name := "index", ty := corpusType_11, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "timeout", ty := corpusType_11, optional := false }],
  retTy := corpusType_363,
  body := (.seq [(.call (.temp 0) (.clo "ValidateIntegerTypedArray" []) [(.ref (.var (.name "typedArray"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "taRecord" (.ref (.var (.temp 0)))), (.let_ "buffer" (.ref (.field (.field (.var (.name "taRecord")) (.str "Object")) (.str "ViewedArrayBuffer")))), (.call (.temp 1) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "buffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "ValidateAtomicAccess" []) [(.ref (.var (.name "taRecord"))), (.ref (.var (.name "index")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "byteIndexInBuffer" (.ref (.var (.temp 4)))), (.let_ "arrayTypeName" (.ref (.field (.var (.name "typedArray")) (.str "TypedArrayName")))), (.if_ (.binary .eq (.ref (.var (.name "arrayTypeName"))) (.str "BigInt64Array")) (.seq [(.call (.temp 5) (.clo "ToBigInt64" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 5))))]) (.seq [(.call (.temp 6) (.clo "ToInt32" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 6))))]) false), (.call (.temp 7) (.clo "ToNumber" []) [(.ref (.var (.name "timeout")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "q" (.ref (.var (.temp 7)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "q"))) (.number ((0.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "q"))) (.number ((1.0 / 0.0) : Float)))) (.seq [(.let_ "t" (.infinity true))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "q"))) (.number ((-1.0 / 0.0) : Float))) (.seq [(.let_ "t" (.math { num := 0, den := 1 }))]) (.seq [(.let_ "t" (.variadic .max [(.convert .toMath (.ref (.var (.name "q")))), (.math { num := 0, den := 1 })]))]) false)]) false), (.assign (.var (.temp 8)) (.binary .eq (.ref (.var (.name "mode"))) (.enum "sync"))), (.if_ (.ref (.var (.temp 8))) (.seq [(.call (.temp 9) (.clo "AgentCanSuspend" []) []), (.assign (.var (.temp 8)) (.binary .eq (.ref (.var (.temp 9))) (.bool false)))]) (.seq []) false), (.if_ (.ref (.var (.temp 8))) (.seq [(.call (.temp 10) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 11) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.let_ "block" (.ref (.field (.var (.name "buffer")) (.str "ArrayBufferData")))), (.call (.temp 12) (.clo "GetWaiterList" []) [(.ref (.var (.name "block"))), (.ref (.var (.name "byteIndexInBuffer")))]), (.let_ "WL" (.ref (.var (.temp 12)))), (.if_ (.binary .eq (.ref (.var (.name "mode"))) (.enum "sync")) (.seq [(.let_ "promiseCapability" (.enum "blocking")), (.let_ "resultObject" .undef)]) (.seq [(.call (.temp 13) (.clo "NewPromiseCapability" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_6)), (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))), (.let_ "promiseCapability" (.ref (.var (.temp 13)))), (.call (.temp 14) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "resultObject" (.ref (.var (.temp 14))))]) false), (.call (.temp 15) (.clo "EnterCriticalSection" []) [(.ref (.var (.name "WL")))]), (.call (.temp 16) (.clo "TypedArrayElementType" []) [(.ref (.var (.name "typedArray")))]), (.let_ "elementType" (.ref (.var (.temp 16)))), (.call (.temp 17) (.clo "GetValueFromBuffer" []) [(.ref (.var (.name "buffer"))), (.ref (.var (.name "byteIndexInBuffer"))), (.ref (.var (.name "elementType"))), (.bool true), (.enum "seq-cst")]), (.let_ "w" (.ref (.var (.temp 17)))), (.if_ (.unary .not (.binary .equal (.ref (.var (.name "v"))) (.ref (.var (.name "w"))))) (.seq [(.call (.temp 18) (.clo "LeaveCriticalSection" []) [(.ref (.var (.name "WL")))]), (.if_ (.binary .eq (.ref (.var (.name "mode"))) (.enum "sync")) (.seq [(.call (.temp 19) (.clo "NormalCompletion" []) [(.str "not-equal")]), (.return_ (.ref (.var (.temp 19))))]) (.seq []) false), (.call (.temp 20) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "resultObject"))), (.str "async"), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 20))) corpusType_6)), (.assign (.var (.temp 20)) (.ref (.field (.var (.temp 20)) (.str "Value")))), (.call (.temp 21) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "resultObject"))), (.str "value"), (.str "not-equal")]), (.assert (.typeCheck (.ref (.var (.temp 21))) corpusType_6)), (.assign (.var (.temp 21)) (.ref (.field (.var (.temp 21)) (.str "Value")))), (.if_ (.typeCheck (.ref (.var (.name "resultObject"))) corpusType_4) (.return_ (.ref (.var (.name "resultObject")))) (.seq []) false), (.call (.temp 22) (.clo "NormalCompletion" []) [(.ref (.var (.name "resultObject")))]), (.return_ (.ref (.var (.temp 22))))]) (.seq []) false), (.if_ (.binary .and (.binary .equal (.ref (.var (.name "t"))) (.math { num := 0, den := 1 })) (.binary .eq (.ref (.var (.name "mode"))) (.enum "async"))) (.seq [.nop, (.call (.temp 23) (.clo "LeaveCriticalSection" []) [(.ref (.var (.name "WL")))]), (.call (.temp 24) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "resultObject"))), (.str "async"), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 24))) corpusType_6)), (.assign (.var (.temp 24)) (.ref (.field (.var (.temp 24)) (.str "Value")))), (.call (.temp 25) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "resultObject"))), (.str "value"), (.str "timed-out")]), (.assert (.typeCheck (.ref (.var (.temp 25))) corpusType_6)), (.assign (.var (.temp 25)) (.ref (.field (.var (.temp 25)) (.str "Value")))), (.if_ (.typeCheck (.ref (.var (.name "resultObject"))) corpusType_4) (.return_ (.ref (.var (.name "resultObject")))) (.seq []) false), (.call (.temp 26) (.clo "NormalCompletion" []) [(.ref (.var (.name "resultObject")))]), (.return_ (.ref (.var (.temp 26))))]) (.seq []) false), (.call (.temp 27) (.clo "AgentSignifier" []) []), (.let_ "thisAgent" (.ref (.var (.temp 27)))), (.expr (.yet "Let _now_ be the time value (UTC) identifying the current time.")), (.expr (.yet "Let _additionalTimeout_ be an implementation-defined non-negative mathematical value.")), (.let_ "timeoutTime" (.binary .add (.binary .add (.convert .toMath (.ref (.var (.name "now")))) (.ref (.var (.name "t")))) (.ref (.var (.name "additionalTimeout"))))), .nop, (.let_ "waiterRecord" (.record "WaiterRecord" [("AgentSignifier", (.ref (.var (.name "thisAgent")))), ("PromiseCapability", (.ref (.var (.name "promiseCapability")))), ("TimeoutTime", (.ref (.var (.name "timeoutTime")))), ("Result", (.str "ok"))])), (.call (.temp 28) (.clo "AddWaiter" []) [(.ref (.var (.name "WL"))), (.ref (.var (.name "waiterRecord")))]), (.if_ (.binary .eq (.ref (.var (.name "mode"))) (.enum "sync")) (.seq [(.call (.temp 29) (.clo "SuspendThisAgent" []) [(.ref (.var (.name "WL"))), (.ref (.var (.name "waiterRecord")))])]) (.seq [(.if_ (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "timeoutTime"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "timeoutTime"))) corpusType_364))) (.typeCheck (.ref (.var (.name "timeoutTime"))) corpusType_365)) (.seq [(.call (.temp 30) (.clo "EnqueueAtomicsWaitAsyncTimeoutJob" []) [(.ref (.var (.name "WL"))), (.ref (.var (.name "waiterRecord")))])]) (.seq []) false)]) false), (.call (.temp 31) (.clo "LeaveCriticalSection" []) [(.ref (.var (.name "WL")))]), (.if_ (.binary .eq (.ref (.var (.name "mode"))) (.enum "sync")) (.seq [(.assign (.var (.temp 32)) (.ref (.field (.var (.name "waiterRecord")) (.str "Result")))), (.if_ (.typeCheck (.ref (.var (.temp 32))) corpusType_4) (.return_ (.ref (.var (.temp 32)))) (.seq []) false), (.call (.temp 33) (.clo "NormalCompletion" []) [(.ref (.var (.temp 32)))]), (.return_ (.ref (.var (.temp 33))))]) (.seq []) false), (.call (.temp 34) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "resultObject"))), (.str "async"), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 34))) corpusType_6)), (.assign (.var (.temp 34)) (.ref (.field (.var (.temp 34)) (.str "Value")))), (.call (.temp 35) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "resultObject"))), (.str "value"), (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))]), (.assert (.typeCheck (.ref (.var (.temp 35))) corpusType_6)), (.assign (.var (.temp 35)) (.ref (.field (.var (.temp 35)) (.str "Value")))), (.if_ (.typeCheck (.ref (.var (.name "resultObject"))) corpusType_4) (.return_ (.ref (.var (.name "resultObject")))) (.seq []) false), (.call (.temp 36) (.clo "NormalCompletion" []) [(.ref (.var (.name "resultObject")))]), (.return_ (.ref (.var (.temp 36))))])
}

def corpusFunc_778 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DoWhileStatement[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_366, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_779 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DoWhileStatement[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_366, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_780 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DoWhileStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_366, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_781 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DoWhileStatement[0,0].DoWhileLoopEvaluation",
  params := [{ name := "this", ty := corpusType_366, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "V" .undef), (.while_ (.bool true) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "stmtResult" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "LoopContinues" []) [(.ref (.var (.name "stmtResult"))), (.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool false)) (.seq [(.call (.temp 3) (.clo "UpdateEmpty" []) [(.ref (.var (.name "stmtResult"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "stmtResult")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "stmtResult")) (.str "Value"))))]) (.seq []) false), (.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "exprValue" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "ToBoolean" []) [(.ref (.var (.name "exprValue")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool false)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false)]))])
}

def corpusFunc_782 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DoWhileStatement[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_366, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_783 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DoWhileStatement[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_366, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_784 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "DoWhileStatement[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_366, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_785 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[0,0].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_367, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 0))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "initResult" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "initResult")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "initValue" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "nextIndex"))))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "array"))), (.ref (.var (.temp 3))), (.ref (.var (.name "initValue")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.assign (.var (.temp 5)) (.binary .add (.ref (.var (.name "nextIndex"))) (.math { num := 1, den := 1 }))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_786 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[0,0].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_367, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.assert (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]))])
}

def corpusFunc_787 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[0,1].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_367, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 0))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "initResult" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "initResult")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "initValue" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "nextIndex"))))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "array"))), (.ref (.var (.temp 3))), (.ref (.var (.name "initValue")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.assign (.var (.temp 5)) (.binary .add (.ref (.var (.name "nextIndex"))) (.math { num := 1, den := 1 }))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_788 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[0,1].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_367, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.assert (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]))])
}

def corpusFunc_789 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[1,0].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_369, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 0))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_790 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[1,0].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_369, optional := false }],
  retTy := corpusType_63,
  body := (.seq [.nop, (.assert (.yet "This step is never reached"))])
}

def corpusFunc_791 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[1,1].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_369, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 0))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_792 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[1,1].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_369, optional := false }],
  retTy := corpusType_63,
  body := (.seq [.nop, (.assert (.yet "This step is never reached"))])
}

def corpusFunc_793 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[2,0].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_370, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 1))))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "initResult" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "initResult")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "initValue" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "nextIndex"))))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.call (.temp 5) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "array"))), (.ref (.var (.temp 4))), (.ref (.var (.name "initValue")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.assign (.var (.temp 6)) (.binary .add (.ref (.var (.name "nextIndex"))) (.math { num := 1, den := 1 }))), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_4) (.return_ (.ref (.var (.temp 6)))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_794 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[2,0].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_370, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.assert (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "JSONArrayLiteralContentNodes" []), (.let_ "elements" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "elements"))), (.list [(.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 })))])])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_795 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[2,1].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_370, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 1))))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "initResult" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "initResult")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "initValue" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "nextIndex"))))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.call (.temp 5) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "array"))), (.ref (.var (.temp 4))), (.ref (.var (.name "initValue")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.assign (.var (.temp 6)) (.binary .add (.ref (.var (.name "nextIndex"))) (.math { num := 1, den := 1 }))), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_4) (.return_ (.ref (.var (.temp 6)))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_796 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[2,1].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_370, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.assert (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "JSONArrayLiteralContentNodes" []), (.let_ "elements" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "elements"))), (.list [(.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 })))])])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_797 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[3,0].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_371, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 1))))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_798 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[3,0].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_371, optional := false }],
  retTy := corpusType_63,
  body := (.seq [.nop, (.assert (.yet "This step is never reached"))])
}

def corpusFunc_799 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[3,1].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_371, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.assign (.var (.name "nextIndex")) (.ref (.var (.temp 1))))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

end EsmetaIR
