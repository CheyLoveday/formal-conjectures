import A343099.H3Certificate
import A343099.Arithmetic

namespace A343099

/-- The finite proof discharges the exact H3 input of the posted reduction. -/
theorem h3_discharged : OMA.R_oeis_a343099_R1.H3 :=
  A343099H3.h3_exact

/-- The existing assembly with its finite classification input discharged. -/
theorem main_after_h3 :
    (∀ n : ℕ, Bad n → PrimeSupport n) →
    (∀ n : ℕ, Bad n → NoSmallSplit n) → OMA.R_oeis_a343099_R1.H2 → Target := by
  intro support split cutoff
  exact main_with_remaining_inputs support split cutoff h3_discharged

end A343099
