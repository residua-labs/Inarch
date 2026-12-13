# E4b census: proof-less three-class census over Mathlib statements at the R3 pin

## Full part: complete mathlib at pin fc4f59e577 (the card's census)

Run on this Mac (oleans only; coordinator ruling msg_9a29cfb35f68: full mathlib is the census universe, the 755-module run is the pilot). Input: mathlib4 pin `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` restored by `lake exe cache get` in the align lake root (rc=0, "Already decompressed 9117 file(s)"), toolchain leanprover/lean4:v4.36.0, plus dependency oleans (batteries, aesop, plausible, Qq, proofwidgets, importGraph, LeanSearchClient). Program: E4bCensus.lean unchanged from the pilot (sha256 `1540687fa01bbe8433cae59845eb2fdcb30f808716c29610a81bfdf2ca42f4b9`).

- Module inventory frozen in E4B-FULL-MODULES.txt: **9,117 modules** (8,713 Mathlib-prefixed), `Cache.*` build-tool artifacts excluded (they collide with `Mathlib.Lean.*` names at import), AppleDouble `._*` excluded.
- Statement denominator frozen: **459,592 theorem constants** (`ConstantInfo.thmInfo` in Mathlib-prefixed modules, alphabetical order).
- rc=0, counts close exactly: 33,620 + 113,664 + 312,308 = 459,592; TSV rows 459,592 + header.

### Counts (full mathlib)

| class | count | share | meaning |
|---|---:|---:|---|
| (1) statement+proof inside HOL's rules | 33,620 | 7.3% | proof goes |
| (2) statement HOL-expressible, proof outside | 113,664 | 24.7% | proof stays, statement goes with certificate reading |
| (3) statement itself not HOL-expressible | 312,308 | 67.9% | needs definitions the other side lacks |

Artifact rows (`*_proof_N`, `*.eq_N`): 122,861 of 459,592 (26.7%); by class art c1=4,672 c2=26,058 c3=92,131; named rows c1=28,948 c2=87,606 c3=220,177.

Class-(3) violation kinds: type_family 274,421 / universe_above_base 37,887. Top first-violation formers: `CategoryTheory.Functor` 19,442, `Module` 18,695, `Subtype` 18,043, `RingHom` 16,748, embedded 14,139, `Fin` 9,383, `MeasureTheory.Measure` 8,859, `NormedSpace` 6,921.

Class-(2) first violations (all type_family): `Subtype` 13,566, `Nat.below` 13,194, `List.below` 10,065, `DFunLike` 8,748, `DecidableLE` 5,608, `CauSeq.Completion.Cauchy` 5,205, `Lean.Data.AC.Variable` 4,190, `BoundedOrder` 3,786.

### Pilot-overlap equivalence (handoff requirement, no rows regenerated)

All 25,460 distinct theorem names of the pilot rows appear in the full run with byte-identical `(class, stmt_verdict, proof_verdict)` — missing=0, mismatched=0 (join keyed by theorem name; the pilot TSV holds 25,469 rows with 9 duplicate-name rows from closure re-export). The classifier verdicts are environment-stable across the two builds (wy staged input vs Mac cache oleans, same pin).

### Full-run artifact sha256

- E4B-FULL-CENSUS.tsv.gz `e93cdb9a754fd1ae733376c9e383f5b4c4ca791eea1efb6fd32a5c4f2b9c056e` (uncompressed tsv `adfcaa8128599842f384f66c134a98fa63767840613d81155209bcdc9dc54716`)
- E4B-FULL-MODULES.txt `c508f723bb98ad9d153998c325ce3656fcf957073b30e2f679f00e4e767c25b9`
- E4B-FULL-RUN.log `8ef4919b6b68478bfa1c8fb943ba266c9e609b986a3aa96207356beb2117bd53`
- E4B-FULL-LEANPATH.txt `9809ababf7346785d0153c411b257e0a87d0662b773fefa668289bede7ce1533` (host-relative paths with `<align-lake-root>` placeholder; informational only)

Replay on a host with the same restored lake tree: compose LEAN_PATH over the per-package `lib/lean` dirs (E4B-FULL-LEANPATH pattern), enumerate `*.olean` excluding `._*`/`Cache.*` into the module list, `lean --run E4bCensus.lean modules.txt out.tsv 0 0`.

---

# E4b census: proof-less three-class census over Mathlib statements at the R3 pin

Job `dkalign-e4b-full-20261210-194625-27638` on wy, rc=0, wall 128s, peak 3.3 GiB.

## Pilot part: staged 755-module closure (superseded as census, preserved as evidence)

### Pilot census universe (scope fact)

Input oleans: wy staged input `mathlib-fc4f59e5-num-ab8d6c977204b13a6fbf2ead9f1c8f76c37209ca711803b060150a58b81aa368` at mathlib pin `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` (the R3 pin), toolchain leanprover/lean4:v4.36.0. The lib holds 755 importable `.olean` modules (E4B-MODULES.txt; AppleDouble `._*` files filtered out — they broke the first pilots with anonymous module names). The Mathlib-prefixed modules contribute **25,469 theorem constants** (`ConstantInfo.thmInfo`), enumerated via `env.header.moduleData` per module, sorted alphabetically, all rows in E4B-CENSUS.tsv.gz (25,469 data rows).

Coverage caveat: the staged input is the dependency closure used by the E3 alignment work — module directories present are limited to Algebra/Basic/Control/Data/Init/Lean/Logic/Order/Tactic/Util — not the whole of mathlib at the pin. The wy inputs inventory shows a second pin-matched variant `mathlib-fc4f59e5-equivdefs-*` but no full-mathlib input. Whether the census universe is this closure or full mathlib is with the coordinator (question msg_bd822183b1da); the procedure below reruns unchanged on any larger olean set.

## Procedure (exact)

`lean --run E4bCensus.lean <modules.txt> <out.tsv> 0 0` with `LEAN_PATH` = staged mathlib lib (script `out-remote/dkalign-e4b-census.sh`, run.log in E4B-RUN.log). Per theorem, encoding-aware throughout (the E4 measure):

- **Statement scan** (`stmtVerdict`): syntactic scan of the statement type — `type_family` = a pi telescope with a non-sort domain whose result is `Sort l` with height ≥ 1 (parameters height 0, `imax` as `max`); `universe_above_base` = any `Sort` of height ≥ 2. If the embedded scan is clean, a one-level scan of the types of the constants the statement references (their own telescopes). Violation ⇒ class (3).
- **Proof scan**: if the statement is clean, walk the transitive constant closure of the proof **value** (`.thmInfo.value`, not the type) once in discovery order; per constant scan type+value with the same two rules, `outParam`/`semiOutParam`/`mdata` unwrapped (they are elaboration metadata, not content). Numeral-encoding exemption: `OfNat`, `OfNat.ofNat`, `instOfNat*` are exempt from the type-family rule (HOL numeral encoding), their deeper dependencies still scanned. First violating constant by name ⇒ class (2); none ⇒ class (1).
- Choice (epsilon), `propext`, `Quot.sound` allowed per the E4 boundary; axioms are not scanned for.

This is the same boundary as the accepted E4 audit (reports/dk-back/E4-HOLFRAG.md), applied statement-first instead of candidate-first.

## Counts

| class | count | share | meaning |
|---|---:|---:|---|
| (1) statement+proof inside HOL's rules | 7,648 | 30.0% | proof goes |
| (2) statement HOL-expressible, proof outside | 11,538 | 45.3% | proof stays, statement goes with certificate reading |
| (3) statement itself not HOL-expressible | 6,283 | 24.7% | needs definitions the other side lacks |
| total | 25,469 | 100% | closure exact: 7648+11538+6283=25469 |

Row taxonomy fact: 6,094 rows are elaborator artifacts (`*_proof_N`, `*.eq_N` names) and 19,375 are named theorems. By class: artifacts c1=1318 c2=2748 c3=2028; named c1=6330 c2=8790 c3=4255.

### Class-(3) statement violations

type_family 6,277 / universe_above_base 6. Top offending type formers (first violation recorded per row): embedded telescope constructs 731, `Subtype` 568, `Fin` 511, `Units` 324, `MonoidHom` 318, `AddMonoidHom` 272, `AddUnits` 258, `MulEquiv` 217.

### Class-(2) proof-closure first violations (all type_family)

`Nat.below` 2,668 (course-of-values compilation artifact, same named boundary as E4), `DFunLike` 1,733, `Subtype` 1,401, `DecidableLE` 1,148, `List.below` 1,115, `OrderBot` 513, `BoundedOrder` 399, `Trans` 377, `OrderTop` 315, `Lean.Data.AC.Variable` 310.

## Validation

- Statement-scan mutation probe (v4.36 core environment): `Nat.add_comm`, `List.length_append`, `Classical.propComplete` clean; `BitVec.getLsbD_extract` and `Fin.is_lt` hit `type_family` — all correct.
- Proof-closure machinery is the E4-audited walker: mutation-tested 8/8 there (BitVec/Fin/Subtype flagged, List/And.intro clean, real proof closures correct).
- Pilot cross-check: the first 500 rows of the full run reproduce the pilot job dkalign-e4b-pilot4-20261210-191355-73530 counts exactly (c1=162 c2=52 c3=286 on the same slice).
- Class sums close exactly to the enumerated theorem count; `missing=0` — every enumerated theorem is classified exactly once.

## Replay

On a host with the staged input at the same path: `sh out-remote/dkalign-e4b-census.sh 0 0` (remote-run pattern: `--lake-root semantics/Rsx/FromDedukti/align --copy-back reports/dk-align/e4b-census`). Determinism: pilot and full runs produced byte-identical rows on the overlapping slice.

## Artifact sha256

- E4B-CENSUS.tsv.gz `37223fee027281239b2e59e46ae2d23f73f28e8855152b95fa818e870606d0ea` (uncompressed tsv `7361b3b9c5728bf46dc498ee7c814bd0fcf425d7f9120e7056328043626765df`)
- E4B-MODULES.txt `49fae8cd3a0c5df675f89087b7df2450a54048b4893f52add54a1e2c74ca8923`
- E4B-RUN.log `01819e317dcabb06b9cc0171764330a3568198208512392c04e51c68d4f9e574`
- E4bCensus.lean `1540687fa01bbe8433cae59845eb2fdcb30f808716c29610a81bfdf2ca42f4b9`
