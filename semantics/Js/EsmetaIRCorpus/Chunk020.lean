import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_2000 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LetOrConst[0,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_592, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2001 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LetOrConst[1,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_593, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2002 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LexicalBinding[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_594, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2003 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LexicalBinding[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_594, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.temp 0)))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "lhs" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "InitializeReferencedBinding" []) [(.ref (.var (.name "lhs"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2004 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LexicalBinding[0,1].BoundNames",
  params := [{ name := "this", ty := corpusType_594, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2005 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LexicalBinding[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_594, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "bindingId" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "lhs" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 3))))]) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "rhs" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "GetValue" []) [(.ref (.var (.name "rhs")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 5))))]) false), (.call (.temp 6) (.clo "InitializeReferencedBinding" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))), (.call (.temp 7) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2006 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LexicalBinding[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_595, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2007 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LexicalBinding[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_595, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "rhs" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "rhs")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 1)))), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "env")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2008 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LexicalDeclaration[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_596, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2009 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LexicalDeclaration[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_596, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2010 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LexicalDeclaration[0,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_596, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsConstantDeclaration" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2011 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LiteralPropertyName[0,0].Contains",
  params := [{ name := "this", ty := corpusType_597, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2012 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LiteralPropertyName[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_597, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2013 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LiteralPropertyName[0,0].PropName",
  params := [{ name := "this", ty := corpusType_597, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2014 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LiteralPropertyName[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_598, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "SV" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2015 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LiteralPropertyName[1,0].PropName",
  params := [{ name := "this", ty := corpusType_598, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "SV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2016 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LiteralPropertyName[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_599, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "NumericValue" []), (.let_ "nbr" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToString" []) [(.ref (.var (.name "nbr")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2017 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LiteralPropertyName[2,0].PropName",
  params := [{ name := "this", ty := corpusType_599, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "NumericValue" []), (.let_ "nbr" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToString" []) [(.ref (.var (.name "nbr")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2018 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Literal[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_600, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.null]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2019 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Literal[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_601, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.if_ (.binary .eq (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.str "false")) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .eq (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.str "true")) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false)])
}

def corpusFunc_2020 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Literal[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_602, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "NumericValue" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2021 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Literal[3,0].Evaluation",
  params := [{ name := "this", ty := corpusType_603, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "SV" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2022 : Func :=
{
  main := false,
  kind := .absOp,
  name := "LocalTime",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.call (.temp 0) (.clo "SystemTimeZoneIdentifier" []) []), (.let_ "systemTimeZoneIdentifier" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsTimeZoneOffsetString" []) [(.ref (.var (.name "systemTimeZoneIdentifier")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "ParseTimeZoneOffsetString" []) [(.ref (.var (.name "systemTimeZoneIdentifier")))]), (.let_ "offsetNs" (.ref (.var (.temp 2))))]) (.seq [(.call (.temp 3) (.clo "GetNamedTimeZoneOffsetNanoseconds" []) [(.ref (.var (.name "systemTimeZoneIdentifier"))), (.convert .toBigInt (.binary .mul (.convert .toMath (.ref (.var (.name "t")))) (.binary .pow (.math { num := 10, den := 1 }) (.math { num := 6, den := 1 }))))]), (.let_ "offsetNs" (.ref (.var (.temp 3))))]) false), (.assign (.var (.temp 4)) (.binary .div (.ref (.var (.name "offsetNs"))) (.binary .pow (.math { num := 10, den := 1 }) (.math { num := 6, den := 1 })))), (.if_ (.binary .lt (.ref (.var (.temp 4))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 4)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 4))))))) (.assign (.var (.temp 4)) (.unary .floor (.ref (.var (.temp 4))))) false), (.let_ "offsetMs" (.ref (.var (.temp 4)))), (.return_ (.convert .toNumber (.binary .add (.convert .toMath (.ref (.var (.name "t")))) (.ref (.var (.name "offsetMs"))))))])
}

def corpusFunc_2023 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LogicalANDExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_604, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2024 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LogicalANDExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_604, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.name "lVal")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool false)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "lVal"))) corpusType_4) (.return_ (.ref (.var (.name "lVal")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "lVal")))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)])
}

def corpusFunc_2025 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LogicalANDExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_604, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2026 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LogicalANDExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_604, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2027 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LogicalORExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_605, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2028 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LogicalORExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_605, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.name "lVal")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "lVal"))) corpusType_4) (.return_ (.ref (.var (.name "lVal")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "lVal")))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)])
}

def corpusFunc_2029 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LogicalORExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_605, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2030 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "LogicalORExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_605, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2031 : Func :=
{
  main := false,
  kind := .absOp,
  name := "LoopContinues",
  params := [{ name := "completion", ty := corpusType_4, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "normal"))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.unary .not (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "continue")))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Target"))) (.enum "empty")) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.contains (.ref (.var (.name "labelSet"))) (.ref (.field (.var (.name "completion")) (.str "Target")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2032 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeArgGetter",
  params := [{ name := "name", ty := corpusType_21, optional := false }, { name := "env", ty := corpusType_125, optional := false }],
  retTy := corpusType_2,
  body := (.seq [(.let_ "getterClosure" (.clo "MakeArgGetter:clo0" ["name", "env"])), (.call (.temp 0) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "getterClosure"))), (.math { num := 0, den := 1 }), (.str ""), (.list [])]), (.let_ "getter" (.ref (.var (.temp 0)))), .nop, (.return_ (.ref (.var (.name "getter"))))])
}

def corpusFunc_2033 : Func :=
{
  main := false,
  kind := .clo,
  name := "MakeArgGetter:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.call (.temp 0) (.ref (.field (.var (.name "env")) (.str "GetBindingValue"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "name"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2034 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeArgSetter",
  params := [{ name := "name", ty := corpusType_21, optional := false }, { name := "env", ty := corpusType_125, optional := false }],
  retTy := corpusType_2,
  body := (.seq [(.let_ "setterClosure" (.clo "MakeArgSetter:clo0" ["name", "env"])), (.call (.temp 0) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "setterClosure"))), (.math { num := 1, den := 1 }), (.str ""), (.list [])]), (.let_ "setter" (.ref (.var (.temp 0)))), .nop, (.return_ (.ref (.var (.name "setter"))))])
}

def corpusFunc_2035 : Func :=
{
  main := false,
  kind := .clo,
  name := "MakeArgSetter:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "value") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "value"))]) (.let_ "value" .undef) false), (.call (.temp 0) (.ref (.field (.var (.name "env")) (.str "SetMutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "name"))), (.ref (.var (.name "value"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2036 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeBasicObject",
  params := [{ name := "internalSlotsList", ty := corpusType_54, optional := false }],
  retTy := corpusType_0,
  body := (.seq [(.call (.temp 0) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "internalSlotsList"))), (.list [(.str "PrivateElements")])])]), (.assign (.var (.name "internalSlotsList")) (.ref (.var (.temp 0)))), (.call (.name "obj") (.clo "__NEW_OBJ__" []) []), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.sizeOf (.ref (.var (.name "internalSlotsList"))))) (.seq [(.expand (.var (.name "obj")) (.ref (.field (.var (.name "internalSlotsList")) (.ref (.var (.name "idx")))))), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))])), .nop, (.assign (.field (.var (.name "obj")) (.str "PrivateElements")) (.list [])), .nop, (.assert (.yet "If the caller will not be overriding both _obj_'s [[GetPrototypeOf]] and [[SetPrototypeOf]] essential internal methods, then _internalSlotsList_ contains [[Prototype]]")), (.assert (.yet "If the caller will not be overriding all of _obj_'s [[SetPrototypeOf]], [[IsExtensible]], and [[PreventExtensions]] essential internal methods, then _internalSlotsList_ contains [[Extensible]]")), (.if_ (.contains (.ref (.var (.name "internalSlotsList"))) (.str "Extensible")) (.seq [(.assign (.field (.var (.name "obj")) (.str "Extensible")) (.bool true))]) (.seq []) false), (.return_ (.ref (.var (.name "obj"))))])
}

def corpusFunc_2037 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeClassConstructor",
  params := [{ name := "F", ty := corpusType_73, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "F")) (.str "IsClassConstructor"))) (.bool false))), (.assign (.field (.var (.name "F")) (.str "IsClassConstructor")) (.bool true)), (.return_ (.enum "unused"))])
}

def corpusFunc_2038 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeConstructor",
  params := [{ name := "F", ty := corpusType_558, optional := false }, { name := "writablePrototype", ty := corpusType_19, optional := true }, { name := "prototype", ty := corpusType_0, optional := true }],
  retTy := corpusType_8,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "F"))) corpusType_73) (.seq [(.call (.temp 0) (.clo "IsConstructor" []) [(.ref (.var (.name "F")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool false))), (.assert (.binary .and (.ref (.field (.var (.name "F")) (.str "Extensible"))) (.unary .not (.exists (.field (.field (.var (.name "F")) (.str "__MAP__")) (.str "prototype")))))), (.assign (.field (.var (.name "F")) (.str "Construct")) (.clo "Record[ECMAScriptFunctionObject].Construct" []))]) (.seq [(.assign (.field (.var (.name "F")) (.str "Construct")) (.clo "Record[BuiltinFunctionObject].Construct" []))]) false), (.assign (.field (.var (.name "F")) (.str "ConstructorKind")) (.enum "base")), (.if_ (.unary .not (.exists (.var (.name "writablePrototype")))) (.seq [(.assign (.var (.name "writablePrototype")) (.bool true))]) (.seq []) false), (.if_ (.unary .not (.exists (.var (.name "prototype")))) (.seq [(.call (.temp 1) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.assign (.var (.name "prototype")) (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "prototype"))), (.str "constructor"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "F")))), ("Writable", (.ref (.var (.name "writablePrototype")))), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value"))))]) (.seq []) false), (.call (.temp 3) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.ref (.var (.name "writablePrototype")))), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.return_ (.enum "unused"))])
}

def corpusFunc_2039 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeDataViewWithBufferWitnessRecord",
  params := [{ name := "obj", ty := corpusType_606, optional := false }, { name := "order", ty := corpusType_59, optional := false }],
  retTy := corpusType_505,
  body := (.seq [(.let_ "buffer" (.ref (.field (.var (.name "obj")) (.str "ViewedArrayBuffer")))), (.call (.temp 0) (.clo "IsDetachedBuffer" []) [(.ref (.var (.name "buffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.let_ "byteLength" (.enum "detached"))]) (.seq [(.call (.temp 1) (.clo "ArrayBufferByteLength" []) [(.ref (.var (.name "buffer"))), (.ref (.var (.name "order")))]), (.let_ "byteLength" (.ref (.var (.temp 1))))]) false), (.return_ (.record "DataViewWithBufferWitnessRecord" [("Object", (.ref (.var (.name "obj")))), ("CachedBufferByteLength", (.ref (.var (.name "byteLength"))))]))])
}

def corpusFunc_2040 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeDate",
  params := [{ name := "day", ty := corpusType_42, optional := false }, { name := "time", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.if_ (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "day"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "day"))) corpusType_364))) (.typeCheck (.ref (.var (.name "day"))) corpusType_365))) (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "time"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "time"))) corpusType_364))) (.typeCheck (.ref (.var (.name "time"))) corpusType_365)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.let_ "tv" (.binary .add (.binary .mul (.ref (.var (.name "day"))) (.number (86400000.0 : Float))) (.ref (.var (.name "time"))))), (.if_ (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "tv"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "tv"))) corpusType_364))) (.typeCheck (.ref (.var (.name "tv"))) corpusType_365))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.ref (.var (.name "tv"))))])
}

def corpusFunc_2041 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeDay",
  params := [{ name := "year", ty := corpusType_42, optional := false }, { name := "month", ty := corpusType_42, optional := false }, { name := "date", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.if_ (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "year"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "year"))) corpusType_364))) (.typeCheck (.ref (.var (.name "year"))) corpusType_365))) (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "month"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "month"))) corpusType_364))) (.typeCheck (.ref (.var (.name "month"))) corpusType_365))) (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "date"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "date"))) corpusType_364))) (.typeCheck (.ref (.var (.name "date"))) corpusType_365))))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.call (.temp 0) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "year")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "y" (.convert .toNumber (.ref (.var (.temp 0))))), (.call (.temp 1) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "month")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "m" (.convert .toNumber (.ref (.var (.temp 1))))), (.call (.temp 2) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "date")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "dt" (.convert .toNumber (.ref (.var (.temp 2))))), (.let_ "ym" (.binary .add (.ref (.var (.name "y"))) (.convert .toNumber (.unary .floor (.binary .div (.convert .toMath (.ref (.var (.name "m")))) (.math { num := 12, den := 1 })))))), (.if_ (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "ym"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "ym"))) corpusType_364))) (.typeCheck (.ref (.var (.name "ym"))) corpusType_365))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.let_ "mn" (.convert .toNumber (.binary .mod (.convert .toMath (.ref (.var (.name "m")))) (.math { num := 12, den := 1 })))), (.expr (.yet "Find a finite time value _t_ such that YearFromTime(_t_) is _ym_, MonthFromTime(_t_) is _mn_, and DateFromTime(_t_) is *1*<sub>𝔽</sub>; but if this is not possible (because some argument is out of range), return *NaN*.")), (.call (.temp 3) (.clo "Day" []) [(.ref (.var (.name "t")))]), (.return_ (.binary .sub (.binary .add (.ref (.var (.temp 3))) (.ref (.var (.name "dt")))) (.number (1.0 : Float))))])
}

def corpusFunc_2042 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeFullYear",
  params := [{ name := "year", ty := corpusType_42, optional := false }],
  retTy := corpusType_607,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "year"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.call (.temp 0) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "year")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "truncated" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .or (.binary .lt (.ref (.var (.name "truncated"))) (.math { num := 0, den := 1 })) (.binary .lt (.math { num := 99, den := 1 }) (.ref (.var (.name "truncated")))))) (.seq [(.return_ (.binary .add (.number (1900.0 : Float)) (.convert .toNumber (.ref (.var (.name "truncated"))))))]) (.seq []) false), (.return_ (.convert .toNumber (.ref (.var (.name "truncated")))))])
}

def corpusFunc_2043 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeMatchIndicesIndexPairArray",
  params := [{ name := "S", ty := corpusType_21, optional := false }, { name := "indices", ty := corpusType_608, optional := false }, { name := "groupNames", ty := corpusType_501, optional := false }, { name := "hasGroups", ty := corpusType_19, optional := false }],
  retTy := corpusType_66,
  body := (.seq [(.let_ "n" (.sizeOf (.ref (.var (.name "indices"))))), (.assert (.binary .lt (.ref (.var (.name "n"))) (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 32, den := 1 })) (.math { num := 1, den := 1 })))), (.assert (.yet "_groupNames_ has _n_ - 1 elements")), .nop, (.call (.temp 0) (.clo "ArrayCreate" []) [(.ref (.var (.name "n")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "A" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasGroups"))) (.bool true)) (.seq [(.call (.temp 1) (.clo "OrdinaryObjectCreate" []) [.null]), (.let_ "groups" (.ref (.var (.temp 1))))]) (.seq [(.let_ "groups" .undef)]) false), (.call (.temp 2) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.str "groups"), (.ref (.var (.name "groups")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "i" (.math { num := 0, den := 1 })), (.assign (.var (.temp 3)) (.ref (.var (.name "n")))), (.while_ (.binary .lt (.ref (.var (.name "i"))) (.ref (.var (.temp 3)))) (.seq [(.let_ "matchIndices" (.ref (.field (.var (.name "indices")) (.ref (.var (.name "i")))))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "matchIndices"))) .undef)) (.seq [(.call (.temp 4) (.clo "GetMatchIndexPair" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "matchIndices")))]), (.let_ "matchIndexPair" (.ref (.var (.temp 4))))]) (.seq [(.let_ "matchIndexPair" .undef)]) false), (.call (.temp 5) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "i"))))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.call (.temp 6) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.ref (.var (.temp 5))), (.ref (.var (.name "matchIndexPair")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "i")))) (.seq [(.let_ "s" (.ref (.field (.var (.name "groupNames")) (.binary .sub (.ref (.var (.name "i"))) (.math { num := 1, den := 1 }))))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "s"))) .undef)) (.seq [(.assert (.unary .not (.binary .eq (.ref (.var (.name "groups"))) .undef))), .nop, (.call (.temp 7) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "groups"))), (.ref (.var (.name "s"))), (.ref (.var (.name "matchIndexPair")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_6)), (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value"))))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "A"))))])
}

def corpusFunc_2044 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeMethod",
  params := [{ name := "F", ty := corpusType_73, optional := false }, { name := "homeObject", ty := corpusType_0, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.typeCheck (.ref (.var (.name "homeObject"))) corpusType_335)), (.assign (.field (.var (.name "F")) (.str "HomeObject")) (.ref (.var (.name "homeObject")))), (.return_ (.enum "unused"))])
}

def corpusFunc_2045 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakePrivateReference",
  params := [{ name := "baseValue", ty := corpusType_11, optional := false }, { name := "privateIdentifier", ty := corpusType_21, optional := false }],
  retTy := corpusType_203,
  body := (.seq [(.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "privateEnv"))) .null))), (.call (.temp 0) (.clo "ResolvePrivateIdentifier" []) [(.ref (.var (.name "privateEnv"))), (.ref (.var (.name "privateIdentifier")))]), (.let_ "privateName" (.ref (.var (.temp 0)))), (.return_ (.record "ReferenceRecord" [("Base", (.ref (.var (.name "baseValue")))), ("ReferencedName", (.ref (.var (.name "privateName")))), ("Strict", (.bool true)), ("ThisValue", (.enum "empty"))]))])
}

def corpusFunc_2046 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeSuperPropertyReference",
  params := [{ name := "actualThis", ty := corpusType_11, optional := false }, { name := "propertyKey", ty := corpusType_11, optional := false }, { name := "strict", ty := corpusType_19, optional := false }],
  retTy := corpusType_609,
  body := (.seq [(.call (.temp 0) (.clo "GetThisEnvironment" []) []), (.let_ "env" (.ref (.var (.temp 0)))), (.call (.temp 1) (.ref (.field (.var (.name "env")) (.str "HasSuperBinding"))) [(.ref (.var (.name "env")))]), (.assert (.binary .eq (.ref (.var (.temp 1))) (.bool true))), (.assert (.typeCheck (.ref (.var (.name "env"))) corpusType_170)), (.call (.temp 2) (.clo "GetSuperBase" []) [(.ref (.var (.name "env")))]), (.let_ "baseValue" (.ref (.var (.temp 2)))), (.return_ (.record "ReferenceRecord" [("Base", (.ref (.var (.name "baseValue")))), ("ReferencedName", (.ref (.var (.name "propertyKey")))), ("Strict", (.ref (.var (.name "strict")))), ("ThisValue", (.ref (.var (.name "actualThis"))))]))])
}

def corpusFunc_2047 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeTime",
  params := [{ name := "hour", ty := corpusType_42, optional := false }, { name := "min", ty := corpusType_42, optional := false }, { name := "sec", ty := corpusType_42, optional := false }, { name := "ms", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.if_ (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "hour"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "hour"))) corpusType_364))) (.typeCheck (.ref (.var (.name "hour"))) corpusType_365))) (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "min"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "min"))) corpusType_364))) (.typeCheck (.ref (.var (.name "min"))) corpusType_365))) (.binary .or (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "sec"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "sec"))) corpusType_364))) (.typeCheck (.ref (.var (.name "sec"))) corpusType_365))) (.unary .not (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "ms"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "ms"))) corpusType_364))) (.typeCheck (.ref (.var (.name "ms"))) corpusType_365)))))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.call (.temp 0) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "hour")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "h" (.convert .toNumber (.ref (.var (.temp 0))))), (.call (.temp 1) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "min")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "m" (.convert .toNumber (.ref (.var (.temp 1))))), (.call (.temp 2) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "sec")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "s" (.convert .toNumber (.ref (.var (.temp 2))))), (.call (.temp 3) (.clo "ToIntegerOrInfinity" []) [(.ref (.var (.name "ms")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.let_ "milli" (.convert .toNumber (.ref (.var (.temp 3))))), (.return_ (.binary .add (.binary .add (.binary .add (.binary .mul (.ref (.var (.name "h"))) (.number (3600000.0 : Float))) (.binary .mul (.ref (.var (.name "m"))) (.number (60000.0 : Float)))) (.binary .mul (.ref (.var (.name "s"))) (.number (1000.0 : Float)))) (.ref (.var (.name "milli")))))])
}

def corpusFunc_2048 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MakeTypedArrayWithBufferWitnessRecord",
  params := [{ name := "obj", ty := corpusType_33, optional := false }, { name := "order", ty := corpusType_59, optional := false }],
  retTy := corpusType_575,
  body := (.seq [(.let_ "buffer" (.ref (.field (.var (.name "obj")) (.str "ViewedArrayBuffer")))), (.call (.temp 0) (.clo "IsDetachedBuffer" []) [(.ref (.var (.name "buffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.let_ "byteLength" (.enum "detached"))]) (.seq [(.call (.temp 1) (.clo "ArrayBufferByteLength" []) [(.ref (.var (.name "buffer"))), (.ref (.var (.name "order")))]), (.let_ "byteLength" (.ref (.var (.temp 1))))]) false), (.return_ (.record "TypedArrayWithBufferWitnessRecord" [("Object", (.ref (.var (.name "obj")))), ("CachedBufferByteLength", (.ref (.var (.name "byteLength"))))]))])
}

def corpusFunc_2049 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MatchSequence",
  params := [{ name := "m1", ty := corpusType_37, optional := false }, { name := "m2", ty := corpusType_37, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "direction"))) (.enum "forward")) (.seq [(.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _m1_ and _m2_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _d_ be a new MatcherContinuation with parameters (_y_) that captures _c_ and _m2_ and performs the following steps when called:\n    1. Assert: _y_ is a Match State.\n    1. Return _m2_(_y_, _c_).\n  1. Return _m1_(_x_, _d_)."))]) (.seq []) false), (.assert (.binary .eq (.ref (.var (.name "direction"))) (.enum "backward"))), (.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _m1_ and _m2_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _d_ be a new MatcherContinuation with parameters (_y_) that captures _c_ and _m1_ and performs the following steps when called:\n    1. Assert: _y_ is a Match State.\n    1. Return _m1_(_y_, _c_).\n  1. Return _m2_(_x_, _d_)."))])
}

def corpusFunc_2050 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MatchTwoAlternatives",
  params := [{ name := "m1", ty := corpusType_37, optional := false }, { name := "m2", ty := corpusType_37, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _m1_ and _m2_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _r_ be _m1_(_x_, _c_).\n  1. If _r_ is not ~failure~, return _r_.\n  1. Return _m2_(_x_, _c_)."))])
}

def corpusFunc_2051 : Func :=
{
  main := false,
  kind := .absOp,
  name := "MaybeSimpleCaseFolding",
  params := [{ name := "rer", ty := corpusType_25, optional := false }, { name := "A", ty := corpusType_26, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.if_ (.binary .or (.binary .eq (.ref (.field (.var (.name "rer")) (.str "UnicodeSets"))) (.bool false)) (.binary .eq (.ref (.field (.var (.name "rer")) (.str "IgnoreCase"))) (.bool false))) (.seq [(.return_ (.ref (.var (.name "A"))))]) (.seq []) false), (.expr (.yet "Let _B_ be a new empty CharSet.")), (.assign (.var (.temp 1)) (.ref (.var (.name "A")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "s" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "s"))) corpusType_610) (.seq [(.expr (.yet "Let _t_ be an empty sequence of characters.")), (.expr (.yet "For each single code point _cp_ in _s_, do\n  1. Append scf(_cp_) to _t_.")), (.push (.ref (.var (.name "t"))) (.ref (.var (.name "B"))) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "B"))))])
}

def corpusFunc_2052 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[0,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_611, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_90) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2053 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_612, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "simple"))])
}

def corpusFunc_2054 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_612, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "baseReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "baseValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.let_ "strict" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "EvaluatePropertyAccessWithExpressionKey" []) [(.ref (.var (.name "baseValue"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "strict")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2055 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_612, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2056 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[1,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_612, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2057 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_612, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2058 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[1,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_612, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2059 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_613, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "simple"))])
}

def corpusFunc_2060 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[2,0].Contains",
  params := [{ name := "this", ty := corpusType_613, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Contains" [(.ref (.var (.name "symbol")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2061 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_613, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "baseReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "baseValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.let_ "strict" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "EvaluatePropertyAccessWithIdentifierKey" []) [(.ref (.var (.name "baseValue"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "strict")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2062 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_613, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2063 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[2,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_613, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2064 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[2,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_613, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2065 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[2,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_613, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2066 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[3,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_614, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2067 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[3,0].Evaluation",
  params := [{ name := "this", ty := corpusType_614, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "tagRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "tagRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "tagFunc" (.ref (.var (.temp 1)))), (.let_ "thisCall" (.ref (.var (.name "this")))), (.call (.temp 2) (.clo "IsInTailPosition" []) [(.ref (.var (.name "thisCall")))]), (.let_ "tailCall" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "EvaluateCall" []) [(.ref (.var (.name "tagFunc"))), (.ref (.var (.name "tagRef"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "tailCall")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2068 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_614, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "this"))) (.ref (.var (.name "call")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2069 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[3,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_614, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2070 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[3,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_614, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2071 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[3,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_614, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2072 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[4,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_615, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "simple"))])
}

def corpusFunc_2073 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[4,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_615, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2074 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[4,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_615, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2075 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[4,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_615, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2076 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[4,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_615, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2077 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[5,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_616, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2078 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[5,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_616, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2079 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[5,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_616, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2080 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[5,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_616, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2081 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[6,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_617, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2082 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[6,0].Evaluation",
  params := [{ name := "this", ty := corpusType_617, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateNew" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2083 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[6,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_617, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2084 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[6,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_617, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2085 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[6,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_617, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2086 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[6,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_617, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2087 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[7,0].AllPrivateIdentifiersValid",
  params := [{ name := "this", ty := corpusType_618, optional := false }, { name := "names", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringValue" []), (.if_ (.contains (.ref (.var (.name "names"))) (.ref (.var (.temp 0)))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "AllPrivateIdentifiersValid" [(.ref (.var (.name "names")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2088 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[7,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_618, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "simple"))])
}

def corpusFunc_2089 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[7,0].Evaluation",
  params := [{ name := "this", ty := corpusType_618, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "baseReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "baseValue" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringValue" []), (.let_ "fieldNameString" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "MakePrivateReference" []) [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "fieldNameString")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2090 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[7,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_618, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2091 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[7,0].IsDestructuring",
  params := [{ name := "this", ty := corpusType_618, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2092 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[7,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_618, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2093 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MemberExpression[7,0].IsIdentifierRef",
  params := [{ name := "this", ty := corpusType_618, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2094 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[0,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_619, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2095 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_619, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsArguments" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2096 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[0,0].DefineMethod",
  params := [{ name := "this", ty := corpusType_619, optional := false }, { name := "object", ty := corpusType_0, optional := false }, { name := "functionPrototype", ty := corpusType_0, optional := true }],
  retTy := corpusType_620,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "propKey" (.ref (.var (.temp 0)))), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.if_ (.exists (.var (.name "functionPrototype"))) (.seq [(.let_ "prototype" (.ref (.var (.name "functionPrototype"))))]) (.seq [(.let_ "prototype" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))))]) false), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.var (.name "prototype"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "MakeMethod" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "object")))]), (.assign (.var (.temp 3)) (.record "" [("Key", (.ref (.var (.name "propKey")))), ("Closure", (.ref (.var (.name "closure"))))])), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2097 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[0,0].HasDirectSuper",
  params := [{ name := "this", ty := corpusType_619, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Contains" [(.grammarSymbol "SuperCall" [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2098 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[0,0].MethodDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_619, optional := false }, { name := "object", ty := corpusType_0, optional := false }, { name := "enumerable", ty := corpusType_19, optional := false }],
  retTy := corpusType_136,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "DefineMethod" [(.ref (.var (.name "object")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "methodDef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.field (.var (.name "methodDef")) (.str "Closure"))), (.ref (.field (.var (.name "methodDef")) (.str "Key")))]), (.call (.temp 2) (.clo "DefineMethodProperty" []) [(.ref (.var (.name "object"))), (.ref (.field (.var (.name "methodDef")) (.str "Key"))), (.ref (.field (.var (.name "methodDef")) (.str "Closure"))), (.ref (.var (.name "enumerable")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2099 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "MethodDefinition[0,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_619, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PrivateBoundIdentifiers" []), (.return_ (.ref (.var (.temp 0))))])
}

end EsmetaIR
