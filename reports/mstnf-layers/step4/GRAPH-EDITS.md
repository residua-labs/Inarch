# Graph-store edits on HOL Light parts 1 and 2

GRAPH-STORE-0 §9(a–g) uses parts 1 and 2 with 58,789 and 59,447 records respectively. A fresh run of `run-graph-store` at `22506a7bc752d360df8137eced2b0e4b52071a93` produced six SQLite databases. The executable SHA-256 was `7b9456eafda2e4924d7870f7b8bf6316866b5110708ced51a4f7acfc412efab9`. The run took 630.57 s on Darwin with maximum RSS 1,052,835,840 bytes. All seven incremental edits agreed with the incumbent's fresh roots and sample certificate checks.

| Edit | Incumbent eager edge checks | Incumbent edit ms | Selected edges | Eligible edges | Established heads |
|---|---:|---:|---:|---:|---:|
| Part 1 before append | — | — | 18,167 | 18,167 | 15,987 |
| E, append part 2 | 20,802 | 76,230 | 38,969 | 38,969 | 34,197 |
| A, replace a proof | 1 | 1,589 | 38,969 | 38,969 | 34,197 |
| B, insert one theorem in part 1 | 1 | 1,168 | 38,970 | 38,970 | 34,198 |
| C, remove an unused theorem | 0 | 112 | 38,968 | 38,968 | 34,196 |
| D, change a statement with five users | 6 | 2,118 | 38,969 | 38,969 | 34,198 |
| F, before seed withdrawal | — | — | 38,972 | 38,972 | 34,199 |
| F, withdraw the sole seed | 0 | 168 | 38,972 | 38,972 | 30,189 |
| G, before checker withdrawal | — | — | 38,973 | 38,973 | 34,200 |
| G, withdraw one checker | 0 | 83 | 38,973 | 38,972 | 34,199 |

E performed zero part 1 checks and 18,185 statement-first checks on part 2. In B, changing every subsequent record number still required zero part 2 checks. F reset 4,013 dirty heads and lost 4,010, including the cycle. G changed the view key and lost the sole conclusion relying on the withdrawn checker. The timing column measures the incumbent update. The Lean adapter opens and evaluates a complete snapshot per invocation.

The incumbent returned `bad_q`, `context_mismatch`, `rank_not_falling`, `bad_form:by_head_omitted_edge`, `bad_q:premise_order`, `bad_form:edge_record_number` and `bad_form:leaf_over_cap` for the seven planted faults in their registered order.

## Selection and receipt ownership

The incumbent `event/1` names the proposed unit revision and its parent. `mstnf/dk-slot-updates/1` binds the event, slot and resulting selection for every assignment in order. `DKSlotHistory.checkHistory` verifies the event bytes, writer, operation and parent from genesis to the requested tip. It reopens every intermediate gmap and compares all slot rows to the result of the update. The final table must equal the requested view's full selection. The earlier assertion-only profile continues to use `DKAuthority.checkHeader`.

The importer opens the owning unit revision for each applicable check. A surviving content-identical edge can use the original revision's receipt after a replacement. The special `req:l4l_only` application request also needs its addressed bytes and an explicit `(revision, edge, request)` grant in the pinned profile. The named revision must occur in the verified history and contain that edge. Current selection, context, checker trust and outcome then determine eligibility. The G views contain one such receipt each. D opens 77,926 receipts from superseded revisions for edges in its current catalog.

`DKSlotHistory.accepted` characterizes the actual two-stage `NfCompose.Indexed.namedSeq` call through the independently requested engine context, projection and payload. `DKPublication.checkRankedState_exact` checks head membership against the opened stored state. The Go reference reconstructs the slot assignments, canonical maps, policy, eligible rules, full projection bytes and ranked witnesses directly from read-only SQLite transactions. It computes simultaneous derivation rounds independently. Two separately generated sets of stores produced identical reference artifacts. The Lean output matched every byte of all ten ranked arrays, totaling 117,193,160 bytes.

`edit-pins.tsv` has twelve tab-separated columns. From left to right they give the label, request, view, state, assignment count, selected edge count, eligible edge count, established head count, canonical receipts from superseded revisions, explicitly granted receipts, SHA-256 of the materialized payload, SHA-256 of the ranked output. Its SHA-256 is `e25bf353b51d7a0bd8ad195be334c193b0624d62184d7a36f9645aca257a69b7`. The last two columns include the terminal newline in the hashed bytes.

The 32 native and interpreted edit controls produced the same table, SHA-256 `9f66b6758dcbec0ea0161f8ca47d5bca8f3edbffd049fb089b16d688f1432c6a`. Cases include re-addressed wrong slots, parents, revisions, subjects and checker requests, a truncated grant, a stale front, retained historical evidence, the two engine pins and missing or extra stored heads. All 169 earlier DK controls reproduced SHA-256 `310077b20bc5c9460a1807ec34ce4d83dfec46e778d4ecebc06ec742e42d5d55`. `EditAudit.lean` reports 23 roots within `propext, Quot.sound`. `closure_claim=0`.

The clean Linux build of `66c97c8805c748003e2990b35de5ef7e5982ef32` on wy reproduced the ten rows of `edit-pins.tsv`, every byte of the 117,193,160-byte ranked comparison, 23 axiom reports and both control tables. Job `mstnf-s4-edits-20261129-060649-20059` exited 0 in 447 s elapsed, including 442 s inside the resource gate, with a 2,492 MiB peak footprint. The staged six-database archive was 39,402,470 bytes, SHA-256 `543557491f8a2c707853274dadc3cd93d73696d19de3f8e44581e7040edc5b0a`. The earlier attempt stopped at a Git lookup in the source archive. The successful command took the pinned revision as input.

## Replay

Run from this worktree, with `INCUMBENT` pointing to the checkout holding the incumbent executable and the HOL part corpus. The incumbent's `PartExtract.lean` specifies its input lookup. Go and `sqlite3` produce the pins independently of Lean.

```bash
set -eu
repo=$PWD
card=$repo/reports/mstnf-layers/step4
work=$(mktemp -d)
(cd "$INCUMBENT" && reports/dk-use/bin/run-graph-store "$work/stores") > "$work/incumbent.tsv"
go run "$card/EditReference.go" "$work/stores" "$card/dk-p12-request.json" "$work/reference" > "$work/pins.tsv"
cmp "$card/edit-pins.tsv" "$work/pins.tsv"
cd "$repo/lean/mstnf-dk"
lake build mstnf-primitives/productionSources
lake build dk_edits dk_edit_controls dk_controls
lake env lean "$card/EditAudit.lean"
.lake/build/bin/dk_edit_controls > "$work/native.tsv"
lake env lean --run DKEditControls.lean > "$work/interpreted.tsv"
cmp "$work/native.tsv" "$work/interpreted.tsv"
while read -r name _; do
  case "$name" in
    e-before|e-after) db=p12-base ;;
    f-*|g-*) db=edit-fg-controls ;;
    *) db=edit-"$name" ;;
  esac
  r=$work/reference/$name
  .lake/build/bin/dk_edits passage "$work/stores/$db.sqlite" "$r/manifest.json" "$(cat "$r/pin")" \
    "$r/history.json" "$(cat "$r/state")" "$r/target.json" > "$work/$name.json"
  cmp "$r/reference.json" "$work/$name.json"
done < "$work/pins.tsv"
```
