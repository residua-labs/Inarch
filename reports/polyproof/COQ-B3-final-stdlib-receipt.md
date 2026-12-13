# COQ B3 final stdlib receipt
Scope: the 91,557 source-declaration rows in the final Step18v cumulative class table. This is a receipt for the existing join and control artifacts; it does not rerun unchanged pins.
## Inputs and verification objects
- class table: external Step18v object `class-table.tsv`, sha256 `2d2fbe3db8f38323c7ed1a2ab143fd604115453527fd0b229943fe4b84d86bc6`, 91,557 data rows.
- summary: `classification_complete=1`, `declarations_dual_admitted=67303`, `declarations_named=24254`, `declarations_unchecked=0`, `declarations_conserved=67063`.
- join procedure: `reports/polyproof/COQ-E2b3-join.recipe`; its `resolve` function raises `declaration dependency cycle` before emitting the class table if the dependency join cycles. Since the final class table was emitted with `classification_complete=1`, the completed join contains no such cycle failure.
- durable dual-admitted inventory: `reports/polyproof/coq-d2-dual-admitted-inventory.tsv.gz`, sha256 `58bff805764de9c55eeecdb92629179b9a987a06995bb83200b67d0a0a66c6f7`.
## Exact denominator partition
| partition | rows | share of 91,557 |
|---|---:|---:|
| dual-admitted accepted | 67303 | 0.735094 |
| named residual class rows | 24254 | 0.264906 |
| unchecked rows | 0 | 0 |

| residual class | affected rows | direct causal rows | dependent rows |
|---|---:|---:|---:|
| `level_or_type_unsat` | 13441 | 33 | 13408 |
| `unapproved_axiom` | 6376 | 8 | 6368 |
| `kernel_or_conversion` | 2569 | 3 | 2566 |
| `module.coqine_refused` | 1231 | 0 | 1231 |
| `fix_non_subterm` | 278 | 2 | 276 |
| `target_sort_disjoint` | 218 | 24 | 194 |
| `source_axiom` | 43 | 35 | 8 |
| `module.producer_limit` | 35 | 0 | 35 |
| `fix_shape` | 32 | 4 | 28 |
| `match_elimination` | 31 | 3 | 28 |

Partition check: 67,303 + 24254 = 91,557; the class rows sum to 24254.

## Causal minima by refusal class
| class | smallest affected row | bytes | declaration q | smallest causal root | bytes | root q |
|---|---|---:|---|---|---:|---|
| `level_or_type_unsat` | `Coq.Reals.RIneq.posreal` | 29 | `cfcc57390f94813fdc2894fa6a6aef8358929f9a8959e8c44c2e739db0e0c3ac` | `Coq.MSets.MSetPositive.PositiveSet__elements__spec2w` | 1113 | `4294c2d55ecf4da549d82dd07bae2d249deabe1b0419e82bb8b91f8ce31837ec` |
| `unapproved_axiom` | `Coq.Reals.ROrderedType.R__as__OT__eq__dec` | 47 | `f803c02d9fd79317bc5680acca0108db2fe72d979e25a19a3890d93b0a1f8092` | `Coq.Reals.ClassicalDedekindReals.let__H27` | 38060 | `a50640efe952dd78144ed59c193ab9cc99f968253ebca06c4b31be6f0c8a1fdd` |
| `kernel_or_conversion` | `Coq.micromega.ZMicromega.ZArithProof` | 69 | `8f3f856887078d233e459f1820f7b129a0428f01cfff66092c20d1ad14e2fab7` | `Coq.micromega.ZMicromega.ZArithProof` | 69 | `8f3f856887078d233e459f1820f7b129a0428f01cfff66092c20d1ad14e2fab7` |
| `module.coqine_refused` | `Coq.Floats.FloatLemmas.let__s` | 315 | `119642046e8197fde6287e725fa3369193eefee790044afbf4fe43e7b1589c9d` | module producer row | - | `-` |
| `fix_non_subterm` | `Coq.Numbers.Natural.Peano.NPeano.Nat__gauss` | 52 | `34183ac2f8447f5fc5f47e7e5e66914920ff90242d8e9a970dc1af853578835a` | `Coq.Arith.PeanoNat.Nat__gcd__greatest` | 61239 | `780e4ceeabe8910ed26bc05622341d57de86f6f7bc1545c8cb6c618c611ecb0b` |
| `target_sort_disjoint` | `Coq.Vectors.Vector.tl` | 39 | `81d50a6a359d81571eb3c2caa5668cfedd668d63ddc36b267f8b3611dd9e225a` | `Coq.Bool.Bvector.Blow` | 1325 | `0e459a9588d93d5d71c57d52a76258fd5304e0da49632a637b5cd2500f500af8` |
| `source_axiom` | `Coq.Classes.Morphisms.apply__subrelation` | 41 | `8452555fa6e56302e6f7eda48393faa62b5f2f0d88ce924e324d826f02c4dd97` | `Coq.Classes.Morphisms.apply__subrelation` | 41 | `8452555fa6e56302e6f7eda48393faa62b5f2f0d88ce924e324d826f02c4dd97` |
| `module.producer_limit` | `Coq.Numbers.Cyclic.Int31.Ring31.Int31ring__eqb__correct` | 696 | `193973bb794147e9a154658a578204f39ed04458999dd693a973cac056bb5f4e` | module producer row | - | `-` |
| `fix_shape` | `Coq.Numbers.Natural.Peano.NPeano.Nat__Odd__Even__ind` | 70 | `c44a784d4c0cd99f6b4720250d012ff8a69fc2e500635f35f160e76987bf7004` | `Coq.Arith.PeanoNat.Nat__Odd__alt__Even__alt__ind` | 3374 | `3cc33c5ed4c1b027a5bc9c8594ef7f1a7ea5d9b48e65d82047b4e692afc96ca7` |
| `match_elimination` | `Coq.Reals.Cauchy.ConstructiveCauchyReals.CRealLtEpsilon` | 293 | `bb743d75eeff6d972d14fe55136a2c9612e8e8a3b1a5d9376e62d3fd1e85f7cb` | `Coq.Logic.ConstructiveEpsilon.prog__linear__search` | 1966 | `c7a7505541f08dea64fdff97323c590eb1ae4ecbe897a73d0aff8e8cf0d26bb4` |

## Axiom histogram over the 67,303 accepted rows
| axiom combination | accepted rows |
|---|---:|
| `none` | 67058 |
| `propext,Classical.choice,Quot.sound` | 134 |
| `propext,Quot.sound` | 57 |
| `Quot.sound` | 34 |
| `Classical.choice` | 18 |
| `propext` | 2 |

Per-axiom occurrence counts (a row may contain several): `Quot.sound` 225, `propext` 193, `Classical.choice` 152. Accepted rows with a nonempty axiom set: 245.

## Join and late-part controls
- Acyclic join control: the join resolver in `COQ-E2b3-join.recipe` tracks `visiting` during root resolution and exits with `declaration dependency cycle` before output if a cycle exists. The final output instead has `classification_complete=1` and 91,557/91,557 rows.
- Class3 mutation-control table: 19 rows; all rows have `con_leche_rc=1` and `lean4lean_rc=1`.
- Class4 late nested/matcher mutation-control table: 4 rows; all rows have `con_leche_rc=1` and `lean4lean_rc=1`. Its target is the late `Coq.micromega.ZMicromega.ZArithProof.casesOn` cluster and includes wrong auxiliary recursor, swapped body, changed statement, and exchanged branches.
- These are negative mutation controls: acceptance would invalidate the checker evidence; the recorded nonzero verdicts are the expected refusals.

## Residual producer roots kept separate

`module.coqine_refused` has 1,231 dependent rows and `module.producer_limit` has 35 dependent rows. They are producer/module-level blockers, not consumer translation causal roots. The machine-readable binding table is `reports/polyproof/COQ-B3-producer-roots.tsv`, sha256 `b665ece4322e1780a11702c1b63e4a0ac332e5c2eedbf8c0839a4a1df2b4e8eb`.

Ordering used for the minimal module producer root: fewest affected residual rows, then module name.

| class | minimal producer root | affected rows | producer evidence q | rc | actual refusal |
|---|---|---:|---|---:|---|
| `module.coqine_refused` | `Coq.ssr.ssrunder` | 2 | vo `e0dd8f687c619612df85c09a387ede58e5fb5db7f2e2b4e366b209015eaf5936`; log `bb9e4049a2bcbed665e4b15641e90c98467dc8cbd43dc60051fd409ca3729d85` | 1 | sealed `Under_rel` conversion/type mismatch quoted in the TSV |
| `module.producer_limit` | `Coq.Numbers.Cyclic.Int31.Cyclic31` | 35 | vo `eef318d3be98d6eff73c589c28a78a5b1499aa8559acea3a3a9d31eb407bacba`; log `57901ff45d4be6f60809b5419948b61695bd8ff375560f03eba863faa0264756` | 124 | `timeout -k 10s 180s` producer cap |

All 16 `coqine_refused` producer modules and the single `producer_limit` module remain separate producer evidence. The two rows above are the minimal independent witnesses, not a claim that the other producer roots are solved.

## Acyclic join evidence

The completed join covers both admitted and residual rows. `read_rows` partitions every one of the 91,557 source rows into `accepted` or a named residual class before root resolution; the final metric requires `admitted + named == total`. `mark_roots` assigns either a root or a dependency edge for each residual row, and the join then runs `resolve(i)` for every residual row. `resolve` tracks `visiting` and calls `fail("declaration dependency cycle ...")` before class-table emission if a residual dependency cycle exists. The final class table exists with `classification_complete=1` and exactly 91,557 data rows, so the completed join emitted only after the cycle check over that full admitted/residual partition passed. Accepted rows are conservation-checked separately: a previously admitted row regressing to a class or changing declaration/target q is a hard `CONSERVATION REFUSAL` before dependency resolution.

Auxiliary object digests: `COQ-B3-producer-roots.tsv` sha256 `b665ece4322e1780a11702c1b63e4a0ac332e5c2eedbf8c0839a4a1df2b4e8eb`; `classes.tsv` sha256 `bafb32eec2bed94f58b38fcecd5a4ba3b78d5ea1de7acfa548e97f68cb818e00`; `summary.tsv` sha256 `4776f715b545fd073d0b30afbcf7b37f66e6d8cdc4ad0fd5041e646ee8e2fe42`.
