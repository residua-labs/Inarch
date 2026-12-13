import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_300 : Func :=
{
  main := false,
  kind := .absOp,
  name := "BinaryOr",
  params := [{ name := "x", ty := corpusType_169, optional := false }, { name := "y", ty := corpusType_169, optional := false }],
  retTy := corpusType_169,
  body := (.seq [(.if_ (.binary .or (.binary .equal (.ref (.var (.name "x"))) (.math { num := 1, den := 1 })) (.binary .equal (.ref (.var (.name "y"))) (.math { num := 1, den := 1 }))) (.seq [(.return_ (.math { num := 1, den := 1 }))]) (.seq []) false), (.return_ (.math { num := 0, den := 1 }))])
}

def corpusFunc_301 : Func :=
{
  main := false,
  kind := .absOp,
  name := "BinaryXor",
  params := [{ name := "x", ty := corpusType_169, optional := false }, { name := "y", ty := corpusType_169, optional := false }],
  retTy := corpusType_169,
  body := (.seq [(.if_ (.binary .and (.binary .equal (.ref (.var (.name "x"))) (.math { num := 1, den := 1 })) (.binary .equal (.ref (.var (.name "y"))) (.math { num := 0, den := 1 }))) (.seq [(.return_ (.math { num := 1, den := 1 }))]) (.seq []) false), (.if_ (.binary .and (.binary .equal (.ref (.var (.name "x"))) (.math { num := 0, den := 1 })) (.binary .equal (.ref (.var (.name "y"))) (.math { num := 1, den := 1 }))) (.seq [(.return_ (.math { num := 1, den := 1 }))]) (.seq []) false), (.return_ (.math { num := 0, den := 1 }))])
}

def corpusFunc_302 : Func :=
{
  main := false,
  kind := .absOp,
  name := "BindThisValue",
  params := [{ name := "envRec", ty := corpusType_170, optional := false }, { name := "V", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "envRec")) (.str "ThisBindingStatus"))) (.enum "lexical")))), (.if_ (.binary .eq (.ref (.field (.var (.name "envRec")) (.str "ThisBindingStatus"))) (.enum "initialized")) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assign (.field (.var (.name "envRec")) (.str "ThisValue")) (.ref (.var (.name "V")))), (.assign (.field (.var (.name "envRec")) (.str "ThisBindingStatus")) (.enum "initialized")), (.call (.temp 2) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_303 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElementList[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_171, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_304 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElementList[1,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_171, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsExpression" []), (.let_ "has" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_305 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElementList[1,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_171, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_306 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_172, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_307 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,0].HasInitializer",
  params := [{ name := "this", ty := corpusType_172, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_308 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_172, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_309 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_172, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.let_ "v" .undef), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 0) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "next"))) (.enum "done"))) (.seq [(.assign (.var (.name "v")) (.ref (.var (.name "next"))))]) (.seq []) false)]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 2))))]) (.seq []) false), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "v"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_310 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,0].KeyedBindingInitialization",
  params := [{ name := "this", ty := corpusType_172, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }, { name := "propertyName", ty := corpusType_91, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetV" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "propertyName")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 0)))), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 2))))]) (.seq []) false), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "v"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_311 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,1].BoundNames",
  params := [{ name := "this", ty := corpusType_172, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_312 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,1].ContainsExpression",
  params := [{ name := "this", ty := corpusType_172, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_313 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,1].HasInitializer",
  params := [{ name := "this", ty := corpusType_172, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_314 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,1].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_172, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_315 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,1].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_172, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.let_ "v" .undef), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 0) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "next"))) (.enum "done"))) (.seq [(.assign (.var (.name "v")) (.ref (.var (.name "next"))))]) (.seq []) false)]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 2))))]) (.seq []) false), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "v"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_316 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElement[1,1].KeyedBindingInitialization",
  params := [{ name := "this", ty := corpusType_172, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }, { name := "propertyName", ty := corpusType_91, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetV" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "propertyName")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 0)))), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 2))))]) (.seq []) false), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "v"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_317 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElisionElement[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_173, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_318 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElisionElement[0,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_173, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_319 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElisionElement[0,1].BoundNames",
  params := [{ name := "this", ty := corpusType_173, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_320 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElisionElement[0,1].ContainsExpression",
  params := [{ name := "this", ty := corpusType_173, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_321 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingElisionElement[0,1].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_173, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_322 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[0,0].BindingInitialization",
  params := [{ name := "this", ty := corpusType_174, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "name" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "InitializeBoundName" []) [(.ref (.var (.name "name"))), (.ref (.var (.name "value"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_323 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_174, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_324 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_174, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "StringValue" []), (.let_ "bindingId" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_325 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[1,0].BindingInitialization",
  params := [{ name := "this", ty := corpusType_175, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "InitializeBoundName" []) [(.str "yield"), (.ref (.var (.name "value"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_326 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_175, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "yield")]))])
}

def corpusFunc_327 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_175, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "StringValue" []), (.let_ "bindingId" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_328 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[1,0].StringValue",
  params := [{ name := "this", ty := corpusType_175, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.return_ (.str "yield"))])
}

def corpusFunc_329 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[2,0].BindingInitialization",
  params := [{ name := "this", ty := corpusType_176, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "InitializeBoundName" []) [(.str "await"), (.ref (.var (.name "value"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_330 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[2,0].BoundNames",
  params := [{ name := "this", ty := corpusType_176, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "await")]))])
}

def corpusFunc_331 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_176, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "StringValue" []), (.let_ "bindingId" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_332 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingIdentifier[2,0].StringValue",
  params := [{ name := "this", ty := corpusType_176, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.return_ (.str "await"))])
}

def corpusFunc_333 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingList[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_177, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_334 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingList[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_177, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_335 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingPattern[0,0].BindingInitialization",
  params := [{ name := "this", ty := corpusType_178, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "RequireObjectCoercible" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_336 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingPattern[1,0].BindingInitialization",
  params := [{ name := "this", ty := corpusType_179, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "result" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "result")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)])
}

def corpusFunc_337 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingPropertyList[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_180, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_338 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingPropertyList[1,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_180, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsExpression" []), (.let_ "has" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_339 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingPropertyList[1,0].PropertyBindingInitialization",
  params := [{ name := "this", ty := corpusType_180, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_102,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyBindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "boundNames" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "PropertyBindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "nextNames" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "boundNames"))), (.ref (.var (.name "nextNames")))])]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_340 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingProperty[0,0].PropertyBindingInitialization",
  params := [{ name := "this", ty := corpusType_181, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_102,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "name" (.ref (.field (.var (.temp 0)) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "KeyedBindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment"))), (.ref (.var (.name "name")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.assign (.var (.temp 2)) (.list [(.ref (.var (.name "name")))])), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_341 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingProperty[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_182, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_342 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingProperty[1,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_182, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsComputedPropertyKey" []), (.let_ "has" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_343 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingProperty[1,0].PropertyBindingInitialization",
  params := [{ name := "this", ty := corpusType_182, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_102,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "P" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "KeyedBindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.assign (.var (.temp 2)) (.list [(.ref (.var (.name "P")))])), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_344 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingRestElement[0,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_183, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_345 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingRestElement[0,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_183, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.temp 0))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lhs" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ArrayCreate" []) [(.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "A" (.ref (.var (.temp 2)))), (.let_ "n" (.math { num := 0, den := 1 })), (.while_ (.bool true) (.seq [(.let_ "next" (.enum "done")), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "next")) (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.if_ (.binary .eq (.ref (.var (.name "environment"))) .undef) (.seq [(.call (.temp 4) (.clo "PutValue" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "A")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)]) (.seq []) false), (.call (.temp 5) (.clo "InitializeReferencedBinding" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "A")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)]) (.seq []) false), (.call (.temp 6) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "n"))))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))), (.call (.temp 7) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.ref (.var (.temp 6))), (.ref (.var (.name "next")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_6)), (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))), (.assign (.var (.name "n")) (.binary .add (.ref (.var (.name "n"))) (.math { num := 1, den := 1 })))]))])
}

def corpusFunc_346 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingRestElement[1,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_184, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_347 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingRestElement[1,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_184, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "ArrayCreate" []) [(.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "A" (.ref (.var (.temp 0)))), (.let_ "n" (.math { num := 0, den := 1 })), (.while_ (.bool true) (.seq [(.let_ "next" (.enum "done")), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.assign (.var (.name "next")) (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "A"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "n"))))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.ref (.var (.temp 3))), (.ref (.var (.name "next")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.assign (.var (.name "n")) (.binary .add (.ref (.var (.name "n"))) (.math { num := 1, den := 1 })))]))])
}

def corpusFunc_348 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BindingRestProperty[0,0].RestBindingInitialization",
  params := [{ name := "this", ty := corpusType_185, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }, { name := "excludedNames", ty := corpusType_107, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.temp 0))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lhs" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "restObj" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "CopyDataProperties" []) [(.ref (.var (.name "restObj"))), (.ref (.var (.name "value"))), (.ref (.var (.name "excludedNames")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.if_ (.binary .eq (.ref (.var (.name "environment"))) .undef) (.seq [(.call (.temp 4) (.clo "PutValue" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "restObj")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)]) (.seq []) false), (.call (.temp 5) (.clo "InitializeReferencedBinding" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "restObj")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)])
}

def corpusFunc_349 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseANDExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_186, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_350 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseANDExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_186, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateStringOrNumericBinaryExpression" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.str "&"), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_351 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseANDExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_186, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_352 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseANDExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_186, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_353 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseORExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_187, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_354 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseORExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_187, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateStringOrNumericBinaryExpression" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.str "|"), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_355 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseORExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_187, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_356 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseORExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_187, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_357 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseXORExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_188, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_358 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseXORExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_188, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateStringOrNumericBinaryExpression" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.str "^"), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_359 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseXORExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_188, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_360 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BitwiseXORExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_188, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_361 : Func :=
{
  main := false,
  kind := .absOp,
  name := "BlockDeclarationInstantiation",
  params := [{ name := "code", ty := corpusType_114, optional := false }, { name := "env", ty := corpusType_189, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "code"))) "LexicallyScopedDeclarations" []), (.let_ "declarations" (.ref (.var (.temp 0)))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.assign (.var (.temp 2)) (.ref (.var (.name "declarations")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.sdoCall (.temp 5) (.ref (.var (.name "d"))) "BoundNames" []), (.assign (.var (.temp 4)) (.ref (.var (.temp 5)))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.sdoCall (.temp 6) (.ref (.var (.name "d"))) "IsConstantDeclaration" []), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool true)) (.seq [(.call (.temp 7) (.ref (.field (.var (.name "env")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_6)), (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value"))))]) (.seq [(.if_ (.bool false) (.seq [(.call (.temp 8) (.ref (.field (.var (.name "env")) (.str "HasBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_6)), (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.temp 8))) (.bool false)) (.seq [(.call (.temp 9) (.ref (.field (.var (.name "env")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_6)), (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value"))))]) (.seq []) false)]) (.seq [(.call (.temp 10) (.ref (.field (.var (.name "env")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_6)), (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value"))))]) false)]) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "d"))) corpusType_190) (.seq [(.sdoCall (.temp 11) (.ref (.var (.name "d"))) "BoundNames" []), (.let_ "fn" (.ref (.field (.var (.temp 11)) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 12) (.ref (.var (.name "d"))) "InstantiateFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "fo" (.ref (.var (.temp 12)))), (.if_ (.bool false) (.seq [(.if_ (.yet "the binding for _fn_ in _env_ is an uninitialized binding") (.seq [(.call (.temp 13) (.ref (.field (.var (.name "env")) (.str "InitializeBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "fn"))), (.ref (.var (.name "fo")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_6)), (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value"))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "d"))) corpusType_191)), (.call (.temp 14) (.ref (.field (.var (.name "env")) (.str "SetMutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "fn"))), (.ref (.var (.name "fo"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_6)), (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value"))))]) false)]) (.seq [(.call (.temp 15) (.ref (.field (.var (.name "env")) (.str "InitializeBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "fn"))), (.ref (.var (.name "fo")))]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_6)), (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value"))))]) false)]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "unused"))])
}

def corpusFunc_362 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Block[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_192, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_363 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Block[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_192, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_364 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Block[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_192, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_365 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Block[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_192, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_366 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Block[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_192, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_367 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Block[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_192, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_368 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Block[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_192, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_369 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Block[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_192, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_370 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Block[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_192, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "oldEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "oldEnv")))]), (.let_ "blockEnv" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "BlockDeclarationInstantiation" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.var (.name "blockEnv")))]), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "blockEnv")))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "blockValue" (.ref (.var (.temp 3)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "blockValue"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "blockValue"))) corpusType_5) (.return_ (.ref (.var (.name "blockValue")))) (.return_ (.ref (.var (.name "blockValue")))) false)])
}

def corpusFunc_371 : Func :=
{
  main := false,
  kind := .absOp,
  name := "BoundFunctionCreate",
  params := [{ name := "targetFunction", ty := corpusType_2, optional := false }, { name := "boundThis", ty := corpusType_11, optional := false }, { name := "boundArgs", ty := corpusType_117, optional := false }],
  retTy := corpusType_193,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "targetFunction")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "targetFunction")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "proto" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.list [(.str "Prototype"), (.str "Extensible")]), (.list [(.str "BoundTargetFunction"), (.str "BoundThis"), (.str "BoundArguments")])])]), (.let_ "internalSlotsList" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MakeBasicObject" []) [(.ref (.var (.name "internalSlotsList")))]), (.let_ "obj" (.ref (.var (.temp 2)))), (.assign (.field (.var (.name "obj")) (.str "Prototype")) (.ref (.var (.name "proto")))), (.assign (.field (.var (.name "obj")) (.str "Call")) (.clo "Record[BoundFunctionExoticObject].Call" [])), (.call (.temp 3) (.clo "IsConstructor" []) [(.ref (.var (.name "targetFunction")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.assign (.field (.var (.name "obj")) (.str "Construct")) (.clo "Record[BoundFunctionExoticObject].Construct" []))]) (.seq []) false), (.assign (.field (.var (.name "obj")) (.str "BoundTargetFunction")) (.ref (.var (.name "targetFunction")))), (.assign (.field (.var (.name "obj")) (.str "BoundThis")) (.ref (.var (.name "boundThis")))), (.assign (.field (.var (.name "obj")) (.str "BoundArguments")) (.ref (.var (.name "boundArgs")))), (.if_ (.typeCheck (.ref (.var (.name "obj"))) corpusType_4) (.return_ (.ref (.var (.name "obj")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "obj")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_372 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BreakStatement[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_194, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_373 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BreakStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_194, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.assign (.var (.temp 0)) (.record "CompletionRecord" [("Type", (.enum "break")), ("Value", (.enum "empty")), ("Target", (.enum "empty"))])), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_374 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BreakStatement[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_195, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.if_ (.contains (.ref (.var (.name "labelSet"))) (.ref (.var (.temp 0)))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_375 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BreakStatement[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_195, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "label" (.ref (.var (.temp 0)))), (.assign (.var (.temp 1)) (.record "CompletionRecord" [("Type", (.enum "break")), ("Value", (.enum "empty")), ("Target", (.ref (.var (.name "label"))))])), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_376 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BreakableStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_196, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "iterationSet"))), (.ref (.var (.name "labelSet")))])]), (.let_ "newIterationSet" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "newIterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_377 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BreakableStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_196, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "newLabelSet" (.list [])), (.sdoCall (.temp 0) (.ref (.var (.name "this"))) "LabelledEvaluation" [(.ref (.var (.name "newLabelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_378 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BreakableStatement[0,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_196, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LoopEvaluation" [(.ref (.var (.name "labelSet")))]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "stmtResult" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "stmtResult"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "stmtResult")) (.str "Type"))) (.enum "break"))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "stmtResult")) (.str "Target"))) (.enum "empty")) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "stmtResult")) (.str "Value"))) (.enum "empty")) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.assign (.var (.name "stmtResult")) (.ref (.var (.temp 2))))]) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.field (.var (.name "stmtResult")) (.str "Value")))]), (.assign (.var (.name "stmtResult")) (.ref (.var (.temp 3))))]) false)]) (.seq []) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "stmtResult"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "stmtResult"))) corpusType_5) (.return_ (.ref (.var (.name "stmtResult")))) (.return_ (.ref (.var (.name "stmtResult")))) false)])
}

def corpusFunc_379 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BreakableStatement[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_198, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "newLabelSet" (.list [])), (.sdoCall (.temp 0) (.ref (.var (.name "this"))) "LabelledEvaluation" [(.ref (.var (.name "newLabelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_380 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "BreakableStatement[1,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_198, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "stmtResult" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "stmtResult"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "stmtResult")) (.str "Type"))) (.enum "break"))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "stmtResult")) (.str "Target"))) (.enum "empty")) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "stmtResult")) (.str "Value"))) (.enum "empty")) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.assign (.var (.name "stmtResult")) (.ref (.var (.temp 2))))]) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.field (.var (.name "stmtResult")) (.str "Value")))]), (.assign (.var (.name "stmtResult")) (.ref (.var (.temp 3))))]) false)]) (.seq []) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "stmtResult"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "stmtResult"))) corpusType_5) (.return_ (.ref (.var (.name "stmtResult")))) (.return_ (.ref (.var (.name "stmtResult")))) false)])
}

def corpusFunc_381 : Func :=
{
  main := false,
  kind := .absOp,
  name := "BuiltinCallOrConstruct",
  params := [{ name := "F", ty := corpusType_199, optional := false }, { name := "thisArgument", ty := corpusType_200, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }, { name := "newTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.let_ "callerContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), .nop, (.let_ "calleeContext" (.record "ExecutionContext" [])), (.assign (.field (.var (.name "calleeContext")) (.str "Function")) (.ref (.var (.name "F")))), (.let_ "calleeRealm" (.ref (.field (.var (.name "F")) (.str "Realm")))), (.assign (.field (.var (.name "calleeContext")) (.str "Realm")) (.ref (.var (.name "calleeRealm")))), (.assign (.field (.var (.name "calleeContext")) (.str "ScriptOrModule")) .null), .nop, (.push (.ref (.var (.name "calleeContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.if_ (.binary .eq (.ref (.field (.var (.name "F")) (.str "Async"))) (.bool true)) (.seq [(.call (.temp 0) (.clo "NewPromiseCapability" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "promiseCapability" (.ref (.var (.temp 0)))), (.let_ "resultsClosure" (.clo "BuiltinCallOrConstruct:clo0" ["F", "thisArgument", "argumentsList", "newTarget"])), (.call (.temp 1) (.clo "AsyncFunctionStart" []) [(.ref (.var (.name "promiseCapability"))), (.ref (.var (.name "resultsClosure")))]), (.pop (.temp 2) (.ref (.var (.global "EXECUTION_STACK"))) true), (.assign (.var (.temp 3)) (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "thisArgument"))) (.enum "uninitialized")) (.call (.name "result") (.ref (.field (.var (.name "F")) (.str "__CODE__"))) [.undef, (.ref (.var (.name "argumentsList"))), (.ref (.var (.name "newTarget")))]) (.call (.name "result") (.ref (.field (.var (.name "F")) (.str "__CODE__"))) [(.ref (.var (.name "thisArgument"))), (.ref (.var (.name "argumentsList"))), .undef]) false), .nop, (.pop (.temp 5) (.ref (.var (.global "EXECUTION_STACK"))) true), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)])
}

def corpusFunc_382 : Func :=
{
  main := false,
  kind := .clo,
  name := "BuiltinCallOrConstruct:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "thisArgument"))) (.enum "uninitialized")) (.call (.name "result") (.ref (.field (.var (.name "F")) (.str "__CODE__"))) [.undef, (.ref (.var (.name "argumentsList"))), (.ref (.var (.name "newTarget")))]) (.call (.name "result") (.ref (.field (.var (.name "F")) (.str "__CODE__"))) [(.ref (.var (.name "thisArgument"))), (.ref (.var (.name "argumentsList"))), .undef]) false), .nop, (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal"))) (.seq [(.call (.temp 0) (.clo "ReturnCompletion" []) [(.ref (.field (.var (.name "result")) (.str "Value")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.name "result")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_383 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ByteListBitwiseOp",
  params := [{ name := "op", ty := corpusType_168, optional := false }, { name := "xBytes", ty := corpusType_155, optional := false }, { name := "yBytes", ty := corpusType_155, optional := false }],
  retTy := corpusType_155,
  body := (.seq [(.assert (.binary .equal (.sizeOf (.ref (.var (.name "xBytes")))) (.sizeOf (.ref (.var (.name "yBytes")))))), (.let_ "result" (.list [])), (.let_ "i" (.math { num := 0, den := 1 })), (.assign (.var (.temp 1)) (.ref (.var (.name "xBytes")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "xByte" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.let_ "yByte" (.ref (.field (.var (.name "yBytes")) (.ref (.var (.name "i")))))), (.if_ (.binary .eq (.ref (.var (.name "op"))) (.str "&")) (.seq [(.let_ "resultByte" (.binary .band (.ref (.var (.name "xByte"))) (.ref (.var (.name "yByte")))))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "op"))) (.str "^")) (.seq [(.let_ "resultByte" (.binary .bxor (.ref (.var (.name "xByte"))) (.ref (.var (.name "yByte")))))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "op"))) (.str "|"))), (.let_ "resultByte" (.binary .bor (.ref (.var (.name "xByte"))) (.ref (.var (.name "yByte")))))]) false)]) false), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 }))), (.push (.ref (.var (.name "resultByte"))) (.ref (.var (.name "result"))) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "result"))))])
}

def corpusFunc_384 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ByteListEqual",
  params := [{ name := "xBytes", ty := corpusType_155, optional := false }, { name := "yBytes", ty := corpusType_155, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.unary .not (.binary .equal (.sizeOf (.ref (.var (.name "xBytes")))) (.sizeOf (.ref (.var (.name "yBytes")))))) (.return_ (.bool false)) (.seq []) false), (.let_ "i" (.math { num := 0, den := 1 })), (.assign (.var (.temp 1)) (.ref (.var (.name "xBytes")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "xByte" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.let_ "yByte" (.ref (.field (.var (.name "yBytes")) (.ref (.var (.name "i")))))), (.if_ (.unary .not (.binary .equal (.ref (.var (.name "xByte"))) (.ref (.var (.name "yByte"))))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 }))), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.bool true))])
}

def corpusFunc_385 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Call",
  params := [{ name := "F", ty := corpusType_11, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := true }],
  retTy := corpusType_3,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "argumentsList")))) (.seq [(.assign (.var (.name "argumentsList")) (.list []))]) (.seq []) false), (.call (.temp 0) (.clo "IsCallable" []) [(.ref (.var (.name "F")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.ref (.field (.var (.name "F")) (.str "Call"))) [(.ref (.var (.name "F"))), (.ref (.var (.name "V"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_386 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[0,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_202, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.if_ (.yet "the host is a web browser or otherwise supports <emu-xref href=\"#sec-runtime-errors-for-function-call-assignment-targets\" title></emu-xref> and IsStrict(this |CallExpression|) is *false*") (.seq [(.return_ (.enum "web-compat"))]) (.seq []) false), (.return_ (.enum "invalid"))])
}

def corpusFunc_387 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_202, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "expr" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "CallMemberExpression" []))), (.let_ "memberExpr" (.ref (.field (.var (.name "expr")) (.str "MemberExpression")))), (.let_ "arguments" (.ref (.field (.var (.name "expr")) (.str "Arguments")))), (.sdoCall (.temp 0) (.ref (.var (.name "memberExpr"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "ref" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "ref")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "func" (.ref (.var (.temp 1)))), (.assign (.var (.temp 2)) (.typeCheck (.ref (.var (.name "ref"))) corpusType_203)), (.if_ (.ref (.var (.temp 2))) (.seq [(.call (.temp 3) (.clo "IsPropertyReference" []) [(.ref (.var (.name "ref")))]), (.assign (.var (.temp 2)) (.binary .eq (.ref (.var (.temp 3))) (.bool false))), (.if_ (.ref (.var (.temp 2))) (.seq [(.assign (.var (.temp 2)) (.binary .eq (.ref (.field (.var (.name "ref")) (.str "ReferencedName"))) (.str "eval")))]) (.seq []) false)]) (.seq []) false), (.if_ (.ref (.var (.temp 2))) (.seq [(.call (.temp 4) (.clo "SameValue" []) [(.ref (.var (.name "func"))), (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%eval%")))]), (.if_ (.binary .eq (.ref (.var (.temp 4))) (.bool true)) (.seq [(.sdoCall (.temp 5) (.ref (.var (.name "arguments"))) "ArgumentListEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "argList" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.sizeOf (.ref (.var (.name "argList")))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.let_ "evalArg" (.ref (.field (.var (.name "argList")) (.math { num := 0, den := 1 })))), (.call (.temp 7) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.if_ (.binary .eq (.ref (.var (.temp 7))) (.bool true)) (.seq [(.let_ "strictCaller" (.bool true))]) (.seq [(.let_ "strictCaller" (.bool false))]) false), (.call (.temp 8) (.clo "PerformEval" []) [(.ref (.var (.name "evalArg"))), (.ref (.var (.name "strictCaller"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)]) (.seq []) false)]) (.seq []) false), (.let_ "thisCall" (.ref (.var (.name "this")))), (.call (.temp 9) (.clo "IsInTailPosition" []) [(.ref (.var (.name "thisCall")))]), (.let_ "tailCall" (.ref (.var (.temp 9)))), (.call (.temp 10) (.clo "EvaluateCall" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "ref"))), (.ref (.var (.name "arguments"))), (.ref (.var (.name "tailCall")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.return_ (.ref (.var (.temp 10)))) false)])
}

def corpusFunc_388 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_202, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "this"))) (.ref (.var (.name "call")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_389 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_204, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_390 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_204, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_391 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_205, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_392 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_205, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_393 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[3,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_206, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.if_ (.yet "the host is a web browser or otherwise supports <emu-xref href=\"#sec-runtime-errors-for-function-call-assignment-targets\" title></emu-xref> and IsStrict(this |CallExpression|) is *false*") (.seq [(.return_ (.enum "web-compat"))]) (.seq []) false), (.return_ (.enum "invalid"))])
}

def corpusFunc_394 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[3,0].Evaluation",
  params := [{ name := "this", ty := corpusType_206, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "ref" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "ref")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "func" (.ref (.var (.temp 1)))), (.let_ "thisCall" (.ref (.var (.name "this")))), (.call (.temp 2) (.clo "IsInTailPosition" []) [(.ref (.var (.name "thisCall")))]), (.let_ "tailCall" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "EvaluateCall" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "ref"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "tailCall")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_395 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_206, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "this"))) (.ref (.var (.name "call")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_396 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[4,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_207, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "simple"))])
}

def corpusFunc_397 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[4,0].Evaluation",
  params := [{ name := "this", ty := corpusType_207, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "baseReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "baseValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.let_ "strict" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "EvaluatePropertyAccessWithExpressionKey" []) [(.ref (.var (.name "baseValue"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "strict")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_398 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[4,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_207, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_399 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CallExpression[5,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_208, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "simple"))])
}

end EsmetaIR
