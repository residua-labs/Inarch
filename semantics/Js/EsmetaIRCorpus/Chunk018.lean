import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_1800 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:Map[%Symbol.species%]",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.typeCheck (.ref (.var (.name "this"))) corpusType_4) (.return_ (.ref (.var (.name "this")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "this")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1801 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:Object.prototype.__proto__",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.call (.temp 0) (.clo "ToObject" []) [(.ref (.var (.name "this")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "O" (.ref (.var (.temp 0)))), (.call (.temp 1) (.ref (.field (.var (.name "O")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1802 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:Promise[%Symbol.species%]",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.typeCheck (.ref (.var (.name "this"))) corpusType_4) (.return_ (.ref (.var (.name "this")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "this")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1803 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp.prototype.dotAll",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "R" (.ref (.var (.name "this")))), (.let_ "cu" (.codeUnit 115)), (.call (.temp 0) (.clo "RegExpHasFlag" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "cu")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1804 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp.prototype.flags",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "R" (.ref (.var (.name "this")))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "R"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "codeUnits" (.list [])), (.call (.temp 2) (.clo "Get" []) [(.ref (.var (.name "R"))), (.str "hasIndices")]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.call (.temp 3) (.clo "ToBoolean" []) [(.ref (.var (.temp 2)))]), (.let_ "hasIndices" (.ref (.var (.temp 3)))), (.if_ (.binary .eq (.ref (.var (.name "hasIndices"))) (.bool true)) (.seq [(.push (.codeUnit 100) (.ref (.var (.name "codeUnits"))) false)]) (.seq []) false), (.call (.temp 4) (.clo "Get" []) [(.ref (.var (.name "R"))), (.str "global")]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.call (.temp 5) (.clo "ToBoolean" []) [(.ref (.var (.temp 4)))]), (.let_ "global" (.ref (.var (.temp 5)))), (.if_ (.binary .eq (.ref (.var (.name "global"))) (.bool true)) (.seq [(.push (.codeUnit 103) (.ref (.var (.name "codeUnits"))) false)]) (.seq []) false), (.call (.temp 6) (.clo "Get" []) [(.ref (.var (.name "R"))), (.str "ignoreCase")]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.call (.temp 7) (.clo "ToBoolean" []) [(.ref (.var (.temp 6)))]), (.let_ "ignoreCase" (.ref (.var (.temp 7)))), (.if_ (.binary .eq (.ref (.var (.name "ignoreCase"))) (.bool true)) (.seq [(.push (.codeUnit 105) (.ref (.var (.name "codeUnits"))) false)]) (.seq []) false), (.call (.temp 8) (.clo "Get" []) [(.ref (.var (.name "R"))), (.str "multiline")]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.call (.temp 9) (.clo "ToBoolean" []) [(.ref (.var (.temp 8)))]), (.let_ "multiline" (.ref (.var (.temp 9)))), (.if_ (.binary .eq (.ref (.var (.name "multiline"))) (.bool true)) (.seq [(.push (.codeUnit 109) (.ref (.var (.name "codeUnits"))) false)]) (.seq []) false), (.call (.temp 10) (.clo "Get" []) [(.ref (.var (.name "R"))), (.str "dotAll")]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.assign (.var (.temp 10)) (.ref (.field (.var (.temp 10)) (.str "Value")))) false), (.call (.temp 11) (.clo "ToBoolean" []) [(.ref (.var (.temp 10)))]), (.let_ "dotAll" (.ref (.var (.temp 11)))), (.if_ (.binary .eq (.ref (.var (.name "dotAll"))) (.bool true)) (.seq [(.push (.codeUnit 115) (.ref (.var (.name "codeUnits"))) false)]) (.seq []) false), (.call (.temp 12) (.clo "Get" []) [(.ref (.var (.name "R"))), (.str "unicode")]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 12))) corpusType_5) (.return_ (.ref (.var (.temp 12)))) (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))) false), (.call (.temp 13) (.clo "ToBoolean" []) [(.ref (.var (.temp 12)))]), (.let_ "unicode" (.ref (.var (.temp 13)))), (.if_ (.binary .eq (.ref (.var (.name "unicode"))) (.bool true)) (.seq [(.push (.codeUnit 117) (.ref (.var (.name "codeUnits"))) false)]) (.seq []) false), (.call (.temp 14) (.clo "Get" []) [(.ref (.var (.name "R"))), (.str "unicodeSets")]), (.assert (.typeCheck (.ref (.var (.temp 14))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 14))) corpusType_5) (.return_ (.ref (.var (.temp 14)))) (.assign (.var (.temp 14)) (.ref (.field (.var (.temp 14)) (.str "Value")))) false), (.call (.temp 15) (.clo "ToBoolean" []) [(.ref (.var (.temp 14)))]), (.let_ "unicodeSets" (.ref (.var (.temp 15)))), (.if_ (.binary .eq (.ref (.var (.name "unicodeSets"))) (.bool true)) (.seq [(.push (.codeUnit 118) (.ref (.var (.name "codeUnits"))) false)]) (.seq []) false), (.call (.temp 16) (.clo "Get" []) [(.ref (.var (.name "R"))), (.str "sticky")]), (.assert (.typeCheck (.ref (.var (.temp 16))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 16))) corpusType_5) (.return_ (.ref (.var (.temp 16)))) (.assign (.var (.temp 16)) (.ref (.field (.var (.temp 16)) (.str "Value")))) false), (.call (.temp 17) (.clo "ToBoolean" []) [(.ref (.var (.temp 16)))]), (.let_ "sticky" (.ref (.var (.temp 17)))), (.if_ (.binary .eq (.ref (.var (.name "sticky"))) (.bool true)) (.seq [(.push (.codeUnit 121) (.ref (.var (.name "codeUnits"))) false)]) (.seq []) false), (.expr (.yet "Return the String value whose code units are the elements of the List _codeUnits_. If _codeUnits_ has no elements, the empty String is returned."))])
}

def corpusFunc_1805 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp.prototype.global",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "R" (.ref (.var (.name "this")))), (.let_ "cu" (.codeUnit 103)), (.call (.temp 0) (.clo "RegExpHasFlag" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "cu")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1806 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp.prototype.hasIndices",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "R" (.ref (.var (.name "this")))), (.let_ "cu" (.codeUnit 100)), (.call (.temp 0) (.clo "RegExpHasFlag" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "cu")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1807 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp.prototype.ignoreCase",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "R" (.ref (.var (.name "this")))), (.let_ "cu" (.codeUnit 105)), (.call (.temp 0) (.clo "RegExpHasFlag" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "cu")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1808 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp.prototype.multiline",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "R" (.ref (.var (.name "this")))), (.let_ "cu" (.codeUnit 109)), (.call (.temp 0) (.clo "RegExpHasFlag" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "cu")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1809 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp.prototype.source",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "R" (.ref (.var (.name "this")))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "R"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "R")) (.str "OriginalSource")))) (.seq [(.call (.temp 2) (.clo "SameValue" []) [(.ref (.var (.name "R"))), (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%RegExp.prototype%")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.str "(?:)")]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.assert (.exists (.field (.var (.name "R")) (.str "OriginalFlags")))), (.let_ "src" (.ref (.field (.var (.name "R")) (.str "OriginalSource")))), (.let_ "flags" (.ref (.field (.var (.name "R")) (.str "OriginalFlags")))), (.call (.temp 6) (.clo "EscapeRegExpPattern" []) [(.ref (.var (.name "src"))), (.ref (.var (.name "flags")))]), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_4) (.return_ (.ref (.var (.temp 6)))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))])
}

def corpusFunc_1810 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp.prototype.sticky",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "R" (.ref (.var (.name "this")))), (.let_ "cu" (.codeUnit 121)), (.call (.temp 0) (.clo "RegExpHasFlag" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "cu")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1811 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp.prototype.unicode",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "R" (.ref (.var (.name "this")))), (.let_ "cu" (.codeUnit 117)), (.call (.temp 0) (.clo "RegExpHasFlag" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "cu")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1812 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp.prototype.unicodeSets",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "R" (.ref (.var (.name "this")))), (.let_ "cu" (.codeUnit 118)), (.call (.temp 0) (.clo "RegExpHasFlag" []) [(.ref (.var (.name "R"))), (.ref (.var (.name "cu")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1813 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:RegExp[%Symbol.species%]",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.typeCheck (.ref (.var (.name "this"))) corpusType_4) (.return_ (.ref (.var (.name "this")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "this")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1814 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:Set.prototype.size",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "S" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "S"))), (.str "SetData")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "SetDataSize" []) [(.ref (.field (.var (.name "S")) (.str "SetData")))]), (.let_ "size" (.ref (.var (.temp 1)))), (.assign (.var (.temp 2)) (.convert .toNumber (.ref (.var (.name "size"))))), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_1815 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:Set[%Symbol.species%]",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.typeCheck (.ref (.var (.name "this"))) corpusType_4) (.return_ (.ref (.var (.name "this")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "this")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1816 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:SharedArrayBuffer.prototype.byteLength",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "O" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "O"))), (.str "ArrayBufferData")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "O")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "ArrayBufferByteLength" []) [(.ref (.var (.name "O"))), (.enum "seq-cst")]), (.let_ "length" (.ref (.var (.temp 4)))), (.assign (.var (.temp 5)) (.convert .toNumber (.ref (.var (.name "length"))))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1817 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:SharedArrayBuffer.prototype.growable",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "O" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "O"))), (.str "ArrayBufferData")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "O")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "IsFixedLengthArrayBuffer" []) [(.ref (.var (.name "O")))]), (.if_ (.binary .eq (.ref (.var (.temp 4))) (.bool false)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1818 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:SharedArrayBuffer.prototype.maxByteLength",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "O" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "O"))), (.str "ArrayBufferData")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "IsSharedArrayBuffer" []) [(.ref (.var (.name "O")))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.bool false)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "IsFixedLengthArrayBuffer" []) [(.ref (.var (.name "O")))]), (.if_ (.binary .eq (.ref (.var (.temp 4))) (.bool true)) (.seq [(.let_ "length" (.ref (.field (.var (.name "O")) (.str "ArrayBufferByteLength"))))]) (.seq [(.let_ "length" (.ref (.field (.var (.name "O")) (.str "ArrayBufferMaxByteLength"))))]) false), (.assign (.var (.temp 5)) (.convert .toNumber (.ref (.var (.name "length"))))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1819 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:SharedArrayBuffer[%Symbol.species%]",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.typeCheck (.ref (.var (.name "this"))) corpusType_4) (.return_ (.ref (.var (.name "this")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "this")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1820 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:Symbol.prototype.description",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "s" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "ThisSymbolValue" []) [(.ref (.var (.name "s")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "sym" (.ref (.var (.temp 0)))), (.assign (.var (.temp 1)) (.ref (.field (.var (.name "sym")) (.str "Description")))), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1821 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:TypedArray.prototype.buffer",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "O" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "O"))), (.str "TypedArrayName")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assert (.exists (.field (.var (.name "O")) (.str "ViewedArrayBuffer")))), (.let_ "buffer" (.ref (.field (.var (.name "O")) (.str "ViewedArrayBuffer")))), (.if_ (.typeCheck (.ref (.var (.name "buffer"))) corpusType_4) (.return_ (.ref (.var (.name "buffer")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "buffer")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1822 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:TypedArray.prototype.byteLength",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "O" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "O"))), (.str "TypedArrayName")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assert (.exists (.field (.var (.name "O")) (.str "ViewedArrayBuffer")))), (.call (.temp 1) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "O"))), (.enum "seq-cst")]), (.let_ "taRecord" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "TypedArrayByteLength" []) [(.ref (.var (.name "taRecord")))]), (.let_ "size" (.ref (.var (.temp 4)))), (.assign (.var (.temp 5)) (.convert .toNumber (.ref (.var (.name "size"))))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1823 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:TypedArray.prototype.byteOffset",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "O" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "O"))), (.str "TypedArrayName")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assert (.exists (.field (.var (.name "O")) (.str "ViewedArrayBuffer")))), (.call (.temp 1) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "O"))), (.enum "seq-cst")]), (.let_ "taRecord" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.let_ "offset" (.ref (.field (.var (.name "O")) (.str "ByteOffset")))), (.assign (.var (.temp 4)) (.convert .toNumber (.ref (.var (.name "offset"))))), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_1824 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:TypedArray.prototype.length",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "O" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "RequireInternalSlot" []) [(.ref (.var (.name "O"))), (.str "TypedArrayName")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.assert (.binary .and (.exists (.field (.var (.name "O")) (.str "ViewedArrayBuffer"))) (.exists (.field (.var (.name "O")) (.str "ArrayLength"))))), (.call (.temp 1) (.clo "MakeTypedArrayWithBufferWitnessRecord" []) [(.ref (.var (.name "O"))), (.enum "seq-cst")]), (.let_ "taRecord" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsTypedArrayOutOfBounds" []) [(.ref (.var (.name "taRecord")))]), (.if_ (.binary .eq (.ref (.var (.temp 2))) (.bool true)) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "TypedArrayLength" []) [(.ref (.var (.name "taRecord")))]), (.let_ "length" (.ref (.var (.temp 4)))), (.assign (.var (.temp 5)) (.convert .toNumber (.ref (.var (.name "length"))))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1825 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:TypedArray.prototype[%Symbol.toStringTag%]",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.let_ "O" (.ref (.var (.name "this")))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "O"))) corpusType_0)) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))]) (.seq []) false), (.if_ (.unary .not (.exists (.field (.var (.name "O")) (.str "TypedArrayName")))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.let_ "name" (.ref (.field (.var (.name "O")) (.str "TypedArrayName")))), (.assert (.typeCheck (.ref (.var (.name "name"))) corpusType_21)), (.if_ (.typeCheck (.ref (.var (.name "name"))) corpusType_4) (.return_ (.ref (.var (.name "name")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "name")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1826 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.get:TypedArray[%Symbol.species%]",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.typeCheck (.ref (.var (.name "this"))) corpusType_4) (.return_ (.ref (.var (.name "this")))) (.seq []) false), (.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "this")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1827 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.isFinite",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "number") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "number"))]) (.let_ "number" .undef) false), (.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "number")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "num" (.ref (.var (.temp 0)))), (.if_ (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "num"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "num"))) corpusType_364))) (.typeCheck (.ref (.var (.name "num"))) corpusType_365)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1828 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.isNaN",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "number") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "number"))]) (.let_ "number" .undef) false), (.call (.temp 0) (.clo "ToNumber" []) [(.ref (.var (.name "number")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "num" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "num"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1829 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.parseFloat",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "string") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "string"))]) (.let_ "string" .undef) false), (.call (.temp 0) (.clo "ToString" []) [(.ref (.var (.name "string")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "inputString" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "TrimString" []) [(.ref (.var (.name "inputString"))), (.enum "start")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "trimmedString" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "StringToCodePoints" []) [(.ref (.var (.name "trimmedString")))]), (.let_ "trimmed" (.ref (.var (.temp 2)))), (.expr (.yet "Let _trimmedPrefix_ be the longest prefix of _trimmed_ that satisfies the syntax of a |StrDecimalLiteral|, which might be _trimmed_ itself. If there is no such prefix, return *NaN*.")), (.let_ "parsedNumber" (.parse (.ref (.var (.name "trimmedPrefix"))) (.grammarSymbol "StrDecimalLiteral" []))), (.assert (.typeCheck (.ref (.var (.name "parsedNumber"))) corpusType_114)), (.sdoCall (.temp 3) (.ref (.var (.name "parsedNumber"))) "StringNumericValue" []), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_1830 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.parseInt",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "string") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "string"))]) (.let_ "string" .undef) false), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "radix") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "radix"))]) (.let_ "radix" .undef) false), (.call (.temp 0) (.clo "ToString" []) [(.ref (.var (.name "string")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "inputString" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "TrimString" []) [(.ref (.var (.name "inputString"))), (.enum "start")]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "S" (.ref (.var (.temp 1)))), (.let_ "sign" (.math { num := 1, den := 1 })), (.expr (.yet "If _S_ is not empty and the first code unit of _S_ is the code unit 0x002D (HYPHEN-MINUS), set _sign_ to -1.")), (.expr (.yet "If _S_ is not empty and the first code unit of _S_ is either the code unit 0x002B (PLUS SIGN) or the code unit 0x002D (HYPHEN-MINUS), set _S_ to the substring of _S_ from index 1.")), (.call (.temp 2) (.clo "ToInt32" []) [(.ref (.var (.name "radix")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "R" (.convert .toMath (.ref (.var (.temp 2))))), (.let_ "stripPrefix" (.bool true)), (.if_ (.unary .not (.binary .equal (.ref (.var (.name "R"))) (.math { num := 0, den := 1 }))) (.seq [(.if_ (.binary .or (.binary .lt (.ref (.var (.name "R"))) (.math { num := 2, den := 1 })) (.binary .lt (.math { num := 36, den := 1 }) (.ref (.var (.name "R"))))) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.number ((0.0 / 0.0) : Float))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.if_ (.unary .not (.binary .equal (.ref (.var (.name "R"))) (.math { num := 16, den := 1 }))) (.seq [(.assign (.var (.name "stripPrefix")) (.bool false))]) (.seq []) false)]) (.seq [(.assign (.var (.name "R")) (.math { num := 10, den := 1 }))]) false), (.if_ (.binary .eq (.ref (.var (.name "stripPrefix"))) (.bool true)) (.seq [(.if_ (.yet "the length of _S_ ≥ 2 and the first two code units of _S_ are either *\"0x\"* or *\"0X\"*") (.seq [(.expr (.yet "Set _S_ to the substring of _S_ from index 2.")), (.assign (.var (.name "R")) (.math { num := 16, den := 1 }))]) (.seq []) false)]) (.seq []) false), (.expr (.yet "If _S_ contains a code unit that is not a radix-_R_ digit, let _end_ be the index within _S_ of the first such code unit; else let _end_ be the length of _S_.")), (.let_ "Z" (.substring (.ref (.var (.name "S"))) (.math { num := 0, den := 1 }) (some (.ref (.var (.name "end")))))), (.if_ (.binary .eq (.sizeOf (.ref (.var (.name "Z")))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 4) (.clo "NormalCompletion" []) [(.number ((0.0 / 0.0) : Float))]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.expr (.yet "Let _mathInt_ be the integer value that is represented by _Z_ in radix-_R_ notation, using the letters <b>A</b> through <b>Z</b> and <b>a</b> through <b>z</b> for digits with values 10 through 35. (However, if _R_ = 10 and _Z_ contains more than 20 significant digits, every significant digit after the 20th may be replaced by a 0 digit, at the option of the implementation; and if _R_ is not one of 2, 4, 8, 10, 16, or 32, then _mathInt_ may be an implementation-approximated integer representing the integer value denoted by _Z_ in radix-_R_ notation.)")), (.if_ (.binary .equal (.ref (.var (.name "mathInt"))) (.math { num := 0, den := 1 })) (.seq [(.if_ (.binary .equal (.ref (.var (.name "sign"))) (.unary .neg (.math { num := 1, den := 1 }))) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.number (-0.0 : Float))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.number (0.0 : Float))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.assign (.var (.temp 7)) (.convert .toNumber (.binary .mul (.ref (.var (.name "sign"))) (.ref (.var (.name "mathInt")))))), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_4) (.return_ (.ref (.var (.temp 7)))) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_1831 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.print",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_460, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "x") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "x"))]) (.let_ "x" .undef) false), (.print (.ref (.var (.name "x")))), (.call (.temp 0) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1832 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.set:Iterator.prototype.constructor",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "v") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "v"))]) (.let_ "v" .undef) false), (.call (.temp 0) (.clo "SetterThatIgnoresPrototypeProperties" []) [(.ref (.var (.name "this"))), (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Iterator.prototype%"))), (.str "constructor"), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1833 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.set:Iterator.prototype[%Symbol.toStringTag%]",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "v") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "v"))]) (.let_ "v" .undef) false), (.call (.temp 0) (.clo "SetterThatIgnoresPrototypeProperties" []) [(.ref (.var (.name "this"))), (.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Iterator.prototype%"))), (.ref (.field (.var (.global "SYMBOL")) (.str "toStringTag"))), (.ref (.var (.name "v")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1834 : Func :=
{
  main := false,
  kind := .builtin,
  name := "INTRINSICS.set:Object.prototype.__proto__",
  params := [{ name := "this", ty := corpusType_11, optional := false }, { name := "ArgumentsList", ty := corpusType_117, optional := false }, { name := "NewTarget", ty := corpusType_201, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "proto") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "proto"))]) (.let_ "proto" .undef) false), (.let_ "O" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "RequireObjectCoercible" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.binary .and (.unary .not (.typeCheck (.ref (.var (.name "proto"))) corpusType_0)) (.unary .not (.binary .eq (.ref (.var (.name "proto"))) .null))) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "O"))) corpusType_0)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.ref (.field (.var (.name "O")) (.str "SetPrototypeOf"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "proto")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "status" (.ref (.var (.temp 3)))), (.if_ (.binary .eq (.ref (.var (.name "status"))) (.bool false)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1835 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierName[0,0].IdentifierCodePoints",
  params := [{ name := "this", ty := corpusType_532, optional := false }],
  retTy := corpusType_533,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IdentifierCodePoint" []), (.let_ "cp" (.ref (.var (.temp 0)))), (.return_ (.list [(.ref (.var (.name "cp")))]))])
}

def corpusFunc_1836 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierName[0,0].StringValue",
  params := [{ name := "this", ty := corpusType_532, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "IdentifierCodePoints" []), (.let_ "idTextUnescaped" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "CodePointsToString" []) [(.ref (.var (.name "idTextUnescaped")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1837 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierName[1,0].IdentifierCodePoints",
  params := [{ name := "this", ty := corpusType_534, optional := false }],
  retTy := corpusType_533,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IdentifierCodePoints" []), (.let_ "cps" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "IdentifierCodePoint" []), (.let_ "cp" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "cps"))), (.list [(.ref (.var (.name "cp")))])])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1838 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierName[1,0].StringValue",
  params := [{ name := "this", ty := corpusType_534, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IdentifierCodePoints" []), (.let_ "idTextUnescaped" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "CodePointsToString" []) [(.ref (.var (.name "idTextUnescaped")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1839 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierPart[0,0].IdentifierCodePoint",
  params := [{ name := "this", ty := corpusType_535, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.let_ "text" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.let_ "first" (.ref (.field (.var (.name "text")) (.math { num := 0, den := 1 })))), (.if_ (.binary .eq (.sizeOf (.ref (.var (.name "text")))) (.math { num := 1, den := 1 })) (.return_ (.ref (.var (.name "first")))) (.seq []) false), (.let_ "second" (.ref (.field (.var (.name "text")) (.math { num := 1, den := 1 })))), (.call (.temp 0) (.clo "UTF16SurrogatePairToCodePoint" []) [(.ref (.var (.name "first"))), (.ref (.var (.name "second")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1840 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierReference[0,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_536, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.call (.temp 1) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.assign (.var (.temp 0)) (.binary .eq (.ref (.var (.temp 1))) (.bool true))), (.if_ (.ref (.var (.temp 0))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.assign (.var (.temp 0)) (.binary .or (.binary .eq (.ref (.var (.temp 2))) (.str "eval")) (.binary .eq (.ref (.var (.temp 2))) (.str "arguments"))))]) (.seq []) false), (.if_ (.ref (.var (.temp 0))) (.seq [(.return_ (.enum "invalid"))]) (.seq []) false), (.return_ (.enum "simple"))])
}

def corpusFunc_1841 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierReference[0,0].ContainsArguments",
  params := [{ name := "this", ty := corpusType_536, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.str "arguments")) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_1842 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierReference[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_536, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.call (.temp 1) (.clo "ResolveBinding" []) [(.ref (.var (.temp 0)))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1843 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierReference[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_537, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "simple"))])
}

def corpusFunc_1844 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierReference[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_537, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "ResolveBinding" []) [(.str "yield")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1845 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierReference[1,0].StringValue",
  params := [{ name := "this", ty := corpusType_537, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.return_ (.str "yield"))])
}

def corpusFunc_1846 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierReference[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_538, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "simple"))])
}

def corpusFunc_1847 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierReference[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_538, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "ResolveBinding" []) [(.str "await")]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1848 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierReference[2,0].StringValue",
  params := [{ name := "this", ty := corpusType_538, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.return_ (.str "await"))])
}

def corpusFunc_1849 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IdentifierStart[0,0].IdentifierCodePoint",
  params := [{ name := "this", ty := corpusType_539, optional := false }],
  retTy := corpusType_375,
  body := (.seq [(.let_ "text" (.sourceText (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.let_ "first" (.ref (.field (.var (.name "text")) (.math { num := 0, den := 1 })))), (.if_ (.binary .eq (.sizeOf (.ref (.var (.name "text")))) (.math { num := 1, den := 1 })) (.return_ (.ref (.var (.name "first")))) (.seq []) false), (.let_ "second" (.ref (.field (.var (.name "text")) (.math { num := 1, den := 1 })))), (.call (.temp 0) (.clo "UTF16SurrogatePairToCodePoint" []) [(.ref (.var (.name "first"))), (.ref (.var (.name "second")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1850 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Identifier[0,0].StringValue",
  params := [{ name := "this", ty := corpusType_540, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1851 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_541, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.let_ "hasDuplicate" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasDuplicate"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1852 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_541, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1853 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_541, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.let_ "hasUndefinedLabels" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "hasUndefinedLabels"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1854 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_541, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.temp 1)))]), (.let_ "exprValue" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "exprValue"))) (.bool true)) (.seq [(.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 4) (.clo "Completion" []) [(.ref (.var (.temp 3)))]), (.let_ "stmtCompletion" (.ref (.var (.temp 4))))]) (.seq [(.sdoCall (.temp 5) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Evaluation" []), (.call (.temp 6) (.clo "Completion" []) [(.ref (.var (.temp 5)))]), (.let_ "stmtCompletion" (.ref (.var (.temp 6))))]) false), (.call (.temp 7) (.clo "UpdateEmpty" []) [(.ref (.var (.name "stmtCompletion"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.return_ (.ref (.var (.temp 7)))) false)])
}

def corpusFunc_1855 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_541, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.let_ "has" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "has"))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1856 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_541, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarDeclaredNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1857 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_541, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "VarScopedDeclarations" []), (.let_ "declarations2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declarations1"))), (.ref (.var (.name "declarations2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1858 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[1,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_542, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1859 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[1,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_542, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1860 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[1,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_542, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1861 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_542, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "ToBoolean" []) [(.ref (.var (.temp 1)))]), (.let_ "exprValue" (.ref (.var (.temp 2)))), (.if_ (.binary .eq (.ref (.var (.name "exprValue"))) (.bool false)) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.let_ "stmtCompletion" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "UpdateEmpty" []) [(.ref (.var (.name "stmtCompletion"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)])
}

def corpusFunc_1862 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_542, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1863 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[1,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_542, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1864 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "IfStatement[1,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_542, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1865 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportCall[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_543, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateImportCall" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1866 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportCall[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_544, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateImportCall" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_1867 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportClause[3,0].BoundNames",
  params := [{ name := "this", ty := corpusType_545, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1868 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportClause[3,0].ImportEntriesForModule",
  params := [{ name := "this", ty := corpusType_545, optional := false }, { name := "module", ty := corpusType_421, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ImportEntriesForModule" [(.ref (.var (.name "module")))]), (.let_ "entries1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ImportEntriesForModule" [(.ref (.var (.name "module")))]), (.let_ "entries2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "entries1"))), (.ref (.var (.name "entries2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1869 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportClause[4,0].BoundNames",
  params := [{ name := "this", ty := corpusType_547, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1870 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportClause[4,0].ImportEntriesForModule",
  params := [{ name := "this", ty := corpusType_547, optional := false }, { name := "module", ty := corpusType_421, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ImportEntriesForModule" [(.ref (.var (.name "module")))]), (.let_ "entries1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ImportEntriesForModule" [(.ref (.var (.name "module")))]), (.let_ "entries2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "entries1"))), (.ref (.var (.name "entries2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1871 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_548, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1872 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[0,0].ImportEntries",
  params := [{ name := "this", ty := corpusType_548, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "ModuleRequests" []), (.let_ "module" (.ref (.field (.var (.temp 0)) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ImportEntriesForModule" [(.ref (.var (.name "module")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1873 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[0,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_548, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "SV" []), (.let_ "specifier" (.ref (.var (.temp 0)))), (.return_ (.list [(.record "ModuleRequestRecord" [("Specifier", (.ref (.var (.name "specifier")))), ("Attributes", (.list []))])]))])
}

def corpusFunc_1874 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[0,1].BoundNames",
  params := [{ name := "this", ty := corpusType_548, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1875 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[0,1].ImportEntries",
  params := [{ name := "this", ty := corpusType_548, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "ModuleRequests" []), (.let_ "module" (.ref (.field (.var (.temp 0)) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ImportEntriesForModule" [(.ref (.var (.name "module")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_1876 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[0,1].ModuleRequests",
  params := [{ name := "this", ty := corpusType_548, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "SV" []), (.let_ "specifier" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "WithClauseToAttributes" []), (.let_ "attributes" (.ref (.var (.temp 1)))), (.return_ (.list [(.record "ModuleRequestRecord" [("Specifier", (.ref (.var (.name "specifier")))), ("Attributes", (.ref (.var (.name "attributes"))))])]))])
}

def corpusFunc_1877 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_549, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1878 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[1,0].ImportEntries",
  params := [{ name := "this", ty := corpusType_549, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1879 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[1,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_549, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "SV" []), (.let_ "specifier" (.ref (.var (.temp 0)))), (.return_ (.list [(.record "ModuleRequestRecord" [("Specifier", (.ref (.var (.name "specifier")))), ("Attributes", (.list []))])]))])
}

def corpusFunc_1880 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[1,1].BoundNames",
  params := [{ name := "this", ty := corpusType_549, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1881 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[1,1].ImportEntries",
  params := [{ name := "this", ty := corpusType_549, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_1882 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportDeclaration[1,1].ModuleRequests",
  params := [{ name := "this", ty := corpusType_549, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "SV" []), (.let_ "specifier" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "WithClauseToAttributes" []), (.let_ "attributes" (.ref (.var (.temp 1)))), (.return_ (.list [(.record "ModuleRequestRecord" [("Specifier", (.ref (.var (.name "specifier")))), ("Attributes", (.ref (.var (.name "attributes"))))])]))])
}

def corpusFunc_1883 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportMeta[0,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_550, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_1884 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportMeta[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_550, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "GetActiveScriptOrModule" []) []), (.let_ "module" (.ref (.var (.temp 0)))), (.assert (.typeCheck (.ref (.var (.name "module"))) corpusType_551)), (.let_ "importMeta" (.ref (.field (.var (.name "module")) (.str "ImportMeta")))), (.if_ (.binary .eq (.ref (.var (.name "importMeta"))) (.enum "empty")) (.seq [(.call (.temp 1) (.clo "OrdinaryObjectCreate" []) [.null]), (.assign (.var (.name "importMeta")) (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "HostGetImportMetaProperties" []) [(.ref (.var (.name "module")))]), (.let_ "importMetaValues" (.ref (.var (.temp 2)))), (.assign (.var (.temp 4)) (.ref (.var (.name "importMetaValues")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "p" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.if_ (.typeCheck (.ref (.var (.name "p"))) corpusType_531) (.seq [(.call (.temp 5) (.clo "CreateDataPropertyOrThrow" []) [(.ref (.var (.name "importMeta"))), (.ref (.field (.var (.name "p")) (.str "Key"))), (.ref (.field (.var (.name "p")) (.str "Value")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value"))))]) (.seq []) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.call (.temp 6) (.clo "HostFinalizeImportMeta" []) [(.ref (.var (.name "importMeta"))), (.ref (.var (.name "module")))]), (.assign (.field (.var (.name "module")) (.str "ImportMeta")) (.ref (.var (.name "importMeta")))), (.if_ (.typeCheck (.ref (.var (.name "importMeta"))) corpusType_4) (.return_ (.ref (.var (.name "importMeta")))) (.seq []) false), (.call (.temp 7) (.clo "NormalCompletion" []) [(.ref (.var (.name "importMeta")))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "importMeta"))) corpusType_0)), (.if_ (.typeCheck (.ref (.var (.name "importMeta"))) corpusType_4) (.return_ (.ref (.var (.name "importMeta")))) (.seq []) false), (.call (.temp 8) (.clo "NormalCompletion" []) [(.ref (.var (.name "importMeta")))]), (.return_ (.ref (.var (.temp 8))))])
}

def corpusFunc_1885 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportSpecifier[0,0].ImportEntriesForModule",
  params := [{ name := "this", ty := corpusType_552, optional := false }, { name := "module", ty := corpusType_421, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "localName" (.ref (.field (.var (.temp 0)) (.math { num := 0, den := 1 })))), (.let_ "entry" (.record "ImportEntryRecord" [("ModuleRequest", (.ref (.var (.name "module")))), ("ImportName", (.ref (.var (.name "localName")))), ("LocalName", (.ref (.var (.name "localName"))))])), (.return_ (.list [(.ref (.var (.name "entry")))]))])
}

def corpusFunc_1886 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportSpecifier[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_553, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_1887 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportSpecifier[1,0].ImportEntriesForModule",
  params := [{ name := "this", ty := corpusType_553, optional := false }, { name := "module", ty := corpusType_421, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "importName" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringValue" []), (.let_ "localName" (.ref (.var (.temp 1)))), (.let_ "entry" (.record "ImportEntryRecord" [("ModuleRequest", (.ref (.var (.name "module")))), ("ImportName", (.ref (.var (.name "importName")))), ("LocalName", (.ref (.var (.name "localName"))))])), (.return_ (.list [(.ref (.var (.name "entry")))]))])
}

def corpusFunc_1888 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportedDefaultBinding[0,0].ImportEntriesForModule",
  params := [{ name := "this", ty := corpusType_554, optional := false }, { name := "module", ty := corpusType_421, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "localName" (.ref (.field (.var (.temp 0)) (.math { num := 0, den := 1 })))), (.let_ "defaultEntry" (.record "ImportEntryRecord" [("ModuleRequest", (.ref (.var (.name "module")))), ("ImportName", (.str "default")), ("LocalName", (.ref (.var (.name "localName"))))])), (.return_ (.list [(.ref (.var (.name "defaultEntry")))]))])
}

def corpusFunc_1889 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ImportedLocalNames",
  params := [{ name := "importEntries", ty := corpusType_546, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.let_ "localNames" (.list [])), (.assign (.var (.temp 1)) (.ref (.var (.name "importEntries")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "i" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "i"))) corpusType_555) (.seq [(.push (.ref (.field (.var (.name "i")) (.str "LocalName"))) (.ref (.var (.name "localNames"))) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "localNames"))))])
}

def corpusFunc_1890 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportsList[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_556, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1891 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ImportsList[1,0].ImportEntriesForModule",
  params := [{ name := "this", ty := corpusType_556, optional := false }, { name := "module", ty := corpusType_421, optional := false }],
  retTy := corpusType_546,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ImportEntriesForModule" [(.ref (.var (.name "module")))]), (.let_ "specs1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ImportEntriesForModule" [(.ref (.var (.name "module")))]), (.let_ "specs2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "specs1"))), (.ref (.var (.name "specs2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_1892 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InLeapYear",
  params := [{ name := "t", ty := corpusType_339, optional := false }],
  retTy := corpusType_557,
  body := (.seq [(.call (.temp 0) (.clo "YearFromTime" []) [(.ref (.var (.name "t")))]), (.call (.temp 1) (.clo "DaysInYear" []) [(.ref (.var (.temp 0)))]), (.if_ (.binary .eq (.ref (.var (.temp 1))) (.number (366.0 : Float))) (.seq [(.return_ (.number (1.0 : Float)))]) (.seq []) false), (.return_ (.number (0.0 : Float)))])
}

def corpusFunc_1893 : Func :=
{
  main := false,
  kind := .absOp,
  name := "IncrementModuleAsyncEvaluationCount",
  params := [],
  retTy := corpusType_23,
  body := (.seq [(.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.let_ "count" (.ref (.field (.var (.name "AR")) (.str "ModuleAsyncEvaluationCount")))), (.assign (.field (.var (.name "AR")) (.str "ModuleAsyncEvaluationCount")) (.binary .add (.ref (.var (.name "count"))) (.math { num := 1, den := 1 }))), (.return_ (.ref (.var (.name "count"))))])
}

def corpusFunc_1894 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InitializeBoundName",
  params := [{ name := "name", ty := corpusType_21, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.if_ (.unary .not (.binary .eq (.ref (.var (.name "environment"))) .undef)) (.seq [(.call (.temp 0) (.ref (.field (.var (.name "environment")) (.str "InitializeBinding"))) [(.ref (.var (.name "environment"))), (.ref (.var (.name "name"))), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.call (.temp 2) (.clo "ResolveBinding" []) [(.ref (.var (.name "name")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "lhs" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "PutValue" []) [(.ref (.var (.name "lhs"))), (.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_1895 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InitializeHostDefinedRealm",
  params := [],
  retTy := corpusType_34,
  body := (.seq [(.let_ "realm" (.ref (.var (.global "REALM")))), (.call (.temp 0) (.clo "CreateIntrinsics" []) [(.ref (.var (.name "realm")))]), (.call (.temp 1) (.clo "AgentSignifier" []) []), (.assign (.field (.var (.name "realm")) (.str "AgentSignifier")) (.ref (.var (.temp 1)))), (.assign (.field (.var (.name "realm")) (.str "TemplateMap")) (.list [])), (.let_ "newContext" (.record "ExecutionContext" [])), (.assign (.field (.var (.name "newContext")) (.str "Function")) .null), (.assign (.field (.var (.name "newContext")) (.str "Realm")) (.ref (.var (.name "realm")))), (.assign (.field (.var (.name "newContext")) (.str "ScriptOrModule")) .null), (.push (.ref (.var (.name "newContext"))) (.ref (.var (.global "EXECUTION_STACK"))) true), (.if_ (.bool false) (.seq [(.expr (.yet "Let _global_ be such an object created in a host-defined manner."))]) (.seq [(.call (.temp 2) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.var (.name "realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "global" (.ref (.var (.temp 2))))]) false), (.if_ (.bool false) (.seq [(.expr (.yet "Let _thisValue_ be such an object created in a host-defined manner."))]) (.seq [(.let_ "thisValue" (.ref (.var (.name "global"))))]) false), (.assign (.field (.var (.name "realm")) (.str "GlobalObject")) (.ref (.var (.name "global")))), (.call (.temp 3) (.clo "NewGlobalEnvironment" []) [(.ref (.var (.name "global"))), (.ref (.var (.name "thisValue")))]), (.assign (.field (.var (.name "realm")) (.str "GlobalEnv")) (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "SetDefaultGlobalBindings" []) [(.ref (.var (.name "realm")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), .nop, (.call (.temp 5) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_1896 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InitializeInstanceElements",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "constructor", ty := corpusType_558, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.let_ "methods" (.ref (.field (.var (.name "constructor")) (.str "PrivateMethods")))), (.assign (.var (.temp 1)) (.ref (.var (.name "methods")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "method" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "method"))) corpusType_292) (.seq [(.call (.temp 2) (.clo "PrivateMethodOrAccessorAdd" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "method")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false)]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.let_ "fields" (.ref (.field (.var (.name "constructor")) (.str "Fields")))), (.assign (.var (.temp 4)) (.ref (.var (.name "fields")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "fieldRecord" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.call (.temp 5) (.clo "DefineField" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "fieldRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))])), (.call (.temp 6) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_1897 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InitializeReferencedBinding",
  params := [{ name := "V", ty := corpusType_203, optional := false }, { name := "W", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "IsUnresolvableReference" []) [(.ref (.var (.name "V")))]), (.assert (.binary .eq (.ref (.var (.temp 0))) (.bool false))), (.let_ "base" (.ref (.field (.var (.name "V")) (.str "Base")))), (.assert (.typeCheck (.ref (.var (.name "base"))) corpusType_125)), (.call (.temp 1) (.ref (.field (.var (.name "base")) (.str "InitializeBinding"))) [(.ref (.var (.name "base"))), (.ref (.field (.var (.name "V")) (.str "ReferencedName"))), (.ref (.var (.name "W")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_1898 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InitializeTypedArrayFromArrayBuffer",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "buffer", ty := corpusType_58, optional := false }, { name := "byteOffset", ty := corpusType_11, optional := false }, { name := "length", ty := corpusType_11, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.clo "TypedArrayElementSize" []) [(.ref (.var (.name "O")))]), (.let_ "elementSize" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToIndex" []) [(.ref (.var (.name "byteOffset")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "offset" (.ref (.var (.temp 1)))), (.if_ (.unary .not (.binary .equal (.binary .mod (.ref (.var (.name "offset"))) (.ref (.var (.name "elementSize")))) (.math { num := 0, den := 1 }))) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "IsFixedLengthArrayBuffer" []) [(.ref (.var (.name "buffer")))]), (.let_ "bufferIsFixedLength" (.ref (.var (.temp 4)))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "length"))) .undef)) (.seq [(.call (.temp 5) (.clo "ToIndex" []) [(.ref (.var (.name "length")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "newLength" (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "IsDetachedBuffer" []) [(.ref (.var (.name "buffer")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool true)) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.call (.temp 9) (.clo "ArrayBufferByteLength" []) [(.ref (.var (.name "buffer"))), (.enum "seq-cst")]), (.let_ "bufferByteLength" (.ref (.var (.temp 9)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "length"))) .undef) (.binary .eq (.ref (.var (.name "bufferIsFixedLength"))) (.bool false))) (.seq [(.if_ (.binary .lt (.ref (.var (.name "bufferByteLength"))) (.ref (.var (.name "offset")))) (.seq [(.call (.temp 10) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 11) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))]) (.seq []) false), (.assign (.field (.var (.name "O")) (.str "ByteLength")) (.enum "auto")), (.assign (.field (.var (.name "O")) (.str "ArrayLength")) (.enum "auto"))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "length"))) .undef) (.seq [(.if_ (.unary .not (.binary .equal (.binary .mod (.ref (.var (.name "bufferByteLength"))) (.ref (.var (.name "elementSize")))) (.math { num := 0, den := 1 }))) (.seq [(.call (.temp 12) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 13) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 12)))]), (.return_ (.ref (.var (.temp 13))))]) (.seq []) false), (.let_ "newByteLength" (.binary .sub (.ref (.var (.name "bufferByteLength"))) (.ref (.var (.name "offset"))))), (.if_ (.binary .lt (.ref (.var (.name "newByteLength"))) (.math { num := 0, den := 1 })) (.seq [(.call (.temp 14) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 15) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 14)))]), (.return_ (.ref (.var (.temp 15))))]) (.seq []) false)]) (.seq [(.let_ "newByteLength" (.binary .mul (.ref (.var (.name "newLength"))) (.ref (.var (.name "elementSize"))))), (.if_ (.binary .lt (.ref (.var (.name "bufferByteLength"))) (.binary .add (.ref (.var (.name "offset"))) (.ref (.var (.name "newByteLength"))))) (.seq [(.call (.temp 16) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 17) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 16)))]), (.return_ (.ref (.var (.temp 17))))]) (.seq []) false)]) false), (.assign (.field (.var (.name "O")) (.str "ByteLength")) (.ref (.var (.name "newByteLength")))), (.assign (.field (.var (.name "O")) (.str "ArrayLength")) (.binary .div (.ref (.var (.name "newByteLength"))) (.ref (.var (.name "elementSize")))))]) false), (.assign (.field (.var (.name "O")) (.str "ViewedArrayBuffer")) (.ref (.var (.name "buffer")))), (.assign (.field (.var (.name "O")) (.str "ByteOffset")) (.ref (.var (.name "offset")))), (.call (.temp 18) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 18))))])
}

def corpusFunc_1899 : Func :=
{
  main := false,
  kind := .absOp,
  name := "InitializeTypedArrayFromArrayLike",
  params := [{ name := "O", ty := corpusType_33, optional := false }, { name := "arrayLike", ty := corpusType_559, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.call (.temp 0) (.clo "LengthOfArrayLike" []) [(.ref (.var (.name "arrayLike")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "len" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "AllocateTypedArrayBuffer" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "len")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "k" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "k"))) (.ref (.var (.name "len")))) (.seq [(.call (.temp 2) (.clo "ToString" []) [(.convert .toNumber (.ref (.var (.name "k"))))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_6)), (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))), (.let_ "Pk" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "Get" []) [(.ref (.var (.name "arrayLike"))), (.ref (.var (.name "Pk")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "kValue" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "Set" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "Pk"))), (.ref (.var (.name "kValue"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 })))])), (.call (.temp 5) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 5))))])
}

end EsmetaIR
