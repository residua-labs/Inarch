-- provenance: ours (searched: reports/dedukti-web, reports/dk-use; DEDUKTI-CLOSE-0 verdict)
set_option autoImplicit false

namespace DeduktiWeb.Closure

structure Row where
  condition : String
  requirement : String
  libraryQ : String
  toolQ : String
  status : String
  receipt : String
  receiptQ : String

structure Condition where
  name : String
  requirements : List String

private def conditions : List Condition := [
  ⟨"A1", ["dk-2.7-grammar", "dk-2.7-directives", "lambdapi-export-grammar", "global-wf"]⟩,
  ⟨"A2", ["exporter-statuses", "record-kinds", "hol", "stt-forall", "cic-universes",
    "first-order-modulo", "smt", "sat", "set-theory", "hol-subtypes", "martin-loef"]⟩,
  ⟨"A3", ["closure-controls"]⟩,
  ⟨"HOL.B1", ["preservation"]⟩,
  ⟨"HOL.B2", ["opentheory", "isabelle-hol"]⟩,
  ⟨"HOL.B3", ["whole-hol-light"]⟩,
  ⟨"HOL.B4", ["native-hol", "reverse-dedukti"]⟩,
  ⟨"CIC.B1", ["cic-fidelity"]⟩,
  ⟨"CIC.B2", ["second-cic-library", "third-cic-library"]⟩,
  ⟨"CIC.B3", ["whole-coq"]⟩,
  ⟨"CIC.B4", ["native-coq", "reverse-dedukti"]⟩,
  ⟨"C1", ["dk-use-items-1-7"]⟩,
  ⟨"C2", ["incremental-graph-store"]⟩,
  ⟨"C3", ["reproduce-attached-and-bridged-libraries"]⟩,
  ⟨"D", ["native-hol", "native-coq", "reverse-dedukti", "hol-theory-return",
    "mathlib-hol-census"]⟩,
  ⟨"JS", ["r15-scion"]⟩]

private def isQ (s : String) : Bool :=
  s.length == 64 && s.all (fun c => ('0' ≤ c && c ≤ '9') || ('a' ≤ c && c ≤ 'f'))

private def parseTable (content : String) : Except String (List Row) := do
  let header :: lines := (content.splitOn "\n").filter (fun line => !line.isEmpty)
    | throw "empty_closure_table"
  unless header == "condition\trequirement\tlibrary_q\ttool_q\tstatus\treceipt\treceipt_sha256" do
    throw "bad_closure_header"
  lines.mapM fun line => do
    let [condition, requirement, libraryQ, toolQ, status, receipt, receiptQ] :=
      line.splitOn "\t" | throw s!"bad_closure_columns:{line}"
    let key := s!"{condition}/{requirement}"
    unless conditions.any (fun c => c.name == condition &&
        c.name != "A3" && c.requirements.contains requirement) do
      throw s!"unknown_closure_row:{key}"
    unless isQ libraryQ && isQ toolQ && isQ receiptQ do throw s!"bad_closure_q:{key}"
    return ⟨condition, requirement, libraryQ, toolQ, status, receipt, receiptQ⟩

private def lookup (rows : List Row) (condition requirement : String) : Except String Row :=
  match rows.filter (fun r => r.condition == condition && r.requirement == requirement) with
  | [row] => .ok row
  | [] => .error "missing_closure_row"
  | _ => .error "duplicate_closure_row"

structure ReceiptRule where
  path : String
  q : String
  libraryQ : String
  toolQ : String
  marks : List String
  readSet : List (String × String)
  readManifest : Option (String × String) := none

private def dkUse : ReceiptRule := {
  path := "reports/dk-use/REPORT.md"
  q := "0140bc725dc1449b5cfc28856914f9a21d5e40b1646e0c8bcbe6b9c831f795e1"
  libraryQ := "90375284ce55d485690db829f447d02d7f0ef3e4beea6e2c1e0ec93a42798d1d"
  toolQ := "c8f4c508b64873d1fe65e916c3d3e38c0baa21c7b6e5bbbd2157113c5179fec7"
  marks := [
    "equal_q = true` on all `64 / 64` rows",
    "accepted 12,238 declarations",
    "12,236` declarations added",
    "Negative controls (3 / 3 refused)",
    "equal_qs = true",
    "374be8ff0f79e44cb9b943df7615e1a5f482050286dd6687f3397b3bddb0f66a",
    "dbcc0a59f49936f2055f6a61115a5df1217b38da56eba64fb2d29c8f7bd29a52",
    "WASM_CMP_OK = 13 / 13",
    "5980de25f9456efd88d106f11e2eab425773a7be55d6ae04342c2ab2f1536c7c"]
  readSet := [
    ("reports/dk-use/ReplayToOlean.lean", "2e56f557e5461df9a4cd0e8a6e49d9e6d02759adc13e5443b0a69f7a73058cf5"),
    ("reports/dk-use/HolNatAlignment.lean", "9482d0964bd9c89a58a2a5f8e9b1cf61a7300d544fd3e903b977c31a33349c0b"),
    ("reports/dk-use/CiteArithAndList.lean", "2aecc23b2d565315b4e571bf91a71854d89ba5b54e6de2deeff6df45714efdb3"),
    ("reports/dk-use/RsdUseShim.lean", "fdadd8a2b97c802d144a862ede71b1e76db158f4642c487a082df693404c1832"),
    ("reports/dk-use/TrellisSliceStore.lean", "c9b1107980fafcd1bbdde004dbc148fdcfd12da1d6b7993e863daea4911bc349"),
    ("reports/dk-use/CoqFuncCall.lean", "4d3c63c39edb7473a72577b7a37d0776a4bb775a5d3dfa7fb6f593ddf49c304a"),
    ("reports/dk-use/CoqWasmDriver.lean", "6b164ef34ce75fbfad8cd198b824f01c3e3c005be4ab68571e7854e5f1169c68")]
}

private def holPreservation : ReceiptRule := {
  path := "reports/polyproof/DEDUKTI-HOL-C.md"
  q := "6925aa3c5c485effddbe79ec6a42da9ad43dc5e1fb86f5cb05c5eeb108c560b0"
  libraryQ := "3a3112cc3f3413e1638002bfcff5c2f88453d0d48171aaeb0ec16f355e615713"
  toolQ := "7ebbdf9e47dfd9031a7cc6ed86e89db2d0f44b2b0718a8f8d55acb0340a205f1"
  marks := [
    "HolShape.preserves",
    "hopCorrectHolImage",
    "40/40 named theorem IDs",
    "930/930 proof bodies",
    "3/3 theory rules",
    "propext`, `Quot.sound",
    "3514395754cefbc776fd27d99dbc81d05984f3ebeee71329f86e25d8b95836d1"]
  readSet := [
    ("reports/polyproof/dedukti.recipe", "2249f8134be8807aefee59f6eee35f2bb620b45a0bb6bcb8a4643b940cc8a6d5"),
    ("semantics/Rsx/FromDedukti/Layer.lean", "8b4d4e70d1cbc2dfc6aa33dcce1944b43a87c1d8ac0fe576565147b8ef04e351"),
    ("semantics/Rsx/FromDedukti/Reference.lean", "34ab4c127862ca230f036da3a2ffa5ceeb72bab50edc0ad46c96990904ea4c63"),
    ("semantics/Rsx/FromDedukti/Preservation.lean", "21ea576c44171f394766e0ef538bdd545194fb2888ddd165073cb0d45af5cfeb"),
    ("semantics/Rsx/FromDedukti/HolShape.lean", "8af7894b15d8dd098f5dd8eb912f62829b26baaa1dfd1ac4a7753e8114313cb1"),
    ("semantics/Rsx/FromDedukti/HolImage.lean", "50e02edf08c9923fa0ff72aa1215aea64b73d4770d4f37a163bedd7af84dd9e1"),
    ("semantics/Rsx/FromDedukti/HolSample.lean", "52f63c3104ec3535b91a222545e411500f09f81b278c15851af6e47ea31c6b43"),
    ("semantics/Rsx/FromDedukti/HolSampleReplay.lean", "3129b8b0c4bda5f0ff612b2b39437efdfcfa5af536fa9edb3f487543820c7c3a"),
    ("semantics/Rsx/FromDedukti/RuleTransport.lean", "4b2239e4bbdba65172c51a8f57edd50859470a48564e5be36d1e5b3967b7a65e"),
    ("semantics/Rsx/FromDedukti/SourceLocalization.lean", "5d5da0b1e2cac5c29df0e73069403a302026c7fe91dfbc1b6f35808b1afda0b6"),
    ("proofs/polyproof/HolSample/slices.sha256", "faf101b554036734de85c2dd5c3038859dc28cec13a350599174e647a7c2cc9e"),
    ("proofs/polyproof/HolSample/theory_hol.dk", "3a3112cc3f3413e1638002bfcff5c2f88453d0d48171aaeb0ec16f355e615713"),
    ("proofs/polyproof/HolSample/named.tsv", "303c268a8a5ca1dd85a63ff29408147fcbe5fff72fdfec5493753c12543a035b"),
    ("proofs/polyproof/HolSample/proof-rules.tsv", "c92a4b88f4ef13339abb8d2bb5310e5cccfc37ee9c96afad246c9cd47e9eb862"),
    ("proofs/polyproof/HolSample/aa.dk", "8a14bb6d7b4f2ab79265b58df84bf57becd33e1ac763f140a2f4c4994971a42c"),
    ("proofs/polyproof/HolSample/ab.dk", "c61dc915360dbe57371d27718d49b77a711e06ef2a7f4b29976dc80320cf0c78"),
    ("proofs/polyproof/HolSample/ac.dk", "88d67f07794fbcf9d028523ef9c826a0274f3afe03813d808877ead739514cd5"),
    ("proofs/polyproof/HolSample/ad.dk", "d1ee327efea421eedc8de73e3488d8e0bc9d702487f99912aa4e197508368f26"),
    ("proofs/polyproof/HolSample/ae.dk", "002cf075fa6a210309f583d51e679b90327973e3b4f8bdbd822a475d18616a7b"),
    ("proofs/polyproof/HolSample/af.dk", "9b7c5b821cdec3e814221d254a7496fa11922208bef4305b6e3fc3df192d2161"),
    ("proofs/polyproof/HolSample/ag.dk", "91a3993147174453df1de3a37f1af76795545eeb1f2739bcb66c9c42c308cc17"),
    ("proofs/polyproof/HolSample/ah.dk", "123eba356838b4fa1a5f66e40229ffb06d0f331111019cc2ec98aa3374c70aef"),
    ("proofs/polyproof/HolSample/ai.dk", "749d3e407cbcd59e228746aa5232d3ee04c8a5ebba2a08467daa0bc1e8a93afa"),
    ("proofs/polyproof/HolSample/aj.dk", "5c79677610183fb9e0b8970df1557e73f9955ecd26b8cf087270d8c12c647496"),
    ("proofs/polyproof/HolSample/ak.dk", "9e08dc79667cb45ece6b33a2df96ae319588cc7297dcfb87836b91bdbb59cc29"),
    ("proofs/polyproof/HolSample/al.dk", "74e76520156b048f492c17f92295f995f6591f51fc13eed41f7aa2527b06eae0"),
    ("proofs/polyproof/HolSample/am.dk", "1728323121df986ae1b46746efbc6058b82e483037c4be70d55786955d8ce296"),
    ("proofs/polyproof/HolSample/an.dk", "5d968e760ee15dd93d478046fddc1fde7c59089aca74d03e442092f2931ec434"),
    ("proofs/polyproof/HolSample/ao.dk", "3d1e3eb0c2a8c65f09b2f261e8d9a3b83fc9630df14111f9762649db5208ab24")]
}

private def wholeHolLight : ReceiptRule := {
  path := "reports/polyproof/batch/REPORT-BATCH-1.md"
  q := "81ac72bdf44569cac3dca98020bba372c2be43a3196f7b4958e357b45cb1869d"
  libraryQ := "7e5d25686e1cd35d7168e1c723d3ba906b14a691eebb0189ef9deeeeb77c040c"
  toolQ := "610bae16500abc83dfd019d17f5cb1468780495327d053a9a48d71833a5ff604"
  marks := [
    "7,719,765 / 7,719,765",
    "accepted by both",
    "[propext, Quot.sound]",
    "shape_refused = 0",
    "lower_refused = 0",
    "JOIN parts=128 records=7719765 edges_discharged=985071 distinct_premises=5563 acyclic=1 status=accepted",
    "2c881ed98357fe5cee8829bb47811b8de92ac7676f92257ebd6d9cda90d65c4d",
    "planted_p100_swapped_proof",
    "planted_p115_changed_statement",
    "planted_p128_absent_record",
    "join_missing_premise caller=8449912 premise=8384790"]
  readSet := [
    ("semantics/Rsx/FromDedukti/batch/BatchMain.lean", "1b70787b8d28b3aa2ea16007b62b56a02975f62e4595a20a5bb9bf753546922c"),
    ("semantics/Rsx/FromDedukti/batch/ByteReader.lean", "9054c9f4225086169ce782a9d7b6c636b82c4a172f8e269372d8e020c8ed752d"),
    ("semantics/Rsx/FromDedukti/batch/HolTables.lean", "69f1910485ea2f2add67b47fb4029f0f6bd235e553612d1857b07319ed5ac277"),
    ("semantics/Rsx/FromDedukti/batch/Ndjson.lean", "2be3275aac3b617da4088a741253591bd4120720c10be1dca43190655a589be9"),
    ("semantics/Rsx/FromDedukti/batch/PassA.lean", "ddc964be7b2ea09fc61f0673a25ef35c018b91b8f511a61e8c158bfb33967ba4"),
    ("semantics/Rsx/FromDedukti/batch/Sha256.lean", "a00f364670c5a06ad7704a245cee933492e56d7a907045a4c99a6100d34d6dc5"),
    ("semantics/Rsx/FromDedukti/batch/ShapeCheck.lean", "9134e0a0e4cb17117a4b7ed1ef08a72132ee175558aea7b6796719c30fb339ea"),
    ("semantics/Rsx/FromDedukti/batch/Translate.lean", "b12e9b956fe8a5c1ca3efbab1fb087c61fe7f2490d1ab615527a853a6c35fbca")]
}

private def cicFidelity : ReceiptRule := {
  path := "reports/polyproof/COQ-E2a.md"
  q := "58e8e7fd94c57c1a59026c20eef1964b1a6ce444d0b7109ed971a1c6148c6adc"
  libraryQ := "af26a05903f6c78dcf047b349da63416af5a4e05b9b3def81913a47e75a3af97"
  toolQ := "a50129d010a80c8f2003cddef370a34434d45f99f03c5fc38d0fc503331b20b7"
  marks := [
    "same 635 serialized target declarations",
    "| Total | 692 | 658 | 34 |",
    "0a733bf4dbda28458fe7587af053d312c94312a0f3a5772d8781450f17a1f9ea",
    "350 admitted theorem rows without a forced equation",
    "four specialization entries",
    "All nine changed-class controls were refused"]
  readSet := [
    ("reports/polyproof/COQ-E2a-admission.tsv", "8a51a76dfc629f334d1a0ee49c8ee3b161c453a633e098429607811fb02e29a8"),
    ("reports/polyproof/COQ-E2a-levels.tsv", "829c6d6bb130d70556b373ab10ecc81de39ec7481187058365841b306c3bc289"),
    ("reports/polyproof/COQ-E2a-rules.tsv", "45fe2a1980c80ec6b738bd76bd2a9898fad87328d87c962a75f66dffb0d49c4a"),
    ("reports/polyproof/COQ-E2a-controls.tsv", "6167eca3fb2a1c7bbda1dec5bfb0b1e0dde555a119f3786e0c57c485acf5ae2d"),
    ("reports/polyproof/COQ-E1.md", "d1f91f47be8f3a58ae2460cc0e59b70d7fb8765efb480de422e2d3d7ab7e68ab")]
}

private def level1ReadSet : List (String × String) := [
  ("lean-toolchain", "6faf6530819a0bc6d6092a2d9b974ea8e8adfec955d0e51e02e1f82734264d14"),
  ("reports/dedukti-web/Level1.lean", "19a091506a738f9ac8b7c3a0bf1fc70252ca755b72016fc658e7d0e34165a777"),
  ("semantics/Rsx/FromDedukti/Layer.lean", "8b4d4e70d1cbc2dfc6aa33dcce1944b43a87c1d8ac0fe576565147b8ef04e351"),
  ("semantics/Rsx/FromDedukti/LayerLower.lean", "9b99a33f0515f5657c8f1f29749daeaeeec251519ea8579f01fcee03b91e1659"),
  ("semantics/Rsx/FromDedukti/Lower.lean", "52f696d71bb39013622bf13dd327333d88f10acd7d6ccb363554a88ada9f6486"),
  ("semantics/Rsx/FromDedukti/Reader.lean", "0e108d34f5c9b382bafdeba3b74817023e44365830461e85f66a8035b11e168c"),
  ("semantics/Rsx/FromDedukti/Reference.lean", "34ab4c127862ca230f036da3a2ffa5ceeb72bab50edc0ad46c96990904ea4c63"),
  ("semantics/Rsx/FromDedukti/batch/ByteReader.lean", "9054c9f4225086169ce782a9d7b6c636b82c4a172f8e269372d8e020c8ed752d")]

private def dkGrammar : ReceiptRule := {
  path := "reports/dedukti-web/receipts/dk-grammar.tsv"
  q := "906efa87f22ac1e7acd6bc5de3dd979ee1bca052be2b6b0e6e0186b8b330f4df"
  libraryQ := "0ec36d2e5bedec892f1b3e270b2baef8b8ff3e11e0030ac62f5b1dd0c431e090"
  toolQ := "15d0e677338e5149f58eded0337dd9b569532321b31bf6f1ab36ca0a6a96492f"
  marks := ["records_q\td65dc464a6d1064abbcb514ef29a352c4c402a8fc555285411d094c0009e09ef",
    "result\t22/22 records, 11/11 E1 witnesses, and 4/4 E1 mutants",
    "controls\t38 E0 refusals and 7 E1 reader refusals",
    "premise\tGlobalWf"]
  readSet := level1ReadSet ++ [
    ("reports/dedukti-web/LEVEL1-GRAMMAR.md", "f3f4c8f97d1f1bcb7d11faea4b05d4091ab5e83bc3fbb8a4d2190d8148656868"),
    ("reports/dedukti-web/level1-grammar.recipe", "1d7554f365bba17633881a7d65834d500f8cf62674469cfdf004acf86aafe001"),
    ("reports/dedukti-web/receipts/a1-grammar.log", "2ad4d7f7fafb192360ae0fa2743e833ac5c8fb64e83e9a344df2f90909310247"),
    ("reports/dedukti-web/receipts/dk-2.7-grammar-tools.sha256", "15d0e677338e5149f58eded0337dd9b569532321b31bf6f1ab36ca0a6a96492f"),
    ("reports/dedukti-web/receipts/level1-binaries.sha256", "d5396754cae0919937e414a729a326764c93d3836f39bc4f43b0429ee5bb9ebb")]
}

private def dkDirectives : ReceiptRule := {
  path := "reports/dedukti-web/receipts/dk-directives.tsv"
  q := "70f7590d8d592b63e3ff5db8c2100714b21392ac6daca645b9f7544790deb01b"
  libraryQ := "5bc6b0dfcf34b0aa8c86d7fbdf8d43878ca9c7eef3d16742950e5bbca99e0d65"
  toolQ := "944d0c90d603b34b935334d9da6f83aa527b6da350675f6c6d80b63dfee9402c"
  marks := ["records_q\t6c149f5eceada3e734b050d3827df7e98df179a637f30e0f1b8ae59570dcd5f8",
    "result\t8 query forms, 2 module directives, and 2/2 E1 witnesses",
    "controls\t6/6 syntax controls and 4/4 E1 mutants",
    "premise\tGlobalWf"]
  readSet := level1ReadSet ++ [
    ("reports/dedukti-web/LEVEL1-GRAMMAR.md", "f3f4c8f97d1f1bcb7d11faea4b05d4091ab5e83bc3fbb8a4d2190d8148656868"),
    ("reports/dedukti-web/level1-directives.recipe", "575102a2908c332d96a4af3f7c39b581f3432d057c48cd9d5c673776dcb70144"),
    ("reports/dedukti-web/receipts/a1-directives.log", "60002e920cd02703ed7b0967d9caf0642f6b5e35128a1427ed25d9c79132823d"),
    ("reports/dedukti-web/receipts/dk-2.7-directives-tools.sha256", "944d0c90d603b34b935334d9da6f83aa527b6da350675f6c6d80b63dfee9402c"),
    ("reports/dedukti-web/receipts/level1-binaries.sha256", "d5396754cae0919937e414a729a326764c93d3836f39bc4f43b0429ee5bb9ebb")]
}

private def lambdapiGrammar : ReceiptRule := {
  path := "reports/dedukti-web/receipts/lambdapi-grammar.tsv"
  q := "0904a74ab5103bf08bd7d03d7d63969b83cbbb925ff2fd74ed6d736ee6943c4f"
  libraryQ := "5026cdebda853e4598de2aed885234e451c2c711cbef516c458aa7cca1daf5a7"
  toolQ := "2bad72856c1fdd36b8d67f82e9e27063cb6abca2421e857c83c2fa1334741a7b"
  marks := ["records_q\tbe9bfbf37cc74526af5d74469f0a41a6cfbaad998abcf668f046ca911ddefe38",
    "result\t6/6 records, 6/6 E1 witnesses, and one higher-order rule",
    "controls\t4/4 E1 mutants, associativity refused at source, commutativity refused at export, AC refused by reader, escaped import refused at E0 and reader",
    "premise\tGlobalWf"]
  readSet := level1ReadSet
  readManifest := some ("reports/dedukti-web/receipts/lambdapi-grammar-inputs.sha256", "06cdc70141ca7ed8f2bdbc80f075b8a8a0b2458941ae6fda297e6cd6b95a4f0b")
}

private def globalWf : ReceiptRule := {
  path := "reports/dedukti-web/receipts/global-wf.tsv"
  q := "8c6709ea6b7030184dd53493c1b3eafd6377ec19349e59fe748cfd84bb8bd8b7"
  libraryQ := "8b4d4e70d1cbc2dfc6aa33dcce1944b43a87c1d8ac0fe576565147b8ef04e351"
  toolQ := "34ab4c127862ca230f036da3a2ffa5ceeb72bab50edc0ad46c96990904ea4c63"
  marks := ["premise\tGlobalWf for the theory of each Level 1 witness and composition claim",
    "result\tRule typing and product compatibility are assumptions at the attachment boundary"]
  readSet := [
    ("reports/dedukti-web/LEVEL1-GRAMMAR.md", "f3f4c8f97d1f1bcb7d11faea4b05d4091ab5e83bc3fbb8a4d2190d8148656868"),
    ("reports/dedukti-web/Level1.lean", "19a091506a738f9ac8b7c3a0bf1fc70252ca755b72016fc658e7d0e34165a777"),
    ("reports/polyproof/DEDUKTI-HOL-C.md", "6925aa3c5c485effddbe79ec6a42da9ad43dc5e1fb86f5cb05c5eeb108c560b0"),
    ("semantics/Rsx/FromDedukti/Layer.lean", "8b4d4e70d1cbc2dfc6aa33dcce1944b43a87c1d8ac0fe576565147b8ef04e351"),
    ("semantics/Rsx/FromDedukti/Reference.lean", "34ab4c127862ca230f036da3a2ffa5ceeb72bab50edc0ad46c96990904ea4c63")]
}

private def setTheory : ReceiptRule := {
  path := "reports/dedukti-web/receipts/set-theory.tsv"
  q := "0af2b4c1b9612274465a0d64f6d16712767038b24170e0d1e5d9f7c7a8556278"
  libraryQ := "85ea70c30a7d11805f6d89454cfeff423f6af0c2c70b75973c08a29274cb6790"
  toolQ := "0577b1874d80b3e35a557e81dbb663543b6959268e722c8625e9a44e68e49c27"
  marks := ["records_q\t32e5d8f740806bb18d09ef1ec0ce14727abac1a52f52481ee75f0ebff26d50b8",
    "result\t85/85 records, 18/18 E1 witnesses, including 3 definitions and 15 theorems",
    "controls\t4/4 E0 and 4/4 E1",
    "premise\tGlobalWf"]
  readSet := level1ReadSet
  readManifest := some ("reports/dedukti-web/receipts/set-theory-inputs.sha256", "3a61f60d6b431cb92b23b4712ddbaf6c27e03f3d3a9d6c43f5d11e970c38ca52")
}

private def martinLoef : ReceiptRule := {
  path := "reports/dedukti-web/receipts/martin-loef.tsv"
  q := "05b7cd1d5775ea72010bb0cdc0ce1a1cf2c727056d63b18a594623d9d7998a63"
  libraryQ := "2d0c22af87e7000354645da6ad2b4bfa422f79d04cee949e5d5b3fd6c4852663"
  toolQ := "0577b1874d80b3e35a557e81dbb663543b6959268e722c8625e9a44e68e49c27"
  marks := ["records_q\t4eaac642f6461cc28106280b9376dece6ab6252d6569f88e87fc2a66eef1930f",
    "result\t56/56 records, 8/8 E1 definition witnesses, six named proof terms in the core",
    "controls\t4/4 E0 and 4/4 E1",
    "premise\tGlobalWf"]
  readSet := level1ReadSet ++ [
    ("reports/dedukti-web/LEVEL1-GRAMMAR.md", "f3f4c8f97d1f1bcb7d11faea4b05d4091ab5e83bc3fbb8a4d2190d8148656868"),
    ("reports/dedukti-web/cttdedukti.recipe", "c768dab8ae6fb7adf620c0a9dd9640d90cff192b574b65146f2972d964cc6bf2"),
    ("reports/dedukti-web/level1-attach.recipe", "b9b883811b05de138dc4c3a6a1a7bdd14e3b71a67ff1e6ec4bb808b21005d799"),
    ("reports/dedukti-web/receipts/mltt/a2-mltt.log", "8dd021228de3349071408e5bc3b3c22bee91611698264ee4db9ce1a73e37bdb7"),
    ("reports/dedukti-web/receipts/mltt/modules.sha256", "2d0c22af87e7000354645da6ad2b4bfa422f79d04cee949e5d5b3fd6c4852663"),
    ("reports/dedukti-web/receipts/mltt/records.sha256", "409c067ce5c35f9617f63d7131d0ad22ac5438deed28fb0683e8e84536d3d695"),
    ("reports/dedukti-web/receipts/mltt/summary.tsv", "ebfd4798233ccea7c5c839ef34ff93feae7cbd913e42a0274deefb335cef71a0"),
    ("reports/dedukti-web/receipts/mltt/tools.sha256", "0577b1874d80b3e35a557e81dbb663543b6959268e722c8625e9a44e68e49c27"),
    ("reports/dedukti-web/receipts/mltt/witnesses.tsv", "31fd8875e235f8db719d743dc4605d699dfdbcc70e1af0bb344d81d83f27ce08")]
}

private def jsScion : ReceiptRule := {
  path := "reports/import-js/r15/graft-replay/js-scion.tsv"
  q := "3de43bc4cc76469af60d1294d6f0d63c80b5b893cc04d727918d6bc975ca986c"
  libraryQ := "68cbfc2543c05576a302bdb7b83687b76b54f4530f3e2db3440ba91ed5109efe"
  toolQ := "b4b6f85653dfab692da671523cdc08e21adc4d5cd8e58350f40725a94ea44675"
  marks := ["result\tJ1 1061/2998 admitted and 1937 named refusals, J2 546 executable, J4 32900 equal verdicts",
    "closure_q\t54002a5623bf39d730bee2aed8138cfa3a7128791c4643a124f732755bd637b7",
    "proofs\t113/113 proofs and 211/211 mutants"]
  readSet := []
  -- The historical receipt is bound above. The replay also checks the store with digestFileIO.
  readManifest := some ("reports/import-js/r15/graft-replay/js-scion-graph-store-inputs.sha256", "ff3ca58692b3f73617c04250bdd9b76d8bfc19c8fe3a19f7f9a1bd5c856c8f17")
}

private def holBridgeOpentheory : ReceiptRule := {
  path := "reports/dedukti-web/receipts/hol-bridge-opentheory.tsv"
  q := "811e05d41a1fd5393cbe7d3432acdf6b797e86215713872ed08dbcf9dd13e489"
  libraryQ := "5ce4e8dc08342d9f92a144f99902eca765b51245bdae35bb51180f5d77015596"
  toolQ := "9c0bc31c374fc01c744c11f338819dd88b2c3f388e35d66a53ad95040c1647b7"
  marks := ["source\tHolide 36c373f78d66e6f8f5b2d1efe95a1a240ba8c8ad and OpenTheory 7a51b62",
    "translation_job\tgraft-hol-bridge-opentheory-law-20261211-031108-59320",
    "checker_job\tgraft-hol-bridge-opentheory-law-20261211-031108-59320",
    "result\t47/47 source records, 2/2 E1 witnesses, 3 source theorem bodies",
    "declarations\t182 con-leche and 180 Lean4Lean verified declarations",
    "controls\tboth kernels refused the wrong proof for axiom_2Dextensionality.thm_5",
    "records_q\t51247a406b68a64890117cf699a156b382dfb72d3d94efb8d30523bb073ba8f7",
    "stream_q\tafae3612343734df50a0ebd6f41e4c97c4f63779f6140aa828761dd318eca6f9",
    "premise\tGlobalWf"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/hol-bridge-opentheory-inputs.sha256", "a83ac4ac013add3a8b17d0d71438c5daf24f9998551efcfede23da66e6e6feee")
}

private def holBridgeIsabelle : ReceiptRule := {
  path := "reports/dedukti-web/receipts/hol-bridge-isabelle.tsv"
  q := "8ad64884b4abc277d8beeaf1e98bdeadaf3d9db2f34482fd1553dfeba75842df"
  libraryQ := "0696d1c98c2d537f6c1c9f42744f076bd1a6364c3ce2405f266ff292f6261d3e"
  toolQ := "ff8ce5e8a8bb559b4411fe825c75d67feca3db668e6300fa043b9bcff943ea58"
  marks := ["source\tpredicativize 3aeccde8a1b388540448a6c8ffd0e4ab5c200730",
    "translation_job\tgraft-hol-bridge-translation-r9-20261211-025150-66504",
    "checker_job\tgraft-hol-bridge-dual-20261211-025840-32133",
    "result\t12/12 source records, 1/1 E1 witnesses, 12 source theorem bodies",
    "declarations\t64 con-leche and 64 Lean4Lean verified declarations",
    "controls\tboth kernels refused the wrong proof for isabelle_sttfa.mp__thm",
    "records_q\tf849731e8bb0225dd86e22c3548338cbac406cc22c8a83a75994da34da836af3",
    "stream_q\t222a447de0a7a15ba3ad2546f300d5a4d85b049cc05f23013ea6200dc107349f",
    "premise\tGlobalWf",
    "upstream_archive_q\t7e08aed3d96d5369af259e04fb2307e073f39f737eac893309a5d715dfd32f8f"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/hol-bridge-isabelle-inputs.sha256", "57a4a15a3a447dde0f02c123bf6df89fd6cdecf1d7c2e141bad3a7b7eb8e8e41")
}

private def cicBridgeMatita : ReceiptRule := {
  path := "reports/dedukti-web/receipts/cic-bridge-matita.tsv"
  q := "811066d93d06e20f3ed213980a0a2781524fa3db705efa6ed73ab64f33774709"
  libraryQ := "ef41348ecd4f209ab1a292f1abd592c772042ea0486b67b48ff184c93267ee52"
  toolQ := "f7558376875cf3d88e5eba3ce90fa3d2c1752fd212c7d9ce4da0bf331e5ce5ea"
  marks := ["result\t25/25 constant and law pairs bound to checked target declarations",
    "declarations\t289 con-leche and 289 Lean4Lean for nat, 8562 per kernel across 32 modules",
    "controls\t6/6 refusals from Matita run8",
    "bindings_q\t5499ab25bbf31b3bd88ae538deb2ab68f2f2a84b8d287ec9ae4bc28c8d9d8503",
    "stream_q\t053d78d018174dc6be1d3d964ee32cc50770cb78b5290d00cae9a9824ba0fc2d"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/cic-bridge-matita-inputs.sha256",
    "d3921cef8dff5645b5ae664f0725d6d1d0831662e31fbd0103135166a43e2847")
}

private def cicBridgeMathcomp : ReceiptRule := {
  path := "reports/dedukti-web/receipts/cic-bridge-mathcomp.tsv"
  q := "c5353d73cdea2537e1c999bfb88413aaa16284e0eba28d1c2199d1568b7717ba"
  libraryQ := "186356686ce48885774636267bd83a393376efdcd08c44ff464e7904c341d1f4"
  toolQ := "ce2813b7bdbba7c255dd0348c25d0a4caeee8d9421177e5d92750eee2475c426"
  marks := ["result\t3/3 MathComp-owned olift laws bound to checked targets",
    "declarations\t26 con-leche and 26 Lean4Lean verified declarations",
    "controls\t2/2 wrong-law pairs refused by the constant and law join",
    "stream_q\t53d64f0ffa0e07f27cffac0c74a55865c4df9eb4b084982890d4a0eb356c4c30",
    "checker_verdicts_q\t5dc20d30a88cd875b3ef16bb70dec5f6836c3efad38dd3c2b096dcf166feb2be"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/cic-bridge-mathcomp-inputs.sha256",
    "4e008e70c0753171b5be5802276920922b37d365e0f66144157cb44de66d817d")
}

private def wholeCoq : ReceiptRule := {
  path := "reports/dedukti-web/receipts/whole-coq.tsv"
  q := "01b1b85da621ed9f236a452dffa5608bd812916f233cd08e48bf01e86b17b47d"
  libraryQ := "59be1f4acbbddfcf97d1c9e618c6c88743f296902797a970b67afb1e6c59b9a4"
  toolQ := "6364c22c41e4f3adc23fc9b3cb8c310c58adc2e7234a36b7542b3e7bd45b01ec"
  marks := ["source_partition\t562 modules, 545 exported, 16 CoqInE refusals and 1 producer timeout",
    "join\t67768 producer dependency edges in strict order, 91557 declarations in the checked root join",
    "admitted\t67303 dual-checked, 24254 named in ten classes, 0 unchecked",
    "axioms\t67058 empty, 245 nonempty: Quot.sound 225, propext 193, Classical.choice 152",
    "controls\t19/19 class3 and 4/4 late class4 refused by both kernels",
    "admitted_targets_q\t961255b4640fb7c0b130dad60d5f50905fcf4e666895023a24ee4ad039421022",
    "verification_q\t4874aebfbce6df1786c201dfc6a79d763799cca367462a4bc9992bfc7afa41c4"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/whole-coq-inputs.sha256", "671570683e559c45c862a5cc4984103849edb4f9d50344984ec639c2af019428")
}

private def recordKinds : ReceiptRule := {
  path := "reports/dedukti-web/receipts/record-kinds.tsv"
  q := "d33f2c84b00a6763d1b2f9f967378794540d31c8bea7e638852ab916b0ff59b8"
  libraryQ := "f2cb0aa119dde128580a7c880b48542e413eca22e3d414d4487dd6c44f0d409b"
  toolQ := "3041c342d87ac44393cac2f19342cbca1e5ffff79f6d97cf5f3b34a6ee8377c9"
  marks := ["result\tone definition and one theorem witnessed, one named checker refusal",
    "controls\t4/4 E0 and 4/4 E1",
    "records_q\tf8b6431b84091e70c948386cc77b95b5ef8d9f6ca5b4b93080f9f4b20028246b",
    "premise\tGlobalWf"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/record-kinds-inputs.sha256", "4e6eb08d387fc29628884dc5c8a9b22bad46354f91654524e4c36ab58c7a7772")
}

private def exporterStatuses : ReceiptRule := {
  path := "reports/dedukti-web/receipts/exporter-statuses.tsv"
  q := "fa9202dd38f4dc67e5437c55f7b4bc52b79752dd92766a48c34ba1039593076c"
  libraryQ := "d90336752983ebdefc28432cc2a434481287d0ab70fcbadcf4ba11becaa3af42"
  toolQ := "4a190db29ac6673b0a2a4da0880db9b579a9692af2d99f7ec0d8bcbf7d875f8f"
  marks := ["job\tgraft-exporter-statuses-20261210-230459-75705",
    "result\t30 exporter rows, 25 attached and five named refusals",
    "records\t787832 admitted, two refused, 379/379 E1 witnesses",
    "controls\t4/4 attachment controls and 4/4 exporter status controls"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/exporter-statuses-inputs.sha256", "2281735cb694be1a127aa1f38a98e0fcac0f0385bd8111baea4447ef47f0f520")
}

private def nativeHol : ReceiptRule := {
  path := "reports/dedukti-web/receipts/native-hol.tsv"
  q := "778df6b117eb6631959e7cb7c25e5ce91d08a83f275cc9b342d028468cffbf94"
  libraryQ := "7e5d25686e1cd35d7168e1c723d3ba906b14a691eebb0189ef9deeeeb77c040c"
  toolQ := "5b38b89d8d8bba0fbd959daf711ed7751cfd3c8daeedb22d7fbeda69e3f5456e"
  marks := ["result\t2206/2897 native HOL Light theorems accepted by con-leche and Lean4Lean",
    "refusals\t691 named, 465 no_rule and 226 no_type",
    "controls\t5/5",
    "census_q\t46234fac8c4fe7d5ec536f21713565de3f179ac00f2320675f3ed181758c7624"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/native-hol-inputs.sha256", "b0af87c3e0cfdef45a3d74c23ea4aef3b8d02e7c6f726ff1fa179516652febe7")
}

private def attachSat : ReceiptRule := {
  path := "reports/dedukti-web/receipts/attach-sat.tsv"
  q := "afa4a6f6c6bb247fd4a09e11aa39527f92507490e67081f9c075fe198c0793f5"
  libraryQ := "4bd2fb66bab533295b6896c87256cb166cb759abe82e627b4218e332013eb94c"
  toolQ := "f279bc86ee5ccb11ba76b5f53f2adfa718476007720005bdc40a444463aebedf"
  marks := ["job\tgraft-a2-class-witnesses-20261211-035355-92414",
    "result\t933/933 lrat2dk records, 24/24 witnesses (18 definitions, six theorems)",
    "modules_q\t88d66a8e0263948c92af8813b43e0db1edf4c70c5a61e900214fe47f7f851941",
    "records_q\ta28a9235c3fa6b01a9b1d4f0b68446fafbba34c4cd741a0b79b4e17e7bc110e0",
    "theory_q\t9179a4c9cf3f5f3132b19fcc2758f80463fbec44b9d5572874a6e7d2767a63e0",
    "controls\t4/4 E0 and 4/4 E1",
    "premise\tGlobalWf"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/attach-sat-inputs.sha256", "5cecfcfa376a762cbd30912fd36c60111fe1f78d5e67a098ff7927629f9379a6")
}

private def attachHol : ReceiptRule := {
  path := "reports/dedukti-web/receipts/attach-hol.tsv"
  q := "5c2cf7f2606a44a1f1687ab3abe88b44f02e9758d54fa82e614bd514a35238e0"
  libraryQ := "5ce4e8dc08342d9f92a144f99902eca765b51245bdae35bb51180f5d77015596"
  toolQ := "7121876c79c183b042775b456b7ce8e4956a748a819fed013151c9278c9c2ff7"
  marks := ["job\tgraft-hol-bridge-opentheory-law-20261211-031108-59320",
    "control_job\tgraft-a2-class-witnesses-20261211-035355-92414",
    "result\t47/47 OpenTheory records, 2/2 witnesses (one definition, one theorem)",
    "records_q\t51247a406b68a64890117cf699a156b382dfb72d3d94efb8d30523bb073ba8f7",
    "theory_q\tc71cfcd6e1ba95eca7505573a2f3bf04735a92990b212ea43f293299dd41cd82",
    "controls\t4/4 E0 and 4/4 E1",
    "premise\tGlobalWf"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/attach-hol-inputs.sha256", "2b46ea923abcbf4e3407db8e62b9ed5e43c94704a5f903dfc32d45de05a604dd")
}

private def attachSttForall : ReceiptRule := {
  path := "reports/dedukti-web/receipts/attach-stt-forall.tsv"
  q := "6e027455bfe7f7c88b07336373f9586fc62e940ca0b71290b31a103a0e7e389f"
  libraryQ := "aad836b3866ff298632f7ec0b719ad241b0d563887719b4f6ad16a8166b7b426"
  toolQ := "cfe8c4a8e5bd849ca3610e70883a9f2ceab0085cdae251520b329cf44c074bbb"
  marks := ["library\tL04_sttforall",
    "source\thttps://raw.githubusercontent.com/Deducteam/dedukti.github.io/48c97b8248bf58df85519cb29831b193a4831185/data/libraries/sttforall.tar.gz",
    "control_job\tgraft-a2-class-witnesses-20261211-035355-92414",
    "result\t319/319 definitions, 24/24 E1 witnesses",
    "checker\tdkcheck-2.6.0@b828866d2163bb1caa77ef53881f1566da51d2e6 d56c54b350d90b34201bbf49275a9fdb8b20592720342848146f92297501b970 accepted the library",
    "records_q\tae2bfe4391772902d023eefa1dc905ad943672479a7eff8d06e19a44570fbf4e",
    "theory_q\t46e3e7bc100f1f3828ccca61020a0b39e12a47e882069dc20494a0a584035d45",
    "controls\t4/4 mature Dedukti and 4/4 E1",
    "premise\tGlobalWf"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/attach-stt-forall-inputs.sha256", "205b33a01c4bc68a9ba2c538a265cdf9365621d104828d0fd092c381d02178d2")
}

private def attachFirstOrderModulo : ReceiptRule := {
  path := "reports/dedukti-web/receipts/attach-first-order-modulo.tsv"
  q := "9aea861c6b3eb169f6607ce847f1227c1edfc1062ed8ed0259e919e06112428c"
  libraryQ := "c4df7127823cef0c8bcb835cded48fb4bc414b7ab84637fc25bbc16e59abf82b"
  toolQ := "244c9917c7d92fbd95cbb4d8a06feb41058e10296fe9a8c42811121bf98c39fe"
  marks := ["library\tD23_gdv_tstp",
    "source\thttps://codeload.github.com/TPTPWorld/GDV/tar.gz/29c37af708e35f1bf28828c13fb657fd19198037",
    "control_job\tgraft-a2-class-witnesses-20261211-035355-92414",
    "result\t18/18 definitions, 8/8 E1 witnesses",
    "checker\tdk-2.7@d73a00d04766a7b0ed44f8c00834eb908662a50e 4c457c315c3a8330b2700abfcdf7688b2bd8ae27a0ce7617d13feb291ea39f7a accepted the library",
    "records_q\t4c22cff9382acf23525f8ecfd03ca412889e76410a42e3fba17cfcca31ea35f8",
    "theory_q\t22f3f5f56fdecdb73f3c290fc28780d49e085f9f061ff120f73e633cffc81ad0",
    "controls\t4/4 mature Dedukti and 4/4 E1",
    "premise\tGlobalWf"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/attach-first-order-modulo-inputs.sha256", "f6e185bac9aba932bbb26ceeafe54962abde281aa5718e8bec6a90b269e873c2")
}

private def attachSmt : ReceiptRule := {
  path := "reports/dedukti-web/receipts/attach-smt.tsv"
  q := "91a1033bb822705bdcd7ed1e5012777f01d1ec28f001bc1c3ea25e4ed9164449"
  libraryQ := "2976504b058bb001829f3ddd92bea763f1bc8ef5bd162abc1420c7e5de5e0344"
  toolQ := "ee6ba74c4b35f09db0cc6029d8375d27cbf597b2d558257c3fe0a7babd34f2bb"
  marks := ["library\tL07_verine",
    "source\thttps://raw.githubusercontent.com/Deducteam/dedukti.github.io/48c97b8248bf58df85519cb29831b193a4831185/data/libraries/verine.tar.gz",
    "control_job\tgraft-a2-class-witnesses-20261211-035355-92414",
    "result\t139331/139331 definitions, 24/24 E1 witnesses",
    "checker\tkocheck-0.4.2@22bfbdfc6d20502589c4c53369cf76ebcb1b8178 40d93016398954d58d032b18fcee350f54c45e06dfaf8aba2fee34b7287092da accepted the library",
    "records_q\tdcc100af3825d7b657a4ca88f33e04656507809bff036b1b6b75c9d821fd226e",
    "theory_q\t9b34c22b00e811e03ef83d5cad98de5aadd964355af1cd5cec21a9ae744472b6",
    "controls\t4/4 mature Dedukti and 4/4 E1",
    "premise\tGlobalWf"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/attach-smt-inputs.sha256", "e4f7b968f7d4dd1030fb779941e4a29a1e889bc014800de8b9f592786ea29581")
}

private def attachHolSubtypes : ReceiptRule := {
  path := "reports/dedukti-web/receipts/attach-hol-subtypes.tsv"
  q := "5ed49be7e456aa02181d303dc68af83016976bbf9f672463fea2a4d7e3ac95b3"
  libraryQ := "02128823a25c1b45c75eac9f655b46f786a8d7bb9d40ae2ac9891cdaa769c0f6"
  toolQ := "e56794db82feebb33e30b1c4258e8d0dc208246976b7f9ac9897913bfa0a437f"
  marks := ["source\tpersonoj c740220ed432aee628ce7d7898c863dcb23042d9",
    "source_job\tgraft-personoj-source-only-20261211-031330-80949",
    "reader_job\tgraft-attachment-kinds-cli-20261211-033428-83689",
    "control_job\tgraft-a2-class-witnesses-20261211-035355-92414",
    "result\tLambdapi accepted ten source modules, 31/31 records, 24/24 witnesses (23 definitions, one theorem)",
    "export\treader canonicalized escaped module identifiers, Dedukti refused raw export directive with E701",
    "controls\t4/4 Lambdapi, 4/4 Dedukti and 4/4 E1",
    "premise\tGlobalWf",
    "records_q\t436b9e710cd55efb9164420e1f60a4634f8f57a19e6acf94e80194cc42c4e867",
    "theory_q\t564f4d3fc20b60b06bf626461b15d801b6e54fe85fb79313565fbf329d2f56f3"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/attach-hol-subtypes-inputs.sha256", "7f5af559ffc178db2586adc2eb6de9971cfab6f9b176e16a636dacdda209f73a")
}

private def reverseDedukti : ReceiptRule := {
  path := "reports/dedukti-web/receipts/reverse-dedukti.tsv"
  q := "770342798cc8d9a254ecf6abcdf54e27eb5e5cf3ff29f49551a5d54e75088036"
  libraryQ := "2bcb0bf2fc6adad18f10d8b3c1d37587e1d7397aa8219dd40a1e1cfd8022e41a"
  toolQ := "187861e27570fdd2b403fc3b8211ccabebcda700f5b76c4fb102d3ac438e10e5"
  marks := ["result\t386/386 native HOL proposition definitions, 6/6 Mathlib theorems and 10/10 core theorems",
    "identity\tboth checkers accepted and both statement and value q matched on read-back",
    "controls\till-typed export refused by both checkers, well-typed changed export refused at q comparison",
    "layer1_build\t6a05038e2662035cc3439dce09f6eedb933db6a0",
    "layer1_runtime\t77c0edac80bbdec137d543aea046f2d62ecc3baa",
    "mathlib_runtime\tfb66ab7c5d28c0087a91faea5aca5fb40f6359cd"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/reverse-dedukti-inputs.sha256", "21c854988034bed34418579b23aa574cba0ebc5c8fca66ab3a8ef517703e2024")
}

private def attachCicUniverses : ReceiptRule := {
  path := "reports/dedukti-web/receipts/attach-cic-universes.tsv"
  q := "1ca31239ba84bd415297446fb7ad040f819fc6aca6aa977682186f709f84922f"
  libraryQ := "e863cc7bd30a466a60f401464a60edaf0fcf56dd8c38a01cbbdf5930171cfc8e"
  toolQ := "83b8917cd92dd744dac9477f214c845df83c791b9349cec939f4788f247137b0"
  marks := ["source\tMatita arithmetic archive at 48c97b8248bf58df85519cb29831b193a4831185",
    "upstream_archive_q\tef41348ecd4f209ab1a292f1abd592c772042ea0486b67b48ff184c93267ee52",
    "job\tgraft-matita-cic-interpreted-20261211-043554-95144",
    "result\t356/356 records, 24/24 definition witnesses across universes, logic, relations and booleans",
    "checker\tDedukti 2.7 accepted all six modules, including Matita natural arithmetic",
    "controls\t4/4 E0 and 4/4 E1",
    "premise\tGlobalWf",
    "records_q\t454f8c807d8f2ec32325e9fbf783f615ea73d86e9f8a3179df28c27f55a8a5c5",
    "theory_q\t187ed2e2f8fef43d1f49cd055c53a723c2061a605c60eb65c5b5fbafec6c4140"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/attach-cic-universes-inputs.sha256", "a1d54dcf11cc7aa1ae5db169938e4f53bdef3e783ce44505e98758dd0af390e2")
}

private def graphStore : ReceiptRule := {
  path := "reports/dedukti-web/receipts/graph-store.tsv"
  q := "73c7f5b1a3b249a49aed5cc7787b0a9cfd59c563748b4c6b1793d8a4f4dbff74"
  libraryQ := "7e5d25686e1cd35d7168e1c723d3ba906b14a691eebb0189ef9deeeeb77c040c"
  toolQ := "471c70ed3269238411f867e4383fa4c77a14da969d447476cd2e5deab45d8ecb"
  marks := [
    "whole_occurrences\t7719765",
    "whole_statements\t1041624",
    "whole_edges\t1188117",
    "ordered_parts\t128/128",
    "incremental_fresh_edits\t7/7",
    "planted_refusals\t7/7",
    "gmap_10000_keys\ttwo profiles, three orders, same roots",
    "differential\t38972 rules per cut, Lean = Python = Soufflé, 34199 -> 30189",
    "whole_insert\t62 ms, 42 new gnodes, equal Fresh",
    "whole_withdraw\t611 ms, 80 gnodes read, 0 new gnodes, one head lost, equal Fresh",
    "restored_revision_q\t6122bb147ef47c74e6251097d810dd484cfc3161c4633e3d154c67271f61a580",
    "whole_database_bytes\t1287315456",
    "whole_bytes_per_edge\t1083"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/graph-store-inputs.sha256", "17fd1ba098f5a9c832cf4495c076b924af4385e85d52e598f372adf7e9046954")
}

private def holTheoryReturn : ReceiptRule := {
  path := "reports/dedukti-web/receipts/hol-theory-return.tsv"
  q := "7031e1dcb20aca0df1c2a0f879c5fd4ea00475a1fb650f33f1b6502b4e772cb2"
  libraryQ := "dc66b0b0df092746a4b66298bb47b08011b6550f503b58a259051ec6bdf51bbd"
  toolQ := "036695c14ea82377a21c5761123e64932073adc58bce1011f380da2535e87631"
  marks := ["eligibility\t129 E2 overlap rows, 383 candidates, 13 strict rows, 16 encoding-aware rows",
    "result\t2/2 equal E2 native statement q, Dedukti and Kontroli accepted",
    "controls\tchanged proposition refused by both checkers with a typing error"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/hol-theory-return-inputs.sha256", "ce330f5910a4dcf5999117f165b7bfeded307250bd203af44a2f28cc30cb27b5")
}

private def mathlibHolCensus : ReceiptRule := {
  path := "reports/dedukti-web/receipts/mathlib-hol-census.tsv"
  q := "f1f43c5db8a25e55ea65727f390d485f5aec77974b460d4195813f4994611437"
  libraryQ := "c508f723bb98ad9d153998c325ce3656fcf957073b30e2f679f00e4e767c25b9"
  toolQ := "1540687fa01bbe8433cae59845eb2fdcb30f808716c29610a81bfdf2ca42f4b9"
  marks := ["mathlib\tfc4f59e577feb1a4956671bc04ac18aaaf8cd842",
    "scope\t9117 modules (8713 Mathlib-prefixed), 459592 theorems",
    "classes\t33620 HOL fragment candidates, 113664 statement candidates, 312308 outside the statement fragment",
    "pilot_overlap\t25460/25460 identical verdicts"]
  readSet := []
  readManifest := some ("reports/dedukti-web/receipts/mathlib-hol-census-inputs.sha256", "b3d124be25f12ccace06322ceae027ae1d42001dc8c33f8802aa108bd80c6fd6")
}

private def nativeCoq : ReceiptRule := {
  path := "reports/dedukti-web/receipts/native-coq/README.md"
  q := "3a2de3cebd93215cb0bb80f3b14cf3a35160a683f414666ff71594030cac852c"
  libraryQ := "58bff805764de9c55eeecdb92629179b9a987a06995bb83200b67d0a0a66c6f7"
  toolQ := "9c8bf0cdaa0d21703e4e9c71ac0e88e7aa8003d53f1120d58762c616589c9ca8"
  marks := ["accepted all 18,886 transfer roots in both kernels", "| total | 67,303 |",
    "| dependent | 34,828 |", "| no_type | 12,779 |", "| no_rule | 796 |", "| not_bitotal | 14 |"]
  readSet := [
    ("reports/dedukti-web/receipts/native-coq/CheckCoqTransfers.lean", "53e22319b52bff1dce56686b8ee0c5d2db37f548a31eb01a24ae7bc25b4b561e"),
    ("reports/dedukti-web/receipts/native-coq/run.recipe", "268abb5410fd5bfea1371d420b29851bb692450f420d5492bb54e16f22121969"),
    ("reports/dedukti-web/receipts/native-coq/inputs.sha256", "edb5a42edcdd30076e9fb80f1d5ec7edad867dcfffa47c4c11c3a309796c49ac"),
    ("lib/Word32.rsd", "3bc755c7e3c95f9fa7cc3f9b564569795080f09af98e4e488505742df994f334"),
    ("lib/Word64.rsd", "f7dc6c5e6297623d3d2c6afaf0cb26a30691cd6eebd42579d2217fffaa2bcdca"),
    ("lib/Sha256.rsd", "a05f4a7ef30b28b3c5ab51b5e593c2659665a4b98b5ec9450736eefef8bd4260"),
    ("rsdc/elab/oracle/lean4export/Export.rsd", "00736cb6226ce5fb8dbc3ad08e6f1e59288fb8e91d3912aeb4c252c00f0d9f1a"),
    ("reports/polyproof/coq-input-store.recipe", "8f444bae17ed15cae5fab3a3a1d9e25792f88fc0d095dcbebc370fa9836462c1")]
  readManifest := some ("reports/dedukti-web/receipts/native-coq/receipt-inputs.sha256", "5d1e6009c6509685bdf35102766f3a11e4178384ea9713a42dbb691ce6e47b53")
}

private def reproduceGraft : ReceiptRule := {
  path := "reports/dedukti-web/receipts/reproduction/graft.tsv"
  q := "bba049a64b25e94211a8499102970ebb6cb665f256084bcadf2eb7dbcf1fd5de"
  libraryQ := "2ac671bd9a9b539aa4b75b64ebb0e66a7dba5fdbe45b90c87ed0e9bde24af083"
  toolQ := "4ae11efe8e224403a66207aecad6e492f73bfc39db1aeb03cea8e7a781ef0d12"
  marks := ["GRAFT_REPRODUCTION_OK census=30 class_attachments=4 hol_bridges=2 cic_bridges=2 whole_libraries=2 stdlib_steps=11",
    "checked_output_receipts\t27", "verification_controls\t2/2 refused",
    "hol_dual_checked_parts\t128/128", "coq_step18_rows\t91557: 67303 admitted, 24254 named, 0 unchecked",
    "matita_dual_checked_modules\t32/32", "mathcomp_laws_dual_checked\t26/26"]
  readSet := []
  readManifest := some ("reports/dedukti-web/reproduction/graft-replay-inputs.sha256",
    "4ae11efe8e224403a66207aecad6e492f73bfc39db1aeb03cea8e7a781ef0d12")
}

private def ruleFor (condition requirement : String) : Option ReceiptRule :=
  match condition, requirement with
  | "A2", "cic-universes" => some attachCicUniverses
  | "A2", "sat" => some attachSat
  | "A2", "hol" => some attachHol
  | "A2", "stt-forall" => some attachSttForall
  | "A2", "first-order-modulo" => some attachFirstOrderModulo
  | "A2", "smt" => some attachSmt
  | "A2", "hol-subtypes" => some attachHolSubtypes
  | "HOL.B4", "reverse-dedukti" => some reverseDedukti
  | "CIC.B4", "native-coq" => some nativeCoq
  | "D", "native-coq" => some nativeCoq
  | "CIC.B4", "reverse-dedukti" => some reverseDedukti
  | "D", "reverse-dedukti" => some reverseDedukti
  | "D", "hol-theory-return" => some holTheoryReturn
  | "D", "mathlib-hol-census" => some mathlibHolCensus
  | "HOL.B2", "opentheory" => some holBridgeOpentheory
  | "HOL.B2", "isabelle-hol" => some holBridgeIsabelle
  | "A2", "record-kinds" => some recordKinds
  | "A2", "exporter-statuses" => some exporterStatuses
  | "HOL.B4", "native-hol" => some nativeHol
  | "D", "native-hol" => some nativeHol
  | "A1", "dk-2.7-grammar" => some dkGrammar
  | "A1", "dk-2.7-directives" => some dkDirectives
  | "A1", "lambdapi-export-grammar" => some lambdapiGrammar
  | "A1", "global-wf" => some globalWf
  | "A2", "set-theory" => some setTheory
  | "A2", "martin-loef" => some martinLoef
  | "JS", "r15-scion" => some jsScion
  | "HOL.B1", "preservation" => some holPreservation
  | "HOL.B3", "whole-hol-light" => some wholeHolLight
  | "CIC.B1", "cic-fidelity" => some cicFidelity
  | "CIC.B2", "second-cic-library" => some cicBridgeMatita
  | "CIC.B2", "third-cic-library" => some cicBridgeMathcomp
  | "CIC.B3", "whole-coq" => some wholeCoq
  | "C1", "dk-use-items-1-7" => some dkUse
  | "C2", "incremental-graph-store" => some graphStore
  | "C3", "reproduce-attached-and-bridged-libraries" => some reproduceGraft
  | _, _ => none

private def contains (content mark : String) : Bool := (content.splitOn mark).length > 1

private def verifyReceipt (rule : ReceiptRule) (row : Row)
    (content digest : String) : Except String Unit := do
  unless row.status == "checked" do throw s!"closure_status:{row.status}"
  unless row.libraryQ == rule.libraryQ do throw "library_q_mismatch"
  unless row.toolQ == rule.toolQ do throw "tool_q_mismatch"
  unless row.receipt == rule.path do throw "receipt_path_mismatch"
  unless row.receiptQ == rule.q && digest == rule.q do throw "receipt_q_mismatch"
  for mark in row.libraryQ :: row.toolQ :: rule.marks do
    unless contains content mark do throw s!"receipt_missing_claim:{mark}"

private def gitBlob (sha path : String) : IO (Except String ByteArray) := do
  let child ← IO.Process.spawn {
    cmd := "git", args := #["--no-replace-objects", "cat-file", "blob", s!"{sha}:{path}"]
    stdout := .piped, stderr := .null }
  let bytes ← child.stdout.readBinToEnd
  return if (← child.wait) == 0 then .ok bytes else .error s!"missing_git_blob:{path}"

private def decode (bytes : ByteArray) : Except String String :=
  match String.fromUTF8? bytes with
  | some content => .ok content
  | none => .error "closure_invalid_utf8"

private def sha256 (bytes : ByteArray) : IO String :=
  IO.FS.withTempFile fun handle path => do
    handle.write bytes
    handle.flush
    let out ← IO.Process.output { cmd := "sha256sum", args := #[path.toString] }
    let digest := (out.stdout.splitOn " ").head!
    unless out.exitCode == 0 && isQ digest do
      throw (IO.userError "sha256sum_failed")
    return digest

private def parseReadManifest (content : String) : Except String (List (String × String)) := do
  let lines := (content.splitOn "\n").filter (· != "")
  unless !lines.isEmpty do throw "empty_receipt_read_manifest"
  lines.mapM fun line => do
    let [digest, path] := line.splitOn "  " | throw "bad_receipt_read_manifest"
    unless isQ digest && !path.isEmpty do throw "bad_receipt_read_manifest"
    return (path, digest)

private def checkInput (sha path expected : String) : IO (Except String ByteArray) := do
  let .ok bytes ← gitBlob sha path | return .error s!"missing_receipt_input:{path}"
  unless (← sha256 bytes) == expected do return .error s!"receipt_input_q_mismatch:{path}"
  return .ok bytes

private def readInputs (sha : String) (rule : ReceiptRule) :
    IO (Except String (List (String × String))) := do
  let some (path, expected) := rule.readManifest | return .ok rule.readSet
  let bytes ← checkInput sha path expected
  return do
    let content ← bytes.bind decode
    return rule.readSet ++ (← parseReadManifest content)

private def checkRow (sha : String) (row : Row) : IO (Except String Unit) := do
  let some rule := ruleFor row.condition row.requirement | return .error "no_receipt_validator"
  let .ok bytes ← gitBlob sha rule.path | return .error s!"missing_receipt:{rule.path}"
  let .ok content := decode bytes | return .error s!"invalid_receipt_utf8:{rule.path}"
  if let .error error := verifyReceipt rule row content (← sha256 bytes) then
    return .error error
  let inputs ← readInputs sha rule
  match inputs with
  | .error error => return .error error
  | .ok inputs =>
    for (path, expected) in inputs do
      if let .error error ← checkInput sha path expected then return .error error
    return .ok ()

private def isRefusal (result : Except String Unit) (reason : String) : Bool :=
  match result with
  | .ok () => false
  | .error error => error == reason

private def closureControls : Except String Unit := do
  let libraryQ := String.mk (List.replicate 64 'a')
  let toolQ := String.mk (List.replicate 64 'b')
  let digest := String.mk (List.replicate 64 'c')
  let rule : ReceiptRule := ⟨"fixture.tsv", digest, libraryQ, toolQ, ["accepted=1/1"], [], none⟩
  let row : Row := ⟨"C1", "dk-use-items-1-7", libraryQ, toolQ, "checked", rule.path, digest⟩
  let content := s!"library_q={libraryQ} tool_q={toolQ} accepted=1/1"
  let resolve := fun rows => do
    let found ← lookup rows row.condition row.requirement
    verifyReceipt rule found content digest
  resolve [row]
  unless isRefusal (resolve []) "missing_closure_row" do throw "row_removal_control_failed"
  unless isRefusal (resolve [{row with status := "refused"}]) "closure_status:refused" do
    throw "status_change_control_failed"
  unless isRefusal (resolve [{row with receiptQ := toolQ}]) "receipt_q_mismatch" do
    throw "digest_change_control_failed"

private def checkRequirement (sha : String) (rows : List Row)
    (condition requirement : String) : IO (Except String Unit) := do
  if condition == "A3" then return closureControls
  match lookup rows condition requirement with
  | .ok row => checkRow sha row
  | .error error => return .error error

def run (sha : String) : IO UInt32 := do
  let rows := (← gitBlob sha "reports/dedukti-web/CLOSURE.tsv") |>.bind (fun bytes => (decode bytes).bind parseTable)
  IO.println s!"DK_CLOSE sha={sha}"
  let mut closed := true
  for condition in conditions do
    let mut failures : List String := []
    for requirement in condition.requirements do
      let result ← match rows with
        | .ok rows => checkRequirement sha rows condition.name requirement
        | .error error => pure (.error error)
      if let .error error := result then
        failures := failures ++ [s!"{requirement}={error}"]
    if failures.isEmpty then
      IO.println s!"{condition.name}\tyes"
    else
      closed := false
      IO.println s!"{condition.name}\tno\t{String.intercalate " " failures}"
  return if closed then 0 else 1

end DeduktiWeb.Closure

def main (args : List String) : IO UInt32 := do
  match args with
  | [sha] => DeduktiWeb.Closure.run sha
  | _ =>
    IO.eprintln "usage: dk-close [commit]"
    return 2
