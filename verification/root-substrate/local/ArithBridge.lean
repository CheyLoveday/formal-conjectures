/-
A343099.RootDensity: bridge from the local root count to `ArithmeticFunction` multiplicativity.

This is the piece a finisher needs in order to run
`ArithmeticFunction.eq_iff_eq_on_prime_powers` on the square-divisor sum of `residues`.
-/
import LocalRoots4
import Mathlib.NumberTheory.ArithmeticFunction.Defs

namespace A343099.RootDensity

open scoped BigOperators

/-- The local root count as an arithmetic function: `n ↦ ρ_d(n) = #roots of r²+r+(d+1)/4 mod n`. -/
noncomputable def rhoF (d : ℕ) : ArithmeticFunction ℤ where
  toFun n := ((residues d n).card : ℤ)
  map_zero' := by simp [residues]

theorem residues_zero (d : ℕ) : residues d 0 = ∅ := by
  rw [residues_eq_poly]
  simp

theorem residues_one (d : ℕ) : residues d 1 = {0} := by
  rw [residues_eq_poly]
  simp

/-- The local root count is multiplicative: `ρ_d(mn) = ρ_d(m)·ρ_d(n)` for coprime `m, n`, by CRT. -/
theorem isMultiplicative_rhoF (d : ℕ) (hd : d % 8 = 3) : (rhoF d).IsMultiplicative :=
  ⟨by
    show ((residues d 1).card : ℤ) = 1
    rw [residues_one]; simp,
   by
    intro m n hmn
    rcases eq_or_ne m 0 with rfl | hm
    · have hn1 : n = 1 := by simpa using hmn
      subst hn1
      simp [rhoF, residues_zero, residues_one]
    rcases eq_or_ne n 0 with rfl | hn
    · have hm1 : m = 1 := by simpa using hmn
      subst hm1
      simp [rhoF, residues_zero, residues_one]
    · simp only [rhoF, ArithmeticFunction.coe_mk]
      rw [residues_card_mul d m n hd hm hn hmn]
      push_cast
      ring⟩

#print axioms isMultiplicative_rhoF

end A343099.RootDensity
