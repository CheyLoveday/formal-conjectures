import A343099.BoundaryLower
import A343099.AmbiguousForms

/-!
# Audit (swarm smx1s9efi, member m1): the strict-interior count is even

The inverse-class involution `(a,b,c) ↦ (a,-b,c)` acts on the strict-interior
reduced primitive forms of discriminant `-n` (`n ≡ 3 (mod 8)`) without fixed
points: `b = 0` would give `n = 4ac`, whereas `n % 8 = 3`.  Hence the number of
strictly interior forms is even, and is never `1`: interior classes occur in
inverse pairs `{C, C⁻¹}`.
-/

namespace A343099.Audit

open Finset

/-! ## A general combinatorial lemma -/

/-- If a fixed-point-free involution `f` preserves a finite set `S` and flips a
decidable predicate `p`, then `S` has even cardinality. -/
theorem even_card_of_fpf_involution {α : Type*} [DecidableEq α]
    (p : α → Prop) [DecidablePred p] (S : Finset α) (f : α → α)
    (hmem : ∀ x ∈ S, f x ∈ S) (hinv : ∀ x, f (f x) = x)
    (hp : ∀ x ∈ S, p (f x) ↔ ¬ p x) :
    Even S.card := by
  classical
  set P := S.filter p with hP
  set Q := S.filter (fun x => ¬ p x) with hQ
  have hPQ : P ∪ Q = S := by
    ext x
    simp only [hP, hQ, Finset.mem_union, Finset.mem_filter]
    tauto
  have hdisj : Disjoint P Q := by
    rw [Finset.disjoint_left]
    intro x hxP hxQ
    simp only [hP, Finset.mem_filter] at hxP
    simp only [hQ, Finset.mem_filter] at hxQ
    exact hxQ.2 hxP.2
  have hQeq : Q = P.image f := by
    ext x
    constructor
    · intro hx
      simp only [hQ, Finset.mem_filter] at hx
      refine Finset.mem_image.mpr ⟨f x, ?_, hinv x⟩
      simp only [hP, Finset.mem_filter]
      exact ⟨hmem x hx.1, (hp x hx.1).mpr hx.2⟩
    · intro hx
      obtain ⟨y, hy, hyx⟩ := Finset.mem_image.mp hx
      simp only [hP, Finset.mem_filter] at hy
      simp only [hQ, Finset.mem_filter]
      subst hyx
      exact ⟨hmem y hy.1, fun hc => ((hp y hy.1).mp hc) hy.2⟩
  have hinj : Function.Injective f := fun x y h => by
    have h2 := congrArg f h
    rwa [hinv, hinv] at h2
  have hcard : S.card = 2 * P.card := by
    rw [← hPQ, Finset.card_union_of_disjoint hdisj, hQeq,
      Finset.card_image_of_injective P hinj]
    ring
  exact ⟨P.card, by omega⟩

/-! ## The mirror map on form triples -/

/-- The inverse-class involution `(a,b,c) ↦ (a,-b,c)` on form triples. -/
def mirror (F : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ := (F.1, -F.2.1, F.2.2)

theorem mirror_involutive (F : ℤ × ℤ × ℤ) : mirror (mirror F) = F := by
  obtain ⟨a, b, c⟩ := F
  simp [mirror]

/-- The strict-interior set of discriminant `-n`. -/
def interiorSet (n : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  (A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt

/-- The mirror of a strictly interior reduced primitive form is again one. -/
theorem mirror_mem_interior {n : ℕ} {a b c : ℤ}
    (hF : (a, b, c) ∈ (A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt) :
    mirror (a, b, c) ∈ (A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt := by
  -- all data of the interior form, via projections only
  have h2 : (a, b, c) ∈ A343099.reducedPrimFormTriples n := (Finset.mem_filter.mp hF).1
  have hstr : A343099.Ambig.StrictInt (a, b, c) := (Finset.mem_filter.mp hF).2
  rw [A343099.Ambig.StrictInt] at hstr
  have hlt : |b| < a := hstr.1
  have hlt2 : a < c := hstr.2
  rw [A343099.reducedPrimFormTriples, Finset.mem_filter] at h2
  have hbox : (a, b, c) ∈
      (Finset.Icc (1 : ℤ) (n : ℤ)) ×ˢ
        ((Finset.Icc (-(n : ℤ)) (n : ℤ)) ×ˢ (Finset.Icc (1 : ℤ) (n : ℤ))) := h2.1
  have hpred := h2.2
  have hdisc : b ^ 2 - 4 * a * c = -(n : ℤ) := hpred.1
  have habs : |b| ≤ a := hpred.2.1
  have hle : a ≤ c := hpred.2.2.1
  have hi1 : a = |b| → 0 ≤ b := hpred.2.2.2.1
  have hi2 : a = c → 0 ≤ b := hpred.2.2.2.2.1
  have hgcd : Int.gcd a (Int.gcd b c) = 1 := hpred.2.2.2.2.2
  -- componentwise bounds
  have hA : a ∈ Finset.Icc (1 : ℤ) (n : ℤ) := (Finset.mem_product.mp hbox).1
  have hBC := (Finset.mem_product.mp hbox).2
  have hB : b ∈ Finset.Icc (-(n : ℤ)) (n : ℤ) := (Finset.mem_product.mp hBC).1
  have hC : c ∈ Finset.Icc (1 : ℤ) (n : ℤ) := (Finset.mem_product.mp hBC).2
  obtain ⟨hb1, hb2⟩ := Finset.mem_Icc.mp hB
  -- assemble the mirrored data
  rw [Finset.mem_filter, A343099.reducedPrimFormTriples, Finset.mem_filter,
    A343099.Ambig.StrictInt]
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · rw [Finset.mem_product, Finset.mem_product]
    refine ⟨hA, ?_, hC⟩
    show (-b : ℤ) ∈ Finset.Icc (-(n : ℤ)) (n : ℤ)
    exact Finset.mem_Icc.mpr ⟨by omega, by omega⟩
  · show (-b) ^ 2 - 4 * a * c = -(n : ℤ)
    rw [show (-b) ^ 2 = b ^ 2 by ring]
    exact hdisc
  · show |(-b : ℤ)| ≤ a
    rw [abs_neg]
    exact habs
  · exact hle
  · show a = |(-b : ℤ)| → 0 ≤ (-b : ℤ)
    intro h; rw [abs_neg] at h; omega
  · show a = c → 0 ≤ (-b : ℤ)
    intro h; omega
  · show Int.gcd a (Int.gcd (-b) c) = 1
    rw [show Int.gcd (-b) c = Int.gcd b c by simp [Int.gcd]]
    exact hgcd
  · show |(-b : ℤ)| < a
    rw [abs_neg]; exact hlt
  · exact hlt2

/-- The mirror of a strictly interior form is never the form itself. -/
theorem mirror_ne_self {n : ℕ} (hn : n % 8 = 3) {a b c : ℤ}
    (hF : (a, b, c) ∈ (A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt) :
    mirror (a, b, c) ≠ (a, b, c) := by
  intro h
  simp only [mirror, Prod.mk.injEq] at h
  have hb : -b = b := h.2.1
  have hb0 : b = 0 := by omega
  have h2 : (a, b, c) ∈ A343099.reducedPrimFormTriples n := (Finset.mem_filter.mp hF).1
  rw [A343099.reducedPrimFormTriples, Finset.mem_filter] at h2
  obtain ⟨-, hdisc, -, -, -, -, -⟩ := h2
  rw [hb0] at hdisc
  have hn4 : (n : ℤ) = 4 * a * c := by linarith
  have hmod : (n : ℤ) % 8 = 3 := by omega
  have hdvd : (4 : ℤ) ∣ (n : ℤ) := ⟨a * c, by rw [hn4]; ring⟩
  omega

/-- **The strict-interior count is even.** -/
theorem interiorSet_card_even {n : ℕ} (hn : n % 8 = 3) : Even (interiorSet n).card := by
  classical
  show Even ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card
  refine even_card_of_fpf_involution (fun F : ℤ × ℤ × ℤ => 0 < F.2.1)
    ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt) mirror
    ?_ mirror_involutive ?_
  · rintro ⟨a, b, c⟩ hF
    exact mirror_mem_interior hF
  · rintro ⟨a, b, c⟩ hF
    have hne : b ≠ 0 := by
      intro hb0
      have := mirror_ne_self hn hF
      apply this
      simp [mirror, hb0]
    show 0 < (mirror (a, b, c)).2.1 ↔ ¬ (0 < b)
    simp only [mirror]
    omega

/-- The project's own interior set (as in `InteriorRepWitness`) has even cardinality. -/
theorem interior_filter_card_even {n : ℕ} (hn : n % 8 = 3) :
    Even ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card :=
  interiorSet_card_even hn

/-- In particular the strict-interior count is never `1`. -/
theorem interior_filter_card_ne_one {n : ℕ} (hn : n % 8 = 3) :
    ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card ≠ 1 := by
  have h := interior_filter_card_even hn
  intro h1
  rw [h1] at h
  exact absurd h (by norm_num)

end A343099.Audit

#print axioms A343099.Audit.interiorSet_card_even
#print axioms A343099.Audit.interior_filter_card_even
#print axioms A343099.Audit.interior_filter_card_ne_one
