# 变更记录

## 0.1

1. **一个连接器。**
   - 以 Dedukti（λΠ 模重写演算）作为交换层。
   - 一个库用一条命令接入。每条记录都得到一个成熟检查器的判定，外加我们自己的见证。
   - 植入的错误必须被拒收。
2. **按理论类搭桥。**
   - **HOL 类**：常量的解释，以及它在 Lean 里的保持定理。HOL Light 基础库的全部 7,719,765 个证明步骤都被两个内核（con-leche 和 Lean4Lean）接受，用到的公理只有 propext 和 Quot.sound。
   - **CIC 类**（Coq/Rocq、Matita）：翻译的每个输出都由两个内核判定，并核对陈述是否忠实。
   - **通用性**：每一类理论的第二、第三个库，只靠一张常量表（常量的定律都已证明）接入，不写新代码。HOL 类是 OpenTheory 和 Isabelle/HOL，CIC 类是 Matita 和 MathComp。
   - 基础类型（布尔、自然数、列表、整数、实数）用证明和 Residua 的类型对齐。
   - **反方向也通**：写回 Dedukti 的陈述被 Dedukti 自己的检查器接受（386/386 个原生 HOL 命题定义，6/6 个 Mathlib 定理，10/10 个核心定理）。
3. **ECMAScript 规范。** ESMeta 的 ECMA-262 IR 进入 Lean，成为可执行、有检查的语义。本版覆盖已审计的范围：2,998 个函数中有 1,061 个准入。
4. **MST-NF 第三层实例。** 每个导入器都实现了 MST-NF 第三层的四个部分：
   - 拒收传播；
   - 导出完备；
   - 翻译；
   - 准入。

审查记录:
- 独立审计 2 项,审计者均未参与编写
- dk-close 16/16
- layer3 4/4
- dk-close-log sha256 97c49744e94efeccb2785a7767b11502666259729f956912172ab66b39257262
- layer3-audit-summary sha256 5d77588f77b9da33be891ee1b99a5ea1cf37ca2bb39b959315212f4b77ef4b8d
