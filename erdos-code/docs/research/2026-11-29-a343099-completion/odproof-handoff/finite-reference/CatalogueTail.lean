import Mathlib

/-! Separate finite reference: independent bounded witness search instead of
the candidate's 18 explicit constructor branches. Same literal catalogue and
same target definitions; shared source data are not an independent literature audit. -/
namespace A343099.CatalogueTail

def Rep (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2

def appendix : Finset ℕ := {3, 4, 7, 8, 11, 12, 16, 19, 27, 28, 43, 67, 163, 15, 20, 24, 32, 35, 36, 40, 48, 51, 52, 60, 64, 72, 75, 88, 91, 99, 100, 112, 115, 123, 147, 148, 187, 232, 235, 267, 403, 427, 84, 96, 120, 132, 160, 168, 180, 192, 195, 228, 240, 280, 288, 312, 315, 340, 352, 372, 408, 435, 448, 483, 520, 532, 555, 595, 627, 708, 715, 760, 795, 928, 1012, 1435, 420, 480, 660, 672, 840, 960, 1092, 1120, 1155, 1248, 1320, 1380, 1428, 1540, 1632, 1848, 1995, 2080, 3003, 3040, 3315, 3360, 5280, 5460, 7392}
def represented : Finset ℕ := {35, 91, 115, 195, 235, 403, 427, 435, 483, 555, 595, 715, 795, 1155, 1435, 1995, 3003, 3315}
def cores : Finset ℕ := {3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627}

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
private theorem bounded :
    ∀ n ∈ represented, ∃ a b c : Fin 22, a.val < b.val ∧ b.val < c.val ∧
      n = (2 * a.val + 1)^2 + (2 * b.val + 1)^2 + (2 * c.val + 1)^2 := by
  decide +kernel

theorem witnesses (n : ℕ) (hn : n ∈ represented) : Rep n := by
  obtain ⟨a,b,c,hab,hbc,he⟩ := bounded n hn
  exact ⟨a.val,b.val,c.val,hab,hbc,he⟩

theorem filtered_catalogue :
    appendix.filter (fun d => d % 8 = 3 ∧ ¬ 9 ∣ d ∧ ¬ 25 ∣ d ∧ ¬ 49 ∣ d) = cores ∪ represented := by
  decide +kernel

theorem core_of_bad_in_catalogue (d : ℕ) (hs : Squarefree d)
    (hmod : d % 8 = 3) (hcat : d ∈ appendix) (hbad : ¬ Rep d) :
    d ∈ cores := by
  have hn := Nat.squarefree_iff_prime_squarefree.mp hs
  have hm : d ∈ appendix.filter (fun d => d % 8 = 3 ∧ ¬ 9 ∣ d ∧ ¬ 25 ∣ d ∧ ¬ 49 ∣ d) :=
    Finset.mem_filter.mpr ⟨hcat,hmod,hn 3 (by decide),hn 5 (by decide),hn 7 (by decide)⟩
  have hu : d ∈ cores ∪ represented := filtered_catalogue ▸ hm
  rcases Finset.mem_union.mp hu with h | h
  · exact h
  · exact (hbad (witnesses d h)).elim

end A343099.CatalogueTail
