-- Frozen reference. Public target signatures restated from the catalogue checks.
module
public import Erdos373Abc.Main
public import OAI.NumberTheory.ABC.Main

/-!
The factorial variant of Problem 977. Use the entire prime support up to P,
the greatest prime in n!+1, and let the exponent in abc approach one.
-/
@[expose] public section
open Filter AbcConsequences
open scoped Nat

theorem Erdos373.erdos_373 : Set.Finite Erdos373.S :=
  Erdos373Abc.finite_of_abc OAI.NumberTheory.ABC.abc

namespace Erdos977

private lemma large_prime (n : ℕ) : n < Nat.maxPrimeFac (n ! + 1) := by
  have h : 1 < n ! + 1 := Nat.succ_lt_succ (Nat.factorial_pos n)
  have hp := Nat.prime_maxPrimeFac_of_one_lt h
  by_contra! hn
  have hd := hp.dvd_factorial.mpr hn
  exact hp.not_dvd_one ((Nat.dvd_add_iff_right hd).mpr Nat.maxPrimeFac_dvd)

private lemma abc_log {η : ℝ} (hη : 0 < η) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ n : ℕ, 1 ≤ n →
      n * Real.log n - n ≤ K + (1+η) * Chebyshev.theta (Nat.maxPrimeFac (n ! + 1)) := by
  obtain ⟨k,hk,h⟩ := exists_const OAI.NumberTheory.ABC.abc η hη
  refine ⟨Real.log k, Real.log_nonneg (by exact_mod_cast hk), fun n hn => ?_⟩
  let P := Nat.maxPrimeFac (n ! + 1)
  have hrad : naturalRadical (n ! * 1 * (n ! + 1)) ≤ primorial P := by
    apply Erdos373Abc.rad_le_of_primes_dvd (primorial_pos P)
    intro p hp hpd
    rw [mul_one] at hpd
    apply hp.dvd_primorial_iff.mpr
    rcases hp.dvd_mul.mp hpd with hpf | hpf
    · exact (hp.dvd_factorial.mp hpf).trans (large_prime n).le
    · exact Nat.le_maxPrimeFac (by positivity) hp hpf
  have hb := h (n !) 1 (n ! + 1) (Nat.factorial_pos n) one_pos (by simp) rfl
  have hlim : ((n ! : ℕ) : ℝ) ≤ (k : ℝ) * (primorial P : ℝ) ^ (1+η) := by
    apply le_trans _ (hb.trans (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow (by positivity) (Nat.cast_le.mpr hrad) (by positivity)) (by positivity)))
    exact_mod_cast Nat.le_succ (n !)
  have hpos : (0:ℝ) < primorial P := by exact_mod_cast primorial_pos P
  have htop := Real.log_le_log (by positivity) hlim
  rw [Real.log_mul (by positivity) (by positivity), Real.log_rpow hpos] at htop
  rw [Chebyshev.theta_eq_log_primorial, Nat.floor_natCast]
  refine le_trans ?_ htop
  have h1 : (1:ℝ) ≤ n := by exact_mod_cast hn
  linarith [Stirling.le_log_factorial_stirling (show n ≠ 0 by omega),
    Real.log_nonneg h1, Real.log_nonneg (show (1:ℝ) ≤ 2 * Real.pi by linarith [Real.pi_gt_three])]

/-- The eventual lower estimates express the liminf in the extended reals,
including the case of a sequence tending to infinity. -/
theorem factorial_leading :
    ∀ δ : ℝ, 0 < δ → ∀ᶠ n : ℕ in atTop,
      (1 - δ) * ((n : ℝ) * Real.log (n : ℝ)) ≤ (Nat.maxPrimeFac (n ! + 1) : ℝ) := by
  intro δ hδ
  let η := δ / 4
  have hη : 0 < η := by unfold η; positivity
  obtain ⟨K,hK,hab⟩ := abc_log hη
  have hθ : ∀ᶠ x : ℝ in atTop, Chebyshev.theta x / x < 1+η :=
    Chebyshev.tendsto_theta_div_atTop.eventually_lt_const (by linarith)
  have hp : Tendsto (fun n : ℕ => (Nat.maxPrimeFac (n ! + 1) : ℝ)) atTop atTop :=
    tendsto_atTop_mono (fun n => Nat.cast_le.mpr (large_prime n).le) tendsto_natCast_atTop_atTop
  have hl := (Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop).eventually_ge_atTop
    ((K+1)/η)
  filter_upwards [hp.eventually hθ, hl, eventually_ge_atTop 1] with n hpn hln hn
  have hn1 : (1:ℝ) ≤ n := by exact_mod_cast hn
  have npos : (0:ℝ) < n := by linarith
  have hP : (0:ℝ) < Nat.maxPrimeFac (n ! + 1) := npos.trans (by exact_mod_cast large_prime n)
  have hu := (div_lt_iff₀ hP).mp hpn
  have hv : K+1 ≤ Real.log n * η := (div_le_iff₀ hη).mp hln
  have hw : K + n ≤ η * ((n:ℝ)*Real.log n) := by
    nlinarith [mul_le_mul_of_nonneg_left hv npos.le]
  have hmain : (1-η) * ((n:ℝ)*Real.log n) ≤
      (1+η)^2 * (Nat.maxPrimeFac (n ! + 1):ℝ) := by
    linarith only [hw, hab n hn, mul_le_mul_of_nonneg_left hu.le (by positivity : 0 ≤ 1+η)]
  have he : (1+η)^2 * (1-δ) ≤ 1-η := by
    rw [show δ = 4*η by unfold η; ring]
    nlinarith [pow_nonneg hη.le 3]
  apply le_of_mul_le_mul_left _ (by positivity : 0 < (1+η)^2)
  rw [← mul_assoc]
  exact (mul_le_mul_of_nonneg_right he (mul_nonneg npos.le (Real.log_nonneg hn1))).trans hmain

theorem erdos_977.variants.factorial :
    Tendsto (fun n : ℕ ↦ (Nat.maxPrimeFac (n ! + 1) : ℝ) / (n : ℝ)) atTop atTop := by
  apply tendsto_atTop.mpr
  intro C
  filter_upwards [factorial_leading (1/2) (by norm_num), eventually_ge_atTop 1,
      (Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop).eventually_ge_atTop (2*C)]
      with n hn hn1 hl
  have hp : (0:ℝ) < n := by exact_mod_cast hn1
  change 2*C ≤ Real.log n at hl
  apply (le_div_iff₀ hp).mpr
  linarith only [hn, mul_le_mul_of_nonneg_left hl hp.le]

end Erdos977
