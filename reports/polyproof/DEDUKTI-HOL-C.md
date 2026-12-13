# DEDUKTI-RSX-0 Revision 2b • HOL preservation

## Theorem and interpretation

The Dedukti entry layer is frozen at `layer_q=8b4d4e70d1cbc2dfc6aa33dcce1944b43a87c1d8ac0fe576565147b8ef04e351`. The HOL image requires first-order Set codes and proof-free objects. `HolShape.preserves` produces `MixedTyping` in the translated context, whose term case carries `HasTyT`. `hopCorrectHolImage` instantiates `hopCorrect_of_rel` from NF-composition-of-recursion at `5c663e0c29` with the HOL term and rewrite squares. The Lean theorem is in `b64b41ed1a`.

The fixed signature at `18aeab1fcabd3` checks 33 constants, 2 definition bodies, and 125 target environment members. The six endpoints of the three exact rules `El/fun`, `Prf/imp`, and `Prf/all` have typed rewrite witnesses. `choice` is a localized parameter. Sample cuts enter the typed slice prefix as explicit premises. Their 113 occurrences count per slice.

| Lean result | Axioms printed by the replay |
| --- | --- |
| `HolShape.preserves`, `preservesLocalizedHol`, `hopCorrectHolImage` | `propext`, `Quot.sound` |
| `CheckedInterpretation.certifyHol`, `HolSampleReplay.certifySlice` | `propext`, `Quot.sound` |
| `queryTheoryProfile`, `terminatingQueryTheoryProfile` | `propext`, `Quot.sound` |
| `checkedElQueryProfile`, `HolSampleReplay.replayProfile` | `propext`, `Quot.sound` |

`queryTheoryProfile` at `1030f7bbd10` factors typing of formed type queries through conversion classes by confluence and contextual subject reduction. Its terminating instance computes the key given a complete step selector. The fixed HOL model at `f1a5aad2d3` computes keys on formed `El` queries by structural normalization. For `not`, the encoded arrow and explicit product have an equal key and both typecheck. The formed `Set` query returns `typeMismatch`. A separate source-typable shape mutant `El ((A : Set => A) bool)` returns `not_hol_shaped` at the term's argument.

## Pinned sample

The fixtures in `proofs/polyproof/HolSample/` come from HOL Light `72b2b702eadbe10551015a018b0d37bbc90ced26` and hol2dk `7f0da9630ea948628f9c5f49829d18df6a7073ee`. They use the indexed exporter bodies and statements with dependency projection. The replay exposes exporter abbreviations, checks each body in the source reference, and runs `CheckedInterpretation.certifyHol` before adding its statement to the prefix.

| Input or receipt | SHA-256 |
| --- | --- |
| `slices.sha256` | `faf101b554036734de85c2dd5c3038859dc28cec13a350599174e647a7c2cc9e` |
| `theory_hol.dk` | `3a3112cc3f3413e1638002bfcff5c2f88453d0d48171aaeb0ec16f355e615713` |
| `named.tsv` | `303c268a8a5ca1dd85a63ff29408147fcbe5fff72fdfec5493753c12543a035b` |
| `proof-rules.tsv` | `c92a4b88f4ef13339abb8d2bb5310e5cccfc37ee9c96afad246c9cd47e9eb862` |
| Normalized replay rows | `32450b65f2a0cdf806268659d746f0b66aee0177978bfe97add1917595c4de99` |
| Sorted proof IDs | `01b9e74d957f0a606a1e69a0af17660134f8420a5b026b720db900b6a6301ddc` |
| Translation q | `7ebbdf9e47dfd9031a7cc6ed86e89db2d0f44b2b0718a8f8d55acb0340a205f1` |
| Engine archive | `f6a86093e8bcda6c10af351cc7569f7f5613417f2f76b86e781066ad120395e3` |

The 15 slice checksums matched. The normalized replay records 40/40 named theorem IDs, 930/930 proof bodies, all 27 indexed HOL inference constructor tags, and the 3/3 theory rules. The Mini cache replay `dedukti-hol-pinned-C-cached-v4-20261125-022942-51369` at `9d72859fdc6e27fa343b60aabaef692037d668c5` returned `rc=0`, wall 44 s, peak RSS 88 MiB, log q `87e32012e383f7f20b3eebcb28de9f3c92b3c6ef92a9d6dd91612b6e00a5e6f9`.

The exact recipe replay `dedukti-hol-pinned-C-exact-20261125-023325-82861` at the same commit returned `rc=0`, wall 211 s, peak RSS 2361 MiB, log q `3514395754cefbc776fd27d99dbc81d05984f3ebeee71329f86e25d8b95836d1`. Its normalized rows and sorted IDs matched the cache replay by `cmp` with `rc=0`. The generated fixed signature export has q `e17ba612709123398c2f4936eeb821ebb35cdf7d8f6b70c5828ca0202d8c9e8d`. The exact recipe's replay log has q `a81df89cfebabfa38b42c48c365eb2d22f31b0a59285c6d78453ad9a17526f19`.

```sh
fixture=proofs/polyproof/HolSample
(cd "$fixture" && sha256sum -c slices.sha256)
sh reports/polyproof/dedukti.recipe "$fixture/theory_hol.dk" "$engine" \
  --pointed-interpretation "$fixture"/[a-z][a-z].dk > replay.log
awk -F '\t' '$1=="HOL_IMAGE_SAMPLE" {
  n=split($2,path,"/"); print path[n] FS $3 FS $4
}' replay.log > replay-rows.tsv
awk -F '\t' '$3=="body" && $2~/^lem[0-9]+$/ {
  sub(/^lem/,"",$2); print $2
}' replay-rows.tsv | sort -n > replay-ids.tsv
cut -f1 "$fixture/proof-rules.tsv" | cmp - replay-ids.tsv
awk -F '\t' 'NR==FNR{seen[$1]++;next}
  {if(seen[$1]!=1) bad=1; n++}
  END{print n; exit bad||n!=40}' replay-ids.tsv "$fixture/named.tsv"
cut -f2 "$fixture/proof-rules.tsv" | sort -u | wc -l
sha256sum replay-rows.tsv replay-ids.tsv
```

## Counters

`preservation=1 theory_profile=1 shape_refused=0` on the pinned HOL sample. The whole-library admission and differential, the other theory interpretations, and arbitrary Dedukti derivations remain card rows. `closure_claim=0` for the whole card.

The report predicate is `proto/check report <worktree> reports/polyproof/DEDUKTI-HOL-C.md base=origin/main repo=<worktree>`.

READY-MAIN 9d72859fdc6e27fa343b60aabaef692037d668c5
