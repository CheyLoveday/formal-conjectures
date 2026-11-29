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

open A343099.PintzBudget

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
