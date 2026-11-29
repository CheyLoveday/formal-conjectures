import A343099.Basic

namespace A343099

lemma mem_exceptions_iff {n : ℕ} : n ∈ exceptions ↔
    n = 3 ∨ n = 11 ∨ n = 19 ∨ n = 27 ∨ n = 43 ∨ n = 51 ∨ n = 67 ∨
      n = 99 ∨ n = 123 ∨ n = 163 ∨ n = 187 ∨ n = 267 ∨ n = 627 := by
  simp [exceptions]

lemma mem_cores_iff {n : ℕ} : n ∈ cores ↔
    n = 3 ∨ n = 11 ∨ n = 19 ∨ n = 43 ∨ n = 51 ∨ n = 67 ∨
      n = 123 ∨ n = 163 ∨ n = 187 ∨ n = 267 ∨ n = 627 := by
  simp [cores]

/-- Every listed exception really has no representation.  The search is
finite: for `n ≤ 627`, the largest index is at most `12`. -/
lemma bad_of_mem_exceptions {n : ℕ} (hn : n ∈ exceptions) : Bad n := by
  rw [mem_exceptions_iff] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals
    refine ⟨by decide, ?_⟩
    rintro ⟨a, b, c, hab, hbc, hsum⟩
    have hc : c < 13 := by
      by_contra hc
      have h27 : 27 ≤ 2 * c + 1 := by omega
      have hs : 27 ^ 2 ≤ (2 * c + 1) ^ 2 := Nat.pow_le_pow_left h27 2
      omega
    have ha : a < 13 := by omega
    have hb : b < 13 := by omega
    interval_cases a <;> interval_cases b <;> interval_cases c <;> norm_num at *

/-- The reverse implication in A343099, with no external hypothesis. -/
lemma mem_exceptions_of_bad_reverse {n : ℕ} : n ∈ exceptions → Bad n :=
  bad_of_mem_exceptions

end A343099
