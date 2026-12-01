import PintzPointExport
import RealAbelSign

open Filter Set
open scoped Topology

namespace A343099.PointCounterAudit

open JacobiAbel (Lreal)
open Consolidated.Cutoff (LargeBad)
open PintzPoint (signPoint)

/-- A negative value at the selected point forces a native real zero strictly
between that point and the positive endpoint `1`.  A zero at the selected point
itself is not a counterexample to the frozen `0 ≤` condition. -/
theorem exists_zero_right_of_signPoint_neg {d : ℕ} (hd : LargeBad d)
    (hneg : Lreal d (signPoint (d : ℝ)) < 0) :
    ∃ γ : ℝ, signPoint (d : ℝ) < γ ∧ γ < 1 ∧ Lreal d γ = 0 := by
  have hlarge : 1000000 ≤ d := le_trans (by decide) hd.2.2.2
  have hM : (1000000 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hlarge
  have hβ19 : 19 / 20 ≤ signPoint (d : ℝ) :=
    PintzPoint.signPoint_ge_nineteen_twentieths hM
  have hβ1 : signPoint (d : ℝ) < 1 :=
    PintzPoint.signPoint_lt_one (by linarith)
  have hcont : ContinuousOn (Lreal d) (Set.Icc (signPoint (d : ℝ)) 1) :=
    RealAbelSign.continuousOn_Icc hd.2.1.1 hβ19 (by norm_num)
  have hmem : (0 : ℝ) ∈ Set.Ioo (Lreal d (signPoint (d : ℝ))) (Lreal d 1) :=
    ⟨hneg, RealAbelSign.Lreal_pos_one hd.2.1.1⟩
  obtain ⟨γ, hγ, hzero⟩ := intermediate_value_Ioo hβ1.le hcont hmem
  exact ⟨γ, hγ.1, hγ.2, hzero⟩

/-- The logarithm of the exact scale occurring in `signPoint`. -/
theorem log_signPointScale_le {M : ℝ} (hM : 1000000 ≤ M) :
    Real.log (1000 * ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) ≤
      1.05 * (Real.log M + 16) := by
  set T : ℝ := Real.log M + 16 with hT
  have hMpos : 0 < M := by linarith
  have hMge1 : 1 ≤ M := by linarith
  have hT16 : 16 ≤ T := by
    have h := Real.log_nonneg hMge1
    simp only [hT]
    linarith
  have hMT : 16000000 ≤ M * T := by
    have h : 1000000 * 16 ≤ M * T :=
      mul_le_mul hM hT16 (by norm_num) (by linarith)
    linarith
  set Y : ℕ := ⌈1000 * M * T⌉₊ with hYdef
  have hYlo : 1000 * M * T ≤ (Y : ℝ) := Nat.le_ceil _
  have hYhi : (Y : ℝ) < 1000 * M * T + 1 := Nat.ceil_lt_add_one (by positivity)
  have hXle : (1000 : ℝ) * (Y : ℝ) ≤ 1001000 * (M * T) := by
    nlinarith
  have hXpos : (0 : ℝ) < 1000 * (Y : ℝ) := by
    have hY0 : 0 ≤ (Y : ℝ) := Nat.cast_nonneg _
    nlinarith [hYlo, hMT]
  have hlog1001 : Real.log 1001000 ≤ 14 := by
    have h1 : Real.log 1001000 ≤ Real.log ((2 ^ 20 : ℕ) : ℝ) := by
      apply Real.log_le_log (by norm_num)
      norm_num
    have h2 : Real.log ((2 ^ 20 : ℕ) : ℝ) = 20 * Real.log 2 := by
      rw [Nat.cast_pow, Nat.cast_ofNat, Real.log_pow]
      push_cast
      ring
    rw [h2] at h1
    linarith [Real.log_two_lt_d9]
  have hexp3 : (20 : ℝ) ≤ Real.exp 3 := by
    have h1 : (2.7182818283 : ℝ) ^ 3 ≤ Real.exp 1 ^ 3 :=
      pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le 3
    have h2 : Real.exp (3 : ℝ) = Real.exp 1 ^ 3 := by
      rw [show (3 : ℝ) = ((3 : ℕ) : ℝ) * 1 by norm_num, Real.exp_nat_mul]
    rw [h2]
    exact (by norm_num : (20 : ℝ) ≤ 2.7182818283 ^ 3).trans h1
  have hlog20 : Real.log 20 ≤ 3 := by
    rw [Real.log_le_iff_le_exp (by norm_num)]
    exact hexp3
  have hTpos : 0 < T := by linarith
  have hlogT : Real.log T ≤ T / 20 + 2 := by
    have h1 := Real.log_le_sub_one_of_pos (show (0 : ℝ) < T / 20 by linarith)
    rw [Real.log_div (ne_of_gt hTpos) (by norm_num : (20 : ℝ) ≠ 0)] at h1
    linarith
  have h1 : Real.log (1000 * (Y : ℝ)) ≤ Real.log (1001000 * (M * T)) :=
    Real.log_le_log hXpos hXle
  have h2 : Real.log (1001000 * (M * T)) =
      Real.log 1001000 + Real.log M + Real.log T := by
    rw [Real.log_mul (by norm_num : (1001000 : ℝ) ≠ 0) (by positivity : M * T ≠ 0),
      Real.log_mul (ne_of_gt hMpos) (ne_of_gt hTpos)]
    ring
  have hMdef : Real.log M = T - 16 := by simp only [hT]; ring
  change Real.log (1000 * ((⌈1000 * M * T⌉₊ : ℕ) : ℝ)) ≤ 1.05 * T
  rw [← hYdef]
  linarith

/-- On `LargeBad`, the selected point is strictly left of the classical
threshold `1 - c/log d` for every `c ≤ 1/2`. -/
theorem signPoint_lt_classical_threshold {d : ℕ} (hd : LargeBad d)
    {c : ℝ} (hc : c ≤ 1 / 2) :
    signPoint (d : ℝ) < 1 - c / Real.log (d : ℝ) := by
  have hlarge : 1000000 ≤ d := le_trans (by decide) hd.2.2.2
  have hM : (1000000 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hlarge
  have hdR : (100000000 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd.2.2.2
  have hMpos : (0 : ℝ) < (d : ℝ) := by linarith
  have hexp18 : Real.exp 18 ≤ (100000000 : ℝ) := by
    have h1 : Real.exp 1 ^ 18 ≤ (2.7182818286 : ℝ) ^ 18 :=
      pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le 18
    have h2 : Real.exp (18 : ℝ) = Real.exp 1 ^ 18 := by
      rw [show (18 : ℝ) = ((18 : ℕ) : ℝ) * 1 by norm_num, Real.exp_nat_mul]
    rw [h2]
    exact h1.trans (by norm_num)
  have hlog18 : 18 ≤ Real.log (d : ℝ) := by
    rw [Real.le_log_iff_exp_le hMpos]
    exact hexp18.trans hdR
  have hlogpos : 0 < Real.log (d : ℝ) := by linarith
  have hlogXle := log_signPointScale_le hM
  have hlogXlt : Real.log (1000 *
      ((⌈1000 * (d : ℝ) * (Real.log (d : ℝ) + 16)⌉₊ : ℕ) : ℝ)) <
      2 * Real.log (d : ℝ) := by
    nlinarith
  have hXK1 : (1 : ℝ) ≤
      ((⌈1000 * (d : ℝ) * (Real.log (d : ℝ) + 16)⌉₊ : ℕ) : ℝ) := by
    have hlognonneg : 0 ≤ Real.log (d : ℝ) := hlogpos.le
    have hx : (1 : ℝ) ≤ 1000 * (d : ℝ) * (Real.log (d : ℝ) + 16) := by
      nlinarith
    exact hx.trans (Nat.le_ceil _)
  have hlogXpos : 0 < Real.log (1000 *
      ((⌈1000 * (d : ℝ) * (Real.log (d : ℝ) + 16)⌉₊ : ℕ) : ℝ)) := by
    apply Real.log_pos
    nlinarith
  have hcdiv : c / Real.log (d : ℝ) ≤ (1 / 2) / Real.log (d : ℝ) :=
    div_le_div_of_nonneg_right hc hlogpos.le
  have hinv : (1 / 2) / Real.log (d : ℝ) < 1 / Real.log (1000 *
      ((⌈1000 * (d : ℝ) * (Real.log (d : ℝ) + 16)⌉₊ : ℕ) : ℝ)) := by
    have htwo : (1 / 2 : ℝ) / Real.log (d : ℝ) = 1 / (2 * Real.log (d : ℝ)) := by
      field_simp
    rw [htwo]
    exact one_div_lt_one_div_of_lt hlogXpos hlogXlt
  simp only [PintzPoint.signPoint]
  linarith

#print axioms A343099.PointCounterAudit.exists_zero_right_of_signPoint_neg
#print axioms A343099.PointCounterAudit.log_signPointScale_le
#print axioms A343099.PointCounterAudit.signPoint_lt_classical_threshold

end A343099.PointCounterAudit
