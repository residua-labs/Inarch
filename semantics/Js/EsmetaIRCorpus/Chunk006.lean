import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_600 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetCharacter[2,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_269, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "CharacterValue" []), (.let_ "cv" (.ref (.var (.temp 0)))), (.expr (.yet "Let _c_ be the character whose character value is _cv_.")), (.expr (.yet "Return the CharSet containing the single character _c_."))])
}

def corpusFunc_601 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetCharacter[3,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_270, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.return_ (.convert .toMath (.codeUnit 8)))])
}

def corpusFunc_602 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetCharacter[3,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_270, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.expr (.yet "Return the CharSet containing the single character U+0008 (BACKSPACE)."))])
}

def corpusFunc_603 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetOperand[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_271, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_604 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetOperand[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_272, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "MaybeSimpleCaseFolding" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "A")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_605 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetOperand[2,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_273, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "MaybeSimpleCaseFolding" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "A")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_606 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetOperand[2,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_273, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_607 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetRange[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_274, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "CharacterRange" []) [(.ref (.var (.name "A"))), (.ref (.var (.name "B")))]), (.call (.temp 3) (.clo "MaybeSimpleCaseFolding" []) [(.ref (.var (.name "rer"))), (.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_608 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockBody[0,0].EvaluateBody",
  params := [{ name := "this", ty := corpusType_275, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.assert (.binary .eq (.sizeOf (.ref (.var (.name "argumentsList")))) (.math { num := 0, den := 1 }))), (.sdoCall (.temp 0) (.ref (.var (.name "this"))) "EvaluateClassStaticBlockBody" [(.ref (.var (.name "functionObject")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_609 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockBody[0,0].EvaluateClassStaticBlockBody",
  params := [{ name := "this", ty := corpusType_275, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.assert (.yet "_functionObject_ is a synthetic function created by ClassStaticBlockDefinitionEvaluation step <emu-xref href=\"#step-synthetic-class-static-block-fn\"></emu-xref>")), (.call (.temp 0) (.clo "FunctionDeclarationInstantiation" []) [(.ref (.var (.name "functionObject"))), (.list [])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "ReturnCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_610 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_276, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_611 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_276, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_612 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_276, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_613 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_276, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_614 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_276, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_615 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_276, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_616 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_276, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_617 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_276, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_618 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,1].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_276, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelLexicallyDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_619 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,1].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_276, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelLexicallyScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_620 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,1].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_276, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_621 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlockStatementList[0,1].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_276, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_622 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlock[0,0].ClassStaticBlockDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_277, optional := false }, { name := "homeObject", ty := corpusType_0, optional := false }],
  retTy := corpusType_278,
  body := (.seq [(.let_ "lex" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.let_ "privateEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "sourceText" (.str "")), (.let_ "formalParameters" (.syntactic "FormalParameters" [true, true] 0 [])), (.call (.temp 0) (.clo "OrdinaryFunctionCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))), (.ref (.var (.name "sourceText"))), (.ref (.var (.name "formalParameters"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.enum "non-lexical-this"), (.ref (.var (.name "lex"))), (.ref (.var (.name "privateEnv")))]), (.let_ "bodyFunction" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "MakeMethod" []) [(.ref (.var (.name "bodyFunction"))), (.ref (.var (.name "homeObject")))]), (.return_ (.record "ClassStaticBlockDefinitionRecord" [("BodyFunction", (.ref (.var (.name "bodyFunction"))))]))])
}

def corpusFunc_623 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStaticBlock[0,0].Contains",
  params := [{ name := "this", ty := corpusType_277, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_624 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStringDisjunctionContents[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_279, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileClassSetString" [(.ref (.var (.name "rer")))]), (.let_ "s" (.ref (.var (.temp 0)))), (.expr (.yet "Return the CharSet containing the one string _s_."))])
}

def corpusFunc_625 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStringDisjunctionContents[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_280, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileClassSetString" [(.ref (.var (.name "rer")))]), (.let_ "s" (.ref (.var (.temp 0)))), (.expr (.yet "Let _A_ be the CharSet containing the one string _s_.")), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the union of CharSets _A_ and _B_."))])
}

def corpusFunc_626 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStringDisjunctionContents[1,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_280, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MayContainStrings" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MayContainStrings" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_627 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassStringDisjunction[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_281, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_628 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassString[0,0].CompileClassSetString",
  params := [{ name := "this", ty := corpusType_282, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_283,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_629 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassString[0,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_282, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_630 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassString[1,0].CompileClassSetString",
  params := [{ name := "this", ty := corpusType_284, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_283,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileClassSetString" [(.ref (.var (.name "rer")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_631 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassString[1,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_284, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MayContainStrings" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_632 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSubtraction[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_285, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the CharSet containing the CharSetElements of _A_ which are not also CharSetElements of _B_."))])
}

def corpusFunc_633 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSubtraction[0,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_285, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MayContainStrings" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_634 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSubtraction[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_286, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the CharSet containing the CharSetElements of _A_ which are not also CharSetElements of _B_."))])
}

def corpusFunc_635 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSubtraction[1,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_286, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MayContainStrings" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_636 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassTail[0,0].ClassDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_287, optional := false }, { name := "classBinding", ty := corpusType_288, optional := false }, { name := "className", ty := corpusType_72, optional := false }, { name := "sourceText", ty := corpusType_289, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "env")))]), (.let_ "classEnv" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "classBinding"))) .undef)) (.seq [(.call (.temp 1) (.ref (.field (.var (.name "classEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "classEnv"))), (.ref (.var (.name "classBinding"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value"))))]) (.seq []) false), (.let_ "outerPrivateEnvironment" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.call (.temp 2) (.clo "NewPrivateEnvironment" []) [(.ref (.var (.name "outerPrivateEnvironment")))]), (.let_ "classPrivateEnvironment" (.ref (.var (.temp 2)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "PrivateBoundIdentifiers" []), (.assign (.var (.temp 4)) (.ref (.var (.temp 5)))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.typeCheck (.ref (.var (.name "dn"))) corpusType_21) (.seq [(.assign (.var (.temp 6)) (.ref (.field (.var (.name "classPrivateEnvironment")) (.str "Names")))), (.assign (.var (.temp 7)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 8)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 8)))) (.binary .lt (.ref (.var (.temp 7))) (.sizeOf (.ref (.var (.temp 6)))))) (.seq [(.let_ "pn" (.ref (.field (.var (.temp 6)) (.ref (.var (.temp 7)))))), (.assign (.var (.temp 8)) (.binary .and (.typeCheck (.ref (.var (.name "pn"))) corpusType_290) (.binary .eq (.ref (.field (.var (.name "pn")) (.str "Description"))) (.ref (.var (.name "dn")))))), (.assign (.var (.temp 7)) (.binary .add (.ref (.var (.temp 7))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 8))) (.seq [(.assert (.yet "This is only possible for getter/setter pairs"))]) (.seq [(.let_ "name" (.record "PrivateName" [("Description", (.ref (.var (.name "dn"))))])), (.push (.ref (.var (.name "name"))) (.ref (.field (.var (.name "classPrivateEnvironment")) (.str "Names"))) false)]) false)]) (.seq []) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.seq [(.let_ "protoParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))), (.let_ "constructorParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))))]) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "classEnv")))), .nop, (.sdoCall (.temp 9) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 10) (.clo "Completion" []) [(.ref (.var (.temp 9)))]), (.let_ "superclassRef" (.ref (.var (.temp 10)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.assert (.typeCheck (.ref (.var (.name "superclassRef"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "superclassRef"))) corpusType_5) (.return_ (.ref (.var (.name "superclassRef")))) (.assign (.var (.name "superclassRef")) (.ref (.field (.var (.name "superclassRef")) (.str "Value")))) false), (.call (.temp 11) (.clo "GetValue" []) [(.ref (.var (.name "superclassRef")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.let_ "superclass" (.ref (.var (.temp 11)))), (.if_ (.binary .eq (.ref (.var (.name "superclass"))) .null) (.seq [(.let_ "protoParent" .null), (.let_ "constructorParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))))]) (.seq [(.call (.temp 12) (.clo "IsConstructor" []) [(.ref (.var (.name "superclass")))]), (.if_ (.binary .eq (.ref (.var (.temp 12))) (.bool false)) (.seq [(.call (.temp 13) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 14) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 13)))]), (.return_ (.ref (.var (.temp 14))))]) (.seq [(.call (.temp 15) (.clo "Get" []) [(.ref (.var (.name "superclass"))), (.str "prototype")]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))) false), (.let_ "protoParent" (.ref (.var (.temp 15)))), (.if_ (.binary .and (.unary .not (.typeCheck (.ref (.var (.name "protoParent"))) corpusType_0)) (.unary .not (.binary .eq (.ref (.var (.name "protoParent"))) .null))) (.seq [(.call (.temp 16) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 17) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 16)))]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false), (.let_ "constructorParent" (.ref (.var (.name "superclass"))))]) false)]) false)]) false), (.call (.temp 18) (.clo "OrdinaryObjectCreate" []) [(.ref (.var (.name "protoParent")))]), (.let_ "proto" (.ref (.var (.temp 18)))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 })))) (.seq [(.let_ "constructor" (.enum "empty"))]) (.seq [(.sdoCall (.temp 19) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ConstructorMethod" []), (.let_ "constructor" (.ref (.var (.temp 19))))]) false), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "classEnv")))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "classPrivateEnvironment")))), (.if_ (.binary .eq (.ref (.var (.name "constructor"))) (.enum "empty")) (.seq [(.let_ "defaultConstructor" (.clo "ClassTail[0,0].ClassDefinitionEvaluation:clo0" [])), (.call (.temp 20) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "defaultConstructor"))), (.math { num := 0, den := 1 }), (.ref (.var (.name "className"))), (.list [(.str "ConstructorKind"), (.str "SourceText"), (.str "PrivateMethods"), (.str "Fields")]), (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm"))), (.ref (.var (.name "constructorParent")))]), (.let_ "F" (.ref (.var (.temp 20))))]) (.seq [(.sdoCall (.temp 21) (.ref (.var (.name "constructor"))) "DefineMethod" [(.ref (.var (.name "proto"))), (.ref (.var (.name "constructorParent")))]), (.assert (.typeCheck (.ref (.var (.temp 21))) corpusType_6)), (.assign (.var (.temp 21)) (.ref (.field (.var (.temp 21)) (.str "Value")))), (.let_ "constructorInfo" (.ref (.var (.temp 21)))), (.let_ "F" (.ref (.field (.var (.name "constructorInfo")) (.str "Closure")))), (.call (.temp 22) (.clo "MakeClassConstructor" []) [(.ref (.var (.name "F")))]), (.call (.temp 23) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "className")))])]) false), (.assign (.field (.var (.name "F")) (.str "SourceText")) (.ref (.var (.name "sourceText")))), (.call (.temp 24) (.clo "MakeConstructor" []) [(.ref (.var (.name "F"))), (.bool false), (.ref (.var (.name "proto")))]), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.assign (.field (.var (.name "F")) (.str "ConstructorKind")) (.enum "derived"))]) (.seq []) false), (.call (.temp 25) (.clo "DefineMethodProperty" []) [(.ref (.var (.name "proto"))), (.str "constructor"), (.ref (.var (.name "F"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 25))) corpusType_6)), (.assign (.var (.temp 25)) (.ref (.field (.var (.temp 25)) (.str "Value")))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 })))) (.seq [(.let_ "elements" (.list []))]) (.seq [(.sdoCall (.temp 26) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NonConstructorElements" []), (.let_ "elements" (.ref (.var (.temp 26))))]) false), (.let_ "instancePrivateMethods" (.list [])), (.let_ "staticPrivateMethods" (.list [])), (.let_ "instanceFields" (.list [])), (.let_ "staticElements" (.list [])), (.assign (.var (.temp 28)) (.ref (.var (.name "elements")))), (.assign (.var (.temp 27)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 27))) (.sizeOf (.ref (.var (.temp 28))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 28)) (.ref (.var (.temp 27)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_291) (.seq [(.sdoCall (.temp 29) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 29))) (.bool false)) (.seq [(.sdoCall (.temp 30) (.ref (.var (.name "e"))) "ClassElementEvaluation" [(.ref (.var (.name "proto")))]), (.call (.temp 31) (.clo "Completion" []) [(.ref (.var (.temp 30)))]), (.let_ "element" (.ref (.var (.temp 31))))]) (.seq [(.sdoCall (.temp 32) (.ref (.var (.name "e"))) "ClassElementEvaluation" [(.ref (.var (.name "F")))]), (.call (.temp 33) (.clo "Completion" []) [(.ref (.var (.temp 32)))]), (.let_ "element" (.ref (.var (.temp 33))))]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "element"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "element")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.assert (.typeCheck (.ref (.var (.name "element"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_5) (.return_ (.ref (.var (.name "element")))) (.return_ (.ref (.var (.name "element")))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "element"))) corpusType_6)), (.assign (.var (.name "element")) (.ref (.field (.var (.name "element")) (.str "Value")))), (.assign (.var (.name "element")) (.ref (.var (.name "element")))), (.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_292) (.seq [(.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "method")) (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "accessor")))), (.sdoCall (.temp 34) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 34))) (.bool false)) (.seq [(.let_ "container" (.ref (.var (.name "instancePrivateMethods"))))]) (.seq [(.let_ "container" (.ref (.var (.name "staticPrivateMethods"))))]) false), (.assign (.var (.temp 35)) (.ref (.var (.name "container")))), (.assign (.var (.temp 36)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 37)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 37)))) (.binary .lt (.ref (.var (.temp 36))) (.sizeOf (.ref (.var (.temp 35)))))) (.seq [(.let_ "pe" (.ref (.field (.var (.temp 35)) (.ref (.var (.temp 36)))))), (.assign (.var (.temp 37)) (.binary .and (.typeCheck (.ref (.var (.name "pe"))) corpusType_292) (.binary .eq (.ref (.field (.var (.name "pe")) (.str "Key"))) (.ref (.field (.var (.name "element")) (.str "Key")))))), (.assign (.var (.temp 36)) (.binary .add (.ref (.var (.temp 36))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 37))) (.seq [(.assert (.binary .and (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "accessor")) (.binary .eq (.ref (.field (.var (.name "pe")) (.str "Kind"))) (.enum "accessor")))), (.if_ (.binary .eq (.ref (.field (.var (.name "element")) (.str "Get"))) .undef) (.seq [(.let_ "combined" (.record "PrivateElement" [("Key", (.ref (.field (.var (.name "element")) (.str "Key")))), ("Kind", (.enum "accessor")), ("Get", (.ref (.field (.var (.name "pe")) (.str "Get")))), ("Set", (.ref (.field (.var (.name "element")) (.str "Set"))))]))]) (.seq [(.let_ "combined" (.record "PrivateElement" [("Key", (.ref (.field (.var (.name "element")) (.str "Key")))), ("Kind", (.enum "accessor")), ("Get", (.ref (.field (.var (.name "element")) (.str "Get")))), ("Set", (.ref (.field (.var (.name "pe")) (.str "Set"))))]))]) false), (.assign (.var (.temp 38)) (.ref (.var (.name "container")))), (.assign (.var (.temp 39)) (.ref (.var (.name "pe")))), (.assign (.var (.temp 40)) (.ref (.var (.name "combined")))), (.assign (.var (.temp 41)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 41))) (.sizeOf (.ref (.var (.temp 38))))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.temp 38)) (.ref (.var (.temp 41))))) (.ref (.var (.temp 39)))) (.assign (.field (.var (.temp 38)) (.ref (.var (.temp 41)))) (.ref (.var (.temp 40)))) (.seq []) false), (.assign (.var (.temp 41)) (.binary .add (.ref (.var (.temp 41))) (.math { num := 1, den := 1 })))]))]) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "container"))) false)]) false)]) (.seq [(.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_293) (.seq [(.sdoCall (.temp 42) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 42))) (.bool false)) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "instanceFields"))) false)]) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "staticElements"))) false)]) false)]) (.seq [(.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_278) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "staticElements"))) false)]) (.seq []) false)]) false)]) false)]) (.seq []) false), (.assign (.var (.temp 27)) (.binary .add (.ref (.var (.temp 27))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "classBinding"))) .undef)) (.seq [(.call (.temp 43) (.ref (.field (.var (.name "classEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "classEnv"))), (.ref (.var (.name "classBinding"))), (.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 43))) corpusType_6)), (.assign (.var (.temp 43)) (.ref (.field (.var (.temp 43)) (.str "Value"))))]) (.seq []) false), (.assign (.field (.var (.name "F")) (.str "PrivateMethods")) (.ref (.var (.name "instancePrivateMethods")))), (.assign (.field (.var (.name "F")) (.str "Fields")) (.ref (.var (.name "instanceFields")))), (.assign (.var (.temp 45)) (.ref (.var (.name "staticPrivateMethods")))), (.assign (.var (.temp 44)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 44))) (.sizeOf (.ref (.var (.temp 45))))) (.seq [(.let_ "method" (.ref (.field (.var (.temp 45)) (.ref (.var (.temp 44)))))), (.if_ (.typeCheck (.ref (.var (.name "method"))) corpusType_292) (.seq [(.call (.temp 46) (.clo "PrivateMethodOrAccessorAdd" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "method")))]), (.assert (.typeCheck (.ref (.var (.temp 46))) corpusType_6)), (.assign (.var (.temp 46)) (.ref (.field (.var (.temp 46)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 44)) (.binary .add (.ref (.var (.temp 44))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 48)) (.ref (.var (.name "staticElements")))), (.assign (.var (.temp 47)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 47))) (.sizeOf (.ref (.var (.temp 48))))) (.seq [(.let_ "elementRecord" (.ref (.field (.var (.temp 48)) (.ref (.var (.temp 47)))))), (.if_ (.typeCheck (.ref (.var (.name "elementRecord"))) corpusType_293) (.seq [(.call (.temp 49) (.clo "DefineField" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "elementRecord")))]), (.call (.temp 50) (.clo "Completion" []) [(.ref (.var (.temp 49)))]), (.let_ "result" (.ref (.var (.temp 50))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "elementRecord"))) corpusType_278)), (.call (.temp 51) (.clo "Call" []) [(.ref (.field (.var (.name "elementRecord")) (.str "BodyFunction"))), (.ref (.var (.name "F")))]), (.call (.temp 52) (.clo "Completion" []) [(.ref (.var (.temp 51)))]), (.let_ "result" (.ref (.var (.temp 52))))]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)]) (.seq []) false), (.assign (.var (.temp 47)) (.binary .add (.ref (.var (.temp 47))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.if_ (.typeCheck (.ref (.var (.name "F"))) corpusType_4) (.return_ (.ref (.var (.name "F")))) (.seq []) false), (.call (.temp 53) (.clo "NormalCompletion" []) [(.ref (.var (.name "F")))]), (.return_ (.ref (.var (.temp 53))))])
}

def corpusFunc_637 : Func :=
{
  main := false,
  kind := .clo,
  name := "ClassTail[0,0].ClassDefinitionEvaluation:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "args" (.ref (.var (.name "ArgumentsList")))), (.if_ (.binary .eq (.ref (.var (.name "NewTarget"))) .undef) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "F" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Function")))), (.if_ (.binary .eq (.ref (.field (.var (.name "F")) (.str "ConstructorKind"))) (.enum "derived")) (.seq [.nop, (.call (.temp 2) (.ref (.field (.var (.name "F")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "func" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "IsConstructor" []) [(.ref (.var (.name "func")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool false)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "Construct" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "args"))), (.ref (.var (.name "NewTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 6))))]) (.seq [.nop, (.call (.temp 7) (.clo "OrdinaryCreateFromConstructor" []) [(.ref (.var (.name "NewTarget"))), (.str "%Object.prototype%")]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 7))))]) false), (.call (.temp 8) (.clo "InitializeInstanceElements" []) [(.ref (.var (.name "result"))), (.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_4) (.return_ (.ref (.var (.temp 9)))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_638 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassTail[0,1].ClassDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_287, optional := false }, { name := "classBinding", ty := corpusType_288, optional := false }, { name := "className", ty := corpusType_72, optional := false }, { name := "sourceText", ty := corpusType_289, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "env")))]), (.let_ "classEnv" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "classBinding"))) .undef)) (.seq [(.call (.temp 1) (.ref (.field (.var (.name "classEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "classEnv"))), (.ref (.var (.name "classBinding"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value"))))]) (.seq []) false), (.let_ "outerPrivateEnvironment" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.call (.temp 2) (.clo "NewPrivateEnvironment" []) [(.ref (.var (.name "outerPrivateEnvironment")))]), (.let_ "classPrivateEnvironment" (.ref (.var (.temp 2)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "PrivateBoundIdentifiers" []), (.assign (.var (.temp 4)) (.ref (.var (.temp 5)))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.typeCheck (.ref (.var (.name "dn"))) corpusType_21) (.seq [(.assign (.var (.temp 6)) (.ref (.field (.var (.name "classPrivateEnvironment")) (.str "Names")))), (.assign (.var (.temp 7)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 8)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 8)))) (.binary .lt (.ref (.var (.temp 7))) (.sizeOf (.ref (.var (.temp 6)))))) (.seq [(.let_ "pn" (.ref (.field (.var (.temp 6)) (.ref (.var (.temp 7)))))), (.assign (.var (.temp 8)) (.binary .and (.typeCheck (.ref (.var (.name "pn"))) corpusType_290) (.binary .eq (.ref (.field (.var (.name "pn")) (.str "Description"))) (.ref (.var (.name "dn")))))), (.assign (.var (.temp 7)) (.binary .add (.ref (.var (.temp 7))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 8))) (.seq [(.assert (.yet "This is only possible for getter/setter pairs"))]) (.seq [(.let_ "name" (.record "PrivateName" [("Description", (.ref (.var (.name "dn"))))])), (.push (.ref (.var (.name "name"))) (.ref (.field (.var (.name "classPrivateEnvironment")) (.str "Names"))) false)]) false)]) (.seq []) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.seq [(.let_ "protoParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))), (.let_ "constructorParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))))]) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "classEnv")))), .nop, (.sdoCall (.temp 9) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 10) (.clo "Completion" []) [(.ref (.var (.temp 9)))]), (.let_ "superclassRef" (.ref (.var (.temp 10)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.assert (.typeCheck (.ref (.var (.name "superclassRef"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "superclassRef"))) corpusType_5) (.return_ (.ref (.var (.name "superclassRef")))) (.assign (.var (.name "superclassRef")) (.ref (.field (.var (.name "superclassRef")) (.str "Value")))) false), (.call (.temp 11) (.clo "GetValue" []) [(.ref (.var (.name "superclassRef")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.let_ "superclass" (.ref (.var (.temp 11)))), (.if_ (.binary .eq (.ref (.var (.name "superclass"))) .null) (.seq [(.let_ "protoParent" .null), (.let_ "constructorParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))))]) (.seq [(.call (.temp 12) (.clo "IsConstructor" []) [(.ref (.var (.name "superclass")))]), (.if_ (.binary .eq (.ref (.var (.temp 12))) (.bool false)) (.seq [(.call (.temp 13) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 14) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 13)))]), (.return_ (.ref (.var (.temp 14))))]) (.seq [(.call (.temp 15) (.clo "Get" []) [(.ref (.var (.name "superclass"))), (.str "prototype")]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))) false), (.let_ "protoParent" (.ref (.var (.temp 15)))), (.if_ (.binary .and (.unary .not (.typeCheck (.ref (.var (.name "protoParent"))) corpusType_0)) (.unary .not (.binary .eq (.ref (.var (.name "protoParent"))) .null))) (.seq [(.call (.temp 16) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 17) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 16)))]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false), (.let_ "constructorParent" (.ref (.var (.name "superclass"))))]) false)]) false)]) false), (.call (.temp 18) (.clo "OrdinaryObjectCreate" []) [(.ref (.var (.name "protoParent")))]), (.let_ "proto" (.ref (.var (.temp 18)))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 })))) (.seq [(.let_ "constructor" (.enum "empty"))]) (.seq [(.sdoCall (.temp 19) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ConstructorMethod" []), (.let_ "constructor" (.ref (.var (.temp 19))))]) false), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "classEnv")))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "classPrivateEnvironment")))), (.if_ (.binary .eq (.ref (.var (.name "constructor"))) (.enum "empty")) (.seq [(.let_ "defaultConstructor" (.clo "ClassTail[0,1].ClassDefinitionEvaluation:clo0" [])), (.call (.temp 20) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "defaultConstructor"))), (.math { num := 0, den := 1 }), (.ref (.var (.name "className"))), (.list [(.str "ConstructorKind"), (.str "SourceText"), (.str "PrivateMethods"), (.str "Fields")]), (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm"))), (.ref (.var (.name "constructorParent")))]), (.let_ "F" (.ref (.var (.temp 20))))]) (.seq [(.sdoCall (.temp 21) (.ref (.var (.name "constructor"))) "DefineMethod" [(.ref (.var (.name "proto"))), (.ref (.var (.name "constructorParent")))]), (.assert (.typeCheck (.ref (.var (.temp 21))) corpusType_6)), (.assign (.var (.temp 21)) (.ref (.field (.var (.temp 21)) (.str "Value")))), (.let_ "constructorInfo" (.ref (.var (.temp 21)))), (.let_ "F" (.ref (.field (.var (.name "constructorInfo")) (.str "Closure")))), (.call (.temp 22) (.clo "MakeClassConstructor" []) [(.ref (.var (.name "F")))]), (.call (.temp 23) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "className")))])]) false), (.assign (.field (.var (.name "F")) (.str "SourceText")) (.ref (.var (.name "sourceText")))), (.call (.temp 24) (.clo "MakeConstructor" []) [(.ref (.var (.name "F"))), (.bool false), (.ref (.var (.name "proto")))]), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.assign (.field (.var (.name "F")) (.str "ConstructorKind")) (.enum "derived"))]) (.seq []) false), (.call (.temp 25) (.clo "DefineMethodProperty" []) [(.ref (.var (.name "proto"))), (.str "constructor"), (.ref (.var (.name "F"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 25))) corpusType_6)), (.assign (.var (.temp 25)) (.ref (.field (.var (.temp 25)) (.str "Value")))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 })))) (.seq [(.let_ "elements" (.list []))]) (.seq [(.sdoCall (.temp 26) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NonConstructorElements" []), (.let_ "elements" (.ref (.var (.temp 26))))]) false), (.let_ "instancePrivateMethods" (.list [])), (.let_ "staticPrivateMethods" (.list [])), (.let_ "instanceFields" (.list [])), (.let_ "staticElements" (.list [])), (.assign (.var (.temp 28)) (.ref (.var (.name "elements")))), (.assign (.var (.temp 27)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 27))) (.sizeOf (.ref (.var (.temp 28))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 28)) (.ref (.var (.temp 27)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_291) (.seq [(.sdoCall (.temp 29) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 29))) (.bool false)) (.seq [(.sdoCall (.temp 30) (.ref (.var (.name "e"))) "ClassElementEvaluation" [(.ref (.var (.name "proto")))]), (.call (.temp 31) (.clo "Completion" []) [(.ref (.var (.temp 30)))]), (.let_ "element" (.ref (.var (.temp 31))))]) (.seq [(.sdoCall (.temp 32) (.ref (.var (.name "e"))) "ClassElementEvaluation" [(.ref (.var (.name "F")))]), (.call (.temp 33) (.clo "Completion" []) [(.ref (.var (.temp 32)))]), (.let_ "element" (.ref (.var (.temp 33))))]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "element"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "element")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.assert (.typeCheck (.ref (.var (.name "element"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_5) (.return_ (.ref (.var (.name "element")))) (.return_ (.ref (.var (.name "element")))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "element"))) corpusType_6)), (.assign (.var (.name "element")) (.ref (.field (.var (.name "element")) (.str "Value")))), (.assign (.var (.name "element")) (.ref (.var (.name "element")))), (.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_292) (.seq [(.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "method")) (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "accessor")))), (.sdoCall (.temp 34) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 34))) (.bool false)) (.seq [(.let_ "container" (.ref (.var (.name "instancePrivateMethods"))))]) (.seq [(.let_ "container" (.ref (.var (.name "staticPrivateMethods"))))]) false), (.assign (.var (.temp 35)) (.ref (.var (.name "container")))), (.assign (.var (.temp 36)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 37)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 37)))) (.binary .lt (.ref (.var (.temp 36))) (.sizeOf (.ref (.var (.temp 35)))))) (.seq [(.let_ "pe" (.ref (.field (.var (.temp 35)) (.ref (.var (.temp 36)))))), (.assign (.var (.temp 37)) (.binary .and (.typeCheck (.ref (.var (.name "pe"))) corpusType_292) (.binary .eq (.ref (.field (.var (.name "pe")) (.str "Key"))) (.ref (.field (.var (.name "element")) (.str "Key")))))), (.assign (.var (.temp 36)) (.binary .add (.ref (.var (.temp 36))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 37))) (.seq [(.assert (.binary .and (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "accessor")) (.binary .eq (.ref (.field (.var (.name "pe")) (.str "Kind"))) (.enum "accessor")))), (.if_ (.binary .eq (.ref (.field (.var (.name "element")) (.str "Get"))) .undef) (.seq [(.let_ "combined" (.record "PrivateElement" [("Key", (.ref (.field (.var (.name "element")) (.str "Key")))), ("Kind", (.enum "accessor")), ("Get", (.ref (.field (.var (.name "pe")) (.str "Get")))), ("Set", (.ref (.field (.var (.name "element")) (.str "Set"))))]))]) (.seq [(.let_ "combined" (.record "PrivateElement" [("Key", (.ref (.field (.var (.name "element")) (.str "Key")))), ("Kind", (.enum "accessor")), ("Get", (.ref (.field (.var (.name "element")) (.str "Get")))), ("Set", (.ref (.field (.var (.name "pe")) (.str "Set"))))]))]) false), (.assign (.var (.temp 38)) (.ref (.var (.name "container")))), (.assign (.var (.temp 39)) (.ref (.var (.name "pe")))), (.assign (.var (.temp 40)) (.ref (.var (.name "combined")))), (.assign (.var (.temp 41)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 41))) (.sizeOf (.ref (.var (.temp 38))))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.temp 38)) (.ref (.var (.temp 41))))) (.ref (.var (.temp 39)))) (.assign (.field (.var (.temp 38)) (.ref (.var (.temp 41)))) (.ref (.var (.temp 40)))) (.seq []) false), (.assign (.var (.temp 41)) (.binary .add (.ref (.var (.temp 41))) (.math { num := 1, den := 1 })))]))]) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "container"))) false)]) false)]) (.seq [(.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_293) (.seq [(.sdoCall (.temp 42) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 42))) (.bool false)) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "instanceFields"))) false)]) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "staticElements"))) false)]) false)]) (.seq [(.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_278) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "staticElements"))) false)]) (.seq []) false)]) false)]) false)]) (.seq []) false), (.assign (.var (.temp 27)) (.binary .add (.ref (.var (.temp 27))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "classBinding"))) .undef)) (.seq [(.call (.temp 43) (.ref (.field (.var (.name "classEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "classEnv"))), (.ref (.var (.name "classBinding"))), (.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 43))) corpusType_6)), (.assign (.var (.temp 43)) (.ref (.field (.var (.temp 43)) (.str "Value"))))]) (.seq []) false), (.assign (.field (.var (.name "F")) (.str "PrivateMethods")) (.ref (.var (.name "instancePrivateMethods")))), (.assign (.field (.var (.name "F")) (.str "Fields")) (.ref (.var (.name "instanceFields")))), (.assign (.var (.temp 45)) (.ref (.var (.name "staticPrivateMethods")))), (.assign (.var (.temp 44)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 44))) (.sizeOf (.ref (.var (.temp 45))))) (.seq [(.let_ "method" (.ref (.field (.var (.temp 45)) (.ref (.var (.temp 44)))))), (.if_ (.typeCheck (.ref (.var (.name "method"))) corpusType_292) (.seq [(.call (.temp 46) (.clo "PrivateMethodOrAccessorAdd" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "method")))]), (.assert (.typeCheck (.ref (.var (.temp 46))) corpusType_6)), (.assign (.var (.temp 46)) (.ref (.field (.var (.temp 46)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 44)) (.binary .add (.ref (.var (.temp 44))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 48)) (.ref (.var (.name "staticElements")))), (.assign (.var (.temp 47)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 47))) (.sizeOf (.ref (.var (.temp 48))))) (.seq [(.let_ "elementRecord" (.ref (.field (.var (.temp 48)) (.ref (.var (.temp 47)))))), (.if_ (.typeCheck (.ref (.var (.name "elementRecord"))) corpusType_293) (.seq [(.call (.temp 49) (.clo "DefineField" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "elementRecord")))]), (.call (.temp 50) (.clo "Completion" []) [(.ref (.var (.temp 49)))]), (.let_ "result" (.ref (.var (.temp 50))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "elementRecord"))) corpusType_278)), (.call (.temp 51) (.clo "Call" []) [(.ref (.field (.var (.name "elementRecord")) (.str "BodyFunction"))), (.ref (.var (.name "F")))]), (.call (.temp 52) (.clo "Completion" []) [(.ref (.var (.temp 51)))]), (.let_ "result" (.ref (.var (.temp 52))))]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)]) (.seq []) false), (.assign (.var (.temp 47)) (.binary .add (.ref (.var (.temp 47))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.if_ (.typeCheck (.ref (.var (.name "F"))) corpusType_4) (.return_ (.ref (.var (.name "F")))) (.seq []) false), (.call (.temp 53) (.clo "NormalCompletion" []) [(.ref (.var (.name "F")))]), (.return_ (.ref (.var (.temp 53))))])
}

def corpusFunc_639 : Func :=
{
  main := false,
  kind := .clo,
  name := "ClassTail[0,1].ClassDefinitionEvaluation:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "args" (.ref (.var (.name "ArgumentsList")))), (.if_ (.binary .eq (.ref (.var (.name "NewTarget"))) .undef) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "F" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Function")))), (.if_ (.binary .eq (.ref (.field (.var (.name "F")) (.str "ConstructorKind"))) (.enum "derived")) (.seq [.nop, (.call (.temp 2) (.ref (.field (.var (.name "F")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "func" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "IsConstructor" []) [(.ref (.var (.name "func")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool false)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "Construct" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "args"))), (.ref (.var (.name "NewTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 6))))]) (.seq [.nop, (.call (.temp 7) (.clo "OrdinaryCreateFromConstructor" []) [(.ref (.var (.name "NewTarget"))), (.str "%Object.prototype%")]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 7))))]) false), (.call (.temp 8) (.clo "InitializeInstanceElements" []) [(.ref (.var (.name "result"))), (.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_4) (.return_ (.ref (.var (.temp 9)))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_640 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassTail[0,1].Contains",
  params := [{ name := "this", ty := corpusType_287, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "symbol"))) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "symbol"))) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Contains" [(.ref (.var (.name "symbol")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_641 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassTail[0,2].ClassDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_287, optional := false }, { name := "classBinding", ty := corpusType_288, optional := false }, { name := "className", ty := corpusType_72, optional := false }, { name := "sourceText", ty := corpusType_289, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "env")))]), (.let_ "classEnv" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "classBinding"))) .undef)) (.seq [(.call (.temp 1) (.ref (.field (.var (.name "classEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "classEnv"))), (.ref (.var (.name "classBinding"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value"))))]) (.seq []) false), (.let_ "outerPrivateEnvironment" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.call (.temp 2) (.clo "NewPrivateEnvironment" []) [(.ref (.var (.name "outerPrivateEnvironment")))]), (.let_ "classPrivateEnvironment" (.ref (.var (.temp 2)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "PrivateBoundIdentifiers" []), (.assign (.var (.temp 4)) (.ref (.var (.temp 5)))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.typeCheck (.ref (.var (.name "dn"))) corpusType_21) (.seq [(.assign (.var (.temp 6)) (.ref (.field (.var (.name "classPrivateEnvironment")) (.str "Names")))), (.assign (.var (.temp 7)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 8)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 8)))) (.binary .lt (.ref (.var (.temp 7))) (.sizeOf (.ref (.var (.temp 6)))))) (.seq [(.let_ "pn" (.ref (.field (.var (.temp 6)) (.ref (.var (.temp 7)))))), (.assign (.var (.temp 8)) (.binary .and (.typeCheck (.ref (.var (.name "pn"))) corpusType_290) (.binary .eq (.ref (.field (.var (.name "pn")) (.str "Description"))) (.ref (.var (.name "dn")))))), (.assign (.var (.temp 7)) (.binary .add (.ref (.var (.temp 7))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 8))) (.seq [(.assert (.yet "This is only possible for getter/setter pairs"))]) (.seq [(.let_ "name" (.record "PrivateName" [("Description", (.ref (.var (.name "dn"))))])), (.push (.ref (.var (.name "name"))) (.ref (.field (.var (.name "classPrivateEnvironment")) (.str "Names"))) false)]) false)]) (.seq []) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.seq [(.let_ "protoParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))), (.let_ "constructorParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))))]) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "classEnv")))), .nop, (.sdoCall (.temp 9) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 10) (.clo "Completion" []) [(.ref (.var (.temp 9)))]), (.let_ "superclassRef" (.ref (.var (.temp 10)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.assert (.typeCheck (.ref (.var (.name "superclassRef"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "superclassRef"))) corpusType_5) (.return_ (.ref (.var (.name "superclassRef")))) (.assign (.var (.name "superclassRef")) (.ref (.field (.var (.name "superclassRef")) (.str "Value")))) false), (.call (.temp 11) (.clo "GetValue" []) [(.ref (.var (.name "superclassRef")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.let_ "superclass" (.ref (.var (.temp 11)))), (.if_ (.binary .eq (.ref (.var (.name "superclass"))) .null) (.seq [(.let_ "protoParent" .null), (.let_ "constructorParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))))]) (.seq [(.call (.temp 12) (.clo "IsConstructor" []) [(.ref (.var (.name "superclass")))]), (.if_ (.binary .eq (.ref (.var (.temp 12))) (.bool false)) (.seq [(.call (.temp 13) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 14) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 13)))]), (.return_ (.ref (.var (.temp 14))))]) (.seq [(.call (.temp 15) (.clo "Get" []) [(.ref (.var (.name "superclass"))), (.str "prototype")]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))) false), (.let_ "protoParent" (.ref (.var (.temp 15)))), (.if_ (.binary .and (.unary .not (.typeCheck (.ref (.var (.name "protoParent"))) corpusType_0)) (.unary .not (.binary .eq (.ref (.var (.name "protoParent"))) .null))) (.seq [(.call (.temp 16) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 17) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 16)))]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false), (.let_ "constructorParent" (.ref (.var (.name "superclass"))))]) false)]) false)]) false), (.call (.temp 18) (.clo "OrdinaryObjectCreate" []) [(.ref (.var (.name "protoParent")))]), (.let_ "proto" (.ref (.var (.temp 18)))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 })))) (.seq [(.let_ "constructor" (.enum "empty"))]) (.seq [(.sdoCall (.temp 19) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ConstructorMethod" []), (.let_ "constructor" (.ref (.var (.temp 19))))]) false), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "classEnv")))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "classPrivateEnvironment")))), (.if_ (.binary .eq (.ref (.var (.name "constructor"))) (.enum "empty")) (.seq [(.let_ "defaultConstructor" (.clo "ClassTail[0,2].ClassDefinitionEvaluation:clo0" [])), (.call (.temp 20) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "defaultConstructor"))), (.math { num := 0, den := 1 }), (.ref (.var (.name "className"))), (.list [(.str "ConstructorKind"), (.str "SourceText"), (.str "PrivateMethods"), (.str "Fields")]), (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm"))), (.ref (.var (.name "constructorParent")))]), (.let_ "F" (.ref (.var (.temp 20))))]) (.seq [(.sdoCall (.temp 21) (.ref (.var (.name "constructor"))) "DefineMethod" [(.ref (.var (.name "proto"))), (.ref (.var (.name "constructorParent")))]), (.assert (.typeCheck (.ref (.var (.temp 21))) corpusType_6)), (.assign (.var (.temp 21)) (.ref (.field (.var (.temp 21)) (.str "Value")))), (.let_ "constructorInfo" (.ref (.var (.temp 21)))), (.let_ "F" (.ref (.field (.var (.name "constructorInfo")) (.str "Closure")))), (.call (.temp 22) (.clo "MakeClassConstructor" []) [(.ref (.var (.name "F")))]), (.call (.temp 23) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "className")))])]) false), (.assign (.field (.var (.name "F")) (.str "SourceText")) (.ref (.var (.name "sourceText")))), (.call (.temp 24) (.clo "MakeConstructor" []) [(.ref (.var (.name "F"))), (.bool false), (.ref (.var (.name "proto")))]), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.assign (.field (.var (.name "F")) (.str "ConstructorKind")) (.enum "derived"))]) (.seq []) false), (.call (.temp 25) (.clo "DefineMethodProperty" []) [(.ref (.var (.name "proto"))), (.str "constructor"), (.ref (.var (.name "F"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 25))) corpusType_6)), (.assign (.var (.temp 25)) (.ref (.field (.var (.temp 25)) (.str "Value")))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 })))) (.seq [(.let_ "elements" (.list []))]) (.seq [(.sdoCall (.temp 26) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NonConstructorElements" []), (.let_ "elements" (.ref (.var (.temp 26))))]) false), (.let_ "instancePrivateMethods" (.list [])), (.let_ "staticPrivateMethods" (.list [])), (.let_ "instanceFields" (.list [])), (.let_ "staticElements" (.list [])), (.assign (.var (.temp 28)) (.ref (.var (.name "elements")))), (.assign (.var (.temp 27)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 27))) (.sizeOf (.ref (.var (.temp 28))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 28)) (.ref (.var (.temp 27)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_291) (.seq [(.sdoCall (.temp 29) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 29))) (.bool false)) (.seq [(.sdoCall (.temp 30) (.ref (.var (.name "e"))) "ClassElementEvaluation" [(.ref (.var (.name "proto")))]), (.call (.temp 31) (.clo "Completion" []) [(.ref (.var (.temp 30)))]), (.let_ "element" (.ref (.var (.temp 31))))]) (.seq [(.sdoCall (.temp 32) (.ref (.var (.name "e"))) "ClassElementEvaluation" [(.ref (.var (.name "F")))]), (.call (.temp 33) (.clo "Completion" []) [(.ref (.var (.temp 32)))]), (.let_ "element" (.ref (.var (.temp 33))))]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "element"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "element")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.assert (.typeCheck (.ref (.var (.name "element"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_5) (.return_ (.ref (.var (.name "element")))) (.return_ (.ref (.var (.name "element")))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "element"))) corpusType_6)), (.assign (.var (.name "element")) (.ref (.field (.var (.name "element")) (.str "Value")))), (.assign (.var (.name "element")) (.ref (.var (.name "element")))), (.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_292) (.seq [(.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "method")) (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "accessor")))), (.sdoCall (.temp 34) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 34))) (.bool false)) (.seq [(.let_ "container" (.ref (.var (.name "instancePrivateMethods"))))]) (.seq [(.let_ "container" (.ref (.var (.name "staticPrivateMethods"))))]) false), (.assign (.var (.temp 35)) (.ref (.var (.name "container")))), (.assign (.var (.temp 36)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 37)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 37)))) (.binary .lt (.ref (.var (.temp 36))) (.sizeOf (.ref (.var (.temp 35)))))) (.seq [(.let_ "pe" (.ref (.field (.var (.temp 35)) (.ref (.var (.temp 36)))))), (.assign (.var (.temp 37)) (.binary .and (.typeCheck (.ref (.var (.name "pe"))) corpusType_292) (.binary .eq (.ref (.field (.var (.name "pe")) (.str "Key"))) (.ref (.field (.var (.name "element")) (.str "Key")))))), (.assign (.var (.temp 36)) (.binary .add (.ref (.var (.temp 36))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 37))) (.seq [(.assert (.binary .and (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "accessor")) (.binary .eq (.ref (.field (.var (.name "pe")) (.str "Kind"))) (.enum "accessor")))), (.if_ (.binary .eq (.ref (.field (.var (.name "element")) (.str "Get"))) .undef) (.seq [(.let_ "combined" (.record "PrivateElement" [("Key", (.ref (.field (.var (.name "element")) (.str "Key")))), ("Kind", (.enum "accessor")), ("Get", (.ref (.field (.var (.name "pe")) (.str "Get")))), ("Set", (.ref (.field (.var (.name "element")) (.str "Set"))))]))]) (.seq [(.let_ "combined" (.record "PrivateElement" [("Key", (.ref (.field (.var (.name "element")) (.str "Key")))), ("Kind", (.enum "accessor")), ("Get", (.ref (.field (.var (.name "element")) (.str "Get")))), ("Set", (.ref (.field (.var (.name "pe")) (.str "Set"))))]))]) false), (.assign (.var (.temp 38)) (.ref (.var (.name "container")))), (.assign (.var (.temp 39)) (.ref (.var (.name "pe")))), (.assign (.var (.temp 40)) (.ref (.var (.name "combined")))), (.assign (.var (.temp 41)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 41))) (.sizeOf (.ref (.var (.temp 38))))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.temp 38)) (.ref (.var (.temp 41))))) (.ref (.var (.temp 39)))) (.assign (.field (.var (.temp 38)) (.ref (.var (.temp 41)))) (.ref (.var (.temp 40)))) (.seq []) false), (.assign (.var (.temp 41)) (.binary .add (.ref (.var (.temp 41))) (.math { num := 1, den := 1 })))]))]) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "container"))) false)]) false)]) (.seq [(.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_293) (.seq [(.sdoCall (.temp 42) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 42))) (.bool false)) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "instanceFields"))) false)]) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "staticElements"))) false)]) false)]) (.seq [(.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_278) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "staticElements"))) false)]) (.seq []) false)]) false)]) false)]) (.seq []) false), (.assign (.var (.temp 27)) (.binary .add (.ref (.var (.temp 27))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "classBinding"))) .undef)) (.seq [(.call (.temp 43) (.ref (.field (.var (.name "classEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "classEnv"))), (.ref (.var (.name "classBinding"))), (.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 43))) corpusType_6)), (.assign (.var (.temp 43)) (.ref (.field (.var (.temp 43)) (.str "Value"))))]) (.seq []) false), (.assign (.field (.var (.name "F")) (.str "PrivateMethods")) (.ref (.var (.name "instancePrivateMethods")))), (.assign (.field (.var (.name "F")) (.str "Fields")) (.ref (.var (.name "instanceFields")))), (.assign (.var (.temp 45)) (.ref (.var (.name "staticPrivateMethods")))), (.assign (.var (.temp 44)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 44))) (.sizeOf (.ref (.var (.temp 45))))) (.seq [(.let_ "method" (.ref (.field (.var (.temp 45)) (.ref (.var (.temp 44)))))), (.if_ (.typeCheck (.ref (.var (.name "method"))) corpusType_292) (.seq [(.call (.temp 46) (.clo "PrivateMethodOrAccessorAdd" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "method")))]), (.assert (.typeCheck (.ref (.var (.temp 46))) corpusType_6)), (.assign (.var (.temp 46)) (.ref (.field (.var (.temp 46)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 44)) (.binary .add (.ref (.var (.temp 44))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 48)) (.ref (.var (.name "staticElements")))), (.assign (.var (.temp 47)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 47))) (.sizeOf (.ref (.var (.temp 48))))) (.seq [(.let_ "elementRecord" (.ref (.field (.var (.temp 48)) (.ref (.var (.temp 47)))))), (.if_ (.typeCheck (.ref (.var (.name "elementRecord"))) corpusType_293) (.seq [(.call (.temp 49) (.clo "DefineField" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "elementRecord")))]), (.call (.temp 50) (.clo "Completion" []) [(.ref (.var (.temp 49)))]), (.let_ "result" (.ref (.var (.temp 50))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "elementRecord"))) corpusType_278)), (.call (.temp 51) (.clo "Call" []) [(.ref (.field (.var (.name "elementRecord")) (.str "BodyFunction"))), (.ref (.var (.name "F")))]), (.call (.temp 52) (.clo "Completion" []) [(.ref (.var (.temp 51)))]), (.let_ "result" (.ref (.var (.temp 52))))]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)]) (.seq []) false), (.assign (.var (.temp 47)) (.binary .add (.ref (.var (.temp 47))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.if_ (.typeCheck (.ref (.var (.name "F"))) corpusType_4) (.return_ (.ref (.var (.name "F")))) (.seq []) false), (.call (.temp 53) (.clo "NormalCompletion" []) [(.ref (.var (.name "F")))]), (.return_ (.ref (.var (.temp 53))))])
}

def corpusFunc_642 : Func :=
{
  main := false,
  kind := .clo,
  name := "ClassTail[0,2].ClassDefinitionEvaluation:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "args" (.ref (.var (.name "ArgumentsList")))), (.if_ (.binary .eq (.ref (.var (.name "NewTarget"))) .undef) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "F" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Function")))), (.if_ (.binary .eq (.ref (.field (.var (.name "F")) (.str "ConstructorKind"))) (.enum "derived")) (.seq [.nop, (.call (.temp 2) (.ref (.field (.var (.name "F")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "func" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "IsConstructor" []) [(.ref (.var (.name "func")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool false)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "Construct" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "args"))), (.ref (.var (.name "NewTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 6))))]) (.seq [.nop, (.call (.temp 7) (.clo "OrdinaryCreateFromConstructor" []) [(.ref (.var (.name "NewTarget"))), (.str "%Object.prototype%")]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 7))))]) false), (.call (.temp 8) (.clo "InitializeInstanceElements" []) [(.ref (.var (.name "result"))), (.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_4) (.return_ (.ref (.var (.temp 9)))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_643 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassTail[0,3].ClassDefinitionEvaluation",
  params := [{ name := "this", ty := corpusType_287, optional := false }, { name := "classBinding", ty := corpusType_288, optional := false }, { name := "className", ty := corpusType_72, optional := false }, { name := "sourceText", ty := corpusType_289, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 0) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "env")))]), (.let_ "classEnv" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "classBinding"))) .undef)) (.seq [(.call (.temp 1) (.ref (.field (.var (.name "classEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "classEnv"))), (.ref (.var (.name "classBinding"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value"))))]) (.seq []) false), (.let_ "outerPrivateEnvironment" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.call (.temp 2) (.clo "NewPrivateEnvironment" []) [(.ref (.var (.name "outerPrivateEnvironment")))]), (.let_ "classPrivateEnvironment" (.ref (.var (.temp 2)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "PrivateBoundIdentifiers" []), (.assign (.var (.temp 4)) (.ref (.var (.temp 5)))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.typeCheck (.ref (.var (.name "dn"))) corpusType_21) (.seq [(.assign (.var (.temp 6)) (.ref (.field (.var (.name "classPrivateEnvironment")) (.str "Names")))), (.assign (.var (.temp 7)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 8)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 8)))) (.binary .lt (.ref (.var (.temp 7))) (.sizeOf (.ref (.var (.temp 6)))))) (.seq [(.let_ "pn" (.ref (.field (.var (.temp 6)) (.ref (.var (.temp 7)))))), (.assign (.var (.temp 8)) (.binary .and (.typeCheck (.ref (.var (.name "pn"))) corpusType_290) (.binary .eq (.ref (.field (.var (.name "pn")) (.str "Description"))) (.ref (.var (.name "dn")))))), (.assign (.var (.temp 7)) (.binary .add (.ref (.var (.temp 7))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 8))) (.seq [(.assert (.yet "This is only possible for getter/setter pairs"))]) (.seq [(.let_ "name" (.record "PrivateName" [("Description", (.ref (.var (.name "dn"))))])), (.push (.ref (.var (.name "name"))) (.ref (.field (.var (.name "classPrivateEnvironment")) (.str "Names"))) false)]) false)]) (.seq []) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.seq [(.let_ "protoParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))), (.let_ "constructorParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))))]) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "classEnv")))), .nop, (.sdoCall (.temp 9) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.call (.temp 10) (.clo "Completion" []) [(.ref (.var (.temp 9)))]), (.let_ "superclassRef" (.ref (.var (.temp 10)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.assert (.typeCheck (.ref (.var (.name "superclassRef"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "superclassRef"))) corpusType_5) (.return_ (.ref (.var (.name "superclassRef")))) (.assign (.var (.name "superclassRef")) (.ref (.field (.var (.name "superclassRef")) (.str "Value")))) false), (.call (.temp 11) (.clo "GetValue" []) [(.ref (.var (.name "superclassRef")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.let_ "superclass" (.ref (.var (.temp 11)))), (.if_ (.binary .eq (.ref (.var (.name "superclass"))) .null) (.seq [(.let_ "protoParent" .null), (.let_ "constructorParent" (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Function.prototype%"))))]) (.seq [(.call (.temp 12) (.clo "IsConstructor" []) [(.ref (.var (.name "superclass")))]), (.if_ (.binary .eq (.ref (.var (.temp 12))) (.bool false)) (.seq [(.call (.temp 13) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 14) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 13)))]), (.return_ (.ref (.var (.temp 14))))]) (.seq [(.call (.temp 15) (.clo "Get" []) [(.ref (.var (.name "superclass"))), (.str "prototype")]), (.assert (.typeCheck (.ref (.var (.temp 15))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 15))) corpusType_5) (.return_ (.ref (.var (.temp 15)))) (.assign (.var (.temp 15)) (.ref (.field (.var (.temp 15)) (.str "Value")))) false), (.let_ "protoParent" (.ref (.var (.temp 15)))), (.if_ (.binary .and (.unary .not (.typeCheck (.ref (.var (.name "protoParent"))) corpusType_0)) (.unary .not (.binary .eq (.ref (.var (.name "protoParent"))) .null))) (.seq [(.call (.temp 16) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 17) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 16)))]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false), (.let_ "constructorParent" (.ref (.var (.name "superclass"))))]) false)]) false)]) false), (.call (.temp 18) (.clo "OrdinaryObjectCreate" []) [(.ref (.var (.name "protoParent")))]), (.let_ "proto" (.ref (.var (.temp 18)))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 })))) (.seq [(.let_ "constructor" (.enum "empty"))]) (.seq [(.sdoCall (.temp 19) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ConstructorMethod" []), (.let_ "constructor" (.ref (.var (.temp 19))))]) false), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "classEnv")))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "classPrivateEnvironment")))), (.if_ (.binary .eq (.ref (.var (.name "constructor"))) (.enum "empty")) (.seq [(.let_ "defaultConstructor" (.clo "ClassTail[0,3].ClassDefinitionEvaluation:clo0" [])), (.call (.temp 20) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "defaultConstructor"))), (.math { num := 0, den := 1 }), (.ref (.var (.name "className"))), (.list [(.str "ConstructorKind"), (.str "SourceText"), (.str "PrivateMethods"), (.str "Fields")]), (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm"))), (.ref (.var (.name "constructorParent")))]), (.let_ "F" (.ref (.var (.temp 20))))]) (.seq [(.sdoCall (.temp 21) (.ref (.var (.name "constructor"))) "DefineMethod" [(.ref (.var (.name "proto"))), (.ref (.var (.name "constructorParent")))]), (.assert (.typeCheck (.ref (.var (.temp 21))) corpusType_6)), (.assign (.var (.temp 21)) (.ref (.field (.var (.temp 21)) (.str "Value")))), (.let_ "constructorInfo" (.ref (.var (.temp 21)))), (.let_ "F" (.ref (.field (.var (.name "constructorInfo")) (.str "Closure")))), (.call (.temp 22) (.clo "MakeClassConstructor" []) [(.ref (.var (.name "F")))]), (.call (.temp 23) (.clo "SetFunctionName" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "className")))])]) false), (.assign (.field (.var (.name "F")) (.str "SourceText")) (.ref (.var (.name "sourceText")))), (.call (.temp 24) (.clo "MakeConstructor" []) [(.ref (.var (.name "F"))), (.bool false), (.ref (.var (.name "proto")))]), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.assign (.field (.var (.name "F")) (.str "ConstructorKind")) (.enum "derived"))]) (.seq []) false), (.call (.temp 25) (.clo "DefineMethodProperty" []) [(.ref (.var (.name "proto"))), (.str "constructor"), (.ref (.var (.name "F"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 25))) corpusType_6)), (.assign (.var (.temp 25)) (.ref (.field (.var (.temp 25)) (.str "Value")))), (.if_ (.unary .not (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 })))) (.seq [(.let_ "elements" (.list []))]) (.seq [(.sdoCall (.temp 26) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NonConstructorElements" []), (.let_ "elements" (.ref (.var (.temp 26))))]) false), (.let_ "instancePrivateMethods" (.list [])), (.let_ "staticPrivateMethods" (.list [])), (.let_ "instanceFields" (.list [])), (.let_ "staticElements" (.list [])), (.assign (.var (.temp 28)) (.ref (.var (.name "elements")))), (.assign (.var (.temp 27)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 27))) (.sizeOf (.ref (.var (.temp 28))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 28)) (.ref (.var (.temp 27)))))), (.if_ (.typeCheck (.ref (.var (.name "e"))) corpusType_291) (.seq [(.sdoCall (.temp 29) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 29))) (.bool false)) (.seq [(.sdoCall (.temp 30) (.ref (.var (.name "e"))) "ClassElementEvaluation" [(.ref (.var (.name "proto")))]), (.call (.temp 31) (.clo "Completion" []) [(.ref (.var (.temp 30)))]), (.let_ "element" (.ref (.var (.temp 31))))]) (.seq [(.sdoCall (.temp 32) (.ref (.var (.name "e"))) "ClassElementEvaluation" [(.ref (.var (.name "F")))]), (.call (.temp 33) (.clo "Completion" []) [(.ref (.var (.temp 32)))]), (.let_ "element" (.ref (.var (.temp 33))))]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "element"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "element")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.assert (.typeCheck (.ref (.var (.name "element"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_5) (.return_ (.ref (.var (.name "element")))) (.return_ (.ref (.var (.name "element")))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "element"))) corpusType_6)), (.assign (.var (.name "element")) (.ref (.field (.var (.name "element")) (.str "Value")))), (.assign (.var (.name "element")) (.ref (.var (.name "element")))), (.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_292) (.seq [(.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "method")) (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "accessor")))), (.sdoCall (.temp 34) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 34))) (.bool false)) (.seq [(.let_ "container" (.ref (.var (.name "instancePrivateMethods"))))]) (.seq [(.let_ "container" (.ref (.var (.name "staticPrivateMethods"))))]) false), (.assign (.var (.temp 35)) (.ref (.var (.name "container")))), (.assign (.var (.temp 36)) (.math { num := 0, den := 1 })), (.assign (.var (.temp 37)) (.bool false)), (.while_ (.binary .and (.unary .not (.ref (.var (.temp 37)))) (.binary .lt (.ref (.var (.temp 36))) (.sizeOf (.ref (.var (.temp 35)))))) (.seq [(.let_ "pe" (.ref (.field (.var (.temp 35)) (.ref (.var (.temp 36)))))), (.assign (.var (.temp 37)) (.binary .and (.typeCheck (.ref (.var (.name "pe"))) corpusType_292) (.binary .eq (.ref (.field (.var (.name "pe")) (.str "Key"))) (.ref (.field (.var (.name "element")) (.str "Key")))))), (.assign (.var (.temp 36)) (.binary .add (.ref (.var (.temp 36))) (.math { num := 1, den := 1 })))])), (.if_ (.ref (.var (.temp 37))) (.seq [(.assert (.binary .and (.binary .eq (.ref (.field (.var (.name "element")) (.str "Kind"))) (.enum "accessor")) (.binary .eq (.ref (.field (.var (.name "pe")) (.str "Kind"))) (.enum "accessor")))), (.if_ (.binary .eq (.ref (.field (.var (.name "element")) (.str "Get"))) .undef) (.seq [(.let_ "combined" (.record "PrivateElement" [("Key", (.ref (.field (.var (.name "element")) (.str "Key")))), ("Kind", (.enum "accessor")), ("Get", (.ref (.field (.var (.name "pe")) (.str "Get")))), ("Set", (.ref (.field (.var (.name "element")) (.str "Set"))))]))]) (.seq [(.let_ "combined" (.record "PrivateElement" [("Key", (.ref (.field (.var (.name "element")) (.str "Key")))), ("Kind", (.enum "accessor")), ("Get", (.ref (.field (.var (.name "element")) (.str "Get")))), ("Set", (.ref (.field (.var (.name "pe")) (.str "Set"))))]))]) false), (.assign (.var (.temp 38)) (.ref (.var (.name "container")))), (.assign (.var (.temp 39)) (.ref (.var (.name "pe")))), (.assign (.var (.temp 40)) (.ref (.var (.name "combined")))), (.assign (.var (.temp 41)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 41))) (.sizeOf (.ref (.var (.temp 38))))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.temp 38)) (.ref (.var (.temp 41))))) (.ref (.var (.temp 39)))) (.assign (.field (.var (.temp 38)) (.ref (.var (.temp 41)))) (.ref (.var (.temp 40)))) (.seq []) false), (.assign (.var (.temp 41)) (.binary .add (.ref (.var (.temp 41))) (.math { num := 1, den := 1 })))]))]) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "container"))) false)]) false)]) (.seq [(.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_293) (.seq [(.sdoCall (.temp 42) (.ref (.var (.name "e"))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 42))) (.bool false)) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "instanceFields"))) false)]) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "staticElements"))) false)]) false)]) (.seq [(.if_ (.typeCheck (.ref (.var (.name "element"))) corpusType_278) (.seq [(.push (.ref (.var (.name "element"))) (.ref (.var (.name "staticElements"))) false)]) (.seq []) false)]) false)]) false)]) (.seq []) false), (.assign (.var (.temp 27)) (.binary .add (.ref (.var (.temp 27))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "env")))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "classBinding"))) .undef)) (.seq [(.call (.temp 43) (.ref (.field (.var (.name "classEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "classEnv"))), (.ref (.var (.name "classBinding"))), (.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 43))) corpusType_6)), (.assign (.var (.temp 43)) (.ref (.field (.var (.temp 43)) (.str "Value"))))]) (.seq []) false), (.assign (.field (.var (.name "F")) (.str "PrivateMethods")) (.ref (.var (.name "instancePrivateMethods")))), (.assign (.field (.var (.name "F")) (.str "Fields")) (.ref (.var (.name "instanceFields")))), (.assign (.var (.temp 45)) (.ref (.var (.name "staticPrivateMethods")))), (.assign (.var (.temp 44)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 44))) (.sizeOf (.ref (.var (.temp 45))))) (.seq [(.let_ "method" (.ref (.field (.var (.temp 45)) (.ref (.var (.temp 44)))))), (.if_ (.typeCheck (.ref (.var (.name "method"))) corpusType_292) (.seq [(.call (.temp 46) (.clo "PrivateMethodOrAccessorAdd" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "method")))]), (.assert (.typeCheck (.ref (.var (.temp 46))) corpusType_6)), (.assign (.var (.temp 46)) (.ref (.field (.var (.temp 46)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 44)) (.binary .add (.ref (.var (.temp 44))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 48)) (.ref (.var (.name "staticElements")))), (.assign (.var (.temp 47)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 47))) (.sizeOf (.ref (.var (.temp 48))))) (.seq [(.let_ "elementRecord" (.ref (.field (.var (.temp 48)) (.ref (.var (.temp 47)))))), (.if_ (.typeCheck (.ref (.var (.name "elementRecord"))) corpusType_293) (.seq [(.call (.temp 49) (.clo "DefineField" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "elementRecord")))]), (.call (.temp 50) (.clo "Completion" []) [(.ref (.var (.temp 49)))]), (.let_ "result" (.ref (.var (.temp 50))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "elementRecord"))) corpusType_278)), (.call (.temp 51) (.clo "Call" []) [(.ref (.field (.var (.name "elementRecord")) (.str "BodyFunction"))), (.ref (.var (.name "F")))]), (.call (.temp 52) (.clo "Completion" []) [(.ref (.var (.temp 51)))]), (.let_ "result" (.ref (.var (.temp 52))))]) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal")))) (.seq [(.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)]) (.seq []) false), (.assign (.var (.temp 47)) (.binary .add (.ref (.var (.temp 47))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")) (.ref (.var (.name "outerPrivateEnvironment")))), (.if_ (.typeCheck (.ref (.var (.name "F"))) corpusType_4) (.return_ (.ref (.var (.name "F")))) (.seq []) false), (.call (.temp 53) (.clo "NormalCompletion" []) [(.ref (.var (.name "F")))]), (.return_ (.ref (.var (.temp 53))))])
}

def corpusFunc_644 : Func :=
{
  main := false,
  kind := .clo,
  name := "ClassTail[0,3].ClassDefinitionEvaluation:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "args" (.ref (.var (.name "ArgumentsList")))), (.if_ (.binary .eq (.ref (.var (.name "NewTarget"))) .undef) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "F" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Function")))), (.if_ (.binary .eq (.ref (.field (.var (.name "F")) (.str "ConstructorKind"))) (.enum "derived")) (.seq [.nop, (.call (.temp 2) (.ref (.field (.var (.name "F")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "func" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "IsConstructor" []) [(.ref (.var (.name "func")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool false)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "Construct" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "args"))), (.ref (.var (.name "NewTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 6))))]) (.seq [.nop, (.call (.temp 7) (.clo "OrdinaryCreateFromConstructor" []) [(.ref (.var (.name "NewTarget"))), (.str "%Object.prototype%")]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 7))))]) false), (.call (.temp 8) (.clo "InitializeInstanceElements" []) [(.ref (.var (.name "result"))), (.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_4) (.return_ (.ref (.var (.temp 9)))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_645 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassTail[0,3].Contains",
  params := [{ name := "this", ty := corpusType_287, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "symbol"))) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "symbol"))) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))) (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Contains" [(.ref (.var (.name "symbol")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false)]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_646 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassUnion[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_294, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the union of CharSets _A_ and _B_."))]) (.seq []) false), (.return_ (.ref (.var (.name "A"))))])
}

def corpusFunc_647 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassUnion[0,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_294, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MayContainStrings" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_648 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassUnion[0,1].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_294, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the union of CharSets _A_ and _B_."))]) (.seq []) false), (.return_ (.ref (.var (.name "A"))))])
}

def corpusFunc_649 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassUnion[0,1].MayContainStrings",
  params := [{ name := "this", ty := corpusType_294, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MayContainStrings" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_650 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassUnion[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_295, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the union of CharSets _A_ and _B_."))]) (.seq []) false), (.return_ (.ref (.var (.name "A"))))])
}

def corpusFunc_651 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassUnion[1,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_295, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MayContainStrings" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MayContainStrings" []), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_652 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassUnion[1,1].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_295, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the union of CharSets _A_ and _B_."))]) (.seq []) false), (.return_ (.ref (.var (.name "A"))))])
}

def corpusFunc_653 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassUnion[1,1].MayContainStrings",
  params := [{ name := "this", ty := corpusType_295, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MayContainStrings" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MayContainStrings" []), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_654 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CleanupFinalizationRegistry",
  params := [{ name := "finalizationRegistry", ty := corpusType_296, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.assert (.binary .and (.exists (.field (.var (.name "finalizationRegistry")) (.str "Cells"))) (.exists (.field (.var (.name "finalizationRegistry")) (.str "CleanupCallback"))))), (.let_ "callback" (.ref (.field (.var (.name "finalizationRegistry")) (.str "CleanupCallback")))), (.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_655 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ClearKeptObjects",
  params := [],
  retTy := corpusType_8,
  body := (.seq [(.let_ "agentRecord" (.ref (.var (.global "AGENT_RECORD")))), (.assign (.field (.var (.name "agentRecord")) (.str "KeptAlive")) (.list [])), (.return_ (.enum "unused"))])
}

def corpusFunc_656 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CloneArrayBuffer",
  params := [{ name := "srcBuffer", ty := corpusType_58, optional := false }, { name := "srcByteOffset", ty := corpusType_22, optional := false }, { name := "srcLength", ty := corpusType_22, optional := false }],
  retTy := corpusType_30,
  body := (.seq [(.call (.temp 0) (.clo "IsDetachedBuffer" []) [(.ref (.var (.name "srcBuffer")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool false))), (.call (.temp 1) (.clo "AllocateArrayBuffer" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%ArrayBuffer%"))), (.ref (.var (.name "srcLength")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "targetBuffer" (.ref (.var (.temp 1)))), (.let_ "srcBlock" (.ref (.field (.var (.name "srcBuffer")) (.str "ArrayBufferData")))), (.let_ "targetBlock" (.ref (.field (.var (.name "targetBuffer")) (.str "ArrayBufferData")))), (.call (.temp 2) (.clo "CopyDataBlockBytes" []) [(.ref (.var (.name "targetBlock"))), (.math { num := 0, den := 1 }), (.ref (.var (.name "srcBlock"))), (.ref (.var (.name "srcByteOffset"))), (.ref (.var (.name "srcLength")))]), (.if_ (.typeCheck (.ref (.var (.name "targetBuffer"))) corpusType_4) (.return_ (.ref (.var (.name "targetBuffer")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "targetBuffer")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_657 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CoalesceExpression[0,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_297, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_658 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CoalesceExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_297, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .or (.binary .eq (.ref (.var (.name "lVal"))) .undef) (.binary .eq (.ref (.var (.name "lVal"))) .null))) (.seq [(.if_ (.typeCheck (.ref (.var (.name "lVal"))) corpusType_4) (.return_ (.ref (.var (.name "lVal")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "lVal")))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_659 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CoalesceExpression[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_297, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_660 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CoalesceExpression[0,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_297, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_661 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CodePointAt",
  params := [{ name := "string", ty := corpusType_21, optional := false }, { name := "position", ty := corpusType_22, optional := false }],
  retTy := corpusType_298,
  body := (.seq [(.let_ "size" (.sizeOf (.ref (.var (.name "string"))))), (.assert (.binary .and (.unary .not (.binary .lt (.ref (.var (.name "position"))) (.math { num := 0, den := 1 }))) (.binary .lt (.ref (.var (.name "position"))) (.ref (.var (.name "size")))))), (.let_ "first" (.ref (.field (.var (.name "string")) (.ref (.var (.name "position")))))), (.let_ "cp" (.ref (.var (.name "first")))), (.if_ (.binary .or (.binary .lt (.ref (.var (.name "first"))) (.math { num := 55296, den := 1 })) (.unary .not (.binary .lt (.ref (.var (.name "first"))) (.math { num := 57344, den := 1 })))) (.seq [(.return_ (.record "" [("CodePoint", (.ref (.var (.name "cp")))), ("CodeUnitCount", (.math { num := 1, den := 1 })), ("IsUnpairedSurrogate", (.bool false))]))]) (.seq []) false), (.if_ (.binary .or (.binary .and (.unary .not (.binary .lt (.ref (.var (.name "first"))) (.math { num := 56320, den := 1 }))) (.binary .lt (.ref (.var (.name "first"))) (.math { num := 57344, den := 1 }))) (.binary .eq (.binary .add (.ref (.var (.name "position"))) (.math { num := 1, den := 1 })) (.ref (.var (.name "size"))))) (.seq [(.return_ (.record "" [("CodePoint", (.ref (.var (.name "cp")))), ("CodeUnitCount", (.math { num := 1, den := 1 })), ("IsUnpairedSurrogate", (.bool true))]))]) (.seq []) false), (.let_ "second" (.ref (.field (.var (.name "string")) (.binary .add (.ref (.var (.name "position"))) (.math { num := 1, den := 1 }))))), (.if_ (.binary .or (.binary .lt (.ref (.var (.name "second"))) (.math { num := 56320, den := 1 })) (.unary .not (.binary .lt (.ref (.var (.name "second"))) (.math { num := 57344, den := 1 })))) (.seq [(.return_ (.record "" [("CodePoint", (.ref (.var (.name "cp")))), ("CodeUnitCount", (.math { num := 1, den := 1 })), ("IsUnpairedSurrogate", (.bool true))]))]) (.seq []) false), (.call (.temp 0) (.clo "UTF16SurrogatePairToCodePoint" []) [(.ref (.var (.name "first"))), (.ref (.var (.name "second")))]), (.assign (.var (.name "cp")) (.ref (.var (.temp 0)))), (.return_ (.record "" [("CodePoint", (.ref (.var (.name "cp")))), ("CodeUnitCount", (.math { num := 2, den := 1 })), ("IsUnpairedSurrogate", (.bool false))]))])
}

def corpusFunc_662 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CodePointsToString",
  params := [{ name := "text", ty := corpusType_299, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.let_ "result" (.str "")), (.expr (.yet "For each code point _cp_ of _text_, do\n  1. Set _result_ to the string-concatenation of _result_ and UTF16EncodeCodePoint(_cp_).")), (.return_ (.ref (.var (.name "result"))))])
}

def corpusFunc_663 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CompareArrayElements",
  params := [{ name := "x", ty := corpusType_11, optional := false }, { name := "y", ty := corpusType_11, optional := false }, { name := "comparator", ty := corpusType_300, optional := false }],
  retTy := corpusType_301,
  body := (.seq [(.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) .undef) (.binary .eq (.ref (.var (.name "y"))) .undef)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "x"))) .undef) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.number (1.0 : Float))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) .undef) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.number (-1.0 : Float))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "comparator"))) .undef)) (.seq [(.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "comparator"))), .undef, (.list [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.call (.temp 4) (.clo "ToNumber" []) [(.ref (.var (.temp 3)))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "v"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "v"))) corpusType_4) (.return_ (.ref (.var (.name "v")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "v")))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.call (.temp 7) (.clo "ToString" []) [(.ref (.var (.name "x")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.let_ "xString" (.ref (.var (.temp 7)))), (.call (.temp 8) (.clo "ToString" []) [(.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "yString" (.ref (.var (.temp 8)))), (.call (.temp 9) (.clo "IsLessThan" []) [(.ref (.var (.name "xString"))), (.ref (.var (.name "yString"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_6)), (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))), (.let_ "xSmaller" (.ref (.var (.temp 9)))), (.if_ (.binary .eq (.ref (.var (.name "xSmaller"))) (.bool true)) (.seq [(.call (.temp 10) (.clo "NormalCompletion" []) [(.number (-1.0 : Float))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.call (.temp 11) (.clo "IsLessThan" []) [(.ref (.var (.name "yString"))), (.ref (.var (.name "xString"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_6)), (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))), (.let_ "ySmaller" (.ref (.var (.temp 11)))), (.if_ (.binary .eq (.ref (.var (.name "ySmaller"))) (.bool true)) (.seq [(.call (.temp 12) (.clo "NormalCompletion" []) [(.number (1.0 : Float))]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.call (.temp 13) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 13))))])
}

def corpusFunc_664 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CompareTypedArrayElements",
  params := [{ name := "x", ty := corpusType_302, optional := false }, { name := "y", ty := corpusType_302, optional := false }, { name := "comparator", ty := corpusType_300, optional := false }],
  retTy := corpusType_301,
  body := (.seq [(.assert (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_42) (.typeCheck (.ref (.var (.name "y"))) corpusType_42)) (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_41) (.typeCheck (.ref (.var (.name "y"))) corpusType_41)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "comparator"))) .undef)) (.seq [(.call (.temp 0) (.clo "Call" []) [(.ref (.var (.name "comparator"))), .undef, (.list [(.ref (.var (.name "x"))), (.ref (.var (.name "y")))])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "ToNumber" []) [(.ref (.var (.temp 0)))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "v"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "v"))) corpusType_4) (.return_ (.ref (.var (.name "v")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "v")))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number ((0.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((0.0 / 0.0) : Float)))) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "x"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.number (1.0 : Float))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.call (.temp 6) (.clo "NormalCompletion" []) [(.number (-1.0 : Float))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "x"))) (.ref (.var (.name "y")))) (.seq [(.call (.temp 7) (.clo "NormalCompletion" []) [(.number (-1.0 : Float))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "y"))) (.ref (.var (.name "x")))) (.seq [(.call (.temp 8) (.clo "NormalCompletion" []) [(.number (1.0 : Float))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (-0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (0.0 : Float)))) (.seq [(.call (.temp 9) (.clo "NormalCompletion" []) [(.number (-1.0 : Float))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float)))) (.seq [(.call (.temp 10) (.clo "NormalCompletion" []) [(.number (1.0 : Float))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.call (.temp 11) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 11))))])
}

def corpusFunc_665 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CompletePropertyDescriptor",
  params := [{ name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.let_ "like" (.record "" [("Value", .undef), ("Writable", (.bool false)), ("Get", .undef), ("Set", .undef), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])), (.call (.temp 1) (.clo "IsGenericDescriptor" []) [(.ref (.var (.name "Desc")))]), (.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.temp 1))) (.bool true))), (.if_ (.ref (.var (.temp 0))) (.seq []) (.seq [(.call (.temp 2) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "Desc")))]), (.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.temp 2))) (.bool true)))]) false), (.if_ (.ref (.var (.temp 0))) (.seq [(.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Value")))) (.seq [(.assign (.field (.var (.name "Desc")) (.str "Value")) (.ref (.field (.var (.name "like")) (.str "Value"))))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Writable")))) (.seq [(.assign (.field (.var (.name "Desc")) (.str "Writable")) (.ref (.field (.var (.name "like")) (.str "Writable"))))]) (.seq []) false)]) (.seq [(.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Get")))) (.seq [(.assign (.field (.var (.name "Desc")) (.str "Get")) (.ref (.field (.var (.name "like")) (.str "Get"))))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Set")))) (.seq [(.assign (.field (.var (.name "Desc")) (.str "Set")) (.ref (.field (.var (.name "like")) (.str "Set"))))]) (.seq []) false)]) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Enumerable")))) (.seq [(.assign (.field (.var (.name "Desc")) (.str "Enumerable")) (.ref (.field (.var (.name "like")) (.str "Enumerable"))))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Configurable")))) (.seq [(.assign (.field (.var (.name "Desc")) (.str "Configurable")) (.ref (.field (.var (.name "like")) (.str "Configurable"))))]) (.seq []) false), (.return_ (.enum "unused"))])
}

def corpusFunc_666 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Completion",
  params := [{ name := "completionRecord", ty := corpusType_4, optional := false }],
  retTy := corpusType_4,
  body := (.seq [(.assert (.typeCheck (.ref (.var (.name "completionRecord"))) corpusType_4)), (.return_ (.ref (.var (.name "completionRecord"))))])
}

def corpusFunc_667 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ComposeWriteEventBytes",
  params := [{ name := "execution", ty := corpusType_303, optional := false }, { name := "byteIndex", ty := corpusType_22, optional := false }, { name := "Ws", ty := corpusType_304, optional := false }],
  retTy := corpusType_155,
  body := (.seq [(.let_ "byteLocation" (.ref (.var (.name "byteIndex")))), (.let_ "bytesRead" (.list [])), (.assign (.var (.temp 1)) (.ref (.var (.name "Ws")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "W" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.assert (.yet "_W_ has _byteLocation_ in its memory range")), (.let_ "payloadIndex" (.binary .sub (.ref (.var (.name "byteLocation"))) (.ref (.field (.var (.name "W")) (.str "ByteIndex"))))), (.if_ (.yet "_W_ is a WriteSharedMemory event") (.seq [(.let_ "byte" (.ref (.field (.field (.var (.name "W")) (.str "Payload")) (.ref (.var (.name "payloadIndex"))))))]) (.seq [(.assert (.yet "_W_ is a ReadModifyWriteSharedMemory event")), (.call (.temp 2) (.clo "ValueOfReadEvent" []) [(.ref (.var (.name "execution"))), (.ref (.var (.name "W")))]), (.let_ "bytes" (.ref (.var (.temp 2)))), (.call (.temp 3) (.ref (.field (.var (.name "W")) (.str "ModifyOp"))) [(.ref (.var (.name "W"))), (.ref (.var (.name "bytes"))), (.ref (.field (.var (.name "W")) (.str "Payload")))]), (.let_ "bytesModified" (.ref (.var (.temp 3)))), (.let_ "byte" (.ref (.field (.var (.name "bytesModified")) (.ref (.var (.name "payloadIndex"))))))]) false), (.push (.ref (.var (.name "byte"))) (.ref (.var (.name "bytesRead"))) false), (.assign (.var (.name "byteLocation")) (.binary .add (.ref (.var (.name "byteLocation"))) (.math { num := 1, den := 1 }))), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "bytesRead"))))])
}

def corpusFunc_668 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ComputedPropertyName[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_305, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprValue" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprValue")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "propName" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ToPropertyKey" []) [(.ref (.var (.name "propName")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_669 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ComputedPropertyName[0,0].PropName",
  params := [{ name := "this", ty := corpusType_305, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.return_ (.enum "empty"))])
}

def corpusFunc_670 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConciseBody[0,0].ConciseBodyContainsUseStrict",
  params := [{ name := "this", ty := corpusType_306, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_671 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConciseBody[0,0].EvaluateBody",
  params := [{ name := "this", ty := corpusType_306, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "EvaluateConciseBody" [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_672 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConciseBody[0,0].EvaluateConciseBody",
  params := [{ name := "this", ty := corpusType_306, optional := false }, { name := "functionObject", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.call (.temp 0) (.clo "FunctionDeclarationInstantiation" []) [(.ref (.var (.name "functionObject"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_673 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConciseBody[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_306, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_674 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConciseBody[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_306, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_675 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConciseBody[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_306, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_676 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConciseBody[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_306, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_677 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConciseBody[1,0].ConciseBodyContainsUseStrict",
  params := [{ name := "this", ty := corpusType_307, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "FunctionBodyContainsUseStrict" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_678 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConditionalExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_308, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_679 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConditionalExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_308, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.temp 1)))]), (.let_ "lVal" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "lVal"))) (.bool true)) (.seq [(.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "trueRef" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "GetValue" []) [(.ref (.var (.name "trueRef")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)]) (.seq []) false), (.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "falseRef" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "GetValue" []) [(.ref (.var (.name "falseRef")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)])
}

def corpusFunc_680 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConditionalExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_308, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.let_ "has" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_681 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ConditionalExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_308, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_682 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Construct",
  params := [{ name := "F", ty := corpusType_28, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := true }, { name := "newTarget", ty := corpusType_28, optional := true }],
  retTy := corpusType_69,
  body := (.seq [(.if_ (.unary .not (.exists (.var (.name "newTarget")))) (.seq [(.assign (.var (.name "newTarget")) (.ref (.var (.name "F"))))]) (.seq []) false), (.if_ (.unary .not (.exists (.var (.name "argumentsList")))) (.seq [(.assign (.var (.name "argumentsList")) (.list []))]) (.seq []) false), (.call (.temp 0) (.ref (.field (.var (.name "F")) (.str "Construct"))) [(.ref (.var (.name "F"))), (.ref (.var (.name "argumentsList"))), (.ref (.var (.name "newTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_683 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ContinueDynamicImport",
  params := [{ name := "promiseCapability", ty := corpusType_111, optional := false }, { name := "moduleCompletion", ty := corpusType_309, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "moduleCompletion"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "moduleCompletion")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 0) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "moduleCompletion")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.return_ (.enum "unused"))]) (.seq []) false), (.let_ "module" (.ref (.field (.var (.name "moduleCompletion")) (.str "Value")))), (.call (.temp 1) (.ref (.field (.var (.name "module")) (.str "LoadRequestedModules"))) [(.ref (.var (.name "module")))]), (.let_ "loadPromise" (.ref (.var (.temp 1)))), (.let_ "rejectedClosure" (.clo "ContinueDynamicImport:clo0" ["promiseCapability"])), (.call (.temp 2) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "rejectedClosure"))), (.math { num := 1, den := 1 }), (.str ""), (.list [])]), (.let_ "onRejected" (.ref (.var (.temp 2)))), (.let_ "linkAndEvaluateClosure" (.clo "ContinueDynamicImport:clo1" ["module", "promiseCapability", "onRejected"])), (.call (.temp 3) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "linkAndEvaluateClosure"))), (.math { num := 0, den := 1 }), (.str ""), (.list [])]), (.let_ "linkAndEvaluate" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "PerformPromiseThen" []) [(.ref (.var (.name "loadPromise"))), (.ref (.var (.name "linkAndEvaluate"))), (.ref (.var (.name "onRejected")))]), (.return_ (.enum "unused"))])
}

def corpusFunc_684 : Func :=
{
  main := false,
  kind := .clo,
  name := "ContinueDynamicImport:clo0",
  params := [{ name := "reason", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.var (.name "reason")))])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_685 : Func :=
{
  main := false,
  kind := .clo,
  name := "ContinueDynamicImport:clo1",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "module")) (.str "Link"))) [(.ref (.var (.name "module")))]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "link" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "link"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "link")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 2) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "link")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.call (.temp 3) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.ref (.field (.var (.name "module")) (.str "Evaluate"))) [(.ref (.var (.name "module")))]), (.let_ "evaluatePromise" (.ref (.var (.temp 5)))), (.let_ "fulfilledClosure" (.clo "ContinueDynamicImport:clo1:clo0" ["module", "promiseCapability"])), (.call (.temp 6) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "fulfilledClosure"))), (.math { num := 0, den := 1 }), (.str ""), (.list [])]), (.let_ "onFulfilled" (.ref (.var (.temp 6)))), (.call (.temp 7) (.clo "PerformPromiseThen" []) [(.ref (.var (.name "evaluatePromise"))), (.ref (.var (.name "onFulfilled"))), (.ref (.var (.name "onRejected")))]), (.call (.temp 8) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_686 : Func :=
{
  main := false,
  kind := .clo,
  name := "ContinueDynamicImport:clo1:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "GetModuleNamespace" []) [(.ref (.var (.name "module")))]), (.let_ "namespace" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.var (.name "namespace")))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_687 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ContinueModuleLoading",
  params := [{ name := "state", ty := corpusType_310, optional := false }, { name := "moduleCompletion", ty := corpusType_309, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "state")) (.str "IsLoading"))) (.bool false)) (.seq [(.return_ (.enum "unused"))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "moduleCompletion"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "moduleCompletion")) (.str "Type"))) (.enum "normal"))) (.seq [(.call (.temp 0) (.clo "InnerModuleLoading" []) [(.ref (.var (.name "state"))), (.ref (.field (.var (.name "moduleCompletion")) (.str "Value")))])]) (.seq [(.assign (.field (.var (.name "state")) (.str "IsLoading")) (.bool false)), (.call (.temp 1) (.clo "Call" []) [(.ref (.field (.field (.var (.name "state")) (.str "PromiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "moduleCompletion")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value"))))]) false), (.return_ (.enum "unused"))])
}

def corpusFunc_688 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ContinueStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_311, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_689 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ContinueStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_311, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.assign (.var (.temp 0)) (.record "CompletionRecord" [("Type", (.enum "continue")), ("Value", (.enum "empty")), ("Target", (.enum "empty"))])), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_690 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ContinueStatement[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_312, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.if_ (.contains (.ref (.var (.name "iterationSet"))) (.ref (.var (.temp 0)))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_691 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ContinueStatement[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_312, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "label" (.ref (.var (.temp 0)))), (.assign (.var (.temp 1)) (.record "CompletionRecord" [("Type", (.enum "continue")), ("Value", (.enum "empty")), ("Target", (.ref (.var (.name "label"))))])), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_692 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CopyDataBlockBytes",
  params := [{ name := "toBlock", ty := corpusType_313, optional := false }, { name := "toIndex", ty := corpusType_22, optional := false }, { name := "fromBlock", ty := corpusType_313, optional := false }, { name := "fromIndex", ty := corpusType_22, optional := false }, { name := "count", ty := corpusType_22, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.yet "_fromBlock_ and _toBlock_ are distinct values")), (.let_ "fromSize" (.sizeOf (.ref (.var (.name "fromBlock"))))), (.assert (.unary .not (.binary .lt (.ref (.var (.name "fromSize"))) (.binary .add (.ref (.var (.name "fromIndex"))) (.ref (.var (.name "count"))))))), (.let_ "toSize" (.sizeOf (.ref (.var (.name "toBlock"))))), (.assert (.unary .not (.binary .lt (.ref (.var (.name "toSize"))) (.binary .add (.ref (.var (.name "toIndex"))) (.ref (.var (.name "count"))))))), (.while_ (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "count")))) (.seq [(.if_ (.typeCheck (.ref (.var (.name "fromBlock"))) corpusType_154) (.seq [(.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.let_ "execution" (.ref (.field (.var (.name "AR")) (.str "CandidateExecution")))), (.expr (.yet "Let _eventsRecord_ be the Agent Events Record of _execution_.[[EventsRecords]] whose [[AgentSignifier]] is AgentSignifier().")), (.expr (.yet "Let _bytes_ be a List whose sole element is a nondeterministically chosen byte value.")), .nop, (.let_ "readEvent" (.record "ReadSharedMemory" [("Order", (.enum "unordered")), ("NoTear", (.bool true)), ("Block", (.ref (.var (.name "fromBlock")))), ("ByteIndex", (.ref (.var (.name "fromIndex")))), ("ElementSize", (.math { num := 1, den := 1 }))])), (.push (.ref (.var (.name "readEvent"))) (.ref (.field (.var (.name "eventsRecord")) (.str "EventList"))) false), (.push (.record "ChosenValueRecord" [("Event", (.ref (.var (.name "readEvent")))), ("ChosenValue", (.ref (.var (.name "bytes"))))]) (.ref (.field (.var (.name "execution")) (.str "ChosenValues"))) false), (.if_ (.typeCheck (.ref (.var (.name "toBlock"))) corpusType_154) (.seq [(.push (.record "WriteSharedMemory" [("Order", (.enum "unordered")), ("NoTear", (.bool true)), ("Block", (.ref (.var (.name "toBlock")))), ("ByteIndex", (.ref (.var (.name "toIndex")))), ("ElementSize", (.math { num := 1, den := 1 })), ("Payload", (.ref (.var (.name "bytes"))))]) (.ref (.field (.var (.name "eventsRecord")) (.str "EventList"))) false)]) (.seq [(.assign (.field (.var (.name "toBlock")) (.ref (.var (.name "toIndex")))) (.ref (.field (.var (.name "bytes")) (.math { num := 0, den := 1 }))))]) false)]) (.seq [(.assert (.unary .not (.typeCheck (.ref (.var (.name "toBlock"))) corpusType_154))), (.assign (.field (.var (.name "toBlock")) (.ref (.var (.name "toIndex")))) (.ref (.field (.var (.name "fromBlock")) (.ref (.var (.name "fromIndex"))))))]) false), (.assign (.var (.name "toIndex")) (.binary .add (.ref (.var (.name "toIndex"))) (.math { num := 1, den := 1 }))), (.assign (.var (.name "fromIndex")) (.binary .add (.ref (.var (.name "fromIndex"))) (.math { num := 1, den := 1 }))), (.assign (.var (.name "count")) (.binary .sub (.ref (.var (.name "count"))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "unused"))])
}

def corpusFunc_693 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CopyDataProperties",
  params := [{ name := "target", ty := corpusType_0, optional := false }, { name := "source", ty := corpusType_11, optional := false }, { name := "excludedItems", ty := corpusType_107, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "source"))) .undef) (.binary .eq (.ref (.var (.name "source"))) .null)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.call (.temp 1) (.clo "ToObject" []) [(.ref (.var (.name "source")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "from" (.ref (.var (.temp 1)))), (.call (.temp 2) (.ref (.field (.var (.name "from")) (.str "OwnPropertyKeys"))) [(.ref (.var (.name "from")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "keys" (.ref (.var (.temp 2)))), (.assign (.var (.temp 4)) (.ref (.var (.name "keys")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "nextKey" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.let_ "excluded" (.bool false)), (.assign (.var (.temp 6)) (.ref (.var (.name "excludedItems")))), (.assign (.var (.temp 5)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 5))) (.sizeOf (.ref (.var (.temp 6))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 6)) (.ref (.var (.temp 5)))))), (.call (.temp 7) (.clo "SameValue" []) [(.ref (.var (.name "e"))), (.ref (.var (.name "nextKey")))]), (.if_ (.binary .eq (.ref (.var (.temp 7))) (.bool true)) (.seq [(.assign (.var (.name "excluded")) (.bool true))]) (.seq []) false), (.assign (.var (.temp 5)) (.binary .add (.ref (.var (.temp 5))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .eq (.ref (.var (.name "excluded"))) (.bool false)) (.seq [(.call (.temp 8) (.ref (.field (.var (.name "from")) (.str "GetOwnProperty"))) [(.ref (.var (.name "from"))), (.ref (.var (.name "nextKey")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "desc" (.ref (.var (.temp 8)))), (.if_ (.binary .and (.unary .not (.binary .eq (.ref (.var (.name "desc"))) .undef)) (.binary .eq (.ref (.field (.var (.name "desc")) (.str "Enumerable"))) (.bool true))) (.seq [(.call (.temp 9) (.clo "Get" []) [(.ref (.var (.name "from"))), (.ref (.var (.name "nextKey")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "propValue" (.ref (.var (.temp 9)))), (.call (.temp 10) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "target"))), (.ref (.var (.name "nextKey"))), (.ref (.var (.name "propValue")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_6)), (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value"))))]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.call (.temp 11) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 11))))])
}

def corpusFunc_694 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CountLeftCapturingParensBefore",
  params := [{ name := "node", ty := corpusType_114, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.assert (.yet "_node_ is an instance of a production in <emu-xref href=\"#sec-patterns\">the RegExp Pattern grammar</emu-xref>")), (.expr (.yet "Let _pattern_ be the |Pattern| containing _node_.")), (.expr (.yet "Return the number of <emu-grammar>Atom :: `(` GroupSpecifier? Disjunction `)`</emu-grammar> Parse Nodes contained within _pattern_ that either occur before _node_ or contain _node_."))])
}

def corpusFunc_695 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CountLeftCapturingParensWithin",
  params := [{ name := "node", ty := corpusType_114, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.assert (.yet "_node_ is an instance of a production in <emu-xref href=\"#sec-patterns\">the RegExp Pattern grammar</emu-xref>")), (.expr (.yet "Return the number of <emu-grammar>Atom :: `(` GroupSpecifier? Disjunction `)`</emu-grammar> Parse Nodes contained within _node_."))])
}

def corpusFunc_696 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CoverCallExpressionAndAsyncArrowHead[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_314, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.let_ "head" (.parse (.ref (.var (.name "this"))) (.grammarSymbol "AsyncArrowHead" []))), (.sdoCall (.temp 0) (.ref (.var (.name "head"))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_697 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CoverCallExpressionAndAsyncArrowHead[0,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_314, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "head" (.parse (.ref (.var (.name "this"))) (.grammarSymbol "AsyncArrowHead" []))), (.sdoCall (.temp 0) (.ref (.var (.name "head"))) "IsSimpleParameterList" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_698 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateArrayFromList",
  params := [{ name := "elements", ty := corpusType_117, optional := false }],
  retTy := corpusType_66,
  body := (.seq [(.call (.temp 0) (.clo "ArrayCreate" []) [(.math { num := 0, den := 1 })]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "array" (.ref (.var (.temp 0)))), (.let_ "n" (.math { num := 0, den := 1 })), (.assign (.var (.temp 2)) (.ref (.var (.name "elements")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.call (.temp 3) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "n"))))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_6)), (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))), (.call (.temp 4) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "array"))), (.ref (.var (.temp 3))), (.ref (.var (.name "e")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.assign (.var (.name "n")) (.binary .add (.ref (.var (.name "n"))) (.math { num := 1, den := 1 }))), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "array"))))])
}

def corpusFunc_699 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CreateArrayIterator",
  params := [{ name := "array", ty := corpusType_0, optional := false }, { name := "kind", ty := corpusType_315, optional := false }],
  retTy := corpusType_0,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%ArrayIteratorPrototype%"))), (.list [(.str "IteratedArrayLike"), (.str "ArrayLikeNextIndex"), (.str "ArrayLikeIterationKind")])]), (.let_ "iterator" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "iterator")) (.str "IteratedArrayLike")) (.ref (.var (.name "array")))), (.assign (.field (.var (.name "iterator")) (.str "ArrayLikeNextIndex")) (.math { num := 0, den := 1 })), (.assign (.field (.var (.name "iterator")) (.str "ArrayLikeIterationKind")) (.ref (.var (.name "kind")))), (.return_ (.ref (.var (.name "iterator"))))])
}

end EsmetaIR
