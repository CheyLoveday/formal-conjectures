import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace A343099.H1RepeatedRoot

/-- Equal modular roots up to sign identify the positive primitive pair.
The two alternatives are the result of clearing the unit denominators. -/
theorem pair_eq_of_root_cross_products (n a b c d : ℕ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hab : Nat.Coprime a b) (hcd : Nat.Coprime c d)
    (habNorm : 2 * a^2 + b^2 = n) (hcdNorm : 2 * c^2 + d^2 = n)
    (hroot : (b*c) % n = (a*d) % n ∨ n ∣ b*c + a*d) : a = c ∧ b = d := by
  have habInt : 2 * (a : ℤ)^2 + (b : ℤ)^2 = (n : ℤ) := by exact_mod_cast habNorm
  have hcdInt : 2 * (c : ℤ)^2 + (d : ℤ)^2 = (n : ℤ) := by exact_mod_cast hcdNorm
  have identity : ((b : ℤ)*d - 2*a*c)^2 + 2*((b : ℤ)*c + a*d)^2 = (n : ℤ)^2 := by
    calc
      _ = (2 * (a : ℤ)^2 + (b : ℤ)^2) * (2 * (c : ℤ)^2 + (d : ℤ)^2) := by ring
      _ = (n : ℤ)^2 := by rw [habInt, hcdInt, pow_two]
  have sumPositive : 0 < b*c + a*d := by positivity
  have sumBound : b*c + a*d < n := by
    by_contra! h
    have hn : 0 < n := by rw [← habNorm]; positivity
    have hsq : (n : ℤ)^2 ≤ ((b : ℤ)*c + a*d)^2 := by
      exact_mod_cast Nat.pow_le_pow_left h 2
    have hnInt : (0 : ℤ) < n := by exact_mod_cast hn
    have hnSquared : 0 < (n : ℤ)^2 := by positivity
    nlinarith only [identity, hsq, hnSquared, sq_nonneg ((b : ℤ)*d - 2*a*c)]
  have cross : b*c = a*d := by
    rcases hroot with heq | hdiv
    · have hbc : b*c < n := Nat.lt_of_le_of_lt (Nat.le_add_right _ _) sumBound
      have had : a*d < n := Nat.lt_of_le_of_lt (Nat.le_add_left _ _) sumBound
      rwa [Nat.mod_eq_of_lt hbc, Nat.mod_eq_of_lt had] at heq
    · exact (not_le_of_gt sumBound (Nat.le_of_dvd sumPositive hdiv)).elim
  have hac : a ∣ c := hab.dvd_of_dvd_mul_left (by rw [cross]; exact dvd_mul_right _ _)
  have hca : c ∣ a := hcd.dvd_of_dvd_mul_left (by
    rw [Nat.mul_comm d a, ← cross]
    exact dvd_mul_left _ _)
  have heq : a = c := Nat.dvd_antisymm hac hca
  refine ⟨heq, Nat.eq_of_mul_eq_mul_right hc ?_⟩
  simpa only [heq, Nat.mul_comm d c] using cross

#print axioms pair_eq_of_root_cross_products

end A343099.H1RepeatedRoot
