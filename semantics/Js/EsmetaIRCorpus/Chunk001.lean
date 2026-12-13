import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_100 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentElementList[0,0].IteratorDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_85, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_101 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentElementList[1,0].IteratorDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_86, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_102 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentElement[0,0].IteratorDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_87, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.if_ (.unary .not (.binary .or (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_88) (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_89))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0))))]) (.seq []) false), (.let_ "value" .undef), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "next"))) (.enum "done"))) (.seq [(.assign (.var (.name "value")) (.ref (.var (.name "next"))))]) (.seq []) false)]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "value"))) .undef)) (.seq [(.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assign (.var (.temp 2)) (.binary .eq (.ref (.var (.temp 3))) (.bool true))), (.if_ (.ref (.var (.temp 2))) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsIdentifierRef" []), (.assign (.var (.temp 2)) (.binary .eq (.ref (.var (.temp 4))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 2))) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "target" (.ref (.var (.temp 5)))), (.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 6))))]) (.seq [(.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 7)))), (.call (.temp 8) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 8))))]) false)]) (.seq [(.let_ "v" (.ref (.var (.name "value"))))]) false), (.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_90) (.seq [(.let_ "nestedAssignmentPattern" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "AssignmentPattern" []))), (.sdoCall (.temp 9) (.ref (.var (.name "nestedAssignmentPattern"))) "DestructuringAssignmentEvaluation" [(.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.return_ (.ref (.var (.temp 9)))) false)]) (.seq []) false), (.call (.temp 10) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.return_ (.ref (.var (.temp 10)))) false)])
}

def corpusFunc_103 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentElement[0,0].KeyedDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_87, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "propertyName", ty := corpusType_91, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.if_ (.unary .not (.binary .or (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_88) (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_89))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "GetV" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "propertyName")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assign (.var (.temp 2)) (.binary .eq (.ref (.var (.temp 3))) (.bool true))), (.if_ (.ref (.var (.temp 2))) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsIdentifierRef" []), (.assign (.var (.temp 2)) (.binary .eq (.ref (.var (.temp 4))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 2))) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "target" (.ref (.var (.temp 5)))), (.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "rhsValue" (.ref (.var (.temp 6))))]) (.seq [(.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 7)))), (.call (.temp 8) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "rhsValue" (.ref (.var (.temp 8))))]) false)]) (.seq [(.let_ "rhsValue" (.ref (.var (.name "v"))))]) false), (.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_90) (.seq [(.let_ "assignmentPattern" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "AssignmentPattern" []))), (.sdoCall (.temp 9) (.ref (.var (.name "assignmentPattern"))) "DestructuringAssignmentEvaluation" [(.ref (.var (.name "rhsValue")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.return_ (.ref (.var (.temp 9)))) false)]) (.seq []) false), (.call (.temp 10) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "rhsValue")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.return_ (.ref (.var (.temp 10)))) false)])
}

def corpusFunc_104 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentElement[0,1].IteratorDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_87, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.if_ (.unary .not (.binary .or (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_88) (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_89))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0))))]) (.seq []) false), (.let_ "value" .undef), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "next"))) (.enum "done"))) (.seq [(.assign (.var (.name "value")) (.ref (.var (.name "next"))))]) (.seq []) false)]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "value"))) .undef)) (.seq [(.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assign (.var (.temp 2)) (.binary .eq (.ref (.var (.temp 3))) (.bool true))), (.if_ (.ref (.var (.temp 2))) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsIdentifierRef" []), (.assign (.var (.temp 2)) (.binary .eq (.ref (.var (.temp 4))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 2))) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "target" (.ref (.var (.temp 5)))), (.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 6))))]) (.seq [(.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 7)))), (.call (.temp 8) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 8))))]) false)]) (.seq [(.let_ "v" (.ref (.var (.name "value"))))]) false), (.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_90) (.seq [(.let_ "nestedAssignmentPattern" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "AssignmentPattern" []))), (.sdoCall (.temp 9) (.ref (.var (.name "nestedAssignmentPattern"))) "DestructuringAssignmentEvaluation" [(.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.return_ (.ref (.var (.temp 9)))) false)]) (.seq []) false), (.call (.temp 10) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.return_ (.ref (.var (.temp 10)))) false)])
}

def corpusFunc_105 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentElement[0,1].KeyedDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_87, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "propertyName", ty := corpusType_91, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.if_ (.unary .not (.binary .or (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_88) (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_89))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "GetV" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "propertyName")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assign (.var (.temp 2)) (.binary .eq (.ref (.var (.temp 3))) (.bool true))), (.if_ (.ref (.var (.temp 2))) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsIdentifierRef" []), (.assign (.var (.temp 2)) (.binary .eq (.ref (.var (.temp 4))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 2))) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "target" (.ref (.var (.temp 5)))), (.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "target")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "rhsValue" (.ref (.var (.temp 6))))]) (.seq [(.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 7)))), (.call (.temp 8) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "rhsValue" (.ref (.var (.temp 8))))]) false)]) (.seq [(.let_ "rhsValue" (.ref (.var (.name "v"))))]) false), (.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_90) (.seq [(.let_ "assignmentPattern" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "AssignmentPattern" []))), (.sdoCall (.temp 9) (.ref (.var (.name "assignmentPattern"))) "DestructuringAssignmentEvaluation" [(.ref (.var (.name "rhsValue")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.return_ (.ref (.var (.temp 9)))) false)]) (.seq []) false), (.call (.temp 10) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "rhsValue")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.return_ (.ref (.var (.temp 10)))) false)])
}

def corpusFunc_106 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentElisionElement[0,0].IteratorDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_92, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_107 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentElisionElement[0,1].IteratorDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_92, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_108 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_93, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_109 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_93, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_110 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_93, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_111 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_94, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_112 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_94, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_113 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[2,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_94, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_114 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[3,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_95, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_115 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_95, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_116 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[3,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_95, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_117 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[4,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_96, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_118 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[4,0].Evaluation",
  params := [{ name := "this", ty := corpusType_96, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.if_ (.unary .not (.binary .or (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_88) (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_89))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "AssignmentTargetType" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.enum "web-compat")) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 5) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assign (.var (.temp 4)) (.binary .eq (.ref (.var (.temp 5))) (.bool true))), (.if_ (.ref (.var (.temp 4))) (.seq [(.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsIdentifierRef" []), (.assign (.var (.temp 4)) (.binary .eq (.ref (.var (.temp 6))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 4))) (.seq [(.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "lhs" (.ref (.var (.temp 7)))), (.sdoCall (.temp 8) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "lhs")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 8))))]) (.seq [(.sdoCall (.temp 9) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 9)))), (.call (.temp 10) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 10))))]) false), (.call (.temp 11) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "rVal")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "rVal"))) corpusType_4) (.return_ (.ref (.var (.name "rVal")))) (.seq []) false), (.call (.temp 12) (.clo "NormalCompletion" []) [(.ref (.var (.name "rVal")))]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.let_ "assignmentPattern" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "AssignmentPattern" []))), (.sdoCall (.temp 13) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 13)))), (.call (.temp 14) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 14))) corpusType_5) (.return_ (.ref (.var (.temp 14)))) (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 14)))), (.sdoCall (.temp 15) (.ref (.var (.name "assignmentPattern"))) "DestructuringAssignmentEvaluation" [(.ref (.var (.name "rVal")))]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "rVal"))) corpusType_4) (.return_ (.ref (.var (.name "rVal")))) (.seq []) false), (.call (.temp 16) (.clo "NormalCompletion" []) [(.ref (.var (.name "rVal")))]), (.return_ (.ref (.var (.temp 16))))])
}

def corpusFunc_119 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[4,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_96, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_120 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[4,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_96, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_121 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[5,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_97, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_122 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[5,0].Evaluation",
  params := [{ name := "this", ty := corpusType_97, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "AssignmentTargetType" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.enum "web-compat")) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 4)))), (.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 6)))), (.let_ "assignmentOpText" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str "**=")) (.let_ "opText" (.str "**")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str "*=")) (.let_ "opText" (.str "*")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str "/=")) (.let_ "opText" (.str "/")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str "%=")) (.let_ "opText" (.str "%")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str "+=")) (.let_ "opText" (.str "+")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str "-=")) (.let_ "opText" (.str "-")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str "<<=")) (.let_ "opText" (.str "<<")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str ">>=")) (.let_ "opText" (.str ">>")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str ">>>=")) (.let_ "opText" (.str ">>>")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str "&=")) (.let_ "opText" (.str "&")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str "^=")) (.let_ "opText" (.str "^")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "assignmentOpText"))) (.str "|=")) (.let_ "opText" (.str "|")) (.seq []) false), (.call (.temp 7) (.clo "ApplyStringOrNumericBinaryOperator" []) [(.ref (.var (.name "lVal"))), (.ref (.var (.name "opText"))), (.ref (.var (.name "rVal")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "r" (.ref (.var (.temp 7)))), (.call (.temp 8) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "r")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "r"))) corpusType_4) (.return_ (.ref (.var (.name "r")))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "r")))]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_123 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[5,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_97, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_124 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[5,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_97, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_125 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[6,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_98, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_126 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[6,0].Evaluation",
  params := [{ name := "this", ty := corpusType_98, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.name "lVal")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool false)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "lVal"))) corpusType_4) (.return_ (.ref (.var (.name "lVal")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "lVal")))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 5) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assign (.var (.temp 4)) (.binary .eq (.ref (.var (.temp 5))) (.bool true))), (.if_ (.ref (.var (.temp 4))) (.seq [(.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsIdentifierRef" []), (.assign (.var (.temp 4)) (.binary .eq (.ref (.var (.temp 6))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 4))) (.seq [(.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "lhs" (.ref (.var (.temp 7)))), (.sdoCall (.temp 8) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "lhs")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 8))))]) (.seq [(.sdoCall (.temp 9) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 9)))), (.call (.temp 10) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 10))))]) false), (.call (.temp 11) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "rVal")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "rVal"))) corpusType_4) (.return_ (.ref (.var (.name "rVal")))) (.seq []) false), (.call (.temp 12) (.clo "NormalCompletion" []) [(.ref (.var (.name "rVal")))]), (.return_ (.ref (.var (.temp 12))))])
}

def corpusFunc_127 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[6,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_98, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_128 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[6,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_98, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_129 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[7,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_99, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_130 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[7,0].Evaluation",
  params := [{ name := "this", ty := corpusType_99, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.name "lVal")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "lVal"))) corpusType_4) (.return_ (.ref (.var (.name "lVal")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "lVal")))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 5) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assign (.var (.temp 4)) (.binary .eq (.ref (.var (.temp 5))) (.bool true))), (.if_ (.ref (.var (.temp 4))) (.seq [(.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsIdentifierRef" []), (.assign (.var (.temp 4)) (.binary .eq (.ref (.var (.temp 6))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 4))) (.seq [(.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "lhs" (.ref (.var (.temp 7)))), (.sdoCall (.temp 8) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "lhs")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 8))))]) (.seq [(.sdoCall (.temp 9) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 9)))), (.call (.temp 10) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 10))))]) false), (.call (.temp 11) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "rVal")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "rVal"))) corpusType_4) (.return_ (.ref (.var (.name "rVal")))) (.seq []) false), (.call (.temp 12) (.clo "NormalCompletion" []) [(.ref (.var (.name "rVal")))]), (.return_ (.ref (.var (.temp 12))))])
}

def corpusFunc_131 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[7,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_99, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_132 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[7,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_99, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_133 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[8,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_100, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_134 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[8,0].Evaluation",
  params := [{ name := "this", ty := corpusType_100, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .or (.binary .eq (.ref (.var (.name "lVal"))) .undef) (.binary .eq (.ref (.var (.name "lVal"))) .null))) (.seq [(.if_ (.typeCheck (.ref (.var (.name "lVal"))) corpusType_4) (.return_ (.ref (.var (.name "lVal")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "lVal")))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 4) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assign (.var (.temp 3)) (.binary .eq (.ref (.var (.temp 4))) (.bool true))), (.if_ (.ref (.var (.temp 3))) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsIdentifierRef" []), (.assign (.var (.temp 3)) (.binary .eq (.ref (.var (.temp 5))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 3))) (.seq [(.sdoCall (.temp 6) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "lhs" (.ref (.var (.temp 6)))), (.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "lhs")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 7))))]) (.seq [(.sdoCall (.temp 8) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 8)))), (.call (.temp 9) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 9))))]) false), (.call (.temp 10) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "rVal")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "rVal"))) corpusType_4) (.return_ (.ref (.var (.name "rVal")))) (.seq []) false), (.call (.temp 11) (.clo "NormalCompletion" []) [(.ref (.var (.name "rVal")))]), (.return_ (.ref (.var (.temp 11))))])
}

def corpusFunc_135 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[8,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_100, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_136 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentExpression[8,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_100, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_137 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentPropertyList[1,0].PropertyDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_101, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_102,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyDestructuringAssignmentEvaluation" [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "propertyNames" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "PropertyDestructuringAssignmentEvaluation" [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "nextNames" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "propertyNames"))), (.ref (.var (.name "nextNames")))])]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_138 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentProperty[0,0].PropertyDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_103, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_102,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "P" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetV" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 4))))]) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 6))))]) false)]) (.seq []) false), (.call (.temp 7) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.assign (.var (.temp 8)) (.list [(.ref (.var (.name "P")))])), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_4) (.return_ (.ref (.var (.temp 8)))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_139 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentProperty[0,1].PropertyDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_103, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_102,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "P" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetV" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 4))))]) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 6))))]) false)]) (.seq []) false), (.call (.temp 7) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.assign (.var (.temp 8)) (.list [(.ref (.var (.name "P")))])), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_4) (.return_ (.ref (.var (.temp 8)))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_140 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentProperty[1,0].PropertyDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_104, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_102,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "name" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "KeyedDestructuringAssignmentEvaluation" [(.ref (.var (.name "value"))), (.ref (.var (.name "name")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.assign (.var (.temp 2)) (.list [(.ref (.var (.name "name")))])), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_141 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentRestElement[0,0].IteratorDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_105, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.if_ (.unary .not (.binary .or (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_88) (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_89))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "ArrayCreate" []) [(.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "A" (.ref (.var (.temp 1)))), (.let_ "n" (.math { num := 0, den := 1 })), (.while_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 2) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 2)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "next"))) (.enum "done"))) (.seq [(.call (.temp 3) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "n"))))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "A"))), (.ref (.var (.temp 3))), (.ref (.var (.name "next")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.assign (.var (.name "n")) (.binary .add (.ref (.var (.name "n"))) (.math { num := 1, den := 1 })))]) (.seq []) false)])), (.if_ (.unary .not (.binary .or (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_88) (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_89))) (.seq [(.call (.temp 5) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "A")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)]) (.seq []) false), (.let_ "nestedAssignmentPattern" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "AssignmentPattern" []))), (.sdoCall (.temp 6) (.ref (.var (.name "nestedAssignmentPattern"))) "DestructuringAssignmentEvaluation" [(.ref (.var (.name "A")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)])
}

def corpusFunc_142 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AssignmentRestProperty[0,0].RestDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_106, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "excludedNames", ty := corpusType_107, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "restObj" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "CopyDataProperties" []) [(.ref (.var (.name "restObj"))), (.ref (.var (.name "value"))), (.ref (.var (.name "excludedNames")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.call (.temp 3) (.clo "PutValue" []) [(.ref (.var (.name "lRef"))), (.ref (.var (.name "restObj")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_143 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowBindingIdentifier[0,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_108, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_144 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowBindingIdentifier[0,0].ExpectedArgumentCount",
  params := [{ name := "this", ty := corpusType_108, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.return_ (.math { num := 1, den := 1 }))])
}

def corpusFunc_145 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowBindingIdentifier[0,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_108, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_146 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowBindingIdentifier[0,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_108, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.let_ "v" .undef), (.assert (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false))), (.call (.temp 0) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "next"))) (.enum "done"))) (.seq [(.assign (.var (.name "v")) (.ref (.var (.name "next"))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "v"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_147 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowFunction[0,0].Contains",
  params := [{ name := "this", ty := corpusType_109, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.unary .not (.binary .or (.binary .or (.binary .or (.binary .or (.binary .eq (.ref (.var (.name "symbol"))) (.grammarSymbol "NewTarget" [])) (.binary .eq (.ref (.var (.name "symbol"))) (.grammarSymbol "SuperProperty" []))) (.binary .eq (.ref (.var (.name "symbol"))) (.grammarSymbol "SuperCall" []))) (.binary .eq (.ref (.var (.name "symbol"))) (.str "super"))) (.binary .eq (.ref (.var (.name "symbol"))) (.str "this")))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Contains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_148 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowFunction[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_109, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncArrowFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_149 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowFunction[0,0].HasName",
  params := [{ name := "this", ty := corpusType_109, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_150 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowFunction[0,0].InstantiateAsyncArrowFunctionExpression",
  params := [{ name := "this", ty := corpusType_109, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "name")))) (.seq [(.assign (.var (.name "name")) (.str ""))]) (.seq []) false), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.let_ "parameters" (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.var (.name "parameters"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_151 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowFunction[0,0].NamedEvaluation",
  params := [{ name := "this", ty := corpusType_109, optional := false }, { name := "name", ty := corpusType_72, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncArrowFunctionExpression" [(.ref (.var (.name "name")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_152 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowFunction[1,0].Contains",
  params := [{ name := "this", ty := corpusType_110, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.unary .not (.binary .or (.binary .or (.binary .or (.binary .or (.binary .eq (.ref (.var (.name "symbol"))) (.grammarSymbol "NewTarget" [])) (.binary .eq (.ref (.var (.name "symbol"))) (.grammarSymbol "SuperProperty" []))) (.binary .eq (.ref (.var (.name "symbol"))) (.grammarSymbol "SuperCall" []))) (.binary .eq (.ref (.var (.name "symbol"))) (.str "super"))) (.binary .eq (.ref (.var (.name "symbol"))) (.str "this")))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.let_ "head" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "AsyncArrowHead" []))), (.sdoCall (.temp 0) (.ref (.var (.name "head"))) "Contains" [(.ref (.var (.name "symbol")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Contains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_153 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowFunction[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_110, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncArrowFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_154 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowFunction[1,0].HasName",
  params := [{ name := "this", ty := corpusType_110, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_155 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowFunction[1,0].InstantiateAsyncArrowFunctionExpression",
  params := [{ name := "this", ty := corpusType_110, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "name")))) (.seq [(.assign (.var (.name "name")) (.str ""))]) (.seq []) false), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.let_ "head" (.parse (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.grammarSymbol "AsyncArrowHead" []))), (.let_ "parameters" (.ref (.field (.var (.name "head")) (.str "ArrowFormalParameters")))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.var (.name "parameters"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_156 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncArrowFunction[1,0].NamedEvaluation",
  params := [{ name := "this", ty := corpusType_110, optional := false }, { name := "name", ty := corpusType_72, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncArrowFunctionExpression" [(.ref (.var (.name "name")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_157 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncBlockStart",
  params := [{ name := "promiseCapability", ty := corpusType_111, optional := false }, { name := "asyncBody", ty := corpusType_112, optional := false }, { name := "asyncContext", ty := corpusType_113, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.let_ "runningContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.let_ "closure" (.clo "AsyncBlockStart:clo0" ["promiseCapability", "asyncBody"])), (.assign (.field (.var (.name "asyncContext")) (.str "__RESUME_CONT__")) (.cont "AsyncBlockStart:cont1")), (.push (.ref (.var (.name "asyncContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.if_ (.unary .not (.exists (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__")))) (.assign (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__")) (.list [])) (.seq []) false), (.push (.cont "AsyncBlockStart:cont2") (.ref (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 0) (.ref (.field (.var (.name "asyncContext")) (.str "__RESUME_CONT__"))) [])])
}

def corpusFunc_158 : Func :=
{
  main := false,
  kind := .clo,
  name := "AsyncBlockStart:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.let_ "acAsyncContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.if_ (.typeCheck (.ref (.var (.name "asyncBody"))) corpusType_114) (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "asyncBody"))) "Evaluation" []), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "result" (.ref (.var (.temp 1))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "asyncBody"))) corpusType_115)), (.call (.temp 2) (.ref (.var (.name "asyncBody"))) []), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "result" (.ref (.var (.temp 3))))]) false), (.assert (.yet "If we return here, the async function either threw an exception or performed an implicit or explicit return; all awaiting is done")), (.pop (.temp 4) (.ref (.var (.global "EXECUTION_STACK"))) true), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal"))) (.seq [(.call (.temp 5) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Resolve"))), .undef, (.list [.undef])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value"))))]) (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "return"))) (.seq [(.call (.temp 6) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.field (.var (.name "result")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value"))))]) (.seq [(.assert (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "throw")))), (.call (.temp 7) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "result")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_6)), (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value"))))]) false)]) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.enum "unused")]), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_4) (.return_ (.ref (.var (.temp 8)))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_159 : Func :=
{
  main := false,
  kind := .cont,
  name := "AsyncBlockStart:cont1",
  params := [],
  retTy := corpusType_8,
  body := (.seq [(.call (.temp 0) (.ref (.var (.name "closure"))) []), (.pop (.temp 1) (.ref (.field (.var (.name "asyncContext")) (.str "__RETURN_CONT__"))) true), (.call (.temp 2) (.ref (.var (.temp 1))) [(.ref (.var (.temp 0)))])])
}

def corpusFunc_160 : Func :=
{
  main := false,
  kind := .cont,
  name := "AsyncBlockStart:cont2",
  params := [{ name := "result", ty := corpusType_17, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .and (.binary .eq (.ref (.var (.name "runningContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))) (.unary .not (.binary .eq (.ref (.var (.name "asyncContext"))) (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 }))))))), (.assert (.yet "_result_ is a normal completion with a value of ~unused~. The possible sources of this value are Await or, if the async function doesn't await anything, step <emu-xref href=\"#step-asyncblockstart-return-undefined\"></emu-xref> above")), (.return_ (.enum "unused"))])
}

def corpusFunc_161 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncConciseBody[0,0].AsyncConciseBodyContainsUseStrict",
  params := [{ name := "this", ty := corpusType_116, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_162 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncConciseBody[0,0].EvaluateAsyncConciseBody",
  params := [{ name := "this", ty := corpusType_116, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_118,
  body := (.seq [(.call (.temp 0) (.clo "NewPromiseCapability" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "promiseCapability" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "FunctionDeclarationInstantiation" []) [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "completion" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 3) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "completion")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value"))))]) (.seq [(.call (.temp 4) (.clo "AsyncFunctionStart" []) [(.ref (.var (.name "promiseCapability"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))])]) false), (.call (.temp 5) (.clo "ReturnCompletion" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))]), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_163 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncConciseBody[0,0].EvaluateBody",
  params := [{ name := "this", ty := corpusType_116, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "EvaluateAsyncConciseBody" [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_164 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncConciseBody[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_116, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_165 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncConciseBody[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_116, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_166 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncConciseBody[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_116, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_167 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncConciseBody[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_116, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_168 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncConciseBody[1,0].AsyncConciseBodyContainsUseStrict",
  params := [{ name := "this", ty := corpusType_120, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "FunctionBodyContainsUseStrict" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_169 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncFromSyncIteratorContinuation",
  params := [{ name := "result", ty := corpusType_0, optional := false }, { name := "promiseCapability", ty := corpusType_121, optional := false }, { name := "syncIteratorRecord", ty := corpusType_55, optional := false }, { name := "closeOnRejection", ty := corpusType_19, optional := false }],
  retTy := corpusType_122,
  body := (.seq [.nop, (.call (.temp 0) (.clo "IteratorComplete" []) [(.ref (.var (.name "result")))]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "done" (.ref (.var (.temp 1)))), (.assert (.typeCheck (.ref (.var (.name "done"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "done"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "done")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 2) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "done")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.return_ (.ref (.field (.var (.name "promiseCapability")) (.str "Promise"))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "done"))) corpusType_6)), (.assign (.var (.name "done")) (.ref (.field (.var (.name "done")) (.str "Value")))), (.assign (.var (.name "done")) (.ref (.var (.name "done")))), (.call (.temp 3) (.clo "IteratorValue" []) [(.ref (.var (.name "result")))]), (.call (.temp 4) (.clo "Completion" []) [(.ref (.var (.temp 3)))]), (.let_ "value" (.ref (.var (.temp 4)))), (.assert (.typeCheck (.ref (.var (.name "value"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "value"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "value")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 5) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "value")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.return_ (.ref (.field (.var (.name "promiseCapability")) (.str "Promise"))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "value"))) corpusType_6)), (.assign (.var (.name "value")) (.ref (.field (.var (.name "value")) (.str "Value")))), (.assign (.var (.name "value")) (.ref (.var (.name "value")))), (.call (.temp 6) (.clo "PromiseResolve" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%"))), (.ref (.var (.name "value")))]), (.call (.temp 7) (.clo "Completion" []) [(.ref (.var (.temp 6)))]), (.let_ "valueWrapper" (.ref (.var (.temp 7)))), (.if_ (.binary .and (.binary .and (.typeCheck (.ref (.var (.name "valueWrapper"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "valueWrapper")) (.str "Type"))) (.enum "normal")))) (.binary .and (.binary .eq (.ref (.var (.name "done"))) (.bool false)) (.binary .eq (.ref (.var (.name "closeOnRejection"))) (.bool true)))) (.seq [(.call (.temp 8) (.clo "IteratorClose" []) [(.ref (.var (.name "syncIteratorRecord"))), (.ref (.var (.name "valueWrapper")))]), (.call (.temp 9) (.clo "Completion" []) [(.ref (.var (.temp 8)))]), (.assign (.var (.name "valueWrapper")) (.ref (.var (.temp 9))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "valueWrapper"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "valueWrapper"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "valueWrapper")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 10) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "valueWrapper")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.return_ (.ref (.field (.var (.name "promiseCapability")) (.str "Promise"))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "valueWrapper"))) corpusType_6)), (.assign (.var (.name "valueWrapper")) (.ref (.field (.var (.name "valueWrapper")) (.str "Value")))), (.assign (.var (.name "valueWrapper")) (.ref (.var (.name "valueWrapper")))), (.let_ "unwrap" (.clo "AsyncFromSyncIteratorContinuation:clo0" ["done"])), (.call (.temp 11) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "unwrap"))), (.math { num := 1, den := 1 }), (.str ""), (.list [])]), (.let_ "onFulfilled" (.ref (.var (.temp 11)))), .nop, (.if_ (.binary .or (.binary .eq (.ref (.var (.name "done"))) (.bool true)) (.binary .eq (.ref (.var (.name "closeOnRejection"))) (.bool false))) (.seq [(.let_ "onRejected" .undef)]) (.seq [(.let_ "closeIterator" (.clo "AsyncFromSyncIteratorContinuation:clo1" ["syncIteratorRecord"])), (.call (.temp 12) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "closeIterator"))), (.math { num := 1, den := 1 }), (.str ""), (.list [])]), (.let_ "onRejected" (.ref (.var (.temp 12)))), .nop]) false), (.call (.temp 13) (.clo "PerformPromiseThen" []) [(.ref (.var (.name "valueWrapper"))), (.ref (.var (.name "onFulfilled"))), (.ref (.var (.name "onRejected"))), (.ref (.var (.name "promiseCapability")))]), (.return_ (.ref (.field (.var (.name "promiseCapability")) (.str "Promise"))))])
}

def corpusFunc_170 : Func :=
{
  main := false,
  kind := .clo,
  name := "AsyncFromSyncIteratorContinuation:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "v") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "v"))]) (.let_ "v" .undef) false), (.call (.temp 0) (.clo "CreateIteratorResultObject" []) [(.ref (.var (.name "v"))), (.ref (.var (.name "done")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_171 : Func :=
{
  main := false,
  kind := .clo,
  name := "AsyncFromSyncIteratorContinuation:clo1",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "error") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "error"))]) (.let_ "error" .undef) false), (.call (.temp 0) (.clo "ThrowCompletion" []) [(.ref (.var (.name "error")))]), (.call (.temp 1) (.clo "IteratorClose" []) [(.ref (.var (.name "syncIteratorRecord"))), (.ref (.var (.temp 0)))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_172 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionBody[0,0].EvaluateAsyncFunctionBody",
  params := [{ name := "this", ty := corpusType_123, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_118,
  body := (.seq [(.call (.temp 0) (.clo "NewPromiseCapability" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "promiseCapability" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "FunctionDeclarationInstantiation" []) [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "completion" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "completion"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "completion")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 3) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "completion")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value"))))]) (.seq [(.call (.temp 4) (.clo "AsyncFunctionStart" []) [(.ref (.var (.name "promiseCapability"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))])]) false), (.call (.temp 5) (.clo "ReturnCompletion" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))]), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_173 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionBody[0,0].EvaluateBody",
  params := [{ name := "this", ty := corpusType_123, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "EvaluateAsyncFunctionBody" [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_174 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_124, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_175 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[0,0].Contains",
  params := [{ name := "this", ty := corpusType_124, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_176 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_124, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_177 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[0,0].InstantiateAsyncFunctionObject",
  params := [{ name := "this", ty := corpusType_124, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "name" (.ref (.var (.temp 0)))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "F" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "name")))]), (.return_ (.ref (.var (.name "F"))))])
}

def corpusFunc_178 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[0,0].InstantiateFunctionObject",
  params := [{ name := "this", ty := corpusType_124, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_179 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[0,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_124, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_180 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_127, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "*default*")]))])
}

def corpusFunc_181 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[1,0].Contains",
  params := [{ name := "this", ty := corpusType_127, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_182 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[1,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_127, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_183 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[1,0].InstantiateAsyncFunctionObject",
  params := [{ name := "this", ty := corpusType_127, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "F" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.str "default")]), (.return_ (.ref (.var (.name "F"))))])
}

def corpusFunc_184 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[1,0].InstantiateFunctionObject",
  params := [{ name := "this", ty := corpusType_127, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_185 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionDeclaration[1,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_127, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_186 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,0].Contains",
  params := [{ name := "this", ty := corpusType_128, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_187 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_128, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_188 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_128, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_189 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,0].HasName",
  params := [{ name := "this", ty := corpusType_128, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_190 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,0].InstantiateAsyncFunctionExpression",
  params := [{ name := "this", ty := corpusType_128, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "name")))) (.seq [(.assign (.var (.name "name")) (.str ""))]) (.seq []) false), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_191 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_128, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_192 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,0].NamedEvaluation",
  params := [{ name := "this", ty := corpusType_128, optional := false }, { name := "name", ty := corpusType_72, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncFunctionExpression" [(.ref (.var (.name "name")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_193 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,1].Contains",
  params := [{ name := "this", ty := corpusType_128, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_194 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,1].ContainsArguments",
  params := [{ name := "this", ty := corpusType_128, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_195 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_128, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateAsyncFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_196 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,1].HasName",
  params := [{ name := "this", ty := corpusType_128, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_197 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,1].InstantiateAsyncFunctionExpression",
  params := [{ name := "this", ty := corpusType_128, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.assert (.unary .not (.exists (.var (.name "name"))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.assign (.var (.name "name")) (.ref (.var (.temp 0)))), (.let_ "outerEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 1) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "outerEnv")))]), (.let_ "funcEnv" (.ref (.var (.temp 1)))), (.call (.temp 2) (.ref (.field (.var (.name "funcEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "funcEnv"))), (.ref (.var (.name "name"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 3) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%AsyncFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "funcEnv"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.call (.temp 5) (.ref (.field (.var (.name "funcEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "funcEnv"))), (.ref (.var (.name "name"))), (.ref (.var (.name "closure")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_198 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "AsyncFunctionExpression[0,1].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_128, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_199 : Func :=
{
  main := false,
  kind := .absOp,
  name := "AsyncFunctionStart",
  params := [{ name := "promiseCapability", ty := corpusType_111, optional := false }, { name := "asyncFunctionBody", ty := corpusType_129, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.let_ "runningContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.let_ "asyncContext" (.copy (.ref (.var (.name "runningContext"))))), .nop, (.call (.temp 0) (.clo "AsyncBlockStart" []) [(.ref (.var (.name "promiseCapability"))), (.ref (.var (.name "asyncFunctionBody"))), (.ref (.var (.name "asyncContext")))]), (.return_ (.enum "unused"))])
}

end EsmetaIR
