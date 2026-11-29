/-
# A343099: primitivity of the halved Gauss complementary form

For `n % 8 = 3`, a primitive `v` with `|v|² = n`, and any `u, w` with
`u·v = w·v = 0`, `u × w = v` (the index-one / normalized complement basis
condition), the halved form `(|u|²/2, u·w, |w|²/2)` has content one.

Mechanism: a common divisor `c` of the three coefficients divides
`(u·w)² - 4·(|u|²/2)·(|w|²/2) = -n`, so `c` is odd.  An odd prime `p ∣ c`
reduces the three vectors to `(ZMod p)³`, where they span a totally isotropic
plane with nonzero cross product, contradicting
`A343099.Field3.no_isotropic_plane`.
-/
import A343099.GaussComplementBasis
import A343099.Field3
import A343099.Content

namespace A343099.HalvedContent

open A343099

/-! ## 1. Reducing integer triples modulo a prime `p` -/

/-- Coordinatewise reduction of an integer triple modulo `p`. -/
def red (p : ℕ) (u : ℤ × ℤ × ℤ) : ZMod p × ZMod p × ZMod p :=
  ((u.1 : ZMod p), (u.2.1 : ZMod p), (u.2.2 : ZMod p))

section
variable (p : ℕ) [Fact p.Prime]

/-- The reduced squared norm is the reduction of the integer squared norm. -/
lemma sq_red (u : ℤ × ℤ × ℤ) :
    Field3.sq (red p u) = ((GaussBasis.nrm u : ℤ) : ZMod p) := by
  simp only [Field3.sq, Field3.dt, red, GaussBasis.nrm, GaussBasis.dot]
  push_cast
  ring

/-- The reduced dot product is the reduction of the integer dot product. -/
lemma dt_red (u w : ℤ × ℤ × ℤ) :
    Field3.dt (red p u) (red p w) = ((GaussBasis.dot u w : ℤ) : ZMod p) := by
  simp only [Field3.dt, red, GaussBasis.dot]
  push_cast
  ring

/-- The reduced cross product is the reduction of the integer cross product. -/
lemma cr_red (u w : ℤ × ℤ × ℤ) :
    Field3.cr (red p u) (red p w) = red p (GaussBasis.cross u w) := by
  simp only [Field3.cr, GaussBasis.cross, red]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> push_cast <;> ring

end

/-! ## 2. A common divisor of the halved coefficients: square dividing `n` -/

/-- **A common divisor of the halved coefficients has square dividing `n`.**
With `A = |u|²/2`, `B = u·w`, `C = |w|²/2` and `B² - 4AC = -n`, a common
divisor `d` of `A, B, C` divides `B²` and `4AC` with multiplicity two, hence
`d² ∣ B² - 4AC = -n`. -/
theorem sq_dvd_n_of_common_dvd {n : ℕ} (hn8 : n % 8 = 3) {v u w : ℤ × ℤ × ℤ}
    (hv : GaussBasis.nrm v = (n : ℤ)) (hu : GaussBasis.dot u v = 0)
    (hw : GaussBasis.dot w v = 0) (hcross : GaussBasis.cross u w = v) {d : ℤ}
    (hdA : d ∣ GaussBasis.nrm u / 2) (hdB : d ∣ GaussBasis.dot u w)
    (hdC : d ∣ GaussBasis.nrm w / 2) : d ^ 2 ∣ (n : ℤ) := by
  have hdisc : GaussBasis.dot u w ^ 2 - 4 * (GaussBasis.nrm u / 2) * (GaussBasis.nrm w / 2)
      = -(n : ℤ) := GaussBasis.halved_form_disc hn8 hv hu hw hcross
  have h1 : d ^ 2 ∣ GaussBasis.dot u w ^ 2 := by
    obtain ⟨k, hk⟩ := hdB
    exact ⟨k ^ 2, by rw [hk]; ring⟩
  have h2 : d ^ 2 ∣ 4 * (GaussBasis.nrm u / 2) * (GaussBasis.nrm w / 2) := by
    obtain ⟨k, hk⟩ := hdA
    obtain ⟨l, hl⟩ := hdC
    exact ⟨4 * k * l, by rw [hk, hl]; ring⟩
  have h3 : d ^ 2 ∣ GaussBasis.dot u w ^ 2
      - 4 * (GaussBasis.nrm u / 2) * (GaussBasis.nrm w / 2) := dvd_sub h1 h2
  rw [hdisc] at h3
  exact dvd_neg.mp h3

/-! ## 3. The content is one -/

/-- **Primitivity of the halved complementary form.**  Let `n > 3` with
`n % 8 = 3`, let `v` be primitive with `|v|² = n`, and let `u, w` satisfy
`u·v = w·v = 0`, `u × w = v`.  Then the halved form
`(|u|²/2, u·w, |w|²/2)` has content one. -/
theorem halved_content_eq_one {n : ℕ} (hn : 3 < n) (hn8 : n % 8 = 3)
    {v u w : ℤ × ℤ × ℤ}
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : GaussBasis.nrm v = (n : ℤ))
    (hu : GaussBasis.dot u v = 0) (hw : GaussBasis.dot w v = 0)
    (hcross : GaussBasis.cross u w = v) :
    Int.gcd (GaussBasis.nrm u / 2) (Int.gcd (GaussBasis.dot u w) (GaussBasis.nrm w / 2)) = 1 := by
  -- integrality of the halved coefficients
  have h2u : 2 ∣ GaussBasis.nrm u := GaussBasis.even_nrm_of_orth hn8 hv hu
  have h2w : 2 ∣ GaussBasis.nrm w := GaussBasis.even_nrm_of_orth hn8 hv hw
  -- name the three coefficients and the content
  set A : ℤ := GaussBasis.nrm u / 2 with hA
  set B : ℤ := GaussBasis.dot u w with hB
  set C : ℤ := GaussBasis.nrm w / 2 with hC
  set c : ℕ := Int.gcd A ((Int.gcd B C : ℕ) : ℤ) with hc
  -- `|u|² = 2A`, `|w|² = 2C`
  have hnu : GaussBasis.nrm u = 2 * A := by
    obtain ⟨a, ha⟩ := h2u
    have hAa : A = a := by rw [hA, ha]; omega
    rw [ha, hAa]
  have hnw : GaussBasis.nrm w = 2 * C := by
    obtain ⟨a, ha⟩ := h2w
    have hCa : C = a := by rw [hC, ha]; omega
    rw [ha, hCa]
  -- the content divides each coefficient
  have hcA : (c : ℤ) ∣ A := by rw [hc]; exact Int.gcd_dvd_left A _
  have hcB : (c : ℤ) ∣ B := by
    rw [hc]
    exact (Int.gcd_dvd_right A _).trans (Int.gcd_dvd_left B C)
  have hcC : (c : ℤ) ∣ C := by
    rw [hc]
    exact (Int.gcd_dvd_right A _).trans (Int.gcd_dvd_right B C)
  -- a common divisor of the coefficients has square dividing `n`
  have hcsq : (c : ℤ) ^ 2 ∣ (n : ℤ) :=
    sq_dvd_n_of_common_dvd hn8 hv hu hw hcross hcA hcB hcC
  -- `n ≠ 0`, so `c ≠ 0`
  have hn0 : (n : ℤ) ≠ 0 := by
    have h3 : (3 : ℤ) < (n : ℤ) := by exact_mod_cast hn
    omega
  have hc0 : c ≠ 0 := by
    rintro h0
    have hzero : (n : ℤ) = 0 := by
      obtain ⟨k, hk⟩ := hcsq
      rw [h0] at hk
      simpa using hk
    exact hn0 hzero
  -- `n` is odd, hence `c` is odd
  have hcodd : ¬ 2 ∣ c := by
    intro h2c
    have h4 : (4 : ℤ) ∣ (n : ℤ) := by
      obtain ⟨k, hk⟩ := hcsq
      obtain ⟨j, hj⟩ := h2c
      rw [hj] at hk
      push_cast at hk
      exact ⟨k * (j : ℤ) ^ 2, by rw [hk]; ring⟩
    obtain ⟨k, hk⟩ := Int.natCast_dvd_natCast.mp h4
    omega
  -- a prime divisor of the content is odd; reduce modulo it
  by_contra hne1
  obtain ⟨p, hpprime, hpc⟩ := Nat.exists_prime_and_dvd hne1
  have hpne2 : p ≠ 2 := by
    rintro rfl
    exact hcodd hpc
  have hfact : Fact p.Prime := ⟨hpprime⟩
  have h2ne : (2 : ZMod p) ≠ 0 := by
    intro h0
    have h0' : ((2 : ℤ) : ZMod p) = 0 := by push_cast; exact h0
    have hp2 : p ∣ 2 := Int.natCast_dvd_natCast.mp ((ZMod.intCast_zmod_eq_zero_iff_dvd 2 p).mp h0')
    rcases (Nat.dvd_prime Nat.prime_two).mp hp2 with h | h
    · exact hpprime.ne_one h
    · exact hpne2 h
  have hpZ : (p : ℤ) ∣ (c : ℤ) := Int.natCast_dvd_natCast.mpr hpc
  have hpA : (p : ℤ) ∣ A := hpZ.trans hcA
  have hpB : (p : ℤ) ∣ B := hpZ.trans hcB
  have hpC : (p : ℤ) ∣ C := hpZ.trans hcC
  have hAz : ((A : ℤ) : ZMod p) = 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd A p).mpr hpA
  have hBz : ((B : ℤ) : ZMod p) = 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd B p).mpr hpB
  have hCz : ((C : ℤ) : ZMod p) = 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd C p).mpr hpC
  -- the reduced vectors are isotropic and orthogonal
  have hsq_u : Field3.sq (red p u) = 0 := by
    rw [sq_red p u, hnu]
    push_cast
    rw [hAz, mul_zero]
  have hsq_w : Field3.sq (red p w) = 0 := by
    rw [sq_red p w, hnw]
    push_cast
    rw [hCz, mul_zero]
  have hdt : Field3.dt (red p u) (red p w) = 0 := by
    rw [dt_red p u w, ← hB]
    exact hBz
  -- their cross product is the nonzero reduction of `v`
  have hcr : Field3.cr (red p u) (red p w) = red p v := by
    rw [cr_red p u w, hcross]
  have hvne : red p v ≠ 0 := by
    rintro h0
    have h1 : ((v.1 : ℤ) : ZMod p) = 0 := by
      simpa [red] using congrArg (fun t : ZMod p × ZMod p × ZMod p => t.1) h0
    have h2 : ((v.2.1 : ℤ) : ZMod p) = 0 := by
      simpa [red] using congrArg (fun t : ZMod p × ZMod p × ZMod p => t.2.1) h0
    have h3 : ((v.2.2 : ℤ) : ZMod p) = 0 := by
      simpa [red] using congrArg (fun t : ZMod p × ZMod p × ZMod p => t.2.2) h0
    have hd1 : (p : ℤ) ∣ v.1 := (ZMod.intCast_zmod_eq_zero_iff_dvd v.1 p).mp h1
    have hd2 : (p : ℤ) ∣ v.2.1 := (ZMod.intCast_zmod_eq_zero_iff_dvd v.2.1 p).mp h2
    have hd3 : (p : ℤ) ∣ v.2.2 := (ZMod.intCast_zmod_eq_zero_iff_dvd v.2.2 p).mp h3
    have hpgcd : (p : ℤ) ∣ ((Int.gcd v.1 ((Int.gcd v.2.1 v.2.2 : ℕ) : ℤ) : ℕ) : ℤ) := by
      rw [Int.dvd_coe_gcd_iff]
      exact ⟨hd1, Int.dvd_coe_gcd_iff.mpr ⟨hd2, hd3⟩⟩
    rw [hprim] at hpgcd
    exact hpprime.not_dvd_one (Int.natCast_dvd_natCast.mp (by simpa using hpgcd))
  exact Field3.no_isotropic_plane h2ne hsq_u hdt hsq_w hvne hcr

/-! ## 4. The content in the sense of `A343099Red.content`

`A343099/Content.lean` proves that `A343099Red.content` is invariant under every
integral change of variable of determinant `±1`; that is the content relevant to
membership in a reduced class.  The two corollaries below restate
`halved_content_eq_one` in that language, and in the `natAbs`-gcd form used by
`Bqf.Primitive`. -/

/-- **Primitivity of the halved form, in the `A343099Red.content` sense.** -/
theorem halved_form_content_eq_one {n : ℕ} (hn : 3 < n) (hn8 : n % 8 = 3)
    {v u w : ℤ × ℤ × ℤ}
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : GaussBasis.nrm v = (n : ℤ))
    (hu : GaussBasis.dot u v = 0) (hw : GaussBasis.dot w v = 0)
    (hcross : GaussBasis.cross u w = v) :
    A343099Red.content (GaussBasis.nrm u / 2, GaussBasis.dot u w, GaussBasis.nrm w / 2) = 1 :=
  halved_content_eq_one hn hn8 hprim hv hu hw hcross

/-- **Primitivity of the halved form in `natAbs`-gcd (`Bqf.Primitive`) form.** -/
theorem halved_form_primitive {n : ℕ} (hn : 3 < n) (hn8 : n % 8 = 3)
    {v u w : ℤ × ℤ × ℤ}
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : GaussBasis.nrm v = (n : ℤ))
    (hu : GaussBasis.dot u v = 0) (hw : GaussBasis.dot w v = 0)
    (hcross : GaussBasis.cross u w = v) :
    (GaussBasis.nrm u / 2).natAbs.gcd
      ((GaussBasis.dot u w).natAbs.gcd (GaussBasis.nrm w / 2).natAbs) = 1 := by
  have h1 : A343099Red.content
      (GaussBasis.nrm u / 2, GaussBasis.dot u w, GaussBasis.nrm w / 2) = 1 :=
    halved_content_eq_one hn hn8 hprim hv hu hw hcross
  have h2 := A343099Red.content_eq_natAbs_gcd
    (GaussBasis.nrm u / 2, GaussBasis.dot u w, GaussBasis.nrm w / 2)
  rw [h1] at h2
  simpa using h2.symm

/-! ## 5. Consequence: a primitive normalized complement basis exists

This is the form in which the result is used downstream: for a primitive `v` of
squared norm `n > 3` with `n % 8 = 3`, the halved form of a normalized
complement basis can be taken integral, **primitive**, positive definite and of
discriminant `-n`. -/

/-- **Existence of a normalized complement basis with primitive halved form.** -/
theorem exists_normalized_basis_halved_content_one {n : ℕ} (hn : 3 < n) (hn8 : n % 8 = 3)
    {v : ℤ × ℤ × ℤ} (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : GaussBasis.nrm v = (n : ℤ)) :
    ∃ u w : ℤ × ℤ × ℤ, GaussBasis.dot u v = 0 ∧ GaussBasis.dot w v = 0 ∧
      GaussBasis.cross u w = v ∧
      Int.gcd (GaussBasis.nrm u / 2)
        (Int.gcd (GaussBasis.dot u w) (GaussBasis.nrm w / 2)) = 1 ∧
      GaussBasis.dot u w ^ 2 - 4 * (GaussBasis.nrm u / 2) * (GaussBasis.nrm w / 2) = -(n : ℤ) ∧
      0 < GaussBasis.nrm u / 2 ∧ 0 < GaussBasis.nrm w / 2 := by
  obtain ⟨u, w, hu, hw, hcross, -, hdisc, hposu, hposw, -⟩ :=
    GaussBasis.exists_normalized_basis_halved_form hn8 hprim hv
  exact ⟨u, w, hu, hw, hcross, halved_content_eq_one hn hn8 hprim hv hu hw hcross,
    hdisc, hposu, hposw⟩

/-! ## 6. Non-vacuity: the pair for `v = (1,1,3)`, `n = 11`

`u = (1,-1,0)`, `w = (3,0,-1)` satisfy `u·v = w·v = 0` and `u × w = v`
(`A343099.GaussBasis.example_11_normalized`), so the hypotheses of
`halved_content_eq_one` are met at `n = 11`. -/

example : Int.gcd (GaussBasis.nrm ((1, -1, 0) : ℤ × ℤ × ℤ) / 2)
    (Int.gcd (GaussBasis.dot (1, -1, 0) (3, 0, -1)) (GaussBasis.nrm (3, 0, -1) / 2)) = 1 :=
  halved_content_eq_one (n := 11) (v := (1, 1, 3)) (by norm_num) (by norm_num)
    (by decide) (by decide) (by decide) (by decide) (by decide)

end A343099.HalvedContent

#print axioms A343099.HalvedContent.halved_content_eq_one
#print axioms A343099.HalvedContent.sq_dvd_n_of_common_dvd
#print axioms A343099.HalvedContent.exists_normalized_basis_halved_content_one
#print axioms A343099.HalvedContent.halved_form_content_eq_one
#print axioms A343099.HalvedContent.halved_form_primitive
