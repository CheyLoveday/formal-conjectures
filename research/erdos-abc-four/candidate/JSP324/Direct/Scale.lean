/-
Copyright 2026 Peilin Liu
SPDX-License-Identifier: Apache-2.0
-/
import JSP324.Direct.Product

noncomputable section

open Filter Finset OAI.NumberTheory.ABC
open scoped Nat

namespace Erdos393

private theorem pow_lt_factorial (b : ℕ) : ∀ᶠ n : ℕ in atTop, b ^ n < n ! := by
  have ht := (Real.summable_pow_div_factorial (b:ℝ)).tendsto_atTop_zero
  filter_upwards [ht.eventually (gt_mem_nhds (show (0:ℝ) < 1 by norm_num))] with n hn
  have hn' := (div_lt_one (by exact_mod_cast Nat.factorial_pos n : (0:ℝ) < n !)).mp hn
  exact_mod_cast hn'

/-- The span deficit is bounded by a binary valuation. Use the whole interval
of length D+1 and cancel (D+1)! before taking the valuation. -/
lemma deficit {n a D : ℕ} (ha : 0 < a) (hD : D + 1 ≤ n)
    {S : Finset ℕ} (hs : S ⊆ Icc a (a+D)) (hp : ∏ i ∈ S, i = n !) :
    2 ^ ((n-(D+1))/2) ≤ a+D := by
  have hsub : S ⊆ (range (D+1)).image (fun i => a+i) := by
    intro x hx
    obtain ⟨h₁,h₂⟩ := mem_Icc.mp (hs hx)
    exact mem_image.mpr ⟨x-a, mem_range.mpr (by omega), by omega⟩
  have hd : n ! ∣ (D+1)! * (a+D).choose (D+1) := by
    have h := prod_dvd_prod_of_subset _ _ (fun x : ℕ => x) hsub
    rw [hp, prod_image (by exact (add_right_injective a).injOn)] at h
    rw [← Nat.ascFactorial_eq_prod_range] at h
    have he := Nat.ascFactorial_eq_factorial_mul_choose (a-1) (D+1)
    rw [show a-1+1 = a by omega, show a-1+(D+1) = a+D by omega] at he
    rwa [he] at h
  have hf := Nat.factorial_mul_factorial_dvd_factorial hD
  have hdiv := (Nat.mul_dvd_mul_iff_left (Nat.factorial_pos (D+1))).mp (hf.trans hd)
  let j := (n-(D+1))/2
  have hd' : (2*j)! ∣ (a+D).choose (D+1) :=
    (Nat.factorial_dvd_factorial (Nat.mul_div_le (n-(D+1)) 2)).trans hdiv
  have hne : (a+D).choose (D+1) ≠ 0 := (Nat.choose_pos (by omega)).ne'
  have hh := ((Nat.factorization_le_iff_dvd (Nat.factorial_ne_zero _) hne).mpr hd') 2
  rw [Nat.factorization_factorial_mul Nat.prime_two] at hh
  exact (Nat.pow_le_pow_right (by decide : 0 < 2) ((Nat.le_add_left j _).trans hh)).trans
    (Nat.pow_factorization_choose_le (by omega))

/-- For any fixed number of factors, the endpoint raised to that power
is bounded exponentially in n. The base does not depend on the power. -/
lemma fixed_scale (k : ℕ) (hk : 0 < k) :
    ∀ᶠ n : ℕ in atTop, ∀ a D : ℕ, 0 < a → 0 < D → D+1 ≤ n →
    ∀ S : Finset ℕ, S ⊆ Icc a (a+D) → a ∈ S → a+D ∈ S →
      (∏ i ∈ S, i) = n ! → (a+D)^k ≤ 2^(10*n) := by
  obtain ⟨C, hC, hc⟩ := pair_bound
  let A := C+1
  have hA : 0 < A := by omega
  let M := (k+1)^2
  have small : ∀ᶠ n : ℕ in atTop, ∀ a D : ℕ, 0 < a → 0 < D → D+1 ≤ n →
      ∀ S : Finset ℕ, S ⊆ Icc a (a+D) → a ∈ S → a+D ∈ S →
        (∏ i ∈ S, i) = n ! → (a+D) ≤ 2^(10*n) := by
    filter_upwards [absorb C 3] with n hn
    intro a D ha hd hdn S hs hsa hsb hp
    have hrad (x) (hx : x ∈ S) : radical x ≤ 4^n := by
      have hdiv : x ∣ n ! := hp ▸ dvd_prod_of_mem (fun i => i) hx
      exact (support_bound hdiv (Nat.factorial_ne_zero n)).trans (factorial_support n)
    have h := hc a (a+D) n ha (by omega) (by omega)
    calc
      _ ≤ _ := h
      _ ≤ 2^n * (4^n * 4^n)^2 := Nat.mul_le_mul hn
        (Nat.pow_le_pow_left (Nat.mul_le_mul (hrad a hsa) (hrad _ hsb)) _)
      _ = 2^(9*n) := by
        rw [← mul_pow, ← pow_mul, mul_comm n 2, pow_mul, ← mul_pow, pow_mul]
        norm_num
      _ ≤ 2^(10*n) := Nat.pow_le_pow_right (by decide) (by omega)
  filter_upwards [small, pow_lt_factorial (2^(10*k)),
    absorb (A^k) (3*k + M*4), eventually_ge_atTop 1] with n hsmall hbig hab hn
  intro a D ha hd hdn S hs hsa hsb hp
  have hpos (x) (hx : x ∈ S) := ha.trans_le (mem_Icc.mp (hs hx)).1
  have hbound (x) (hx : x ∈ S) := mem_Icc.mp (hs hx)
  have hmany : k+1 ≤ S.card := by
    by_contra! h
    have hle := prod_le_pow_card S (fun i => i) (a+D) (fun i hi => (hbound i hi).2)
    rw [hp] at hle
    apply hbig.not_ge
    rw [← pow_mul, mul_right_comm, pow_mul]
    exact hle.trans ((Nat.pow_le_pow_left (hsmall a D ha hd hdn S hs hsa hsb hp) _).trans
      (Nat.pow_le_pow_right (by positivity) (by omega)))
  obtain ⟨T, hT, hcard⟩ := exists_subset_card_eq hmany
  have hclose (x) (hx : x ∈ T) (y) (hy : y ∈ T) (hl : x < y) : y-x ≤ n := by
    have := hbound x (hT hx)
    have := hbound y (hT hy)
    omega
  have hr := radical_product hn T (fun x hx => hpos x (hT hx)) hclose
  have hdv : (∏ i ∈ T, i) ∣ n ! := by
    rw [← hp]; exact prod_dvd_prod_of_subset _ _ _ hT
  have hr' := (support_bound hdv (Nat.factorial_ne_zero _)).trans (factorial_support n)
  rw [hcard] at hr
  obtain ⟨x, hx, hmin⟩ := exists_min_image T radical (card_pos.mp (by omega))
  have he : (T.erase x).card = k := by rw [card_erase_of_mem hx, hcard]; omega
  obtain ⟨y, hy, hmin'⟩ := exists_min_image (T.erase x) radical (card_pos.mp (by omega))
  obtain ⟨hne, hy'⟩ := mem_erase.mp hy
  have hrad : radical y ^ k ≤ 4^n * n^M := by
    have hu : (∏ _i ∈ T.erase x, radical y) ≤ ∏ i ∈ T.erase x, radical i := prod_le_prod hmin'
    rw [prod_const, he] at hu
    have hs' : ∏ i ∈ T.erase x, radical i ≤ ∏ i ∈ T, radical i := by
      rw [← prod_erase_mul _ _ hx]
      exact Nat.le_mul_of_pos_right _ (support_pos _)
    exact hu.trans (hs'.trans (hr.trans (Nat.mul_le_mul_right _ hr')))
  have hpair : max x y ≤ C * n^3 * (radical y)^4 := by
    have hprod : radical x * radical y ≤ radical y ^ 2 := by
      rw [sq]; exact Nat.mul_le_mul_right _ (hmin y hy')
    have heq : (radical y)^4 = (radical y ^ 2)^2 := by ring
    rw [heq]
    rcases lt_or_gt_of_ne hne with h|h
    · rw [max_eq_left h.le]
      exact (hc y x n (hpos _ (hT hy')) h (hclose _ hy' _ hx h)).trans
        (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left ((mul_comm _ _).le.trans hprod) _))
    · rw [max_eq_right h.le]
      exact (hc x y n (hpos _ (hT hx)) h (hclose _ hx _ hy' h)).trans
        (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hprod _))
  have hle : a+D ≤ A*n^3 * (radical y)^4 := by
    have h₁ : a ≤ max x y := (hbound x (hT hx)).1.trans (le_max_left _ _)
    have h₂ : n ≤ n^3 * (radical y)^4 :=
      (Nat.le_self_pow (by decide : 3 ≠ 0) n).trans
        (Nat.le_mul_of_pos_right _ (pow_pos (support_pos _) _))
    unfold A
    rw [add_mul, one_mul, add_mul]
    exact Nat.add_le_add (h₁.trans hpair) ((by omega : D ≤ n).trans h₂)
  calc
    _ ≤ (A*n^3 * (radical y)^4)^k := Nat.pow_le_pow_left hle _
    _ = A^k * n^(3*k) * (radical y ^ k)^4 := by
      rw [mul_pow, mul_pow, ← pow_mul, ← pow_mul, mul_comm 4 k, pow_mul (radical y)]
    _ ≤ A^k * n^(3*k) * (4^n * n^M)^4 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hrad 4)
    _ = A^k * n^(3*k + M*4) * (4^n)^4 := by rw [mul_pow, pow_add, pow_mul n M]; ring
    _ ≤ 2^n * (4^n)^4 := Nat.mul_le_mul_right _ hab
    _ = 2^(9*n) := by
      rw [← pow_mul, mul_comm n 4, pow_mul, ← mul_pow, pow_mul]
      norm_num
    _ ≤ _ := Nat.pow_le_pow_right (by decide) (by omega)

end Erdos393

