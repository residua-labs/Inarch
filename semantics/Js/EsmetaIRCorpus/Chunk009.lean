import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_900 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[6,0].Evaluation",
  params := [{ name := "this", ty := corpusType_404, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "NamedEvaluation" [(.str "default")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 1))))]) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rhs" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rhs")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 3))))]) false), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 4) (.clo "InitializeBoundName" []) [(.str "*default*"), (.ref (.var (.name "value"))), (.ref (.var (.name "env")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_901 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[6,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_404, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.let_ "entry" (.record "ExportEntryRecord" [("ModuleRequest", .null), ("ImportName", .null), ("LocalName", (.str "*default*")), ("ExportName", (.str "default"))])), (.return_ (.list [(.ref (.var (.name "entry")))]))])
}

def corpusFunc_902 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[6,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_404, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_903 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[6,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_404, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "default")]))])
}

def corpusFunc_904 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[6,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_404, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_905 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[6,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_404, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list [(.ref (.var (.name "this")))]))])
}

def corpusFunc_906 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[6,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_404, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_907 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportFromClause[0,0].ExportEntriesForModule",
  params := [{ name := "this", ty := corpusType_405, optional := false }, { name := "module", ty := corpusType_406, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.let_ "entry" (.record "ExportEntryRecord" [("ModuleRequest", (.ref (.var (.name "module")))), ("ImportName", (.enum "all-but-default")), ("LocalName", .null), ("ExportName", .null)])), (.return_ (.list [(.ref (.var (.name "entry")))]))])
}

def corpusFunc_908 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportFromClause[0,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_405, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_909 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportFromClause[1,0].ExportEntriesForModule",
  params := [{ name := "this", ty := corpusType_407, optional := false }, { name := "module", ty := corpusType_406, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "exportName" (.ref (.var (.temp 0)))), (.let_ "entry" (.record "ExportEntryRecord" [("ModuleRequest", (.ref (.var (.name "module")))), ("ImportName", (.enum "all")), ("LocalName", .null), ("ExportName", (.ref (.var (.name "exportName"))))])), (.return_ (.list [(.ref (.var (.name "entry")))]))])
}

def corpusFunc_910 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportFromClause[1,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_407, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_911 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportFromClause[2,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_408, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportedNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_912 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportSpecifier[0,0].ExportEntriesForModule",
  params := [{ name := "this", ty := corpusType_409, optional := false }, { name := "module", ty := corpusType_406, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "sourceName" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "module"))) .null) (.seq [(.let_ "localName" (.ref (.var (.name "sourceName")))), (.let_ "importName" .null)]) (.seq [(.let_ "localName" .null), (.let_ "importName" (.ref (.var (.name "sourceName"))))]) false), (.return_ (.list [(.record "ExportEntryRecord" [("ModuleRequest", (.ref (.var (.name "module")))), ("ImportName", (.ref (.var (.name "importName")))), ("LocalName", (.ref (.var (.name "localName")))), ("ExportName", (.ref (.var (.name "sourceName"))))])]))])
}

def corpusFunc_913 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportSpecifier[0,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_409, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_914 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportSpecifier[0,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_409, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_915 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportSpecifier[1,0].ExportEntriesForModule",
  params := [{ name := "this", ty := corpusType_410, optional := false }, { name := "module", ty := corpusType_406, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "sourceName" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringValue" []), (.let_ "exportName" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "module"))) .null) (.seq [(.let_ "localName" (.ref (.var (.name "sourceName")))), (.let_ "importName" .null)]) (.seq [(.let_ "localName" .null), (.let_ "importName" (.ref (.var (.name "sourceName"))))]) false), (.return_ (.list [(.record "ExportEntryRecord" [("ModuleRequest", (.ref (.var (.name "module")))), ("ImportName", (.ref (.var (.name "importName")))), ("LocalName", (.ref (.var (.name "localName")))), ("ExportName", (.ref (.var (.name "exportName"))))])]))])
}

def corpusFunc_916 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportSpecifier[1,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_410, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_917 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportSpecifier[1,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_410, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringValue" []), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_918 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportSpecifier[1,0].ReferencedBindings",
  params := [{ name := "this", ty := corpusType_410, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ReferencedBindings" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_919 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportsList[1,0].ExportEntriesForModule",
  params := [{ name := "this", ty := corpusType_411, optional := false }, { name := "module", ty := corpusType_406, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportEntriesForModule" [(.ref (.var (.name "module")))]), (.let_ "specs1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ExportEntriesForModule" [(.ref (.var (.name "module")))]), (.let_ "specs2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "specs1"))), (.ref (.var (.name "specs2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_920 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportsList[1,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_411, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportedBindings" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ExportedBindings" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_921 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportsList[1,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_411, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportedNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ExportedNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_922 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportsList[1,0].ReferencedBindings",
  params := [{ name := "this", ty := corpusType_411, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ReferencedBindings" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ReferencedBindings" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_923 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExpressionBody[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_412, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "exprValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ReturnCompletion" []) [(.ref (.var (.name "exprValue")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_924 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExpressionStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_413, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_925 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Expression[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_414, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_926 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Expression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_415, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_927 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Expression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_415, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_928 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Expression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_415, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_929 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Expression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_415, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_930 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FieldDefinition[0,0].ClassFieldDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_416, optional := false }, { name := "homeObject", ty := corpusType_0, optional := false }],
  retTy := corpusType_417,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "name" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "formalParameterList" (.syntactic "FormalParameters" [true, true] 0 [])), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.str "")), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.var (.name "formalParameterList"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "initializer" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MakeMethod" []) [(.ref (.var (.name "initializer"))), (.ref (.var (.name "homeObject")))]), (.assign (.field (.var (.name "initializer")) (.str "ClassFieldInitializerName")) (.ref (.var (.name "name"))))]) (.seq [(.let_ "initializer" (.enum "empty"))]) false), (.assign (.var (.temp 3)) (.record "ClassFieldDefinitionRecord" [("Name", (.ref (.var (.name "name")))), ("Initializer", (.ref (.var (.name "initializer"))))])), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_931 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FieldDefinition[0,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_416, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_932 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FieldDefinition[0,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_416, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PrivateBoundIdentifiers" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_933 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FieldDefinition[0,0].PropName",
  params := [{ name := "this", ty := corpusType_416, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_934 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FieldDefinition[0,1].ClassFieldDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_416, optional := false }, { name := "homeObject", ty := corpusType_0, optional := false }],
  retTy := corpusType_417,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "name" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "formalParameterList" (.syntactic "FormalParameters" [true, true] 0 [])), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.str "")), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.var (.name "formalParameterList"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "initializer" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MakeMethod" []) [(.ref (.var (.name "initializer"))), (.ref (.var (.name "homeObject")))]), (.assign (.field (.var (.name "initializer")) (.str "ClassFieldInitializerName")) (.ref (.var (.name "name"))))]) (.seq [(.let_ "initializer" (.enum "empty"))]) false), (.assign (.var (.temp 3)) (.record "ClassFieldDefinitionRecord" [("Name", (.ref (.var (.name "name")))), ("Initializer", (.ref (.var (.name "initializer"))))])), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_935 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FieldDefinition[0,1].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_416, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_936 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FieldDefinition[0,1].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_416, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PrivateBoundIdentifiers" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_937 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FieldDefinition[0,1].PropName",
  params := [{ name := "this", ty := corpusType_416, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_938 : Func :=
{
  main := false,
  kind := .absOp,
  name := "FindViaPredicate",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "len", ty := corpusType_22, optional := false }, { name := "direction", ty := corpusType_418, optional := false }, { name := "predicate", ty := corpusType_11, optional := false }, { name := "thisArg", ty := corpusType_11, optional := false }],
  retTy := corpusType_419,
  body := (.seq [(.call (.temp 0) (.clo "IsCallable" []) [(.ref (.var (.name "predicate")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "direction"))) (.enum "ascending")) (.seq [(.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 4)) (.ref (.var (.name "len")))), (.assign (.var (.temp 5)) (.ref (.var (.temp 3)))), (.assign (.var (.temp 6)) (.list [])), (.while_ (.binary .lt (.ref (.var (.temp 5))) (.ref (.var (.temp 4)))) (.seq [(.push (.ref (.var (.temp 5))) (.ref (.var (.temp 6))) false), (.assign (.var (.temp 5)) (.binary .add (.ref (.var (.temp 5))) (.math { num := 1, den := 1 })))])), (.let_ "indices" (.ref (.var (.temp 6))))]) (.seq [(.assign (.var (.temp 7)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 8)) (.ref (.var (.name "len")))), (.assign (.var (.temp 9)) (.binary .sub (.ref (.var (.temp 8))) (.math { num := 1, den := 1 }))), (.assign (.var (.temp 10)) (.list [])), (.while_ (.binary .lt (.binary .sub (.ref (.var (.temp 7))) (.math { num := 1, den := 1 })) (.ref (.var (.temp 9)))) (.seq [(.push (.ref (.var (.temp 9))) (.ref (.var (.temp 10))) false), (.assign (.var (.temp 9)) (.binary .sub (.ref (.var (.temp 9))) (.math { num := 1, den := 1 })))])), (.let_ "indices" (.ref (.var (.temp 10))))]) false), (.assign (.var (.temp 12)) (.ref (.var (.name "indices")))), (.assign (.var (.temp 11)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 11))) (.sizeOf (.ref (.var (.temp 12))))) (.seq [(.let_ "k" (.ref (.field (.var (.temp 12)) (.ref (.var (.temp 11)))))), (.if_ (.typeCheck (.ref (.var (.name "k"))) corpusType_23) (.seq [(.call (.temp 13) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "k"))))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_6)), (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))), (.let_ "Pk" (.ref (.var (.temp 13)))), .nop, (.call (.temp 14) (.clo "Get" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "Pk")))]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 14))) corpusType_5) (.return_ (.ref (.var (.temp 14)))) (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value")))) false), (.let_ "kValue" (.ref (.var (.temp 14)))), (.call (.temp 15) (.clo "Call" []) [(.ref (.var (.name "predicate"))), (.ref (.var (.name "thisArg"))), (.list [(.ref (.var (.name "kValue"))), (.convert .toNumber (.ref (.var (.name "k")))), (.ref (.var (.name "O")))])]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))) false), (.let_ "testResult" (.ref (.var (.temp 15)))), (.call (.temp 16) (.clo "ToBoolean" []) [(.ref (.var (.name "testResult")))]), (.if_ (.binary .eq (.ref (.var (.temp 16))) (.bool true)) (.seq [(.assign (.var (.temp 17)) (.record "" [("Index", (.convert .toNumber (.ref (.var (.name "k"))))), ("Value", (.ref (.var (.name "kValue"))))])), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_4) (.return_ (.ref (.var (.temp 17)))) (.seq []) false), (.call (.temp 18) (.clo "NormalCompletion" []) [(.ref (.var (.temp 17)))]), (.return_ (.ref (.var (.temp 18))))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 11)) (.binary .add (.ref (.var (.temp 11))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 19)) (.record "" [("Index", (.number (-1.0 : Float))), ("Value", .undef)])), (.if_ (.typeCheck (.ref (.var (.temp 19))) corpusType_4) (.return_ (.ref (.var (.temp 19)))) (.seq []) false), (.call (.temp 20) (.clo "NormalCompletion" []) [(.ref (.var (.temp 19)))]), (.return_ (.ref (.var (.temp 20))))])
}

def corpusFunc_939 : Func :=
{
  main := false,
  kind := .absOp,
  name := "FinishLoadingImportedModule",
  params := [{ name := "referrer", ty := corpusType_420, optional := false }, { name := "moduleRequest", ty := corpusType_421, optional := false }, { name := "payload", ty := corpusType_422, optional := false }, { name := "result", ty := corpusType_309, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal"))) (.seq [(.assign (.var (.temp 0)) (.ref (.field (.var (.name "referrer")) (.str "LoadedModules")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 2)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 2)))) (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 0)))))) (.seq [(.let_ "record" (.ref (.field (.var (.temp 0)) (.ref (.var (.temp 1)))))), (.call (.temp 3) (.clo "ModuleRequestsEqual" []) [(.ref (.var (.name "record"))), (.ref (.var (.name "moduleRequest")))]), (.assign (.var (.temp 2)) (.binary .and (.typeCheck (.ref (.var (.name "record"))) corpusType_423) (.binary .eq (.ref (.var (.temp 3))) (.bool true)))), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 2))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "record")) (.str "Module"))) (.ref (.field (.var (.name "result")) (.str "Value")))))]) (.seq [(.push (.record "LoadedModuleRequestRecord" [("Specifier", (.ref (.field (.var (.name "moduleRequest")) (.str "Specifier")))), ("Attributes", (.ref (.field (.var (.name "moduleRequest")) (.str "Attributes")))), ("Module", (.ref (.field (.var (.name "result")) (.str "Value"))))]) (.ref (.field (.var (.name "referrer")) (.str "LoadedModules"))) false)]) false)]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "payload"))) corpusType_310) (.seq [(.call (.temp 4) (.clo "ContinueModuleLoading" []) [(.ref (.var (.name "payload"))), (.ref (.var (.name "result")))])]) (.seq [(.call (.temp 5) (.clo "ContinueDynamicImport" []) [(.ref (.var (.name "payload"))), (.ref (.var (.name "result")))])]) false), (.return_ (.enum "unused"))])
}

def corpusFunc_940 : Func :=
{
  main := false,
  kind := .absOp,
  name := "FlattenIntoArray",
  params := [{ name := "target", ty := corpusType_0, optional := false }, { name := "source", ty := corpusType_0, optional := false }, { name := "sourceLen", ty := corpusType_22, optional := false }, { name := "start", ty := corpusType_22, optional := false }, { name := "depth", ty := corpusType_317, optional := false }, { name := "mapperFunction", ty := corpusType_2, optional := true }, { name := "thisArg", ty := corpusType_11, optional := true }],
  retTy := corpusType_424,
  body := (.seq [(.assign (.var (.temp 0)) (.exists (.var (.name "mapperFunction")))), (.if_ (.ref (.var (.temp 0))) (.seq [(.call (.temp 1) (.clo "IsCallable" []) [(.ref (.var (.name "mapperFunction")))]), (.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.temp 1))) (.bool true))), (.if_ (.ref (.var (.temp 0))) (.seq [(.assign (.var (.temp 0)) (.exists (.var (.name "thisArg")))), (.if_ (.ref (.var (.temp 0))) (.seq [(.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.name "depth"))) (.math { num := 1, den := 1 })))]) (.seq []) false)]) (.seq []) false)]) (.assign (.var (.temp 0)) (.bool true)) false), (.assert (.ref (.var (.temp 0)))), (.let_ "targetIndex" (.ref (.var (.name "start")))), (.let_ "sourceIndex" (.number (0.0 : Float))), (.while_ (.binary .lt (.convert .toMath (.ref (.var (.name "sourceIndex")))) (.ref (.var (.name "sourceLen")))) (.seq [(.call (.temp 2) (.clo "ToString" []) [(.ref (.var (.name "sourceIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "P" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "HasProperty" []) [(.ref (.var (.name "source"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "exists" (.ref (.var (.temp 3)))), (.if_ (.binary .eq (.ref (.var (.name "exists"))) (.bool true)) (.seq [(.call (.temp 4) (.clo "Get" []) [(.ref (.var (.name "source"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "element" (.ref (.var (.temp 4)))), (.if_ (.exists (.var (.name "mapperFunction"))) (.seq [(.call (.temp 5) (.clo "Call" []) [(.ref (.var (.name "mapperFunction"))), (.ref (.var (.name "thisArg"))), (.list [(.ref (.var (.name "element"))), (.ref (.var (.name "sourceIndex"))), (.ref (.var (.name "source")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.assign (.var (.name "element")) (.ref (.var (.temp 5))))]) (.seq []) false), (.let_ "shouldFlatten" (.bool false)), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "depth")))) (.seq [(.call (.temp 6) (.clo "IsArray" []) [(.ref (.var (.name "element")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.assign (.var (.name "shouldFlatten")) (.ref (.var (.temp 6))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "shouldFlatten"))) (.bool true)) (.seq [(.if_ (.binary .equal (.ref (.var (.name "depth"))) (.infinity true)) (.seq [(.let_ "newDepth" (.infinity true))]) (.seq [(.let_ "newDepth" (.binary .sub (.ref (.var (.name "depth"))) (.math { num := 1, den := 1 })))]) false), (.call (.temp 7) (.clo "LengthOfArrayLike" []) [(.ref (.var (.name "element")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "elementLen" (.ref (.var (.temp 7)))), (.call (.temp 8) (.clo "FlattenIntoArray" []) [(.ref (.var (.name "target"))), (.ref (.var (.name "element"))), (.ref (.var (.name "elementLen"))), (.ref (.var (.name "targetIndex"))), (.ref (.var (.name "newDepth")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.assign (.var (.name "targetIndex")) (.ref (.var (.temp 8))))]) (.seq [(.if_ (.unary .not (.binary .lt (.ref (.var (.name "targetIndex"))) (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 53, den := 1 })) (.math { num := 1, den := 1 })))) (.seq [(.call (.temp 9) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 10) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.call (.temp 11) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "targetIndex"))))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_6)), (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))), (.call (.temp 12) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "target"))), (.ref (.var (.temp 11))), (.ref (.var (.name "element")))]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))) false), (.assign (.var (.name "targetIndex")) (.binary .add (.ref (.var (.name "targetIndex"))) (.math { num := 1, den := 1 })))]) false)]) (.seq []) false), (.assign (.var (.name "sourceIndex")) (.binary .add (.ref (.var (.name "sourceIndex"))) (.number (1.0 : Float))))])), (.if_ (.typeCheck (.ref (.var (.name "targetIndex"))) corpusType_4) (.return_ (.ref (.var (.name "targetIndex")))) (.seq []) false), (.call (.temp 13) (.clo "NormalCompletion" []) [(.ref (.var (.name "targetIndex")))]), (.return_ (.ref (.var (.temp 13))))])
}

def corpusFunc_941 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForBinding[0,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_425, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_942 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForBinding[1,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_426, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_943 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ForBodyEvaluation",
  params := [{ name := "test", ty := corpusType_427, optional := false }, { name := "increment", ty := corpusType_427, optional := false }, { name := "stmt", ty := corpusType_428, optional := false }, { name := "perIterationBindings", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "V" .undef), (.call (.temp 0) (.clo "CreatePerIterationEnvironment" []) [(.ref (.var (.name "perIterationBindings")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.while_ (.bool true) (.seq [(.if_ (.unary .not (.binary .eq (.ref (.var (.name "test"))) (.enum "empty"))) (.seq [(.sdoCall (.temp 1) (.ref (.var (.name "test"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "testRef" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "testRef")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "testValue" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "ToBoolean" []) [(.ref (.var (.name "testValue")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool false)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 5) (.ref (.var (.name "stmt"))) "Evaluation" []), (.call (.temp 6) (.clo "Completion" []) [(.ref (.var (.temp 5)))]), (.let_ "result" (.ref (.var (.temp 6)))), (.call (.temp 7) (.clo "LoopContinues" []) [(.ref (.var (.name "result"))), (.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 7))) (.bool false)) (.seq [(.call (.temp 8) (.clo "UpdateEmpty" []) [(.ref (.var (.name "result"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "result")) (.str "Value"))))]) (.seq []) false), (.call (.temp 9) (.clo "CreatePerIterationEnvironment" []) [(.ref (.var (.name "perIterationBindings")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "increment"))) (.enum "empty"))) (.seq [(.sdoCall (.temp 10) (.ref (.var (.name "increment"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.let_ "incRef" (.ref (.var (.temp 10)))), (.call (.temp 11) (.clo "GetValue" []) [(.ref (.var (.name "incRef")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false)]) (.seq []) false)]))])
}

def corpusFunc_944 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForDeclaration[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_429, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_945 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForDeclaration[0,0].ForDeclarationBindingInitialization",
  params := [{ name := "this", ty := corpusType_429, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_946 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForDeclaration[0,0].ForDeclarationBindingInstantiation",
  params := [{ name := "this", ty := corpusType_429, optional := false }, { name := "environment", ty := corpusType_189, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.assign (.var (.temp 1)) (.ref (.var (.temp 2)))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "name" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsConstantDeclaration" []), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.call (.temp 4) (.ref (.field (.var (.name "environment")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "environment"))), (.ref (.var (.name "name"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value"))))]) (.seq [(.call (.temp 5) (.ref (.field (.var (.name "environment")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "environment"))), (.ref (.var (.name "name"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value"))))]) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "unused"))])
}

def corpusFunc_947 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForDeclaration[0,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_429, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IsDestructuring" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_948 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ForInOfBodyEvaluation",
  params := [{ name := "lhs", ty := corpusType_114, optional := false }, { name := "stmt", ty := corpusType_428, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "iterationKind", ty := corpusType_430, optional := false }, { name := "lhsKind", ty := corpusType_431, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }, { name := "iteratorKind", ty := corpusType_362, optional := true }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "iteratorKind")))) (.seq [(.assign (.var (.name "iteratorKind")) (.enum "sync"))]) (.seq []) false), (.let_ "oldEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "V" .undef), (.sdoCall (.temp 0) (.ref (.var (.name "lhs"))) "IsDestructuring" []), (.let_ "destructuring" (.ref (.var (.temp 0)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "destructuring"))) (.bool true)) (.binary .eq (.ref (.var (.name "lhsKind"))) (.enum "assignment"))) (.seq [(.assert (.typeCheck (.ref (.var (.name "lhs"))) corpusType_432)), (.let_ "assignmentPattern" (.parse (.ref (.var (.name "lhs"))) (.grammarSymbol "AssignmentPattern" [])))]) (.seq []) false), (.while_ (.bool true) (.seq [(.call (.temp 1) (.clo "Call" []) [(.ref (.field (.var (.name "iteratorRecord")) (.str "NextMethod"))), (.ref (.field (.var (.name "iteratorRecord")) (.str "Iterator")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "nextResult" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "iteratorKind"))) (.enum "async")) (.seq [(.call (.temp 2) (.clo "Await" []) [(.ref (.var (.name "nextResult")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.assign (.var (.name "nextResult")) (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "nextResult"))) corpusType_0)) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.clo "IteratorComplete" []) [(.ref (.var (.name "nextResult")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "done" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.ref (.var (.name "done"))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.call (.temp 7) (.clo "IteratorValue" []) [(.ref (.var (.name "nextResult")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "nextValue" (.ref (.var (.temp 7)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "lhsKind"))) (.enum "assignment")) (.binary .eq (.ref (.var (.name "lhsKind"))) (.enum "var-binding"))) (.seq [(.if_ (.binary .eq (.ref (.var (.name "destructuring"))) (.bool true)) (.seq [(.if_ (.binary .eq (.ref (.var (.name "lhsKind"))) (.enum "assignment")) (.seq [(.sdoCall (.temp 8) (.ref (.var (.name "assignmentPattern"))) "DestructuringAssignmentEvaluation" [(.ref (.var (.name "nextValue")))]), (.call (.temp 9) (.clo "Completion" []) [(.ref (.var (.temp 8)))]), (.let_ "status" (.ref (.var (.temp 9))))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "lhsKind"))) (.enum "var-binding"))), (.assert (.typeCheck (.ref (.var (.name "lhs"))) corpusType_433)), (.sdoCall (.temp 10) (.ref (.var (.name "lhs"))) "BindingInitialization" [(.ref (.var (.name "nextValue"))), .undef]), (.call (.temp 11) (.clo "Completion" []) [(.ref (.var (.temp 10)))]), (.let_ "status" (.ref (.var (.temp 11))))]) false)]) (.seq [(.sdoCall (.temp 12) (.ref (.var (.name "lhs"))) "Evaluation" []), (.call (.temp 13) (.clo "Completion" []) [(.ref (.var (.temp 12)))]), (.let_ "lhsRef" (.ref (.var (.temp 13)))), (.assign (.var (.temp 14)) (.binary .eq (.ref (.var (.name "lhsKind"))) (.enum "assignment"))), (.if_ (.ref (.var (.temp 14))) (.seq [(.sdoCall (.temp 15) (.ref (.var (.name "lhs"))) "AssignmentTargetType" []), (.assign (.var (.temp 14)) (.binary .eq (.ref (.var (.temp 15))) (.enum "web-compat")))]) (.seq []) false), (.if_ (.ref (.var (.temp 14))) (.seq [(.call (.temp 16) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 17) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 16)))]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "lhsRef"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "lhsRef")) (.str "Type"))) (.enum "normal")))) (.seq [(.let_ "status" (.ref (.var (.name "lhsRef"))))]) (.seq [(.call (.temp 18) (.clo "PutValue" []) [(.ref (.field (.var (.name "lhsRef")) (.str "Value"))), (.ref (.var (.name "nextValue")))]), (.call (.temp 19) (.clo "Completion" []) [(.ref (.var (.temp 18)))]), (.let_ "status" (.ref (.var (.temp 19))))]) false)]) false)]) (.seq [(.assert (.binary .eq (.ref (.var (.name "lhsKind"))) (.enum "lexical-binding"))), (.assert (.typeCheck (.ref (.var (.name "lhs"))) corpusType_434)), (.call (.temp 20) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "oldEnv")))]), (.let_ "iterationEnv" (.ref (.var (.temp 20)))), (.sdoCall (.temp 21) (.ref (.var (.name "lhs"))) "ForDeclarationBindingInstantiation" [(.ref (.var (.name "iterationEnv")))]), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "iterationEnv")))), (.if_ (.binary .eq (.ref (.var (.name "destructuring"))) (.bool true)) (.seq [(.sdoCall (.temp 22) (.ref (.var (.name "lhs"))) "ForDeclarationBindingInitialization" [(.ref (.var (.name "nextValue"))), (.ref (.var (.name "iterationEnv")))]), (.call (.temp 23) (.clo "Completion" []) [(.ref (.var (.temp 22)))]), (.let_ "status" (.ref (.var (.temp 23))))]) (.seq [(.assert (.yet "_lhs_ binds a single name")), (.sdoCall (.temp 24) (.ref (.var (.name "lhs"))) "BoundNames" []), (.let_ "lhsName" (.ref (.field (.var (.temp 24)) (.math { num := 0, den := 1 })))), (.call (.temp 25) (.clo "ResolveBinding" []) [(.ref (.var (.name "lhsName")))]), (.assert (.typeCheck (.ref (.var (.temp 25))) corpusType_6)), (.assign (.var (.temp 25)) (.ref (.field (.var (.temp 25)) (.str "Value")))), (.let_ "lhsRef" (.ref (.var (.temp 25)))), (.call (.temp 26) (.clo "InitializeReferencedBinding" []) [(.ref (.var (.name "lhsRef"))), (.ref (.var (.name "nextValue")))]), (.call (.temp 27) (.clo "Completion" []) [(.ref (.var (.temp 26)))]), (.let_ "status" (.ref (.var (.temp 27))))]) false)]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "status"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "status")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.if_ (.binary .eq (.ref (.var (.name "iterationKind"))) (.enum "enumerate")) (.seq [(.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false), (.assert (.binary .eq (.ref (.var (.name "iterationKind"))) (.enum "iterate"))), (.if_ (.binary .eq (.ref (.var (.name "iteratorKind"))) (.enum "async")) (.seq [(.call (.temp 28) (.clo "AsyncIteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 28))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 28))) corpusType_5) (.return_ (.ref (.var (.temp 28)))) (.return_ (.ref (.var (.temp 28)))) false)]) (.seq []) false), (.call (.temp 29) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 29))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 29))) corpusType_5) (.return_ (.ref (.var (.temp 29)))) (.return_ (.ref (.var (.temp 29)))) false)]) (.seq []) false), (.sdoCall (.temp 30) (.ref (.var (.name "stmt"))) "Evaluation" []), (.call (.temp 31) (.clo "Completion" []) [(.ref (.var (.temp 30)))]), (.let_ "result" (.ref (.var (.temp 31)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.call (.temp 32) (.clo "LoopContinues" []) [(.ref (.var (.name "result"))), (.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 32))) (.bool false)) (.seq [(.call (.temp 33) (.clo "UpdateEmpty" []) [(.ref (.var (.name "result"))), (.ref (.var (.name "V")))]), (.call (.temp 34) (.clo "Completion" []) [(.ref (.var (.temp 33)))]), (.assign (.var (.name "status")) (.ref (.var (.temp 34)))), (.if_ (.binary .eq (.ref (.var (.name "iterationKind"))) (.enum "enumerate")) (.seq [(.assert (.typeCheck (.ref (.var (.name "status"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "status"))) corpusType_5) (.return_ (.ref (.var (.name "status")))) (.return_ (.ref (.var (.name "status")))) false)]) (.seq []) false), (.assert (.binary .eq (.ref (.var (.name "iterationKind"))) (.enum "iterate"))), (.if_ (.binary .eq (.ref (.var (.name "iteratorKind"))) (.enum "async")) (.seq [(.call (.temp 35) (.clo "AsyncIteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 35))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 35))) corpusType_5) (.return_ (.ref (.var (.temp 35)))) (.return_ (.ref (.var (.temp 35)))) false)]) (.seq []) false), (.call (.temp 36) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "status")))]), (.assert (.typeCheck (.ref (.var (.temp 36))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 36))) corpusType_5) (.return_ (.ref (.var (.temp 36)))) (.return_ (.ref (.var (.temp 36)))) false)]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "result")) (.str "Value"))))]) (.seq []) false)]))])
}

def corpusFunc_949 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ForInOfHeadEvaluation",
  params := [{ name := "uninitializedBoundNames", ty := corpusType_54, optional := false }, { name := "expr", ty := corpusType_435, optional := false }, { name := "iterationKind", ty := corpusType_436, optional := false }],
  retTy := corpusType_437,
  body := (.seq [(.let_ "oldEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.if_ (.unary .not (.binary .eq (.sizeOf (.ref (.var (.name "uninitializedBoundNames")))) (.math { num := 0, den := 1 }))) (.seq [(.call (.temp 0) (.clo "__HAS_DUPLICATE__" []) [(.ref (.var (.name "uninitializedBoundNames")))]), (.assert (.unary .not (.ref (.var (.temp 0))))), (.call (.temp 1) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "oldEnv")))]), (.let_ "newEnv" (.ref (.var (.temp 1)))), (.assign (.var (.temp 3)) (.ref (.var (.name "uninitializedBoundNames")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "name" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.if_ (.typeCheck (.ref (.var (.name "name"))) corpusType_21) (.seq [(.call (.temp 4) (.ref (.field (.var (.name "newEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "newEnv"))), (.ref (.var (.name "name"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "newEnv"))))]) (.seq []) false), (.sdoCall (.temp 5) (.ref (.var (.name "expr"))) "Evaluation" []), (.call (.temp 6) (.clo "Completion" []) [(.ref (.var (.temp 5)))]), (.let_ "exprRef" (.ref (.var (.temp 6)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "exprRef"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "exprRef"))) corpusType_5) (.return_ (.ref (.var (.name "exprRef")))) (.assign (.var (.name "exprRef")) (.ref (.field (.var (.name "exprRef")) (.str "Value")))) false), (.call (.temp 7) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "exprValue" (.ref (.var (.temp 7)))), (.if_ (.binary .eq (.ref (.var (.name "iterationKind"))) (.enum "enumerate")) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "exprValue"))) .undef) (.binary .eq (.ref (.var (.name "exprValue"))) .null)) (.seq [(.assign (.var (.temp 8)) (.record "CompletionRecord" [("Type", (.enum "break")), ("Value", (.enum "empty")), ("Target", (.enum "empty"))])), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_4) (.return_ (.ref (.var (.temp 8)))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.call (.temp 10) (.clo "ToObject" []) [(.ref (.var (.name "exprValue")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_6)), (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))), (.let_ "obj" (.ref (.var (.temp 10)))), (.call (.temp 11) (.clo "EnumerateObjectProperties" []) [(.ref (.var (.name "obj")))]), (.let_ "iterator" (.ref (.var (.temp 11)))), (.call (.temp 12) (.clo "GetV" []) [(.ref (.var (.name "iterator"))), (.str "next")]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_6)), (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))), (.let_ "nextMethod" (.ref (.var (.temp 12)))), (.assign (.var (.temp 13)) (.record "IteratorRecord" [("Iterator", (.ref (.var (.name "iterator")))), ("NextMethod", (.ref (.var (.name "nextMethod")))), ("Done", (.bool false))])), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_4) (.return_ (.ref (.var (.temp 13)))) (.seq []) false), (.call (.temp 14) (.clo "NormalCompletion" []) [(.ref (.var (.temp 13)))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.assert (.binary .or (.binary .eq (.ref (.var (.name "iterationKind"))) (.enum "iterate")) (.binary .eq (.ref (.var (.name "iterationKind"))) (.enum "async-iterate")))), (.if_ (.binary .eq (.ref (.var (.name "iterationKind"))) (.enum "async-iterate")) (.seq [(.let_ "iteratorKind" (.enum "async"))]) (.seq [(.let_ "iteratorKind" (.enum "sync"))]) false), (.call (.temp 15) (.clo "GetIterator" []) [(.ref (.var (.name "exprValue"))), (.ref (.var (.name "iteratorKind")))]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.return_ (.ref (.var (.temp 15)))) false)])
}

def corpusFunc_950 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_438, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_951 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_438, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_952 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_438, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_953 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[0,0].ForInOfLoopEvaluation",
  params := [{ name := "this", ty := corpusType_438, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.call (.temp 0) (.clo "ForInOfHeadEvaluation" []) [(.list []), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "enumerate")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "keyResult" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ForInOfBodyEvaluation" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.ref (.var (.name "keyResult"))), (.enum "enumerate"), (.enum "assignment"), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_954 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_438, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_955 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_438, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_956 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_438, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_957 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_439, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_958 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_439, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_959 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_439, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_960 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[1,0].ForInOfLoopEvaluation",
  params := [{ name := "this", ty := corpusType_439, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.call (.temp 0) (.clo "ForInOfHeadEvaluation" []) [(.list []), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "enumerate")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "keyResult" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ForInOfBodyEvaluation" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.ref (.var (.name "keyResult"))), (.enum "enumerate"), (.enum "var-binding"), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_961 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_439, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_962 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_439, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_963 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_439, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.let_ "declarations1" (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))])), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_964 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[2,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_440, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_965 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[2,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_440, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_966 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[2,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_440, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_967 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[2,0].ForInOfLoopEvaluation",
  params := [{ name := "this", ty := corpusType_440, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.call (.temp 1) (.clo "ForInOfHeadEvaluation" []) [(.ref (.var (.temp 0))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "enumerate")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "keyResult" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ForInOfBodyEvaluation" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.ref (.var (.name "keyResult"))), (.enum "enumerate"), (.enum "lexical-binding"), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_968 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_440, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_969 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[2,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_440, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_970 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[2,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_440, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_971 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[3,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_441, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_972 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[3,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_441, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_973 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[3,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_441, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_974 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[3,0].ForInOfLoopEvaluation",
  params := [{ name := "this", ty := corpusType_441, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.call (.temp 0) (.clo "ForInOfHeadEvaluation" []) [(.list []), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "iterate")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "keyResult" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ForInOfBodyEvaluation" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.ref (.var (.name "keyResult"))), (.enum "iterate"), (.enum "assignment"), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_975 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_441, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_976 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[3,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_441, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_977 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[3,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_441, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_978 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[4,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_442, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_979 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[4,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_442, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_980 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[4,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_442, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_981 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[4,0].ForInOfLoopEvaluation",
  params := [{ name := "this", ty := corpusType_442, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.call (.temp 0) (.clo "ForInOfHeadEvaluation" []) [(.list []), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "iterate")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "keyResult" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ForInOfBodyEvaluation" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.ref (.var (.name "keyResult"))), (.enum "iterate"), (.enum "var-binding"), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_982 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[4,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_442, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_983 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[4,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_442, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_984 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[4,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_442, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.let_ "declarations1" (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))])), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_985 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[5,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_443, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_986 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[5,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_443, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_987 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[5,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_443, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_988 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[5,0].ForInOfLoopEvaluation",
  params := [{ name := "this", ty := corpusType_443, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.call (.temp 1) (.clo "ForInOfHeadEvaluation" []) [(.ref (.var (.temp 0))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "iterate")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "keyResult" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ForInOfBodyEvaluation" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.ref (.var (.name "keyResult"))), (.enum "iterate"), (.enum "lexical-binding"), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_989 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[5,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_443, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_990 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[5,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_443, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_991 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[5,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_443, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_992 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[6,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_444, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_993 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[6,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_444, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_994 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[6,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_444, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_995 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[6,0].ForInOfLoopEvaluation",
  params := [{ name := "this", ty := corpusType_444, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.call (.temp 0) (.clo "ForInOfHeadEvaluation" []) [(.list []), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "async-iterate")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "keyResult" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ForInOfBodyEvaluation" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.ref (.var (.name "keyResult"))), (.enum "iterate"), (.enum "assignment"), (.ref (.var (.name "labelSet"))), (.enum "async")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_996 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[6,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_444, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_997 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[6,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_444, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_998 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[7,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_445, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_999 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[7,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_445, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

end EsmetaIR
