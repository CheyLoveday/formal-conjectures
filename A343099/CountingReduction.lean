import A343099.RepresentationPatterns
import A343099.Orbit
import A343099.Structural
import A343099.InteriorCount

/-!
# A343099 / m6: from one-sided Gauss to the counting inequality and the target
-/

namespace A343099.Count

open Finset

lemma Rset_eq_nCount (n : ℕ) : Rset n = A343099.Root.repeatedCoordSolutionsM n := rfl

/-- **The counting inequality**, derived (not assumed) from the project's
one-sided Gauss input: `hPrim n ≤ 2 D(n) + nCount n`. -/
theorem hPrim_le_two_mul {n : ℕ} (hG : A343099.OneSidedGauss) (hn8 : n % 8 = 3)
    (hn : 3 < n) :
    A343099.hPrim n ≤ 2 * (Dset n).card + A343099.Root.nCountM n := by
  have h1 : 24 * A343099.hPrim n ≤ A343099.r3prim n := hG n hn8 hn
  have h2 : A343099.r3prim n ≤ 48 * (Dset n).card + 24 * A343099.Root.nCountM n :=
    r3prim_le_count hn8
  omega

/-- Under the counting inequality, a strictly interior reduced form forces a
distinct-coordinate representation, hence contradicts `Bad`. -/
theorem interior_card_eq_zero_of_bad {n : ℕ} (hn8 : n % 8 = 3) (hb : A343099.Bad n)
    (hbound : A343099.hPrim n ≤ 2 * (Dset n).card + A343099.Root.nCountM n) :
    ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card = 0 := by
  have hdec := A343099.Final.hPrim_eq_pow_add_interior hn8
  have hQ := A343099.Root.rootPairCountBoundM n hn8
  have hD : (Dset n).card = 0 := by
    have hempty : Dset n = ∅ := by
      rw [← Finset.not_nonempty_iff_eq_empty]
      intro hne
      obtain ⟨p, hp⟩ := hne
      obtain ⟨h0, h1, h2, hc, hs⟩ := mem_Dset.mp hp
      have hsum : p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = n := hs
      obtain ⟨hox, hoy, hoz⟩ := A343099.Orbit.all_odd_of_sum_sq hsum hn8
      exact hb.2 (hsum ▸ A343099.Orbit.repr_of_lt_odd hox hoy hoz h1 h2)
    rw [hempty]; simp
  omega

/-- **The bad-case upper bound from one-sided Gauss**, via the sharp count. -/
theorem hPrim_le_pow_of_bad {n : ℕ} (hG : A343099.OneSidedGauss) (hb : A343099.Bad n)
    (hn : 3 < n) : A343099.hPrim n ≤ 2 ^ (n.primeFactors.card - 1) := by
  have h := interior_card_eq_zero_of_bad hb.1 hb (hPrim_le_two_mul hG hb.1 hn)
  have := A343099.Final.hPrim_le_iff_interior_card hb.1
  exact this.mpr h

#print axioms A343099.Count.r3prim_le_eight_mul_Pos
#print axioms A343099.Count.pos_card_le
#print axioms A343099.Count.r3prim_le_count
#print axioms A343099.Count.hPrim_le_two_mul
#print axioms A343099.Count.interior_card_eq_zero_of_bad
#print axioms A343099.Count.hPrim_le_pow_of_bad

end A343099.Count
