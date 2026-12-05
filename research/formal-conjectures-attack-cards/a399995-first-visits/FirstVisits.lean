/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/

import Std

/-! The three definitions below are copied from FormalConjectures/OEIS/399995.lean
at 4a79bdd806e91fa43e1c941ed45da245305c145e. -/
local notation "ℕ" => Nat

namespace OeisA399995

/-- Count unordered pairs of distinct list positions whose values sum to the target. -/
def pairCount : List ℕ → ℕ → ℕ
  | [], _ => 0
  | x :: xs, target =>
      xs.countP (fun y => x + y == target) + pairCount xs target

/-- The first $n+1$ official terms, obtained by appending one pair count at each step. -/
def prefixValues : ℕ → List ℕ
  | 0 => [0]
  | n + 1 =>
      let xs := prefixValues n
      xs ++ [pairCount xs (xs.getLastD 0)]

/-- Weinstein's sequence with its official indexing and the extension $a(0)=0$. -/
def a : ℕ → ℕ
  | 0 => 0
  | n + 1 => (prefixValues n).getLastD 0

namespace FirstVisits

private theorem last_snoc (xs : List Nat) (x d : Nat) :
    (xs ++ [x]).getLastD d = x := by
  rw [List.getLastD_eq_getLast?, List.getLast?_append]
  rfl

private theorem last_parent (xs : List Nat) (y : Nat) :
    (0 :: 0 :: (xs ++ [y])).getLastD 0 = y := last_snoc (0 :: 0 :: xs) y 0

theorem split_zeros (tail : List Nat) {y : Nat} (hy : 0 < y) :
    pairCount (0 :: 0 :: tail) y = 2 * tail.count y + pairCount tail y := by
  simp [pairCount, List.count_eq_countP, Ne.symm (Nat.ne_of_gt hy)]
  omega

/-- After the initial zeros, the prefix ends with a positive current parent. -/
theorem prefix_shape (n : Nat) : ∃ past y,
    prefixValues (n + 2) = 0 :: 0 :: (past ++ [y]) ∧
    0 < y ∧ ∀ z ∈ past, 0 < z := by
  induction n with
  | zero => exact ⟨[], 1, by decide, by decide, by simp⟩
  | succ n ih =>
    obtain ⟨past, y, heq, hy, hpos⟩ := ih
    let xs := past ++ [y]
    let child := pairCount (0 :: 0 :: xs) y
    have hc : 0 < child := by
      dsimp [child]
      rw [split_zeros xs hy]
      simp [xs, List.count_append]
      omega
    refine ⟨xs, child, ?_, hc, ?_⟩
    · change prefixValues ((n + 2) + 1) = _
      rw [prefixValues, heq]
      rw [last_parent]
      rfl
    · intro z hz
      simp [xs] at hz
      rcases hz with hp | rfl
      · exact hpos _ hp
      · exact hy

/-- Read the visit number and positive representations on the actual generated prefix. -/
theorem departure (n : Nat) : ∃ past y,
    prefixValues (n + 2) = 0 :: 0 :: (past ++ [y]) ∧
    a (n + 3) = y ∧ 0 < y ∧ (∀ z ∈ past, 0 < z) ∧
    a (n + 4) = 2 * (past.count y + 1) + pairCount (past ++ [y]) y := by
  obtain ⟨past, y, hp, hy, pos⟩ := prefix_shape n
  refine ⟨past, y, hp, ?_, hy, pos, ?_⟩
  · change (prefixValues (n+2)).getLastD 0 = y
    rw [hp, last_parent]
  · change (prefixValues ((n+2)+1)).getLastD 0 = _
    rw [prefixValues, hp]
    rw [last_snoc, last_parent, split_zeros _ hy]
    simp [List.count_append]

/-- Any future departure equal to five or nine must have one of these visit types. -/
theorem bad_departure (n f : Nat) (hf : f = 5 ∨ f = 9) (bad : a (n + 4) = f) :
    ∃ past y, prefixValues (n + 2) = 0 :: 0 :: (past ++ [y]) ∧ a (n + 3) = y ∧
      let k := past.count y + 1
      let r := pairCount (past ++ [y]) y
      (f = 5 ∧ ((k = 1 ∧ r = 3) ∨ (k = 2 ∧ r = 1))) ∨
      (f = 9 ∧ ((k = 1 ∧ r = 7) ∨ (k = 2 ∧ r = 5) ∨
        (k = 3 ∧ r = 3) ∨ (k = 4 ∧ r = 1))) := by
  obtain ⟨past, y, hp, ha, _, _, hd⟩ := departure n
  refine ⟨past, y, hp, ha, ?_⟩
  dsimp only
  omega

/-- Count distinct positive labels by their last occurrences in the list. -/
def distinctPos : List Nat → Nat
  | [] => 0
  | a :: xs => distinctPos xs + if a ≠ 0 ∧ a ∉ xs then 1 else 0

theorem fresh_label {y : Nat} (hy : 0 < y) (xs : List Nat) (fresh : y ∉ xs) :
    distinctPos (xs ++ [y]) = distinctPos xs + 1 := by
  induction xs with
  | nil => simp [distinctPos, Nat.ne_of_gt hy]
  | cons a xs ih =>
    have ne : a ≠ y := fun e => fresh (by simp [e])
    have tail : y ∉ xs := fun h => fresh (List.mem_cons_of_mem _ h)
    simp only [List.cons_append, distinctPos, List.mem_append, List.mem_singleton,
      ne, or_false, ih tail]
    omega

theorem pair_snoc (xs : List Nat) (a s : Nat) :
    pairCount (xs ++ [a]) s = pairCount xs s + xs.countP (fun z => z + a == s) := by
  induction xs with
  | nil => simp [pairCount]
  | cons z xs ih =>
    simp only [List.cons_append, pairCount, List.countP_append, List.countP_cons,
      List.countP_nil, ih]
    omega

/-- On the first arrival of a positive parent the two zero partners exactly
    cancel the increase of two in twice the distinct count, for any bound. -/
theorem fresh_gap_iff (xs : List Nat) {y : Nat} (hy : 0 < y) (fresh : y ∉ xs)
    (zeros : xs.count 0 = 2) (bound : Nat) :
    pairCount (xs ++ [y]) y + bound ≤ 2 * distinctPos (xs ++ [y]) ↔
      pairCount xs y + bound ≤ 2 * distinctPos xs := by
  rw [fresh_label hy xs fresh, pair_snoc]
  have same : (fun z : Nat => z + y == y) = (fun z : Nat => z == 0) := by
    funext z
    by_cases h : z = 0
    · simp [h]
    · have n : z + y ≠ y := by omega
      exact (beq_eq_false_iff_ne.mpr n).trans (beq_eq_false_iff_ne.mpr h).symm
  rw [same, ← List.count_eq_countP, zeros]
  omega

theorem pairs_monotone (xs zs : List Nat) (y : Nat) :
    pairCount xs y ≤ pairCount (xs ++ zs) y := by
  induction xs with
  | nil => simp [pairCount]
  | cons a xs ih =>
    simp only [List.cons_append, pairCount, List.countP_append]
    omega

/-- Every subsequent visit gains at least two on the earlier departure. -/
theorem return_gain (past extra : List Nat) {y : Nat} (hy : 0 < y) :
    pairCount (0 :: 0 :: past) y + 2 ≤
      pairCount (0 :: 0 :: ((past ++ extra) ++ [y])) y := by
  rw [split_zeros past hy, split_zeros _ hy]
  have inc := pairs_monotone past (extra ++ [y]) y
  simp [List.count_append]
  omega

/-- A first departure of four or at least six excludes five at this parent
    for the first visit and every possible later visit. -/
theorem five_safe_parent (base : List Nat) {y : Nat} (hy : 0 < y)
    (safe : pairCount (0 :: 0 :: base) y = 4 ∨
            6 ≤ pairCount (0 :: 0 :: base) y) :
    pairCount (0 :: 0 :: base) y ≠ 5 ∧
    ∀ extra, pairCount (0 :: 0 :: ((base ++ extra) ++ [y])) y ≠ 5 := by
  constructor
  · omega
  · intro extra
    have h := return_gain base extra hy
    omega

/-- The corresponding first departure options for nine. -/
theorem nine_safe_parent (base : List Nat) {y : Nat} (hy : 0 < y)
    (safe : pairCount (0 :: 0 :: base) y = 8 ∨
            10 ≤ pairCount (0 :: 0 :: base) y) :
    pairCount (0 :: 0 :: base) y ≠ 9 ∧
    ∀ extra, pairCount (0 :: 0 :: ((base ++ extra) ++ [y])) y ≠ 9 := by
  constructor
  · omega
  · intro extra
    have h := return_gain base extra hy
    omega

end FirstVisits
end OeisA399995
