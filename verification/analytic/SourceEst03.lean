import PintzPointExport

/-!
# SOURCE-EST-03: exact scale and margin controls for `signPoint`

These are arithmetic controls only. No derivative bound, endpoint lower bound,
zero-free region, or moving-point sign theorem is assumed or concluded.
-/

namespace A343099.PointSignSource

open A343099.PintzPoint

/-- The argument of the logarithm in `signPoint M`. -/
noncomputable def pointArgument (M : ℝ) : ℝ :=
  1000 * ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)

/-- The upper logarithm estimate already used internally by `PintzPoint`. -/
theorem log_pointArgument_le {M : ℝ} (hM : 1000000 ≤ M) :
    Real.log (pointArgument M) ≤ 1.05 * (Real.log M + 16) := by
  have hMpos : (0 : ℝ) < M := by linarith
  set T : ℝ := Real.log M + 16 with hT
  have hT16 : 16 ≤ T := by
    have h := Real.log_nonneg (by linarith : (1 : ℝ) ≤ M)
    simp only [hT]
    linarith
  have hMT : 16000000 ≤ M * T := by
    have h : 1000000 * 16 ≤ M * T :=
      mul_le_mul hM hT16 (by norm_num) (by linarith)
    linarith
  set Y : ℕ := ⌈1000 * M * T⌉₊ with hYdef
  have hYhi : (Y : ℝ) < 1000 * M * T + 1 := Nat.ceil_lt_add_one (by positivity)
  have hXeq : pointArgument M = 1000 * (Y : ℝ) := by
    simp only [pointArgument, hYdef, hT]
  have hXpos : 0 < pointArgument M := by rw [hXeq]; positivity
  have hXle : pointArgument M ≤ 1001000 * (M * T) := by
    rw [hXeq]
    nlinarith [hYhi, hMT]
  have hlog_two : Real.log 2 < 0.6931471808 := Real.log_two_lt_d9
  have hlog1001 : Real.log 1001000 ≤ 14 := by
    have h1 : Real.log 1001000 ≤ Real.log ((2 ^ 20 : ℕ) : ℝ) := by
      apply Real.log_le_log (by norm_num)
      norm_num
    have h2 : Real.log ((2 ^ 20 : ℕ) : ℝ) = 20 * Real.log 2 := by
      rw [Nat.cast_pow, Nat.cast_ofNat, Real.log_pow]
      push_cast
      ring
    rw [h2] at h1
    linarith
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
    rw [Real.log_div (by linarith : T ≠ 0) (by norm_num : (20 : ℝ) ≠ 0)] at h1
    linarith
  have h1 : Real.log (pointArgument M) ≤ Real.log (1001000 * (M * T)) :=
    Real.log_le_log hXpos hXle
  have h2 : Real.log (1001000 * (M * T)) =
      Real.log 1001000 + Real.log M + Real.log T := by
    rw [Real.log_mul (by norm_num : (1001000 : ℝ) ≠ 0) (by positivity : M * T ≠ 0),
      Real.log_mul (ne_of_gt hMpos) (ne_of_gt hTpos)]
    ring
  have hMdef : Real.log M = T - 16 := by simp only [hT]; ring
  rw [hT]
  linarith

theorem sixteen_le_log_of_large {M : ℝ} (hM : 100000000 ≤ M) :
    16 ≤ Real.log M := by
  have hexp : Real.exp 16 ≤ (100000000 : ℝ) := by
    calc
      Real.exp 16 = Real.exp 1 ^ (16 : ℕ) := by
        rw [show (16 : ℝ) = ((16 : ℕ) : ℝ) * 1 by norm_num, Real.exp_nat_mul]
      _ ≤ (3 : ℝ) ^ (16 : ℕ) :=
        pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_three.le 16
      _ ≤ 100000000 := by norm_num
  have hlog := Real.log_le_log (Real.exp_pos 16) (hexp.trans hM)
  rwa [Real.log_exp] at hlog

theorem log_pointArgument_pos {M : ℝ} (hM : 1000000 ≤ M) :
    0 < Real.log (pointArgument M) := by
  have hlogM : 0 ≤ Real.log M := Real.log_nonneg (by linarith)
  have hK1 : (1 : ℝ) ≤ ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ) := by
    have hx : (1 : ℝ) ≤ 1000 * M * (Real.log M + 16) := by nlinarith
    exact hx.trans (Nat.le_ceil _)
  have hX1 : 1 < pointArgument M := by
    simp only [pointArgument]
    nlinarith
  exact Real.log_pos hX1

/-- On the whole LargeBad size range, the native logarithm is less than
`4 * log M`. -/
theorem log_pointArgument_lt_four_mul_log {M : ℝ} (hM : 100000000 ≤ M) :
    Real.log (pointArgument M) < 4 * Real.log M := by
  have hlog16 := sixteen_le_log_of_large hM
  have hlogpos : 0 < Real.log M := by linarith
  have hupper := log_pointArgument_le (by linarith : 1000000 ≤ M)
  nlinarith

/-- EKN/Tatuzawa Lemma 3's zero-free-window hypothesis starts strictly to the
right of the actual native selected point. -/
theorem signPoint_lt_tatuzawa_window_start {M : ℝ} (hM : 100000000 ≤ M) :
    signPoint M < 1 - 1 / (4 * Real.log M) := by
  have hlog16 := sixteen_le_log_of_large hM
  have hlogpos : 0 < Real.log M := by linarith
  have hLpos := log_pointArgument_pos (by linarith : 1000000 ≤ M)
  have hlt := log_pointArgument_lt_four_mul_log hM
  have hinv : 1 / (4 * Real.log M) < 1 / Real.log (pointArgument M) := by
    exact (div_lt_div_iff₀ (by positivity) hLpos).2 (by simpa using hlt)
  change 1 - 1 / Real.log (pointArgument M) < 1 - 1 / (4 * Real.log M)
  linarith

/-- A quadratic-log derivative envelope, even with constant one, is too large
for the EKN endpoint candidate at the native moving-point distance. -/
theorem ekn_margin_fails {M κ : ℝ} (hM : 100000000 ≤ M) (hκ : 1 ≤ κ) :
    0.655 / (Real.exp 1 * Real.log M) <
      κ * (Real.log M) ^ 2 / Real.log (pointArgument M) := by
  have hlog16 := sixteen_le_log_of_large hM
  have hlogpos : 0 < Real.log M := by linarith
  have hLpos := log_pointArgument_pos (by linarith : 1000000 ≤ M)
  have hupper := log_pointArgument_le (by linarith : 1000000 ≤ M)
  have hL21 : Real.log (pointArgument M) ≤ (21 / 10 : ℝ) * Real.log M := by nlinarith
  have hsq : (21 / 10 : ℝ) ≤ (Real.log M) ^ 2 := by nlinarith
  have hcube21 : (21 / 10 : ℝ) * Real.log M ≤ (Real.log M) ^ 3 := by
    have h := mul_le_mul_of_nonneg_right hsq hlogpos.le
    nlinarith
  have hcube : (Real.log M) ^ 3 ≤ κ * (Real.log M) ^ 3 := by
    simpa only [one_mul] using
      (mul_le_mul_of_nonneg_right hκ (show 0 ≤ (Real.log M) ^ 3 by positivity))
  have hg : 1 / Real.log M ≤
      κ * (Real.log M) ^ 2 / Real.log (pointArgument M) := by
    rw [div_le_div_iff₀ hlogpos hLpos]
    calc
      1 * Real.log (pointArgument M) ≤ (21 / 10 : ℝ) * Real.log M := by simpa using hL21
      _ ≤ (Real.log M) ^ 3 := hcube21
      _ ≤ κ * (Real.log M) ^ 3 := hcube
      _ = κ * (Real.log M) ^ 2 * Real.log M := by ring
  have he : (0.655 : ℝ) < Real.exp 1 := by linarith [Real.exp_one_gt_d9]
  have haul : 0.655 / (Real.exp 1 * Real.log M) < 1 / Real.log M := by
    rw [div_lt_div_iff₀ (mul_pos (Real.exp_pos 1) hlogpos) hlogpos]
    nlinarith [mul_lt_mul_of_pos_right he hlogpos]
  exact haul.trans_le hg

/-- The same envelope fails against the desired endpoint scale. -/
theorem target_scale_margin_fails {M κ : ℝ} (hM : 100000000 ≤ M) (hκ : 1 ≤ κ) :
    1 / (2 * (Real.log M + 16)) <
      κ * (Real.log M) ^ 2 / Real.log (pointArgument M) := by
  have hlog16 := sixteen_le_log_of_large hM
  have hlogpos : 0 < Real.log M := by linarith
  have hLpos := log_pointArgument_pos (by linarith : 1000000 ≤ M)
  have hupper := log_pointArgument_le (by linarith : 1000000 ≤ M)
  have hL21 : Real.log (pointArgument M) ≤ (21 / 10 : ℝ) * Real.log M := by nlinarith
  have hsq : (21 / 10 : ℝ) ≤ (Real.log M) ^ 2 := by nlinarith
  have hcube21 : (21 / 10 : ℝ) * Real.log M ≤ (Real.log M) ^ 3 := by
    have h := mul_le_mul_of_nonneg_right hsq hlogpos.le
    nlinarith
  have hcube : (Real.log M) ^ 3 ≤ κ * (Real.log M) ^ 3 := by
    simpa only [one_mul] using
      (mul_le_mul_of_nonneg_right hκ (show 0 ≤ (Real.log M) ^ 3 by positivity))
  have hg : 1 / Real.log M ≤
      κ * (Real.log M) ^ 2 / Real.log (pointArgument M) := by
    rw [div_le_div_iff₀ hlogpos hLpos]
    calc
      1 * Real.log (pointArgument M) ≤ (21 / 10 : ℝ) * Real.log M := by simpa using hL21
      _ ≤ (Real.log M) ^ 3 := hcube21
      _ ≤ κ * (Real.log M) ^ 3 := hcube
      _ = κ * (Real.log M) ^ 2 * Real.log M := by ring
  have ht : 1 / (2 * (Real.log M + 16)) < 1 / Real.log M := by
    rw [div_lt_div_iff₀ (by nlinarith : (0 : ℝ) < 2 * (Real.log M + 16)) hlogpos]
    nlinarith
  exact ht.trans_le hg

/-- Direct native-domain corollary: EKN's zero-free window never reaches the
frozen point of a `LargeBad` discriminant. -/
theorem largeBad_signPoint_lt_tatuzawa_window_start (d : ℕ)
    (hd : A343099.Consolidated.Cutoff.LargeBad d) :
    signPoint (d : ℝ) < 1 - 1 / (4 * Real.log (d : ℝ)) := by
  apply signPoint_lt_tatuzawa_window_start
  exact_mod_cast hd.2.2.2

#print axioms A343099.PointSignSource.log_pointArgument_le
#print axioms A343099.PointSignSource.log_pointArgument_lt_four_mul_log
#print axioms A343099.PointSignSource.signPoint_lt_tatuzawa_window_start
#print axioms A343099.PointSignSource.largeBad_signPoint_lt_tatuzawa_window_start
#print axioms A343099.PointSignSource.ekn_margin_fails
#print axioms A343099.PointSignSource.target_scale_margin_fails

end A343099.PointSignSource
