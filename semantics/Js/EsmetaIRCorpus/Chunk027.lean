import EsmetaIR
import EsmetaIRCorpus.Types

namespace EsmetaIR

def corpusFunc_2700 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[11,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_820, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2701 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[11,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_820, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2702 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[11,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_820, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2703 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[11,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_820, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2704 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[11,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_820, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2705 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[11,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_820, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2706 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[12,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_821, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2707 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[13,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_822, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2708 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[13,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_822, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2709 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[13,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_822, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2710 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[13,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_822, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2711 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[13,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_822, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2712 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[13,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_822, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2713 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[13,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_822, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2714 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[2,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_823, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2715 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[2,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_823, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2716 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[2,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_823, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2717 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[2,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_823, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2718 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[2,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_823, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2719 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[2,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_823, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2720 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[2,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_823, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2721 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[3,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_824, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2722 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[3,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_824, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2723 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[3,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_824, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2724 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[3,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_824, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2725 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[3,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_824, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2726 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[3,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_824, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2727 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[3,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_824, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2728 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[4,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_825, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2729 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[6,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_826, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2730 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[6,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_826, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2731 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[6,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_826, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2732 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[6,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_826, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2733 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[6,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_826, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2734 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[6,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_826, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2735 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[7,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_827, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2736 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[7,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_827, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2737 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[7,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_827, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2738 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[7,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_827, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2739 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[7,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_827, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2740 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[7,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_827, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2741 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[8,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_828, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2742 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[8,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_828, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2743 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[8,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_828, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.return_ (.bool false))])
}

def corpusFunc_2744 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[8,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_828, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2745 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[8,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_828, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2746 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[8,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_828, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.return_ (.list []))])
}

def corpusFunc_2747 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "Statement[9,0].LabelledEvaluation",
  params := [{ name := "this", ty := corpusType_829, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_197,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.var (.name "this"))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.return_ (.ref (.var (.temp 0)))) false)])
}

def corpusFunc_2748 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrDecimalLiteral[2,0].StringNumericValue",
  params := [{ name := "this", ty := corpusType_830, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringNumericValue" []), (.let_ "a" (.ref (.var (.temp 0)))), (.if_ (.binary .eq (.ref (.var (.name "a"))) (.number (0.0 : Float))) (.seq [(.return_ (.number (-0.0 : Float)))]) (.seq []) false), (.return_ (.unary .neg (.ref (.var (.name "a")))))])
}

def corpusFunc_2749 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrNumericLiteral[1,0].StringNumericValue",
  params := [{ name := "this", ty := corpusType_831, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.return_ (.convert .toNumber (.ref (.var (.temp 0)))))])
}

def corpusFunc_2750 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrUnsignedDecimalLiteral[0,0].StringNumericValue",
  params := [{ name := "this", ty := corpusType_832, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.return_ (.number ((1.0 / 0.0) : Float)))])
}

def corpusFunc_2751 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrUnsignedDecimalLiteral[1,0].StringNumericValue",
  params := [{ name := "this", ty := corpusType_833, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "a" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.let_ "b" (.ref (.var (.temp 1)))), (.let_ "n" (.sizeOf (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))))]) (.seq [(.let_ "b" (.math { num := 0, den := 1 })), (.let_ "n" (.math { num := 0, den := 1 }))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "MV" []), (.let_ "e" (.ref (.var (.temp 2))))]) (.seq [(.let_ "e" (.math { num := 0, den := 1 }))]) false), (.call (.temp 3) (.clo "RoundMVResult" []) [(.binary .mul (.binary .add (.ref (.var (.name "a"))) (.binary .mul (.ref (.var (.name "b"))) (.binary .pow (.math { num := 10, den := 1 }) (.unary .neg (.ref (.var (.name "n"))))))) (.binary .pow (.math { num := 10, den := 1 }) (.ref (.var (.name "e")))))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2752 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrUnsignedDecimalLiteral[1,1].StringNumericValue",
  params := [{ name := "this", ty := corpusType_833, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "a" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.let_ "b" (.ref (.var (.temp 1)))), (.let_ "n" (.sizeOf (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))))]) (.seq [(.let_ "b" (.math { num := 0, den := 1 })), (.let_ "n" (.math { num := 0, den := 1 }))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "MV" []), (.let_ "e" (.ref (.var (.temp 2))))]) (.seq [(.let_ "e" (.math { num := 0, den := 1 }))]) false), (.call (.temp 3) (.clo "RoundMVResult" []) [(.binary .mul (.binary .add (.ref (.var (.name "a"))) (.binary .mul (.ref (.var (.name "b"))) (.binary .pow (.math { num := 10, den := 1 }) (.unary .neg (.ref (.var (.name "n"))))))) (.binary .pow (.math { num := 10, den := 1 }) (.ref (.var (.name "e")))))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2753 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrUnsignedDecimalLiteral[1,2].StringNumericValue",
  params := [{ name := "this", ty := corpusType_833, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "a" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.let_ "b" (.ref (.var (.temp 1)))), (.let_ "n" (.sizeOf (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))))]) (.seq [(.let_ "b" (.math { num := 0, den := 1 })), (.let_ "n" (.math { num := 0, den := 1 }))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "MV" []), (.let_ "e" (.ref (.var (.temp 2))))]) (.seq [(.let_ "e" (.math { num := 0, den := 1 }))]) false), (.call (.temp 3) (.clo "RoundMVResult" []) [(.binary .mul (.binary .add (.ref (.var (.name "a"))) (.binary .mul (.ref (.var (.name "b"))) (.binary .pow (.math { num := 10, den := 1 }) (.unary .neg (.ref (.var (.name "n"))))))) (.binary .pow (.math { num := 10, den := 1 }) (.ref (.var (.name "e")))))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2754 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrUnsignedDecimalLiteral[1,3].StringNumericValue",
  params := [{ name := "this", ty := corpusType_833, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "a" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.let_ "b" (.ref (.var (.temp 1)))), (.let_ "n" (.sizeOf (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 })))))]) (.seq [(.let_ "b" (.math { num := 0, den := 1 })), (.let_ "n" (.math { num := 0, den := 1 }))]) false), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) (.seq [(.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "MV" []), (.let_ "e" (.ref (.var (.temp 2))))]) (.seq [(.let_ "e" (.math { num := 0, den := 1 }))]) false), (.call (.temp 3) (.clo "RoundMVResult" []) [(.binary .mul (.binary .add (.ref (.var (.name "a"))) (.binary .mul (.ref (.var (.name "b"))) (.binary .pow (.math { num := 10, den := 1 }) (.unary .neg (.ref (.var (.name "n"))))))) (.binary .pow (.math { num := 10, den := 1 }) (.ref (.var (.name "e")))))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2755 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrUnsignedDecimalLiteral[2,0].StringNumericValue",
  params := [{ name := "this", ty := corpusType_834, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "b" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.let_ "e" (.ref (.var (.temp 1))))]) (.seq [(.let_ "e" (.math { num := 0, den := 1 }))]) false), (.let_ "n" (.sizeOf (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.call (.temp 2) (.clo "RoundMVResult" []) [(.binary .mul (.ref (.var (.name "b"))) (.binary .pow (.math { num := 10, den := 1 }) (.binary .sub (.ref (.var (.name "e"))) (.ref (.var (.name "n"))))))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2756 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrUnsignedDecimalLiteral[2,1].StringNumericValue",
  params := [{ name := "this", ty := corpusType_834, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "b" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.let_ "e" (.ref (.var (.temp 1))))]) (.seq [(.let_ "e" (.math { num := 0, den := 1 }))]) false), (.let_ "n" (.sizeOf (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))))), (.call (.temp 2) (.clo "RoundMVResult" []) [(.binary .mul (.ref (.var (.name "b"))) (.binary .pow (.math { num := 10, den := 1 }) (.binary .sub (.ref (.var (.name "e"))) (.ref (.var (.name "n"))))))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2757 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrUnsignedDecimalLiteral[3,0].StringNumericValue",
  params := [{ name := "this", ty := corpusType_835, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "a" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.let_ "e" (.ref (.var (.temp 1))))]) (.seq [(.let_ "e" (.math { num := 0, den := 1 }))]) false), (.call (.temp 2) (.clo "RoundMVResult" []) [(.binary .mul (.ref (.var (.name "a"))) (.binary .pow (.math { num := 10, den := 1 }) (.ref (.var (.name "e")))))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2758 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StrUnsignedDecimalLiteral[3,1].StringNumericValue",
  params := [{ name := "this", ty := corpusType_835, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "MV" []), (.let_ "a" (.ref (.var (.temp 0)))), (.if_ (.exists (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) (.seq [(.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "MV" []), (.let_ "e" (.ref (.var (.temp 1))))]) (.seq [(.let_ "e" (.math { num := 0, den := 1 }))]) false), (.call (.temp 2) (.clo "RoundMVResult" []) [(.binary .mul (.ref (.var (.name "a"))) (.binary .pow (.math { num := 10, den := 1 }) (.ref (.var (.name "e")))))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2759 : Func :=
{
  main := false,
  kind := .absOp,
  name := "StringCreate",
  params := [{ name := "value", ty := corpusType_21, optional := false }, { name := "prototype", ty := corpusType_0, optional := false }],
  retTy := corpusType_761,
  body := (.seq [(.call (.temp 0) (.clo "MakeBasicObject" []) [(.list [(.str "Prototype"), (.str "Extensible"), (.str "StringData")])]), (.let_ "S" (.ref (.var (.temp 0)))), (.assign (.field (.var (.name "S")) (.str "Prototype")) (.ref (.var (.name "prototype")))), (.assign (.field (.var (.name "S")) (.str "StringData")) (.ref (.var (.name "value")))), (.assign (.field (.var (.name "S")) (.str "GetOwnProperty")) (.clo "Record[StringExoticObject].GetOwnProperty" [])), (.assign (.field (.var (.name "S")) (.str "DefineOwnProperty")) (.clo "Record[StringExoticObject].DefineOwnProperty" [])), (.assign (.field (.var (.name "S")) (.str "OwnPropertyKeys")) (.clo "Record[StringExoticObject].OwnPropertyKeys" [])), (.let_ "length" (.sizeOf (.ref (.var (.name "value"))))), (.call (.temp 1) (.clo "DefinePropertyOrThrow" []) [(.ref (.var (.name "S"))), (.str "length"), (.record "PropertyDescriptor" [("Value", (.convert .toNumber (.ref (.var (.name "length"))))), ("Writable", (.bool false)), ("Enumerable", (.bool false)), ("Configurable", (.bool false))])]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_6)), (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))), (.return_ (.ref (.var (.name "S"))))])
}

def corpusFunc_2760 : Func :=
{
  main := false,
  kind := .absOp,
  name := "StringGetOwnProperty",
  params := [{ name := "S", ty := corpusType_836, optional := false }, { name := "P", ty := corpusType_91, optional := false }],
  retTy := corpusType_459,
  body := (.seq [(.if_ (.unary .not (.typeCheck (.ref (.var (.name "P"))) corpusType_21)) (.seq [(.return_ .undef)]) (.seq []) false), (.call (.temp 0) (.clo "CanonicalNumericIndexString" []) [(.ref (.var (.name "P")))]), (.let_ "index" (.ref (.var (.temp 0)))), (.if_ (.unary .not (.typeCheck (.ref (.var (.name "index"))) corpusType_342)) (.seq [(.return_ .undef)]) (.seq []) false), (.if_ (.binary .or (.binary .eq (.ref (.var (.name "index"))) (.number (-0.0 : Float))) (.binary .lt (.ref (.var (.name "index"))) (.number (-0.0 : Float)))) (.seq [(.return_ .undef)]) (.seq []) false), (.let_ "str" (.ref (.field (.var (.name "S")) (.str "StringData")))), (.assert (.typeCheck (.ref (.var (.name "str"))) corpusType_21)), (.let_ "len" (.sizeOf (.ref (.var (.name "str"))))), (.if_ (.unary .not (.binary .lt (.convert .toMath (.ref (.var (.name "index")))) (.ref (.var (.name "len"))))) (.seq [(.return_ .undef)]) (.seq []) false), (.let_ "resultStr" (.substring (.ref (.var (.name "str"))) (.convert .toMath (.ref (.var (.name "index")))) (some (.binary .add (.convert .toMath (.ref (.var (.name "index")))) (.math { num := 1, den := 1 }))))), (.return_ (.record "PropertyDescriptor" [("Value", (.ref (.var (.name "resultStr")))), ("Writable", (.bool false)), ("Enumerable", (.bool true)), ("Configurable", (.bool false))]))])
}

def corpusFunc_2761 : Func :=
{
  main := false,
  kind := .absOp,
  name := "StringIndexOf",
  params := [{ name := "string", ty := corpusType_21, optional := false }, { name := "searchValue", ty := corpusType_21, optional := false }, { name := "fromIndex", ty := corpusType_22, optional := false }],
  retTy := corpusType_800,
  body := (.seq [(.let_ "len" (.sizeOf (.ref (.var (.name "string"))))), (.if_ (.binary .and (.binary .eq (.ref (.var (.name "searchValue"))) (.str "")) (.unary .not (.binary .lt (.ref (.var (.name "len"))) (.ref (.var (.name "fromIndex")))))) (.seq [(.return_ (.ref (.var (.name "fromIndex"))))]) (.seq []) false), (.let_ "searchLen" (.sizeOf (.ref (.var (.name "searchValue"))))), (.let_ "i" (.ref (.var (.name "fromIndex")))), (.assign (.var (.temp 0)) (.binary .sub (.ref (.var (.name "len"))) (.ref (.var (.name "searchLen"))))), (.while_ (.unary .not (.binary .lt (.ref (.var (.temp 0))) (.ref (.var (.name "i"))))) (.seq [(.let_ "candidate" (.substring (.ref (.var (.name "string"))) (.ref (.var (.name "i"))) (some (.binary .add (.ref (.var (.name "i"))) (.ref (.var (.name "searchLen"))))))), (.if_ (.binary .eq (.ref (.var (.name "candidate"))) (.ref (.var (.name "searchValue")))) (.seq [(.return_ (.ref (.var (.name "i"))))]) (.seq []) false), (.assign (.var (.name "i")) (.binary .add (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "not-found"))])
}

def corpusFunc_2762 : Func :=
{
  main := false,
  kind := .absOp,
  name := "StringLastIndexOf",
  params := [{ name := "string", ty := corpusType_21, optional := false }, { name := "searchValue", ty := corpusType_21, optional := false }, { name := "fromIndex", ty := corpusType_22, optional := false }],
  retTy := corpusType_800,
  body := (.seq [(.let_ "len" (.sizeOf (.ref (.var (.name "string"))))), (.let_ "searchLen" (.sizeOf (.ref (.var (.name "searchValue"))))), (.assert (.unary .not (.binary .lt (.ref (.var (.name "len"))) (.binary .add (.ref (.var (.name "fromIndex"))) (.ref (.var (.name "searchLen"))))))), (.let_ "i" (.ref (.var (.name "fromIndex")))), (.assign (.var (.temp 0)) (.math { num := 0, den := 1 })), (.while_ (.unary .not (.binary .lt (.ref (.var (.name "i"))) (.ref (.var (.temp 0))))) (.seq [(.let_ "candidate" (.substring (.ref (.var (.name "string"))) (.ref (.var (.name "i"))) (some (.binary .add (.ref (.var (.name "i"))) (.ref (.var (.name "searchLen"))))))), (.if_ (.binary .eq (.ref (.var (.name "candidate"))) (.ref (.var (.name "searchValue")))) (.seq [(.return_ (.ref (.var (.name "i"))))]) (.seq []) false), (.assign (.var (.name "i")) (.binary .sub (.ref (.var (.name "i"))) (.math { num := 1, den := 1 })))])), (.return_ (.enum "not-found"))])
}

def corpusFunc_2763 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StringNumericLiteral[0,0].StringNumericValue",
  params := [{ name := "this", ty := corpusType_837, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.return_ (.number (0.0 : Float)))])
}

def corpusFunc_2764 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StringNumericLiteral[0,1].StringNumericValue",
  params := [{ name := "this", ty := corpusType_837, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.return_ (.number (0.0 : Float)))])
}

def corpusFunc_2765 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StringNumericLiteral[1,0].StringNumericValue",
  params := [{ name := "this", ty := corpusType_838, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringNumericValue" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2766 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StringNumericLiteral[1,1].StringNumericValue",
  params := [{ name := "this", ty := corpusType_838, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringNumericValue" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2767 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StringNumericLiteral[1,2].StringNumericValue",
  params := [{ name := "this", ty := corpusType_838, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringNumericValue" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2768 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "StringNumericLiteral[1,3].StringNumericValue",
  params := [{ name := "this", ty := corpusType_838, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "StringNumericValue" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2769 : Func :=
{
  main := false,
  kind := .absOp,
  name := "StringPad",
  params := [{ name := "S", ty := corpusType_21, optional := false }, { name := "maxLength", ty := corpusType_22, optional := false }, { name := "fillString", ty := corpusType_21, optional := false }, { name := "placement", ty := corpusType_839, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.let_ "stringLength" (.sizeOf (.ref (.var (.name "S"))))), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "stringLength"))) (.ref (.var (.name "maxLength"))))) (.seq [(.return_ (.ref (.var (.name "S"))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "fillString"))) (.str "")) (.seq [(.return_ (.ref (.var (.name "S"))))]) (.seq []) false), (.let_ "fillLen" (.binary .sub (.ref (.var (.name "maxLength"))) (.ref (.var (.name "stringLength"))))), (.expr (.yet "Let _truncatedStringFiller_ be the String value consisting of repeated concatenations of _fillString_ truncated to length _fillLen_.")), (.if_ (.binary .eq (.ref (.var (.name "placement"))) (.enum "start")) (.seq [(.return_ (.variadic .concat [(.ref (.var (.name "truncatedStringFiller"))), (.ref (.var (.name "S")))]))]) (.seq []) false), (.return_ (.variadic .concat [(.ref (.var (.name "S"))), (.ref (.var (.name "truncatedStringFiller")))]))])
}

def corpusFunc_2770 : Func :=
{
  main := false,
  kind := .absOp,
  name := "StringPaddingBuiltinsImpl",
  params := [{ name := "O", ty := corpusType_11, optional := false }, { name := "maxLength", ty := corpusType_11, optional := false }, { name := "fillString", ty := corpusType_11, optional := false }, { name := "placement", ty := corpusType_839, optional := false }],
  retTy := corpusType_353,
  body := (.seq [(.call (.temp 0) (.clo "ToString" []) [(.ref (.var (.name "O")))]), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "S" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "ToLength" []) [(.ref (.var (.name "maxLength")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "intMaxLength" (.convert .toMath (.ref (.var (.temp 1))))), (.let_ "stringLength" (.sizeOf (.ref (.var (.name "S"))))), (.if_ (.unary .not (.binary .lt (.ref (.var (.name "stringLength"))) (.ref (.var (.name "intMaxLength"))))) (.seq [(.if_ (.typeCheck (.ref (.var (.name "S"))) corpusType_4) (.return_ (.ref (.var (.name "S")))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.name "S")))]), (.return_ (.ref (.var (.temp 2))))]) (.seq []) false), (.if_ (.binary .eq (.ref (.var (.name "fillString"))) .undef) (.seq [(.assign (.var (.name "fillString")) (.variadic .concat [(.codeUnit 32)]))]) (.seq [(.call (.temp 3) (.clo "ToString" []) [(.ref (.var (.name "fillString")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.assign (.var (.name "fillString")) (.ref (.var (.temp 3))))]) false), (.call (.temp 4) (.clo "StringPad" []) [(.ref (.var (.name "S"))), (.ref (.var (.name "intMaxLength"))), (.ref (.var (.name "fillString"))), (.ref (.var (.name "placement")))]), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2771 : Func :=
{
  main := false,
  kind := .absOp,
  name := "StringToBigInt",
  params := [{ name := "str", ty := corpusType_21, optional := false }],
  retTy := corpusType_840,
  body := (.seq [(.return_ (.convert .toBigInt (.ref (.var (.name "str")))))])
}

def corpusFunc_2772 : Func :=
{
  main := false,
  kind := .absOp,
  name := "StringToCodePoints",
  params := [{ name := "string", ty := corpusType_21, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.return_ (.ref (.var (.name "string"))))])
}

def corpusFunc_2773 : Func :=
{
  main := false,
  kind := .absOp,
  name := "StringToNumber",
  params := [{ name := "str", ty := corpusType_21, optional := false }],
  retTy := corpusType_42,
  body := (.seq [(.return_ (.convert .toNumber (.ref (.var (.name "str")))))])
}

def corpusFunc_2774 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SubstitutionTemplate[0,0].ArgumentListEvaluation",
  params := [{ name := "this", ty := corpusType_841, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "firstSubRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "firstSubRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "firstSub" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "SubstitutionEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "restSub" (.ref (.var (.temp 2)))), (.assert (.yet "_restSub_ is a possibly empty List")), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.list [(.ref (.var (.name "firstSub")))]), (.ref (.var (.name "restSub")))])]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

def corpusFunc_2775 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SubstitutionTemplate[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_841, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TV" []), (.let_ "head" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "subRef" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "subRef")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "sub" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "ToString" []) [(.ref (.var (.name "sub")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "middle" (.ref (.var (.temp 3)))), (.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "tail" (.ref (.var (.temp 4)))), (.assign (.var (.temp 5)) (.variadic .concat [(.ref (.var (.name "head"))), (.ref (.var (.name "middle"))), (.ref (.var (.name "tail")))])), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2776 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SubstitutionTemplate[0,0].TemplateStrings",
  params := [{ name := "this", ty := corpusType_841, optional := false }, { name := "raw", ty := corpusType_19, optional := false }],
  retTy := corpusType_501,
  body := (.seq [(.call (.temp 0) (.clo "TemplateString" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.var (.name "raw")))]), (.let_ "head" (.list [(.ref (.var (.temp 0)))])), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "TemplateStrings" [(.ref (.var (.name "raw")))]), (.let_ "tail" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "head"))), (.ref (.var (.name "tail")))])]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2777 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SuperCall[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_842, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "GetNewTarget" []) []), (.let_ "newTarget" (.ref (.var (.temp 0)))), (.assert (.typeCheck (.ref (.var (.name "newTarget"))) corpusType_28)), (.call (.temp 1) (.clo "GetSuperConstructor" []) []), (.let_ "func" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArgumentListEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "argList" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "IsConstructor" []) [(.ref (.var (.name "func")))]), (.if_ (.binary .eq (.ref (.var (.temp 3))) (.bool false)) (.seq [(.call (.temp 4) (.clo "__NEW_ERROR_OBJ__" []) [(.str "%TypeError.prototype%")]), (.call (.temp 5) (.clo "ThrowCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))]) (.seq []) false), (.call (.temp 6) (.clo "Construct" []) [(.ref (.var (.name "func"))), (.ref (.var (.name "argList"))), (.ref (.var (.name "newTarget")))]), (.assert (.typeCheck (.ref (.var (.temp 6))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 6))) corpusType_5) (.return_ (.ref (.var (.temp 6)))) (.assign (.var (.temp 6)) (.ref (.field (.var (.temp 6)) (.str "Value")))) false), (.let_ "result" (.ref (.var (.temp 6)))), (.call (.temp 7) (.clo "GetThisEnvironment" []) []), (.let_ "thisER" (.ref (.var (.temp 7)))), (.assert (.typeCheck (.ref (.var (.name "thisER"))) corpusType_170)), (.call (.temp 8) (.clo "BindThisValue" []) [(.ref (.var (.name "thisER"))), (.ref (.var (.name "result")))]), (.assert (.typeCheck (.ref (.var (.temp 8))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 8))) corpusType_5) (.return_ (.ref (.var (.temp 8)))) (.assign (.var (.temp 8)) (.ref (.field (.var (.temp 8)) (.str "Value")))) false), (.let_ "F" (.ref (.field (.var (.name "thisER")) (.str "FunctionObject")))), (.assert (.typeCheck (.ref (.var (.name "F"))) corpusType_73)), (.call (.temp 9) (.clo "InitializeInstanceElements" []) [(.ref (.var (.name "result"))), (.ref (.var (.name "F")))]), (.assert (.typeCheck (.ref (.var (.temp 9))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 9))) corpusType_5) (.return_ (.ref (.var (.temp 9)))) (.assign (.var (.temp 9)) (.ref (.field (.var (.temp 9)) (.str "Value")))) false), (.if_ (.typeCheck (.ref (.var (.name "result"))) corpusType_4) (.return_ (.ref (.var (.name "result")))) (.seq []) false), (.call (.temp 10) (.clo "NormalCompletion" []) [(.ref (.var (.name "result")))]), (.return_ (.ref (.var (.temp 10))))])
}

def corpusFunc_2778 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SuperProperty[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_843, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "GetThisEnvironment" []) []), (.let_ "env" (.ref (.var (.temp 0)))), (.call (.temp 1) (.ref (.field (.var (.name "env")) (.str "GetThisBinding"))) [(.ref (.var (.name "env")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "actualThis" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "propertyNameReference" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "propertyNameReference")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "propertyNameValue" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.let_ "strict" (.ref (.var (.temp 4)))), .nop, (.call (.temp 5) (.clo "MakeSuperPropertyReference" []) [(.ref (.var (.name "actualThis"))), (.ref (.var (.name "propertyNameValue"))), (.ref (.var (.name "strict")))]), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2779 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SuperProperty[1,0].Contains",
  params := [{ name := "this", ty := corpusType_844, optional := false }, { name := "symbol", ty := corpusType_71, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.if_ (.binary .eq (.ref (.var (.name "symbol"))) (.str "super")) (.return_ (.bool true)) (.seq []) false), (.return_ (.bool false))])
}

def corpusFunc_2780 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SuperProperty[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_844, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.call (.temp 0) (.clo "GetThisEnvironment" []) []), (.let_ "env" (.ref (.var (.temp 0)))), (.call (.temp 1) (.ref (.field (.var (.name "env")) (.str "GetThisBinding"))) [(.ref (.var (.name "env")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "actualThis" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "StringValue" []), (.let_ "propertyKey" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "IsStrict" []) [(.ref (.var (.name "this")))]), (.let_ "strict" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "MakeSuperPropertyReference" []) [(.ref (.var (.name "actualThis"))), (.ref (.var (.name "propertyKey"))), (.ref (.var (.name "strict")))]), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2781 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SuspendThisAgent",
  params := [{ name := "WL", ty := corpusType_13, optional := false }, { name := "waiterRecord", ty := corpusType_14, optional := false }],
  retTy := corpusType_8,
  body := (.seq [(.assert (.yet "The surrounding agent is in the critical section for _WL_")), (.assert (.contains (.ref (.field (.var (.name "WL")) (.str "Waiters"))) (.ref (.var (.name "waiterRecord"))))), (.call (.temp 0) (.clo "AgentSignifier" []) []), (.let_ "thisAgent" (.ref (.var (.temp 0)))), (.assert (.binary .eq (.ref (.field (.var (.name "waiterRecord")) (.str "AgentSignifier"))) (.ref (.var (.name "thisAgent"))))), (.assert (.binary .eq (.ref (.field (.var (.name "waiterRecord")) (.str "PromiseCapability"))) (.enum "blocking"))), (.call (.temp 1) (.clo "AgentCanSuspend" []) []), (.assert (.binary .eq (.ref (.var (.temp 1))) (.bool true))), (.expr (.yet "Perform LeaveCriticalSection(_WL_) and suspend the surrounding agent until the time is _waiterRecord_.[[TimeoutTime]], performing the combined operation in such a way that a notification that arrives after the critical section is exited but before the suspension takes effect is not lost. The surrounding agent can only wake from suspension due to a timeout or due to another agent calling NotifyWaiter with arguments _WL_ and _thisAgent_ (i.e. via a call to `Atomics.notify`).")), (.call (.temp 2) (.clo "EnterCriticalSection" []) [(.ref (.var (.name "WL")))]), (.return_ (.enum "unused"))])
}

def corpusFunc_2782 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SwitchStatement[0,0].ContainsDuplicateLabels",
  params := [{ name := "this", ty := corpusType_845, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsDuplicateLabels" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2783 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SwitchStatement[0,0].ContainsUndefinedBreakTarget",
  params := [{ name := "this", ty := corpusType_845, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedBreakTarget" [(.ref (.var (.name "labelSet")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2784 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SwitchStatement[0,0].ContainsUndefinedContinueTarget",
  params := [{ name := "this", ty := corpusType_845, optional := false }, { name := "iterationSet", ty := corpusType_54, optional := false }, { name := "labelSet", ty := corpusType_54, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "ContainsUndefinedContinueTarget" [(.ref (.var (.name "iterationSet"))), (.list [])]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2785 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SwitchStatement[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_845, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "exprRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "exprRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "switchValue" (.ref (.var (.temp 1)))), (.let_ "oldEnv" (.ref (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")))), (.call (.temp 2) (.clo "NewDeclarativeEnvironment" []) [(.ref (.var (.name "oldEnv")))]), (.let_ "blockEnv" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "BlockDeclarationInstantiation" []) [(.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))), (.ref (.var (.name "blockEnv")))]), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "blockEnv")))), (.sdoCall (.temp 4) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "CaseBlockEvaluation" [(.ref (.var (.name "switchValue")))]), (.call (.temp 5) (.clo "Completion" []) [(.ref (.var (.temp 4)))]), (.let_ "R" (.ref (.var (.temp 5)))), (.assign (.field (.field (.var (.global "EXECUTION_STACK")) (.math { num := 0, den := 1 })) (.str "LexicalEnvironment")) (.ref (.var (.name "oldEnv")))), (.if_ (.typeCheck (.ref (.var (.name "R"))) corpusType_4) (.return_ (.ref (.var (.name "R")))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.name "R")))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2786 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SwitchStatement[0,0].HasCallInTailPosition",
  params := [{ name := "this", ty := corpusType_845, optional := false }, { name := "call", ty := corpusType_18, optional := false }],
  retTy := corpusType_19,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "HasCallInTailPosition" [(.ref (.var (.name "call")))]), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2787 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SwitchStatement[0,0].VarDeclaredNames",
  params := [{ name := "this", ty := corpusType_845, optional := false }],
  retTy := corpusType_54,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarDeclaredNames" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2788 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "SwitchStatement[0,0].VarScopedDeclarations",
  params := [{ name := "this", ty := corpusType_845, optional := false }],
  retTy := corpusType_63,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "VarScopedDeclarations" []), (.return_ (.ref (.var (.temp 0))))])
}

def corpusFunc_2789 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SymbolDescriptiveString",
  params := [{ name := "sym", ty := corpusType_211, optional := false }],
  retTy := corpusType_21,
  body := (.seq [(.let_ "desc" (.ref (.field (.var (.name "sym")) (.str "Description")))), (.if_ (.binary .eq (.ref (.var (.name "desc"))) .undef) (.seq [(.assign (.var (.name "desc")) (.str ""))]) (.seq []) false), (.assert (.typeCheck (.ref (.var (.name "desc"))) corpusType_21)), (.return_ (.variadic .concat [(.str "Symbol("), (.ref (.var (.name "desc"))), (.str ")")]))])
}

def corpusFunc_2790 : Func :=
{
  main := false,
  kind := .absOp,
  name := "SystemTimeZoneIdentifier",
  params := [],
  retTy := corpusType_21,
  body := (.seq [(.expr (.yet "If the implementation only supports the UTC time zone, return *\"UTC\"*.")), (.expr (.yet "Let _systemTimeZoneString_ be the String representing the host environment's current time zone, either a primary time zone identifier or an offset time zone identifier.")), (.return_ (.ref (.var (.name "systemTimeZoneString"))))])
}

def corpusFunc_2791 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateLiteral[0,0].ArgumentListEvaluation",
  params := [{ name := "this", ty := corpusType_846, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.let_ "templateLiteral" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "GetTemplateObject" []) [(.ref (.var (.name "templateLiteral")))]), (.let_ "siteObj" (.ref (.var (.temp 0)))), (.assign (.var (.temp 1)) (.list [(.ref (.var (.name "siteObj")))])), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_4) (.return_ (.ref (.var (.temp 1)))) (.seq []) false), (.call (.temp 2) (.clo "NormalCompletion" []) [(.ref (.var (.temp 1)))]), (.return_ (.ref (.var (.temp 2))))])
}

def corpusFunc_2792 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateLiteral[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_846, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TV" []), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_4) (.return_ (.ref (.var (.temp 0)))) (.seq []) false), (.call (.temp 1) (.clo "NormalCompletion" []) [(.ref (.var (.temp 0)))]), (.return_ (.ref (.var (.temp 1))))])
}

def corpusFunc_2793 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateLiteral[0,0].TemplateStrings",
  params := [{ name := "this", ty := corpusType_846, optional := false }, { name := "raw", ty := corpusType_19, optional := false }],
  retTy := corpusType_501,
  body := (.seq [(.call (.temp 0) (.clo "TemplateString" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.var (.name "raw")))]), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_2794 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateLiteral[1,0].ArgumentListEvaluation",
  params := [{ name := "this", ty := corpusType_847, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.let_ "templateLiteral" (.ref (.var (.name "this")))), (.call (.temp 0) (.clo "GetTemplateObject" []) [(.ref (.var (.name "templateLiteral")))]), (.let_ "siteObj" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "ArgumentListEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "remaining" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "__FLAT_LIST__" []) [(.list [(.list [(.ref (.var (.name "siteObj")))]), (.ref (.var (.name "remaining")))])]), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2795 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateMiddleList[0,0].Evaluation",
  params := [{ name := "this", ty := corpusType_848, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "TV" []), (.let_ "head" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "subRef" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "subRef")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "sub" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "ToString" []) [(.ref (.var (.name "sub")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "middle" (.ref (.var (.temp 3)))), (.assign (.var (.temp 4)) (.variadic .concat [(.ref (.var (.name "head"))), (.ref (.var (.name "middle")))])), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_4) (.return_ (.ref (.var (.temp 4)))) (.seq []) false), (.call (.temp 5) (.clo "NormalCompletion" []) [(.ref (.var (.temp 4)))]), (.return_ (.ref (.var (.temp 5))))])
}

def corpusFunc_2796 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateMiddleList[0,0].SubstitutionEvaluation",
  params := [{ name := "this", ty := corpusType_848, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "subRef" (.ref (.var (.temp 0)))), (.call (.temp 1) (.clo "GetValue" []) [(.ref (.var (.name "subRef")))]), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "sub" (.ref (.var (.temp 1)))), (.assign (.var (.temp 2)) (.list [(.ref (.var (.name "sub")))])), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_4) (.return_ (.ref (.var (.temp 2)))) (.seq []) false), (.call (.temp 3) (.clo "NormalCompletion" []) [(.ref (.var (.temp 2)))]), (.return_ (.ref (.var (.temp 3))))])
}

def corpusFunc_2797 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateMiddleList[0,0].TemplateStrings",
  params := [{ name := "this", ty := corpusType_848, optional := false }, { name := "raw", ty := corpusType_19, optional := false }],
  retTy := corpusType_501,
  body := (.seq [(.call (.temp 0) (.clo "TemplateString" []) [(.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))), (.ref (.var (.name "raw")))]), (.return_ (.list [(.ref (.var (.temp 0)))]))])
}

def corpusFunc_2798 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateMiddleList[1,0].Evaluation",
  params := [{ name := "this", ty := corpusType_849, optional := false }],
  retTy := corpusType_17,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "rest" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 1, den := 1 }))) "TV" []), (.let_ "middle" (.ref (.var (.temp 1)))), (.sdoCall (.temp 2) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "subRef" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "GetValue" []) [(.ref (.var (.name "subRef")))]), (.assert (.typeCheck (.ref (.var (.temp 3))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_5) (.return_ (.ref (.var (.temp 3)))) (.assign (.var (.temp 3)) (.ref (.field (.var (.temp 3)) (.str "Value")))) false), (.let_ "sub" (.ref (.var (.temp 3)))), (.call (.temp 4) (.clo "ToString" []) [(.ref (.var (.name "sub")))]), (.assert (.typeCheck (.ref (.var (.temp 4))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 4))) corpusType_5) (.return_ (.ref (.var (.temp 4)))) (.assign (.var (.temp 4)) (.ref (.field (.var (.temp 4)) (.str "Value")))) false), (.let_ "last" (.ref (.var (.temp 4)))), (.assign (.var (.temp 5)) (.variadic .concat [(.ref (.var (.name "rest"))), (.ref (.var (.name "middle"))), (.ref (.var (.name "last")))])), (.if_ (.typeCheck (.ref (.var (.temp 5))) corpusType_4) (.return_ (.ref (.var (.temp 5)))) (.seq []) false), (.call (.temp 6) (.clo "NormalCompletion" []) [(.ref (.var (.temp 5)))]), (.return_ (.ref (.var (.temp 6))))])
}

def corpusFunc_2799 : Func :=
{
  main := false,
  kind := .synDirOp,
  name := "TemplateMiddleList[1,0].SubstitutionEvaluation",
  params := [{ name := "this", ty := corpusType_849, optional := false }],
  retTy := corpusType_44,
  body := (.seq [(.sdoCall (.temp 0) (.ref (.field (.var (.name "this")) (.math { num := 0, den := 1 }))) "SubstitutionEvaluation" []), (.assert (.typeCheck (.ref (.var (.temp 0))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 0))) corpusType_5) (.return_ (.ref (.var (.temp 0)))) (.assign (.var (.temp 0)) (.ref (.field (.var (.temp 0)) (.str "Value")))) false), (.let_ "preceding" (.ref (.var (.temp 0)))), (.sdoCall (.temp 1) (.ref (.field (.var (.name "this")) (.math { num := 2, den := 1 }))) "Evaluation" []), (.assert (.typeCheck (.ref (.var (.temp 1))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 1))) corpusType_5) (.return_ (.ref (.var (.temp 1)))) (.assign (.var (.temp 1)) (.ref (.field (.var (.temp 1)) (.str "Value")))) false), (.let_ "nextRef" (.ref (.var (.temp 1)))), (.call (.temp 2) (.clo "GetValue" []) [(.ref (.var (.name "nextRef")))]), (.assert (.typeCheck (.ref (.var (.temp 2))) corpusType_4)), (.if_ (.typeCheck (.ref (.var (.temp 2))) corpusType_5) (.return_ (.ref (.var (.temp 2)))) (.assign (.var (.temp 2)) (.ref (.field (.var (.temp 2)) (.str "Value")))) false), (.let_ "next" (.ref (.var (.temp 2)))), (.call (.temp 3) (.clo "__FLAT_LIST__" []) [(.list [(.ref (.var (.name "preceding"))), (.list [(.ref (.var (.name "next")))])])]), (.if_ (.typeCheck (.ref (.var (.temp 3))) corpusType_4) (.return_ (.ref (.var (.temp 3)))) (.seq []) false), (.call (.temp 4) (.clo "NormalCompletion" []) [(.ref (.var (.temp 3)))]), (.return_ (.ref (.var (.temp 4))))])
}

end EsmetaIR
