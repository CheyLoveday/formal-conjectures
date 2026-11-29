/-
A343099: the shortest source-qualified wall/Pintz assembly.

The local root equality supplies `RootLower`; `PrimeTransportSeed` supplies the
bad-core support; the wall adapter supplies no-small-split and the upper form
count.  The exact public target therefore reduces to these two explicit inputs:

* the wall norm equation on squarefree bad cores (NOT yet locally supplied by
  the reported Shallit theorem, which has not been inspected here);
* `PintzCutoff.LOneLower` (the quantitative arithmetic estimate, still open).

This is a conditional theorem.  It is not an unconditional OEIS closure and
it does not establish independent quaternion PT2--PT4 transport.
-/
import PT5NativeUpper
import RootLowerBridge

namespace A343099.PT5.ConditionalTarget

open A343099.PT5

/-- Two missing inputs reach the exact native/public predicate. -/
theorem target_of_wall_and_pintz_lower
    (hWall : ∀ d : ℕ, Squarefree d → A343099.Bad d → WallAdapter.WallEquation d)
    (lower : A343099.PintzCutoff.LOneLower) : A343099.Target := by
  exact A343099.PintzCutoff.target_from_pintz
    (NativeUpper.squarefreeObstructions_of_wall hWall)
    (NativeUpper.upperCount_of_wall hWall)
    A343099.RootConsumerCheck.rootLower lower

#print axioms A343099.PT5.ConditionalTarget.target_of_wall_and_pintz_lower

end A343099.PT5.ConditionalTarget
