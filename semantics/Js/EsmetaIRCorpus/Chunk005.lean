import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_500 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[1,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_224, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_501 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[2,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_225, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.expr (.yet "Return the CharSet containing all characters corresponding to a code point on the right-hand side of the |WhiteSpace| or |LineTerminator| productions."))])
}

def corpusFunc_502 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[2,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_225, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_503 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[3,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_226, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.expr (.yet "Let _S_ be the CharSet returned by <emu-grammar>CharacterClassEscape :: `s`</emu-grammar>.")), (.call (.temp 0) (.clo "CharacterComplement" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "S")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_504 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[3,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_226, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_505 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[4,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_227, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.call (.temp 0) (.clo "WordCharacters" []) [(.ref (.var (.name "rer")))]), (.call (.temp 1) (.clo "MaybeSimpleCaseFolding" []) [(.ref (.var (.name "rer"))), (.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_506 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[4,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_227, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_507 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[5,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_228, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.expr (.yet "Let _S_ be the CharSet returned by <emu-grammar>CharacterClassEscape :: `w`</emu-grammar>.")), (.call (.temp 0) (.clo "CharacterComplement" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "S")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_508 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[5,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_228, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_509 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[6,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_229, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_510 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[7,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_230, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "S" (.ref (.var (.temp 0)))), (.assert (.yet "_S_ contains only single code points")), (.call (.temp 1) (.clo "CharacterComplement" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "S")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_511 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClassEscape[7,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_230, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_512 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClass[0,0].CompileCharacterClass",
  params := [{ name := "this", ty := corpusType_231, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_232,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.return_ (.record "" [("CharSet", (.ref (.var (.name "A")))), ("Invert", (.bool false))]))])
}

def corpusFunc_513 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterClass[1,0].CompileCharacterClass",
  params := [{ name := "this", ty := corpusType_233, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_232,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.field (.var (.name "rer")) (.str "UnicodeSets"))) (.bool true)) (.seq [(.call (.temp 1) (.clo "CharacterComplement" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "A")))]), (.return_ (.record "" [("CharSet", (.ref (.var (.temp 1)))), ("Invert", (.bool false))]))]) (.seq []) false), (.return_ (.record "" [("CharSet", (.ref (.var (.name "A")))), ("Invert", (.bool true))]))])
}

def corpusFunc_514 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CharacterComplement",
  params := [{ name := "rer", ty := corpusType_25, optional := false }, { name := "S", ty := corpusType_26, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.call (.temp 0) (.clo "AllCharacters" []) [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.expr (.yet "Return the CharSet containing the CharSetElements of _A_ which are not also CharSetElements of _S_."))])
}

def corpusFunc_515 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterEscape[0,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_234, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.expr (.yet "Return the numeric value according to <emu-xref href=\"#table-controlescape-code-point-values\"></emu-xref>."))])
}

def corpusFunc_516 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterEscape[1,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_235, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.expr (.yet "Let _ch_ be the code point matched by |AsciiLetter|.")), (.let_ "i" (.convert .toMath (.ref (.var (.name "ch"))))), (.expr (.yet "Return the remainder of dividing _i_ by 32."))])
}

def corpusFunc_517 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterEscape[2,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_236, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.return_ (.convert .toMath (.codeUnit 0)))])
}

def corpusFunc_518 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterEscape[3,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_237, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_519 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "CharacterEscape[5,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_238, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.expr (.yet "Let _ch_ be the code point matched by |IdentityEscape|.")), (.return_ (.convert .toMath (.ref (.var (.name "ch")))))])
}

def corpusFunc_520 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CharacterRange",
  params := [{ name := "A", ty := corpusType_26, optional := false }, { name := "B", ty := corpusType_26, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.assert (.yet "_A_ and _B_ each contain exactly one character")), (.expr (.yet "Let _a_ be the one character in CharSet _A_.")), (.expr (.yet "Let _b_ be the one character in CharSet _B_.")), (.expr (.yet "Let _i_ be the character value of character _a_.")), (.expr (.yet "Let _j_ be the character value of character _b_.")), (.assert (.unary .not (.binary .lt (.ref (.var (.name "j"))) (.ref (.var (.name "i")))))), (.expr (.yet "Return the CharSet containing all characters with a character value in the inclusive interval from _i_ to _j_."))])
}

def corpusFunc_521 : Func :=
{
  main := false,
  kind := .absOp,
  name := "CharacterSetMatcher",
  params := [{ name := "rer", ty := corpusType_25, optional := false }, { name := "A", ty := corpusType_26, optional := false }, { name := "invert", ty := corpusType_19, optional := false }, { name := "direction", ty := corpusType_36, optional := false }],
  retTy := corpusType_37,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "rer")) (.str "UnicodeSets"))) (.bool true)) (.seq [(.assert (.binary .eq (.ref (.var (.name "invert"))) (.bool false))), (.assert (.yet "Every CharSetElement of _A_ consists of a single character"))]) (.seq []) false), (.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures _rer_, _A_, _invert_, and _direction_ and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Let _Input_ be _x_.[[Input]].\n  1. Let _e_ be _x_.[[EndIndex]].\n  1. If _direction_ is ~forward~, let _f_ be _e_ + 1.\n  1. Else, let _f_ be _e_ - 1.\n  1. Let _InputLength_ be the number of elements in _Input_.\n  1. If _f_ < 0 or _f_ > _InputLength_, return ~failure~.\n  1. Let _index_ be min(_e_, _f_).\n  1. Let _ch_ be the character _Input_[_index_].\n  1. Let _cc_ be Canonicalize(_rer_, _ch_).\n  1. If there exists a CharSetElement in _A_ containing exactly one character _a_ such that Canonicalize(_rer_, _a_) is _cc_, let _found_ be *true*; else let _found_ be *false*.\n  1. If _invert_ is *false* and _found_ is *false*, return ~failure~.\n  1. If _invert_ is *true* and _found_ is *true*, return ~failure~.\n  1. Let _cap_ be _x_.[[Captures]].\n  1. Let _y_ be the MatchState { [[Input]]: _Input_, [[EndIndex]]: _f_, [[Captures]]: _cap_ }.\n  1. Return _c_(_y_)."))])
}

def corpusFunc_522 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassAtomNoDash[0,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_239, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.expr (.yet "Let _ch_ be the code point matched by |SourceCharacter|.")), (.return_ (.convert .toMath (.ref (.var (.name "ch")))))])
}

def corpusFunc_523 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassAtomNoDash[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_239, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.expr (.yet "Return the CharSet containing the character matched by |SourceCharacter|."))])
}

def corpusFunc_524 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassAtomNoDash[0,0].IsCharacterClass",
  params := [{ name := "this", ty := corpusType_239, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_525 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassAtom[0,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_240, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.return_ (.convert .toMath (.codeUnit 45)))])
}

def corpusFunc_526 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassAtom[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_240, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.expr (.yet "Return the CharSet containing the single character `-` U+002D (HYPHEN-MINUS)."))])
}

def corpusFunc_527 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassAtom[0,0].IsCharacterClass",
  params := [{ name := "this", ty := corpusType_240, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_528 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassBody[0,0].AllPrivateIdentifiersValid",
  params := [{ name := "this", ty := corpusType_241, optional := false }, { name := "names", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 1) (.ref (.var (.name "this"))) "PrivateBoundIdentifiers" []), (.call (.temp 0) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names"))), (.ref (.var (.temp 1)))])]), (.let_ "newNames" (.ref (.var (.temp 0)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "AllPrivateIdentifiersValid" [(.ref (.var (.name "newNames")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_529 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassContents[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_242, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.expr (.yet "Return the empty CharSet."))])
}

def corpusFunc_530 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassContents[0,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_242, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_531 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassContents[1,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_243, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_532 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassDeclaration[0,0].BindingClassDeclarationEvaluation",
  params := [{ name := "this", ty := corpusType_244, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "className" (.ref (.var (.temp 0)))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ClassDefinitionEvaluation" [(.ref (.var (.name "className"))), (.ref (.var (.name "className"))), (.ref (.var (.name "sourceText")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 1)))), (.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 2) (.clo "InitializeBoundName" []) [(.ref (.var (.name "className"))), (.ref (.var (.name "value"))), (.ref (.var (.name "env")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_4) (.return_ (.ref (.var (.name "value")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "value")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_533 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassDeclaration[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_244, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_534 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassDeclaration[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_244, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "BindingClassDeclarationEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_535 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassDeclaration[0,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_244, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_536 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassDeclaration[1,0].BindingClassDeclarationEvaluation",
  params := [{ name := "this", ty := corpusType_245, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ClassDefinitionEvaluation" [.undef, (.str "default"), (.ref (.var (.name "sourceText")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_537 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassDeclaration[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_245, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "*default*")]))])
}

def corpusFunc_538 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassDeclaration[1,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_245, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_539 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementList[0,0].ConstructorMethod",
  params := [{ name := "this", ty := corpusType_246, optional := false }],
  retTy := corpusType_247,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ClassElementKind" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.enum "constructor-method")) (.seq [(.return_ (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))]) (.seq []) false), (.return_ (.enum "empty"))])
}

def corpusFunc_540 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementList[0,0].NonConstructorElements",
  params := [{ name := "this", ty := corpusType_246, optional := false }],
  retTy := corpusType_248,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ClassElementKind" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.enum "non-constructor-method")) (.seq [(.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_541 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementList[0,0].PrototypePropertyNameList",
  params := [{ name := "this", ty := corpusType_246, optional := false }],
  retTy := corpusType_107,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.let_ "propName" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "propName"))) (.enum "empty")) (.seq [(.return_ (.list []))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.return_ (.list []))]) (.seq []) false), (.return_ (.list [(.ref (.var (.name "propName")))]))])
}

def corpusFunc_542 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementList[1,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_249, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.let_ "inList" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "inList"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ComputedPropertyContains" [(.ref (.var (.name "symbol")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_543 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementList[1,0].ConstructorMethod",
  params := [{ name := "this", ty := corpusType_249, optional := false }],
  retTy := corpusType_247,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ConstructorMethod" []), (.let_ "head" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "head"))) (.enum "empty"))) (.seq [(.return_ (.ref (.var (.name "head"))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ClassElementKind" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.enum "constructor-method")) (.seq [(.return_ (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))]) (.seq []) false), (.return_ (.enum "empty"))])
}

def corpusFunc_544 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementList[1,0].NonConstructorElements",
  params := [{ name := "this", ty := corpusType_249, optional := false }],
  retTy := corpusType_248,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "NonConstructorElements" []), (.let_ "list" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ClassElementKind" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.enum "non-constructor-method")) (.seq [(.push (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.ref (.var (.name "list"))) false)]) (.seq []) false), (.return_ (.ref (.var (.name "list"))))])
}

def corpusFunc_545 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementList[1,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_249, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PrivateBoundIdentifiers" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "PrivateBoundIdentifiers" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_546 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementList[1,0].PrototypePropertyNameList",
  params := [{ name := "this", ty := corpusType_249, optional := false }],
  retTy := corpusType_107,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PrototypePropertyNameList" []), (.let_ "list" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "PropName" []), (.let_ "propName" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "propName"))) (.enum "empty")) (.seq [(.return_ (.ref (.var (.name "list"))))]) (.seq []) false), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IsStatic" []), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.return_ (.ref (.var (.name "list"))))]) (.seq []) false), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "list"))), (.list [(.ref (.var (.name "propName")))])])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_547 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementName[0,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_250, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_548 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementName[1,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_251, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_549 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementName[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_251, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "privateIdentifier" (.ref (.var (.temp 0)))), (.let_ "privateEnvRec" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "PrivateEnvironment")))), (.let_ "names" (.ref (.field (.var (.name "privateEnvRec")) (.str "Names")))), (.assert (.yet "Exactly one element of _names_ is a Private Name whose [[Description]] is _privateIdentifier_")), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.sizeOf (.ref (.var (.name "names"))))) (.seq [(.let_ "elem" (.ref (.field (.var (.name "names")) (.ref (.var (.name "idx")))))), (.if_ (.binary .eq (.ref (.field (.var (.name "elem")) (.str "Description"))) (.ref (.var (.name "privateIdentifier")))) (.let_ "privateName" (.ref (.var (.name "elem")))) (.seq []) false), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "privateName"))) corpusType_4) (.return_ (.ref (.var (.name "privateName")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "privateName")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_550 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementName[1,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_251, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_551 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElementName[1,0].PropName",
  params := [{ name := "this", ty := corpusType_251, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.return_ (.enum "empty"))])
}

def corpusFunc_552 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[0,0].ClassElementEvaluation",
  params := [{ name := "this", ty := corpusType_252, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_253,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MethodDefinitionEvaluation" [(.ref (.var (.name "object"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_553 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[0,0].ClassElementKind",
  params := [{ name := "this", ty := corpusType_252, optional := false }],
  retTy := corpusType_254,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.str "constructor")) (.seq [(.return_ (.enum "constructor-method"))]) (.seq []) false), (.return_ (.enum "non-constructor-method"))])
}

def corpusFunc_554 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[0,0].IsStatic",
  params := [{ name := "this", ty := corpusType_252, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_555 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[1,0].ClassElementEvaluation",
  params := [{ name := "this", ty := corpusType_255, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_253,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MethodDefinitionEvaluation" [(.ref (.var (.name "object"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_556 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[1,0].ClassElementKind",
  params := [{ name := "this", ty := corpusType_255, optional := false }],
  retTy := corpusType_254,
  body := (.seq [(.return_ (.enum "non-constructor-method"))])
}

def corpusFunc_557 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[1,0].IsStatic",
  params := [{ name := "this", ty := corpusType_255, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_558 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[2,0].ClassElementEvaluation",
  params := [{ name := "this", ty := corpusType_256, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_253,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ClassFieldDefinitionEvaluation" [(.ref (.var (.name "object")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_559 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[2,0].ClassElementKind",
  params := [{ name := "this", ty := corpusType_256, optional := false }],
  retTy := corpusType_254,
  body := (.seq [(.return_ (.enum "non-constructor-method"))])
}

def corpusFunc_560 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[2,0].IsStatic",
  params := [{ name := "this", ty := corpusType_256, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_561 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[3,0].ClassElementEvaluation",
  params := [{ name := "this", ty := corpusType_257, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_253,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ClassFieldDefinitionEvaluation" [(.ref (.var (.name "object")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_562 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[3,0].ClassElementKind",
  params := [{ name := "this", ty := corpusType_257, optional := false }],
  retTy := corpusType_254,
  body := (.seq [(.return_ (.enum "non-constructor-method"))])
}

def corpusFunc_563 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[3,0].IsStatic",
  params := [{ name := "this", ty := corpusType_257, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_564 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[4,0].ClassElementEvaluation",
  params := [{ name := "this", ty := corpusType_258, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_253,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ClassStaticBlockDefinitionEvaluation" [(.ref (.var (.name "object")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_565 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[4,0].ClassElementKind",
  params := [{ name := "this", ty := corpusType_258, optional := false }],
  retTy := corpusType_254,
  body := (.seq [(.return_ (.enum "non-constructor-method"))])
}

def corpusFunc_566 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[4,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_258, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_567 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[4,0].IsStatic",
  params := [{ name := "this", ty := corpusType_258, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_568 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[4,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_258, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_569 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[4,0].PropName",
  params := [{ name := "this", ty := corpusType_258, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.return_ (.enum "empty"))])
}

def corpusFunc_570 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[5,0].ClassElementEvaluation",
  params := [{ name := "this", ty := corpusType_259, optional := false }, { name := "object", ty := corpusType_0, optional := false }],
  retTy := corpusType_253,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_571 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[5,0].ClassElementKind",
  params := [{ name := "this", ty := corpusType_259, optional := false }],
  retTy := corpusType_254,
  body := (.seq [(.return_ (.enum "empty"))])
}

def corpusFunc_572 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[5,0].ComputedPropertyContains",
  params := [{ name := "this", ty := corpusType_259, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_573 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[5,0].IsStatic",
  params := [{ name := "this", ty := corpusType_259, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_574 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[5,0].PrivateBoundIdentifiers",
  params := [{ name := "this", ty := corpusType_259, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_575 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassElement[5,0].PropName",
  params := [{ name := "this", ty := corpusType_259, optional := false }],
  retTy := corpusType_137,
  body := (.seq [(.return_ (.enum "empty"))])
}

def corpusFunc_576 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassEscape[0,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_260, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.return_ (.convert .toMath (.codeUnit 8)))])
}

def corpusFunc_577 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassEscape[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_260, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "CharacterValue" []), (.let_ "cv" (.ref (.var (.temp 0)))), (.expr (.yet "Let _c_ be the character whose character value is _cv_.")), (.expr (.yet "Return the CharSet containing the single character _c_."))])
}

def corpusFunc_578 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassEscape[0,0].IsCharacterClass",
  params := [{ name := "this", ty := corpusType_260, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_579 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassEscape[1,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_261, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.return_ (.convert .toMath (.codeUnit 45)))])
}

def corpusFunc_580 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassEscape[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_261, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "CharacterValue" []), (.let_ "cv" (.ref (.var (.temp 0)))), (.expr (.yet "Let _c_ be the character whose character value is _cv_.")), (.expr (.yet "Return the CharSet containing the single character _c_."))])
}

def corpusFunc_581 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassEscape[1,0].IsCharacterClass",
  params := [{ name := "this", ty := corpusType_261, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_582 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassEscape[2,0].IsCharacterClass",
  params := [{ name := "this", ty := corpusType_262, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_583 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassEscape[3,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_263, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "CharacterValue" []), (.let_ "cv" (.ref (.var (.temp 0)))), (.expr (.yet "Let _c_ be the character whose character value is _cv_.")), (.expr (.yet "Return the CharSet containing the single character _c_."))])
}

def corpusFunc_584 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassEscape[3,0].IsCharacterClass",
  params := [{ name := "this", ty := corpusType_263, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_585 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_264, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ClassDefinitionEvaluation" [.undef, (.str ""), (.ref (.var (.name "sourceText")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_586 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassExpression[0,0].HasName",
  params := [{ name := "this", ty := corpusType_264, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_587 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassExpression[0,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_264, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_588 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassExpression[0,0].NamedEvaluation",
  params := [{ name := "this", ty := corpusType_264, optional := false }, { name := "name", ty := corpusType_72, optional := false }],
  retTy := corpusType_74,
  body := (.seq [(.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ClassDefinitionEvaluation" [.undef, (.ref (.var (.name "name"))), (.ref (.var (.name "sourceText")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_589 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassExpression[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_264, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "className" (.ref (.var (.temp 0)))), (.let_ "sourceText" (.sourceText (.ref (.var (.name "this"))))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ClassDefinitionEvaluation" [(.ref (.var (.name "className"))), (.ref (.var (.name "className"))), (.ref (.var (.name "sourceText")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_590 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassExpression[0,1].HasName",
  params := [{ name := "this", ty := corpusType_264, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_591 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassExpression[0,1].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_264, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_592 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassIntersection[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_265, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the intersection of CharSets _A_ and _B_."))])
}

def corpusFunc_593 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassIntersection[0,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_265, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MayContainStrings" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MayContainStrings" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_594 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassIntersection[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_266, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the intersection of CharSets _A_ and _B_."))])
}

def corpusFunc_595 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassIntersection[1,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_266, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MayContainStrings" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MayContainStrings" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_596 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetCharacter[0,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_267, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.expr (.yet "Let _ch_ be the code point matched by |SourceCharacter|.")), (.return_ (.convert .toMath (.ref (.var (.name "ch")))))])
}

def corpusFunc_597 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetCharacter[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_267, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "CharacterValue" []), (.let_ "cv" (.ref (.var (.temp 0)))), (.expr (.yet "Let _c_ be the character whose character value is _cv_.")), (.expr (.yet "Return the CharSet containing the single character _c_."))])
}

def corpusFunc_598 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetCharacter[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_268, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "CharacterValue" []), (.let_ "cv" (.ref (.var (.temp 0)))), (.expr (.yet "Let _c_ be the character whose character value is _cv_.")), (.expr (.yet "Return the CharSet containing the single character _c_."))])
}

def corpusFunc_599 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ClassSetCharacter[2,0].CharacterValue",
  params := [{ name := "this", ty := corpusType_269, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.expr (.yet "Let _ch_ be the code point matched by |ClassSetReservedPunctuator|.")), (.return_ (.convert .toMath (.ref (.var (.name "ch")))))])
}

end EsmetaIR
