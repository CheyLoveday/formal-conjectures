import OddIntervalAudit
import SevenEighthsPin

namespace A343099.OddSignAudit

/-- The exact externally claimed 7/8 statement, in the already checked form of
`A343099Pin.DonorSevenEighths`, suffices for the sign input. This theorem does
NOT prove that externally claimed nonvanishing statement or its imports. -/
theorem oddIntervalSign_of_donor_sevenEighths
    (H : A343099Pin.DonorSevenEighths) : A343099.PintzCutoff.OddIntervalSign := by
  apply oddIntervalSign_of_LFunction_strip
  intro d _ hd β hβ hβ1
  haveI : NeZero d := ⟨by have := hd.2.2.2; omega⟩
  have hs : (7 / 8 : ℝ) < (((β : ℝ) : ℂ).re) := by
    exact_mod_cast (show (7 / 8 : ℝ) < β by linarith)
  refine H d (A343099.JacobiCharacter.complexCharacter d) ((β : ℝ) : ℂ) hs ?_
  intro hpole
  exact A343099.JacobiCharacter.complexCharacter_ne_one d hd.2.1.1 hpole.1

#print axioms A343099.OddSignAudit.oddIntervalSign_of_donor_sevenEighths

end A343099.OddSignAudit
