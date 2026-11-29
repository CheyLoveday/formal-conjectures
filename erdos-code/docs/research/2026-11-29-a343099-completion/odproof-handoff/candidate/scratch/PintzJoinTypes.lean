import PintzJoin

namespace A343099.ExpectedPintz

theorem full_target (obstructions : Consolidated.SquarefreeObstructions)
    (upper : Consolidated.Cutoff.UpperCount)
    (roots : PintzCutoff.RootLower) (lower : PintzCutoff.LOneLower) :
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
        n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
        n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) :=
  PintzCutoff.target_from_pintz obstructions upper roots lower

end A343099.ExpectedPintz
