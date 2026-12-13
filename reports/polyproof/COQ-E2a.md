# COQ-RSX-0 E2a

`closure_claim=0`

## Product annotations

CoqInE `4883327df0d8` reduces `Term _ (univ' s _)` to `Univ s` and
`Term` of `prod'` to a dependent product. These rules are in the pinned
export's `Coq.dk`. The translator checks the reduced binder annotation
against the translated domain by target conversion. The annotation's
levels are auxiliary and do not add source Type occurrences to the ledger.

```sh
roots=39,40,42,144,145,146,147,375,377,432,489,558,579,605,630
COQ_E2A_ROOTS="$roots" sh reports/polyproof/coq-e1-six.recipe "$checker_cache" "$export_archive" "$replay"
sh reports/polyproof/coq-e1-controls.recipe "$replay" product
```

Mini job `coq-e2a-product-v2-20261125-084239-46587` at `c2810999ac`
returned rc 0 for the 101-declaration root cone. Both checkers accepted
91 target declarations and 14 of the 15 source roots. Row 432 (`bitwise`)
reached its dependencies through `even` and `div2`. The 374-byte smallest
source witness `IDProp` is row 377, SHA-256
`2360c18486da22e84ece648604c58da0068753eb83f113e19f0b979d77c2ccbb`.
The control changes that witness's binder annotation from Prop to Set.

The dependent cone included 163 source declarations. Mini job
`coq-e2a-product-land-20261125-084508-56231` replayed it at
`6dcf0213f52f49e7fda153d53d078a6af2c5f693`. Both checkers returned rc 0
for 147 source declarations and the product mutation was refused. The
job log has SHA-256
`51a094a9803c7a242c7766a69b8949cf9e7a286f70debd2a6a65373eb4cfa260`.

## Structural recursion and inductives

The lowering follows Lean v4.36.0
`Lean/Elab/PreDefinition/Structural/BRecOn.lean` (`replaceRecApps` and
`mkBRecOnMotive`). Recursive calls select an induction hypothesis from
the constructor's `below` history. Matching on a recursive child carries
that child's history into the branch. Arguments that vary independently
of the inductive family's parameters become binders in the motive.
Rows 395, 399, 428, 429 and 432 exercise these rules.

For an indexed family or a family without a course-of-values recursor,
the lowering uses the kernel recursor's constructor premises, following
`Lean/Elab/PreDefinition/Structural/IndPred.lean`
(`replaceIndPredRecApp`). The current constructor supplies the indices.
Outside the uniform parameter prefix, a Coq matcher parameter becomes a
target index. Each case receives its source motive and branches at that
index. Lean's `Init/WF.lean` uses this layout for `Acc`. Rows 461, 462
and 671–692 exercise these rules.

An index built by applying a structure constructor to distinct function
arguments is abstracted using kernel projections. The motive receives the
index as an argument and recovers its fields. Lean's
`Lean/Meta/Structure.lean` (`etaStruct?`) and the kernel's structure eta
rule validate reconstructing the index from those fields. Each recursive
call checks its arguments against the indices of the recursive premise.
Rows 690 and 691 exercise this case.

## Rule ledger

`coq-e2a.recipe` requires every refusal to have a rule and source basis
row. For a dependency the ledger follows an edge to an earlier refused
row until it reaches a rule. The recipe checks the 692 source rows and
the six value and universe fixtures separately.

- `conversion.sort` compares sort levels after conversion. Lean
  `Lean/Meta/ExprDefEq.lean` compares `Sort u` and `Sort v` by universe
  equality, as does `clDefeqLevelChoice` in
  `conleche/Kernel/DefeqQuick.rsd`. The ledger records the failed
  application and the required equation between level 0 and level 1.
- `recursor.iota` selects a constructor premise of the structural
  recursor. Lean `Lean/Meta/Constructions/BRecOn.lean` builds the history
  from recursive constructor fields. `conleche/Kernel/Iota.rsd` applies the
  constructor's recursor rule. Row 421 calls its fixpoint on
  `modulo b (S a)`. This expression has no constructor-field premise in
  the generated history. The receipt concerns the structural lowering
  used here.
- `constant.admitted_prefix` requires an installed declaration for a
  constant. `conleche/Kernel/InferOnly.rsd` returns `unknownConstant`
  for an absent constant. The CoqInE export and the `Print Module`
  inventory each identify the same six input modules. The refused
  numeral-conversion rows reference signatures in `Decimal`,
  `Hexadecimal` and `Number`, which are absent from those inputs.

## Six-module acceptance

```sh
replay=out/coq-e2a-acceptance
sh reports/polyproof/coq-e2a.recipe "$checker_cache" "$export_archive" "$replay"
sha256sum -c "$replay/tools.sha256"
sha256sum -c "$replay/replay.sha256"
cmp "$replay/declaration-index.tsv" reports/polyproof/COQ-E2a-admission.tsv
cmp "$replay/level-specialized.tsv" reports/polyproof/COQ-E2a-levels.tsv
cmp "$replay/rules.tsv" reports/polyproof/COQ-E2a-rules.tsv
cmp "$replay/controls/results.tsv" reports/polyproof/COQ-E2a-controls.tsv
```

Mini job `coq-e2a-acceptance-20261125-091506-12275` ran at
`abf97199b991dd8521d1fec7359212047ef131c2`, with rc 0, wall 249 s and
peak 2484 MiB. It reused the E1 CoqInE export produced with Coq
`8.16.1+dfsg-1+b2` in Debian 12 arm64. The replay used Lean 4.36.0 and
Lean4Lean `23fd0341e823a332ce5df21a1897c8afcbf34471`. The export
manifest's ten entries passed SHA-256 verification. Both checkers
returned rc 0 over the same 635 serialized target declarations.

| Coq.Init module | Source rows | Dual-admitted | Named |
|---|---:|---:|---:|
| Logic | 212 | 208 | 4 |
| Datatypes | 166 | 166 | 0 |
| Nat | 58 | 40 | 18 |
| Peano | 53 | 53 | 0 |
| Specif | 181 | 169 | 12 |
| Wf | 22 | 22 | 0 |
| Total | 692 | 658 | 34 |

The source identities, lengths and SHA-256 digests for all 692 rows and
six fixtures match the E1 index (`cmp` on columns 1–5, rc 0). The
inventory joins 540 direct `Print Module` entries to those rows.

| Original E1 root class | Dual-admitted | Named |
|---|---:|---:|
| `product_annotation` | 15 | 0 |
| `level_or_type_unsat` | 0 | 8 |
| `fix_non_subterm` | 2 | 1 |
| `fix_shape` | 3 | 0 |
| `nested_inductive_shape` | 1 | 0 |
| `kernel_or_conversion` | 1 | 0 |
| Total | 22 | 9 |

| Rule | Rows | Smallest source file | Bytes | Declaration |
|---|---:|---|---:|---|
| `constant.admitted_prefix` | 17 | `source/402.dkcmd` | 203 | `Nat.of__uint` |
| `conversion.sort` | 16 | `source/581.dkcmd` | 4610 | `Specif.eq__sig__ind` |
| `recursor.iota` | 1 | `source/421.dkcmd` | 1202 | `Nat.gcd` |

`COQ-E2a-rules.tsv` records the failed site and terminal basis row
for every named row. The witness digests are in `COQ-E2a-admission.tsv`.
The computed closures of all 664 admitted source rows and fixtures are
empty. Counting `axiom` and `ax` records in the NDJSON likewise returns
zero.

| Artifact | SHA-256 |
|---|---|
| `export.tar` | `af26a05903f6c78dcf047b349da63416af5a4e05b9b3def81913a47e75a3af97` |
| `checker-cache.tar` | `4457b381ad9e4832b5e170bf1c4f0a6fc0016d378aed6bc4084b2841ef3b7b80` |
| `candidates.ndjson` | `0a733bf4dbda28458fe7587af053d312c94312a0f3a5772d8781450f17a1f9ea` |
| `inventory.tsv` | `48d451cb366b5d3f9b61ec75a0a545b3a513aaa30484dbaccbd76121d9ceea79` |
| `COQ-E2a-admission.tsv` | `8a51a76dfc629f334d1a0ee49c8ee3b161c453a633e098429607811fb02e29a8` |
| `COQ-E2a-levels.tsv` | `829c6d6bb130d70556b373ab10ecc81de39ec7481187058365841b306c3bc289` |
| `COQ-E2a-rules.tsv` | `45fe2a1980c80ec6b738bd76bd2a9898fad87328d87c962a75f66dffb0d49c4a` |
| `COQ-E2a-controls.tsv` | `6167eca3fb2a1c7bbda1dec5bfb0b1e0dde555a119f3786e0c57c485acf5ae2d` |
| `axioms.tsv` | `a8c479c1908ead514a731dcbfa978d5437c2e3d79b3f226dde52745a8f99f61c` |
| `computations.tsv` | `86b30b5a007b661da7efb3a52feccde5a9a0bff19496db327aa57fa20d2d5da5` |
| `tools.sha256` | `a50129d010a80c8f2003cddef370a34434d45f99f03c5fc38d0fc503331b20b7` |
| `replay.sha256` | `53e63cb1e270b48c0f035e58b973636c62a223480d843bfb70501484de4f1769` |
| Mini job log | `71b8693807326fe83747c3854fc96100c7f2c1aeaf3e4230d2bd07ebe43f30fd` |

The level ledger has 350 admitted theorem rows without a forced equation.
The four specialization entries use one-based Type occurrence indices.

| Row | Declaration | Forced equation |
|---:|---|---|
| 373 | `Coq.Init.Datatypes.CompSpecT` | `Type#2 = 1` |
| 375 | `Coq.Init.Datatypes.ID` | `Type#1 = imax (u1 + 1) u1` |
| 666 | `Coq.Init.Specif.Exc` | `Type#2 = max 1 u1` |
| 698 | `Coq.CoqE1.Values.type__control` | `Type#1 = 1` |

All nine changed-class controls were refused during lowering. The
`-` checker exit fields indicate that the translator stopped each
mutation before emission. The five `coqEval` reflexivity certificates
paired the closed terms with the constructors read from `values.txt`
and passed both checkers.

| Computation | Coq `Eval cbv` | Target reduction |
|---|---:|---:|
| plus | 7 | 7 |
| mult | 12 | 12 |
| minus | 0 | 0 |
| leb | false | false |
| list fold | 5 | 5 |

The sum of `us_lower` over the 692 source rows was 1,151,345 µs
(1,664 µs per row). The con-leche and Lean4Lean process times were 1.02 s
and 5.22 s, respectively (9,827 µs combined per serialized target
declaration). The con-leche single-worker check phase took 0.033 s over
645 records. The Lean4Lean process accounted for 84% of checker
process wall time.

The report predicate is
`proto/check report <worktree> reports/polyproof/COQ-E2a.md base=origin/main repo=<worktree>`.

READY-MAIN abf97199b991dd8521d1fec7359212047ef131c2
