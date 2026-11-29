import Main
import PintzJoin
#print A343099.Recover.roots_card_eq_partialCoeff
#print axioms A343099.Recover.roots_card_eq_partialCoeff

namespace A343099.RootConsumerCheck
open A343099.JacobiCharacter (chi)
open A343099.RootDensity (roots)
open A343099.Consolidated.Cutoff (LargeBad)

/-- The recovered equality is applied at the actual Pintz.RootLower interface. -/
theorem rootLower : A343099.PintzCutoff.RootLower := by
  intro d hd
  exact le_of_eq (A343099.Recover.roots_card_eq_partialCoeff d (d ^ 4) hd.1 hd.2.1.1).symm

#print axioms rootLower
end A343099.RootConsumerCheck
