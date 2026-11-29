import A343099.HalvedReduced
import A343099.Uniqueness
import A343099.BasisChange
import A343099.InteriorReduction

/-!
# A343099: the provable half of the Gauss correspondence

Write `hPrim n` for the number of reduced primitive positive definite forms of
discriminant `-n`, and `2^(ω n - 1)` for the number of ambiguous ones
(`|b| = a` or `a = c`).  Then (proved in `A343099/InteriorCount.lean`)

`hPrim n = 2^(ω n - 1) + #{strictly interior forms}`,

so the open goal `InteriorRepWitness` says that a strictly interior form forces
a representation of `n` by three *pairwise distinct* odd squares.  The classical
mechanism is the Gauss correspondence: a primitive representation `v` of `n`
gives the reduced binary form of discriminant `-n` carried by the lattice
`v^⊥ ∩ ℤ³` (halved), and coordinate patterns are supposed to correspond to
reduced shapes.

This file proves the *complete, unconditional* half of that correspondence:

**a primitive representation with two equal coordinates produces an ambiguous
(boundary) reduced form** — indeed exactly the principal form `(1, 1, (n+1)/4)`.

The construction is completely explicit.  For `v = (x, x, y)` (so that
`n = 2x² + y²`) the normalized complementary pair is `u = (1,-1,0)`,
`w = (y,0,-x)`: both are orthogonal to `v` and `u × w = v`, so the halved form
is

`( |u|²/2, u·w, |w|²/2 ) = ( 1, y, (x²+y²)/2 )`,

of discriminant `-n` and with leading coefficient `1`.  Since `a` is the
minimum of every reduced form in the class, every reduced representative has
`a = 1`; its middle coefficient is odd, so `|b| = 1`, the boundary convention
forces `b = 1`, and `disc = -n` then forces the last coefficient `(n+1)/4`.
Hence the class is the principal class and the reduced representative is the
explicit ambiguous form `(1,1,(n+1)/4)`.

Compiled consequences:

* `exists_boundary_of_two_equal` — every primitive two-equal representation of
  `n` produces the principal form `(1,1,(n+1)/4)` as the unique reduced form of
  its proper class in `reducedPrimFormTriples n`;
* `not_strictInt_of_two_equal` — consequently no *strictly interior* reduced
  form is the class of a two-equal representation.

The converse coverage direction — an interior class must be hit by *some*
primitive representation, which then cannot have repeated coordinates by the
theorem below — is the remaining classical content.  It is genuinely missing:
`notes.md` records the counterexample `n = 171` where the halved-complement map
does not hit the interior class `(5,3,9)` at all, even though `n = 1 + 7² + 11²`
is representable by distinct squares.  So the target is *not* proved by any
bijection of this shape; it needs Gauss's inequality `24·hPrim ≤ r3prim`.
-/

namespace A343099.InteriorWitness

open A343099 A343099Red

/-! ## §1 Reading off the reduced data of a member of `reducedPrimFormTriples` -/

/-- Membership in the concrete finite set gives the boxed form and `1 ≤ a`. -/
theorem reducedBoxed_of_mem {n : ℕ} {F : ℤ × ℤ × ℤ}
    (h : F ∈ A343099.reducedPrimFormTriples n) : ReducedBoxed F ∧ 1 ≤ F.1 := by
  rw [A343099.reducedPrimFormTriples, Finset.mem_filter, Finset.mem_product,
    Finset.mem_product, Finset.mem_Icc, Finset.mem_Icc, Finset.mem_Icc] at h
  obtain ⟨⟨⟨ha1, -⟩, ⟨-, -⟩, ⟨-, -⟩⟩, -, hb, hac, hs1, hs2, -⟩ := h
  exact ⟨⟨⟨hb, hac⟩, hs1, hs2⟩, ha1⟩

/-! ## §2 A reduced form of discriminant `-n` that represents `1` is principal -/

/-- **Boundary criterion.**  A reduced form of discriminant `-n` (`n ≡ 3 mod 8`)
whose leading coefficient is the minimum `1` (equivalently: whose class
represents `1`) is the principal form: `a = 1`, `b = 1`, `c = (n+1)/4`. -/
theorem eq_principal_of_min_one {n : ℕ} (hn8 : n % 8 = 3) {G : ℤ × ℤ × ℤ}
    (hbox : ReducedBoxed G) (hdisc : disc G = -(n : ℤ)) (hpos : 0 < G.1)
    (hmin : G.1 ≤ 1) :
    G = (1, 1, ((n : ℤ) + 1) / 4) := by
  have ha1 : G.1 = 1 := by omega
  have hb : G.2.1 ≠ 0 := by
    intro hb0
    have h4 : (4 : ℤ) ∣ disc G := by
      refine ⟨-(G.1 * G.2.2), ?_⟩
      rw [disc, hb0]; ring
    rw [hdisc] at h4
    have h4n : (4 : ℤ) ∣ (n : ℤ) := by
      obtain ⟨k, hk⟩ := h4
      exact ⟨-k, by linarith⟩
    have h2n : 2 ∣ n := by
      have h2z : (2 : ℤ) ∣ (n : ℤ) := dvd_trans (show (2 : ℤ) ∣ 4 by norm_num) h4n
      exact_mod_cast h2z
    obtain ⟨k, hk⟩ := h2n
    omega
  have hbabs : |G.2.1| = 1 := by
    have h1 : |G.2.1| ≤ G.1 := hbox.1.1
    have h2 : 1 ≤ |G.2.1| := by
      have h3 := abs_pos.mpr hb; omega
    omega
  have hb1 : G.2.1 = 1 := by
    have hsign : 0 ≤ G.2.1 := hbox.2.1 (by omega)
    rw [abs_of_nonneg hsign] at hbabs
    exact hbabs
  have hc : G.2.2 = ((n : ℤ) + 1) / 4 := by
    have h4 : (4 : ℤ) ∣ (n : ℤ) + 1 := by omega
    have hkey : ((n : ℤ) + 1) / 4 * 4 = (n : ℤ) + 1 := Int.ediv_mul_cancel h4
    have hd := hdisc
    rw [disc, ha1, hb1] at hd
    omega
  rw [Prod.ext_iff, Prod.ext_iff]
  exact ⟨ha1, hb1, hc⟩

/-! ## §3 The explicit complementary pair of a two-equal representation -/

/-- **The halved complementary form of `(x,x,y)` is `(1, y, (x²+y²)/2)`.**

The pair `u = (1,-1,0)`, `w = (y,0,-x)` is a normalized complementary basis of
`v = (x,x,y)`: both vectors are orthogonal to `v` and `u × w = v`.  Its halved
form has first coefficient `|u|²/2 = 1` and discriminant `-n`. -/
theorem halved_two_equal {n : ℕ} (hn8 : n % 8 = 3) {x y : ℤ}
    (hv : 2 * x ^ 2 + y ^ 2 = (n : ℤ)) :
    GaussBasis.nrm ((1, -1, 0) : ℤ × ℤ × ℤ) / 2 = 1 ∧
      GaussBasis.dot ((1, -1, 0) : ℤ × ℤ × ℤ) (y, 0, -x) = y ∧
      GaussBasis.nrm ((y, 0, -x) : ℤ × ℤ × ℤ) / 2 = (x ^ 2 + y ^ 2) / 2 ∧
      GaussBasis.dot ((1, -1, 0) : ℤ × ℤ × ℤ) (x, x, y) = 0 ∧
      GaussBasis.dot ((y, 0, -x) : ℤ × ℤ × ℤ) (x, x, y) = 0 ∧
      GaussBasis.cross ((1, -1, 0) : ℤ × ℤ × ℤ) ((y, 0, -x) : ℤ × ℤ × ℤ)
        = ((x, x, y) : ℤ × ℤ × ℤ) ∧
      disc (1, y, (x ^ 2 + y ^ 2) / 2) = -(n : ℤ) := by
  have hnv : GaussBasis.nrm ((x, x, y) : ℤ × ℤ × ℤ) = (n : ℤ) := by
    rw [GaussBasis.nrm_eq]; linarith
  have hdu : GaussBasis.dot ((1, -1, 0) : ℤ × ℤ × ℤ) (x, x, y) = 0 := by
    simp [GaussBasis.dot]
  have hdw : GaussBasis.dot ((y, 0, -x) : ℤ × ℤ × ℤ) (x, x, y) = 0 := by
    simp [GaussBasis.dot]; ring
  have hcr : GaussBasis.cross ((1, -1, 0) : ℤ × ℤ × ℤ) ((y, 0, -x) : ℤ × ℤ × ℤ)
      = ((x, x, y) : ℤ × ℤ × ℤ) := by
    simp [GaussBasis.cross]
  have hdisc := GaussBasis.halved_form_disc hn8 hnv hdu hdw hcr
  have hu2 : GaussBasis.nrm ((1, -1, 0) : ℤ × ℤ × ℤ) / 2 = 1 := by
    simp [GaussBasis.nrm, GaussBasis.dot]
  have huw : GaussBasis.dot ((1, -1, 0) : ℤ × ℤ × ℤ) (y, 0, -x) = y := by
    simp [GaussBasis.dot]
  have hw2 : GaussBasis.nrm ((y, 0, -x) : ℤ × ℤ × ℤ) / 2 = (x ^ 2 + y ^ 2) / 2 := by
    have h : GaussBasis.nrm ((y, 0, -x) : ℤ × ℤ × ℤ) = x ^ 2 + y ^ 2 := by
      rw [GaussBasis.nrm_eq]; ring
    rw [h]
  refine ⟨hu2, huw, hw2, hdu, hdw, hcr, ?_⟩
  rw [show disc (1, y, (x ^ 2 + y ^ 2) / 2)
      = GaussBasis.dot ((1, -1, 0) : ℤ × ℤ × ℤ) (y, 0, -x) ^ 2 -
        4 * (GaussBasis.nrm ((1, -1, 0) : ℤ × ℤ × ℤ) / 2) *
          (GaussBasis.nrm ((y, 0, -x) : ℤ × ℤ × ℤ) / 2) from by
    rw [hu2, huw, hw2]; rfl]
  exact hdisc

/-! ## §4 Two-equal representations produce the principal class -/

/-- **Repeated coordinates force the boundary — exactly the principal form.**

Let `n ≡ 3 (mod 8)`, `n > 3`, and `n = 2x² + y²` with `gcd(x,y) = 1`.  Then the
primitive representation `v = (x,x,y)` of `n` produces the ambiguous form
`(1,1,(n+1)/4)` as the reduced representative of the proper class of the halved
form `(1, y, (x²+y²)/2)`, and that representative is unique in
`reducedPrimFormTriples n`. -/
theorem exists_boundary_of_two_equal {n : ℕ} (hn : 3 < n) (hn8 : n % 8 = 3)
    {x y : ℤ} (hprim : Int.gcd x (Int.gcd x y) = 1) (hv : 2 * x ^ 2 + y ^ 2 = (n : ℤ)) :
    (1, 1, ((n : ℤ) + 1) / 4) ∈
        (A343099.reducedPrimFormTriples n).filter A343099.Ambig.Ambig ∧
      ∀ R' ∈ A343099.reducedPrimFormTriples n,
        (∃ M : Mat, M.det = 1 ∧ R' = act M (1, y, (x ^ 2 + y ^ 2) / 2)) →
          R' = (1, 1, ((n : ℤ) + 1) / 4) := by
  obtain ⟨hu2, huw, hw2, hdu, hdw, hcr, hdiscF⟩ := halved_two_equal hn8 hv
  have hnv : GaussBasis.nrm ((x, x, y) : ℤ × ℤ × ℤ) = (n : ℤ) := by
    rw [GaussBasis.nrm_eq]; linarith
  obtain ⟨R₀, ⟨hR₀mem, M₀, hM₀det, hR₀⟩, huniq⟩ :=
    A343099.BasisChange.existsUnique_reduced_of_normalized_pair hn hn8 hprim hnv
      hdu hdw hcr
  have hF : ((GaussBasis.nrm ((1, -1, 0) : ℤ × ℤ × ℤ) / 2,
      GaussBasis.dot ((1, -1, 0) : ℤ × ℤ × ℤ) (y, 0, -x),
      GaussBasis.nrm ((y, 0, -x) : ℤ × ℤ × ℤ) / 2) : ℤ × ℤ × ℤ)
      = (1, y, (x ^ 2 + y ^ 2) / 2) := by rw [hu2, huw, hw2]
  obtain ⟨hR₀box, hR₀pos⟩ := reducedBoxed_of_mem hR₀mem
  have hne : M₀.s ≠ 0 ∨ -M₀.r ≠ 0 := by
    by_contra hc
    push Not at hc
    obtain ⟨hs, hr⟩ := hc
    have hr' : M₀.r = 0 := by linarith
    have hzero : M₀.det = 0 := by
      simp only [Mat.det, hs, hr']; ring
    omega
  have hqR₀ : q R₀ M₀.s (-M₀.r) = 1 := by
    rw [hR₀, hF]
    rw [q_act]
    have h2 : M₀.p * M₀.s + M₀.q * (-M₀.r) = 1 := by
      have h : M₀.p * M₀.s + M₀.q * (-M₀.r) = M₀.det := by
        simp only [Mat.det]; ring
      rw [h, hM₀det]
    have h3 : M₀.r * M₀.s + M₀.s * (-M₀.r) = 0 := by ring
    rw [h2, h3]
    simp [q]
  have hmin : R₀.1 ≤ 1 := by
    have := fst_le_q R₀ hR₀box (by omega : 0 < R₀.1) hne
    rwa [hqR₀] at this
  have hR₀eq : R₀ = (1, 1, ((n : ℤ) + 1) / 4) := by
    have hdiscR₀ : disc R₀ = -(n : ℤ) := by
      rw [hR₀, hF]
      exact (disc_act_of_det M₀ ((1, y, (x ^ 2 + y ^ 2) / 2) : ℤ × ℤ × ℤ)
        (Or.inl hM₀det)).trans hdiscF
    exact eq_principal_of_min_one hn8 hR₀box hdiscR₀ (by omega) hmin
  refine ⟨?_, ?_⟩
  · refine Finset.mem_filter.mpr ⟨?_, Or.inl (by norm_num)⟩
    rw [← hR₀eq]; exact hR₀mem
  · intro R' hR'mem hR'
    obtain ⟨M', hM'det, hR'eq⟩ := hR'
    have h1 : R' = R₀ := huniq R' ⟨hR'mem, M', hM'det, by rw [hR'eq, hF]⟩
    rw [h1, hR₀eq]

/-- **No strictly interior form is the class of a two-equal representation.**

This is the rigorous half of the Gauss correspondence: repeated coordinates can
only produce the principal (ambiguous) class.  The converse coverage statement
(an interior class must be produced by some *distinct* representation) is the
remaining open content of `InteriorRepWitness`. -/
theorem not_strictInt_of_two_equal {n : ℕ} (hn : 3 < n) (hn8 : n % 8 = 3)
    {x y : ℤ} (hprim : Int.gcd x (Int.gcd x y) = 1) (hv : 2 * x ^ 2 + y ^ 2 = (n : ℤ))
    {R : ℤ × ℤ × ℤ} (hRmem : R ∈ A343099.reducedPrimFormTriples n)
    (hR : ∃ M : Mat, M.det = 1 ∧ R = act M (1, y, (x ^ 2 + y ^ 2) / 2)) :
    ¬ A343099.Ambig.StrictInt R := by
  obtain ⟨-, huniq⟩ := exists_boundary_of_two_equal hn hn8 hprim hv
  have hR₀ : R = (1, 1, ((n : ℤ) + 1) / 4) := huniq R hRmem hR
  intro hs
  rw [hR₀] at hs
  simp only [A343099.Ambig.StrictInt] at hs
  norm_num at hs

end A343099.InteriorWitness

#print axioms A343099.InteriorWitness.reducedBoxed_of_mem
#print axioms A343099.InteriorWitness.eq_principal_of_min_one
#print axioms A343099.InteriorWitness.halved_two_equal
#print axioms A343099.InteriorWitness.exists_boundary_of_two_equal
#print axioms A343099.InteriorWitness.not_strictInt_of_two_equal
