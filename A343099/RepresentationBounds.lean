import A343099.CoincidenceCount
import A343099.ThreeSquares

/-!
# Three-square representation bounds under `Bad`

These are unconditional consequences of the concrete definition of `Bad`.
They bound the primitive representation count by the all-representation count,
then by the three coincidence families.  No Gauss identity or root count is
assumed here.
-/

namespace A343099

/-- The primitive three-square representations are contained in all integer
three-square representations. -/
lemma primRepTriples_subset_reps3 (n : ℕ) :
    primRepTriples n ⊆ A343099S.reps3 n := by
  intro p hp
  rw [primRepTriples, Finset.mem_filter] at hp
  rw [A343099S.reps3, Finset.mem_filter]
  exact ⟨hp.1, hp.2.1⟩

/-- For `Bad n`, the primitive representation count is at most six copies of
the signed solutions of `2x² + z² = n`. -/
theorem r3prim_le_six_mul_pairForm_of_bad {n : ℕ} (hb : Bad n) :
    r3prim n ≤ 6 * (A343099S.pairForm n).card := by
  have hsep : ∀ p ∈ A343099S.reps3 n,
      ¬ (p.1 ^ 2 ≠ p.2.1 ^ 2 ∧ p.2.1 ^ 2 ≠ p.2.2 ^ 2 ∧
        p.1 ^ 2 ≠ p.2.2 ^ 2) := by
    intro p hp
    exact not_pairwise_distinct_squares_of_bad hb
      (A343099S.mem_reps3_parts hp).2.2.2
  calc
    r3prim n = (primRepTriples n).card := rfl
    _ ≤ (A343099S.reps3 n).card := Finset.card_le_card (primRepTriples_subset_reps3 n)
    _ ≤ 6 * (A343099S.pairForm n).card :=
      A343099S.card_reps3_le_six_mul_pairForm n hsep

end A343099

#print axioms A343099.not_pairwise_distinct_squares_of_bad
#print axioms A343099S.card_reps3_le_six_mul_pairForm
#print axioms A343099.r3prim_le_six_mul_pairForm_of_bad
