import A343099.HalvedContent
import A343099.ReductionBridge

/-!
# Reduced primitive form attached to a primitive three-square representation

The normalized complement, halved-form primitivity, determinant-one reduction,
and finite-box results now compose into an actual membership theorem.  No
one-sided Gauss statement or global bijection is asserted here.
-/

namespace A343099.HalvedContent

open A343099.GaussBasis A343099Red

/-- For a primitive representation `v` of `n` by three squares, some determinant-one
base change of the halved complementary form belongs to the project's exact
`reducedPrimFormTriples n` finite set. -/
theorem exists_reduced_halved_primitive {n : ℕ} (hn : 3 < n) (hn8 : n % 8 = 3)
    {v : ℤ × ℤ × ℤ} (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : GaussBasis.nrm v = (n : ℤ)) :
    ∃ u w M, M.det = 1 ∧ GaussBasis.dot u v = 0 ∧ GaussBasis.dot w v = 0 ∧
      GaussBasis.cross u w = v ∧
      A343099Red.act M (GaussBasis.nrm u / 2, GaussBasis.dot u w,
        GaussBasis.nrm w / 2) ∈ A343099.reducedPrimFormTriples n := by
  obtain ⟨u, w, hu, hw, hcross, hcontent, hdisc, hposu, hposw⟩ :=
    exists_normalized_basis_halved_content_one hn hn8 hprim hv
  let F : ℤ × ℤ × ℤ := (GaussBasis.nrm u / 2, GaussBasis.dot u w, GaussBasis.nrm w / 2)
  have hd : A343099Red.disc F = -(n : ℤ) := by
    simpa only [F, A343099Red.disc] using
      GaussBasis.halved_form_disc hn8 hv hu hw hcross
  have hpos : A343099Red.posDef F := by
    refine ⟨hposu, ?_⟩
    dsimp only [F]
    nlinarith [hdisc]
  obtain ⟨M, hdet, hbox, -⟩ :=
    exists_reduced_of_posDef (n := n) (by omega) F hpos hd
  have hdiscM : A343099Red.disc (A343099Red.act M F) = -(n : ℤ) :=
    (disc_act_of_det M F (Or.inl hdet)).trans hd
  have hcontentM : A343099Red.content (A343099Red.act M F) = 1 :=
    (content_act_eq M F (Or.inl hdet)).trans hcontent
  refine ⟨u, w, M, hdet, hu, hw, hcross, ?_⟩
  exact A343099Red.mem_reducedPrimFormTriples_of_reducedBoxed n (by omega)
    hdiscM hbox hcontentM

end A343099.HalvedContent

#print axioms A343099.HalvedContent.exists_reduced_halved_primitive
