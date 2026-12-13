# HOL Light source, graph and delivered proofs

The source is the 128-part HOL Light export recorded by the graph-store incumbent at `22506a7bc752d360df8137eced2b0e4b52071a93`. The 2,897 theorem names, indexed proof records and archived verdicts identify the corpus.

| Input | SHA-256 |
| --- | --- |
| 128-part two-checker ledger | `7e5d25686e1cd35d7168e1c723d3ba906b14a691eebb0189ef9deeeeb77c040c` |
| 774,657,175-byte joined record ledger | `2c881ed98357fe5cee8829bb47811b8de92ac7676f92257ebd6d9cda90d65c4d` |
| Named theorems | `8fb870880ac34d71431f77d52c166ccbbc7fa479d15eb5e3e202f7d550f0385b` |
| HOL proof stream | `991047c27d1ff0ee71dfa05f5460f0399ea2be61f26f1274f2d4c4c0d39521da` |
| Record offsets | `a39b7c41b370c9d3c15cbb4db8f8c1dba1f54e4c32f70a05915801a523b92be2` |
| Last-use table | `63f067f029987d98e2f94c9326c6db17796f5d828c0ff89b6692f64a3a9e405c` |
| Original `hol2dk` | `57d86b26e3fa3495a62d12a9ec0716560c9d551e755f3fdbde5c9c3c2c501dc2` |
| Original graph-store executable | `deac0a6cad556b550f23870a329374d0149c4cb1991c8ea6ade4082663f5593f` |

## Source and store

`HOLProofIndex.ml` decodes all 8,449,914 OCaml Marshal records using the original HOL datatype and premise selector. It checks the byte offset, theorem number, last-use flag and earlier target of every reference. The run found 7,719,765 used records and 9,344,671 references before translation. Its 62,728,434-byte HDP2 stream has SHA-256 `4e02161911f10813d9297e4da4655acea90b5d9a5ddd8e2645a4249b20cc3d55`. Decoding took 23.47 s with 704,741,376 bytes maximum resident memory.

`HOLPartReplay.go` checks the archived con-leche and Lean4Lean acceptances, regenerates the three Dedukti files for each part, compares their SHA-256 digests to the ledger and calls the original shard extractor. `HOLShardCheck.go` independently decodes the GSH1 bytes. For every emitted theorem it compares source and printed proof references, including the reversed arguments of deduction antisymmetry, seed references and inlined empty instantiations. It checks the head against the joined verdict, the ordered premises against the original statement addresses, and every edge and unit address against its contents. The incumbent supplies the elaborated statement and witness encodings. The 128-part verdicts are historical checker runs.

The reader also reconstructs the membership, interface and name maps for each part, the selection, by-head and state roots, the policy, and the view key. It computes least models from the seeds by full rule scans. The point-insertion prediction uses the first part's registered premises and a new revision of part 128. A separate fresh closure withdraws `axiom_6`. The store comparison reads the seven fields of each persisted view and checks the row counts after the three edits.

GSH1 bytes 8 through 23 contain measured durations. The repeatable shard digest covers the first eight bytes and all bytes from offset 24 to EOF. Original part 3 and two fresh extractions agreed at 7,654,194 bytes with normalized SHA-256 `a5bdc3589809718e2d317faaf9ed7413c83bb8c8d8dc2abe1d2a7f4704443364`.

Seven corrupted copies of part 1 were refused. They changed an ordered premise pair and rehashed its edge, a head, a witness, the seed set, a membership root and its enclosing revision, the shard extent, or an actual Dedukti proof dependency. The unit test also withdraws the only support for a cycle whose alternative rule occurs later in source order.

`INCUMBENT` names the original checkout and `HOL` the corpus directory containing `exporter`, `index`, `signature` and `partition-plan`. Build the cone executables as in `LEAN-CONE.md` and use an empty output directory. The OCaml producer was built with OCaml 5.4.1.

```sh
card=$(git rev-parse --show-toplevel)/reports/mstnf-layers/step4
bin=$(git rev-parse --show-toplevel)/lean/mstnf-dk/.lake/build/bin
batch="$INCUMBENT/reports/polyproof/batch/out/whole128"
store="$INCUMBENT/reports/dk-use/bin/whole-graph-store"
run=$(mktemp -d)
mkdir "$run/ocaml" "$run/parts" "$run/shards"
for mod in lib fusion xprelude xlib xproof; do cp "$HOL/exporter/$mod.ml" "$run/ocaml/"; done
cp "$card/HOLProofIndex.ml" "$run/ocaml/"
(cd "$run/ocaml" && ocamlopt -I +unix -I +str unix.cmxa str.cmxa lib.ml fusion.ml xprelude.ml xlib.ml xproof.ml HOLProofIndex.ml -o index)
"$run/ocaml/index" "$HOL/index/dedukti_hol_full" "$run/source.bin"
go build -o "$run/replay" "$card/HOLPartReplay.go"
go build -o "$run/check" "$card/HOLShardCheck.go"
names="$HOL/part-001-probe/names.tsv"
catalogue="$HOL/indexed-theorem-dev/typedef/merged-catalogue.87bdd7eb9e.GoMRUizM/catalogue.dk"
for p in $(seq 1 128); do
  "$run/replay" "$p" "$HOL" "$batch" "$store" "$run/parts" || exit 1
  tag=$(printf '%03d' "$p")
  ln -s "$run/parts/$tag/part$tag.gshard" "$run/shards/part$tag.gshard"
done
"$run/check" "$run/source.bin" "$names" "$batch" "$run/parts" > "$run/checked.tsv"
"$store" ingest-all "$run/shards" "$run/whole.db" > "$run/store.log"
"$run/check" -compare-store "$run/whole.db" "$run/checked.tsv" "$run/store.log"
(cd "$card" && HOL_CONE_LEANEXPORT="$bin/dk_cone_leanexport" HOL_CHECKER="$run/check" HOL_INDEX="$run/source.bin" HOL_NAMES="$names" HOL_BATCH="$batch" HOL_PARTS="$run/parts" HOL_TYPE_CATALOGUE="$catalogue" go test HOLShardCheck.go HOLShardCheck_test.go -v)
```

Across all 128 parts, the independent reader checked 7,719,765 occurrences, 1,188,117 distinct edges, 8,192,648 ordered premises and all 2,897 theorem names. It compared 8,192,382 original and 8,192,344 printed references. The emitter changed the premise sequence in 81,480 records. The digest of the 128 normalized shard digests in numeric order is `afc19bc6ebe6c5002a46041c6d219e945a2fb6f23eaeca69e35bcbbf9ba306f1`. The independent replay took 17.51 s and used 2,158,166,016 bytes peak resident memory on an Apple M3 Max.

With 304 seeds, the least model contains 1,041,928 facts. Withdrawing `axiom_6` leaves 854,518 and removes 187,410. The independent base selection, by-head and state roots are `b2f8b10d3e4cb5e0d3d0beab9d4d75f3a66af08c2d5ceadc3229ac1106eeb3a6`, `fdd36affdb376605d8cd4ae8d7b17a329961a6569701f523109fb82b66e29a11` and `924b7ac728f5983784573892bd0ba7e54fec8e6c827c07ad3f6d4e81a3907393`. Withdrawing the seed gives state `7dfc0a5c5812c1f12c7035f0814d73f8a29eaec0393a1ecfc1ea0e947c6ff4c7`. Inserting the registered point gives state `0eaa7a978e73479eada3787200491b8c7ae670b73bb0d1221586f210252da1bb`.

## Sample of 1,000 named theorems

Draw 1,000 distinct theorem IDs from the ascending named IDs using `random.Random(1).sample`. The tab-separated ID and name file has SHA-256 `53c94544da1b8e26daca1ed5baa0ed284cf805241f3d0fb55f6a8da71e804347`. Each request receives a fresh full proof-record walk and a walk that stops at the previously accumulated inventory. The new-ID counts and membership agreed for all 1,000 roots in both source representations.

| Source proof references | Total fresh visits | Union | SHA-256 of ascending IDs |
| --- | ---: | ---: | --- |
| Original HOL records | 108,165,816 | 3,451,970 | `f9d81760de1ce0c5eabc4a3d092048bea09dfae950292e1055d981078fc3148b` |
| Printed Dedukti references | 106,422,657 | 3,446,614 | `f522bdc6a4939dcf61c83ba63526c5b213d99691920ced1d4ec2fdaff9314736` |

The median printed proof reaches 41,982 records, p90 reaches 290,449 and the largest reaches 541,100. The two walks took 5.16 s together and 550,666,240 bytes maximum resident memory. Source-record counts describe dependencies between proofs. Typed use and check counts require the declarations, types and definitions reachable by a kernel.

```sh
python3 - "$names" "$run/named.tsv" <<'PY'
import pathlib, random, sys
rows = dict((int(i), n) for i, n in (row.split("\t") for row in pathlib.Path(sys.argv[1]).read_text().splitlines()))
with open(sys.argv[2], "w") as out:
    for i in random.Random(1).sample(sorted(rows), 1000):
        print(i, rows[i], sep="\t", file=out)
PY
"$run/check" -proof-walk "$run/named.tsv" "$run/source.bin" "$names" "$run/walk"
```

## Kernel objects for part 1

The sample contains 69 named theorems in part 1. Original `dkbatch` lowered their complete selected sources in one export with 17,921 selected declarations and zero premise cuts. It shape-checked 13,997 proof records. Verified con-leche accepted 18,082 declarations in the resulting 17,453,933-byte Lean 4.14 export. Reading the export through stock Lean 4.36's `LeanExport.parseStream` yielded 18,117 constants, including constructors and recursors, and 206,398 labelled edges.

`HOLKernelEdges436.lean` uses the incumbent cc incidence convention. The original `cone` function of `cc-cone.py` traversed the resulting SQLite rows for each root. Its use union was 216 declarations and its check union was 18,040. On that union `ConeExportEdges.sql` compared all 206,049 labelled edges to the independently encoded RSXB2 manifest with zero missing or extra edges. The exported use and check scopes identify 18,040 and 32,063 distinct typed objects, respectively.

The exporter addresses Lean transport indices by their numeric IDs. Part 1 begins with name indices 12 and 310 and expression index 3. Local numbering is discarded when constructing the canonical objects. A large proof also exposed a stack overflow in the priority-ordered traversal. The traversal now tail-calls both unit emission and user release. The same checked order and wire receipts apply.

All four delivery histories passed byte comparison against the independently walked and ordered replies, including the DKC1 header of each response.

| Mode | Starting inventory per request | Requests | Frames | Bytes | SHA-256 |
| --- | --- | ---: | ---: | ---: | --- |
| Use | Empty | 69 | 1,845 | 859,803 | `74357e498d4e2e416b5471ffeed07e2b6e6425780852ff5c3652edc491bcd248` |
| Use | All previous deliveries | 69 | 216 | 117,971 | `425910770dda07ec6ddea66dcff3c8d0f8c58926cbda2327a6995cb2f25a1840` |
| Check | Empty | 69 | 254,988 | 148,655,877 | `9bba62118926a436630aafbf5425f99d6d2c69b989f1fb2c89e540a12f027585` |
| Check | All previous deliveries | 69 | 32,063 | 21,105,657 | `9f98a4be805626343087bedcc53a3dc9ffb2c2e589f0cdb267f79c2add92bb3a` |

Each empty-inventory reply was sliced at its recorded byte count, compared again to the independent segment and converted to a fresh kernel input. Both stock Lean 4.36 and Lean4Lean accepted 69/69 use and 69/69 check inputs. Verified con-leche accepted all 69 complete proofs and declined each statement-only input at its user axiom with exit 2. The use and check result tables have SHA-256 `c20a684b813eb01e4901cfed7517fa5366c02649cedb45422ac11b07ca2530b3` and `aba739fdacf68396f6c44d58ca12e7a98589efb07315b2d8a49356f3865cd9b5`.

In the omission control, remove the edge from the proof of `Polyproof.HolPointed.dk_lem99` to `Polyproof.HolPointed.dkEsc_63_33_95_100_101_102` and pin the new manifest. The wire checker accepted its 30 frames and 12,924 bytes. The stock kernel and Lean4Lean both reported the missing constant at the original theorem. Verified con-leche reported an unknown constant in that theorem's value. All three exited 1. The damaged delivery has SHA-256 `f3b86115dc2f766b4aae23e628ade6f5582c4d0714d015dadb06b4ead921af8e`.

## Reproduce the part 1 kernel inputs

Use the same card, corpus, batch and run directory as above. `THEORY` is the incumbent vendor's `theory_hol.dk`. `CONTRACTS` contains the original graph-store research scripts. Build the cone executables and C++ oracle as in `LEAN-CONE.md`. Stock Lean 4.36 supplies `LeanExport.Parse`.

```sh
trial="$run/named-p1"
mkdir "$trial"
awk -F '\t' '$1 <= 66013 {print $1}' "$run/named.tsv" > "$trial/roots"
sig="$HOL/signature/dedukti_hol_full"
part="$run/parts/001/dedukti_hol_full_part_1"
"$INCUMBENT/reports/polyproof/batch/bin/dkbatch" "$trial/source.ndjson" \
  --theory "$THEORY" --prefix "$INCUMBENT/reports/polyproof/batch/prefix-ordered.ndjson" \
  --roots "$trial/roots" --part-id 1 --verdicts "$trial/verdicts.tsv" --refusals "$trial/refusals.tsv" \
  --sig-dk "${sig}_types.dk" --sig-dk "${sig}_terms.dk" --sig-dk "${sig}_axioms.dk" \
  "${sig}_types.dk" "${sig}_terms.dk" "${sig}_axioms.dk" "$HOL/indexed-theorem-dev/definitions.dk" \
  "$HOL/indexed-theorem-dev/typedef/merged-catalogue.87bdd7eb9e.GoMRUizM/catalogue.dk" \
  "${part}_type_abbrevs.dk" "${part}_term_abbrevs.dk" "${part}.dk"
"$INCUMBENT/reports/rcic-diff/bin/con-leche" --verified --jobs=1 "$trial/source.ndjson"
lean +leanprover/lean4:v4.36.0 --run "$card/HOLKernelEdges436.lean" "$trial/source.ndjson" "$trial"
python3 - "$trial" "$CONTRACTS/research/graph-store-20261125/cc-cone.py" <<'PY'
import ast, pathlib, sqlite3, struct, sys
run, cc = map(pathlib.Path, sys.argv[1:])
db = sqlite3.connect(run / "g.db")
db.executescript("create table node(id integer primary key,name text unique,kind text,internal int); create table e(s int,t int,k int,primary key(s,k,t)) without rowid;")
for table in ("node", "e"):
    file, cols = ("nodes", 4) if table == "node" else ("edges", 3)
    with (run / (file + ".tsv")).open() as f:
        db.executemany("insert into "+table+" values ("+",".join("?" * cols)+")",(line.rstrip("\n").split("\t") for line in f))
db.commit()
tree = ast.parse(cc.read_text())
fn, = [x for x in tree.body if isinstance(x,ast.FunctionDef) and x.name == "cone"]
scope = {"db":db}
exec(compile(ast.Module([fn],[]),str(cc),"exec"),scope)
roots = []
with (run/"roots.tsv").open("w") as f:
    for raw in (run/"roots").read_text().splitlines():
        name = "Polyproof.HolPointed.dk_lem"+raw
        n, = db.execute("select id from node where name=? and kind='thm'",(name,)).fetchone()
        roots.append(n)
        print(n,name,sep="\t",file=f)
union=set()
for mode in ("use","check"):
    have=set()
    with (run/("oracle-"+mode+".bin")).open("wb") as f, (run/("counts-"+mode+".tsv")).open("w") as t:
        for root in roots:
            ids=sorted(scope["cone"](root,mode=="check"))
            f.write(struct.pack("<II",root,len(ids)))
            f.write(struct.pack("<"+"I"*len(ids),*ids))
            missing=len(set(ids)-have)
            have.update(ids)
            print(root,len(ids),missing,len(have),sep="\t",file=t)
    print(mode,len(roots),len(have),flush=True)
    union.update(have)
with (run/"demanded-ids.txt").open("w") as f:
    for n in sorted(union): print(n,file=f)
PY
cd "$trial"
"$bin/dk_cone_leanexport" source.ndjson nodes.tsv demanded-ids.txt payloads
sqlite3 -readonly -bail g.db <<SQL
CREATE TEMP TABLE source(line TEXT);
.mode ascii
.separator "\t" "\n"
.import payloads/objects.ndjson source
.mode tabs
.read "$card/ConeExportEdges.sql"
SQL
sha=$(shasum -a 256 source.ndjson | cut -d ' ' -f 1)
for mode in use check; do
  "$bin/dk_cone_corpus" "$mode" "$sha" payloads/objects.ndjson roots.tsv "$mode" || exit 1
  for inv in empty prior; do
    "$run/cone-oracle" "$mode" "$inv" g.db payloads/objects.ndjson "oracle-$mode.bin" payloads/objects "$mode/reference-$inv.dkc" || exit 1
    "$bin/dk_cone_batch" "$inv" "$mode" payloads/objects "$mode/served-$inv.dkc" "$mode/served-$inv.tsv" || exit 1
    cmp "$mode/reference-$inv.dkc" "$mode/served-$inv.dkc" || exit 1
  done
done
```

For the individual decoders, split `served-empty.dkc` at the lengths in column four of `served-empty.tsv`, skipping its header. For each segment run `dk_cone_kernel_export MODE SEGMENT GROUPED.ndjson` and the three kernel commands in `LEAN-CONE.md`. The omitted-edge case uses goal `01221eb32b1416861681d356d786995a4b267ebc308e21afe7b018ae957b549f3e`, proof `032f6fffcb3bd3046b4403f6dcb2e9e2fb0e20c7cfede5316cd3bbc0f75568cb87`, and helper `02539497d71b608a5fa905c1a58e622e3d9acef5fca068159731cf293a515251d3` with the same `ConeKernelCase.lean` command.

## Proofs across partitions

Three named roots exercise a joint export across 36 source partitions. They are `LAST` (1,148,018), `FINITE_INTERSECTION_OF_IDEMPOT` (4,806,026) and `LET_TRANS` (95,280), in request order. Their printed proof dependencies reach 90,282 source records. HOL type definitions can refer to earlier nonemptiness proofs independently of those printed dependencies. The selector also supplies the earlier proofs reachable from the pinned type catalogue and the local abbreviations they use. This adds 226,974 candidate proof records before the translator selects the reachable declarations. The 36 input files contain 109,786,827 bytes and their ordered digest is `4dbd7d9519dc46626f9cf73c9e2b992bcb183785400cfc25b95341e53093d93a`.

The translator emitted 121,493 selected declarations, checked 90,543 shapes and produced zero cuts, refusals or skips. The receipt comparison checked all 90,480 emitted theorem IDs and all three requested roots against the pinned original ledger, including their statement addresses and selections. The resulting 140,824,081-byte kernel export has SHA-256 `b5b3c7c03598aac5d15db28b4e9e9c2e9f54fec28a97e73feebd4f7b48280c14`. Stock Lean 4.36 and Lean4Lean each accepted 121,652 declarations. Verified con-leche accepted 121,654 under its declaration grouping. All three exited 0.

The independent kernel reader recovered 121,689 nodes and 1,603,600 arcs. Its ordered walks reached the following declaration counts. The address-level comparison checked the union of the three proof cones against 1,603,293 direct arcs, with zero missing or extra objects or arcs.

| Root | Use | Check | Check objects new to this request |
| --- | ---: | ---: | ---: |
| LAST | 121 | 52,454 | 52,454 |
| FINITE_INTERSECTION_OF_IDEMPOT | 45 | 73,772 | 68,426 |
| LET_TRANS | 83 | 13,734 | 742 |

The original inventory oracle and the serving process produced identical concatenated payloads in each of the four runs. Each comparison covers the three ordered root replies, including inventory advancement between roots.

| Mode | Inventory | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| use | empty | 149,201 | `153618204732695d88c3eb18e1d33fd2758f4d7289fee87ee5542a10e4a4ce4b` |
| use | advancing | 95,300 | `68ca1751e8abb42fbe70854ed34843e514253e0585563239cad4e23ac618a753` |
| check | empty | 191,530,605 | `85fbab39ef59424def250da73a82bea2404ec86dca1a851b805faae86d16462d` |
| check | advancing | 172,096,782 | `cfc31f0a7673ca807786586e0f58b0c336becfd6c3fd0f876297c36305f1955a` |

The use union contains 135 declarations and the check union contains 121,622. To reproduce, use the inputs and toolchain from the preceding sections. `DKBATCH` is the native batch translator built from this revision. It retains minimum-index topological order. On these three roots, its kernel export, verdict table and refusal file matched the incumbent byte for byte. Both the original hash-set traversal and an intermediate array traversal exhausted the native stack on the 1,000-root selection. The latter crash included the range iterator and the Lean application continuation. The final translator runs the pure graph construction and rank loops in `Id`, then checks the cycle condition in `Except`. `HOLTopoStress.lean` checks all four million positions of a chain with repeated input edges, sparse selections, tied eligible nodes, the empty selection and the cycle refusal. Run it with Lean 4.14 and the translator's compiled modules on `LEAN_PATH`.

```sh
trial="$run/cross"
mkdir "$trial"
for name in LAST FINITE_INTERSECTION_OF_IDEMPOT LET_TRANS; do
  awk -F '\t' -v name="$name" '$2 == name' "$names"
done > "$trial/named.tsv"
cut -f1 "$trial/named.tsv" > "$trial/roots"
"$run/check" -proof-walk "$trial/named.tsv" "$run/source.bin" "$names" "$trial/walk"
"$run/check" -proof-files "$trial/walk/printed-ids.txt" "$run/source.bin" "$catalogue" \
  "$batch" "$run/parts" "$trial/files"
sig="$HOL/signature/dedukti_hol_full"
"$DKBATCH" "$trial/source.ndjson" --theory "$THEORY" \
  --prefix "$INCUMBENT/reports/polyproof/batch/prefix-ordered.ndjson" --roots "$trial/roots" \
  --verdicts "$trial/verdicts.tsv" --refusals "$trial/refusals.tsv" \
  --sig-dk "${sig}_types.dk" --sig-dk "${sig}_terms.dk" --sig-dk "${sig}_axioms.dk" \
  "${sig}_types.dk" "${sig}_terms.dk" "${sig}_axioms.dk" \
  "$HOL/indexed-theorem-dev/definitions.dk" "$catalogue" "$trial"/files/part*.dk
"$run/check" -compare-proofs "$trial/verdicts.tsv" "$trial/roots" "$batch/join-all-128.tsv"
```

The corpus-backed selector controls accept proof ID zero and refuse an altered statement address, a missing requested root, a cut, an out-of-order selection and a missing dependency. A failed selection removes its staged files before reporting the error.

## Joint export for the 1,000 sampled roots

The same typed translation completed on the full selection from the 128-part library. It emitted all 3,979,859 selected declarations, checked 3,452,194 proof shapes and reported zero cuts, refusals or skips. Wall time was 4,483.77 s and maximum resident memory was 32,594,755,584 bytes. The independent `-compare-proofs` pass checked all 3,451,970 selected theorem receipts against the original ledger and found every requested root. The translator also selects witnesses used by type definitions.

The uncompressed kernel input is 3,528,043,314 bytes with SHA-256 `efa5916596e946fdb2b918035aed490ee748e03a7b902e812140fa9b95299c75`. The archived Zstandard stream has SHA-256 `3928e23f3f0f9611a35cf8ee99c3644b55f9ae8bc72042820acc4ec4afc94337`. The selected verdict table has SHA-256 `fc565be2ad8301ce28d2ba564c6fd577278eed1557b44f90fcbd64ee577589ce`. Verified con-leche accepted 3,980,020 declarations from those bytes, including the export prefix. It exited 0 after 546.49 s and used 4,586,110,976 bytes of maximum resident memory. The invocation used `--verified --jobs=1`. Stock Lean 4.36 accepted 3,980,018 declarations on the same stream, exiting 0 after 1,290.72 s with 5,412,782,080 bytes maximum resident memory. Lean4Lean accepted 3,980,018 declarations in the same stream and exited 0 after 824.80 s with 5,412,913,152 bytes maximum resident memory. The readers count the export prefix according to their respective declaration grouping.

### Independent walks of the kernel declarations

`HOLKernelWalk.cpp` reads the dense node list and labelled arcs emitted by the stock kernel extractor. Its requests are the ordered HOL theorem IDs from the translator. For every request it follows type, definition and family dependencies in use mode, adds proof dependencies in check mode and writes sorted declaration IDs. It also records the increment over the prior inventory. The file layout matches the original SQLite walker used in the earlier sections.

| Calibration input | Roots | Nodes | Arcs | Use occurrences / union | Check occurrences / union |
| --- | ---: | ---: | ---: | ---: | ---: |
| Named roots from part 1 | 69 | 18,117 | 206,398 | 1,845 / 216 | 145,112 / 18,040 |
| Named roots across 36 parts | 3 | 121,689 | 1,603,600 | 249 / 135 | 139,960 / 121,622 |

For each input, both binary oracle files, both count tables, the ordered root list and the demanded-ID list matched the SQLite reference byte for byte. A separate fixture checked request order, proof ID zero, an isolated root, a cycle and a proof-only edge. Eight malformed inputs were rejected before creating an output directory. They include missing and repeated requests, node gaps, an ineligible root, an absent target, out-of-order sources, a type edge following a proof edge and a truncated row.

For all 1,000 sampled HOL roots, the stock kernel extractor enumerated 3,980,055 nodes and 57,800,653 labelled arcs in 903.19 s. The node TSV has SHA-256 `f8037c8d7ee3f95aa7f37bac007bd626716918bd08ac78b585ec1f0a15f1b826` and the edge TSV has SHA-256 `e6aa0b88e3c3874f7e418d3f30de6552183fc86b072d543248d03e26beaaba31`. The walk of these two files took 32.98 s and 566,886,400 bytes of maximum resident memory.

| Mode | Root requests | Total declaration visits | Distinct declarations | SHA-256 of per-root membership bytes |
| --- | ---: | ---: | ---: | --- |
| Use | 1,000 | 94,931 | 2,467 | `8bc6b548619ed4460ec597bdfe610ce7436ca7843bc8bd515c0bd9e7b3712a5d` |
| Check | 1,000 | 135,119,609 | 3,979,992 | `a80a974fc26257e4970d0190a8b2c5d9ed279acd1618c371c6410bca28f2ac11` |

Each binary row carries the root ID, member count and ascending member IDs as little-endian uint32s. The corresponding count tables also identify newly acquired declarations. Their SHA-256 digests are `dbe1c84dc74af604e0df888bcea6d9f392e3ebf90e1cad5840d109b9bfd780b5` (use) and `8dde69a839d370b63ef195f2587af6dda9ddad605c5bd34004648823bf83d297` (check). These counts cover kernel declaration membership. On the complete incidence database the original `cc-cone.py` SQLite traversal reproduced every sorted member ID, per-root increment and cumulative count for all 1,000 roots in each mode. This independent run took 1,348.55 s and peaked at 401,604,608 resident bytes.

```sh
c++ -std=c++17 -O3 -Wall -Wextra -Werror "$card/HOLKernelWalk.cpp" -o "$run/kernel-walk"
"$run/kernel-walk" "$trial/nodes.tsv" "$trial/edges.tsv" "$trial/roots" "$run/walk"
for file in roots.tsv counts-use.tsv counts-check.tsv oracle-use.bin oracle-check.bin demanded-ids.txt; do
  cmp "$trial/$file" "$run/walk/$file" || exit 1
done
```

### Ordered statement deliveries for all 1,000 roots

The use selection contains 2,467 declarations in 2,446 kernel checking units. The encoder read the complete kernel input and produced canonical RSXB2 objects for this selection. With `@use_only=1`, the edge comparator matched all 17,755 direct public dependencies against the independent graph. It reported zero unknown names, unresolved targets, missing edges or extra edges. The use manifest has SHA-256 `cb9b5e02f1eeb446ae2059aefdf9acea68ce80b00ecb836d707a364bc53b1d32`.

| Per-request inventory | Requests | Frames | DKC1 bytes | SHA-256 |
| --- | ---: | ---: | ---: | --- |
| Empty | 1,000 | 94,931 | 58,086,558 | `89a9ae21c3275b063ec1a0d6a07781ad592207d9a75ec57ae206a6d4387890f1` |
| All previous deliveries | 1,000 | 2,467 | 1,823,627 | `80a01dcf29401d5089fb885bc2c64002c52f0084b47ceb823af746e9fafd73b7` |

The ordered frames matched the independent C++ response byte for byte in both histories. For each root a second reader decoded the DKC1 header and each frame, checked its RSXB2 bytes against the payload digest and mapped its typed key to the exported declaration. The resulting set exactly matched that root's independent use membership or its increment over preceding requests.

Each empty-inventory reply was separately decoded to a fresh kernel input. Stock Lean 4.36 and Lean4Lean each accepted 1,000/1,000. Verified con-leche declined all 1,000 at a non-standard axiom, exit 2, as expected when a theorem is delivered as a statement. Both the bundled and the incumbent con-leche reproduced this outcome. The per-root table of names, three verdicts and kernel input digests has SHA-256 `18ede6706e5bda999000b03738d475b362be7d832d1bfcf915184e20f3fe5e9b`. Full check-mode wire measurements and per-root proof replay remain open.

To reproduce these use deliveries, run the full node and arc extractor and walk above, then select only the use union. The four-byte integer fields are little-endian.

```sh
python3 - "$run/walk/oracle-use.bin" > "$trial/use-ids.txt" <<'PY'
import struct, sys
chosen = set()
with open(sys.argv[1], "rb") as f:
    for _ in range(1000):
        root, count = struct.unpack("<II", f.read(8))
        members = struct.unpack(f"<{count}I", f.read(4*count))
        assert root in members
        chosen.update(members)
    assert not f.read(1) and len(chosen) == 2467
for member in sorted(chosen):
    print(member)
PY
zstd -dc "$trial/source.ndjson.zst" | "$bin/dk_cone_leanexport" /dev/stdin \
  "$trial/nodes.tsv" "$trial/use-ids.txt" "$trial/use-payloads"
```

Import the full node and edge TSVs into the SQLite schema shown under “Reproduce the part 1 kernel inputs”. Run the same export edge, corpus, batch and independent response comparisons in use mode with the 1,000-root list and `use-payloads` directory. Set `.parameter set @use_only 1` before reading `ConeExportEdges.sql`. The default compares both public and proof edges on a proof-closed selection.

## Packed storage for whole proof delivery

The packed export writes `objects.ndjson`, `public.dkc` and `proof.dkc` into one staging directory, checks the selected declaration and theorem counts, then publishes the directory by rename. Each DKC1 archive contains the ordinary transfer frames in source declaration order. In check mode the Lean batch reader opens every frame against the corresponding pinned scope row, including its transfer digest, typed key and RSXB2 content. Use mode needs only `public.dkc`. The independent C++ reader consumes the archives in metadata order, recomputes each payload SHA-256, and derives the response order from SQLite incidence.

On the 69-root part 1 sample the metadata and all 32,063 payloads matched the existing per-object export byte for byte. The public archive contains 18,040 frames and 10,866,719 bytes (SHA-256 `c52a603278cc8d236c9685dd859bb7d2c740ae285f743f8cddbba84a00ba8c37`). The proof archive contains 14,023 frames and 10,238,134 bytes (SHA-256 `92f4f45ce2e3df3c83a1f9c6abd3dd683f70cde43d18633ae26fc2a6e7f55730`).

| Mode | Inventory | Replies | Frames | Bytes | SHA-256 of concatenated replies |
| --- | --- | ---: | ---: | ---: | --- |
| Use | Empty | 69 | 1,845 | 859,803 | `74357e498d4e2e416b5471ffeed07e2b6e6425780852ff5c3652edc491bcd248` |
| Use | Advancing | 69 | 216 | 117,971 | `425910770dda07ec6ddea66dcff3c8d0f8c58926cbda2327a6995cb2f25a1840` |
| Check | Empty | 69 | 254,988 | 148,655,877 | `9bba62118926a436630aafbf5425f99d6d2c69b989f1fb2c89e540a12f027585` |
| Check | Advancing | 69 | 32,063 | 21,105,657 | `9f98a4be805626343087bedcc53a3dc9ffb2c2e589f0cdb267f79c2add92bb3a` |

The Lean and C++ packed readers matched each other and the existing independent per-object reference on all 276 replies. Both readers refused seven archive fault cases in separate runs. The Lean export controls also cover an inconsistent theorem count followed by a successful retry at the same path, a duplicate declaration and an occupied destination.

From the part 1 trial directory prepared above, run with a fresh `packed` destination and the rebuilt executables.

```sh
"$bin/dk_cone_leanexport" source.ndjson nodes.tsv demanded-ids.txt packed --packed
cmp payloads/objects.ndjson packed/objects.ndjson
for mode in use check; do
  for inv in empty prior; do
    "$bin/dk_cone_batch" "$inv" "$mode" packed "$mode/packed-$inv.dkc" "$mode/packed-$inv.tsv" --packed || exit 1
    "$run/cone-oracle" "$mode" "$inv" g.db packed/objects.ndjson "oracle-$mode.bin" packed "$mode/oracle-packed-$inv.dkc" --packed || exit 1
    cmp "$mode/packed-$inv.dkc" "$mode/oracle-packed-$inv.dkc" || exit 1
    cmp "$mode/packed-$inv.dkc" "$mode/reference-$inv.dkc" || exit 1
  done
done
(cd "$card" && HOL_CONE_PACK_BIN="$bin" go test -run TestPackedProofDelivery HOLShardCheck.go HOLShardCheck_test.go)
```

### Reusing the fixed RSXB2 atom digests

`Table.nodeQs` uses the same ordered dictionary of 48 atoms for each table. The production reader computes those 48 SHA-256 digests once per process. Each table still computes the digest of every dictionary extension and every list from its ordered children.

Run the following from the repository root to check the change against the source of the previous implementation. The equality covers both complete digest arrays and the hexadecimal root for every `Table`. Lean proves it by `rfl` and reports `propext` and `Quot.sound`.

```sh
proof_dir=$(mktemp -d)
source_file=oracle/rsdc/lsurf/binary/Binary.lean
proof_file="$proof_dir/NodeEquality.lean"
cat "$source_file" > "$proof_file"
printf '\nnamespace LSurf.Binary\n' >> "$proof_file"
git cat-file blob d20b51811279096bdd33fdde9cb8f2a719c9eed4 | awk '
  /^def Table.nodeQs / {copy=1; sub(/^def Table.nodeQs /, "private def nodeQsPerTable ")}
  /^private def isSafeAtomByte/ {copy=0}
  copy {print}
' >> "$proof_file"
cat >> "$proof_file" <<'LEAN'
theorem fixed_atoms_preserve_node_qs (t : Table) :
    t.nodeQs = nodeQsPerTable t := rfl
#print axioms fixed_atoms_preserve_node_qs
end LSurf.Binary
LEAN
(cd lean/mstnf-primitives && lake build productionSources && lake build LSurfAdapters && lake env lean "$proof_file")
```

The part 1 admission measurement uses the 32,063 frames in the two archives above. Passing a root limit of zero to `dk_cone_batch empty check packed replies.dkc timings.tsv 0 --packed` opens and validates both archives before returning an empty reply stream. The two executables used the same Lake link inputs except for the object containing `Table.nodeQs`. On one Darwin host, three interleaved runs per executable gave median wall times of 39.76 s before the change and 30.31 s after it. Median user CPU time was 36.81 s and 28.73 s, respectively. These times cover admission of this sample. The 1,000-root run has a separate denominator.

### Replaying individual replies

`HOLWireReplay.go` reads a stream of ordered DKC1 replies and the two-column `roots.tsv` produced by the independent walk. The capture command parses each header and frame length, archives the reply in a separate gzip file and prints its request index, declaration, theorem name, frame count, byte count and SHA-256. The compare command decompresses each archive and compares every byte with the second input stream. Both commands require the reply stream to end after the last requested root. This allows the producer and oracle to write to pipes and each proof to reach the kernel decoders individually.

On the part 1 sample, the per-root receipts matched on all four histories (276 replies). On the full set, both statement histories matched on all 1,000 requests. Each receipt's index, declaration, frame count and byte count agreed with the corresponding Lean timing row. The full statement receipt tables have SHA-256 `a0bcc79349b519da4c9c87157510eeee97911769ef4973115b9e40c93b298c9f` (empty inventory) and `286fa6b4c6cd267a16f1adb676ed6b7977c8605da98f593bccb653d05f570109` (advancing inventory).

For the 69 complete part 1 proofs, each decompressed empty-inventory reply was converted to its own kernel input. Each input digest and each verdict matched its earlier individual replay. Stock Lean 4.36, Lean4Lean and verified con-leche accepted all 69 inputs each. The joined table of wire receipts, verdicts and kernel input digests and sizes has SHA-256 `415211e3b750cbeb3cb9939d928f30dde34ddd7fe2d38b69534e9955dceaa21d`.

Run from the part 1 trial after generating the packed replies above, using fresh archive directories. The kernel invocations for the resulting grouped export are in `LEAN-CONE.md`.

```sh
go build -o "$run/wire-replay" "$card/HOLWireReplay.go"
go test "$card/HOLWireReplay.go" "$card/HOLWireReplay_test.go"
for mode in use check; do
  for inv in empty prior; do
    archive="$mode/replies-$inv"
    "$run/wire-replay" capture roots.tsv "$archive" < "$mode/oracle-packed-$inv.dkc" > "$archive.capture.tsv" || exit 1
    "$run/wire-replay" compare roots.tsv "$archive" < "$mode/packed-$inv.dkc" > "$archive.compare.tsv" || exit 1
    cmp "$archive.capture.tsv" "$archive.compare.tsv" || exit 1
  done
done
gzip -dc check/replies-empty/0000.dkc.gz > individual.dkc
"$bin/dk_cone_kernel_export" check individual.dkc grouped.ndjson
```

### Whole proof delivery attempt (incomplete)

An archived run at lane artifact `whole128/check-delivery.jbdj1h3B` used production head `0e235e9c86986433e272d5ea0f6bcf8d1c6bbaf9`. The independent reference captured all 1,000 check replies from empty inventory, and the production reader's streamed comparison completed all 1,000. Their per-root receipt tables are byte-identical (SHA-256 `cbce620f508cc74f9592c02e69d352da474d1ebb5b35c20b32b5779604a1f2cb`); each table records the index, declaration, name, frame count, byte count and response digest. The complete stream has 247,786,343 frames, 175,321,991,405 bytes and SHA-256 `f0f0db6f6a6d241208ce6e05450c880cee7db7f05e23962b053ec16e3aeb3eb3`. The production timing rows also matched all 1,000 frame and byte counts.

The reference captured all 1,000 advancing-inventory check replies: 7,432,248 frames, 5,451,967,728 bytes, stream SHA-256 `0139102f7940d784ea2a976a7fd99a83ec4ae850c9c19a992c227b274ff4492e`. Production comparison stopped after 277 complete replies, so there is no full advancing-inventory verdict. The independent kernel replay's sequential result file contains 414 empty-inventory proofs accepted by stock Lean 4.36, Lean4Lean and verified con-leche. The remaining individual kernel replays are unfinished. These results establish the completed cold wire comparison, not the full check-mode acceptance.

This archived run used `0e235e9c869`, before `3b7c8daa619` changed the advancing batch to an append-only key ledger and one final inventory admission. The old batch rebuilt and authenticated the cumulative gmap after each reply; the archived timing column is `next_inventory_ns`. The current batch writes each new key once and records `ledger_append_ns`. Its separate 1,000-request statement-corpus run matched the independent stream and spent 0.038747253 seconds appending keys, as recorded in `LEAN-CONE.md`. That result does not complete the 1,000-request proof-corpus comparison or its individual kernel replays; those require a run of the current source on the full proof inputs.

The next fixture, `555aaa1007a9a3c2e2834f4a83546df5132eadf3`, releases
the transient scope bytes after validation and shares recurring typed
keys. Its wy job `mstnf-s4-hol-archive-prior-scope-share-1206-20261206-010654-7595`
admitted all 7,432,248 scope objects, all 3,979,992 public payloads, and
at least 3,250,000 proof payloads before the 3,380-second requested wall
cap (rc 137). It recorded no advancing replies. Verification log
SHA-256 is `6913240ebbac00406edc5e70c3e16eb32370332eef717010bc128494744c7c8d`.

The source port at `c0eb9dcd356` shares the typed scope decoder between
`openSession` and `dk_cone_batch`. Wy job
`mstnf-s4-hol-scope-port-1206-20261206-021513-2284` built the four cone
targets and passed the named controls (rc 0). Seven valid layouts agree
with the stock decoder, including general field order and repeated
fields. Four malformed layouts, bad UTF-8, and fingerprint precedence
were checked separately. `openManifest_observations` relates the port
to the pin, context and refusal checks. `shareUnit_value` proves equality
of the shared typed rows. Both have axiom set `[propext, Quot.sound]`.
Stock JSON decoder agreement is established on the controls.
Verification log SHA-256 is
`5db106c3ad31742885004586cfb7073c0e51df8c89815bc9bbc1f525932dcaaa`.

The port on top of the aggregate Step 4 replay and edit input
boundary is `7ce6ef83c832d7cd8b2b11f77708340dc55d701c`. Wy job
`mstnf-s4-hol-scope-stacked-1206-20261206-030108-13820` built
`dk_cone`, `dk_cone_batch`, `dk_cone_controls` and
`dk_cone_kernel_context`. The scope controls and the two axiom audits
passed (rc 0, 364 s, gate peak 3,648 MiB). Verification log SHA-256 is
`39d7a63f1be7e5784bc83462143e14252159d6e3d0123d7075e157b5112e78e5`.

Wy job `mstnf-s4-hol-inventory-oracle-1206-20261206-014009-90565`
at `eb58e9776e67ad2a3d0db1a33c65b2365223ab21` streamed the two pinned
archives and independently reconstructed the canonical inventory root
`744ddd2047e9cdc6f0f9a48be21ad1a9999b45d1bc4c383e5a1ec15b989c5b08`
over 7,432,248 distinct typed keys (rc 0). The reader checks archive
framing and distinct keys. The production Lean checker admits the
payloads against the pinned scope. Oracle log SHA-256 is
`15523d793c6f1fdd813cd92fcc6f98f798cef5471282950d87eb7606e0217bb6`.

### Advancing replies and final inventory

Wy job `mstnf-s4-hol-archive-prior-compare-1206-20261206-021057-62793`
ran at archive fixture `bee9806cd2b57079b4aa35a4563ecbca49090280`.
The fixture instruments the same typed decoder, graph admission, packed
payload checks and batch response path. It admitted all 7,432,248
payloads and wrote the full response stream. The recipe's two capture
comparisons passed, covering all 1,000 indexed replies, 7,432,248 frames
and 5,451,967,728 bytes. The indexed receipt SHA-256 is
`93bd57c7612807a96944a18d577bb20f21f3fb2b659ec2aaf577c66f8a7043f1`
and the stream SHA-256 is
`0139102f7940d784ea2a976a7fd99a83ec4ae850c9c19a992c227b274ff4492e`.

The old final inventory admission reached the job's 24,576 MiB cap
after the response loop. The executable received signal 9 and the gate
reported rc 138 in 3,740 s. The recipe checked the response capture
after that exit, then reached EOF at line 974 of the buffered runner
statistics. The final inventory root was unobserved in this run.
Verification log SHA-256 is
`3ead764c00ea45cc5662d5e0a9b7009138159a7066044150fc3b23d4a7c99c81`.

The batch now authenticates the final inventory with
`DKConeScope.admitInventoryRoot` and flushes the recorded rows before
that admission. The builder encodes the same canonical gmap/1 nodes
and retains the child digests needed to assemble each branch.
`GMap.buildRootFrom_exact` identifies the resulting root with the root
of the complete map. `DKConeScope.admitInventoryRoot_exact` and
`DKConeScope.admitInventoryCached_exact` equate the admissions, including
inventory keys, held units and refusals. All three theorems use
`[propext, Quot.sound]`.

Wy job `mstnf-s4-hol-inventory-root-equivalence-1206-20261206-023520-85507`
at `1c10b71873de976077edcd340bbbdfbf7dcca0a2` built the batch and cone
controls and passed them (rc 0, 380 s, gate peak 3,634 MiB). The controls
compare the root on a 129-key input submitted in reverse order, compare
held units, and exercise `bad_q`, `hash_mismatch`, `gmap_key_order`,
`incomplete`, `partial_check_unit` and `inventory_not_closed`.
Verification log SHA-256 is
`b1402b52d006472bca75c7b6c524a8bfadea4c5012cc3cea22ad9cc974fc0fd0`.

### Cone controls on the current graph base

Wy job `mstnf-s4-hol-canonical-controls-1206-20261206-043257-48630`
built all five cone executables from
`fbc51fae78c44c19d79d6851861438d407911da3`, based on main
`1c130b9467c05c1a277bb8bf22c3d6b6203d8013` (rc 0, wall 366 s,
gate peak 4,242 MiB). The native controls exercised the pinned scope,
the RSXB2 dependency and payload checks, and final inventory admission.
The finite corpus checked 672 size-three cases and 55,296 size-four
cases. The five printed laws for manifest observations, shared unit
values, root construction and both inventory admissions use
`[propext, Quot.sound]`. The copy-back log SHA-256 is
`8638a22cca0ae38cae3219270afafc07ff1bdbe791c9ba48b304ebaaa279ec9f`.

### Full advancing-inventory replay

Wy job `mstnf-s4-hol-archive-root-only-1206-20261206-031617-40798`
completed the pinned check archive at fixture
`3e5c91d872317f550ed9193efbe1abb8fc882480` (rc 0). The recipe
compared 1,000 indexed response receipts and 1,000 root replies against
the independent C++ capture. The matched stream contains 7,432,248
frames and 5,451,967,728 bytes and has SHA-256
`0139102f7940d784ea2a976a7fd99a83ec4ae850c9c19a992c227b274ff4492e`.
The indexed receipt table has SHA-256
`93bd57c7612807a96944a18d577bb20f21f3fb2b659ec2aaf577c66f8a7043f1`.
The final admitted inventory root matches the independent key oracle
above. The copy-back verification log SHA-256 is
`fb38ac8abe516431851e6f892c3459c9f6a0878175d23dd68ca7c1e61d113b13`.

This run checks the full advancing delivery history and final inventory
on the pinned archive fixture. The current graph-base build separately
checks the cone implementation and boundary laws. Individual replay
of the remaining complete proofs and the O5 execution boundary
remain open.

`closure_claim = 0`.
