import Assembly
import Mathlib.Tactic.NormNum

namespace A343099.RegisteredSpec

-- Independently identified from the frozen OMA source.
def IsSumThreeDistinctOddSquares (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧ n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2

def exceptions : Finset ℕ := {3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627}

def MainType : Prop :=
  ∀ n : ℕ, n % 8 = 3 → (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions)

end A343099.RegisteredSpec

namespace A343099.StatementAudit

open A343099.RegisteredSpec
open OMA.R_oeis_a343099_R1 (H2 H3 H4)

theorem target_matches_registration : Target = MainType := rfl

theorem h3_matches_reduction : H3 := H3Coverage.h3

theorem h4_matches_reduction : H4 := A343099.h4

private theorem oddSquareModEight (a : ℕ) : (2 * a + 1)^2 % 8 = 1 := by
  have h : (2 * a + 1) % 8 = 1 ∨ (2 * a + 1) % 8 = 3 ∨
      (2 * a + 1) % 8 = 5 ∨ (2 * a + 1) % 8 = 7 := by omega
  rw [Nat.pow_mod]
  rcases h with h | h | h | h <;> rw [h]

/-- The database's congruence assertion also holds outside the registered domain. -/
theorem representation_implies_domain {n : ℕ}
    (h : IsSumThreeDistinctOddSquares n) : n % 8 = 3 := by
  rcases h with ⟨a, b, c, _, _, hn⟩
  have ha := oddSquareModEight a
  have hb := oddSquareModEight b
  have hc := oddSquareModEight c
  omega

private theorem finiteNegative :
    ∀ a b c : Fin 13, a.val < b.val → b.val < c.val →
      (2 * a.val + 1)^2 + (2 * b.val + 1)^2 + (2 * c.val + 1)^2 ∉ exceptions := by
  decide +kernel

/-- The negative direction is unconditional for every listed exception. -/
theorem listed_exception_has_no_representation {n : ℕ} (hn : n ∈ exceptions) :
    ¬ IsSumThreeDistinctOddSquares n := by
  intro h
  rcases h with ⟨a, b, c, hab, hbc, hsum⟩
  have hnBound : n < 628 := by
    simp only [exceptions, Finset.mem_insert, Finset.mem_singleton] at hn
    omega
  have hc : c < 13 := by
    by_contra! hlarge
    have hroot : 27 ≤ 2 * c + 1 := by omega
    have hsquare := Nat.pow_le_pow_left hroot 2
    norm_num at hsquare
    omega
  have ha : a < 13 := by omega
  have hb : b < 13 := by omega
  have hchecked := finiteNegative ⟨a, ha⟩ ⟨b, hb⟩ ⟨c, hc⟩ hab hbc
  exact hchecked (by simpa only [hsum] using hn)

/-- The positive direction requires exactly the exposed structural and cutoff inputs. -/
theorem registered_equivalence_from_remaining_inputs
    (support : ∀ n : ℕ, Bad n → PrimeSupport n)
    (split : ∀ n : ℕ, Bad n → NoSmallSplit n)
    (cutoff : H2) : MainType :=
  main_after_h3 support split cutoff

theorem first_nonexception_witness : IsSumThreeDistinctOddSquares 35 := by
  exact ⟨0, 1, 2, by decide, by decide, by decide⟩

#print axioms target_matches_registration
#print axioms h3_matches_reduction
#print axioms h4_matches_reduction
#print axioms representation_implies_domain
#print axioms listed_exception_has_no_representation
#print axioms registered_equivalence_from_remaining_inputs
#print axioms first_nonexception_witness

end A343099.StatementAudit
