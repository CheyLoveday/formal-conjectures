import A22373x.Reduction

namespace A22373x

def intervalCheck (predicate : ℕ → Prop) [DecidablePred predicate] (start size : ℕ) : Bool :=
  (List.range' start size).all (fun n => decide (predicate n))

theorem intervalCheck_sound (predicate : ℕ → Prop) [DecidablePred predicate]
    {start size n : ℕ} (checked : intervalCheck predicate start size = true)
    (lower : start ≤ n) (upper : n < start + size) : predicate n :=
  of_decide_eq_true ((List.all_eq_true.mp checked) n (List.mem_range'_1.mpr ⟨lower, upper⟩))

def ValidFieldRow (row : ℕ × ℕ) : Prop :=
  IsFundamentalAbs row.1 ∧ row.1 ≤ 34483 ∧
    classNumber row.1 = row.2 ∧ 0 < row.2 ∧ row.2 ≤ 16

instance (row : ℕ × ℕ) : Decidable (ValidFieldRow row) := by
  unfold ValidFieldRow
  infer_instance

/-- Reject any pair that would allow an admissible input beyond 4075.
The row entries are |d| and h(-|d|), or the conductor and its totient.
Compare the integer numerator and denominator separately. -/
def orderCheck (field conductor : ℕ × ℕ) : Bool :=
  let (d, h) := field
  let (f, phi) := conductor
  let q := d * f ^ 2
  if 16 * maxUnitIndex d < h * phi then true
  else if q % 8 = 3 ∧ 4075 < q then
    decide (6 * orderDenominator d f < orderNumerator d h f)
  else if q % 4 = 0 ∧ OtherResidue (q / 4) ∧ 4075 < q / 4 then
    decide (16 * orderDenominator d f < orderNumerator d h f)
  else true

theorem orderCheck_three {d h f phi : ℕ} (checked : orderCheck (d, h) (f, phi) = true)
    (lower : h * phi ≤ 16 * maxUnitIndex d) (residue : (d * f ^ 2) % 8 = 3)
    (large : 4075 < d * f ^ 2) : 6 * orderDenominator d f < orderNumerator d h f := by
  simpa [orderCheck, not_lt_of_ge lower, residue, large] using checked

theorem orderCheck_other {d h f phi : ℕ} (checked : orderCheck (d, h) (f, phi) = true)
    (lower : h * phi ≤ 16 * maxUnitIndex d) (residue : (d * f ^ 2) % 4 = 0)
    (other : OtherResidue (d * f ^ 2 / 4)) (large : 4075 < d * f ^ 2 / 4) :
    16 * orderDenominator d f < orderNumerator d h f := by
  have hnthree : (d * f ^ 2) % 8 ≠ 3 := by omega
  simpa [orderCheck, not_lt_of_ge lower, hnthree, residue, other, large] using checked

def MaxAt (k m : ℕ) : Prop := count m = k ∧ ∀ n, count n = k → n ≤ m

def Classified (k size : ℕ) (values : List ℕ) : Prop :=
  values.Nodup ∧ values.length = size ∧ ∀ n, count n = k ↔ n ∈ values

end A22373x
