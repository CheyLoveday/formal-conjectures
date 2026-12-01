/-
# A343099 — a strictly weaker negative-point allowance inside Pintz

The original nonnegativity is only a sufficient premise, not essential to the
internal numerical gate. This instantiates the independently reviewed extension
at the actual native coefficients, for every LargeBad discriminant.
-/
import PintzMargin
import PintzInputs

namespace A343099.PintzCutoff

open Filter Finset
open scoped Topology
open JacobiCharacter (chi)
open JacobiAbel (Lreal)

/-- Negative allowance for the genuine native coefficient. This is *not* claimed
for every LargeBad; it is a narrower route to LOneLower than nonnegative β. -/
def NegativeAllowance : Prop :=
  ∀ d : ℕ, Consolidated.Cutoff.LargeBad d →
    -(0.008502 / Real.log ((1000 : ℝ) *
      ((⌈1000 * (d : ℝ) * (Real.log (d : ℝ) + 16)⌉₊ : ℕ) : ℝ))) ≤
      Lreal d (A343099.PintzPoint.signPoint (d : ℝ))

/-- Full native instantiation of the negative-allowance lower estimate. -/
theorem lOneLower_of_negative_allowance (hpoint : NegativeAllowance) : LOneLower := by
  intro d hd
  have hm := hd.2.1.1
  have hlarge := hd.2.2.2
  have hdpos : 1 < d := by omega
  refine A343099.PintzPoint.pintzLowerBound_of_negative_allowance
    (a := fun n => (chi d n : ℝ)) (M := (d : ℝ)) (L := Lreal d)
    ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · intro n
    exact_mod_cast A343099.JacobiCharacter.chi_bounded d n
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
    refine Tendsto.congr' (Eventually.of_forall ?_) (JacobiAbel.ordered_limit d hm hs)
    intro N
    apply Finset.sum_congr rfl
    intro n _hn
    rw [Real.rpow_neg (by positivity : (0 : ℝ) ≤ (n : ℝ)), div_eq_mul_inv]
  · exact hpoint d hd
  · exact_mod_cast (show 1000000 ≤ d from le_trans (by decide) hlarge)

/-- The old nonnegative value is a special case. -/
theorem nonneg_implies_negativeAllowance
    (h : ∀ d : ℕ, Consolidated.Cutoff.LargeBad d →
      0 ≤ Lreal d (A343099.PintzPoint.signPoint (d : ℝ))) : NegativeAllowance := by
  intro d hd
  have hlog : 0 < Real.log ((1000 : ℝ) *
      ((⌈1000 * (d : ℝ) * (Real.log (d : ℝ) + 16)⌉₊ : ℕ) : ℝ)) := by
    have hlt := A343099.PintzPoint.signPoint_lt_one (M := (d : ℝ))
      (show (1 : ℝ) ≤ d by exact_mod_cast (by omega : 1 ≤ d))
    have hpos : 0 < 1 / Real.log ((1000 : ℝ) *
        ((⌈1000 * (d : ℝ) * (Real.log (d : ℝ) + 16)⌉₊ : ℕ) : ℝ)) := by
      simp only [A343099.PintzPoint.signPoint] at hlt
      linarith
    exact one_div_pos.1 hpos
  have hneg : -(0.008502 / Real.log ((1000 : ℝ) *
      ((⌈1000 * (d : ℝ) * (Real.log (d : ℝ) + 16)⌉₊ : ℕ) : ℝ))) ≤ 0 := by
    apply neg_nonpos.mpr
    exact div_nonneg (by norm_num) hlog.le
  exact hneg.trans (h d hd)

#print axioms A343099.PintzCutoff.lOneLower_of_negative_allowance
#print axioms A343099.PintzCutoff.nonneg_implies_negativeAllowance

end A343099.PintzCutoff
