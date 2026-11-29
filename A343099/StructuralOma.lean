import A343099.Structural
import A343099.ClassicalLowerBound
import A343099.Oma

namespace OMA.S_oeis_a343099

/-- The exact registered conclusion from the minimal structural inputs.  The
finite certificates, elementary cutoff, repeated-coordinate count, both
boundary families, and the root-pair count are already proved. The remaining
hypotheses are one-sided Gauss, the strict interior form, and the arithmetic
comparison. -/
theorem main_of_structural_interface
    (hG : A343099.OneSidedGauss)
    (hE : A343099.StrictInteriorSplitPrimeForm)
    (hcomp : A343099.BadSquarefreeClassNumberComparison) :
    ∀ n : ℕ, n % 8 = 3 →
      (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) := by
  intro n hn
  have hbad : A343099.Bad n ↔ n ∈ A343099.exceptions :=
    A343099.bad_iff_mem_exceptions_of_structural_interface hG hE hcomp
  have hneg : (¬ IsSumThreeDistinctOddSquares n) ↔ n ∈ exceptions := by
    constructor
    · intro hnr
      exact mem_exceptions_iff_mem_list.mpr (hbad.mp ⟨hn, hnr⟩)
    · intro hne
      exact (hbad.mpr (mem_exceptions_iff_mem_list.mp hne)).2
  constructor
  · intro hrep hne
    exact hneg.mpr hne hrep
  · intro hne
    by_contra hnr
    exact hne (hneg.mp hnr)

/-- The same exact conclusion with the analytic input stated independently of
`Bad`. The reduced-form/ideal-class-number bridge and the requisite L-value
estimate are still not proved. -/
theorem main_of_reducedFormLowerBound
    (hG : A343099.OneSidedGauss)
    (hE : A343099.StrictInteriorSplitPrimeForm)
    (hLB : A343099.ReducedFormLowerBound) :
    ∀ n : ℕ, n % 8 = 3 →
      (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) :=
  main_of_structural_interface hG hE
    (A343099.comparison_of_reducedFormLowerBound' hG hE hLB)

end OMA.S_oeis_a343099

#print axioms OMA.S_oeis_a343099.main_of_structural_interface
#print axioms OMA.S_oeis_a343099.main_of_reducedFormLowerBound
