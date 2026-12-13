-- provenance: ours (searched: semantics/Rsx/FromDedukti, reports/polyproof; validator for DEDUKTI-WEB-0 level-1 attachment tables)
set_option autoImplicit false

namespace DeduktiWeb.CheckAttached

/-! ## FIPS 180-4 SHA-256 over ByteArray -/

namespace Sha256

private def kTable : Array UInt32 := #[
  0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
  0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
  0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
  0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
  0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
  0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2
]

@[inline] private def rotr (x : UInt32) (n : UInt32) : UInt32 :=
  (x >>> n) ||| (x <<< (32 - n))

private def hexDigit (n : Nat) : Char :=
  Char.ofNat (if n < 10 then 48 + n else 87 + n)

private def wordHex (w : UInt32) : String := Id.run do
  let mut s := ""
  for shift in [28, 24, 20, 16, 12, 8, 4, 0] do
    let nib := ((w >>> shift.toUInt32) &&& 0xf).toNat
    s := s.push (hexDigit nib)
  return s

def digestHex (msg : ByteArray) : String := Id.run do
  let bitLen : UInt64 := msg.size.toUInt64 * 8
  let rem := (msg.size + 9) % 64
  let padZeros := if rem == 0 then 0 else 64 - rem
  let mut padded := ByteArray.mkEmpty (msg.size + 9 + padZeros)
  padded := padded ++ msg
  padded := padded.push 0x80
  for _ in [0 : padZeros] do
    padded := padded.push 0
  for shift in [56, 48, 40, 32, 24, 16, 8, 0] do
    padded := padded.push ((bitLen >>> shift.toUInt64) &&& 0xff).toUInt8

  let mut h0 : UInt32 := 0x6a09e667
  let mut h1 : UInt32 := 0xbb67ae85
  let mut h2 : UInt32 := 0x3c6ef372
  let mut h3 : UInt32 := 0xa54ff53a
  let mut h4 : UInt32 := 0x510e527f
  let mut h5 : UInt32 := 0x9b05688c
  let mut h6 : UInt32 := 0x1f83d9ab
  let mut h7 : UInt32 := 0x5be0cd19

  let blocks := padded.size / 64
  for blk in [0 : blocks] do
    let base := blk * 64
    let mut w := Array.mkEmpty 64
    for i in [0 : 16] do
      let off := base + i * 4
      let b0 := padded[off]!.toUInt32 <<< 24
      let b1 := padded[off + 1]!.toUInt32 <<< 16
      let b2 := padded[off + 2]!.toUInt32 <<< 8
      let b3 := padded[off + 3]!.toUInt32
      w := w.push (b0 ||| b1 ||| b2 ||| b3)
    for i in [16 : 64] do
      let w15 := w[i - 15]!
      let w2 := w[i - 2]!
      let s0 := rotr w15 7 ^^^ rotr w15 18 ^^^ (w15 >>> 3)
      let s1 := rotr w2 17 ^^^ rotr w2 19 ^^^ (w2 >>> 10)
      w := w.push (w[i - 16]! + s0 + w[i - 7]! + s1)

    let mut a := h0; let mut b := h1; let mut c := h2; let mut d := h3
    let mut e := h4; let mut f := h5; let mut g := h6; let mut h := h7
    for i in [0 : 64] do
      let s1 := rotr e 6 ^^^ rotr e 11 ^^^ rotr e 25
      let ch := (e &&& f) ^^^ ((~~~e) &&& g)
      let temp1 := h + s1 + ch + kTable[i]! + w[i]!
      let s0 := rotr a 2 ^^^ rotr a 13 ^^^ rotr a 22
      let maj := (a &&& b) ^^^ (a &&& c) ^^^ (b &&& c)
      let temp2 := s0 + maj
      h := g; g := f; f := e; e := d + temp1
      d := c; c := b; b := a; a := temp1 + temp2

    h0 := h0 + a; h1 := h1 + b; h2 := h2 + c; h3 := h3 + d
    h4 := h4 + e; h5 := h5 + f; h6 := h6 + g; h7 := h7 + h

  return wordHex h0 ++ wordHex h1 ++ wordHex h2 ++ wordHex h3 ++
         wordHex h4 ++ wordHex h5 ++ wordHex h6 ++ wordHex h7

end Sha256

private def isHex64 (s : String) : Bool :=
  s.length == 64 && s.all fun c =>
    (c ≥ '0' && c ≤ '9') || (c ≥ 'a' && c ≤ 'f')

structure SummaryRow where
  libId : String
  censusRow : String
  groupId : String
  theoryQ : String
  recordsTotal : Nat
  recordsAdmitted : Nat
  recordsRefused : Nat
  e0Ok : Bool
  e1Admitted : Nat
  e1Sample : Nat
  tableQ : String
  deriving Inhabited

private def attachedHeader : String :=
  "library_id\tcensus_row\tgroup_id\tsource_url\tlibrary_q\tlicense\treader_q\tfiles\ttheory_q\tconstants\trules\trecords_total\trecords_admitted\trecords_refused\te0_checker\te0_checker_q\te0_verdict\te1_admitted\te1_sample\tcomposed\tmutants_refused\trefusals\trecords_table_q"

private def validateE0 (libId verdict : String) (admitted total : Nat) : Except String Bool := do
  if verdict == "ok" then
    unless admitted == total do
      throw s!"e0_record_count_mismatch:{libId}:{verdict}:{admitted}/{total}"
    return true
  if verdict.startsWith "ok" then
    unless verdict == s!"ok({admitted}/{total})" do
      throw s!"e0_record_count_mismatch:{libId}:{verdict}:{admitted}/{total}"
    return true
  return false

def validateAttachedText (content : String) : Except String (Array SummaryRow) := do
  let lines := (content.splitOn "\n").filter fun l => !l.trim.isEmpty
  let header :: rows := lines | throw "empty_attached_table"
  unless header == attachedHeader do throw "bad_attached_header"
  let mut seen : List String := []
  let mut parsed : Array SummaryRow := #[]
  for row in rows do
    let cols := row.splitOn "\t"
    unless cols.length == 23 do
      throw s!"bad_attached_row_arity:{cols.length}:{cols.head?.getD ""}"
    if cols.any fun c => c.trim.isEmpty || c.trim == "?" then
      throw s!"empty_attached_field:{cols.head?.getD ""}"
    let libId := cols[0]!
    let censusRow := cols[1]!
    let groupId := cols[2]!
    let url := cols[3]!
    let libQ := cols[4]!
    let readerQ := cols[6]!
    let filesStr := cols[7]!
    let theoryQ := cols[8]!
    let constsStr := cols[9]!
    let rulesStr := cols[10]!
    let recTotStr := cols[11]!
    let recAdmStr := cols[12]!
    let recRefStr := cols[13]!
    let checkerQ := cols[15]!
    let e0Verdict := cols[16]!
    let e1AdmStr := cols[17]!
    let e1SmpStr := cols[18]!
    let compStr := cols[19]!
    let mutStr := cols[20]!
    let tableQ := cols[22]!
    if seen.contains libId then
      throw s!"duplicate_attached_id:{libId}"
    seen := libId :: seen
    unless url.startsWith "https://" do
      throw s!"bad_source_url:{libId}:{url}"
    unless isHex64 libQ do throw s!"bad_library_q:{libId}:{libQ}"
    unless isHex64 readerQ do throw s!"bad_reader_q:{libId}:{readerQ}"
    unless isHex64 theoryQ do throw s!"bad_theory_q:{libId}:{theoryQ}"
    unless isHex64 checkerQ do throw s!"bad_checker_q:{libId}:{checkerQ}"
    unless isHex64 tableQ do throw s!"bad_records_table_q:{libId}:{tableQ}"
    let some files := filesStr.toNat? | throw s!"non_numeric_files:{libId}"
    unless files > 0 do throw s!"zero_files:{libId}"
    let some _ := constsStr.toNat? | throw s!"non_numeric_constants:{libId}"
    let some _ := rulesStr.toNat? | throw s!"non_numeric_rules:{libId}"
    let some recTot := recTotStr.toNat? | throw s!"non_numeric_records_total:{libId}"
    let some recAdm := recAdmStr.toNat? | throw s!"non_numeric_records_admitted:{libId}"
    let some recRef := recRefStr.toNat? | throw s!"non_numeric_records_refused:{libId}"
    unless recAdm + recRef == recTot do
      throw s!"records_partition_mismatch:{libId}:{recAdm}+{recRef}!={recTot}"
    let some e1Adm := e1AdmStr.toNat? | throw s!"non_numeric_e1_admitted:{libId}"
    let some e1Smp := e1SmpStr.toNat? | throw s!"non_numeric_e1_sample:{libId}"
    let some comp := compStr.toNat? | throw s!"non_numeric_composed:{libId}"
    unless e1Adm ≤ e1Smp do throw s!"e1_admitted_gt_sample:{libId}"
    let e0Ok ← validateE0 libId e0Verdict recAdm recTot
    if e0Ok && recAdm > 0 then
      unless e1Smp > 0 && e1Adm == e1Smp do
        throw s!"e1_sample_not_all_admitted:{libId}:{e1Adm}/{e1Smp}"
      unless mutStr == "4/4" do
        throw s!"mutants_not_all_refused:{libId}:{mutStr}"
      if recAdm ≥ 2 then
        unless comp == 1 do throw s!"missing_composition_witness:{libId}"
    parsed := parsed.push {
      libId, censusRow, groupId, theoryQ, recordsTotal := recTot,
      recordsAdmitted := recAdm, recordsRefused := recRef,
      e0Ok, e1Admitted := e1Adm, e1Sample := e1Smp, tableQ
    }
  return parsed

private structure Exporter where
  id : String
  groupId : String
  pin : String

private def censusHeader : String :=
  "row_id\tgroup_id\tsystem\texporter\trepo_url\tbranch\tcommit_sha\truntime\toutput_format\tchecker\tlicense\tclass_of_T\tbridge_class\tready_libraries"

private def readExporters (content : String) : Except String (List Exporter) := do
  let header :: rows := (content.splitOn "\n").filter (fun l => !l.isEmpty)
    | throw "empty_census"
  unless header == censusHeader do throw "bad_census_header"
  let mut exporters : List Exporter := []
  for row in rows do
    let cols := row.splitOn "\t"
    unless cols.length == 14 do throw s!"bad_census_row_arity:{row}"
    let id := cols[0]!
    let pin := cols[6]!
    unless pin.length == 40 && pin.all (fun c => c.isDigit || ('a' ≤ c && c ≤ 'f')) do
      throw s!"bad_exporter_pin:{id}:{pin}"
    if exporters.any (fun e => e.id == id) then throw s!"duplicate_exporter:{id}"
    exporters := { id, groupId := cols[1]!, pin } :: exporters
  for i in [1 : 31] do
    let id := if i < 10 then s!"E0{i}" else s!"E{i}"
    unless exporters.any (fun e => e.id == id) do throw s!"missing_exporter:{id}"
  return exporters

private def readRefusals (exporters : List Exporter) (content : String) : Except String (List String) := do
  let header :: rows := (content.splitOn "\n").filter (fun l => !l.isEmpty)
    | throw "empty_exporter_refusals"
  unless header == "row_id\tcommit_sha\treason\tevidence" do throw "bad_exporter_refusals_header"
  let mut refused : List String := []
  for row in rows do
    let [id, pin, reason, evidence] := row.splitOn "\t"
      | throw s!"bad_exporter_refusal_arity:{row}"
    let some exporter := exporters.find? (fun e => e.id == id)
      | throw s!"unknown_refused_exporter:{id}"
    unless exporter.pin == pin do throw s!"exporter_refusal_pin_mismatch:{id}:{pin}"
    unless reason == "unpublished_source" || reason == "checker_surface_at_pin" do
      throw s!"unknown_exporter_refusal_reason:{id}:{reason}"
    unless !evidence.trim.isEmpty && evidence.trim != "?" do
      throw s!"missing_exporter_refusal_evidence:{id}"
    if refused.contains id then throw s!"duplicate_exporter_refusal:{id}"
    refused := id :: refused
  return refused

def validateExporterStatuses
    (censusRaw attachedRaw refusalsRaw : String) : Except String (Nat × Nat) := do
  let exporters ← readExporters censusRaw
  let refused ← readRefusals exporters refusalsRaw
  let summary ← validateAttachedText attachedRaw
  let mut attached : List String := []
  for row in summary do
    let some exporter := exporters.find? (fun e => e.id == row.censusRow)
      | throw s!"unknown_attached_exporter:{row.libId}:{row.censusRow}"
    unless row.groupId == exporter.groupId do
      throw s!"attachment_group_mismatch:{row.libId}:{row.groupId}:{exporter.groupId}"
    unless row.e0Ok && row.recordsAdmitted > 0 do
      throw s!"unverified_attachment:{row.libId}"
    if refused.contains exporter.id then throw s!"conflicting_exporter_status:{exporter.id}"
    unless attached.contains exporter.id do attached := exporter.id :: attached
  for exporter in exporters do
    unless attached.contains exporter.id || refused.contains exporter.id do
      throw s!"missing_exporter_status:{exporter.id}"
  return (attached.length, refused.length)

def validateRecordsTable (rowsMap : Array SummaryRow) (rawBytes : ByteArray) : Except String (String × Nat × Nat) := do
  let actualQ := Sha256.digestHex rawBytes
  let content := String.fromUTF8! rawBytes
  let lines := (content.splitOn "\n").filter fun l => !l.isEmpty
  let header :: rlines := lines | throw "empty_records_table"
  let hcols := header.splitOn "\t"
  unless hcols.length == 10 do
    throw s!"bad_records_header_arity:{hcols.length}"
  let firstRow :: _ := rlines | throw "zero_record_rows"
  let libId := (firstRow.splitOn "\t").head?.getD ""
  let some sumRow := rowsMap.find? (fun r => r.libId == libId)
    | throw s!"records_table_unknown_lib:{libId}"
  unless actualQ == sumRow.tableQ do
    throw s!"records_table_q_mismatch:{libId}:got={actualQ}:expected={sumRow.tableQ}"
  unless rlines.length == sumRow.recordsTotal do
    throw s!"records_count_mismatch:{libId}:got={rlines.length}:expected={sumRow.recordsTotal}"
  let mut adm := 0
  let mut refc := 0
  for rl in rlines do
    let cols := rl.splitOn "\t"
    unless cols.length == 10 do
      throw s!"bad_record_arity:{libId}:{cols.length}"
    unless cols[0]! == libId do
      throw s!"mixed_library_id:{cols[0]!}:{libId}"
    unless cols[3]! == "thm" || cols[3]! == "def" do
      throw s!"bad_record_kind:{cols[3]!}"
    let v := cols[4]!
    if v == "admitted" then adm := adm + 1
    else if v.startsWith "refused:" && v.length > 8 then refc := refc + 1
    else throw s!"bad_record_verdict:{cols[2]!}:{v}"
    unless cols[5]! == sumRow.theoryQ do
      throw s!"record_theory_q_mismatch:{cols[2]!}"
    unless isHex64 cols[6]! do
      throw s!"bad_statement_q:{cols[2]!}"
    unless isHex64 cols[7]! do
      throw s!"bad_proof_q:{cols[2]!}"
    let some pcount := cols[8]!.toNat? | throw s!"bad_premise_count:{cols[2]!}"
    let plist := if cols[9]! == "-" then [] else cols[9]!.splitOn ","
    unless plist.length == pcount do
      throw s!"premise_count_mismatch:{cols[2]!}:{plist.length}!={pcount}"
  unless adm == sumRow.recordsAdmitted && refc == sumRow.recordsRefused do
    throw s!"record_verdict_counts_mismatch:{libId}:{adm}/{refc}"
  return (libId, adm, refc)

private def expectRefusal {α : Type} (label : String) (res : Except String α) (expectedPrefix : String) : IO Unit :=
  match res with
  | .ok _ => throw (IO.userError s!"negative_control_admitted:{label}")
  | .error err =>
    unless err.startsWith expectedPrefix do
      throw (IO.userError s!"negative_control_wrong_reason:{label}:got={err}:expected={expectedPrefix}")

def runChecks (attachedPath : System.FilePath) (recordPaths : List System.FilePath) : IO Unit := do
  let attachedRaw ← IO.FS.readFile attachedPath
  let summary ← match validateAttachedText attachedRaw with
    | .ok v => pure v
    | .error e => throw (IO.userError s!"attached_refused:{e}")
  let mut verifiedTables := 0
  let mut firstRecBytes : Option ByteArray := none
  for rp in recordPaths do
    let rb ← IO.FS.readBinFile rp
    if firstRecBytes.isNone then firstRecBytes := some rb
    match validateRecordsTable summary rb with
    | .ok _ => verifiedTables := verifiedTables + 1
    | .error e => throw (IO.userError s!"records_table_refused:{rp}:{e}")

  -- 4 Planted negative controls on CheckAttached
  let first := summary[0]!
  let badTheory := attachedRaw.replace first.theoryQ "not_a_valid_64_hex_theory_digest"
  expectRefusal "bad_theory_q" (validateAttachedText badTheory) s!"bad_theory_q:{first.libId}:"
  let badMutants := attachedRaw.replace "\t4/4\t" "\t3/4\t"
  expectRefusal "partial_mutants" (validateAttachedText badMutants) "mutants_not_all_refused:"
  if let some rb := firstRecBytes then
    let tamperedBytes := rb.push '\n'.toNat.toUInt8
    expectRefusal "tampered_table_q" (validateRecordsTable summary tamperedBytes) s!"records_table_q_mismatch:{first.libId}:"
    let fakeSummary := summary.map fun r =>
      if r.libId == first.libId then { r with recordsTotal := r.recordsTotal + 1 } else r
    expectRefusal "wrong_record_count" (validateRecordsTable fakeSummary rb) s!"records_count_mismatch:{first.libId}:"

  let totalAdmitted := summary.foldl (fun acc r => acc + r.recordsAdmitted) 0
  let totalRefused := summary.foldl (fun acc r => acc + r.recordsRefused) 0
  let e0OkCount := summary.foldl (fun acc r => acc + (if r.e0Ok then 1 else 0)) 0
  let totalE1Adm := summary.foldl (fun acc r => acc + r.e1Admitted) 0
  let totalE1Smp := summary.foldl (fun acc r => acc + r.e1Sample) 0
  IO.println s!"DEDUKTI_WEB_ATTACHED libraries={summary.size} verified_tables={verifiedTables} records_admitted={totalAdmitted} records_refused={totalRefused} e0_ok={e0OkCount} e1_sample={totalE1Adm}/{totalE1Smp} negative_controls=4/4"

end DeduktiWeb.CheckAttached

def main (args : List String) : IO UInt32 := do
  match args with
  | ["exporter-statuses", censusPath, attachedPath, refusalsPath] =>
    let censusRaw ← IO.FS.readFile censusPath
    let attachedRaw ← IO.FS.readFile attachedPath
    let refusalsRaw ← IO.FS.readFile refusalsPath
    match DeduktiWeb.CheckAttached.validateExporterStatuses censusRaw attachedRaw refusalsRaw with
    | .ok (attached, refused) =>
      IO.println s!"DEDUKTI_WEB_EXPORTER_STATUSES census={attached + refused} attached={attached} refused={refused}"
      return 0
    | .error err =>
      IO.eprintln err
      return 1
  | "exporter-statuses" :: _ =>
    IO.eprintln "usage: lean --run CheckAttached.lean exporter-statuses CENSUS.tsv ATTACHED.tsv EXPORTER-REFUSALS.tsv"
    return 2
  | attachedPath :: recordPaths =>
    DeduktiWeb.CheckAttached.runChecks (System.FilePath.mk attachedPath) (recordPaths.map System.FilePath.mk)
    return 0
  | [] =>
    IO.eprintln "usage: lean --run CheckAttached.lean ATTACHED.tsv [RECORDS.tsv ...]"
    IO.eprintln "       lean --run CheckAttached.lean exporter-statuses CENSUS.tsv ATTACHED.tsv EXPORTER-REFUSALS.tsv"
    return 2
