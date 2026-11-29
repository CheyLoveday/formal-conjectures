/-
Export of the general Pintz lower bound to the exact premise name used by the
candidate tree (`A343099.PintzCutoff.GeneralPintzLower` in `candidate/PintzInputs.lean`).

The candidate premise writes the Dirichlet series with `a n * (n : ℝ) ^ (-s)`;
`pintzLowerBound` writes it with `a n / (n : ℝ) ^ s`.  These functions are equal
for `n ≥ 1`, which is all the sum `∑ n ∈ Icc 1 N` ranges over.
-/
import PintzInputs
import PintzCore

namespace A343099.PintzBound

open Filter Finset

/-- The `GeneralPintzLower` premise of the A343099 tree, proved. -/
theorem generalPintzLower : A343099.PintzCutoff.GeneralPintzLower := by
  intro a M L habs hpt hcn hcs htend hnonneg hM
  refine pintzLowerBound habs hpt hcn hcs ?_ hnonneg hM
  intro s hs
  refine (htend s hs).congr' ?_
  filter_upwards with N
  refine Finset.sum_congr rfl (fun n hn => ?_)
  obtain ⟨hn1, -⟩ := Finset.mem_Icc.1 hn
  have hn0 : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  rw [Real.rpow_neg hn0.le, div_eq_mul_inv]

/-- Payoff: the tree's `lOneLower_of_pintz` now needs only the interval sign. -/
theorem lOneLower_of_oddIntervalSign (oddSign : A343099.PintzCutoff.OddIntervalSign) :
    A343099.PintzCutoff.LOneLower :=
  A343099.PintzCutoff.lOneLower_of_pintz generalPintzLower oddSign

/-- The tree's final assembly with `LOneLower` replaced by the interval-sign premise. -/
theorem target_from_pintz_oddSign (obstructions : Consolidated.SquarefreeObstructions)
    (upper : Consolidated.Cutoff.UpperCount)
    (roots : A343099.PintzCutoff.RootLower)
    (oddSign : A343099.PintzCutoff.OddIntervalSign) :
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
        n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
        n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) :=
  A343099.PintzCutoff.target_from_pintz obstructions upper roots
    (lOneLower_of_oddIntervalSign oddSign)

end A343099.PintzBound

#print axioms A343099.PintzBound.generalPintzLower
#print axioms A343099.PintzBound.target_from_pintz_oddSign
#print axioms A343099.PintzBound.lOneLower_of_oddIntervalSign
#check @A343099.PintzBound.lOneLower_of_oddIntervalSign
