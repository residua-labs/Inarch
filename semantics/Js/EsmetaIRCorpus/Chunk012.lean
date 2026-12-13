import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_1200 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[1,0].Contains",
  params := [{ name := "this", ty := corpusType_471, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1201 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[1,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_471, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1202 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[1,0].InstantiateFunctionObject",
  params := [{ name := "this", ty := corpusType_471, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateGeneratorFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1203 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[1,0].InstantiateGeneratorFunctionObject",
  params := [{ name := "this", ty := corpusType_471, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "F" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.str "default")]), (.call (.temp 2) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.return_ (.ref (.var (.name "F"))))])
}

def corpusFunc_1204 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[1,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_471, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1205 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,0].Contains",
  params := [{ name := "this", ty := corpusType_472, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1206 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_472, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1207 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_472, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateGeneratorFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1208 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,0].HasName",
  params := [{ name := "this", ty := corpusType_472, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1209 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,0].InstantiateGeneratorFunctionExpression",
  params := [{ name := "this", ty := corpusType_472, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "name")))) (.seq [(.assign (.var (.name "name")) (.str ""))]) (.seq []) false), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.call (.temp 2) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "closure"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_1210 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_472, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_1211 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,0].NamedEvaluation",
  params := [{ name := "this", ty := corpusType_472, optional := false }, { name := "name", ty := corpusType_72, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateGeneratorFunctionExpression" [(.ref (.var (.name "name")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1212 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,1].Contains",
  params := [{ name := "this", ty := corpusType_472, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1213 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,1].ContainsArguments",
  params := [{ name := "this", ty := corpusType_472, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1214 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_472, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateGeneratorFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1215 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,1].HasName",
  params := [{ name := "this", ty := corpusType_472, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_1216 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,1].InstantiateGeneratorFunctionExpression",
  params := [{ name := "this", ty := corpusType_472, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.assert (.unary .not (.exists (.var (.name "name"))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.assign (.var (.name "name")) (.ref (.var (.temp 0)))), (.let_ "outerEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 1) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "outerEnv")))]), (.let_ "funcEnv" (.ref (.var (.temp 1)))), (.call (.temp 2) (.ref (.field (.var (.name "funcEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "funcEnv"))), (.ref (.var (.name "name"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 3) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "funcEnv"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.call (.temp 5) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "closure"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))), (.call (.temp 7) (.ref (.field (.var (.name "funcEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "funcEnv"))), (.ref (.var (.name "name"))), (.ref (.var (.name "closure")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_6)), (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_1217 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorExpression[0,1].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_472, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_1218 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorMethod[0,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_473, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1219 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorMethod[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_473, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsArguments" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1220 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorMethod[0,0].HasDirectSuper",
  params := [{ name := "this", ty := corpusType_473, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1221 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorMethod[0,0].MethodDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_473, optional := false }, { name := "object", ty := corpusType_0, optional := false }, { name := "enumerable", ty := corpusType_19, optional := false }],
  retTy := corpusType_136,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "propKey" (.ref (.var (.temp 0)))), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MakeMethod" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "object")))]), (.call (.temp 3) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "propKey")))]), (.call (.temp 4) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "closure"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.call (.temp 6) (.clo "DefineMethodProperty" []) [(.ref (.var (.name "object"))), (.ref (.var (.name "propKey"))), (.ref (.var (.name "closure"))), (.ref (.var (.name "enumerable")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)])
}

def corpusFunc_1222 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorMethod[0,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_473, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PrivateBoundIdentifiers" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1223 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorMethod[0,0].PropName",
  params := [{ name := "this", ty := corpusType_473, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1224 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GeneratorResume",
  params := [{ name := "generator", ty := corpusType_11, optional := false }, { name := "value", ty := corpusType_474, optional := false }, { name := "generatorBrand", ty := corpusType_137, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "GeneratorValidate" []) [(.ref (.var (.name "generator"))), (.ref (.var (.name "generatorBrand")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "state" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "state"))) (.enum "completed")) (.seq [(.call (.temp 1) (.clo "CreateIteratorResultObject" []) [.undef, (.bool true)]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.assert (.binary .or (.binary .eq (.ref (.var (.name "state"))) (.enum "suspended-start")) (.binary .eq (.ref (.var (.name "state"))) (.enum "suspended-yield")))), (.let_ "genContext" (.ref (.field (.var (.name "generator")) (.str "GeneratorContext")))), (.let_ "methodContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), .nop, (.assign (.field (.var (.name "generator")) (.str "GeneratorState")) (.enum "executing")), (.push (.ref (.var (.name "genContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "value")))]), (.if_ (.unary .not (.exists (.field (.var (.name "genContext")) (.str "__RETURN_CONT__")))) (.assign (.field (.var (.name "genContext")) (.str "__RETURN_CONT__")) (.list [])) (.seq []) false), (.push (.cont "GeneratorResume:cont0") (.ref (.field (.var (.name "genContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 3) (.ref (.field (.var (.name "genContext")) (.str "__RESUME_CONT__"))) [(.ref (.var (.temp 4)))])])
}

def corpusFunc_1225 : Func :=
{
  main := false,
  kind := .cont,
  name := "GeneratorResume:cont0",
  params := [{ name := "result", ty := corpusType_17, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.assert (.binary .eq (.ref (.var (.name "methodContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 }))))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)])
}

def corpusFunc_1226 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GeneratorResumeAbrupt",
  params := [{ name := "generator", ty := corpusType_11, optional := false }, { name := "abruptCompletion", ty := corpusType_119, optional := false }, { name := "generatorBrand", ty := corpusType_137, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "GeneratorValidate" []) [(.ref (.var (.name "generator"))), (.ref (.var (.name "generatorBrand")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "state" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "state"))) (.enum "suspended-start")) (.seq [(.assign (.field (.var (.name "generator")) (.str "GeneratorState")) (.enum "completed")), .nop, (.assign (.var (.name "state")) (.enum "completed"))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "state"))) (.enum "completed")) (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "abruptCompletion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "abruptCompletion")) (.str "Type"))) (.enum "return"))) (.seq [(.call (.temp 1) (.clo "CreateIteratorResultObject" []) [(.ref (.field (.var (.name "abruptCompletion")) (.str "Value"))), (.bool true)]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "abruptCompletion"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "abruptCompletion"))) corpusType_5) (.return_ (.ref (.var (.name "abruptCompletion")))) (.return_ (.ref (.var (.name "abruptCompletion")))) false)]) (.seq []) false), (.assert (.binary .eq (.ref (.var (.name "state"))) (.enum "suspended-yield"))), (.let_ "genContext" (.ref (.field (.var (.name "generator")) (.str "GeneratorContext")))), (.let_ "methodContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), .nop, (.assign (.field (.var (.name "generator")) (.str "GeneratorState")) (.enum "executing")), (.push (.ref (.var (.name "genContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.if_ (.unary .not (.exists (.field (.var (.name "genContext")) (.str "__RETURN_CONT__")))) (.assign (.field (.var (.name "genContext")) (.str "__RETURN_CONT__")) (.list [])) (.seq []) false), (.push (.cont "GeneratorResumeAbrupt:cont0") (.ref (.field (.var (.name "genContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 3) (.ref (.field (.var (.name "genContext")) (.str "__RESUME_CONT__"))) [(.ref (.var (.name "abruptCompletion")))])])
}

def corpusFunc_1227 : Func :=
{
  main := false,
  kind := .cont,
  name := "GeneratorResumeAbrupt:cont0",
  params := [{ name := "result", ty := corpusType_17, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.assert (.binary .eq (.ref (.var (.name "methodContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 }))))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)])
}

def corpusFunc_1228 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GeneratorStart",
  params := [{ name := "generator", ty := corpusType_328, optional := false }, { name := "generatorBody", ty := corpusType_138, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "generator")) (.str "GeneratorState"))) (.enum "suspended-start"))), (.let_ "genContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.assign (.field (.var (.name "genContext")) (.str "Generator")) (.ref (.var (.name "generator")))), (.let_ "closure" (.clo "GeneratorStart:clo0" ["generatorBody"])), (.assign (.field (.var (.name "genContext")) (.str "__RESUME_CONT__")) (.cont "GeneratorStart:cont1")), (.assign (.field (.var (.name "generator")) (.str "GeneratorContext")) (.ref (.var (.name "genContext")))), (.return_ (.enum "unused"))])
}

def corpusFunc_1229 : Func :=
{
  main := false,
  kind := .clo,
  name := "GeneratorStart:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.let_ "acGenContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.let_ "acGenerator" (.ref (.field (.var (.name "acGenContext")) (.str "Generator")))), (.if_ (.typeCheck (.ref (.var (.name "generatorBody"))) corpusType_114) (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "generatorBody"))) "Evaluation" []), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "result" (.ref (.var (.temp 1))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "generatorBody"))) corpusType_115)), (.call (.temp 2) (.ref (.var (.name "generatorBody"))) []), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "result" (.ref (.var (.temp 3))))]) false), (.assert (.yet "If we return here, the generator either threw an exception or performed either an implicit or explicit return")), (.pop (.temp 4) (.ref (.var (.global "EXECUTION_STACK"))) true), (.assign (.field (.var (.name "acGenerator")) (.str "GeneratorState")) (.enum "completed")), .nop, (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal"))) (.seq [(.let_ "resultValue" .undef)]) (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "return"))) (.seq [(.let_ "resultValue" (.ref (.field (.var (.name "result")) (.str "Value"))))]) (.seq [(.assert (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "throw")))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)]) false)]) false), (.call (.temp 5) (.clo "CreateIteratorResultObject" []) [(.ref (.var (.name "resultValue"))), (.bool true)]), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_4) (.return_ (.ref (.var (.temp 6)))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_1230 : Func :=
{
  main := false,
  kind := .cont,
  name := "GeneratorStart:cont1",
  params := [],
  retTy := corpusType_8,
  body := (.seq [(.call (.temp 0) (.ref (.var (.name "closure"))) []), (.pop (.temp 1) (.ref (.field (.var (.name "genContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 2) (.ref (.var (.temp 1))) [(.ref (.var (.temp 0)))])])
}

def corpusFunc_1231 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GeneratorValidate",
  params := [{ name := "generator", ty := corpusType_11, optional := false }, { name := "generatorBrand", ty := corpusType_137, optional := false }],
  retTy := corpusType_475,
  body := (.seq [(.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "generator"))), (.str "GeneratorState")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "generator"))), (.str "GeneratorBrand")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "generator")) (.str "GeneratorBrand"))) (.ref (.var (.name "generatorBrand"))))) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.assert (.exists (.field (.var (.name "generator")) (.str "GeneratorContext")))), (.let_ "state" (.ref (.field (.var (.name "generator")) (.str "GeneratorState")))), (.if_ (.binary .eq (.ref (.var (.name "state"))) (.enum "executing")) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "state"))) corpusType_4) (.return_ (.ref (.var (.name "state")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "state")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1232 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GeneratorYield",
  params := [{ name := "iteratorResult", ty := corpusType_329, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "genContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.assert (.typeCheck (.ref (.var (.name "genContext"))) corpusType_140)), (.let_ "generator" (.ref (.field (.var (.name "genContext")) (.str "Generator")))), (.call (.temp 0) (.clo "GetGeneratorKind" []) []), (.assert (.binary .eq (.ref (.var (.temp 0))) (.enum "sync"))), (.assign (.field (.var (.name "generator")) (.str "GeneratorState")) (.enum "suspended-yield")), (.pop (.temp 1) (.ref (.var (.global "EXECUTION_STACK"))) true), (.let_ "callerContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.assign (.field (.var (.name "genContext")) (.str "__RESUME_CONT__")) (.cont "GeneratorYield:cont0")), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "iteratorResult")))]), (.pop (.temp 3) (.ref (.field (.var (.name "genContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 4) (.ref (.var (.temp 3))) [(.ref (.var (.temp 2)))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_139)), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1233 : Func :=
{
  main := false,
  kind := .cont,
  name := "GeneratorYield:cont0",
  params := [{ name := "resumptionValue", ty := corpusType_17, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.assert (.binary .eq (.ref (.var (.name "genContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 }))))), (.if_ (.typeCheck (.ref (.var (.name "resumptionValue"))) corpusType_4) (.return_ (.ref (.var (.name "resumptionValue")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "resumptionValue")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1234 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Get",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "Get"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1235 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetActiveScriptOrModule",
  params := [],
  retTy := corpusType_476,
  body := (.seq [(.if_ (.binary .eq (.sizeOf (.ref (.var (.global "EXECUTION_STACK")))) (.math { num := 0, den := 1 })) (.return_ .null) (.seq []) false), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .and (.binary .lt (.ref (.var (.name "idx"))) (.sizeOf (.ref (.var (.global "EXECUTION_STACK"))))) (.unary .not (.exists (.var (.name "ec"))))) (.seq [(.if_ (.unary .not (.binary .eq (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.ref (.var (.name "idx")))) (.str "ScriptOrModule"))) .null)) (.let_ "ec" (.ref (.field (.var (.global "EXECUTION_STACK")) (.ref (.var (.name "idx")))))) (.seq []) false), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))])), (.if_ (.unary .not (.exists (.var (.name "ec")))) (.return_ .null) (.seq []) false), (.return_ (.ref (.field (.var (.name "ec")) (.str "ScriptOrModule"))))])
}

def corpusFunc_1236 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetArrayBufferMaxByteLengthOption",
  params := [{ name := "options", ty := corpusType_11, optional := false }],
  retTy := corpusType_477,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "options"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "Get" []) [(.ref (.var (.name "options"))), (.str "maxByteLength")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "maxByteLength" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "maxByteLength"))) .undef) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "ToIndex" []) [(.ref (.var (.name "maxByteLength")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_1237 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetFunctionRealm",
  params := [{ name := "obj", ty := corpusType_2, optional := false }],
  retTy := corpusType_478,
  body := (.seq [(.if_ (.exists (.field (.var (.name "obj")) (.str "Realm"))) (.seq [(.assign (.var (.temp 0)) (.ref (.field (.var (.name "obj")) (.str "Realm")))), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "obj"))) corpusType_479) (.seq [(.let_ "boundTargetFunction" (.ref (.field (.var (.name "obj")) (.str "BoundTargetFunction")))), (.call (.temp 2) (.clo "GetFunctionRealm" []) [(.ref (.var (.name "boundTargetFunction")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "obj"))) corpusType_480) (.seq [(.call (.temp 3) (.clo "ValidateNonRevokedProxy" []) [(.ref (.var (.name "obj")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "proxyTarget" (.ref (.field (.var (.name "obj")) (.str "ProxyTarget")))), (.assert (.typeCheck (.ref (.var (.name "proxyTarget"))) corpusType_2)), (.call (.temp 4) (.clo "GetFunctionRealm" []) [(.ref (.var (.name "proxyTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)]) (.seq []) false), (.assign (.var (.temp 5)) (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1238 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetGeneratorKind",
  params := [],
  retTy := corpusType_481,
  body := (.seq [(.let_ "genContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.if_ (.unary .not (.exists (.field (.var (.name "genContext")) (.str "Generator")))) (.return_ (.enum "non-generator")) (.seq []) false), (.let_ "generator" (.ref (.field (.var (.name "genContext")) (.str "Generator")))), (.if_ (.exists (.field (.var (.name "generator")) (.str "AsyncGeneratorState"))) (.seq [(.return_ (.enum "async"))]) (.seq []) false), (.return_ (.enum "sync"))])
}

def corpusFunc_1239 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetGlobalObject",
  params := [],
  retTy := corpusType_0,
  body := (.seq [(.let_ "currentRealm" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), (.return_ (.ref (.field (.var (.name "currentRealm")) (.str "GlobalObject"))))])
}

def corpusFunc_1240 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetIdentifierReference",
  params := [{ name := "env", ty := corpusType_482, optional := false }, { name := "name", ty := corpusType_21, optional := false }, { name := "strict", ty := corpusType_19, optional := false }],
  retTy := corpusType_483,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "env"))) .null) (.seq [(.assign (.var (.temp 0)) (.record "ReferenceRecord" [("Base", (.enum "unresolvable")), ("ReferencedName", (.ref (.var (.name "name")))), ("Strict", (.ref (.var (.name "strict")))), ("ThisValue", (.enum "empty"))])), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.ref (.field (.var (.name "env")) (.str "HasBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "name")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "exists" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "exists"))) (.bool true)) (.seq [(.assign (.var (.temp 3)) (.record "ReferenceRecord" [("Base", (.ref (.var (.name "env")))), ("ReferencedName", (.ref (.var (.name "name")))), ("Strict", (.ref (.var (.name "strict")))), ("ThisValue", (.enum "empty"))])), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.let_ "outer" (.ref (.field (.var (.name "env")) (.str "OuterEnv")))), (.call (.temp 5) (.clo "GetIdentifierReference" []) [(.ref (.var (.name "outer"))), (.ref (.var (.name "name"))), (.ref (.var (.name "strict")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)])
}

def corpusFunc_1241 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetImportedModule",
  params := [{ name := "referrer", ty := corpusType_142, optional := false }, { name := "request", ty := corpusType_421, optional := false }],
  retTy := corpusType_327,
  body := (.seq [(.expr (.yet "Let _records_ be a List consisting of each LoadedModuleRequest Record _r_ of _referrer_.[[LoadedModules]] such that ModuleRequestsEqual(_r_, _request_) is *true*.")), (.assert (.yet "_records_ has exactly one element, since LoadRequestedModules has completed successfully on _referrer_ prior to invoking this abstract operation")), (.let_ "record" (.ref (.field (.var (.name "records")) (.math { num := 0, den := 1 })))), (.return_ (.ref (.field (.var (.name "record")) (.str "Module"))))])
}

def corpusFunc_1242 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetIterator",
  params := [{ name := "obj", ty := corpusType_11, optional := false }, { name := "kind", ty := corpusType_362, optional := false }],
  retTy := corpusType_484,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "async")) (.seq [(.call (.temp 0) (.clo "GetMethod" []) [(.ref (.var (.name "obj"))), (.ref (.field (.var (.global "SYMBOL")) (.str "asyncIterator")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "method" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "method"))) .undef) (.seq [(.call (.temp 1) (.clo "GetMethod" []) [(.ref (.var (.name "obj"))), (.ref (.field (.var (.global "SYMBOL")) (.str "iterator")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "syncMethod" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "syncMethod"))) .undef) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "GetIteratorFromMethod" []) [(.ref (.var (.name "obj"))), (.ref (.var (.name "syncMethod")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "syncIteratorRecord" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "CreateAsyncFromSyncIterator" []) [(.ref (.var (.name "syncIteratorRecord")))]), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false)]) (.seq [(.call (.temp 7) (.clo "GetMethod" []) [(.ref (.var (.name "obj"))), (.ref (.field (.var (.global "SYMBOL")) (.str "iterator")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "method" (.ref (.var (.temp 7))))]) false), (.if_ (.binary .eq (.ref (.var (.name "method"))) .undef) (.seq [(.call (.temp 8) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 9) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.call (.temp 10) (.clo "GetIteratorFromMethod" []) [(.ref (.var (.name "obj"))), (.ref (.var (.name "method")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.return_ (.ref (.var (.temp 10)))) false)])
}

def corpusFunc_1243 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetIteratorDirect",
  params := [{ name := "obj", ty := corpusType_0, optional := false }],
  retTy := corpusType_484,
  body := (.seq [(.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "obj"))), (.str "next")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "nextMethod" (.ref (.var (.temp 0)))), (.let_ "iteratorRecord" (.record "IteratorRecord" [("Iterator", (.ref (.var (.name "obj")))), ("NextMethod", (.ref (.var (.name "nextMethod")))), ("Done", (.bool false))])), (.if_ (.typeCheck (.ref (.var (.name "iteratorRecord"))) corpusType_4) (.return_ (.ref (.var (.name "iteratorRecord")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "iteratorRecord")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1244 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetIteratorFlattenable",
  params := [{ name := "obj", ty := corpusType_11, optional := false }, { name := "primitiveHandling", ty := corpusType_485, optional := false }],
  retTy := corpusType_484,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "obj"))) corpusType_0)) (.seq [(.if_ (.binary .eq (.ref (.var (.name "primitiveHandling"))) (.enum "reject-primitives")) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assert (.binary .eq (.ref (.var (.name "primitiveHandling"))) (.enum "iterate-string-primitives"))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "obj"))) corpusType_21)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false)]) (.seq []) false), (.call (.temp 4) (.clo "GetMethod" []) [(.ref (.var (.name "obj"))), (.ref (.field (.var (.global "SYMBOL")) (.str "iterator")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "method" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "method"))) .undef) (.seq [(.let_ "iterator" (.ref (.var (.name "obj"))))]) (.seq [(.call (.temp 5) (.clo "Call" []) [(.ref (.var (.name "method"))), (.ref (.var (.name "obj")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "iterator" (.ref (.var (.temp 5))))]) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "iterator"))) corpusType_0)) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.clo "GetIteratorDirect" []) [(.ref (.var (.name "iterator")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)])
}

def corpusFunc_1245 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetIteratorFromMethod",
  params := [{ name := "obj", ty := corpusType_11, optional := false }, { name := "method", ty := corpusType_2, optional := false }],
  retTy := corpusType_484,
  body := (.seq [(.call (.temp 0) (.clo "Call" []) [(.ref (.var (.name "method"))), (.ref (.var (.name "obj")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iterator" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "iterator"))) corpusType_0)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "GetIteratorDirect" []) [(.ref (.var (.name "iterator")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_1246 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetMatchIndexPair",
  params := [{ name := "S", ty := corpusType_21, optional := false }, { name := "match", ty := corpusType_486, optional := false }],
  retTy := corpusType_66,
  body := (.seq [(.assert (.unary .not (.binary .or (.binary .lt (.ref (.field (.var (.name "match")) (.str "EndIndex"))) (.ref (.field (.var (.name "match")) (.str "StartIndex")))) (.binary .lt (.sizeOf (.ref (.var (.name "S")))) (.ref (.field (.var (.name "match")) (.str "EndIndex"))))))), (.call (.temp 0) (.clo "CreateArrayFromList" []) [(.list [(.convert .toNumber (.ref (.field (.var (.name "match")) (.str "StartIndex")))), (.convert .toNumber (.ref (.field (.var (.name "match")) (.str "EndIndex"))))])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1247 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetMatchString",
  params := [{ name := "S", ty := corpusType_21, optional := false }, { name := "match", ty := corpusType_486, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.assert (.unary .not (.binary .or (.binary .lt (.ref (.field (.var (.name "match")) (.str "EndIndex"))) (.ref (.field (.var (.name "match")) (.str "StartIndex")))) (.binary .lt (.sizeOf (.ref (.var (.name "S")))) (.ref (.field (.var (.name "match")) (.str "EndIndex"))))))), (.return_ (.substring (.ref (.var (.name "S"))) (.ref (.field (.var (.name "match")) (.str "StartIndex"))) (some (.ref (.field (.var (.name "match")) (.str "EndIndex"))))))])
}

def corpusFunc_1248 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetMethod",
  params := [{ name := "V", ty := corpusType_11, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_487,
  body := (.seq [(.call (.temp 0) (.clo "GetV" []) [(.ref (.var (.name "V"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "func" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "func"))) .undef) (.binary .eq (.ref (.var (.name "func"))) .null)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "IsCallable" []) [(.ref (.var (.name "func")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool false)) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "func"))) corpusType_4) (.return_ (.ref (.var (.name "func")))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.name "func")))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_1249 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetModifySetValueInBuffer",
  params := [{ name := "arrayBuffer", ty := corpusType_58, optional := false }, { name := "byteIndex", ty := corpusType_22, optional := false }, { name := "type", ty := corpusType_488, optional := false }, { name := "value", ty := corpusType_302, optional := false }, { name := "op", ty := corpusType_156, optional := false }],
  retTy := corpusType_302,
  body := (.seq [(.call (.temp 0) (.clo "IsDetachedBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool false))), (.assert (.yet "There are sufficient bytes in _arrayBuffer_ starting at _byteIndex_ to represent a value of _type_")), (.assert (.yet "_value_ is a BigInt if IsBigIntElementType(_type_) is *true*; else, _value_ is a Number")), (.let_ "block" (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferData")))), (.call (.name "__info__") (.clo "__GET_TYPED_ARRAY_INFO_FROM_TYPE__" []) [(.ref (.var (.name "type")))]), (.let_ "elementSize" (.ref (.field (.var (.name "__info__")) (.str "ElementSize")))), (.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.let_ "isLittleEndian" (.ref (.field (.var (.name "AR")) (.str "LittleEndian")))), (.call (.temp 1) (.clo "NumericToRawBytes" []) [(.ref (.var (.name "type"))), (.ref (.var (.name "value"))), (.ref (.var (.name "isLittleEndian")))]), (.let_ "rawBytes" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.let_ "execution" (.ref (.field (.var (.name "AR")) (.str "CandidateExecution")))), (.expr (.yet "Let _eventsRecord_ be the Agent Events Record of _execution_.[[EventsRecords]] whose [[AgentSignifier]] is AgentSignifier().")), (.expr (.yet "Let _rawBytesRead_ be a List of length _elementSize_ whose elements are nondeterministically chosen byte values.")), .nop, (.let_ "rmwEvent" (.record "ReadModifyWriteSharedMemory" [("Order", (.enum "seq-cst")), ("NoTear", (.bool true)), ("Block", (.ref (.var (.name "block")))), ("ByteIndex", (.ref (.var (.name "byteIndex")))), ("ElementSize", (.ref (.var (.name "elementSize")))), ("Payload", (.ref (.var (.name "rawBytes")))), ("ModifyOp", (.ref (.var (.name "op"))))])), (.push (.ref (.var (.name "rmwEvent"))) (.ref (.field (.var (.name "eventsRecord")) (.str "EventList"))) false), (.push (.record "ChosenValueRecord" [("Event", (.ref (.var (.name "rmwEvent")))), ("ChosenValue", (.ref (.var (.name "rawBytesRead"))))]) (.ref (.field (.var (.name "execution")) (.str "ChosenValues"))) false)]) (.seq [(.expr (.yet "Let _rawBytesRead_ be a List of length _elementSize_ whose elements are the sequence of _elementSize_ bytes starting with _block_[_byteIndex_].")), (.call (.temp 3) (.ref (.var (.name "op"))) [(.ref (.var (.name "rawBytesRead"))), (.ref (.var (.name "rawBytes")))]), (.let_ "rawBytesModified" (.ref (.var (.temp 3)))), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.sizeOf (.ref (.var (.name "rawBytesModified"))))) (.seq [(.assign (.field (.var (.name "block")) (.binary .add (.ref (.var (.name "byteIndex"))) (.ref (.var (.name "idx"))))) (.ref (.field (.var (.name "rawBytesModified")) (.ref (.var (.name "idx")))))), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))]))]) false), (.call (.temp 4) (.clo "RawBytesToNumeric" []) [(.ref (.var (.name "type"))), (.ref (.var (.name "rawBytesRead"))), (.ref (.var (.name "isLittleEndian")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1250 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetModuleNamespace",
  params := [{ name := "module", ty := corpusType_489, optional := false }],
  retTy := corpusType_490,
  body := (.seq [(.assert (.binary .or (.unary .not (.typeCheck (.ref (.var (.name "module"))) corpusType_142)) (.unary .not (.binary .or (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "new")) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "unlinked")))))), (.let_ "namespace" (.ref (.field (.var (.name "module")) (.str "Namespace")))), (.if_ (.binary .eq (.ref (.var (.name "namespace"))) (.enum "empty")) (.seq [(.call (.temp 0) (.ref (.field (.var (.name "module")) (.str "GetExportedNames"))) [(.ref (.var (.name "module")))]), (.let_ "exportedNames" (.ref (.var (.temp 0)))), (.let_ "unambiguousNames" (.list [])), (.assign (.var (.temp 2)) (.ref (.var (.name "exportedNames")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "name" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.call (.temp 3) (.ref (.field (.var (.name "module")) (.str "ResolveExport"))) [(.ref (.var (.name "module"))), (.ref (.var (.name "name")))]), (.let_ "resolution" (.ref (.var (.temp 3)))), (.if_ (.typeCheck (.ref (.var (.name "resolution"))) corpusType_491) (.seq [(.push (.ref (.var (.name "name"))) (.ref (.var (.name "unambiguousNames"))) false)]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.call (.temp 4) (.clo "ModuleNamespaceCreate" []) [(.ref (.var (.name "module"))), (.ref (.var (.name "unambiguousNames")))]), (.assign (.var (.name "namespace")) (.ref (.var (.temp 4))))]) (.seq []) false), (.return_ (.ref (.var (.name "namespace"))))])
}

def corpusFunc_1251 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetNamedTimeZoneEpochNanoseconds",
  params := [{ name := "timeZoneIdentifier", ty := corpusType_21, optional := false }, { name := "year", ty := corpusType_23, optional := false }, { name := "month", ty := corpusType_492, optional := false }, { name := "day", ty := corpusType_493, optional := false }, { name := "hour", ty := corpusType_494, optional := false }, { name := "minute", ty := corpusType_495, optional := false }, { name := "second", ty := corpusType_495, optional := false }, { name := "millisecond", ty := corpusType_496, optional := false }, { name := "microsecond", ty := corpusType_496, optional := false }, { name := "nanosecond", ty := corpusType_496, optional := false }],
  retTy := corpusType_497,
  body := (.seq [(.assert (.binary .eq (.ref (.var (.name "timeZoneIdentifier"))) (.str "UTC"))), (.call (.temp 0) (.clo "GetUTCEpochNanoseconds" []) [(.ref (.var (.name "year"))), (.ref (.var (.name "month"))), (.ref (.var (.name "day"))), (.ref (.var (.name "hour"))), (.ref (.var (.name "minute"))), (.ref (.var (.name "second"))), (.ref (.var (.name "millisecond"))), (.ref (.var (.name "microsecond"))), (.ref (.var (.name "nanosecond")))]), (.let_ "epochNanoseconds" (.ref (.var (.temp 0)))), (.return_ (.list [(.ref (.var (.name "epochNanoseconds")))]))])
}

def corpusFunc_1252 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetNamedTimeZoneOffsetNanoseconds",
  params := [{ name := "timeZoneIdentifier", ty := corpusType_21, optional := false }, { name := "epochNanoseconds", ty := corpusType_41, optional := false }],
  retTy := corpusType_23,
  body := (.seq [(.assert (.binary .eq (.ref (.var (.name "timeZoneIdentifier"))) (.str "UTC"))), (.return_ (.math { num := 0, den := 1 }))])
}

def corpusFunc_1253 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetNewTarget",
  params := [],
  retTy := corpusType_460,
  body := (.seq [(.call (.temp 0) (.clo "GetThisEnvironment" []) []), (.let_ "envRec" (.ref (.var (.temp 0)))), (.assert (.exists (.field (.var (.name "envRec")) (.str "NewTarget")))), (.return_ (.ref (.field (.var (.name "envRec")) (.str "NewTarget"))))])
}

def corpusFunc_1254 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetOptionsObject",
  params := [{ name := "options", ty := corpusType_11, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "options"))) .undef) (.seq [(.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [.null]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "options"))) corpusType_0) (.seq [(.if_ (.typeCheck (.ref (.var (.name "options"))) corpusType_4) (.return_ (.ref (.var (.name "options")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "options")))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1255 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetOwnPropertyKeys",
  params := [{ name := "O", ty := corpusType_11, optional := false }, { name := "type", ty := corpusType_498, optional := false }],
  retTy := corpusType_499,
  body := (.seq [(.call (.temp 0) (.clo "ToObject" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "obj" (.ref (.var (.temp 0)))), (.call (.temp 1) (.ref (.field (.var (.name "obj")) (.str "OwnPropertyKeys"))) [(.ref (.var (.name "obj")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "keys" (.ref (.var (.temp 1)))), (.let_ "nameList" (.list [])), (.assign (.var (.temp 3)) (.ref (.var (.name "keys")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "nextKey" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.if_ (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "nextKey"))) corpusType_211) (.binary .eq (.ref (.var (.name "type"))) (.enum "symbol"))) (.binary .and (.typeCheck (.ref (.var (.name "nextKey"))) corpusType_21) (.binary .eq (.ref (.var (.name "type"))) (.enum "string")))) (.seq [(.push (.ref (.var (.name "nextKey"))) (.ref (.var (.name "nameList"))) false)]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "nameList"))) corpusType_4) (.return_ (.ref (.var (.name "nameList")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "nameList")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1256 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetPromiseResolve",
  params := [{ name := "promiseConstructor", ty := corpusType_28, optional := false }],
  retTy := corpusType_193,
  body := (.seq [(.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "promiseConstructor"))), (.str "resolve")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "promiseResolve" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsCallable" []) [(.ref (.var (.name "promiseResolve")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "promiseResolve"))) corpusType_4) (.return_ (.ref (.var (.name "promiseResolve")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "promiseResolve")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1257 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetPrototypeFromConstructor",
  params := [{ name := "constructor", ty := corpusType_2, optional := false }, { name := "intrinsicDefaultProto", ty := corpusType_21, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.assert (.yet "_intrinsicDefaultProto_ is this specification's name of an intrinsic object. The corresponding object must be an intrinsic that is intended to be used as the [[Prototype]] value of an object")), (.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "constructor"))), (.str "prototype")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "proto" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "proto"))) corpusType_0)) (.seq [(.call (.temp 1) (.clo "GetFunctionRealm" []) [(.ref (.var (.name "constructor")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "realm" (.ref (.var (.temp 1)))), (.assign (.var (.name "proto")) (.ref (.field (.field (.var (.name "realm")) (.str "Intrinsics")) (.ref (.var (.name "intrinsicDefaultProto"))))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "proto"))) corpusType_4) (.return_ (.ref (.var (.name "proto")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "proto")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1258 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetRawBytesFromSharedBlock",
  params := [{ name := "block", ty := corpusType_154, optional := false }, { name := "byteIndex", ty := corpusType_22, optional := false }, { name := "type", ty := corpusType_488, optional := false }, { name := "isTypedArray", ty := corpusType_19, optional := false }, { name := "order", ty := corpusType_59, optional := false }],
  retTy := corpusType_155,
  body := (.seq [(.call (.name "__info__") (.clo "__GET_TYPED_ARRAY_INFO_FROM_TYPE__" []) [(.ref (.var (.name "type")))]), (.let_ "elementSize" (.ref (.field (.var (.name "__info__")) (.str "ElementSize")))), (.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.let_ "execution" (.ref (.field (.var (.name "AR")) (.str "CandidateExecution")))), (.expr (.yet "Let _eventsRecord_ be the Agent Events Record of _execution_.[[EventsRecords]] whose [[AgentSignifier]] is AgentSignifier().")), (.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.name "isTypedArray"))) (.bool true))), (.if_ (.ref (.var (.temp 0))) (.seq [(.call (.temp 1) (.clo "IsNoTearConfiguration" []) [(.ref (.var (.name "type"))), (.ref (.var (.name "order")))]), (.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.temp 1))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 0))) (.seq [(.let_ "noTear" (.bool true))]) (.seq [(.let_ "noTear" (.bool false))]) false), (.expr (.yet "Let _rawValue_ be a List of length _elementSize_ whose elements are nondeterministically chosen byte values.")), .nop, (.let_ "readEvent" (.record "ReadSharedMemory" [("Order", (.ref (.var (.name "order")))), ("NoTear", (.ref (.var (.name "noTear")))), ("Block", (.ref (.var (.name "block")))), ("ByteIndex", (.ref (.var (.name "byteIndex")))), ("ElementSize", (.ref (.var (.name "elementSize"))))])), (.push (.ref (.var (.name "readEvent"))) (.ref (.field (.var (.name "eventsRecord")) (.str "EventList"))) false), (.push (.record "ChosenValueRecord" [("Event", (.ref (.var (.name "readEvent")))), ("ChosenValue", (.ref (.var (.name "rawValue"))))]) (.ref (.field (.var (.name "execution")) (.str "ChosenValues"))) false), (.return_ (.ref (.var (.name "rawValue"))))])
}

def corpusFunc_1259 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetSetRecord",
  params := [{ name := "obj", ty := corpusType_11, optional := false }],
  retTy := corpusType_500,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "obj"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "Get" []) [(.ref (.var (.name "obj"))), (.str "size")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rawSize" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "ToNumber" []) [(.ref (.var (.name "rawSize")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "numSize" (.ref (.var (.temp 3)))), .nop, (.if_ (.binary .eq (.ref (.var (.name "numSize"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "numSize")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))), (.let_ "intSize" (.ref (.var (.temp 6)))), (.if_ (.binary .lt (.ref (.var (.name "intSize"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.call (.temp 9) (.clo "Get" []) [(.ref (.var (.name "obj"))), (.str "has")]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "has" (.ref (.var (.temp 9)))), (.call (.temp 10) (.clo "IsCallable" []) [(.ref (.var (.name "has")))]), (.if_ (.binary .eq (.ref (.var (.temp 10))) (.bool false)) (.seq [(.call (.temp 11) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 12) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 11)))]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.call (.temp 13) (.clo "Get" []) [(.ref (.var (.name "obj"))), (.str "keys")]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))) false), (.let_ "keys" (.ref (.var (.temp 13)))), (.call (.temp 14) (.clo "IsCallable" []) [(.ref (.var (.name "keys")))]), (.if_ (.binary .eq (.ref (.var (.temp 14))) (.bool false)) (.seq [(.call (.temp 15) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 16) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 15)))]), (.return_ (.ref (.var (.temp 16))))]) (.seq []) false), (.assign (.var (.temp 17)) (.record "SetRecord" [("SetObject", (.ref (.var (.name "obj")))), ("Size", (.ref (.var (.name "intSize")))), ("Has", (.ref (.var (.name "has")))), ("Keys", (.ref (.var (.name "keys"))))])), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_4) (.return_ (.ref (.var (.temp 17)))) (.seq []) false), (.call (.temp 18) (.clo "NormalCompletion" []) [(.ref (.var (.temp 17)))]), (.return_ (.ref (.var (.temp 18))))])
}

def corpusFunc_1260 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetStringIndex",
  params := [{ name := "S", ty := corpusType_21, optional := false }, { name := "codePointIndex", ty := corpusType_22, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "S"))) (.str "")) (.seq [(.return_ (.math { num := 0, den := 1 }))]) (.seq []) false), (.let_ "len" (.sizeOf (.ref (.var (.name "S"))))), (.let_ "codeUnitCount" (.math { num := 0, den := 1 })), (.let_ "codePointCount" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "codeUnitCount"))) (.ref (.var (.name "len")))) (.seq [(.if_ (.binary .equal (.ref (.var (.name "codePointCount"))) (.ref (.var (.name "codePointIndex")))) (.seq [(.return_ (.ref (.var (.name "codeUnitCount"))))]) (.seq []) false), (.call (.temp 0) (.clo "CodePointAt" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "codeUnitCount")))]), (.let_ "cp" (.ref (.var (.temp 0)))), (.assign (.var (.name "codeUnitCount")) (.binary .add (.ref (.var (.name "codeUnitCount"))) (.ref (.field (.var (.name "cp")) (.str "CodeUnitCount"))))), (.assign (.var (.name "codePointCount")) (.binary .add (.ref (.var (.name "codePointCount"))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "len"))))])
}

def corpusFunc_1261 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetSubstitution",
  params := [{ name := "matched", ty := corpusType_21, optional := false }, { name := "str", ty := corpusType_21, optional := false }, { name := "position", ty := corpusType_22, optional := false }, { name := "captures", ty := corpusType_501, optional := false }, { name := "namedCaptures", ty := corpusType_460, optional := false }, { name := "replacementTemplate", ty := corpusType_21, optional := false }],
  retTy := corpusType_353,
  body := (.seq [(.let_ "stringLength" (.sizeOf (.ref (.var (.name "str"))))), (.assert (.unary .not (.binary .lt (.ref (.var (.name "stringLength"))) (.ref (.var (.name "position")))))), (.let_ "result" (.str "")), (.let_ "templateRemainder" (.ref (.var (.name "replacementTemplate")))), (.while_ (.unary .not (.binary .eq (.ref (.var (.name "templateRemainder"))) (.str ""))) (.seq [.nop, (.if_ (.yet "_templateRemainder_ starts with *\"$$\"*") (.seq [(.let_ "ref" (.str "$$")), (.let_ "refReplacement" (.str "$"))]) (.seq [(.if_ (.yet "_templateRemainder_ starts with *\"$`\"*") (.seq [(.let_ "ref" (.str "$`")), (.let_ "refReplacement" (.substring (.ref (.var (.name "str"))) (.math { num := 0, den := 1 }) (some (.ref (.var (.name "position"))))))]) (.seq [(.if_ (.yet "_templateRemainder_ starts with *\"$&\"*") (.seq [(.let_ "ref" (.str "$&")), (.let_ "refReplacement" (.ref (.var (.name "matched"))))]) (.seq [(.if_ (.yet "_templateRemainder_ starts with *\"$'\"* (0x0024 (DOLLAR SIGN) followed by 0x0027 (APOSTROPHE))") (.seq [(.let_ "ref" (.str "$'")), (.let_ "matchLength" (.sizeOf (.ref (.var (.name "matched"))))), (.let_ "tailPos" (.binary .add (.ref (.var (.name "position"))) (.ref (.var (.name "matchLength"))))), (.let_ "refReplacement" (.substring (.ref (.var (.name "str"))) (.variadic .min [(.ref (.var (.name "tailPos"))), (.ref (.var (.name "stringLength")))]) none)), .nop]) (.seq [(.if_ (.yet "_templateRemainder_ starts with *\"$\"* followed by 1 or more decimal digits") (.seq [(.expr (.yet "If _templateRemainder_ starts with *\"$\"* followed by 2 or more decimal digits, let _digitCount_ be 2; else let _digitCount_ be 1.")), (.let_ "digits" (.substring (.ref (.var (.name "templateRemainder"))) (.math { num := 1, den := 1 }) (some (.binary .add (.math { num := 1, den := 1 }) (.ref (.var (.name "digitCount"))))))), (.call (.temp 0) (.clo "StringToNumber" []) [(.ref (.var (.name "digits")))]), (.let_ "index" (.convert .toMath (.ref (.var (.temp 0))))), (.assert (.unary .not (.binary .or (.binary .lt (.ref (.var (.name "index"))) (.math { num := 0, den := 1 })) (.binary .lt (.math { num := 99, den := 1 }) (.ref (.var (.name "index"))))))), (.let_ "captureLen" (.sizeOf (.ref (.var (.name "captures"))))), (.if_ (.binary .and (.binary .lt (.ref (.var (.name "captureLen"))) (.ref (.var (.name "index")))) (.binary .equal (.ref (.var (.name "digitCount"))) (.math { num := 2, den := 1 }))) (.seq [.nop, (.assign (.var (.name "digitCount")) (.math { num := 1, den := 1 })), (.assign (.var (.name "digits")) (.substring (.ref (.var (.name "digits"))) (.math { num := 0, den := 1 }) (some (.math { num := 1, den := 1 })))), (.call (.temp 1) (.clo "StringToNumber" []) [(.ref (.var (.name "digits")))]), (.assign (.var (.name "index")) (.convert .toMath (.ref (.var (.temp 1)))))]) (.seq []) false), (.let_ "ref" (.substring (.ref (.var (.name "templateRemainder"))) (.math { num := 0, den := 1 }) (some (.binary .add (.math { num := 1, den := 1 }) (.ref (.var (.name "digitCount"))))))), (.if_ (.unary .not (.binary .or (.binary .lt (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })) (.binary .lt (.ref (.var (.name "captureLen"))) (.ref (.var (.name "index")))))) (.seq [(.let_ "capture" (.ref (.field (.var (.name "captures")) (.binary .sub (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))))), (.if_ (.binary .eq (.ref (.var (.name "capture"))) .undef) (.seq [(.let_ "refReplacement" (.str ""))]) (.seq [(.let_ "refReplacement" (.ref (.var (.name "capture"))))]) false)]) (.seq [(.let_ "refReplacement" (.ref (.var (.name "ref"))))]) false)]) (.seq [(.if_ (.yet "_templateRemainder_ starts with *\"$<\"*") (.seq [(.call (.temp 2) (.clo "StringIndexOf" []) [(.ref (.var (.name "templateRemainder"))), (.str ">"), (.math { num := 0, den := 1 })]), (.let_ "gtPos" (.ref (.var (.temp 2)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "gtPos"))) (.enum "not-found")) (.binary .eq (.ref (.var (.name "namedCaptures"))) .undef)) (.seq [(.let_ "ref" (.str "$<")), (.let_ "refReplacement" (.ref (.var (.name "ref"))))]) (.seq [(.let_ "ref" (.substring (.ref (.var (.name "templateRemainder"))) (.math { num := 0, den := 1 }) (some (.binary .add (.ref (.var (.name "gtPos"))) (.math { num := 1, den := 1 }))))), (.let_ "groupName" (.substring (.ref (.var (.name "templateRemainder"))) (.math { num := 2, den := 1 }) (some (.ref (.var (.name "gtPos")))))), (.assert (.typeCheck (.ref (.var (.name "namedCaptures"))) corpusType_0)), (.call (.temp 3) (.clo "Get" []) [(.ref (.var (.name "namedCaptures"))), (.ref (.var (.name "groupName")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "capture" (.ref (.var (.temp 3)))), (.if_ (.binary .eq (.ref (.var (.name "capture"))) .undef) (.seq [(.let_ "refReplacement" (.str ""))]) (.seq [(.call (.temp 4) (.clo "ToString" []) [(.ref (.var (.name "capture")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "refReplacement" (.ref (.var (.temp 4))))]) false)]) false)]) (.seq [(.let_ "ref" (.substring (.ref (.var (.name "templateRemainder"))) (.math { num := 0, den := 1 }) (some (.math { num := 1, den := 1 })))), (.let_ "refReplacement" (.ref (.var (.name "ref"))))]) false)]) false)]) false)]) false)]) false)]) false), (.let_ "refLength" (.sizeOf (.ref (.var (.name "ref"))))), (.assign (.var (.name "templateRemainder")) (.substring (.ref (.var (.name "templateRemainder"))) (.ref (.var (.name "refLength"))) none)), (.assign (.var (.name "result")) (.variadic .concat [(.ref (.var (.name "result"))), (.ref (.var (.name "refReplacement")))]))])), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_1262 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetSuperBase",
  params := [{ name := "envRec", ty := corpusType_170, optional := false }],
  retTy := corpusType_502,
  body := (.seq [(.let_ "home" (.ref (.field (.field (.var (.name "envRec")) (.str "FunctionObject")) (.str "HomeObject")))), (.if_ (.binary .eq (.ref (.var (.name "home"))) .undef) (.seq [(.return_ .undef)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "home"))) corpusType_335)), (.call (.temp 0) (.ref (.field (.var (.name "home")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "home")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1263 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetSuperConstructor",
  params := [],
  retTy := corpusType_11,
  body := (.seq [(.call (.temp 0) (.clo "GetThisEnvironment" []) []), (.let_ "envRec" (.ref (.var (.temp 0)))), (.assert (.typeCheck (.ref (.var (.name "envRec"))) corpusType_170)), (.let_ "activeFunction" (.ref (.field (.var (.name "envRec")) (.str "FunctionObject")))), (.assert (.typeCheck (.ref (.var (.name "activeFunction"))) corpusType_73)), (.call (.temp 1) (.ref (.field (.var (.name "activeFunction")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "activeFunction")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "superConstructor" (.ref (.var (.temp 1)))), (.return_ (.ref (.var (.name "superConstructor"))))])
}

def corpusFunc_1264 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetTemplateObject",
  params := [{ name := "templateLiteral", ty := corpusType_114, optional := false }],
  retTy := corpusType_66,
  body := (.seq [(.let_ "realm" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), (.let_ "templateRegistry" (.ref (.field (.var (.name "realm")) (.str "TemplateMap")))), (.assign (.var (.temp 1)) (.ref (.var (.name "templateRegistry")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.binary .eq (.ref (.field (.var (.name "e")) (.str "Site"))) (.ref (.var (.name "templateLiteral")))) (.seq [(.return_ (.ref (.field (.var (.name "e")) (.str "Array"))))]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.sdoCall (.temp 2) (.ref (.var (.name "templateLiteral"))) "TemplateStrings" [(.bool true)]), (.let_ "rawStrings" (.ref (.var (.temp 2)))), (.assert (.typeCheck (.ref (.var (.name "rawStrings"))) corpusType_54)), (.sdoCall (.temp 3) (.ref (.var (.name "templateLiteral"))) "TemplateStrings" [(.bool false)]), (.let_ "cookedStrings" (.ref (.var (.temp 3)))), (.let_ "count" (.sizeOf (.ref (.var (.name "cookedStrings"))))), (.assert (.unary .not (.binary .lt (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 32, den := 1 })) (.math { num := 1, den := 1 })) (.ref (.var (.name "count")))))), (.call (.temp 4) (.clo "ArrayCreate" []) [(.ref (.var (.name "count")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.let_ "template" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "ArrayCreate" []) [(.ref (.var (.name "count")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.let_ "rawObj" (.ref (.var (.temp 5)))), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "count")))) (.seq [(.call (.temp 6) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "index"))))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))), (.let_ "prop" (.ref (.var (.temp 6)))), (.let_ "cookedValue" (.ref (.field (.var (.name "cookedStrings")) (.ref (.var (.name "index")))))), (.call (.temp 7) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "template"))), (.ref (.var (.name "prop"))), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "cookedValue")))), ("Writable", (.bool false)), ("Enumerable", (.bool true)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_6)), (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))), (.let_ "rawValue" (.ref (.field (.var (.name "rawStrings")) (.ref (.var (.name "index")))))), (.call (.temp 8) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "rawObj"))), (.ref (.var (.name "prop"))), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "rawValue")))), ("Writable", (.bool false)), ("Enumerable", (.bool true)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_6)), (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))])), (.call (.temp 9) (.clo "SetIntegrityLevel" []) [(.ref (.var (.name "rawObj"))), (.enum "frozen")]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_6)), (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))), (.call (.temp 10) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "template"))), (.str "raw"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "rawObj")))), ("Writable", (.bool false)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_6)), (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))), (.call (.temp 11) (.clo "SetIntegrityLevel" []) [(.ref (.var (.name "template"))), (.enum "frozen")]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_6)), (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))), (.push (.record "" [("Site", (.ref (.var (.name "templateLiteral")))), ("Array", (.ref (.var (.name "template"))))]) (.ref (.field (.var (.name "realm")) (.str "TemplateMap"))) false), (.return_ (.ref (.var (.name "template"))))])
}

def corpusFunc_1265 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetThisEnvironment",
  params := [],
  retTy := corpusType_125,
  body := (.seq [(.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.while_ (.bool true) (.seq [(.call (.temp 0) (.ref (.field (.var (.name "env")) (.str "HasThisBinding"))) [(.ref (.var (.name "env")))]), (.let_ "exists" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "exists"))) (.bool true)) (.seq [(.return_ (.ref (.var (.name "env"))))]) (.seq []) false), (.let_ "outer" (.ref (.field (.var (.name "env")) (.str "OuterEnv")))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "outer"))) .null))), (.assign (.var (.name "env")) (.ref (.var (.name "outer"))))]))])
}

def corpusFunc_1266 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetThisValue",
  params := [{ name := "V", ty := corpusType_203, optional := false }],
  retTy := corpusType_11,
  body := (.seq [(.call (.temp 0) (.clo "IsPropertyReference" []) [(.ref (.var (.name "V")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool true))), (.call (.temp 1) (.clo "IsSuperReference" []) [(.ref (.var (.name "V")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.ref (.field (.var (.name "V")) (.str "ThisValue"))))]) (.seq []) false), (.return_ (.ref (.field (.var (.name "V")) (.str "Base"))))])
}

def corpusFunc_1267 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetUTCEpochNanoseconds",
  params := [{ name := "year", ty := corpusType_23, optional := false }, { name := "month", ty := corpusType_492, optional := false }, { name := "day", ty := corpusType_493, optional := false }, { name := "hour", ty := corpusType_494, optional := false }, { name := "minute", ty := corpusType_495, optional := false }, { name := "second", ty := corpusType_495, optional := false }, { name := "millisecond", ty := corpusType_496, optional := false }, { name := "microsecond", ty := corpusType_496, optional := false }, { name := "nanosecond", ty := corpusType_496, optional := false }],
  retTy := corpusType_41,
  body := (.seq [(.call (.temp 0) (.clo "MakeDay" []) [(.convert .toNumber (.ref (.var (.name "year")))), (.convert .toNumber (.binary .sub (.ref (.var (.name "month"))) (.math { num := 1, den := 1 }))), (.convert .toNumber (.ref (.var (.name "day"))))]), (.let_ "date" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "MakeTime" []) [(.convert .toNumber (.ref (.var (.name "hour")))), (.convert .toNumber (.ref (.var (.name "minute")))), (.convert .toNumber (.ref (.var (.name "second")))), (.convert .toNumber (.ref (.var (.name "millisecond"))))]), (.let_ "time" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MakeDate" []) [(.ref (.var (.name "date"))), (.ref (.var (.name "time")))]), (.let_ "ms" (.ref (.var (.temp 2)))), (.assert (.typeCheck (.ref (.var (.name "ms"))) corpusType_342)), (.return_ (.convert .toBigInt (.binary .add (.binary .add (.binary .mul (.convert .toMath (.ref (.var (.name "ms")))) (.binary .pow (.math { num := 10, den := 1 }) (.math { num := 6, den := 1 }))) (.binary .mul (.ref (.var (.name "microsecond"))) (.binary .pow (.math { num := 10, den := 1 }) (.math { num := 3, den := 1 })))) (.ref (.var (.name "nanosecond"))))))])
}

def corpusFunc_1268 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetUint8ArrayBytes",
  params := [{ name := "ta", ty := corpusType_503, optional := false }],
  retTy := corpusType_504,
  body := (.seq [(.let_ "buffer" (.ref (.field (.var (.name "ta")) (.str "ViewedArrayBuffer")))), (.call (.temp 0) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "ta"))), (.enum "seq-cst")]), (.let_ "taRecord" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "TypedArrayLength" []) [(.ref (.var (.name "taRecord")))]), (.let_ "len" (.ref (.var (.temp 4)))), (.let_ "byteOffset" (.ref (.field (.var (.name "ta")) (.str "ByteOffset")))), (.let_ "bytes" (.list [])), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "len")))) (.seq [(.let_ "byteIndex" (.binary .add (.ref (.var (.name "byteOffset"))) (.ref (.var (.name "index"))))), (.call (.temp 5) (.clo "GetValueFromBuffer" []) [(.ref (.var (.name "buffer"))), (.ref (.var (.name "byteIndex"))), (.enum "uint8"), (.bool true), (.enum "unordered")]), (.let_ "byte" (.convert .toMath (.ref (.var (.temp 5))))), (.push (.ref (.var (.name "byte"))) (.ref (.var (.name "bytes"))) false), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "bytes"))) corpusType_4) (.return_ (.ref (.var (.name "bytes")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "bytes")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1269 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetV",
  params := [{ name := "V", ty := corpusType_11, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "ToObject" []) [(.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "O" (.ref (.var (.temp 0)))), (.call (.temp 1) (.ref (.field (.var (.name "O")) (.str "Get"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1270 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetValue",
  params := [{ name := "V", ty := corpusType_385, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "V"))) corpusType_203)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "IsUnresolvableReference" []) [(.ref (.var (.name "V")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "IsPropertyReference" []) [(.ref (.var (.name "V")))]), (.if_ (.binary .eq (.ref (.var (.temp 4))) (.bool true)) (.seq [(.call (.temp 5) (.clo "ToObject" []) [(.ref (.field (.var (.name "V")) (.str "Base")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "baseObj" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "IsPrivateReference" []) [(.ref (.var (.name "V")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool true)) (.seq [(.call (.temp 7) (.clo "PrivateGet" []) [(.ref (.var (.name "baseObj"))), (.ref (.field (.var (.name "V")) (.str "ReferencedName")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.field (.var (.name "V")) (.str "ReferencedName"))) corpusType_91)) (.seq [(.call (.temp 8) (.clo "ToPropertyKey" []) [(.ref (.field (.var (.name "V")) (.str "ReferencedName")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.assign (.field (.var (.name "V")) (.str "ReferencedName")) (.ref (.var (.temp 8))))]) (.seq []) false), (.call (.temp 10) (.clo "GetThisValue" []) [(.ref (.var (.name "V")))]), (.call (.temp 9) (.ref (.field (.var (.name "baseObj")) (.str "Get"))) [(.ref (.var (.name "baseObj"))), (.ref (.field (.var (.name "V")) (.str "ReferencedName"))), (.ref (.var (.temp 10)))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.return_ (.ref (.var (.temp 9)))) false)]) (.seq []) false), (.let_ "base" (.ref (.field (.var (.name "V")) (.str "Base")))), (.assert (.typeCheck (.ref (.var (.name "base"))) corpusType_125)), (.call (.temp 11) (.ref (.field (.var (.name "base")) (.str "GetBindingValue"))) [(.ref (.var (.name "base"))), (.ref (.field (.var (.name "V")) (.str "ReferencedName"))), (.ref (.field (.var (.name "V")) (.str "Strict")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.return_ (.ref (.var (.temp 11)))) false)])
}

def corpusFunc_1271 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetValueFromBuffer",
  params := [{ name := "arrayBuffer", ty := corpusType_58, optional := false }, { name := "byteIndex", ty := corpusType_22, optional := false }, { name := "type", ty := corpusType_488, optional := false }, { name := "isTypedArray", ty := corpusType_19, optional := false }, { name := "order", ty := corpusType_59, optional := false }, { name := "isLittleEndian", ty := corpusType_19, optional := true }],
  retTy := corpusType_302,
  body := (.seq [(.call (.temp 0) (.clo "IsDetachedBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool false))), (.assert (.yet "There are sufficient bytes in _arrayBuffer_ starting at _byteIndex_ to represent a value of _type_")), (.let_ "block" (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferData")))), (.call (.name "__info__") (.clo "__GET_TYPED_ARRAY_INFO_FROM_TYPE__" []) [(.ref (.var (.name "type")))]), (.let_ "elementSize" (.ref (.field (.var (.name "__info__")) (.str "ElementSize")))), (.call (.temp 1) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.assert (.typeCheck (.ref (.var (.name "block"))) corpusType_154)), (.call (.temp 2) (.clo "GetRawBytesFromSharedBlock" []) [(.ref (.var (.name "block"))), (.ref (.var (.name "byteIndex"))), (.ref (.var (.name "type"))), (.ref (.var (.name "isTypedArray"))), (.ref (.var (.name "order")))]), (.let_ "rawValue" (.ref (.var (.temp 2))))]) (.seq [(.let_ "rawValue" (.list [])), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.ref (.var (.name "elementSize")))) (.seq [(.push (.ref (.field (.var (.name "block")) (.binary .add (.ref (.var (.name "byteIndex"))) (.ref (.var (.name "idx")))))) (.ref (.var (.name "rawValue"))) false), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))]))]) false), (.assert (.binary .eq (.sizeOf (.ref (.var (.name "rawValue")))) (.ref (.var (.name "elementSize"))))), (.if_ (.unary .not (.exists (.var (.name "isLittleEndian")))) (.seq [(.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.assign (.var (.name "isLittleEndian")) (.ref (.field (.var (.name "AR")) (.str "LittleEndian"))))]) (.seq []) false), (.call (.temp 3) (.clo "RawBytesToNumeric" []) [(.ref (.var (.name "type"))), (.ref (.var (.name "rawValue"))), (.ref (.var (.name "isLittleEndian")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_1272 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetViewByteLength",
  params := [{ name := "viewRecord", ty := corpusType_505, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.call (.temp 0) (.clo "IsViewOutOfBounds" []) [(.ref (.var (.name "viewRecord")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool false))), (.let_ "view" (.ref (.field (.var (.name "viewRecord")) (.str "Object")))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "view")) (.str "ByteLength"))) (.enum "auto"))) (.seq [(.return_ (.ref (.field (.var (.name "view")) (.str "ByteLength"))))]) (.seq []) false), (.call (.temp 1) (.clo "IsFixedLengthArrayBuffer" []) [(.ref (.field (.var (.name "view")) (.str "ViewedArrayBuffer")))]), (.assert (.binary .eq (.ref (.var (.temp 1))) (.bool false))), (.let_ "byteOffset" (.ref (.field (.var (.name "view")) (.str "ByteOffset")))), (.let_ "byteLength" (.ref (.field (.var (.name "viewRecord")) (.str "CachedBufferByteLength")))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "byteLength"))) (.enum "detached")))), (.let_ "result" (.binary .sub (.ref (.var (.name "byteLength"))) (.ref (.var (.name "byteOffset"))))), (.assert (.unary .not (.binary .lt (.ref (.var (.name "result"))) (.math { num := 0, den := 1 })))), (.return_ (.ref (.var (.name "result"))))])
}

def corpusFunc_1273 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetViewValue",
  params := [{ name := "view", ty := corpusType_11, optional := false }, { name := "requestIndex", ty := corpusType_11, optional := false }, { name := "isLittleEndian", ty := corpusType_11, optional := false }, { name := "type", ty := corpusType_488, optional := false }],
  retTy := corpusType_157,
  body := (.seq [(.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "view"))), (.str "DataView")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assert (.exists (.field (.var (.name "view")) (.str "ViewedArrayBuffer")))), (.call (.temp 1) (.clo "ToIndex" []) [(.ref (.var (.name "requestIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "getIndex" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.name "isLittleEndian")))]), (.assign (.var (.name "isLittleEndian")) (.ref (.var (.temp 2)))), (.let_ "viewOffset" (.ref (.field (.var (.name "view")) (.str "ByteOffset")))), (.call (.temp 3) (.clo "MakeDataViewWithBufferWitnessRecord" []) [(.ref (.var (.name "view"))), (.enum "unordered")]), (.let_ "viewRecord" (.ref (.var (.temp 3)))), .nop, (.call (.temp 4) (.clo "IsViewOutOfBounds" []) [(.ref (.var (.name "viewRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 4))) (.bool true)) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.call (.temp 7) (.clo "GetViewByteLength" []) [(.ref (.var (.name "viewRecord")))]), (.let_ "viewSize" (.ref (.var (.temp 7)))), (.call (.name "__info__") (.clo "__GET_TYPED_ARRAY_INFO_FROM_TYPE__" []) [(.ref (.var (.name "type")))]), (.let_ "elementSize" (.ref (.field (.var (.name "__info__")) (.str "ElementSize")))), (.if_ (.binary .lt (.ref (.var (.name "viewSize"))) (.binary .add (.ref (.var (.name "getIndex"))) (.ref (.var (.name "elementSize"))))) (.seq [(.call (.temp 8) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 9) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.let_ "bufferIndex" (.binary .add (.ref (.var (.name "getIndex"))) (.ref (.var (.name "viewOffset"))))), (.call (.temp 10) (.clo "GetValueFromBuffer" []) [(.ref (.field (.var (.name "view")) (.str "ViewedArrayBuffer"))), (.ref (.var (.name "bufferIndex"))), (.ref (.var (.name "type"))), (.bool false), (.enum "unordered"), (.ref (.var (.name "isLittleEndian")))]), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_4) (.return_ (.ref (.var (.temp 10)))) (.seq []) false), (.call (.temp 11) (.clo "NormalCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))])
}

def corpusFunc_1274 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GetWaiterList",
  params := [{ name := "block", ty := corpusType_154, optional := false }, { name := "i", ty := corpusType_506, optional := false }],
  retTy := corpusType_13,
  body := (.seq [(.assert (.yet "_i_ and _i_ + 3 are valid byte offsets within the memory of _block_")), (.expr (.yet "Return the WaiterList Record that is referenced by the pair (_block_, _i_)."))])
}

def corpusFunc_1275 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GlobalDeclarationInstantiation",
  params := [{ name := "script", ty := corpusType_507, optional := false }, { name := "env", ty := corpusType_212, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "script"))) "LexicallyDeclaredNames" []), (.let_ "lexNames" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.var (.name "script"))) "VarDeclaredNames" []), (.let_ "varNames" (.ref (.var (.temp 1)))), (.assign (.var (.temp 3)) (.ref (.var (.name "lexNames")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "name" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.call (.temp 4) (.clo "HasLexicalDeclaration" []) [(.ref (.var (.name "env"))), (.ref (.var (.name "name")))]), (.if_ (.binary .eq (.ref (.var (.temp 4))) (.bool true)) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.call (.temp 7) (.clo "HasRestrictedGlobalProperty" []) [(.ref (.var (.name "env"))), (.ref (.var (.name "name")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "hasRestrictedGlobal" (.ref (.var (.temp 7)))), .nop, (.if_ (.binary .eq (.ref (.var (.name "hasRestrictedGlobal"))) (.bool true)) (.seq [(.call (.temp 8) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 9) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 11)) (.ref (.var (.name "varNames")))), (.assign (.var (.temp 10)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 10))) (.sizeOf (.ref (.var (.temp 11))))) (.seq [(.let_ "name" (.ref (.field (.var (.temp 11)) (.ref (.var (.temp 10)))))), (.call (.temp 12) (.clo "HasLexicalDeclaration" []) [(.ref (.var (.name "env"))), (.ref (.var (.name "name")))]), (.if_ (.binary .eq (.ref (.var (.temp 12))) (.bool true)) (.seq [(.call (.temp 13) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 14) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 13)))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.assign (.var (.temp 10)) (.binary .add (.ref (.var (.temp 10))) (.math { num := 1, den := 1 })))])), (.sdoCall (.temp 15) (.ref (.var (.name "script"))) "VarScopedDeclarations" []), (.let_ "varDeclarations" (.ref (.var (.temp 15)))), (.let_ "functionsToInitialize" (.list [])), (.let_ "declaredFunctionNames" (.list [])), (.assign (.var (.temp 17)) (.ref (.var (.name "varDeclarations")))), (.assign (.var (.temp 16)) (.binary .sub (.sizeOf (.ref (.var (.temp 17)))) (.math { num := 1, den := 1 }))), (.while_ (.unary .not (.binary .lt (.ref (.var (.temp 16))) (.math { num := 0, den := 1 }))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 17)) (.ref (.var (.temp 16)))))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "d"))) corpusType_384)) (.seq [(.assert (.typeCheck (.ref (.var (.name "d"))) corpusType_190)), .nop, (.sdoCall (.temp 18) (.ref (.var (.name "d"))) "BoundNames" []), (.let_ "fn" (.ref (.field (.var (.temp 18)) (.math { num := 0, den := 1 })))), (.if_ (.unary .not (.contains (.ref (.var (.name "declaredFunctionNames"))) (.ref (.var (.name "fn"))))) (.seq [(.call (.temp 19) (.clo "CanDeclareGlobalFunction" []) [(.ref (.var (.name "env"))), (.ref (.var (.name "fn")))]), (.assert (.typeCheck (.ref (.var (.temp 19))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 19))) corpusType_5) (.return_ (.ref (.var (.temp 19)))) (.assign (.var (.temp 19)) (.ref (.field (.var (.temp 19)) (.str "Value")))) false), (.let_ "fnDefinable" (.ref (.var (.temp 19)))), (.if_ (.binary .eq (.ref (.var (.name "fnDefinable"))) (.bool false)) (.seq [(.call (.temp 20) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 21) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 20)))]), (.return_ (.ref (.var (.temp 21))))]) (.seq []) false), (.push (.ref (.var (.name "fn"))) (.ref (.var (.name "declaredFunctionNames"))) false), (.push (.ref (.var (.name "d"))) (.ref (.var (.name "functionsToInitialize"))) true)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 16)) (.binary .sub (.ref (.var (.temp 16))) (.math { num := 1, den := 1 })))])), (.let_ "declaredVarNames" (.list [])), (.assign (.var (.temp 23)) (.ref (.var (.name "varDeclarations")))), (.assign (.var (.temp 22)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 22))) (.sizeOf (.ref (.var (.temp 23))))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 23)) (.ref (.var (.temp 22)))))), (.if_ (.typeCheck (.ref (.var (.name "d"))) corpusType_384) (.seq [(.sdoCall (.temp 26) (.ref (.var (.name "d"))) "BoundNames" []), (.assign (.var (.temp 25)) (.ref (.var (.temp 26)))), (.assign (.var (.temp 24)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 24))) (.sizeOf (.ref (.var (.temp 25))))) (.seq [(.let_ "vn" (.ref (.field (.var (.temp 25)) (.ref (.var (.temp 24)))))), (.if_ (.typeCheck (.ref (.var (.name "vn"))) corpusType_21) (.seq [(.if_ (.unary .not (.contains (.ref (.var (.name "declaredFunctionNames"))) (.ref (.var (.name "vn"))))) (.seq [(.call (.temp 27) (.clo "CanDeclareGlobalVar" []) [(.ref (.var (.name "env"))), (.ref (.var (.name "vn")))]), (.assert (.typeCheck (.ref (.var (.temp 27))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 27))) corpusType_5) (.return_ (.ref (.var (.temp 27)))) (.assign (.var (.temp 27)) (.ref (.field (.var (.temp 27)) (.str "Value")))) false), (.let_ "vnDefinable" (.ref (.var (.temp 27)))), (.if_ (.binary .eq (.ref (.var (.name "vnDefinable"))) (.bool false)) (.seq [(.call (.temp 28) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 29) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 28)))]), (.return_ (.ref (.var (.temp 29))))]) (.seq []) false), (.if_ (.unary .not (.contains (.ref (.var (.name "declaredVarNames"))) (.ref (.var (.name "vn"))))) (.seq [(.push (.ref (.var (.name "vn"))) (.ref (.var (.name "declaredVarNames"))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 24)) (.binary .add (.ref (.var (.temp 24))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.assign (.var (.temp 22)) (.binary .add (.ref (.var (.temp 22))) (.math { num := 1, den := 1 })))])), .nop, (.if_ (.bool false) (.seq [(.sdoCall (.temp 30) (.ref (.var (.name "script"))) "ScriptIsStrict" []), (.let_ "strict" (.ref (.var (.temp 30)))), (.if_ (.binary .eq (.ref (.var (.name "strict"))) (.bool false)) (.seq [(.call (.temp 31) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declaredFunctionNames"))), (.ref (.var (.name "declaredVarNames")))])]), (.let_ "declaredFunctionOrVarNames" (.ref (.var (.temp 31)))), (.expr (.yet "For each |FunctionDeclaration| _f_ that is directly contained in the |StatementList| of any |Block|, |CaseClause|, or |DefaultClause| _x_ such that _script_ Contains _x_ is *true*, do\n  1. Let _F_ be the StringValue of the |BindingIdentifier| of _f_.\n  1. If replacing the |FunctionDeclaration| _f_ with a |VariableStatement| that has _F_ as a |BindingIdentifier| would not produce any Early Errors for _script_, then\n    1. If HasLexicalDeclaration(_env_, _F_) is *false*, then\n      1. Let _fnDefinable_ be ? CanDeclareGlobalVar(_env_, _F_).\n      1. If _fnDefinable_ is *true*, then\n        1. NOTE: A var binding for _F_ is only instantiated here if it is neither a VarDeclaredName nor the name of another |FunctionDeclaration|.\n        1. If _declaredFunctionOrVarNames_ does not contain _F_, then\n          1. Perform ? CreateGlobalVarBinding(_env_, _F_, *false*).\n          1. Append _F_ to _declaredFunctionOrVarNames_.\n        1. [id=\"step-globaldeclarationinstantiation-alt-funcdecl-eval\"] When the |FunctionDeclaration| _f_ is evaluated, perform the following steps in place of the |FunctionDeclaration| Evaluation algorithm provided in <emu-xref href=\"#sec-function-definitions-runtime-semantics-evaluation\"></emu-xref>:\n          1. Let _gEnv_ be the running execution context's VariableEnvironment.\n          1. Let _bEnv_ be the running execution context's LexicalEnvironment.\n          1. Let _fObj_ be ! _bEnv_.GetBindingValue(_F_, *false*).\n          1. Perform ? <emu-meta effects=\"user-code\">_gEnv_.SetMutableBinding(_F_, _fObj_, *false*)</emu-meta>.\n          1. Return ~unused~."))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 32) (.ref (.var (.name "script"))) "LexicallyScopedDeclarations" []), (.let_ "lexDeclarations" (.ref (.var (.temp 32)))), (.let_ "privateEnv" .null), (.assign (.var (.temp 34)) (.ref (.var (.name "lexDeclarations")))), (.assign (.var (.temp 33)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 33))) (.sizeOf (.ref (.var (.temp 34))))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 34)) (.ref (.var (.temp 33)))))), .nop, (.sdoCall (.temp 37) (.ref (.var (.name "d"))) "BoundNames" []), (.assign (.var (.temp 36)) (.ref (.var (.temp 37)))), (.assign (.var (.temp 35)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 35))) (.sizeOf (.ref (.var (.temp 36))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 36)) (.ref (.var (.temp 35)))))), (.sdoCall (.temp 38) (.ref (.var (.name "d"))) "IsConstantDeclaration" []), (.if_ (.binary .eq (.ref (.var (.temp 38))) (.bool true)) (.seq [(.call (.temp 39) (.ref (.field (.var (.name "env")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 39))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 39))) corpusType_5) (.return_ (.ref (.var (.temp 39)))) (.assign (.var (.temp 39)) (.ref (.field (.var (.temp 39)) (.str "Value")))) false)]) (.seq [(.call (.temp 40) (.ref (.field (.var (.name "env")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 40))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 40))) corpusType_5) (.return_ (.ref (.var (.temp 40)))) (.assign (.var (.temp 40)) (.ref (.field (.var (.temp 40)) (.str "Value")))) false)]) false), (.assign (.var (.temp 35)) (.binary .add (.ref (.var (.temp 35))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 33)) (.binary .add (.ref (.var (.temp 33))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 42)) (.ref (.var (.name "functionsToInitialize")))), (.assign (.var (.temp 41)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 41))) (.sizeOf (.ref (.var (.temp 42))))) (.seq [(.let_ "f" (.ref (.field (.var (.temp 42)) (.ref (.var (.temp 41)))))), (.if_ (.typeCheck (.ref (.var (.name "f"))) corpusType_114) (.seq [(.sdoCall (.temp 43) (.ref (.var (.name "f"))) "BoundNames" []), (.let_ "fn" (.ref (.field (.var (.temp 43)) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 44) (.ref (.var (.name "f"))) "InstantiateFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "fo" (.ref (.var (.temp 44)))), (.call (.temp 45) (.clo "CreateGlobalFunctionBinding" []) [(.ref (.var (.name "env"))), (.ref (.var (.name "fn"))), (.ref (.var (.name "fo"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 45))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 45))) corpusType_5) (.return_ (.ref (.var (.temp 45)))) (.assign (.var (.temp 45)) (.ref (.field (.var (.temp 45)) (.str "Value")))) false)]) (.seq []) false), (.assign (.var (.temp 41)) (.binary .add (.ref (.var (.temp 41))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 47)) (.ref (.var (.name "declaredVarNames")))), (.assign (.var (.temp 46)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 46))) (.sizeOf (.ref (.var (.temp 47))))) (.seq [(.let_ "vn" (.ref (.field (.var (.temp 47)) (.ref (.var (.temp 46)))))), (.if_ (.typeCheck (.ref (.var (.name "vn"))) corpusType_21) (.seq [(.call (.temp 48) (.clo "CreateGlobalVarBinding" []) [(.ref (.var (.name "env"))), (.ref (.var (.name "vn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 48))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 48))) corpusType_5) (.return_ (.ref (.var (.temp 48)))) (.assign (.var (.temp 48)) (.ref (.field (.var (.temp 48)) (.str "Value")))) false)]) (.seq []) false), (.assign (.var (.temp 46)) (.binary .add (.ref (.var (.temp 46))) (.math { num := 1, den := 1 })))])), (.call (.temp 49) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 49))))])
}

def corpusFunc_1276 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GroupBy",
  params := [{ name := "items", ty := corpusType_11, optional := false }, { name := "callback", ty := corpusType_11, optional := false }, { name := "keyCoercion", ty := corpusType_508, optional := false }],
  retTy := corpusType_509,
  body := (.seq [(.call (.temp 0) (.clo "RequireObjectCoercible" []) [(.ref (.var (.name "items")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "IsCallable" []) [(.ref (.var (.name "callback")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.let_ "groups" (.list [])), (.call (.temp 4) (.clo "GetIterator" []) [(.ref (.var (.name "items"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 4)))), (.let_ "k" (.math { num := 0, den := 1 })), (.while_ (.bool true) (.seq [(.if_ (.unary .not (.binary .lt (.ref (.var (.name "k"))) (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 53, den := 1 })) (.math { num := 1, den := 1 })))) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.let_ "error" (.ref (.var (.temp 6)))), (.call (.temp 7) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "error")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)]) (.seq []) false), (.call (.temp 8) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 8)))), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.if_ (.typeCheck (.ref (.var (.name "groups"))) corpusType_4) (.return_ (.ref (.var (.name "groups")))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "groups")))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.let_ "value" (.ref (.var (.name "next")))), (.call (.temp 10) (.clo "Call" []) [(.ref (.var (.name "callback"))), .undef, (.list [(.ref (.var (.name "value"))), (.convert .toNumber (.ref (.var (.name "k"))))])]), (.call (.temp 11) (.clo "Completion" []) [(.ref (.var (.temp 10)))]), (.let_ "key" (.ref (.var (.temp 11)))), (.assert (.typeCheck (.ref (.var (.name "key"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "key"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "key")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 12) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "key")))]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.return_ (.ref (.var (.temp 12)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "key"))) corpusType_6)), (.assign (.var (.name "key")) (.ref (.field (.var (.name "key")) (.str "Value")))), (.assign (.var (.name "key")) (.ref (.var (.name "key")))), (.if_ (.binary .eq (.ref (.var (.name "keyCoercion"))) (.enum "property")) (.seq [(.call (.temp 13) (.clo "ToPropertyKey" []) [(.ref (.var (.name "key")))]), (.call (.temp 14) (.clo "Completion" []) [(.ref (.var (.temp 13)))]), (.assign (.var (.name "key")) (.ref (.var (.temp 14)))), (.assert (.typeCheck (.ref (.var (.name "key"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "key"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "key")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 15) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "key")))]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.return_ (.ref (.var (.temp 15)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "key"))) corpusType_6)), (.assign (.var (.name "key")) (.ref (.field (.var (.name "key")) (.str "Value")))), (.assign (.var (.name "key")) (.ref (.var (.name "key"))))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "keyCoercion"))) (.enum "collection"))), (.call (.temp 16) (.clo "CanonicalizeKeyedCollectionKey" []) [(.ref (.var (.name "key")))]), (.assign (.var (.name "key")) (.ref (.var (.temp 16))))]) false), (.call (.temp 17) (.clo "AddValueToKeyedGroup" []) [(.ref (.var (.name "groups"))), (.ref (.var (.name "key"))), (.ref (.var (.name "value")))]), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 })))]))])
}

def corpusFunc_1277 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GroupName[0,0].CapturingGroupName",
  params := [{ name := "this", ty := corpusType_510, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "RegExpIdentifierCodePoints" []), (.let_ "idTextUnescaped" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "CodePointsToString" []) [(.ref (.var (.name "idTextUnescaped")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1278 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GroupSpecifiersThatMatch",
  params := [{ name := "thisGroupName", ty := corpusType_511, optional := false }],
  retTy := corpusType_512,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "thisGroupName"))) "CapturingGroupName" []), (.let_ "name" (.ref (.var (.temp 0)))), (.expr (.yet "Let _pattern_ be the |Pattern| containing _thisGroupName_.")), (.let_ "result" (.list [])), (.expr (.yet "For each |GroupSpecifier| _gs_ that _pattern_ contains, do\n  1. If the CapturingGroupName of _gs_ is _name_, then\n    1. Append _gs_ to _result_.")), (.return_ (.ref (.var (.name "result"))))])
}

def corpusFunc_1279 : Func :=
{
  main := false,
  kind := .absOp,
  name := "HasEitherUnicodeFlag",
  params := [{ name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .or (.binary .eq (.ref (.field (.var (.name "rer")) (.str "Unicode"))) (.bool true)) (.binary .eq (.ref (.field (.var (.name "rer")) (.str "UnicodeSets"))) (.bool true))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1280 : Func :=
{
  main := false,
  kind := .absOp,
  name := "HasLexicalDeclaration",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "DclRec" (.ref (.field (.var (.name "envRec")) (.str "DeclarativeRecord")))), (.call (.temp 0) (.ref (.field (.var (.name "DclRec")) (.str "HasBinding"))) [(.ref (.var (.name "DclRec"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1281 : Func :=
{
  main := false,
  kind := .absOp,
  name := "HasOwnProperty",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "GetOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "desc" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "desc"))) .undef) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1282 : Func :=
{
  main := false,
  kind := .absOp,
  name := "HasProperty",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "HasProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1283 : Func :=
{
  main := false,
  kind := .absOp,
  name := "HasRestrictedGlobalProperty",
  params := [{ name := "envRec", ty := corpusType_212, optional := false }, { name := "N", ty := corpusType_21, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.let_ "ObjRec" (.ref (.field (.var (.name "envRec")) (.str "ObjectRecord")))), (.let_ "globalObject" (.ref (.field (.var (.name "ObjRec")) (.str "BindingObject")))), (.call (.temp 0) (.ref (.field (.var (.name "globalObject")) (.str "GetOwnProperty"))) [(.ref (.var (.name "globalObject"))), (.ref (.var (.name "N")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "existingProp" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "existingProp"))) .undef) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "existingProp")) (.str "Configurable"))) (.bool true)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_1284 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HexLeadSurrogate[0,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_513, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1285 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HexNonSurrogate[0,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_514, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1286 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HexTrailSurrogate[0,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_515, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1287 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HoistableDeclaration[0,0].DeclarationPart",
  params := [{ name := "this", ty := corpusType_516, optional := false }],
  retTy := corpusType_114,
  body := (.seq [(.return_ (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))])
}

def corpusFunc_1288 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HoistableDeclaration[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_516, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1289 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HoistableDeclaration[1,0].DeclarationPart",
  params := [{ name := "this", ty := corpusType_517, optional := false }],
  retTy := corpusType_114,
  body := (.seq [(.return_ (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))])
}

def corpusFunc_1290 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HoistableDeclaration[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_517, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1291 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HoistableDeclaration[2,0].DeclarationPart",
  params := [{ name := "this", ty := corpusType_518, optional := false }],
  retTy := corpusType_114,
  body := (.seq [(.return_ (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))])
}

def corpusFunc_1292 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HoistableDeclaration[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_518, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1293 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HoistableDeclaration[3,0].DeclarationPart",
  params := [{ name := "this", ty := corpusType_519, optional := false }],
  retTy := corpusType_114,
  body := (.seq [(.return_ (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))])
}

def corpusFunc_1294 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "HoistableDeclaration[3,0].Evaluation",
  params := [{ name := "this", ty := corpusType_519, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1295 : Func :=
{
  main := false,
  kind := .absOp,
  name := "HostCallJobCallback",
  params := [{ name := "jobCallback", ty := corpusType_520, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.clo "IsCallable" []) [(.ref (.field (.var (.name "jobCallback")) (.str "Callback")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool true))), (.call (.temp 1) (.clo "Call" []) [(.ref (.field (.var (.name "jobCallback")) (.str "Callback"))), (.ref (.var (.name "V"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)]),
  hostBoundary := true
}

def corpusFunc_1296 : Func :=
{
  main := false,
  kind := .absOp,
  name := "HostEnqueueFinalizationRegistryCleanupJob",
  params := [{ name := "finalizationRegistry", ty := corpusType_296, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.call (.temp 0) (.clo "CleanupFinalizationRegistry" []) [(.ref (.var (.name "finalizationRegistry")))]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "cleanupResult" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "cleanupResult"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "cleanupResult")) (.str "Type"))) (.enum "normal")))) (.seq [(.expr (.yet "perform any host-defined steps for reporting the error."))]) (.seq []) false), (.return_ (.enum "unused"))]),
  hostBoundary := true
}

def corpusFunc_1297 : Func :=
{
  main := false,
  kind := .absOp,
  name := "HostEnqueuePromiseJob",
  params := [{ name := "job", ty := corpusType_115, optional := false }, { name := "realm", ty := corpusType_521, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.call (.temp 0) (.clo "GetActiveScriptOrModule" []) []), (.let_ "newJob" (.record "" [("Job", (.ref (.var (.name "job")))), ("Realm", (.ref (.var (.name "realm")))), ("ScriptOrModule", (.ref (.var (.temp 0))))])), (.push (.ref (.var (.name "newJob"))) (.ref (.var (.global "JOB_QUEUE"))) false), (.return_ (.enum "unused"))]),
  hostBoundary := true
}

def corpusFunc_1298 : Func :=
{
  main := false,
  kind := .absOp,
  name := "HostEnsureCanCompileStrings",
  params := [{ name := "calleeRealm", ty := corpusType_7, optional := false }, { name := "parameterStrings", ty := corpusType_54, optional := false }, { name := "bodyString", ty := corpusType_21, optional := false }, { name := "direct", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))]),
  hostBoundary := true
}

def corpusFunc_1299 : Func :=
{
  main := false,
  kind := .absOp,
  name := "HostEventSet",
  params := [{ name := "execution", ty := corpusType_303, optional := false }],
  retTy := corpusType_393,
  body := (.seq [(.expr (.yet "Return a new Set containing all elements of EventSet(_execution_) that are not in SharedDataBlockEventSet(_execution_)."))]),
  hostBoundary := true
}

end EsmetaIR
