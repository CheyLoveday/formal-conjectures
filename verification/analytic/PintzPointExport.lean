/-
# A343099 — native use of the single-point Pintz supplier

This is not just an interface restatement: `PintzPoint` strengthens the generic
hyperbola proof so that its sign is needed only at one explicitly selected
point. Here the exact native character, ordered limits, convolution bounds,
and `LargeBad` domain are instantiated. The remaining sign is *not* proved.
-/
import PintzPoint
import PintzInputs

namespace A343099.PintzCutoff

open Filter Finset
open scoped Topology
open JacobiCharacter (chi)
open JacobiAbel (Lreal)

/-- The native quantitative bound follows from the single moving-point sign.
The other hypotheses of the general Pintz argument are discharged by the local
character and divisor-coefficient lemmas, not assumed. -/
theorem lOneLower_of_pintzPoint
    (hpoint : ∀ d : ℕ, Consolidated.Cutoff.LargeBad d →
      0 ≤ Lreal d (A343099.PintzPoint.signPoint (d : ℝ))) :
    LOneLower := by
  intro d hd
  have hm := hd.2.1.1
  have hlarge := hd.2.2.2
  have hdpos : 1 < d := by omega
  refine A343099.PintzPoint.generalPintzLowerPoint
    (fun n => (chi d n : ℝ)) d (Lreal d) ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · intro n
    exact_mod_cast JacobiCharacter.chi_bounded d n
  · intro N
    have hb := JacobiCharacter.partialChi_real_bound d hm N
    unfold JacobiCharacter.partialChi at hb
    push_cast at hb
    have hd0 : (0 : ℝ) ≤ d := by positivity
    exact hb.trans (by linarith)
  · intro k
    have h := JacobiDivisorCoefficients.coeff_nonneg d hdpos k
    unfold FiniteConvolution.coeff at h
    exact_mod_cast h
  · intro j hj
    have h := JacobiDivisorCoefficients.coeff_square_ge_one d hdpos j hj
    unfold FiniteConvolution.coeff at h
    exact_mod_cast h
  · intro s hs
    exact JacobiAbel.ordered_limit d hm hs
  · exact hpoint d hd
  · exact_mod_cast (show 1000000 ≤ d from le_trans (by decide) hlarge)

#print axioms A343099.PintzCutoff.lOneLower_of_pintzPoint

end A343099.PintzCutoff
