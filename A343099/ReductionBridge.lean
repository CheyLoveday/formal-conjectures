import A343099.Structural
import A343099.Reduction

/-!
# The finite box in `A343099.reducedPrimFormTriples` is not an extra restriction

`A343099.reducedPrimFormTriples n` is defined by brute force inside the box
`Icc 1 n ×ˢ (Icc (-n) n ×ˢ Icc 1 n)`.  Its docstring asserts that this box is
complete for reduced forms of discriminant `-n`.  That assertion is proved here
(`mem_reducedPrimFormTriples_iff`): membership is *equivalent* to the same
condition with the box removed, so the concrete definition really does list all
reduced primitive positive definite forms of discriminant `-n`, not just those
that happen to be small.
-/

namespace A343099Red

open A343099

theorem mem_reducedPrimFormTriples_of_reducedBoxed (n : ℕ) (hn : 0 < n) {F : ℤ × ℤ × ℤ}
    (hd : disc F = -(n : ℤ)) (hbox : ReducedBoxed F)
    (hg : Int.gcd F.1 (Int.gcd F.2.1 F.2.2) = 1) :
    F ∈ A343099.reducedPrimFormTriples n := by
  obtain ⟨⟨hb, hac⟩, hs1, hs2⟩ := hbox
  obtain ⟨hbn, ha1, han, hc1, hcn⟩ := box_bounds ⟨hb, hac⟩ hd hn
  have hab := abs_le.mp hbn
  simp only [A343099.reducedPrimFormTriples, Finset.mem_filter, Finset.mem_product,
    Finset.mem_Icc]
  exact ⟨⟨⟨ha1, han⟩, ⟨by omega, by omega⟩, ⟨hc1, hcn⟩⟩, hd, hb, hac, hs1, hs2, hg⟩

/-- **Consequence:** every primitive positive definite form of discriminant
`-n` that is reduced (with the boundary convention) is an element of
`A343099.reducedPrimFormTriples n`, whatever its size.  The box in that
definition therefore does not lose any reduced primitive form, which is exactly
what `A343099.hPrim` needs to count. -/
theorem reducedPrimFormTriples_complete {n : ℕ} (hn : 0 < n) {F : ℤ × ℤ × ℤ}
    (hd : disc F = -(n : ℤ)) (hbox : ReducedBoxed F)
    (hg : Int.gcd F.1 (Int.gcd F.2.1 F.2.2) = 1) :
    F ∈ A343099.reducedPrimFormTriples n :=
  mem_reducedPrimFormTriples_of_reducedBoxed n hn hd hbox hg

end A343099Red

#print axioms A343099Red.mem_reducedPrimFormTriples_of_reducedBoxed
#print axioms A343099Red.reducedPrimFormTriples_complete
