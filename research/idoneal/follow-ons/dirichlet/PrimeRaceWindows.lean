import Mathlib

/-! A density-one condition preserves positive-proportion witnesses in windows
whose upper endpoint is a fixed multiple of the lower one. -/

namespace PrimeRaceWindows

open Finset

noncomputable def hits (A : Set ℕ) (lo hi : ℕ) : Finset ℕ := by
  classical
  exact (Finset.Ico lo hi).filter (· ∈ A)

theorem hits_le_inter_add_misses (A B : Set ℕ) (lo hi : ℕ) :
    (hits A lo hi).card ≤ (hits (A ∩ B) lo hi).card + (hits Bᶜ 0 hi).card := by
  classical
  apply le_trans _ (Finset.card_union_le _ _)
  apply Finset.card_le_card
  intro n hn
  simp only [hits, Finset.mem_filter, Finset.mem_Ico] at hn
  simp only [Finset.mem_union, hits, Finset.mem_filter, Finset.mem_Ico, Set.mem_inter_iff,
    Set.mem_compl_iff]
  by_cases h : n ∈ B
  · exact Or.inl ⟨hn.1, hn.2, h⟩
  · exact Or.inr ⟨⟨Nat.zero_le n, hn.1.2⟩, h⟩

/-- Remove a set with density zero from every sufficiently large window. -/
theorem keep_window_witnesses (A B : Set ℕ) (K : ℕ) (hK : 0 < K)
    (d : ℝ) (hd : 0 < d)
    (hwin : ∃ N : ℕ, ∀ y : ℕ, N ≤ y → d * (y : ℝ) ≤ ((hits A y (K * y)).card : ℝ))
    (hmiss : ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ y : ℕ, N ≤ y →
      ((hits Bᶜ 0 y).card : ℝ) ≤ ε * (y : ℝ)) :
    ∃ N : ℕ, ∀ y : ℕ, N ≤ y → (d / 2) * (y : ℝ) ≤ ((hits (A ∩ B) y (K * y)).card : ℝ) := by
  have hk : 0 < (K : ℝ) := by exact_mod_cast hK
  obtain ⟨N, hN⟩ := hwin
  obtain ⟨M, hM⟩ := hmiss (d / (2 * K)) (by positivity)
  refine ⟨max N M, ?_⟩
  intro y hy
  have hKy : y ≤ K * y := by simpa using Nat.mul_le_mul_right y hK
  have ha := hN y ((le_max_left _ _).trans hy)
  have hb := hM (K * y) (((le_max_right _ _).trans hy).trans hKy)
  have hc : ((hits A y (K * y)).card : ℝ) ≤
      ((hits (A ∩ B) y (K * y)).card : ℝ) + ((hits Bᶜ 0 (K * y)).card : ℝ) := by
    exact_mod_cast hits_le_inter_add_misses A B y (K * y)
  push_cast at hb
  have cancel : d / (2 * (K : ℝ)) * ((K : ℝ) * y) = d / 2 * y := by
    field_simp
  linarith [hb.trans_eq cancel]

#print axioms keep_window_witnesses

end PrimeRaceWindows
