import JacobiAbel
import Mathlib.NumberTheory.Harmonic.Bounds

/-!
An explicit finite-sum gap near `s = 1`, and its native Jacobi Abel version.
No assertion about the sign of the limiting L-function is made.
-/

namespace A343099.PositiveCancel

open scoped BigOperators
open Finset
open JacobiAbel

/-- The scalar weight gap, with no asymptotic or unspecified constant. -/
theorem rpow_gap_le {β x N : ℝ} (hβ1 : β ≤ 1) (hx1 : 1 ≤ x) (hxN : x ≤ N) :
    x ^ (-β) - x ^ (-(1 : ℝ)) ≤
      (1 - β) * N ^ (1 - β) * (Real.log x * x ^ (-(1 : ℝ))) := by
  have hx0 : 0 < x := zero_lt_one.trans_le hx1
  have hδ : 0 ≤ 1 - β := sub_nonneg.mpr hβ1
  have hlogx : 0 ≤ Real.log x := Real.log_nonneg hx1
  have hone : 1 - x ^ (-(1 - β)) ≤ (1 - β) * Real.log x := by
    have he := Real.add_one_le_exp (-((1 - β) * Real.log x))
    have hxneg : x ^ (-(1 - β)) = Real.exp (-((1 - β) * Real.log x)) := by
      rw [Real.rpow_def_of_pos hx0]
      congr 1
      ring
    rw [hxneg]
    linarith
  have hmul : x ^ (-β) * x ^ (-(1 - β)) = x ^ (-(1 : ℝ)) := by
    rw [← Real.rpow_add hx0]
    congr 1
    ring
  have hid : x ^ (-β) - x ^ (-(1 : ℝ)) = x ^ (-β) * (1 - x ^ (-(1 - β))) := by
    rw [mul_sub, mul_one, hmul]
  have hid₂ : x ^ (-β) = x ^ (-(1 : ℝ)) * x ^ (1 - β) := by
    rw [← Real.rpow_add hx0]
    congr 1
    ring
  have hNpow : x ^ (1 - β) ≤ N ^ (1 - β) :=
    Real.rpow_le_rpow hx0.le hxN hδ
  have hweight : Real.log x * x ^ (-β) ≤
      N ^ (1 - β) * (Real.log x * x ^ (-(1 : ℝ))) := by
    calc
      Real.log x * x ^ (-β) = (Real.log x * x ^ (-(1 : ℝ))) * x ^ (1 - β) := by
        rw [hid₂]
        ring
      _ ≤ (Real.log x * x ^ (-(1 : ℝ))) * N ^ (1 - β) :=
        mul_le_mul_of_nonneg_left hNpow
          (mul_nonneg hlogx (Real.rpow_nonneg hx0.le _))
      _ = N ^ (1 - β) * (Real.log x * x ^ (-(1 : ℝ))) := by ring
  calc
    x ^ (-β) - x ^ (-(1 : ℝ)) = x ^ (-β) * (1 - x ^ (-(1 - β))) := hid
    _ ≤ x ^ (-β) * ((1 - β) * Real.log x) :=
      mul_le_mul_of_nonneg_left hone (Real.rpow_nonneg hx0.le _)
    _ = (1 - β) * (Real.log x * x ^ (-β)) := by ring
    _ ≤ (1 - β) * (N ^ (1 - β) * (Real.log x * x ^ (-(1 : ℝ)))) :=
      mul_le_mul_of_nonneg_left hweight hδ
    _ = (1 - β) * N ^ (1 - β) * (Real.log x * x ^ (-(1 : ℝ))) := by ring

/-- A finite Dirichlet-polynomial gap. It uses only `|a n| ≤ 1`, not a
zero-free or positivity assumption. -/
theorem finite_gap_bound (a : ℕ → ℝ) (ha : ∀ n, |a n| ≤ 1)
    {β : ℝ} (hβ1 : β ≤ 1) {N : ℕ} (hN : 1 ≤ N) :
    |(∑ n ∈ Icc 1 N, a n * (n : ℝ) ^ (-(1 : ℝ))) -
        ∑ n ∈ Icc 1 N, a n * (n : ℝ) ^ (-β)| ≤
      (1 - β) * (N : ℝ) ^ (1 - β) * Real.log N * (1 + Real.log N) := by
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := zero_lt_one.trans_le hNr
  have hδ : 0 ≤ 1 - β := sub_nonneg.mpr hβ1
  have hlogN : 0 ≤ Real.log (N : ℝ) := Real.log_nonneg hNr
  have hconst : 0 ≤ (1 - β) * (N : ℝ) ^ (1 - β) := by positivity
  have hharm : (∑ n ∈ Icc 1 N, (n : ℝ)⁻¹) ≤ 1 + Real.log N := by
    simpa only [harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast]
      using harmonic_le_one_add_log N
  rw [← Finset.sum_sub_distrib]
  calc
    |∑ n ∈ Icc 1 N, (a n * (n : ℝ) ^ (-(1 : ℝ)) - a n * (n : ℝ) ^ (-β))|
        ≤ ∑ n ∈ Icc 1 N, |a n * (n : ℝ) ^ (-(1 : ℝ)) - a n * (n : ℝ) ^ (-β)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ n ∈ Icc 1 N,
        (1 - β) * (N : ℝ) ^ (1 - β) * (Real.log N * (n : ℝ) ^ (-(1 : ℝ))) := by
      apply Finset.sum_le_sum
      intro n hn
      obtain ⟨hn1, hnN⟩ := Finset.mem_Icc.mp hn
      have hnr : (1 : ℝ) ≤ n := by exact_mod_cast hn1
      have hn0 : (0 : ℝ) < n := zero_lt_one.trans_le hnr
      have hnNr : (n : ℝ) ≤ N := by exact_mod_cast hnN
      have hexp : (-1 : ℝ) ≤ -β := by linarith
      have hnonneg : 0 ≤ (n : ℝ) ^ (-β) - (n : ℝ) ^ (-(1 : ℝ)) :=
        sub_nonneg.mpr (Real.rpow_le_rpow_of_exponent_le hnr hexp)
      have hlog := Real.log_le_log hn0 hnNr
      calc
        |a n * (n : ℝ) ^ (-(1 : ℝ)) - a n * (n : ℝ) ^ (-β)|
            = |a n| * ((n : ℝ) ^ (-β) - (n : ℝ) ^ (-(1 : ℝ))) := by
              rw [show a n * (n : ℝ) ^ (-(1 : ℝ)) - a n * (n : ℝ) ^ (-β) =
                -(a n * ((n : ℝ) ^ (-β) - (n : ℝ) ^ (-(1 : ℝ)))) by ring,
                abs_neg, abs_mul, abs_of_nonneg hnonneg]
        _ ≤ (n : ℝ) ^ (-β) - (n : ℝ) ^ (-(1 : ℝ)) := by
          simpa only [one_mul] using mul_le_mul_of_nonneg_right (ha n) hnonneg
        _ ≤ (1 - β) * (N : ℝ) ^ (1 - β) *
            (Real.log n * (n : ℝ) ^ (-(1 : ℝ))) := rpow_gap_le hβ1 hnr hnNr
        _ = ((1 - β) * (N : ℝ) ^ (1 - β) * (n : ℝ) ^ (-(1 : ℝ))) * Real.log n := by ring
        _ ≤ ((1 - β) * (N : ℝ) ^ (1 - β) * (n : ℝ) ^ (-(1 : ℝ))) * Real.log N := by
          apply mul_le_mul_of_nonneg_left hlog
          positivity
        _ = (1 - β) * (N : ℝ) ^ (1 - β) *
            (Real.log N * (n : ℝ) ^ (-(1 : ℝ))) := by ring
    _ = ((1 - β) * (N : ℝ) ^ (1 - β) * Real.log N) *
        ∑ n ∈ Icc 1 N, (n : ℝ)⁻¹ := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro n _
      rw [Real.rpow_neg_one]
      ring
    _ ≤ ((1 - β) * (N : ℝ) ^ (1 - β) * Real.log N) * (1 + Real.log N) := by
      exact mul_le_mul_of_nonneg_left hharm (mul_nonneg hconst hlogN)
    _ = (1 - β) * (N : ℝ) ^ (1 - β) * Real.log N * (1 + Real.log N) := by ring

/-- The resulting explicit distance estimate for the actual native Abel
continuation. No claim is made that the right-hand side is small enough to
prove a sign at the Pintz point. -/
theorem Lreal_one_gap_bound (d : ℕ) (hd : d % 8 = 3)
    {β : ℝ} (hβ0 : 0 < β) (hβ1 : β ≤ 1) {N : ℕ} (hN : 1 ≤ N) :
    |Lreal d 1 - Lreal d β| ≤
      (d : ℝ) * (N : ℝ) ^ (-(1 : ℝ)) + (d : ℝ) * (N : ℝ) ^ (-β) +
        (1 - β) * (N : ℝ) ^ (1 - β) * Real.log N * (1 + Real.log N) := by
  let S (s : ℝ) := ∑ n ∈ Icc 1 N, (JacobiCharacter.chi d n : ℝ) * (n : ℝ) ^ (-s)
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have he1 : |S 1 - Lreal d 1| ≤ (d : ℝ) * (N : ℝ) ^ (-(1 : ℝ)) := by
    simpa only [S, Nat.floor_natCast] using
      (JacobiAbel.ordered_error d hd (s := 1) one_pos hNr)
  have heβ : |S β - Lreal d β| ≤ (d : ℝ) * (N : ℝ) ^ (-β) := by
    simpa only [S, Nat.floor_natCast] using
      (JacobiAbel.ordered_error d hd (s := β) hβ0 hNr)
  have hef : |S 1 - S β| ≤
      (1 - β) * (N : ℝ) ^ (1 - β) * Real.log N * (1 + Real.log N) := by
    exact finite_gap_bound (fun n => (JacobiCharacter.chi d n : ℝ))
      (fun n => by exact_mod_cast JacobiCharacter.chi_bounded d n) hβ1 hN
  have htri : |Lreal d 1 - Lreal d β| ≤
      |Lreal d 1 - S 1| + |S 1 - S β| + |S β - Lreal d β| := by
    calc
      |Lreal d 1 - Lreal d β| ≤ |Lreal d 1 - S 1| + |S 1 - Lreal d β| :=
        abs_sub_le _ _ _
      _ ≤ |Lreal d 1 - S 1| + (|S 1 - S β| + |S β - Lreal d β|) :=
        add_le_add (le_refl _) (abs_sub_le _ _ _)
      _ = |Lreal d 1 - S 1| + |S 1 - S β| + |S β - Lreal d β| := by ring
  rw [abs_sub_comm (Lreal d 1) (S 1)] at htri
  linarith

/-- Arithmetic obstruction for this particular estimate. If the native
`log X ≤ 1.05 * (log d + 16)` comparison is supplied and `d ≥ 10^8`, then
for *every* cutoff `N` the proved right-hand side is at least `1/2`.
The two cases isolate respectively the `s = 1` tail and the finite gap. -/
theorem gap_rhs_ge_half (d N : ℕ) (X β : ℝ)
    (hN : 1 ≤ N) (hd : 100000000 ≤ d) (hlogX0 : 0 < Real.log X)
    (hlogXupper : Real.log X ≤ 1.05 * (Real.log (d : ℝ) + 16))
    (hβ : 1 - β = 1 / Real.log X) :
    1 / 2 ≤ (d : ℝ) * (N : ℝ) ^ (-(1 : ℝ)) +
      (d : ℝ) * (N : ℝ) ^ (-β) +
        (1 - β) * (N : ℝ) ^ (1 - β) * Real.log N * (1 + Real.log N) := by
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := zero_lt_one.trans_le hNr
  have hdr : (100000000 : ℝ) ≤ d := by exact_mod_cast hd
  have hd0 : (0 : ℝ) < d := by linarith
  have hexp18 : (Real.exp 1) ^ 18 ≤ (2.7182818286 : ℝ) ^ 18 :=
    pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le 18
  have hexp_eq : Real.exp (18 : ℝ) = (Real.exp 1) ^ 18 := by
    rw [show (18 : ℝ) = ((18 : ℕ) : ℝ) * 1 by norm_num, Real.exp_nat_mul]
  have hexp : Real.exp 18 ≤ (100000000 : ℝ) := by
    rw [hexp_eq]
    exact hexp18.trans
      (show (2.7182818286 : ℝ) ^ 18 ≤ 100000000 by norm_num)
  have hlogD0 : 18 ≤ Real.log (100000000 : ℝ) := by
    rw [Real.le_log_iff_exp_le (by norm_num)]
    exact hexp
  have hlogD1 : Real.log (100000000 : ℝ) ≤ Real.log (d : ℝ) :=
    Real.log_le_log (by norm_num) hdr
  have hlogd : 18 ≤ Real.log (d : ℝ) := hlogD0.trans hlogD1
  have hlogd0 : 0 < Real.log (d : ℝ) := by linarith
  have hlogXtwo : Real.log X ≤ 2 * Real.log (d : ℝ) := by linarith
  have hδ0 : 0 ≤ 1 - β := by rw [hβ]; positivity
  have hlogN : 0 ≤ Real.log (N : ℝ) := Real.log_nonneg hNr
  have hdelta : 1 / 2 ≤ (1 - β) * Real.log (d : ℝ) := by
    have heq : (1 / Real.log X) * Real.log (d : ℝ) = Real.log (d : ℝ) / Real.log X := by
      ring
    rw [hβ, heq, le_div_iff₀ hlogX0]
    linarith
  have htailβ0 : 0 ≤ (d : ℝ) * (N : ℝ) ^ (-β) := by positivity
  have hF0 : 0 ≤ (1 - β) * (N : ℝ) ^ (1 - β) *
      Real.log N * (1 + Real.log N) := by positivity
  rcases le_or_gt N d with hNd | hdN
  · have hfirst : 1 ≤ (d : ℝ) * (N : ℝ) ^ (-(1 : ℝ)) := by
      rw [Real.rpow_neg_one, ← div_eq_mul_inv, le_div_iff₀ hN0]
      simpa only [one_mul] using (show (N : ℝ) ≤ d by exact_mod_cast hNd)
    linarith
  · have hdN' : d ≤ N := Nat.le_of_lt hdN
    have hdNr : (d : ℝ) ≤ N := by exact_mod_cast hdN'
    have hlogNd : Real.log (d : ℝ) ≤ Real.log (N : ℝ) :=
      Real.log_le_log hd0 hdNr
    have hNpow : (1 : ℝ) ≤ (N : ℝ) ^ (1 - β) := by
      simpa using Real.rpow_le_rpow_of_exponent_le hNr hδ0
    have hstep1 : (1 - β) * Real.log (d : ℝ) ≤
        (1 - β) * ((N : ℝ) ^ (1 - β) * Real.log N) := by
      calc
        (1 - β) * Real.log (d : ℝ) ≤ (1 - β) * Real.log (N : ℝ) :=
          mul_le_mul_of_nonneg_left hlogNd hδ0
        _ = (1 - β) * (1 * Real.log (N : ℝ)) := by ring
        _ ≤ (1 - β) * ((N : ℝ) ^ (1 - β) * Real.log N) :=
          mul_le_mul_of_nonneg_left
            (mul_le_mul_of_nonneg_right hNpow hlogN) hδ0
    have hA0 : 0 ≤ (1 - β) * (N : ℝ) ^ (1 - β) * Real.log N := by positivity
    have hFhalf : 1 / 2 ≤ (1 - β) * (N : ℝ) ^ (1 - β) *
        Real.log N * (1 + Real.log N) := by
      calc
        1 / 2 ≤ (1 - β) * Real.log (d : ℝ) := hdelta
        _ ≤ (1 - β) * ((N : ℝ) ^ (1 - β) * Real.log N) := hstep1
        _ = ((1 - β) * (N : ℝ) ^ (1 - β) * Real.log N) * 1 := by ring
        _ ≤ ((1 - β) * (N : ℝ) ^ (1 - β) * Real.log N) * (1 + Real.log N) :=
          mul_le_mul_of_nonneg_left (by linarith) hA0
        _ = (1 - β) * (N : ℝ) ^ (1 - β) * Real.log N * (1 + Real.log N) := by ring
    have hfirst0 : 0 ≤ (d : ℝ) * (N : ℝ) ^ (-(1 : ℝ)) := by positivity
    linarith

#print axioms rpow_gap_le
#print axioms finite_gap_bound
#print axioms Lreal_one_gap_bound
#print axioms gap_rhs_ge_half

end A343099.PositiveCancel
