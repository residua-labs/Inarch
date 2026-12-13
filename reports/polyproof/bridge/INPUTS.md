# HOL bridge generality

The two inputs exercise the same Level 1 reader, constant table loader,
rewrite proof generator and proof emitter. The tables assign source constants
to Lean definitions and laws in `semantics/Rsx/FromDedukti/HolBridgeLaws.lean`.
The bridge checks the source types and rewrite endpoints before emitting each
selected proof body. The attached full libraries and the bridged proof cones
have separate denominators.

- OpenTheory uses `hol.dk` and `axiom_2Dextensionality.dk` from the
  proof-producing run of Holide `36c373f78d66e6f8f5b2d1efe95a1a240ba8c8ad`
  on OpenTheory `7a51b62`. The source exports are recorded as
  `D03_holide_export` in `reports/dedukti-web/ATTACHED.tsv`. Place the
  export of `axiom_extensionality.dk` under its module name
  `axiom_2Dextensionality.dk` in `EXPORTED_INPUT_ROOT/opentheory`.
  The upstream article's last theorem is `axiom_2Dextensionality.thm_5`.
- Isabelle/HOL uses the `theory/sttfa.dk` and `input/isabelle_sttfa.dk`
  exports in Predicativize `3aeccde8a1b388540448a6c8ffd0e4ab5c200730`.
  In `EXPORTED_INPUT_ROOT/isabelle`, keep `sttfa.dk` intact and copy the
  inclusive line ranges in `isabelle-roots.tsv` from `isabelle_sttfa.dk`
  in table order, preserving bytes and line endings. The selected closure
  contains `refl__thm`, `impI__thm` and `mp__thm` and their dependencies.
  The measured laws differed from the current file solely inside the
  `OpenTheory` namespace, which the Isabelle constant table does not use.

From the repository root on a Linux host, with the pinned Lean and Dedukti
checkers, run `sh reports/polyproof/bridge/translate.recipe EXPORTED_INPUT_ROOT NEW_OUTPUT opentheory isabelle`.
The recipe checks both input digests. Run
`sh reports/polyproof/bridge/dual.recipe GZIPPED_KERNELS NEW_OUTPUT/LIBRARY VERDICTS`
for each selected library. The kernel hashes are checked before opening the
stream. Each kernel accepts the normal stream and refuses the stream with the
last theorem's proof changed while the statement stays fixed.
