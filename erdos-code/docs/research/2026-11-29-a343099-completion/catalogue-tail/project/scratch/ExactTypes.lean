import CatalogueTail

namespace A343099.CatalogueTailAudit

-- Match the literal intended types independently of the candidate definitions.
theorem literal_witnesses (n : ℕ) (hn : n ∈ ({35, 91, 115, 195, 235, 403, 427, 435, 483, 555, 595, 715, 795, 1155, 1435, 1995, 3003, 3315} : Finset ℕ)) :
    ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2 := by
  exact A343099.CatalogueTail.witnesses n hn

theorem literal_core_tail (d : ℕ) (hs : Squarefree d) (hmod : d % 8 = 3)
    (hcat : d ∈ ({3, 4, 7, 8, 11, 12, 16, 19, 27, 28, 43, 67, 163, 15, 20, 24, 32, 35, 36, 40, 48, 51, 52, 60, 64, 72, 75, 88, 91, 99, 100, 112, 115, 123, 147, 148, 187, 232, 235, 267, 403, 427, 84, 96, 120, 132, 160, 168, 180, 192, 195, 228, 240, 280, 288, 312, 315, 340, 352, 372, 408, 435, 448, 483, 520, 532, 555, 595, 627, 708, 715, 760, 795, 928, 1012, 1435, 420, 480, 660, 672, 840, 960, 1092, 1120, 1155, 1248, 1320, 1380, 1428, 1540, 1632, 1848, 1995, 2080, 3003, 3040, 3315, 3360, 5280, 5460, 7392} : Finset ℕ))
    (hbad : ¬ ∃ a b c : ℕ, a < b ∧ b < c ∧
      d = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2) :
    d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ) := by
  exact A343099.CatalogueTail.core_of_bad_in_catalogue d hs hmod hcat hbad

end A343099.CatalogueTailAudit
