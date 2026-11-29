import FiniteConvolution
import JacobiCharacter
import Mathlib

namespace A343099.JacobiDivisorCoefficients

open ArithmeticFunction Finset
open scoped ArithmeticFunction
open FiniteConvolution (coeff)
open JacobiCharacter (chi)

private def character (d : ℕ) (hd : 1 < d) : ArithmeticFunction ℤ :=
  ⟨chi d, jacobiSym.zero_left hd⟩

private theorem character_mul (d : ℕ) (hd : 1 < d) :
    (character d hd).IsMultiplicative :=
  ⟨JacobiCharacter.chi_one d, fun {_ _} _ => JacobiCharacter.chi_mul d _ _⟩

private theorem zeta_character (d : ℕ) (hd : 1 < d) (m : ℕ) :
    ((↑ArithmeticFunction.zeta : ArithmeticFunction ℤ) * character d hd) m =
      coeff (chi d) m := by
  rw [coe_zeta_mul_apply]
  rfl

private theorem chi_pow (d p k : ℕ) : chi d (p ^ k) = (chi d p) ^ k := by
  induction k with
  | zero => simp [JacobiCharacter.chi_one]
  | succ k ih => rw [pow_succ, JacobiCharacter.chi_mul, ih, pow_succ]

private theorem prime_pow_bounds (d : ℕ) {p : ℕ} (hp : p.Prime) (k : ℕ) :
    0 ≤ coeff (chi d) (p ^ k) ∧ (Even k → 1 ≤ coeff (chi d) (p ^ k)) := by
  have hsum : coeff (chi d) (p ^ k) = ∑ i ∈ range (k + 1), (chi d p) ^ i := by
    simp only [coeff, Nat.sum_divisors_prime_pow hp, chi_pow]
  rw [hsum]
  rcases jacobiSym.trichotomy (p : ℤ) d with h | h | h
  · have h0 : chi d p = 0 := h
    rw [h0]
    have e : (∑ i ∈ range (k + 1), (0 : ℤ) ^ i) = 1 := by
      rw [Finset.sum_eq_single 0]
      · simp
      · intro i _ hi
        exact zero_pow hi
      · simp
    rw [e]
    exact ⟨zero_le_one, fun _ => le_rfl⟩
  · have h1 : chi d p = 1 := h
    simp only [h1, one_pow, Finset.sum_const, card_range, nsmul_eq_mul, mul_one]
    omega
  · have hm : chi d p = -1 := h
    rw [hm, neg_one_geom_sum]
    constructor
    · split_ifs <;> norm_num
    · intro he
      have ho : ¬ Even (k + 1) := by
        rintro ⟨r, hr⟩
        obtain ⟨q, hq⟩ := he
        omega
      simp [ho]

/-- The convolution of the constant one with the actual Jacobi character is
nonnegative at every integer index. -/
theorem coeff_nonneg (d : ℕ) (hd : 1 < d) (m : ℕ) : 0 ≤ coeff (chi d) m := by
  rw [← zeta_character d hd]
  by_cases hm : m = 0
  · simp [hm]
  have hmul := isMultiplicative_zeta.natCast.mul (character_mul d hd)
  rw [hmul.multiplicative_factorization _ hm]
  apply Finset.prod_nonneg
  intro p hp
  change 0 ≤ ((↑ArithmeticFunction.zeta : ArithmeticFunction ℤ) * character d hd)
    (p ^ m.factorization p)
  rw [zeta_character]
  exact (prime_pow_bounds d (Nat.prime_of_mem_primeFactors hp) _).1

/-- The same coefficients are at least one on every positive square. -/
theorem coeff_square_ge_one (d : ℕ) (hd : 1 < d) (m : ℕ) (hm : 0 < m) :
    1 ≤ coeff (chi d) (m ^ 2) := by
  rw [← zeta_character d hd]
  have hmul := isMultiplicative_zeta.natCast.mul (character_mul d hd)
  rw [hmul.multiplicative_factorization _ (pow_ne_zero _ hm.ne')]
  have hpoint : ∀ p ∈ (m ^ 2).factorization.support,
      1 ≤ ((↑ArithmeticFunction.zeta : ArithmeticFunction ℤ) * character d hd)
        (p ^ (m ^ 2).factorization p) := by
    intro p hp
    have hp' := Nat.prime_of_mem_primeFactors hp
    have he : Even ((m ^ 2).factorization p) := by
      rw [Nat.factorization_pow, Finsupp.smul_apply, nsmul_eq_mul]
      exact ⟨m.factorization p, by omega⟩
    rw [zeta_character]
    exact (prime_pow_bounds d hp' _).2 he
  classical
  have hcmp := Finset.prod_le_prod₀ (fun _ _ => (zero_le_one : (0 : ℤ) ≤ 1)) hpoint
  simpa [Finsupp.prod] using hcmp

end A343099.JacobiDivisorCoefficients
