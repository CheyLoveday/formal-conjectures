import Mathlib

/-!
A343099: finite tail of Bhattacharjee (2026), Theorem 3 and Appendix C.
The 18 positive witnesses come from the retained PAPER_DEDUCTION.md.
Source only; a separate hosted check is required. No claim of unbounded
catalogue completeness is made here.
-/

namespace A343099.CatalogueTail

-- Same predicate body as the registered OMA statement; distinct namespace.
def Rep (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2

def appendix : Finset ℕ :=
  {3, 4, 7, 8, 11, 12, 16, 19, 27, 28, 43, 67, 163, 15, 20, 24, 32, 35, 36, 40, 48, 51, 52, 60, 64, 72, 75, 88, 91, 99, 100, 112, 115, 123, 147, 148, 187, 232, 235, 267, 403, 427, 84, 96, 120, 132, 160, 168, 180, 192, 195, 228, 240, 280, 288, 312, 315, 340, 352, 372, 408, 435, 448, 483, 520, 532, 555, 595, 627, 708, 715, 760, 795, 928, 1012, 1435, 420, 480, 660, 672, 840, 960, 1092, 1120, 1155, 1248, 1320, 1380, 1428, 1540, 1632, 1848, 1995, 2080, 3003, 3040, 3315, 3360, 5280, 5460, 7392}

def represented : Finset ℕ :=
  {35, 91, 115, 195, 235, 403, 427, 435, 483, 555, 595, 715, 795, 1155, 1435, 1995, 3003, 3315}

def cores : Finset ℕ :=
  {3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627}

/-- Explicit witnesses, in the registered odd-square index convention. -/
theorem witnesses (n : ℕ) (hn : n ∈ represented) : Rep n := by
  simp only [represented, Finset.mem_insert, Finset.mem_singleton] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨0, 1, 2, by decide, by decide, by decide⟩
  · exact ⟨0, 1, 4, by decide, by decide, by decide⟩
  · exact ⟨1, 2, 4, by decide, by decide, by decide⟩
  · exact ⟨2, 3, 5, by decide, by decide, by decide⟩
  · exact ⟨0, 1, 7, by decide, by decide, by decide⟩
  · exact ⟨1, 6, 7, by decide, by decide, by decide⟩
  · exact ⟨4, 5, 7, by decide, by decide, by decide⟩
  · exact ⟨2, 5, 8, by decide, by decide, by decide⟩
  · exact ⟨2, 6, 8, by decide, by decide, by decide⟩
  · exact ⟨2, 6, 9, by decide, by decide, by decide⟩
  · exact ⟨4, 7, 8, by decide, by decide, by decide⟩
  · exact ⟨3, 7, 10, by decide, by decide, by decide⟩
  · exact ⟨3, 5, 12, by decide, by decide, by decide⟩
  · exact ⟨6, 9, 12, by decide, by decide, by decide⟩
  · exact ⟨4, 12, 13, by decide, by decide, by decide⟩
  · exact ⟨11, 12, 14, by decide, by decide, by decide⟩
  · exact ⟨9, 15, 20, by decide, by decide, by decide⟩
  · exact ⟨12, 14, 21, by decide, by decide, by decide⟩

/-- For catalogue members, these three square-divisor tests suffice to
remove the nonsquarefree entries in the required residue class.
This is a finite equality, not a bound for arbitrary discriminants. -/
theorem filtered_catalogue :
    appendix.filter (fun d => d % 8 = 3 ∧ ¬ 9 ∣ d ∧ ¬ 25 ∣ d ∧ ¬ 49 ∣ d) =
      cores ∪ represented := by
  decide +kernel

/-- All 29 remaining entries are partitioned into 11 cores and 18 represented
entries. The membership premise is essential. -/
theorem core_of_bad_in_catalogue (d : ℕ) (hs : Squarefree d)
    (hmod : d % 8 = 3) (hcat : d ∈ appendix) (hbad : ¬ Rep d) :
    d ∈ cores := by
  have h9 : ¬ 9 ∣ d := Nat.squarefree_iff_prime_squarefree.mp hs 3 (by decide)
  have h25 : ¬ 25 ∣ d := Nat.squarefree_iff_prime_squarefree.mp hs 5 (by decide)
  have h49 : ¬ 49 ∣ d := Nat.squarefree_iff_prime_squarefree.mp hs 7 (by decide)
  have hm : d ∈ appendix.filter
      (fun x => x % 8 = 3 ∧ ¬ 9 ∣ x ∧ ¬ 25 ∣ x ∧ ¬ 49 ∣ x) :=
    Finset.mem_filter.mpr ⟨hcat, hmod, h9, h25, h49⟩
  rw [filtered_catalogue, Finset.mem_union] at hm
  exact hm.resolve_right (fun hr => hbad (witnesses d hr))

end A343099.CatalogueTail
