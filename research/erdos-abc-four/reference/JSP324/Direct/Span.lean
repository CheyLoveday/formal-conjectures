-- Frozen reference. Public target signatures restated from the catalogue checks.
/-
Copyright 2026 The Formal Conjectures Authors (definition of f and divergence statement).
Copyright 2026 Peilin Liu (proofs).
SPDX-License-Identifier: Apache-2.0

Adapted from FormalConjectures/ErdosProblems/393.lean.
This file uses individual imports and gives quantitative results and proofs.
-/
import JSP324.Direct.Count

noncomputable section

open Filter Finset
open scoped Nat

namespace Erdos393

noncomputable def f (n : ℕ) : ℕ :=
  sInf {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s ⊆ Finset.Icc a (a + m), a ∈ s ∧ a + m ∈ s ∧
    ∏ i ∈ s, i = n !}

/-- The minimum is attained and has span at most n-1. -/
private lemma witness {n : ℕ} (hn : 2 ≤ n) :
    0 < f n ∧ f n + 1 ≤ n ∧ ∃ a : ℕ, 0 < a ∧
      ∃ S ⊆ Icc a (a+f n), a ∈ S ∧ a+f n ∈ S ∧ ∏ i ∈ S, i = n ! := by
  let U := {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s ⊆ Icc a (a + m), a ∈ s ∧ a + m ∈ s ∧
    ∏ i ∈ s, i = n !}
  have hm : n-1 ∈ U := by
    refine ⟨by omega, 1, Ico 1 (n+1), ?_, ?_, ?_, prod_Ico_id_eq_factorial n⟩
    · intro i hi
      obtain ⟨h1,h2⟩ := mem_Ico.mp hi
      exact mem_Icc.mpr ⟨h1, by omega⟩
    · exact mem_Ico.mpr ⟨le_rfl, by omega⟩
    · exact mem_Ico.mpr ⟨by omega, by omega⟩
  have hle : f n ≤ n-1 := Nat.sInf_le hm
  obtain ⟨hD, a, S, hs, ha, hb, hp⟩ : f n ∈ U := Nat.sInf_mem ⟨_,hm⟩
  have had : a ∣ n ! := hp ▸ dvd_prod_of_mem (fun i => i) ha
  exact ⟨hD, by omega, a, Nat.pos_of_dvd_of_pos had (Nat.factorial_pos n), S, hs, ha, hb, hp⟩

/-- The first-order asymptotic for the minimum span in Erdős problem 393. -/
theorem span_asymptotic :
    Tendsto (fun n : ℕ ↦ (Erdos393.f n : ℝ) / (n : ℝ)) atTop (nhds 1) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨k, hk⟩ := exists_nat_gt (24 / ε)
  have hk' : 0 < k := by exact_mod_cast (show (0:ℝ) < k from (by positivity : (0:ℝ) < 24/ε).trans hk)
  have hkε : 24 < (k : ℝ)*ε := (div_lt_iff₀ hε).mp hk
  filter_upwards [fixed_scale k hk', eventually_ge_atTop 2, eventually_ge_atTop k] with n hs hn hkn
  obtain ⟨hD, hDn, a, ha, S, hS, hsa, hsb, hp⟩ := witness hn
  have h₁ := deficit ha hDn hS hp
  have h₂ := hs a (f n) ha hD hDn S hS hsa hsb hp
  let j := (n-(f n+1))/2
  have h₃ : j*k ≤ 10*n := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    rw [pow_mul]
    exact (Nat.pow_le_pow_left h₁ k).trans h₂
  have h₄ : (n - f n) * k ≤ 22 * n := by
    have h₅ : n - f n ≤ 2*j + 2 := by unfold j; omega
    have h₆ := Nat.mul_le_mul_right k h₅
    rw [Nat.add_mul, mul_assoc] at h₆
    omega
  have hn' : 0 < n := by omega
  have hnR : 0 < (n:ℝ) := by positivity
  have h₇ : ((n:ℝ) - f n) * k ≤ 22 * n := by
    rw [← Nat.cast_sub (by omega : f n ≤ n)]
    exact_mod_cast h₄
  have hle : (f n : ℝ) / n ≤ 1 :=
    (div_le_one hnR).mpr (by exact_mod_cast (show f n ≤ n by omega))
  rw [Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr hle), neg_sub, sub_lt_comm, lt_div_iff₀ hnR]
  apply lt_of_mul_lt_mul_right _ (by positivity : (0:ℝ) ≤ k)
  linarith only [h₇, mul_lt_mul_of_pos_right hkε hnR, hnR]


/-- Logarithmic error in the asymptotic for the minimum span. -/
theorem logarithmic_deficit :
    ∀ᶠ n : ℕ in atTop, n - f n ≤ 8 * Nat.log 2 n + 8 := by
  filter_upwards [polynomial_endpoint, eventually_ge_atTop 2] with n h hn
  obtain ⟨hD,hDn,a,ha,S,hS,hsa,hsb,hp⟩ := witness hn
  have hh := h a (f n) ha hD hDn S hS hsa hsb hp
  have hj := (deficit ha hDn hS hp).trans hh
  have ht : n^4 < 2 ^ ((Nat.log 2 n + 1) * 4) := by
    rw [pow_mul]
    exact (Nat.pow_lt_pow_iff_left (by decide : 4 ≠ 0)).mpr
      (Nat.lt_pow_succ_log_self (by decide) _)
  have := (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp (hj.trans_lt ht)
  omega

/-- Divergence follows already from the estimate with any sufficiently large fixed k. -/
theorem erdos_393 : Tendsto Erdos393.f atTop atTop := by
  apply tendsto_atTop.mpr
  intro m
  filter_upwards [fixed_scale 100 (by decide), eventually_ge_atTop (2*m+10)] with n hk hn
  obtain ⟨hD,hDn,a,ha,S,hS,hsa,hsb,hp⟩ := witness (by omega : 2 ≤ n)
  have h : (n-(f n+1))/2 * 100 ≤ 10*n := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    rw [pow_mul]
    exact (Nat.pow_le_pow_left (deficit ha hDn hS hp) _).trans
      (hk a (f n) ha hD hDn S hS hsa hsb hp)
  omega

theorem finite_level (m : ℕ) : {n : ℕ | Erdos393.f n = m}.Finite := by
  obtain ⟨N,hN⟩ := eventually_atTop.mp (erdos_393.eventually (eventually_gt_atTop m))
  refine (Set.finite_Iio N).subset ?_
  intro n hn
  by_contra! h
  exact (hN n (not_lt.mp h)).ne' hn

/-- The case f(n)=1 occurs only finitely often. -/
theorem finite_one : {n : ℕ | f n = 1}.Finite := finite_level 1

/-- At n=k!-1 the factors k+1 through k! have the required product. -/
theorem factorial_sub_one (k : ℕ) (hk : 3 ≤ k) : f (Nat.factorial k - 1) ≤ (Nat.factorial k - 1) - k := by
  have hk' : k+1 < k ! := by
    have h : 2 ≤ (k-1)! := by
      have t := Nat.factorial_le (by omega : 2 ≤ k-1)
      simpa using t
    have he : k ! = k * (k-1)! := by
      conv => lhs; rw [← Nat.sub_add_cancel (by omega : 1 ≤ k), Nat.factorial_succ]
      rw [Nat.sub_add_cancel (by omega : 1 ≤ k)]
    rw [he]
    nlinarith
  let n := Nat.factorial k - 1
  have hn : n+1 = k ! := by unfold n; omega
  have hkn : k+1 ≤ n := by omega
  have eq := prod_Ico_consecutive (fun i : ℕ => i) (show 1 ≤ k+1 by omega)
    (show k+1 ≤ n+1+1 by omega)
  rw [prod_Ico_id_eq_factorial, prod_Ico_id_eq_factorial, Nat.factorial_succ] at eq
  have hp : ∏ i ∈ Ico (k+1) (n+1+1), i = n ! := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.factorial_pos k)
    rw [eq,hn]
  change f n ≤ n-k
  refine Nat.sInf_le ⟨by omega, k+1, Ico (k+1) (n+1+1), ?_, ?_, ?_, hp⟩
  · intro x hx
    obtain ⟨hl,hu⟩ := mem_Ico.mp hx
    exact mem_Icc.mpr ⟨hl,by omega⟩
  · exact mem_Ico.mpr ⟨le_rfl,by omega⟩
  · exact mem_Ico.mpr ⟨by omega,by omega⟩

theorem unbounded_deficit (m : ℕ) : ∃ n : ℕ, m < n - f n := by
  let k := m+3
  have hk : 3 ≤ k := by omega
  have h := factorial_sub_one k hk
  have ht := Nat.lt_factorial_self hk
  exact ⟨Nat.factorial k - 1, by omega⟩

end Erdos393

