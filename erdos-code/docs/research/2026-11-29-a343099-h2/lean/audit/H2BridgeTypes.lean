import A343099.H2Bridge

namespace A343099.Audit

open A343099H2 (AbelLower CandidateSign FormDensity ZetaSign)

theorem postedCutoffType : A343099H2.H2 ↔ OMA.R_oeis_a343099_R1.H2 :=
  reconstructed_h2_iff_posted

theorem tiedCounts (d : ℕ) : A343099H2.h d = reducedFormCount d :=
  reconstructed_form_count_eq d

theorem bridgeCutoff :
    ClassNumberAtGenusBound → FormDensity → AbelLower → CandidateSign → ZetaSign →
      OMA.R_oeis_a343099_R1.H2 :=
  h2_from_reconstruction

end A343099.Audit
