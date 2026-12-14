# Inarch

Inarch 把其他证明系统的库接进 Residua 的语义图。每条导入的声明都连同接受它的检查器一起记录，全程不靠手工翻译。

名字取自嫁接里的"靠接"（inarching）：两株植物各自保留自己的根，长合之后连成一体。Inarch 接入的系统也是这样：各自继续用自己的检查器，它们的库通过对齐的绑定接进图里。

Inarch 开发期间的内部代号是 Graft，它的记录里仍会出现这个名字。

## 它做什么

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

## 怎么检查

- 一条命令 `dk-close` 给出 16 项判定，在发布的提交上全部为 yes。
- 两位没有参与编写的独立审计者，分别审计了闭合本体和第三层实例。
- 验收语料共 4,227 个声明，来自 7 个系统：

  | 系统 | 声明数 |
  |---|---:|
  | Dedukti | 33 |
  | HOL Light | 930 |
  | Coq | 58 |
  | ECMAScript | 2,998 |
  | Isabelle | 12 |
  | Agda | 1 |
  | Matita | 195 |

  结果：0 处差异，每个导入器植入的变异都被拒收（7/7）。

## 它不是什么

- 不是"所有库都已导入"。闭合的是连接器和理论类；库会不断出现，每一个都用同一条命令接入。
- 可信度按检查器记录。HOL 类和 CIC 类还由两个 Lean 系内核复核；其他系统的声明，带的是它们自己检查器的判定。
- ECMAScript 剩下的部分（2,998/2,998）在等独立审计，审计通过后单独发版。

## 和 Residua、MST-NF 的关系

- Inarch 用 Residua 的图存储和导入路径，以及 MST-NF 的第三层 API，两者都钉住各自的 tag。
- Residua 的编译链条不依赖 Inarch。

## 许可证

仓库整体采用 Apache-2.0（见 LICENSE）。从传染性许可证的上游派生出来的文件，保留上游的许可证：

- `semantics/Rsx/FromDedukti/CoqE1/Axioms.lean` 采用 LGPL-2.1-only。它包含 Coq 8.16.1 中 `theories/Logic/ClassicalFacts.v` 和 `ChoiceFacts.v` 的命题陈述。
- `proofs/polyproof/HolSample/`、`proofs/polyproof/HolTypeDefinition.ml`、`proofs/polyproof/HolCone.ml` 和 `proofs/polyproof/DeduktiHolRewriteShapes.lean` 采用 CeCILL-2.1。它们建立在 hol2dk 的导出结果之上。

`REUSE.toml` 以机器可读的形式记录这些例外。NOTICES.md 列出了每个上游项目及其许可证，包括宽松许可证（BSD-3-Clause、CeCILL-B、Apache-2.0，以及 HOL Light 和 Ecma 的条款）。许可证全文在 `licenses/` 目录下。
