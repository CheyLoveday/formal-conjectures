import RootCRT
import PintzScalarBudget
import IntervalSign
import PintzCutoff
import SevenEighthsPin
import ThresholdReduction
import JacobiCharacterBridge
import ZeroFreeIntervalAudit
import RootLowerBridge
import Controls
import JacobiSemantics
import SignObligations
import LFunctionBridge
import StatementAudit
import PT5QuaternionTarget
import PintzExport
import PintzPointExport
import SubOneContinuation

open A343099.PintzBudget

/-- The proved generic Pintz bound discharges `LOneLower` from exactly the odd
support interval sign; the remaining sign premise is not proved here. -/
theorem A343099.QuaternionTarget.registeredTarget_of_oddIntervalSign
    (oddSign : A343099.PintzCutoff.OddIntervalSign) :
    A343099.RegisteredSpec.MainType :=
  A343099.QuaternionTarget.target_of_pintz_lower
    (A343099.PintzBound.lOneLower_of_oddIntervalSign oddSign)

/-- `GeneralPintzLower` and the native structural inputs are now proved. The
only remaining input on this route is the real-zero strip itself. -/
theorem A343099.QuaternionTarget.registeredTarget_of_realZeroStrip
    (H : A343099.SubOneContinuation.StripZeroFreeLFunction (19 / 20)) :
    A343099.RegisteredSpec.MainType :=
  A343099.QuaternionTarget.target_of_pintz_lower
    (A343099.SubOneContinuation.lOneLower_of_pintz_and_LFunction_strip
      A343099.PintzBound.generalPintzLower H)

#print axioms A343099.QuaternionTarget.registeredTarget_of_oddIntervalSign
#print axioms A343099.QuaternionTarget.registeredTarget_of_realZeroStrip
#print axioms A343099.PintzBound.pintzLowerBound
#print axioms A343099.SubOneContinuation.Lreal_eq_LFunction_re_of_pos
#print axioms A343099.SubOneContinuation.noRealZeroAbove_iff_LFunction
#print axioms A343099.SubOneContinuation.stripLFunction_of_seven_eighths
#print axioms A343099.SubOneContinuation.candidateSign_of_LFunction_strip
#print axioms A343099.SubOneContinuation.lOneLower_sharp_of_pintz

/-- The quaternion assembly is consumed at the exact registered native statement,
not just under an unrelated wrapper. This is still conditional on `LOneLower`. -/
theorem A343099.QuaternionTarget.registeredTarget_of_pintz_lower
    (lower : A343099.PintzCutoff.LOneLower) : A343099.RegisteredSpec.MainType :=
  A343099.QuaternionTarget.target_of_pintz_lower lower

#print axioms A343099.QuaternionTarget.registeredTarget_of_pintz_lower


/-- The sharper scalar proof is used at the existing native cutoff type. -/
theorem A343099.PintzCutoff.native_sharp_cutoff (d h m : ℕ) (ell : ℝ)
    (size : 100000000 * 8 ^ m ≤ d) (count : h ≤ 32 * 2 ^ m)
    (lower : 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ ell)
    (density : ell * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h : ℝ)) :
    d < 100000000 :=
  lt_cutoff_of_half d h m ell size count lower density

#print axioms A343099.PintzCutoff.native_sharp_cutoff
#print axioms A343099.RootDensity.residues_card_mul
#print axioms A343099.RootDensity.residues_card_prod_primeFactors
#print axioms A343099.IntervalSign.interval_sign_iff
#print axioms A343099Pin.donor_iff_strip
#print axioms A343099Pin.sSup_le_of_uniform_margin

#print axioms JacobiCoeff.jacobiChar_LFunction_eq_LSeries
#print axioms ZeroFreeAudit.candidateSign_of_noZeroAbove
#print axioms A343099.Recover.roots_card_eq_partialCoeff
#print axioms A343099.RootConsumerCheck.rootLower
#print axioms A343099.SignObligations.Lreal_eq_LFunction_complex
#print axioms A343099.SignObligations.Lreal_one_eq_LFunction
#print axioms A343099.SignObligations.Lreal_pos_of_pintz_only
#print axioms A343099Controls.isReal_LFunction

#print axioms A343099.two_factor_pos

namespace A343099.PointClosure

open JacobiAbel (Lreal)
open Consolidated.Cutoff (LargeBad)

/-- The complete native conditional closure starting at the single Pintz point.
No sign or real-zero exclusion is asserted here: its hypothesis remains open. -/
theorem target_of_pintzPoint
    (hpoint : ∀ d : ℕ, LargeBad d →
      0 ≤ Lreal d (A343099.PintzPoint.signPoint (d : ℝ))) :
    A343099.Target :=
  A343099.QuaternionTarget.target_of_pintz_lower
    (A343099.PintzCutoff.lOneLower_of_pintzPoint hpoint)

/-- The same conditional closure at the local reproduction of the exact OMA
proposition. This is not a proof of OMA `main` or its moving-point premise. -/
theorem registered_of_pintzPoint
    (hpoint : ∀ d : ℕ, LargeBad d →
      0 ≤ Lreal d (A343099.PintzPoint.signPoint (d : ℝ))) :
    A343099.RegisteredSpec.MainType := by
  change A343099.Target
  exact target_of_pintzPoint hpoint

#print axioms A343099.PointClosure.target_of_pintzPoint
#print axioms A343099.PointClosure.registered_of_pintzPoint

end A343099.PointClosure
