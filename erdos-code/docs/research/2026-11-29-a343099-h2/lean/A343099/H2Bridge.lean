import A343099.H2Reconstruction
import A343099.IssueReduction
import A343099.Obligations

namespace A343099

open A343099H2 (AbelLower CandidateSign FormDensity MinimalCount ZetaSign)

/-- Connect the candidate's independently transcribed cutoff to issue 339. -/
theorem reconstructed_h2_iff_posted : A343099H2.H2 ↔ OMA.R_oeis_a343099_R1.H2 :=
  Iff.rfl

private def toIntForm (f : BinaryForm) : A343099H2.Form :=
  ((f.1 : ℤ), f.2.1, (f.2.2 : ℤ))

private theorem centered_iff {a b c : ℤ} (ha : 0 < a) :
    (-a < b ∧ b ≤ a ∧ (a = c → 0 ≤ b)) ↔
      (|b| ≤ a ∧ ((|b| = a ∨ a = c) → 0 ≤ b)) := by
  constructor
  · rintro ⟨hl, hh, hcanon⟩
    refine ⟨abs_le.mpr ⟨hl.le, hh⟩, ?_⟩
    rintro (heq | heq)
    · by_contra! hneg
      rw [abs_of_neg hneg] at heq
      omega
    · exact hcanon heq
  · rintro ⟨habs, hcanon⟩
    obtain ⟨hl, hh⟩ := abs_le.mp habs
    refine ⟨?_, hh, fun heq => hcanon (.inr heq)⟩
    by_contra! hle
    have heq : b = -a := le_antisymm hle hl
    have hb : b ≤ 0 := by omega
    have hbabs : |b| = a := by rw [abs_of_nonpos hb, heq, neg_neg]
    have hpos := hcanon (.inl hbabs)
    omega

private theorem int_form_mem_iff (d : ℕ) (f : BinaryForm) :
    toIntForm f ∈ A343099H2.reducedForms d ↔ ReducedPrimitiveForm d f := by
  rcases f with ⟨a, b, c⟩
  simp only [toIntForm, A343099H2.reducedForms, Finset.mem_filter, Finset.mem_product,
    Finset.mem_Icc, Int.natAbs_natCast, ReducedPrimitiveForm]
  constructor
  · rintro ⟨⟨⟨ha, _⟩, _, _⟩, hl, hh, hac, hcanon, hdisc, hprim⟩
    have hapos : (0 : ℤ) < a := by omega
    obtain ⟨habs, htie⟩ := (centered_iff hapos).1 ⟨hl, hh, hcanon⟩
    refine ⟨by exact_mod_cast hapos, ?_, by exact_mod_cast hac, ?_, ?_, hprim⟩
    · rw [← Int.natCast_natAbs] at habs
      exact_mod_cast habs
    · rintro (heq | heq)
      · apply htie
        left
        rw [← Int.natCast_natAbs]
        exact_mod_cast heq
      · exact htie (.inr (by exact_mod_cast heq))
    · linarith only [hdisc]
  · rintro ⟨ha, habs, hac, hcanon, hdisc, hprim⟩
    have hapos : (0 : ℤ) < a := by exact_mod_cast ha
    have hcz : (0 : ℤ) ≤ c := by positivity
    have hacz : (a : ℤ) ≤ c := by exact_mod_cast hac
    have habsz : |b| ≤ (a : ℤ) := by
      rw [← Int.natCast_natAbs]
      exact_mod_cast habs
    have hcanonZ : (|b| = (a : ℤ) ∨ (a : ℤ) = c) → 0 ≤ b := by
      rintro (heq | heq)
      · rw [← Int.natCast_natAbs] at heq
        exact hcanon (.inl (by exact_mod_cast heq))
      · exact hcanon (.inr (by exact_mod_cast heq))
    obtain ⟨hl, hh, htie⟩ := (centered_iff hapos).2 ⟨habsz, hcanonZ⟩
    have hbsq : b ^ 2 ≤ (a : ℤ) * (c : ℤ) := by
      have hab := abs_le.mp habsz
      have hprod := mul_nonneg (sub_nonneg.mpr hab.2)
        (show 0 ≤ (a : ℤ) + b by omega)
      have hacprod := mul_le_mul_of_nonneg_left hacz hapos.le
      nlinarith only [hprod, hacprod]
    have hcprod : (c : ℤ) ≤ (a : ℤ) * (c : ℤ) := by
      simpa only [one_mul] using
        mul_le_mul_of_nonneg_right (show (1 : ℤ) ≤ a by omega) hcz
    have hc_bound : (c : ℤ) ≤ d := by nlinarith only [hdisc, hbsq, hcprod, hcz]
    exact ⟨⟨⟨by omega, by omega⟩, ⟨by omega, by omega⟩, ⟨by omega, hc_bound⟩⟩,
      hl, hh, hacz, htie, by linarith only [hdisc], hprim⟩

/-- The bounded integer-form count equals the reduced-form count used by H1. -/
theorem reconstructed_form_count_eq (d : ℕ) :
    A343099H2.h d = reducedFormCount d := by
  classical
  unfold A343099H2.h reducedFormCount
  rw [← Set.ncard_coe_finset]
  symm
  apply Set.ncard_congr (fun f _ => toIntForm f)
  · intro f hf
    exact (int_form_mem_iff d f).2 hf
  · rintro ⟨a, b, c⟩ ⟨a', b', c'⟩ _ _ heq
    simpa [toIntForm] using heq
  · rintro ⟨a, b, c⟩ hm
    change (a, b, c) ∈ A343099H2.reducedForms d at hm
    have hbox := Finset.mem_product.mp (Finset.mem_filter.mp hm).1
    have ha : (1 : ℤ) ≤ a := (Finset.mem_Icc.mp hbox.1).1
    have hc : (1 : ℤ) ≤ c := (Finset.mem_Icc.mp (Finset.mem_product.mp hbox.2).2).1
    let f : BinaryForm := (a.toNat, b, c.toNat)
    have hf : toIntForm f = (a, b, c) := by
      change ((a.toNat : ℤ), b, (c.toNat : ℤ)) = (a, b, c)
      rw [Int.toNat_of_nonneg (le_trans (by decide : (0 : ℤ) ≤ 1) ha),
        Int.toNat_of_nonneg (le_trans (by decide : (0 : ℤ) ≤ 1) hc)]
    refine ⟨f, (int_form_mem_iff d f).1 ?_, hf⟩
    rwa [hf]

private theorem minimal_count_of_h1 (hcount : ClassNumberAtGenusBound) : MinimalCount := by
  intro d _ hmod hbad hd
  rw [reconstructed_form_count_eq]
  exact hcount d (by omega) ⟨hmod, hbad⟩

/-- The posted cutoff follows from the reconstructed leaves and H1's count. -/
theorem h2_from_reconstruction :
    ClassNumberAtGenusBound → FormDensity → AbelLower → CandidateSign → ZetaSign →
      OMA.R_oeis_a343099_R1.H2 := by
  intro hcount density abel sign zeta
  exact reconstructed_h2_iff_posted.mp
    (A343099H2.h2_from_leaves (minimal_count_of_h1 hcount) density abel sign zeta)

end A343099
