# DEDUKTI-WEB-0 Step b: Level-1 Attachment Pipeline on Matita Arithmetic

`closure_claim = 0`

## Artifacts and SHA256 Digests

| File | Description | SHA256 (`q`) |
| --- | --- | --- |
| `reports/dedukti-web/Level1.lean` | Level-1 attachment driver importing frozen `Layer.lean`, `Reference.lean`, and `semantics/Rsx/FromDedukti/batch/ByteReader.lean` | `b53b88de460445247fa1e72f6de2789d8e1d0541a27764e67adaf873552b4f64` |
| `reports/dedukti-web/CheckAttached.lean` | Summary + record table SHA-256 and MST-NF partition validator with 4 negative controls | `c54d2fa407ef47e2b5166d5fedbd984bf406290ace83df6be15abc0a97e869da` |
| `reports/dedukti-web/MATITA-ARITH.tsv` | 1,352 Matita arithmetic records (`1,351` admitted + `1` named refusal) as `(theory_q, statement_q, proof_q, premises)` | `cb3076e0aa22a5f26ff45b1dff8caded663677bdab7d05858ec11cadc21d99c5` |
| `reports/dedukti-web/ATTACHED.tsv` | Level-1 attached-library summary table (row 1: `L02_matita_arith`) | `f5eca1d13f7c85998ce242aa190b0630a96147179045f7cb35b33e3c0c616364` |
| `semantics/Rsx/FromDedukti/batch/ByteReader.lean` | Shared byte-cursor `.dk` reader (`readBytes`) | `9054c9f4225086169ce782a9d7b6c636b82c4a172f8e269372d8e020c8ed752d` |

## External Input and Checker Pins (Not Stored in Git)

| Input / Tool | Source | Pin | Bytes | SHA256 (`q`) | License |
| --- | --- | --- | ---: | --- | --- |
| `matita_updated.tar.gz` (`L02`) | `https://raw.githubusercontent.com/Deducteam/dedukti.github.io/48c97b8248bf58df85519cb29831b193a4831185/data/libraries/matita_updated.tar.gz` | `48c97b8248bf58df85519cb29831b193a4831185` | `1115074` | `ef41348ecd4f209ab1a292f1abd592c772042ea0486b67b48ff184c93267ee52` | `UNSPECIFIED (Deducteam archive; Matita arithmetic GPL)` |
| `dk` 2.7 (`dk check` / `dk dep`) | `https://github.com/Deducteam/Dedukti` | `d73a00d04766a7b0ed44f8c00834eb908662a50e` | `2846856` | `4c457c315c3a8330b2700abfcdf7688b2bd8ae27a0ce7617d13feb291ea39f7a` | `CeCILL-B` |
| `lambdapi` 2.3.0 (differential mutant oracle) | `https://github.com/Deducteam/lambdapi` | `4939b93c2721c8aa4dc88a7b8190dd43e3badfdc` | `23899576` | `9cf9503a08f83c2e3f1afe91d14e19c8cdabe776d0d50489729a28570cfe82f9` | `CeCILL-2.1` |

## MST-NF Evidence Summary (`L02_matita_arith`)

- **Theory digest (`cic.dk` + `univs.dk`)**: `theory_q = 9161e003dd006959abd5993ddb5e1aaf84da54a618f398eb0ad04d1fd0fa7eef` (`35` `.dk` modules in topological dependency order, `828` constants, `784` rewrite rules).
- **Records (`sigma` vs `rho`)**:
  - `1,351 / 1,352` records admitted (`verdict = admitted`), covering logic, relations, booleans, Peano arithmetic, division/modulo, exponentiation, GCD, primes, congruences, Chinese remainder theorem, binomial coefficients, permutations, Fermat's little theorem, and Chebyshev's bounds / Bertrand's postulate.
  - `1 / 1,352` record classified as named refusal `checker_wall_cap_240s` (`matita_arithmetics_factorial.le_fact_10`, unary Peano $10! = 3{,}628{,}800$ normalization documented upstream in `Dedukti@d73a00d04766:libraries/matita-light.sh:41-44`).
- **E0 Verdict**: Pinned Dedukti 2.7 (`dk check -q -e` over `dk dep -s *.dk`, isolating `le_fact_10` per `matita-light.sh`) verified all `35` modules (`1,351` records) with `rc = 0` in `27 s` wall / `176 MiB` peak RSS.
- **E1 Witness Sample + Composition**: `Rsx.FromDedukti.Layer.Reference.check` (frozen `Layer.lean` + `Reference.lean`, `axioms []`) constructed `PLift (HasTy T [] proof stmt)` witnesses on `24 / 24` stratified sample records across the library (`fuel = 512`, `10.31 s` wall / `74 MiB` peak RSS) and verified 2-record composition (`composed = 1`) against the opaque record interface where premise proof bodies are hidden.
- **Planted Faults (`4 / 4` refused by both E0 and E1)**:
  1. `wrong_proof` (valid statement paired with non-matching closed constant) — refused by `Reference.check`, `dk` 2.7, and `lambdapi` 2.3.0;
  2. `wrong_statement` (valid proof paired with mismatched statement sort/product) — refused by `Reference.check`, `dk` 2.7, and `lambdapi` 2.3.0;
  3. `missing_premise` (proof referencing undeclared constant `missing.undeclared_symbol`) — refused with `unknownConstant` by `Reference.check` and refused by `dk` 2.7 and `lambdapi` 2.3.0;
  4. `ill_typed_app` (application of non-function to term) — refused with `expectedProduct` by `Reference.check` and refused by `dk` 2.7 and `lambdapi` 2.3.0;
  while `positive_control.dk` is admitted (`rc = 0`) by all three checkers.

## Replay Recipes

### 1. Table, Digest, and Negative-Control Verification (Zero External Downloads)

```sh
set -eu
mkdir -p out
/usr/bin/time -lp lean -M 512 --run reports/dedukti-web/CheckAttached.lean \
  reports/dedukti-web/ATTACHED.tsv \
  reports/dedukti-web/MATITA-ARITH.tsv > out/dedukti-web-attached.log
grep -Fx 'DEDUKTI_WEB_ATTACHED libraries=1 verified_tables=1 records_admitted=1351 records_refused=1 e0_ok=1 e1_sample=24/24 negative_controls=4/4' out/dedukti-web-attached.log
shasum -a 256 reports/dedukti-web/ATTACHED.tsv reports/dedukti-web/MATITA-ARITH.tsv reports/dedukti-web/Level1.lean reports/dedukti-web/CheckAttached.lean out/dedukti-web-attached.log
```

### 2. Full Level-1 + E0 Replay Against Pinned External Archive and `dk` 2.7

Pass `<matita_updated.tar.gz>` (`ef41348ecd4f209ab1a292f1abd592c772042ea0486b67b48ff184c93267ee52`) and `<dk>` (`4c457c315c3a8330b2700abfcdf7688b2bd8ae27a0ce7617d13feb291ea39f7a`):

```sh
set -eu
ARCHIVE=$1
DK=$2
test "$(shasum -a 256 "$ARCHIVE" | awk '{print $1}')" = ef41348ecd4f209ab1a292f1abd592c772042ea0486b67b48ff184c93267ee52
test "$(shasum -a 256 "$DK" | awk '{print $1}')" = 4c457c315c3a8330b2700abfcdf7688b2bd8ae27a0ce7617d13feb291ea39f7a
BDIR=out/dedukti-web-l1
rm -rf "$BDIR" && mkdir -p "$BDIR/src"
tar -xzf "$ARCHIVE" -C "$BDIR/src"
export LEAN_PATH="$BDIR"
LEAN_PREFIX=$(lean --print-prefix)
for m in Layer Reference Reader Lower LayerLower; do
  lean -R semantics/Rsx/FromDedukti -o "$BDIR/$m.olean" -c "$BDIR/$m.c" "semantics/Rsx/FromDedukti/$m.lean"
done
lean -R semantics/Rsx/FromDedukti/batch -o "$BDIR/ByteReader.olean" -c "$BDIR/ByteReader.c" semantics/Rsx/FromDedukti/batch/ByteReader.lean
lean -o "$BDIR/Level1.olean" -c "$BDIR/Level1.c" reports/dedukti-web/Level1.lean
/usr/bin/cc -O2 -I"$LEAN_PREFIX/include" "$BDIR"/*.c -L"$LEAN_PREFIX/lib/lean" -lleanshared -Wl,-rpath,"$LEAN_PREFIX/lib/lean" -o "$BDIR/level1"
"$BDIR/level1" --lib-id L02_matita_arith --input-dir "$BDIR/src/matita_updated" --theory cic,univs \
  --sample 24 --fuel 512 --e0-refused matita_arithmetics_factorial.le_fact_10:checker_wall_cap_240s \
  --out-records "$BDIR/MATITA-ARITH.re.tsv" --out-summary "$BDIR/summary.tsv" --mutants-dir "$BDIR/mutants"
cmp -s reports/dedukti-web/MATITA-ARITH.tsv "$BDIR/MATITA-ARITH.re.tsv"
"$DK" check -q "$BDIR/mutants/positive_control.dk"
for m in wrong_proof wrong_statement missing_premise ill_typed_app; do
  ! "$DK" check -q "$BDIR/mutants/$m.dk" 2>/dev/null
done
```
