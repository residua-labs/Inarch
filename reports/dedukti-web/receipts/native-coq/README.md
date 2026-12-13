# Coq native transfer (CIC B4 and D2)

The admitted source inventory is Coq 8.16.1's 67,303 named CoqInE rows
accepted by both kernels in CIC B3. Library q is
58bff805764de9c55eeecdb92629179b9a987a06995bb83200b67d0a0a66c6f7. Transfer tool q is
9c8bf0cdaa0d21703e4e9c71ac0e88e7aa8003d53f1120d58762c616589c9ca8. The exact tool and replay inputs
are listed in [tool.sha256](tool.sha256) and [inputs.sha256](inputs.sha256).

| Disposition | Source rows |
| --- | ---: |
| covered | 18,886 |
| dependent | 34,828 |
| no_type | 12,779 |
| no_rule | 796 |
| not_bitotal | 14 |
| total | 67,303 |

The census and its complement classify every inventory row. The kernel job
loads that classification's E3 transfer declarations. For each covered row it
checks that the implication has the admitted source judgment as its premise
and the re-keyed native statement as its conclusion. The export includes
the native definition and transfer theorem for every covered row. The two
runs on wy accepted all 18,886 transfer roots in both kernels.
[kernels.tsv](kernels.tsv) records the stream digests and kernel verdicts
from graft-d2-kernels-r5-20261211-160602-5393 (rc 0, 654 s, 3623 MiB).
[objects.tsv](objects.tsv) identifies the frozen census join and checked
root tables in the landing object store.

The transfer theorem dependency counts by axiom set are 439 with none,
6,402 with Quot.sound, 8,030 with propext and Quot.sound, 3,992 with
propext, Classical.choice and Quot.sound, and 23 with propext.

Run `python3 reports/dedukti-web/receipts/native-coq/verify.recipe NEW_OUTPUT_DIR` to verify the denominator
and exact source, target and statement keys of the dual-checked roots.
For a fresh kernel reproduction, stage the relative paths in inputs.sha256
alongside run.recipe and CheckCoqTransfers.lean. Set GRAFT_D2_LEAN,
GRAFT_D2_MATHLIB and GRAFT_D2_CENSUS_PROVIDER to the pinned Lean 4.36.0
sysroot, the Mathlib module root and the step-5 CoqTable module root.
The respective pins are d55f7e697894b744814e7ee4b2b06a9394f45ca25a1acab9afdc6a01eeae8264,
ab8d6c977204b13a6fbf2ead9f1c8f76c37209ca711803b060150a58b81aa368 and
26b1a293fae496eefc0935a15f32209503b3d6b5682423992d8599061090c54a.
From the repository root run `bash STAGE/run.recipe census complement`.
