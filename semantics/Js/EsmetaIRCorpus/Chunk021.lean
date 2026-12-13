import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_2100 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[0,0].PropName",
  params := [{ name := "this", ty := corpusType_619, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2101 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[0,0].SpecialMethod",
  params := [{ name := "this", ty := corpusType_619, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2102 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[1,0].SpecialMethod",
  params := [{ name := "this", ty := corpusType_621, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2103 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[2,0].SpecialMethod",
  params := [{ name := "this", ty := corpusType_622, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2104 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[3,0].SpecialMethod",
  params := [{ name := "this", ty := corpusType_623, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2105 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[4,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_624, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2106 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[4,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_624, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsArguments" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2107 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[4,0].HasDirectSuper",
  params := [{ name := "this", ty := corpusType_624, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2108 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[4,0].MethodDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_624, optional := false }, { name := "object", ty := corpusType_0, optional := false }, { name := "enumerable", ty := corpusType_19, optional := false }],
  retTy := corpusType_136,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "propKey" (.ref (.var (.temp 0)))), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.let_ "formalParameterList" (.syntactic "FormalParameters" [true, true] 0 [])), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.var (.name "formalParameterList"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MakeMethod" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "object")))]), (.call (.temp 3) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "propKey"))), (.str "get")]), (.if_ (.typeCheck (.ref (.var (.name "propKey"))) corpusType_290) (.seq [(.assign (.var (.temp 4)) (.record "PrivateElement" [("Key", (.ref (.var (.name "propKey")))), ("Kind", (.enum "accessor")), ("Get", (.ref (.var (.name "closure")))), ("Set", .undef)])), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.let_ "desc" (.record "PropertyDescriptor" [("Get", (.ref (.var (.name "closure")))), ("Enumerable", (.ref (.var (.name "enumerable")))), ("Configurable", (.bool true))])), (.call (.temp 6) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "object"))), (.ref (.var (.name "propKey"))), (.ref (.var (.name "desc")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2109 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[4,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_624, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PrivateBoundIdentifiers" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2110 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[4,0].PropName",
  params := [{ name := "this", ty := corpusType_624, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2111 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[4,0].SpecialMethod",
  params := [{ name := "this", ty := corpusType_624, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2112 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[5,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_625, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2113 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[5,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_625, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsArguments" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2114 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[5,0].HasDirectSuper",
  params := [{ name := "this", ty := corpusType_625, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2115 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[5,0].MethodDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_625, optional := false }, { name := "object", ty := corpusType_0, optional := false }, { name := "enumerable", ty := corpusType_19, optional := false }],
  retTy := corpusType_136,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "propKey" (.ref (.var (.temp 0)))), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MakeMethod" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "object")))]), (.call (.temp 3) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "propKey"))), (.str "set")]), (.if_ (.typeCheck (.ref (.var (.name "propKey"))) corpusType_290) (.seq [(.assign (.var (.temp 4)) (.record "PrivateElement" [("Key", (.ref (.var (.name "propKey")))), ("Kind", (.enum "accessor")), ("Get", .undef), ("Set", (.ref (.var (.name "closure"))))])), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.let_ "desc" (.record "PropertyDescriptor" [("Set", (.ref (.var (.name "closure")))), ("Enumerable", (.ref (.var (.name "enumerable")))), ("Configurable", (.bool true))])), (.call (.temp 6) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "object"))), (.ref (.var (.name "propKey"))), (.ref (.var (.name "desc")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2116 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[5,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_625, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PrivateBoundIdentifiers" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2117 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[5,0].PropName",
  params := [{ name := "this", ty := corpusType_625, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2118 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[5,0].SpecialMethod",
  params := [{ name := "this", ty := corpusType_625, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2119 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MightBothParticipate",
  params := [{ name := "x", ty := corpusType_114, optional := false }, { name := "y", ty := corpusType_114, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.assert (.yet "_x_ and _y_ have the same enclosing |Pattern|")), (.expr (.yet "If the enclosing |Pattern| contains a <emu-grammar>Disjunction :: Alternative `|` Disjunction</emu-grammar> Parse Node such that either _x_ is contained within the |Alternative| and _y_ is contained within the derived |Disjunction|, or _x_ is contained within the derived |Disjunction| and _y_ is contained within the |Alternative|, return *false*.")), (.return_ (.bool true))])
}

def corpusFunc_2120 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MinFromTime",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_626,
  body := (.seq [(.return_ (.convert .toNumber (.binary .mod (.unary .floor (.convert .toMath (.binary .div (.ref (.var (.name "t"))) (.number (60000.0 : Float))))) (.math { num := 60, den := 1 }))))])
}

def corpusFunc_2121 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleBody[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_627, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "result" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal"))) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Value"))) (.enum "empty"))) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)])
}

def corpusFunc_2122 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleExportName[0,0].ReferencedBindings",
  params := [{ name := "this", ty := corpusType_628, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]))])
}

def corpusFunc_2123 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleExportName[1,0].ReferencedBindings",
  params := [{ name := "this", ty := corpusType_629, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]))])
}

def corpusFunc_2124 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleExportName[1,0].StringValue",
  params := [{ name := "this", ty := corpusType_629, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "SV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2125 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[0,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_630, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ModuleRequests" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2126 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_631, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.let_ "hasDuplicates" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasDuplicates"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2127 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_631, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2128 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_631, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2129 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_631, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "sl" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "s" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "UpdateEmpty" []) [(.ref (.var (.name "s"))), (.ref (.var (.name "sl")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2130 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_631, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportEntries" []), (.let_ "entries1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ExportEntries" []), (.let_ "entries2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "entries1"))), (.ref (.var (.name "entries2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2131 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_631, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportedBindings" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ExportedBindings" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2132 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_631, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportedNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ExportedNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2133 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].ImportEntries",
  params := [{ name := "this", ty := corpusType_631, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ImportEntries" []), (.let_ "entries1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ImportEntries" []), (.let_ "entries2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "entries1"))), (.ref (.var (.name "entries2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2134 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_631, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2135 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_631, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2136 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_631, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ModuleRequests" []), (.let_ "requests" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ModuleRequests" []), (.let_ "additionalRequests" (.ref (.var (.temp 1)))), (.assign (.var (.temp 3)) (.ref (.var (.name "additionalRequests")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "mr" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.if_ (.typeCheck (.ref (.var (.name "mr"))) corpusType_421) (.seq [(.assign (.var (.temp 4)) (.ref (.var (.name "requests")))), (.assign (.var (.temp 5)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 6)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 6)))) (.binary .lt (.ref (.var (.temp 5))) (.sizeOf (.ref (.var (.temp 4)))))) (.seq [(.let_ "mr2" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 5)))))), (.call (.temp 7) (.clo "ModuleRequestsEqual" []) [(.ref (.var (.name "mr"))), (.ref (.var (.name "mr2")))]), (.assign (.var (.temp 6)) (.binary .and (.typeCheck (.ref (.var (.name "mr2"))) corpusType_421) (.binary .eq (.ref (.var (.temp 7))) (.bool true)))), (.assign (.var (.temp 5)) (.binary .add (.ref (.var (.temp 5))) (.math { num := 1, den := 1 })))])), (.if_ (.unary .not (.ref (.var (.temp 6)))) (.seq [(.push (.ref (.var (.name "mr"))) (.ref (.var (.name "requests"))) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "requests"))))])
}

def corpusFunc_2137 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_631, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2138 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItemList[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_631, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2139 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_632, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2140 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_632, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2141 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_632, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2142 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_632, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2143 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_632, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2144 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_632, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2145 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_632, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2146 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_632, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2147 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_632, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2148 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_632, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2149 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_632, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2150 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_633, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2151 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_633, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2152 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_633, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2153 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[1,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_633, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportedNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2154 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[1,0].ImportEntries",
  params := [{ name := "this", ty := corpusType_633, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2155 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[1,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_633, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.expr (.yet "If |ExportDeclaration| is `export` |VariableStatement|, return a new empty List.")), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2156 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_633, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.expr (.yet "If |ExportDeclaration| is `export` |VariableStatement|, return the BoundNames of |ExportDeclaration|.")), (.return_ (.list []))])
}

def corpusFunc_2157 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_633, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.expr (.yet "If |ExportDeclaration| is `export` |VariableStatement|, return the VarScopedDeclarations of |VariableStatement|.")), (.return_ (.list []))])
}

def corpusFunc_2158 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[2,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_634, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2159 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[2,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_634, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2160 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[2,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_634, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2161 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[2,0].ImportEntries",
  params := [{ name := "this", ty := corpusType_634, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2162 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[2,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_634, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2163 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ModuleItem[2,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_634, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2164 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ModuleNamespaceCreate",
  params := [{ name := "module", ty := corpusType_327, optional := false }, { name := "exports", ty := corpusType_54, optional := false }],
  retTy := corpusType_490,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "Namespace"))) (.enum "empty"))), (.let_ "internalSlotsList" (.list [(.str "Module"), (.str "Exports")])), (.call (.temp 0) (.clo "MakeBasicObject" []) [(.ref (.var (.name "internalSlotsList")))]), (.let_ "M" (.ref (.var (.temp 0)))), (.expr (.yet "Set _M_'s essential internal methods to the definitions specified in <emu-xref href=\"#sec-module-namespace-exotic-objects\"></emu-xref>.")), (.assign (.field (.var (.name "M")) (.str "Module")) (.ref (.var (.name "module")))), (.expr (.yet "Let _sortedExports_ be a List whose elements are the elements of _exports_, sorted according to lexicographic code unit order.")), (.assign (.field (.var (.name "M")) (.str "Exports")) (.ref (.var (.name "sortedExports")))), (.expr (.yet "Create own properties of _M_ corresponding to the definitions in <emu-xref href=\"#sec-module-namespace-objects\"></emu-xref>.")), (.assign (.field (.var (.name "module")) (.str "Namespace")) (.ref (.var (.name "M")))), (.return_ (.ref (.var (.name "M"))))])
}

def corpusFunc_2165 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ModuleRequestsEqual",
  params := [{ name := "left", ty := corpusType_635, optional := false }, { name := "right", ty := corpusType_635, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "left")) (.str "Specifier"))) (.ref (.field (.var (.name "right")) (.str "Specifier"))))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.let_ "leftAttrs" (.ref (.field (.var (.name "left")) (.str "Attributes")))), (.let_ "rightAttrs" (.ref (.field (.var (.name "right")) (.str "Attributes")))), (.let_ "leftAttrsCount" (.sizeOf (.ref (.var (.name "leftAttrs"))))), (.let_ "rightAttrsCount" (.sizeOf (.ref (.var (.name "rightAttrs"))))), (.if_ (.unary .not (.binary .equal (.ref (.var (.name "leftAttrsCount"))) (.ref (.var (.name "rightAttrsCount"))))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.assign (.var (.temp 1)) (.ref (.var (.name "leftAttrs")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "l" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "l"))) corpusType_636) (.seq [(.assign (.var (.temp 2)) (.ref (.var (.name "rightAttrs")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 4)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 4)))) (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 2)))))) (.seq [(.let_ "r" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 3)))))), (.assign (.var (.temp 4)) (.binary .and (.typeCheck (.ref (.var (.name "r"))) corpusType_636) (.binary .and (.binary .eq (.ref (.field (.var (.name "l")) (.str "Key"))) (.ref (.field (.var (.name "r")) (.str "Key")))) (.binary .eq (.ref (.field (.var (.name "l")) (.str "Value"))) (.ref (.field (.var (.name "r")) (.str "Value"))))))), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.if_ (.unary .not (.ref (.var (.temp 4)))) (.seq [(.return_ (.bool false))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.bool true))])
}

def corpusFunc_2166 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Module[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_637, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2167 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Module[0,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_637, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2168 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Module[0,0].ImportEntries",
  params := [{ name := "this", ty := corpusType_637, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2169 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Module[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_637, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2170 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Module[0,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_637, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2171 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Module[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_637, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2172 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MonthFromTime",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_638,
  body := (.seq [(.call (.temp 0) (.clo "InLeapYear" []) [(.ref (.var (.name "t")))]), (.let_ "inLeapYear" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "DayWithinYear" []) [(.ref (.var (.name "t")))]), (.let_ "dayWithinYear" (.ref (.var (.temp 1)))), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.number (31.0 : Float))) (.seq [(.return_ (.number (0.0 : Float)))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (59.0 : Float)) (.ref (.var (.name "inLeapYear"))))) (.seq [(.return_ (.number (1.0 : Float)))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (90.0 : Float)) (.ref (.var (.name "inLeapYear"))))) (.seq [(.return_ (.number (2.0 : Float)))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (120.0 : Float)) (.ref (.var (.name "inLeapYear"))))) (.seq [(.return_ (.number (3.0 : Float)))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (151.0 : Float)) (.ref (.var (.name "inLeapYear"))))) (.seq [(.return_ (.number (4.0 : Float)))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (181.0 : Float)) (.ref (.var (.name "inLeapYear"))))) (.seq [(.return_ (.number (5.0 : Float)))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (212.0 : Float)) (.ref (.var (.name "inLeapYear"))))) (.seq [(.return_ (.number (6.0 : Float)))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (243.0 : Float)) (.ref (.var (.name "inLeapYear"))))) (.seq [(.return_ (.number (7.0 : Float)))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (273.0 : Float)) (.ref (.var (.name "inLeapYear"))))) (.seq [(.return_ (.number (8.0 : Float)))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (304.0 : Float)) (.ref (.var (.name "inLeapYear"))))) (.seq [(.return_ (.number (9.0 : Float)))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (334.0 : Float)) (.ref (.var (.name "inLeapYear"))))) (.seq [(.return_ (.number (10.0 : Float)))]) (.seq []) false), (.assert (.binary .lt (.ref (.var (.name "dayWithinYear"))) (.binary .add (.number (365.0 : Float)) (.ref (.var (.name "inLeapYear")))))), (.return_ (.number (11.0 : Float)))])
}

def corpusFunc_2173 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MultiplicativeExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_639, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2174 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MultiplicativeExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_639, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "opText" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))), (.call (.temp 0) (.clo "EvaluateStringOrNumericBinaryExpression" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.var (.name "opText"))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2175 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MultiplicativeExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_639, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2176 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MultiplicativeExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_639, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2177 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NameSpaceImport[0,0].ImportEntriesForModule",
  params := [{ name := "this", ty := corpusType_640, optional := false }, { name := "module", ty := corpusType_421, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "localName" (.ref (.var (.temp 0)))), (.let_ "entry" (.record "ImportEntryRecord" [("ModuleRequest", (.ref (.var (.name "module")))), ("ImportName", (.enum "namespace-object")), ("LocalName", (.ref (.var (.name "localName"))))])), (.return_ (.list [(.ref (.var (.name "entry")))]))])
}

def corpusFunc_2178 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NamedExports[0,0].ExportEntriesForModule",
  params := [{ name := "this", ty := corpusType_641, optional := false }, { name := "module", ty := corpusType_406, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2179 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NamedExports[0,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_641, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2180 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NamedExports[0,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_641, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2181 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NamedExports[0,0].ReferencedBindings",
  params := [{ name := "this", ty := corpusType_641, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2182 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NamedImports[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_642, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2183 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NamedImports[0,0].ImportEntriesForModule",
  params := [{ name := "this", ty := corpusType_642, optional := false }, { name := "module", ty := corpusType_421, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2184 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NestedClass[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_643, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2185 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NestedClass[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_644, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "CharacterComplement" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "A")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2186 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NestedClass[1,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_644, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2187 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NestedClass[2,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_645, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2188 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NewDeclarativeEnvironment",
  params := [{ name := "E", ty := corpusType_482, optional := false }],
  retTy := corpusType_189,
  body := (.seq [(.let_ "env" (.record "DeclarativeEnvironmentRecord" [("CreateImmutableBinding", (.clo "Record[DeclarativeEnvironmentRecord].CreateImmutableBinding" [])), ("CreateMutableBinding", (.clo "Record[DeclarativeEnvironmentRecord].CreateMutableBinding" [])), ("DeleteBinding", (.clo "Record[DeclarativeEnvironmentRecord].DeleteBinding" [])), ("GetBindingValue", (.clo "Record[DeclarativeEnvironmentRecord].GetBindingValue" [])), ("HasBinding", (.clo "Record[DeclarativeEnvironmentRecord].HasBinding" [])), ("HasSuperBinding", (.clo "Record[DeclarativeEnvironmentRecord].HasSuperBinding" [])), ("HasThisBinding", (.clo "Record[DeclarativeEnvironmentRecord].HasThisBinding" [])), ("InitializeBinding", (.clo "Record[DeclarativeEnvironmentRecord].InitializeBinding" [])), ("SetMutableBinding", (.clo "Record[DeclarativeEnvironmentRecord].SetMutableBinding" [])), ("WithBaseObject", (.clo "Record[DeclarativeEnvironmentRecord].WithBaseObject" [])), ("__MAP__", (.map corpusType_21 corpusType_646 []))])), (.assign (.field (.var (.name "env")) (.str "OuterEnv")) (.ref (.var (.name "E")))), (.return_ (.ref (.var (.name "env"))))])
}

def corpusFunc_2189 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NewExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_647, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2190 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NewExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_647, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateNew" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.enum "empty")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2191 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NewExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_647, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2192 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NewExpression[1,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_647, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2193 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NewExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_647, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2194 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NewExpression[1,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_647, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2195 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NewFunctionEnvironment",
  params := [{ name := "F", ty := corpusType_73, optional := false }, { name := "newTarget", ty := corpusType_460, optional := false }],
  retTy := corpusType_170,
  body := (.seq [(.let_ "env" (.record "FunctionEnvironmentRecord" [("CreateImmutableBinding", (.clo "Record[DeclarativeEnvironmentRecord].CreateImmutableBinding" [])), ("CreateMutableBinding", (.clo "Record[DeclarativeEnvironmentRecord].CreateMutableBinding" [])), ("DeleteBinding", (.clo "Record[DeclarativeEnvironmentRecord].DeleteBinding" [])), ("GetBindingValue", (.clo "Record[DeclarativeEnvironmentRecord].GetBindingValue" [])), ("GetThisBinding", (.clo "Record[FunctionEnvironmentRecord].GetThisBinding" [])), ("HasBinding", (.clo "Record[DeclarativeEnvironmentRecord].HasBinding" [])), ("HasSuperBinding", (.clo "Record[FunctionEnvironmentRecord].HasSuperBinding" [])), ("HasThisBinding", (.clo "Record[FunctionEnvironmentRecord].HasThisBinding" [])), ("InitializeBinding", (.clo "Record[DeclarativeEnvironmentRecord].InitializeBinding" [])), ("SetMutableBinding", (.clo "Record[DeclarativeEnvironmentRecord].SetMutableBinding" [])), ("WithBaseObject", (.clo "Record[DeclarativeEnvironmentRecord].WithBaseObject" [])), ("__MAP__", (.map corpusType_21 corpusType_646 []))])), (.assign (.field (.var (.name "env")) (.str "FunctionObject")) (.ref (.var (.name "F")))), (.if_ (.binary .eq (.ref (.field (.var (.name "F")) (.str "ThisMode"))) (.enum "lexical")) (.seq [(.assign (.field (.var (.name "env")) (.str "ThisBindingStatus")) (.enum "lexical"))]) (.seq [(.assign (.field (.var (.name "env")) (.str "ThisBindingStatus")) (.enum "uninitialized"))]) false), (.assign (.field (.var (.name "env")) (.str "NewTarget")) (.ref (.var (.name "newTarget")))), (.assign (.field (.var (.name "env")) (.str "OuterEnv")) (.ref (.field (.var (.name "F")) (.str "Environment")))), (.return_ (.ref (.var (.name "env"))))])
}

def corpusFunc_2196 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NewGlobalEnvironment",
  params := [{ name := "G", ty := corpusType_0, optional := false }, { name := "thisValue", ty := corpusType_0, optional := false }],
  retTy := corpusType_212,
  body := (.seq [(.call (.temp 0) (.clo "NewObjectEnvironment" []) [(.ref (.var (.name "G"))), (.bool false), .null]), (.let_ "objRec" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "NewDeclarativeEnvironment" []) [.null]), (.let_ "dclRec" (.ref (.var (.temp 1)))), (.let_ "env" (.record "GlobalEnvironmentRecord" [("CreateImmutableBinding", (.clo "Record[GlobalEnvironmentRecord].CreateImmutableBinding" [])), ("CreateMutableBinding", (.clo "Record[GlobalEnvironmentRecord].CreateMutableBinding" [])), ("DeleteBinding", (.clo "Record[GlobalEnvironmentRecord].DeleteBinding" [])), ("GetBindingValue", (.clo "Record[GlobalEnvironmentRecord].GetBindingValue" [])), ("GetThisBinding", (.clo "Record[GlobalEnvironmentRecord].GetThisBinding" [])), ("HasBinding", (.clo "Record[GlobalEnvironmentRecord].HasBinding" [])), ("HasSuperBinding", (.clo "Record[GlobalEnvironmentRecord].HasSuperBinding" [])), ("HasThisBinding", (.clo "Record[GlobalEnvironmentRecord].HasThisBinding" [])), ("InitializeBinding", (.clo "Record[GlobalEnvironmentRecord].InitializeBinding" [])), ("SetMutableBinding", (.clo "Record[GlobalEnvironmentRecord].SetMutableBinding" [])), ("WithBaseObject", (.clo "Record[GlobalEnvironmentRecord].WithBaseObject" [])), ("__MAP__", (.map corpusType_21 corpusType_646 []))])), (.assign (.field (.var (.name "env")) (.str "ObjectRecord")) (.ref (.var (.name "objRec")))), (.assign (.field (.var (.name "env")) (.str "GlobalThisValue")) (.ref (.var (.name "thisValue")))), (.assign (.field (.var (.name "env")) (.str "DeclarativeRecord")) (.ref (.var (.name "dclRec")))), (.assign (.field (.var (.name "env")) (.str "OuterEnv")) .null), (.return_ (.ref (.var (.name "env"))))])
}

def corpusFunc_2197 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NewModuleEnvironment",
  params := [{ name := "E", ty := corpusType_125, optional := false }],
  retTy := corpusType_326,
  body := (.seq [(.let_ "env" (.record "ModuleEnvironmentRecord" [("CreateImmutableBinding", (.clo "Record[DeclarativeEnvironmentRecord].CreateImmutableBinding" [])), ("CreateImportBinding", (.clo "CreateImportBinding" [])), ("CreateMutableBinding", (.clo "Record[DeclarativeEnvironmentRecord].CreateMutableBinding" [])), ("DeleteBinding", (.clo "Record[DeclarativeEnvironmentRecord].DeleteBinding" [])), ("GetBindingValue", (.clo "Record[ModuleEnvironmentRecord].GetBindingValue" [])), ("GetThisBinding", (.clo "Record[ModuleEnvironmentRecord].GetThisBinding" [])), ("HasBinding", (.clo "Record[DeclarativeEnvironmentRecord].HasBinding" [])), ("HasSuperBinding", (.clo "Record[DeclarativeEnvironmentRecord].HasSuperBinding" [])), ("HasThisBinding", (.clo "Record[ModuleEnvironmentRecord].HasThisBinding" [])), ("InitializeBinding", (.clo "Record[DeclarativeEnvironmentRecord].InitializeBinding" [])), ("SetMutableBinding", (.clo "Record[DeclarativeEnvironmentRecord].SetMutableBinding" [])), ("WithBaseObject", (.clo "Record[DeclarativeEnvironmentRecord].WithBaseObject" [])), ("__MAP__", (.map corpusType_21 corpusType_646 []))])), (.assign (.field (.var (.name "env")) (.str "OuterEnv")) (.ref (.var (.name "E")))), (.return_ (.ref (.var (.name "env"))))])
}

def corpusFunc_2198 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NewObjectEnvironment",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "W", ty := corpusType_19, optional := false }, { name := "E", ty := corpusType_482, optional := false }],
  retTy := corpusType_383,
  body := (.seq [(.let_ "env" (.record "ObjectEnvironmentRecord" [("CreateMutableBinding", (.clo "Record[ObjectEnvironmentRecord].CreateMutableBinding" [])), ("DeleteBinding", (.clo "Record[ObjectEnvironmentRecord].DeleteBinding" [])), ("GetBindingValue", (.clo "Record[ObjectEnvironmentRecord].GetBindingValue" [])), ("HasBinding", (.clo "Record[ObjectEnvironmentRecord].HasBinding" [])), ("HasSuperBinding", (.clo "Record[ObjectEnvironmentRecord].HasSuperBinding" [])), ("HasThisBinding", (.clo "Record[ObjectEnvironmentRecord].HasThisBinding" [])), ("InitializeBinding", (.clo "Record[ObjectEnvironmentRecord].InitializeBinding" [])), ("SetMutableBinding", (.clo "Record[ObjectEnvironmentRecord].SetMutableBinding" [])), ("WithBaseObject", (.clo "Record[ObjectEnvironmentRecord].WithBaseObject" [])), ("__MAP__", (.map corpusType_21 corpusType_646 []))])), (.assign (.field (.var (.name "env")) (.str "BindingObject")) (.ref (.var (.name "O")))), (.assign (.field (.var (.name "env")) (.str "IsWithEnvironment")) (.ref (.var (.name "W")))), (.assign (.field (.var (.name "env")) (.str "OuterEnv")) (.ref (.var (.name "E")))), (.return_ (.ref (.var (.name "env"))))])
}

def corpusFunc_2199 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NewPrivateEnvironment",
  params := [{ name := "outerPrivateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_648,
  body := (.seq [(.let_ "names" (.list [])), (.return_ (.record "PrivateEnvironmentRecord" [("OuterPrivateEnvironment", (.ref (.var (.name "outerPrivateEnv")))), ("Names", (.ref (.var (.name "names")))), ("__MAP__", (.map corpusType_21 corpusType_646 []))]))])
}

end EsmetaIR
