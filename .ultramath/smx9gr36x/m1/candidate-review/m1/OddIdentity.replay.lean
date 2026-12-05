import Mathlib

open scoped BigOperators
open Finset

lemma odd_binomial_int (x y : ℤ) (r : ℕ) :
    (x + y) ^ r = (x - y) ^ r +
      ∑ j ∈ range (r + 1), if Odd j then
        2 * (x ^ (r - j) * y ^ j * (r.choose j : ℤ)) else 0 := by
  let F : ℕ → ℤ := fun j => x ^ (r - j) * y ^ j * (r.choose j : ℤ)
  have hadd : (x + y) ^ r = ∑ j ∈ range (r + 1), F j := by
    calc
      (x + y) ^ r = ∑ j ∈ range (r + 1),
          x ^ j * y ^ (r - j) * (r.choose j : ℤ) := add_pow x y r
      _ = ∑ j ∈ range (r + 1), F (r - j) := by
        apply sum_congr rfl
        intro j hj
        have hjr : j ≤ r := by simpa [mem_range] using Nat.lt_succ_iff.mp (mem_range.mp hj)
        simp only [F]
        have hsubsub : r - (r - j) = j := by omega
        rw [hsubsub, Nat.choose_symm hjr]
      _ = ∑ j ∈ range (r + 1), F j := sum_range_reflect F (r + 1)
  have hsub : (x - y) ^ r = ∑ j ∈ range (r + 1), (-1 : ℤ) ^ j * F j := by
    let H : ℕ → ℤ := fun j =>
      (-1 : ℤ) ^ (j + r) * x ^ j * y ^ (r - j) * (r.choose j : ℤ)
    calc
      (x - y) ^ r = ∑ j ∈ range (r + 1), H j := sub_pow x y r
      _ = ∑ j ∈ range (r + 1), H (r - j) := (sum_range_reflect H (r + 1)).symm
      _ = ∑ j ∈ range (r + 1), (-1 : ℤ) ^ j * F j := by
        apply sum_congr rfl
        intro j hj
        have hjr : j ≤ r := by simpa using Nat.lt_succ_iff.mp (mem_range.mp hj)
        simp only [H, F]
        have hsubsub : r - (r - j) = j := by omega
        rw [hsubsub, Nat.choose_symm hjr]
        have he : r - j + r = j + 2 * (r - j) := by omega
        rw [he, pow_add]
        simp [mul_pow]
        ring
  change (x + y) ^ r = (x - y) ^ r +
    ∑ j ∈ range (r + 1), if Odd j then 2 * F j else 0
  rw [hadd, hsub]
  have hterm : ∀ j ∈ range (r + 1),
      (if Odd j then 2 * F j else 0) = F j - (-1 : ℤ) ^ j * F j := by
    intro j hj
    rcases Nat.even_or_odd j with he | ho
    · rw [if_neg (Nat.not_odd_iff_even.mpr he), he.neg_one_pow]
      ring
    · rw [if_pos ho, ho.neg_one_pow]
      ring
  calc
    ∑ j ∈ range (r + 1), F j =
        (∑ j ∈ range (r + 1), (-1 : ℤ) ^ j * F j) +
          ∑ j ∈ range (r + 1), (F j - (-1 : ℤ) ^ j * F j) := by
            rw [sum_sub_distrib]
            abel
    _ = (∑ j ∈ range (r + 1), (-1 : ℤ) ^ j * F j) +
          ∑ j ∈ range (r + 1), if Odd j then 2 * F j else 0 := by
            congr 1
            exact sum_congr rfl (fun j hj => (hterm j hj).symm)

#print axioms odd_binomial_int

lemma review_odd_identity_6 (x y : ℤ) :
    (x + y) ^ 6 = (x - y) ^ 6 +
      ∑ j ∈ range 7, if Odd j then
        2 * (x ^ (6 - j) * y ^ j * ((6 : ℕ).choose j : ℤ)) else 0 :=
  odd_binomial_int x y 6

lemma review_odd_identity_7 (x y : ℤ) :
    (x + y) ^ 7 = (x - y) ^ 7 +
      ∑ j ∈ range 8, if Odd j then
        2 * (x ^ (7 - j) * y ^ j * ((7 : ℕ).choose j : ℤ)) else 0 :=
  odd_binomial_int x y 7

lemma review_odd_identity_8 (x y : ℤ) :
    (x + y) ^ 8 = (x - y) ^ 8 +
      ∑ j ∈ range 9, if Odd j then
        2 * (x ^ (8 - j) * y ^ j * ((8 : ℕ).choose j : ℤ)) else 0 :=
  odd_binomial_int x y 8

#print axioms review_odd_identity_6
#print axioms review_odd_identity_7
#print axioms review_odd_identity_8
