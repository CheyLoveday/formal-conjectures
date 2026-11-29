import RhoMul
import Mathlib.NumberTheory.ArithmeticFunction.Zeta

/-!
# The square-divisor transform is multiplicative

`e(n) = ∑_{g^2 ∣ n} rho d (n/g^2)` is the Dirichlet convolution of the local root count
`rho d` (multiplicative by `rho_mul`/CRT) with the indicator of the nonzero squares.
Hence `e` is multiplicative, which reduces the target identity to a prime-power
computation of `e` and `coeff (chi d)`.
-/

open scoped BigOperators ArithmeticFunction

namespace A343099.Reindex

open ArithmeticFunction

/-- Indicator of the nonzero squares, as an arithmetic function. -/
def sqFun : ArithmeticFunction ℤ :=
  ⟨fun n => if n ≠ 0 ∧ IsSquare n then 1 else 0, by simp⟩

lemma sqFun_apply (n : ℕ) : sqFun n = if n ≠ 0 ∧ IsSquare n then 1 else 0 := rfl

/-- A coprime factor of a square is a square. -/
lemma isSquare_of_coprime_mul {m n : ℕ} (h : m.Coprime n) (hmn : IsSquare (m * n)) :
    IsSquare m := by
  rw [Nat.isSquare_iff_even_factorization] at hmn ⊢
  intro p hp
  by_cases hd : p ∣ m
  · have hpn : n.factorization p = 0 := by
      apply Nat.factorization_eq_zero_of_not_dvd
      intro hdn
      have h1 : p ∣ m.gcd n := Nat.dvd_gcd hd hdn
      rw [show m.gcd n = 1 from h] at h1
      exact absurd h1 (Nat.Prime.not_dvd_one hp)
    have hh := hmn p hp
    rwa [Nat.factorization_mul_apply_of_coprime h, hpn, add_zero] at hh
  · rw [Nat.factorization_eq_zero_of_not_dvd hd]
    exact ⟨0, rfl⟩

lemma sqFun_mul {m n : ℕ} (h : m.Coprime n) : sqFun (m * n) = sqFun m * sqFun n := by
  rcases Nat.eq_zero_or_pos m with hm | hm
  · subst hm
    have hn : n = 1 := (Nat.coprime_zero_left n).mp h
    subst hn
    simp [sqFun_apply]
  rcases Nat.eq_zero_or_pos n with hn | hn
  · subst hn
    have hm1 : m = 1 := (Nat.coprime_zero_left m).mp h.symm
    subst hm1
    simp [sqFun_apply]
  have hmn0 : m * n ≠ 0 := Nat.mul_ne_zero hm.ne' hn.ne'
  have hs : IsSquare (m * n) ↔ IsSquare m ∧ IsSquare n := by
    constructor
    · intro hh
      refine ⟨isSquare_of_coprime_mul h hh, ?_⟩
      exact isSquare_of_coprime_mul h.symm (by rwa [Nat.mul_comm] at hh)
    · rintro ⟨h1, h2⟩
      exact h1.mul h2
  by_cases h1 : IsSquare m <;> by_cases h2 : IsSquare n <;>
    simp [sqFun_apply, hm.ne', hn.ne', hmn0, h1, h2, hs]

lemma sqFun_isMultiplicative : IsMultiplicative sqFun :=
  ⟨by simp [sqFun_apply], fun {m n} h => sqFun_mul h⟩

/-- The local root count as an arithmetic function. -/
def rhoFun (d : ℕ) : ArithmeticFunction ℤ :=
  ⟨fun n => (rho d n : ℤ), by simp [rho]⟩

lemma rhoFun_isMultiplicative (d : ℕ) : IsMultiplicative (rhoFun d) :=
  ⟨by simp [rhoFun, rho_one], fun {m n} h => by simp [rhoFun, rho_mul d h]⟩

/-- `e` is multiplicative: it is the convolution of two multiplicative functions. -/
theorem sqMulRho_isMultiplicative (d : ℕ) :
    IsMultiplicative (sqFun * rhoFun d) :=
  sqFun_isMultiplicative.mul (rhoFun_isMultiplicative d)

#print axioms sqFun_mul
#print axioms sqMulRho_isMultiplicative
#print axioms isSquare_of_coprime_mul

end A343099.Reindex
