import A22373x.Classification

/-!
Literal specification from the titles and endpoints of the three pinned
OEIS entries. The reference uses the shared proof library to inhabit the
types and does not import the candidate's theorem declarations.
-/

namespace A22373x

theorem a223732 (input : PublishedInputs) :
    (literalRepresentations 793).card = 1 ∧
      ∀ n : Nat, (literalRepresentations n).card = 1 → n ≤ 793 := by
  obtain ⟨hit, upper⟩ := (result_one input).1
  exact ⟨by simpa only [count_eq_literal_card] using hit, fun n hn =>
    upper n ((count_eq_literal_card n).trans hn)⟩

theorem a223733 (input : PublishedInputs) :
    (literalRepresentations 1885).card = 2 ∧
      ∀ n : Nat, (literalRepresentations n).card = 2 → n ≤ 1885 := by
  obtain ⟨hit, upper⟩ := (result_two input).1
  exact ⟨by simpa only [count_eq_literal_card] using hit, fun n hn =>
    upper n ((count_eq_literal_card n).trans hn)⟩

theorem a223734 (input : PublishedInputs) :
    (literalRepresentations 4075).card = 3 ∧
      ∀ n : Nat, (literalRepresentations n).card = 3 → n ≤ 4075 := by
  obtain ⟨hit, upper⟩ := (result_three input).1
  exact ⟨by simpa only [count_eq_literal_card] using hit, fun n hn =>
    upper n ((count_eq_literal_card n).trans hn)⟩

theorem complete (input : PublishedInputs) :
    (values1.Nodup ∧ values1.length = 60 ∧ ∀ n : Nat, (literalRepresentations n).card = 1 ↔ n ∈ values1) ∧
    (values2.Nodup ∧ values2.length = 147 ∧ ∀ n : Nat, (literalRepresentations n).card = 2 ↔ n ∈ values2) ∧
    (values3.Nodup ∧ values3.length = 185 ∧ ∀ n : Nat, (literalRepresentations n).card = 3 ↔ n ∈ values3) := by
  have h1 := (result_one input).2
  have h2 := (result_two input).2
  have h3 := (result_three input).2
  unfold Classified at h1 h2 h3
  simpa only [count_eq_literal_card] using And.intro h1 (And.intro h2 h3)

end A22373x
