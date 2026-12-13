# DK-ALIGN-0 E2

`closure_claim = 0`

The transfer engine carried **2,206 of 2,897 HOL Light theorems** to native
Lean propositions. con-leche and Lean4Lean independently accepted the
complete proof and statement exports. All 2,897 source record IDs and
statement hashes matched the accepted HOL batch. The 691 remaining
theorems gave named refusals (465 `no_rule`, 226 `no_type`).

The registry covers 100/292 named HOL constants and
7/20 named HOL types. It includes `Nat`, `List`, `Prod`,
`Option`, `Int`, `ℝ`, and `Unit`. The other internal entries are six
logical constant rules and the `bool` and function relators. The real
equivalence uses Mathlib's ordered field isomorphism for conditionally
complete linear ordered fields. Each constant rule serves every occurrence
of that constant through the [E1 transfer engine](REPORT.md).

## Native definitions

| HOL operation | Definition on the native carriers |
| --- | --- |
| `CARD` | Conjugates HOL's choice-backed `ITSET` fold to preserve its total value. |
| `sup`, `inf` | Conjugate HOL's selection of bounds through the real equivalence, including the designated point when there is no bound witness. |
| `div`, `rem` | Use Euclidean quotient and remainder, with the HOL equations for a zero divisor. |
| `nsum`, `sum` | Use restricted `finsum` and the source zero value on infinite support. |
| `sqrt` | Extends `Real.sqrt` by the signed value on negative arguments. |
| `GSPEC`, `SETSPEC` | Use predicate identity and the conjunction of a predicate with equality. |
| `UNION_OF`, `INTERSECTION_OF`, `ARBITRARY` | Use `Set.sUnion`, `Set.sInter`, and the unrestricted family predicate. |
| `RESTRICTION`, `EXTENSIONAL`, `cartesian_product`, `ARB` | Transport the designated carrier point. The Cartesian product uses `Set.pi` with the same off-domain condition. |
| `int_of_real` | Transport the HOL integer typedef's choice over the fibre of the real cast, with its designated point for an empty fibre. |
| `neutral`, `monoidal`, `iterate`, `support` | Use HOL's choice of identity, its equations for the operation and the finite fold, and its neutral value on infinite support. |

The eight waiting-row replays record the rule order and native targets
for every addition. See batches [01](E2-BATCH-01.md), [02](E2-BATCH-02.md), [03](E2-BATCH-03.md), [04](E2-BATCH-04.md), [05](E2-BATCH-05.md), [06](E2-BATCH-06.md), [07](E2-BATCH-07.md), and [08](E2-BATCH-08.md).

## Census and controls

The census reproduced the complete set of 2,206 usable rows from E1 and
the E2 batches, including every source and target hash. Of these, 129
matched an exact structural statement in the eligible Lean Init/Std
index. The other 2,077 usable statements are listed separately.

| Axioms in transfer theorem | Rows |
| --- | ---: |
| `[Quot.sound]` | 3 |
| `[propext, Classical.choice, Quot.sound]` | 2,194 |
| `[propext, Quot.sound]` | 8 |
| `[propext]` | 1 |

The twelve E1 sample rows reproduced byte for byte. The kernel again
refused the wrong comparison twin, wrong division-at-zero twin, reversed
subtraction arguments, and captured-variable target. Replay verified the
pinned source-emitter alias refusal for moving ADD_SYM to ADD_ASSOC.
The five controls therefore retain the [E1 verdicts](E1-CONTROLS.tsv).

| Frozen artifact | Contents | SHA-256 |
| --- | --- | --- |
| [E2-CENSUS.tsv.gz](E2-CENSUS.tsv.gz) | All source statement hashes, outcomes, and usable target statements and hashes | `46234fac8c4fe7d5ec536f21713565de3f179ac00f2320675f3ed181758c7624` |
| [E2-CORE-OVERLAP.tsv.gz](E2-CORE-OVERLAP.tsv.gz) | All 129 exact structural matches with the corresponding Init/Std names | `426074ca3d8d2a0da81d06a750847629ede462205d55603023dcfaaad8ecb692` |
| [E2-CORE-OTHER.tsv.gz](E2-CORE-OTHER.tsv.gz) | All 2,077 remaining usable native statements | `691109806870c70f8caa61e903ea3482ce0d8092838730f2aa77342474d12fef` |
| [E2-AXIOMS.tsv](E2-AXIOMS.tsv) | Counts by axiom set, with individual sets in the census | `d12c00bc75ba7aabbb596e68b9288584e1c43bc28d54d4a4ca6dc21ac2e467c6` |

## Replay and export

Run `sh reports/dk-align/replay-e2.sh` with the pinned manifest, source
statement batch, alias-control log, and built modules from
[the E1 replay](REPORT.md#replay). It uses Lean 4.36.0 and Mathlib R3
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. At replay head
`597b8093472fea85269efb13ae661817680271fb`, based on
`5e2e45596f50046546d1d4f8ef6e3ff8810a9840`, the full census took
343.300 seconds. Wall time including both
exports and four checker runs was 585.96 seconds.

The outputs are in `reports/dk-align/out/e2-final`. The statements stream
contains exactly 2,206 native statement roots. The transfer stream contains
the same 2,206 native roots and exactly 2,206 transfer theorem roots.
The con-leche pin is `c8f4c508b64873d1fe65e916c3d3e38c0baa21c7b6e5bbbd2157113c5179fec7`.
The Lean4Lean pin is `dbcc0a59f49936f2055f6a61115a5df1217b38da56eba64fb2d29c8f7bd29a52`.

| Export | con-leche verified declarations | Lean4Lean declarations | SHA-256 |
| --- | ---: | ---: | --- |
| `e2-transfers.ndjson` | 21,081 | 21,078 | `574f0cb054537ab73b2c9c55d4d4720f32c1213f69d1e0443a204115bfe0ede7` |
| `e2-statements.ndjson` | 14,704 | 14,701 | `dc38dd521cdca1d93bd1969148012a1832640abfbf64926eb4e973e1142a7925` |
