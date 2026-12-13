import EsmetaIR.Eval
import Init.Omega

namespace EsmetaIR.Proofs

private def encodeChars (chars : List Char) : List UInt16 :=
  chars.flatMap (fun char => utf16UnitsOfCodePoint char.toNat)

private def width (char : Char) : Nat := if char.toNat <= 0xffff then 1 else 2

private theorem width_eq (char : Char) : (utf16UnitsOfCodePoint char.toNat).length = width char := by
  unfold utf16UnitsOfCodePoint width
  split <;> rfl

private theorem foldedWidth (chars : List Char) (base : Nat) :
    chars.foldl (fun acc c => acc + width c) base = base + (encodeChars chars).length := by
  induction chars generalizing base with
  | nil => simp [encodeChars]
  | cons c rest ih =>
    change rest.foldl (fun acc c => acc + width c) (base + width c) =
      base + ((utf16UnitsOfCodePoint c.toNat) ++ encodeChars rest).length
    rw [ih, List.length_append, width_eq, Nat.add_assoc]

private theorem utf16Length_eq (text : String) : utf16Length text = (stringToUtf16 text).length := by
  change text.data.foldl (fun acc c => acc + width c) 0 = (encodeChars text.data).length
  rw [foldedWidth, Nat.zero_add]

private theorem offset_sound {chars : List Char} {units offset index : Nat}
    (h : utf16CharOffset chars units offset = some index) :
    offset ≤ index ∧ (encodeChars (chars.take (index - offset))).length = units := by
  induction chars generalizing units offset with
  | nil =>
    cases units with
    | zero =>
      simp [utf16CharOffset] at h
      subst index
      simp [encodeChars]
    | succ n => simp [utf16CharOffset] at h
  | cons char rest ih =>
    cases units with
    | zero =>
      simp [utf16CharOffset] at h
      subst index
      simp [encodeChars]
    | succ n =>
      change (if width char <= n + 1 then
        utf16CharOffset rest (n + 1 - width char) (offset + 1) else none) = some index at h
      split at h
      next fits =>
        obtain ⟨le, prefixLength⟩ := ih h
        refine ⟨by omega, ?_⟩
        have diff : index - offset = (index - (offset + 1)) + 1 := by omega
        rw [diff]
        change ((utf16UnitsOfCodePoint char.toNat) ++
          encodeChars (rest.take (index - (offset + 1)))).length = n + 1
        rw [List.length_append, width_eq, prefixLength]
        omega
      next => contradiction

private theorem encode_append (first rest : List Char) :
    encodeChars (first ++ rest) = encodeChars first ++ encodeChars rest :=
  List.flatMap_append _ _ _

private theorem take_add (chars : List Char) (first count : Nat) :
    chars.take (first + count) = chars.take first ++ (chars.drop first).take count := by
  induction first generalizing chars with
  | zero => simp
  | succ first ih =>
    cases chars with
    | nil => simp
    | cons char rest =>
      simp only [Nat.succ_add, List.take_succ_cons, List.drop_succ_cons, List.cons_append, ih]

private theorem encodedSlice {chars : List Char} {first last start stop : Nat}
    (firstLength : (encodeChars (chars.take first)).length = start)
    (lastLength : (encodeChars (chars.take last)).length = stop) :
    encodeChars ((chars.drop first).take (last - first)) =
      ((encodeChars chars).drop start).take (stop - start) := by
  rcases Nat.le_total first last with order | order
  · have cut : chars.take last = chars.take first ++ (chars.drop first).take (last - first) := by
      rw [← take_add, Nat.add_sub_of_le order]
    have span : (encodeChars ((chars.drop first).take (last - first))).length = stop - start := by
      rw [cut, encode_append, List.length_append, firstLength] at lastLength
      omega
    have dropStart : (encodeChars chars).drop start = encodeChars (chars.drop first) := by
      calc
        _ = (encodeChars (chars.take first) ++ encodeChars (chars.drop first)).drop start := by
          rw [← encode_append, List.take_append_drop]
        _ = _ := by
          rw [List.drop_append_eq_append_drop, ← firstLength, List.drop_length, Nat.sub_self]
          rfl
    rw [dropStart, ← span]
    generalize chars.drop first = rest
    generalize last - first = count
    calc
      _ = ((encodeChars (rest.take count) ++ encodeChars (rest.drop count)).take
          (encodeChars (rest.take count)).length) := by
        rw [List.take_append_of_le_length (Nat.le_refl _), List.take_length]
      _ = _ := by rw [← encode_append, List.take_append_drop]
  · have cut : chars.take first = chars.take last ++ (chars.drop last).take (first - last) := by
      rw [← take_add, Nat.add_sub_of_le order]
    rw [cut, encode_append, List.length_append, lastLength] at firstLength
    simp [Nat.sub_eq_zero_of_le order,
      Nat.sub_eq_zero_of_le (by omega : stop ≤ start), encodeChars]

private def index (value : Value) : Except EvalError Int :=
  match value with
  | .math number =>
    if number.isInteger && number.truncToInt >= -2147483648 && number.truncToInt <= 2147483647 then
      .ok number.truncToInt
    else .error (.typeMismatch "ESubstring expects Int32 Math")
  | _ => .error (.typeMismatch "ESubstring expects Int32 Math")

private theorem checkIndex (value : Value) : substringIndex value = index value := by
  cases value <;> rfl

private def bounds (size : Nat) (start : Int) (ending : Option Value) :
    Except EvalError (Nat × Nat) := do
  let limit : Int := Int.ofNat size
  let stop ← match ending with
    | none => .ok limit
    | some (.math number) =>
      if MathNumber.lt (MathNumber.ofInt limit) number.normalizeSign then .ok limit
      else index (.math number)
    | some value => index value
  if start < 0 || start > stop || stop > limit then .error .invalidField
  else .ok (start.toNat, stop.toNat)

private theorem checkBounds (size : Nat) (start : Int) (ending : Option Value) :
    substringBounds size start ending = bounds size start ending := by
  cases ending with
  | none => rfl
  | some value => cases value <;> simp [substringBounds, bounds, index, substringIndex]

private def stringUnits : Value → Except EvalError (List UInt16)
  | .str text => .ok (stringToUtf16 text)
  | .strUtf16 units => .ok units
  | _ => .error (.typeMismatch "ESubstring expects String")

def substringReference (program : Program) (fuel : Nat) (state : IrState)
    (operand fromExpr : Expr) (endExpr : Option Expr) : Except EvalError (List UInt16 × IrState) := do
  let (value, afterText) ← evalExpr program fuel state operand
  let units ← stringUnits value
  let (fromValue, afterFrom) ← evalExpr program fuel afterText fromExpr
  let start ← index fromValue
  let (endValue, afterEnd) ← match endExpr with
    | none => .ok (none, afterFrom)
    | some expr => do
      let (value, afterEnd) ← evalExpr program fuel afterFrom expr
      .ok (some value, afterEnd)
  let (first, last) ← bounds units.length start endValue
  .ok ((units.drop first).take (last - first), afterEnd)

def substringResultAgrees (actual : EvalResult) (expected : Except EvalError (List UInt16 × IrState)) : Prop :=
  match expected with
  | .error fault => actual = .error fault
  | .ok (units, state) => actual = .ok (Value.ofUtf16String units, state) ∨
    ∃ text, actual = .ok (.str text, state) ∧ stringToUtf16 text = units

private theorem scalarResultAgrees (text : String) (start : Int) (ending : Option Value) (state : IrState) :
    substringResultAgrees
      (do let value ← substringValue (.str text) start ending; .ok (value, state))
      (do let (first, last) ← bounds (stringToUtf16 text).length start ending
          .ok (((stringToUtf16 text).drop first).take (last - first), state)) := by
  simp only [substringValue, utf16Length_eq, checkBounds, bind, Except.bind]
  cases bounds (stringToUtf16 text).length start ending with
  | error => rfl
  | ok positions =>
    obtain ⟨first, last⟩ := positions
    dsimp only [substringResultAgrees, Prod.fst, Prod.snd]
    cases same : first == last with
    | true =>
      simp only [if_pos rfl]
      have : first = last := beq_iff_eq.mp same
      subst last
      exact Or.inr ⟨"", rfl, by simp [stringToUtf16]⟩
    | false =>
      simp only [Bool.false_eq_true, if_false]
      cases firstOffset : utf16CharOffset text.toList first 0 with
      | none => exact Or.inl rfl
      | some firstScalar =>
        cases lastOffset : utf16CharOffset text.toList last 0 with
        | none => exact Or.inl rfl
        | some lastScalar =>
          have firstLength := (offset_sound firstOffset).2
          have lastLength := (offset_sound lastOffset).2
          simp only [Nat.sub_zero] at firstLength lastLength
          exact Or.inr ⟨_, rfl, encodedSlice firstLength lastLength⟩

private theorem rawResultAgrees (units : List UInt16) (start : Int) (ending : Option Value) (state : IrState) :
    substringResultAgrees
      (do let value ← substringValue (.strUtf16 units) start ending; .ok (value, state))
      (do let (first, last) ← bounds units.length start ending
          .ok ((units.drop first).take (last - first), state)) := by
  simp only [substringValue, checkBounds, bind, Except.bind]
  cases bounds units.length start ending with
  | error => rfl
  | ok positions => exact Or.inl rfl

/-- ESubstring evaluates the string and indices in source order, clamps an oversized
Math end before checking its integer type, and slices the resulting UTF-16 code units. -/
theorem evalESubstring (program : Program) (fuel : Nat) (state : IrState)
    (operand fromExpr : Expr) (ending : Option Expr) :
    substringResultAgrees (evalExpr program (fuel + 1) state (.substring operand fromExpr ending))
      (substringReference program fuel state operand fromExpr ending) := by
  rw [evalExpr]
  simp only [substringReference, checkIndex, bind, Except.bind]
  cases evalExpr program fuel state operand with
  | error => rfl
  | ok textResult =>
    obtain ⟨textValue, afterText⟩ := textResult
    cases textValue <;> simp only [stringUnits, Value.isString, Bool.not_true,
      Bool.not_false, ite_true, ite_false, pure, Except.pure] <;> try rfl
    all_goals
      rename_i payload
      cases evalExpr program fuel afterText fromExpr with
      | error => rfl
      | ok firstResult =>
        obtain ⟨firstValue, afterFirst⟩ := firstResult
        simp only [Prod.fst, Prod.snd]
        cases index firstValue with
        | error => rfl
        | ok first =>
          cases ending with
          | none =>
            first
            | exact scalarResultAgrees payload first none afterFirst
            | exact rawResultAgrees payload first none afterFirst
          | some lastExpr =>
            dsimp only
            cases evalExpr program fuel afterFirst lastExpr with
            | error => rfl
            | ok lastResult =>
              obtain ⟨lastValue, afterLast⟩ := lastResult
              simp only [Prod.fst, Prod.snd]
              first
              | exact scalarResultAgrees payload first (some lastValue) afterLast
              | exact rawResultAgrees payload first (some lastValue) afterLast

end EsmetaIR.Proofs
