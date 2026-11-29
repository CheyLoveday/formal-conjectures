import A343099.Arithmetic
import Coverage

namespace A343099

/-- The expected H3 comes from the retained issue reduction. -/
theorem exact_h3 : OMA.R_oeis_a343099_R1.H3 := H3Coverage.h3

/-- The registered target after supplying H3 and the existing H4 proof. -/
theorem main_after_h3 :
    (∀ n : ℕ, Bad n → PrimeSupport n) →
    (∀ n : ℕ, Bad n → NoSmallSplit n) →
    OMA.R_oeis_a343099_R1.H2 → Target := by
  intro support split cutoff
  exact main_with_remaining_inputs support split cutoff exact_h3

#print axioms exact_h3
#print axioms main_after_h3

end A343099
