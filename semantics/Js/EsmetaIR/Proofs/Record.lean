import EsmetaIR.Eval

namespace EsmetaIR.Proofs

private abbrev Field := String × Value

private theorem orderRecordFields_perm (len : Nat) (fields : List Field) :
    (orderRecordFields len fields).Perm fields := by
  let ranked := fields.map fun field =>
    let hash := scalaFieldHash field.1
    ((scalaBucket len hash, hash), field)
  have perm := (List.mergeSort_perm ranked (fun ((bucket, hash), _) ((otherBucket, otherHash), _) =>
    bucket < otherBucket || (bucket == otherBucket && hash <= otherHash))).map Prod.snd
  have original : ranked.map Prod.snd = fields := by
    simp [ranked, List.map_map, Function.comp_def]
  rw [original] at perm
  exact perm

private theorem insertField_mem (fields : List Field) (key : String) (value : Value) :
    ∃ ordered, insertRecordScala fields key value = .ok ordered ∧
      ∀ name item, (name, item) ∈ ordered ↔
        if name = key then item = value else (name, item) ∈ fields := by
  unfold insertRecordScala
  split
  next existsKey =>
    refine ⟨_, rfl, ?_⟩
    intro name item
    let updated := fields.map (fun (k, v) => if k == key then (k, value) else (k, v))
    let nextLen := scalaTableLen (fields.length + 1)
    have perm : (if nextLen == scalaTableLen fields.length then updated
        else orderRecordFields nextLen updated).Perm updated := by
      split
      · exact .refl _
      · exact orderRecordFields_perm _ _
    change (name, item) ∈ (if nextLen == scalaTableLen fields.length then updated
      else orderRecordFields nextLen updated) ↔ _
    rw [perm.mem_iff]
    simp only [updated, List.mem_map]
    obtain ⟨⟨found, old⟩, foundMem, hit⟩ := List.any_eq_true.mp existsKey
    have foundKey : found = key := beq_iff_eq.mp hit
    subst found
    by_cases same : name = key
    · subst name
      simp only [if_pos rfl]
      constructor
      · rintro ⟨⟨other, prior⟩, _, matchPair⟩
        by_cases eq : other = key
        · simpa [eq, eq_comm] using matchPair
        · simp [beq_iff_eq, eq] at matchPair
      · rintro rfl
        exact ⟨(key, old), foundMem, by simp⟩
    · simp only [if_neg same]
      constructor
      · rintro ⟨⟨other, prior⟩, member, matchPair⟩
        by_cases eq : other = key
        · simp [eq] at matchPair
          exact (same matchPair.1.symm).elim
        · simp [beq_iff_eq, eq] at matchPair
          rcases matchPair with ⟨rfl, rfl⟩
          exact member
      · intro member
        exact ⟨(name, item), member, by simp [beq_iff_eq, same]⟩
  next noKey =>
    refine ⟨_, rfl, ?_⟩
    intro name item
    rw [(orderRecordFields_perm _ _).mem_iff]
    simp only [List.mem_append, List.mem_singleton]
    by_cases same : name = key
    · subst name
      simp only [if_pos rfl, Prod.mk.injEq, true_and, eq_comm (a := item) (b := value)]
      have absent : (key, item) ∉ fields := by
        intro member
        exact noKey (List.any_eq_true.mpr ⟨(key, item), member, by simp⟩)
      simp [absent]
    · simp [same]

/-- Evaluate named operands from left to right, carrying state and the first fault. -/
def recordOperands (program : Program) :
    Nat → List (String × Expr) → IrState → Except EvalError (List (String × Value) × IrState)
  | 0, _, _ => .error .fuelExhausted
  | _ + 1, [], state => .ok ([], state)
  | fuel + 1, (name, operand) :: rest, state =>
    (evalExpr program fuel state operand).bind fun (value, next) =>
      (recordOperands program fuel rest next).map fun (values, final) =>
        ((name, value) :: values, final)

private theorem evalNamedExprList_eq (program : Program) (fuel : Nat)
    (fields : List (String × Expr)) (state : IrState) :
    evalNamedExprList program fuel state fields = recordOperands program fuel fields state := by
  induction fuel generalizing fields state with
  | zero => simp [evalNamedExprList, recordOperands]
  | succ fuel ih =>
    cases fields with
    | nil => simp [evalNamedExprList, recordOperands]
    | cons field rest =>
      rcases field with ⟨name, operand⟩
      rw [evalNamedExprList, recordOperands]
      cases evalExpr program fuel state operand with
      | error => rfl
      | ok pair =>
        rcases pair with ⟨value, next⟩
        change (evalNamedExprList program fuel next rest).bind (fun (values, final) =>
          .ok ((name, value) :: values, final)) = (recordOperands program fuel rest next).map
          (fun (values, final) => ((name, value) :: values, final))
        rw [ih]
        cases recordOperands program fuel rest next <;> rfl

private theorem foldRecordFields (values acc seen : List Field)
    (agreement : ∀ name item, (name, item) ∈ acc ↔ lookupBy seen name = some item) :
    ∃ ordered, values.foldlM (fun order (k, v) => insertRecordScala order k v) acc =
        .ok (ε := EvalError) ordered ∧
      ∀ name item, (name, item) ∈ ordered ↔ lookupBy (values.reverse ++ seen) name = some item := by
  induction values generalizing acc seen with
  | nil => exact ⟨acc, rfl, agreement⟩
  | cons field rest ih =>
    rcases field with ⟨key, value⟩
    obtain ⟨next, inserted, membership⟩ := insertField_mem acc key value
    have updated (name : String) (item : Value) :
        (name, item) ∈ next ↔ lookupBy ((key, value) :: seen) name = some item := by
      rw [membership]
      by_cases equal : name = key
      · subst name
        simp [lookupBy, eq_comm]
      · have unequal : key ≠ name := Ne.symm equal
        simp [lookupBy, beq_iff_eq, equal, unequal, agreement]
    obtain ⟨ordered, result, meaning⟩ := ih next ((key, value) :: seen) updated
    refine ⟨ordered, ?_, ?_⟩
    · rw [List.foldlM_cons]
      change (insertRecordScala acc key value).bind _ = _
      simpa [inserted] using result
    · simpa [List.reverse_cons, List.append_assoc] using meaning

/-- The new record contains the final value for each field and is placed at the
first address available after all operands have executed. Field order is
irrelevant to this property. -/
theorem evalERecord (program : Program) (fuel : Nat) (state : IrState)
    (typeName : String) (fields : List (String × Expr)) :
    match recordOperands program fuel fields state with
    | .error fault => evalExpr program (fuel + 1) state (.record typeName fields) = .error fault
    | .ok (values, final) =>
      ∃ ordered, (∀ name item, (name, item) ∈ ordered ↔ lookupBy values.reverse name = some item) ∧
        evalExpr program (fuel + 1) state (.record typeName fields) =
          .ok (Value.addr final.nextAddr, { final with
            heap := final.heap.insert final.nextAddr (.record typeName ordered),
            nextAddr := final.nextAddr + 1 }) := by
  rw [evalExpr, evalNamedExprList_eq]
  cases recordOperands program fuel fields state with
  | error => rfl
  | ok pair =>
    rcases pair with ⟨values, final⟩
    obtain ⟨ordered, built, meaning⟩ := foldRecordFields values [] [] (by simp [lookupBy])
    refine ⟨ordered, by simpa using meaning, ?_⟩
    change (values.foldlM (fun order (k, v) => insertRecordScala order k v) []).bind _ = _
    rw [built]
    rfl

end EsmetaIR.Proofs
