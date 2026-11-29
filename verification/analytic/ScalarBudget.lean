import PintzCutoff

/-!
# The L-one scalar budget at the exact threshold `c = 288/625`

The archived `A343099.PintzCutoff.lt_cutoff` uses the L-one bound
`1/(2*(log d + 16)) <= L(1)`.  Here the same argument is run with an arbitrary
constant `c`:

  `c/(log d + 16) <= L(1)`  and  `L(1)*sqrt d <= (18/5)*h(d)`  and
  `100000000 * 8^m <= d`, `h(d) <= 32*2^m`, `d >= 10^8`

are contradictory as soon as `c > 288/625 = 0.4608`, and the threshold is sharp
for this argument because the conclusion is `10000 <= 4608/c`.

This is a strict generalization: `lt_cutoff` is the case `c = 1/2`.
-/

namespace A343099.PintzCutoff

/-- The threshold `288/625 = 4608/10000` is exactly the constant produced by
combining `sqrt d = 10^4 y^3`, `log d + 16 <= 40 y` and `h <= 32 y^2`. -/
theorem lt_cutoff_of_const (d h m : ℕ) (ell c : ℝ)
    (hc : 288/625 < c)
    (size : 100000000 * 8 ^ m ≤ d) (count : h ≤ 32 * 2 ^ m)
    (lower : c / (Real.log (d : ℝ) + 16) ≤ ell)
    (density : ell * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h : ℝ)) :
    d < 100000000 := by
  by_contra! hd
  have hcpos : 0 < c := by linarith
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
  have hlower : c ≤ ell * (Real.log (d : ℝ) + 16) :=
    (div_le_iff₀ hden).mp lower
  have hone : 1 ≤ ell * (Real.log (d : ℝ) + 16) / c := by
    rw [le_div_iff₀ hcpos]
    linarith only [hlower]
  have hbound : Real.sqrt (d : ℝ) ≤
      (18 / (5 * c)) * (h : ℝ) * (Real.log (d : ℝ) + 16) := by
    calc
      Real.sqrt (d : ℝ) = 1 * Real.sqrt (d : ℝ) := by ring
      _ ≤ (ell * (Real.log (d : ℝ) + 16) / c) * Real.sqrt (d : ℝ) :=
        mul_le_mul_of_nonneg_right hone (Real.sqrt_nonneg _)
      _ = (ell * Real.sqrt (d : ℝ)) * ((Real.log (d : ℝ) + 16) / c) := by ring
      _ ≤ ((18 / 5) * (h : ℝ)) * ((Real.log (d : ℝ) + 16) / c) :=
        mul_le_mul_of_nonneg_right density (by positivity)
      _ = (18 / (5 * c)) * (h : ℝ) * (Real.log (d : ℝ) + 16) := by
        field_simp
  have hupper : (18 / (5 * c)) * (h : ℝ) * (Real.log (d : ℝ) + 16) ≤
      (4608 / c) * y ^ 3 := by
    calc
      _ ≤ (18 / (5 * c)) * (32 * y ^ 2) * (Real.log (d : ℝ) + 16) := by
        apply mul_le_mul_of_nonneg_right
        · apply mul_le_mul_of_nonneg_left hcount
          positivity
        · linarith only [hden]
      _ ≤ (18 / (5 * c)) * (32 * y ^ 2) * (40 * y) := by
        apply mul_le_mul_of_nonneg_left hlog
        positivity
      _ = (4608 / c) * y ^ 3 := by
        field_simp
        ring
  rw [hsqrt] at hbound
  have hfinal : (10000 : ℝ) ≤ 4608 / c := by
    have hy3 : 0 < y ^ 3 := pow_pos hy0 3
    have := hbound.trans hupper
    exact le_of_mul_le_mul_right (by linarith only [this]) hy3
  have : (10000 : ℝ) * c ≤ 4608 := by
    rw [le_div_iff₀ hcpos] at hfinal
    linarith only [hfinal]
  have hc' : c ≤ (288 : ℝ)/625 := by
    have h2 : (288:ℝ)/625 = 4608/10000 := by norm_num
    rw [h2, le_div_iff₀ (by norm_num : (0:ℝ) < 10000)]
    linarith only [this]
  linarith only [hc, hc']

/-- Compatibility: the archived statement is the case `c = 1/2`. -/
theorem lt_cutoff_recovered (d h m : ℕ) (ell : ℝ)
    (size : 100000000 * 8 ^ m ≤ d) (count : h ≤ 32 * 2 ^ m)
    (lower : 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ ell)
    (density : ell * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h : ℝ)) :
    d < 100000000 := by
  refine lt_cutoff_of_const d h m ell (1/2) (by norm_num) size count ?_ density
  have h2 : (1:ℝ)/2 / (Real.log (d:ℝ) + 16) = 1 / (2 * (Real.log (d:ℝ) + 16)) := by
    rw [div_div]
  rw [h2]
  exact lower

#print axioms lt_cutoff_of_const
#print axioms lt_cutoff_recovered

end A343099.PintzCutoff
