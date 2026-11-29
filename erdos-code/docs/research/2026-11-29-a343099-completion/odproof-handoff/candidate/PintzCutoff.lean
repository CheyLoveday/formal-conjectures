import Mathlib
namespace A343099.PintzCutoff

/-- The lower bound for the actual character value and the upper form-density
bound are incompatible with the two support estimates above the H3 cutoff. -/
theorem lt_cutoff (d h m : ℕ) (ell : ℝ)
    (size : 100000000 * 8 ^ m ≤ d) (count : h ≤ 32 * 2 ^ m)
    (lower : 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ ell)
    (density : ell * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h : ℝ)) :
    d < 100000000 := by
  by_contra! hd
  let y : ℝ := ((d : ℝ) / 100000000) ^ ((6 : ℝ)⁻¹)
  have hratio : 1 ≤ (d : ℝ) / 100000000 := by
    apply (le_div_iff₀ (by norm_num)).2
    exact_mod_cast (show 100000000 ≤ d by omega)
  have hy : 1 ≤ y := by
    simpa [y] using
      (Real.rpow_le_rpow (by norm_num : (0 : ℝ) ≤ 1) hratio
        (by norm_num : 0 ≤ (6 : ℝ)⁻¹))
  have hy0 : 0 < y := lt_of_lt_of_le (by norm_num) hy
  have hy6 : y ^ 6 = (d : ℝ) / 100000000 := by
    apply Real.rpow_inv_natCast_pow
    · positivity
    · decide
  have hd_eq : (d : ℝ) = 100000000 * y ^ 6 := by linarith only [hy6]
  have hsqrt : Real.sqrt (d : ℝ) = 10000 * y ^ 3 := by
    have hs : (10000 * y ^ 3) ^ 2 = (d : ℝ) := by rw [hd_eq]; ring
    rw [← hs, Real.sqrt_sq (by positivity)]
  have hsize : (8 : ℝ) ^ m ≤ y ^ 6 := by
    rw [hy6]
    apply (le_div_iff₀ (by norm_num)).2
    rw [mul_comm]
    exact_mod_cast size
  have hpow : ((2 : ℝ) ^ m) ^ 3 ≤ (y ^ 2) ^ 3 := by
    have hleft : ((2 : ℝ) ^ m) ^ 3 = (8 : ℝ) ^ m := by
      rw [← pow_mul, mul_comm, pow_mul]
      norm_num
    rw [hleft, ← pow_mul]
    exact hsize
  have hsupport : (2 : ℝ) ^ m ≤ y ^ 2 := by
    by_contra! hbad
    exact (not_lt_of_ge hpow) (pow_lt_pow_left₀ hbad (by positivity) (by decide))
  have hcount : (h : ℝ) ≤ 32 * y ^ 2 :=
    (by exact_mod_cast count : (h : ℝ) ≤ 32 * (2 : ℝ) ^ m).trans
      (mul_le_mul_of_nonneg_left hsupport (by norm_num))
  have hlog10 : Real.log 10 < 3 := by
    calc
      Real.log 10 ≤ Real.log 16 := Real.log_le_log (by norm_num) (by norm_num)
      _ = 4 * Real.log 2 := by rw [show (16 : ℝ) = 2 ^ (4 : ℕ) by norm_num, Real.log_pow]; norm_num
      _ < 3 := by linarith [Real.log_two_lt_d9]
  have hlog_eq : Real.log (d : ℝ) = 8 * Real.log 10 + 6 * Real.log y := by
    rw [hd_eq, Real.log_mul (by norm_num) (pow_ne_zero _ hy0.ne'),
      show (100000000 : ℝ) = 10 ^ (8 : ℕ) by norm_num, Real.log_pow, Real.log_pow]
    norm_num
  have hlog : Real.log (d : ℝ) + 16 ≤ 40 * y := by
    linarith [Real.log_le_sub_one_of_pos hy0]
  have hD : (1 : ℝ) ≤ d := by exact_mod_cast (show 1 ≤ d by omega)
  have hden : 0 < Real.log (d : ℝ) + 16 := by linarith [Real.log_nonneg hD]
  have hlower : 1 ≤ ell * (2 * (Real.log (d : ℝ) + 16)) :=
    (div_le_iff₀ (by positivity)).mp lower
  have hbound : Real.sqrt (d : ℝ) ≤ (36 / 5) * (h : ℝ) * (Real.log (d : ℝ) + 16) := by
    calc
      Real.sqrt (d : ℝ) = 1 * Real.sqrt (d : ℝ) := by ring
      _ ≤ (ell * (2 * (Real.log (d : ℝ) + 16))) * Real.sqrt (d : ℝ) :=
        mul_le_mul_of_nonneg_right hlower (Real.sqrt_nonneg _)
      _ = (ell * Real.sqrt (d : ℝ)) * (2 * (Real.log (d : ℝ) + 16)) := by ring
      _ ≤ ((18 / 5) * (h : ℝ)) * (2 * (Real.log (d : ℝ) + 16)) :=
        mul_le_mul_of_nonneg_right density (by positivity)
      _ = (36 / 5) * (h : ℝ) * (Real.log (d : ℝ) + 16) := by ring
  have hupper : (36 / 5) * (h : ℝ) * (Real.log (d : ℝ) + 16) ≤ 9216 * y ^ 3 := by
    calc
      _ ≤ (36 / 5) * (32 * y ^ 2) * (Real.log (d : ℝ) + 16) :=
        mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left hcount (by norm_num)) hden.le
      _ ≤ (36 / 5) * (32 * y ^ 2) * (40 * y) :=
        mul_le_mul_of_nonneg_left hlog (by positivity)
      _ = _ := by ring
  rw [hsqrt] at hbound
  linarith only [hbound.trans hupper, pow_pos hy0 3]

end A343099.PintzCutoff
