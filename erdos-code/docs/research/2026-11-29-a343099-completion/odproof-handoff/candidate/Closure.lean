import NonsplitLift
import SplitLift
import SquarefreeAssembly

namespace A343099.Consolidated

open OMA.R_oeis_a343099_R1 (H2)
open OMA.S_oeis_a343099

/-- Every odd-prime multiplier outside the two exceptional pairs is represented. -/
theorem direct_prime_lift : PrimeLift := by
  intro d hd p hp hpodd hpair
  by_cases split : ∃ t : ZMod p, t^2 = -2
  · obtain ⟨t, ht⟩ := split
    exact SplitLift.prime_lift_when_split hd hp hpodd t ht hpair
  · exact NonsplitLift.prime_lift_when_nonsplit hd hp hpodd (fun t ht => split ⟨t, ht⟩)

/-- Exact registered equivalence, with only the squarefree obstructions and H2 as inputs. -/
theorem registered_after_direct_lifting :
    SquarefreeObstructions → H2 → A343099.RegisteredSpec.MainType := by
  intro obstructions cutoff
  exact target_from_squarefree_inputs obstructions cutoff direct_prime_lift

-- A split prime and a nonsplit prime reach the same registered target predicate.
example : IsSumThreeDistinctOddSquares (19 * 3^2) :=
  SplitLift.prime_lift_when_split (by decide) (by decide) (by decide)
    (1 : ZMod 3) (by decide +kernel) (by decide)

example : IsSumThreeDistinctOddSquares (3 * 5^2) :=
  NonsplitLift.prime_lift_when_nonsplit (by decide) (by decide) (by decide)
    (by decide +kernel)

#print axioms direct_prime_lift
#print axioms registered_after_direct_lifting

end A343099.Consolidated
