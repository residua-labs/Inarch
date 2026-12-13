import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_1100 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_449, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1101 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,1].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1102 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,1].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1103 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,1].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1104 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,1].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "oldEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "oldEnv")))]), (.let_ "loopEnv" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsConstantDeclaration" []), (.let_ "isConst" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "boundNames" (.ref (.var (.temp 2)))), (.assign (.var (.temp 4)) (.ref (.var (.name "boundNames")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.binary .eq (.ref (.var (.name "isConst"))) (.bool true)) (.seq [(.call (.temp 5) (.ref (.field (.var (.name "loopEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "loopEnv"))), (.ref (.var (.name "dn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value"))))]) (.seq [(.call (.temp 6) (.ref (.field (.var (.name "loopEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "loopEnv"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value"))))]) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "loopEnv")))), (.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 8) (.clo "Completion" []) [(.ref (.var (.temp 7)))]), (.let_ "forDcl" (.ref (.var (.temp 8)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "forDcl")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_5) (.return_ (.ref (.var (.name "forDcl")))) (.return_ (.ref (.var (.name "forDcl")))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "isConst"))) (.bool false)) (.seq [(.let_ "perIterationLets" (.ref (.var (.name "boundNames"))))]) (.seq [(.let_ "perIterationLets" (.list []))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 9) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.ref (.var (.name "perIterationLets"))), (.ref (.var (.name "labelSet")))]), (.call (.temp 10) (.clo "Completion" []) [(.ref (.var (.temp 9)))]), (.let_ "bodyResult" (.ref (.var (.temp 10)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "bodyResult"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "bodyResult"))) corpusType_5) (.return_ (.ref (.var (.name "bodyResult")))) (.return_ (.ref (.var (.name "bodyResult")))) false)])
}

def corpusFunc_1105 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,1].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1106 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,1].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_449, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1107 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,1].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_449, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1108 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,2].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1109 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,2].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1110 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,2].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1111 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,2].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "oldEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "oldEnv")))]), (.let_ "loopEnv" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsConstantDeclaration" []), (.let_ "isConst" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "boundNames" (.ref (.var (.temp 2)))), (.assign (.var (.temp 4)) (.ref (.var (.name "boundNames")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.binary .eq (.ref (.var (.name "isConst"))) (.bool true)) (.seq [(.call (.temp 5) (.ref (.field (.var (.name "loopEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "loopEnv"))), (.ref (.var (.name "dn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value"))))]) (.seq [(.call (.temp 6) (.ref (.field (.var (.name "loopEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "loopEnv"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value"))))]) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "loopEnv")))), (.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 8) (.clo "Completion" []) [(.ref (.var (.temp 7)))]), (.let_ "forDcl" (.ref (.var (.temp 8)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "forDcl")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_5) (.return_ (.ref (.var (.name "forDcl")))) (.return_ (.ref (.var (.name "forDcl")))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "isConst"))) (.bool false)) (.seq [(.let_ "perIterationLets" (.ref (.var (.name "boundNames"))))]) (.seq [(.let_ "perIterationLets" (.list []))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 9) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.ref (.var (.name "perIterationLets"))), (.ref (.var (.name "labelSet")))]), (.call (.temp 10) (.clo "Completion" []) [(.ref (.var (.temp 9)))]), (.let_ "bodyResult" (.ref (.var (.temp 10)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "bodyResult"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "bodyResult"))) corpusType_5) (.return_ (.ref (.var (.name "bodyResult")))) (.return_ (.ref (.var (.name "bodyResult")))) false)])
}

def corpusFunc_1112 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,2].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1113 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,2].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_449, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1114 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,2].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_449, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1115 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,3].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1116 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,3].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1117 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,3].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1118 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,3].ForLoopEvaluation",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "oldEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "oldEnv")))]), (.let_ "loopEnv" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsConstantDeclaration" []), (.let_ "isConst" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "boundNames" (.ref (.var (.temp 2)))), (.assign (.var (.temp 4)) (.ref (.var (.name "boundNames")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.binary .eq (.ref (.var (.name "isConst"))) (.bool true)) (.seq [(.call (.temp 5) (.ref (.field (.var (.name "loopEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "loopEnv"))), (.ref (.var (.name "dn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value"))))]) (.seq [(.call (.temp 6) (.ref (.field (.var (.name "loopEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "loopEnv"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value"))))]) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "loopEnv")))), (.sdoCall (.temp 7) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 8) (.clo "Completion" []) [(.ref (.var (.temp 7)))]), (.let_ "forDcl" (.ref (.var (.temp 8)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "forDcl")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "forDcl"))) corpusType_5) (.return_ (.ref (.var (.name "forDcl")))) (.return_ (.ref (.var (.name "forDcl")))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "isConst"))) (.bool false)) (.seq [(.let_ "perIterationLets" (.ref (.var (.name "boundNames"))))]) (.seq [(.let_ "perIterationLets" (.list []))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.let_ "test" (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq [(.let_ "test" (.enum "empty"))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.let_ "increment" (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))))]) (.seq [(.let_ "increment" (.enum "empty"))]) false), (.call (.temp 9) (.clo "ForBodyEvaluation" []) [(.ref (.var (.name "test"))), (.ref (.var (.name "increment"))), (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))), (.ref (.var (.name "perIterationLets"))), (.ref (.var (.name "labelSet")))]), (.call (.temp 10) (.clo "Completion" []) [(.ref (.var (.temp 9)))]), (.let_ "bodyResult" (.ref (.var (.temp 10)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.assert (.typeCheck (.ref (.var (.name "bodyResult"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "bodyResult"))) corpusType_5) (.return_ (.ref (.var (.name "bodyResult")))) (.return_ (.ref (.var (.name "bodyResult")))) false)])
}

def corpusFunc_1119 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,3].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_449, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1120 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,3].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_449, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1121 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ForStatement[2,3].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_449, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 3, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1122 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameterList[0,0].ExpectedArgumentCount",
  params := [{ name := "this", ty := corpusType_450, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasInitializer" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.math { num := 0, den := 1 }))]) (.seq []) false), (.return_ (.math { num := 1, den := 1 }))])
}

def corpusFunc_1123 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameterList[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_451, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1124 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameterList[1,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_451, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsExpression" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1125 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameterList[1,0].ExpectedArgumentCount",
  params := [{ name := "this", ty := corpusType_451, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExpectedArgumentCount" []), (.let_ "count" (.ref (.var (.temp 0)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasInitializer" []), (.assign (.var (.temp 1)) (.binary .eq (.ref (.var (.temp 2))) (.bool true))), (.if_ (.ref (.var (.temp 1))) (.seq []) (.seq [(.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasInitializer" []), (.assign (.var (.temp 1)) (.binary .eq (.ref (.var (.temp 3))) (.bool true)))]) false), (.if_ (.ref (.var (.temp 1))) (.seq [(.return_ (.ref (.var (.name "count"))))]) (.seq []) false), (.return_ (.binary .add (.ref (.var (.name "count"))) (.math { num := 1, den := 1 })))])
}

def corpusFunc_1126 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameterList[1,0].HasInitializer",
  params := [{ name := "this", ty := corpusType_451, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasInitializer" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasInitializer" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1127 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameterList[1,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_451, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsSimpleParameterList" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IsSimpleParameterList" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1128 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameterList[1,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_451, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1129 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameter[0,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_452, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsSimpleParameterList" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1130 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_453, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1131 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[0,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_453, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1132 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[0,0].ExpectedArgumentCount",
  params := [{ name := "this", ty := corpusType_453, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.return_ (.math { num := 0, den := 1 }))])
}

def corpusFunc_1133 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[0,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_453, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_1134 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[0,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_453, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1135 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[1,0].ExpectedArgumentCount",
  params := [{ name := "this", ty := corpusType_454, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.return_ (.math { num := 0, den := 1 }))])
}

def corpusFunc_1136 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[1,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_454, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1137 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[4,0].BoundNames",
  params := [{ name := "this", ty := corpusType_455, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1138 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[4,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_455, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsExpression" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1139 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[4,0].ExpectedArgumentCount",
  params := [{ name := "this", ty := corpusType_455, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExpectedArgumentCount" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1140 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[4,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_455, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1141 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FormalParameters[4,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_455, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1142 : Func :=
{
  main := false,
  kind := .absOp,
  name := "FromBase64",
  params := [{ name := "string", ty := corpusType_21, optional := false }, { name := "alphabet", ty := corpusType_456, optional := false }, { name := "lastChunkHandling", ty := corpusType_457, optional := false }, { name := "maxLength", ty := corpusType_22, optional := true }],
  retTy := corpusType_458,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "maxLength")))) (.seq [(.assign (.var (.name "maxLength")) (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 53, den := 1 })) (.math { num := 1, den := 1 }))), .nop]) (.seq []) false), .nop, (.if_ (.binary .equal (.ref (.var (.name "maxLength"))) (.math { num := 0, den := 1 })) (.seq [(.return_ (.record "" [("Read", (.math { num := 0, den := 1 })), ("Bytes", (.list [])), ("Error", (.enum "none"))]))]) (.seq []) false), (.let_ "read" (.math { num := 0, den := 1 })), (.let_ "bytes" (.list [])), (.let_ "chunk" (.str "")), (.let_ "chunkLength" (.math { num := 0, den := 1 })), (.let_ "index" (.math { num := 0, den := 1 })), (.let_ "length" (.sizeOf (.ref (.var (.name "string"))))), (.while_ (.bool true) (.seq [(.call (.temp 0) (.clo "SkipAsciiWhitespace" []) [(.ref (.var (.name "string"))), (.ref (.var (.name "index")))]), (.assign (.var (.name "index")) (.ref (.var (.temp 0)))), (.if_ (.binary .equal (.ref (.var (.name "index"))) (.ref (.var (.name "length")))) (.seq [(.if_ (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "chunkLength")))) (.seq [(.if_ (.binary .eq (.ref (.var (.name "lastChunkHandling"))) (.str "stop-before-partial")) (.seq [(.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.enum "none"))]))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "lastChunkHandling"))) (.str "strict")) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.let_ "error" (.ref (.var (.temp 1)))), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.ref (.var (.name "error"))))]))]) (.seq []) false), (.assert (.binary .eq (.ref (.var (.name "lastChunkHandling"))) (.str "loose"))), (.if_ (.binary .equal (.ref (.var (.name "chunkLength"))) (.math { num := 1, den := 1 })) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.let_ "error" (.ref (.var (.temp 2)))), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.ref (.var (.name "error"))))]))]) (.seq []) false), (.call (.temp 4) (.clo "DecodeFinalBase64Chunk" []) [(.ref (.var (.name "chunk"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "bytes"))), (.ref (.var (.temp 4)))])]), (.assign (.var (.name "bytes")) (.ref (.var (.temp 3))))]) (.seq []) false), (.return_ (.record "" [("Read", (.ref (.var (.name "length")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.enum "none"))]))]) (.seq []) false), (.let_ "char" (.substring (.ref (.var (.name "string"))) (.ref (.var (.name "index"))) (some (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))))), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .eq (.ref (.var (.name "char"))) (.str "=")) (.seq [(.if_ (.binary .lt (.ref (.var (.name "chunkLength"))) (.math { num := 2, den := 1 })) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.let_ "error" (.ref (.var (.temp 5)))), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.ref (.var (.name "error"))))]))]) (.seq []) false), (.call (.temp 6) (.clo "SkipAsciiWhitespace" []) [(.ref (.var (.name "string"))), (.ref (.var (.name "index")))]), (.assign (.var (.name "index")) (.ref (.var (.temp 6)))), (.if_ (.binary .equal (.ref (.var (.name "chunkLength"))) (.math { num := 2, den := 1 })) (.seq [(.if_ (.binary .equal (.ref (.var (.name "index"))) (.ref (.var (.name "length")))) (.seq [(.if_ (.binary .eq (.ref (.var (.name "lastChunkHandling"))) (.str "stop-before-partial")) (.seq [(.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.enum "none"))]))]) (.seq []) false), (.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.let_ "error" (.ref (.var (.temp 7)))), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.ref (.var (.name "error"))))]))]) (.seq []) false), (.assign (.var (.name "char")) (.substring (.ref (.var (.name "string"))) (.ref (.var (.name "index"))) (some (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))))), (.if_ (.binary .eq (.ref (.var (.name "char"))) (.str "=")) (.seq [(.call (.temp 8) (.clo "SkipAsciiWhitespace" []) [(.ref (.var (.name "string"))), (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 }))]), (.assign (.var (.name "index")) (.ref (.var (.temp 8))))]) (.seq []) false)]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "length")))) (.seq [(.call (.temp 9) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.let_ "error" (.ref (.var (.temp 9)))), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.ref (.var (.name "error"))))]))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "lastChunkHandling"))) (.str "strict")) (.seq [(.let_ "throwOnExtraBits" (.bool true))]) (.seq [(.let_ "throwOnExtraBits" (.bool false))]) false), (.call (.temp 10) (.clo "DecodeFinalBase64Chunk" []) [(.ref (.var (.name "chunk"))), (.ref (.var (.name "throwOnExtraBits")))]), (.call (.temp 11) (.clo "Completion" []) [(.ref (.var (.temp 10)))]), (.let_ "decodeResult" (.ref (.var (.temp 11)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "decodeResult"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "decodeResult")) (.str "Type"))) (.enum "normal")))) (.seq [(.let_ "error" (.ref (.field (.var (.name "decodeResult")) (.str "Value")))), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.ref (.var (.name "error"))))]))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "decodeResult"))) corpusType_6)), (.assign (.var (.name "decodeResult")) (.ref (.field (.var (.name "decodeResult")) (.str "Value")))), (.call (.temp 12) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "bytes"))), (.ref (.var (.name "decodeResult")))])]), (.assign (.var (.name "bytes")) (.ref (.var (.temp 12)))), (.return_ (.record "" [("Read", (.ref (.var (.name "length")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.enum "none"))]))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "alphabet"))) (.str "base64url")) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "char"))) (.str "+")) (.binary .eq (.ref (.var (.name "char"))) (.str "/"))) (.seq [(.call (.temp 13) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.let_ "error" (.ref (.var (.temp 13)))), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.ref (.var (.name "error"))))]))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "char"))) (.str "-")) (.seq [(.assign (.var (.name "char")) (.str "+"))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "char"))) (.str "_")) (.seq [(.assign (.var (.name "char")) (.str "/"))]) (.seq []) false)]) false)]) false)]) (.seq []) false), (.if_ (.yet "the sole code unit of _char_ is not an element of the standard base64 alphabet") (.seq [(.call (.temp 14) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.let_ "error" (.ref (.var (.temp 14)))), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.ref (.var (.name "error"))))]))]) (.seq []) false), (.expr (.yet "Let _remaining_ be _maxLength_ - the number of elements in _bytes_.")), (.if_ (.binary .or (.binary .and (.binary .equal (.ref (.var (.name "remaining"))) (.math { num := 1, den := 1 })) (.binary .equal (.ref (.var (.name "chunkLength"))) (.math { num := 2, den := 1 }))) (.binary .and (.binary .equal (.ref (.var (.name "remaining"))) (.math { num := 2, den := 1 })) (.binary .equal (.ref (.var (.name "chunkLength"))) (.math { num := 3, den := 1 })))) (.seq [(.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.enum "none"))]))]) (.seq []) false), (.assign (.var (.name "chunk")) (.variadic .concat [(.ref (.var (.name "chunk"))), (.ref (.var (.name "char")))])), (.assign (.var (.name "chunkLength")) (.sizeOf (.ref (.var (.name "chunk"))))), (.if_ (.binary .equal (.ref (.var (.name "chunkLength"))) (.math { num := 4, den := 1 })) (.seq [(.call (.temp 16) (.clo "DecodeFullLengthBase64Chunk" []) [(.ref (.var (.name "chunk")))]), (.call (.temp 15) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "bytes"))), (.ref (.var (.temp 16)))])]), (.assign (.var (.name "bytes")) (.ref (.var (.temp 15)))), (.assign (.var (.name "chunk")) (.str "")), (.assign (.var (.name "chunkLength")) (.math { num := 0, den := 1 })), (.assign (.var (.name "read")) (.ref (.var (.name "index")))), (.if_ (.binary .equal (.sizeOf (.ref (.var (.name "bytes")))) (.ref (.var (.name "maxLength")))) (.seq [(.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.enum "none"))]))]) (.seq []) false)]) (.seq []) false)]))])
}

def corpusFunc_1143 : Func :=
{
  main := false,
  kind := .absOp,
  name := "FromHex",
  params := [{ name := "string", ty := corpusType_21, optional := false }, { name := "maxLength", ty := corpusType_22, optional := true }],
  retTy := corpusType_458,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "maxLength")))) (.seq [(.assign (.var (.name "maxLength")) (.binary .sub (.binary .pow (.math { num := 2, den := 1 }) (.math { num := 53, den := 1 })) (.math { num := 1, den := 1 })))]) (.seq []) false), (.let_ "length" (.sizeOf (.ref (.var (.name "string"))))), (.let_ "bytes" (.list [])), (.let_ "read" (.math { num := 0, den := 1 })), (.if_ (.unary .not (.binary .equal (.binary .mod (.ref (.var (.name "length"))) (.math { num := 2, den := 1 })) (.math { num := 0, den := 1 }))) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.let_ "error" (.ref (.var (.temp 0)))), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.ref (.var (.name "error"))))]))]) (.seq []) false), (.while_ (.binary .and (.binary .lt (.ref (.var (.name "read"))) (.ref (.var (.name "length")))) (.binary .lt (.sizeOf (.ref (.var (.name "bytes")))) (.ref (.var (.name "maxLength"))))) (.seq [(.let_ "hexits" (.substring (.ref (.var (.name "string"))) (.ref (.var (.name "read"))) (some (.binary .add (.ref (.var (.name "read"))) (.math { num := 2, den := 1 }))))), (.if_ (.yet "_hexits_ contains any code units which are not in *\"0123456789abcdefABCDEF\"*") (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.let_ "error" (.ref (.var (.temp 1)))), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.ref (.var (.name "error"))))]))]) (.seq []) false), (.assign (.var (.name "read")) (.binary .add (.ref (.var (.name "read"))) (.math { num := 2, den := 1 }))), (.expr (.yet "Let _byte_ be the integer value represented by _hexits_ in base-16 notation, using the letters *A* through *F* and *a* through *f* for digits with values 10 through 15.")), (.push (.ref (.var (.name "byte"))) (.ref (.var (.name "bytes"))) false)])), (.return_ (.record "" [("Read", (.ref (.var (.name "read")))), ("Bytes", (.ref (.var (.name "bytes")))), ("Error", (.enum "none"))]))])
}

def corpusFunc_1144 : Func :=
{
  main := false,
  kind := .absOp,
  name := "FromPropertyDescriptor",
  params := [{ name := "Desc", ty := corpusType_459, optional := false }],
  retTy := corpusType_460,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "Desc"))) .undef) (.seq [(.return_ .undef)]) (.seq []) false), (.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "obj" (.ref (.var (.temp 0)))), (.assert (.yet "_obj_ is an extensible ordinary object with no own properties")), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Value"))) (.seq [(.call (.temp 1) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "value"), (.ref (.field (.var (.name "Desc")) (.str "Value")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value"))))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Writable"))) (.seq [(.call (.temp 2) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "writable"), (.ref (.field (.var (.name "Desc")) (.str "Writable")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value"))))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Get"))) (.seq [(.call (.temp 3) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "get"), (.ref (.field (.var (.name "Desc")) (.str "Get")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value"))))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Set"))) (.seq [(.call (.temp 4) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "set"), (.ref (.field (.var (.name "Desc")) (.str "Set")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value"))))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Enumerable"))) (.seq [(.call (.temp 5) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "enumerable"), (.ref (.field (.var (.name "Desc")) (.str "Enumerable")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value"))))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Configurable"))) (.seq [(.call (.temp 6) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "obj"))), (.str "configurable"), (.ref (.field (.var (.name "Desc")) (.str "Configurable")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value"))))]) (.seq []) false), (.return_ (.ref (.var (.name "obj"))))])
}

def corpusFunc_1145 : Func :=
{
  main := false,
  kind := .absOp,
  name := "FulfillPromise",
  params := [{ name := "promise", ty := corpusType_122, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseState"))) (.enum "pending"))), (.let_ "reactions" (.ref (.field (.var (.name "promise")) (.str "PromiseFulfillReactions")))), (.assign (.field (.var (.name "promise")) (.str "PromiseResult")) (.ref (.var (.name "value")))), (.assign (.field (.var (.name "promise")) (.str "PromiseFulfillReactions")) .undef), (.assign (.field (.var (.name "promise")) (.str "PromiseRejectReactions")) .undef), (.assign (.field (.var (.name "promise")) (.str "PromiseState")) (.enum "fulfilled")), (.call (.temp 0) (.clo "TriggerPromiseReactions" []) [(.ref (.var (.name "reactions"))), (.ref (.var (.name "value")))]), (.return_ (.enum "unused"))])
}

def corpusFunc_1146 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionBody[0,0].EvaluateBody",
  params := [{ name := "this", ty := corpusType_461, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "EvaluateFunctionBody" [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1147 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionBody[0,0].EvaluateFunctionBody",
  params := [{ name := "this", ty := corpusType_461, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.call (.temp 0) (.clo "FunctionDeclarationInstantiation" []) [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), .nop, (.call (.temp 2) (.clo "ReturnCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_1148 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionBody[0,0].FunctionBodyContainsUseStrict",
  params := [{ name := "this", ty := corpusType_461, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.name "items") (.clo "__GET_ITEMS__" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.grammarSymbol "StatementListItem" []), (.grammarSymbol "StatementList" [])]), (.let_ "i" (.math { num := 0, den := 1 })), (.let_ "scanning" (.bool true)), (.let_ "found" (.bool false)), (.while_ (.binary .and (.ref (.var (.name "scanning"))) (.binary .lt (.ref (.var (.name "i"))) (.sizeOf (.ref (.var (.name "items")))))) (.seq [(.let_ "item" (.ref (.field (.var (.name "items")) (.ref (.var (.name "i")))))), (.if_ (.instanceOf (.ref (.var (.name "item"))) (.grammarSymbol "ExpressionStatement" [])) (.seq [(.let_ "statement" (.ref (.field (.var (.name "item")) (.math { num := 0, den := 1 })))), (.let_ "expressionStatement" (.ref (.field (.var (.name "statement")) (.math { num := 0, den := 1 })))), (.let_ "node" (.ref (.field (.var (.name "expressionStatement")) (.math { num := 0, den := 1 })))), (.while_ (.binary .and (.unary .not (.instanceOf (.ref (.var (.name "node"))) (.grammarSymbol "StringLiteral" []))) (.binary .eq (.sizeOf (.ref (.var (.name "node")))) (.math { num := 1, den := 1 }))) (.assign (.var (.name "node")) (.ref (.field (.var (.name "node")) (.math { num := 0, den := 1 }))))), (.if_ (.instanceOf (.ref (.var (.name "node"))) (.grammarSymbol "StringLiteral" [])) (.seq [(.let_ "text" (.sourceText (.ref (.var (.name "node"))))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "text"))) (.str "\"use strict\"")) (.binary .eq (.ref (.var (.name "text"))) (.str "'use strict'"))) (.assign (.var (.name "found")) (.bool true)) (.seq []) false), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))]) (.assign (.var (.name "scanning")) (.bool false)) false)]) (.assign (.var (.name "scanning")) (.bool false)) false)])), (.if_ (.ref (.var (.name "found"))) (.return_ (.bool true)) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1149 : Func :=
{
  main := false,
  kind := .absOp,
  name := "FunctionDeclarationInstantiation",
  params := [{ name := "func", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "calleeContext" (.ref (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })))), (.let_ "code" (.ref (.field (.var (.name "func")) (.str "ECMAScriptCode")))), (.let_ "strict" (.ref (.field (.var (.name "func")) (.str "Strict")))), (.let_ "formals" (.ref (.field (.var (.name "func")) (.str "FormalParameters")))), (.sdoCall (.temp 0) (.ref (.var (.name "formals"))) "BoundNames" []), (.let_ "parameterNames" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__HAS_DUPLICATE__" []) [(.ref (.var (.name "parameterNames")))]), (.if_ (.ref (.var (.temp 1))) (.seq [(.let_ "hasDuplicates" (.bool true))]) (.seq [(.let_ "hasDuplicates" (.bool false))]) false), (.sdoCall (.temp 2) (.ref (.var (.name "formals"))) "IsSimpleParameterList" []), (.let_ "simpleParameterList" (.ref (.var (.temp 2)))), (.sdoCall (.temp 3) (.ref (.var (.name "formals"))) "ContainsExpression" []), (.let_ "hasParameterExpressions" (.ref (.var (.temp 3)))), (.sdoCall (.temp 4) (.ref (.var (.name "code"))) "VarDeclaredNames" []), (.let_ "varNames" (.ref (.var (.temp 4)))), (.sdoCall (.temp 5) (.ref (.var (.name "code"))) "VarScopedDeclarations" []), (.let_ "varDeclarations" (.ref (.var (.temp 5)))), (.sdoCall (.temp 6) (.ref (.var (.name "code"))) "LexicallyDeclaredNames" []), (.let_ "lexicalNames" (.ref (.var (.temp 6)))), (.let_ "functionNames" (.list [])), (.let_ "functionsToInitialize" (.list [])), (.assign (.var (.temp 8)) (.ref (.var (.name "varDeclarations")))), (.assign (.var (.temp 7)) (.binary .sub (.sizeOf (.ref (.var (.temp 8)))) (.math { num := 1, den := 1 }))), (.while_ (.unary .not (.binary .lt (.ref (.var (.temp 7))) (.math { num := 0, den := 1 }))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 8)) (.ref (.var (.temp 7)))))), (.if_ (.unary .not (.binary .or (.binary .or (.typeCheck (.ref (.var (.name "d"))) corpusType_462) (.typeCheck (.ref (.var (.name "d"))) corpusType_433)) (.typeCheck (.ref (.var (.name "d"))) corpusType_463))) (.seq [(.assert (.typeCheck (.ref (.var (.name "d"))) corpusType_190)), (.sdoCall (.temp 9) (.ref (.var (.name "d"))) "BoundNames" []), (.let_ "fn" (.ref (.field (.var (.temp 9)) (.math { num := 0, den := 1 })))), (.if_ (.unary .not (.contains (.ref (.var (.name "functionNames"))) (.ref (.var (.name "fn"))))) (.seq [(.push (.ref (.var (.name "fn"))) (.ref (.var (.name "functionNames"))) true), .nop, (.push (.ref (.var (.name "d"))) (.ref (.var (.name "functionsToInitialize"))) true)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 7)) (.binary .sub (.ref (.var (.temp 7))) (.math { num := 1, den := 1 })))])), (.let_ "argumentsObjectNeeded" (.bool true)), (.if_ (.binary .eq (.ref (.field (.var (.name "func")) (.str "ThisMode"))) (.enum "lexical")) (.seq [.nop, (.assign (.var (.name "argumentsObjectNeeded")) (.bool false))]) (.seq [(.if_ (.contains (.ref (.var (.name "parameterNames"))) (.str "arguments")) (.seq [(.assign (.var (.name "argumentsObjectNeeded")) (.bool false))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "hasParameterExpressions"))) (.bool false)) (.seq [(.if_ (.binary .or (.contains (.ref (.var (.name "functionNames"))) (.str "arguments")) (.contains (.ref (.var (.name "lexicalNames"))) (.str "arguments"))) (.seq [(.assign (.var (.name "argumentsObjectNeeded")) (.bool false))]) (.seq []) false)]) (.seq []) false)]) false)]) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "strict"))) (.bool true)) (.binary .eq (.ref (.var (.name "hasParameterExpressions"))) (.bool false))) (.seq [.nop, (.let_ "env" (.ref (.field (.var (.name "calleeContext")) (.str "LexicalEnvironment"))))]) (.seq [.nop, (.let_ "calleeEnv" (.ref (.field (.var (.name "calleeContext")) (.str "LexicalEnvironment")))), (.call (.temp 10) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "calleeEnv")))]), (.let_ "env" (.ref (.var (.temp 10)))), (.assert (.binary .eq (.ref (.field (.var (.name "calleeContext")) (.str "VariableEnvironment"))) (.ref (.var (.name "calleeEnv"))))), (.assign (.field (.var (.name "calleeContext")) (.str "LexicalEnvironment")) (.ref (.var (.name "env"))))]) false), (.assign (.var (.temp 12)) (.ref (.var (.name "parameterNames")))), (.assign (.var (.temp 11)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 11))) (.sizeOf (.ref (.var (.temp 12))))) (.seq [(.let_ "paramName" (.ref (.field (.var (.temp 12)) (.ref (.var (.temp 11)))))), (.if_ (.typeCheck (.ref (.var (.name "paramName"))) corpusType_21) (.seq [(.call (.temp 13) (.ref (.field (.var (.name "env")) (.str "HasBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "paramName")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_6)), (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))), (.let_ "alreadyDeclared" (.ref (.var (.temp 13)))), .nop, (.if_ (.binary .eq (.ref (.var (.name "alreadyDeclared"))) (.bool false)) (.seq [(.call (.temp 14) (.ref (.field (.var (.name "env")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "paramName"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_6)), (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.name "hasDuplicates"))) (.bool true)) (.seq [(.call (.temp 15) (.ref (.field (.var (.name "env")) (.str "InitializeBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "paramName"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_6)), (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value"))))]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 11)) (.binary .add (.ref (.var (.temp 11))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .eq (.ref (.var (.name "argumentsObjectNeeded"))) (.bool true)) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "strict"))) (.bool true)) (.binary .eq (.ref (.var (.name "simpleParameterList"))) (.bool false))) (.seq [(.call (.temp 16) (.clo "CreateUnmappedArgumentsObject" []) [(.ref (.var (.name "argumentsList")))]), (.let_ "ao" (.ref (.var (.temp 16))))]) (.seq [.nop, (.call (.temp 17) (.clo "CreateMappedArgumentsObject" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "formals"))), (.ref (.var (.name "argumentsList"))), (.ref (.var (.name "env")))]), (.let_ "ao" (.ref (.var (.temp 17))))]) false), (.if_ (.binary .eq (.ref (.var (.name "strict"))) (.bool true)) (.seq [(.call (.temp 18) (.ref (.field (.var (.name "env")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "env"))), (.str "arguments"), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 18))) corpusType_6)), (.assign (.var (.temp 18)) (.ref (.field (.var (.temp 18)) (.str "Value")))), .nop]) (.seq [(.call (.temp 19) (.ref (.field (.var (.name "env")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "env"))), (.str "arguments"), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 19))) corpusType_6)), (.assign (.var (.temp 19)) (.ref (.field (.var (.temp 19)) (.str "Value"))))]) false), (.call (.temp 20) (.ref (.field (.var (.name "env")) (.str "InitializeBinding"))) [(.ref (.var (.name "env"))), (.str "arguments"), (.ref (.var (.name "ao")))]), (.assert (.typeCheck (.ref (.var (.temp 20))) corpusType_6)), (.assign (.var (.temp 20)) (.ref (.field (.var (.temp 20)) (.str "Value")))), (.call (.temp 21) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "parameterNames"))), (.list [(.str "arguments")])])]), (.let_ "parameterBindings" (.ref (.var (.temp 21))))]) (.seq [(.let_ "parameterBindings" (.ref (.var (.name "parameterNames"))))]) false), (.call (.temp 22) (.clo "CreateListIteratorRecord" []) [(.ref (.var (.name "argumentsList")))]), (.let_ "iteratorRecord" (.ref (.var (.temp 22)))), (.if_ (.binary .eq (.ref (.var (.name "hasDuplicates"))) (.bool true)) (.seq [(.let_ "usedEnv" .undef)]) (.seq [(.let_ "usedEnv" (.ref (.var (.name "env"))))]) false), .nop, (.sdoCall (.temp 23) (.ref (.var (.name "formals"))) "IteratorBindingInitialization" [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "usedEnv")))]), (.assert (.typeCheck (.ref (.var (.temp 23))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 23))) corpusType_5) (.return_ (.ref (.var (.temp 23)))) (.assign (.var (.temp 23)) (.ref (.field (.var (.temp 23)) (.str "Value")))) false), (.if_ (.binary .eq (.ref (.var (.name "hasParameterExpressions"))) (.bool false)) (.seq [.nop, (.let_ "instantiatedVarNames" (.copy (.ref (.var (.name "parameterBindings"))))), (.assign (.var (.temp 25)) (.ref (.var (.name "varNames")))), (.assign (.var (.temp 24)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 24))) (.sizeOf (.ref (.var (.temp 25))))) (.seq [(.let_ "n" (.ref (.field (.var (.temp 25)) (.ref (.var (.temp 24)))))), (.if_ (.unary .not (.contains (.ref (.var (.name "instantiatedVarNames"))) (.ref (.var (.name "n"))))) (.seq [(.push (.ref (.var (.name "n"))) (.ref (.var (.name "instantiatedVarNames"))) false), (.call (.temp 26) (.ref (.field (.var (.name "env")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "n"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 26))) corpusType_6)), (.assign (.var (.temp 26)) (.ref (.field (.var (.temp 26)) (.str "Value")))), (.call (.temp 27) (.ref (.field (.var (.name "env")) (.str "InitializeBinding"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "n"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 27))) corpusType_6)), (.assign (.var (.temp 27)) (.ref (.field (.var (.temp 27)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 24)) (.binary .add (.ref (.var (.temp 24))) (.math { num := 1, den := 1 })))])), (.let_ "varEnv" (.ref (.var (.name "env"))))]) (.seq [.nop, (.call (.temp 28) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "env")))]), (.let_ "varEnv" (.ref (.var (.temp 28)))), (.assign (.field (.var (.name "calleeContext")) (.str "VariableEnvironment")) (.ref (.var (.name "varEnv")))), (.let_ "instantiatedVarNames" (.list [])), (.assign (.var (.temp 30)) (.ref (.var (.name "varNames")))), (.assign (.var (.temp 29)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 29))) (.sizeOf (.ref (.var (.temp 30))))) (.seq [(.let_ "n" (.ref (.field (.var (.temp 30)) (.ref (.var (.temp 29)))))), (.if_ (.unary .not (.contains (.ref (.var (.name "instantiatedVarNames"))) (.ref (.var (.name "n"))))) (.seq [(.push (.ref (.var (.name "n"))) (.ref (.var (.name "instantiatedVarNames"))) false), (.call (.temp 31) (.ref (.field (.var (.name "varEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "n"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 31))) corpusType_6)), (.assign (.var (.temp 31)) (.ref (.field (.var (.temp 31)) (.str "Value")))), (.if_ (.binary .or (.unary .not (.contains (.ref (.var (.name "parameterBindings"))) (.ref (.var (.name "n"))))) (.contains (.ref (.var (.name "functionNames"))) (.ref (.var (.name "n"))))) (.seq [(.let_ "initialValue" .undef)]) (.seq [(.call (.temp 32) (.ref (.field (.var (.name "env")) (.str "GetBindingValue"))) [(.ref (.var (.name "env"))), (.ref (.var (.name "n"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 32))) corpusType_6)), (.assign (.var (.temp 32)) (.ref (.field (.var (.temp 32)) (.str "Value")))), (.let_ "initialValue" (.ref (.var (.temp 32))))]) false), (.call (.temp 33) (.ref (.field (.var (.name "varEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "n"))), (.ref (.var (.name "initialValue")))]), (.assert (.typeCheck (.ref (.var (.temp 33))) corpusType_6)), (.assign (.var (.temp 33)) (.ref (.field (.var (.temp 33)) (.str "Value")))), .nop]) (.seq []) false), (.assign (.var (.temp 29)) (.binary .add (.ref (.var (.temp 29))) (.math { num := 1, den := 1 })))]))]) false), (.if_ (.binary .eq (.ref (.var (.name "strict"))) (.bool true)) (.seq [(.let_ "lexEnv" (.ref (.var (.name "varEnv"))))]) (.seq [(.if_ (.bool false) (.seq [(.expr (.yet "For each |FunctionDeclaration| _f_ that is directly contained in the |StatementList| of any |Block|, |CaseClause|, or |DefaultClause| _x_ such that _code_ Contains _x_ is *true*, do\n  1. Let _F_ be the StringValue of the |BindingIdentifier| of _f_.\n  1. If replacing the |FunctionDeclaration| _f_ with a |VariableStatement| that has _F_ as a |BindingIdentifier| would not produce any Early Errors for _func_ and _parameterNames_ does not contain _F_, then\n    1. NOTE: A var binding for _F_ is only instantiated here if it is neither a VarDeclaredName, the name of a formal parameter, or another |FunctionDeclaration|.\n    1. If _instantiatedVarNames_ does not contain _F_ and _F_ is not *\"arguments\"*, then\n      1. Perform ! _varEnv_.CreateMutableBinding(_F_, *false*).\n      1. Perform ! _varEnv_.InitializeBinding(_F_, *undefined*).\n      1. Append _F_ to _instantiatedVarNames_.\n    1. [id=\"step-functiondeclarationinstantiation-alt-funcdecl-eval\"] When the |FunctionDeclaration| _f_ is evaluated, perform the following steps in place of the |FunctionDeclaration| Evaluation algorithm provided in <emu-xref href=\"#sec-function-definitions-runtime-semantics-evaluation\"></emu-xref>:\n      1. Let _fEnv_ be the running execution context's VariableEnvironment.\n      1. Let _bEnv_ be the running execution context's LexicalEnvironment.\n      1. Let _fObj_ be ! _bEnv_.GetBindingValue(_F_, *false*).\n      1. Perform ! _fEnv_.SetMutableBinding(_F_, _fObj_, *false*).\n      1. Return ~unused~."))]) (.seq []) false), (.call (.temp 34) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "varEnv")))]), (.let_ "lexEnv" (.ref (.var (.temp 34)))), .nop]) false), (.assign (.field (.var (.name "calleeContext")) (.str "LexicalEnvironment")) (.ref (.var (.name "lexEnv")))), (.sdoCall (.temp 35) (.ref (.var (.name "code"))) "LexicallyScopedDeclarations" []), (.let_ "lexDeclarations" (.ref (.var (.temp 35)))), (.assign (.var (.temp 37)) (.ref (.var (.name "lexDeclarations")))), (.assign (.var (.temp 36)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 36))) (.sizeOf (.ref (.var (.temp 37))))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 37)) (.ref (.var (.temp 36)))))), .nop, (.sdoCall (.temp 40) (.ref (.var (.name "d"))) "BoundNames" []), (.assign (.var (.temp 39)) (.ref (.var (.temp 40)))), (.assign (.var (.temp 38)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 38))) (.sizeOf (.ref (.var (.temp 39))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 39)) (.ref (.var (.temp 38)))))), (.sdoCall (.temp 41) (.ref (.var (.name "d"))) "IsConstantDeclaration" []), (.if_ (.binary .eq (.ref (.var (.temp 41))) (.bool true)) (.seq [(.call (.temp 42) (.ref (.field (.var (.name "lexEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "lexEnv"))), (.ref (.var (.name "dn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 42))) corpusType_6)), (.assign (.var (.temp 42)) (.ref (.field (.var (.temp 42)) (.str "Value"))))]) (.seq [(.call (.temp 43) (.ref (.field (.var (.name "lexEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "lexEnv"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 43))) corpusType_6)), (.assign (.var (.temp 43)) (.ref (.field (.var (.temp 43)) (.str "Value"))))]) false), (.assign (.var (.temp 38)) (.binary .add (.ref (.var (.temp 38))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 36)) (.binary .add (.ref (.var (.temp 36))) (.math { num := 1, den := 1 })))])), (.let_ "privateEnv" (.ref (.field (.var (.name "calleeContext")) (.str "PrivateEnvironment")))), (.assign (.var (.temp 45)) (.ref (.var (.name "functionsToInitialize")))), (.assign (.var (.temp 44)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 44))) (.sizeOf (.ref (.var (.temp 45))))) (.seq [(.let_ "f" (.ref (.field (.var (.temp 45)) (.ref (.var (.temp 44)))))), (.if_ (.typeCheck (.ref (.var (.name "f"))) corpusType_114) (.seq [(.sdoCall (.temp 46) (.ref (.var (.name "f"))) "BoundNames" []), (.let_ "fn" (.ref (.field (.var (.temp 46)) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 47) (.ref (.var (.name "f"))) "InstantiateFunctionObject" [(.ref (.var (.name "lexEnv"))), (.ref (.var (.name "privateEnv")))]), (.let_ "fo" (.ref (.var (.temp 47)))), (.call (.temp 48) (.ref (.field (.var (.name "varEnv")) (.str "SetMutableBinding"))) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "fn"))), (.ref (.var (.name "fo"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 48))) corpusType_6)), (.assign (.var (.temp 48)) (.ref (.field (.var (.temp 48)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 44)) (.binary .add (.ref (.var (.temp 44))) (.math { num := 1, den := 1 })))])), (.call (.temp 49) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 49))))])
}

def corpusFunc_1150 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_464, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1151 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[0,0].Contains",
  params := [{ name := "this", ty := corpusType_464, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1152 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_464, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1153 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_464, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1154 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[0,0].InstantiateFunctionObject",
  params := [{ name := "this", ty := corpusType_464, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateOrdinaryFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1155 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[0,0].InstantiateOrdinaryFunctionObject",
  params := [{ name := "this", ty := corpusType_464, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "name" (.ref (.var (.temp 0)))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "F" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "name")))]), (.call (.temp 3) (.clo "MakeConstructor" []) [(.ref (.var (.name "F")))]), (.return_ (.ref (.var (.name "F"))))])
}

def corpusFunc_1156 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[0,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_464, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1157 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_465, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "*default*")]))])
}

def corpusFunc_1158 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[1,0].Contains",
  params := [{ name := "this", ty := corpusType_465, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1159 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[1,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_465, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1160 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_465, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1161 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[1,0].InstantiateFunctionObject",
  params := [{ name := "this", ty := corpusType_465, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateOrdinaryFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1162 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[1,0].InstantiateOrdinaryFunctionObject",
  params := [{ name := "this", ty := corpusType_465, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "F" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.str "default")]), (.call (.temp 2) (.clo "MakeConstructor" []) [(.ref (.var (.name "F")))]), (.return_ (.ref (.var (.name "F"))))])
}

def corpusFunc_1163 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionDeclaration[1,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_465, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1164 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,0].Contains",
  params := [{ name := "this", ty := corpusType_466, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1165 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_466, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1166 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_466, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateOrdinaryFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1167 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,0].HasName",
  params := [{ name := "this", ty := corpusType_466, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1168 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,0].InstantiateOrdinaryFunctionExpression",
  params := [{ name := "this", ty := corpusType_466, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "name")))) (.seq [(.assign (.var (.name "name")) (.str ""))]) (.seq []) false), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.call (.temp 2) (.clo "MakeConstructor" []) [(.ref (.var (.name "closure")))]), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_1169 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_466, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_1170 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,0].NamedEvaluation",
  params := [{ name := "this", ty := corpusType_466, optional := false }, { name := "name", ty := corpusType_72, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateOrdinaryFunctionExpression" [(.ref (.var (.name "name")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1171 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,1].Contains",
  params := [{ name := "this", ty := corpusType_466, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1172 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,1].ContainsArguments",
  params := [{ name := "this", ty := corpusType_466, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1173 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_466, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateOrdinaryFunctionExpression" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1174 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,1].HasName",
  params := [{ name := "this", ty := corpusType_466, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_1175 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,1].InstantiateOrdinaryFunctionExpression",
  params := [{ name := "this", ty := corpusType_466, optional := false }, { name := "name", ty := corpusType_72, optional := true }],
  retTy := corpusType_73,
  body := (.seq [(.assert (.unary .not (.exists (.var (.name "name"))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.assign (.var (.name "name")) (.ref (.var (.temp 0)))), (.let_ "outerEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 1) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "outerEnv")))]), (.let_ "funcEnv" (.ref (.var (.temp 1)))), (.call (.temp 2) (.ref (.field (.var (.name "funcEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "funcEnv"))), (.ref (.var (.name "name"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 3) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "funcEnv"))), (.ref (.var (.name "privateEnv")))]), (.let_ "closure" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "SetFunctionName" []) [(.ref (.var (.name "closure"))), (.ref (.var (.name "name")))]), (.call (.temp 5) (.clo "MakeConstructor" []) [(.ref (.var (.name "closure")))]), (.call (.temp 6) (.ref (.field (.var (.name "funcEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "funcEnv"))), (.ref (.var (.name "name"))), (.ref (.var (.name "closure")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))), (.return_ (.ref (.var (.name "closure"))))])
}

def corpusFunc_1176 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionExpression[0,1].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_466, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_1177 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_467, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1178 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_467, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1179 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_467, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1180 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_467, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1181 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_467, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1182 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_467, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1183 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_467, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1184 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_467, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1185 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_467, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1186 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,1].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_467, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelLexicallyDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1187 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,1].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_467, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelLexicallyScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1188 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,1].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_467, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1189 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "FunctionStatementList[0,1].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_467, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1190 : Func :=
{
  main := false,
  kind := .absOp,
  name := "GatherAvailableAncestors",
  params := [{ name := "module", ty := corpusType_142, optional := false }, { name := "execList", ty := corpusType_468, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assign (.var (.temp 1)) (.ref (.field (.var (.name "module")) (.str "AsyncParentModules")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "m" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "m"))) corpusType_142) (.seq [(.if_ (.binary .and (.unary .not (.contains (.ref (.var (.name "execList"))) (.ref (.var (.name "m"))))) (.binary .eq (.ref (.field (.field (.var (.name "m")) (.str "CycleRoot")) (.str "EvaluationError"))) (.enum "empty"))) (.seq [(.assert (.binary .eq (.ref (.field (.var (.name "m")) (.str "Status"))) (.enum "evaluating-async"))), (.assert (.binary .eq (.ref (.field (.var (.name "m")) (.str "EvaluationError"))) (.enum "empty"))), (.assert (.typeCheck (.ref (.field (.var (.name "m")) (.str "AsyncEvaluationOrder"))) corpusType_23)), (.assert (.binary .lt (.math { num := 0, den := 1 }) (.ref (.field (.var (.name "m")) (.str "PendingAsyncDependencies"))))), (.assign (.field (.var (.name "m")) (.str "PendingAsyncDependencies")) (.binary .sub (.ref (.field (.var (.name "m")) (.str "PendingAsyncDependencies"))) (.math { num := 1, den := 1 }))), (.if_ (.binary .equal (.ref (.field (.var (.name "m")) (.str "PendingAsyncDependencies"))) (.math { num := 0, den := 1 })) (.seq [(.push (.ref (.var (.name "m"))) (.ref (.var (.name "execList"))) false), (.if_ (.binary .eq (.ref (.field (.var (.name "m")) (.str "HasTLA"))) (.bool false)) (.seq [(.call (.temp 2) (.clo "GatherAvailableAncestors" []) [(.ref (.var (.name "m"))), (.ref (.var (.name "execList")))])]) (.seq []) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "unused"))])
}

def corpusFunc_1191 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorBody[0,0].EvaluateBody",
  params := [{ name := "this", ty := corpusType_469, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "EvaluateGeneratorBody" [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1192 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorBody[0,0].EvaluateGeneratorBody",
  params := [{ name := "this", ty := corpusType_469, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.call (.temp 0) (.clo "FunctionDeclarationInstantiation" []) [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "OrdinaryCreateFromConstructor" []) [(.ref (.var (.name "functionObject"))), (.str "%GeneratorPrototype%"), (.list [(.str "GeneratorState"), (.str "GeneratorContext"), (.str "GeneratorBrand")])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "G" (.ref (.var (.temp 1)))), (.assign (.field (.var (.name "G")) (.str "GeneratorBrand")) (.enum "empty")), (.assign (.field (.var (.name "G")) (.str "GeneratorState")) (.enum "suspended-start")), (.call (.temp 2) (.clo "GeneratorStart" []) [(.ref (.var (.name "G"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]), (.call (.temp 3) (.clo "ReturnCompletion" []) [(.ref (.var (.name "G")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1193 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_470, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1194 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[0,0].Contains",
  params := [{ name := "this", ty := corpusType_470, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1195 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_470, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1196 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[0,0].InstantiateFunctionObject",
  params := [{ name := "this", ty := corpusType_470, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "InstantiateGeneratorFunctionObject" [(.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1197 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[0,0].InstantiateGeneratorFunctionObject",
  params := [{ name := "this", ty := corpusType_470, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "name" (.ref (.var (.temp 0)))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.call (.temp 1) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorFunction.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "env"))), (.ref (.var (.name "privateEnv")))]), (.let_ "F" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "name")))]), (.call (.temp 3) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%GeneratorPrototype%")))]), (.let_ "prototype" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "prototype"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "prototype")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.return_ (.ref (.var (.name "F"))))])
}

def corpusFunc_1198 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[0,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_470, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_1199 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "GeneratorDeclaration[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_471, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "*default*")]))])
}

end EsmetaIR
