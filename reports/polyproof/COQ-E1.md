# COQ-RSX-0 E1

`closure_claim=0`

## Producer

The producer ran `sh reports/polyproof/coq-e1-export.recipe "$coqine_archive"`
with CoqInE `4883327df0d8bd43a3a5b2752f0752be3c650a00` in Debian 12
arm64 and Coq `8.16.1+dfsg-1+b2`. The run returned rc 0 in 45 s with a
4 GiB container budget. Its log SHA-256 is
`3b7f547d8bb1a72c08fde5a0bd2daf1f7540388d96b521698b64656f224484d8`.

| Input | SHA-256 |
|---|---|
| CoqInE source archive | `e804ea12f2b52eec42e689723e29186c01e584a706d46fe877f91c1633a67bc4` |
| Export recipe | `1c3822288df199203311914a91dad41b7b16664ad8fdd0636ab4ee64026f0949` |
| `proofs/polyproof/CoqE1/Export.v` | `caea0c462021d2e4fb50d151428106014c14edc1fd0c0de075f12354e83a6ef6` |
| `proofs/polyproof/CoqE1/Values.v` | `142fd0f39f3e5b62da21c33347a38b432a67c501f44197685aa23bb5551afd24` |
| `export.tar` | `af26a05903f6c78dcf047b349da63416af5a4e05b9b3def81913a47e75a3af97` |
| `export.sha256` | `d4b0f52351c67b719940d2970a71cbc7facc2b09ca85c1b8c08b45aa97202dae` |
| `inventory.txt` | `27f8ae134fa5d4e4467574aed053e82c4e0c7e21dc3186f0d563fec868784ece` |
| `values.txt` | `daed7047c24d7bf1d59a221d5250a252a3773187a22fecc7b4de5fdad46a8c45` |

`sha256sum -c export.sha256` returned rc 0 on 10 entries. The manifest
pins all eight Dedukti files, the Coq `Print Module` inventory and the Coq
`Eval cbv` output. The export archive lives under
`out/polyproof/coq-e1-export/export.tar`.

## Replay

```sh
sh reports/polyproof/coq-e1-checker.recipe "$lean4lean_archive" "$batteries_archive" "$checker_build"
replay=out/polyproof/coq-e1/six
sh reports/polyproof/coq-e1-six.recipe "$checker_build/checker-cache.tar" "$export_archive" "$replay"
sh reports/polyproof/coq-e1-controls.recipe "$replay"
```

The replay uses Lean 4.36.0, Lean4Lean
`23fd0341e823a332ce5df21a1897c8afcbf34471` and batteries
`b4b25a3886a16daacaf6615c2eea7170a6e8f458`. The checker cache q is
`4457b381ad9e4832b5e170bf1c4f0a6fc0016d378aed6bc4084b2841ef3b7b80`.
`coq-e1-six.recipe` verifies the archive and uses the batch ByteReader.
`Decode.lean` decodes the CIC syntax and recovers inductive groups from
matcher signatures, constructor rules and guards. `Lower.lean` uses
`casesOn` for matches and `brecOn` for single structural fixpoints. Lean's
expression checker solves level constraints before `Driver.lean` emits the
target declarations as NDJSON. Both checkers check that same stream.

## Admission

`coq-e1-six.recipe` joins 540 direct `Print Module` entries to the
export declaration ledger. The ledger includes constructor and matcher
entries from the encoding. `COQ-E1-admission.tsv` gives the source module,
name, byte length, SHA-256 and outcome for each source declaration. Its
SHA-256 is `ccf54b7d0ad90c73962b51fa0349ff64f07567b21398c3731ad8b7e5c48a4e0e`.
The final six ledger rows are separate `CoqE1.Values` controls.

| Coq.Init module | Direct inventory | Export declarations | Accepted by both | Named |
|---|---:|---:|---:|---:|
| Logic | 170 | 212 | 200 | 12 |
| Datatypes | 98 | 166 | 162 | 4 |
| Nat | 58 | 58 | 28 | 30 |
| Peano | 36 | 53 | 43 | 10 |
| Specif | 159 | 181 | 141 | 40 |
| Wf | 19 | 22 | 0 | 22 |
| Total | 540 | 692 | 574 | 118 |

Both recipes returned rc 0 on mini run
`coq-e1-six-v4-20261125-080314-61120`, with 89 s gate wall time and
2315 MiB peak RSS. The run log SHA-256 is
`6c80d97faab11922550acfbb4929d993934ef74ad624120e52bfe576c903a047`.
Both checkers accepted 552 target kernel declarations in the common
stream. Con-leche reported 562 check records. Kernel declaration counts
refer to the serialized target stream and the module table counts source
declarations.

| Replay file | SHA-256 |
|---|---|
| `candidates.ndjson` | `f1c4724e62937e7539710c2a113242d57227b70b093930266dafee63bbc9189f` |
| `inventory.tsv` | `48d451cb366b5d3f9b61ec75a0a545b3a513aaa30484dbaccbd76121d9ceea79` |
| `declarations.sha256` | `2244971c4ac0594060e87c88ecb2a08cd77acdaa04cf7c967b72b0391186cf62` |
| `axioms.tsv` | `1056395e46f332671f1ede93393cd7ba479fd15b38e9f1db9552a12d642750c9` |
| `classes.tsv` | `7fc5fe1037e563b66f3480f0961453968f5fb93d9b416525440cbc4b598a4f92` |
| `controls/results.tsv` | `0d250b442c1b3d101b694fb5adaaffadd2332ba686cbb7d47796dbf6f1cec4b9` |
| `computations.tsv` | `86b30b5a007b661da7efb3a52feccde5a9a0bff19496db327aa57fa20d2d5da5` |

`sha256sum -c "$replay/declarations.sha256"` returned rc 0 for all 698
source files. The row tables can be reproduced with
`cmp "$replay/declaration-index.tsv" reports/polyproof/COQ-E1-admission.tsv`
and `cmp "$replay/level-specialized.tsv" reports/polyproof/COQ-E1-levels.tsv`.
The 580 source candidates have empty axiom closures in `axioms.tsv`.
An independent scan of `candidates.ndjson` found zero axiom records,
including in the dependencies of the five computation certificates.

## Smallest class witnesses

`coq-e1.recipe` selects the smallest exact source declaration by byte
length and uses the export row to break ties. Each witness is emitted as
`source/<row>.dkcmd` under the replay directory. The corresponding row of
`COQ-E1-admission.tsv` pins its SHA-256.

| Class | Count | Row | Bytes | Declaration |
|---|---:|---:|---:|---|
| `dependency` | 87 | 378 | 98 | `Coq__Init__Datatypes.idProp` |
| `fix_non_subterm` | 3 | 395 | 1092 | `Coq__Init__Nat.even` |
| `fix_shape` | 3 | 399 | 1557 | `Coq__Init__Nat.tail__addmul` |
| `kernel_or_conversion` | 1 | 672 | 402 | `Coq__Init__Wf.Acc__intro` |
| `level_or_type_unsat` | 8 | 172 | 10254 | `Coq__Init__Logic.eq__ex__ind` |
| `nested_inductive_shape` | 1 | 671 | 246 | `Coq__Init__Wf.Acc` |
| `product_annotation` | 15 | 377 | 374 | `Coq__Init__Datatypes.IDProp` |

## Universe specializations

`COQ-E1-levels.tsv` has SHA-256
`990b4485ff63812e402b5862b3d217caf397310fbd3380ba194c7b63bc201d2e`.
It lists all 321 admitted theorem rows with no forced equation. Two data
definitions in the six modules have forced equations, and the positive
universe control has one. Occurrence indices start at one.

| Declaration | Forced equation |
|---|---|
| `Coq.Init.Datatypes.CompSpecT` | `Type#2 = 1` |
| `Coq.Init.Specif.Exc` | `Type#2 = max 1 u1` |
| `Coq.CoqE1.Values.type__control` | `Type#1 = 1` |

## Controls

| Mutation | Location | Refusal |
|---|---|---|
| Swapped proof | `proj2` body replaced by `proj1` body | Both checkers rc 1, `declTypeMismatch` |
| Changed statement | `proj2` type replaced by `proj1` type | Both checkers rc 1, `declTypeMismatch` |
| Type changed to Prop | `type__control` | `level_or_type_unsat` |
| Recursive call on the original argument | `Nat.add` | `fix_non_subterm` |
| Exchanged zero and successor branches | `Nat.pred` | `level_or_type_unsat` |

For each of the five closed terms the translator reads the expected
constructor value from `values.txt` and uses reflexivity as a certificate
of definitional equality. Both kernels checked the certificates on the
same candidate stream. The values are the Coq `Eval cbv` results from
the export run.

| Closed computation | Coq value | Target reduction |
|---|---:|---:|
| plus | 7 | 7 |
| mult | 12 | 12 |
| minus | 0 | 0 |
| leb | false | false |
| list fold | 5 | 5 |

In the recorded run the six modules took 1,114,415 µs to lower over
692 declarations. Checker process times were 1.67 s for con-leche and
4.26 s for Lean4Lean, or 10,742 µs combined per accepted target
declaration. Con-leche reported 0.026 s for its single-worker check phase.

The report predicate is
`proto/check report <worktree> reports/polyproof/COQ-E1.md base=origin/main repo=<worktree>`.

READY-MAIN c05043e64ed609b268fa60ea3ff2beb6866fd52a
