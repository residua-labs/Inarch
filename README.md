# Inarch

Inarch brings the libraries of other proof systems into Residua's semantic graph. Every imported declaration is recorded together with the checker that accepted it. Nothing is translated by hand.

The name comes from *inarching*, a form of grafting in which both plants keep their own roots until the union forms. The systems Inarch connects work the same way. Each keeps its own checker, and its library joins the graph through aligned bindings.

Inarch was developed under the internal codename Graft, and the name still appears in its records.

## What it does

1. **One connector.**
   - Dedukti (the λΠ-calculus modulo rewriting) is the interchange layer.
   - A library is attached by one command. Each record gets the verdict of a mature checker and our own witness.
   - Planted faults must be refused.
2. **A bridge per class of theories.**
   - *HOL*: an interpretation of the constants, with its preservation theorem in Lean. All 7,719,765 proof steps of HOL Light's base library are accepted by two kernels, con-leche and Lean4Lean, with the axioms propext and Quot.sound only.
   - *CIC* (Coq/Rocq, Matita): every output of the translation is judged by two kernels, and the fidelity of each statement is controlled.
   - Generality: the second and third library of each class enter by a table of constants with their laws proved, and with no new code. For HOL these are OpenTheory and Isabelle/HOL; for CIC, Matita and MathComp.
   - Base types (booleans, natural numbers, lists, integers, reals) are aligned with Residua's by proofs.
   - The other direction also works: statements written back to Dedukti are accepted by Dedukti's own checkers (386 of 386 native HOL proposition definitions, 6 of 6 Mathlib theorems, 10 of 10 core theorems).
3. **ECMAScript's specification.** ESMeta's IR of ECMA-262 becomes an executable, checked semantics in Lean. This release covers the audited scope: 1,061 of the 2,998 functions are admitted.
4. **An MST-NF layer-3 instance.** Each importer implements the four parts of MST-NF's layer 3:
   - refusal propagation;
   - export completeness;
   - translation;
   - admission.

## How it is checked

- One command, `dk-close`, prints sixteen verdicts. All sixteen are yes at the released commit.
- Two independent auditors, who wrote none of the work, checked the closure and the layer-3 instance separately.
- The acceptance corpora hold 4,227 declarations from seven systems:

  | System | Declarations |
  |---|---:|
  | Dedukti | 33 |
  | HOL Light | 930 |
  | Coq | 58 |
  | ECMAScript | 2,998 |
  | Isabelle | 12 |
  | Agda | 1 |
  | Matita | 195 |

  The result: 0 differences, and each importer's planted mutant was refused (7 of 7).

## What it is not

- It is not "every library imported". What is closed is the connector and the classes of theories; libraries keep appearing, and each one is attached by the same command.
- Trust is recorded per checker. The HOL and CIC classes are re-checked by two Lean-family kernels. Declarations from other systems carry the verdict of their own checker.
- The rest of ECMAScript (2,998 of 2,998) waits for its independent audit and will ship as its own release.

## Relation to Residua and MST-NF

- Inarch uses Residua's graph store and import route, and MST-NF's layer-3 API. It pins a tag of each.
- Residua's compiler chain does not depend on Inarch.

## License

The repository is licensed under Apache-2.0 (LICENSE). Files derived from a copyleft upstream keep that upstream's licence:

- `semantics/Rsx/FromDedukti/CoqE1/Axioms.lean` is LGPL-2.1-only. It carries statements from Coq 8.16.1, `theories/Logic/ClassicalFacts.v` and `ChoiceFacts.v`.
- `proofs/polyproof/HolSample/`, `proofs/polyproof/HolTypeDefinition.ml`, `proofs/polyproof/HolCone.ml` and `proofs/polyproof/DeduktiHolRewriteShapes.lean` are CeCILL-2.1. They are built on the hol2dk export.

`REUSE.toml` records these exceptions in machine-readable form. NOTICES.md lists every upstream with its licence, including the permissive ones (BSD-3-Clause, CeCILL-B, Apache-2.0, and the HOL Light and Ecma terms). The licence texts are in `licenses/`.
