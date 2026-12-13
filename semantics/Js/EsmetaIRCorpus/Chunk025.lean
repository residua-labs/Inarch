import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_2500 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].Get",
  params := [{ name := "O", ty := corpusType_480, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "get")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "target")) (.str "Get"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Receiver")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "trapResult" (.ref (.var (.temp 3)))), (.call (.temp 4) (.ref (.field (.var (.name "target")) (.str "GetOwnProperty"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "targetDesc" (.ref (.var (.temp 4)))), (.if_ (.binary .and (.unary .not (.binary .eq (.ref (.var (.name "targetDesc"))) .undef)) (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Configurable"))) (.bool false))) (.seq [(.call (.temp 5) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "targetDesc")))]), (.if_ (.binary .and (.binary .eq (.ref (.var (.temp 5))) (.bool true)) (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Writable"))) (.bool false))) (.seq [(.call (.temp 6) (.clo "SameValue" []) [(.ref (.var (.name "trapResult"))), (.ref (.field (.var (.name "targetDesc")) (.str "Value")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool false)) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 9) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "targetDesc")))]), (.if_ (.binary .and (.binary .eq (.ref (.var (.temp 9))) (.bool true)) (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Get"))) .undef)) (.seq [(.if_ (.unary .not (.binary .eq (.ref (.var (.name "trapResult"))) .undef)) (.seq [(.call (.temp 10) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 11) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "trapResult"))) corpusType_4) (.return_ (.ref (.var (.name "trapResult")))) (.seq []) false), (.call (.temp 12) (.clo "NormalCompletion" []) [(.ref (.var (.name "trapResult")))]), (.return_ (.ref (.var (.temp 12))))])
}

def corpusFunc_2501 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].GetOwnProperty",
  params := [{ name := "O", ty := corpusType_480, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_750,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "getOwnPropertyDescriptor")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "target")) (.str "GetOwnProperty"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "trapResultObj" (.ref (.var (.temp 3)))), (.if_ (.binary .and (.unary .not (.typeCheck (.ref (.var (.name "trapResultObj"))) corpusType_0)) (.unary .not (.binary .eq (.ref (.var (.name "trapResultObj"))) .undef))) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.ref (.field (.var (.name "target")) (.str "GetOwnProperty"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "targetDesc" (.ref (.var (.temp 6)))), (.if_ (.binary .eq (.ref (.var (.name "trapResultObj"))) .undef) (.seq [(.if_ (.binary .eq (.ref (.var (.name "targetDesc"))) .undef) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Configurable"))) (.bool false)) (.seq [(.call (.temp 8) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 9) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.call (.temp 10) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.let_ "extensibleTarget" (.ref (.var (.temp 10)))), (.if_ (.binary .eq (.ref (.var (.name "extensibleTarget"))) (.bool false)) (.seq [(.call (.temp 11) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 12) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 11)))]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.call (.temp 13) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false), (.call (.temp 14) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 14))) corpusType_5) (.return_ (.ref (.var (.temp 14)))) (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value")))) false), (.let_ "extensibleTarget" (.ref (.var (.temp 14)))), (.call (.temp 15) (.clo "ToPropertyDescriptor" []) [(.ref (.var (.name "trapResultObj")))]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))) false), (.let_ "resultDesc" (.ref (.var (.temp 15)))), (.call (.temp 16) (.clo "CompletePropertyDescriptor" []) [(.ref (.var (.name "resultDesc")))]), (.call (.temp 17) (.clo "IsCompatiblePropertyDescriptor" []) [(.ref (.var (.name "extensibleTarget"))), (.ref (.var (.name "resultDesc"))), (.ref (.var (.name "targetDesc")))]), (.let_ "valid" (.ref (.var (.temp 17)))), (.if_ (.binary .eq (.ref (.var (.name "valid"))) (.bool false)) (.seq [(.call (.temp 18) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 19) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 18)))]), (.return_ (.ref (.var (.temp 19))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "resultDesc")) (.str "Configurable"))) (.bool false)) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "targetDesc"))) .undef) (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Configurable"))) (.bool true))) (.seq [(.call (.temp 20) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 21) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 20)))]), (.return_ (.ref (.var (.temp 21))))]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "resultDesc")) (.str "Writable"))) (.binary .eq (.ref (.field (.var (.name "resultDesc")) (.str "Writable"))) (.bool false))) (.seq [(.assert (.exists (.field (.var (.name "targetDesc")) (.str "Writable")))), (.if_ (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Writable"))) (.bool true)) (.seq [(.call (.temp 22) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 23) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 22)))]), (.return_ (.ref (.var (.temp 23))))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "resultDesc"))) corpusType_4) (.return_ (.ref (.var (.name "resultDesc")))) (.seq []) false), (.call (.temp 24) (.clo "NormalCompletion" []) [(.ref (.var (.name "resultDesc")))]), (.return_ (.ref (.var (.temp 24))))])
}

def corpusFunc_2502 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].GetPrototypeOf",
  params := [{ name := "O", ty := corpusType_480, optional := false }],
  retTy := corpusType_756,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "getPrototypeOf")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "target")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "handlerProto" (.ref (.var (.temp 3)))), (.if_ (.binary .and (.unary .not (.typeCheck (.ref (.var (.name "handlerProto"))) corpusType_0)) (.unary .not (.binary .eq (.ref (.var (.name "handlerProto"))) .null))) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "extensibleTarget" (.ref (.var (.temp 6)))), (.if_ (.binary .eq (.ref (.var (.name "extensibleTarget"))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "handlerProto"))) corpusType_4) (.return_ (.ref (.var (.name "handlerProto")))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.name "handlerProto")))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.ref (.field (.var (.name "target")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "targetProto" (.ref (.var (.temp 8)))), (.call (.temp 9) (.clo "SameValue" []) [(.ref (.var (.name "handlerProto"))), (.ref (.var (.name "targetProto")))]), (.if_ (.binary .eq (.ref (.var (.temp 9))) (.bool false)) (.seq [(.call (.temp 10) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 11) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "handlerProto"))) corpusType_4) (.return_ (.ref (.var (.name "handlerProto")))) (.seq []) false), (.call (.temp 12) (.clo "NormalCompletion" []) [(.ref (.var (.name "handlerProto")))]), (.return_ (.ref (.var (.temp 12))))])
}

def corpusFunc_2503 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].HasProperty",
  params := [{ name := "O", ty := corpusType_480, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "has")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "target")) (.str "HasProperty"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.call (.temp 4) (.clo "ToBoolean" []) [(.ref (.var (.temp 3)))]), (.let_ "booleanTrapResult" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "booleanTrapResult"))) (.bool false)) (.seq [(.call (.temp 5) (.ref (.field (.var (.name "target")) (.str "GetOwnProperty"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "targetDesc" (.ref (.var (.temp 5)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "targetDesc"))) .undef)) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Configurable"))) (.bool false)) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "extensibleTarget" (.ref (.var (.temp 8)))), (.if_ (.binary .eq (.ref (.var (.name "extensibleTarget"))) (.bool false)) (.seq [(.call (.temp 9) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 10) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "booleanTrapResult"))) corpusType_4) (.return_ (.ref (.var (.name "booleanTrapResult")))) (.seq []) false), (.call (.temp 11) (.clo "NormalCompletion" []) [(.ref (.var (.name "booleanTrapResult")))]), (.return_ (.ref (.var (.temp 11))))])
}

def corpusFunc_2504 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].IsExtensible",
  params := [{ name := "O", ty := corpusType_480, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "isExtensible")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.call (.temp 4) (.clo "ToBoolean" []) [(.ref (.var (.temp 3)))]), (.let_ "booleanTrapResult" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "targetResult" (.ref (.var (.temp 5)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "booleanTrapResult"))) (.ref (.var (.name "targetResult"))))) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "booleanTrapResult"))) corpusType_4) (.return_ (.ref (.var (.name "booleanTrapResult")))) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.ref (.var (.name "booleanTrapResult")))]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_2505 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].OwnPropertyKeys",
  params := [{ name := "O", ty := corpusType_480, optional := false }],
  retTy := corpusType_499,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "ownKeys")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "target")) (.str "OwnPropertyKeys"))) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "trapResultArray" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "CreateListFromArrayLike" []) [(.ref (.var (.name "trapResultArray"))), (.enum "property-key")]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "trapResult" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "__HAS_DUPLICATE__" []) [(.ref (.var (.name "trapResult")))]), (.if_ (.ref (.var (.temp 5))) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "extensibleTarget" (.ref (.var (.temp 8)))), (.call (.temp 9) (.ref (.field (.var (.name "target")) (.str "OwnPropertyKeys"))) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "targetKeys" (.ref (.var (.temp 9)))), (.assert (.typeCheck (.ref (.var (.name "targetKeys"))) corpusType_107)), (.call (.temp 10) (.clo "__HAS_DUPLICATE__" []) [(.ref (.var (.name "targetKeys")))]), (.assert (.unary .not (.ref (.var (.temp 10))))), (.let_ "targetConfigurableKeys" (.list [])), (.let_ "targetNonconfigurableKeys" (.list [])), (.assign (.var (.temp 12)) (.ref (.var (.name "targetKeys")))), (.assign (.var (.temp 11)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 11))) (.sizeOf (.ref (.var (.temp 12))))) (.seq [(.let_ "key" (.ref (.field (.var (.temp 12)) (.ref (.var (.temp 11)))))), (.call (.temp 13) (.ref (.field (.var (.name "target")) (.str "GetOwnProperty"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "key")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))) false), (.let_ "desc" (.ref (.var (.temp 13)))), (.if_ (.binary .and (.unary .not (.binary .eq (.ref (.var (.name "desc"))) .undef)) (.binary .eq (.ref (.field (.var (.name "desc")) (.str "Configurable"))) (.bool false))) (.seq [(.push (.ref (.var (.name "key"))) (.ref (.var (.name "targetNonconfigurableKeys"))) false)]) (.seq [(.push (.ref (.var (.name "key"))) (.ref (.var (.name "targetConfigurableKeys"))) false)]) false), (.assign (.var (.temp 11)) (.binary .add (.ref (.var (.temp 11))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "extensibleTarget"))) (.bool true)) (.binary .eq (.sizeOf (.ref (.var (.name "targetNonconfigurableKeys")))) (.math { num := 0, den := 1 }))) (.seq [(.if_ (.typeCheck (.ref (.var (.name "trapResult"))) corpusType_4) (.return_ (.ref (.var (.name "trapResult")))) (.seq []) false), (.call (.temp 14) (.clo "NormalCompletion" []) [(.ref (.var (.name "trapResult")))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.let_ "uncheckedResultKeys" (.copy (.ref (.var (.name "trapResult"))))), (.assign (.var (.temp 16)) (.ref (.var (.name "targetNonconfigurableKeys")))), (.assign (.var (.temp 15)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 15))) (.sizeOf (.ref (.var (.temp 16))))) (.seq [(.let_ "key" (.ref (.field (.var (.temp 16)) (.ref (.var (.temp 15)))))), (.if_ (.unary .not (.contains (.ref (.var (.name "uncheckedResultKeys"))) (.ref (.var (.name "key"))))) (.seq [(.call (.temp 17) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 18) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 17)))]), (.return_ (.ref (.var (.temp 18))))]) (.seq []) false), (.call (.temp 19) (.clo "__REMOVE_ELEM__" []) [(.ref (.var (.name "key"))), (.ref (.var (.name "uncheckedResultKeys")))]), (.assign (.var (.temp 15)) (.binary .add (.ref (.var (.temp 15))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .eq (.ref (.var (.name "extensibleTarget"))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "trapResult"))) corpusType_4) (.return_ (.ref (.var (.name "trapResult")))) (.seq []) false), (.call (.temp 20) (.clo "NormalCompletion" []) [(.ref (.var (.name "trapResult")))]), (.return_ (.ref (.var (.temp 20))))]) (.seq []) false), (.assign (.var (.temp 22)) (.ref (.var (.name "targetConfigurableKeys")))), (.assign (.var (.temp 21)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 21))) (.sizeOf (.ref (.var (.temp 22))))) (.seq [(.let_ "key" (.ref (.field (.var (.temp 22)) (.ref (.var (.temp 21)))))), (.if_ (.unary .not (.contains (.ref (.var (.name "uncheckedResultKeys"))) (.ref (.var (.name "key"))))) (.seq [(.call (.temp 23) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 24) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 23)))]), (.return_ (.ref (.var (.temp 24))))]) (.seq []) false), (.call (.temp 25) (.clo "__REMOVE_ELEM__" []) [(.ref (.var (.name "key"))), (.ref (.var (.name "uncheckedResultKeys")))]), (.assign (.var (.temp 21)) (.binary .add (.ref (.var (.temp 21))) (.math { num := 1, den := 1 })))])), (.if_ (.unary .not (.binary .eq (.sizeOf (.ref (.var (.name "uncheckedResultKeys")))) (.math { num := 0, den := 1 }))) (.seq [(.call (.temp 26) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 27) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 26)))]), (.return_ (.ref (.var (.temp 27))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "trapResult"))) corpusType_4) (.return_ (.ref (.var (.name "trapResult")))) (.seq []) false), (.call (.temp 28) (.clo "NormalCompletion" []) [(.ref (.var (.name "trapResult")))]), (.return_ (.ref (.var (.temp 28))))])
}

def corpusFunc_2506 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].PreventExtensions",
  params := [{ name := "O", ty := corpusType_480, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "preventExtensions")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "target")) (.str "PreventExtensions"))) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.call (.temp 4) (.clo "ToBoolean" []) [(.ref (.var (.temp 3)))]), (.let_ "booleanTrapResult" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "booleanTrapResult"))) (.bool true)) (.seq [(.call (.temp 5) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "extensibleTarget" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.ref (.var (.name "extensibleTarget"))) (.bool true)) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "booleanTrapResult"))) corpusType_4) (.return_ (.ref (.var (.name "booleanTrapResult")))) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.ref (.var (.name "booleanTrapResult")))]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_2507 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].Set",
  params := [{ name := "O", ty := corpusType_480, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "set")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "target")) (.str "Set"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V"))), (.ref (.var (.name "Receiver")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.call (.temp 4) (.clo "ToBoolean" []) [(.ref (.var (.temp 3)))]), (.let_ "booleanTrapResult" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "booleanTrapResult"))) (.bool false)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.ref (.field (.var (.name "target")) (.str "GetOwnProperty"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "targetDesc" (.ref (.var (.temp 6)))), (.if_ (.binary .and (.unary .not (.binary .eq (.ref (.var (.name "targetDesc"))) .undef)) (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Configurable"))) (.bool false))) (.seq [(.call (.temp 7) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "targetDesc")))]), (.if_ (.binary .and (.binary .eq (.ref (.var (.temp 7))) (.bool true)) (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Writable"))) (.bool false))) (.seq [(.call (.temp 8) (.clo "SameValue" []) [(.ref (.var (.name "V"))), (.ref (.field (.var (.name "targetDesc")) (.str "Value")))]), (.if_ (.binary .eq (.ref (.var (.temp 8))) (.bool false)) (.seq [(.call (.temp 9) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 10) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 11) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "targetDesc")))]), (.if_ (.binary .eq (.ref (.var (.temp 11))) (.bool true)) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "targetDesc")) (.str "Set"))) .undef) (.seq [(.call (.temp 12) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 13) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 12)))]), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.call (.temp 14) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 14))))])
}

def corpusFunc_2508 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[ProxyExoticObject].SetPrototypeOf",
  params := [{ name := "O", ty := corpusType_480, optional := false }, { name := "V", ty := corpusType_319, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "target" (.ref (.field (.var (.name "O")) (.str "ProxyTarget")))), (.let_ "handler" (.ref (.field (.var (.name "O")) (.str "ProxyHandler")))), (.assert (.typeCheck (.ref (.var (.name "handler"))) corpusType_0)), (.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "handler"))), (.str "setPrototypeOf")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "trap" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "trap"))) .undef) (.seq [(.call (.temp 2) (.ref (.field (.var (.name "target")) (.str "SetPrototypeOf"))) [(.ref (.var (.name "target"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "trap"))), (.ref (.var (.name "handler"))), (.list [(.ref (.var (.name "target"))), (.ref (.var (.name "V")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.call (.temp 4) (.clo "ToBoolean" []) [(.ref (.var (.temp 3)))]), (.let_ "booleanTrapResult" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "booleanTrapResult"))) (.bool false)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "IsExtensible" []) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "extensibleTarget" (.ref (.var (.temp 6)))), (.if_ (.binary .eq (.ref (.var (.name "extensibleTarget"))) (.bool true)) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.ref (.field (.var (.name "target")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "targetProto" (.ref (.var (.temp 8)))), (.call (.temp 9) (.clo "SameValue" []) [(.ref (.var (.name "V"))), (.ref (.var (.name "targetProto")))]), (.if_ (.binary .eq (.ref (.var (.temp 9))) (.bool false)) (.seq [(.call (.temp 10) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 11) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.call (.temp 12) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 12))))])
}

def corpusFunc_2509 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[SourceTextModuleRecord].ExecuteModule",
  params := [{ name := "module", ty := corpusType_551, optional := false }, { name := "capability", ty := corpusType_111, optional := true }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "moduleContext" (.record "ExecutionContext" [])), (.assign (.field (.var (.name "moduleContext")) (.str "Function")) .null), (.assign (.field (.var (.name "moduleContext")) (.str "Realm")) (.ref (.field (.var (.name "module")) (.str "Realm")))), (.assign (.field (.var (.name "moduleContext")) (.str "ScriptOrModule")) (.ref (.var (.name "module")))), (.assert (.yet "_module_ has been linked and declarations in its module environment have been instantiated")), (.assign (.field (.var (.name "moduleContext")) (.str "VariableEnvironment")) (.ref (.field (.var (.name "module")) (.str "Environment")))), (.assign (.field (.var (.name "moduleContext")) (.str "LexicalEnvironment")) (.ref (.field (.var (.name "module")) (.str "Environment")))), .nop, (.if_ (.binary .eq (.ref (.field (.var (.name "module")) (.str "HasTLA"))) (.bool false)) (.seq [(.assert (.unary .not (.exists (.var (.name "capability"))))), (.push (.ref (.var (.name "moduleContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.sdoCall (.temp 0) (.ref (.field (.var (.name "module")) (.str "ECMAScriptCode"))) "Evaluation" []), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "result" (.ref (.var (.temp 1)))), (.pop (.temp 2) (.ref (.var (.global "EXECUTION_STACK"))) true), .nop, (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))) (.seq [(.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)]) (.seq []) false)]) (.seq [(.assert (.typeCheck (.ref (.var (.name "capability"))) corpusType_111)), (.call (.temp 3) (.clo "AsyncBlockStart" []) [(.ref (.var (.name "capability"))), (.ref (.field (.var (.name "module")) (.str "ECMAScriptCode"))), (.ref (.var (.name "moduleContext")))])]) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2510 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[SourceTextModuleRecord].GetExportedNames",
  params := [{ name := "module", ty := corpusType_551, optional := false }, { name := "exportStarSet", ty := corpusType_757, optional := true }],
  retTy := corpusType_54,
  body := (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "new")))), (.if_ (.unary .not (.exists (.var (.name "exportStarSet")))) (.seq [(.assign (.var (.name "exportStarSet")) (.list []))]) (.seq []) false), (.if_ (.contains (.ref (.var (.name "exportStarSet"))) (.ref (.var (.name "module")))) (.seq [(.assert (.yet "We've reached the starting point of an `export *` circularity")), (.return_ (.list []))]) (.seq []) false), (.push (.ref (.var (.name "module"))) (.ref (.var (.name "exportStarSet"))) false), (.let_ "exportedNames" (.list [])), (.assign (.var (.temp 1)) (.ref (.field (.var (.name "module")) (.str "LocalExportEntries")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_697) (.seq [(.assert (.yet "_module_ provides the direct binding for this export")), (.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "e")) (.str "ExportName"))) .null))), (.push (.ref (.field (.var (.name "e")) (.str "ExportName"))) (.ref (.var (.name "exportedNames"))) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 3)) (.ref (.field (.var (.name "module")) (.str "IndirectExportEntries")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_697) (.seq [(.assert (.yet "_module_ imports a specific binding for this export")), (.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "e")) (.str "ExportName"))) .null))), (.push (.ref (.field (.var (.name "e")) (.str "ExportName"))) (.ref (.var (.name "exportedNames"))) false)]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 5)) (.ref (.field (.var (.name "module")) (.str "StarExportEntries")))), (.assign (.var (.temp 4)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 4))) (.sizeOf (.ref (.var (.temp 5))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 5)) (.ref (.var (.temp 4)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_697) (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "e")) (.str "ModuleRequest"))) .null))), (.call (.temp 6) (.clo "GetImportedModule" []) [(.ref (.var (.name "module"))), (.ref (.field (.var (.name "e")) (.str "ModuleRequest")))]), (.let_ "requestedModule" (.ref (.var (.temp 6)))), (.call (.temp 7) (.ref (.field (.var (.name "requestedModule")) (.str "GetExportedNames"))) [(.ref (.var (.name "requestedModule"))), (.ref (.var (.name "exportStarSet")))]), (.let_ "starNames" (.ref (.var (.temp 7)))), (.assign (.var (.temp 9)) (.ref (.var (.name "starNames")))), (.assign (.var (.temp 8)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 8))) (.sizeOf (.ref (.var (.temp 9))))) (.seq [(.let_ "n" (.ref (.field (.var (.temp 9)) (.ref (.var (.temp 8)))))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "n"))) (.str "default"))) (.seq [(.if_ (.unary .not (.contains (.ref (.var (.name "exportedNames"))) (.ref (.var (.name "n"))))) (.seq [(.push (.ref (.var (.name "n"))) (.ref (.var (.name "exportedNames"))) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 8)) (.binary .add (.ref (.var (.temp 8))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.assign (.var (.temp 4)) (.binary .add (.ref (.var (.temp 4))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "exportedNames"))))])
}

def corpusFunc_2511 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[SourceTextModuleRecord].InitializeEnvironment",
  params := [{ name := "module", ty := corpusType_551, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.assign (.var (.temp 1)) (.ref (.field (.var (.name "module")) (.str "IndirectExportEntries")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_697) (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "e")) (.str "ExportName"))) .null))), (.call (.temp 2) (.ref (.field (.var (.name "module")) (.str "ResolveExport"))) [(.ref (.var (.name "module"))), (.ref (.field (.var (.name "e")) (.str "ExportName")))]), (.let_ "resolution" (.ref (.var (.temp 2)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "resolution"))) .null) (.binary .eq (.ref (.var (.name "resolution"))) (.enum "ambiguous"))) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "resolution"))) corpusType_491))]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.assert (.yet "All named exports from _module_ are resolvable")), (.let_ "realm" (.ref (.field (.var (.name "module")) (.str "Realm")))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "realm"))) .undef))), (.call (.temp 5) (.clo "NewModuleEnvironment" []) [(.ref (.field (.var (.name "realm")) (.str "GlobalEnv")))]), (.let_ "env" (.ref (.var (.temp 5)))), (.assign (.field (.var (.name "module")) (.str "Environment")) (.ref (.var (.name "env")))), (.assign (.var (.temp 7)) (.ref (.field (.var (.name "module")) (.str "ImportEntries")))), (.assign (.var (.temp 6)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 6))) (.sizeOf (.ref (.var (.temp 7))))) (.seq [(.let_ "in" (.ref (.field (.var (.temp 7)) (.ref (.var (.temp 6)))))), (.if_ (.typeCheck (.ref (.var (.name "in"))) corpusType_555) (.seq [(.call (.temp 8) (.clo "GetImportedModule" []) [(.ref (.var (.name "module"))), (.ref (.field (.var (.name "in")) (.str "ModuleRequest")))]), (.let_ "importedModule" (.ref (.var (.temp 8)))), (.if_ (.binary .eq (.ref (.field (.var (.name "in")) (.str "ImportName"))) (.enum "namespace-object")) (.seq [(.call (.temp 9) (.clo "GetModuleNamespace" []) [(.ref (.var (.name "importedModule")))]), (.let_ "namespace" (.ref (.var (.temp 9)))), (.call (.temp 10) (.ref (.field (.var (.name "env")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.field (.var (.name "in")) (.str "LocalName"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_6)), (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))), (.call (.temp 11) (.ref (.field (.var (.name "env")) (.str "InitializeBinding"))) [(.ref (.var (.name "env"))), (.ref (.field (.var (.name "in")) (.str "LocalName"))), (.ref (.var (.name "namespace")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_6)), (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value"))))]) (.seq [(.call (.temp 12) (.ref (.field (.var (.name "importedModule")) (.str "ResolveExport"))) [(.ref (.var (.name "importedModule"))), (.ref (.field (.var (.name "in")) (.str "ImportName")))]), (.let_ "resolution" (.ref (.var (.temp 12)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "resolution"))) .null) (.binary .eq (.ref (.var (.name "resolution"))) (.enum "ambiguous"))) (.seq [(.call (.temp 13) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 14) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 13)))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "resolution")) (.str "BindingName"))) (.enum "namespace")) (.seq [(.call (.temp 15) (.clo "GetModuleNamespace" []) [(.ref (.field (.var (.name "resolution")) (.str "Module")))]), (.let_ "namespace" (.ref (.var (.temp 15)))), (.call (.temp 16) (.ref (.field (.var (.name "env")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.field (.var (.name "in")) (.str "LocalName"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 16))) corpusType_6)), (.assign (.var (.temp 16)) (.ref (.field (.var (.temp 16)) (.str "Value")))), (.call (.temp 17) (.ref (.field (.var (.name "env")) (.str "InitializeBinding"))) [(.ref (.var (.name "env"))), (.ref (.field (.var (.name "in")) (.str "LocalName"))), (.ref (.var (.name "namespace")))]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_6)), (.assign (.var (.temp 17)) (.ref (.field (.var (.temp 17)) (.str "Value"))))]) (.seq [(.call (.temp 18) (.clo "CreateImportBinding" []) [(.ref (.var (.name "env"))), (.ref (.field (.var (.name "in")) (.str "LocalName"))), (.ref (.field (.var (.name "resolution")) (.str "Module"))), (.ref (.field (.var (.name "resolution")) (.str "BindingName")))])]) false)]) false)]) (.seq []) false), (.assign (.var (.temp 6)) (.binary .add (.ref (.var (.temp 6))) (.math { num := 1, den := 1 })))])), (.let_ "moduleContext" (.record "ExecutionContext" [])), (.assign (.field (.var (.name "moduleContext")) (.str "Function")) .null), (.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "module")) (.str "Realm"))) .undef))), (.assign (.field (.var (.name "moduleContext")) (.str "Realm")) (.ref (.field (.var (.name "module")) (.str "Realm")))), (.assign (.field (.var (.name "moduleContext")) (.str "ScriptOrModule")) (.ref (.var (.name "module")))), (.assign (.field (.var (.name "moduleContext")) (.str "VariableEnvironment")) (.ref (.field (.var (.name "module")) (.str "Environment")))), (.assign (.field (.var (.name "moduleContext")) (.str "LexicalEnvironment")) (.ref (.field (.var (.name "module")) (.str "Environment")))), (.assign (.field (.var (.name "moduleContext")) (.str "PrivateEnvironment")) .null), (.assign (.field (.var (.name "module")) (.str "Context")) (.ref (.var (.name "moduleContext")))), (.push (.ref (.var (.name "moduleContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.let_ "code" (.ref (.field (.var (.name "module")) (.str "ECMAScriptCode")))), (.sdoCall (.temp 19) (.ref (.var (.name "code"))) "VarScopedDeclarations" []), (.let_ "varDeclarations" (.ref (.var (.temp 19)))), (.let_ "declaredVarNames" (.list [])), (.assign (.var (.temp 21)) (.ref (.var (.name "varDeclarations")))), (.assign (.var (.temp 20)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 20))) (.sizeOf (.ref (.var (.temp 21))))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 21)) (.ref (.var (.temp 20)))))), (.sdoCall (.temp 24) (.ref (.var (.name "d"))) "BoundNames" []), (.assign (.var (.temp 23)) (.ref (.var (.temp 24)))), (.assign (.var (.temp 22)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 22))) (.sizeOf (.ref (.var (.temp 23))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 23)) (.ref (.var (.temp 22)))))), (.if_ (.unary .not (.contains (.ref (.var (.name "declaredVarNames"))) (.ref (.var (.name "dn"))))) (.seq [(.call (.temp 25) (.ref (.field (.var (.name "env")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 25))) corpusType_6)), (.assign (.var (.temp 25)) (.ref (.field (.var (.temp 25)) (.str "Value")))), (.call (.temp 26) (.ref (.field (.var (.name "env")) (.str "InitializeBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 26))) corpusType_6)), (.assign (.var (.temp 26)) (.ref (.field (.var (.temp 26)) (.str "Value")))), (.push (.ref (.var (.name "dn"))) (.ref (.var (.name "declaredVarNames"))) false)]) (.seq []) false), (.assign (.var (.temp 22)) (.binary .add (.ref (.var (.temp 22))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 20)) (.binary .add (.ref (.var (.temp 20))) (.math { num := 1, den := 1 })))])), (.sdoCall (.temp 27) (.ref (.var (.name "code"))) "LexicallyScopedDeclarations" []), (.let_ "lexDeclarations" (.ref (.var (.temp 27)))), (.let_ "privateEnv" .null), (.assign (.var (.temp 29)) (.ref (.var (.name "lexDeclarations")))), (.assign (.var (.temp 28)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 28))) (.sizeOf (.ref (.var (.temp 29))))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 29)) (.ref (.var (.temp 28)))))), (.sdoCall (.temp 32) (.ref (.var (.name "d"))) "BoundNames" []), (.assign (.var (.temp 31)) (.ref (.var (.temp 32)))), (.assign (.var (.temp 30)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 30))) (.sizeOf (.ref (.var (.temp 31))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 31)) (.ref (.var (.temp 30)))))), (.sdoCall (.temp 33) (.ref (.var (.name "d"))) "IsConstantDeclaration" []), (.if_ (.binary .eq (.ref (.var (.temp 33))) (.bool true)) (.seq [(.call (.temp 34) (.ref (.field (.var (.name "env")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 34))) corpusType_6)), (.assign (.var (.temp 34)) (.ref (.field (.var (.temp 34)) (.str "Value"))))]) (.seq [(.call (.temp 35) (.ref (.field (.var (.name "env")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 35))) corpusType_6)), (.assign (.var (.temp 35)) (.ref (.field (.var (.temp 35)) (.str "Value"))))]) false), (.if_ (.typeCheck (.ref (.var (.name "d"))) corpusType_190) (.seq [(.sdoCall (.temp 36) (.ref (.var (.name "d"))) "InstantiateFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "fo" (.ref (.var (.temp 36)))), (.call (.temp 37) (.ref (.field (.var (.name "env")) (.str "InitializeBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn"))), (.ref (.var (.name "fo")))]), (.assert (.typeCheck (.ref (.var (.temp 37))) corpusType_6)), (.assign (.var (.temp 37)) (.ref (.field (.var (.temp 37)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 30)) (.binary .add (.ref (.var (.temp 30))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 28)) (.binary .add (.ref (.var (.temp 28))) (.math { num := 1, den := 1 })))])), (.pop (.temp 38) (.ref (.var (.global "EXECUTION_STACK"))) true), (.call (.temp 39) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 39))))])
}

def corpusFunc_2512 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[SourceTextModuleRecord].ResolveExport",
  params := [{ name := "module", ty := corpusType_551, optional := false }, { name := "exportName", ty := corpusType_21, optional := false }, { name := "resolveSet", ty := corpusType_758, optional := true }],
  retTy := corpusType_759,
  body := (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "new")))), (.if_ (.unary .not (.exists (.var (.name "resolveSet")))) (.seq [(.assign (.var (.name "resolveSet")) (.list []))]) (.seq []) false), (.assign (.var (.temp 1)) (.ref (.var (.name "resolveSet")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "r" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "r"))) corpusType_760) (.seq [(.if_ (.binary .and (.binary .eq (.ref (.var (.name "module"))) (.ref (.field (.var (.name "r")) (.str "Module")))) (.binary .eq (.ref (.var (.name "exportName"))) (.ref (.field (.var (.name "r")) (.str "ExportName"))))) (.seq [(.assert (.yet "This is a circular import request")), (.return_ .null)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.push (.record "" [("Module", (.ref (.var (.name "module")))), ("ExportName", (.ref (.var (.name "exportName"))))]) (.ref (.var (.name "resolveSet"))) false), (.assign (.var (.temp 3)) (.ref (.field (.var (.name "module")) (.str "LocalExportEntries")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_697) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "e")) (.str "ExportName"))) (.ref (.var (.name "exportName")))) (.seq [(.assert (.yet "_module_ provides the direct binding for this export")), (.return_ (.record "ResolvedBindingRecord" [("Module", (.ref (.var (.name "module")))), ("BindingName", (.ref (.field (.var (.name "e")) (.str "LocalName"))))]))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 5)) (.ref (.field (.var (.name "module")) (.str "IndirectExportEntries")))), (.assign (.var (.temp 4)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 4))) (.sizeOf (.ref (.var (.temp 5))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 5)) (.ref (.var (.temp 4)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_697) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "e")) (.str "ExportName"))) (.ref (.var (.name "exportName")))) (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "e")) (.str "ModuleRequest"))) .null))), (.call (.temp 6) (.clo "GetImportedModule" []) [(.ref (.var (.name "module"))), (.ref (.field (.var (.name "e")) (.str "ModuleRequest")))]), (.let_ "importedModule" (.ref (.var (.temp 6)))), (.if_ (.binary .eq (.ref (.field (.var (.name "e")) (.str "ImportName"))) (.enum "all")) (.seq [(.assert (.yet "_module_ does not provide the direct binding for this export")), (.return_ (.record "ResolvedBindingRecord" [("Module", (.ref (.var (.name "importedModule")))), ("BindingName", (.enum "namespace"))]))]) (.seq []) false), (.assert (.yet "_module_ imports a specific binding for this export")), (.assert (.typeCheck (.ref (.field (.var (.name "e")) (.str "ImportName"))) corpusType_21)), (.call (.temp 7) (.ref (.field (.var (.name "importedModule")) (.str "ResolveExport"))) [(.ref (.var (.name "importedModule"))), (.ref (.field (.var (.name "e")) (.str "ImportName"))), (.ref (.var (.name "resolveSet")))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 4)) (.binary .add (.ref (.var (.temp 4))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .eq (.ref (.var (.name "exportName"))) (.str "default")) (.seq [(.assert (.yet "A `default` export was not explicitly defined by this module")), (.return_ .null), .nop]) (.seq []) false), (.let_ "starResolution" .null), (.assign (.var (.temp 9)) (.ref (.field (.var (.name "module")) (.str "StarExportEntries")))), (.assign (.var (.temp 8)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 8))) (.sizeOf (.ref (.var (.temp 9))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 9)) (.ref (.var (.temp 8)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_697) (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "e")) (.str "ModuleRequest"))) .null))), (.call (.temp 10) (.clo "GetImportedModule" []) [(.ref (.var (.name "module"))), (.ref (.field (.var (.name "e")) (.str "ModuleRequest")))]), (.let_ "importedModule" (.ref (.var (.temp 10)))), (.call (.temp 11) (.ref (.field (.var (.name "importedModule")) (.str "ResolveExport"))) [(.ref (.var (.name "importedModule"))), (.ref (.var (.name "exportName"))), (.ref (.var (.name "resolveSet")))]), (.let_ "resolution" (.ref (.var (.temp 11)))), (.if_ (.binary .eq (.ref (.var (.name "resolution"))) (.enum "ambiguous")) (.seq [(.return_ (.enum "ambiguous"))]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "resolution"))) .null)) (.seq [(.assert (.typeCheck (.ref (.var (.name "resolution"))) corpusType_491)), (.if_ (.binary .eq (.ref (.var (.name "starResolution"))) .null) (.seq [(.assign (.var (.name "starResolution")) (.ref (.var (.name "resolution"))))]) (.seq [(.assert (.yet "There is more than one `*` export that includes the requested name")), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "resolution")) (.str "Module"))) (.ref (.field (.var (.name "starResolution")) (.str "Module"))))) (.seq [(.return_ (.enum "ambiguous"))]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "resolution")) (.str "BindingName"))) (.ref (.field (.var (.name "starResolution")) (.str "BindingName"))))) (.seq [(.return_ (.enum "ambiguous"))]) (.seq []) false)]) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 8)) (.binary .add (.ref (.var (.temp 8))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "starResolution"))))])
}

def corpusFunc_2513 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[StringExoticObject].DefineOwnProperty",
  params := [{ name := "S", ty := corpusType_761, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_740,
  body := (.seq [(.call (.temp 0) (.clo "StringGetOwnProperty" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "P")))]), (.let_ "stringDesc" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "stringDesc"))) .undef)) (.seq [(.let_ "extensible" (.ref (.field (.var (.name "S")) (.str "Extensible")))), (.call (.temp 1) (.clo "IsCompatiblePropertyDescriptor" []) [(.ref (.var (.name "extensible"))), (.ref (.var (.name "Desc"))), (.ref (.var (.name "stringDesc")))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Desc")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2514 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[StringExoticObject].GetOwnProperty",
  params := [{ name := "S", ty := corpusType_761, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_741,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryGetOwnProperty" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "P")))]), (.let_ "desc" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "desc"))) .undef)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "desc"))) corpusType_4) (.return_ (.ref (.var (.name "desc")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "desc")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "StringGetOwnProperty" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "P")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2515 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[StringExoticObject].OwnPropertyKeys",
  params := [{ name := "O", ty := corpusType_761, optional := false }],
  retTy := corpusType_753,
  body := (.seq [(.let_ "keys" (.list [])), (.let_ "str" (.ref (.field (.var (.name "O")) (.str "StringData")))), (.assert (.typeCheck (.ref (.var (.name "str"))) corpusType_21)), (.let_ "len" (.sizeOf (.ref (.var (.name "str"))))), (.let_ "i" (.math { num := 0, den := 1 })), (.assign (.var (.temp 0)) (.ref (.var (.name "len")))), (.while_ (.binary .lt (.ref (.var (.name "i"))) (.ref (.var (.temp 0)))) (.seq [(.call (.temp 1) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "i"))))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.push (.ref (.var (.temp 1))) (.ref (.var (.name "keys"))) false), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 3)) (.keys (.ref (.field (.var (.name "O")) (.str "__MAP__"))) true)), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "P" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.call (.temp 4) (.clo "__IS_ARRAY_INDEX__" []) [(.ref (.var (.name "P")))]), (.call (.temp 5) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.if_ (.binary .and (.ref (.var (.temp 4))) (.unary .not (.binary .lt (.ref (.var (.temp 5))) (.ref (.var (.name "len")))))) (.seq [(.push (.ref (.var (.name "P"))) (.ref (.var (.name "keys"))) false)]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 7)) (.keys (.ref (.field (.var (.name "O")) (.str "__MAP__"))) false)), (.assign (.var (.temp 6)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 6))) (.sizeOf (.ref (.var (.temp 7))))) (.seq [(.let_ "P" (.ref (.field (.var (.temp 7)) (.ref (.var (.temp 6)))))), (.call (.temp 8) (.clo "__IS_ARRAY_INDEX__" []) [(.ref (.var (.name "P")))]), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "P"))) corpusType_21) (.unary .not (.ref (.var (.temp 8))))) (.seq [(.push (.ref (.var (.name "P"))) (.ref (.var (.name "keys"))) false)]) (.seq []) false), (.assign (.var (.temp 6)) (.binary .add (.ref (.var (.temp 6))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 10)) (.keys (.ref (.field (.var (.name "O")) (.str "__MAP__"))) false)), (.assign (.var (.temp 9)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 9))) (.sizeOf (.ref (.var (.temp 10))))) (.seq [(.let_ "P" (.ref (.field (.var (.temp 10)) (.ref (.var (.temp 9)))))), (.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_211) (.seq [(.push (.ref (.var (.name "P"))) (.ref (.var (.name "keys"))) false)]) (.seq []) false), (.assign (.var (.temp 9)) (.binary .add (.ref (.var (.temp 9))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "keys"))) corpusType_4) (.return_ (.ref (.var (.name "keys")))) (.seq []) false), (.call (.temp 11) (.clo "NormalCompletion" []) [(.ref (.var (.name "keys")))]), (.return_ (.ref (.var (.temp 11))))])
}

def corpusFunc_2516 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[SyntheticModuleRecord].Evaluate",
  params := [{ name := "module", ty := corpusType_321, optional := false }],
  retTy := corpusType_122,
  body := (.seq [(.let_ "moduleContext" (.record "ExecutionContext" [])), (.assign (.field (.var (.name "moduleContext")) (.str "Function")) .null), (.assign (.field (.var (.name "moduleContext")) (.str "Realm")) (.ref (.field (.var (.name "module")) (.str "Realm")))), (.assign (.field (.var (.name "moduleContext")) (.str "ScriptOrModule")) (.ref (.var (.name "module")))), (.assign (.field (.var (.name "moduleContext")) (.str "VariableEnvironment")) (.ref (.field (.var (.name "module")) (.str "Environment")))), (.assign (.field (.var (.name "moduleContext")) (.str "LexicalEnvironment")) (.ref (.field (.var (.name "module")) (.str "Environment")))), .nop, (.push (.ref (.var (.name "moduleContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.let_ "steps" (.ref (.field (.var (.name "module")) (.str "EvaluationSteps")))), (.call (.temp 0) (.ref (.var (.name "steps"))) [(.ref (.var (.name "module")))]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "result" (.ref (.var (.temp 1)))), (.pop (.temp 2) (.ref (.var (.global "EXECUTION_STACK"))) true), .nop, (.call (.temp 3) (.clo "NewPromiseCapability" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.let_ "pc" (.ref (.var (.temp 3)))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 4) (.clo "Call" []) [(.ref (.field (.var (.name "pc")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "result")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.return_ (.ref (.field (.var (.name "pc")) (.str "Promise"))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_6)), (.assign (.var (.name "result")) (.ref (.field (.var (.name "result")) (.str "Value")))), (.assign (.var (.name "result")) (.ref (.var (.name "result")))), (.call (.temp 5) (.clo "Call" []) [(.ref (.field (.var (.name "pc")) (.str "Resolve"))), .undef, (.list [.undef])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.return_ (.ref (.field (.var (.name "pc")) (.str "Promise"))))])
}

def corpusFunc_2517 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[SyntheticModuleRecord].GetExportedNames",
  params := [{ name := "module", ty := corpusType_321, optional := false }, { name := "exportStarSet", ty := corpusType_757, optional := true }],
  retTy := corpusType_54,
  body := (.seq [.nop, (.return_ (.ref (.field (.var (.name "module")) (.str "ExportNames"))))])
}

def corpusFunc_2518 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[SyntheticModuleRecord].Link",
  params := [{ name := "module", ty := corpusType_321, optional := false }],
  retTy := corpusType_743,
  body := (.seq [(.let_ "realm" (.ref (.field (.var (.name "module")) (.str "Realm")))), (.call (.temp 0) (.clo "NewModuleEnvironment" []) [(.ref (.field (.var (.name "realm")) (.str "GlobalEnv")))]), (.let_ "env" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "module")) (.str "Environment")) (.ref (.var (.name "env")))), (.assign (.var (.temp 2)) (.ref (.field (.var (.name "module")) (.str "ExportNames")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "exportName" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.if_ (.typeCheck (.ref (.var (.name "exportName"))) corpusType_21) (.seq [(.call (.temp 3) (.ref (.field (.var (.name "env")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "exportName"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.ref (.field (.var (.name "env")) (.str "InitializeBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "exportName"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.call (.temp 5) (.clo "NormalCompletion" []) [(.enum "unused")]), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2519 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[SyntheticModuleRecord].LoadRequestedModules",
  params := [{ name := "module", ty := corpusType_321, optional := false }, { name := "hostDefined", ty := corpusType_360, optional := true }],
  retTy := corpusType_122,
  body := (.seq [.nop, (.call (.temp 0) (.clo "PromiseResolve" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2520 : Func :=
{
  main := false,
  kind := .concMeth,
  name := "Record[SyntheticModuleRecord].ResolveExport",
  params := [{ name := "module", ty := corpusType_321, optional := false }, { name := "exportName", ty := corpusType_21, optional := false }, { name := "resolveSet", ty := corpusType_758, optional := true }],
  retTy := corpusType_759,
  body := (.seq [.nop, (.if_ (.unary .not (.contains (.ref (.field (.var (.name "module")) (.str "ExportNames"))) (.ref (.var (.name "exportName"))))) (.seq [(.return_ .null)]) (.seq []) false), (.return_ (.record "ResolvedBindingRecord" [("Module", (.ref (.var (.name "module")))), ("BindingName", (.ref (.var (.name "exportName"))))]))])
}

def corpusFunc_2521 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[TypedArray].DefineOwnProperty",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_21) (.seq [(.call (.temp 0) (.clo "CanonicalNumericIndexString" []) [(.ref (.var (.name "P")))]), (.let_ "numericIndex" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "numericIndex"))) .undef)) (.seq [(.call (.temp 1) (.clo "IsValidIntegerIndex" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "numericIndex")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Configurable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Configurable"))) (.bool false))) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Enumerable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Enumerable"))) (.bool false))) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "Desc")))]), (.if_ (.binary .eq (.ref (.var (.temp 5))) (.bool true)) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Writable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Writable"))) (.bool false))) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Value"))) (.seq [(.call (.temp 8) (.clo "TypedArraySetElement" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "numericIndex"))), (.ref (.field (.var (.name "Desc")) (.str "Value")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false)]) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 10) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Desc")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_6)), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_2522 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[TypedArray].Delete",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_740,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_21) (.seq [(.call (.temp 0) (.clo "CanonicalNumericIndexString" []) [(.ref (.var (.name "P")))]), (.let_ "numericIndex" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "numericIndex"))) .undef)) (.seq [(.call (.temp 1) (.clo "IsValidIntegerIndex" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "numericIndex")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 4) (.clo "OrdinaryDelete" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2523 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[TypedArray].Get",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_21) (.seq [(.call (.temp 0) (.clo "CanonicalNumericIndexString" []) [(.ref (.var (.name "P")))]), (.let_ "numericIndex" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "numericIndex"))) .undef)) (.seq [(.call (.temp 1) (.clo "TypedArrayGetElement" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "numericIndex")))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 3) (.clo "OrdinaryGet" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2524 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[TypedArray].GetOwnProperty",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_741,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_21) (.seq [(.call (.temp 0) (.clo "CanonicalNumericIndexString" []) [(.ref (.var (.name "P")))]), (.let_ "numericIndex" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "numericIndex"))) .undef)) (.seq [(.call (.temp 1) (.clo "TypedArrayGetElement" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "numericIndex")))]), (.let_ "value" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "value"))) .undef) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.assign (.var (.temp 3)) (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "value")))), ("Writable", (.bool true)), ("Enumerable", (.bool true)), ("Configurable", (.bool true))])), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 5) (.clo "OrdinaryGetOwnProperty" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2525 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[TypedArray].HasProperty",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_21) (.seq [(.call (.temp 0) (.clo "CanonicalNumericIndexString" []) [(.ref (.var (.name "P")))]), (.let_ "numericIndex" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "numericIndex"))) .undef)) (.seq [(.call (.temp 1) (.clo "IsValidIntegerIndex" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "numericIndex")))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 3) (.clo "OrdinaryHasProperty" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2526 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[TypedArray].OwnPropertyKeys",
  params := [{ name := "O", ty := corpusType_33, optional := false }],
  retTy := corpusType_753,
  body := (.seq [(.call (.temp 0) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "O"))), (.enum "seq-cst")]), (.let_ "taRecord" (.ref (.var (.temp 0)))), (.let_ "keys" (.list [])), (.call (.temp 1) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.call (.temp 2) (.clo "TypedArrayLength" []) [(.ref (.var (.name "taRecord")))]), (.let_ "length" (.ref (.var (.temp 2)))), (.let_ "i" (.math { num := 0, den := 1 })), (.assign (.var (.temp 3)) (.ref (.var (.name "length")))), (.while_ (.binary .lt (.ref (.var (.name "i"))) (.ref (.var (.temp 3)))) (.seq [(.call (.temp 4) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "i"))))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.push (.ref (.var (.temp 4))) (.ref (.var (.name "keys"))) false), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.expr (.yet "For each own property key _P_ of _O_ such that _P_ is a String and _P_ is not an integer index, in ascending chronological order of property creation, do\n  1. Append _P_ to _keys_.")), (.assign (.var (.temp 6)) (.keys (.ref (.field (.var (.name "O")) (.str "__MAP__"))) false)), (.assign (.var (.temp 5)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 5))) (.sizeOf (.ref (.var (.temp 6))))) (.seq [(.let_ "P" (.ref (.field (.var (.temp 6)) (.ref (.var (.temp 5)))))), (.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_211) (.seq [(.push (.ref (.var (.name "P"))) (.ref (.var (.name "keys"))) false)]) (.seq []) false), (.assign (.var (.temp 5)) (.binary .add (.ref (.var (.temp 5))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "keys"))) corpusType_4) (.return_ (.ref (.var (.name "keys")))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.name "keys")))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2527 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[TypedArray].PreventExtensions",
  params := [{ name := "O", ty := corpusType_33, optional := false }],
  retTy := corpusType_740,
  body := (.seq [.nop, (.call (.temp 0) (.clo "IsTypedArrayFixedLength" []) [(.ref (.var (.name "O")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "OrdinaryPreventExtensions" []) [(.ref (.var (.name "O")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2528 : Func :=
{
  main := false,
  kind := .internalMeth,
  name := "Record[TypedArray].Set",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_21) (.seq [(.call (.temp 0) (.clo "CanonicalNumericIndexString" []) [(.ref (.var (.name "P")))]), (.let_ "numericIndex" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "numericIndex"))) .undef)) (.seq [(.call (.temp 1) (.clo "SameValue" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "Receiver")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "TypedArraySetElement" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "numericIndex"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "IsValidIntegerIndex" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "numericIndex")))]), (.if_ (.binary .eq (.ref (.var (.temp 4))) (.bool false)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.call (.temp 6) (.clo "OrdinarySet" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)])
}

def corpusFunc_2529 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RegExpAlloc",
  params := [{ name := "newTarget", ty := corpusType_28, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryCreateFromConstructor" []) [(.ref (.var (.name "newTarget"))), (.str "%RegExp.prototype%"), (.list [(.str "OriginalSource"), (.str "OriginalFlags"), (.str "RegExpRecord"), (.str "RegExpMatcher")])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "obj" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "lastIndex"), (.record "PropertyDescriptor" [("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.if_ (.typeCheck (.ref (.var (.name "obj"))) corpusType_4) (.return_ (.ref (.var (.name "obj")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "obj")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2530 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RegExpBuiltinExec",
  params := [{ name := "R", ty := corpusType_762, optional := false }, { name := "S", ty := corpusType_21, optional := false }],
  retTy := corpusType_763,
  body := (.seq [(.let_ "length" (.sizeOf (.ref (.var (.name "S"))))), (.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "R"))), (.str "lastIndex")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.call (.temp 1) (.clo "ToLength" []) [(.ref (.var (.temp 0)))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lastIndex" (.convert .toMath (.ref (.var (.temp 1))))), (.let_ "flags" (.ref (.field (.var (.name "R")) (.str "OriginalFlags")))), (.if_ (.contains (.ref (.var (.name "flags"))) (.str "g")) (.seq [(.let_ "global" (.bool true))]) (.seq [(.let_ "global" (.bool false))]) false), (.if_ (.contains (.ref (.var (.name "flags"))) (.str "y")) (.seq [(.let_ "sticky" (.bool true))]) (.seq [(.let_ "sticky" (.bool false))]) false), (.if_ (.contains (.ref (.var (.name "flags"))) (.str "d")) (.seq [(.let_ "hasIndices" (.bool true))]) (.seq [(.let_ "hasIndices" (.bool false))]) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "global"))) (.bool false)) (.binary .eq (.ref (.var (.name "sticky"))) (.bool false))) (.seq [(.assign (.var (.name "lastIndex")) (.math { num := 0, den := 1 }))]) (.seq []) false), (.let_ "matcher" (.ref (.field (.var (.name "R")) (.str "RegExpMatcher")))), (.if_ (.binary .or (.contains (.ref (.var (.name "flags"))) (.str "u")) (.contains (.ref (.var (.name "flags"))) (.str "v"))) (.seq [(.let_ "fullUnicode" (.bool true))]) (.seq [(.let_ "fullUnicode" (.bool false))]) false), (.let_ "matchSucceeded" (.bool false)), (.if_ (.binary .eq (.ref (.var (.name "fullUnicode"))) (.bool true)) (.seq [(.call (.temp 2) (.clo "StringToCodePoints" []) [(.ref (.var (.name "S")))]), (.let_ "input" (.ref (.var (.temp 2))))]) (.seq [(.expr (.yet "let _input_ be a List whose elements are the code units that are the elements of _S_."))]) false), .nop, (.while_ (.binary .eq (.ref (.var (.name "matchSucceeded"))) (.bool false)) (.seq [(.if_ (.binary .lt (.ref (.var (.name "length"))) (.ref (.var (.name "lastIndex")))) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "global"))) (.bool true)) (.binary .eq (.ref (.var (.name "sticky"))) (.bool true))) (.seq [(.call (.temp 3) (.clo "Set" []) [(.ref (.var (.name "R"))), (.str "lastIndex"), (.number (0.0 : Float)), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false)]) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [.null]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.expr (.yet "Let _inputIndex_ be the index into _input_ of the character that was obtained from element _lastIndex_ of _S_.")), (.call (.temp 5) (.ref (.var (.name "matcher"))) [(.ref (.var (.name "input"))), (.ref (.var (.name "inputIndex")))]), (.let_ "r" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.ref (.var (.name "r"))) (.enum "failure")) (.seq [(.if_ (.binary .eq (.ref (.var (.name "sticky"))) (.bool true)) (.seq [(.call (.temp 6) (.clo "Set" []) [(.ref (.var (.name "R"))), (.str "lastIndex"), (.number (0.0 : Float)), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.call (.temp 7) (.clo "NormalCompletion" []) [.null]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.clo "AdvanceStringIndex" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "lastIndex"))), (.ref (.var (.name "fullUnicode")))]), (.assign (.var (.name "lastIndex")) (.ref (.var (.temp 8))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "r"))) corpusType_764)), (.assign (.var (.name "matchSucceeded")) (.bool true))]) false)])), (.let_ "e" (.ref (.field (.var (.name "r")) (.str "EndIndex")))), (.if_ (.binary .eq (.ref (.var (.name "fullUnicode"))) (.bool true)) (.seq [(.call (.temp 9) (.clo "GetStringIndex" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "e")))]), (.assign (.var (.name "e")) (.ref (.var (.temp 9))))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "global"))) (.bool true)) (.binary .eq (.ref (.var (.name "sticky"))) (.bool true))) (.seq [(.call (.temp 10) (.clo "Set" []) [(.ref (.var (.name "R"))), (.str "lastIndex"), (.convert .toNumber (.ref (.var (.name "e")))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false)]) (.seq []) false), (.let_ "n" (.sizeOf (.ref (.field (.var (.name "r")) (.str "Captures"))))), (.assert (.binary .equal (.ref (.var (.name "n"))) (.ref (.field (.field (.var (.name "R")) (.str "RegExpRecord")) (.str "CapturingGroupsCount"))))), (.assert (.binary .lt (.ref (.var (.name "n"))) (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 32, den := 1 })) (.math { num := 1, den := 1 })))), (.call (.temp 11) (.clo "ArrayCreate" []) [(.binary .add (.ref (.var (.name "n"))) (.math { num := 1, den := 1 }))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_6)), (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))), (.let_ "A" (.ref (.var (.temp 11)))), (.assert (.yet "The mathematical value of _A_'s *\"length\"* property is _n_ + 1")), (.call (.temp 12) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.str "index"), (.convert .toNumber (.ref (.var (.name "lastIndex"))))]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_6)), (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))), (.call (.temp 13) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.str "input"), (.ref (.var (.name "S")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_6)), (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))), (.let_ "match" (.record "MatchRecord" [("StartIndex", (.ref (.var (.name "lastIndex")))), ("EndIndex", (.ref (.var (.name "e"))))])), (.let_ "indices" (.list [])), (.let_ "groupNames" (.list [])), (.push (.ref (.var (.name "match"))) (.ref (.var (.name "indices"))) false), (.call (.temp 14) (.clo "GetMatchString" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "match")))]), (.let_ "matchedSubstr" (.ref (.var (.temp 14)))), (.call (.temp 15) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.str "0"), (.ref (.var (.name "matchedSubstr")))]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_6)), (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))), (.if_ (.yet "_R_ contains any |GroupName|") (.seq [(.call (.temp 16) (.clo "OrdinaryObjectCreate" []) [.null]), (.let_ "groups" (.ref (.var (.temp 16)))), (.let_ "hasGroups" (.bool true))]) (.seq [(.let_ "groups" .undef), (.let_ "hasGroups" (.bool false))]) false), (.call (.temp 17) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.str "groups"), (.ref (.var (.name "groups")))]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_6)), (.assign (.var (.temp 17)) (.ref (.field (.var (.temp 17)) (.str "Value")))), (.let_ "matchedGroupNames" (.list [])), (.let_ "i" (.math { num := 1, den := 1 })), (.assign (.var (.temp 18)) (.ref (.var (.name "n")))), (.while_ (.unary .not (.binary .lt (.ref (.var (.temp 18))) (.ref (.var (.name "i"))))) (.seq [(.expr (.yet "Let _captureI_ be _i_<sup>th</sup> element of _r_.[[Captures]].")), (.if_ (.binary .eq (.ref (.var (.name "captureI"))) .undef) (.seq [(.let_ "capturedValue" .undef), (.push .undef (.ref (.var (.name "indices"))) false)]) (.seq [(.let_ "captureStart" (.ref (.field (.var (.name "captureI")) (.str "StartIndex")))), (.let_ "captureEnd" (.ref (.field (.var (.name "captureI")) (.str "EndIndex")))), (.if_ (.binary .eq (.ref (.var (.name "fullUnicode"))) (.bool true)) (.seq [(.call (.temp 19) (.clo "GetStringIndex" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "captureStart")))]), (.assign (.var (.name "captureStart")) (.ref (.var (.temp 19)))), (.call (.temp 20) (.clo "GetStringIndex" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "captureEnd")))]), (.assign (.var (.name "captureEnd")) (.ref (.var (.temp 20))))]) (.seq []) false), (.let_ "capture" (.record "MatchRecord" [("StartIndex", (.ref (.var (.name "captureStart")))), ("EndIndex", (.ref (.var (.name "captureEnd"))))])), (.call (.temp 21) (.clo "GetMatchString" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "capture")))]), (.let_ "capturedValue" (.ref (.var (.temp 21)))), (.push (.ref (.var (.name "capture"))) (.ref (.var (.name "indices"))) false)]) false), (.call (.temp 22) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "i"))))]), (.assert (.typeCheck (.ref (.var (.temp 22))) corpusType_6)), (.assign (.var (.temp 22)) (.ref (.field (.var (.temp 22)) (.str "Value")))), (.call (.temp 23) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.ref (.var (.temp 22))), (.ref (.var (.name "capturedValue")))]), (.assert (.typeCheck (.ref (.var (.temp 23))) corpusType_6)), (.assign (.var (.temp 23)) (.ref (.field (.var (.temp 23)) (.str "Value")))), (.if_ (.yet "the _i_<sup>th</sup> capture of _R_ was defined with a |GroupName|") (.seq [(.expr (.yet "Let _s_ be the CapturingGroupName of that |GroupName|.")), (.if_ (.contains (.ref (.var (.name "matchedGroupNames"))) (.ref (.var (.name "s")))) (.seq [(.assert (.binary .eq (.ref (.var (.name "capturedValue"))) .undef)), (.push .undef (.ref (.var (.name "groupNames"))) false)]) (.seq [(.if_ (.unary .not (.binary .eq (.ref (.var (.name "capturedValue"))) .undef)) (.seq [(.push (.ref (.var (.name "s"))) (.ref (.var (.name "matchedGroupNames"))) false)]) (.seq []) false), .nop, (.call (.temp 24) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "groups"))), (.ref (.var (.name "s"))), (.ref (.var (.name "capturedValue")))]), (.assert (.typeCheck (.ref (.var (.temp 24))) corpusType_6)), (.assign (.var (.temp 24)) (.ref (.field (.var (.temp 24)) (.str "Value")))), (.push (.ref (.var (.name "s"))) (.ref (.var (.name "groupNames"))) false)]) false)]) (.seq [(.push .undef (.ref (.var (.name "groupNames"))) false)]) false), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .eq (.ref (.var (.name "hasIndices"))) (.bool true)) (.seq [(.call (.temp 25) (.clo "MakeMatchIndicesIndexPairArray" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "indices"))), (.ref (.var (.name "groupNames"))), (.ref (.var (.name "hasGroups")))]), (.let_ "indicesArray" (.ref (.var (.temp 25)))), (.call (.temp 26) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.str "indices"), (.ref (.var (.name "indicesArray")))]), (.assert (.typeCheck (.ref (.var (.temp 26))) corpusType_6)), (.assign (.var (.temp 26)) (.ref (.field (.var (.temp 26)) (.str "Value"))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "A"))) corpusType_4) (.return_ (.ref (.var (.name "A")))) (.seq []) false), (.call (.temp 27) (.clo "NormalCompletion" []) [(.ref (.var (.name "A")))]), (.return_ (.ref (.var (.temp 27))))])
}

def corpusFunc_2531 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RegExpCreate",
  params := [{ name := "P", ty := corpusType_11, optional := false }, { name := "F", ty := corpusType_288, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.call (.temp 0) (.clo "RegExpAlloc" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%RegExp%")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "obj" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "RegExpInitialize" []) [(.ref (.var (.name "obj"))), (.ref (.var (.name "P"))), (.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2532 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RegExpExec",
  params := [{ name := "R", ty := corpusType_0, optional := false }, { name := "S", ty := corpusType_21, optional := false }],
  retTy := corpusType_756,
  body := (.seq [(.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "R"))), (.str "exec")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exec" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsCallable" []) [(.ref (.var (.name "exec")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "Call" []) [(.ref (.var (.name "exec"))), (.ref (.var (.name "R"))), (.list [(.ref (.var (.name "S")))])]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.unary .not (.typeCheck (.ref (.var (.name "result"))) corpusType_0)) (.unary .not (.binary .eq (.ref (.var (.name "result"))) .null))) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "R"))), (.str "RegExpMatcher")]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.call (.temp 7) (.clo "RegExpBuiltinExec" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "S")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)])
}

def corpusFunc_2533 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RegExpHasFlag",
  params := [{ name := "R", ty := corpusType_11, optional := false }, { name := "codeUnit", ty := corpusType_765, optional := false }],
  retTy := corpusType_573,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "R"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "R")) (.str "OriginalFlags")))) (.seq [(.call (.temp 2) (.clo "SameValue" []) [(.ref (.var (.name "R"))), (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%RegExp.prototype%")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.let_ "flags" (.ref (.field (.var (.name "R")) (.str "OriginalFlags")))), (.if_ (.contains (.ref (.var (.name "flags"))) (.ref (.var (.name "codeUnit")))) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2534 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpIdentifierName[0,0].RegExpIdentifierCodePoints",
  params := [{ name := "this", ty := corpusType_766, optional := false }],
  retTy := corpusType_533,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "RegExpIdentifierCodePoint" []), (.let_ "cp" (.ref (.var (.temp 0)))), (.return_ (.list [(.ref (.var (.name "cp")))]))])
}

def corpusFunc_2535 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpIdentifierName[1,0].RegExpIdentifierCodePoints",
  params := [{ name := "this", ty := corpusType_767, optional := false }],
  retTy := corpusType_533,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "RegExpIdentifierCodePoints" []), (.let_ "cps" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "RegExpIdentifierCodePoint" []), (.let_ "cp" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "cps"))), (.list [(.ref (.var (.name "cp")))])])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2536 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpIdentifierPart[0,0].RegExpIdentifierCodePoint",
  params := [{ name := "this", ty := corpusType_768, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.let_ "text" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.let_ "first" (.ref (.field (.var (.name "text")) (.math { num := 0, den := 1 })))), (.if_ (.binary .eq (.sizeOf (.ref (.var (.name "text")))) (.math { num := 1, den := 1 })) (.return_ (.ref (.var (.name "first")))) (.seq []) false), (.let_ "second" (.ref (.field (.var (.name "text")) (.math { num := 1, den := 1 })))), (.call (.temp 0) (.clo "UTF16SurrogatePairToCodePoint" []) [(.ref (.var (.name "first"))), (.ref (.var (.name "second")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2537 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpIdentifierPart[1,0].RegExpIdentifierCodePoint",
  params := [{ name := "this", ty := corpusType_769, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CharacterValue" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2538 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpIdentifierPart[2,0].RegExpIdentifierCodePoint",
  params := [{ name := "this", ty := corpusType_770, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.let_ "leadText" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.let_ "lead" (.ref (.field (.var (.name "leadText")) (.math { num := 0, den := 1 })))), (.let_ "trailText" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.let_ "trail" (.ref (.field (.var (.name "trailText")) (.math { num := 0, den := 1 })))), (.call (.temp 0) (.clo "UTF16SurrogatePairToCodePoint" []) [(.ref (.var (.name "lead"))), (.ref (.var (.name "trail")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2539 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpIdentifierStart[0,0].RegExpIdentifierCodePoint",
  params := [{ name := "this", ty := corpusType_771, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.let_ "text" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.let_ "first" (.ref (.field (.var (.name "text")) (.math { num := 0, den := 1 })))), (.if_ (.binary .eq (.sizeOf (.ref (.var (.name "text")))) (.math { num := 1, den := 1 })) (.return_ (.ref (.var (.name "first")))) (.seq []) false), (.let_ "second" (.ref (.field (.var (.name "text")) (.math { num := 1, den := 1 })))), (.call (.temp 0) (.clo "UTF16SurrogatePairToCodePoint" []) [(.ref (.var (.name "first"))), (.ref (.var (.name "second")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2540 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpIdentifierStart[1,0].RegExpIdentifierCodePoint",
  params := [{ name := "this", ty := corpusType_772, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CharacterValue" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2541 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpIdentifierStart[2,0].RegExpIdentifierCodePoint",
  params := [{ name := "this", ty := corpusType_773, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.let_ "leadText" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.let_ "lead" (.ref (.field (.var (.name "leadText")) (.math { num := 0, den := 1 })))), (.let_ "trailText" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.let_ "trail" (.ref (.field (.var (.name "trailText")) (.math { num := 0, den := 1 })))), (.call (.temp 0) (.clo "UTF16SurrogatePairToCodePoint" []) [(.ref (.var (.name "lead"))), (.ref (.var (.name "trail")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2542 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RegExpInitialize",
  params := [{ name := "obj", ty := corpusType_0, optional := false }, { name := "pattern", ty := corpusType_11, optional := false }, { name := "flags", ty := corpusType_11, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "pattern"))) .undef) (.seq [(.let_ "P" (.str ""))]) (.seq [(.call (.temp 0) (.clo "ToString" []) [(.ref (.var (.name "pattern")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "P" (.ref (.var (.temp 0))))]) false), (.if_ (.binary .eq (.ref (.var (.name "flags"))) .undef) (.seq [(.let_ "F" (.str ""))]) (.seq [(.call (.temp 1) (.clo "ToString" []) [(.ref (.var (.name "flags")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "F" (.ref (.var (.temp 1))))]) false), (.expr (.yet "If _F_ contains any code unit other than *\"d\"*, *\"g\"*, *\"i\"*, *\"m\"*, *\"s\"*, *\"u\"*, *\"v\"*, or *\"y\"*, or if _F_ contains any code unit more than once, throw a *SyntaxError* exception.")), (.if_ (.contains (.ref (.var (.name "F"))) (.str "i")) (.seq [(.let_ "i" (.bool true))]) (.seq [(.let_ "i" (.bool false))]) false), (.if_ (.contains (.ref (.var (.name "F"))) (.str "m")) (.seq [(.let_ "m" (.bool true))]) (.seq [(.let_ "m" (.bool false))]) false), (.if_ (.contains (.ref (.var (.name "F"))) (.str "s")) (.seq [(.let_ "s" (.bool true))]) (.seq [(.let_ "s" (.bool false))]) false), (.if_ (.contains (.ref (.var (.name "F"))) (.str "u")) (.seq [(.let_ "u" (.bool true))]) (.seq [(.let_ "u" (.bool false))]) false), (.if_ (.contains (.ref (.var (.name "F"))) (.str "v")) (.seq [(.let_ "v" (.bool true))]) (.seq [(.let_ "v" (.bool false))]) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "u"))) (.bool true)) (.binary .eq (.ref (.var (.name "v"))) (.bool true))) (.seq [(.call (.temp 2) (.clo "StringToCodePoints" []) [(.ref (.var (.name "P")))]), (.let_ "patternText" (.ref (.var (.temp 2))))]) (.seq [(.expr (.yet "Let _patternText_ be the result of interpreting each of _P_'s 16-bit elements as a Unicode BMP code point. UTF-16 decoding is not applied to the elements."))]) false), (.call (.temp 3) (.clo "ParsePattern" []) [(.ref (.var (.name "patternText"))), (.ref (.var (.name "u"))), (.ref (.var (.name "v")))]), (.let_ "parseResult" (.ref (.var (.temp 3)))), (.expr (.yet "If _parseResult_ is a non-empty List of *SyntaxError* objects, throw a *SyntaxError* exception.")), (.assert (.typeCheck (.ref (.var (.name "parseResult"))) corpusType_774)), (.assign (.field (.var (.name "obj")) (.str "OriginalSource")) (.ref (.var (.name "P")))), (.assign (.field (.var (.name "obj")) (.str "OriginalFlags")) (.ref (.var (.name "F")))), (.call (.temp 4) (.clo "CountLeftCapturingParensWithin" []) [(.ref (.var (.name "parseResult")))]), (.let_ "capturingGroupsCount" (.ref (.var (.temp 4)))), (.let_ "rer" (.record "RegExpRecord" [("IgnoreCase", (.ref (.var (.name "i")))), ("Multiline", (.ref (.var (.name "m")))), ("DotAll", (.ref (.var (.name "s")))), ("Unicode", (.ref (.var (.name "u")))), ("UnicodeSets", (.ref (.var (.name "v")))), ("CapturingGroupsCount", (.ref (.var (.name "capturingGroupsCount"))))])), (.assign (.field (.var (.name "obj")) (.str "RegExpRecord")) (.ref (.var (.name "rer")))), (.sdoCall (.temp 5) (.ref (.var (.name "parseResult"))) "CompilePattern" [(.ref (.var (.name "rer")))]), (.assign (.field (.var (.name "obj")) (.str "RegExpMatcher")) (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "Set" []) [(.ref (.var (.name "obj"))), (.str "lastIndex"), (.number (0.0 : Float)), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "obj"))) corpusType_4) (.return_ (.ref (.var (.name "obj")))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.name "obj")))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2543 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpUnicodeEscapeSequence[0,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_775, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CharacterValue" []), (.let_ "lead" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CharacterValue" []), (.let_ "trail" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "UTF16SurrogatePairToCodePoint" []) [(.ref (.var (.name "lead"))), (.ref (.var (.name "trail")))]), (.let_ "cp" (.ref (.var (.temp 2)))), (.return_ (.convert .toMath (.ref (.var (.name "cp")))))])
}

def corpusFunc_2544 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpUnicodeEscapeSequence[4,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_776, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2545 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegExpUnicodeEscapeSequence[5,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_777, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2546 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegularExpressionLiteral[0,0].BodyText",
  params := [{ name := "this", ty := corpusType_778, optional := false }],
  retTy := corpusType_779,
  body := (.seq [(.return_ (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))))])
}

def corpusFunc_2547 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RegularExpressionLiteral[0,0].FlagText",
  params := [{ name := "this", ty := corpusType_778, optional := false }],
  retTy := corpusType_779,
  body := (.seq [(.return_ (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))))])
}

def corpusFunc_2548 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RejectPromise",
  params := [{ name := "promise", ty := corpusType_122, optional := false }, { name := "reason", ty := corpusType_11, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseState"))) (.enum "pending"))), (.let_ "reactions" (.ref (.field (.var (.name "promise")) (.str "PromiseRejectReactions")))), (.assign (.field (.var (.name "promise")) (.str "PromiseResult")) (.ref (.var (.name "reason")))), (.assign (.field (.var (.name "promise")) (.str "PromiseFulfillReactions")) .undef), (.assign (.field (.var (.name "promise")) (.str "PromiseRejectReactions")) .undef), (.assign (.field (.var (.name "promise")) (.str "PromiseState")) (.enum "rejected")), (.if_ (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseIsHandled"))) (.bool false)) (.seq [(.call (.temp 0) (.clo "HostPromiseRejectionTracker" []) [(.ref (.var (.name "promise"))), (.str "reject")])]) (.seq []) false), (.call (.temp 1) (.clo "TriggerPromiseReactions" []) [(.ref (.var (.name "reactions"))), (.ref (.var (.name "reason")))]), (.return_ (.enum "unused"))])
}

def corpusFunc_2549 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_780, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2550 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_780, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "IsLessThan" []) [(.ref (.var (.name "lVal"))), (.ref (.var (.name "rVal"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "r" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "r"))) .undef) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "r"))) corpusType_4) (.return_ (.ref (.var (.name "r")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "r")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2551 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_780, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2552 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_780, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2553 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_781, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2554 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_781, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "IsLessThan" []) [(.ref (.var (.name "rVal"))), (.ref (.var (.name "lVal"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "r" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "r"))) .undef) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "r"))) corpusType_4) (.return_ (.ref (.var (.name "r")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "r")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2555 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_781, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2556 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[2,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_781, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2557 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[3,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_782, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2558 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[3,0].Evaluation",
  params := [{ name := "this", ty := corpusType_782, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "IsLessThan" []) [(.ref (.var (.name "rVal"))), (.ref (.var (.name "lVal"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "r" (.ref (.var (.temp 4)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "r"))) (.bool true)) (.binary .eq (.ref (.var (.name "r"))) .undef)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2559 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_782, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2560 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[3,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_782, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2561 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[4,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_783, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2562 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[4,0].Evaluation",
  params := [{ name := "this", ty := corpusType_783, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "IsLessThan" []) [(.ref (.var (.name "lVal"))), (.ref (.var (.name "rVal"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "r" (.ref (.var (.temp 4)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "r"))) (.bool true)) (.binary .eq (.ref (.var (.name "r"))) .undef)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2563 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[4,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_783, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2564 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[4,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_783, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2565 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[5,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_784, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2566 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[5,0].Evaluation",
  params := [{ name := "this", ty := corpusType_784, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "InstanceofOperator" []) [(.ref (.var (.name "lVal"))), (.ref (.var (.name "rVal")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_2567 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[5,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_784, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2568 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[5,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_784, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2569 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[6,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_785, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2570 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[6,0].Evaluation",
  params := [{ name := "this", ty := corpusType_785, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "rVal"))) corpusType_0)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "ToPropertyKey" []) [(.ref (.var (.name "lVal")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.call (.temp 7) (.clo "HasProperty" []) [(.ref (.var (.name "rVal"))), (.ref (.var (.temp 6)))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)])
}

def corpusFunc_2571 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[6,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_785, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2572 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[6,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_785, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2573 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[7,0].AllPrivateIdentifiersValid",
  params := [{ name := "this", ty := corpusType_786, optional := false }, { name := "names", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.if_ (.contains (.ref (.var (.name "names"))) (.ref (.var (.temp 0)))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "AllPrivateIdentifiersValid" [(.ref (.var (.name "names")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2574 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[7,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_786, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2575 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[7,0].Evaluation",
  params := [{ name := "this", ty := corpusType_786, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "privateIdentifier" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 2)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "rVal"))) corpusType_0)) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "privateEnv"))) .null))), (.call (.temp 5) (.clo "ResolvePrivateIdentifier" []) [(.ref (.var (.name "privateEnv"))), (.ref (.var (.name "privateIdentifier")))]), (.let_ "privateName" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "PrivateElementFind" []) [(.ref (.var (.name "rVal"))), (.ref (.var (.name "privateName")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.enum "empty")) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_2576 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[7,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_786, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2577 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "RelationalExpression[7,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_786, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2578 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RemoveWaiter",
  params := [{ name := "WL", ty := corpusType_13, optional := false }, { name := "waiterRecord", ty := corpusType_14, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.yet "The surrounding agent is in the critical section for _WL_")), (.assert (.contains (.ref (.field (.var (.name "WL")) (.str "Waiters"))) (.ref (.var (.name "waiterRecord"))))), (.call (.temp 0) (.clo "__REMOVE_ELEM__" []) [(.ref (.var (.name "waiterRecord"))), (.ref (.field (.var (.name "WL")) (.str "Waiters")))]), (.return_ (.enum "unused"))])
}

def corpusFunc_2579 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RemoveWaiters",
  params := [{ name := "WL", ty := corpusType_13, optional := false }, { name := "c", ty := corpusType_317, optional := false }],
  retTy := corpusType_787,
  body := (.seq [(.assert (.yet "The surrounding agent is in the critical section for _WL_")), (.let_ "len" (.sizeOf (.ref (.field (.var (.name "WL")) (.str "Waiters"))))), (.let_ "n" (.variadic .min [(.ref (.var (.name "c"))), (.ref (.var (.name "len")))])), (.expr (.yet "Let _L_ be a List whose elements are the first _n_ elements of _WL_.[[Waiters]].")), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 1)) (.ref (.var (.name "n")))), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.ref (.var (.temp 1)))) (.seq [(.pop (.temp 2) (.ref (.field (.var (.name "WL")) (.str "Waiters"))) true), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "L"))))])
}

def corpusFunc_2580 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RepeatMatcher",
  params := [{ name := "m", ty := corpusType_37, optional := false }, { name := "min", ty := corpusType_22, optional := false }, { name := "max", ty := corpusType_317, optional := false }, { name := "greedy", ty := corpusType_19, optional := false }, { name := "x", ty := corpusType_764, optional := false }, { name := "c", ty := corpusType_788, optional := false }, { name := "parenIndex", ty := corpusType_22, optional := false }, { name := "parenCount", ty := corpusType_22, optional := false }],
  retTy := corpusType_789,
  body := (.seq [(.if_ (.binary .equal (.ref (.var (.name "max"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 0) (.ref (.var (.name "c"))) [(.ref (.var (.name "x")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.expr (.yet "Let _d_ be a new MatcherContinuation with parameters (_y_) that captures _m_, _min_, _max_, _greedy_, _x_, _c_, _parenIndex_, and _parenCount_ and performs the following steps when called:\n  1. Assert: _y_ is a Match State.\n  1. [id=\"step-repeatmatcher-done\"] If _min_ = 0 and _y_.[[EndIndex]] = _x_.[[EndIndex]], return ~failure~.\n  1. If _min_ = 0, let _min2_ be 0; else let _min2_ be _min_ - 1.\n  1. If _max_ = +∞, let _max2_ be +∞; else let _max2_ be _max_ - 1.\n  1. Return RepeatMatcher(_m_, _min2_, _max2_, _greedy_, _y_, _c_, _parenIndex_, _parenCount_).")), (.let_ "cap" (.copy (.ref (.field (.var (.name "x")) (.str "Captures"))))), (.expr (.yet "For each integer _k_ in the inclusive interval from _parenIndex_ + 1 to _parenIndex_ + _parenCount_, set _cap_[_k_] to *undefined*.")), (.let_ "Input" (.ref (.field (.var (.name "x")) (.str "Input")))), (.let_ "e" (.ref (.field (.var (.name "x")) (.str "EndIndex")))), (.let_ "xr" (.record "MatchState" [("Input", (.ref (.var (.name "Input")))), ("EndIndex", (.ref (.var (.name "e")))), ("Captures", (.ref (.var (.name "cap"))))])), (.if_ (.unary .not (.binary .equal (.ref (.var (.name "min"))) (.math { num := 0, den := 1 }))) (.seq [(.call (.temp 1) (.ref (.var (.name "m"))) [(.ref (.var (.name "xr"))), (.ref (.var (.name "d")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "greedy"))) (.bool false)) (.seq [(.call (.temp 2) (.ref (.var (.name "c"))) [(.ref (.var (.name "x")))]), (.let_ "z" (.ref (.var (.temp 2)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "z"))) (.enum "failure"))) (.seq [(.return_ (.ref (.var (.name "z"))))]) (.seq []) false), (.call (.temp 3) (.ref (.var (.name "m"))) [(.ref (.var (.name "xr"))), (.ref (.var (.name "d")))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.ref (.var (.name "m"))) [(.ref (.var (.name "xr"))), (.ref (.var (.name "d")))]), (.let_ "z" (.ref (.var (.temp 4)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "z"))) (.enum "failure"))) (.seq [(.return_ (.ref (.var (.name "z"))))]) (.seq []) false), (.call (.temp 5) (.ref (.var (.name "c"))) [(.ref (.var (.name "x")))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2581 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RequireInternalSlot",
  params := [{ name := "O", ty := corpusType_11, optional := false }, { name := "internalSlot", ty := corpusType_21, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "O"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "O")) (.ref (.var (.name "internalSlot")))))) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2582 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RequireObjectCoercible",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Undefined")))) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .eq (.typeOf (.ref (.var (.name "argument")))) (.ref (.var (.global "Null")))) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "argument")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2583 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ResolveBinding",
  params := [{ name := "name", ty := corpusType_21, optional := false }, { name := "env", ty := corpusType_56, optional := true }],
  retTy := corpusType_483,
  body := (.seq [(.if_ (.binary .or (.unary .not (.exists (.var (.name "env")))) (.binary .eq (.ref (.var (.name "env"))) .undef)) (.seq [(.assign (.var (.name "env")) (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment"))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "env"))) corpusType_125)), (.let_ "strict" (.bool true)), (.call (.temp 0) (.clo "GetIdentifierReference" []) [(.ref (.var (.name "env"))), (.ref (.var (.name "name"))), (.ref (.var (.name "strict")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2584 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ResolvePrivateIdentifier",
  params := [{ name := "privateEnv", ty := corpusType_648, optional := false }, { name := "identifier", ty := corpusType_21, optional := false }],
  retTy := corpusType_290,
  body := (.seq [(.let_ "names" (.ref (.field (.var (.name "privateEnv")) (.str "Names")))), (.assign (.var (.temp 1)) (.ref (.var (.name "names")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "pn" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "pn"))) corpusType_290) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "pn")) (.str "Description"))) (.ref (.var (.name "identifier")))) (.seq [(.return_ (.ref (.var (.name "pn"))))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.let_ "outerPrivateEnv" (.ref (.field (.var (.name "privateEnv")) (.str "OuterPrivateEnvironment")))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "outerPrivateEnv"))) .null))), (.call (.temp 2) (.clo "ResolvePrivateIdentifier" []) [(.ref (.var (.name "outerPrivateEnv"))), (.ref (.var (.name "identifier")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2585 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ResolveThisBinding",
  params := [],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "GetThisEnvironment" []) []), (.let_ "envRec" (.ref (.var (.temp 0)))), (.call (.temp 1) (.ref (.field (.var (.name "envRec")) (.str "GetThisBinding"))) [(.ref (.var (.name "envRec")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2586 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ReturnCompletion",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_118,
  body := (.seq [(.assign (.var (.temp 0)) (.record "CompletionRecord" [("Type", (.enum "return")), ("Value", (.ref (.var (.name "value")))), ("Target", (.enum "empty"))])), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2587 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ReturnStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_790, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "ReturnCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2588 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ReturnStatement[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_790, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2589 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ReturnStatement[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_791, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "exprValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetGeneratorKind" []) []), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.enum "async")) (.seq [(.call (.temp 3) (.clo "Await" []) [(.ref (.var (.name "exprValue")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "exprValue")) (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "ReturnCompletion" []) [(.ref (.var (.name "exprValue")))]), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2590 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ReturnStatement[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_791, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2591 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RevalidateAtomicAccess",
  params := [{ name := "typedArray", ty := corpusType_33, optional := false }, { name := "byteIndexInBuffer", ty := corpusType_23, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "typedArray"))), (.enum "unordered")]), (.let_ "taRecord" (.ref (.var (.temp 0)))), .nop, (.call (.temp 1) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.assert (.unary .not (.binary .lt (.ref (.var (.name "byteIndexInBuffer"))) (.ref (.field (.var (.name "typedArray")) (.str "ByteOffset")))))), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "byteIndexInBuffer"))) (.ref (.field (.var (.name "taRecord")) (.str "CachedBufferByteLength"))))) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2592 : Func :=
{
  main := false,
  kind := .absOp,
  name := "RoundMVResult",
  params := [{ name := "n", ty := corpusType_792, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.expr (.yet "If the decimal representation of _n_ has 20 or fewer significant digits, return 𝔽(_n_).")), (.expr (.yet "Let _option1_ be the mathematical value denoted by the result of replacing each significant digit in the decimal representation of _n_ after the 20th with a 0 digit.")), (.expr (.yet "Let _option2_ be the mathematical value denoted by the result of replacing each significant digit in the decimal representation of _n_ after the 20th with a 0 digit and then incrementing it at the 20th position (with carrying as necessary).")), (.expr (.yet "Let _chosen_ be an implementation-defined choice of either _option1_ or _option2_.")), (.return_ (.convert .toNumber (.ref (.var (.name "chosen")))))])
}

def corpusFunc_2593 : Func :=
{
  main := true,
  kind := .absOp,
  name := "RunJobs",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "InitializeHostDefinedRealm" []) []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "scriptEvaluationJob" (.clo "RunJobs:clo0" [])), (.call (.temp 1) (.clo "HostEnqueuePromiseJob" []) [(.ref (.var (.name "scriptEvaluationJob"))), (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))]), (.let_ "errors" .undef), (.while_ (.bool true) (.seq [(.pop (.temp 2) (.ref (.var (.global "EXECUTION_STACK"))) true), (.assert (.binary .eq (.sizeOf (.ref (.var (.global "EXECUTION_STACK")))) (.math { num := 0, den := 1 }))), (.let_ "nextQueue" (.ref (.var (.global "JOB_QUEUE")))), (.if_ (.binary .eq (.sizeOf (.ref (.var (.global "JOB_QUEUE")))) (.math { num := 0, den := 1 })) (.return_ (.ref (.var (.name "errors")))) (.seq []) false), (.pop (.name "nextPending") (.ref (.var (.global "JOB_QUEUE"))) true), (.let_ "newContext" (.record "ExecutionContext" [])), (.assign (.field (.var (.name "newContext")) (.str "Function")) .null), (.assign (.field (.var (.name "newContext")) (.str "Realm")) (.ref (.field (.var (.name "nextPending")) (.str "Realm")))), (.assign (.field (.var (.name "newContext")) (.str "ScriptOrModule")) (.ref (.field (.var (.name "nextPending")) (.str "ScriptOrModule")))), (.push (.ref (.var (.name "newContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.let_ "job" (.ref (.field (.var (.name "nextPending")) (.str "Job")))), (.call (.temp 3) (.ref (.var (.name "job"))) []), (.let_ "result" (.ref (.var (.temp 3)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))) (.seq [(.if_ (.binary .eq (.ref (.var (.name "errors"))) .undef) (.seq [(.assign (.var (.name "errors")) (.list [(.ref (.field (.var (.name "result")) (.str "Value")))]))]) (.seq [(.push (.ref (.field (.var (.name "result")) (.str "Value"))) (.ref (.var (.name "errors"))) false)]) false)]) (.seq []) false)]))])
}

def corpusFunc_2594 : Func :=
{
  main := false,
  kind := .clo,
  name := "RunJobs:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.let_ "sourceText" (.ref (.var (.global "SOURCE_TEXT")))), (.call (.temp 0) (.clo "ParseScript" []) [(.ref (.var (.name "sourceText"))), (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm"))), (.enum "empty")]), (.let_ "script" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ScriptEvaluation" []) [(.ref (.var (.name "script")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2595 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SameType",
  params := [{ name := "x", ty := corpusType_11, optional := false }, { name := "y", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) .undef) (.binary .eq (.ref (.var (.name "y"))) .undef)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) .null) (.binary .eq (.ref (.var (.name "y"))) .null)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_19) (.typeCheck (.ref (.var (.name "y"))) corpusType_19)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_42) (.typeCheck (.ref (.var (.name "y"))) corpusType_42)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_41) (.typeCheck (.ref (.var (.name "y"))) corpusType_41)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_211) (.typeCheck (.ref (.var (.name "y"))) corpusType_211)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_21) (.typeCheck (.ref (.var (.name "y"))) corpusType_21)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_0) (.typeCheck (.ref (.var (.name "y"))) corpusType_0)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2596 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SameValue",
  params := [{ name := "x", ty := corpusType_11, optional := false }, { name := "y", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "SameType" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "x"))) corpusType_42) (.seq [(.call (.temp 1) (.clo "Number::sameValue" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "SameValueNonNumber" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2597 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SameValueNonNumber",
  params := [{ name := "x", ty := corpusType_793, optional := false }, { name := "y", ty := corpusType_793, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "SameType" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool true))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) .undef) (.binary .eq (.ref (.var (.name "x"))) .null)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "x"))) corpusType_41) (.seq [(.call (.temp 1) (.clo "BigInt::equal" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "x"))) corpusType_21) (.seq [(.if_ (.binary .eq (.ref (.var (.name "x"))) (.ref (.var (.name "y")))) (.return_ (.bool true)) (.seq []) false), (.return_ (.bool false))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "x"))) corpusType_19) (.seq [(.if_ (.binary .or (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.bool true)) (.binary .eq (.ref (.var (.name "y"))) (.bool true))) (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.bool false)) (.binary .eq (.ref (.var (.name "y"))) (.bool false)))) (.return_ (.bool true)) (.seq []) false), (.return_ (.bool false))]) (.seq []) false), .nop, (.if_ (.binary .eq (.ref (.var (.name "x"))) (.ref (.var (.name "y")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2598 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SameValueZero",
  params := [{ name := "x", ty := corpusType_11, optional := false }, { name := "y", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "SameType" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "x"))) corpusType_42) (.seq [(.call (.temp 1) (.clo "Number::sameValueZero" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "SameValueNonNumber" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2599 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ScriptBody[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_794, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelLexicallyDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

end EsmetaIR
