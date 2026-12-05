import Mathlib

namespace Erdos939Index

inductive Tag where
  | diff
  | odd (i : ℕ)
  | split (i : ℕ)
  deriving DecidableEq

/-- `i` codes the odd exponent `j = 2*i+1`; `i=1` is removed for the split `j=3`. -/
def oddTags (r : ℕ) : Finset Tag :=
  ((Finset.range ((r + 1) / 2)).erase 1).image Tag.odd

def splitTags (r : ℕ) : Finset Tag := (Finset.range (r / 2 - 2)).image Tag.split

def tags (r : ℕ) : Finset Tag := insert Tag.diff (oddTags r ∪ splitTags r)

lemma oddTags_card {r : ℕ} (hr : 6 ≤ r) : (oddTags r).card = (r + 1) / 2 - 1 := by
  classical
  rw [oddTags, Finset.card_image_of_injective _ (fun _ _ h => by injection h),
    Finset.card_erase_of_mem (Finset.mem_range.mpr (by omega)), Finset.card_range]

lemma splitTags_card (r : ℕ) : (splitTags r).card = r / 2 - 2 := by
  classical
  rw [splitTags, Finset.card_image_of_injective _ (fun _ _ h => by injection h),
    Finset.card_range]

lemma odd_disjoint_split (r : ℕ) : Disjoint (oddTags r) (splitTags r) := by
  classical
  rw [Finset.disjoint_left]
  intro a ha hb
  rw [oddTags] at ha
  rw [splitTags] at hb
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp ha
  obtain ⟨j, hj, h⟩ := Finset.mem_image.mp hb
  cases h

lemma tags_card {r : ℕ} (hr : 6 ≤ r) : (tags r).card = r - 2 := by
  classical
  have hd : Tag.diff ∉ oddTags r ∪ splitTags r := by
    simp [oddTags, splitTags]
  rw [tags, Finset.card_insert_of_notMem hd,
    Finset.card_union_of_disjoint (odd_disjoint_split r), oddTags_card hr, splitTags_card]
  omega

lemma mem_tags_iff {r : ℕ} (x : Tag) : x ∈ tags r ↔
    x = Tag.diff ∨
      (∃ i : ℕ, i < (r + 1) / 2 ∧ i ≠ 1 ∧ x = Tag.odd i) ∨
      (∃ i : ℕ, i < r / 2 - 2 ∧ x = Tag.split i) := by
  classical
  cases x <;> simp [tags, oddTags, splitTags, eq_comm, and_assoc, and_left_comm]

lemma odd_code_mem {r i : ℕ} (hi : i < (r + 1) / 2) (hi1 : i ≠ 1) :
    Tag.odd i ∈ tags r := by
  rw [mem_tags_iff]
  exact Or.inr (Or.inl ⟨i, hi, hi1, rfl⟩)

lemma split_code_mem {r i : ℕ} (hi : i < r / 2 - 2) :
    Tag.split i ∈ tags r := by
  rw [mem_tags_iff]
  exact Or.inr (Or.inr ⟨i, hi, rfl⟩)

lemma odd_code_odd (i : ℕ) : Odd (2 * i + 1) := ⟨i, by omega⟩

lemma odd_code_ne_three {i : ℕ} (hi : i ≠ 1) : 2 * i + 1 ≠ 3 := by omega

lemma odd_code_le {r i : ℕ} (hi : i < (r + 1) / 2) : 2 * i + 1 ≤ r := by
  omega

lemma three_mem_iff {r : ℕ} (hr : 6 ≤ r) : 3 ∈ (Finset.range (r + 1)).filter Odd := by
  simp only [Finset.mem_filter, Finset.mem_range]
  exact ⟨by omega, by decide⟩

end Erdos939Index

namespace Erdos939Index

example : (tags 6).card = 4 := by decide
example : (tags 7).card = 5 := by decide
example : (tags 8).card = 6 := by decide
example : (tags 6).card = 6 - 2 := tags_card (by omega)
example : (tags 7).card = 7 - 2 := tags_card (by omega)

/-- At the excluded boundary the split family is empty, so positive split-leg guards cannot hold. -/
example : Finset.range (4 / 2 - 2) = ∅ := by decide

/-- A duplicate-valued two-index family does not satisfy the transport's injectivity premise. -/
example : ¬ Set.InjOn (fun _ : ℕ => (7 : ℕ)) ({0, 1} : Finset ℕ) := by
  intro h
  have h01 : (0 : ℕ) = 1 := @h 0 (by simp) 1 (by simp) rfl
  omega

#print axioms Erdos939Index.tags_card
#print axioms Erdos939Index.mem_tags_iff
#print axioms Erdos939Index.odd_code_le

end Erdos939Index

namespace Erdos939Index

lemma review_even_last_6 : Tag.odd 2 ∈ tags 6 := by decide
lemma review_odd_last_7 : Tag.odd 3 ∈ tags 7 := by decide
lemma review_even_last_8 : Tag.odd 3 ∈ tags 8 := by decide
lemma review_odd_last_9 : Tag.odd 4 ∈ tags 9 := by decide
lemma review_excludes_j3_9 : Tag.odd 1 ∉ tags 9 := by decide
example : 2 * 2 + 1 = (5 : ℕ) := by decide
example : 2 * 3 + 1 = (7 : ℕ) := by decide
example : 2 * 4 + 1 = (9 : ℕ) := by decide

#print axioms review_even_last_6
#print axioms review_odd_last_7
#print axioms review_even_last_8
#print axioms review_odd_last_9
#print axioms review_excludes_j3_9

end Erdos939Index
