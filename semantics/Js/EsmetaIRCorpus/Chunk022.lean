import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_2200 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NewPromiseCapability",
  params := [{ name := "C", ty := corpusType_11, optional := false }],
  retTy := corpusType_649,
  body := (.seq [(.call (.temp 0) (.clo "IsConstructor" []) [(.ref (.var (.name "C")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.call (.temp 1) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 2) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), .nop, (.let_ "resolvingFunctions" (.record "" [("Resolve", .undef), ("Reject", .undef)])), (.let_ "executorClosure" (.clo "NewPromiseCapability:clo0" ["resolvingFunctions"])), (.call (.temp 3) (.clo "CreateBuiltinFunction" []) [(.ref (.var (.name "executorClosure"))), (.math { num := 2, den := 1 }), (.str ""), (.list [])]), (.let_ "executor" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "Construct" []) [(.ref (.var (.name "C"))), (.list [(.ref (.var (.name "executor")))])]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "promise" (.ref (.var (.temp 4)))), (.call (.temp 5) (.clo "IsCallable" []) [(.ref (.field (.var (.name "resolvingFunctions")) (.str "Resolve")))]), (.if_ (.binary .eq (.ref (.var (.temp 5))) (.bool false)) (.seq [(.call (.temp 6) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 7) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 6)))]), (.return_ (.ref (.var (.temp 7))))]) (.seq []) false), (.call (.temp 8) (.clo "IsCallable" []) [(.ref (.field (.var (.name "resolvingFunctions")) (.str "Reject")))]), (.if_ (.binary .eq (.ref (.var (.temp 8))) (.bool false)) (.seq [(.call (.temp 9) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 10) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 9)))]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false), (.assign (.var (.temp 11)) (.record "PromiseCapabilityRecord" [("Promise", (.ref (.var (.name "promise")))), ("Resolve", (.ref (.field (.var (.name "resolvingFunctions")) (.str "Resolve")))), ("Reject", (.ref (.field (.var (.name "resolvingFunctions")) (.str "Reject"))))])), (.if_ (.typeCheck (.ref (.var (.temp 11))) corpusType_4) (.return_ (.ref (.var (.temp 11)))) (.seq []) false), (.call (.temp 12) (.clo "NormalCompletion" []) [(.ref (.var (.temp 11)))]), (.return_ (.ref (.var (.temp 12))))])
}

def corpusFunc_2201 : Func :=
{
  main := false,
  kind := .clo,
  name := "NewPromiseCapability:clo0",
  params := [{ name := "this", ty := corpusType_17, optional := false }, { name := "ArgumentsList", ty := corpusType_17, optional := false }, { name := "NewTarget", ty := corpusType_17, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.let_ "__args__" (.record "" [])), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "resolve") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "resolve"))]) (.let_ "resolve" .undef) false), (.if_ (.binary .lt (.math { num := 0, den := 1 }) (.sizeOf (.ref (.var (.name "ArgumentsList"))))) (.seq [(.pop (.name "reject") (.ref (.var (.name "ArgumentsList"))) true), (.expand (.var (.name "__args__")) (.str "reject"))]) (.let_ "reject" .undef) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "resolvingFunctions")) (.str "Resolve"))) .undef)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "resolvingFunctions")) (.str "Reject"))) .undef)) (.seq [(.call (.temp 2) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 3) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.assign (.field (.var (.name "resolvingFunctions")) (.str "Resolve")) (.ref (.var (.name "resolve")))), (.assign (.field (.var (.name "resolvingFunctions")) (.str "Reject")) (.ref (.var (.name "reject")))), (.call (.temp 4) (.clo "NormalCompletion" []) [.undef]), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2202 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NewPromiseReactionJob",
  params := [{ name := "reaction", ty := corpusType_650, optional := false }, { name := "argument", ty := corpusType_11, optional := false }],
  retTy := corpusType_651,
  body := (.seq [(.let_ "job" (.clo "NewPromiseReactionJob:clo0" ["reaction", "argument"])), (.let_ "handlerRealm" .null), (.if_ (.unary .not (.binary .eq (.ref (.field (.var (.name "reaction")) (.str "Handler"))) (.enum "empty"))) (.seq [(.call (.temp 0) (.clo "GetFunctionRealm" []) [(.ref (.field (.field (.var (.name "reaction")) (.str "Handler")) (.str "Callback")))]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "getHandlerRealmResult" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "getHandlerRealmResult"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "getHandlerRealmResult")) (.str "Type"))) (.enum "normal"))) (.seq [(.assign (.var (.name "handlerRealm")) (.ref (.field (.var (.name "getHandlerRealmResult")) (.str "Value"))))]) (.seq [(.assign (.var (.name "handlerRealm")) (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm"))))]) false), .nop]) (.seq []) false), (.return_ (.record "" [("Job", (.ref (.var (.name "job")))), ("Realm", (.ref (.var (.name "handlerRealm"))))]))])
}

def corpusFunc_2203 : Func :=
{
  main := false,
  kind := .clo,
  name := "NewPromiseReactionJob:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.let_ "promiseCapability" (.ref (.field (.var (.name "reaction")) (.str "Capability")))), (.let_ "type" (.ref (.field (.var (.name "reaction")) (.str "Type")))), (.let_ "handler" (.ref (.field (.var (.name "reaction")) (.str "Handler")))), (.if_ (.binary .eq (.ref (.var (.name "handler"))) (.enum "empty")) (.seq [(.if_ (.binary .eq (.ref (.var (.name "type"))) (.enum "fulfill")) (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.ref (.var (.name "argument")))]), (.let_ "handlerResult" (.ref (.var (.temp 0))))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "type"))) (.enum "reject"))), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.name "argument")))]), (.let_ "handlerResult" (.ref (.var (.temp 1))))]) false)]) (.seq [(.call (.temp 2) (.clo "HostCallJobCallback" []) [(.ref (.var (.name "handler"))), .undef, (.list [(.ref (.var (.name "argument")))])]), (.call (.temp 3) (.clo "Completion" []) [(.ref (.var (.temp 2)))]), (.let_ "handlerResult" (.ref (.var (.temp 3))))]) false), (.if_ (.binary .eq (.ref (.var (.name "promiseCapability"))) .undef) (.seq [(.assert (.unary .not (.binary .and (.typeCheck (.ref (.var (.name "handlerResult"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "handlerResult")) (.str "Type"))) (.enum "normal")))))), (.call (.temp 4) (.clo "NormalCompletion" []) [(.enum "empty")]), (.return_ (.ref (.var (.temp 4))))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "promiseCapability"))) corpusType_111)), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "handlerResult"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "handlerResult")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 5) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "handlerResult")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.return_ (.ref (.var (.temp 5)))) false)]) (.seq []) false), (.call (.temp 6) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.field (.var (.name "handlerResult")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.return_ (.ref (.var (.temp 6)))) false)])
}

def corpusFunc_2204 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NewPromiseResolveThenableJob",
  params := [{ name := "promiseToResolve", ty := corpusType_122, optional := false }, { name := "thenable", ty := corpusType_0, optional := false }, { name := "then", ty := corpusType_520, optional := false }],
  retTy := corpusType_652,
  body := (.seq [(.let_ "job" (.clo "NewPromiseResolveThenableJob:clo0" ["promiseToResolve", "thenable", "then"])), (.call (.temp 0) (.clo "GetFunctionRealm" []) [(.ref (.field (.var (.name "then")) (.str "Callback")))]), (.call (.temp 1) (.clo "Completion" []) [(.ref (.var (.temp 0)))]), (.let_ "getThenRealmResult" (.ref (.var (.temp 1)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "getThenRealmResult"))) corpusType_4) (.binary .eq (.ref (.field (.var (.name "getThenRealmResult")) (.str "Type"))) (.enum "normal"))) (.seq [(.let_ "thenRealm" (.ref (.field (.var (.name "getThenRealmResult")) (.str "Value"))))]) (.seq [(.let_ "thenRealm" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm"))))]) false), .nop, (.return_ (.record "" [("Job", (.ref (.var (.name "job")))), ("Realm", (.ref (.var (.name "thenRealm"))))]))])
}

def corpusFunc_2205 : Func :=
{
  main := false,
  kind := .clo,
  name := "NewPromiseResolveThenableJob:clo0",
  params := [],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "CreateResolvingFunctions" []) [(.ref (.var (.name "promiseToResolve")))]), (.let_ "resolvingFunctions" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "HostCallJobCallback" []) [(.ref (.var (.name "then"))), (.ref (.var (.name "thenable"))), (.list [(.ref (.field (.var (.name "resolvingFunctions")) (.str "Resolve"))), (.ref (.field (.var (.name "resolvingFunctions")) (.str "Reject")))])]), (.call (.temp 2) (.clo "Completion" []) [(.ref (.var (.temp 1)))]), (.let_ "thenCallResult" (.ref (.var (.temp 2)))), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "thenCallResult"))) corpusType_4) (.unary .not (.binary .eq (.ref (.field (.var (.name "thenCallResult")) (.str "Type"))) (.enum "normal")))) (.seq [(.call (.temp 3) (.clo "Call" []) [(.ref (.field (.var (.name "resolvingFunctions")) (.str "Reject"))), .undef, (.list [(.ref (.field (.var (.name "thenCallResult")) (.str "Value")))])]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "thenCallResult"))) corpusType_6)), (.return_ (.ref (.var (.name "thenCallResult"))))])
}

def corpusFunc_2206 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NewTarget[0,0].AssignmentTargetType",
  params := [{ name := "this", ty := corpusType_653, optional := false }],
  retTy := corpusType_16,
  body := (.seq [(.return_ (.enum "invalid"))])
}

def corpusFunc_2207 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NewTarget[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_653, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "GetNewTarget" []) []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2208 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NonEmptyClassString[0,0].CompileClassSetString",
  params := [{ name := "this", ty := corpusType_654, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_283,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "cs" (.ref (.var (.temp 0)))), (.expr (.yet "Let _s1_ be the sequence of characters that is the single CharSetElement of _cs_.")), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileClassSetString" [(.ref (.var (.name "rer")))]), (.let_ "s2" (.ref (.var (.temp 1)))), (.expr (.yet "Return the concatenation of _s1_ and _s2_."))]) (.seq []) false), (.return_ (.ref (.var (.name "s1"))))])
}

def corpusFunc_2209 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NonEmptyClassString[0,0].MayContainStrings",
  params := [{ name := "this", ty := corpusType_654, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2210 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NonEmptyClassString[0,1].CompileClassSetString",
  params := [{ name := "this", ty := corpusType_654, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_283,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "cs" (.ref (.var (.temp 0)))), (.expr (.yet "Let _s1_ be the sequence of characters that is the single CharSetElement of _cs_.")), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileClassSetString" [(.ref (.var (.name "rer")))]), (.let_ "s2" (.ref (.var (.temp 1)))), (.expr (.yet "Return the concatenation of _s1_ and _s2_."))]) (.seq []) false), (.return_ (.ref (.var (.name "s1"))))])
}

def corpusFunc_2211 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NonEmptyClassString[0,1].MayContainStrings",
  params := [{ name := "this", ty := corpusType_654, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2212 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NonemptyClassRangesNoDash[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_655, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the union of CharSets _A_ and _B_."))])
}

def corpusFunc_2213 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NonemptyClassRangesNoDash[2,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_656, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "C" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "CharacterRange" []) [(.ref (.var (.name "A"))), (.ref (.var (.name "B")))]), (.let_ "D" (.ref (.var (.temp 3)))), (.expr (.yet "Return the union of _D_ and _C_."))])
}

def corpusFunc_2214 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NonemptyClassRanges[1,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_657, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.expr (.yet "Return the union of CharSets _A_ and _B_."))])
}

def corpusFunc_2215 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NonemptyClassRanges[2,0].CompileToCharSet",
  params := [{ name := "this", ty := corpusType_658, optional := false }, { name := "rer", ty := corpusType_25, optional := false }],
  retTy := corpusType_26,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "A" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "B" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "CompileToCharSet" [(.ref (.var (.name "rer")))]), (.let_ "C" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "CharacterRange" []) [(.ref (.var (.name "A"))), (.ref (.var (.name "B")))]), (.let_ "D" (.ref (.var (.temp 3)))), (.expr (.yet "Return the union of _D_ and _C_."))])
}

def corpusFunc_2216 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NormalCompletion",
  params := [{ name := "value", ty := corpusType_659, optional := false }],
  retTy := corpusType_6,
  body := (.seq [(.return_ (.record "CompletionRecord" [("Type", (.enum "normal")), ("Value", (.ref (.var (.name "value")))), ("Target", (.enum "empty"))]))])
}

def corpusFunc_2217 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NotifyWaiter",
  params := [{ name := "WL", ty := corpusType_13, optional := false }, { name := "waiterRecord", ty := corpusType_14, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.yet "The surrounding agent is in the critical section for _WL_")), (.if_ (.binary .eq (.ref (.field (.var (.name "waiterRecord")) (.str "PromiseCapability"))) (.enum "blocking")) (.seq [(.expr (.yet "Wake the agent whose signifier is _waiterRecord_.[[AgentSignifier]] from suspension.")), .nop]) (.seq [(.call (.temp 0) (.clo "AgentSignifier" []) []), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.ref (.field (.var (.name "waiterRecord")) (.str "AgentSignifier")))) (.seq [(.let_ "promiseCapability" (.ref (.field (.var (.name "waiterRecord")) (.str "PromiseCapability")))), (.call (.temp 1) (.clo "Call" []) [(.ref (.field (.var (.name "promiseCapability")) (.str "Resolve"))), .undef, (.list [(.ref (.field (.var (.name "waiterRecord")) (.str "Result")))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value"))))]) (.seq [(.call (.temp 2) (.clo "EnqueueResolveInAgentJob" []) [(.ref (.field (.var (.name "waiterRecord")) (.str "AgentSignifier"))), (.ref (.field (.var (.name "waiterRecord")) (.str "PromiseCapability"))), (.ref (.field (.var (.name "waiterRecord")) (.str "Result")))])]) false)]) false), (.return_ (.enum "unused"))])
}

def corpusFunc_2218 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::add",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) (.number ((0.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((0.0 / 0.0) : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number ((1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((-1.0 / 0.0) : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number ((-1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((1.0 / 0.0) : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) (.number ((1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "x"))) (.number ((-1.0 / 0.0) : Float)))) (.seq [(.return_ (.ref (.var (.name "x"))))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "y"))) (.number ((1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((-1.0 / 0.0) : Float)))) (.seq [(.return_ (.ref (.var (.name "y"))))]) (.seq []) false), (.assert (.binary .and (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "x"))) corpusType_364))) (.typeCheck (.ref (.var (.name "x"))) corpusType_365)) (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "y"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "y"))) corpusType_364))) (.typeCheck (.ref (.var (.name "y"))) corpusType_365)))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (-0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.number (-0.0 : Float)))]) (.seq []) false), (.return_ (.convert .toNumber (.binary .add (.convert .toMath (.ref (.var (.name "x")))) (.convert .toMath (.ref (.var (.name "y")))))))])
}

def corpusFunc_2219 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::bitwiseAND",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.call (.temp 0) (.clo "NumberBitwiseOp" []) [(.str "&"), (.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2220 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::bitwiseNOT",
  params := [{ name := "x", ty := corpusType_42, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.call (.temp 0) (.clo "ToInt32" []) [(.ref (.var (.name "x")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "oldValue" (.ref (.var (.temp 0)))), (.return_ (.unary .bnot (.ref (.var (.name "oldValue")))))])
}

def corpusFunc_2221 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::bitwiseOR",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.call (.temp 0) (.clo "NumberBitwiseOp" []) [(.str "|"), (.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2222 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::bitwiseXOR",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.call (.temp 0) (.clo "NumberBitwiseOp" []) [(.str "^"), (.ref (.var (.name "x"))), (.ref (.var (.name "y")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2223 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::divide",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) (.number ((0.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((0.0 / 0.0) : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) (.number ((1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "x"))) (.number ((-1.0 / 0.0) : Float)))) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "y"))) (.number ((1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((-1.0 / 0.0) : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "y"))) (.number (0.0 : Float))) (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "y"))))) (.seq [(.return_ (.ref (.var (.name "x"))))]) (.seq []) false), (.return_ (.unary .neg (.ref (.var (.name "x")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) (.number ((1.0 / 0.0) : Float))) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) (.number (0.0 : Float))) (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "x"))))) (.seq [(.return_ (.number (0.0 : Float)))]) (.seq []) false), (.return_ (.number (-0.0 : Float)))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) (.number ((-1.0 / 0.0) : Float))) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) (.number (0.0 : Float))) (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "x"))))) (.seq [(.return_ (.number (-0.0 : Float)))]) (.seq []) false), (.return_ (.number (0.0 : Float)))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "x"))) (.number (-0.0 : Float)))) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "y"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "y")))) (.seq [(.return_ (.ref (.var (.name "x"))))]) (.seq []) false), (.return_ (.unary .neg (.ref (.var (.name "x")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) (.number (0.0 : Float))) (.seq [(.if_ (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "x")))) (.seq [(.return_ (.number ((1.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.number ((-1.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float))) (.seq [(.if_ (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "x")))) (.seq [(.return_ (.number ((-1.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.number ((1.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.convert .toNumber (.binary .div (.convert .toMath (.ref (.var (.name "x")))) (.convert .toMath (.ref (.var (.name "y")))))))])
}

def corpusFunc_2224 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::equal",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "x"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "x"))) (.ref (.var (.name "y")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (-0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (0.0 : Float)))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2225 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::exponentiate",
  params := [{ name := "base", ty := corpusType_42, optional := false }, { name := "exponent", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "exponent"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "exponent"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "exponent"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.number (1.0 : Float)))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "base"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "base"))) (.number ((1.0 / 0.0) : Float))) (.seq [(.if_ (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "exponent")))) (.seq [(.return_ (.number ((1.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.number (0.0 : Float)))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "base"))) (.number ((-1.0 / 0.0) : Float))) (.seq [(.if_ (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "exponent")))) (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "exponent"))) corpusType_342) (.binary .eq (.binary .mod (.convert .toMath (.ref (.var (.name "exponent")))) (.math { num := 2, den := 1 })) (.math { num := 1, den := 1 }))) (.seq [(.return_ (.number ((-1.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.number ((1.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "exponent"))) corpusType_342) (.binary .eq (.binary .mod (.convert .toMath (.ref (.var (.name "exponent")))) (.math { num := 2, den := 1 })) (.math { num := 1, den := 1 }))) (.seq [(.return_ (.number (-0.0 : Float)))]) (.seq []) false), (.return_ (.number (0.0 : Float)))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "base"))) (.number (0.0 : Float))) (.seq [(.if_ (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "exponent")))) (.seq [(.return_ (.number (0.0 : Float)))]) (.seq []) false), (.return_ (.number ((1.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "base"))) (.number (-0.0 : Float))) (.seq [(.if_ (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "exponent")))) (.seq [(.if_ (.binary .and (.typeCheck (.ref (.var (.name "exponent"))) corpusType_342) (.binary .eq (.binary .mod (.convert .toMath (.ref (.var (.name "exponent")))) (.math { num := 2, den := 1 })) (.math { num := 1, den := 1 }))) (.seq [(.return_ (.number (-0.0 : Float)))]) (.seq []) false), (.return_ (.number (0.0 : Float)))]) (.seq []) false), (.if_ (.binary .and (.typeCheck (.ref (.var (.name "exponent"))) corpusType_342) (.binary .eq (.binary .mod (.convert .toMath (.ref (.var (.name "exponent")))) (.math { num := 2, den := 1 })) (.math { num := 1, den := 1 }))) (.seq [(.return_ (.number ((-1.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.number ((1.0 / 0.0) : Float)))]) (.seq []) false), (.assert (.unary .not (.binary .or (.binary .eq (.ref (.var (.name "base"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "base"))) (.number (-0.0 : Float)))))), (.if_ (.binary .eq (.ref (.var (.name "exponent"))) (.number ((1.0 / 0.0) : Float))) (.seq [(.if_ (.binary .lt (.math { num := 1, den := 1 }) (.unary .abs (.convert .toMath (.ref (.var (.name "base")))))) (.seq [(.return_ (.number ((1.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .equal (.unary .abs (.convert .toMath (.ref (.var (.name "base"))))) (.math { num := 1, den := 1 })) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.number (0.0 : Float)))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "exponent"))) (.number ((-1.0 / 0.0) : Float))) (.seq [(.if_ (.binary .lt (.math { num := 1, den := 1 }) (.unary .abs (.convert .toMath (.ref (.var (.name "base")))))) (.seq [(.return_ (.number (0.0 : Float)))]) (.seq []) false), (.if_ (.binary .equal (.unary .abs (.convert .toMath (.ref (.var (.name "base"))))) (.math { num := 1, den := 1 })) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.number ((1.0 / 0.0) : Float)))]) (.seq []) false), (.assert (.unary .not (.binary .or (.binary .eq (.ref (.var (.name "exponent"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "exponent"))) (.number (-0.0 : Float)))))), (.if_ (.binary .and (.binary .lt (.ref (.var (.name "base"))) (.number (-0.0 : Float))) (.unary .not (.typeCheck (.ref (.var (.name "exponent"))) corpusType_342))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.convert .toApproxNumber (.binary .pow (.convert .toMath (.ref (.var (.name "base")))) (.convert .toMath (.ref (.var (.name "exponent")))))))])
}

def corpusFunc_2226 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::leftShift",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.call (.temp 0) (.clo "ToInt32" []) [(.ref (.var (.name "x")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "lNum" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToUint32" []) [(.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "rNum" (.ref (.var (.temp 1)))), (.let_ "shiftCount" (.binary .mod (.convert .toMath (.ref (.var (.name "rNum")))) (.math { num := 32, den := 1 }))), (.let_ "result" (.binary .band (.binary .sub (.binary .lshift (.math { num := 1, den := 1 }) (.math { num := 32, den := 1 })) (.math { num := 1, den := 1 })) (.binary .lshift (.convert .toMath (.ref (.var (.name "lNum")))) (.ref (.var (.name "shiftCount")))))), (.if_ (.binary .lt (.binary .sub (.binary .lshift (.math { num := 1, den := 1 }) (.math { num := 31, den := 1 })) (.math { num := 1, den := 1 })) (.ref (.var (.name "result")))) (.assign (.var (.name "result")) (.binary .sub (.ref (.var (.name "result"))) (.binary .lshift (.math { num := 1, den := 1 }) (.math { num := 32, den := 1 })))) (.seq []) false), (.return_ (.convert .toNumber (.ref (.var (.name "result")))))])
}

def corpusFunc_2227 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::lessThan",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_660,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "x"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.return_ .undef)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.return_ .undef)]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "x"))) (.ref (.var (.name "y")))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (-0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (0.0 : Float)))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "x"))) (.number ((1.0 / 0.0) : Float))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) (.number ((1.0 / 0.0) : Float))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) (.number ((-1.0 / 0.0) : Float))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "x"))) (.number ((-1.0 / 0.0) : Float))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.assert (.binary .and (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "x"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "x"))) corpusType_364))) (.typeCheck (.ref (.var (.name "x"))) corpusType_365)) (.binary .or (.binary .and (.typeCheck (.ref (.var (.name "y"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "y"))) corpusType_364))) (.typeCheck (.ref (.var (.name "y"))) corpusType_365)))), (.if_ (.binary .lt (.convert .toMath (.ref (.var (.name "x")))) (.convert .toMath (.ref (.var (.name "y"))))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2228 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::multiply",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) (.number ((0.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((0.0 / 0.0) : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) (.number ((1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "x"))) (.number ((-1.0 / 0.0) : Float)))) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "y"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "y")))) (.seq [(.return_ (.ref (.var (.name "x"))))]) (.seq []) false), (.return_ (.unary .neg (.ref (.var (.name "x")))))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "y"))) (.number ((1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((-1.0 / 0.0) : Float)))) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "x"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "x"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .lt (.number (0.0 : Float)) (.ref (.var (.name "x")))) (.seq [(.return_ (.ref (.var (.name "y"))))]) (.seq []) false), (.return_ (.unary .neg (.ref (.var (.name "y")))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "x"))) (.number (-0.0 : Float))) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float))) (.binary .lt (.ref (.var (.name "y"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.number (0.0 : Float)))]) (.seq []) false), (.return_ (.number (-0.0 : Float)))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float))) (.seq [(.if_ (.binary .lt (.ref (.var (.name "x"))) (.number (-0.0 : Float))) (.seq [(.return_ (.number (0.0 : Float)))]) (.seq []) false), (.return_ (.number (-0.0 : Float)))]) (.seq []) false), (.return_ (.convert .toNumber (.binary .mul (.convert .toMath (.ref (.var (.name "x")))) (.convert .toMath (.ref (.var (.name "y")))))))])
}

def corpusFunc_2229 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::remainder",
  params := [{ name := "n", ty := corpusType_42, optional := false }, { name := "d", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "n"))) (.number ((0.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "d"))) (.number ((0.0 / 0.0) : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "n"))) (.number ((1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "n"))) (.number ((-1.0 / 0.0) : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "d"))) (.number ((1.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "d"))) (.number ((-1.0 / 0.0) : Float)))) (.seq [(.return_ (.ref (.var (.name "n"))))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "d"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "d"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "n"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "n"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.ref (.var (.name "n"))))]) (.seq []) false), (.assert (.binary .and (.binary .and (.binary .and (.typeCheck (.ref (.var (.name "n"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "n"))) corpusType_364))) (.typeCheck (.ref (.var (.name "n"))) corpusType_661)) (.binary .and (.binary .and (.typeCheck (.ref (.var (.name "d"))) corpusType_42) (.unary .not (.typeCheck (.ref (.var (.name "d"))) corpusType_364))) (.typeCheck (.ref (.var (.name "d"))) corpusType_661)))), (.let_ "quotient" (.binary .div (.convert .toMath (.ref (.var (.name "n")))) (.convert .toMath (.ref (.var (.name "d")))))), (.assign (.var (.temp 0)) (.ref (.var (.name "quotient")))), (.if_ (.binary .lt (.ref (.var (.temp 0))) (.math { num := 0, den := 1 })) (.assign (.var (.temp 0)) (.unary .neg (.unary .floor (.unary .neg (.ref (.var (.temp 0))))))) (.assign (.var (.temp 0)) (.unary .floor (.ref (.var (.temp 0))))) false), (.let_ "q" (.ref (.var (.temp 0)))), (.let_ "r" (.binary .sub (.convert .toMath (.ref (.var (.name "n")))) (.binary .mul (.convert .toMath (.ref (.var (.name "d")))) (.ref (.var (.name "q")))))), (.if_ (.binary .and (.binary .equal (.ref (.var (.name "r"))) (.math { num := 0, den := 1 })) (.binary .lt (.ref (.var (.name "n"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.number (-0.0 : Float)))]) (.seq []) false), (.return_ (.convert .toNumber (.ref (.var (.name "r")))))])
}

def corpusFunc_2230 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::sameValue",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number ((0.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((0.0 / 0.0) : Float)))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (-0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (0.0 : Float)))) (.seq [(.return_ (.bool false))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "x"))) (.ref (.var (.name "y")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2231 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::sameValueZero",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number ((0.0 / 0.0) : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number ((0.0 / 0.0) : Float)))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (-0.0 : Float)))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "x"))) (.number (-0.0 : Float))) (.binary .eq (.ref (.var (.name "y"))) (.number (0.0 : Float)))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "x"))) (.ref (.var (.name "y")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2232 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::signedRightShift",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.call (.temp 0) (.clo "ToInt32" []) [(.ref (.var (.name "x")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "lNum" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToUint32" []) [(.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "rNum" (.ref (.var (.temp 1)))), (.let_ "shiftCount" (.binary .mod (.convert .toMath (.ref (.var (.name "rNum")))) (.math { num := 32, den := 1 }))), (.return_ (.convert .toNumber (.binary .rshift (.convert .toMath (.ref (.var (.name "lNum")))) (.ref (.var (.name "shiftCount"))))))])
}

def corpusFunc_2233 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::subtract",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.call (.temp 1) (.clo "Number::unaryMinus" []) [(.ref (.var (.name "y")))]), (.call (.temp 0) (.clo "Number::add" []) [(.ref (.var (.name "x"))), (.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2234 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::toString",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "radix", ty := corpusType_166, optional := true }],
  retTy := corpusType_21,
  body := (.seq [(.if_ (.exists (.var (.name "radix"))) (.return_ (.convert (.toStr (some (.ref (.var (.name "radix"))))) (.ref (.var (.name "x"))))) (.seq []) false), (.return_ (.convert (.toStr none) (.ref (.var (.name "x")))))])
}

def corpusFunc_2235 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::unaryMinus",
  params := [{ name := "x", ty := corpusType_42, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "x"))) (.number ((0.0 / 0.0) : Float))) (.seq [(.return_ (.number ((0.0 / 0.0) : Float)))]) (.seq []) false), (.return_ (.unary .neg (.ref (.var (.name "x")))))])
}

def corpusFunc_2236 : Func :=
{
  main := false,
  kind := .numMeth,
  name := "Number::unsignedRightShift",
  params := [{ name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.call (.temp 0) (.clo "ToUint32" []) [(.ref (.var (.name "x")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "lNum" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToUint32" []) [(.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "rNum" (.ref (.var (.temp 1)))), (.let_ "shiftCount" (.binary .mod (.convert .toMath (.ref (.var (.name "rNum")))) (.math { num := 32, den := 1 }))), (.let_ "result" (.convert .toMath (.ref (.var (.name "lNum"))))), (.if_ (.binary .and (.binary .lt (.ref (.var (.name "result"))) (.math { num := 0, den := 1 })) (.binary .lt (.math { num := 0, den := 1 }) (.ref (.var (.name "shiftCount"))))) (.assign (.var (.name "result")) (.binary .add (.binary .lshift (.math { num := 1, den := 1 }) (.math { num := 32, den := 1 })) (.ref (.var (.name "result"))))) (.seq []) false), (.return_ (.convert .toNumber (.binary .rshift (.ref (.var (.name "result"))) (.ref (.var (.name "shiftCount"))))))])
}

def corpusFunc_2237 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NumberBitwiseOp",
  params := [{ name := "op", ty := corpusType_168, optional := false }, { name := "x", ty := corpusType_42, optional := false }, { name := "y", ty := corpusType_42, optional := false }],
  retTy := corpusType_342,
  body := (.seq [(.call (.temp 0) (.clo "ToInt32" []) [(.ref (.var (.name "x")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "lNum" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToInt32" []) [(.ref (.var (.name "y")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.let_ "rNum" (.ref (.var (.temp 1)))), (.let_ "lBits" (.convert .toMath (.ref (.var (.name "lNum"))))), (.let_ "rBits" (.convert .toMath (.ref (.var (.name "rNum"))))), (.if_ (.binary .eq (.ref (.var (.name "op"))) (.str "&")) (.seq [(.let_ "result" (.binary .band (.ref (.var (.name "lBits"))) (.ref (.var (.name "rBits")))))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "op"))) (.str "^")) (.seq [(.let_ "result" (.binary .bxor (.ref (.var (.name "lBits"))) (.ref (.var (.name "rBits")))))]) (.seq [(.assert (.binary .eq (.ref (.var (.name "op"))) (.str "|"))), (.let_ "result" (.binary .bor (.ref (.var (.name "lBits"))) (.ref (.var (.name "rBits")))))]) false)]) false), (.return_ (.convert .toNumber (.ref (.var (.name "result")))))])
}

def corpusFunc_2238 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NumberToBigInt",
  params := [{ name := "number", ty := corpusType_42, optional := false }],
  retTy := corpusType_165,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "number"))) corpusType_342)) (.seq [(.call (.temp 0) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%RangeError.prototype%")]), (.call (.temp 1) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.assign (.var (.temp 2)) (.convert .toBigInt (.convert .toMath (.ref (.var (.name "number")))))), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2239 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NumericLiteral[0,0].NumericValue",
  params := [{ name := "this", ty := corpusType_662, optional := false }],
  retTy := corpusType_302,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.call (.temp 1) (.clo "RoundMVResult" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2240 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NumericLiteral[2,0].NumericValue",
  params := [{ name := "this", ty := corpusType_663, optional := false }],
  retTy := corpusType_302,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.convert .toNumber (.ref (.var (.temp 0)))))])
}

def corpusFunc_2241 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NumericLiteral[3,0].NumericValue",
  params := [{ name := "this", ty := corpusType_664, optional := false }],
  retTy := corpusType_302,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.convert .toBigInt (.ref (.var (.temp 0)))))])
}

def corpusFunc_2242 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "NumericLiteral[4,0].NumericValue",
  params := [{ name := "this", ty := corpusType_665, optional := false }],
  retTy := corpusType_302,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.convert .toNumber (.ref (.var (.temp 0)))))])
}

def corpusFunc_2243 : Func :=
{
  main := false,
  kind := .absOp,
  name := "NumericToRawBytes",
  params := [{ name := "type", ty := corpusType_488, optional := false }, { name := "value", ty := corpusType_302, optional := false }, { name := "isLittleEndian", ty := corpusType_19, optional := false }],
  retTy := corpusType_155,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "type"))) (.enum "float16")) (.seq [(.expr (.yet "Let _rawBytes_ be a List whose elements are the 2 bytes that are the result of converting _value_ to IEEE 754-2019 binary16 format using roundTiesToEven mode. The bytes are arranged in little endian order. If _value_ is *NaN*, _rawBytes_ may be set to any implementation chosen IEEE 754-2019 binary16 format NaN encoding. An implementation must always choose the same encoding for each implementation distinguishable *NaN* value."))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "type"))) (.enum "float32")) (.seq [(.expr (.yet "Let _rawBytes_ be a List whose elements are the 4 bytes that are the result of converting _value_ to IEEE 754-2019 binary32 format using roundTiesToEven mode. The bytes are arranged in little endian order. If _value_ is *NaN*, _rawBytes_ may be set to any implementation chosen IEEE 754-2019 binary32 format NaN encoding. An implementation must always choose the same encoding for each implementation distinguishable *NaN* value."))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "type"))) (.enum "float64")) (.seq [(.expr (.yet "Let _rawBytes_ be a List whose elements are the 8 bytes that are the IEEE 754-2019 binary64 format encoding of _value_. The bytes are arranged in little endian order. If _value_ is *NaN*, _rawBytes_ may be set to any implementation chosen IEEE 754-2019 binary64 format NaN encoding. An implementation must always choose the same encoding for each implementation distinguishable *NaN* value."))]) (.seq [(.call (.name "__info__") (.clo "__GET_TYPED_ARRAY_INFO_FROM_TYPE__" []) [(.ref (.var (.name "type")))]), (.let_ "n" (.ref (.field (.var (.name "__info__")) (.str "ElementSize")))), (.call (.name "__info__") (.clo "__GET_TYPED_ARRAY_INFO_FROM_TYPE__" []) [(.ref (.var (.name "type")))]), (.let_ "conversionOperation" (.ref (.field (.var (.name "__info__")) (.str "ConversionOperation")))), (.call (.temp 0) (.ref (.var (.name "conversionOperation"))) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "intValue" (.convert .toMath (.ref (.var (.temp 0))))), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "intValue"))) (.math { num := 0, den := 1 }))) (.seq [(.let_ "rawBytes" (.list [])), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.ref (.var (.name "n")))) (.seq [(.push (.binary .band (.math { num := 255, den := 1 }) (.binary .rshift (.ref (.var (.name "intValue"))) (.binary .mul (.math { num := 8, den := 1 }) (.ref (.var (.name "idx")))))) (.ref (.var (.name "rawBytes"))) false), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))]))]) (.seq [(.let_ "rawBytes" (.list [])), (.let_ "idx" (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.name "idx"))) (.ref (.var (.name "n")))) (.seq [(.push (.binary .band (.math { num := 255, den := 1 }) (.binary .rshift (.ref (.var (.name "intValue"))) (.binary .mul (.math { num := 8, den := 1 }) (.ref (.var (.name "idx")))))) (.ref (.var (.name "rawBytes"))) false), (.assign (.var (.name "idx")) (.binary .add (.ref (.var (.name "idx"))) (.math { num := 1, den := 1 })))]))]) false)]) false)]) false)]) false), (.if_ (.binary .eq (.ref (.var (.name "isLittleEndian"))) (.bool false)) (.seq [(.expr (.yet "reverse the order of the elements of _rawBytes_."))]) (.seq []) false), (.return_ (.ref (.var (.name "rawBytes"))))])
}

def corpusFunc_2244 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectAssignmentPattern[0,0].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_666, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "RequireObjectCoercible" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2245 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectAssignmentPattern[1,0].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_667, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "RequireObjectCoercible" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "excludedNames" (.list [])), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "RestDestructuringAssignmentEvaluation" [(.ref (.var (.name "value"))), (.ref (.var (.name "excludedNames")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2246 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectAssignmentPattern[2,0].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_668, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "RequireObjectCoercible" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyDestructuringAssignmentEvaluation" [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2247 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectAssignmentPattern[3,0].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_669, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "RequireObjectCoercible" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyDestructuringAssignmentEvaluation" [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2248 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectAssignmentPattern[3,1].DestructuringAssignmentEvaluation",
  params := [{ name := "this", ty := corpusType_669, optional := false }, { name := "value", ty := corpusType_11, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "RequireObjectCoercible" []) [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyDestructuringAssignmentEvaluation" [(.ref (.var (.name "value")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "excludedNames" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "RestDestructuringAssignmentEvaluation" [(.ref (.var (.name "value"))), (.ref (.var (.name "excludedNames")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)])
}

def corpusFunc_2249 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectBindingPattern[0,0].BindingInitialization",
  params := [{ name := "this", ty := corpusType_670, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.call (.temp 0) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2250 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectBindingPattern[0,0].BoundNames",
  params := [{ name := "this", ty := corpusType_670, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2251 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectBindingPattern[0,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_670, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2252 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectBindingPattern[1,0].BindingInitialization",
  params := [{ name := "this", ty := corpusType_671, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.let_ "excludedNames" (.list [])), (.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "RestBindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment"))), (.ref (.var (.name "excludedNames")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2253 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectBindingPattern[1,0].ContainsExpression",
  params := [{ name := "this", ty := corpusType_671, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2254 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectBindingPattern[2,0].BindingInitialization",
  params := [{ name := "this", ty := corpusType_672, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyBindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2255 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectBindingPattern[3,0].BindingInitialization",
  params := [{ name := "this", ty := corpusType_673, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyBindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.enum "unused")]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2256 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectBindingPattern[3,1].BindingInitialization",
  params := [{ name := "this", ty := corpusType_673, optional := false }, { name := "value", ty := corpusType_11, optional := false }, { name := "environment", ty := corpusType_56, optional := false }],
  retTy := corpusType_50,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyBindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "excludedNames" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "RestBindingInitialization" [(.ref (.var (.name "value"))), (.ref (.var (.name "environment"))), (.ref (.var (.name "excludedNames")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2257 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectBindingPattern[3,1].BoundNames",
  params := [{ name := "this", ty := corpusType_673, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "BoundNames" []), (.let_ "names1" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "BoundNames" []), (.let_ "names2" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "names1"))), (.ref (.var (.name "names2")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2258 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectBindingPattern[3,1].ContainsExpression",
  params := [{ name := "this", ty := corpusType_673, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ContainsExpression" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2259 : Func :=
{
  main := false,
  kind := .absOp,
  name := "ObjectDefineProperties",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "Properties", ty := corpusType_11, optional := false }],
  retTy := corpusType_69,
  body := (.seq [(.call (.temp 0) (.clo "ToObject" []) [(.ref (.var (.name "Properties")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "props" (.ref (.var (.temp 0)))), (.call (.temp 1) (.ref (.field (.var (.name "props")) (.str "OwnPropertyKeys"))) [(.ref (.var (.name "props")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "keys" (.ref (.var (.temp 1)))), (.let_ "descriptors" (.list [])), (.assign (.var (.temp 3)) (.ref (.var (.name "keys")))), (.assign (.var (.temp 2)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 2))) (.sizeOf (.ref (.var (.temp 3))))) (.seq [(.let_ "nextKey" (.ref (.field (.var (.temp 3)) (.ref (.var (.temp 2)))))), (.call (.temp 4) (.ref (.field (.var (.name "props")) (.str "GetOwnProperty"))) [(.ref (.var (.name "props"))), (.ref (.var (.name "nextKey")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "propDesc" (.ref (.var (.temp 4)))), (.if_ (.binary .and (.unary .not (.binary .eq (.ref (.var (.name "propDesc"))) .undef)) (.binary .eq (.ref (.field (.var (.name "propDesc")) (.str "Enumerable"))) (.bool true))) (.seq [(.call (.temp 5) (.clo "Get" []) [(.ref (.var (.name "props"))), (.ref (.var (.name "nextKey")))]), (.assert (.typeCheck (.ref (.var (.temp 5))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_5) (.return_ (.ref (.var (.temp 5)))) (.assign (.var (.temp 5)) (.ref (.field (.var (.temp 5)) (.str "Value")))) false), (.let_ "descObj" (.ref (.var (.temp 5)))), (.call (.temp 6) (.clo "ToPropertyDescriptor" []) [(.ref (.var (.name "descObj")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "desc" (.ref (.var (.temp 6)))), (.push (.record "" [("Key", (.ref (.var (.name "nextKey")))), ("Descriptor", (.ref (.var (.name "desc"))))]) (.ref (.var (.name "descriptors"))) false)]) (.seq []) false), (.assign (.var (.temp 2)) (.binary .add (.ref (.var (.temp 2))) (.math { num := 1, den := 1 })))])), (.assign (.var (.temp 8)) (.ref (.var (.name "descriptors")))), (.assign (.var (.temp 7)) (.math { num := 0, den := 1 })), (.while_ (.binary .lt (.ref (.var (.temp 7))) (.sizeOf (.ref (.var (.temp 8))))) (.seq [(.let_ "property" (.ref (.field (.var (.temp 8)) (.ref (.var (.temp 7)))))), (.call (.temp 9) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "O"))), (.ref (.field (.var (.name "property")) (.str "Key"))), (.ref (.field (.var (.name "property")) (.str "Descriptor")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.assign (.var (.temp 7)) (.binary .add (.ref (.var (.temp 7))) (.math { num := 1, den := 1 })))])), (.if_ (.typeCheck (.ref (.var (.name "O"))) corpusType_4) (.return_ (.ref (.var (.name "O")))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.name "O")))]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_2260 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectLiteral[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_674, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2261 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectLiteral[0,0].PropertyDefinitionNodes",
  params := [{ name := "this", ty := corpusType_674, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2262 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectLiteral[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_675, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "obj" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyDefinitionEvaluation" [(.ref (.var (.name "obj")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "obj"))) corpusType_4) (.return_ (.ref (.var (.name "obj")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "obj")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2263 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "ObjectLiteral[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_676, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.field (.field (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")) (.str "Intrinsics")) (.str "%Object.prototype%")))]), (.let_ "obj" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "PropertyDefinitionEvaluation" [(.ref (.var (.name "obj")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "obj"))) corpusType_4) (.return_ (.ref (.var (.name "obj")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "obj")))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2264 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[0,0].ChainEvaluation",
  params := [{ name := "this", ty := corpusType_677, optional := false }, { name := "baseValue", ty := corpusType_11, optional := false }, { name := "baseReference", ty := corpusType_385, optional := false }],
  retTy := corpusType_678,
  body := (.seq [(.let_ "thisChain" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "IsInTailPosition" []) [(.ref (.var (.name "thisChain")))]), (.let_ "tailCall" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "EvaluateCall" []) [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "baseReference"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.var (.name "tailCall")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2265 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_677, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "this"))) (.ref (.var (.name "call")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2266 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[1,0].ChainEvaluation",
  params := [{ name := "this", ty := corpusType_679, optional := false }, { name := "baseValue", ty := corpusType_11, optional := false }, { name := "baseReference", ty := corpusType_385, optional := false }],
  retTy := corpusType_678,
  body := (.seq [(.call (.temp 0) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.let_ "strict" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "EvaluatePropertyAccessWithExpressionKey" []) [(.ref (.var (.name "baseValue"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.var (.name "strict")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.return_ (.ref (.var (.temp 1)))) false)])
}

def corpusFunc_2267 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_679, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2268 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[2,0].ChainEvaluation",
  params := [{ name := "this", ty := corpusType_680, optional := false }, { name := "baseValue", ty := corpusType_11, optional := false }, { name := "baseReference", ty := corpusType_385, optional := false }],
  retTy := corpusType_678,
  body := (.seq [(.call (.temp 0) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.let_ "strict" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "EvaluatePropertyAccessWithIdentifierKey" []) [(.ref (.var (.name "baseValue"))), (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.var (.name "strict")))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2269 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[2,0].Contains",
  params := [{ name := "this", ty := corpusType_680, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2270 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_680, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2271 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[4,0].AllPrivateIdentifiersValid",
  params := [{ name := "this", ty := corpusType_681, optional := false }, { name := "names", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.if_ (.contains (.ref (.var (.name "names"))) (.ref (.var (.temp 0)))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2272 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[4,0].ChainEvaluation",
  params := [{ name := "this", ty := corpusType_681, optional := false }, { name := "baseValue", ty := corpusType_11, optional := false }, { name := "baseReference", ty := corpusType_385, optional := false }],
  retTy := corpusType_678,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "fieldNameString" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "MakePrivateReference" []) [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "fieldNameString")))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2273 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[4,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_681, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2274 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[5,0].ChainEvaluation",
  params := [{ name := "this", ty := corpusType_682, optional := false }, { name := "baseValue", ty := corpusType_11, optional := false }, { name := "baseReference", ty := corpusType_385, optional := false }],
  retTy := corpusType_678,
  body := (.seq [(.let_ "optionalChain" (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 0) (.ref (.var (.name "optionalChain"))) "ChainEvaluation" [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "newReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "newReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "newValue" (.ref (.var (.temp 1)))), (.let_ "thisChain" (.ref (.var (.name "this")))), (.call (.temp 2) (.clo "IsInTailPosition" []) [(.ref (.var (.name "thisChain")))]), (.let_ "tailCall" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "EvaluateCall" []) [(.ref (.var (.name "newValue"))), (.ref (.var (.name "newReference"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "tailCall")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2275 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[5,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_682, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "this"))) (.ref (.var (.name "call")))) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2276 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[6,0].ChainEvaluation",
  params := [{ name := "this", ty := corpusType_683, optional := false }, { name := "baseValue", ty := corpusType_11, optional := false }, { name := "baseReference", ty := corpusType_385, optional := false }],
  retTy := corpusType_678,
  body := (.seq [(.let_ "optionalChain" (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 0) (.ref (.var (.name "optionalChain"))) "ChainEvaluation" [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "newReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "newReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "newValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.let_ "strict" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "EvaluatePropertyAccessWithExpressionKey" []) [(.ref (.var (.name "newValue"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "strict")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2277 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[6,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_683, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2278 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[7,0].ChainEvaluation",
  params := [{ name := "this", ty := corpusType_684, optional := false }, { name := "baseValue", ty := corpusType_11, optional := false }, { name := "baseReference", ty := corpusType_385, optional := false }],
  retTy := corpusType_678,
  body := (.seq [(.let_ "optionalChain" (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 0) (.ref (.var (.name "optionalChain"))) "ChainEvaluation" [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "newReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "newReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "newValue" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.let_ "strict" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "EvaluatePropertyAccessWithIdentifierKey" []) [(.ref (.var (.name "newValue"))), (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "strict")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2279 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[7,0].Contains",
  params := [{ name := "this", ty := corpusType_684, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Contains" [(.ref (.var (.name "symbol")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool true)) (.seq [(.return_ (.bool true))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2280 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[7,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_684, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2281 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[9,0].AllPrivateIdentifiersValid",
  params := [{ name := "this", ty := corpusType_685, optional := false }, { name := "names", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringValue" []), (.if_ (.contains (.ref (.var (.name "names"))) (.ref (.var (.temp 0)))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "AllPrivateIdentifiersValid" [(.ref (.var (.name "names")))]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2282 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[9,0].ChainEvaluation",
  params := [{ name := "this", ty := corpusType_685, optional := false }, { name := "baseValue", ty := corpusType_11, optional := false }, { name := "baseReference", ty := corpusType_385, optional := false }],
  retTy := corpusType_678,
  body := (.seq [(.let_ "optionalChain" (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 })))), (.sdoCall (.temp 0) (.ref (.var (.name "optionalChain"))) "ChainEvaluation" [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "newReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "newReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "newValue" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringValue" []), (.let_ "fieldNameString" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "MakePrivateReference" []) [(.ref (.var (.name "newValue"))), (.ref (.var (.name "fieldNameString")))]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2283 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalChain[9,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_685, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2284 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalExpression[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_686, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "baseReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "baseValue" (.ref (.var (.temp 1)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "baseValue"))) .undef) (.binary .eq (.ref (.var (.name "baseValue"))) .null)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ChainEvaluation" [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2285 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalExpression[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_686, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2286 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalExpression[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_687, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "baseReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "baseValue" (.ref (.var (.temp 1)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "baseValue"))) .undef) (.binary .eq (.ref (.var (.name "baseValue"))) .null)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ChainEvaluation" [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2287 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalExpression[1,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_687, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2288 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalExpression[2,0].Evaluation",
  params := [{ name := "this", ty := corpusType_688, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "baseReference" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "baseValue" (.ref (.var (.temp 1)))), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "baseValue"))) .undef) (.binary .eq (.ref (.var (.name "baseValue"))) .null)) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.sdoCall (.temp 3) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ChainEvaluation" [(.ref (.var (.name "baseValue"))), (.ref (.var (.name "baseReference")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)])
}

def corpusFunc_2289 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "OptionalExpression[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_688, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2290 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryCallBindThis",
  params := [{ name := "F", ty := corpusType_73, optional := false }, { name := "calleeContext", ty := corpusType_113, optional := false }, { name := "thisArgument", ty := corpusType_11, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.let_ "thisMode" (.ref (.field (.var (.name "F")) (.str "ThisMode")))), (.if_ (.binary .eq (.ref (.var (.name "thisMode"))) (.enum "lexical")) (.seq [(.return_ (.enum "unused"))]) (.seq []) false), (.let_ "calleeRealm" (.ref (.field (.var (.name "F")) (.str "Realm")))), (.let_ "localEnv" (.ref (.field (.var (.name "calleeContext")) (.str "LexicalEnvironment")))), (.if_ (.binary .eq (.ref (.var (.name "thisMode"))) (.enum "strict")) (.seq [(.let_ "thisValue" (.ref (.var (.name "thisArgument"))))]) (.seq [(.if_ (.binary .or (.binary .eq (.ref (.var (.name "thisArgument"))) .undef) (.binary .eq (.ref (.var (.name "thisArgument"))) .null)) (.seq [(.let_ "globalEnv" (.ref (.field (.var (.name "calleeRealm")) (.str "GlobalEnv")))), (.assert (.typeCheck (.ref (.var (.name "globalEnv"))) corpusType_212)), (.let_ "thisValue" (.ref (.field (.var (.name "globalEnv")) (.str "GlobalThisValue"))))]) (.seq [(.call (.temp 0) (.clo "ToObject" []) [(.ref (.var (.name "thisArgument")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_6)), (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))), (.let_ "thisValue" (.ref (.var (.temp 0)))), .nop]) false)]) false), (.assert (.typeCheck (.ref (.var (.name "localEnv"))) corpusType_170)), (.assert (.yet "The next step never returns an abrupt completion because _localEnv_.[[ThisBindingStatus]] is not ~initialized~")), (.call (.temp 1) (.clo "BindThisValue" []) [(.ref (.var (.name "localEnv"))), (.ref (.var (.name "thisValue")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.return_ (.enum "unused"))])
}

def corpusFunc_2291 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryCallEvaluateBody",
  params := [{ name := "F", ty := corpusType_73, optional := false }, { name := "argumentsList", ty := corpusType_117, optional := false }],
  retTy := corpusType_119,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "F")) (.str "ECMAScriptCode"))) "EvaluateBody" [(.ref (.var (.name "F"))), (.ref (.var (.name "argumentsList")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2292 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryCreateFromConstructor",
  params := [{ name := "constructor", ty := corpusType_2, optional := false }, { name := "intrinsicDefaultProto", ty := corpusType_21, optional := false }, { name := "internalSlotsList", ty := corpusType_318, optional := true }],
  retTy := corpusType_69,
  body := (.seq [(.assert (.yet "_intrinsicDefaultProto_ is this specification's name of an intrinsic object. The corresponding object must be an intrinsic that is intended to be used as the [[Prototype]] value of an object")), (.call (.temp 0) (.clo "GetPrototypeFromConstructor" []) [(.ref (.var (.name "constructor"))), (.ref (.var (.name "intrinsicDefaultProto")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "proto" (.ref (.var (.temp 0)))), (.if_ (.exists (.var (.name "internalSlotsList"))) (.seq [(.let_ "slotsList" (.ref (.var (.name "internalSlotsList"))))]) (.seq [(.let_ "slotsList" (.list []))]) false), (.call (.temp 1) (.clo "OrdinaryObjectCreate" []) [(.ref (.var (.name "proto"))), (.ref (.var (.name "slotsList")))]), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2293 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryDefineOwnProperty",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Desc", ty := corpusType_67, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "GetOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "current" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "IsExtensible" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "extensible" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "ValidateAndApplyPropertyDescriptor" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "P"))), (.ref (.var (.name "extensible"))), (.ref (.var (.name "Desc"))), (.ref (.var (.name "current")))]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2294 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryDelete",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "GetOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "desc" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "desc"))) .undef) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.field (.var (.name "desc")) (.str "Configurable"))) (.bool true)) (.seq [(.delete (.field (.var (.name "O")) (.str "__MAP__")) (.ref (.var (.name "P")))), (.call (.temp 2) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2295 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryFunctionCreate",
  params := [{ name := "functionPrototype", ty := corpusType_0, optional := false }, { name := "sourceText", ty := corpusType_299, optional := false }, { name := "ParameterList", ty := corpusType_114, optional := false }, { name := "Body", ty := corpusType_114, optional := false }, { name := "thisMode", ty := corpusType_689, optional := false }, { name := "env", ty := corpusType_125, optional := false }, { name := "privateEnv", ty := corpusType_126, optional := false }],
  retTy := corpusType_73,
  body := (.seq [(.let_ "internalSlotsList" (.list [(.str "Environment"), (.str "PrivateEnvironment"), (.str "FormalParameters"), (.str "ECMAScriptCode"), (.str "ConstructorKind"), (.str "Realm"), (.str "ScriptOrModule"), (.str "ThisMode"), (.str "Strict"), (.str "HomeObject"), (.str "SourceText"), (.str "Fields"), (.str "PrivateMethods"), (.str "ClassFieldInitializerName"), (.str "IsClassConstructor")])), (.call (.temp 0) (.clo "OrdinaryObjectCreate" []) [(.ref (.var (.name "functionPrototype"))), (.ref (.var (.name "internalSlotsList")))]), (.let_ "F" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "F")) (.str "Call")) (.clo "Record[ECMAScriptFunctionObject].Call" [])), (.assign (.field (.var (.name "F")) (.str "SourceText")) (.ref (.var (.name "sourceText")))), (.assign (.field (.var (.name "F")) (.str "FormalParameters")) (.ref (.var (.name "ParameterList")))), (.assign (.field (.var (.name "F")) (.str "ECMAScriptCode")) (.ref (.var (.name "Body")))), (.call (.temp 1) (.clo "IsStrict" []) [(.ref (.var (.name "Body")))]), (.let_ "Strict" (.ref (.var (.temp 1)))), (.assign (.field (.var (.name "F")) (.str "Strict")) (.ref (.var (.name "Strict")))), (.if_ (.binary .eq (.ref (.var (.name "thisMode"))) (.enum "lexical-this")) (.seq [(.assign (.field (.var (.name "F")) (.str "ThisMode")) (.enum "lexical"))]) (.seq [(.if_ (.binary .eq (.ref (.var (.name "Strict"))) (.bool true)) (.seq [(.assign (.field (.var (.name "F")) (.str "ThisMode")) (.enum "strict"))]) (.seq [(.assign (.field (.var (.name "F")) (.str "ThisMode")) (.enum "global"))]) false)]) false), (.assign (.field (.var (.name "F")) (.str "IsClassConstructor")) (.bool false)), (.assign (.field (.var (.name "F")) (.str "Environment")) (.ref (.var (.name "env")))), (.assign (.field (.var (.name "F")) (.str "PrivateEnvironment")) (.ref (.var (.name "privateEnv")))), (.call (.temp 2) (.clo "GetActiveScriptOrModule" []) []), (.assign (.field (.var (.name "F")) (.str "ScriptOrModule")) (.ref (.var (.temp 2)))), (.assign (.field (.var (.name "F")) (.str "Realm")) (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "Realm")))), (.assign (.field (.var (.name "F")) (.str "HomeObject")) .undef), (.assign (.field (.var (.name "F")) (.str "Fields")) (.list [])), (.assign (.field (.var (.name "F")) (.str "PrivateMethods")) (.list [])), (.assign (.field (.var (.name "F")) (.str "ClassFieldInitializerName")) (.enum "empty")), (.sdoCall (.temp 3) (.ref (.var (.name "ParameterList"))) "ExpectedArgumentCount" []), (.let_ "len" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "SetFunctionLength" []) [(.ref (.var (.name "F"))), (.ref (.var (.name "len")))]), (.return_ (.ref (.var (.name "F"))))])
}

def corpusFunc_2296 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryGet",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }, { name := "Receiver", ty := corpusType_11, optional := false }],
  retTy := corpusType_3,
  body := (.seq [(.call (.temp 0) (.ref (.field (.var (.name "O")) (.str "GetOwnProperty"))) [(.ref (.var (.name "O"))), (.ref (.var (.name "P")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "desc" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "desc"))) .undef) (.seq [(.call (.temp 1) (.ref (.field (.var (.name "O")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "parent" (.ref (.var (.temp 1)))), (.if_ (.binary .eq (.ref (.var (.name "parent"))) .null) (.seq [(.call (.temp 2) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.call (.temp 3) (.ref (.field (.var (.name "parent")) (.str "Get"))) [(.ref (.var (.name "parent"))), (.ref (.var (.name "P"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.return_ (.ref (.var (.temp 3)))) false)]) (.seq []) false), (.call (.temp 4) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "desc")))]), (.if_ (.binary .eq (.ref (.var (.temp 4))) (.bool true)) (.seq [(.assign (.var (.temp 5)) (.ref (.field (.var (.name "desc")) (.str "Value")))), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.call (.temp 7) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "desc")))]), (.assert (.binary .eq (.ref (.var (.temp 7))) (.bool true))), (.let_ "getter" (.ref (.field (.var (.name "desc")) (.str "Get")))), (.if_ (.binary .eq (.ref (.var (.name "getter"))) .undef) (.seq [(.call (.temp 8) (.clo "NormalCompletion" []) [.undef]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.call (.temp 9) (.clo "Call" []) [(.ref (.var (.name "getter"))), (.ref (.var (.name "Receiver")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.return_ (.ref (.var (.temp 9)))) false)])
}

def corpusFunc_2297 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryGetOwnProperty",
  params := [{ name := "O", ty := corpusType_0, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_459,
  body := (.seq [(.if_ (.unary .not (.exists (.field (.field (.var (.name "O")) (.str "__MAP__")) (.ref (.var (.name "P")))))) (.return_ .undef) (.seq []) false), (.let_ "D" (.record "PropertyDescriptor" [])), (.let_ "X" (.ref (.field (.field (.var (.name "O")) (.str "__MAP__")) (.ref (.var (.name "P")))))), (.call (.temp 0) (.clo "IsDataDescriptor" []) [(.ref (.var (.name "X")))]), (.if_ (.ref (.var (.temp 0))) (.seq [(.assign (.field (.var (.name "D")) (.str "Value")) (.ref (.field (.var (.name "X")) (.str "Value")))), (.assign (.field (.var (.name "D")) (.str "Writable")) (.ref (.field (.var (.name "X")) (.str "Writable"))))]) (.seq [(.call (.temp 1) (.clo "IsAccessorDescriptor" []) [(.ref (.var (.name "X")))]), (.assert (.ref (.var (.temp 1)))), (.assign (.field (.var (.name "D")) (.str "Get")) (.ref (.field (.var (.name "X")) (.str "Get")))), (.assign (.field (.var (.name "D")) (.str "Set")) (.ref (.field (.var (.name "X")) (.str "Set"))))]) false), (.assign (.field (.var (.name "D")) (.str "Enumerable")) (.ref (.field (.var (.name "X")) (.str "Enumerable")))), (.assign (.field (.var (.name "D")) (.str "Configurable")) (.ref (.field (.var (.name "X")) (.str "Configurable")))), (.return_ (.ref (.var (.name "D"))))])
}

def corpusFunc_2298 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryGetPrototypeOf",
  params := [{ name := "O", ty := corpusType_0, optional := false }],
  retTy := corpusType_319,
  body := (.seq [(.return_ (.ref (.field (.var (.name "O")) (.str "Prototype"))))])
}

def corpusFunc_2299 : Func :=
{
  main := false,
  kind := .absOp,
  name := "OrdinaryHasInstance",
  params := [{ name := "C", ty := corpusType_11, optional := false }, { name := "O", ty := corpusType_11, optional := false }],
  retTy := corpusType_68,
  body := (.seq [(.call (.temp 0) (.clo "IsCallable" []) [(.ref (.var (.name "C")))]), (.if_ (.binary .eq (.ref (.var (.temp 0))) (.bool false)) (.seq [(.call (.temp 1) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 1))))]) (.seq []) false), (.if_ (.exists (.field (.var (.name "C")) (.str "BoundTargetFunction"))) (.seq [(.let_ "BC" (.ref (.field (.var (.name "C")) (.str "BoundTargetFunction")))), (.call (.temp 2) (.clo "InstanceofOperator" []) [(.ref (.var (.name "O"))), (.ref (.var (.name "BC")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.return_ (.ref (.var (.temp 2)))) false)]) (.seq []) false), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "O"))) corpusType_0)) (.seq [(.call (.temp 3) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 3))))]) (.seq []) false), (.call (.temp 4) (.clo "Get" []) [(.ref (.var (.name "C"))), (.str "prototype")]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "P" (.ref (.var (.temp 4)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "P"))) corpusType_0)) (.seq [(.call (.temp 5) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 6) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))]) (.seq []) false), (.while_ (.bool true) (.seq [(.call (.temp 7) (.ref (.field (.var (.name "O")) (.str "GetPrototypeOf"))) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 7))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 7))) corpusType_5) (.return_ (.ref (.var (.temp 7)))) (.assign (.var (.temp 7)) (.ref (.field (.var (.temp 7)) (.str "Value")))) false), (.assign (.var (.name "O")) (.ref (.var (.temp 7)))), (.if_ (.binary .eq (.ref (.var (.name "O"))) .null) (.seq [(.call (.temp 8) (.clo "NormalCompletion" []) [(.bool false)]), (.return_ (.ref (.var (.temp 8))))]) (.seq []) false), (.call (.temp 9) (.clo "SameValue" []) [(.ref (.var (.name "P"))), (.ref (.var (.name "O")))]), (.if_ (.binary .eq (.ref (.var (.temp 9))) (.bool true)) (.seq [(.call (.temp 10) (.clo "NormalCompletion" []) [(.bool true)]), (.return_ (.ref (.var (.temp 10))))]) (.seq []) false)]))])
}

end EsmetaIR
