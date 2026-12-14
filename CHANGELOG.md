# Changelog

## 0.1.1

1. **Licence notices made exact.** Files derived from copyleft upstreams now state their licence: LGPL-2.1-only for the file with statements from Coq 8.16.1, and CeCILL-2.1 for the files built on the hol2dk export. `REUSE.toml` records them, and the README lists them. No code, proof or data changed.

## 0.1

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

Audit record:
- 2 independent audits by auditors who wrote none of the work
- dk-close 16/16
- layer3 4/4
- dk-close-log sha256 97c49744e94efeccb2785a7767b11502666259729f956912172ab66b39257262
- layer3-audit-summary sha256 5d77588f77b9da33be891ee1b99a5ea1cf37ca2bb39b959315212f4b77ef4b8d
