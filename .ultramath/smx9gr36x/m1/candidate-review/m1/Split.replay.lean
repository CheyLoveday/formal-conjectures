import Mathlib

open scoped BigOperators
open Finset

lemma choose_three_mul_six (r : ℕ) : 6 * r.choose 3 = r * (r - 1) * (r - 2) := by
  calc
    6 * r.choose 3 = (Nat.factorial 3) * r.choose 3 := by norm_num [Nat.factorial]
    _ = r.descFactorial 3 := (Nat.descFactorial_eq_factorial_mul_choose r 3).symm
    _ = r * (r - 1) * (r - 2) := by
      simp [Nat.descFactorial]
      ring

lemma split_large {r t : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) :
    t * t + t < 2 * r.choose 3 := by
  have ht1 : 1 ≤ t := by omega
  have hrt : 2 * t + 4 ≤ r := by omega
  have hp : (2 * t + 4) * (2 * t + 3) * (2 * t + 2) ≤
      r * (r - 1) * (r - 2) := by
    have h1 : 2 * t + 3 ≤ r - 1 := by omega
    have h2 : 2 * t + 2 ≤ r - 2 := by omega
    exact Nat.mul_le_mul (Nat.mul_le_mul hrt h1) h2
  have hc := choose_three_mul_six r
  nlinarith

lemma split_bound {r t : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) :
    t + t.choose 2 < 2 * r.choose 3 := by
  have hlarge := split_large hr ht
  have hc : t.choose 2 ≤ t * t := by simpa [pow_two] using Nat.choose_le_pow t 2
  omega

lemma odd_range_eq (r : ℕ) :
    (range (r + 1)).filter Odd = (range ((r + 1) / 2)).image (fun k => 2 * k + 1) := by
  ext j
  simp only [mem_filter, mem_range, mem_image]
  constructor
  · rintro ⟨hjr, ⟨k, rfl⟩⟩
    refine ⟨k, ?_, rfl⟩
    omega
  · rintro ⟨k, hk, rfl⟩
    refine ⟨?_, ⟨k, rfl⟩⟩
    omega

lemma odd_range_card (r : ℕ) : ((range (r + 1)).filter Odd).card = (r + 1) / 2 := by
  rw [odd_range_eq, Finset.card_image_iff.mpr]
  · exact Finset.card_range _
  · intro a ha b hb hab
    dsimp only at hab
    omega

#print axioms choose_three_mul_six
#print axioms split_large
#print axioms split_bound
#print axioms odd_range_card

def splitCoeff (r t i : ℕ) : ℕ :=
  if i + 1 < t then i + 1 else 2 * r.choose 3 - t.choose 2

lemma splitCoeff_pos {r t i : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) (hi : i < t) :
    0 < splitCoeff r t i := by
  unfold splitCoeff
  split_ifs with h
  · omega
  · have hb := split_bound hr ht
    have ht0 : 0 < t := by omega
    omega

lemma splitCoeff_le {r t i : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) (hi : i < t) :
    splitCoeff r t i ≤ 2 * r.choose 3 := by
  unfold splitCoeff
  split_ifs with h
  · have hb := split_bound hr ht
    omega
  · exact Nat.sub_le _ _

lemma splitCoeff_injOn {r t : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) :
    Set.InjOn (splitCoeff r t) (↑(range t) : Set ℕ) := by
  intro i hi j hj hij
  have hi' : i < t := mem_range.mp hi
  have hj' : j < t := mem_range.mp hj
  have hb := split_bound hr ht
  have hlarge : t < 2 * r.choose 3 - t.choose 2 := by omega
  unfold splitCoeff at hij
  split_ifs at hij with h1 h2 <;> omega

lemma sum_range_add_one (n : ℕ) : ∑ i ∈ range n, (i + 1) = (n + 1).choose 2 := by
  have hs := Finset.sum_range_id (n + 1)
  rw [Finset.sum_range_succ'] at hs
  simpa [Nat.choose_two_right] using hs

lemma sum_splitCoeff {r t : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) :
    ∑ i ∈ range t, splitCoeff r t i = 2 * r.choose 3 := by
  have ht0 : 0 < t := by
    have := split_large hr ht
    omega
  cases t with
  | zero => omega
  | succ n =>
    rw [sum_range_succ]
    have hfirst : ∑ i ∈ range n, splitCoeff r (n + 1) i = ∑ i ∈ range n, (i + 1) := by
      apply sum_congr rfl
      intro i hi
      have hin : i < n := mem_range.mp hi
      simp [splitCoeff, show i + 1 < n + 1 by omega]
    rw [hfirst, sum_range_add_one]
    have hlast : splitCoeff r (n + 1) n = 2 * r.choose 3 - (n + 1).choose 2 := by
      simp [splitCoeff]
    rw [hlast]
    have hb := split_bound hr ht
    omega

#print axioms splitCoeff_pos
#print axioms splitCoeff_injOn
#print axioms sum_splitCoeff

lemma review_splitCoeff_6 : splitCoeff 6 1 0 = 40 := by
  norm_num [splitCoeff, Nat.choose]
lemma review_splitCoeff_7 : splitCoeff 7 1 0 = 70 := by
  norm_num [splitCoeff, Nat.choose]
lemma review_splitCoeff_8_early : splitCoeff 8 2 0 = 1 := by
  norm_num [splitCoeff, Nat.choose]
lemma review_splitCoeff_8_last : splitCoeff 8 2 1 = 111 := by
  norm_num [splitCoeff, Nat.choose]
lemma review_splitCoeff_9_early : splitCoeff 9 2 0 = 1 := by
  norm_num [splitCoeff, Nat.choose]
lemma review_splitCoeff_9_last : splitCoeff 9 2 1 = 167 := by
  norm_num [splitCoeff, Nat.choose]

lemma review_split_sum_6 :
    ∑ i ∈ range 1, splitCoeff 6 1 i = 2 * Nat.choose 6 3 :=
  sum_splitCoeff (by omega) rfl
lemma review_split_sum_7 :
    ∑ i ∈ range 1, splitCoeff 7 1 i = 2 * Nat.choose 7 3 :=
  sum_splitCoeff (by omega) rfl

#print axioms review_splitCoeff_6
#print axioms review_splitCoeff_7
#print axioms review_splitCoeff_8_early
#print axioms review_splitCoeff_8_last
#print axioms review_splitCoeff_9_early
#print axioms review_splitCoeff_9_last
#print axioms review_split_sum_6
#print axioms review_split_sum_7
