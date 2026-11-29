/-
Copyright: none.  Author: swarm member m2 (smx1383w7).

# A343099: a strength analysis of the claimed characterization

We do **not** prove the characterization here.  We prove in Lean 4 that the claimed
characterization already *implies*, with no extra input,

* Gauss's *Eureka theorem*: every natural number is a sum of three triangular numbers, and
* Legendre's three-square theorem restricted to `n % 8 = 3`.

Both are classical but deep theorems, and Mathlib currently contains neither.  Consequently
no `sorry`-free formalization of the characterization can avoid that depth, and in
particular no purely finite / computational verification can establish it.
-/
import Mathlib

namespace A343099

/-- The `a`-th triangular number. -/
def T (a : ℕ) : ℕ := a * (a + 1) / 2

/-- `n` is a sum of three squares of *distinct* odd natural numbers. -/
def OddSqSum (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧ n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2

/-- `k` is a sum of three triangular numbers (repetitions allowed). -/
def TriSum3 (k : ℕ) : Prop := ∃ a b c : ℕ, k = T a + T b + T c

/-- `k` is a sum of three *distinct* triangular numbers. -/
def TriSum3D (k : ℕ) : Prop := ∃ a b c : ℕ, a < b ∧ b < c ∧ k = T a + T b + T c

/-- `n` is a sum of three natural-number squares. -/
def ThreeSq (n : ℕ) : Prop := ∃ x y z : ℕ, x ^ 2 + y ^ 2 + z ^ 2 = n

/-- The exceptional set of the A343099 characterization. -/
def exceptional : Finset ℕ := {3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627}

/-- The A343099 characterization under study, as a single statement about `ℕ`. -/
def Target : Prop := ∀ n : ℕ, n % 8 = 3 → (¬ OddSqSum n ↔ n ∈ exceptional)

/-- Gauss's Eureka theorem. -/
def Eureka : Prop := ∀ k : ℕ, TriSum3 k

/-- Legendre's three-square theorem, restricted to `n ≡ 3 (mod 8)`. -/
def Legendre3 : Prop := ∀ n : ℕ, n % 8 = 3 → ThreeSq n

/-! ## The arithmetic bridge `(2a+1)^2 = 8·T a + 1` -/

lemma eight_mul_T_add_one (a : ℕ) : 8 * T a + 1 = (2 * a + 1) ^ 2 := by
  have h2 : 2 ∣ a * (a + 1) := even_iff_two_dvd.mp (Nat.even_mul_succ_self a)
  have h : (a * (a + 1) / 2) * 2 = a * (a + 1) := Nat.div_mul_cancel h2
  unfold T
  nlinarith

/-- For `n = 8k+3`, sums of three distinct odd squares are exactly sums of three distinct
triangular numbers. -/
theorem oddSqSum_iff_triSum3D (k : ℕ) : OddSqSum (8 * k + 3) ↔ TriSum3D k := by
  constructor
  · rintro ⟨a, b, c, hab, hbc, h⟩
    have h1 := eight_mul_T_add_one a
    have h2 := eight_mul_T_add_one b
    have h3 := eight_mul_T_add_one c
    exact ⟨a, b, c, hab, hbc, by omega⟩
  · rintro ⟨a, b, c, hab, hbc, h⟩
    have h1 := eight_mul_T_add_one a
    have h2 := eight_mul_T_add_one b
    have h3 := eight_mul_T_add_one c
    exact ⟨a, b, c, hab, hbc, by omega⟩

lemma triSum3_of_triSum3D {k : ℕ} (h : TriSum3D k) : TriSum3 k :=
  let ⟨a, b, c, _, _, h'⟩ := h; ⟨a, b, c, h'⟩

/-! ## Mod 8: every square is `0`, `1` or `4`, and three squares summing to `3 (mod 8)`
are all odd -/

lemma sq_mod_eight (x : ℕ) : x ^ 2 % 8 = 0 ∨ x ^ 2 % 8 = 1 ∨ x ^ 2 % 8 = 4 := by
  have hmod : x ^ 2 % 8 = (x % 8) ^ 2 % 8 := Nat.pow_mod x 2 8
  rw [hmod]
  have hlt : x % 8 < 8 := Nat.mod_lt x (by norm_num)
  obtain ⟨r, hr, hrlt⟩ : ∃ r : ℕ, x % 8 = r ∧ r < 8 := ⟨x % 8, rfl, hlt⟩
  rw [hr]
  interval_cases r <;> norm_num

lemma sq_mod_eight_eq_one_iff (x : ℕ) : x ^ 2 % 8 = 1 ↔ x % 2 = 1 := by
  have hmod : x ^ 2 % 8 = (x % 8) ^ 2 % 8 := Nat.pow_mod x 2 8
  rw [hmod]
  have hlt : x % 8 < 8 := Nat.mod_lt x (by norm_num)
  obtain ⟨r, hr, hrlt⟩ : ∃ r : ℕ, x % 8 = r ∧ r < 8 := ⟨x % 8, rfl, hlt⟩
  rw [hr]
  interval_cases r <;> omega

lemma sq_mod_eight_eq_one_of_sum (x y z k : ℕ) (h : x ^ 2 + y ^ 2 + z ^ 2 = 8 * k + 3) :
    x ^ 2 % 8 = 1 ∧ y ^ 2 % 8 = 1 ∧ z ^ 2 % 8 = 1 := by
  rcases sq_mod_eight x with hx | hx | hx <;>
  rcases sq_mod_eight y with hy | hy | hy <;>
  rcases sq_mod_eight z with hz | hz | hz <;> omega

/-- Three squares summing to `8k+3` are all odd, hence come from triangular numbers. -/
theorem triSum3_of_threeSq {k : ℕ} (h : ThreeSq (8 * k + 3)) : TriSum3 k := by
  obtain ⟨x, y, z, hsum⟩ := h
  obtain ⟨hx, hy, hz⟩ := sq_mod_eight_eq_one_of_sum x y z k hsum
  have hx' : x % 2 = 1 := (sq_mod_eight_eq_one_iff x).1 hx
  have hy' : y % 2 = 1 := (sq_mod_eight_eq_one_iff y).1 hy
  have hz' : z % 2 = 1 := (sq_mod_eight_eq_one_iff z).1 hz
  have ex : 2 * (x / 2) + 1 = x := by omega
  have ey : 2 * (y / 2) + 1 = y := by omega
  have ez : 2 * (z / 2) + 1 = z := by omega
  have e1 : 8 * T (x / 2) + 1 = x ^ 2 := by
    have h1 := eight_mul_T_add_one (x / 2); rw [ex] at h1; exact h1
  have e2 : 8 * T (y / 2) + 1 = y ^ 2 := by
    have h2 := eight_mul_T_add_one (y / 2); rw [ey] at h2; exact h2
  have e3 : 8 * T (z / 2) + 1 = z ^ 2 := by
    have h3 := eight_mul_T_add_one (z / 2); rw [ez] at h3; exact h3
  exact ⟨x / 2, y / 2, z / 2, by omega⟩

/-- Conversely, three triangular numbers give three (odd) squares for `8k+3`. -/
theorem threeSq_of_triSum3 {k : ℕ} (h : TriSum3 k) : ThreeSq (8 * k + 3) := by
  obtain ⟨a, b, c, h⟩ := h
  have h1 := eight_mul_T_add_one a
  have h2 := eight_mul_T_add_one b
  have h3 := eight_mul_T_add_one c
  exact ⟨2 * a + 1, 2 * b + 1, 2 * c + 1, by omega⟩

/-- **Eureka is exactly Legendre for the residue class `3 mod 8`.** -/
theorem eureka_iff_legendre3 : Eureka ↔ Legendre3 := by
  constructor
  · intro hE n hn
    have hk : n = 8 * ((n - 3) / 8) + 3 := by omega
    have htri : TriSum3 ((n - 3) / 8) := hE _
    obtain ⟨x, y, z, hxyz⟩ := threeSq_of_triSum3 htri
    exact ⟨x, y, z, by omega⟩
  · intro hL k
    exact triSum3_of_threeSq (hL (8 * k + 3) (by omega))

/-! ## Finite input: `79` explicit small cases -/

theorem triSum3_small_bounded :
    ∀ k ∈ Finset.range 79, ∃ a ∈ Finset.range 13, ∃ b ∈ Finset.range 13, ∃ c ∈ Finset.range 13,
      k = T a + T b + T c := by
  decide

theorem triSum3_small : ∀ k ≤ 78, TriSum3 k := by
  intro k hk
  have hkm : k ∈ Finset.range 79 := by simp only [Finset.mem_range]; omega
  obtain ⟨a, -, b, -, c, -, h⟩ := triSum3_small_bounded k hkm
  exact ⟨a, b, c, h⟩

lemma exceptional_le : ∀ m ∈ exceptional, m ≤ 627 := by decide

/-! ## Main result: the characterization implies Eureka / Legendre -/

/-- The characterization forces representability for every `k ≥ 79`. -/
theorem triSum3D_of_target (h : Target) : ∀ k : ℕ, 79 ≤ k → TriSum3D k := by
  intro k hk
  have hn8 : (8 * k + 3) % 8 = 3 := by omega
  have hnmem : 8 * k + 3 ∉ exceptional := by
    intro hm
    have := exceptional_le _ hm
    omega
  have hodd : OddSqSum (8 * k + 3) := by
    by_contra hc
    exact hnmem ((h _ hn8).1 hc)
  exact (oddSqSum_iff_triSum3D k).1 hodd

/-- **The A343099 characterization implies Gauss's Eureka theorem.** -/
theorem eureka_of_target (h : Target) : Eureka := by
  intro k
  by_cases hk : k ≤ 78
  · exact triSum3_small k hk
  · exact triSum3_of_triSum3D (triSum3D_of_target h k (by omega))

/-- **The A343099 characterization implies Legendre's three-square theorem for `n ≡ 3 mod 8`.** -/
theorem legendre3_of_target (h : Target) : Legendre3 :=
  eureka_iff_legendre3.1 (eureka_of_target h)

/-- Summary. -/
theorem main (h : Target) : Eureka ∧ Legendre3 :=
  ⟨eureka_of_target h, legendre3_of_target h⟩

/-- Every element of the exceptional set is genuinely non-representable (this is the
direction the characterization needs and is immediate from it). -/
theorem not_oddSqSum_of_mem_exceptional (h : Target) :
    ∀ n ∈ exceptional, ¬ OddSqSum n := by
  intro n hn
  have : n % 8 = 3 := by
    simp only [exceptional, Finset.mem_insert, Finset.mem_singleton] at hn
    rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    all_goals decide
  exact (h n this).2 hn

/-! ## Exact localization of the residual gap

The characterization is *equivalent* to the single infinite statement that every `k ≥ 79` is a
sum of three distinct triangular numbers, together with a finite truth table for `k ≤ 78`
(which is machine checked here by `decide`).  This makes the obstruction exact: the only
non-finite input the characterization needs is `HardTail`, and `HardTail` already implies
Eureka (and hence Legendre for `n ≡ 3 mod 8`).
-/

/-- The single infinite statement left after the finite part of A343099. -/
def HardTail : Prop := ∀ k : ℕ, 79 ≤ k → TriSum3D k

/-- The `k`'s with `8k+3` in the exceptional set. -/
def badK : Finset ℕ := {0, 1, 2, 3, 5, 6, 8, 12, 15, 20, 23, 33, 78}

lemma T_ge_of_ge (c : ℕ) (h : 13 ≤ c) : 91 ≤ T c := by
  have h2 : 2 ∣ c * (c + 1) := even_iff_two_dvd.mp (Nat.even_mul_succ_self c)
  have hh : (c * (c + 1) / 2) * 2 = c * (c + 1) := Nat.div_mul_cancel h2
  unfold T
  nlinarith

/-- Bounded search version of `TriSum3D`, for kernel decision procedures. -/
abbrev TriSum3Db (N k : ℕ) : Prop :=
  ∃ a ∈ Finset.range N, ∃ b ∈ Finset.range N, ∃ c ∈ Finset.range N,
    a < b ∧ b < c ∧ k = T a + T b + T c

theorem triSum3Db_iff {k : ℕ} (hk : k ≤ 78) : TriSum3Db 13 k ↔ TriSum3D k := by
  constructor
  · rintro ⟨a, -, b, -, c, -, hab, hbc, h⟩
    exact ⟨a, b, c, hab, hbc, h⟩
  · rintro ⟨a, b, c, hab, hbc, h⟩
    have hc12 : c ≤ 12 := by
      by_contra hc
      have h13 : 13 ≤ c := by omega
      have := T_ge_of_ge c h13
      omega
    refine ⟨a, by simp only [Finset.mem_range]; omega, b, by simp only [Finset.mem_range]; omega,
      c, by simp only [Finset.mem_range]; omega, hab, hbc, h⟩

/-- The finite truth table for `k ≤ 78`, kernel checked. -/
theorem triSum3Db_truth : ∀ k ∈ Finset.range 79, (TriSum3Db 13 k ↔ k ∉ badK) := by
  decide

theorem finite_truth : ∀ k ∈ Finset.range 79, (TriSum3D k ↔ k ∉ badK) := by
  intro k hk
  simp only [Finset.mem_range] at hk
  rw [← triSum3Db_iff (by omega)]
  exact triSum3Db_truth k (by simp only [Finset.mem_range]; omega)

lemma badK_le : ∀ k ∈ badK, k ≤ 78 := by decide

lemma exceptional_iff_badK (j : ℕ) : 8 * j + 3 ∈ exceptional ↔ j ∈ badK := by
  by_cases hj : j ≤ 78
  · interval_cases j <;> decide
  · have h1 : 8 * j + 3 ∉ exceptional := by
      intro h
      have := exceptional_le _ h
      omega
    have h2 : j ∉ badK := by
      intro h
      have := badK_le j h
      omega
    simp [h1, h2]

/-- **Exact localization**: the characterization holds iff `HardTail` holds and the finite
truth table for `k ≤ 78` is as claimed. -/
theorem target_iff_hardTail_and_finite : Target ↔ HardTail ∧ ∀ k ∈ Finset.range 79,
    (TriSum3D k ↔ k ∉ badK) := by
  constructor
  · intro h
    exact ⟨triSum3D_of_target h, finite_truth⟩
  · rintro ⟨hTail, hfin⟩ n hn
    obtain ⟨j, hj⟩ : ∃ j : ℕ, n = 8 * j + 3 := ⟨n / 8, by omega⟩
    have hexc : n ∈ exceptional ↔ j ∈ badK := by
      rw [hj]
      exact exceptional_iff_badK j
    have hbr : OddSqSum n ↔ TriSum3D j := by
      rw [hj]
      exact oddSqSum_iff_triSum3D j
    have hfin' : TriSum3D j ↔ j ∉ badK := by
      by_cases hj78 : j ≤ 78
      · exact hfin j (by simp only [Finset.mem_range]; omega)
      · have hjn : j ∉ badK := by
          intro h
          have := badK_le j h
          omega
        have htail : TriSum3D j := hTail j (by omega)
        simp [hjn, htail]
    rw [hexc, hbr, hfin']
    simp

/-- Consequently, once the finite truth table is granted, the whole characterization is
equivalent to `HardTail`. -/
theorem target_iff_hardTail (hfin : ∀ k ∈ Finset.range 79, (TriSum3D k ↔ k ∉ badK)) :
    Target ↔ HardTail :=
  ⟨fun h => (target_iff_hardTail_and_finite.1 h).1, fun h => target_iff_hardTail_and_finite.2 ⟨h, hfin⟩⟩

/-- `HardTail` alone implies Eureka. -/
theorem eureka_of_hardTail (h : HardTail) : Eureka := by
  intro k
  by_cases hk : k ≤ 78
  · exact triSum3_small k hk
  · exact triSum3_of_triSum3D (h k (by omega))

/-- `HardTail` alone implies Legendre for `n ≡ 3 mod 8`. -/
theorem legendre3_of_hardTail (h : HardTail) : Legendre3 :=
  eureka_iff_legendre3.1 (eureka_of_hardTail h)

end A343099
