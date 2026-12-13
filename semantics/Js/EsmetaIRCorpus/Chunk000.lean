import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_0 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AddEntriesFromIterable",
  params := [{ name := "target", ty := corpusType_0, optional := false }, { name := "iterable", ty := corpusType_1, optional := false }, { name := "adder", ty := corpusType_2, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "iterable"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.while_ (.bool true) (.seq [(.call (.temp 1) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.if_ (.typeCheck (.ref (.var (.name "target"))) corpusType_4) (.return_ (.ref (.var (.name "target")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "target")))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "next"))) corpusType_0)) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.let_ "error" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "error")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)]) (.seq []) false), (.call (.temp 6) (.clo "Get" []) [(.ref (.var (.name "next"))), (.str "0")]), (.call (.temp 7) (.clo "Completion" []) [(.ref (.var (.temp 6)))]), (.let_ "k" (.ref (.var (.temp 7)))), (.assert (.typeCheck (.ref (.var (.name "k"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "k"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "k")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 8) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "k")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "k"))) corpusType_6)), (.assign (.var (.name "k")) (.ref (.field (.var (.name "k")) (.str "Value")))), (.assign (.var (.name "k")) (.ref (.var (.name "k")))), (.call (.temp 9) (.clo "Get" []) [(.ref (.var (.name "next"))), (.str "1")]), (.call (.temp 10) (.clo "Completion" []) [(.ref (.var (.temp 9)))]), (.let_ "v" (.ref (.var (.temp 10)))), (.assert (.typeCheck (.ref (.var (.name "v"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "v"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "v")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 11) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.return_ (.ref (.var (.temp 11)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "v"))) corpusType_6)), (.assign (.var (.name "v")) (.ref (.field (.var (.name "v")) (.str "Value")))), (.assign (.var (.name "v")) (.ref (.var (.name "v")))), (.call (.temp 12) (.clo "Call" []) [(.ref (.var (.name "adder"))), (.ref (.var (.name "target"))), (.list [(.ref (.var (.name "k"))), (.ref (.var (.name "v")))])]), (.call (.temp 13) (.clo "Completion" []) [(.ref (.var (.temp 12)))]), (.let_ "status" (.ref (.var (.temp 13)))), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 14) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 14))) corpusType_5) (.return_ (.ref (.var (.temp 14)))) (.return_ (.ref (.var (.temp 14)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_6)), (.assign (.var (.name "status")) (.ref (.field (.var (.name "status")) (.str "Value")))), (.assign (.var (.name "status")) (.ref (.var (.name "status"))))]))])
}

def corpusFunc_1 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AddRestrictedFunctionProperties",
  params := [{ name := "F", ty := corpusType_2, optional := false }, { name := "realm", ty := corpusType_7, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.exists (.field (.field (.var (.name "realm")) (.str "Intrinsics")) (.str "%ThrowTypeError%")))), (.let_ "thrower" (.ref (.field (.field (.var (.name "realm")) (.str "Intrinsics")) (.str "%ThrowTypeError%")))), (.call (.temp 0) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "caller"), (.record "PropertyDescriptor" [("Get", (.ref (.var (.name "thrower")))), ("Set", (.ref (.var (.name "thrower")))), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.call (.temp 1) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "arguments"), (.record "PropertyDescriptor" [("Get", (.ref (.var (.name "thrower")))), ("Set", (.ref (.var (.name "thrower")))), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.return_ (.enum "unused"))])
}

def corpusFunc_2 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AddToKeptObjects",
  params := [{ name := "value", ty := corpusType_9, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.let_ "agentRecord" (.ref (.var (.global "AGENT_RECORD")))), (.push (.ref (.var (.name "value"))) (.ref (.field (.var (.name "agentRecord")) (.str "KeptAlive"))) false), (.return_ (.enum "unused"))])
}

def corpusFunc_3 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AddValueToKeyedGroup",
  params := [{ name := "groups", ty := corpusType_10, optional := false }, { name := "key", ty := corpusType_11, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assign (.var (.temp 1)) (.ref (.var (.name "groups")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "g" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "g"))) corpusType_12) (.seq [(.call (.temp 2) (.clo "SameValue" []) [(.ref (.field (.var (.name "g")) (.str "Key"))), (.ref (.var (.name "key")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.assert (.yet "Exactly one element of _groups_ meets this criterion")), (.push (.ref (.var (.name "value"))) (.ref (.field (.var (.name "g")) (.str "Elements"))) false), (.return_ (.enum "unused"))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.let_ "group" (.record "" [("Key", (.ref (.var (.name "key")))), ("Elements", (.list [(.ref (.var (.name "value")))]))])), (.push (.ref (.var (.name "group"))) (.ref (.var (.name "groups"))) false), (.return_ (.enum "unused"))])
}

def corpusFunc_4 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AddWaiter",
  params := [{ name := "WL", ty := corpusType_13, optional := false }, { name := "waiterRecord", ty := corpusType_14, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.yet "The surrounding agent is in the critical section for _WL_")), (.assert (.yet "There is no Waiter Record in _WL_.[[Waiters]] whose [[PromiseCapability]] field is _waiterRecord_.[[PromiseCapability]] and whose [[AgentSignifier]] field is _waiterRecord_.[[AgentSignifier]]")), (.push (.ref (.var (.name "waiterRecord"))) (.ref (.field (.var (.name "WL")) (.str "Waiters"))) false), (.return_ (.enum "unused"))])
}

def corpusFunc_5 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AdditiveExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_15, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_6 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AdditiveExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_15, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateStringOrNumericBinaryExpression" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.str "+"), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_7 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AdditiveExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_15, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_8 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AdditiveExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_15, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_9 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AdditiveExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_20, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_10 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AdditiveExpression[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_20, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateStringOrNumericBinaryExpression" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.str "-"), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_11 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AdditiveExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_20, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_12 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AdditiveExpression[2,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_20, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_13 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AdvanceStringIndex",
  params := [{ name := "S", ty := corpusType_21, optional := false }, { name := "index", ty := corpusType_22, optional := false }, { name := "unicode", ty := corpusType_19, optional := false }],
  retTy := corpusType_23,
  body := (.seq [(.assert (.unary .not (.binary .lt (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 53, den := 1 })) (.math { num := 1, den := 1 })) (.ref (.var (.name "index")))))), (.if_ (.binary .eq (.ref (.var (.name "unicode"))) (.bool false)) (.seq [(.return_ (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))]) (.seq []) false), (.let_ "length" (.sizeOf (.ref (.var (.name "S"))))), (.if_ (.unary .not (.binary .lt (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })) (.ref (.var (.name "length"))))) (.seq [(.return_ (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))]) (.seq []) false), (.call (.temp 0) (.clo "CodePointAt" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "index")))]), (.let_ "cp" (.ref (.var (.temp 0)))), (.return_ (.binary .add (.ref (.var (.name "index"))) (.ref (.field (.var (.name "cp")) (.str "CodeUnitCount")))))])
}

def corpusFunc_14 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AgentCanSuspend",
  params := [],
  retTy := corpusType_19,
  body := (.seq [(.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.return_ (.ref (.field (.var (.name "AR")) (.str "CanBlock"))))])
}

def corpusFunc_15 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AgentSignifier",
  params := [],
  retTy := corpusType_24,
  body := (.seq [(.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.return_ (.ref (.field (.var (.name "AR")) (.str "Signifier"))))])
}

def corpusFunc_16 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AllCharacters",
  params := [{ name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.if_ (.binary .and (.binary .eq (.ref (.field (.var (.name "rer")) (.str "UnicodeSets"))) (.bool true)) (.binary .eq (.ref (.field (.var (.name "rer")) (.str "IgnoreCase"))) (.bool true))) (.seq [(.expr (.yet "Return the CharSet containing all Unicode code points _c_ that do not have a <a href=\"https://www.unicode.org/reports/tr44/#Simple_Case_Folding\">Simple Case Folding</a> mapping (that is, scf(_c_)=_c_)."))]) (.seq []) false), (.call (.temp 0) (.clo "HasEitherUnicodeFlag" []) [(.ref (.var (.name "rer")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.expr (.yet "Return the CharSet containing all code point values."))]) (.seq []) false), (.expr (.yet "Return the CharSet containing all code unit values."))])
}

def corpusFunc_17 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AllImportAttributesSupported",
  params := [{ name := "attributes", ty := corpusType_27, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.binary .eq (.sizeOf (.ref (.var (.name "attributes")))) (.math { num := 0, den := 1 })))])
}

def corpusFunc_18 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AllocateArrayBuffer",
  params := [{ name := "constructor", ty := corpusType_28, optional := false }, { name := "byteLength", ty := corpusType_22, optional := false }, { name := "maxByteLength", ty := corpusType_29, optional := true }],
  retTy := corpusType_30,
  body := (.seq [(.let_ "slots" (.list [(.str "ArrayBufferData"), (.str "ArrayBufferByteLength"), (.str "ArrayBufferDetachKey")])), (.if_ (.binary .and (.exists (.var (.name "maxByteLength"))) (.unary .not (.binary .eq (.ref (.var (.name "maxByteLength"))) (.enum "empty")))) (.seq [(.let_ "allocatingResizableBuffer" (.bool true))]) (.seq [(.let_ "allocatingResizableBuffer" (.bool false))]) false), (.if_ (.binary .eq (.ref (.var (.name "allocatingResizableBuffer"))) (.bool true)) (.seq [(.if_ (.binary .lt (.ref (.var (.name "maxByteLength"))) (.ref (.var (.name "byteLength")))) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.push (.str "ArrayBufferMaxByteLength") (.ref (.var (.name "slots"))) false)]) (.seq []) false), (.call (.temp 2) (.clo "OrdinaryCreateFromConstructor" []) [(.ref (.var (.name "constructor"))), (.str "%ArrayBuffer.prototype%"), (.ref (.var (.name "slots")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "obj" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "CreateByteDataBlock" []) [(.ref (.var (.name "byteLength")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "block" (.ref (.var (.temp 3)))), (.assign (.field (.var (.name "obj")) (.str "ArrayBufferData")) (.ref (.var (.name "block")))), (.assign (.field (.var (.name "obj")) (.str "ArrayBufferByteLength")) (.ref (.var (.name "byteLength")))), (.if_ (.binary .eq (.ref (.var (.name "allocatingResizableBuffer"))) (.bool true)) (.seq [(.if_ (.binary .lt (.math { num := 4294967296, den := 1 }) (.ref (.var (.name "maxByteLength")))) (.seq [(.call (.name "__errObj__") (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.name "__comp__") (.clo "ThrowCompletion" []) [(.ref (.var (.name "__errObj__")))]), (.seq [(.if_ (.typeCheck (.ref (.var (.name "__comp__"))) corpusType_4) (.return_ (.ref (.var (.name "__comp__")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "__comp__")))]), (.return_ (.ref (.var (.temp 4))))])]) (.seq []) false), .nop, (.assign (.field (.var (.name "obj")) (.str "ArrayBufferMaxByteLength")) (.ref (.var (.name "maxByteLength"))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "obj"))) corpusType_4) (.return_ (.ref (.var (.name "obj")))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.name "obj")))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_19 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AllocateSharedArrayBuffer",
  params := [{ name := "constructor", ty := corpusType_28, optional := false }, { name := "byteLength", ty := corpusType_22, optional := false }, { name := "maxByteLength", ty := corpusType_29, optional := true }],
  retTy := corpusType_31,
  body := (.seq [(.let_ "slots" (.list [(.str "ArrayBufferData")])), (.if_ (.binary .and (.exists (.var (.name "maxByteLength"))) (.unary .not (.binary .eq (.ref (.var (.name "maxByteLength"))) (.enum "empty")))) (.seq [(.let_ "allocatingGrowableBuffer" (.bool true))]) (.seq [(.let_ "allocatingGrowableBuffer" (.bool false))]) false), (.if_ (.binary .eq (.ref (.var (.name "allocatingGrowableBuffer"))) (.bool true)) (.seq [(.if_ (.binary .lt (.ref (.var (.name "maxByteLength"))) (.ref (.var (.name "byteLength")))) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.expr (.yet "Append [[ArrayBufferByteLengthData]] and [[ArrayBufferMaxByteLength]] to _slots_."))]) (.seq [(.push (.str "ArrayBufferByteLength") (.ref (.var (.name "slots"))) false)]) false), (.call (.temp 2) (.clo "OrdinaryCreateFromConstructor" []) [(.ref (.var (.name "constructor"))), (.str "%SharedArrayBuffer.prototype%"), (.ref (.var (.name "slots")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "obj" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "allocatingGrowableBuffer"))) (.bool true)) (.seq [(.let_ "allocLength" (.ref (.var (.name "maxByteLength"))))]) (.seq [(.let_ "allocLength" (.ref (.var (.name "byteLength"))))]) false), (.call (.temp 3) (.clo "CreateSharedByteDataBlock" []) [(.ref (.var (.name "allocLength")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "block" (.ref (.var (.temp 3)))), (.assign (.field (.var (.name "obj")) (.str "ArrayBufferData")) (.ref (.var (.name "block")))), (.if_ (.binary .eq (.ref (.var (.name "allocatingGrowableBuffer"))) (.bool true)) (.seq [(.assert (.unary .not (.binary .lt (.ref (.var (.name "maxByteLength"))) (.ref (.var (.name "byteLength")))))), (.call (.temp 4) (.clo "CreateSharedByteDataBlock" []) [(.math { num := 8, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "byteLengthBlock" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "SetValueInBuffer" []) [(.ref (.var (.name "byteLengthBlock"))), (.math { num := 0, den := 1 }), (.enum "biguint64"), (.convert .toBigInt (.ref (.var (.name "byteLength")))), (.bool true), (.enum "seq-cst")]), (.assign (.field (.var (.name "obj")) (.str "ArrayBufferByteLengthData")) (.ref (.var (.name "byteLengthBlock")))), (.assign (.field (.var (.name "obj")) (.str "ArrayBufferMaxByteLength")) (.ref (.var (.name "maxByteLength"))))]) (.seq [(.assign (.field (.var (.name "obj")) (.str "ArrayBufferByteLength")) (.ref (.var (.name "byteLength"))))]) false), (.if_ (.typeCheck (.ref (.var (.name "obj"))) corpusType_4) (.return_ (.ref (.var (.name "obj")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "obj")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_20 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AllocateTypedArray",
  params := [{ name := "constructorName", ty := corpusType_21, optional := false }, { name := "newTarget", ty := corpusType_28, optional := false }, { name := "defaultProto", ty := corpusType_21, optional := false }, { name := "length", ty := corpusType_22, optional := true }],
  retTy := corpusType_32,
  body := (.seq [(.call (.temp 0) (.clo "GetPrototypeFromConstructor" []) [(.ref (.var (.name "newTarget"))), (.ref (.var (.name "defaultProto")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "proto" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "TypedArrayCreate" []) [(.ref (.var (.name "proto")))]), (.let_ "obj" (.ref (.var (.temp 1)))), (.assert (.binary .eq (.ref (.field (.var (.name "obj")) (.str "ViewedArrayBuffer"))) .undef)), (.assign (.field (.var (.name "obj")) (.str "TypedArrayName")) (.ref (.var (.name "constructorName")))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "constructorName"))) (.str "BigInt64Array")) (.binary .eq (.ref (.var (.name "constructorName"))) (.str "BigUint64Array"))) (.seq [(.assign (.field (.var (.name "obj")) (.str "ContentType")) (.enum "bigint"))]) (.seq [(.assign (.field (.var (.name "obj")) (.str "ContentType")) (.enum "number"))]) false), (.if_ (.unary .not (.exists (.var (.name "length")))) (.seq [(.assign (.field (.var (.name "obj")) (.str "ByteLength")) (.math { num := 0, den := 1 })), (.assign (.field (.var (.name "obj")) (.str "ByteOffset")) (.math { num := 0, den := 1 })), (.assign (.field (.var (.name "obj")) (.str "ArrayLength")) (.math { num := 0, den := 1 }))]) (.seq [(.call (.temp 2) (.clo "AllocateTypedArrayBuffer" []) [(.ref (.var (.name "obj"))), (.ref (.var (.name "length")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false)]) false), (.if_ (.typeCheck (.ref (.var (.name "obj"))) corpusType_4) (.return_ (.ref (.var (.name "obj")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "obj")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_21 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AllocateTypedArrayBuffer",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "length", ty := corpusType_22, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "O")) (.str "ViewedArrayBuffer"))) .undef)), (.call (.temp 0) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "O")))]), (.let_ "elementSize" (.ref (.var (.temp 0)))), (.let_ "byteLength" (.binary .mul (.ref (.var (.name "elementSize"))) (.ref (.var (.name "length"))))), (.call (.temp 1) (.clo "AllocateArrayBuffer" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%ArrayBuffer%"))), (.ref (.var (.name "byteLength")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "data" (.ref (.var (.temp 1)))), (.assign (.field (.var (.name "O")) (.str "ViewedArrayBuffer")) (.ref (.var (.name "data")))), (.assign (.field (.var (.name "O")) (.str "ByteLength")) (.ref (.var (.name "byteLength")))), (.assign (.field (.var (.name "O")) (.str "ByteOffset")) (.math { num := 0, den := 1 })), (.assign (.field (.var (.name "O")) (.str "ArrayLength")) (.ref (.var (.name "length")))), (.call (.temp 2) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_22 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Alternative[0,0].CompileSubpattern",
  params := [{ name := "this", ty := corpusType_35, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.call (.temp 0) (.clo "EmptyMatcher" []) []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_23 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Alternative[1,0].CompileSubpattern",
  params := [{ name := "this", ty := corpusType_38, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.ref (.var (.name "direction")))]), (.let_ "m1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.ref (.var (.name "direction")))]), (.let_ "m2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MatchSequence" []) [(.ref (.var (.name "m1"))), (.ref (.var (.name "m2"))), (.ref (.var (.name "direction")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_24 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ApplyStringOrNumericBinaryOperator",
  params := [{ name := "lVal", ty := corpusType_11, optional := false }, { name := "opText", ty := corpusType_39, optional := false }, { name := "rVal", ty := corpusType_11, optional := false }],
  retTy := corpusType_40,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "+")) (.seq [(.call (.temp 0) (.clo "ToPrimitive" []) [(.ref (.var (.name "lVal")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lPrim" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToPrimitive" []) [(.ref (.var (.name "rVal")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "rPrim" (.ref (.var (.temp 1)))), (.if_ (.binary .or (.typeCheck (.ref (.var (.name "lPrim"))) corpusType_21) (.typeCheck (.ref (.var (.name "rPrim"))) corpusType_21)) (.seq [(.call (.temp 2) (.clo "ToString" []) [(.ref (.var (.name "lPrim")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "lStr" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "ToString" []) [(.ref (.var (.name "rPrim")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rStr" (.ref (.var (.temp 3)))), (.assign (.var (.temp 4)) (.variadic .concat [(.ref (.var (.name "lStr"))), (.ref (.var (.name "rStr")))])), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.assign (.var (.name "lVal")) (.ref (.var (.name "lPrim")))), (.assign (.var (.name "rVal")) (.ref (.var (.name "rPrim"))))]) (.seq []) false), .nop, (.call (.temp 6) (.clo "ToNumeric" []) [(.ref (.var (.name "lVal")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "lNum" (.ref (.var (.temp 6)))), (.call (.temp 7) (.clo "ToNumeric" []) [(.ref (.var (.name "rVal")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "rNum" (.ref (.var (.temp 7)))), (.call (.temp 8) (.clo "SameType" []) [(.ref (.var (.name "lNum"))), (.ref (.var (.name "rNum")))]), (.if_ (.binary .eq (.ref (.var (.temp 8))) (.bool false)) (.seq [(.call (.temp 9) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 10) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "lNum"))) corpusType_41) (.seq [(.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "**")) (.seq [(.call (.temp 11) (.clo "BigInt::exponentiate" []) [(.ref (.var (.name "lNum"))), (.ref (.var (.name "rNum")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.return_ (.ref (.var (.temp 11)))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "/")) (.seq [(.call (.temp 12) (.clo "BigInt::divide" []) [(.ref (.var (.name "lNum"))), (.ref (.var (.name "rNum")))]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.return_ (.ref (.var (.temp 12)))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "%")) (.seq [(.call (.temp 13) (.clo "BigInt::remainder" []) [(.ref (.var (.name "lNum"))), (.ref (.var (.name "rNum")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.return_ (.ref (.var (.temp 13)))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str ">>>")) (.seq [(.call (.temp 14) (.clo "BigInt::unsignedRightShift" []) [(.ref (.var (.name "lNum"))), (.ref (.var (.name "rNum")))]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 14))) corpusType_5) (.return_ (.ref (.var (.temp 14)))) (.return_ (.ref (.var (.temp 14)))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "*")) (.let_ "operation" (.clo "BigInt::multiply" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "+")) (.let_ "operation" (.clo "BigInt::add" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "-")) (.let_ "operation" (.clo "BigInt::subtract" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "<<")) (.let_ "operation" (.clo "BigInt::leftShift" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str ">>")) (.let_ "operation" (.clo "BigInt::signedRightShift" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "&")) (.let_ "operation" (.clo "BigInt::bitwiseAND" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "^")) (.let_ "operation" (.clo "BigInt::bitwiseXOR" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "|")) (.let_ "operation" (.clo "BigInt::bitwiseOR" [])) (.seq []) false), (.call (.name "__result__") (.ref (.var (.name "operation"))) [(.ref (.var (.name "lNum"))), (.ref (.var (.name "rNum")))]), (.seq [(.if_ (.typeCheck (.ref (.var (.name "__result__"))) corpusType_4) (.return_ (.ref (.var (.name "__result__")))) (.seq []) false), (.call (.temp 15) (.clo "NormalCompletion" []) [(.ref (.var (.name "__result__")))]), (.return_ (.ref (.var (.temp 15))))])]) (.seq [(.assert (.typeCheck (.ref (.var (.name "lNum"))) corpusType_42)), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "**")) (.let_ "operation" (.clo "Number::exponentiate" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "*")) (.let_ "operation" (.clo "Number::multiply" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "/")) (.let_ "operation" (.clo "Number::divide" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "%")) (.let_ "operation" (.clo "Number::remainder" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "+")) (.let_ "operation" (.clo "Number::add" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "-")) (.let_ "operation" (.clo "Number::subtract" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "<<")) (.let_ "operation" (.clo "Number::leftShift" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str ">>")) (.let_ "operation" (.clo "Number::signedRightShift" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str ">>>")) (.let_ "operation" (.clo "Number::unsignedRightShift" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "&")) (.let_ "operation" (.clo "Number::bitwiseAND" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "^")) (.let_ "operation" (.clo "Number::bitwiseXOR" [])) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "opText"))) (.str "|")) (.let_ "operation" (.clo "Number::bitwiseOR" [])) (.seq []) false), (.call (.name "__result__") (.ref (.var (.name "operation"))) [(.ref (.var (.name "lNum"))), (.ref (.var (.name "rNum")))]), (.seq [(.if_ (.typeCheck (.ref (.var (.name "__result__"))) corpusType_4) (.return_ (.ref (.var (.name "__result__")))) (.seq []) false), (.call (.temp 16) (.clo "NormalCompletion" []) [(.ref (.var (.name "__result__")))]), (.return_ (.ref (.var (.temp 16))))])]) false), (.call (.temp 17) (.ref (.var (.name "operation"))) [(.ref (.var (.name "lNum"))), (.ref (.var (.name "rNum")))]), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_4) (.return_ (.ref (.var (.temp 17)))) (.seq []) false), (.call (.temp 18) (.clo "NormalCompletion" []) [(.ref (.var (.temp 17)))]), (.return_ (.ref (.var (.temp 18))))])
}

def corpusFunc_25 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArgumentList[0,0].ArgumentListEvaluation",
  params := [{ name := "this", ty := corpusType_43, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "ref" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "ref")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "arg" (.ref (.var (.temp 1)))), (.assign (.var (.temp 2)) (.list [(.ref (.var (.name "arg")))])), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_26 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArgumentList[1,0].ArgumentListEvaluation",
  params := [{ name := "this", ty := corpusType_45, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.let_ "list" (.list [])), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "spreadRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "spreadRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "spreadObj" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetIterator" []) [(.ref (.var (.name "spreadObj"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 2)))), (.while_ (.bool true) (.seq [(.call (.temp 3) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 3)))), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.if_ (.typeCheck (.ref (.var (.name "list"))) corpusType_4) (.return_ (.ref (.var (.name "list")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "list")))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.push (.ref (.var (.name "next"))) (.ref (.var (.name "list"))) false)]))])
}

def corpusFunc_27 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArgumentList[2,0].ArgumentListEvaluation",
  params := [{ name := "this", ty := corpusType_46, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArgumentListEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "precedingArgs" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "ref" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "ref")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "arg" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "precedingArgs"))), (.list [(.ref (.var (.name "arg")))])])]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_28 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArgumentList[3,0].ArgumentListEvaluation",
  params := [{ name := "this", ty := corpusType_47, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArgumentListEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "precedingArgs" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "spreadRef" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "spreadRef")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.call (.temp 3) (.clo "GetIterator" []) [(.ref (.var (.temp 2))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 3)))), (.while_ (.bool true) (.seq [(.call (.temp 4) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.if_ (.typeCheck (.ref (.var (.name "precedingArgs"))) corpusType_4) (.return_ (.ref (.var (.name "precedingArgs")))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.name "precedingArgs")))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.push (.ref (.var (.name "next"))) (.ref (.var (.name "precedingArgs"))) false)]))])
}

def corpusFunc_29 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Arguments[0,0].ArgumentListEvaluation",
  params := [{ name := "this", ty := corpusType_48, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.assign (.var (.temp 0)) (.list [])), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_30 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayAssignmentPattern[0,0].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_49, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "unused")]), (.call (.temp 2) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.temp 1)))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_31 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayAssignmentPattern[0,1].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_49, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "status" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool true))), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 4) (.clo "Completion" []) [(.ref (.var (.temp 3)))]), (.let_ "result" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 5) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "result")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_32 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayAssignmentPattern[0,2].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_49, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "result" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "result")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_33 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayAssignmentPattern[0,3].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_49, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "status" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool true))), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 4) (.clo "Completion" []) [(.ref (.var (.temp 3)))]), (.let_ "result" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 5) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "result")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_34 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayAssignmentPattern[1,0].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_51, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "result" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "result")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_35 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayAssignmentPattern[2,0].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_52, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "status" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.assign (.var (.name "status")) (.ref (.var (.temp 5)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool true))), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 7) (.clo "Completion" []) [(.ref (.var (.temp 6)))]), (.assign (.var (.name "status")) (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 8) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)])
}

def corpusFunc_36 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayAssignmentPattern[2,1].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_52, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "status" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.assign (.var (.name "status")) (.ref (.var (.temp 5)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool true))), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 7) (.clo "Completion" []) [(.ref (.var (.temp 6)))]), (.assign (.var (.name "status")) (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 8) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)])
}

def corpusFunc_37 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayAssignmentPattern[2,2].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_52, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "status" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.assign (.var (.name "status")) (.ref (.var (.temp 5)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool true))), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 7) (.clo "Completion" []) [(.ref (.var (.temp 6)))]), (.assign (.var (.name "status")) (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 8) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)])
}

def corpusFunc_38 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayAssignmentPattern[2,3].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_52, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "status" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.assign (.var (.name "status")) (.ref (.var (.temp 5)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool true))), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.call (.temp 7) (.clo "Completion" []) [(.ref (.var (.temp 6)))]), (.assign (.var (.name "status")) (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 8) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)])
}

def corpusFunc_39 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_53, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_40 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_53, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_41 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_53, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_42 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,1].BoundNames",
  params := [{ name := "this", ty := corpusType_53, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_43 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,1].ContainsExpression",
  params := [{ name := "this", ty := corpusType_53, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_44 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,1].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_53, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_45 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,2].BoundNames",
  params := [{ name := "this", ty := corpusType_53, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_46 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,2].ContainsExpression",
  params := [{ name := "this", ty := corpusType_53, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_47 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,2].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_53, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_48 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,3].BoundNames",
  params := [{ name := "this", ty := corpusType_53, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_49 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,3].ContainsExpression",
  params := [{ name := "this", ty := corpusType_53, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_50 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[0,3].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_53, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_51 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,0].BoundNames",
  params := [{ name := "this", ty := corpusType_57, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_52 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_57, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_53 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,1].BoundNames",
  params := [{ name := "this", ty := corpusType_57, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_54 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,1].ContainsExpression",
  params := [{ name := "this", ty := corpusType_57, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsExpression" []), (.let_ "has" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_55 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,1].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_57, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_56 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,2].BoundNames",
  params := [{ name := "this", ty := corpusType_57, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_57 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,2].ContainsExpression",
  params := [{ name := "this", ty := corpusType_57, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_58 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,2].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_57, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_59 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,3].BoundNames",
  params := [{ name := "this", ty := corpusType_57, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_60 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,3].ContainsExpression",
  params := [{ name := "this", ty := corpusType_57, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsExpression" []), (.let_ "has" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_61 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayBindingPattern[2,3].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_57, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_62 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ArrayBufferByteLength",
  params := [{ name := "arrayBuffer", ty := corpusType_58, optional := false }, { name := "order", ty := corpusType_59, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.call (.temp 0) (.clo "IsGrowableSharedArrayBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.let_ "bufferByteLengthBlock" (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferByteLengthData")))), (.call (.temp 1) (.clo "GetRawBytesFromSharedBlock" []) [(.ref (.var (.name "bufferByteLengthBlock"))), (.math { num := 0, den := 1 }), (.enum "biguint64"), (.bool true), (.ref (.var (.name "order")))]), (.let_ "rawLength" (.ref (.var (.temp 1)))), (.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.let_ "isLittleEndian" (.ref (.field (.var (.name "AR")) (.str "LittleEndian")))), (.call (.temp 2) (.clo "RawBytesToNumeric" []) [(.enum "biguint64"), (.ref (.var (.name "rawLength"))), (.ref (.var (.name "isLittleEndian")))]), (.return_ (.convert .toMath (.ref (.var (.temp 2)))))]) (.seq []) false), (.call (.temp 3) (.clo "IsDetachedBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.assert (.binary .eq (.ref (.var (.temp 3))) (.bool false))), (.return_ (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferByteLength"))))])
}

def corpusFunc_63 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ArrayBufferCopyAndDetach",
  params := [{ name := "arrayBuffer", ty := corpusType_11, optional := false }, { name := "newLength", ty := corpusType_11, optional := false }, { name := "preserveResizability", ty := corpusType_60, optional := false }],
  retTy := corpusType_30,
  body := (.seq [(.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "arrayBuffer"))), (.str "ArrayBufferData")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "newLength"))) .undef) (.seq [(.let_ "newByteLength" (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferByteLength"))))]) (.seq [(.call (.temp 4) (.clo "ToIndex" []) [(.ref (.var (.name "newLength")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "newByteLength" (.ref (.var (.temp 4))))]) false), (.call (.temp 5) (.clo "IsDetachedBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 5))) (.bool true)) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.assign (.var (.temp 8)) (.binary .eq (.ref (.var (.name "preserveResizability"))) (.enum "preserve-resizability"))), (.if_ (.ref (.var (.temp 8))) (.seq [(.call (.temp 9) (.clo "IsFixedLengthArrayBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.assign (.var (.temp 8)) (.binary .eq (.ref (.var (.temp 9))) (.bool false)))]) (.seq []) false), (.if_ (.ref (.var (.temp 8))) (.seq [(.let_ "newMaxByteLength" (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferMaxByteLength"))))]) (.seq [(.let_ "newMaxByteLength" (.enum "empty"))]) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferDetachKey"))) .undef)) (.seq [(.call (.temp 10) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 11) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.call (.temp 12) (.clo "AllocateArrayBuffer" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%ArrayBuffer%"))), (.ref (.var (.name "newByteLength"))), (.ref (.var (.name "newMaxByteLength")))]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))) false), (.let_ "newBuffer" (.ref (.var (.temp 12)))), (.let_ "copyLength" (.variadic .min [(.ref (.var (.name "newByteLength"))), (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferByteLength")))])), (.let_ "fromBlock" (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferData")))), (.let_ "toBlock" (.ref (.field (.var (.name "newBuffer")) (.str "ArrayBufferData")))), (.call (.temp 13) (.clo "CopyDataBlockBytes" []) [(.ref (.var (.name "toBlock"))), (.math { num := 0, den := 1 }), (.ref (.var (.name "fromBlock"))), (.math { num := 0, den := 1 }), (.ref (.var (.name "copyLength")))]), .nop, (.call (.temp 14) (.clo "DetachArrayBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_6)), (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value")))), (.if_ (.typeCheck (.ref (.var (.name "newBuffer"))) corpusType_4) (.return_ (.ref (.var (.name "newBuffer")))) (.seq []) false), (.call (.temp 15) (.clo "NormalCompletion" []) [(.ref (.var (.name "newBuffer")))]), (.return_ (.ref (.var (.temp 15))))])
}

def corpusFunc_64 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ArrayCreate",
  params := [{ name := "length", ty := corpusType_22, optional := false }, { name := "proto", ty := corpusType_0, optional := true }],
  retTy := corpusType_61,
  body := (.seq [(.if_ (.binary .lt (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 32, den := 1 })) (.math { num := 1, den := 1 })) (.ref (.var (.name "length")))) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.unary .not (.exists (.var (.name "proto")))) (.seq [(.assign (.var (.name "proto")) (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Array.prototype%"))))]) (.seq []) false), (.call (.temp 2) (.clo "MakeBasicObject" []) [(.list [(.str "Prototype"), (.str "Extensible")])]), (.let_ "A" (.ref (.var (.temp 2)))), (.assign (.field (.var (.name "A")) (.str "Prototype")) (.ref (.var (.name "proto")))), (.assign (.field (.var (.name "A")) (.str "DefineOwnProperty")) (.clo "Record[Array].DefineOwnProperty" [])), (.call (.temp 3) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "A"))), (.str "length"), (.record "PropertyDescriptor" [("Value", (.convert .toNumber (.ref (.var (.name "length"))))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.if_ (.typeCheck (.ref (.var (.name "A"))) corpusType_4) (.return_ (.ref (.var (.name "A")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "A")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_65 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayLiteral[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_62, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "ArrayCreate" []) [(.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "array" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "array"))) corpusType_4) (.return_ (.ref (.var (.name "array")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "array")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_66 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayLiteral[0,0].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_62, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.assert (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.if_ (.unary .not (.yet "exists((grammar-symbol |ElementList|))")) (.seq [(.return_ (.list []))]) (.seq []) false), (.expr (.yet "Return the the JSONArrayLiteralContentNodes of |ElementList|."))])
}

def corpusFunc_67 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayLiteral[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_62, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "ArrayCreate" []) [(.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "array" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "array"))) corpusType_4) (.return_ (.ref (.var (.name "array")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "array")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_68 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayLiteral[0,1].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_62, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.assert (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.if_ (.unary .not (.yet "exists((grammar-symbol |ElementList|))")) (.seq [(.return_ (.list []))]) (.seq []) false), (.expr (.yet "Return the the JSONArrayLiteralContentNodes of |ElementList|."))])
}

def corpusFunc_69 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayLiteral[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_64, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "ArrayCreate" []) [(.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "array" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "array"))) corpusType_4) (.return_ (.ref (.var (.name "array")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "array")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_70 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayLiteral[1,0].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_64, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.assert (.unary .not (.yet "exists((grammar-symbol |Elision|))"))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.seq [(.return_ (.list []))]) (.seq []) false), (.expr (.yet "Return the the JSONArrayLiteralContentNodes of |ElementList|."))])
}

def corpusFunc_71 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayLiteral[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_65, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "ArrayCreate" []) [(.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "array" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "nextIndex" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "array"))) corpusType_4) (.return_ (.ref (.var (.name "array")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "array")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_72 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayLiteral[2,0].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_65, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.assert (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.seq [(.return_ (.list []))]) (.seq []) false), (.expr (.yet "Return the the JSONArrayLiteralContentNodes of |ElementList|."))])
}

def corpusFunc_73 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayLiteral[2,1].Evaluation",
  params := [{ name := "this", ty := corpusType_65, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "ArrayCreate" []) [(.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "array" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "nextIndex" (.ref (.var (.temp 1)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.ref (.var (.name "nextIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "array"))) corpusType_4) (.return_ (.ref (.var (.name "array")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "array")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_74 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrayLiteral[2,1].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_65, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.assert (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.seq [(.return_ (.list []))]) (.seq []) false), (.expr (.yet "Return the the JSONArrayLiteralContentNodes of |ElementList|."))])
}

def corpusFunc_75 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ArraySetLength",
  params := [{ name := "A", ty := corpusType_66, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Value")))) (.seq [(.call (.temp 0) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "A"))), (.str "length"), (.ref (.var (.name "Desc")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.let_ "newLenDesc" (.copy (.ref (.var (.name "Desc"))))), (.call (.temp 1) (.clo "ToUint32" []) [(.ref (.field (.var (.name "Desc")) (.str "Value")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "newLen" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ToNumber" []) [(.ref (.field (.var (.name "Desc")) (.str "Value")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "numberLen" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "SameValueZero" []) [(.ref (.var (.name "newLen"))), (.ref (.var (.name "numberLen")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool false)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.assign (.field (.var (.name "newLenDesc")) (.str "Value")) (.ref (.var (.name "newLen")))), (.call (.temp 6) (.clo "OrdinaryGetOwnProperty" []) [(.ref (.var (.name "A"))), (.str "length")]), (.let_ "oldLenDesc" (.ref (.var (.temp 6)))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "oldLenDesc"))) .undef))), (.call (.temp 7) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "oldLenDesc")))]), (.assert (.binary .eq (.ref (.var (.temp 7))) (.bool true))), (.assert (.binary .eq (.ref (.field (.var (.name "oldLenDesc")) (.str "Configurable"))) (.bool false))), (.let_ "oldLen" (.ref (.field (.var (.name "oldLenDesc")) (.str "Value")))), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "newLen"))) (.ref (.var (.name "oldLen"))))) (.seq [(.call (.temp 8) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "A"))), (.str "length"), (.ref (.var (.name "newLenDesc")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_6)), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "oldLenDesc")) (.str "Writable"))) (.bool false)) (.seq [(.call (.temp 9) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.if_ (.binary .or (.unary .not (.exists (.field (.var (.name "newLenDesc")) (.str "Writable")))) (.binary .eq (.ref (.field (.var (.name "newLenDesc")) (.str "Writable"))) (.bool true))) (.seq [(.let_ "newWritable" (.bool true))]) (.seq [.nop, (.let_ "newWritable" (.bool false)), (.assign (.field (.var (.name "newLenDesc")) (.str "Writable")) (.bool true))]) false), (.call (.temp 10) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "A"))), (.str "length"), (.ref (.var (.name "newLenDesc")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_6)), (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))), (.let_ "succeeded" (.ref (.var (.temp 10)))), (.if_ (.binary .eq (.ref (.var (.name "succeeded"))) (.bool false)) (.seq [(.call (.temp 11) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.assign (.var (.temp 13)) (.keys (.ref (.field (.var (.name "A")) (.str "__MAP__"))) true)), (.assign (.var (.temp 12)) (.sizeOf (.ref (.var (.temp 13))))), (.while_ (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.temp 12)))) (.seq [(.assign (.var (.temp 12)) (.binary .sub (.ref (.var (.temp 12))) (.math { num := 1, den := 1 }))), (.let_ "P" (.ref (.field (.var (.temp 13)) (.ref (.var (.temp 12)))))), (.call (.temp 14) (.clo "__IS_ARRAY_INDEX__" []) [(.ref (.var (.name "P")))]), (.call (.temp 15) (.clo "ToUint32" []) [(.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_6)), (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))), (.if_ (.binary .and (.ref (.var (.temp 14))) (.unary .not (.binary .lt (.ref (.var (.temp 15))) (.ref (.var (.name "newLen")))))) (.seq [(.call (.temp 16) (.ref (.field (.var (.name "A")) (.str "Delete"))) [(.ref (.var (.name "A"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 16))) corpusType_6)), (.assign (.var (.temp 16)) (.ref (.field (.var (.temp 16)) (.str "Value")))), (.let_ "deleteSucceeded" (.ref (.var (.temp 16)))), (.if_ (.binary .eq (.ref (.var (.name "deleteSucceeded"))) (.bool false)) (.seq [(.call (.temp 17) (.clo "ToUint32" []) [(.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_6)), (.assign (.var (.temp 17)) (.ref (.field (.var (.temp 17)) (.str "Value")))), (.assign (.field (.var (.name "newLenDesc")) (.str "Value")) (.binary .add (.ref (.var (.temp 17))) (.number (1.0 : Float)))), (.if_ (.binary .eq (.ref (.var (.name "newWritable"))) (.bool false)) (.seq [(.assign (.field (.var (.name "newLenDesc")) (.str "Writable")) (.bool false))]) (.seq []) false), (.call (.temp 18) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "A"))), (.str "length"), (.ref (.var (.name "newLenDesc")))]), (.assert (.typeCheck (.ref (.var (.temp 18))) corpusType_6)), (.assign (.var (.temp 18)) (.ref (.field (.var (.temp 18)) (.str "Value")))), (.call (.temp 19) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 19))))]) (.seq []) false)]) (.seq []) false)])), (.if_ (.binary .eq (.ref (.var (.name "newWritable"))) (.bool false)) (.seq [(.call (.temp 20) (.clo "OrdinaryDefineOwnProperty" []) [(.ref (.var (.name "A"))), (.str "length"), (.record "PropertyDescriptor" [("Writable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 20))) corpusType_6)), (.assign (.var (.temp 20)) (.ref (.field (.var (.temp 20)) (.str "Value")))), (.assign (.var (.name "succeeded")) (.ref (.var (.temp 20)))), (.assert (.binary .eq (.ref (.var (.name "succeeded"))) (.bool true)))]) (.seq []) false), (.call (.temp 21) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 21))))])
}

def corpusFunc_76 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ArraySpeciesCreate",
  params := [{ name := "originalArray", ty := corpusType_0, optional := false }, { name := "length", ty := corpusType_22, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.call (.temp 0) (.clo "IsArray" []) [(.ref (.var (.name "originalArray")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "isArray" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "isArray"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "ArrayCreate" []) [(.ref (.var (.name "length")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)]) (.seq []) false), (.call (.temp 2) (.clo "Get" []) [(.ref (.var (.name "originalArray"))), (.str "constructor")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "C" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "IsConstructor" []) [(.ref (.var (.name "C")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.let_ "thisRealm" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), (.call (.temp 4) (.clo "GetFunctionRealm" []) [(.ref (.var (.name "C")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "realmC" (.ref (.var (.temp 4)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "thisRealm"))) (.ref (.var (.name "realmC"))))) (.seq [(.call (.temp 5) (.clo "SameValue" []) [(.ref (.var (.name "C"))), (.ref (.field (.field (.var (.name "realmC")) (.str "Intrinsics")) (.str "%Array%")))]), (.if_ (.binary .eq (.ref (.var (.temp 5))) (.bool true)) (.seq [(.assign (.var (.name "C")) .undef)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "C"))) corpusType_0) (.seq [(.call (.temp 6) (.clo "Get" []) [(.ref (.var (.name "C"))), (.ref (.field (.var (.global "SYMBOL")) (.str "species")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.assign (.var (.name "C")) (.ref (.var (.temp 6)))), (.if_ (.binary .eq (.ref (.var (.name "C"))) .null) (.seq [(.assign (.var (.name "C")) .undef)]) (.seq []) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "C"))) .undef) (.seq [(.call (.temp 7) (.clo "ArrayCreate" []) [(.ref (.var (.name "length")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)]) (.seq []) false), (.call (.temp 8) (.clo "IsConstructor" []) [(.ref (.var (.name "C")))]), (.if_ (.binary .eq (.ref (.var (.temp 8))) (.bool false)) (.seq [(.call (.temp 9) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 10) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.call (.temp 11) (.clo "Construct" []) [(.ref (.var (.name "C"))), (.list [(.convert .toNumber (.ref (.var (.name "length"))))])]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.return_ (.ref (.var (.temp 11)))) false)])
}

def corpusFunc_77 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowFunction[0,0].Contains",
  params := [{ name := "this", ty := corpusType_70, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.unary .not (.binary .or (.binary .or (.binary .or (.binary .or (.binary .eq (.ref (.var (.name "symbol"))) (.grammarSymbol "NewTarget" [])) (.binary .eq (.ref (.var (.name "symbol"))) (.grammarSymbol "SuperProperty" []))) (.binary .eq (.ref (.var (.name "symbol"))) (.grammarSymbol "SuperCall" []))) (.binary .eq (.ref (.var (.name "symbol"))) (.str "super"))) (.binary .eq (.ref (.var (.name "symbol"))) (.str "this")))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Contains" [(.ref (.var (.name "symbol")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Contains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_78 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowFunction[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_70, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateArrowFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_79 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowFunction[0,0].HasName",
  params := [{ name := "this", ty := corpusType_70, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_80 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowFunction[0,0].InstantiateArrowFunctionExpression",
  params := [{ name := "this", ty := corpusType_70, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "name")))) (.seq [(.assign (.var (.name "name")) (.str ""))]) (.seq []) false), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_81 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowFunction[0,0].NamedEvaluation",
  params := [{ name := "this", ty := corpusType_70, optional := false }, { name := "name", ty := corpusType_72, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateArrowFunctionExpression" [(.ref (.var (.name "name")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_82 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowParameters[0,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_75, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_83 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowParameters[0,0].ExpectedArgumentCount",
  params := [{ name := "this", ty := corpusType_75, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.return_ (.math { num := 1, den := 1 }))])
}

def corpusFunc_84 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowParameters[0,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_75, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_85 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowParameters[0,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_75, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.let_ "v" .undef), (.assert (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false))), (.call (.temp 0) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "next"))) (.enum "done"))) (.seq [(.assign (.var (.name "v")) (.ref (.var (.name "next"))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "v"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_86 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowParameters[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_76, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.let_ "formals" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ArrowFormalParameters" []))), (.sdoCall (.temp 0) (.ref (.var (.name "formals"))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_87 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowParameters[1,0].Contains",
  params := [{ name := "this", ty := corpusType_76, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "formals" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ArrowFormalParameters" []))), (.sdoCall (.temp 0) (.ref (.var (.name "formals"))) "Contains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_88 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowParameters[1,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_76, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "formals" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ArrowFormalParameters" []))), (.sdoCall (.temp 0) (.ref (.var (.name "formals"))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_89 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowParameters[1,0].ExpectedArgumentCount",
  params := [{ name := "this", ty := corpusType_76, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.let_ "formals" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ArrowFormalParameters" []))), (.sdoCall (.temp 0) (.ref (.var (.name "formals"))) "ExpectedArgumentCount" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_90 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowParameters[1,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_76, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "formals" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ArrowFormalParameters" []))), (.sdoCall (.temp 0) (.ref (.var (.name "formals"))) "IsSimpleParameterList" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_91 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ArrowParameters[1,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_76, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.let_ "formals" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "ArrowFormalParameters" []))), (.sdoCall (.temp 0) (.ref (.var (.name "formals"))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_92 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Assertion[0,0].CompileAssertion",
  params := [{ name := "this", ty := corpusType_77, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _rer_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _Input_ be _x_.[[Input]].\n  1. Let _e_ be _x_.[[EndIndex]].\n  1. If _e_ = 0, or if _rer_.[[Multiline]] is *true* and the character _Input_[_e_ - 1] is matched by |LineTerminator|, then\n    1. Return _c_(_x_).\n  1. Return ~failure~."))])
}

def corpusFunc_93 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Assertion[1,0].CompileAssertion",
  params := [{ name := "this", ty := corpusType_78, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _rer_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _Input_ be _x_.[[Input]].\n  1. Let _e_ be _x_.[[EndIndex]].\n  1. Let _InputLength_ be the number of elements in _Input_.\n  1. If _e_ = _InputLength_, or if _rer_.[[Multiline]] is *true* and the character _Input_[_e_] is matched by |LineTerminator|, then\n    1. Return _c_(_x_).\n  1. Return ~failure~."))])
}

def corpusFunc_94 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Assertion[2,0].CompileAssertion",
  params := [{ name := "this", ty := corpusType_79, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _rer_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _Input_ be _x_.[[Input]].\n  1. Let _e_ be _x_.[[EndIndex]].\n  1. Let _a_ be IsWordChar(_rer_, _Input_, _e_ - 1).\n  1. Let _b_ be IsWordChar(_rer_, _Input_, _e_).\n  1. If _a_ is *true* and _b_ is *false* or _a_ is *false* and _b_ is *true*, return _c_(_x_).\n  1. Return ~failure~."))])
}

def corpusFunc_95 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Assertion[3,0].CompileAssertion",
  params := [{ name := "this", ty := corpusType_80, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _rer_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _Input_ be _x_.[[Input]].\n  1. Let _e_ be _x_.[[EndIndex]].\n  1. Let _a_ be IsWordChar(_rer_, _Input_, _e_ - 1).\n  1. Let _b_ be IsWordChar(_rer_, _Input_, _e_).\n  1. If _a_ is *true* and _b_ is *true* or _a_ is *false* and _b_ is *false*, return _c_(_x_).\n  1. Return ~failure~."))])
}

def corpusFunc_96 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Assertion[4,0].CompileAssertion",
  params := [{ name := "this", ty := corpusType_81, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.enum "forward")]), (.let_ "m" (.ref (.var (.temp 0)))), (.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _m_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _d_ be a new MatcherContinuation with parameters (_y_) that captures nothing and performs the following steps when called:\n    1. Assert: _y_ is a Match State.\n    1. Return _y_.\n  1. Let _r_ be _m_(_x_, _d_).\n  1. If _r_ is ~failure~, return ~failure~.\n  1. Assert: _r_ is a Match State.\n  1. Let _cap_ be _r_.[[Captures]].\n  1. Let _Input_ be _x_.[[Input]].\n  1. Let _xe_ be _x_.[[EndIndex]].\n  1. Let _z_ be the MatchState { [[Input]]: _Input_, [[EndIndex]]: _xe_, [[Captures]]: _cap_ }.\n  1. Return _c_(_z_)."))])
}

def corpusFunc_97 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Assertion[5,0].CompileAssertion",
  params := [{ name := "this", ty := corpusType_82, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.enum "forward")]), (.let_ "m" (.ref (.var (.temp 0)))), (.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _m_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _d_ be a new MatcherContinuation with parameters (_y_) that captures nothing and performs the following steps when called:\n    1. Assert: _y_ is a Match State.\n    1. Return _y_.\n  1. Let _r_ be _m_(_x_, _d_).\n  1. If _r_ is not ~failure~, return ~failure~.\n  1. Return _c_(_x_)."))])
}

def corpusFunc_98 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Assertion[6,0].CompileAssertion",
  params := [{ name := "this", ty := corpusType_83, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.enum "backward")]), (.let_ "m" (.ref (.var (.temp 0)))), (.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _m_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _d_ be a new MatcherContinuation with parameters (_y_) that captures nothing and performs the following steps when called:\n    1. Assert: _y_ is a Match State.\n    1. Return _y_.\n  1. Let _r_ be _m_(_x_, _d_).\n  1. If _r_ is ~failure~, return ~failure~.\n  1. Assert: _r_ is a Match State.\n  1. Let _cap_ be _r_.[[Captures]].\n  1. Let _Input_ be _x_.[[Input]].\n  1. Let _xe_ be _x_.[[EndIndex]].\n  1. Let _z_ be the MatchState { [[Input]]: _Input_, [[EndIndex]]: _xe_, [[Captures]]: _cap_ }.\n  1. Return _c_(_z_)."))])
}

def corpusFunc_99 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Assertion[7,0].CompileAssertion",
  params := [{ name := "this", ty := corpusType_84, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.enum "backward")]), (.let_ "m" (.ref (.var (.temp 0)))), (.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _m_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _d_ be a new MatcherContinuation with parameters (_y_) that captures nothing and performs the following steps when called:\n    1. Assert: _y_ is a Match State.\n    1. Return _y_.\n  1. Let _r_ be _m_(_x_, _d_).\n  1. If _r_ is not ~failure~, return ~failure~.\n  1. Return _c_(_x_)."))])
}

end EsmetaIR
