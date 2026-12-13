import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_200 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncGeneratorAwaitReturn",
  params := [{ name := "generator", ty := corpusType_130, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorState"))) (.enum "draining-queue"))), (.let_ "queue" (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorQueue")))), (.assert (.unary .not (.binary .eq (.sizeOf (.ref (.var (.name "queue")))) (.math { num := 0, den := 1 })))), (.let_ "next" (.ref (.field (.var (.name "queue")) (.math { num := 0, den := 1 })))), (.call (.temp 0) (.clo "Completion" []) [(.ref (.field (.var (.name "next")) (.str "Completion")))]), (.let_ "completion" (.ref (.var (.temp 0)))), (.assert (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "return")))), (.call (.temp 1) (.clo "PromiseResolve" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%"))), (.ref (.field (.var (.name "completion")) (.str "Value")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "promiseCompletion" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "promiseCompletion"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "promiseCompletion")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 3) (.clo "AsyncGeneratorCompleteStep" []) [(.ref (.var (.name "generator"))), (.ref (.var (.name "promiseCompletion"))), (.bool true)]), (.call (.temp 4) (.clo "AsyncGeneratorDrainQueue" []) [(.ref (.var (.name "generator")))]), (.return_ (.enum "unused"))]) (.seq []) false), (.assert (.binary .and (.typeCheck (.ref (.var (.name "promiseCompletion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "promiseCompletion")) (.str "Type"))) (.enum "normal")))), (.let_ "promise" (.ref (.field (.var (.name "promiseCompletion")) (.str "Value")))), (.let_ "fulfilledClosure" (.clo "AsyncGeneratorAwaitReturn:clo0" ["generator"])), (.call (.temp 5) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "fulfilledClosure"))), (.math { num := 1, den := 1 }), (.str ""), (.list [])]), (.let_ "onFulfilled" (.ref (.var (.temp 5)))), (.let_ "rejectedClosure" (.clo "AsyncGeneratorAwaitReturn:clo1" ["generator"])), (.call (.temp 6) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "rejectedClosure"))), (.math { num := 1, den := 1 }), (.str ""), (.list [])]), (.let_ "onRejected" (.ref (.var (.temp 6)))), (.call (.temp 7) (.clo "PerformPromiseThen" []) [(.ref (.var (.name "promise"))), (.ref (.var (.name "onFulfilled"))), (.ref (.var (.name "onRejected")))]), (.return_ (.enum "unused"))])
}

def corpusFunc_201 : Func :=
{
  main := false,
  kind := .clo,
  name := "AsyncGeneratorAwaitReturn:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "value") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "value"))]) (.let_ "value" .undef) false), (.assert (.binary .eq (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorState"))) (.enum "draining-queue"))), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "value")))]), (.let_ "result" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "AsyncGeneratorCompleteStep" []) [(.ref (.var (.name "generator"))), (.ref (.var (.name "result"))), (.bool true)]), (.call (.temp 2) (.clo "AsyncGeneratorDrainQueue" []) [(.ref (.var (.name "generator")))]), (.call (.temp 3) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_202 : Func :=
{
  main := false,
  kind := .clo,
  name := "AsyncGeneratorAwaitReturn:clo1",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "reason") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "reason"))]) (.let_ "reason" .undef) false), (.assert (.binary .eq (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorState"))) (.enum "draining-queue"))), (.call (.temp 0) (.clo "ThrowCompletion" []) [(.ref (.var (.name "reason")))]), (.let_ "result" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "AsyncGeneratorCompleteStep" []) [(.ref (.var (.name "generator"))), (.ref (.var (.name "result"))), (.bool true)]), (.call (.temp 2) (.clo "AsyncGeneratorDrainQueue" []) [(.ref (.var (.name "generator")))]), (.call (.temp 3) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_203 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorBody[0,0].EvaluateAsyncGeneratorBody",
  params := [{ name := "this", ty := corpusType_131, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.call (.temp 0) (.clo "FunctionDeclarationInstantiation" []) [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "OrdinaryCreateFromConstructor" []) [(.ref (.var (.name "functionObject"))), (.str "%AsyncGeneratorPrototype%"), (.list [(.str "AsyncGeneratorState"), (.str "AsyncGeneratorContext"), (.str "AsyncGeneratorQueue"), (.str "GeneratorBrand")])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "generator" (.ref (.var (.temp 1)))), (.assign (.field (.var (.name "generator")) (.str "GeneratorBrand")) (.enum "empty")), (.assign (.field (.var (.name "generator")) (.str "AsyncGeneratorState")) (.enum "suspended-start")), (.call (.temp 2) (.clo "AsyncGeneratorStart" []) [(.ref (.var (.name "generator"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]), (.call (.temp 3) (.clo "ReturnCompletion" []) [(.ref (.var (.name "generator")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_204 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorBody[0,0].EvaluateBody",
  params := [{ name := "this", ty := corpusType_131, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "EvaluateAsyncGeneratorBody" [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_205 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncGeneratorCompleteStep",
  params := [{ name := "generator", ty := corpusType_130, optional := false }, { name := "completion", ty := corpusType_4, optional := false }, { name := "done", ty := corpusType_19, optional := false }, { name := "realm", ty := corpusType_7, optional := true }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.unary .not (.binary .eq (.sizeOf (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorQueue")))) (.math { num := 0, den := 1 })))), (.let_ "next" (.ref (.field (.field (.var (.name "generator")) (.str "AsyncGeneratorQueue")) (.math { num := 0, den := 1 })))), (.pop (.temp 0) (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorQueue"))) true), (.let_ "promiseCapability" (.ref (.field (.var (.name "next")) (.str "Capability")))), (.let_ "value" (.ref (.field (.var (.name "completion")) (.str "Value")))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "throw"))) (.seq [(.call (.temp 1) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.var (.name "value")))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value"))))]) (.seq [(.assert (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "normal")))), (.if_ (.exists (.var (.name "realm"))) (.seq [(.let_ "oldRealm" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.ref (.var (.name "realm")))), (.call (.temp 2) (.clo "CreateIteratorResultObject" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "done")))]), (.let_ "iteratorResult" (.ref (.var (.temp 2)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.ref (.var (.name "oldRealm"))))]) (.seq [(.call (.temp 3) (.clo "CreateIteratorResultObject" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "done")))]), (.let_ "iteratorResult" (.ref (.var (.temp 3))))]) false), (.call (.temp 4) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.var (.name "iteratorResult")))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value"))))]) false), (.return_ (.enum "unused"))])
}

def corpusFunc_206 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_132, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_207 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[0,0].Contains",
  params := [{ name := "this", ty := corpusType_132, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_208 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_132, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_209 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[0,0].InstantiateAsyncGeneratorFunctionObject",
  params := [{ name := "this", ty := corpusType_132, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "name" (.ref (.var (.temp 0)))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "F" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "name")))]), (.call (.temp 3) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.return_ (.ref (.var (.name "F"))))])
}

def corpusFunc_210 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[0,0].InstantiateFunctionObject",
  params := [{ name := "this", ty := corpusType_132, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncGeneratorFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_211 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[0,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_132, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_212 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_133, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "*default*")]))])
}

def corpusFunc_213 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[1,0].Contains",
  params := [{ name := "this", ty := corpusType_133, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_214 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[1,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_133, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_215 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[1,0].InstantiateAsyncGeneratorFunctionObject",
  params := [{ name := "this", ty := corpusType_133, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "F" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.str "default")]), (.call (.temp 2) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.return_ (.ref (.var (.name "F"))))])
}

def corpusFunc_216 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[1,0].InstantiateFunctionObject",
  params := [{ name := "this", ty := corpusType_133, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncGeneratorFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_217 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorDeclaration[1,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_133, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_218 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncGeneratorDrainQueue",
  params := [{ name := "generator", ty := corpusType_130, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorState"))) (.enum "draining-queue"))), (.let_ "queue" (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorQueue")))), (.while_ (.unary .not (.binary .eq (.sizeOf (.ref (.var (.name "queue")))) (.math { num := 0, den := 1 }))) (.seq [(.let_ "next" (.ref (.field (.var (.name "queue")) (.math { num := 0, den := 1 })))), (.call (.temp 0) (.clo "Completion" []) [(.ref (.field (.var (.name "next")) (.str "Completion")))]), (.let_ "completion" (.ref (.var (.temp 0)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "return"))) (.seq [(.call (.temp 1) (.clo "AsyncGeneratorAwaitReturn" []) [(.ref (.var (.name "generator")))]), (.return_ (.enum "unused"))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "normal"))) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.assign (.var (.name "completion")) (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "AsyncGeneratorCompleteStep" []) [(.ref (.var (.name "generator"))), (.ref (.var (.name "completion"))), (.bool true)])])), (.assign (.field (.var (.name "generator")) (.str "AsyncGeneratorState")) (.enum "completed")), (.return_ (.enum "unused"))])
}

def corpusFunc_219 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncGeneratorEnqueue",
  params := [{ name := "generator", ty := corpusType_130, optional := false }, { name := "completion", ty := corpusType_4, optional := false }, { name := "promiseCapability", ty := corpusType_111, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.let_ "request" (.record "AsyncGeneratorRequest" [("Completion", (.ref (.var (.name "completion")))), ("Capability", (.ref (.var (.name "promiseCapability"))))])), (.push (.ref (.var (.name "request"))) (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorQueue"))) false), (.return_ (.enum "unused"))])
}

def corpusFunc_220 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,0].Contains",
  params := [{ name := "this", ty := corpusType_134, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_221 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_134, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_222 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_134, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncGeneratorFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_223 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,0].HasName",
  params := [{ name := "this", ty := corpusType_134, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_224 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,0].InstantiateAsyncGeneratorFunctionExpression",
  params := [{ name := "this", ty := corpusType_134, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "name")))) (.seq [(.assign (.var (.name "name")) (.str ""))]) (.seq []) false), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.call (.temp 2) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "closure"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_225 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_134, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_226 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,0].NamedEvaluation",
  params := [{ name := "this", ty := corpusType_134, optional := false }, { name := "name", ty := corpusType_72, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncGeneratorFunctionExpression" [(.ref (.var (.name "name")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_227 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,1].Contains",
  params := [{ name := "this", ty := corpusType_134, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_228 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,1].ContainsArguments",
  params := [{ name := "this", ty := corpusType_134, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_229 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_134, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncGeneratorFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_230 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,1].HasName",
  params := [{ name := "this", ty := corpusType_134, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_231 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,1].InstantiateAsyncGeneratorFunctionExpression",
  params := [{ name := "this", ty := corpusType_134, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.assert (.unary .not (.exists (.var (.name "name"))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.assign (.var (.name "name")) (.ref (.var (.temp 0)))), (.let_ "outerEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 1) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "outerEnv")))]), (.let_ "funcEnv" (.ref (.var (.temp 1)))), (.call (.temp 2) (.ref (.field (.var (.name "funcEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "funcEnv"))), (.ref (.var (.name "name"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 3) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "funcEnv"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.call (.temp 5) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "closure"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))), (.call (.temp 7) (.ref (.field (.var (.name "funcEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "funcEnv"))), (.ref (.var (.name "name"))), (.ref (.var (.name "closure")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_6)), (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_232 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorExpression[0,1].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_134, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_233 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorMethod[0,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_135, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_234 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorMethod[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_135, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsArguments" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_235 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorMethod[0,0].HasDirectSuper",
  params := [{ name := "this", ty := corpusType_135, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_236 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorMethod[0,0].MethodDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_135, optional := false }, { name := "object", ty := corpusType_0, optional := false }, { name := "enumerable", ty := corpusType_19, optional := false }],
  retTy := corpusType_136,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "propKey" (.ref (.var (.temp 0)))), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MakeMethod" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "object")))]), (.call (.temp 3) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "propKey")))]), (.call (.temp 4) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncGeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "closure"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.call (.temp 6) (.clo "DefineMethodProperty" []) [(.ref (.var (.name "object"))), (.ref (.var (.name "propKey"))), (.ref (.var (.name "closure"))), (.ref (.var (.name "enumerable")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)])
}

def corpusFunc_237 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorMethod[0,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_135, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PrivateBoundIdentifiers" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_238 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncGeneratorMethod[0,0].PropName",
  params := [{ name := "this", ty := corpusType_135, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_239 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncGeneratorResume",
  params := [{ name := "generator", ty := corpusType_130, optional := false }, { name := "completion", ty := corpusType_4, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorState"))) (.enum "suspended-start")) (.binary .eq (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorState"))) (.enum "suspended-yield")))), (.let_ "genContext" (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorContext")))), (.let_ "callerContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), .nop, (.assign (.field (.var (.name "generator")) (.str "AsyncGeneratorState")) (.enum "executing")), (.push (.ref (.var (.name "genContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.if_ (.unary .not (.exists (.field (.var (.name "genContext")) (.str "__RETURN_CONT__")))) (.assign (.field (.var (.name "genContext")) (.str "__RETURN_CONT__")) (.list [])) (.seq []) false), (.push (.cont "AsyncGeneratorResume:cont0") (.ref (.field (.var (.name "genContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 0) (.ref (.field (.var (.name "genContext")) (.str "__RESUME_CONT__"))) [(.ref (.var (.name "completion")))])])
}

def corpusFunc_240 : Func :=
{
  main := false,
  kind := .cont,
  name := "AsyncGeneratorResume:cont0",
  params := [{ name := "result", ty := corpusType_17, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .or (.unary .not (.typeCheck (.ref (.var (.name "result"))) corpusType_4)) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))), (.assert (.binary .and (.binary .eq (.ref (.var (.name "callerContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))) (.unary .not (.binary .eq (.ref (.var (.name "genContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 }))))))), (.return_ (.enum "unused"))])
}

def corpusFunc_241 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncGeneratorStart",
  params := [{ name := "generator", ty := corpusType_130, optional := false }, { name := "generatorBody", ty := corpusType_138, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorState"))) (.enum "suspended-start"))), (.let_ "genContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.assign (.field (.var (.name "genContext")) (.str "Generator")) (.ref (.var (.name "generator")))), (.let_ "closure" (.clo "AsyncGeneratorStart:clo0" ["generatorBody"])), (.assign (.field (.var (.name "genContext")) (.str "__RESUME_CONT__")) (.cont "AsyncGeneratorStart:cont1")), (.assign (.field (.var (.name "generator")) (.str "AsyncGeneratorContext")) (.ref (.var (.name "genContext")))), (.assign (.field (.var (.name "generator")) (.str "AsyncGeneratorQueue")) (.list [])), (.return_ (.enum "unused"))])
}

def corpusFunc_242 : Func :=
{
  main := false,
  kind := .clo,
  name := "AsyncGeneratorStart:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.let_ "acGenContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.let_ "acGenerator" (.ref (.field (.var (.name "acGenContext")) (.str "Generator")))), (.if_ (.typeCheck (.ref (.var (.name "generatorBody"))) corpusType_114) (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "generatorBody"))) "Evaluation" []), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "result" (.ref (.var (.temp 1))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "generatorBody"))) corpusType_115)), (.call (.temp 2) (.ref (.var (.name "generatorBody"))) []), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "result" (.ref (.var (.temp 3))))]) false), (.assert (.yet "If we return here, the async generator either threw an exception or performed either an implicit or explicit return")), (.pop (.temp 4) (.ref (.var (.global "EXECUTION_STACK"))) true), (.assign (.field (.var (.name "acGenerator")) (.str "AsyncGeneratorState")) (.enum "draining-queue")), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal"))) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [.undef]), (.assign (.var (.name "result")) (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "return"))) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.field (.var (.name "result")) (.str "Value")))]), (.assign (.var (.name "result")) (.ref (.var (.temp 6))))]) (.seq []) false), (.call (.temp 7) (.clo "AsyncGeneratorCompleteStep" []) [(.ref (.var (.name "acGenerator"))), (.ref (.var (.name "result"))), (.bool true)]), (.call (.temp 8) (.clo "AsyncGeneratorDrainQueue" []) [(.ref (.var (.name "acGenerator")))]), (.call (.temp 9) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_4) (.return_ (.ref (.var (.temp 9)))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_243 : Func :=
{
  main := false,
  kind := .cont,
  name := "AsyncGeneratorStart:cont1",
  params := [],
  retTy := corpusType_8,
  body := (.seq [(.call (.temp 0) (.ref (.var (.name "closure"))) []), (.pop (.temp 1) (.ref (.field (.var (.name "genContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 2) (.ref (.var (.temp 1))) [(.ref (.var (.temp 0)))])])
}

def corpusFunc_244 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncGeneratorUnwrapYieldResumption",
  params := [{ name := "resumptionValue", ty := corpusType_4, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.unary .not (.binary .and (.typeCheck (.ref (.var (.name "resumptionValue"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "resumptionValue")) (.str "Type"))) (.enum "return")))) (.seq [(.assert (.typeCheck (.ref (.var (.name "resumptionValue"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "resumptionValue"))) corpusType_5) (.return_ (.ref (.var (.name "resumptionValue")))) (.return_ (.ref (.var (.name "resumptionValue")))) false)]) (.seq []) false), (.call (.temp 0) (.clo "Await" []) [(.ref (.field (.var (.name "resumptionValue")) (.str "Value")))]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "awaited" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "awaited"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "awaited")) (.str "Type"))) (.enum "throw"))) (.seq [(.assert (.typeCheck (.ref (.var (.name "awaited"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "awaited"))) corpusType_5) (.return_ (.ref (.var (.name "awaited")))) (.return_ (.ref (.var (.name "awaited")))) false)]) (.seq []) false), (.assert (.binary .and (.typeCheck (.ref (.var (.name "awaited"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "awaited")) (.str "Type"))) (.enum "normal")))), (.call (.temp 2) (.clo "ReturnCompletion" []) [(.ref (.field (.var (.name "awaited")) (.str "Value")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_245 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncGeneratorValidate",
  params := [{ name := "generator", ty := corpusType_11, optional := false }, { name := "generatorBrand", ty := corpusType_137, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "generator"))), (.str "AsyncGeneratorContext")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "generator"))), (.str "AsyncGeneratorState")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "generator"))), (.str "AsyncGeneratorQueue")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "generator")) (.str "GeneratorBrand"))) (.ref (.var (.name "generatorBrand"))))) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_246 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncGeneratorYield",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "genContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.assert (.typeCheck (.ref (.var (.name "genContext"))) corpusType_140)), (.let_ "generator" (.ref (.field (.var (.name "genContext")) (.str "Generator")))), (.call (.temp 0) (.clo "GetGeneratorKind" []) []), (.assert (.binary .eq (.ref (.var (.temp 0))) (.enum "async"))), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "value")))]), (.let_ "completion" (.ref (.var (.temp 1)))), (.assert (.binary .lt (.math { num := 1, den := 1 }) (.sizeOf (.ref (.var (.global "EXECUTION_STACK")))))), (.let_ "previousContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 1, den := 1 })))), (.let_ "previousRealm" (.ref (.field (.var (.name "previousContext")) (.str "Realm")))), (.call (.temp 2) (.clo "AsyncGeneratorCompleteStep" []) [(.ref (.var (.name "generator"))), (.ref (.var (.name "completion"))), (.bool false), (.ref (.var (.name "previousRealm")))]), (.let_ "queue" (.ref (.field (.var (.name "generator")) (.str "AsyncGeneratorQueue")))), (.if_ (.unary .not (.binary .eq (.sizeOf (.ref (.var (.name "queue")))) (.math { num := 0, den := 1 }))) (.seq [.nop, (.let_ "toYield" (.ref (.field (.var (.name "queue")) (.math { num := 0, den := 1 })))), (.call (.temp 3) (.clo "Completion" []) [(.ref (.field (.var (.name "toYield")) (.str "Completion")))]), (.let_ "resumptionValue" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "AsyncGeneratorUnwrapYieldResumption" []) [(.ref (.var (.name "resumptionValue")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)]) (.seq []) false), (.assign (.field (.var (.name "generator")) (.str "AsyncGeneratorState")) (.enum "suspended-yield")), (.pop (.temp 5) (.ref (.var (.global "EXECUTION_STACK"))) true), (.let_ "callerContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.assign (.field (.var (.name "genContext")) (.str "__RESUME_CONT__")) (.cont "AsyncGeneratorYield:cont0")), (.pop (.temp 6) (.ref (.field (.var (.name "genContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 7) (.ref (.var (.temp 6))) [.undef])])
}

def corpusFunc_247 : Func :=
{
  main := false,
  kind := .cont,
  name := "AsyncGeneratorYield:cont0",
  params := [{ name := "resumptionValue", ty := corpusType_17, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.assert (.binary .eq (.ref (.var (.name "genContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 }))))), (.call (.temp 0) (.clo "AsyncGeneratorUnwrapYieldResumption" []) [(.ref (.var (.name "resumptionValue")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_248 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncIteratorClose",
  params := [{ name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "completion", ty := corpusType_4, optional := false }],
  retTy := corpusType_4,
  body := (.seq [(.assert (.typeCheck (.ref (.field (.var (.name "iteratorRecord")) (.str "Iterator"))) corpusType_0)), (.let_ "iterator" (.ref (.field (.var (.name "iteratorRecord")) (.str "Iterator")))), (.call (.temp 0) (.clo "GetMethod" []) [(.ref (.var (.name "iterator"))), (.str "return")]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "innerResult" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "innerResult")) (.str "Type"))) (.enum "normal"))) (.seq [(.let_ "return" (.ref (.field (.var (.name "innerResult")) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.name "return"))) .undef) (.seq [(.assert (.typeCheck (.ref (.var (.name "completion"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "completion"))) corpusType_5) (.return_ (.ref (.var (.name "completion")))) (.return_ (.ref (.var (.name "completion")))) false)]) (.seq []) false), (.call (.temp 2) (.clo "Call" []) [(.ref (.var (.name "return"))), (.ref (.var (.name "iterator")))]), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.assign (.var (.name "innerResult")) (.ref (.var (.temp 3)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "innerResult")) (.str "Type"))) (.enum "normal"))) (.seq [(.call (.temp 4) (.clo "Await" []) [(.ref (.field (.var (.name "innerResult")) (.str "Value")))]), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.assign (.var (.name "innerResult")) (.ref (.var (.temp 5))))]) (.seq []) false)]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "throw"))) (.seq [(.assert (.typeCheck (.ref (.var (.name "completion"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "completion"))) corpusType_5) (.return_ (.ref (.var (.name "completion")))) (.return_ (.ref (.var (.name "completion")))) false)]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "innerResult")) (.str "Type"))) (.enum "throw"))) (.seq [(.assert (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_5) (.return_ (.ref (.var (.name "innerResult")))) (.return_ (.ref (.var (.name "innerResult")))) false)]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.field (.var (.name "innerResult")) (.str "Value"))) corpusType_0)) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "completion"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "completion"))) corpusType_5) (.return_ (.ref (.var (.name "completion")))) (.return_ (.ref (.var (.name "completion")))) false)])
}

def corpusFunc_249 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncMethod[0,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_141, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_250 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncMethod[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_141, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsArguments" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_251 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncMethod[0,0].HasDirectSuper",
  params := [{ name := "this", ty := corpusType_141, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_252 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncMethod[0,0].MethodDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_141, optional := false }, { name := "object", ty := corpusType_0, optional := false }, { name := "enumerable", ty := corpusType_19, optional := false }],
  retTy := corpusType_136,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "propKey" (.ref (.var (.temp 0)))), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MakeMethod" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "object")))]), (.call (.temp 3) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "propKey")))]), (.call (.temp 4) (.clo "DefineMethodProperty" []) [(.ref (.var (.name "object"))), (.ref (.var (.name "propKey"))), (.ref (.var (.name "closure"))), (.ref (.var (.name "enumerable")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_253 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncMethod[0,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_141, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PrivateBoundIdentifiers" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_254 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncMethod[0,0].PropName",
  params := [{ name := "this", ty := corpusType_141, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_255 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncModuleExecutionFulfilled",
  params := [{ name := "module", ty := corpusType_142, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated")) (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "module")) (.str "EvaluationError"))) (.enum "empty")))), (.return_ (.enum "unused"))]) (.seq []) false), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating-async"))), (.assert (.typeCheck (.ref (.field (.var (.name "module")) (.str "AsyncEvaluationOrder"))) corpusType_23)), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "EvaluationError"))) (.enum "empty"))), (.assign (.field (.var (.name "module")) (.str "AsyncEvaluationOrder")) (.enum "done")), (.assign (.field (.var (.name "module")) (.str "Status")) (.enum "evaluated")), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "module")) (.str "TopLevelCapability"))) (.enum "empty"))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "CycleRoot"))) (.ref (.var (.name "module"))))), (.call (.temp 0) (.clo "Call" []) [(.ref (.field (.field (.var (.name "module")) (.str "TopLevelCapability")) (.str "Resolve"))), .undef, (.list [.undef])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value"))))]) (.seq []) false), (.let_ "execList" (.list [])), (.call (.temp 1) (.clo "GatherAvailableAncestors" []) [(.ref (.var (.name "module"))), (.ref (.var (.name "execList")))]), (.assert (.yet "All elements of _execList_ have their [[AsyncEvaluationOrder]] field set to an integer, [[PendingAsyncDependencies]] field set to 0, and [[EvaluationError]] field set to ~empty~")), (.expr (.yet "Let _sortedExecList_ be a List whose elements are the elements of _execList_, sorted by their [[AsyncEvaluationOrder]] field in ascending order.")), (.assign (.var (.temp 3)) (.ref (.var (.name "sortedExecList")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "m" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.if_ (.typeCheck (.ref (.var (.name "m"))) corpusType_142) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "m")) (.str "Status"))) (.enum "evaluated")) (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "m")) (.str "EvaluationError"))) (.enum "empty"))))]) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "m")) (.str "HasTLA"))) (.bool true)) (.seq [(.call (.temp 4) (.clo "ExecuteAsyncModule" []) [(.ref (.var (.name "m")))])]) (.seq [(.call (.temp 5) (.ref (.field (.var (.name "m")) (.str "ExecuteModule"))) [(.ref (.var (.name "m")))]), (.call (.temp 6) (.clo "Completion" []) [(.ref (.var (.temp 5)))]), (.let_ "result" (.ref (.var (.temp 6)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 7) (.clo "AsyncModuleExecutionRejected" []) [(.ref (.var (.name "m"))), (.ref (.field (.var (.name "result")) (.str "Value")))])]) (.seq [(.assign (.field (.var (.name "m")) (.str "AsyncEvaluationOrder")) (.enum "done")), (.assign (.field (.var (.name "m")) (.str "Status")) (.enum "evaluated")), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "m")) (.str "TopLevelCapability"))) (.enum "empty"))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "m")) (.str "CycleRoot"))) (.ref (.var (.name "m"))))), (.call (.temp 8) (.clo "Call" []) [(.ref (.field (.field (.var (.name "m")) (.str "TopLevelCapability")) (.str "Resolve"))), .undef, (.list [.undef])]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_6)), (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value"))))]) (.seq []) false)]) false)]) false)]) false)]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "unused"))])
}

def corpusFunc_256 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncModuleExecutionRejected",
  params := [{ name := "module", ty := corpusType_142, optional := false }, { name := "error", ty := corpusType_11, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluated")) (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "module")) (.str "EvaluationError"))) (.enum "empty")))), (.return_ (.enum "unused"))]) (.seq []) false), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating-async"))), (.assert (.typeCheck (.ref (.field (.var (.name "module")) (.str "AsyncEvaluationOrder"))) corpusType_23)), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "EvaluationError"))) (.enum "empty"))), (.call (.temp 0) (.clo "ThrowCompletion" []) [(.ref (.var (.name "error")))]), (.assign (.field (.var (.name "module")) (.str "EvaluationError")) (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "module")) (.str "Status")) (.enum "evaluated")), (.assign (.field (.var (.name "module")) (.str "AsyncEvaluationOrder")) (.enum "done")), .nop, (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "module")) (.str "TopLevelCapability"))) (.enum "empty"))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "CycleRoot"))) (.ref (.var (.name "module"))))), (.call (.temp 1) (.clo "Call" []) [(.ref (.field (.field (.var (.name "module")) (.str "TopLevelCapability")) (.str "Reject"))), .undef, (.list [(.ref (.var (.name "error")))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 3)) (.ref (.field (.var (.name "module")) (.str "AsyncParentModules")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "m" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.if_ (.typeCheck (.ref (.var (.name "m"))) corpusType_142) (.seq [(.call (.temp 4) (.clo "AsyncModuleExecutionRejected" []) [(.ref (.var (.name "m"))), (.ref (.var (.name "error")))])]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "unused"))])
}

def corpusFunc_257 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AtomEscape[0,0].CompileAtom",
  params := [{ name := "this", ty := corpusType_143, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CapturingGroupNumber" []), (.let_ "n" (.ref (.var (.temp 0)))), (.assert (.unary .not (.binary .lt (.ref (.field (.var (.name "rer")) (.str "CapturingGroupsCount"))) (.ref (.var (.name "n")))))), (.call (.temp 1) (.clo "BackreferenceMatcher" []) [(.ref (.var (.name "rer"))), (.list [(.ref (.var (.name "n")))]), (.ref (.var (.name "direction")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_258 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AtomEscape[1,0].CompileAtom",
  params := [{ name := "this", ty := corpusType_144, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "cs" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.field (.var (.name "rer")) (.str "UnicodeSets"))) (.bool false)) (.seq [(.expr (.yet "or if every CharSetElement of _cs_ consists of a single character (including if _cs_ is empty), return CharacterSetMatcher(_rer_, _cs_, *false*, _direction_)."))]) (.seq []) false), (.let_ "lm" (.list [])), (.expr (.yet "For each CharSetElement _s_ in _cs_ containing more than 1 character, iterating in descending order of length, do\n  1. Let _cs2_ be a one-element CharSet containing the last code point of _s_.\n  1. Let _m2_ be CharacterSetMatcher(_rer_, _cs2_, *false*, _direction_).\n  1. For each code point _c1_ in _s_, iterating backwards from its second-to-last code point, do\n    1. Let _cs1_ be a one-element CharSet containing _c1_.\n    1. Let _m1_ be CharacterSetMatcher(_rer_, _cs1_, *false*, _direction_).\n    1. Set _m2_ to MatchSequence(_m1_, _m2_, _direction_).\n  1. Append _m2_ to _lm_.")), (.expr (.yet "Let _singles_ be the CharSet containing every CharSetElement of _cs_ that consists of a single character.")), (.call (.temp 1) (.clo "CharacterSetMatcher" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "singles"))), (.bool false), (.ref (.var (.name "direction")))]), (.push (.ref (.var (.temp 1))) (.ref (.var (.name "lm"))) false), (.expr (.yet "If _cs_ contains the empty sequence of characters, append EmptyMatcher() to _lm_.")), (.expr (.yet "Let _m2_ be the last Matcher in _lm_.")), (.expr (.yet "For each Matcher _m1_ of _lm_, iterating backwards from its second-to-last element, do\n  1. Set _m2_ to MatchTwoAlternatives(_m1_, _m2_).")), (.return_ (.ref (.var (.name "m2"))))])
}

def corpusFunc_259 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AtomEscape[2,0].CompileAtom",
  params := [{ name := "this", ty := corpusType_145, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CharacterValue" []), (.let_ "cv" (.ref (.var (.temp 0)))), (.expr (.yet "Let _ch_ be the character whose character value is _cv_.")), (.expr (.yet "Let _A_ be a one-element CharSet containing the character _ch_.")), (.call (.temp 1) (.clo "CharacterSetMatcher" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "A"))), (.bool false), (.ref (.var (.name "direction")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_260 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AtomEscape[3,0].CompileAtom",
  params := [{ name := "this", ty := corpusType_146, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.call (.temp 0) (.clo "GroupSpecifiersThatMatch" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]), (.let_ "matchingGroupSpecifiers" (.ref (.var (.temp 0)))), (.let_ "parenIndices" (.list [])), (.assign (.var (.temp 2)) (.ref (.var (.name "matchingGroupSpecifiers")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "groupSpecifier" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.if_ (.typeCheck (.ref (.var (.name "groupSpecifier"))) corpusType_147) (.seq [(.call (.temp 3) (.clo "CountLeftCapturingParensBefore" []) [(.ref (.var (.name "groupSpecifier")))]), (.let_ "parenIndex" (.ref (.var (.temp 3)))), (.push (.ref (.var (.name "parenIndex"))) (.ref (.var (.name "parenIndices"))) false)]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.call (.temp 4) (.clo "BackreferenceMatcher" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "parenIndices"))), (.ref (.var (.name "direction")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_261 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Atom[0,0].CompileAtom",
  params := [{ name := "this", ty := corpusType_148, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.expr (.yet "Let _ch_ be the character matched by |PatternCharacter|.")), (.expr (.yet "Let _A_ be a one-element CharSet containing the character _ch_.")), (.call (.temp 0) (.clo "CharacterSetMatcher" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "A"))), (.bool false), (.ref (.var (.name "direction")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_262 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Atom[1,0].CompileAtom",
  params := [{ name := "this", ty := corpusType_149, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.call (.temp 0) (.clo "AllCharacters" []) [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "rer")) (.str "DotAll"))) (.bool true))) (.seq [(.expr (.yet "Remove from _A_ all characters corresponding to a code point on the right-hand side of the |LineTerminator| production."))]) (.seq []) false), (.call (.temp 1) (.clo "CharacterSetMatcher" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "A"))), (.bool false), (.ref (.var (.name "direction")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_263 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Atom[3,0].CompileAtom",
  params := [{ name := "this", ty := corpusType_150, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileCharacterClass" [(.ref (.var (.name "rer")))]), (.let_ "cc" (.ref (.var (.temp 0)))), (.let_ "cs" (.ref (.field (.var (.name "cc")) (.str "CharSet")))), (.if_ (.binary .eq (.ref (.field (.var (.name "rer")) (.str "UnicodeSets"))) (.bool false)) (.seq [(.expr (.yet "or if every CharSetElement of _cs_ consists of a single character (including if _cs_ is empty), return CharacterSetMatcher(_rer_, _cs_, _cc_.[[Invert]], _direction_)."))]) (.seq []) false), (.assert (.binary .eq (.ref (.field (.var (.name "cc")) (.str "Invert"))) (.bool false))), (.let_ "lm" (.list [])), (.expr (.yet "For each CharSetElement _s_ in _cs_ containing more than 1 character, iterating in descending order of length, do\n  1. Let _cs2_ be a one-element CharSet containing the last code point of _s_.\n  1. Let _m2_ be CharacterSetMatcher(_rer_, _cs2_, *false*, _direction_).\n  1. For each code point _c1_ in _s_, iterating backwards from its second-to-last code point, do\n    1. Let _cs1_ be a one-element CharSet containing _c1_.\n    1. Let _m1_ be CharacterSetMatcher(_rer_, _cs1_, *false*, _direction_).\n    1. Set _m2_ to MatchSequence(_m1_, _m2_, _direction_).\n  1. Append _m2_ to _lm_.")), (.expr (.yet "Let _singles_ be the CharSet containing every CharSetElement of _cs_ that consists of a single character.")), (.call (.temp 1) (.clo "CharacterSetMatcher" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "singles"))), (.bool false), (.ref (.var (.name "direction")))]), (.push (.ref (.var (.temp 1))) (.ref (.var (.name "lm"))) false), (.expr (.yet "If _cs_ contains the empty sequence of characters, append EmptyMatcher() to _lm_.")), (.expr (.yet "Let _m2_ be the last Matcher in _lm_.")), (.expr (.yet "For each Matcher _m1_ of _lm_, iterating backwards from its second-to-last element, do\n  1. Set _m2_ to MatchTwoAlternatives(_m1_, _m2_).")), (.return_ (.ref (.var (.name "m2"))))])
}

def corpusFunc_264 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Atom[4,0].CompileAtom",
  params := [{ name := "this", ty := corpusType_151, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.ref (.var (.name "direction")))]), (.let_ "m" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "CountLeftCapturingParensBefore" []) [(.ref (.var (.name "this")))]), (.let_ "parenIndex" (.ref (.var (.temp 1)))), (.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _direction_, _m_, and _parenIndex_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _d_ be a new MatcherContinuation with parameters (_y_) that captures _x_, _c_, _direction_, and _parenIndex_ and performs the following steps when called:\n    1. Assert: _y_ is a Match State.\n    1. Let _cap_ be a copy of _y_.[[Captures]].\n    1. Let _Input_ be _x_.[[Input]].\n    1. Let _xe_ be _x_.[[EndIndex]].\n    1. Let _ye_ be _y_.[[EndIndex]].\n    1. If _direction_ is ~forward~, then\n      1. Assert: _xe_ ≤ _ye_.\n      1. Let _r_ be the CaptureRange { [[StartIndex]]: _xe_, [[EndIndex]]: _ye_ }.\n    1. Else,\n      1. Assert: _direction_ is ~backward~.\n      1. Assert: _ye_ ≤ _xe_.\n      1. Let _r_ be the CaptureRange { [[StartIndex]]: _ye_, [[EndIndex]]: _xe_ }.\n    1. Set _cap_[_parenIndex_ + 1] to _r_.\n    1. Let _z_ be the MatchState { [[Input]]: _Input_, [[EndIndex]]: _ye_, [[Captures]]: _cap_ }.\n    1. Return _c_(_z_).\n  1. Return _m_(_x_, _d_)."))])
}

def corpusFunc_265 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Atom[4,1].CompileAtom",
  params := [{ name := "this", ty := corpusType_151, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "rer"))), (.ref (.var (.name "direction")))]), (.let_ "m" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "CountLeftCapturingParensBefore" []) [(.ref (.var (.name "this")))]), (.let_ "parenIndex" (.ref (.var (.temp 1)))), (.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _direction_, _m_, and _parenIndex_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _d_ be a new MatcherContinuation with parameters (_y_) that captures _x_, _c_, _direction_, and _parenIndex_ and performs the following steps when called:\n    1. Assert: _y_ is a Match State.\n    1. Let _cap_ be a copy of _y_.[[Captures]].\n    1. Let _Input_ be _x_.[[Input]].\n    1. Let _xe_ be _x_.[[EndIndex]].\n    1. Let _ye_ be _y_.[[EndIndex]].\n    1. If _direction_ is ~forward~, then\n      1. Assert: _xe_ ≤ _ye_.\n      1. Let _r_ be the CaptureRange { [[StartIndex]]: _xe_, [[EndIndex]]: _ye_ }.\n    1. Else,\n      1. Assert: _direction_ is ~backward~.\n      1. Assert: _ye_ ≤ _xe_.\n      1. Let _r_ be the CaptureRange { [[StartIndex]]: _ye_, [[EndIndex]]: _xe_ }.\n    1. Set _cap_[_parenIndex_ + 1] to _r_.\n    1. Let _z_ be the MatchState { [[Input]]: _Input_, [[EndIndex]]: _ye_, [[Captures]]: _cap_ }.\n    1. Return _c_(_z_).\n  1. Return _m_(_x_, _d_)."))])
}

def corpusFunc_266 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Atom[5,0].CompileAtom",
  params := [{ name := "this", ty := corpusType_152, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.let_ "addModifiers" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.let_ "removeModifiers" (.str "")), (.call (.temp 0) (.clo "CodePointsToString" []) [(.ref (.var (.name "addModifiers")))]), (.call (.temp 1) (.clo "UpdateModifiers" []) [(.ref (.var (.name "rer"))), (.ref (.var (.temp 0))), (.ref (.var (.name "removeModifiers")))]), (.let_ "modifiedRer" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "modifiedRer"))), (.ref (.var (.name "direction")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_267 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Atom[6,0].CompileAtom",
  params := [{ name := "this", ty := corpusType_153, optional := false }, { name := "rer", ty := corpusType_25, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.let_ "addModifiers" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.let_ "removeModifiers" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))), (.call (.temp 0) (.clo "CodePointsToString" []) [(.ref (.var (.name "addModifiers")))]), (.call (.temp 1) (.clo "CodePointsToString" []) [(.ref (.var (.name "removeModifiers")))]), (.call (.temp 2) (.clo "UpdateModifiers" []) [(.ref (.var (.name "rer"))), (.ref (.var (.temp 0))), (.ref (.var (.temp 1)))]), (.let_ "modifiedRer" (.ref (.var (.temp 2)))), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "CompileSubpattern" [(.ref (.var (.name "modifiedRer"))), (.ref (.var (.name "direction")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_268 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AtomicCompareExchangeInSharedBlock",
  params := [{ name := "block", ty := corpusType_154, optional := false }, { name := "byteIndexInBuffer", ty := corpusType_23, optional := false }, { name := "elementSize", ty := corpusType_22, optional := false }, { name := "expectedBytes", ty := corpusType_155, optional := false }, { name := "replacementBytes", ty := corpusType_155, optional := false }],
  retTy := corpusType_155,
  body := (.seq [(.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.let_ "execution" (.ref (.field (.var (.name "AR")) (.str "CandidateExecution")))), (.expr (.yet "Let _eventsRecord_ be the Agent Events Record of _execution_.[[EventsRecords]] whose [[AgentSignifier]] is AgentSignifier().")), (.expr (.yet "Let _rawBytesRead_ be a List of length _elementSize_ whose elements are nondeterministically chosen byte values.")), .nop, .nop, (.call (.temp 0) (.clo "ByteListEqual" []) [(.ref (.var (.name "rawBytesRead"))), (.ref (.var (.name "expectedBytes")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.expr (.yet "Let _second_ be a new read-modify-write modification function with parameters (_oldBytes_, _newBytes_) that captures nothing and performs the following steps atomically when called:\n  1. Return _newBytes_.")), (.let_ "event" (.record "ReadModifyWriteSharedMemory" [("Order", (.enum "seq-cst")), ("NoTear", (.bool true)), ("Block", (.ref (.var (.name "block")))), ("ByteIndex", (.ref (.var (.name "byteIndexInBuffer")))), ("ElementSize", (.ref (.var (.name "elementSize")))), ("Payload", (.ref (.var (.name "replacementBytes")))), ("ModifyOp", (.ref (.var (.name "second"))))]))]) (.seq [(.let_ "event" (.record "ReadSharedMemory" [("Order", (.enum "seq-cst")), ("NoTear", (.bool true)), ("Block", (.ref (.var (.name "block")))), ("ByteIndex", (.ref (.var (.name "byteIndexInBuffer")))), ("ElementSize", (.ref (.var (.name "elementSize"))))]))]) false), (.push (.ref (.var (.name "event"))) (.ref (.field (.var (.name "eventsRecord")) (.str "EventList"))) false), (.push (.record "ChosenValueRecord" [("Event", (.ref (.var (.name "event")))), ("ChosenValue", (.ref (.var (.name "rawBytesRead"))))]) (.ref (.field (.var (.name "execution")) (.str "ChosenValues"))) false), (.return_ (.ref (.var (.name "rawBytesRead"))))])
}

def corpusFunc_269 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AtomicReadModifyWrite",
  params := [{ name := "typedArray", ty := corpusType_11, optional := false }, { name := "index", ty := corpusType_11, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "op", ty := corpusType_156, optional := false }],
  retTy := corpusType_157,
  body := (.seq [(.call (.temp 0) (.clo "ValidateAtomicAccessOnIntegerTypedArray" []) [(.ref (.var (.name "typedArray"))), (.ref (.var (.name "index")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "byteIndexInBuffer" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.field (.var (.name "typedArray")) (.str "ContentType"))) (.enum "bigint")) (.seq [(.call (.temp 1) (.clo "ToBigInt" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 1))))]) (.seq [(.call (.temp 2) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "v" (.convert .toNumber (.ref (.var (.temp 2)))))]) false), (.call (.temp 3) (.clo "RevalidateAtomicAccess" []) [(.ref (.var (.name "typedArray"))), (.ref (.var (.name "byteIndexInBuffer")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "buffer" (.ref (.field (.var (.name "typedArray")) (.str "ViewedArrayBuffer")))), (.call (.temp 4) (.clo "TypedArrayElementType" []) [(.ref (.var (.name "typedArray")))]), (.let_ "elementType" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "GetModifySetValueInBuffer" []) [(.ref (.var (.name "buffer"))), (.ref (.var (.name "byteIndexInBuffer"))), (.ref (.var (.name "elementType"))), (.ref (.var (.name "v"))), (.ref (.var (.name "op")))]), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_270 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AttributeKey[0,0].PropName",
  params := [{ name := "this", ty := corpusType_158, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_271 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AttributeKey[1,0].PropName",
  params := [{ name := "this", ty := corpusType_159, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "SV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_272 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AvailableNamedTimeZoneIdentifiers",
  params := [],
  retTy := corpusType_160,
  body := (.seq [(.if_ (.yet "the implementation does not include local political rules for any time zones") (.seq [(.return_ (.list [(.record "TimeZoneIdentifierRecord" [("Identifier", (.str "UTC")), ("PrimaryIdentifier", (.str "UTC"))])]))]) (.seq []) false), (.expr (.yet "Let _identifiers_ be the List of unique available named time zone identifiers, sorted according to lexicographic code unit order.")), (.let_ "result" (.list [])), (.assign (.var (.temp 1)) (.ref (.var (.name "identifiers")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "identifier" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.let_ "primary" (.ref (.var (.name "identifier")))), (.if_ (.yet "_identifier_ is a non-primary time zone identifier in this implementation and _identifier_ is not *\"UTC\"*") (.seq [(.expr (.yet "Set _primary_ to the primary time zone identifier associated with _identifier_.")), .nop]) (.seq []) false), (.let_ "record" (.record "TimeZoneIdentifierRecord" [("Identifier", (.ref (.var (.name "identifier")))), ("PrimaryIdentifier", (.ref (.var (.name "primary"))))])), (.push (.ref (.var (.name "record"))) (.ref (.var (.name "result"))) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 2)) (.ref (.var (.name "result")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 4)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 4)))) (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 2)))))) (.seq [(.let_ "r" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 3)))))), (.assign (.var (.temp 4)) (.binary .and (.typeCheck (.ref (.var (.name "r"))) corpusType_161) (.binary .and (.binary .eq (.ref (.field (.var (.name "r")) (.str "Identifier"))) (.str "UTC")) (.binary .eq (.ref (.field (.var (.name "r")) (.str "PrimaryIdentifier"))) (.str "UTC"))))), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.assert (.ref (.var (.temp 4)))), (.return_ (.ref (.var (.name "result"))))])
}

def corpusFunc_273 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Await",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_162,
  body := (.seq [(.let_ "asyncContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.call (.temp 0) (.clo "PromiseResolve" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%"))), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "promise" (.ref (.var (.temp 0)))), (.let_ "fulfilledClosure" (.clo "Await:clo0" ["asyncContext"])), (.call (.temp 1) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "fulfilledClosure"))), (.math { num := 1, den := 1 }), (.str ""), (.list [])]), (.let_ "onFulfilled" (.ref (.var (.temp 1)))), (.let_ "rejectedClosure" (.clo "Await:clo1" ["asyncContext"])), (.call (.temp 2) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "rejectedClosure"))), (.math { num := 1, den := 1 }), (.str ""), (.list [])]), (.let_ "onRejected" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "PerformPromiseThen" []) [(.ref (.var (.name "promise"))), (.ref (.var (.name "onFulfilled"))), (.ref (.var (.name "onRejected")))]), (.pop (.temp 4) (.ref (.var (.global "EXECUTION_STACK"))) true), (.let_ "callerContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.assign (.field (.var (.name "asyncContext")) (.str "__RESUME_CONT__")) (.cont "Await:cont2")), (.pop (.temp 5) (.ref (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 6) (.ref (.var (.temp 5))) [(.enum "empty")])])
}

def corpusFunc_274 : Func :=
{
  main := false,
  kind := .clo,
  name := "Await:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "v") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "v"))]) (.let_ "v" .undef) false), (.let_ "prevContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), .nop, (.push (.ref (.var (.name "asyncContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "v")))]), (.if_ (.unary .not (.exists (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__")))) (.assign (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__")) (.list [])) (.seq []) false), (.push (.cont "Await:clo0:cont0") (.ref (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 0) (.ref (.field (.var (.name "asyncContext")) (.str "__RESUME_CONT__"))) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_275 : Func :=
{
  main := false,
  kind := .cont,
  name := "Await:clo0:cont0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.assert (.binary .and (.binary .eq (.ref (.var (.name "prevContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))) (.unary .not (.binary .eq (.ref (.var (.name "asyncContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 }))))))), (.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_276 : Func :=
{
  main := false,
  kind := .clo,
  name := "Await:clo1",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "reason") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "reason"))]) (.let_ "reason" .undef) false), (.let_ "prevContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), .nop, (.push (.ref (.var (.name "asyncContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.name "reason")))]), (.if_ (.unary .not (.exists (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__")))) (.assign (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__")) (.list [])) (.seq []) false), (.push (.cont "Await:clo1:cont0") (.ref (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 0) (.ref (.field (.var (.name "asyncContext")) (.str "__RESUME_CONT__"))) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_277 : Func :=
{
  main := false,
  kind := .cont,
  name := "Await:clo1:cont0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.assert (.binary .and (.binary .eq (.ref (.var (.name "prevContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))) (.unary .not (.binary .eq (.ref (.var (.name "asyncContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 }))))))), (.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_278 : Func :=
{
  main := false,
  kind := .cont,
  name := "Await:cont2",
  params := [{ name := "completion", ty := corpusType_17, optional := false }],
  retTy := corpusType_162,
  body := (.seq [(.assert (.yet "If control reaches here, then _asyncContext_ is the running execution context again")), (.if_ (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.return_ (.ref (.var (.name "completion")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "completion")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_279 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AwaitExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_163, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "Await" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_280 : Func :=
{
  main := false,
  kind := .absOp,
  name := "BackreferenceMatcher",
  params := [{ name := "rer", ty := corpusType_25, optional := false }, { name := "ns", ty := corpusType_164, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _rer_, _ns_, and _direction_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _Input_ be _x_.[[Input]].\n  1. Let _cap_ be _x_.[[Captures]].\n  1. Let _r_ be *undefined*.\n  1. For each integer _n_ of _ns_, do\n    1. If _cap_[_n_] is not *undefined*, then\n      1. Assert: _r_ is *undefined*.\n      1. Set _r_ to _cap_[_n_].\n  1. If _r_ is *undefined*, return _c_(_x_).\n  1. Let _e_ be _x_.[[EndIndex]].\n  1. Let _rs_ be _r_.[[StartIndex]].\n  1. Let _re_ be _r_.[[EndIndex]].\n  1. Let _len_ be _re_ - _rs_.\n  1. If _direction_ is ~forward~, let _f_ be _e_ + _len_.\n  1. Else, let _f_ be _e_ - _len_.\n  1. Let _InputLength_ be the number of elements in _Input_.\n  1. If _f_ < 0 or _f_ > _InputLength_, return ~failure~.\n  1. Let _g_ be min(_e_, _f_).\n  1. If there exists an integer _i_ in the interval from 0 (inclusive) to _len_ (exclusive) such that Canonicalize(_rer_, _Input_[_rs_ + _i_]) is not Canonicalize(_rer_, _Input_[_g_ + _i_]), return ~failure~.\n  1. Let _y_ be the MatchState { [[Input]]: _Input_, [[EndIndex]]: _f_, [[Captures]]: _cap_ }.\n  1. Return _c_(_y_)."))])
}

def corpusFunc_281 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::add",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.return_ (.binary .add (.ref (.var (.name "x"))) (.ref (.var (.name "y")))))])
}

def corpusFunc_282 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::bitwiseAND",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.call (.temp 0) (.clo "BigIntBitwiseOp" []) [(.str "&"), (.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_283 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::bitwiseNOT",
  params := [{ name := "x", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.return_ (.binary .sub (.unary .neg (.ref (.var (.name "x")))) (.bigint 1)))])
}

def corpusFunc_284 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::bitwiseOR",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.call (.temp 0) (.clo "BigIntBitwiseOp" []) [(.str "|"), (.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_285 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::bitwiseXOR",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.call (.temp 0) (.clo "BigIntBitwiseOp" []) [(.str "^"), (.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_286 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::divide",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_165,
  body := (.seq [(.if_ (.binary .equal (.ref (.var (.name "y"))) (.bigint 0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "quotient" (.binary .div (.convert .toMath (.ref (.var (.name "x")))) (.convert .toMath (.ref (.var (.name "y")))))), (.assign (.var (.temp 2)) (.ref (.var (.name "quotient")))), (.if_ (.binary .lt (.ref (.var (.temp 2))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 2)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 2))))))) (.assign (.var (.temp 2)) (.unary .floor (.ref (.var (.temp 2))))) false), (.assign (.var (.temp 3)) (.convert .toBigInt (.ref (.var (.temp 2))))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_287 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::equal",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .equal (.convert .toMath (.ref (.var (.name "x")))) (.convert .toMath (.ref (.var (.name "y"))))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_288 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::exponentiate",
  params := [{ name := "base", ty := corpusType_41, optional := false }, { name := "exponent", ty := corpusType_41, optional := false }],
  retTy := corpusType_165,
  body := (.seq [(.if_ (.binary .lt (.ref (.var (.name "exponent"))) (.bigint 0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "base"))) (.bigint 0)) (.binary .eq (.ref (.var (.name "exponent"))) (.bigint 0))) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.bigint 1)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.binary .pow (.ref (.var (.name "base"))) (.ref (.var (.name "exponent"))))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_289 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::leftShift",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.return_ (.binary .lshift (.ref (.var (.name "x"))) (.ref (.var (.name "y")))))])
}

def corpusFunc_290 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::lessThan",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .lt (.convert .toMath (.ref (.var (.name "x")))) (.convert .toMath (.ref (.var (.name "y"))))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_291 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::multiply",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.return_ (.binary .mul (.ref (.var (.name "x"))) (.ref (.var (.name "y")))))])
}

def corpusFunc_292 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::remainder",
  params := [{ name := "n", ty := corpusType_41, optional := false }, { name := "d", ty := corpusType_41, optional := false }],
  retTy := corpusType_165,
  body := (.seq [(.if_ (.binary .equal (.ref (.var (.name "d"))) (.bigint 0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .equal (.ref (.var (.name "n"))) (.bigint 0)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.bigint 0)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.let_ "quotient" (.binary .div (.convert .toMath (.ref (.var (.name "n")))) (.convert .toMath (.ref (.var (.name "d")))))), (.assign (.var (.temp 3)) (.ref (.var (.name "quotient")))), (.if_ (.binary .lt (.ref (.var (.temp 3))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 3)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 3))))))) (.assign (.var (.temp 3)) (.unary .floor (.ref (.var (.temp 3))))) false), (.let_ "q" (.convert .toBigInt (.ref (.var (.temp 3))))), (.assign (.var (.temp 4)) (.binary .sub (.ref (.var (.name "n"))) (.binary .mul (.ref (.var (.name "d"))) (.ref (.var (.name "q")))))), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_293 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::signedRightShift",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.call (.temp 0) (.clo "BigInt::leftShift" []) [(.ref (.var (.name "x"))), (.unary .neg (.ref (.var (.name "y"))))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_294 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::subtract",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.return_ (.binary .sub (.ref (.var (.name "x"))) (.ref (.var (.name "y")))))])
}

def corpusFunc_295 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::toString",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "radix", ty := corpusType_166, optional := true }],
  retTy := corpusType_21,
  body := (.seq [(.if_ (.exists (.var (.name "radix"))) (.return_ (.convert (.toStr (some (.ref (.var (.name "radix"))))) (.ref (.var (.name "x"))))) (.seq []) false), (.return_ (.convert (.toStr none) (.ref (.var (.name "x")))))])
}

def corpusFunc_296 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::unaryMinus",
  params := [{ name := "x", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.if_ (.binary .equal (.ref (.var (.name "x"))) (.bigint 0)) (.seq [(.return_ (.bigint 0))]) (.seq []) false), (.return_ (.unary .neg (.ref (.var (.name "x")))))])
}

def corpusFunc_297 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "BigInt::unsignedRightShift",
  params := [{ name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_167,
  body := (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_298 : Func :=
{
  main := false,
  kind := .absOp,
  name := "BigIntBitwiseOp",
  params := [{ name := "op", ty := corpusType_168, optional := false }, { name := "x", ty := corpusType_41, optional := false }, { name := "y", ty := corpusType_41, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.assign (.var (.name "x")) (.convert .toMath (.ref (.var (.name "x"))))), (.assign (.var (.name "y")) (.convert .toMath (.ref (.var (.name "y"))))), (.let_ "result" (.math { num := 0, den := 1 })), (.let_ "shift" (.math { num := 0, den := 1 })), (.while_ (.unary .not (.binary .and (.binary .or (.binary .equal (.ref (.var (.name "x"))) (.math { num := 0, den := 1 })) (.binary .equal (.ref (.var (.name "x"))) (.unary .neg (.math { num := 1, den := 1 })))) (.binary .or (.binary .equal (.ref (.var (.name "y"))) (.math { num := 0, den := 1 })) (.binary .equal (.ref (.var (.name "y"))) (.unary .neg (.math { num := 1, den := 1 })))))) (.seq [(.let_ "xDigit" (.math { num := 0, den := 1 })), (.if_ (.unary .not (.binary .equal (.binary .mod (.ref (.var (.name "x"))) (.math { num := 2, den := 1 })) (.math { num := 0, den := 1 }))) (.assign (.var (.name "xDigit")) (.math { num := 1, den := 1 })) (.seq []) false), (.let_ "yDigit" (.math { num := 0, den := 1 })), (.if_ (.unary .not (.binary .equal (.binary .mod (.ref (.var (.name "y"))) (.math { num := 2, den := 1 })) (.math { num := 0, den := 1 }))) (.assign (.var (.name "yDigit")) (.math { num := 1, den := 1 })) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "op"))) (.str "&")) (.seq [(.call (.temp 0) (.clo "BinaryAnd" []) [(.ref (.var (.name "xDigit"))), (.ref (.var (.name "yDigit")))]), (.assign (.var (.name "result")) (.binary .add (.ref (.var (.name "result"))) (.binary .mul (.binary .pow (.math { num := 2, den := 1 }) (.ref (.var (.name "shift")))) (.ref (.var (.temp 0))))))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "op"))) (.str "|")) (.seq [(.call (.temp 1) (.clo "BinaryOr" []) [(.ref (.var (.name "xDigit"))), (.ref (.var (.name "yDigit")))]), (.assign (.var (.name "result")) (.binary .add (.ref (.var (.name "result"))) (.binary .mul (.binary .pow (.math { num := 2, den := 1 }) (.ref (.var (.name "shift")))) (.ref (.var (.temp 1))))))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "op"))) (.str "^"))), (.call (.temp 2) (.clo "BinaryXor" []) [(.ref (.var (.name "xDigit"))), (.ref (.var (.name "yDigit")))]), (.assign (.var (.name "result")) (.binary .add (.ref (.var (.name "result"))) (.binary .mul (.binary .pow (.math { num := 2, den := 1 }) (.ref (.var (.name "shift")))) (.ref (.var (.temp 2))))))]) false)]) false), (.assign (.var (.name "shift")) (.binary .add (.ref (.var (.name "shift"))) (.math { num := 1, den := 1 }))), (.assign (.var (.name "x")) (.binary .div (.binary .sub (.ref (.var (.name "x"))) (.ref (.var (.name "xDigit")))) (.math { num := 2, den := 1 }))), (.assign (.var (.name "y")) (.binary .div (.binary .sub (.ref (.var (.name "y"))) (.ref (.var (.name "yDigit")))) (.math { num := 2, den := 1 })))])), (.let_ "xSignDigit" (.math { num := 0, den := 1 })), (.if_ (.unary .not (.binary .equal (.binary .mod (.ref (.var (.name "x"))) (.math { num := 2, den := 1 })) (.math { num := 0, den := 1 }))) (.assign (.var (.name "xSignDigit")) (.math { num := 1, den := 1 })) (.seq []) false), (.let_ "ySignDigit" (.math { num := 0, den := 1 })), (.if_ (.unary .not (.binary .equal (.binary .mod (.ref (.var (.name "y"))) (.math { num := 2, den := 1 })) (.math { num := 0, den := 1 }))) (.assign (.var (.name "ySignDigit")) (.math { num := 1, den := 1 })) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "op"))) (.str "&")) (.seq [(.call (.temp 3) (.clo "BinaryAnd" []) [(.ref (.var (.name "xSignDigit"))), (.ref (.var (.name "ySignDigit")))]), (.let_ "tmp" (.ref (.var (.temp 3))))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "op"))) (.str "|")) (.seq [(.call (.temp 4) (.clo "BinaryOr" []) [(.ref (.var (.name "xSignDigit"))), (.ref (.var (.name "ySignDigit")))]), (.let_ "tmp" (.ref (.var (.temp 4))))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "op"))) (.str "^"))), (.call (.temp 5) (.clo "BinaryXor" []) [(.ref (.var (.name "xSignDigit"))), (.ref (.var (.name "ySignDigit")))]), (.let_ "tmp" (.ref (.var (.temp 5))))]) false)]) false), (.if_ (.unary .not (.binary .equal (.ref (.var (.name "tmp"))) (.math { num := 0, den := 1 }))) (.seq [(.assign (.var (.name "result")) (.binary .sub (.ref (.var (.name "result"))) (.binary .pow (.math { num := 2, den := 1 }) (.ref (.var (.name "shift")))))), .nop]) (.seq []) false), (.return_ (.convert .toBigInt (.ref (.var (.name "result")))))])
}

def corpusFunc_299 : Func :=
{
  main := false,
  kind := .absOp,
  name := "BinaryAnd",
  params := [{ name := "x", ty := corpusType_169, optional := false }, { name := "y", ty := corpusType_169, optional := false }],
  retTy := corpusType_169,
  body := (.seq [(.if_ (.binary .and (.binary .equal (.ref (.var (.name "x"))) (.math { num := 1, den := 1 })) (.binary .equal (.ref (.var (.name "y"))) (.math { num := 1, den := 1 }))) (.seq [(.return_ (.math { num := 1, den := 1 }))]) (.seq []) false), (.return_ (.math { num := 0, den := 1 }))])
}

end EsmetaIR
