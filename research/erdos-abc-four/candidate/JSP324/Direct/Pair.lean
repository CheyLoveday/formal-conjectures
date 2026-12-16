/-
Copyright 2026 Peilin Liu
SPDX-License-Identifier: Apache-2.0
-/
module

import OAI.NumberTheory.ABC.Main
public import OAI.NumberTheory.ABC.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Data.Nat.Prime.Factorial
public import Mathlib.NumberTheory.Primorial

@[expose] public section
noncomputable section

open Filter Finset OAI.NumberTheory.ABC
open scoped Nat

namespace Erdos393

lemma support_pos (n : ℕ) : 0 < radical n :=
  prod_pos (fun _ hp => Nat.pos_of_mem_primeFactors hp)

lemma support_bound {m n : ℕ} (h : m ∣ n) (hn : n ≠ 0) :
    radical m ≤ radical n :=
  Nat.le_of_dvd (support_pos _) <|
    prod_dvd_prod_of_subset _ _ id (Nat.primeFactors_mono h hn)

lemma factorial_support (n : ℕ) : radical (n !) ≤ 4 ^ n := by
  have h : (n !).primeFactors = (range (n+1)).filter Nat.Prime := by
    ext p
    rw [Nat.mem_primeFactors, mem_filter, mem_range]
    exact ⟨fun h => ⟨Nat.lt_succ_of_le (h.1.dvd_factorial.mp h.2.1), h.1⟩,
      fun h => ⟨h.2, h.2.dvd_factorial.mpr (Nat.le_of_lt_succ h.1), Nat.factorial_ne_zero _⟩⟩
  unfold radical
  rw [h]
  exact primorial_le_four_pow n

private lemma union_bound {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    radical (a*b) ≤ radical a * radical b := by
  unfold radical
  rw [Nat.primeFactors_mul ha.ne' hb.ne', ← prod_union_inter]
  exact Nat.le_mul_of_pos_right _ (prod_pos (fun p hp =>
    Nat.pos_of_mem_primeFactors (mem_inter.mp hp).1))

private lemma abc_square : ∃ C : ℕ, ∀ a b c : ℕ, 0 < a → 0 < b → Nat.Coprime a b →
    a+b=c → c ≤ C * radical (a*b*c)^2 := by
  obtain ⟨K,hK⟩ := abc.variants.lt_constant_mul 1 zero_lt_one
  obtain ⟨C,hC⟩ := exists_nat_gt K
  refine ⟨C, ?_⟩
  intro a b c ha hb co e
  have hac : Nat.Coprime a c := by simpa [← e] using co
  have hbc : Nat.Coprime b c := by simpa [← e, add_comm a b] using co.symm
  have hpair : ({a,b,c} : Set ℕ).Pairwise Nat.Coprime := by
    intro u hu v hv hn
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hu hv
    rcases hu with rfl|rfl|rfl <;> rcases hv with rfl|rfl|rfl <;>
      first | exact co | exact co.symm | exact hac | exact hac.symm | exact hbc |
        exact hbc.symm | contradiction
  have hbnd := hK a b c ha hb (by omega) hpair e
  rw [show (1+1:ℝ) = ↑(2:ℕ) by norm_num, Real.rpow_natCast] at hbnd
  have ht := hbnd.le.trans (mul_le_mul_of_nonneg_right hC.le (sq_nonneg _))
  exact_mod_cast ht

/-- Control the larger of two factors from their radicals and their distance. -/
theorem pair_bound : ∃ C : ℕ, 0 < C ∧ ∀ x y n : ℕ, 0 < x → x < y → y - x ≤ n →
    y ≤ C * n^3 * (radical x * radical y)^2 := by
  obtain ⟨K, hK⟩ := abc_square
  refine ⟨K+1, by omega, ?_⟩
  intro x y n hx hxy hdiff
  let g := Nat.gcd x (y-x)
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hx
  have hd : 0 < y - x := by omega
  have h₁ : g ∣ x := Nat.gcd_dvd_left _ _
  have h₂ : g ∣ y-x := Nat.gcd_dvd_right _ _
  have h₃ : g ∣ y := by simpa [Nat.add_sub_of_le hxy.le] using dvd_add h₁ h₂
  have hgn := (Nat.le_of_dvd hd h₂).trans hdiff
  have hn : 0 < n := hg.trans_le hgn
  have hsum : x / g + (y-x) / g = y / g := by
    rw [← Nat.add_div_of_dvd_right h₁, Nat.add_sub_of_le hxy.le]
  have hxg := Nat.div_pos (Nat.le_of_dvd hx h₁) hg
  have hdg := Nat.div_pos (Nat.le_of_dvd hd h₂) hg
  have hyg := Nat.div_pos (Nat.le_of_dvd (hx.trans hxy) h₃) hg
  have hrad : radical (x/g * ((y-x)/g) * (y/g)) ≤ n * (radical x * radical y) := by
    have hmid : radical ((y-x)/g) ≤ n :=
      (Nat.le_of_dvd hdg (Nat.prod_primeFactors_dvd _)).trans ((Nat.div_le_self _ _).trans hdiff)
    have hl := support_bound (Nat.div_dvd_of_dvd h₁) hx.ne'
    have hr := support_bound (Nat.div_dvd_of_dvd h₃) (hx.trans hxy).ne'
    refine (union_bound (Nat.mul_pos hxg hdg) hyg).trans ?_
    exact (Nat.mul_le_mul ((union_bound hxg hdg).trans (Nat.mul_le_mul hl hmid)) hr).trans_eq
      (by ring)
  have hW : y/g ≤ (K+1) * (n * (radical x * radical y))^2 :=
    (hK _ _ _ hxg hdg (Nat.coprime_div_gcd_div_gcd hg) hsum).trans
      (Nat.mul_le_mul (by omega) (Nat.pow_le_pow_left hrad _))
  calc
    y = g * (y/g) := (Nat.mul_div_cancel' h₃).symm
    _ ≤ n * ((K+1) * (n * (radical x * radical y))^2) := Nat.mul_le_mul hgn hW
    _ = _ := by ring

/-- A fixed polynomial is eventually smaller than 2^n. -/
theorem absorb (C k : ℕ) : ∀ᶠ n : ℕ in atTop, C * n^k ≤ 2^n := by
  have h := (isLittleO_pow_const_const_pow_of_one_lt (R := ℝ) k (by norm_num : (1:ℝ) < 2)).const_mul_left (C : ℝ)
  filter_upwards [h.bound (by norm_num : (0:ℝ) < 1)] with n hn
  simp only [Real.norm_eq_abs, abs_of_nonneg (by positivity : (0:ℝ) ≤ C * (n:ℝ)^k),
    abs_of_nonneg (by positivity : (0:ℝ) ≤ 2^n), one_mul] at hn
  exact_mod_cast hn

end Erdos393

