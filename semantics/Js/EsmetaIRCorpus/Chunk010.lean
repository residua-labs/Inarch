import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_1000 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[7,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_445, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1001 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[7,0].ForInOfLoopEvaluation",
  params := [{ name := "this", ty := corpusType_445, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.call (.temp 0) (.clo "ForInOfHeadEvaluation" []) [(.list []), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "async-iterate")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "keyResult" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ForInOfBodyEvaluation" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.ref (.var (.name "keyResult"))), (.enum "iterate"), (.enum "var-binding"), (.ref (.var (.name "labelSet"))), (.enum "async")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1002 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[7,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_445, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1003 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[7,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_445, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.let_ "declarations1" (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))])), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1004 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[8,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_446, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1005 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[8,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_446, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1006 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[8,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_446, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1007 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[8,0].ForInOfLoopEvaluation",
  params := [{ name := "this", ty := corpusType_446, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.call (.temp 1) (.clo "ForInOfHeadEvaluation" []) [(.ref (.var (.temp 0))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "async-iterate")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "keyResult" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ForInOfBodyEvaluation" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.ref (.var (.name "keyResult"))), (.enum "iterate"), (.enum "lexical-binding"), (.ref (.var (.name "labelSet"))), (.enum "async")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_1008 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[8,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_446, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1009 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForInOfStatement[8,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_446, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1010 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1011 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1012 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1013 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,0].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 2) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_1014 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1015 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1016 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1017 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,1].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1018 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,1].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1019 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,1].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1020 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,1].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 2) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_1021 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,1].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1022 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,1].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1023 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,1].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1024 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,2].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1025 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,2].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1026 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,2].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1027 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,2].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 2) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_1028 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,2].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1029 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,2].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1030 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,2].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1031 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,3].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1032 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,3].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1033 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,3].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1034 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,3].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 2) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_1035 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,3].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1036 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,3].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1037 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,3].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1038 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,4].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1039 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,4].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1040 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,4].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1041 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,4].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 2) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_1042 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,4].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1043 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,4].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1044 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,4].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1045 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,5].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1046 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,5].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1047 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,5].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1048 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,5].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 2) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_1049 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,5].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1050 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,5].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1051 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,5].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1052 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,6].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1053 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,6].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1054 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,6].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1055 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,6].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 2) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_1056 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,6].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1057 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,6].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1058 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,6].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1059 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,7].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1060 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,7].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1061 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,7].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1062 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,7].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 2) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_1063 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,7].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_447, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1064 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,7].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1065 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[0,7].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_447, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1066 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1067 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1068 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1069 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,0].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 1) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1070 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1071 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_448, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1072 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_448, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1073 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,1].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1074 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,1].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1075 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,1].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1076 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,1].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 1) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1077 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,1].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1078 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,1].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_448, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1079 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,1].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_448, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1080 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,2].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1081 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,2].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1082 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,2].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1083 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,2].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 1) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1084 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,2].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1085 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,2].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_448, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1086 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,2].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_448, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1087 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,3].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1088 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,3].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1089 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,3].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1090 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,3].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 1) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.list []), (.ref (.var (.name "labelSet")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1091 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,3].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_448, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1092 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,3].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_448, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1093 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[1,3].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_448, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1094 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1095 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1096 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1097 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,0].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "oldEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "oldEnv")))]), (.let_ "loopEnv" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsConstantDeclaration" []), (.let_ "isConst" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "boundNames" (.ref (.var (.temp 2)))), (.assign (.var (.temp 4)) (.ref (.var (.name "boundNames")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.binary .eq (.ref (.var (.name "isConst"))) (.bool true)) (.seq [(.call (.temp 5) (.ref (.field (.var (.name "loopEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "loopEnv"))), (.ref (.var (.name "dn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value"))))]) (.seq [(.call (.temp 6) (.ref (.field (.var (.name "loopEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "loopEnv"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value"))))]) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "loopEnv")))), (.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 8) (.clo "Completion" []) [(.ref (.var (.temp 7)))]), (.let_ "forDcl" (.ref (.var (.temp 8)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "forDcl")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_5) (.return_ (.ref (.var (.name "forDcl")))) (.return_ (.ref (.var (.name "forDcl")))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "isConst"))) (.bool false)) (.seq [(.let_ "perIterationLets" (.ref (.var (.name "boundNames"))))]) (.seq [(.let_ "perIterationLets" (.list []))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 9) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.ref (.var (.name "perIterationLets"))), (.ref (.var (.name "labelSet")))]), (.call (.temp 10) (.clo "Completion" []) [(.ref (.var (.temp 9)))]), (.let_ "bodyResult" (.ref (.var (.temp 10)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "bodyResult"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "bodyResult"))) corpusType_5) (.return_ (.ref (.var (.name "bodyResult")))) (.return_ (.ref (.var (.name "bodyResult")))) false)])
}

def corpusFunc_1098 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1099 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_449, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

end EsmetaIR
