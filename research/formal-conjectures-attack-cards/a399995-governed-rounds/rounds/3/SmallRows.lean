import FirstVisits

/-! Counts at the low parents 2 and 3 in the standalone model of the pinned recurrence. -/
namespace OeisA399995.SmallRows

private theorem snoc_last (xs : List Nat) (v : Nat) : (xs ++ [v]).getLastD 0 = v := by
  rw [List.getLastD_eq_getLast?, List.getLast?_append]
  rfl

private theorem prefix_step (n : Nat) : prefixValues (n + 1) = prefixValues n ++ [a (n + 2)] := by
  change prefixValues n ++ [_] = prefixValues n ++ [(prefixValues n ++ [_]).getLastD 0]
  rw [snoc_last]

/-- Only 1 occurs between the two initial zeros and the tail of values at least 2. -/
theorem prefix_low (n : Nat) : ∃ xs, prefixValues (n+2) = 0 :: 0 :: 1 :: xs ∧
    ∀ x ∈ xs, 2 ≤ x := by
  induction n with
  | zero => exact ⟨[], by decide, by simp⟩
  | succ n ih =>
    obtain ⟨xs, hxs, high⟩ := ih
    obtain ⟨_, _, _, _, _, _, hchild⟩ := FirstVisits.departure n
    refine ⟨xs ++ [a (n+4)], ?_, ?_⟩
    · rw [show n+1+2 = (n+2)+1 by omega, prefix_step, hxs]
      rfl
    · intro x hx
      simp at hx
      rcases hx with h | rfl
      · exact high x h
      · omega

private theorem low_partners (xs : List Nat) (z k : Nat) (small : k < z+2)
    (hi : ∀ x ∈ xs, 2 ≤ x) : xs.countP (fun x => z + x == k) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := hi a (by simp)
    have ne : z + a ≠ k := by omega
    have rest := ih (fun x hx => hi x (List.mem_cons_of_mem _ hx))
    simp [ne, rest]

private theorem high_pairs (xs : List Nat) (k : Nat) (small : k ≤ 3)
    (hi : ∀ x ∈ xs, 2 ≤ x) : pairCount xs k = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := hi a (by simp)
    have rest : ∀ x ∈ xs, 2 ≤ x := fun x hx => hi x (List.mem_cons_of_mem _ hx)
    simp [pairCount, low_partners xs a k (by omega) rest, ih rest]

/-- The two exact pair counts hold together on every generated prefix from time 3. -/
theorem two_three_counts (n : Nat) :
    let xs := prefixValues (n+2)
    pairCount xs 2 = 2 * xs.count 2 ∧
    pairCount xs 3 = 2 * xs.count 3 + xs.count 2 := by
  obtain ⟨ys, src, hi⟩ := prefix_low n
  simp only [src]
  rw [FirstVisits.split_zeros _ (by decide : 0 < 2),
      FirstVisits.split_zeros _ (by decide : 0 < 3)]
  have eq : (fun z : Nat => 1 + z == 3) = (fun z : Nat => z == 2) := by
    funext z
    by_cases h : z = 2
    · simp [h]
    · have hz : 1 + z ≠ 3 := by omega
      exact (beq_eq_false_iff_ne.mpr hz).trans (beq_eq_false_iff_ne.mpr h).symm
  simp [pairCount, high_pairs ys 2 (by decide) hi, high_pairs ys 3 (by decide) hi,
    low_partners ys 1 2 (by decide) hi, eq, ← List.count_eq_countP]

theorem departures (n : Nat) :
    (a (n+3) = 2 → a (n+4) = 2 * (prefixValues (n+2)).count 2) ∧
    (a (n+3) = 3 → a (n+4) = 2 * (prefixValues (n+2)).count 3 + (prefixValues (n+2)).count 2) := by
  have h : a (n+4) = pairCount (prefixValues (n+2)) (a (n+3)) :=
    snoc_last _ _
  obtain ⟨h2, h3⟩ := two_three_counts n
  exact ⟨fun atTwo => (h.trans (by rw [atTwo])).trans h2,
         fun atThree => (h.trans (by rw [atThree])).trans h3⟩

end OeisA399995.SmallRows
