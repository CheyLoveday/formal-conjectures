import A343099.InteriorCount

/-!
# Interior-form representation witness and the universal bad-case bound

`InteriorRepWitness` is the remaining constructive input to the direct route:
every strictly interior reduced primitive form of discriminant `-n`, with
`n ≡ 3 (mod 8)`, must produce three distinct positive odd squares of sum `n`.
No proof of that proposition is asserted here.

The theorems below prove the final reduction using the completed exact
boundary/interior cardinality. They do not duplicate that preceding count.
-/

namespace A343099.BadUpper

open A343099

/-- **Open constructive input.**  Every strictly interior reduced primitive
form produces three pairwise distinct positive odd squares of sum `n`.  Such
a representation immediately contradicts `Bad n`.  This definition states a
mathematical proposition; it does not postulate its truth. -/
def InteriorRepWitness : Prop :=
  ∀ (n : ℕ), n % 8 = 3 →
    ∀ t : ℤ × ℤ × ℤ,
      t ∈ (A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt →
      ∃ x y z : ℕ, 0 < x ∧ x < y ∧ y < z ∧ Odd x ∧ Odd y ∧ Odd z ∧
        x ^ 2 + y ^ 2 + z ^ 2 = n

/-- A representation by three distinct positive odd squares rules out `Bad`. -/
theorem not_bad_of_three_squares {n x y z : ℕ} (_hx : 0 < x) (hxy : x < y) (hyz : y < z)
    (hox : Odd x) (hoy : Odd y) (hoz : Odd z) (hn : n = x ^ 2 + y ^ 2 + z ^ 2) :
    ¬ A343099.Bad n := by
  intro hbad
  apply hbad.2
  obtain ⟨a, ha⟩ := hox
  obtain ⟨b, hb⟩ := hoy
  obtain ⟨c, hc⟩ := hoz
  refine ⟨a, b, c, by omega, by omega, ?_⟩
  rw [ha, hb, hc] at hn
  exact hn

/-- Badness and the witness force the interior count to vanish. -/
theorem interior_card_zero_of_bad (hW : InteriorRepWitness) {n : ℕ}
    (hn8 : n % 8 = 3) (hbad : A343099.Bad n) :
    ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card = 0 := by
  rw [Finset.card_eq_zero, ← Finset.not_nonempty_iff_eq_empty]
  rintro ⟨t, ht⟩
  obtain ⟨x, y, z, hx, hxy, hyz, hox, hoy, hoz, hn⟩ := hW n hn8 t ht
  exact not_bad_of_three_squares hx hxy hyz hox hoy hoz hn.symm hbad

/-- **Final direct reduction.**  The open constructive witness implies the
universal bad-case upper bound, with the boundary count already discharged. -/
theorem target_of_interior_witness (hW : InteriorRepWitness) :
    ∀ n : ℕ, A343099.Bad n → 3 < n →
      A343099.hPrim n ≤ 2 ^ (n.primeFactors.card - 1) := by
  intro n hbad _
  exact (A343099.Final.hPrim_le_iff_interior_card hbad.1).mpr
    (interior_card_zero_of_bad hW hbad.1 hbad)

end A343099.BadUpper

#print axioms A343099.BadUpper.not_bad_of_three_squares
#print axioms A343099.BadUpper.interior_card_zero_of_bad
#print axioms A343099.BadUpper.target_of_interior_witness
