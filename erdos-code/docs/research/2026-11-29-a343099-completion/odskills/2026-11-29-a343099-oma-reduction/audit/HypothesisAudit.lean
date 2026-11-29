import OMAStatements.S_oeis_a343099
import Mathlib.Data.Nat.ModEq

namespace A343099.ReductionAudit

/-- Restricting to positive least residues gives the same small-split obstruction. -/
theorem residue_no_split_iff {d q : ℕ} (hq : 0 < q) :
    (∀ r : ℕ, 0 < r → r < q → (r^2+d) % q ≠ 0) ↔
      ¬ ∃ r : ℕ, ¬ q ∣ r ∧ q ∣ r^2+d := by
  constructor
  · intro h
    rintro ⟨r, hr, hdvd⟩
    have hnonzero : 0 < r % q := by
      by_contra! hz
      exact hr (Nat.dvd_of_mod_eq_zero (Nat.eq_zero_of_le_zero hz))
    have hm : Nat.ModEq q (r % q) r := by simp [Nat.ModEq]
    have hroot := (hm.pow 2).add_right d
    change ((r % q)^2+d) % q = (r^2+d) % q at hroot
    exact h (r % q) hnonzero (Nat.mod_lt _ hq) (hroot.trans (Nat.mod_eq_zero_of_dvd hdvd))
  · intro h r hr hrq hroot
    apply h
    refine ⟨r, ?_, Nat.dvd_of_mod_eq_zero hroot⟩
    rw [Nat.dvd_iff_mod_eq_zero, Nat.mod_eq_of_lt hrq]
    exact hr.ne'

open OMA.S_oeis_a343099 (IsSumThreeDistinctOddSquares)

theorem H1_equivalence :
    (∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ IsSumThreeDistinctOddSquares d →
      (∀ p : ℕ, p.Prime → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) ∧
      (∀ q : ℕ, q.Prime → q % 2 = 1 → 4 * q^2 < d →
        ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0)) ↔
      ∀ d : ℕ, Squarefree d → (d % 8 = 3 ∧ ¬ IsSumThreeDistinctOddSquares d) →
        (∀ p : ℕ, p.Prime → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) ∧
        (∀ q : ℕ, q.Prime → q % 2 = 1 → 4 * q^2 < d →
          ¬ ∃ r : ℕ, ¬ q ∣ r ∧ q ∣ r^2+d) := by
  constructor
  · intro h d hsf hb
    obtain ⟨hP,hsplit⟩ := h d hsf hb.1 hb.2
    exact ⟨hP, fun q hq ho hlt => (residue_no_split_iff hq.pos).mp (hsplit q hq ho hlt)⟩
  · intro h d hsf hmod hb
    obtain ⟨hP,hsplit⟩ := h d hsf ⟨hmod,hb⟩
    exact ⟨hP, fun q hq ho hlt => (residue_no_split_iff hq.pos).mpr (hsplit q hq ho hlt)⟩

#print axioms H1_equivalence

end A343099.ReductionAudit
