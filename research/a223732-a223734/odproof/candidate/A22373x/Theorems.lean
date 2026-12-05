import A22373x.Classification

namespace A22373x

theorem a223732 (input : PublishedInputs) :
    (literalRepresentations 793).card = 1 ∧
      ∀ n : ℕ, (literalRepresentations n).card = 1 → n ≤ 793 := by
  simpa only [MaxAt, count_eq_literal_card] using (result_one input).1

theorem a223733 (input : PublishedInputs) :
    (literalRepresentations 1885).card = 2 ∧
      ∀ n : ℕ, (literalRepresentations n).card = 2 → n ≤ 1885 := by
  simpa only [MaxAt, count_eq_literal_card] using (result_two input).1

theorem a223734 (input : PublishedInputs) :
    (literalRepresentations 4075).card = 3 ∧
      ∀ n : ℕ, (literalRepresentations n).card = 3 → n ≤ 4075 := by
  simpa only [MaxAt, count_eq_literal_card] using (result_three input).1

theorem complete (input : PublishedInputs) :
    (values1.Nodup ∧ values1.length = 60 ∧ ∀ n, (literalRepresentations n).card = 1 ↔ n ∈ values1) ∧
    (values2.Nodup ∧ values2.length = 147 ∧ ∀ n, (literalRepresentations n).card = 2 ↔ n ∈ values2) ∧
    (values3.Nodup ∧ values3.length = 185 ∧ ∀ n, (literalRepresentations n).card = 3 ↔ n ∈ values3) := by
  simpa only [Classified, count_eq_literal_card] using
    (show Classified 1 60 values1 ∧ Classified 2 147 values2 ∧ Classified 3 185 values3 from
      ⟨(result_one input).2, (result_two input).2, (result_three input).2⟩)

end A22373x
