import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_2900 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[5,0].Evaluation",
  params := [{ name := "this", ty := corpusType_877, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "expr" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "expr")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "ToNumeric" []) [(.ref (.var (.temp 1)))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "oldValue" (.ref (.var (.temp 2)))), (.if_ (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_42) (.seq [(.call (.temp 3) (.clo "Number::unaryMinus" []) [(.ref (.var (.name "oldValue")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_41)), (.call (.temp 5) (.clo "BigInt::unaryMinus" []) [(.ref (.var (.name "oldValue")))]), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2901 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[5,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_877, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2902 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[5,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_877, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2903 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[6,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_878, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2904 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[6,0].Evaluation",
  params := [{ name := "this", ty := corpusType_878, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "expr" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "expr")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "ToNumeric" []) [(.ref (.var (.temp 1)))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "oldValue" (.ref (.var (.temp 2)))), (.if_ (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_42) (.seq [(.call (.temp 3) (.clo "Number::bitwiseNOT" []) [(.ref (.var (.name "oldValue")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_41)), (.call (.temp 5) (.clo "BigInt::bitwiseNOT" []) [(.ref (.var (.name "oldValue")))]), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2905 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[6,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_878, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2906 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[6,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_878, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2907 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[7,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_879, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2908 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[7,0].Evaluation",
  params := [{ name := "this", ty := corpusType_879, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "expr" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "expr")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.temp 1)))]), (.let_ "oldValue" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "oldValue"))) (.bool true)) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2909 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[7,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_879, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2910 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[7,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_879, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2911 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[8,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_880, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2912 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[8,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_880, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2913 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnaryExpression[8,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_880, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2914 : Func :=
{
  main := false,
  kind := .absOp,
  name := "UnicodeEscape",
  params := [{ name := "C", ty := corpusType_765, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.let_ "n" (.convert .toMath (.ref (.var (.name "C"))))), (.assert (.unary .not (.binary .lt (.math { num := 65535, den := 1 }) (.ref (.var (.name "n")))))), (.expr (.yet "Let _hex_ be the String representation of _n_, formatted as a lowercase hexadecimal number.")), (.call (.temp 0) (.clo "StringPad" []) [(.ref (.var (.name "hex"))), (.math { num := 4, den := 1 }), (.str "0"), (.enum "start")]), (.return_ (.variadic .concat [(.codeUnit 92), (.str "u"), (.ref (.var (.temp 0)))]))])
}

def corpusFunc_2915 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnicodeEscapeSequence[0,0].IdentifierCodePoint",
  params := [{ name := "this", ty := corpusType_881, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2916 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnicodeEscapeSequence[1,0].IdentifierCodePoint",
  params := [{ name := "this", ty := corpusType_882, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2917 : Func :=
{
  main := false,
  kind := .absOp,
  name := "UnicodeMatchProperty",
  params := [{ name := "rer", ty := corpusType_25, optional := false }, { name := "p", ty := corpusType_289, optional := false }],
  retTy := corpusType_883,
  body := (.seq [(.if_ (.binary .and (.binary .eq (.ref (.field (.var (.name "rer")) (.str "UnicodeSets"))) (.bool true)) (.contains (.list [(.str "Basic_Emoji"), (.str "Emoji_Keycap_Sequence"), (.str "RGI_Emoji_Modifier_Sequence"), (.str "RGI_Emoji_Flag_Sequence"), (.str "RGI_Emoji_Tag_Sequence"), (.str "RGI_Emoji_ZWJ_Sequence"), (.str "RGI_Emoji")]) (.ref (.var (.name "p"))))) (.seq [(.return_ (.ref (.var (.name "p"))))]) (.seq []) false), (.assert (.binary .or (.binary .or (.binary .or (.contains (.list [(.str "General_Category"), (.str "gc"), (.str "Script"), (.str "sc"), (.str "Script_Extensions"), (.str "scx"), (.str "ASCII"), (.str "ASCII_Hex_Digit")]) (.ref (.var (.name "p")))) (.binary .or (.contains (.list [(.str "AHex"), (.str "Alphabetic"), (.str "Alpha"), (.str "Any"), (.str "Assigned"), (.str "Bidi_Control"), (.str "Bidi_C"), (.str "Bidi_Mirrored")]) (.ref (.var (.name "p")))) (.contains (.list [(.str "Bidi_M"), (.str "Case_Ignorable"), (.str "CI"), (.str "Cased"), (.str "Changes_When_Casefolded"), (.str "CWCF"), (.str "Changes_When_Casemapped"), (.str "CWCM")]) (.ref (.var (.name "p")))))) (.binary .or (.contains (.list [(.str "Changes_When_Lowercased"), (.str "CWL"), (.str "Changes_When_NFKC_Casefolded"), (.str "CWKCF"), (.str "Changes_When_Titlecased"), (.str "CWT"), (.str "Changes_When_Uppercased"), (.str "CWU")]) (.ref (.var (.name "p")))) (.binary .or (.contains (.list [(.str "Dash"), (.str "Default_Ignorable_Code_Point"), (.str "DI"), (.str "Deprecated"), (.str "Dep"), (.str "Diacritic"), (.str "Dia"), (.str "Emoji")]) (.ref (.var (.name "p")))) (.contains (.list [(.str "Emoji_Component"), (.str "EComp"), (.str "Emoji_Modifier"), (.str "EMod"), (.str "Emoji_Modifier_Base"), (.str "EBase"), (.str "Emoji_Presentation"), (.str "EPres")]) (.ref (.var (.name "p"))))))) (.binary .or (.binary .or (.contains (.list [(.str "Extended_Pictographic"), (.str "ExtPict"), (.str "Extender"), (.str "Ext"), (.str "Grapheme_Base"), (.str "Gr_Base"), (.str "Grapheme_Extend"), (.str "Gr_Ext")]) (.ref (.var (.name "p")))) (.binary .or (.contains (.list [(.str "Hex_Digit"), (.str "Hex"), (.str "IDS_Binary_Operator"), (.str "IDSB"), (.str "IDS_Trinary_Operator"), (.str "IDST"), (.str "ID_Continue"), (.str "IDC")]) (.ref (.var (.name "p")))) (.contains (.list [(.str "ID_Start"), (.str "IDS"), (.str "Ideographic"), (.str "Ideo"), (.str "Join_Control"), (.str "Join_C"), (.str "Logical_Order_Exception"), (.str "LOE")]) (.ref (.var (.name "p")))))) (.binary .or (.binary .or (.contains (.list [(.str "Lowercase"), (.str "Lower"), (.str "Math"), (.str "Noncharacter_Code_Point"), (.str "NChar"), (.str "Pattern_Syntax"), (.str "Pat_Syn"), (.str "Pattern_White_Space")]) (.ref (.var (.name "p")))) (.contains (.list [(.str "Pat_WS"), (.str "Quotation_Mark"), (.str "QMark"), (.str "Radical"), (.str "Regional_Indicator"), (.str "RI"), (.str "Sentence_Terminal"), (.str "STerm")]) (.ref (.var (.name "p"))))) (.binary .or (.contains (.list [(.str "Soft_Dotted"), (.str "SD"), (.str "Terminal_Punctuation"), (.str "Term"), (.str "Unified_Ideograph"), (.str "UIdeo"), (.str "Uppercase"), (.str "Upper")]) (.ref (.var (.name "p")))) (.contains (.list [(.str "Variation_Selector"), (.str "VS"), (.str "White_Space"), (.str "space"), (.str "XID_Continue"), (.str "XIDC"), (.str "XID_Start"), (.str "XIDS")]) (.ref (.var (.name "p"))))))))), (.let_ "c" (.ref (.var (.name "p")))), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "gc")) (.assign (.var (.name "c")) (.str "General_Category")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "sc")) (.assign (.var (.name "c")) (.str "Script")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "scx")) (.assign (.var (.name "c")) (.str "Script_Extensions")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "AHex")) (.assign (.var (.name "c")) (.str "ASCII_Hex_Digit")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Alpha")) (.assign (.var (.name "c")) (.str "Alphabetic")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Bidi_C")) (.assign (.var (.name "c")) (.str "Bidi_Control")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Bidi_M")) (.assign (.var (.name "c")) (.str "Bidi_Mirrored")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "CI")) (.assign (.var (.name "c")) (.str "Case_Ignorable")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "CWCF")) (.assign (.var (.name "c")) (.str "Changes_When_Casefolded")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "CWCM")) (.assign (.var (.name "c")) (.str "Changes_When_Casemapped")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "CWL")) (.assign (.var (.name "c")) (.str "Changes_When_Lowercased")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "CWKCF")) (.assign (.var (.name "c")) (.str "Changes_When_NFKC_Casefolded")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "CWT")) (.assign (.var (.name "c")) (.str "Changes_When_Titlecased")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "CWU")) (.assign (.var (.name "c")) (.str "Changes_When_Uppercased")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "DI")) (.assign (.var (.name "c")) (.str "Default_Ignorable_Code_Point")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Dep")) (.assign (.var (.name "c")) (.str "Deprecated")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Dia")) (.assign (.var (.name "c")) (.str "Diacritic")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "EComp")) (.assign (.var (.name "c")) (.str "Emoji_Component")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "EMod")) (.assign (.var (.name "c")) (.str "Emoji_Modifier")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "EBase")) (.assign (.var (.name "c")) (.str "Emoji_Modifier_Base")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "EPres")) (.assign (.var (.name "c")) (.str "Emoji_Presentation")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "ExtPict")) (.assign (.var (.name "c")) (.str "Extended_Pictographic")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Ext")) (.assign (.var (.name "c")) (.str "Extender")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Gr_Base")) (.assign (.var (.name "c")) (.str "Grapheme_Base")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Gr_Ext")) (.assign (.var (.name "c")) (.str "Grapheme_Extend")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Hex")) (.assign (.var (.name "c")) (.str "Hex_Digit")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "IDSB")) (.assign (.var (.name "c")) (.str "IDS_Binary_Operator")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "IDST")) (.assign (.var (.name "c")) (.str "IDS_Trinary_Operator")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "IDC")) (.assign (.var (.name "c")) (.str "ID_Continue")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "IDS")) (.assign (.var (.name "c")) (.str "ID_Start")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Ideo")) (.assign (.var (.name "c")) (.str "Ideographic")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Join_C")) (.assign (.var (.name "c")) (.str "Join_Control")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "LOE")) (.assign (.var (.name "c")) (.str "Logical_Order_Exception")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Lower")) (.assign (.var (.name "c")) (.str "Lowercase")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "NChar")) (.assign (.var (.name "c")) (.str "Noncharacter_Code_Point")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Pat_Syn")) (.assign (.var (.name "c")) (.str "Pattern_Syntax")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Pat_WS")) (.assign (.var (.name "c")) (.str "Pattern_White_Space")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "QMark")) (.assign (.var (.name "c")) (.str "Quotation_Mark")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "RI")) (.assign (.var (.name "c")) (.str "Regional_Indicator")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "STerm")) (.assign (.var (.name "c")) (.str "Sentence_Terminal")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "SD")) (.assign (.var (.name "c")) (.str "Soft_Dotted")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Term")) (.assign (.var (.name "c")) (.str "Terminal_Punctuation")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "UIdeo")) (.assign (.var (.name "c")) (.str "Unified_Ideograph")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "Upper")) (.assign (.var (.name "c")) (.str "Uppercase")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "VS")) (.assign (.var (.name "c")) (.str "Variation_Selector")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "space")) (.assign (.var (.name "c")) (.str "White_Space")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "XIDC")) (.assign (.var (.name "c")) (.str "XID_Continue")) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "p"))) (.str "XIDS")) (.assign (.var (.name "c")) (.str "XID_Start")) (.seq []) false), (.return_ (.ref (.var (.name "c"))))])
}

def corpusFunc_2918 : Func :=
{
  main := false,
  kind := .absOp,
  name := "UnicodeMatchPropertyValue",
  params := [{ name := "p", ty := corpusType_289, optional := false }, { name := "v", ty := corpusType_289, optional := false }],
  retTy := corpusType_884,
  body := (.seq [(.assert (.yet "_p_ is a canonical, unaliased <emu-not-ref>Unicode property name</emu-not-ref> listed in the “<emu-not-ref>Canonical property name</emu-not-ref>” column of <emu-xref href=\"#table-nonbinary-unicode-properties\"></emu-xref>")), (.assert (.yet "_v_ is a property value or property value alias for the Unicode property _p_ listed in <a href=\"https://unicode.org/Public/UCD/latest/ucd/PropertyValueAliases.txt\"><code>PropertyValueAliases.txt</code></a>")), (.expr (.yet "Let _value_ be the canonical property value of _v_ as given in the “Canonical property value” column of the corresponding row.")), (.expr (.yet "Return the List of Unicode code points _value_."))])
}

def corpusFunc_2919 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnicodePropertyValueExpression[0,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_885, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.let_ "ps" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.call (.temp 0) (.clo "UnicodeMatchProperty" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "ps")))]), (.let_ "p" (.ref (.var (.temp 0)))), (.assert (.yet "_p_ is a <emu-not-ref>Unicode property name</emu-not-ref> or property alias listed in the “<emu-not-ref>Property name and aliases</emu-not-ref>” column of <emu-xref href=\"#table-nonbinary-unicode-properties\"></emu-xref>")), (.let_ "vs" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))))), (.call (.temp 1) (.clo "UnicodeMatchPropertyValue" []) [(.ref (.var (.name "p"))), (.ref (.var (.name "vs")))]), (.let_ "v" (.ref (.var (.temp 1)))), (.expr (.yet "Let _A_ be the CharSet containing all Unicode code points whose character database definition includes the property _p_ with value _v_.")), (.call (.temp 2) (.clo "MaybeSimpleCaseFolding" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "A")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2920 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnicodePropertyValueExpression[0,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_885, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2921 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnicodePropertyValueExpression[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_886, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.let_ "s" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.if_ (.yet "UnicodeMatchPropertyValue(`General_Category`, _s_) is a Unicode property value or property value alias for the General_Category (gc) property listed in <a href=\"https://unicode.org/Public/UCD/latest/ucd/PropertyValueAliases.txt\"><code>PropertyValueAliases.txt</code></a>") (.seq [(.expr (.yet "Return the CharSet containing all Unicode code points whose character database definition includes the property “General_Category” with value _s_."))]) (.seq []) false), (.call (.temp 0) (.clo "UnicodeMatchProperty" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "s")))]), (.let_ "p" (.ref (.var (.temp 0)))), (.assert (.yet "_p_ is a binary Unicode property or binary property alias listed in the “<emu-not-ref>Property name and aliases</emu-not-ref>” column of <emu-xref href=\"#table-binary-unicode-properties\"></emu-xref>, or a binary Unicode property of strings listed in the “<emu-not-ref>Property name</emu-not-ref>” column of <emu-xref href=\"#table-binary-unicode-properties-of-strings\"></emu-xref>")), (.expr (.yet "Let _A_ be the CharSet containing all CharSetElements whose character database definition includes the property _p_ with value “True”.")), (.call (.temp 1) (.clo "MaybeSimpleCaseFolding" []) [(.ref (.var (.name "rer"))), (.ref (.var (.name "A")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2922 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UnicodePropertyValueExpression[1,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_886, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.contains (.list [(.str "Basic_Emoji"), (.str "Emoji_Keycap_Sequence"), (.str "RGI_Emoji_Modifier_Sequence"), (.str "RGI_Emoji_Flag_Sequence"), (.str "RGI_Emoji_Tag_Sequence"), (.str "RGI_Emoji_ZWJ_Sequence"), (.str "RGI_Emoji")]) (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))) (.return_ (.bool true)) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2923 : Func :=
{
  main := false,
  kind := .absOp,
  name := "UpdateEmpty",
  params := [{ name := "completionRecord", ty := corpusType_4, optional := false }, { name := "value", ty := corpusType_659, optional := false }],
  retTy := corpusType_4,
  body := (.seq [(.assert (.binary .or (.unary .not (.binary .or (.typeCheck (.ref (.var (.name "completionRecord"))) corpusType_118) (.typeCheck (.ref (.var (.name "completionRecord"))) corpusType_167))) (.unary .not (.binary .eq (.ref (.field (.var (.name "completionRecord")) (.str "Value"))) (.enum "empty"))))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "completionRecord")) (.str "Value"))) (.enum "empty"))) (.seq [(.assert (.typeCheck (.ref (.var (.name "completionRecord"))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.name "completionRecord"))) corpusType_5) (.return_ (.ref (.var (.name "completionRecord")))) (.return_ (.ref (.var (.name "completionRecord")))) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.record "CompletionRecord" [("Type", (.ref (.field (.var (.name "completionRecord")) (.str "Type")))), ("Value", (.ref (.var (.name "value")))), ("Target", (.ref (.field (.var (.name "completionRecord")) (.str "Target"))))])), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2924 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_887, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2925 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_887, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lhs" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "AssignmentTargetType" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.enum "web-compat")) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "GetValue" []) [(.ref (.var (.name "lhs")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.call (.temp 5) (.clo "ToNumeric" []) [(.ref (.var (.temp 4)))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "oldValue" (.ref (.var (.temp 5)))), (.if_ (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_42) (.seq [(.call (.temp 6) (.clo "Number::add" []) [(.ref (.var (.name "oldValue"))), (.number (1.0 : Float))]), (.let_ "newValue" (.ref (.var (.temp 6))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_41)), (.call (.temp 7) (.clo "BigInt::add" []) [(.ref (.var (.name "oldValue"))), (.bigint 1)]), (.let_ "newValue" (.ref (.var (.temp 7))))]) false), (.call (.temp 8) (.clo "PutValue" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "newValue")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_4) (.return_ (.ref (.var (.name "oldValue")))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "oldValue")))]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_2926 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_887, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2927 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_887, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2928 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_888, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2929 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_888, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lhs" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "AssignmentTargetType" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.enum "web-compat")) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "GetValue" []) [(.ref (.var (.name "lhs")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.call (.temp 5) (.clo "ToNumeric" []) [(.ref (.var (.temp 4)))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "oldValue" (.ref (.var (.temp 5)))), (.if_ (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_42) (.seq [(.call (.temp 6) (.clo "Number::subtract" []) [(.ref (.var (.name "oldValue"))), (.number (1.0 : Float))]), (.let_ "newValue" (.ref (.var (.temp 6))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_41)), (.call (.temp 7) (.clo "BigInt::subtract" []) [(.ref (.var (.name "oldValue"))), (.bigint 1)]), (.let_ "newValue" (.ref (.var (.temp 7))))]) false), (.call (.temp 8) (.clo "PutValue" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "newValue")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_4) (.return_ (.ref (.var (.name "oldValue")))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "oldValue")))]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_2930 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_888, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2931 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[2,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_888, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2932 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[3,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_889, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2933 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[3,0].Evaluation",
  params := [{ name := "this", ty := corpusType_889, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "expr" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "AssignmentTargetType" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.enum "web-compat")) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "GetValue" []) [(.ref (.var (.name "expr")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.call (.temp 5) (.clo "ToNumeric" []) [(.ref (.var (.temp 4)))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "oldValue" (.ref (.var (.temp 5)))), (.if_ (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_42) (.seq [(.call (.temp 6) (.clo "Number::add" []) [(.ref (.var (.name "oldValue"))), (.number (1.0 : Float))]), (.let_ "newValue" (.ref (.var (.temp 6))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_41)), (.call (.temp 7) (.clo "BigInt::add" []) [(.ref (.var (.name "oldValue"))), (.bigint 1)]), (.let_ "newValue" (.ref (.var (.temp 7))))]) false), (.call (.temp 8) (.clo "PutValue" []) [(.ref (.var (.name "expr"))), (.ref (.var (.name "newValue")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "newValue"))) corpusType_4) (.return_ (.ref (.var (.name "newValue")))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "newValue")))]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_2934 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_889, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2935 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[3,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_889, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2936 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[4,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_890, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2937 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[4,0].Evaluation",
  params := [{ name := "this", ty := corpusType_890, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "expr" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "AssignmentTargetType" []), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.enum "web-compat")) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%ReferenceError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "GetValue" []) [(.ref (.var (.name "expr")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.call (.temp 5) (.clo "ToNumeric" []) [(.ref (.var (.temp 4)))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "oldValue" (.ref (.var (.temp 5)))), (.if_ (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_42) (.seq [(.call (.temp 6) (.clo "Number::subtract" []) [(.ref (.var (.name "oldValue"))), (.number (1.0 : Float))]), (.let_ "newValue" (.ref (.var (.temp 6))))]) (.seq [(.assert (.typeCheck (.ref (.var (.name "oldValue"))) corpusType_41)), (.call (.temp 7) (.clo "BigInt::subtract" []) [(.ref (.var (.name "oldValue"))), (.bigint 1)]), (.let_ "newValue" (.ref (.var (.temp 7))))]) false), (.call (.temp 8) (.clo "PutValue" []) [(.ref (.var (.name "expr"))), (.ref (.var (.name "newValue")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "newValue"))) corpusType_4) (.return_ (.ref (.var (.name "newValue")))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "newValue")))]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_2938 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[4,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_890, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2939 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "UpdateExpression[4,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_890, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2940 : Func :=
{
  main := false,
  kind := .absOp,
  name := "UpdateModifiers",
  params := [{ name := "rer", ty := corpusType_25, optional := false }, { name := "add", ty := corpusType_21, optional := false }, { name := "remove", ty := corpusType_21, optional := false }],
  retTy := corpusType_25,
  body := (.seq [(.assert (.yet "_add_ and _remove_ have no elements in common")), (.let_ "ignoreCase" (.ref (.field (.var (.name "rer")) (.str "IgnoreCase")))), (.let_ "multiline" (.ref (.field (.var (.name "rer")) (.str "Multiline")))), (.let_ "dotAll" (.ref (.field (.var (.name "rer")) (.str "DotAll")))), (.let_ "unicode" (.ref (.field (.var (.name "rer")) (.str "Unicode")))), (.let_ "unicodeSets" (.ref (.field (.var (.name "rer")) (.str "UnicodeSets")))), (.let_ "capturingGroupsCount" (.ref (.field (.var (.name "rer")) (.str "CapturingGroupsCount")))), (.if_ (.contains (.ref (.var (.name "remove"))) (.str "i")) (.seq [(.assign (.var (.name "ignoreCase")) (.bool false))]) (.seq [(.if_ (.contains (.ref (.var (.name "add"))) (.str "i")) (.seq [(.assign (.var (.name "ignoreCase")) (.bool true))]) (.seq []) false)]) false), (.if_ (.contains (.ref (.var (.name "remove"))) (.str "m")) (.seq [(.assign (.var (.name "multiline")) (.bool false))]) (.seq [(.if_ (.contains (.ref (.var (.name "add"))) (.str "m")) (.seq [(.assign (.var (.name "multiline")) (.bool true))]) (.seq []) false)]) false), (.if_ (.contains (.ref (.var (.name "remove"))) (.str "s")) (.seq [(.assign (.var (.name "dotAll")) (.bool false))]) (.seq [(.if_ (.contains (.ref (.var (.name "add"))) (.str "s")) (.seq [(.assign (.var (.name "dotAll")) (.bool true))]) (.seq []) false)]) false), (.return_ (.record "RegExpRecord" [("IgnoreCase", (.ref (.var (.name "ignoreCase")))), ("Multiline", (.ref (.var (.name "multiline")))), ("DotAll", (.ref (.var (.name "dotAll")))), ("Unicode", (.ref (.var (.name "unicode")))), ("UnicodeSets", (.ref (.var (.name "unicodeSets")))), ("CapturingGroupsCount", (.ref (.var (.name "capturingGroupsCount"))))]))])
}

def corpusFunc_2941 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ValidateAndApplyPropertyDescriptor",
  params := [{ name := "O", ty := corpusType_460, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "extensible", ty := corpusType_19, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }, { name := "current", ty := corpusType_459, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.assert (.typeCheck (.ref (.var (.name "P"))) corpusType_91)), (.if_ (.binary .eq (.ref (.var (.name "current"))) .undef) (.seq [(.if_ (.binary .eq (.ref (.var (.name "extensible"))) (.bool false)) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "O"))) .undef) (.seq [(.return_ (.bool true))]) (.seq []) false), (.call (.temp 0) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "Desc")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.let_ "ap" (.record "PropertyDescriptor" [])), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Get")))) (.assign (.field (.var (.name "ap")) (.str "Get")) .undef) (.assign (.field (.var (.name "ap")) (.str "Get")) (.ref (.field (.var (.name "Desc")) (.str "Get")))) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Set")))) (.assign (.field (.var (.name "ap")) (.str "Set")) .undef) (.assign (.field (.var (.name "ap")) (.str "Set")) (.ref (.field (.var (.name "Desc")) (.str "Set")))) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Enumerable")))) (.assign (.field (.var (.name "ap")) (.str "Enumerable")) (.bool false)) (.assign (.field (.var (.name "ap")) (.str "Enumerable")) (.ref (.field (.var (.name "Desc")) (.str "Enumerable")))) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Configurable")))) (.assign (.field (.var (.name "ap")) (.str "Configurable")) (.bool false)) (.assign (.field (.var (.name "ap")) (.str "Configurable")) (.ref (.field (.var (.name "Desc")) (.str "Configurable")))) false), (.assign (.field (.field (.var (.name "O")) (.str "__MAP__")) (.ref (.var (.name "P")))) (.ref (.var (.name "ap"))))]) (.seq [(.let_ "dp" (.record "PropertyDescriptor" [])), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Value")))) (.assign (.field (.var (.name "dp")) (.str "Value")) .undef) (.assign (.field (.var (.name "dp")) (.str "Value")) (.ref (.field (.var (.name "Desc")) (.str "Value")))) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Writable")))) (.assign (.field (.var (.name "dp")) (.str "Writable")) (.bool false)) (.assign (.field (.var (.name "dp")) (.str "Writable")) (.ref (.field (.var (.name "Desc")) (.str "Writable")))) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Enumerable")))) (.assign (.field (.var (.name "dp")) (.str "Enumerable")) (.bool false)) (.assign (.field (.var (.name "dp")) (.str "Enumerable")) (.ref (.field (.var (.name "Desc")) (.str "Enumerable")))) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Configurable")))) (.assign (.field (.var (.name "dp")) (.str "Configurable")) (.bool false)) (.assign (.field (.var (.name "dp")) (.str "Configurable")) (.ref (.field (.var (.name "Desc")) (.str "Configurable")))) false), (.assign (.field (.field (.var (.name "O")) (.str "__MAP__")) (.ref (.var (.name "P")))) (.ref (.var (.name "dp"))))]) false), (.return_ (.bool true))]) (.seq []) false), (.assert (.binary .or (.binary .and (.binary .and (.binary .and (.exists (.field (.var (.name "current")) (.str "Value"))) (.exists (.field (.var (.name "current")) (.str "Writable")))) (.exists (.field (.var (.name "current")) (.str "Enumerable")))) (.exists (.field (.var (.name "current")) (.str "Configurable")))) (.binary .and (.binary .and (.binary .and (.exists (.field (.var (.name "current")) (.str "Get"))) (.exists (.field (.var (.name "current")) (.str "Set")))) (.exists (.field (.var (.name "current")) (.str "Enumerable")))) (.exists (.field (.var (.name "current")) (.str "Configurable")))))), (.let_ "descKeys" (.keys (.ref (.var (.name "Desc"))) false)), (.if_ (.binary .eq (.sizeOf (.ref (.var (.name "descKeys")))) (.math { num := 0, den := 1 })) (.return_ (.bool true)) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "current")) (.str "Configurable"))) (.bool false)) (.seq [(.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Configurable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Configurable"))) (.bool true))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Enumerable"))) (.unary .not (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Enumerable"))) (.ref (.field (.var (.name "current")) (.str "Enumerable")))))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.call (.temp 2) (.clo "IsGenericDescriptor" []) [(.ref (.var (.name "Desc")))]), (.assign (.var (.temp 1)) (.binary .eq (.ref (.var (.temp 2))) (.bool false))), (.if_ (.ref (.var (.temp 1))) (.seq [(.call (.temp 3) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "Desc")))]), (.call (.temp 4) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "current")))]), (.assign (.var (.temp 1)) (.unary .not (.binary .eq (.ref (.var (.temp 3))) (.ref (.var (.temp 4))))))]) (.seq []) false), (.if_ (.ref (.var (.temp 1))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.call (.temp 5) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "current")))]), (.if_ (.binary .eq (.ref (.var (.temp 5))) (.bool true)) (.seq [(.assign (.var (.temp 6)) (.exists (.field (.var (.name "Desc")) (.str "Get")))), (.if_ (.ref (.var (.temp 6))) (.seq [(.call (.temp 7) (.clo "SameValue" []) [(.ref (.field (.var (.name "Desc")) (.str "Get"))), (.ref (.field (.var (.name "current")) (.str "Get")))]), (.assign (.var (.temp 6)) (.binary .eq (.ref (.var (.temp 7))) (.bool false)))]) (.seq []) false), (.if_ (.ref (.var (.temp 6))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.assign (.var (.temp 8)) (.exists (.field (.var (.name "Desc")) (.str "Set")))), (.if_ (.ref (.var (.temp 8))) (.seq [(.call (.temp 9) (.clo "SameValue" []) [(.ref (.field (.var (.name "Desc")) (.str "Set"))), (.ref (.field (.var (.name "current")) (.str "Set")))]), (.assign (.var (.temp 8)) (.binary .eq (.ref (.var (.temp 9))) (.bool false)))]) (.seq []) false), (.if_ (.ref (.var (.temp 8))) (.seq [(.return_ (.bool false))]) (.seq []) false)]) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "current")) (.str "Writable"))) (.bool false)) (.seq [(.if_ (.binary .and (.exists (.field (.var (.name "Desc")) (.str "Writable"))) (.binary .eq (.ref (.field (.var (.name "Desc")) (.str "Writable"))) (.bool true))) (.seq [(.return_ (.bool false))]) (.seq []) false), .nop, (.if_ (.exists (.field (.var (.name "Desc")) (.str "Value"))) (.seq [(.call (.temp 10) (.clo "SameValue" []) [(.ref (.field (.var (.name "Desc")) (.str "Value"))), (.ref (.field (.var (.name "current")) (.str "Value")))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false)]) (.seq []) false)]) false)]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "O"))) .undef)) (.seq [(.call (.temp 12) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "current")))]), (.assign (.var (.temp 11)) (.binary .eq (.ref (.var (.temp 12))) (.bool true))), (.if_ (.ref (.var (.temp 11))) (.seq [(.call (.temp 13) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "Desc")))]), (.assign (.var (.temp 11)) (.binary .eq (.ref (.var (.temp 13))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 11))) (.seq [(.if_ (.exists (.field (.var (.name "Desc")) (.str "Configurable"))) (.seq [(.let_ "configurable" (.ref (.field (.var (.name "Desc")) (.str "Configurable"))))]) (.seq [(.let_ "configurable" (.ref (.field (.var (.name "current")) (.str "Configurable"))))]) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Enumerable"))) (.seq [(.let_ "enumerable" (.ref (.field (.var (.name "Desc")) (.str "Enumerable"))))]) (.seq [(.let_ "enumerable" (.ref (.field (.var (.name "current")) (.str "Enumerable"))))]) false), (.let_ "ap2" (.record "PropertyDescriptor" [("Configurable", (.ref (.var (.name "configurable")))), ("Enumerable", (.ref (.var (.name "enumerable"))))])), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Get")))) (.assign (.field (.var (.name "ap2")) (.str "Get")) .undef) (.assign (.field (.var (.name "ap2")) (.str "Get")) (.ref (.field (.var (.name "Desc")) (.str "Get")))) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Set")))) (.assign (.field (.var (.name "ap2")) (.str "Set")) .undef) (.assign (.field (.var (.name "ap2")) (.str "Set")) (.ref (.field (.var (.name "Desc")) (.str "Set")))) false), (.assign (.field (.field (.var (.name "O")) (.str "__MAP__")) (.ref (.var (.name "P")))) (.ref (.var (.name "ap2"))))]) (.seq [(.call (.temp 15) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "current")))]), (.assign (.var (.temp 14)) (.binary .eq (.ref (.var (.temp 15))) (.bool true))), (.if_ (.ref (.var (.temp 14))) (.seq [(.call (.temp 16) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "Desc")))]), (.assign (.var (.temp 14)) (.binary .eq (.ref (.var (.temp 16))) (.bool true)))]) (.seq []) false), (.if_ (.ref (.var (.temp 14))) (.seq [(.if_ (.exists (.field (.var (.name "Desc")) (.str "Configurable"))) (.seq [(.let_ "configurable" (.ref (.field (.var (.name "Desc")) (.str "Configurable"))))]) (.seq [(.let_ "configurable" (.ref (.field (.var (.name "current")) (.str "Configurable"))))]) false), (.if_ (.exists (.field (.var (.name "Desc")) (.str "Enumerable"))) (.seq [(.let_ "enumerable" (.ref (.field (.var (.name "Desc")) (.str "Enumerable"))))]) (.seq [(.let_ "enumerable" (.ref (.field (.var (.name "current")) (.str "Enumerable"))))]) false), (.let_ "dp2" (.record "PropertyDescriptor" [("Configurable", (.ref (.var (.name "configurable")))), ("Enumerable", (.ref (.var (.name "enumerable"))))])), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Value")))) (.assign (.field (.var (.name "dp2")) (.str "Value")) .undef) (.assign (.field (.var (.name "dp2")) (.str "Value")) (.ref (.field (.var (.name "Desc")) (.str "Value")))) false), (.if_ (.unary .not (.exists (.field (.var (.name "Desc")) (.str "Writable")))) (.assign (.field (.var (.name "dp2")) (.str "Writable")) (.bool false)) (.assign (.field (.var (.name "dp2")) (.str "Writable")) (.ref (.field (.var (.name "Desc")) (.str "Writable")))) false), (.assign (.field (.field (.var (.name "O")) (.str "__MAP__")) (.ref (.var (.name "P")))) (.ref (.var (.name "dp2"))))]) (.seq [(.let_ "fields" (.keys (.ref (.var (.name "Desc"))) false)), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.sizeOf (.ref (.var (.name "fields"))))) (.seq [(.let_ "f" (.ref (.field (.var (.name "fields")) (.ref (.var (.name "idx")))))), (.assign (.field (.field (.field (.var (.name "O")) (.str "__MAP__")) (.ref (.var (.name "P")))) (.ref (.var (.name "f")))) (.ref (.field (.var (.name "Desc")) (.ref (.var (.name "f")))))), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))]))]) false)]) false)]) (.seq []) false), (.return_ (.bool true))])
}

def corpusFunc_2942 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ValidateAtomicAccess",
  params := [{ name := "taRecord", ty := corpusType_575, optional := false }, { name := "requestIndex", ty := corpusType_11, optional := false }],
  retTy := corpusType_891,
  body := (.seq [(.call (.temp 0) (.clo "TypedArrayLength" []) [(.ref (.var (.name "taRecord")))]), (.let_ "length" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToIndex" []) [(.ref (.var (.name "requestIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "accessIndex" (.ref (.var (.temp 1)))), (.assert (.unary .not (.binary .lt (.ref (.var (.name "accessIndex"))) (.math { num := 0, den := 1 })))), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "accessIndex"))) (.ref (.var (.name "length"))))) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.let_ "typedArray" (.ref (.field (.var (.name "taRecord")) (.str "Object")))), (.call (.temp 4) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "typedArray")))]), (.let_ "elementSize" (.ref (.var (.temp 4)))), (.let_ "offset" (.ref (.field (.var (.name "typedArray")) (.str "ByteOffset")))), (.assign (.var (.temp 5)) (.binary .add (.binary .mul (.ref (.var (.name "accessIndex"))) (.ref (.var (.name "elementSize")))) (.ref (.var (.name "offset"))))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2943 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ValidateAtomicAccessOnIntegerTypedArray",
  params := [{ name := "typedArray", ty := corpusType_11, optional := false }, { name := "requestIndex", ty := corpusType_11, optional := false }],
  retTy := corpusType_891,
  body := (.seq [(.call (.temp 0) (.clo "ValidateIntegerTypedArray" []) [(.ref (.var (.name "typedArray"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "taRecord" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ValidateAtomicAccess" []) [(.ref (.var (.name "taRecord"))), (.ref (.var (.name "requestIndex")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2944 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ValidateIntegerTypedArray",
  params := [{ name := "typedArray", ty := corpusType_11, optional := false }, { name := "waitable", ty := corpusType_19, optional := false }],
  retTy := corpusType_892,
  body := (.seq [(.call (.temp 0) (.clo "ValidateTypedArray" []) [(.ref (.var (.name "typedArray"))), (.enum "unordered")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "taRecord" (.ref (.var (.temp 0)))), .nop, (.if_ (.binary .eq (.ref (.var (.name "waitable"))) (.bool true)) (.seq [(.if_ (.unary .not (.binary .or (.binary .eq (.ref (.field (.var (.name "typedArray")) (.str "TypedArrayName"))) (.str "Int32Array")) (.binary .eq (.ref (.field (.var (.name "typedArray")) (.str "TypedArrayName"))) (.str "BigInt64Array")))) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false)]) (.seq [(.call (.temp 3) (.clo "TypedArrayElementType" []) [(.ref (.var (.name "typedArray")))]), (.let_ "type" (.ref (.var (.temp 3)))), (.call (.temp 5) (.clo "IsUnclampedIntegerElementType" []) [(.ref (.var (.name "type")))]), (.assign (.var (.temp 4)) (.binary .eq (.ref (.var (.temp 5))) (.bool false))), (.if_ (.ref (.var (.temp 4))) (.seq [(.call (.temp 6) (.clo "IsBigIntElementType" []) [(.ref (.var (.name "type")))]), (.assign (.var (.temp 4)) (.binary .eq (.ref (.var (.temp 6))) (.bool false)))]) (.seq []) false), (.if_ (.ref (.var (.temp 4))) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false)]) false), (.if_ (.typeCheck (.ref (.var (.name "taRecord"))) corpusType_4) (.return_ (.ref (.var (.name "taRecord")))) (.seq []) false), (.call (.temp 9) (.clo "NormalCompletion" []) [(.ref (.var (.name "taRecord")))]), (.return_ (.ref (.var (.temp 9))))])
}

def corpusFunc_2945 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ValidateNonRevokedProxy",
  params := [{ name := "proxy", ty := corpusType_480, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "proxy")) (.str "ProxyTarget"))) .null) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assert (.unary .not (.binary .eq (.ref (.field (.var (.name "proxy")) (.str "ProxyHandler"))) .null))), (.call (.temp 2) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2946 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ValidateTypedArray",
  params := [{ name := "O", ty := corpusType_11, optional := false }, { name := "order", ty := corpusType_59, optional := false }],
  retTy := corpusType_892,
  body := (.seq [(.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "O"))), (.str "TypedArrayName")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assert (.exists (.field (.var (.name "O")) (.str "ViewedArrayBuffer")))), (.call (.temp 1) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "order")))]), (.let_ "taRecord" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.call (.temp 3) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 4) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.if_ (.typeCheck (.ref (.var (.name "taRecord"))) corpusType_4) (.return_ (.ref (.var (.name "taRecord")))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.name "taRecord")))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2947 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ValidateUint8Array",
  params := [{ name := "ta", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "ta"))), (.str "TypedArrayName")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "ta")) (.str "TypedArrayName"))) (.str "Uint8Array"))) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2948 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ValueOfReadEvent",
  params := [{ name := "execution", ty := corpusType_303, optional := false }, { name := "R", ty := corpusType_893, optional := false }],
  retTy := corpusType_155,
  body := (.seq [(.expr (.yet "Let _Ws_ be reads-bytes-from(_R_) in _execution_.")), (.assert (.yet "_Ws_ is a List of WriteSharedMemory or ReadModifyWriteSharedMemory events with length equal to _R_.[[ElementSize]]")), (.call (.temp 0) (.clo "ComposeWriteEventBytes" []) [(.ref (.var (.name "execution"))), (.ref (.field (.var (.name "R")) (.str "ByteIndex"))), (.ref (.var (.name "Ws")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2949 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableDeclarationList[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_894, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]))])
}

def corpusFunc_2950 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableDeclarationList[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_895, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2951 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableDeclarationList[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_895, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2952 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableDeclarationList[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_895, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.list [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))])])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2953 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableDeclaration[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_896, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2954 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableDeclaration[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_896, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2955 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableDeclaration[0,1].BoundNames",
  params := [{ name := "this", ty := corpusType_896, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2956 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableDeclaration[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_896, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "bindingId" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lhs" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsAnonymousFunctionDefinition" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "NamedEvaluation" [(.ref (.var (.name "bindingId")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 3))))]) (.seq [(.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "rhs" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "GetValue" []) [(.ref (.var (.name "rhs")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 5))))]) false), (.call (.temp 6) (.clo "PutValue" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_2957 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableDeclaration[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_897, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2958 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableDeclaration[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_897, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "rhs" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "rhs")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingInitialization" [(.ref (.var (.name "rVal"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2959 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_898, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2960 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "VariableStatement[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_898, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2961 : Func :=
{
  main := false,
  kind := .absOp,
  name := "WeakRefDeref",
  params := [{ name := "weakRef", ty := corpusType_899, optional := false }],
  retTy := corpusType_11,
  body := (.seq [(.let_ "target" (.ref (.field (.var (.name "weakRef")) (.str "WeakRefTarget")))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "target"))) (.enum "empty"))) (.seq [(.call (.temp 0) (.clo "AddToKeptObjects" []) [(.ref (.var (.name "target")))]), (.return_ (.ref (.var (.name "target"))))]) (.seq []) false), (.return_ .undef)])
}

def corpusFunc_2962 : Func :=
{
  main := false,
  kind := .absOp,
  name := "WeekDay",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_900,
  body := (.seq [(.call (.temp 0) (.clo "Day" []) [(.ref (.var (.name "t")))]), (.return_ (.convert .toNumber (.binary .mod (.convert .toMath (.binary .add (.ref (.var (.temp 0))) (.number (4.0 : Float)))) (.math { num := 7, den := 1 }))))])
}

def corpusFunc_2963 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WhileStatement[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_901, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2964 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WhileStatement[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_901, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2965 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WhileStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_901, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2966 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WhileStatement[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_901, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2967 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WhileStatement[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_901, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2968 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WhileStatement[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_901, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2969 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WhileStatement[0,0].WhileLoopEvaluation",
  params := [{ name := "this", ty := corpusType_901, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.let_ "V" .undef), (.while_ (.bool true) (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "exprValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.name "exprValue")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool false)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "V"))) corpusType_4) (.return_ (.ref (.var (.name "V")))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.name "V")))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.let_ "stmtResult" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "LoopContinues" []) [(.ref (.var (.name "stmtResult"))), (.ref (.var (.name "labelSet")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool false)) (.seq [(.call (.temp 7) (.clo "UpdateEmpty" []) [(.ref (.var (.name "stmtResult"))), (.ref (.var (.name "V")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "stmtResult")) (.str "Value"))) (.enum "empty"))) (.seq [(.assign (.var (.name "V")) (.ref (.field (.var (.name "stmtResult")) (.str "Value"))))]) (.seq []) false)]))])
}

def corpusFunc_2970 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithClause[0,0].WithClauseToAttributes",
  params := [{ name := "this", ty := corpusType_902, optional := false }],
  retTy := corpusType_27,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2971 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithClause[1,0].WithClauseToAttributes",
  params := [{ name := "this", ty := corpusType_903, optional := false }],
  retTy := corpusType_27,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "WithClauseToAttributes" []), (.let_ "attributes" (.ref (.var (.temp 0)))), (.expr (.yet "Sort _attributes_ according to the lexicographic order of their [[Key]] field, treating the value of each such field as a sequence of UTF-16 code unit values. NOTE: This sorting is observable only in that hosts are prohibited from changing behaviour based on the order in which attributes are enumerated.")), (.return_ (.ref (.var (.name "attributes"))))])
}

def corpusFunc_2972 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithEntries[0,0].WithClauseToAttributes",
  params := [{ name := "this", ty := corpusType_904, optional := false }],
  retTy := corpusType_27,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.let_ "key" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "SV" []), (.let_ "entry" (.record "ImportAttributeRecord" [("Key", (.ref (.var (.name "key")))), ("Value", (.ref (.var (.temp 1))))])), (.return_ (.list [(.ref (.var (.name "entry")))]))])
}

def corpusFunc_2973 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithEntries[1,0].WithClauseToAttributes",
  params := [{ name := "this", ty := corpusType_905, optional := false }],
  retTy := corpusType_27,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropName" []), (.let_ "key" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "SV" []), (.let_ "entry" (.record "ImportAttributeRecord" [("Key", (.ref (.var (.name "key")))), ("Value", (.ref (.var (.temp 1))))])), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "WithClauseToAttributes" []), (.let_ "rest" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.list [(.ref (.var (.name "entry")))]), (.ref (.var (.name "rest")))])]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2974 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithStatement[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_906, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2975 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithStatement[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_906, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2976 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_906, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2977 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_906, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "val" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "val")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "ToObject" []) [(.ref (.var (.temp 1)))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "obj" (.ref (.var (.temp 2)))), (.let_ "oldEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 3) (.clo "NewObjectEnvironment" []) [(.ref (.var (.name "obj"))), (.bool true), (.ref (.var (.name "oldEnv")))]), (.let_ "newEnv" (.ref (.var (.temp 3)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "newEnv")))), (.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.let_ "C" (.ref (.var (.temp 5)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.call (.temp 6) (.clo "UpdateEmpty" []) [(.ref (.var (.name "C"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)])
}

def corpusFunc_2978 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithStatement[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_906, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2979 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithStatement[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_906, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2980 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "WithStatement[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_906, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2981 : Func :=
{
  main := false,
  kind := .absOp,
  name := "WordCharacters",
  params := [{ name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.expr (.yet "Let _basicWordChars_ be the CharSet containing every character in the ASCII word characters.")), (.expr (.yet "Let _extraWordChars_ be the CharSet containing all characters _c_ such that _c_ is not in _basicWordChars_ but Canonicalize(_rer_, _c_) is in _basicWordChars_.")), (.assert (.yet "_extraWordChars_ is empty unless HasEitherUnicodeFlag(_rer_) is *true* and _rer_.[[IgnoreCase]] is *true*")), (.expr (.yet "Return the union of _basicWordChars_ and _extraWordChars_."))])
}

def corpusFunc_2982 : Func :=
{
  main := false,
  kind := .absOp,
  name := "YearFromTime",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.expr (.yet "Return the largest integral Number _y_ (closest to +∞) such that TimeFromYear(_y_) ≤ _t_."))])
}

def corpusFunc_2983 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Yield",
  params := [{ name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.call (.temp 0) (.clo "GetGeneratorKind" []) []), (.let_ "generatorKind" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "async")) (.seq [(.call (.temp 1) (.clo "Await" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "AsyncGeneratorYield" []) [(.ref (.var (.temp 1)))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.call (.temp 3) (.clo "CreateIteratorResultObject" []) [(.ref (.var (.name "value"))), (.bool false)]), (.call (.temp 4) (.clo "GeneratorYield" []) [(.ref (.var (.temp 3)))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_2984 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "YieldExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_907, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "Yield" []) [.undef]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2985 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "YieldExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_908, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "Yield" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2986 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "YieldExpression[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_909, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "GetGeneratorKind" []) []), (.let_ "generatorKind" (.ref (.var (.temp 0)))), (.assert (.binary .or (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "sync")) (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "async")))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetIterator" []) [(.ref (.var (.name "value"))), (.ref (.var (.name "generatorKind")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "iteratorRecord" (.ref (.var (.temp 3)))), (.let_ "iterator" (.ref (.field (.var (.name "iteratorRecord")) (.str "Iterator")))), (.call (.temp 4) (.clo "NormalCompletion" []) [.undef]), (.let_ "received" (.ref (.var (.temp 4)))), (.while_ (.bool true) (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "received"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "received")) (.str "Type"))) (.enum "normal"))) (.seq [(.call (.temp 5) (.clo "Call" []) [(.ref (.field (.var (.name "iteratorRecord")) (.str "NextMethod"))), (.ref (.field (.var (.name "iteratorRecord")) (.str "Iterator"))), (.list [(.ref (.field (.var (.name "received")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "innerResult" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "async")) (.seq [(.call (.temp 6) (.clo "Await" []) [(.ref (.var (.name "innerResult")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.assign (.var (.name "innerResult")) (.ref (.var (.temp 6))))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_0)) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.call (.temp 9) (.clo "IteratorComplete" []) [(.ref (.var (.name "innerResult")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.let_ "done" (.ref (.var (.temp 9)))), (.if_ (.binary .eq (.ref (.var (.name "done"))) (.bool true)) (.seq [(.call (.temp 10) (.clo "IteratorValue" []) [(.ref (.var (.name "innerResult")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.return_ (.ref (.var (.temp 10)))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "async")) (.seq [(.call (.temp 11) (.clo "IteratorValue" []) [(.ref (.var (.name "innerResult")))]), (.assert (.typeCheck (.ref (.var (.temp 11))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_5) (.return_ (.ref (.var (.temp 11)))) (.assign (.var (.temp 11)) (.ref (.field (.var (.temp 11)) (.str "Value")))) false), (.call (.temp 12) (.clo "AsyncGeneratorYield" []) [(.ref (.var (.temp 11)))]), (.call (.temp 13) (.clo "Completion" []) [(.ref (.var (.temp 12)))]), (.assign (.var (.name "received")) (.ref (.var (.temp 13))))]) (.seq [(.call (.temp 14) (.clo "GeneratorYield" []) [(.ref (.var (.name "innerResult")))]), (.call (.temp 15) (.clo "Completion" []) [(.ref (.var (.temp 14)))]), (.assign (.var (.name "received")) (.ref (.var (.temp 15))))]) false)]) (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "received"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "received")) (.str "Type"))) (.enum "throw"))) (.seq [(.call (.temp 16) (.clo "GetMethod" []) [(.ref (.var (.name "iterator"))), (.str "throw")]), (.assert (.typeCheck (.ref (.var (.temp 16))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 16))) corpusType_5) (.return_ (.ref (.var (.temp 16)))) (.assign (.var (.temp 16)) (.ref (.field (.var (.temp 16)) (.str "Value")))) false), (.let_ "throw" (.ref (.var (.temp 16)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "throw"))) .undef)) (.seq [(.call (.temp 17) (.clo "Call" []) [(.ref (.var (.name "throw"))), (.ref (.var (.name "iterator"))), (.list [(.ref (.field (.var (.name "received")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_5) (.return_ (.ref (.var (.temp 17)))) (.assign (.var (.temp 17)) (.ref (.field (.var (.temp 17)) (.str "Value")))) false), (.let_ "innerResult" (.ref (.var (.temp 17)))), (.if_ (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "async")) (.seq [(.call (.temp 18) (.clo "Await" []) [(.ref (.var (.name "innerResult")))]), (.assert (.typeCheck (.ref (.var (.temp 18))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 18))) corpusType_5) (.return_ (.ref (.var (.temp 18)))) (.assign (.var (.temp 18)) (.ref (.field (.var (.temp 18)) (.str "Value")))) false), (.assign (.var (.name "innerResult")) (.ref (.var (.temp 18))))]) (.seq []) false), .nop, (.if_ (.unary .not (.typeCheck (.ref (.var (.name "innerResult"))) corpusType_0)) (.seq [(.call (.temp 19) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 20) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 19)))]), (.return_ (.ref (.var (.temp 20))))]) (.seq []) false), (.call (.temp 21) (.clo "IteratorComplete" []) [(.ref (.var (.name "innerResult")))]), (.assert (.typeCheck (.ref (.var (.temp 21))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 21))) corpusType_5) (.return_ (.ref (.var (.temp 21)))) (.assign (.var (.temp 21)) (.ref (.field (.var (.temp 21)) (.str "Value")))) false), (.let_ "done" (.ref (.var (.temp 21)))), (.if_ (.binary .eq (.ref (.var (.name "done"))) (.bool true)) (.seq [(.call (.temp 22) (.clo "IteratorValue" []) [(.ref (.var (.name "innerResult")))]), (.assert (.typeCheck (.ref (.var (.temp 22))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 22))) corpusType_5) (.return_ (.ref (.var (.temp 22)))) (.return_ (.ref (.var (.temp 22)))) false)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "async")) (.seq [(.call (.temp 23) (.clo "IteratorValue" []) [(.ref (.var (.name "innerResult")))]), (.assert (.typeCheck (.ref (.var (.temp 23))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 23))) corpusType_5) (.return_ (.ref (.var (.temp 23)))) (.assign (.var (.temp 23)) (.ref (.field (.var (.temp 23)) (.str "Value")))) false), (.call (.temp 24) (.clo "AsyncGeneratorYield" []) [(.ref (.var (.temp 23)))]), (.call (.temp 25) (.clo "Completion" []) [(.ref (.var (.temp 24)))]), (.assign (.var (.name "received")) (.ref (.var (.temp 25))))]) (.seq [(.call (.temp 26) (.clo "GeneratorYield" []) [(.ref (.var (.name "innerResult")))]), (.call (.temp 27) (.clo "Completion" []) [(.ref (.var (.temp 26)))]), (.assign (.var (.name "received")) (.ref (.var (.temp 27))))]) false)]) (.seq [.nop, (.call (.temp 28) (.clo "NormalCompletion" []) [(.enum "empty")]), (.let_ "closeCompletion" (.ref (.var (.temp 28)))), (.if_ (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "async")) (.seq [(.call (.temp 29) (.clo "AsyncIteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "closeCompletion")))]), (.assert (.typeCheck (.ref (.var (.temp 29))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 29))) corpusType_5) (.return_ (.ref (.var (.temp 29)))) (.assign (.var (.temp 29)) (.ref (.field (.var (.temp 29)) (.str "Value")))) false)]) (.seq [(.call (.temp 30) (.clo "IteratorClose" []) [(.ref (.var (.name "iteratorRecord"))), (.ref (.var (.name "closeCompletion")))]), (.assert (.typeCheck (.ref (.var (.temp 30))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 30))) corpusType_5) (.return_ (.ref (.var (.temp 30)))) (.assign (.var (.temp 30)) (.ref (.field (.var (.temp 30)) (.str "Value")))) false)]) false), .nop, (.call (.temp 31) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 32) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 31)))]), (.return_ (.ref (.var (.temp 32))))]) false)]) (.seq [(.assert (.binary .and (.typeCheck (.ref (.var (.name "received"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "received")) (.str "Type"))) (.enum "return")))), (.call (.temp 33) (.clo "GetMethod" []) [(.ref (.var (.name "iterator"))), (.str "return")]), (.assert (.typeCheck (.ref (.var (.temp 33))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 33))) corpusType_5) (.return_ (.ref (.var (.temp 33)))) (.assign (.var (.temp 33)) (.ref (.field (.var (.temp 33)) (.str "Value")))) false), (.let_ "return" (.ref (.var (.temp 33)))), (.if_ (.binary .eq (.ref (.var (.name "return"))) .undef) (.seq [(.let_ "receivedValue" (.ref (.field (.var (.name "received")) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "async")) (.seq [(.call (.temp 34) (.clo "Await" []) [(.ref (.var (.name "receivedValue")))]), (.assert (.typeCheck (.ref (.var (.temp 34))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 34))) corpusType_5) (.return_ (.ref (.var (.temp 34)))) (.assign (.var (.temp 34)) (.ref (.field (.var (.temp 34)) (.str "Value")))) false), (.assign (.var (.name "receivedValue")) (.ref (.var (.temp 34))))]) (.seq []) false), (.call (.temp 35) (.clo "ReturnCompletion" []) [(.ref (.var (.name "receivedValue")))]), (.if_ (.typeCheck (.ref (.var (.temp 35))) corpusType_4) (.return_ (.ref (.var (.temp 35)))) (.seq []) false), (.call (.temp 36) (.clo "NormalCompletion" []) [(.ref (.var (.temp 35)))]), (.return_ (.ref (.var (.temp 36))))]) (.seq []) false), (.call (.temp 37) (.clo "Call" []) [(.ref (.var (.name "return"))), (.ref (.var (.name "iterator"))), (.list [(.ref (.field (.var (.name "received")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 37))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 37))) corpusType_5) (.return_ (.ref (.var (.temp 37)))) (.assign (.var (.temp 37)) (.ref (.field (.var (.temp 37)) (.str "Value")))) false), (.let_ "innerReturnResult" (.ref (.var (.temp 37)))), (.if_ (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "async")) (.seq [(.call (.temp 38) (.clo "Await" []) [(.ref (.var (.name "innerReturnResult")))]), (.assert (.typeCheck (.ref (.var (.temp 38))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 38))) corpusType_5) (.return_ (.ref (.var (.temp 38)))) (.assign (.var (.temp 38)) (.ref (.field (.var (.temp 38)) (.str "Value")))) false), (.assign (.var (.name "innerReturnResult")) (.ref (.var (.temp 38))))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "innerReturnResult"))) corpusType_0)) (.seq [(.call (.temp 39) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 40) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 39)))]), (.return_ (.ref (.var (.temp 40))))]) (.seq []) false), (.call (.temp 41) (.clo "IteratorComplete" []) [(.ref (.var (.name "innerReturnResult")))]), (.assert (.typeCheck (.ref (.var (.temp 41))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 41))) corpusType_5) (.return_ (.ref (.var (.temp 41)))) (.assign (.var (.temp 41)) (.ref (.field (.var (.temp 41)) (.str "Value")))) false), (.let_ "done" (.ref (.var (.temp 41)))), (.if_ (.binary .eq (.ref (.var (.name "done"))) (.bool true)) (.seq [(.call (.temp 42) (.clo "IteratorValue" []) [(.ref (.var (.name "innerReturnResult")))]), (.assert (.typeCheck (.ref (.var (.temp 42))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 42))) corpusType_5) (.return_ (.ref (.var (.temp 42)))) (.assign (.var (.temp 42)) (.ref (.field (.var (.temp 42)) (.str "Value")))) false), (.let_ "returnedValue" (.ref (.var (.temp 42)))), (.call (.temp 43) (.clo "ReturnCompletion" []) [(.ref (.var (.name "returnedValue")))]), (.if_ (.typeCheck (.ref (.var (.temp 43))) corpusType_4) (.return_ (.ref (.var (.temp 43)))) (.seq []) false), (.call (.temp 44) (.clo "NormalCompletion" []) [(.ref (.var (.temp 43)))]), (.return_ (.ref (.var (.temp 44))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "generatorKind"))) (.enum "async")) (.seq [(.call (.temp 45) (.clo "IteratorValue" []) [(.ref (.var (.name "innerReturnResult")))]), (.assert (.typeCheck (.ref (.var (.temp 45))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 45))) corpusType_5) (.return_ (.ref (.var (.temp 45)))) (.assign (.var (.temp 45)) (.ref (.field (.var (.temp 45)) (.str "Value")))) false), (.call (.temp 46) (.clo "AsyncGeneratorYield" []) [(.ref (.var (.temp 45)))]), (.call (.temp 47) (.clo "Completion" []) [(.ref (.var (.temp 46)))]), (.assign (.var (.name "received")) (.ref (.var (.temp 47))))]) (.seq [(.call (.temp 48) (.clo "GeneratorYield" []) [(.ref (.var (.name "innerReturnResult")))]), (.call (.temp 49) (.clo "Completion" []) [(.ref (.var (.temp 48)))]), (.assign (.var (.name "received")) (.ref (.var (.temp 49))))]) false)]) false)]) false)]))])
}

def corpusFunc_2987 : Func :=
{
  main := false,
  kind := .aux,
  name := "__APPEND_LIST__",
  params := [{ name := "to", ty := corpusType_910, optional := false }, { name := "from", ty := corpusType_910, optional := false }],
  retTy := corpusType_910,
  body := (.seq [(.let_ "i" (.math { num := 0, den := 1 })), (.let_ "len" (.sizeOf (.ref (.var (.name "from"))))), (.while_ (.binary .lt (.ref (.var (.name "i"))) (.ref (.var (.name "len")))) (.seq [(.push (.ref (.field (.var (.name "from")) (.ref (.var (.name "i"))))) (.ref (.var (.name "to"))) false), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "to"))))])
}

def corpusFunc_2988 : Func :=
{
  main := false,
  kind := .aux,
  name := "__CLAMP__",
  params := [{ name := "target", ty := corpusType_911, optional := false }, { name := "lower", ty := corpusType_166, optional := false }, { name := "upper", ty := corpusType_166, optional := false }],
  retTy := corpusType_166,
  body := (.seq [(.if_ (.binary .lt (.ref (.var (.name "target"))) (.ref (.var (.name "lower")))) (.return_ (.ref (.var (.name "lower")))) (.seq []) false), (.if_ (.binary .lt (.ref (.var (.name "upper"))) (.ref (.var (.name "target")))) (.return_ (.ref (.var (.name "upper")))) (.seq []) false), (.return_ (.ref (.var (.name "target"))))])
}

def corpusFunc_2989 : Func :=
{
  main := false,
  kind := .aux,
  name := "__FLAT_LIST__",
  params := [{ name := "lists", ty := corpusType_912, optional := false }],
  retTy := corpusType_910,
  body := (.seq [(.let_ "list" (.list [])), (.let_ "i" (.math { num := 0, den := 1 })), (.let_ "len" (.sizeOf (.ref (.var (.name "lists"))))), (.while_ (.binary .lt (.ref (.var (.name "i"))) (.ref (.var (.name "len")))) (.seq [(.call (.name "list") (.clo "__APPEND_LIST__" []) [(.ref (.var (.name "list"))), (.ref (.field (.var (.name "lists")) (.ref (.var (.name "i")))))]), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "list"))))])
}

def corpusFunc_2990 : Func :=
{
  main := false,
  kind := .aux,
  name := "__GET_ITEMS__",
  params := [{ name := "ast", ty := corpusType_114, optional := false }, { name := "target", ty := corpusType_71, optional := false }, { name := "parent", ty := corpusType_71, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.let_ "stack" (.list [(.ref (.var (.name "ast")))])), (.let_ "items" (.list [])), (.while_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "stack"))))) (.seq [(.pop (.name "ast") (.ref (.var (.name "stack"))) false), (.if_ (.instanceOf (.ref (.var (.name "ast"))) (.ref (.var (.name "target")))) (.push (.ref (.var (.name "ast"))) (.ref (.var (.name "items"))) false) (.if_ (.instanceOf (.ref (.var (.name "ast"))) (.ref (.var (.name "parent")))) (.seq [(.let_ "i" (.sizeOf (.ref (.var (.name "ast"))))), (.while_ (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "i")))) (.seq [(.assign (.var (.name "i")) (.binary .sub (.ref (.var (.name "i"))) (.math { num := 1, den := 1 }))), (.if_ (.exists (.field (.var (.name "ast")) (.ref (.var (.name "i"))))) (.push (.ref (.field (.var (.name "ast")) (.ref (.var (.name "i"))))) (.ref (.var (.name "stack"))) false) (.seq []) false)]))]) (.seq []) false) false)])), (.return_ (.ref (.var (.name "items"))))])
}

def corpusFunc_2991 : Func :=
{
  main := false,
  kind := .aux,
  name := "__GET_TYPED_ARRAY_INFO_FROM_TYPE__",
  params := [{ name := "type", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "keys" (.keys (.ref (.var (.global "TYPED_ARRAY"))) false)), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.sizeOf (.ref (.var (.name "keys"))))) (.seq [(.let_ "key" (.ref (.field (.var (.name "keys")) (.ref (.var (.name "idx")))))), (.let_ "obj" (.ref (.field (.var (.global "TYPED_ARRAY")) (.ref (.var (.name "key")))))), (.if_ (.binary .eq (.ref (.field (.var (.name "obj")) (.str "ElementType"))) (.ref (.var (.name "type")))) (.return_ (.ref (.var (.name "obj")))) (.seq []) false), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))]))])
}

def corpusFunc_2992 : Func :=
{
  main := false,
  kind := .aux,
  name := "__HAS_DUPLICATE__",
  params := [{ name := "list", ty := corpusType_910, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.let_ "i" (.math { num := 1, den := 1 })), (.let_ "len" (.sizeOf (.ref (.var (.name "list"))))), (.while_ (.binary .lt (.ref (.var (.name "i"))) (.ref (.var (.name "len")))) (.seq [(.let_ "j" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "j"))) (.ref (.var (.name "i")))) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "list")) (.ref (.var (.name "i"))))) (.ref (.field (.var (.name "list")) (.ref (.var (.name "j")))))) (.return_ (.bool true)) (.seq []) false), (.assign (.var (.name "j")) (.binary .add (.ref (.var (.name "j"))) (.math { num := 1, den := 1 })))])), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))])), (.return_ (.bool false))])
}

def corpusFunc_2993 : Func :=
{
  main := false,
  kind := .aux,
  name := "__IS_ARRAY_INDEX__",
  params := [{ name := "P", ty := corpusType_11, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.typeOf (.ref (.var (.name "P")))) (.ref (.var (.global "String")))) (.seq [(.call (.name "n") (.clo "CanonicalNumericIndexString" []) [(.ref (.var (.name "P")))]), (.if_ (.typeCheck (.ref (.var (.name "n"))) corpusType_342) (.seq [(.return_ (.binary .and (.unary .not (.binary .eq (.ref (.var (.name "n"))) (.number (-0.0 : Float)))) (.binary .and (.binary .lt (.number (-1.0 : Float)) (.ref (.var (.name "n")))) (.binary .lt (.ref (.var (.name "n"))) (.binary .sub (.binary .pow (.number (2.0 : Float)) (.number (32.0 : Float))) (.number (1.0 : Float)))))))]) (.seq []) false)]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2994 : Func :=
{
  main := false,
  kind := .aux,
  name := "__NEW_ERROR_OBJ__",
  params := [{ name := "proto", ty := corpusType_21, optional := false }],
  retTy := corpusType_913,
  body := (.seq [(.call (.name "obj") (.clo "__NEW_OBJ__" []) []), (.assign (.field (.var (.name "obj")) (.str "Prototype")) (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.ref (.var (.name "proto")))))), (.assign (.field (.var (.name "obj")) (.str "Extensible")) (.bool true)), (.assign (.field (.var (.name "obj")) (.str "ErrorData")) .undef), (.return_ (.ref (.var (.name "obj"))))])
}

def corpusFunc_2995 : Func :=
{
  main := false,
  kind := .aux,
  name := "__NEW_OBJ__",
  params := [],
  retTy := corpusType_0,
  body := (.seq [(.return_ (.record "Object" [("GetPrototypeOf", (.clo "Record[OrdinaryObject].GetPrototypeOf" [])), ("SetPrototypeOf", (.clo "Record[OrdinaryObject].SetPrototypeOf" [])), ("IsExtensible", (.clo "Record[OrdinaryObject].IsExtensible" [])), ("PreventExtensions", (.clo "Record[OrdinaryObject].PreventExtensions" [])), ("GetOwnProperty", (.clo "Record[OrdinaryObject].GetOwnProperty" [])), ("DefineOwnProperty", (.clo "Record[OrdinaryObject].DefineOwnProperty" [])), ("HasProperty", (.clo "Record[OrdinaryObject].HasProperty" [])), ("Get", (.clo "Record[OrdinaryObject].Get" [])), ("Set", (.clo "Record[OrdinaryObject].Set" [])), ("Delete", (.clo "Record[OrdinaryObject].Delete" [])), ("OwnPropertyKeys", (.clo "Record[OrdinaryObject].OwnPropertyKeys" [])), ("PrivateElements", (.list [])), ("__MAP__", (.map corpusType_91 corpusType_67 []))]))])
}

def corpusFunc_2996 : Func :=
{
  main := false,
  kind := .aux,
  name := "__REMOVE_ELEM__",
  params := [{ name := "elem", ty := corpusType_523, optional := false }, { name := "list", ty := corpusType_910, optional := false }],
  retTy := corpusType_910,
  body := (.seq [(.let_ "length" (.sizeOf (.ref (.var (.name "list"))))), (.let_ "from" (.ref (.var (.name "length")))), (.let_ "to" (.ref (.var (.name "length")))), (.while_ (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "from")))) (.seq [(.assign (.var (.name "from")) (.binary .sub (.ref (.var (.name "from"))) (.math { num := 1, den := 1 }))), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "list")) (.ref (.var (.name "from"))))) (.ref (.var (.name "elem"))))) (.seq [(.assign (.var (.name "to")) (.binary .sub (.ref (.var (.name "to"))) (.math { num := 1, den := 1 }))), (.assign (.field (.var (.name "list")) (.ref (.var (.name "to")))) (.ref (.field (.var (.name "list")) (.ref (.var (.name "from"))))))]) (.seq []) false)])), (.while_ (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "to")))) (.seq [(.pop (.name "x") (.ref (.var (.name "list"))) true), (.assign (.var (.name "to")) (.binary .sub (.ref (.var (.name "to"))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "list"))))])
}

def corpusFunc_2997 : Func :=
{
  main := false,
  kind := .absOp,
  name := "msFromTime",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_914,
  body := (.seq [(.return_ (.convert .toNumber (.binary .mod (.convert .toMath (.ref (.var (.name "t")))) (.convert .toMath (.number (1000.0 : Float))))))])
}

end EsmetaIR
