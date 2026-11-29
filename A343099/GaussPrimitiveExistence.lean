import A343099.GaussFamilies

/-!
# First necessary input to one-sided Gauss: primitive representation existence

`OneSidedGauss` requires a whole `24`-element sign/cyclic family for every
reduced primitive form. Before that multiplicity statement, the first necessary
missing statement is existence of just one primitive three-square representation
for every `n ≡ 3 (mod 8)` with `n > 3`.

This file defines that proposition and proves the elementary multiplicity lemma
from one representation to one full `24`-element family. It does not assert
Legendre's theorem, the optimal-embedding/Picard-class action, or the full
`OneSidedGauss` inequality.
-/

namespace A343099.GaussPrimary

open A343099

/-- **The first missing necessary lemma.** Each `n ≡ 3 (mod 8)` with `n > 3`
has a primitive integer triple of squared norm `n`. This is the Legendre part
used by the quaternion/optimal-embedding proof of the Gauss count, not the full
`24` per form count. -/
def PrimitiveThreeSquareExistence : Prop :=
  ∀ n : ℕ, n % 8 = 3 → 3 < n → (A343099.primRepTriples n).Nonempty

/-- A single primitive representation already supplies a free `24`-element
sign/cyclic-rotation family. Only representation existence is assumed here;
no additional reduced-form comparison enters. -/
theorem twentyfour_le_r3prim_of_primitive_rep {n : ℕ} (hn8 : n % 8 = 3)
    (hn3 : 3 < n) {t : ℤ × ℤ × ℤ} (ht : t ∈ A343099.primRepTriples n) :
    24 ≤ A343099.r3prim n := by
  classical
  let v := A343099Audit.vecOf t
  change t ∈ A343099Audit.primRepTriples n at ht
  have hv : A343099Audit.tripleOf v ∈ A343099Audit.primRepTriples n := by
    simpa [v] using ht
  have hcard := A343099Audit.famSet_card hn8 hn3 hv
  have hsub : A343099Audit.famSet v ⊆ A343099Audit.primRepTriples n := by
    intro x hx
    obtain ⟨⟨k, b⟩, -, rfl⟩ := Finset.mem_image.mp hx
    exact A343099Audit.fam_prim hv k b
  have hle : 24 ≤ (A343099Audit.primRepTriples n).card := by
    rw [← hcard]
    exact Finset.card_le_card hsub
  exact hle

/-- Restatement of the first necessary existence proposition as a positive
primitive representation count. -/
lemma r3prim_pos_of_primitiveExistence (hL : PrimitiveThreeSquareExistence)
    {n : ℕ} (hn8 : n % 8 = 3) (hn3 : 3 < n) : 0 < A343099.r3prim n := by
  exact Finset.card_pos.mpr (hL n hn8 hn3)

/-- The elementary first consequence of that existence input: at least one
complete `24`-element primitive representation family exists. -/
lemma twentyfour_le_r3prim_of_primitiveExistence (hL : PrimitiveThreeSquareExistence)
    {n : ℕ} (hn8 : n % 8 = 3) (hn3 : 3 < n) : 24 ≤ A343099.r3prim n := by
  obtain ⟨t, ht⟩ := hL n hn8 hn3
  exact twentyfour_le_r3prim_of_primitive_rep hn8 hn3 ht

end A343099.GaussPrimary

#check Nat.sum_four_squares
#print axioms A343099.GaussPrimary.twentyfour_le_r3prim_of_primitive_rep
#print axioms A343099.GaussPrimary.twentyfour_le_r3prim_of_primitiveExistence
