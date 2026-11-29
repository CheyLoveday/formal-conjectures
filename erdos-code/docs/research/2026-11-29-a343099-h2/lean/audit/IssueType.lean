import A343099.IssueReduction

namespace A343099.Audit

open OMA.R_oeis_a343099_R1 (H1 H2 H3 H4)

theorem issueType : H1 → H2 → H3 → H4 →
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
          n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
        n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) :=
  OMA.R_oeis_a343099_R1.main

end A343099.Audit
