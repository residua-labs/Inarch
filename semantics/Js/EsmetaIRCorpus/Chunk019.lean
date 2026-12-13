import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_1900 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InitializeTypedArrayFromList",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "values", ty := corpusType_117, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "len" (.sizeOf (.ref (.var (.name "values"))))), (.call (.temp 0) (.clo "AllocateTypedArrayBuffer" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "len")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "k" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "k"))) (.ref (.var (.name "len")))) (.seq [(.call (.temp 1) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "k"))))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "Pk" (.ref (.var (.temp 1)))), (.let_ "kValue" (.ref (.field (.var (.name "values")) (.math { num := 0, den := 1 })))), (.pop (.temp 2) (.ref (.var (.name "values"))) true), (.call (.temp 3) (.clo "Set" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "Pk"))), (.ref (.var (.name "kValue"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 })))])), (.assert (.yet "_values_ is now an empty List")), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1901 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InitializeTypedArrayFromTypedArray",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "srcArray", ty := corpusType_33, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "srcData" (.ref (.field (.var (.name "srcArray")) (.str "ViewedArrayBuffer")))), (.call (.temp 0) (.clo "TypedArrayElementType" []) [(.ref (.var (.name "O")))]), (.let_ "elementType" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "O")))]), (.let_ "elementSize" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "TypedArrayElementType" []) [(.ref (.var (.name "srcArray")))]), (.let_ "srcType" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "srcArray")))]), (.let_ "srcElementSize" (.ref (.var (.temp 3)))), (.let_ "srcByteOffset" (.ref (.field (.var (.name "srcArray")) (.str "ByteOffset")))), (.call (.temp 4) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "srcArray"))), (.enum "seq-cst")]), (.let_ "srcRecord" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "srcRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 5))) (.bool true)) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.clo "TypedArrayLength" []) [(.ref (.var (.name "srcRecord")))]), (.let_ "elementLength" (.ref (.var (.temp 8)))), (.let_ "byteLength" (.binary .mul (.ref (.var (.name "elementSize"))) (.ref (.var (.name "elementLength"))))), (.if_ (.binary .eq (.ref (.var (.name "elementType"))) (.ref (.var (.name "srcType")))) (.seq [(.call (.temp 9) (.clo "CloneArrayBuffer" []) [(.ref (.var (.name "srcData"))), (.ref (.var (.name "srcByteOffset"))), (.ref (.var (.name "byteLength")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "data" (.ref (.var (.temp 9))))]) (.seq [(.call (.temp 10) (.clo "AllocateArrayBuffer" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%ArrayBuffer%"))), (.ref (.var (.name "byteLength")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.let_ "data" (.ref (.var (.temp 10)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "srcArray")) (.str "ContentType"))) (.ref (.field (.var (.name "O")) (.str "ContentType"))))) (.seq [(.call (.temp 11) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 12) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 11)))]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.let_ "srcByteIndex" (.ref (.var (.name "srcByteOffset")))), (.let_ "targetByteIndex" (.math { num := 0, den := 1 })), (.let_ "count" (.ref (.var (.name "elementLength")))), (.while_ (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "count")))) (.seq [(.call (.temp 13) (.clo "GetValueFromBuffer" []) [(.ref (.var (.name "srcData"))), (.ref (.var (.name "srcByteIndex"))), (.ref (.var (.name "srcType"))), (.bool true), (.enum "unordered")]), (.let_ "value" (.ref (.var (.temp 13)))), (.call (.temp 14) (.clo "SetValueInBuffer" []) [(.ref (.var (.name "data"))), (.ref (.var (.name "targetByteIndex"))), (.ref (.var (.name "elementType"))), (.ref (.var (.name "value"))), (.bool true), (.enum "unordered")]), (.assign (.var (.name "srcByteIndex")) (.binary .add (.ref (.var (.name "srcByteIndex"))) (.ref (.var (.name "srcElementSize"))))), (.assign (.var (.name "targetByteIndex")) (.binary .add (.ref (.var (.name "targetByteIndex"))) (.ref (.var (.name "elementSize"))))), (.assign (.var (.name "count")) (.binary .sub (.ref (.var (.name "count"))) (.math { num := 1, den := 1 })))]))]) false), (.assign (.field (.var (.name "O")) (.str "ViewedArrayBuffer")) (.ref (.var (.name "data")))), (.assign (.field (.var (.name "O")) (.str "ByteLength")) (.ref (.var (.name "byteLength")))), (.assign (.field (.var (.name "O")) (.str "ByteOffset")) (.math { num := 0, den := 1 })), (.assign (.field (.var (.name "O")) (.str "ArrayLength")) (.ref (.var (.name "elementLength")))), (.call (.temp 15) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 15))))])
}

def corpusFunc_1902 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Initializer[0,0].EvaluateBody",
  params := [{ name := "this", ty := corpusType_560, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.assert (.binary .eq (.sizeOf (.ref (.var (.name "argumentsList")))) (.math { num := 0, den := 1 }))), (.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "functionObject")) (.str "ClassFieldInitializerName"))) (.enum "empty")))), (.call (.temp 0) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.sdoCall (.temp 1) (.ref (.var (.name "this"))) "NamedEvaluation" [(.ref (.field (.var (.name "functionObject")) (.str "ClassFieldInitializerName")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 1))))]) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rhs" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rhs")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 3))))]) false), (.call (.temp 4) (.clo "ReturnCompletion" []) [(.ref (.var (.name "value")))]), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_1903 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InnerModuleEvaluation",
  params := [{ name := "module", ty := corpusType_327, optional := false }, { name := "stack", ty := corpusType_468, optional := false }, { name := "index", ty := corpusType_22, optional := false }],
  retTy := corpusType_424,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "module"))) corpusType_142)) (.seq [(.call (.temp 0) (.clo "EvaluateModuleSync" []) [(.ref (.var (.name "module")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "index"))) corpusType_4) (.return_ (.ref (.var (.name "index")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "index")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating-async")) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated"))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "module")) (.str "EvaluationError"))) (.enum "empty")) (.seq [(.if_ (.typeCheck (.ref (.var (.name "index"))) corpusType_4) (.return_ (.ref (.var (.name "index")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "index")))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating")) (.seq [(.if_ (.typeCheck (.ref (.var (.name "index"))) corpusType_4) (.return_ (.ref (.var (.name "index")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "index")))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "linked"))), (.assign (.field (.var (.name "module")) (.str "Status")) (.enum "evaluating")), (.let_ "moduleIndex" (.ref (.var (.name "index")))), (.assign (.field (.var (.name "module")) (.str "DFSAncestorIndex")) (.ref (.var (.name "index")))), (.assign (.field (.var (.name "module")) (.str "PendingAsyncDependencies")) (.math { num := 0, den := 1 })), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))), (.push (.ref (.var (.name "module"))) (.ref (.var (.name "stack"))) false), (.assign (.var (.temp 6)) (.ref (.field (.var (.name "module")) (.str "RequestedModules")))), (.assign (.var (.temp 5)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 5))) (.sizeOf (.ref (.var (.temp 6))))) (.seq [(.let_ "request" (.ref (.field (.var (.temp 6)) (.ref (.var (.temp 5)))))), (.if_ (.typeCheck (.ref (.var (.name "request"))) corpusType_421) (.seq [(.call (.temp 7) (.clo "GetImportedModule" []) [(.ref (.var (.name "module"))), (.ref (.var (.name "request")))]), (.let_ "requiredModule" (.ref (.var (.temp 7)))), (.call (.temp 8) (.clo "InnerModuleEvaluation" []) [(.ref (.var (.name "requiredModule"))), (.ref (.var (.name "stack"))), (.ref (.var (.name "index")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.assign (.var (.name "index")) (.ref (.var (.temp 8)))), (.if_ (.typeCheck (.ref (.var (.name "requiredModule"))) corpusType_142) (.seq [(.assert (.binary .or (.binary .or (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "evaluating")) (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "evaluating-async"))) (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "evaluated")))), (.assert (.yet "_requiredModule_.[[Status]] is ~evaluating~ if and only if _stack_ contains _requiredModule_")), (.if_ (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "evaluating")) (.seq [(.assign (.field (.var (.name "module")) (.str "DFSAncestorIndex")) (.variadic .min [(.ref (.field (.var (.name "module")) (.str "DFSAncestorIndex"))), (.ref (.field (.var (.name "requiredModule")) (.str "DFSAncestorIndex")))]))]) (.seq [(.assign (.var (.name "requiredModule")) (.ref (.field (.var (.name "requiredModule")) (.str "CycleRoot")))), (.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "evaluating-async")) (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "evaluated")))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "EvaluationError"))) (.enum "empty"))) (.seq [(.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.return_ (.ref (.var (.temp 9)))) false)]) (.seq []) false)]) false), (.if_ (.typeCheck (.ref (.field (.var (.name "requiredModule")) (.str "AsyncEvaluationOrder"))) corpusType_23) (.seq [(.assign (.field (.var (.name "module")) (.str "PendingAsyncDependencies")) (.binary .add (.ref (.field (.var (.name "module")) (.str "PendingAsyncDependencies"))) (.math { num := 1, den := 1 }))), (.push (.ref (.var (.name "module"))) (.ref (.field (.var (.name "requiredModule")) (.str "AsyncParentModules"))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 5)) (.binary .add (.ref (.var (.temp 5))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .or (.binary .lt (.math { num := 0, den := 1 }) (.ref (.field (.var (.name "module")) (.str "PendingAsyncDependencies")))) (.binary .eq (.ref (.field (.var (.name "module")) (.str "HasTLA"))) (.bool true))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "AsyncEvaluationOrder"))) (.enum "unset"))), (.call (.temp 10) (.clo "IncrementModuleAsyncEvaluationCount" []) []), (.assign (.field (.var (.name "module")) (.str "AsyncEvaluationOrder")) (.ref (.var (.temp 10)))), (.if_ (.binary .equal (.ref (.field (.var (.name "module")) (.str "PendingAsyncDependencies"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 11) (.clo "ExecuteAsyncModule" []) [(.ref (.var (.name "module")))])]) (.seq []) false)]) (.seq [(.call (.temp 12) (.ref (.field (.var (.name "module")) (.str "ExecuteModule"))) [(.ref (.var (.name "module")))]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))) false)]) false), (.assert (.yet "_module_ occurs exactly once in _stack_")), (.assert (.unary .not (.binary .lt (.ref (.var (.name "moduleIndex"))) (.ref (.field (.var (.name "module")) (.str "DFSAncestorIndex")))))), (.if_ (.binary .equal (.ref (.field (.var (.name "module")) (.str "DFSAncestorIndex"))) (.ref (.var (.name "moduleIndex")))) (.seq [(.let_ "done" (.bool false)), (.while_ (.binary .eq (.ref (.var (.name "done"))) (.bool false)) (.seq [(.assign (.var (.temp 13)) (.ref (.var (.name "stack")))), (.let_ "requiredModule" (.ref (.field (.var (.temp 13)) (.binary .sub (.sizeOf (.ref (.var (.temp 13)))) (.math { num := 1, den := 1 }))))), (.pop (.temp 14) (.ref (.var (.name "stack"))) false), (.assert (.typeCheck (.ref (.var (.name "requiredModule"))) corpusType_142)), (.assert (.binary .or (.typeCheck (.ref (.field (.var (.name "requiredModule")) (.str "AsyncEvaluationOrder"))) corpusType_23) (.typeCheck (.ref (.field (.var (.name "requiredModule")) (.str "AsyncEvaluationOrder"))) corpusType_561))), (.if_ (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "AsyncEvaluationOrder"))) (.enum "unset")) (.seq [(.assign (.field (.var (.name "requiredModule")) (.str "Status")) (.enum "evaluated"))]) (.seq [(.assign (.field (.var (.name "requiredModule")) (.str "Status")) (.enum "evaluating-async"))]) false), (.if_ (.binary .eq (.ref (.var (.name "requiredModule"))) (.ref (.var (.name "module")))) (.seq [(.assign (.var (.name "done")) (.bool true))]) (.seq []) false), (.assign (.field (.var (.name "requiredModule")) (.str "CycleRoot")) (.ref (.var (.name "module"))))]))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "index"))) corpusType_4) (.return_ (.ref (.var (.name "index")))) (.seq []) false), (.call (.temp 15) (.clo "NormalCompletion" []) [(.ref (.var (.name "index")))]), (.return_ (.ref (.var (.temp 15))))])
}

def corpusFunc_1904 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InnerModuleLinking",
  params := [{ name := "module", ty := corpusType_327, optional := false }, { name := "stack", ty := corpusType_468, optional := false }, { name := "index", ty := corpusType_22, optional := false }],
  retTy := corpusType_424,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "module"))) corpusType_142)) (.seq [(.call (.temp 0) (.ref (.field (.var (.name "module")) (.str "Link"))) [(.ref (.var (.name "module")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "index"))) corpusType_4) (.return_ (.ref (.var (.name "index")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "index")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .or (.binary .or (.binary .or (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "linking")) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "linked"))) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating-async"))) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated"))) (.seq [(.if_ (.typeCheck (.ref (.var (.name "index"))) corpusType_4) (.return_ (.ref (.var (.name "index")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "index")))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "unlinked"))), (.assign (.field (.var (.name "module")) (.str "Status")) (.enum "linking")), (.let_ "moduleIndex" (.ref (.var (.name "index")))), (.assign (.field (.var (.name "module")) (.str "DFSAncestorIndex")) (.ref (.var (.name "index")))), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))), (.push (.ref (.var (.name "module"))) (.ref (.var (.name "stack"))) false), (.assign (.var (.temp 4)) (.ref (.field (.var (.name "module")) (.str "RequestedModules")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "request" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.typeCheck (.ref (.var (.name "request"))) corpusType_421) (.seq [(.call (.temp 5) (.clo "GetImportedModule" []) [(.ref (.var (.name "module"))), (.ref (.var (.name "request")))]), (.let_ "requiredModule" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "InnerModuleLinking" []) [(.ref (.var (.name "requiredModule"))), (.ref (.var (.name "stack"))), (.ref (.var (.name "index")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.assign (.var (.name "index")) (.ref (.var (.temp 6)))), (.if_ (.typeCheck (.ref (.var (.name "requiredModule"))) corpusType_142) (.seq [(.assert (.binary .or (.binary .or (.binary .or (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "linking")) (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "linked"))) (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "evaluating-async"))) (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "evaluated")))), (.assert (.yet "_requiredModule_.[[Status]] is ~linking~ if and only if _stack_ contains _requiredModule_")), (.if_ (.binary .eq (.ref (.field (.var (.name "requiredModule")) (.str "Status"))) (.enum "linking")) (.seq [(.assign (.field (.var (.name "module")) (.str "DFSAncestorIndex")) (.variadic .min [(.ref (.field (.var (.name "module")) (.str "DFSAncestorIndex"))), (.ref (.field (.var (.name "requiredModule")) (.str "DFSAncestorIndex")))]))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.call (.temp 7) (.ref (.field (.var (.name "module")) (.str "InitializeEnvironment"))) [(.ref (.var (.name "module")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.assert (.yet "_module_ occurs exactly once in _stack_")), (.assert (.unary .not (.binary .lt (.ref (.var (.name "moduleIndex"))) (.ref (.field (.var (.name "module")) (.str "DFSAncestorIndex")))))), (.if_ (.binary .equal (.ref (.field (.var (.name "module")) (.str "DFSAncestorIndex"))) (.ref (.var (.name "moduleIndex")))) (.seq [(.let_ "done" (.bool false)), (.while_ (.binary .eq (.ref (.var (.name "done"))) (.bool false)) (.seq [(.assign (.var (.temp 8)) (.ref (.var (.name "stack")))), (.let_ "requiredModule" (.ref (.field (.var (.temp 8)) (.binary .sub (.sizeOf (.ref (.var (.temp 8)))) (.math { num := 1, den := 1 }))))), (.pop (.temp 9) (.ref (.var (.name "stack"))) false), (.assert (.typeCheck (.ref (.var (.name "requiredModule"))) corpusType_142)), (.assign (.field (.var (.name "requiredModule")) (.str "Status")) (.enum "linked")), (.if_ (.binary .eq (.ref (.var (.name "requiredModule"))) (.ref (.var (.name "module")))) (.seq [(.assign (.var (.name "done")) (.bool true))]) (.seq []) false)]))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "index"))) corpusType_4) (.return_ (.ref (.var (.name "index")))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.name "index")))]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_1905 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InnerModuleLoading",
  params := [{ name := "state", ty := corpusType_310, optional := false }, { name := "module", ty := corpusType_327, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "state")) (.str "IsLoading"))) (.bool true))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "module"))) corpusType_142) (.binary .and (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "new")) (.unary .not (.contains (.ref (.field (.var (.name "state")) (.str "Visited"))) (.ref (.var (.name "module"))))))) (.seq [(.push (.ref (.var (.name "module"))) (.ref (.field (.var (.name "state")) (.str "Visited"))) false), (.let_ "requestedModulesCount" (.sizeOf (.ref (.field (.var (.name "module")) (.str "RequestedModules"))))), (.assign (.field (.var (.name "state")) (.str "PendingModulesCount")) (.binary .add (.ref (.field (.var (.name "state")) (.str "PendingModulesCount"))) (.ref (.var (.name "requestedModulesCount"))))), (.assign (.var (.temp 1)) (.ref (.field (.var (.name "module")) (.str "RequestedModules")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "request" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "request"))) corpusType_421) (.seq [(.call (.temp 2) (.clo "AllImportAttributesSupported" []) [(.ref (.field (.var (.name "request")) (.str "Attributes")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool false)) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.let_ "error" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "ContinueModuleLoading" []) [(.ref (.var (.name "state"))), (.ref (.var (.name "error")))])]) (.seq [(.assign (.var (.temp 6)) (.ref (.field (.var (.name "module")) (.str "LoadedModules")))), (.assign (.var (.temp 7)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 8)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 8)))) (.binary .lt (.ref (.var (.temp 7))) (.sizeOf (.ref (.var (.temp 6)))))) (.seq [(.let_ "record" (.ref (.field (.var (.temp 6)) (.ref (.var (.temp 7)))))), (.call (.temp 9) (.clo "ModuleRequestsEqual" []) [(.ref (.var (.name "record"))), (.ref (.var (.name "request")))]), (.assign (.var (.temp 8)) (.binary .and (.typeCheck (.ref (.var (.name "record"))) corpusType_423) (.binary .eq (.ref (.var (.temp 9))) (.bool true)))), (.assign (.var (.temp 7)) (.binary .add (.ref (.var (.temp 7))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 8))) (.seq [(.call (.temp 10) (.clo "InnerModuleLoading" []) [(.ref (.var (.name "state"))), (.ref (.field (.var (.name "record")) (.str "Module")))])]) (.seq [(.call (.temp 11) (.clo "HostLoadImportedModule" []) [(.ref (.var (.name "module"))), (.ref (.var (.name "request"))), (.ref (.field (.var (.name "state")) (.str "HostDefined"))), (.ref (.var (.name "state")))]), .nop]) false)]) false), (.if_ (.binary .eq (.ref (.field (.var (.name "state")) (.str "IsLoading"))) (.bool false)) (.seq [(.return_ (.enum "unused"))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.assert (.unary .not (.binary .lt (.ref (.field (.var (.name "state")) (.str "PendingModulesCount"))) (.math { num := 1, den := 1 })))), (.assign (.field (.var (.name "state")) (.str "PendingModulesCount")) (.binary .sub (.ref (.field (.var (.name "state")) (.str "PendingModulesCount"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .equal (.ref (.field (.var (.name "state")) (.str "PendingModulesCount"))) (.math { num := 0, den := 1 })) (.seq [(.assign (.field (.var (.name "state")) (.str "IsLoading")) (.bool false)), (.assign (.var (.temp 13)) (.ref (.field (.var (.name "state")) (.str "Visited")))), (.assign (.var (.temp 12)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 12))) (.sizeOf (.ref (.var (.temp 13))))) (.seq [(.let_ "loaded" (.ref (.field (.var (.temp 13)) (.ref (.var (.temp 12)))))), (.if_ (.typeCheck (.ref (.var (.name "loaded"))) corpusType_142) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "loaded")) (.str "Status"))) (.enum "new")) (.seq [(.assign (.field (.var (.name "loaded")) (.str "Status")) (.enum "unlinked"))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 12)) (.binary .add (.ref (.var (.temp 12))) (.math { num := 1, den := 1 })))])), (.call (.temp 14) (.clo "Call" []) [(.ref (.field (.field (.var (.name "state")) (.str "PromiseCapability")) (.str "Resolve"))), .undef, (.list [.undef])]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_6)), (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value"))))]) (.seq []) false), (.return_ (.enum "unused"))])
}

def corpusFunc_1906 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InstallErrorCause",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "options", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.assign (.var (.temp 0)) (.typeCheck (.ref (.var (.name "options"))) corpusType_0)), (.if_ (.ref (.var (.temp 0))) (.seq [(.call (.temp 1) (.clo "HasProperty" []) [(.ref (.var (.name "options"))), (.str "cause")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.temp 1))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 0))) (.seq [(.call (.temp 2) (.clo "Get" []) [(.ref (.var (.name "options"))), (.str "cause")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "cause" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "CreateNonEnumerableDataPropertyOrThrow" []) [(.ref (.var (.name "O"))), (.str "cause"), (.ref (.var (.name "cause")))])]) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1907 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InstanceofOperator",
  params := [{ name := "V", ty := corpusType_11, optional := false }, { name := "target", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "target"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "GetMethod" []) [(.ref (.var (.name "target"))), (.ref (.field (.var (.global "SYMBOL")) (.str "hasInstance")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "instOfHandler" (.ref (.var (.temp 2)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "instOfHandler"))) .undef)) (.seq [(.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "instOfHandler"))), (.ref (.var (.name "target"))), (.list [(.ref (.var (.name "V")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.call (.temp 4) (.clo "ToBoolean" []) [(.ref (.var (.temp 3)))]), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "IsCallable" []) [(.ref (.var (.name "target")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool false)) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.call (.temp 9) (.clo "OrdinaryHasInstance" []) [(.ref (.var (.name "target"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.return_ (.ref (.var (.temp 9)))) false)])
}

def corpusFunc_1908 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InternalizeJSONProperty",
  params := [{ name := "holder", ty := corpusType_0, optional := false }, { name := "name", ty := corpusType_21, optional := false }, { name := "reviver", ty := corpusType_2, optional := false }, { name := "parseRecord", ty := corpusType_562, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "holder"))), (.ref (.var (.name "name")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "val" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "context" (.ref (.var (.temp 1)))), (.assign (.var (.temp 2)) (.typeCheck (.ref (.var (.name "parseRecord"))) corpusType_330)), (.if_ (.ref (.var (.temp 2))) (.seq [(.call (.temp 3) (.clo "SameValue" []) [(.ref (.field (.var (.name "parseRecord")) (.str "Value"))), (.ref (.var (.name "val")))]), (.assign (.var (.temp 2)) (.binary .eq (.ref (.var (.temp 3))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 2))) (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "val"))) corpusType_0)) (.seq [(.let_ "parseNode" (.ref (.field (.var (.name "parseRecord")) (.str "ParseNode")))), (.assert (.unary .not (.binary .or (.typeCheck (.ref (.var (.name "parseNode"))) corpusType_89) (.typeCheck (.ref (.var (.name "parseNode"))) corpusType_88)))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "parseNode"))))), (.call (.temp 4) (.clo "CodePointsToString" []) [(.ref (.var (.name "sourceText")))]), (.call (.temp 5) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "context"))), (.str "source"), (.ref (.var (.temp 4)))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value"))))]) (.seq []) false), (.let_ "elementRecords" (.ref (.field (.var (.name "parseRecord")) (.str "Elements")))), (.let_ "entryRecords" (.ref (.field (.var (.name "parseRecord")) (.str "Entries"))))]) (.seq [(.let_ "elementRecords" (.list [])), (.let_ "entryRecords" (.list []))]) false), (.if_ (.typeCheck (.ref (.var (.name "val"))) corpusType_0) (.seq [(.call (.temp 6) (.clo "IsArray" []) [(.ref (.var (.name "val")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "isArray" (.ref (.var (.temp 6)))), (.if_ (.binary .eq (.ref (.var (.name "isArray"))) (.bool true)) (.seq [(.let_ "elementRecordsLen" (.sizeOf (.ref (.var (.name "elementRecords"))))), (.call (.temp 7) (.clo "LengthOfArrayLike" []) [(.ref (.var (.name "val")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "len" (.ref (.var (.temp 7)))), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "len")))) (.seq [(.call (.temp 8) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "index"))))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_6)), (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))), (.let_ "prop" (.ref (.var (.temp 8)))), (.if_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "elementRecordsLen")))) (.seq [(.let_ "elementRecord" (.ref (.field (.var (.name "elementRecords")) (.ref (.var (.name "index"))))))]) (.seq [(.let_ "elementRecord" (.enum "empty"))]) false), (.call (.temp 9) (.clo "InternalizeJSONProperty" []) [(.ref (.var (.name "val"))), (.ref (.var (.name "prop"))), (.ref (.var (.name "reviver"))), (.ref (.var (.name "elementRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "newElement" (.ref (.var (.temp 9)))), (.if_ (.binary .eq (.ref (.var (.name "newElement"))) .undef) (.seq [(.call (.temp 10) (.ref (.field (.var (.name "val")) (.str "Delete"))) [(.ref (.var (.name "val"))), (.ref (.var (.name "prop")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false)]) (.seq [(.call (.temp 11) (.clo "CreateDataProperty" []) [(.ref (.var (.name "val"))), (.ref (.var (.name "prop"))), (.ref (.var (.name "newElement")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false)]) false), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))]))]) (.seq [(.call (.temp 12) (.clo "EnumerableOwnProperties" []) [(.ref (.var (.name "val"))), (.enum "key")]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))) false), (.let_ "keys" (.ref (.var (.temp 12)))), (.assign (.var (.temp 14)) (.ref (.var (.name "keys")))), (.assign (.var (.temp 13)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 13))) (.sizeOf (.ref (.var (.temp 14))))) (.seq [(.let_ "P" (.ref (.field (.var (.temp 14)) (.ref (.var (.temp 13)))))), (.if_ (.typeCheck (.ref (.var (.name "P"))) corpusType_21) (.seq [(.expr (.yet "If there exists an element _e_ of _entryRecords_ such that _e_.[[Key]] is _P_, let _entryRecord_ be _e_; else let _entryRecord_ be ~empty~.")), (.call (.temp 15) (.clo "InternalizeJSONProperty" []) [(.ref (.var (.name "val"))), (.ref (.var (.name "P"))), (.ref (.var (.name "reviver"))), (.ref (.var (.name "entryRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))) false), (.let_ "newElement" (.ref (.var (.temp 15)))), (.if_ (.binary .eq (.ref (.var (.name "newElement"))) .undef) (.seq [(.call (.temp 16) (.ref (.field (.var (.name "val")) (.str "Delete"))) [(.ref (.var (.name "val"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 16))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 16))) corpusType_5) (.return_ (.ref (.var (.temp 16)))) (.assign (.var (.temp 16)) (.ref (.field (.var (.temp 16)) (.str "Value")))) false)]) (.seq [(.call (.temp 17) (.clo "CreateDataProperty" []) [(.ref (.var (.name "val"))), (.ref (.var (.name "P"))), (.ref (.var (.name "newElement")))]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_5) (.return_ (.ref (.var (.temp 17)))) (.assign (.var (.temp 17)) (.ref (.field (.var (.temp 17)) (.str "Value")))) false)]) false)]) (.seq []) false), (.assign (.var (.temp 13)) (.binary .add (.ref (.var (.temp 13))) (.math { num := 1, den := 1 })))]))]) false)]) (.seq []) false), (.call (.temp 18) (.clo "Call" []) [(.ref (.var (.name "reviver"))), (.ref (.var (.name "holder"))), (.list [(.ref (.var (.name "name"))), (.ref (.var (.name "val"))), (.ref (.var (.name "context")))])]), (.assert (.typeCheck (.ref (.var (.temp 18))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 18))) corpusType_5) (.return_ (.ref (.var (.temp 18)))) (.return_ (.ref (.var (.temp 18)))) false)])
}

def corpusFunc_1909 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Invoke",
  params := [{ name := "V", ty := corpusType_11, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := true }],
  retTy := corpusType_3,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "argumentsList")))) (.seq [(.assign (.var (.name "argumentsList")) (.list []))]) (.seq []) false), (.call (.temp 0) (.clo "GetV" []) [(.ref (.var (.name "V"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "func" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "Call" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "V"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1910 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsAccessorDescriptor",
  params := [{ name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "Desc")) (.str "Get"))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Set"))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1911 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsAnonymousFunctionDefinition",
  params := [{ name := "expr", ty := corpusType_563, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "expr"))) "IsFunctionDefinition" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.var (.name "expr"))) "HasName" []), (.let_ "hasName" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "hasName"))) (.bool true)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_1912 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsArray",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "argument"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "argument"))) corpusType_66) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "argument"))) corpusType_480) (.seq [(.call (.temp 2) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "argument")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "proxyTarget" (.ref (.field (.var (.name "argument")) (.str "ProxyTarget")))), (.call (.temp 3) (.clo "IsArray" []) [(.ref (.var (.name "proxyTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1913 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsArrayBufferViewOutOfBounds",
  params := [{ name := "O", ty := corpusType_564, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "O")) (.str "DataView"))) (.seq [(.call (.temp 0) (.clo "MakeDataViewWithBufferWitnessRecord" []) [(.ref (.var (.name "O"))), (.enum "seq-cst")]), (.let_ "viewRecord" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsViewOutOfBounds" []) [(.ref (.var (.name "viewRecord")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "O"))), (.enum "seq-cst")]), (.let_ "taRecord" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_1914 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsBigIntElementType",
  params := [{ name := "type", ty := corpusType_488, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "type"))) (.enum "biguint64")) (.binary .eq (.ref (.var (.name "type"))) (.enum "bigint64"))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1915 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsCallable",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "argument"))) corpusType_0)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "argument")) (.str "Call"))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1916 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsCompatiblePropertyDescriptor",
  params := [{ name := "Extensible", ty := corpusType_19, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }, { name := "Current", ty := corpusType_459, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "ValidateAndApplyPropertyDescriptor" []) [.undef, (.str ""), (.ref (.var (.name "Extensible"))), (.ref (.var (.name "Desc"))), (.ref (.var (.name "Current")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1917 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsConcatSpreadable",
  params := [{ name := "O", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "O"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "Get" []) [(.ref (.var (.name "O"))), (.ref (.field (.var (.global "SYMBOL")) (.str "isConcatSpreadable")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "spreadable" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "spreadable"))) .undef)) (.seq [(.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.name "spreadable")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "IsArray" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_1918 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsConstructor",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "argument"))) corpusType_0)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "argument")) (.str "Construct"))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1919 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsDataDescriptor",
  params := [{ name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "Desc")) (.str "Value"))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Writable"))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1920 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsDetachedBuffer",
  params := [{ name := "arrayBuffer", ty := corpusType_58, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferData"))) .null) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1921 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsExtensible",
  params := [{ name := "O", ty := corpusType_0, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "IsExtensible"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1922 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsFixedLengthArrayBuffer",
  params := [{ name := "arrayBuffer", ty := corpusType_58, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferMaxByteLength"))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_1923 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsGenericDescriptor",
  params := [{ name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "Desc")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.call (.temp 1) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "Desc")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_1924 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsGrowableSharedArrayBuffer",
  params := [{ name := "obj", ty := corpusType_58, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "obj")))]), (.if_ (.binary .and (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.exists (.field (.var (.name "obj")) (.str "ArrayBufferByteLengthData")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1925 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsInTailPosition",
  params := [{ name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [.nop, (.assign (.var (.temp 0)) (.ref (.var (.name "call")))), (.assign (.var (.temp 1)) (.typeCheck (.ref (.var (.temp 0))) corpusType_565)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 1)))) (.exists (.field (.var (.temp 0)) (.str "parent")))) (.seq [(.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "parent")))), (.assign (.var (.temp 1)) (.typeCheck (.ref (.var (.temp 0))) corpusType_565))])), (.if_ (.unary .not (.ref (.var (.temp 1)))) (.return_ (.bool false)) (.seq []) false), (.let_ "body" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "body")) (.str "parent"))) (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "body"))) corpusType_566) (.typeCheck (.ref (.field (.var (.name "body")) (.str "parent"))) corpusType_567)) (.return_ (.bool false)) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "body"))) corpusType_566) (.typeCheck (.ref (.field (.var (.name "body")) (.str "parent"))) corpusType_568)) (.return_ (.bool false)) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "body"))) corpusType_566) (.typeCheck (.ref (.field (.var (.name "body")) (.str "parent"))) corpusType_569)) (.return_ (.bool false)) (.seq []) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "body"))) corpusType_570) (.return_ (.bool false)) (.seq []) false), (.sdoCall (.temp 2) (.ref (.var (.name "body"))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1926 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsLabelledFunction",
  params := [{ name := "stmt", ty := corpusType_428, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "stmt"))) corpusType_571)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.let_ "item" (.ref (.field (.var (.name "stmt")) (.str "LabelledItem")))), (.if_ (.typeCheck (.ref (.var (.name "item"))) corpusType_572) (.seq [(.return_ (.bool true))]) (.seq []) false), (.let_ "subStmt" (.ref (.field (.var (.name "item")) (.str "Statement")))), (.call (.temp 0) (.clo "IsLabelledFunction" []) [(.ref (.var (.name "subStmt")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1927 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsLessThan",
  params := [{ name := "x", ty := corpusType_11, optional := false }, { name := "y", ty := corpusType_11, optional := false }, { name := "LeftFirst", ty := corpusType_19, optional := false }],
  retTy := corpusType_573,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "LeftFirst"))) (.bool true)) (.seq [(.call (.temp 0) (.clo "ToPrimitive" []) [(.ref (.var (.name "x"))), (.enum "number")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "px" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToPrimitive" []) [(.ref (.var (.name "y"))), (.enum "number")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "py" (.ref (.var (.temp 1))))]) (.seq [.nop, (.call (.temp 2) (.clo "ToPrimitive" []) [(.ref (.var (.name "y"))), (.enum "number")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "py" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "ToPrimitive" []) [(.ref (.var (.name "x"))), (.enum "number")]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "px" (.ref (.var (.temp 3))))]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "px"))) corpusType_21) (.typeCheck (.ref (.var (.name "py"))) corpusType_21)) (.seq [(.let_ "lx" (.sizeOf (.ref (.var (.name "px"))))), (.let_ "ly" (.sizeOf (.ref (.var (.name "py"))))), (.let_ "i" (.math { num := 0, den := 1 })), (.assign (.var (.temp 4)) (.variadic .min [(.ref (.var (.name "lx"))), (.ref (.var (.name "ly")))])), (.while_ (.binary .lt (.ref (.var (.name "i"))) (.ref (.var (.temp 4)))) (.seq [(.let_ "cx" (.convert .toMath (.ref (.field (.var (.name "px")) (.ref (.var (.name "i"))))))), (.let_ "cy" (.convert .toMath (.ref (.field (.var (.name "py")) (.ref (.var (.name "i"))))))), (.if_ (.binary .lt (.ref (.var (.name "cx"))) (.ref (.var (.name "cy")))) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "cy"))) (.ref (.var (.name "cx")))) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .lt (.ref (.var (.name "lx"))) (.ref (.var (.name "ly")))) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "px"))) corpusType_41) (.typeCheck (.ref (.var (.name "py"))) corpusType_21)) (.seq [(.call (.temp 9) (.clo "StringToBigInt" []) [(.ref (.var (.name "py")))]), (.let_ "ny" (.ref (.var (.temp 9)))), (.if_ (.binary .eq (.ref (.var (.name "ny"))) .undef) (.seq [(.call (.temp 10) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.call (.temp 11) (.clo "BigInt::lessThan" []) [(.ref (.var (.name "px"))), (.ref (.var (.name "ny")))]), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_4) (.return_ (.ref (.var (.temp 11)))) (.seq []) false), (.call (.temp 12) (.clo "NormalCompletion" []) [(.ref (.var (.temp 11)))]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "px"))) corpusType_21) (.typeCheck (.ref (.var (.name "py"))) corpusType_41)) (.seq [(.call (.temp 13) (.clo "StringToBigInt" []) [(.ref (.var (.name "px")))]), (.let_ "nx" (.ref (.var (.temp 13)))), (.if_ (.binary .eq (.ref (.var (.name "nx"))) .undef) (.seq [(.call (.temp 14) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.call (.temp 15) (.clo "BigInt::lessThan" []) [(.ref (.var (.name "nx"))), (.ref (.var (.name "py")))]), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_4) (.return_ (.ref (.var (.temp 15)))) (.seq []) false), (.call (.temp 16) (.clo "NormalCompletion" []) [(.ref (.var (.temp 15)))]), (.return_ (.ref (.var (.temp 16))))]) (.seq []) false), .nop, (.call (.temp 17) (.clo "ToNumeric" []) [(.ref (.var (.name "px")))]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_5) (.return_ (.ref (.var (.temp 17)))) (.assign (.var (.temp 17)) (.ref (.field (.var (.temp 17)) (.str "Value")))) false), (.let_ "nx" (.ref (.var (.temp 17)))), (.call (.temp 18) (.clo "ToNumeric" []) [(.ref (.var (.name "py")))]), (.assert (.typeCheck (.ref (.var (.temp 18))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 18))) corpusType_5) (.return_ (.ref (.var (.temp 18)))) (.assign (.var (.temp 18)) (.ref (.field (.var (.temp 18)) (.str "Value")))) false), (.let_ "ny" (.ref (.var (.temp 18)))), (.call (.temp 19) (.clo "SameType" []) [(.ref (.var (.name "nx"))), (.ref (.var (.name "ny")))]), (.if_ (.binary .eq (.ref (.var (.temp 19))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "nx"))) corpusType_42) (.seq [(.call (.temp 20) (.clo "Number::lessThan" []) [(.ref (.var (.name "nx"))), (.ref (.var (.name "ny")))]), (.if_ (.typeCheck (.ref (.var (.temp 20))) corpusType_4) (.return_ (.ref (.var (.temp 20)))) (.seq []) false), (.call (.temp 21) (.clo "NormalCompletion" []) [(.ref (.var (.temp 20)))]), (.return_ (.ref (.var (.temp 21))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "nx"))) corpusType_41)), (.call (.temp 22) (.clo "BigInt::lessThan" []) [(.ref (.var (.name "nx"))), (.ref (.var (.name "ny")))]), (.if_ (.typeCheck (.ref (.var (.temp 22))) corpusType_4) (.return_ (.ref (.var (.temp 22)))) (.seq []) false), (.call (.temp 23) (.clo "NormalCompletion" []) [(.ref (.var (.temp 22)))]), (.return_ (.ref (.var (.temp 23))))]) (.seq []) false), (.assert (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "nx"))) corpusType_41) (.typeCheck (.ref (.var (.name "ny"))) corpusType_42)) (.binary .and (.typeCheck (.ref (.var (.name "nx"))) corpusType_42) (.typeCheck (.ref (.var (.name "ny"))) corpusType_41)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "nx"))) (.number ((0.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "ny"))) (.number ((0.0 / 0.0) : Float)))) (.seq [(.call (.temp 24) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 24))))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "nx"))) (.number ((-1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "ny"))) (.number ((1.0 / 0.0) : Float)))) (.seq [(.call (.temp 25) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 25))))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "nx"))) (.number ((1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "ny"))) (.number ((-1.0 / 0.0) : Float)))) (.seq [(.call (.temp 26) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 26))))]) (.seq []) false), (.if_ (.binary .lt (.convert .toMath (.ref (.var (.name "nx")))) (.convert .toMath (.ref (.var (.name "ny"))))) (.seq [(.call (.temp 27) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 27))))]) (.seq []) false), (.call (.temp 28) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 28))))])
}

def corpusFunc_1928 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsLooselyEqual",
  params := [{ name := "x", ty := corpusType_11, optional := false }, { name := "y", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "SameType" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.call (.temp 1) (.clo "IsStrictlyEqual" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) .null) (.binary .eq (.ref (.var (.name "y"))) .undef)) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) .undef) (.binary .eq (.ref (.var (.name "y"))) .null)) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.bool false) (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_0) (.binary .and (.exists (.field (.var (.name "x")) (.str "IsHTMLDDA"))) (.binary .or (.binary .eq (.ref (.var (.name "y"))) .undef) (.binary .eq (.ref (.var (.name "y"))) .null)))) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.binary .and (.binary .or (.binary .eq (.ref (.var (.name "x"))) .undef) (.binary .eq (.ref (.var (.name "x"))) .null)) (.binary .and (.typeCheck (.ref (.var (.name "y"))) corpusType_0) (.exists (.field (.var (.name "y")) (.str "IsHTMLDDA"))))) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false)]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_42) (.typeCheck (.ref (.var (.name "y"))) corpusType_21)) (.seq [(.call (.temp 7) (.clo "ToNumber" []) [(.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_6)), (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))), (.call (.temp 8) (.clo "IsLooselyEqual" []) [(.ref (.var (.name "x"))), (.ref (.var (.temp 7)))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_6)), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_21) (.typeCheck (.ref (.var (.name "y"))) corpusType_42)) (.seq [(.call (.temp 9) (.clo "ToNumber" []) [(.ref (.var (.name "x")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_6)), (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))), (.call (.temp 10) (.clo "IsLooselyEqual" []) [(.ref (.var (.temp 9))), (.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_6)), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_41) (.typeCheck (.ref (.var (.name "y"))) corpusType_21)) (.seq [(.call (.temp 11) (.clo "StringToBigInt" []) [(.ref (.var (.name "y")))]), (.let_ "n" (.ref (.var (.temp 11)))), (.if_ (.binary .eq (.ref (.var (.name "n"))) .undef) (.seq [(.call (.temp 12) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.call (.temp 13) (.clo "IsLooselyEqual" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "n")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_6)), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_21) (.typeCheck (.ref (.var (.name "y"))) corpusType_41)) (.seq [(.call (.temp 14) (.clo "IsLooselyEqual" []) [(.ref (.var (.name "y"))), (.ref (.var (.name "x")))]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_6)), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "x"))) corpusType_19) (.seq [(.call (.temp 15) (.clo "ToNumber" []) [(.ref (.var (.name "x")))]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_6)), (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))), (.call (.temp 16) (.clo "IsLooselyEqual" []) [(.ref (.var (.temp 15))), (.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 16))) corpusType_6)), (.return_ (.ref (.var (.temp 16))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "y"))) corpusType_19) (.seq [(.call (.temp 17) (.clo "ToNumber" []) [(.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_6)), (.assign (.var (.temp 17)) (.ref (.field (.var (.temp 17)) (.str "Value")))), (.call (.temp 18) (.clo "IsLooselyEqual" []) [(.ref (.var (.name "x"))), (.ref (.var (.temp 17)))]), (.assert (.typeCheck (.ref (.var (.temp 18))) corpusType_6)), (.return_ (.ref (.var (.temp 18))))]) (.seq []) false), (.if_ (.binary .and (.binary .or (.binary .or (.binary .or (.typeCheck (.ref (.var (.name "x"))) corpusType_21) (.typeCheck (.ref (.var (.name "x"))) corpusType_42)) (.typeCheck (.ref (.var (.name "x"))) corpusType_41)) (.typeCheck (.ref (.var (.name "x"))) corpusType_211)) (.typeCheck (.ref (.var (.name "y"))) corpusType_0)) (.seq [(.call (.temp 19) (.clo "ToPrimitive" []) [(.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 19))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 19))) corpusType_5) (.return_ (.ref (.var (.temp 19)))) (.assign (.var (.temp 19)) (.ref (.field (.var (.temp 19)) (.str "Value")))) false), (.call (.temp 20) (.clo "IsLooselyEqual" []) [(.ref (.var (.name "x"))), (.ref (.var (.temp 19)))]), (.assert (.typeCheck (.ref (.var (.temp 20))) corpusType_6)), (.return_ (.ref (.var (.temp 20))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_0) (.binary .or (.binary .or (.binary .or (.typeCheck (.ref (.var (.name "y"))) corpusType_21) (.typeCheck (.ref (.var (.name "y"))) corpusType_42)) (.typeCheck (.ref (.var (.name "y"))) corpusType_41)) (.typeCheck (.ref (.var (.name "y"))) corpusType_211))) (.seq [(.call (.temp 21) (.clo "ToPrimitive" []) [(.ref (.var (.name "x")))]), (.assert (.typeCheck (.ref (.var (.temp 21))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 21))) corpusType_5) (.return_ (.ref (.var (.temp 21)))) (.assign (.var (.temp 21)) (.ref (.field (.var (.temp 21)) (.str "Value")))) false), (.call (.temp 22) (.clo "IsLooselyEqual" []) [(.ref (.var (.temp 21))), (.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 22))) corpusType_6)), (.return_ (.ref (.var (.temp 22))))]) (.seq []) false), (.if_ (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_41) (.typeCheck (.ref (.var (.name "y"))) corpusType_42)) (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_42) (.typeCheck (.ref (.var (.name "y"))) corpusType_41))) (.seq [(.if_ (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "x"))) corpusType_364))) (.typeCheck (.ref (.var (.name "x"))) corpusType_365))) (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "y"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "y"))) corpusType_364))) (.typeCheck (.ref (.var (.name "y"))) corpusType_365)))) (.seq [(.call (.temp 23) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 23))))]) (.seq []) false), (.if_ (.binary .equal (.convert .toMath (.ref (.var (.name "x")))) (.convert .toMath (.ref (.var (.name "y"))))) (.seq [(.call (.temp 24) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 24))))]) (.seq []) false), (.call (.temp 25) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 25))))]) (.seq []) false), (.call (.temp 26) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 26))))])
}

def corpusFunc_1929 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsNoTearConfiguration",
  params := [{ name := "type", ty := corpusType_488, optional := false }, { name := "order", ty := corpusType_574, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "IsUnclampedIntegerElementType" []) [(.ref (.var (.name "type")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.call (.temp 1) (.clo "IsBigIntElementType" []) [(.ref (.var (.name "type")))]), (.if_ (.binary .and (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.unary .not (.binary .or (.binary .eq (.ref (.var (.name "order"))) (.enum "init")) (.binary .eq (.ref (.var (.name "order"))) (.enum "unordered"))))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1930 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsPrivateReference",
  params := [{ name := "V", ty := corpusType_203, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "V")) (.str "ReferencedName"))) corpusType_290) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1931 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsPromise",
  params := [{ name := "x", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "x"))) corpusType_0)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "x")) (.str "PromiseState")))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_1932 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsPropertyReference",
  params := [{ name := "V", ty := corpusType_203, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "V")) (.str "Base"))) (.enum "unresolvable")) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.typeCheck (.ref (.field (.var (.name "V")) (.str "Base"))) corpusType_125) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_1933 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsRegExp",
  params := [{ name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "argument"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "Get" []) [(.ref (.var (.name "argument"))), (.ref (.field (.var (.global "SYMBOL")) (.str "match")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "matcher" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "matcher"))) .undef)) (.seq [(.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.name "matcher")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "argument")) (.str "RegExpMatcher"))) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_1934 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsSharedArrayBuffer",
  params := [{ name := "obj", ty := corpusType_58, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "obj")) (.str "ArrayBufferData"))) corpusType_154) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1935 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsStrict",
  params := [{ name := "node", ty := corpusType_114, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.bool true) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1936 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsStrictlyEqual",
  params := [{ name := "x", ty := corpusType_11, optional := false }, { name := "y", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "SameType" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "x"))) corpusType_42) (.seq [(.call (.temp 1) (.clo "Number::equal" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "SameValueNonNumber" []) [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1937 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsStringWellFormedUnicode",
  params := [{ name := "string", ty := corpusType_21, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "len" (.sizeOf (.ref (.var (.name "string"))))), (.let_ "k" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "k"))) (.ref (.var (.name "len")))) (.seq [(.call (.temp 0) (.clo "CodePointAt" []) [(.ref (.var (.name "string"))), (.ref (.var (.name "k")))]), (.let_ "cp" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.field (.var (.name "cp")) (.str "IsUnpairedSurrogate"))) (.bool true)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.ref (.field (.var (.name "cp")) (.str "CodeUnitCount")))))])), (.return_ (.bool true))])
}

def corpusFunc_1938 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsSuperReference",
  params := [{ name := "V", ty := corpusType_203, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "V")) (.str "ThisValue"))) (.enum "empty")) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_1939 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsTimeZoneOffsetString",
  params := [{ name := "offsetString", ty := corpusType_21, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "parseResult" (.parse (.ref (.var (.name "offsetString"))) (.grammarSymbol "UTCOffset" []))), (.if_ (.typeCheck (.ref (.var (.name "parseResult"))) corpusType_324) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_1940 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsTypedArrayFixedLength",
  params := [{ name := "O", ty := corpusType_33, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "O")) (.str "ArrayLength"))) (.enum "auto")) (.seq [(.return_ (.bool false))]) (.seq []) false), (.let_ "buffer" (.ref (.field (.var (.name "O")) (.str "ViewedArrayBuffer")))), (.call (.temp 1) (.clo "IsFixedLengthArrayBuffer" []) [(.ref (.var (.name "buffer")))]), (.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.temp 1))) (.bool false))), (.if_ (.ref (.var (.temp 0))) (.seq [(.call (.temp 2) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "buffer")))]), (.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.temp 2))) (.bool false)))]) (.seq []) false), (.if_ (.ref (.var (.temp 0))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_1941 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsTypedArrayOutOfBounds",
  params := [{ name := "taRecord", ty := corpusType_575, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "O" (.ref (.field (.var (.name "taRecord")) (.str "Object")))), (.let_ "bufferByteLength" (.ref (.field (.var (.name "taRecord")) (.str "CachedBufferByteLength")))), (.call (.temp 0) (.clo "IsDetachedBuffer" []) [(.ref (.field (.var (.name "O")) (.str "ViewedArrayBuffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.assert (.binary .eq (.ref (.var (.name "bufferByteLength"))) (.enum "detached"))), (.return_ (.bool true))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "bufferByteLength"))) corpusType_22)), (.let_ "byteOffsetStart" (.ref (.field (.var (.name "O")) (.str "ByteOffset")))), (.if_ (.binary .eq (.ref (.field (.var (.name "O")) (.str "ArrayLength"))) (.enum "auto")) (.seq [(.let_ "byteOffsetEnd" (.ref (.var (.name "bufferByteLength"))))]) (.seq [(.call (.temp 1) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "O")))]), (.let_ "elementSize" (.ref (.var (.temp 1)))), (.let_ "arrayByteLength" (.binary .mul (.ref (.field (.var (.name "O")) (.str "ArrayLength"))) (.ref (.var (.name "elementSize"))))), (.let_ "byteOffsetEnd" (.binary .add (.ref (.var (.name "byteOffsetStart"))) (.ref (.var (.name "arrayByteLength")))))]) false), .nop, (.if_ (.binary .or (.binary .lt (.ref (.var (.name "bufferByteLength"))) (.ref (.var (.name "byteOffsetStart")))) (.binary .lt (.ref (.var (.name "bufferByteLength"))) (.ref (.var (.name "byteOffsetEnd"))))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1942 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsUnclampedIntegerElementType",
  params := [{ name := "type", ty := corpusType_488, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .or (.binary .or (.binary .or (.binary .or (.binary .or (.binary .eq (.ref (.var (.name "type"))) (.enum "int8")) (.binary .eq (.ref (.var (.name "type"))) (.enum "uint8"))) (.binary .eq (.ref (.var (.name "type"))) (.enum "int16"))) (.binary .eq (.ref (.var (.name "type"))) (.enum "uint16"))) (.binary .eq (.ref (.var (.name "type"))) (.enum "int32"))) (.binary .eq (.ref (.var (.name "type"))) (.enum "uint32"))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1943 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsUnresolvableReference",
  params := [{ name := "V", ty := corpusType_203, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "V")) (.str "Base"))) (.enum "unresolvable")) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1944 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsUnsignedElementType",
  params := [{ name := "type", ty := corpusType_488, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .or (.binary .or (.binary .or (.binary .or (.binary .eq (.ref (.var (.name "type"))) (.enum "uint8")) (.binary .eq (.ref (.var (.name "type"))) (.enum "uint8clamped"))) (.binary .eq (.ref (.var (.name "type"))) (.enum "uint16"))) (.binary .eq (.ref (.var (.name "type"))) (.enum "uint32"))) (.binary .eq (.ref (.var (.name "type"))) (.enum "biguint64"))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1945 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsValidIntegerIndex",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "index", ty := corpusType_42, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "IsDetachedBuffer" []) [(.ref (.field (.var (.name "O")) (.str "ViewedArrayBuffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "index"))) corpusType_342)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "index"))) (.number (-0.0 : Float))) (.binary .lt (.ref (.var (.name "index"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.call (.temp 1) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "O"))), (.enum "unordered")]), (.let_ "taRecord" (.ref (.var (.temp 1)))), .nop, (.call (.temp 2) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.call (.temp 3) (.clo "TypedArrayLength" []) [(.ref (.var (.name "taRecord")))]), (.let_ "length" (.ref (.var (.temp 3)))), (.if_ (.unary .not (.binary .lt (.convert .toMath (.ref (.var (.name "index")))) (.ref (.var (.name "length"))))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_1946 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsValidRegularExpressionLiteral",
  params := [{ name := "literal", ty := corpusType_576, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "literal"))) "FlagText" []), (.let_ "flags" (.ref (.var (.temp 0)))), (.expr (.yet "If _flags_ contains any code points other than `d`, `g`, `i`, `m`, `s`, `u`, `v`, or `y`, or if _flags_ contains any code point more than once, return *false*.")), (.if_ (.contains (.ref (.var (.name "flags"))) (.str "u")) (.seq [(.let_ "u" (.bool true))]) (.seq [(.let_ "u" (.bool false))]) false), (.if_ (.contains (.ref (.var (.name "flags"))) (.str "v")) (.seq [(.let_ "v" (.bool true))]) (.seq [(.let_ "v" (.bool false))]) false), (.sdoCall (.temp 1) (.ref (.var (.name "literal"))) "BodyText" []), (.let_ "patternText" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "u"))) (.bool false)) (.binary .eq (.ref (.var (.name "v"))) (.bool false))) (.seq [(.call (.temp 2) (.clo "CodePointsToString" []) [(.ref (.var (.name "patternText")))]), (.let_ "stringValue" (.ref (.var (.temp 2)))), (.expr (.yet "Set _patternText_ to the sequence of code points resulting from interpreting each of the 16-bit elements of _stringValue_ as a Unicode BMP code point. UTF-16 decoding is not applied to the elements."))]) (.seq []) false), (.call (.temp 3) (.clo "ParsePattern" []) [(.ref (.var (.name "patternText"))), (.ref (.var (.name "u"))), (.ref (.var (.name "v")))]), (.let_ "parseResult" (.ref (.var (.temp 3)))), (.if_ (.typeCheck (.ref (.var (.name "parseResult"))) corpusType_114) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1947 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsViewOutOfBounds",
  params := [{ name := "viewRecord", ty := corpusType_505, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "view" (.ref (.field (.var (.name "viewRecord")) (.str "Object")))), (.let_ "bufferByteLength" (.ref (.field (.var (.name "viewRecord")) (.str "CachedBufferByteLength")))), (.call (.temp 0) (.clo "IsDetachedBuffer" []) [(.ref (.field (.var (.name "view")) (.str "ViewedArrayBuffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.assert (.binary .eq (.ref (.var (.name "bufferByteLength"))) (.enum "detached"))), (.return_ (.bool true))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "bufferByteLength"))) corpusType_22)), (.let_ "byteOffsetStart" (.ref (.field (.var (.name "view")) (.str "ByteOffset")))), (.if_ (.binary .eq (.ref (.field (.var (.name "view")) (.str "ByteLength"))) (.enum "auto")) (.seq [(.let_ "byteOffsetEnd" (.ref (.var (.name "bufferByteLength"))))]) (.seq [(.let_ "byteOffsetEnd" (.binary .add (.ref (.var (.name "byteOffsetStart"))) (.ref (.field (.var (.name "view")) (.str "ByteLength")))))]) false), .nop, (.if_ (.binary .or (.binary .lt (.ref (.var (.name "bufferByteLength"))) (.ref (.var (.name "byteOffsetStart")))) (.binary .lt (.ref (.var (.name "bufferByteLength"))) (.ref (.var (.name "byteOffsetEnd"))))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1948 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IsWordChar",
  params := [{ name := "rer", ty := corpusType_25, optional := false }, { name := "Input", ty := corpusType_577, optional := false }, { name := "e", ty := corpusType_23, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "InputLength" (.sizeOf (.ref (.var (.name "Input"))))), (.if_ (.binary .or (.binary .equal (.ref (.var (.name "e"))) (.unary .neg (.math { num := 1, den := 1 }))) (.binary .equal (.ref (.var (.name "e"))) (.ref (.var (.name "InputLength"))))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.expr (.yet "Let _c_ be the character _Input_[_e_].")), (.call (.temp 0) (.clo "WordCharacters" []) [(.ref (.var (.name "rer")))]), (.if_ (.contains (.ref (.var (.temp 0))) (.ref (.var (.name "c")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1949 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IterationStatement[0,0].LoopEvaluation",
  params := [{ name := "this", ty := corpusType_578, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "DoWhileLoopEvaluation" [(.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1950 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IterationStatement[1,0].LoopEvaluation",
  params := [{ name := "this", ty := corpusType_579, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "WhileLoopEvaluation" [(.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1951 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IterationStatement[2,0].LoopEvaluation",
  params := [{ name := "this", ty := corpusType_580, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ForLoopEvaluation" [(.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1952 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IterationStatement[3,0].LoopEvaluation",
  params := [{ name := "this", ty := corpusType_581, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ForInOfLoopEvaluation" [(.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1953 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IteratorClose",
  params := [{ name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "completion", ty := corpusType_4, optional := false }],
  retTy := corpusType_4,
  body := (.seq [(.assert (.typeCheck (.ref (.field (.var (.name "iteratorRecord")) (.str "Iterator"))) corpusType_0)), (.let_ "iterator" (.ref (.field (.var (.name "iteratorRecord")) (.str "Iterator")))), (.call (.temp 0) (.clo "GetMethod" []) [(.ref (.var (.name "iterator"))), (.str "return")]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "innerResult" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "innerResult")) (.str "Type"))) (.enum "normal"))) (.seq [(.let_ "return" (.ref (.field (.var (.name "innerResult")) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.name "return"))) .undef) (.seq [(.assert (.typeCheck (.ref (.var (.name "completion"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "completion"))) corpusType_5) (.return_ (.ref (.var (.name "completion")))) (.return_ (.ref (.var (.name "completion")))) false)]) (.seq []) false), (.call (.temp 2) (.clo "Call" []) [(.ref (.var (.name "return"))), (.ref (.var (.name "iterator")))]), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.assign (.var (.name "innerResult")) (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "throw"))) (.seq [(.assert (.typeCheck (.ref (.var (.name "completion"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "completion"))) corpusType_5) (.return_ (.ref (.var (.name "completion")))) (.return_ (.ref (.var (.name "completion")))) false)]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "innerResult")) (.str "Type"))) (.enum "throw"))) (.seq [(.assert (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_5) (.return_ (.ref (.var (.name "innerResult")))) (.return_ (.ref (.var (.name "innerResult")))) false)]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.field (.var (.name "innerResult")) (.str "Value"))) corpusType_0)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "completion"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "completion"))) corpusType_5) (.return_ (.ref (.var (.name "completion")))) (.return_ (.ref (.var (.name "completion")))) false)])
}

def corpusFunc_1954 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IteratorCloseAll",
  params := [{ name := "iters", ty := corpusType_582, optional := false }, { name := "completion", ty := corpusType_4, optional := false }],
  retTy := corpusType_4,
  body := (.seq [(.assign (.var (.temp 1)) (.ref (.var (.name "iters")))), (.assign (.var (.temp 0)) (.binary .sub (.sizeOf (.ref (.var (.temp 1)))) (.math { num := 1, den := 1 }))), (.while_ (.unary .not (.binary .lt (.ref (.var (.temp 0))) (.math { num := 0, den := 1 }))) (.seq [(.let_ "iter" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.call (.temp 2) (.clo "IteratorClose" []) [(.ref (.var (.name "iter"))), (.ref (.var (.name "completion")))]), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.assign (.var (.name "completion")) (.ref (.var (.temp 3)))), (.assign (.var (.temp 0)) (.binary .sub (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.assert (.typeCheck (.ref (.var (.name "completion"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "completion"))) corpusType_5) (.return_ (.ref (.var (.name "completion")))) (.return_ (.ref (.var (.name "completion")))) false)])
}

def corpusFunc_1955 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IteratorComplete",
  params := [{ name := "iteratorResult", ty := corpusType_0, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "iteratorResult"))), (.str "done")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "ToBoolean" []) [(.ref (.var (.temp 0)))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1956 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IteratorNext",
  params := [{ name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "value", ty := corpusType_11, optional := true }],
  retTy := corpusType_69,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "value")))) (.seq [(.call (.temp 0) (.clo "Call" []) [(.ref (.field (.var (.name "iteratorRecord")) (.str "NextMethod"))), (.ref (.field (.var (.name "iteratorRecord")) (.str "Iterator")))]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "result" (.ref (.var (.temp 1))))]) (.seq [(.call (.temp 2) (.clo "Call" []) [(.ref (.field (.var (.name "iteratorRecord")) (.str "NextMethod"))), (.ref (.field (.var (.name "iteratorRecord")) (.str "Iterator"))), (.list [(.ref (.var (.name "value")))])]), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "result" (.ref (.var (.temp 3))))]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "throw"))) (.seq [(.assign (.field (.var (.name "iteratorRecord")) (.str "Done")) (.bool true)), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_6)), (.assign (.var (.name "result")) (.ref (.field (.var (.name "result")) (.str "Value")))), (.assign (.var (.name "result")) (.ref (.var (.name "result")))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "result"))) corpusType_0)) (.seq [(.assign (.field (.var (.name "iteratorRecord")) (.str "Done")) (.bool true)), (.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1957 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IteratorStep",
  params := [{ name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_583,
  body := (.seq [(.call (.temp 0) (.clo "IteratorNext" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IteratorComplete" []) [(.ref (.var (.name "result")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "done" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "done"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "done")) (.str "Type"))) (.enum "throw"))) (.seq [(.assign (.field (.var (.name "iteratorRecord")) (.str "Done")) (.bool true)), (.assert (.typeCheck (.ref (.var (.name "done"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "done"))) corpusType_5) (.return_ (.ref (.var (.name "done")))) (.return_ (.ref (.var (.name "done")))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "done"))) corpusType_6)), (.assign (.var (.name "done")) (.ref (.field (.var (.name "done")) (.str "Value")))), (.assign (.var (.name "done")) (.ref (.var (.name "done")))), (.if_ (.binary .eq (.ref (.var (.name "done"))) (.bool true)) (.seq [(.assign (.field (.var (.name "iteratorRecord")) (.str "Done")) (.bool true)), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "done")]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1958 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IteratorStepValue",
  params := [{ name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_584,
  body := (.seq [(.call (.temp 0) (.clo "IteratorStep" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "result"))) (.enum "done")) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "done")]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "IteratorValue" []) [(.ref (.var (.name "result")))]), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "value" (.ref (.var (.temp 3)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "value"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "value")) (.str "Type"))) (.enum "throw"))) (.seq [(.assign (.field (.var (.name "iteratorRecord")) (.str "Done")) (.bool true))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "value"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_5) (.return_ (.ref (.var (.name "value")))) (.return_ (.ref (.var (.name "value")))) false)])
}

def corpusFunc_1959 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IteratorToList",
  params := [{ name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_332,
  body := (.seq [(.let_ "values" (.list [])), (.while_ (.bool true) (.seq [(.call (.temp 0) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.if_ (.typeCheck (.ref (.var (.name "values"))) corpusType_4) (.return_ (.ref (.var (.name "values")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "values")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.push (.ref (.var (.name "next"))) (.ref (.var (.name "values"))) false)]))])
}

def corpusFunc_1960 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IteratorValue",
  params := [{ name := "iteratorResult", ty := corpusType_0, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "iteratorResult"))), (.str "value")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1961 : Func :=
{
  main := false,
  kind := .absOp,
  name := "KeyForSymbol",
  params := [{ name := "sym", ty := corpusType_211, optional := false }],
  retTy := corpusType_288,
  body := (.seq [(.expr (.yet "For each element _e_ of the GlobalSymbolRegistry List, do\n  1. If SameValue(_e_.[[Symbol]], _sym_) is *true*, return _e_.[[Key]].")), (.assert (.yet "The GlobalSymbolRegistry List does not currently contain an entry for _sym_")), (.return_ .undef)])
}

def corpusFunc_1962 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelIdentifier[1,0].StringValue",
  params := [{ name := "this", ty := corpusType_585, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.return_ (.str "yield"))])
}

def corpusFunc_1963 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelIdentifier[2,0].StringValue",
  params := [{ name := "this", ty := corpusType_586, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.return_ (.str "await"))])
}

def corpusFunc_1964 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_587, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1965 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_587, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1966 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[0,0].TopLevelVarDeclaredNames",
  params := [{ name := "this", ty := corpusType_587, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_588) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1967 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[0,0].TopLevelVarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_587, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_588) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1968 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_572, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1969 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_572, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1970 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_572, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1971 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_572, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1972 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_572, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1973 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_572, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1974 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_572, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]))])
}

def corpusFunc_1975 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].TopLevelVarDeclaredNames",
  params := [{ name := "this", ty := corpusType_572, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1976 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].TopLevelVarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_572, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]))])
}

def corpusFunc_1977 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_572, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1978 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledItem[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_572, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1979 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_589, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "label" (.ref (.var (.temp 0)))), (.if_ (.contains (.ref (.var (.name "labelSet"))) (.ref (.var (.name "label")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "labelSet"))), (.list [(.ref (.var (.name "label")))])])]), (.let_ "newLabelSet" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "newLabelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1980 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_589, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "label" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "labelSet"))), (.list [(.ref (.var (.name "label")))])])]), (.let_ "newLabelSet" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "newLabelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1981 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_589, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "label" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "labelSet"))), (.list [(.ref (.var (.name "label")))])])]), (.let_ "newLabelSet" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.ref (.var (.name "newLabelSet")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1982 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_589, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "LabelledEvaluation" [(.list [])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1983 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_589, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1984 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_589, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "label" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "labelSet"))), (.list [(.ref (.var (.name "label")))])])]), (.let_ "newLabelSet" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LabelledEvaluation" [(.ref (.var (.name "newLabelSet")))]), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "stmtResult" (.ref (.var (.temp 3)))), (.if_ (.binary .and (.binary .and (.typeCheck (.ref (.var (.name "stmtResult"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "stmtResult")) (.str "Type"))) (.enum "break"))) (.binary .eq (.ref (.field (.var (.name "stmtResult")) (.str "Target"))) (.ref (.var (.name "label"))))) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.field (.var (.name "stmtResult")) (.str "Value")))]), (.assign (.var (.name "stmtResult")) (.ref (.var (.temp 4))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "stmtResult"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "stmtResult"))) corpusType_5) (.return_ (.ref (.var (.name "stmtResult")))) (.return_ (.ref (.var (.name "stmtResult")))) false)])
}

def corpusFunc_1985 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_589, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1986 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_589, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1987 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].TopLevelVarDeclaredNames",
  params := [{ name := "this", ty := corpusType_589, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "TopLevelVarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1988 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].TopLevelVarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_589, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "TopLevelVarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1989 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_589, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1990 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LabelledStatement[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_589, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1991 : Func :=
{
  main := false,
  kind := .absOp,
  name := "LeaveCriticalSection",
  params := [{ name := "WL", ty := corpusType_13, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.yet "The surrounding agent is in the critical section for _WL_")), (.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.let_ "execution" (.ref (.field (.var (.name "AR")) (.str "CandidateExecution")))), (.expr (.yet "Let _eventsRecord_ be the Agent Events Record of _execution_.[[EventsRecords]] whose [[AgentSignifier]] is AgentSignifier().")), (.expr (.yet "Let _leaveEvent_ be a new Synchronize event.")), (.push (.ref (.var (.name "leaveEvent"))) (.ref (.field (.var (.name "eventsRecord")) (.str "EventList"))) false), (.assign (.field (.var (.name "WL")) (.str "MostRecentLeaveEvent")) (.ref (.var (.name "leaveEvent")))), (.expr (.yet "Leave the critical section for _WL_.")), (.return_ (.enum "unused"))])
}

def corpusFunc_1992 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LeftHandSideExpression[1,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_590, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1993 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LeftHandSideExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_590, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1994 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LeftHandSideExpression[1,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_590, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1995 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LeftHandSideExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_591, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_1996 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LeftHandSideExpression[2,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_591, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1997 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LeftHandSideExpression[2,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_591, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1998 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LeftHandSideExpression[2,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_591, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1999 : Func :=
{
  main := false,
  kind := .absOp,
  name := "LengthOfArrayLike",
  params := [{ name := "obj", ty := corpusType_0, optional := false }],
  retTy := corpusType_424,
  body := (.seq [(.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "obj"))), (.str "length")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "ToLength" []) [(.ref (.var (.temp 0)))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.assign (.var (.temp 2)) (.convert .toMath (.ref (.var (.temp 1))))), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

end EsmetaIR
