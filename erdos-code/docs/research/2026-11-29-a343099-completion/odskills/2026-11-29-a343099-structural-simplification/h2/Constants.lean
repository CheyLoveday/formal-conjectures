import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace A343099.H2Constants

/-- Quantitative comparison at `X = d^4`, written with `t = √d`.
The hypotheses are the two estimates on the same divisor sum `a`. -/
theorem finite_density_of_estimates (t ell a h : ℝ) (ht : 10000 ≤ t) (hh : 1 ≤ h)
    (hyperbola : t^8 * ell - (9 / 4) * t^5 ≤ a)
    (strip : 2 * a ≤ h * ((85 / 12) * t^7 + 19 * t^4 + 8)) :
    ell * t ≤ (18 / 5) * h := by
  have ht1 : 1 ≤ t := by linarith
  have ht0 : 0 < t := by linarith
  have hh0 : 0 ≤ h := by linarith
  have h4 : t^4 ≤ t^6 := pow_le_pow_right₀ ht1 (by decide)
  have h5 : t^5 ≤ t^6 := pow_le_pow_right₀ ht1 (by decide)
  have h6 : 1 ≤ t^6 := one_le_pow₀ ht1
  have h7 : 10000 * t^6 ≤ t^7 := by
    rw [show t^7 = t * t^6 by ring]
    exact mul_le_mul_of_nonneg_right ht (by positivity)
  have stripError : 19 * t^4 + 8 ≤ (27 / 10000) * t^7 := by
    linarith only [h4, h6, h7]
  have stripErrorScaled := mul_le_mul_of_nonneg_left stripError hh0
  have hyperbolaError : (9 / 2) * t^5 ≤ (9 / 20000) * t^7 := by
    linarith only [h5, h7]
  have hyperbolaErrorScaled : (9 / 2) * t^5 ≤ h * ((9 / 20000) * t^7) :=
    hyperbolaError.trans (le_mul_of_one_le_left (by positivity) hh)
  have slack : (85 / 12 + 63 / 20000) * (h * t^7) ≤ (36 / 5) * (h * t^7) :=
    mul_le_mul_of_nonneg_right (by norm_num) (by positivity)
  apply le_of_mul_le_mul_left (a := 2 * t^7) _ (by positivity)
  nlinarith only [hyperbola, strip, stripErrorScaled, hyperbolaErrorScaled, slack]

private theorem root_bounds (d : ℕ) (hd : 100000000 ≤ d)
    (u : ℝ) (hu : 0 < u) (hud : u^64 = (d : ℝ)) : 40 < u^13 ∧ 1000 < u^93 := by
  have hdR : (100000000 : ℝ) ≤ d := by exact_mod_cast hd
  have hu1 : 1 < u := by
    apply lt_of_pow_lt_pow_left₀ 64 hu.le
    rw [hud]
    norm_num
    linarith
  constructor
  · apply lt_of_pow_lt_pow_left₀ 64 (pow_nonneg hu.le 13)
    calc
      (40 : ℝ)^64 < (100000000 : ℝ)^13 := by norm_num
      _ ≤ (d : ℝ)^13 := pow_le_pow_left₀ (by norm_num) hdR 13
      _ = (u^13)^64 := by rw [← hud, ← pow_mul, ← pow_mul]
  · calc
      (1000 : ℝ) < 100000000 := by norm_num
      _ ≤ (d : ℝ) := hdR
      _ = u^64 := hud.symm
      _ ≤ u^93 := pow_le_pow_right₀ hu1.le (by norm_num)

/-- The reconstructed real comparison uses the upper density bound only. -/
theorem power_bound_of_finite_density (d h : ℕ) (u ell comparison : ℝ)
    (hd : 100000000 ≤ d) (hu : 0 < u) (hud : u^64 = (d : ℝ))
    (density : ell * u^32 ≤ (18 / 5) * (h : ℝ))
    (abel : 1 - 1 / u^93 - (9 / 4 : ℝ) * (31 / 15) / u^13 -
      31 * ell * u^3 ≤ comparison) (sign : comparison ≤ 0) :
    d^29 < (128 * h)^64 := by
  obtain ⟨h13, h93⟩ := root_bounds d hd u hu hud
  have error1 : 1 / u^93 < (1 / 1000 : ℝ) := by
    apply (div_lt_div_iff₀ (pow_pos hu 93) (by norm_num)).2
    linarith
  have error2 : (9 / 4 : ℝ) * (31 / 15) / u^13 < (9 / 4 : ℝ) * (31 / 15) / 40 := by
    apply (div_lt_div_iff₀ (pow_pos hu 13) (by norm_num)).2
    linarith
  have hlower : (7 / 8 : ℝ) < 31 * ell * u^3 := by
    linarith only [error1, error2, abel, sign]
  have hscaled : (7 / 8 : ℝ) * u^29 < 31 * ((18 / 5) * (h : ℝ)) := by
    calc
      (7 / 8 : ℝ) * u^29 < (31 * ell * u^3) * u^29 :=
        mul_lt_mul_of_pos_right hlower (pow_pos hu 29)
      _ = 31 * ell * (u^3 * u^29) := by ring
      _ = 31 * (ell * u^32) := by rw [← pow_add]; ring
      _ ≤ 31 * ((18 / 5) * (h : ℝ)) := mul_le_mul_of_nonneg_left density (by norm_num)
  have hh0 : (0 : ℝ) ≤ h := by positivity
  have hsmall : u^29 < 128 * (h : ℝ) := by linarith only [hscaled, hh0]
  have hpowers : (u^29)^64 < (128 * (h : ℝ))^64 :=
    pow_lt_pow_left₀ hsmall (pow_nonneg hu.le 29) (by decide)
  have hcomm : (u^29)^64 = (u^64)^29 := by rw [← pow_mul, ← pow_mul]
  rw [hcomm, hud] at hpowers
  exact_mod_cast hpowers

/-- The constant `128` still gives a strict contradiction at the old cutoff. -/
theorem power_gap (d h m : ℕ)
    (size : 100000000 * 8^m ≤ d) (count : h ≤ 32 * 2^m) :
    (128 * h)^64 < d^29 := by
  have base : (128 * 32 : ℕ)^64 < (100000000 : ℕ)^29 := by norm_num
  have step : (2 : ℕ)^64 ≤ 8^29 := by norm_num
  calc
    (128 * h)^64 ≤ (128 * (32 * 2^m))^64 :=
      Nat.pow_le_pow_left (Nat.mul_le_mul_left 128 count) 64
    _ = (128 * 32)^64 * (2^64)^m := by
      rw [← Nat.mul_assoc, Nat.mul_pow, ← pow_mul (2 : ℕ) m 64,
        ← pow_mul (2 : ℕ) 64 m, Nat.mul_comm m 64]
    _ < (100000000 : ℕ)^29 * (2^64)^m :=
      Nat.mul_lt_mul_of_pos_right base (by positivity)
    _ ≤ (100000000 : ℕ)^29 * (8^29)^m :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_left step m)
    _ = (100000000 * 8^m)^29 := by
      rw [Nat.mul_pow, ← pow_mul (8 : ℕ) 29 m, ← pow_mul (8 : ℕ) m 29,
        Nat.mul_comm m 29]
    _ ≤ d^29 := Nat.pow_le_pow_left size 29

#print axioms finite_density_of_estimates
#print axioms power_bound_of_finite_density
#print axioms power_gap

end A343099.H2Constants
