import JacobiAbel
import HyperbolaError

namespace A343099.JacobiAbel

open MeasureTheory
open scoped BigOperators
open JacobiCharacter (chi partialChi)

theorem hyperbola_error (d : ℕ) (hd : d % 8 = 3) {x : ℝ} (hx : (d : ℝ) ≤ x) :
    |(FiniteConvolution.partialCoeff (chi d) ⌊x⌋₊ : ℝ) - x*Lreal d 1| ≤
      2*Real.sqrt ((d : ℝ)*x)+(d : ℝ)/2 := by
  let u := Real.sqrt ((d : ℝ)*x)
  have hd1 : (1 : ℝ) ≤ d := by exact_mod_cast (show 1 ≤ d by omega)
  have hd0 := zero_lt_one.trans_le hd1
  have hu : 1 ≤ u := by
    apply Real.one_le_sqrt.mpr
    simpa only [one_mul] using mul_le_mul hd1 (hd1.trans hx) zero_le_one hd0.le
  let I := ∫ t in Set.Ioi u, (partialChi d ⌊t⌋₊ : ℝ) * t^(-(1:ℝ)-1)
  have ht := abel_at_cut d hd (s:=1) zero_lt_one hu
  have htail :
      Lreal d 1 =
        (∑ m ∈ Finset.Icc 1 ⌊u⌋₊, (chi d m : ℝ)/(m : ℝ)) -
          (partialChi d ⌊u⌋₊ : ℝ)/u + I := by
    simpa only [Real.rpow_neg_one, one_mul, div_eq_mul_inv] using ht
  have hI : |I| ≤ ((d : ℝ)/2)/u := by
    have h := tail_bound d hd (s:=1) zero_lt_one (zero_lt_one.trans_le hu)
    simpa only [I, Real.rpow_neg_one, div_eq_mul_inv, inv_one, mul_one] using h
  exact HyperbolaError.bound_from_abel_tail (chi d) hd0 hx
    (fun n => by exact_mod_cast JacobiCharacter.chi_bounded d n)
    (JacobiCharacter.partialChi_real_bound d hd) htail hI

theorem cutoff_error (d : ℕ) (hd : d % 8 = 3) :
    |(FiniteConvolution.partialCoeff (chi d) (d^4) : ℝ) - (d : ℝ)^4*Lreal d 1| ≤
      2*(d : ℝ)^2*Real.sqrt d+(d : ℝ)/2 := by
  have hd0 : 0 < d := by omega
  have hx : d ≤ d^4 := by
    calc
      _ ≤ d*d^3 := Nat.le_mul_of_pos_right d (pow_pos hd0 3)
      _ = d^4 := by ring
  have h := hyperbola_error d hd (x := ((d^4 : ℕ) : ℝ)) (by exact_mod_cast hx)
  have hsqrt : Real.sqrt ((d : ℝ)*(d : ℝ)^4) = (d : ℝ)^2*Real.sqrt d := by
    rw [Real.sqrt_mul (by positivity), show (d : ℝ)^4 = ((d : ℝ)^2)^2 by ring,
      Real.sqrt_sq (sq_nonneg _), mul_comm]
  rw [Nat.floor_natCast, Nat.cast_pow, hsqrt] at h
  linarith only [h]

#print axioms cutoff_error
#print axioms hyperbola_error

end A343099.JacobiAbel
