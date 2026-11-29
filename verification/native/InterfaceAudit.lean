import RootCRT
import PintzScalarBudget
import IntervalSign
import PintzCutoff
import SevenEighthsPin
import ThresholdReduction
import JacobiCharacterBridge
import ZeroFreeIntervalAudit

open A343099.PintzBudget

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
