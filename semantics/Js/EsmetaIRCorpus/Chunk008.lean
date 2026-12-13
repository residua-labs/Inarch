import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_800 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ElementList[3,1].JSONArrayLiteralContentNodes",
  params := [{ name := "this", ty := corpusType_371, optional := false }],
  retTy := corpusType_63,
  body := (.seq [.nop, (.assert (.yet "This step is never reached"))])
}

def corpusFunc_801 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Elision[0,0].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_372, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.let_ "len" (.binary .add (.ref (.var (.name "nextIndex"))) (.math { num := 1, den := 1 }))), (.call (.temp 0) (.clo "Set" []) [(.ref (.var (.name "array"))), (.str "length"), (.convert .toNumber (.ref (.var (.name "len")))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), .nop, (.if_ (.typeCheck (.ref (.var (.name "len"))) corpusType_4) (.return_ (.ref (.var (.name "len")))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.name "len")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_802 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Elision[0,0].IteratorDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_372, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 0) (.clo "IteratorStep" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false)]) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_803 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Elision[1,0].ArrayAccumulation",
  params := [{ name := "this", ty := corpusType_373, optional := false }, { name := "array", ty := corpusType_66, optional := false }, { name := "nextIndex", ty := corpusType_23, optional := false }],
  retTy := corpusType_368,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArrayAccumulation" [(.ref (.var (.name "array"))), (.binary .add (.ref (.var (.name "nextIndex"))) (.math { num := 1, den := 1 }))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_804 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Elision[1,0].IteratorDestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_373, optional := false }, { name := "iteratorRecord", ty := corpusType_55, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "IteratorDestructuringAssignmentEvaluation" [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.if_ (.binary .eq (.ref (.field (.var (.name "iteratorRecord")) (.str "Done"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "IteratorStep" []) [(.ref (.var (.name "iteratorRecord")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false)]) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_805 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EmptyMatcher",
  params := [],
  retTy := corpusType_37,
  body := (.seq [(.expr (.yet "Return a new Matcher with parameters (_x_, _c_) that captures nothing and performs the following steps when called:\n  1. Assert: _x_ is a Match State.\n  1. Assert: _c_ is a Matcher Continuation.\n  1. Return _c_(_x_)."))])
}

def corpusFunc_806 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EmptyStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_374, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_807 : Func :=
{
  main := false,
  kind := .absOp,
  name := "Encode",
  params := [{ name := "string", ty := corpusType_21, optional := false }, { name := "extraUnescaped", ty := corpusType_21, optional := false }],
  retTy := corpusType_353,
  body := (.seq [(.let_ "len" (.sizeOf (.ref (.var (.name "string"))))), (.let_ "R" (.str "")), (.expr (.yet "Let _alwaysUnescaped_ be the string-concatenation of the ASCII word characters and *\"-.!~\\*'()\"*.")), (.let_ "unescapedSet" (.variadic .concat [(.ref (.var (.name "alwaysUnescaped"))), (.ref (.var (.name "extraUnescaped")))])), (.let_ "k" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "k"))) (.ref (.var (.name "len")))) (.seq [(.let_ "C" (.ref (.field (.var (.name "string")) (.ref (.var (.name "k")))))), (.if_ (.contains (.ref (.var (.name "unescapedSet"))) (.ref (.var (.name "C")))) (.seq [(.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.math { num := 1, den := 1 }))), (.assign (.var (.name "R")) (.variadic .concat [(.ref (.var (.name "R"))), (.ref (.var (.name "C")))]))]) (.seq [(.call (.temp 0) (.clo "CodePointAt" []) [(.ref (.var (.name "string"))), (.ref (.var (.name "k")))]), (.let_ "cp" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.field (.var (.name "cp")) (.str "IsUnpairedSurrogate"))) (.bool true)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%URIError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.assign (.var (.name "k")) (.binary .add (.ref (.var (.name "k"))) (.ref (.field (.var (.name "cp")) (.str "CodeUnitCount"))))), (.expr (.yet "Let _Octets_ be the List of octets resulting by applying the UTF-8 transformation to _cp_.[[CodePoint]].")), (.assign (.var (.temp 4)) (.ref (.var (.name "Octets")))), (.assign (.var (.temp 3)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 3))) (.sizeOf (.ref (.var (.temp 4))))) (.seq [(.let_ "octet" (.ref (.field (.var (.temp 4)) (.ref (.var (.temp 3)))))), (.expr (.yet "Let _hex_ be the String representation of _octet_, formatted as an uppercase hexadecimal number.")), (.call (.temp 5) (.clo "StringPad" []) [(.ref (.var (.name "hex"))), (.math { num := 2, den := 1 }), (.str "0"), (.enum "start")]), (.assign (.var (.name "R")) (.variadic .concat [(.ref (.var (.name "R"))), (.str "%"), (.ref (.var (.temp 5)))])), (.assign (.var (.temp 3)) (.binary .add (.ref (.var (.temp 3))) (.math { num := 1, den := 1 })))]))]) false)])), (.if_ (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.return_ (.ref (.var (.name "R")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "R")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_808 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EncodeForRegExpEscape",
  params := [{ name := "cp", ty := corpusType_375, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.if_ (.yet "_cp_ is matched by |SyntaxCharacter| or _cp_ is U+002F (SOLIDUS)") (.seq [(.call (.temp 0) (.clo "UTF16EncodeCodePoint" []) [(.ref (.var (.name "cp")))]), (.return_ (.variadic .concat [(.codeUnit 92), (.ref (.var (.temp 0)))]))]) (.seq []) false), (.if_ (.yet "_cp_ is a code point listed in the “Code Point” column of <emu-xref href=\"#table-controlescape-code-point-values\"></emu-xref>") (.seq [(.expr (.yet "Return the string-concatenation of 0x005C (REVERSE SOLIDUS) and the string in the “ControlEscape” column of the row whose “Code Point” column contains _cp_."))]) (.seq []) false), (.let_ "otherPunctuators" (.variadic .concat [(.str ",-=<>#&!%:;@~'`"), (.codeUnit 34)])), (.call (.temp 1) (.clo "StringToCodePoints" []) [(.ref (.var (.name "otherPunctuators")))]), (.let_ "toEscape" (.ref (.var (.temp 1)))), (.if_ (.yet "_toEscape_ contains _cp_, _cp_ is matched by either |WhiteSpace| or |LineTerminator|, or _cp_ has the same numeric value as a leading surrogate or trailing surrogate") (.seq [(.let_ "cpNum" (.convert .toMath (.ref (.var (.name "cp"))))), (.if_ (.unary .not (.binary .lt (.math { num := 255, den := 1 }) (.ref (.var (.name "cpNum"))))) (.seq [(.call (.temp 2) (.clo "Number::toString" []) [(.convert .toNumber (.ref (.var (.name "cpNum")))), (.math { num := 16, den := 1 })]), (.let_ "hex" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "StringPad" []) [(.ref (.var (.name "hex"))), (.math { num := 2, den := 1 }), (.str "0"), (.enum "start")]), (.return_ (.variadic .concat [(.codeUnit 92), (.str "x"), (.ref (.var (.temp 3)))]))]) (.seq []) false), (.let_ "escaped" (.str "")), (.call (.temp 4) (.clo "UTF16EncodeCodePoint" []) [(.ref (.var (.name "cp")))]), (.let_ "codeUnits" (.ref (.var (.temp 4)))), (.expr (.yet "For each code unit _cu_ of _codeUnits_, do\n  1. Set _escaped_ to the string-concatenation of _escaped_ and UnicodeEscape(_cu_).")), (.return_ (.ref (.var (.name "escaped"))))]) (.seq []) false), (.call (.temp 5) (.clo "UTF16EncodeCodePoint" []) [(.ref (.var (.name "cp")))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_809 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EnqueueAtomicsWaitAsyncTimeoutJob",
  params := [{ name := "WL", ty := corpusType_13, optional := false }, { name := "waiterRecord", ty := corpusType_14, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.let_ "timeoutJob" (.clo "EnqueueAtomicsWaitAsyncTimeoutJob:clo0" ["WL", "waiterRecord"])), (.expr (.yet "Let _now_ be the time value (UTC) identifying the current time.")), (.let_ "currentRealm" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), (.call (.temp 0) (.clo "HostEnqueueTimeoutJob" []) [(.ref (.var (.name "timeoutJob"))), (.ref (.var (.name "currentRealm"))), (.binary .sub (.convert .toNumber (.ref (.field (.var (.name "waiterRecord")) (.str "TimeoutTime")))) (.ref (.var (.name "now"))))]), (.return_ (.enum "unused"))])
}

def corpusFunc_810 : Func :=
{
  main := false,
  kind := .clo,
  name := "EnqueueAtomicsWaitAsyncTimeoutJob:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EnterCriticalSection" []) [(.ref (.var (.name "WL")))]), (.if_ (.contains (.ref (.field (.var (.name "WL")) (.str "Waiters"))) (.ref (.var (.name "waiterRecord")))) (.seq [(.expr (.yet "Let _timeOfJobExecution_ be the time value (UTC) identifying the current time.")), (.assert (.unary .not (.binary .lt (.convert .toMath (.ref (.var (.name "timeOfJobExecution")))) (.ref (.field (.var (.name "waiterRecord")) (.str "TimeoutTime")))))), (.assign (.field (.var (.name "waiterRecord")) (.str "Result")) (.str "timed-out")), (.call (.temp 1) (.clo "RemoveWaiter" []) [(.ref (.var (.name "WL"))), (.ref (.var (.name "waiterRecord")))]), (.call (.temp 2) (.clo "NotifyWaiter" []) [(.ref (.var (.name "WL"))), (.ref (.var (.name "waiterRecord")))])]) (.seq []) false), (.call (.temp 3) (.clo "LeaveCriticalSection" []) [(.ref (.var (.name "WL")))]), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_811 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EnqueueResolveInAgentJob",
  params := [{ name := "agentSignifier", ty := corpusType_24, optional := false }, { name := "promiseCapability", ty := corpusType_111, optional := false }, { name := "resolution", ty := corpusType_376, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.let_ "resolveJob" (.clo "EnqueueResolveInAgentJob:clo0" ["agentSignifier", "promiseCapability", "resolution"])), (.call (.temp 0) (.clo "GetFunctionRealm" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Resolve")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "realmInTargetAgent" (.ref (.var (.temp 0)))), (.assert (.binary .eq (.ref (.var (.name "agentSignifier"))) (.ref (.field (.var (.name "realmInTargetAgent")) (.str "AgentSignifier"))))), (.call (.temp 1) (.clo "HostEnqueueGenericJob" []) [(.ref (.var (.name "resolveJob"))), (.ref (.var (.name "realmInTargetAgent")))]), (.return_ (.enum "unused"))])
}

def corpusFunc_812 : Func :=
{
  main := false,
  kind := .clo,
  name := "EnqueueResolveInAgentJob:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "AgentSignifier" []) []), (.assert (.binary .eq (.ref (.var (.temp 0))) (.ref (.var (.name "agentSignifier"))))), (.call (.temp 1) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.var (.name "resolution")))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.call (.temp 2) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_813 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EnterCriticalSection",
  params := [{ name := "WL", ty := corpusType_13, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.yet "The surrounding agent is not in the critical section for any WaiterList Record")), (.expr (.yet "Wait until no agent is in the critical section for _WL_, then enter the critical section for _WL_ (without allowing any other agent to enter).")), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "WL")) (.str "MostRecentLeaveEvent"))) (.enum "empty"))) (.seq [.nop, (.let_ "AR" (.ref (.var (.global "AGENT_RECORD")))), (.let_ "execution" (.ref (.field (.var (.name "AR")) (.str "CandidateExecution")))), (.expr (.yet "Let _eventsRecord_ be the Agent Events Record of _execution_.[[EventsRecords]] whose [[AgentSignifier]] is AgentSignifier().")), (.expr (.yet "Let _enterEvent_ be a new Synchronize event.")), (.push (.ref (.var (.name "enterEvent"))) (.ref (.field (.var (.name "eventsRecord")) (.str "EventList"))) false), (.expr (.yet "Append (_WL_.[[MostRecentLeaveEvent]], _enterEvent_) to _eventsRecord_.[[AgentSynchronizesWith]]."))]) (.seq []) false), (.return_ (.enum "unused"))])
}

def corpusFunc_814 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EnumerableOwnProperties",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "kind", ty := corpusType_315, optional := false }],
  retTy := corpusType_332,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "OwnPropertyKeys"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "ownKeys" (.ref (.var (.temp 0)))), (.let_ "results" (.list [])), (.assign (.var (.temp 2)) (.ref (.var (.name "ownKeys")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "key" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.if_ (.typeCheck (.ref (.var (.name "key"))) corpusType_21) (.seq [(.call (.temp 3) (.ref (.field (.var (.name "O")) (.str "GetOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "key")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "desc" (.ref (.var (.temp 3)))), (.if_ (.binary .and (.unary .not (.binary .eq (.ref (.var (.name "desc"))) .undef)) (.binary .eq (.ref (.field (.var (.name "desc")) (.str "Enumerable"))) (.bool true))) (.seq [(.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "key")) (.seq [(.push (.ref (.var (.name "key"))) (.ref (.var (.name "results"))) false)]) (.seq [(.call (.temp 4) (.clo "Get" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "key")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "kind"))) (.enum "value")) (.seq [(.push (.ref (.var (.name "value"))) (.ref (.var (.name "results"))) false)]) (.seq [(.assert (.binary .eq (.ref (.var (.name "kind"))) (.enum "key+value"))), (.call (.temp 5) (.clo "CreateArrayFromList" []) [(.list [(.ref (.var (.name "key"))), (.ref (.var (.name "value")))])]), (.let_ "entry" (.ref (.var (.temp 5)))), (.push (.ref (.var (.name "entry"))) (.ref (.var (.name "results"))) false)]) false)]) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "results"))) corpusType_4) (.return_ (.ref (.var (.name "results")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "results")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_815 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EnumerateObjectProperties",
  params := [{ name := "O", ty := corpusType_0, optional := false }],
  retTy := corpusType_377,
  body := (.seq [(.call (.temp 0) (.clo "CreateForInIterator" []) [(.ref (.var (.name "O")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_816 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_378, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_817 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_378, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "IsLooselyEqual" []) [(.ref (.var (.name "rVal"))), (.ref (.var (.name "lVal")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_818 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_378, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_819 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_378, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_820 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[2,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_379, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_821 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_379, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "IsLooselyEqual" []) [(.ref (.var (.name "rVal"))), (.ref (.var (.name "lVal")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "r" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "r"))) (.bool true)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_822 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_379, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_823 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[2,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_379, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_824 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[3,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_380, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_825 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[3,0].Evaluation",
  params := [{ name := "this", ty := corpusType_380, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "IsStrictlyEqual" []) [(.ref (.var (.name "rVal"))), (.ref (.var (.name "lVal")))]), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_826 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_380, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_827 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[3,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_380, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_828 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[4,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_381, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_829 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[4,0].Evaluation",
  params := [{ name := "this", ty := corpusType_381, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "IsStrictlyEqual" []) [(.ref (.var (.name "rVal"))), (.ref (.var (.name "lVal")))]), (.let_ "r" (.ref (.var (.temp 4)))), (.if_ (.binary .eq (.ref (.var (.name "r"))) (.bool true)) (.seq [(.call (.temp 5) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_830 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[4,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_381, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_831 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "EqualityExpression[4,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_381, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_832 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EscapeRegExpPattern",
  params := [{ name := "P", ty := corpusType_21, optional := false }, { name := "F", ty := corpusType_21, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.if_ (.contains (.ref (.var (.name "F"))) (.str "v")) (.seq [(.expr (.yet "Let _patternSymbol_ be |Pattern[+UnicodeMode, +UnicodeSetsMode]|."))]) (.seq [(.if_ (.contains (.ref (.var (.name "F"))) (.str "u")) (.seq [(.expr (.yet "Let _patternSymbol_ be |Pattern[+UnicodeMode, ~UnicodeSetsMode]|."))]) (.seq [(.expr (.yet "Let _patternSymbol_ be |Pattern[~UnicodeMode, ~UnicodeSetsMode]|."))]) false)]) false), (.expr (.yet "Let _S_ be a String in the form of a _patternSymbol_ equivalent to _P_ interpreted as UTF-16 encoded Unicode code points (<emu-xref href=\"#sec-ecmascript-language-types-string-type\"></emu-xref>), in which certain code points are escaped as described below. _S_ may or may not differ from _P_; however, the Abstract Closure that would result from evaluating _S_ as a _patternSymbol_ must behave identically to the Abstract Closure given by the constructed object's [[RegExpMatcher]] internal slot. Multiple calls to this abstract operation using the same values for _P_ and _F_ must produce identical results.")), (.expr (.yet "The code points `/` or any |LineTerminator| occurring in the pattern shall be escaped in _S_ as necessary to ensure that the string-concatenation of *\"/\"*, _S_, *\"/\"*, and _F_ can be parsed (in an appropriate lexical context) as a |RegularExpressionLiteral| that behaves identically to the constructed regular expression. For example, if _P_ is *\"/\"*, then _S_ could be *\"\\\\/\"* or *\"\\\\u002F\"*, among other possibilities, but not *\"/\"*, because `///` followed by _F_ would be parsed as a |SingleLineComment| rather than a |RegularExpressionLiteral|. If _P_ is the empty String, this specification can be met by letting _S_ be *\"(?:)\"*.")), (.return_ (.ref (.var (.name "S"))))])
}

def corpusFunc_833 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EvalDeclarationInstantiation",
  params := [{ name := "body", ty := corpusType_382, optional := false }, { name := "varEnv", ty := corpusType_125, optional := false }, { name := "lexEnv", ty := corpusType_189, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }, { name := "strict", ty := corpusType_19, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "body"))) "VarDeclaredNames" []), (.let_ "varNames" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.var (.name "body"))) "VarScopedDeclarations" []), (.let_ "varDeclarations" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "strict"))) (.bool false)) (.seq [(.if_ (.typeCheck (.ref (.var (.name "varEnv"))) corpusType_212) (.seq [(.assign (.var (.temp 3)) (.ref (.var (.name "varNames")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "name" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.call (.temp 4) (.clo "HasLexicalDeclaration" []) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "name")))]), (.if_ (.binary .eq (.ref (.var (.temp 4))) (.bool true)) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), .nop, (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.let_ "thisEnv" (.ref (.var (.name "lexEnv")))), (.assert (.yet "The following loop will terminate")), (.while_ (.unary .not (.binary .eq (.ref (.var (.name "thisEnv"))) (.ref (.var (.name "varEnv"))))) (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "thisEnv"))) corpusType_383)) (.seq [.nop, (.assign (.var (.temp 8)) (.ref (.var (.name "varNames")))), (.assign (.var (.temp 7)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 7))) (.sizeOf (.ref (.var (.temp 8))))) (.seq [(.let_ "name" (.ref (.field (.var (.temp 8)) (.ref (.var (.temp 7)))))), (.call (.temp 9) (.ref (.field (.var (.name "thisEnv")) (.str "HasBinding"))) [(.ref (.var (.name "thisEnv"))), (.ref (.var (.name "name")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_6)), (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))), (.if_ (.binary .eq (.ref (.var (.temp 9))) (.bool true)) (.seq [(.if_ (.yet "the host is a web browser or otherwise supports <emu-xref href=\"#sec-variablestatements-in-catch-blocks\" title></emu-xref>") (.seq [(.expr (.yet "If _thisEnv_ is not the Environment Record for a |Catch| clause, throw a *SyntaxError* exception."))]) (.seq [(.call (.temp 10) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 11) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 10)))]), (.return_ (.ref (.var (.temp 11))))]) false)]) (.seq []) false), .nop, (.assign (.var (.temp 7)) (.binary .add (.ref (.var (.temp 7))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.assign (.var (.name "thisEnv")) (.ref (.field (.var (.name "thisEnv")) (.str "OuterEnv"))))]))]) (.seq []) false), (.let_ "privateIdentifiers" (.list [])), (.let_ "pointer" (.ref (.var (.name "privateEnv")))), (.while_ (.unary .not (.binary .eq (.ref (.var (.name "pointer"))) .null)) (.seq [(.assign (.var (.temp 13)) (.ref (.field (.var (.name "pointer")) (.str "Names")))), (.assign (.var (.temp 12)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 12))) (.sizeOf (.ref (.var (.temp 13))))) (.seq [(.let_ "binding" (.ref (.field (.var (.temp 13)) (.ref (.var (.temp 12)))))), (.if_ (.typeCheck (.ref (.var (.name "binding"))) corpusType_290) (.seq [(.if_ (.unary .not (.contains (.ref (.var (.name "privateIdentifiers"))) (.ref (.field (.var (.name "binding")) (.str "Description"))))) (.seq [(.push (.ref (.field (.var (.name "binding")) (.str "Description"))) (.ref (.var (.name "privateIdentifiers"))) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 12)) (.binary .add (.ref (.var (.temp 12))) (.math { num := 1, den := 1 })))])), (.assign (.var (.name "pointer")) (.ref (.field (.var (.name "pointer")) (.str "OuterPrivateEnvironment"))))])), (.sdoCall (.temp 14) (.ref (.var (.name "body"))) "AllPrivateIdentifiersValid" [(.ref (.var (.name "privateIdentifiers")))]), (.if_ (.binary .eq (.ref (.var (.temp 14))) (.bool false)) (.seq [(.call (.temp 15) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%SyntaxError.prototype%")]), (.call (.temp 16) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 15)))]), (.return_ (.ref (.var (.temp 16))))]) (.seq []) false), (.let_ "functionsToInitialize" (.list [])), (.let_ "declaredFunctionNames" (.list [])), (.assign (.var (.temp 18)) (.ref (.var (.name "varDeclarations")))), (.assign (.var (.temp 17)) (.binary .sub (.sizeOf (.ref (.var (.temp 18)))) (.math { num := 1, den := 1 }))), (.while_ (.unary .not (.binary .lt (.ref (.var (.temp 17))) (.math { num := 0, den := 1 }))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 18)) (.ref (.var (.temp 17)))))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "d"))) corpusType_384)) (.seq [(.assert (.typeCheck (.ref (.var (.name "d"))) corpusType_190)), .nop, (.sdoCall (.temp 19) (.ref (.var (.name "d"))) "BoundNames" []), (.let_ "fn" (.ref (.field (.var (.temp 19)) (.math { num := 0, den := 1 })))), (.if_ (.unary .not (.contains (.ref (.var (.name "declaredFunctionNames"))) (.ref (.var (.name "fn"))))) (.seq [(.if_ (.typeCheck (.ref (.var (.name "varEnv"))) corpusType_212) (.seq [(.call (.temp 20) (.clo "CanDeclareGlobalFunction" []) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "fn")))]), (.assert (.typeCheck (.ref (.var (.temp 20))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 20))) corpusType_5) (.return_ (.ref (.var (.temp 20)))) (.assign (.var (.temp 20)) (.ref (.field (.var (.temp 20)) (.str "Value")))) false), (.let_ "fnDefinable" (.ref (.var (.temp 20)))), (.if_ (.binary .eq (.ref (.var (.name "fnDefinable"))) (.bool false)) (.seq [(.call (.temp 21) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 22) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 21)))]), (.return_ (.ref (.var (.temp 22))))]) (.seq []) false)]) (.seq []) false), (.push (.ref (.var (.name "fn"))) (.ref (.var (.name "declaredFunctionNames"))) false), (.push (.ref (.var (.name "d"))) (.ref (.var (.name "functionsToInitialize"))) true)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 17)) (.binary .sub (.ref (.var (.temp 17))) (.math { num := 1, den := 1 })))])), (.let_ "declaredVarNames" (.list [])), (.assign (.var (.temp 24)) (.ref (.var (.name "varDeclarations")))), (.assign (.var (.temp 23)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 23))) (.sizeOf (.ref (.var (.temp 24))))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 24)) (.ref (.var (.temp 23)))))), (.if_ (.typeCheck (.ref (.var (.name "d"))) corpusType_384) (.seq [(.sdoCall (.temp 27) (.ref (.var (.name "d"))) "BoundNames" []), (.assign (.var (.temp 26)) (.ref (.var (.temp 27)))), (.assign (.var (.temp 25)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 25))) (.sizeOf (.ref (.var (.temp 26))))) (.seq [(.let_ "vn" (.ref (.field (.var (.temp 26)) (.ref (.var (.temp 25)))))), (.if_ (.typeCheck (.ref (.var (.name "vn"))) corpusType_21) (.seq [(.if_ (.unary .not (.contains (.ref (.var (.name "declaredFunctionNames"))) (.ref (.var (.name "vn"))))) (.seq [(.if_ (.typeCheck (.ref (.var (.name "varEnv"))) corpusType_212) (.seq [(.call (.temp 28) (.clo "CanDeclareGlobalVar" []) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "vn")))]), (.assert (.typeCheck (.ref (.var (.temp 28))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 28))) corpusType_5) (.return_ (.ref (.var (.temp 28)))) (.assign (.var (.temp 28)) (.ref (.field (.var (.temp 28)) (.str "Value")))) false), (.let_ "vnDefinable" (.ref (.var (.temp 28)))), (.if_ (.binary .eq (.ref (.var (.name "vnDefinable"))) (.bool false)) (.seq [(.call (.temp 29) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 30) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 29)))]), (.return_ (.ref (.var (.temp 30))))]) (.seq []) false)]) (.seq []) false), (.if_ (.unary .not (.contains (.ref (.var (.name "declaredVarNames"))) (.ref (.var (.name "vn"))))) (.seq [(.push (.ref (.var (.name "vn"))) (.ref (.var (.name "declaredVarNames"))) false)]) (.seq []) false)]) (.seq []) false)]) (.seq []) false), (.assign (.var (.temp 25)) (.binary .add (.ref (.var (.temp 25))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.assign (.var (.temp 23)) (.binary .add (.ref (.var (.temp 23))) (.math { num := 1, den := 1 })))])), (.if_ (.bool false) (.seq [(.call (.temp 31) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "declaredFunctionNames"))), (.ref (.var (.name "declaredVarNames")))])]), (.let_ "declaredFunctionOrVarNames" (.ref (.var (.temp 31)))), (.expr (.yet "For each |FunctionDeclaration| _f_ that is directly contained in the |StatementList| of any |Block|, |CaseClause|, or |DefaultClause| _x_ such that _body_ Contains _x_ is *true*, do\n  1. Let _F_ be the StringValue of the |BindingIdentifier| of _f_.\n  1. If replacing the |FunctionDeclaration| _f_ with a |VariableStatement| that has _F_ as a |BindingIdentifier| would not produce any Early Errors for _body_, then\n    1. Let _bindingExists_ be *false*.\n    1. Set _thisEnv_ to _lexEnv_.\n    1. Assert: The following loop will terminate.\n    1. Repeat, while _thisEnv_ is not _varEnv_,\n      1. If _thisEnv_ is not an Object Environment Record, then\n        1. If ! _thisEnv_.HasBinding(_F_) is *true*, then\n          1. [id=\"step-evaldeclarationinstantiation-web-compat-bindingexists\",normative-optional] If the host is a web browser or otherwise supports <emu-xref href=\"#sec-variablestatements-in-catch-blocks\" title></emu-xref>, then\n            1. If _thisEnv_ is not the Environment Record for a |Catch| clause, set _bindingExists_ to *true*.\n          1. Else,\n            1. Set _bindingExists_ to *true*.\n      1. Set _thisEnv_ to _thisEnv_.[[OuterEnv]].\n    1. If _bindingExists_ is *false* and _varEnv_ is a Global Environment Record, then\n      1. If HasLexicalDeclaration(_varEnv_, _F_) is *false*, then\n        1. Let _fnDefinable_ be ? CanDeclareGlobalVar(_varEnv_, _F_).\n      1. Else,\n        1. Let _fnDefinable_ be *false*.\n    1. Else,\n      1. Let _fnDefinable_ be *true*.\n    1. If _bindingExists_ is *false* and _fnDefinable_ is *true*, then\n      1. If _declaredFunctionOrVarNames_ does not contain _F_, then\n        1. If _varEnv_ is a Global Environment Record, then\n          1. Perform ? CreateGlobalVarBinding(_varEnv_, _F_, *true*).\n        1. Else,\n          1. Set _bindingExists_ to ! _varEnv_.HasBinding(_F_).\n          1. If _bindingExists_ is *false*, then\n            1. Perform ! _varEnv_.CreateMutableBinding(_F_, *true*).\n            1. Perform ! _varEnv_.InitializeBinding(_F_, *undefined*).\n        1. Append _F_ to _declaredFunctionOrVarNames_.\n      1. [id=\"step-evaldeclarationinstantiation-alt-funcdecl-eval\"] When the |FunctionDeclaration| _f_ is evaluated, perform the following steps in place of the |FunctionDeclaration| Evaluation algorithm provided in <emu-xref href=\"#sec-function-definitions-runtime-semantics-evaluation\"></emu-xref>:\n        1. Let _gEnv_ be the running execution context's VariableEnvironment.\n        1. Let _bEnv_ be the running execution context's LexicalEnvironment.\n        1. Let _fObj_ be ! _bEnv_.GetBindingValue(_F_, *false*).\n        1. Perform ? <emu-meta effects=\"user-code\">_gEnv_.SetMutableBinding(_F_, _fObj_, *false*)</emu-meta>.\n        1. Return ~unused~."))]) (.seq []) false), .nop, (.sdoCall (.temp 32) (.ref (.var (.name "body"))) "LexicallyScopedDeclarations" []), (.let_ "lexDeclarations" (.ref (.var (.temp 32)))), (.assign (.var (.temp 34)) (.ref (.var (.name "lexDeclarations")))), (.assign (.var (.temp 33)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 33))) (.sizeOf (.ref (.var (.temp 34))))) (.seq [(.let_ "d" (.ref (.field (.var (.temp 34)) (.ref (.var (.temp 33)))))), .nop, (.sdoCall (.temp 37) (.ref (.var (.name "d"))) "BoundNames" []), (.assign (.var (.temp 36)) (.ref (.var (.temp 37)))), (.assign (.var (.temp 35)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 35))) (.sizeOf (.ref (.var (.temp 36))))) (.seq [(.let_ "dn" (.ref (.field (.var (.temp 36)) (.ref (.var (.temp 35)))))), (.sdoCall (.temp 38) (.ref (.var (.name "d"))) "IsConstantDeclaration" []), (.if_ (.binary .eq (.ref (.var (.temp 38))) (.bool true)) (.seq [(.call (.temp 39) (.ref (.field (.var (.name "lexEnv")) (.str "CreateImmutableBinding"))) [(.ref (.var (.name "lexEnv"))), (.ref (.var (.name "dn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 39))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 39))) corpusType_5) (.return_ (.ref (.var (.temp 39)))) (.assign (.var (.temp 39)) (.ref (.field (.var (.temp 39)) (.str "Value")))) false)]) (.seq [(.call (.temp 40) (.ref (.field (.var (.name "lexEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "lexEnv"))), (.ref (.var (.name "dn"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 40))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 40))) corpusType_5) (.return_ (.ref (.var (.temp 40)))) (.assign (.var (.temp 40)) (.ref (.field (.var (.temp 40)) (.str "Value")))) false)]) false), (.assign (.var (.temp 35)) (.binary .add (.ref (.var (.temp 35))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 33)) (.binary .add (.ref (.var (.temp 33))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 42)) (.ref (.var (.name "functionsToInitialize")))), (.assign (.var (.temp 41)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 41))) (.sizeOf (.ref (.var (.temp 42))))) (.seq [(.let_ "f" (.ref (.field (.var (.temp 42)) (.ref (.var (.temp 41)))))), (.if_ (.typeCheck (.ref (.var (.name "f"))) corpusType_114) (.seq [(.sdoCall (.temp 43) (.ref (.var (.name "f"))) "BoundNames" []), (.let_ "fn" (.ref (.field (.var (.temp 43)) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 44) (.ref (.var (.name "f"))) "InstantiateFunctionObject" [(.ref (.var (.name "lexEnv"))), (.ref (.var (.name "privateEnv")))]), (.let_ "fo" (.ref (.var (.temp 44)))), (.if_ (.typeCheck (.ref (.var (.name "varEnv"))) corpusType_212) (.seq [(.call (.temp 45) (.clo "CreateGlobalFunctionBinding" []) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "fn"))), (.ref (.var (.name "fo"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 45))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 45))) corpusType_5) (.return_ (.ref (.var (.temp 45)))) (.assign (.var (.temp 45)) (.ref (.field (.var (.temp 45)) (.str "Value")))) false)]) (.seq [(.call (.temp 46) (.ref (.field (.var (.name "varEnv")) (.str "HasBinding"))) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "fn")))]), (.assert (.typeCheck (.ref (.var (.temp 46))) corpusType_6)), (.assign (.var (.temp 46)) (.ref (.field (.var (.temp 46)) (.str "Value")))), (.let_ "bindingExists" (.ref (.var (.temp 46)))), (.if_ (.binary .eq (.ref (.var (.name "bindingExists"))) (.bool false)) (.seq [.nop, (.call (.temp 47) (.ref (.field (.var (.name "varEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "fn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 47))) corpusType_6)), (.assign (.var (.temp 47)) (.ref (.field (.var (.temp 47)) (.str "Value")))), (.call (.temp 48) (.ref (.field (.var (.name "varEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "fn"))), (.ref (.var (.name "fo")))]), (.assert (.typeCheck (.ref (.var (.temp 48))) corpusType_6)), (.assign (.var (.temp 48)) (.ref (.field (.var (.temp 48)) (.str "Value"))))]) (.seq [(.call (.temp 49) (.ref (.field (.var (.name "varEnv")) (.str "SetMutableBinding"))) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "fn"))), (.ref (.var (.name "fo"))), (.bool false)]), (.assert (.typeCheck (.ref (.var (.temp 49))) corpusType_6)), (.assign (.var (.temp 49)) (.ref (.field (.var (.temp 49)) (.str "Value"))))]) false)]) false)]) (.seq []) false), (.assign (.var (.temp 41)) (.binary .add (.ref (.var (.temp 41))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 51)) (.ref (.var (.name "declaredVarNames")))), (.assign (.var (.temp 50)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 50))) (.sizeOf (.ref (.var (.temp 51))))) (.seq [(.let_ "vn" (.ref (.field (.var (.temp 51)) (.ref (.var (.temp 50)))))), (.if_ (.typeCheck (.ref (.var (.name "vn"))) corpusType_21) (.seq [(.if_ (.typeCheck (.ref (.var (.name "varEnv"))) corpusType_212) (.seq [(.call (.temp 52) (.clo "CreateGlobalVarBinding" []) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "vn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 52))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 52))) corpusType_5) (.return_ (.ref (.var (.temp 52)))) (.assign (.var (.temp 52)) (.ref (.field (.var (.temp 52)) (.str "Value")))) false)]) (.seq [(.call (.temp 53) (.ref (.field (.var (.name "varEnv")) (.str "HasBinding"))) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "vn")))]), (.assert (.typeCheck (.ref (.var (.temp 53))) corpusType_6)), (.assign (.var (.temp 53)) (.ref (.field (.var (.temp 53)) (.str "Value")))), (.let_ "bindingExists" (.ref (.var (.temp 53)))), (.if_ (.binary .eq (.ref (.var (.name "bindingExists"))) (.bool false)) (.seq [.nop, (.call (.temp 54) (.ref (.field (.var (.name "varEnv")) (.str "CreateMutableBinding"))) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "vn"))), (.bool true)]), (.assert (.typeCheck (.ref (.var (.temp 54))) corpusType_6)), (.assign (.var (.temp 54)) (.ref (.field (.var (.temp 54)) (.str "Value")))), (.call (.temp 55) (.ref (.field (.var (.name "varEnv")) (.str "InitializeBinding"))) [(.ref (.var (.name "varEnv"))), (.ref (.var (.name "vn"))), .undef]), (.assert (.typeCheck (.ref (.var (.temp 55))) corpusType_6)), (.assign (.var (.temp 55)) (.ref (.field (.var (.temp 55)) (.str "Value"))))]) (.seq []) false)]) false)]) (.seq []) false), (.assign (.var (.temp 50)) (.binary .add (.ref (.var (.temp 50))) (.math { num := 1, den := 1 })))])), (.call (.temp 56) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 56))))])
}

def corpusFunc_834 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EvaluateCall",
  params := [{ name := "func", ty := corpusType_11, optional := false }, { name := "ref", ty := corpusType_385, optional := false }, { name := "arguments", ty := corpusType_114, optional := false }, { name := "tailPosition", ty := corpusType_19, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.if_ (.typeCheck (.ref (.var (.name "ref"))) corpusType_203) (.seq [(.call (.temp 0) (.clo "IsPropertyReference" []) [(.ref (.var (.name "ref")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.call (.temp 1) (.clo "GetThisValue" []) [(.ref (.var (.name "ref")))]), (.let_ "thisValue" (.ref (.var (.temp 1))))]) (.seq [(.let_ "refEnv" (.ref (.field (.var (.name "ref")) (.str "Base")))), (.assert (.typeCheck (.ref (.var (.name "refEnv"))) corpusType_125)), (.call (.temp 2) (.ref (.field (.var (.name "refEnv")) (.str "WithBaseObject"))) [(.ref (.var (.name "refEnv")))]), (.let_ "thisValue" (.ref (.var (.temp 2))))]) false)]) (.seq [(.let_ "thisValue" .undef)]) false), (.sdoCall (.temp 3) (.ref (.var (.name "arguments"))) "ArgumentListEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "argList" (.ref (.var (.temp 3)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "func"))) corpusType_0)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "IsCallable" []) [(.ref (.var (.name "func")))]), (.if_ (.binary .eq (.ref (.var (.temp 6))) (.bool false)) (.seq [(.call (.temp 7) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 8) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 7)))]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "tailPosition"))) (.bool true)) (.seq [(.call (.temp 9) (.clo "PrepareForTailCall" []) [])]) (.seq []) false), (.call (.temp 10) (.clo "Call" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "thisValue"))), (.ref (.var (.name "argList")))]), (.assert (.typeCheck (.ref (.var (.temp 10))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 10))) corpusType_5) (.return_ (.ref (.var (.temp 10)))) (.return_ (.ref (.var (.temp 10)))) false)])
}

def corpusFunc_835 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EvaluateImportCall",
  params := [{ name := "specifierExpression", ty := corpusType_114, optional := false }, { name := "optionsExpression", ty := corpusType_114, optional := true }],
  retTy := corpusType_386,
  body := (.seq [(.call (.temp 0) (.clo "GetActiveScriptOrModule" []) []), (.let_ "referrer" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "referrer"))) .null) (.seq [(.assign (.var (.name "referrer")) (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm"))))]) (.seq []) false), (.sdoCall (.temp 1) (.ref (.var (.name "specifierExpression"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "specifierRef" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "specifierRef")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "specifier" (.ref (.var (.temp 2)))), (.if_ (.exists (.var (.name "optionsExpression"))) (.seq [(.sdoCall (.temp 3) (.ref (.var (.name "optionsExpression"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "optionsRef" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "GetValue" []) [(.ref (.var (.name "optionsRef")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "options" (.ref (.var (.temp 4))))]) (.seq [(.let_ "options" .undef)]) false), (.call (.temp 5) (.clo "NewPromiseCapability" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_6)), (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))), (.let_ "promiseCapability" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "ToString" []) [(.ref (.var (.name "specifier")))]), (.call (.temp 7) (.clo "Completion" []) [(.ref (.var (.temp 6)))]), (.let_ "specifierString" (.ref (.var (.temp 7)))), (.assert (.typeCheck (.ref (.var (.name "specifierString"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "specifierString"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "specifierString")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 8) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "specifierString")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.assign (.var (.temp 9)) (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_4) (.return_ (.ref (.var (.temp 9)))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "specifierString"))) corpusType_6)), (.assign (.var (.name "specifierString")) (.ref (.field (.var (.name "specifierString")) (.str "Value")))), (.assign (.var (.name "specifierString")) (.ref (.var (.name "specifierString")))), (.let_ "attributes" (.list [])), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "options"))) .undef)) (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "options"))) corpusType_0)) (.seq [(.call (.temp 11) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 12) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.var (.temp 11)))])]), (.assert (.typeCheck (.ref (.var (.temp 12))) corpusType_6)), (.assign (.var (.temp 12)) (.ref (.field (.var (.temp 12)) (.str "Value")))), (.assign (.var (.temp 13)) (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 13))) corpusType_4) (.return_ (.ref (.var (.temp 13)))) (.seq []) false), (.call (.temp 14) (.clo "NormalCompletion" []) [(.ref (.var (.temp 13)))]), (.return_ (.ref (.var (.temp 14))))]) (.seq []) false), (.call (.temp 15) (.clo "Get" []) [(.ref (.var (.name "options"))), (.str "with")]), (.call (.temp 16) (.clo "Completion" []) [(.ref (.var (.temp 15)))]), (.let_ "attributesObj" (.ref (.var (.temp 16)))), (.assert (.typeCheck (.ref (.var (.name "attributesObj"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "attributesObj"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "attributesObj")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 17) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "attributesObj")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 17))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 17))) corpusType_5) (.return_ (.ref (.var (.temp 17)))) (.assign (.var (.temp 17)) (.ref (.field (.var (.temp 17)) (.str "Value")))) false), (.assign (.var (.temp 18)) (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 18))) corpusType_4) (.return_ (.ref (.var (.temp 18)))) (.seq []) false), (.call (.temp 19) (.clo "NormalCompletion" []) [(.ref (.var (.temp 18)))]), (.return_ (.ref (.var (.temp 19))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "attributesObj"))) corpusType_6)), (.assign (.var (.name "attributesObj")) (.ref (.field (.var (.name "attributesObj")) (.str "Value")))), (.assign (.var (.name "attributesObj")) (.ref (.var (.name "attributesObj")))), (.if_ (.unary .not (.binary .eq (.ref (.var (.name "attributesObj"))) .undef)) (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "attributesObj"))) corpusType_0)) (.seq [(.call (.temp 20) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 21) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.var (.temp 20)))])]), (.assert (.typeCheck (.ref (.var (.temp 21))) corpusType_6)), (.assign (.var (.temp 21)) (.ref (.field (.var (.temp 21)) (.str "Value")))), (.assign (.var (.temp 22)) (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 22))) corpusType_4) (.return_ (.ref (.var (.temp 22)))) (.seq []) false), (.call (.temp 23) (.clo "NormalCompletion" []) [(.ref (.var (.temp 22)))]), (.return_ (.ref (.var (.temp 23))))]) (.seq []) false), (.call (.temp 24) (.clo "EnumerableOwnProperties" []) [(.ref (.var (.name "attributesObj"))), (.enum "key+value")]), (.call (.temp 25) (.clo "Completion" []) [(.ref (.var (.temp 24)))]), (.let_ "entries" (.ref (.var (.temp 25)))), (.assert (.typeCheck (.ref (.var (.name "entries"))) corpusType_4)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "entries"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "entries")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 26) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "entries")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 26))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 26))) corpusType_5) (.return_ (.ref (.var (.temp 26)))) (.assign (.var (.temp 26)) (.ref (.field (.var (.temp 26)) (.str "Value")))) false), (.assign (.var (.temp 27)) (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 27))) corpusType_4) (.return_ (.ref (.var (.temp 27)))) (.seq []) false), (.call (.temp 28) (.clo "NormalCompletion" []) [(.ref (.var (.temp 27)))]), (.return_ (.ref (.var (.temp 28))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "entries"))) corpusType_6)), (.assign (.var (.name "entries")) (.ref (.field (.var (.name "entries")) (.str "Value")))), (.assign (.var (.name "entries")) (.ref (.var (.name "entries")))), (.assign (.var (.temp 30)) (.ref (.var (.name "entries")))), (.assign (.var (.temp 29)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 29))) (.sizeOf (.ref (.var (.temp 30))))) (.seq [(.let_ "entry" (.ref (.field (.var (.temp 30)) (.ref (.var (.temp 29)))))), (.call (.temp 31) (.clo "Get" []) [(.ref (.var (.name "entry"))), (.str "0")]), (.assert (.typeCheck (.ref (.var (.temp 31))) corpusType_6)), (.assign (.var (.temp 31)) (.ref (.field (.var (.temp 31)) (.str "Value")))), (.let_ "key" (.ref (.var (.temp 31)))), (.call (.temp 32) (.clo "Get" []) [(.ref (.var (.name "entry"))), (.str "1")]), (.assert (.typeCheck (.ref (.var (.temp 32))) corpusType_6)), (.assign (.var (.temp 32)) (.ref (.field (.var (.temp 32)) (.str "Value")))), (.let_ "value" (.ref (.var (.temp 32)))), (.if_ (.typeCheck (.ref (.var (.name "key"))) corpusType_21) (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "value"))) corpusType_21)) (.seq [(.call (.temp 33) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 34) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.var (.temp 33)))])]), (.assert (.typeCheck (.ref (.var (.temp 34))) corpusType_6)), (.assign (.var (.temp 34)) (.ref (.field (.var (.temp 34)) (.str "Value")))), (.assign (.var (.temp 35)) (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 35))) corpusType_4) (.return_ (.ref (.var (.temp 35)))) (.seq []) false), (.call (.temp 36) (.clo "NormalCompletion" []) [(.ref (.var (.temp 35)))]), (.return_ (.ref (.var (.temp 36))))]) (.seq []) false), (.push (.record "ImportAttributeRecord" [("Key", (.ref (.var (.name "key")))), ("Value", (.ref (.var (.name "value"))))]) (.ref (.var (.name "attributes"))) false)]) (.seq []) false), (.assign (.var (.temp 29)) (.binary .add (.ref (.var (.temp 29))) (.math { num := 1, den := 1 })))]))]) (.seq []) false), (.call (.temp 37) (.clo "AllImportAttributesSupported" []) [(.ref (.var (.name "attributes")))]), (.if_ (.binary .eq (.ref (.var (.temp 37))) (.bool false)) (.seq [(.call (.temp 38) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 39) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.var (.temp 38)))])]), (.assert (.typeCheck (.ref (.var (.temp 39))) corpusType_6)), (.assign (.var (.temp 39)) (.ref (.field (.var (.temp 39)) (.str "Value")))), (.assign (.var (.temp 40)) (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 40))) corpusType_4) (.return_ (.ref (.var (.temp 40)))) (.seq []) false), (.call (.temp 41) (.clo "NormalCompletion" []) [(.ref (.var (.temp 40)))]), (.return_ (.ref (.var (.temp 41))))]) (.seq []) false), (.expr (.yet "Sort _attributes_ according to the lexicographic order of their [[Key]] field, treating the value of each such field as a sequence of UTF-16 code unit values. NOTE: This sorting is observable only in that hosts are prohibited from changing behaviour based on the order in which attributes are enumerated."))]) (.seq []) false), (.let_ "moduleRequest" (.record "ModuleRequestRecord" [("Specifier", (.ref (.var (.name "specifierString")))), ("Attributes", (.ref (.var (.name "attributes"))))])), (.call (.temp 42) (.clo "HostLoadImportedModule" []) [(.ref (.var (.name "referrer"))), (.ref (.var (.name "moduleRequest"))), (.enum "empty"), (.ref (.var (.name "promiseCapability")))]), (.assign (.var (.temp 43)) (.ref (.field (.var (.name "promiseCapability")) (.str "Promise")))), (.if_ (.typeCheck (.ref (.var (.temp 43))) corpusType_4) (.return_ (.ref (.var (.temp 43)))) (.seq []) false), (.call (.temp 44) (.clo "NormalCompletion" []) [(.ref (.var (.temp 43)))]), (.return_ (.ref (.var (.temp 44))))])
}

def corpusFunc_836 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EvaluateModuleSync",
  params := [{ name := "module", ty := corpusType_327, optional := false }],
  retTy := corpusType_34,
  body := (.seq [(.assert (.unary .not (.typeCheck (.ref (.var (.name "module"))) corpusType_142))), (.call (.temp 0) (.ref (.field (.var (.name "module")) (.str "Evaluate"))) [(.ref (.var (.name "module")))]), (.let_ "promise" (.ref (.var (.temp 0)))), (.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseState"))) (.enum "fulfilled")) (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseState"))) (.enum "rejected")))), (.if_ (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseState"))) (.enum "rejected")) (.seq [(.if_ (.binary .eq (.ref (.field (.var (.name "promise")) (.str "PromiseIsHandled"))) (.bool false)) (.seq [(.call (.temp 1) (.clo "HostPromiseRejectionTracker" []) [(.ref (.var (.name "promise"))), (.str "handle")])]) (.seq []) false), (.assign (.field (.var (.name "promise")) (.str "PromiseIsHandled")) (.bool true)), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.field (.var (.name "promise")) (.str "PromiseResult")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_837 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EvaluateNew",
  params := [{ name := "constructExpr", ty := corpusType_387, optional := false }, { name := "arguments", ty := corpusType_388, optional := false }],
  retTy := corpusType_139,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "constructExpr"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "ref" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "ref")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "constructor" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "arguments"))) (.enum "empty")) (.seq [(.let_ "argList" (.list []))]) (.seq [(.sdoCall (.temp 2) (.ref (.var (.name "arguments"))) "ArgumentListEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "argList" (.ref (.var (.temp 2))))]) false), (.call (.temp 3) (.clo "IsConstructor" []) [(.ref (.var (.name "constructor")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool false)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "Construct" []) [(.ref (.var (.name "constructor"))), (.ref (.var (.name "argList")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)])
}

def corpusFunc_838 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EvaluatePropertyAccessWithExpressionKey",
  params := [{ name := "baseValue", ty := corpusType_11, optional := false }, { name := "expression", ty := corpusType_389, optional := false }, { name := "strict", ty := corpusType_19, optional := false }],
  retTy := corpusType_390,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "expression"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "propertyNameReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "propertyNameReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "propertyNameValue" (.ref (.var (.temp 1)))), .nop, (.assign (.var (.temp 2)) (.record "ReferenceRecord" [("Base", (.ref (.var (.name "baseValue")))), ("ReferencedName", (.ref (.var (.name "propertyNameValue")))), ("Strict", (.ref (.var (.name "strict")))), ("ThisValue", (.enum "empty"))])), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_839 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EvaluatePropertyAccessWithIdentifierKey",
  params := [{ name := "baseValue", ty := corpusType_11, optional := false }, { name := "identifierName", ty := corpusType_391, optional := false }, { name := "strict", ty := corpusType_19, optional := false }],
  retTy := corpusType_203,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "identifierName"))) "StringValue" []), (.let_ "propertyNameString" (.ref (.var (.temp 0)))), (.return_ (.record "ReferenceRecord" [("Base", (.ref (.var (.name "baseValue")))), ("ReferencedName", (.ref (.var (.name "propertyNameString")))), ("Strict", (.ref (.var (.name "strict")))), ("ThisValue", (.enum "empty"))]))])
}

def corpusFunc_840 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EvaluateStringOrNumericBinaryExpression",
  params := [{ name := "leftOperand", ty := corpusType_114, optional := false }, { name := "opText", ty := corpusType_299, optional := false }, { name := "rightOperand", ty := corpusType_114, optional := false }],
  retTy := corpusType_392,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "leftOperand"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "lRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "lRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "lVal" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.var (.name "rightOperand"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "rRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "rRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "rVal" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "ApplyStringOrNumericBinaryOperator" []) [(.ref (.var (.name "lVal"))), (.ref (.var (.name "opText"))), (.ref (.var (.name "rVal")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.return_ (.ref (.var (.temp 4)))) false)])
}

def corpusFunc_841 : Func :=
{
  main := false,
  kind := .absOp,
  name := "EventSet",
  params := [{ name := "execution", ty := corpusType_303, optional := false }],
  retTy := corpusType_393,
  body := (.seq [(.expr (.yet "Let _events_ be an empty Set.")), (.assign (.var (.temp 1)) (.ref (.field (.var (.name "execution")) (.str "EventsRecords")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 0))) (.sizeOf (.ref (.var (.temp 1))))) (.seq [(.let_ "aer" (.ref (.field (.var (.temp 1)) (.ref (.var (.temp 0)))))), (.if_ (.typeCheck (.ref (.var (.name "aer"))) corpusType_394) (.seq [(.expr (.yet "For each Memory event _E_ of _aer_.[[EventList]], do\n  1. Add _E_ to _events_."))]) (.seq []) false), (.assign (.var (.temp 0)) (.binary .add (.ref (.var (.temp 0))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "events"))))])
}

def corpusFunc_842 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ExecuteAsyncModule",
  params := [{ name := "module", ty := corpusType_142, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.binary .or (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating")) (.binary .eq (.ref (.field (.var (.name "module")) (.str "Status"))) (.enum "evaluating-async")))), (.assert (.binary .eq (.ref (.field (.var (.name "module")) (.str "HasTLA"))) (.bool true))), (.call (.temp 0) (.clo "NewPromiseCapability" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Promise%")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "capability" (.ref (.var (.temp 0)))), (.let_ "fulfilledClosure" (.clo "ExecuteAsyncModule:clo0" ["module"])), (.call (.temp 1) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "fulfilledClosure"))), (.math { num := 0, den := 1 }), (.str ""), (.list [])]), (.let_ "onFulfilled" (.ref (.var (.temp 1)))), (.let_ "rejectedClosure" (.clo "ExecuteAsyncModule:clo1" ["module"])), (.call (.temp 2) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "rejectedClosure"))), (.math { num := 0, den := 1 }), (.str ""), (.list [])]), (.let_ "onRejected" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "PerformPromiseThen" []) [(.ref (.field (.var (.name "capability")) (.str "Promise"))), (.ref (.var (.name "onFulfilled"))), (.ref (.var (.name "onRejected")))]), (.call (.temp 4) (.ref (.field (.var (.name "module")) (.str "ExecuteModule"))) [(.ref (.var (.name "module"))), (.ref (.var (.name "capability")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_6)), (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))), (.return_ (.enum "unused"))])
}

def corpusFunc_843 : Func :=
{
  main := false,
  kind := .clo,
  name := "ExecuteAsyncModule:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.call (.temp 0) (.clo "AsyncModuleExecutionFulfilled" []) [(.ref (.var (.name "module")))]), (.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_844 : Func :=
{
  main := false,
  kind := .clo,
  name := "ExecuteAsyncModule:clo1",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "error") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "error"))]) (.let_ "error" .undef) false), (.call (.temp 0) (.clo "AsyncModuleExecutionRejected" []) [(.ref (.var (.name "module"))), (.ref (.var (.name "error")))]), (.call (.temp 1) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_845 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExponentiationExpression[1,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_395, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_846 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExponentiationExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_395, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "EvaluateStringOrNumericBinaryExpression" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.str "**"), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_847 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExponentiationExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_395, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_848 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExponentiationExpression[1,0].IsFunctionDefinition",
  params := [{ name := "this", ty := corpusType_395, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_849 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_850 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_851 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "ModuleRequests" []), (.let_ "module" (.ref (.field (.var (.temp 0)) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportEntriesForModule" [(.ref (.var (.name "module")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_852 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_853 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportedNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_854 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_855 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_856 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "SV" []), (.let_ "specifier" (.ref (.var (.temp 0)))), (.return_ (.list [(.record "ModuleRequestRecord" [("Specifier", (.ref (.var (.name "specifier")))), ("Attributes", (.list []))])]))])
}

def corpusFunc_857 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,1].BoundNames",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_858 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,1].Evaluation",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_859 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,1].ExportEntries",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "ModuleRequests" []), (.let_ "module" (.ref (.field (.var (.temp 0)) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportEntriesForModule" [(.ref (.var (.name "module")))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_860 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,1].ExportedBindings",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_861 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,1].ExportedNames",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportedNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_862 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,1].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_863 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[0,1].ModuleRequests",
  params := [{ name := "this", ty := corpusType_396, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "SV" []), (.let_ "specifier" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "WithClauseToAttributes" []), (.let_ "attributes" (.ref (.var (.temp 1)))), (.return_ (.list [(.record "ModuleRequestRecord" [("Specifier", (.ref (.var (.name "specifier")))), ("Attributes", (.ref (.var (.name "attributes"))))])]))])
}

def corpusFunc_864 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[1,0].BoundNames",
  params := [{ name := "this", ty := corpusType_399, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_865 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_399, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_866 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[1,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_399, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportEntriesForModule" [.null]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_867 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[1,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_399, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ExportedBindings" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_868 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[1,0].IsConstantDeclaration",
  params := [{ name := "this", ty := corpusType_399, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_869 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[1,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_399, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_870 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[1,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_399, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_871 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[2,0].BoundNames",
  params := [{ name := "this", ty := corpusType_400, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_872 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_400, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_873 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[2,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_400, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.let_ "entries" (.list [])), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names" (.ref (.var (.temp 0)))), (.assign (.var (.temp 2)) (.ref (.var (.name "names")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "name" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.push (.record "ExportEntryRecord" [("ModuleRequest", .null), ("ImportName", .null), ("LocalName", (.ref (.var (.name "name")))), ("ExportName", (.ref (.var (.name "name"))))]) (.ref (.var (.name "entries"))) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "entries"))))])
}

def corpusFunc_874 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[2,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_400, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_875 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[2,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_400, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_876 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[2,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_400, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_877 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[2,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_400, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_878 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[3,0].BoundNames",
  params := [{ name := "this", ty := corpusType_401, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_879 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[3,0].Evaluation",
  params := [{ name := "this", ty := corpusType_401, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_880 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[3,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_401, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.let_ "entries" (.list [])), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names" (.ref (.var (.temp 0)))), (.assign (.var (.temp 2)) (.ref (.var (.name "names")))), (.assign (.var (.temp 1)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 1))) (.sizeOf (.ref (.var (.temp 2))))) (.seq [(.let_ "name" (.ref (.field (.var (.temp 2)) (.ref (.var (.temp 1)))))), (.push (.record "ExportEntryRecord" [("ModuleRequest", .null), ("ImportName", .null), ("LocalName", (.ref (.var (.name "name")))), ("ExportName", (.ref (.var (.name "name"))))]) (.ref (.var (.name "entries"))) false), (.assign (.var (.temp 1)) (.binary .add (.ref (.var (.temp 1))) (.math { num := 1, den := 1 })))])), (.return_ (.ref (.var (.name "entries"))))])
}

def corpusFunc_881 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[3,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_401, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_882 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[3,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_401, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_883 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[3,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_401, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "DeclarationPart" []), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_884 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[3,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_401, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_885 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[4,0].BoundNames",
  params := [{ name := "this", ty := corpusType_402, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "declarationNames" (.ref (.var (.temp 0)))), (.expr (.yet "If _declarationNames_ does not include the element *\"\\*default\\*\"*, append *\"\\*default\\*\"* to _declarationNames_.")), (.return_ (.ref (.var (.name "declarationNames"))))])
}

def corpusFunc_886 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[4,0].Evaluation",
  params := [{ name := "this", ty := corpusType_402, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_887 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[4,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_402, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names" (.ref (.var (.temp 0)))), (.let_ "localName" (.ref (.field (.var (.name "names")) (.math { num := 0, den := 1 })))), (.return_ (.list [(.record "ExportEntryRecord" [("ModuleRequest", .null), ("ImportName", .null), ("LocalName", (.ref (.var (.name "localName")))), ("ExportName", (.str "default"))])]))])
}

def corpusFunc_888 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[4,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_402, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_889 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[4,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_402, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "default")]))])
}

def corpusFunc_890 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[4,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_402, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "DeclarationPart" []), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_891 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[4,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_402, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_892 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[5,0].BoundNames",
  params := [{ name := "this", ty := corpusType_403, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "declarationNames" (.ref (.var (.temp 0)))), (.expr (.yet "If _declarationNames_ does not include the element *\"\\*default\\*\"*, append *\"\\*default\\*\"* to _declarationNames_.")), (.return_ (.ref (.var (.name "declarationNames"))))])
}

def corpusFunc_893 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[5,0].Evaluation",
  params := [{ name := "this", ty := corpusType_403, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BindingClassDeclarationEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "value" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "className" (.ref (.field (.var (.temp 1)) (.math { num := 0, den := 1 })))), (.if_ (.binary .eq (.ref (.var (.name "className"))) (.str "*default*")) (.seq [(.let_ "env" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 2) (.clo "InitializeBoundName" []) [(.str "*default*"), (.ref (.var (.name "value"))), (.ref (.var (.name "env")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false)]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_894 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[5,0].ExportEntries",
  params := [{ name := "this", ty := corpusType_403, optional := false }],
  retTy := corpusType_397,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names" (.ref (.var (.temp 0)))), (.let_ "localName" (.ref (.field (.var (.name "names")) (.math { num := 0, den := 1 })))), (.return_ (.list [(.record "ExportEntryRecord" [("ModuleRequest", .null), ("ImportName", .null), ("LocalName", (.ref (.var (.name "localName")))), ("ExportName", (.str "default"))])]))])
}

def corpusFunc_895 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[5,0].ExportedBindings",
  params := [{ name := "this", ty := corpusType_403, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "BoundNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_896 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[5,0].ExportedNames",
  params := [{ name := "this", ty := corpusType_403, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "default")]))])
}

def corpusFunc_897 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[5,0].LexicallyScopedDeclarations",
  params := [{ name := "this", ty := corpusType_403, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))]))])
}

def corpusFunc_898 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[5,0].ModuleRequests",
  params := [{ name := "this", ty := corpusType_403, optional := false }],
  retTy := corpusType_398,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_899 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ExportDeclaration[6,0].BoundNames",
  params := [{ name := "this", ty := corpusType_404, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list [(.str "*default*")]))])
}

end EsmetaIR
