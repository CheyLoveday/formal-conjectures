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
