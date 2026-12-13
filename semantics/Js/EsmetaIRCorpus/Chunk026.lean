import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_2600 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ScriptBody[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_794, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelLexicallyScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2601 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ScriptBody[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_794, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2602 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ScriptBody[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_794, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2603 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ScriptEvaluation",
  params := [{ name := "scriptRecord", ty := corpusType_795, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "globalEnv" (.ref (.field (.field (.var (.name "scriptRecord")) (.str "Realm")) (.str "GlobalEnv")))), (.let_ "scriptContext" (.record "ExecutionContext" [])), (.assign (.field (.var (.name "scriptContext")) (.str "Function")) .null), (.assign (.field (.var (.name "scriptContext")) (.str "Realm")) (.ref (.field (.var (.name "scriptRecord")) (.str "Realm")))), (.assign (.field (.var (.name "scriptContext")) (.str "ScriptOrModule")) (.ref (.var (.name "scriptRecord")))), (.assign (.field (.var (.name "scriptContext")) (.str "VariableEnvironment")) (.ref (.var (.name "globalEnv")))), (.assign (.field (.var (.name "scriptContext")) (.str "LexicalEnvironment")) (.ref (.var (.name "globalEnv")))), (.assign (.field (.var (.name "scriptContext")) (.str "PrivateEnvironment")) .null), .nop, (.push (.ref (.var (.name "scriptContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.let_ "script" (.ref (.field (.var (.name "scriptRecord")) (.str "ECMAScriptCode")))), (.call (.temp 0) (.clo "GlobalDeclarationInstantiation" []) [(.ref (.var (.name "script"))), (.ref (.var (.name "globalEnv")))]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "result" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal"))) (.seq [(.sdoCall (.temp 2) (.ref (.var (.name "script"))) "Evaluation" []), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.assign (.var (.name "result")) (.ref (.var (.temp 3)))), (.if_ (.binary .and (.binary .and (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Type"))) (.enum "normal"))) (.binary .eq (.ref (.field (.var (.name "result")) (.str "Value"))) (.enum "empty"))) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [.undef]), (.assign (.var (.name "result")) (.ref (.var (.temp 4))))]) (.seq []) false)]) (.seq []) false), (.pop (.temp 5) (.ref (.var (.global "EXECUTION_STACK"))) true), (.assert (.unary .not (.binary .eq (.sizeOf (.ref (.var (.global "EXECUTION_STACK")))) (.math { num := 0, den := 1 })))), .nop, (.assert (.typeCheck (.ref (.var (.name "result"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_5) (.return_ (.ref (.var (.name "result")))) (.return_ (.ref (.var (.name "result")))) false)])
}

def corpusFunc_2604 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Script[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_796, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2605 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Script[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_796, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2606 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Script[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_796, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2607 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Script[0,0].ScriptIsStrict",
  params := [{ name := "this", ty := corpusType_796, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2608 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Script[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_796, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2609 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Script[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_796, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2610 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Script[0,1].ScriptIsStrict",
  params := [{ name := "this", ty := corpusType_796, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2611 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SecFromTime",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_626,
  body := (.seq [(.return_ (.convert .toNumber (.binary .mod (.unary .floor (.convert .toMath (.binary .div (.ref (.var (.name "t"))) (.number (1000.0 : Float))))) (.math { num := 60, den := 1 }))))])
}

def corpusFunc_2612 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SerializeJSONArray",
  params := [{ name := "state", ty := corpusType_797, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_353,
  body := (.seq [(.if_ (.contains (.ref (.field (.var (.name "state")) (.str "Stack"))) (.ref (.var (.name "value")))) (.seq [(.expr (.yet "throw a *TypeError* exception because the structure is cyclical."))]) (.seq []) false), (.push (.ref (.var (.name "value"))) (.ref (.field (.var (.name "state")) (.str "Stack"))) false), (.let_ "stepBack" (.ref (.field (.var (.name "state")) (.str "Indent")))), (.assign (.field (.var (.name "state")) (.str "Indent")) (.variadic .concat [(.ref (.field (.var (.name "state")) (.str "Indent"))), (.ref (.field (.var (.name "state")) (.str "Gap")))])), (.let_ "partial" (.list [])), (.call (.temp 0) (.clo "LengthOfArrayLike" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "len" (.ref (.var (.temp 0)))), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "len")))) (.seq [(.call (.temp 1) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "index"))))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.call (.temp 2) (.clo "SerializeJSONProperty" []) [(.ref (.var (.name "state"))), (.ref (.var (.temp 1))), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "strP" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "strP"))) .undef) (.seq [(.push (.str "null") (.ref (.var (.name "partial"))) false)]) (.seq [(.push (.ref (.var (.name "strP"))) (.ref (.var (.name "partial"))) false)]) false), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .eq (.sizeOf (.ref (.var (.name "partial")))) (.math { num := 0, den := 1 })) (.seq [(.let_ "final" (.str "[]"))]) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "state")) (.str "Gap"))) (.str "")) (.seq [(.expr (.yet "Let _properties_ be the String value formed by concatenating all the element Strings of _partial_ with each adjacent pair of Strings separated with the code unit 0x002C (COMMA). A comma is not inserted either before the first String or after the last String.")), (.let_ "final" (.variadic .concat [(.str "["), (.ref (.var (.name "properties"))), (.str "]")]))]) (.seq [(.let_ "separator" (.variadic .concat [(.codeUnit 44), (.codeUnit 10), (.ref (.field (.var (.name "state")) (.str "Indent")))])), (.expr (.yet "Let _properties_ be the String value formed by concatenating all the element Strings of _partial_ with each adjacent pair of Strings separated with _separator_. The _separator_ String is not inserted either before the first String or after the last String.")), (.let_ "final" (.variadic .concat [(.str "["), (.codeUnit 10), (.ref (.field (.var (.name "state")) (.str "Indent"))), (.ref (.var (.name "properties"))), (.codeUnit 10), (.ref (.var (.name "stepBack"))), (.str "]")]))]) false)]) false), (.pop (.temp 3) (.ref (.field (.var (.name "state")) (.str "Stack"))) false), (.assign (.field (.var (.name "state")) (.str "Indent")) (.ref (.var (.name "stepBack")))), (.if_ (.typeCheck (.ref (.var (.name "final"))) corpusType_4) (.return_ (.ref (.var (.name "final")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "final")))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2613 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SerializeJSONObject",
  params := [{ name := "state", ty := corpusType_797, optional := false }, { name := "value", ty := corpusType_0, optional := false }],
  retTy := corpusType_353,
  body := (.seq [(.if_ (.contains (.ref (.field (.var (.name "state")) (.str "Stack"))) (.ref (.var (.name "value")))) (.seq [(.expr (.yet "throw a *TypeError* exception because the structure is cyclical."))]) (.seq []) false), (.push (.ref (.var (.name "value"))) (.ref (.field (.var (.name "state")) (.str "Stack"))) false), (.let_ "stepBack" (.ref (.field (.var (.name "state")) (.str "Indent")))), (.assign (.field (.var (.name "state")) (.str "Indent")) (.variadic .concat [(.ref (.field (.var (.name "state")) (.str "Indent"))), (.ref (.field (.var (.name "state")) (.str "Gap")))])), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "state")) (.str "PropertyList"))) .undef)) (.seq [(.let_ "K" (.ref (.field (.var (.name "state")) (.str "PropertyList"))))]) (.seq [(.call (.temp 0) (.clo "EnumerableOwnProperties" []) [(.ref (.var (.name "value"))), (.enum "key")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "K" (.ref (.var (.temp 0))))]) false), (.let_ "partial" (.list [])), (.assign (.var (.temp 2)) (.ref (.var (.name "K")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "P" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.call (.temp 3) (.clo "SerializeJSONProperty" []) [(.ref (.var (.name "state"))), (.ref (.var (.name "P"))), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "strP" (.ref (.var (.temp 3)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "strP"))) .undef)) (.seq [(.call (.temp 4) (.clo "QuoteJSONString" []) [(.ref (.var (.name "P")))]), (.let_ "member" (.ref (.var (.temp 4)))), (.assign (.var (.name "member")) (.variadic .concat [(.ref (.var (.name "member"))), (.str ":")])), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "state")) (.str "Gap"))) (.str ""))) (.seq [(.assign (.var (.name "member")) (.variadic .concat [(.ref (.var (.name "member"))), (.codeUnit 32)]))]) (.seq []) false), (.assign (.var (.name "member")) (.variadic .concat [(.ref (.var (.name "member"))), (.ref (.var (.name "strP")))])), (.push (.ref (.var (.name "member"))) (.ref (.var (.name "partial"))) false)]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.if_ (.binary .eq (.sizeOf (.ref (.var (.name "partial")))) (.math { num := 0, den := 1 })) (.seq [(.let_ "final" (.str "{}"))]) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "state")) (.str "Gap"))) (.str "")) (.seq [(.expr (.yet "Let _properties_ be the String value formed by concatenating all the element Strings of _partial_ with each adjacent pair of Strings separated with the code unit 0x002C (COMMA). A comma is not inserted either before the first String or after the last String.")), (.let_ "final" (.variadic .concat [(.str "{"), (.ref (.var (.name "properties"))), (.str "}")]))]) (.seq [(.let_ "separator" (.variadic .concat [(.codeUnit 44), (.codeUnit 10), (.ref (.field (.var (.name "state")) (.str "Indent")))])), (.expr (.yet "Let _properties_ be the String value formed by concatenating all the element Strings of _partial_ with each adjacent pair of Strings separated with _separator_. The _separator_ String is not inserted either before the first String or after the last String.")), (.let_ "final" (.variadic .concat [(.str "{"), (.codeUnit 10), (.ref (.field (.var (.name "state")) (.str "Indent"))), (.ref (.var (.name "properties"))), (.codeUnit 10), (.ref (.var (.name "stepBack"))), (.str "}")]))]) false)]) false), (.pop (.temp 5) (.ref (.field (.var (.name "state")) (.str "Stack"))) false), (.assign (.field (.var (.name "state")) (.str "Indent")) (.ref (.var (.name "stepBack")))), (.if_ (.typeCheck (.ref (.var (.name "final"))) corpusType_4) (.return_ (.ref (.var (.name "final")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "final")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2614 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SerializeJSONProperty",
  params := [{ name := "state", ty := corpusType_797, optional := false }, { name := "key", ty := corpusType_21, optional := false }, { name := "holder", ty := corpusType_0, optional := false }],
  retTy := corpusType_798,
  body := (.seq [(.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "holder"))), (.ref (.var (.name "key")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.typeCheck (.ref (.var (.name "value"))) corpusType_0) (.typeCheck (.ref (.var (.name "value"))) corpusType_41)) (.seq [(.call (.temp 1) (.clo "GetV" []) [(.ref (.var (.name "value"))), (.str "toJSON")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "toJSON" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsCallable" []) [(.ref (.var (.name "toJSON")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.call (.temp 3) (.clo "Call" []) [(.ref (.var (.name "toJSON"))), (.ref (.var (.name "value"))), (.list [(.ref (.var (.name "key")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "value")) (.ref (.var (.temp 3))))]) (.seq []) false)]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "state")) (.str "ReplacerFunction"))) .undef)) (.seq [(.call (.temp 4) (.clo "Call" []) [(.ref (.field (.var (.name "state")) (.str "ReplacerFunction"))), (.ref (.var (.name "holder"))), (.list [(.ref (.var (.name "key"))), (.ref (.var (.name "value")))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.assign (.var (.name "value")) (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_0) (.seq [(.if_ (.exists (.field (.var (.name "value")) (.str "IsRawJSON"))) (.seq [(.call (.temp 5) (.clo "Get" []) [(.ref (.var (.name "value"))), (.str "rawJSON")]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.let_ "rawJSON" (.ref (.var (.temp 5)))), (.assert (.typeCheck (.ref (.var (.name "rawJSON"))) corpusType_21)), (.if_ (.typeCheck (.ref (.var (.name "rawJSON"))) corpusType_4) (.return_ (.ref (.var (.name "rawJSON")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "rawJSON")))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "value")) (.str "NumberData"))) (.seq [(.call (.temp 7) (.clo "ToNumber" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.assign (.var (.name "value")) (.ref (.var (.temp 7))))]) (.seq [(.if_ (.exists (.field (.var (.name "value")) (.str "StringData"))) (.seq [(.call (.temp 8) (.clo "ToString" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.assign (.var (.name "value")) (.ref (.var (.temp 8))))]) (.seq [(.if_ (.exists (.field (.var (.name "value")) (.str "BooleanData"))) (.seq [(.assign (.var (.name "value")) (.ref (.field (.var (.name "value")) (.str "BooleanData"))))]) (.seq [(.if_ (.exists (.field (.var (.name "value")) (.str "BigIntData"))) (.seq [(.assign (.var (.name "value")) (.ref (.field (.var (.name "value")) (.str "BigIntData"))))]) (.seq []) false)]) false)]) false)]) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "value"))) .null) (.seq [(.call (.temp 9) (.clo "NormalCompletion" []) [(.str "null")]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "value"))) (.bool true)) (.seq [(.call (.temp 10) (.clo "NormalCompletion" []) [(.str "true")]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "value"))) (.bool false)) (.seq [(.call (.temp 11) (.clo "NormalCompletion" []) [(.str "false")]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_21) (.seq [(.call (.temp 12) (.clo "QuoteJSONString" []) [(.ref (.var (.name "value")))]), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_4) (.return_ (.ref (.var (.temp 12)))) (.seq []) false), (.call (.temp 13) (.clo "NormalCompletion" []) [(.ref (.var (.temp 12)))]), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_42) (.seq [(.if_ (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "value"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "value"))) corpusType_364))) (.typeCheck (.ref (.var (.name "value"))) corpusType_365)) (.seq [(.call (.temp 14) (.clo "ToString" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_6)), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.call (.temp 15) (.clo "NormalCompletion" []) [(.str "null")]), (.return_ (.ref (.var (.temp 15))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "value"))) corpusType_41) (.seq [(.call (.temp 16) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 17) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 16)))]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false), (.assign (.var (.temp 18)) (.typeCheck (.ref (.var (.name "value"))) corpusType_0)), (.if_ (.ref (.var (.temp 18))) (.seq [(.call (.temp 19) (.clo "IsCallable" []) [(.ref (.var (.name "value")))]), (.assign (.var (.temp 18)) (.binary .eq (.ref (.var (.temp 19))) (.bool false)))]) (.seq []) false), (.if_ (.ref (.var (.temp 18))) (.seq [(.call (.temp 20) (.clo "IsArray" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 20))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 20))) corpusType_5) (.return_ (.ref (.var (.temp 20)))) (.assign (.var (.temp 20)) (.ref (.field (.var (.temp 20)) (.str "Value")))) false), (.let_ "isArray" (.ref (.var (.temp 20)))), (.if_ (.binary .eq (.ref (.var (.name "isArray"))) (.bool true)) (.seq [(.call (.temp 21) (.clo "SerializeJSONArray" []) [(.ref (.var (.name "state"))), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 21))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 21))) corpusType_5) (.return_ (.ref (.var (.temp 21)))) (.return_ (.ref (.var (.temp 21)))) false)]) (.seq []) false), (.call (.temp 22) (.clo "SerializeJSONObject" []) [(.ref (.var (.name "state"))), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 22))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 22))) corpusType_5) (.return_ (.ref (.var (.temp 22)))) (.return_ (.ref (.var (.temp 22)))) false)]) (.seq []) false), (.call (.temp 23) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 23))))])
}

def corpusFunc_2615 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Set",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "V", ty := corpusType_11, optional := false }, { name := "Throw", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "Set"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "V"))), (.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "success" (.ref (.var (.temp 0)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "success"))) (.bool false)) (.binary .eq (.ref (.var (.name "Throw"))) (.bool true))) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2616 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetDataHas",
  params := [{ name := "setData", ty := corpusType_799, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.call (.temp 0) (.clo "SetDataIndex" []) [(.ref (.var (.name "setData"))), (.ref (.var (.name "value")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.enum "not-found")) (.seq [(.return_ (.bool false))]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_2617 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetDataIndex",
  params := [{ name := "setData", ty := corpusType_799, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_800,
  body := (.seq [(.call (.temp 0) (.clo "CanonicalizeKeyedCollectionKey" []) [(.ref (.var (.name "value")))]), (.assign (.var (.name "value")) (.ref (.var (.temp 0)))), (.let_ "size" (.sizeOf (.ref (.var (.name "setData"))))), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "size")))) (.seq [(.let_ "e" (.ref (.field (.var (.name "setData")) (.ref (.var (.name "index")))))), (.if_ (.binary .and (.unary .not (.binary .eq (.ref (.var (.name "e"))) (.enum "empty"))) (.binary .eq (.ref (.var (.name "e"))) (.ref (.var (.name "value"))))) (.seq [(.return_ (.ref (.var (.name "index"))))]) (.seq []) false), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "not-found"))])
}

def corpusFunc_2618 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetDataSize",
  params := [{ name := "setData", ty := corpusType_799, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.let_ "count" (.math { num := 0, den := 1 })), (.assign (.var (.temp 1)) (.ref (.var (.name "setData")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "e" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "e"))) (.enum "empty"))) (.seq [(.assign (.var (.name "count")) (.binary .add (.ref (.var (.name "count"))) (.math { num := 1, den := 1 })))]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "count"))))])
}

def corpusFunc_2619 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetDefaultGlobalBindings",
  params := [{ name := "realmRec", ty := corpusType_7, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "global" (.ref (.field (.var (.name "realmRec")) (.str "GlobalObject")))), (.let_ "keys" (.keys (.ref (.field (.var (.global "GLOBAL")) (.str "__MAP__"))) false)), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.sizeOf (.ref (.var (.name "keys"))))) (.seq [(.let_ "name" (.ref (.field (.var (.name "keys")) (.ref (.var (.name "idx")))))), (.assign (.field (.field (.var (.name "global")) (.str "__MAP__")) (.ref (.var (.name "name")))) (.ref (.field (.field (.var (.global "GLOBAL")) (.str "__MAP__")) (.ref (.var (.name "name")))))), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))])), (.assign (.field (.field (.var (.name "global")) (.str "__MAP__")) (.str "globalThis")) (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "global")))), ("Writable", (.bool true)), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])), (.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2620 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetFunctionLength",
  params := [{ name := "F", ty := corpusType_2, optional := false }, { name := "length", ty := corpusType_317, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .and (.ref (.field (.var (.name "F")) (.str "Extensible"))) (.unary .not (.exists (.field (.field (.var (.name "F")) (.str "__MAP__")) (.str "length")))))), (.call (.temp 0) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "length"), (.record "PropertyDescriptor" [("Value", (.convert .toNumber (.ref (.var (.name "length"))))), ("Writable", (.bool false)), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.return_ (.enum "unused"))])
}

def corpusFunc_2621 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetFunctionName",
  params := [{ name := "F", ty := corpusType_2, optional := false }, { name := "name", ty := corpusType_72, optional := false }, { name := "prefix", ty := corpusType_21, optional := true }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .and (.ref (.field (.var (.name "F")) (.str "Extensible"))) (.unary .not (.exists (.field (.field (.var (.name "F")) (.str "__MAP__")) (.str "name")))))), (.if_ (.typeCheck (.ref (.var (.name "name"))) corpusType_211) (.seq [(.let_ "description" (.ref (.field (.var (.name "name")) (.str "Description")))), (.if_ (.binary .eq (.ref (.var (.name "description"))) .undef) (.seq [(.assign (.var (.name "name")) (.str ""))]) (.seq [(.assign (.var (.name "name")) (.variadic .concat [(.str "["), (.ref (.var (.name "description"))), (.str "]")]))]) false)]) (.seq [(.if_ (.typeCheck (.ref (.var (.name "name"))) corpusType_290) (.seq [(.assign (.var (.name "name")) (.ref (.field (.var (.name "name")) (.str "Description"))))]) (.seq []) false)]) false), (.if_ (.exists (.field (.var (.name "F")) (.str "InitialName"))) (.seq [(.assign (.field (.var (.name "F")) (.str "InitialName")) (.ref (.var (.name "name"))))]) (.seq []) false), (.if_ (.exists (.var (.name "prefix"))) (.seq [(.assign (.var (.name "name")) (.variadic .concat [(.ref (.var (.name "prefix"))), (.codeUnit 32), (.ref (.var (.name "name")))])), (.if_ (.exists (.field (.var (.name "F")) (.str "InitialName"))) (.seq [.nop, (.expr (.yet "Optionally, set _F_.[[InitialName]] to _name_."))]) (.seq []) false)]) (.seq []) false), (.call (.temp 0) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "F"))), (.str "name"), (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "name")))), ("Writable", (.bool false)), ("Enumerable", (.bool false)), ("Configurable", (.bool true))])]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.return_ (.enum "unused"))])
}

def corpusFunc_2622 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetImmutablePrototype",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "V", ty := corpusType_319, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "current" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "SameValue" []) [(.ref (.var (.name "V"))), (.ref (.var (.name "current")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2623 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetIntegrityLevel",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "level", ty := corpusType_801, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "PreventExtensions"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "status" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "status"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.ref (.field (.var (.name "O")) (.str "OwnPropertyKeys"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "keys" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "level"))) (.enum "sealed")) (.seq [(.assign (.var (.temp 4)) (.ref (.var (.name "keys")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "k" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.call (.temp 5) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "k"))), (.record "PropertyDescriptor" [("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))]))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "level"))) (.enum "frozen"))), (.assign (.var (.temp 7)) (.ref (.var (.name "keys")))), (.assign (.var (.temp 6)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 6))) (.sizeOf (.ref (.var (.temp 7))))) (.seq [(.let_ "k" (.ref (.field (.var (.temp 7)) (.ref (.var (.temp 6)))))), (.call (.temp 8) (.ref (.field (.var (.name "O")) (.str "GetOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "k")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "currentDesc" (.ref (.var (.temp 8)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "currentDesc"))) .undef)) (.seq [(.call (.temp 9) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "currentDesc")))]), (.if_ (.binary .eq (.ref (.var (.temp 9))) (.bool true)) (.seq [(.let_ "desc" (.record "PropertyDescriptor" [("Configurable", (.bool false))]))]) (.seq [(.let_ "desc" (.record "PropertyDescriptor" [("Configurable", (.bool false)), ("Writable", (.bool false))]))]) false), (.call (.temp 10) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "k"))), (.ref (.var (.name "desc")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false)]) (.seq []) false), (.assign (.var (.temp 6)) (.binary .add (.ref (.var (.temp 6))) (.math { num := 1, den := 1 })))]))]) false), (.call (.temp 11) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 11))))])
}

def corpusFunc_2624 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetSyntheticModuleExport",
  params := [{ name := "module", ty := corpusType_321, optional := false }, { name := "exportName", ty := corpusType_21, optional := false }, { name := "exportValue", ty := corpusType_11, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.contains (.ref (.field (.var (.name "module")) (.str "ExportNames"))) (.ref (.var (.name "exportName"))))), (.let_ "envRec" (.ref (.field (.var (.name "module")) (.str "Environment")))), (.assert (.unary .not (.binary .eq (.ref (.var (.name "envRec"))) (.enum "empty")))), (.call (.temp 0) (.ref (.field (.var (.name "envRec")) (.str "SetMutableBinding"))) [(.ref (.var (.name "envRec"))), (.ref (.var (.name "exportName"))), (.ref (.var (.name "exportValue"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.return_ (.enum "unused"))])
}

def corpusFunc_2625 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetTypedArrayFromArrayLike",
  params := [{ name := "target", ty := corpusType_33, optional := false }, { name := "targetOffset", ty := corpusType_317, optional := false }, { name := "source", ty := corpusType_802, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "target"))), (.enum "seq-cst")]), (.let_ "targetRecord" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "targetRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "TypedArrayLength" []) [(.ref (.var (.name "targetRecord")))]), (.let_ "targetLength" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "ToObject" []) [(.ref (.var (.name "source")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "src" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "LengthOfArrayLike" []) [(.ref (.var (.name "src")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "srcLength" (.ref (.var (.temp 6)))), (.if_ (.binary .equal (.ref (.var (.name "targetOffset"))) (.infinity true)) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "targetLength"))) (.binary .add (.ref (.var (.name "srcLength"))) (.ref (.var (.name "targetOffset"))))) (.seq [(.call (.temp 9) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 10) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.let_ "k" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "k"))) (.ref (.var (.name "srcLength")))) (.seq [(.call (.temp 11) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "k"))))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_6)), (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))), (.let_ "Pk" (.ref (.var (.temp 11)))), (.call (.temp 12) (.clo "Get" []) [(.ref (.var (.name "src"))), (.ref (.var (.name "Pk")))]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 12)))), (.let_ "targetIndex" (.convert .toNumber (.binary .add (.ref (.var (.name "targetOffset"))) (.ref (.var (.name "k")))))), (.call (.temp 13) (.clo "TypedArraySetElement" []) [(.ref (.var (.name "target"))), (.ref (.var (.name "targetIndex"))), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 13))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_5) (.return_ (.ref (.var (.temp 13)))) (.assign (.var (.temp 13)) (.ref (.field (.var (.temp 13)) (.str "Value")))) false), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 })))])), (.call (.temp 14) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 14))))])
}

def corpusFunc_2626 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetTypedArrayFromTypedArray",
  params := [{ name := "target", ty := corpusType_33, optional := false }, { name := "targetOffset", ty := corpusType_317, optional := false }, { name := "source", ty := corpusType_33, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "targetBuffer" (.ref (.field (.var (.name "target")) (.str "ViewedArrayBuffer")))), (.call (.temp 0) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "target"))), (.enum "seq-cst")]), (.let_ "targetRecord" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "targetRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool true)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "TypedArrayLength" []) [(.ref (.var (.name "targetRecord")))]), (.let_ "targetLength" (.ref (.var (.temp 4)))), (.let_ "srcBuffer" (.ref (.field (.var (.name "source")) (.str "ViewedArrayBuffer")))), (.call (.temp 5) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "source"))), (.enum "seq-cst")]), (.let_ "srcRecord" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "srcRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool true)) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.call (.temp 9) (.clo "TypedArrayLength" []) [(.ref (.var (.name "srcRecord")))]), (.let_ "srcLength" (.ref (.var (.temp 9)))), (.call (.temp 10) (.clo "TypedArrayElementType" []) [(.ref (.var (.name "target")))]), (.let_ "targetType" (.ref (.var (.temp 10)))), (.call (.temp 11) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "target")))]), (.let_ "targetElementSize" (.ref (.var (.temp 11)))), (.let_ "targetByteOffset" (.ref (.field (.var (.name "target")) (.str "ByteOffset")))), (.call (.temp 12) (.clo "TypedArrayElementType" []) [(.ref (.var (.name "source")))]), (.let_ "srcType" (.ref (.var (.temp 12)))), (.call (.temp 13) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "source")))]), (.let_ "srcElementSize" (.ref (.var (.temp 13)))), (.let_ "srcByteOffset" (.ref (.field (.var (.name "source")) (.str "ByteOffset")))), (.if_ (.binary .equal (.ref (.var (.name "targetOffset"))) (.infinity true)) (.seq [(.call (.temp 14) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 15) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 14)))]), (.return_ (.ref (.var (.temp 15))))]) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "targetLength"))) (.binary .add (.ref (.var (.name "srcLength"))) (.ref (.var (.name "targetOffset"))))) (.seq [(.call (.temp 16) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 17) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 16)))]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "target")) (.str "ContentType"))) (.ref (.field (.var (.name "source")) (.str "ContentType"))))) (.seq [(.call (.temp 18) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 19) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 18)))]), (.return_ (.ref (.var (.temp 19))))]) (.seq []) false), (.call (.temp 21) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "srcBuffer")))]), (.assign (.var (.temp 20)) (.binary .eq (.ref (.var (.temp 21))) (.bool true))), (.if_ (.ref (.var (.temp 20))) (.seq [(.call (.temp 22) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "targetBuffer")))]), (.assign (.var (.temp 20)) (.binary .eq (.ref (.var (.temp 22))) (.bool true))), (.if_ (.ref (.var (.temp 20))) (.seq [(.assign (.var (.temp 20)) (.binary .eq (.ref (.field (.var (.name "srcBuffer")) (.str "ArrayBufferData"))) (.ref (.field (.var (.name "targetBuffer")) (.str "ArrayBufferData")))))]) (.seq []) false)]) (.seq []) false), (.if_ (.ref (.var (.temp 20))) (.seq [(.let_ "sameSharedArrayBuffer" (.bool true))]) (.seq [(.let_ "sameSharedArrayBuffer" (.bool false))]) false), (.call (.temp 23) (.clo "SameValue" []) [(.ref (.var (.name "srcBuffer"))), (.ref (.var (.name "targetBuffer")))]), (.if_ (.binary .or (.binary .eq (.ref (.var (.temp 23))) (.bool true)) (.binary .eq (.ref (.var (.name "sameSharedArrayBuffer"))) (.bool true))) (.seq [(.call (.temp 24) (.clo "TypedArrayByteLength" []) [(.ref (.var (.name "srcRecord")))]), (.let_ "srcByteLength" (.ref (.var (.temp 24)))), (.call (.temp 25) (.clo "CloneArrayBuffer" []) [(.ref (.var (.name "srcBuffer"))), (.ref (.var (.name "srcByteOffset"))), (.ref (.var (.name "srcByteLength")))]), (.assert (.typeCheck (.ref (.var (.temp 25))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 25))) corpusType_5) (.return_ (.ref (.var (.temp 25)))) (.assign (.var (.temp 25)) (.ref (.field (.var (.temp 25)) (.str "Value")))) false), (.assign (.var (.name "srcBuffer")) (.ref (.var (.temp 25)))), (.let_ "srcByteIndex" (.math { num := 0, den := 1 }))]) (.seq [(.let_ "srcByteIndex" (.ref (.var (.name "srcByteOffset"))))]) false), (.let_ "targetByteIndex" (.binary .add (.binary .mul (.ref (.var (.name "targetOffset"))) (.ref (.var (.name "targetElementSize")))) (.ref (.var (.name "targetByteOffset"))))), (.let_ "limit" (.binary .add (.ref (.var (.name "targetByteIndex"))) (.binary .mul (.ref (.var (.name "targetElementSize"))) (.ref (.var (.name "srcLength")))))), (.if_ (.binary .eq (.ref (.var (.name "srcType"))) (.ref (.var (.name "targetType")))) (.seq [.nop, (.while_ (.binary .lt (.ref (.var (.name "targetByteIndex"))) (.ref (.var (.name "limit")))) (.seq [(.call (.temp 26) (.clo "GetValueFromBuffer" []) [(.ref (.var (.name "srcBuffer"))), (.ref (.var (.name "srcByteIndex"))), (.enum "uint8"), (.bool true), (.enum "unordered")]), (.let_ "value" (.ref (.var (.temp 26)))), (.call (.temp 27) (.clo "SetValueInBuffer" []) [(.ref (.var (.name "targetBuffer"))), (.ref (.var (.name "targetByteIndex"))), (.enum "uint8"), (.ref (.var (.name "value"))), (.bool true), (.enum "unordered")]), (.assign (.var (.name "srcByteIndex")) (.binary .add (.ref (.var (.name "srcByteIndex"))) (.math { num := 1, den := 1 }))), (.assign (.var (.name "targetByteIndex")) (.binary .add (.ref (.var (.name "targetByteIndex"))) (.math { num := 1, den := 1 })))]))]) (.seq [(.while_ (.binary .lt (.ref (.var (.name "targetByteIndex"))) (.ref (.var (.name "limit")))) (.seq [(.call (.temp 28) (.clo "GetValueFromBuffer" []) [(.ref (.var (.name "srcBuffer"))), (.ref (.var (.name "srcByteIndex"))), (.ref (.var (.name "srcType"))), (.bool true), (.enum "unordered")]), (.let_ "value" (.ref (.var (.temp 28)))), (.call (.temp 29) (.clo "SetValueInBuffer" []) [(.ref (.var (.name "targetBuffer"))), (.ref (.var (.name "targetByteIndex"))), (.ref (.var (.name "targetType"))), (.ref (.var (.name "value"))), (.bool true), (.enum "unordered")]), (.assign (.var (.name "srcByteIndex")) (.binary .add (.ref (.var (.name "srcByteIndex"))) (.ref (.var (.name "srcElementSize"))))), (.assign (.var (.name "targetByteIndex")) (.binary .add (.ref (.var (.name "targetByteIndex"))) (.ref (.var (.name "targetElementSize")))))]))]) false), (.call (.temp 30) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 30))))])
}

def corpusFunc_2627 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetUint8ArrayBytes",
  params := [{ name := "into", ty := corpusType_503, optional := false }, { name := "bytes", ty := corpusType_155, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.let_ "offset" (.ref (.field (.var (.name "into")) (.str "ByteOffset")))), (.let_ "len" (.sizeOf (.ref (.var (.name "bytes"))))), (.let_ "index" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "len")))) (.seq [(.let_ "byte" (.ref (.field (.var (.name "bytes")) (.ref (.var (.name "index")))))), (.let_ "byteIndexInBuffer" (.binary .add (.ref (.var (.name "index"))) (.ref (.var (.name "offset"))))), (.call (.temp 0) (.clo "SetValueInBuffer" []) [(.ref (.field (.var (.name "into")) (.str "ViewedArrayBuffer"))), (.ref (.var (.name "byteIndexInBuffer"))), (.enum "uint8"), (.convert .toNumber (.ref (.var (.name "byte")))), (.bool true), (.enum "unordered")]), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "unused"))])
}

def corpusFunc_2628 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetValueInBuffer",
  params := [{ name := "arrayBuffer", ty := corpusType_58, optional := false }, { name := "byteIndex", ty := corpusType_22, optional := false }, { name := "type", ty := corpusType_488, optional := false }, { name := "value", ty := corpusType_302, optional := false }, { name := "isTypedArray", ty := corpusType_19, optional := false }, { name := "order", ty := corpusType_574, optional := false }, { name := "isLittleEndian", ty := corpusType_19, optional := true }],
  retTy := corpusType_8,
  body := (.seq [(.call (.temp 0) (.clo "IsDetachedBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool false))), (.assert (.yet "There are sufficient bytes in _arrayBuffer_ starting at _byteIndex_ to represent a value of _type_")), (.assert (.yet "_value_ is a BigInt if IsBigIntElementType(_type_) is *true*; else, _value_ is a Number")), (.let_ "block" (.ref (.field (.var (.name "arrayBuffer")) (.str "ArrayBufferData")))), (.call (.name "__info__") (.clo "__GET_TYPED_ARRAY_INFO_FROM_TYPE__" []) [(.ref (.var (.name "type")))]), (.let_ "elementSize" (.ref (.field (.var (.name "__info__")) (.str "ElementSize")))), (.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.if_ (.unary .not (.exists (.var (.name "isLittleEndian")))) (.seq [(.assign (.var (.name "isLittleEndian")) (.ref (.field (.var (.name "AR")) (.str "LittleEndian"))))]) (.seq []) false), (.call (.temp 1) (.clo "NumericToRawBytes" []) [(.ref (.var (.name "type"))), (.ref (.var (.name "value"))), (.ref (.var (.name "isLittleEndian")))]), (.let_ "rawBytes" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "arrayBuffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.let_ "execution" (.ref (.field (.var (.name "AR")) (.str "CandidateExecution")))), (.expr (.yet "Let _eventsRecord_ be the Agent Events Record of _execution_.[[EventsRecords]] whose [[AgentSignifier]] is AgentSignifier().")), (.assign (.var (.temp 3)) (.binary .eq (.ref (.var (.name "isTypedArray"))) (.bool true))), (.if_ (.ref (.var (.temp 3))) (.seq [(.call (.temp 4) (.clo "IsNoTearConfiguration" []) [(.ref (.var (.name "type"))), (.ref (.var (.name "order")))]), (.assign (.var (.temp 3)) (.binary .eq (.ref (.var (.temp 4))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 3))) (.seq [(.let_ "noTear" (.bool true))]) (.seq [(.let_ "noTear" (.bool false))]) false), (.push (.record "WriteSharedMemory" [("Order", (.ref (.var (.name "order")))), ("NoTear", (.ref (.var (.name "noTear")))), ("Block", (.ref (.var (.name "block")))), ("ByteIndex", (.ref (.var (.name "byteIndex")))), ("ElementSize", (.ref (.var (.name "elementSize")))), ("Payload", (.ref (.var (.name "rawBytes"))))]) (.ref (.field (.var (.name "eventsRecord")) (.str "EventList"))) false)]) (.seq [(.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.sizeOf (.ref (.var (.name "rawBytes"))))) (.seq [(.assign (.field (.var (.name "block")) (.binary .add (.ref (.var (.name "byteIndex"))) (.ref (.var (.name "idx"))))) (.ref (.field (.var (.name "rawBytes")) (.ref (.var (.name "idx")))))), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))]))]) false), (.return_ (.enum "unused"))])
}

def corpusFunc_2629 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetViewValue",
  params := [{ name := "view", ty := corpusType_11, optional := false }, { name := "requestIndex", ty := corpusType_11, optional := false }, { name := "isLittleEndian", ty := corpusType_11, optional := false }, { name := "type", ty := corpusType_488, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_803,
  body := (.seq [(.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "view"))), (.str "DataView")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assert (.exists (.field (.var (.name "view")) (.str "ViewedArrayBuffer")))), (.call (.temp 1) (.clo "ToIndex" []) [(.ref (.var (.name "requestIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "getIndex" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsBigIntElementType" []) [(.ref (.var (.name "type")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.call (.temp 3) (.clo "ToBigInt" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "numberValue" (.ref (.var (.temp 3))))]) (.seq [(.call (.temp 4) (.clo "ToNumber" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "numberValue" (.ref (.var (.temp 4))))]) false), (.call (.temp 5) (.clo "ToBoolean" []) [(.ref (.var (.name "isLittleEndian")))]), (.assign (.var (.name "isLittleEndian")) (.ref (.var (.temp 5)))), (.let_ "viewOffset" (.ref (.field (.var (.name "view")) (.str "ByteOffset")))), (.call (.temp 6) (.clo "MakeDataViewWithBufferWitnessRecord" []) [(.ref (.var (.name "view"))), (.enum "unordered")]), (.let_ "viewRecord" (.ref (.var (.temp 6)))), .nop, (.call (.temp 7) (.clo "IsViewOutOfBounds" []) [(.ref (.var (.name "viewRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 7))) (.bool true)) (.seq [(.call (.temp 8) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 9) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))]) (.seq []) false), (.call (.temp 10) (.clo "GetViewByteLength" []) [(.ref (.var (.name "viewRecord")))]), (.let_ "viewSize" (.ref (.var (.temp 10)))), (.call (.name "__info__") (.clo "__GET_TYPED_ARRAY_INFO_FROM_TYPE__" []) [(.ref (.var (.name "type")))]), (.let_ "elementSize" (.ref (.field (.var (.name "__info__")) (.str "ElementSize")))), (.if_ (.binary .lt (.ref (.var (.name "viewSize"))) (.binary .add (.ref (.var (.name "getIndex"))) (.ref (.var (.name "elementSize"))))) (.seq [(.call (.temp 11) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 12) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 11)))]), (.return_ (.ref (.var (.temp 12))))]) (.seq []) false), (.let_ "bufferIndex" (.binary .add (.ref (.var (.name "getIndex"))) (.ref (.var (.name "viewOffset"))))), (.call (.temp 13) (.clo "SetValueInBuffer" []) [(.ref (.field (.var (.name "view")) (.str "ViewedArrayBuffer"))), (.ref (.var (.name "bufferIndex"))), (.ref (.var (.name "type"))), (.ref (.var (.name "numberValue"))), (.bool false), (.enum "unordered"), (.ref (.var (.name "isLittleEndian")))]), (.call (.temp 14) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 14))))])
}

def corpusFunc_2630 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SetterThatIgnoresPrototypeProperties",
  params := [{ name := "thisValue", ty := corpusType_11, optional := false }, { name := "home", ty := corpusType_0, optional := false }, { name := "p", ty := corpusType_91, optional := false }, { name := "v", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "thisValue"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "SameValue" []) [(.ref (.var (.name "thisValue"))), (.ref (.var (.name "home")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [.nop, (.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.ref (.field (.var (.name "thisValue")) (.str "GetOwnProperty"))) [(.ref (.var (.name "thisValue"))), (.ref (.var (.name "p")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "desc" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.ref (.var (.name "desc"))) .undef) (.seq [(.call (.temp 6) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "thisValue"))), (.ref (.var (.name "p"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false)]) (.seq [(.call (.temp 7) (.clo "Set" []) [(.ref (.var (.name "thisValue"))), (.ref (.var (.name "p"))), (.ref (.var (.name "v"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false)]) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_2631 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ShallowestContainedJSONValue",
  params := [{ name := "root", ty := corpusType_114, optional := false }],
  retTy := corpusType_804,
  body := (.seq [(.let_ "F" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Function")))), (.assert (.yet "_F_ is a `JSON.parse` built-in function object (see <emu-xref href=\"#sec-json.parse\">JSON.parse</emu-xref>)")), (.let_ "types" (.list [(.grammarSymbol "NullLiteral" []), (.grammarSymbol "BooleanLiteral" []), (.grammarSymbol "NumericLiteral" []), (.grammarSymbol "StringLiteral" []), (.grammarSymbol "ArrayLiteral" []), (.grammarSymbol "ObjectLiteral" []), (.grammarSymbol "UnaryExpression" [])])), (.let_ "unaryExpression" (.enum "empty")), (.let_ "queue" (.list [(.ref (.var (.name "root")))])), (.while_ (.unary .not (.binary .eq (.sizeOf (.ref (.var (.name "queue")))) (.math { num := 0, den := 1 }))) (.seq [(.let_ "candidate" (.ref (.field (.var (.name "queue")) (.math { num := 0, den := 1 })))), (.pop (.temp 0) (.ref (.var (.name "queue"))) true), (.let_ "queuedChildren" (.bool false)), (.expr (.yet "For each nonterminal _type_ of _types_, do\n  1. If _candidate_ is an instance of _type_, then\n    1. NOTE: In the JSON grammar, a <code>number</code> token may represent a negative value. In ECMAScript, negation is represented as a unary operation in which a |UnaryExpression| parses to a `-` followed by a derived |UnaryExpression|.\n    1. If _type_ is |UnaryExpression|, then\n      1. If the parent of _candidate_ is not a |UnaryExpression| Parse Node, set _unaryExpression_ to _candidate_.\n    1. Else if _type_ is |NumericLiteral|, then\n      1. Assert: _candidate_ is contained within _unaryExpression_.\n      1. Return _unaryExpression_.\n    1. Else,\n      1. Return _candidate_.\n  1. If _queuedChildren_ is *false*, _candidate_ is an instance of a nonterminal, and _candidate_ Contains _type_ is *true*, then\n    1. Let _children_ be a List containing each child node of _candidate_, in order.\n    1. Set _queue_ to the list-concatenation of _queue_ and _children_.\n    1. Set _queuedChildren_ to *true*."))])), (.return_ (.enum "empty"))])
}

def corpusFunc_2632 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SharedDataBlockEventSet",
  params := [{ name := "execution", ty := corpusType_303, optional := false }],
  retTy := corpusType_805,
  body := (.seq [(.expr (.yet "Let _events_ be an empty Set.")), (.expr (.yet "For each Memory event _E_ of EventSet(_execution_), do\n  1. If _E_ is a Shared Data Block event, add _E_ to _events_.")), (.return_ (.ref (.var (.name "events"))))])
}

def corpusFunc_2633 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_806, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2634 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_806, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateStringOrNumericBinaryExpression" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.str "<<"), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2635 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_806, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2636 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_806, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2637 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_807, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2638 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_807, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateStringOrNumericBinaryExpression" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.str ">>"), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2639 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_807, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2640 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[2,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_807, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2641 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[3,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_808, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2642 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[3,0].Evaluation",
  params := [{ name := "this", ty := corpusType_808, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateStringOrNumericBinaryExpression" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.str ">>>"), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2643 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_808, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2644 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ShiftExpression[3,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_808, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2645 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_809, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2646 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_809, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2647 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,0].HasInitializer",
  params := [{ name := "this", ty := corpusType_809, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2648 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,0].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_809, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2649 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,0].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_809, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "bindingId" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "bindingId"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lhs" (.ref (.var (.temp 1)))), (.let_ "v" .undef), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 2) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 2)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "next"))) (.enum "done"))) (.seq [(.assign (.var (.name "v")) (.ref (.var (.name "next"))))]) (.seq []) false)]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 4))))]) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 6))))]) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "environment"))) .undef) (.seq [(.call (.temp 7) (.clo "PutValue" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)]) (.seq []) false), (.call (.temp 8) (.clo "InitializeReferencedBinding" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)])
}

def corpusFunc_2650 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,0].KeyedBindingInitialization",
  params := [{ name := "this", ty := corpusType_809, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }, { name := "propertyName", ty := corpusType_91, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "bindingId" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "bindingId"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lhs" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetV" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "propertyName")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 4))))]) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 6))))]) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "environment"))) .undef) (.seq [(.call (.temp 7) (.clo "PutValue" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)]) (.seq []) false), (.call (.temp 8) (.clo "InitializeReferencedBinding" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)])
}

def corpusFunc_2651 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,1].BoundNames",
  params := [{ name := "this", ty := corpusType_809, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2652 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,1].ContainsExpression",
  params := [{ name := "this", ty := corpusType_809, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2653 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,1].HasInitializer",
  params := [{ name := "this", ty := corpusType_809, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool true))])
}

def corpusFunc_2654 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,1].IsSimpleParameterList",
  params := [{ name := "this", ty := corpusType_809, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2655 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,1].IteratorBindingInitialization",
  params := [{ name := "this", ty := corpusType_809, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "bindingId" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "bindingId"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lhs" (.ref (.var (.temp 1)))), (.let_ "v" .undef), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 2) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 2)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "next"))) (.enum "done"))) (.seq [(.assign (.var (.name "v")) (.ref (.var (.name "next"))))]) (.seq []) false)]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 4))))]) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 6))))]) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "environment"))) .undef) (.seq [(.call (.temp 7) (.clo "PutValue" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)]) (.seq []) false), (.call (.temp 8) (.clo "InitializeReferencedBinding" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)])
}

def corpusFunc_2656 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SingleNameBinding[0,1].KeyedBindingInitialization",
  params := [{ name := "this", ty := corpusType_809, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }, { name := "propertyName", ty := corpusType_91, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "bindingId" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "bindingId"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lhs" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetV" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "propertyName")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "v" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.binary .eq (.ref (.var (.name "v"))) .undef)) (.seq [(.call (.temp 3) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool true)) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 4))))]) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "defaultValue" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "GetValue" []) [(.ref (.var (.name "defaultValue")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.assign (.var (.name "v")) (.ref (.var (.temp 6))))]) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "environment"))) .undef) (.seq [(.call (.temp 7) (.clo "PutValue" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)]) (.seq []) false), (.call (.temp 8) (.clo "InitializeReferencedBinding" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.return_ (.ref (.var (.temp 8)))) false)])
}

def corpusFunc_2657 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SkipAsciiWhitespace",
  params := [{ name := "string", ty := corpusType_21, optional := false }, { name := "index", ty := corpusType_22, optional := false }],
  retTy := corpusType_22,
  body := (.seq [(.let_ "length" (.sizeOf (.ref (.var (.name "string"))))), (.while_ (.binary .lt (.ref (.var (.name "index"))) (.ref (.var (.name "length")))) (.seq [(.let_ "char" (.ref (.field (.var (.name "string")) (.ref (.var (.name "index")))))), (.if_ (.unary .not (.binary .or (.binary .or (.binary .or (.binary .or (.binary .eq (.ref (.var (.name "char"))) (.codeUnit 9)) (.binary .eq (.ref (.var (.name "char"))) (.codeUnit 10))) (.binary .eq (.ref (.var (.name "char"))) (.codeUnit 12))) (.binary .eq (.ref (.var (.name "char"))) (.codeUnit 13))) (.binary .eq (.ref (.var (.name "char"))) (.codeUnit 32)))) (.seq [(.return_ (.ref (.var (.name "index"))))]) (.seq []) false), (.assign (.var (.name "index")) (.binary .add (.ref (.var (.name "index"))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "index"))))])
}

def corpusFunc_2658 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SortIndexedProperties",
  params := [{ name := "obj", ty := corpusType_0, optional := false }, { name := "len", ty := corpusType_22, optional := false }, { name := "SortCompare", ty := corpusType_810, optional := false }, { name := "holes", ty := corpusType_811, optional := false }],
  retTy := corpusType_332,
  body := (.seq [(.let_ "items" (.list [])), (.let_ "k" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "k"))) (.ref (.var (.name "len")))) (.seq [(.call (.temp 0) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "k"))))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "Pk" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "holes"))) (.enum "skip-holes")) (.seq [(.call (.temp 1) (.clo "HasProperty" []) [(.ref (.var (.name "obj"))), (.ref (.var (.name "Pk")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "kRead" (.ref (.var (.temp 1))))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "holes"))) (.enum "read-through-holes"))), (.let_ "kRead" (.bool true))]) false), (.if_ (.binary .eq (.ref (.var (.name "kRead"))) (.bool true)) (.seq [(.call (.temp 2) (.clo "Get" []) [(.ref (.var (.name "obj"))), (.ref (.var (.name "Pk")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "kValue" (.ref (.var (.temp 2)))), (.push (.ref (.var (.name "kValue"))) (.ref (.var (.name "items"))) false)]) (.seq []) false), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 })))])), (.expr (.yet "Sort _items_ using an implementation-defined sequence of <emu-meta effects=\"user-code\">calls to _SortCompare_</emu-meta>. If any such call returns an abrupt completion, stop before performing any further calls to _SortCompare_ and return that Completion Record.")), (.if_ (.typeCheck (.ref (.var (.name "items"))) corpusType_4) (.return_ (.ref (.var (.name "items")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "items")))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2659 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SpeciesConstructor",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "defaultConstructor", ty := corpusType_28, optional := false }],
  retTy := corpusType_812,
  body := (.seq [(.call (.temp 0) (.clo "Get" []) [(.ref (.var (.name "O"))), (.str "constructor")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "C" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "C"))) .undef) (.seq [(.if_ (.typeCheck (.ref (.var (.name "defaultConstructor"))) corpusType_4) (.return_ (.ref (.var (.name "defaultConstructor")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "defaultConstructor")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "C"))) corpusType_0)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "Get" []) [(.ref (.var (.name "C"))), (.ref (.field (.var (.global "SYMBOL")) (.str "species")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "S" (.ref (.var (.temp 4)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "S"))) .undef) (.binary .eq (.ref (.var (.name "S"))) .null)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "defaultConstructor"))) corpusType_4) (.return_ (.ref (.var (.name "defaultConstructor")))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.name "defaultConstructor")))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "IsConstructor" []) [(.ref (.var (.name "S")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool true)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "S"))) corpusType_4) (.return_ (.ref (.var (.name "S")))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.name "S")))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 9) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 8)))]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_2660 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SpreadElement[0,0].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_813, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "spreadRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "spreadRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "spreadObj" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetIterator" []) [(.ref (.var (.name "spreadObj"))), (.enum "sync")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 2)))), (.while_ (.bool true) (.seq [(.call (.temp 3) (.clo "IteratorStepValue" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 3)))), (.if_ (.binary .eq (.ref (.var (.name "next"))) (.enum "done")) (.seq [(.if_ (.typeCheck (.ref (.var (.name "nextIndex"))) corpusType_4) (.return_ (.ref (.var (.name "nextIndex")))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.name "nextIndex")))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.call (.temp 5) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "nextIndex"))))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.call (.temp 6) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "array"))), (.ref (.var (.temp 5))), (.ref (.var (.name "next")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_6)), (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))), (.assign (.var (.name "nextIndex")) (.binary .add (.ref (.var (.name "nextIndex"))) (.math { num := 1, den := 1 })))]))])
}

def corpusFunc_2661 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[0,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_814, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_588) (.seq [(.sdoCall (.temp 0) (.ref (.field (.field (.var (.name "this")) (.math { num := 0, den := 1 })) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_2662 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_814, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_588) (.seq [(.sdoCall (.temp 0) (.ref (.field (.field (.var (.name "this")) (.math { num := 0, den := 1 })) (.math { num := 0, den := 1 }))) "LexicallyScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_2663 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[0,0].TopLevelLexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_814, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2664 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[0,0].TopLevelLexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_814, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2665 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[0,0].TopLevelVarDeclaredNames",
  params := [{ name := "this", ty := corpusType_814, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_588) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2666 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[0,0].TopLevelVarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_814, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_588) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2667 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_815, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2668 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_815, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2669 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_815, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2670 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_815, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2671 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_815, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2672 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_815, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "DeclarationPart" []), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_2673 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].TopLevelLexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_815, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_816) (.seq [(.return_ (.list []))]) (.seq []) false), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2674 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].TopLevelLexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_815, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_816) (.seq [(.return_ (.list []))]) (.seq []) false), (.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]))])
}

def corpusFunc_2675 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].TopLevelVarDeclaredNames",
  params := [{ name := "this", ty := corpusType_815, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_816) (.seq [(.sdoCall (.temp 0) (.ref (.field (.field (.var (.name "this")) (.math { num := 0, den := 1 })) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_2676 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].TopLevelVarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_815, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.if_ (.typeCheck (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) corpusType_816) (.seq [(.sdoCall (.temp 0) (.ref (.field (.field (.var (.name "this")) (.math { num := 0, den := 1 })) (.math { num := 0, den := 1 }))) "DeclarationPart" []), (.let_ "declaration" (.ref (.var (.temp 0)))), (.return_ (.list [(.ref (.var (.name "declaration")))]))]) (.seq []) false), (.return_ (.list []))])
}

def corpusFunc_2677 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_815, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2678 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementListItem[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_815, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2679 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_817, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.let_ "hasDuplicates" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasDuplicates"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2680 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_817, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2681 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_817, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2682 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_817, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "sl" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "s" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "UpdateEmpty" []) [(.ref (.var (.name "s"))), (.ref (.var (.name "sl")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2683 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_817, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.let_ "has" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2684 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].LexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_817, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2685 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_817, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "LexicallyScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2686 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].TopLevelLexicallyDeclaredNames",
  params := [{ name := "this", ty := corpusType_817, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelLexicallyDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "TopLevelLexicallyDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2687 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].TopLevelLexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_817, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelLexicallyScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "TopLevelLexicallyScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2688 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].TopLevelVarDeclaredNames",
  params := [{ name := "this", ty := corpusType_817, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "TopLevelVarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2689 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].TopLevelVarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_817, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TopLevelVarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "TopLevelVarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2690 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_817, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2691 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StatementList[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_817, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2692 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_818, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2693 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[0,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_818, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2694 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_819, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2695 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_819, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2696 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_819, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2697 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_819, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2698 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[1,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_819, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2699 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[11,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_820, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

end EsmetaIR
