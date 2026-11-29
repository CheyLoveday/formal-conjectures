import A343099.BoundaryLower
import A343099.AmbiguousForms

/-!
# Audit (swarm smx1s9efi, member m1): the complement-lattice route cannot be complete

For a strictly interior reduced primitive form `(a,b,c)` of discriminant `-n`
(`n ≡ 3 mod 8`) the only known per-form route to a three-square representation
of `n` runs through an integral pair `u,w` with Gram matrix
`[[2a,b],[b,2c]]`; then `v = u × w` has `|v|² = 4ac - b² = n`.
(`u,w` are the normalized basis of `v^⊥` dual to a primitive `v`.)

This file certifies that this route fails at `n = 219` for the interior form
`(5,1,11)`: no such integral pair exists.  Consequently the class of
`5X² + XY + 11Y²` is not the complement class of *any* vector of norm 219, and
any proof of `InteriorRepWitness` must be global in `n` rather than a
construction attached to the given form.
-/

namespace A343099.Audit

open Finset

/-- Coordinate bound for a vector of squared length `10`. -/
theorem bound10 {x y z : ℤ} (h : x ^ 2 + y ^ 2 + z ^ 2 = 10) :
    -3 ≤ x ∧ x ≤ 3 := by
  constructor <;> nlinarith [sq_nonneg y, sq_nonneg z]

/-- Coordinate bound for a vector of squared length `22`. -/
theorem bound22 {x y z : ℤ} (h : x ^ 2 + y ^ 2 + z ^ 2 = 22) :
    -4 ≤ x ∧ x ≤ 4 := by
  constructor <;> nlinarith [sq_nonneg y, sq_nonneg z]

/-- All integral vectors of squared length `10`. -/
def box10 : Finset (ℤ × ℤ × ℤ) :=
  (Icc (-3 : ℤ) 3 ×ˢ (Icc (-3 : ℤ) 3 ×ˢ Icc (-3 : ℤ) 3)).filter
    (fun u => u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2 = 10)

/-- All integral vectors of squared length `22`. -/
def box22 : Finset (ℤ × ℤ × ℤ) :=
  (Icc (-4 : ℤ) 4 ×ˢ (Icc (-4 : ℤ) 4 ×ˢ Icc (-4 : ℤ) 4)).filter
    (fun u => u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2 = 22)

/-- Every vector of squared length `10` lies in `box10`. -/
theorem mem_box10 {x y z : ℤ} (h : x ^ 2 + y ^ 2 + z ^ 2 = 10) :
    (x, y, z) ∈ box10 := by
  have hx := (bound10 h).1; have hx' := (bound10 h).2
  have hy := (bound10 (by linarith : y ^ 2 + x ^ 2 + z ^ 2 = 10)).1
  have hy' := (bound10 (by linarith : y ^ 2 + x ^ 2 + z ^ 2 = 10)).2
  have hz := (bound10 (by linarith : z ^ 2 + x ^ 2 + y ^ 2 = 10)).1
  have hz' := (bound10 (by linarith : z ^ 2 + x ^ 2 + y ^ 2 = 10)).2
  simp only [box10, mem_filter, mem_product, mem_Icc]
  exact ⟨⟨⟨hx, hx'⟩, ⟨hy, hy'⟩, hz, hz'⟩, h⟩

/-- Every vector of squared length `22` lies in `box22`. -/
theorem mem_box22 {x y z : ℤ} (h : x ^ 2 + y ^ 2 + z ^ 2 = 22) :
    (x, y, z) ∈ box22 := by
  have hx := (bound22 h).1; have hx' := (bound22 h).2
  have hy := (bound22 (by linarith : y ^ 2 + x ^ 2 + z ^ 2 = 22)).1
  have hy' := (bound22 (by linarith : y ^ 2 + x ^ 2 + z ^ 2 = 22)).2
  have hz := (bound22 (by linarith : z ^ 2 + x ^ 2 + y ^ 2 = 22)).1
  have hz' := (bound22 (by linarith : z ^ 2 + x ^ 2 + y ^ 2 = 22)).2
  simp only [box22, mem_filter, mem_product, mem_Icc]
  exact ⟨⟨⟨hx, hx'⟩, ⟨hy, hy'⟩, hz, hz'⟩, h⟩

/-- **Finite certificate.** No vector of squared length `10` has inner product
`1` with a vector of squared length `22`. -/
theorem box_certificate :
    ∀ u ∈ box10, ∀ w ∈ box22,
      u.1 * w.1 + u.2.1 * w.2.1 + u.2.2 * w.2.2 ≠ 1 := by
  decide

/-- **The obstruction.** There is no integral pair `u,w` whose Gram matrix is
`[[2*5,1],[1,2*11]]`, i.e. `5X² + XY + 11Y²` is not represented primitively by
`x² + y² + z²` with that explicit Gram data.  Equivalently: no vector `v` with
`|v|² = 219` has `5X² + XY + 11Y²` as the halved form of a normalized basis of
`v^⊥`. -/
theorem no_gram_pair_219 :
    ¬ ∃ u w : ℤ × ℤ × ℤ,
      u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2 = 10 ∧
      u.1 * w.1 + u.2.1 * w.2.1 + u.2.2 * w.2.2 = 1 ∧
      w.1 ^ 2 + w.2.1 ^ 2 + w.2.2 ^ 2 = 22 := by
  rintro ⟨⟨u1, u2, u3⟩, ⟨w1, w2, w3⟩, hu, huw, hw⟩
  exact box_certificate (u1, u2, u3) (mem_box10 hu) (w1, w2, w3) (mem_box22 hw) huw

/-- `(5,1,11)` is a strictly interior reduced primitive form of discriminant `-219`. -/
theorem mem_interior_219 :
    (5, 1, 11) ∈ (A343099.reducedPrimFormTriples 219).filter A343099.Ambig.StrictInt := by
  rw [Finset.mem_filter, A343099.reducedPrimFormTriples, Finset.mem_filter]
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · simp only [Finset.mem_product, Finset.mem_Icc]; norm_num
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · norm_num
  · decide
  · rw [A343099.Ambig.StrictInt]; norm_num

set_option maxRecDepth 10000 in
/-- Hence: `n = 219` has a strictly interior reduced primitive form, but the
complement-lattice reconstruction through the Gram matrix `[[10,1],[1,22]]`
produces no vector of norm `219` at all. -/
theorem interior_without_gram_completion :
    (5, 1, 11) ∈ (A343099.reducedPrimFormTriples 219).filter A343099.Ambig.StrictInt ∧
      ¬ ∃ u w : ℤ × ℤ × ℤ,
        u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2 = 2 * 5 ∧
        u.1 * w.1 + u.2.1 * w.2.1 + u.2.2 * w.2.2 = 1 ∧
        w.1 ^ 2 + w.2.1 ^ 2 + w.2.2 ^ 2 = 2 * 11 :=
  ⟨mem_interior_219, no_gram_pair_219⟩

end A343099.Audit

#print axioms A343099.Audit.no_gram_pair_219
#print axioms A343099.Audit.interior_without_gram_completion
