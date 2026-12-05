import Mathlib

namespace Erdos939Modulus

/-- A uniform explicit bound for every doubled binomial coefficient. -/
def bound (r : ℕ) : ℕ := 2 ^ (r + 1)

lemma two_choose_le_bound (r j : ℕ) : 2 * r.choose j ≤ bound r := by
  unfold bound
  calc
    2 * r.choose j ≤ 2 * 2 ^ r := Nat.mul_le_mul_left 2 (Nat.choose_le_two_pow r j)
    _ = 2 ^ (r + 1) := by rw [pow_succ]; omega

lemma one_lt_bound (r : ℕ) : 1 < bound r := by
  exact one_lt_pow₀ (by decide : 1 < (2 : ℕ)) (by omega)

lemma one_lt_factorial_bound (r : ℕ) : 1 < Nat.factorial (bound r) := by
  exact Nat.one_lt_factorial.mpr (one_lt_bound r)

lemma le_factorial_bound {r c : ℕ} (hc : c ≤ bound r) : c ≤ Nat.factorial (bound r) := by
  exact hc.trans (Nat.self_le_factorial _)

lemma dvd_factorial_bound {r c : ℕ} (hc : 0 < c) (hcb : c ≤ bound r) : c ∣ Nat.factorial (bound r) := by
  exact Nat.dvd_factorial hc hcb

lemma lt_of_le_bound_of_prime_above {r c q : ℕ}
    (hc : c ≤ bound r) (hq : Nat.factorial (bound r) + 2 ≤ q) : c < q := by
  have hle := le_factorial_bound hc
  omega

lemma two_choose_dvd_factorial_bound {r j : ℕ} (hrj : j ≤ r) :
    2 * r.choose j ∣ Nat.factorial (bound r) := by
  exact dvd_factorial_bound (Nat.mul_pos (by omega) (Nat.choose_pos hrj))
    (two_choose_le_bound r j)

lemma two_choose_lt_of_prime_above {r j q : ℕ} (hq : Nat.factorial (bound r) + 2 ≤ q) :
    2 * r.choose j < q := by
  exact lt_of_le_bound_of_prime_above (two_choose_le_bound r j) hq

/-- The required prime/modulus pair exists at every `r`, without any infinitude conclusion. -/
lemma exists_prime_factorial_modulus (r : ℕ) :
    ∃ B q : ℕ, B = Nat.factorial (bound r) ∧ 1 < B ∧ B + 2 ≤ q ∧ q.Prime := by
  obtain ⟨q, hq, hqp⟩ := Nat.exists_infinite_primes (Nat.factorial (bound r) + 2)
  exact ⟨Nat.factorial (bound r), q, rfl, one_lt_factorial_bound r, hq, hqp⟩

example : 2 * (6).choose 3 ∣ Nat.factorial (bound 6) := two_choose_dvd_factorial_bound (by omega)
example : 2 * (7).choose 7 ∣ Nat.factorial (bound 7) := two_choose_dvd_factorial_bound (by omega)

#print axioms Erdos939Modulus.two_choose_le_bound
#print axioms Erdos939Modulus.two_choose_dvd_factorial_bound
#print axioms Erdos939Modulus.exists_prime_factorial_modulus

end Erdos939Modulus
