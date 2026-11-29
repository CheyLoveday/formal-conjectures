/-
# A343099: the distinctness half of the Gauss correspondence, proved

For `n ≡ 3 (mod 8)` let `F = (a,b,c)` be a strictly interior reduced primitive
form of discriminant `-n`, and let `u,w ∈ ℤ³` be a pair with
`|u|² = 2a`, `u·w = b`, `|w|² = 2c` whose `ℤ`-span is the *saturated* lattice
`v^⊥ ∩ ℤ³` for `v = u×w` (equivalently, `v` is primitive).

Main result (`witness_of_primitive_cross`): `n` is then a sum of three pairwise
distinct positive odd squares — the conclusion of `BadUpper.InteriorRepWitness`.

The mechanism is the **value-1 criterion** (proved here in both directions,
`hasRepeat_iff_represents_one`): `v = u×w` has two coordinates equal up to sign
**iff** the derived binary form represents `1`.  Indeed every norm-`2` integer
vector is `±eᵢ ± eⱼ`, so a repeated coordinate produces `e` with `|e|² = 2`,
`v·e = 0`; by saturation `e = s u + t w` with `s,t ∈ ℤ`, whence
`1 = a s² + b st + c t² = q_F(s,t)`, contradicting the minimality
`a ≤ q_F(s,t)` of a reduced form (`A343099Red.fst_le_q`) when `a > 1`.

Consequences:

* `crs_distinct`: a representation whose derived reduced form is strictly
  interior has three pairwise distinct absolute coordinates;
* `exists_form_represents_one_of_repeat`: a repeated primitive representation of
  `n` always produces a positive-definite form of discriminant `-n` representing
  `1`, i.e. its class is the class of `(1,1,(n+1)/4)`.

The saturation hypothesis is essential and is *not* automatic: see `FINDINGS.md`
in this directory for verified counterexamples (`n = 219`, `291`, `323` have
interior forms with no Gram pair at all; `n = 171` has pairs, but all cross
products are non-primitive).
-/
import A343099.InteriorReduction
import A343099.Uniqueness
import A343099.ThreeSquares
import A343099.ReductionBridge
import A343099.GaussComplementBasis

set_option maxRecDepth 10000

namespace A343099.Distinct

open A343099

/-! ## §1. Dot product, norm and cross product on `ℤ × ℤ × ℤ` -/

/-- Standard dot product on `ℤ³` (written as iterated pairs). -/
def dot (u w : ℤ × ℤ × ℤ) : ℤ := u.1 * w.1 + u.2.1 * w.2.1 + u.2.2 * w.2.2

/-- Squared norm. -/
def nrm (u : ℤ × ℤ × ℤ) : ℤ := dot u u

/-- Cross product on `ℤ³`. -/
def crs (u w : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (u.2.1 * w.2.2 - u.2.2 * w.2.1, u.2.2 * w.1 - u.1 * w.2.2, u.1 * w.2.1 - u.2.1 * w.1)

/-- Scalar multiplication. -/
def smulZ (s : ℤ) (u : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ := (s * u.1, s * u.2.1, s * u.2.2)

/-- Vector addition. -/
def addZ (u w : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ := (u.1 + w.1, u.2.1 + w.2.1, u.2.2 + w.2.2)

/-- `e` lies in the `ℤ`-span of `u` and `w`. -/
def InSpan (u w e : ℤ × ℤ × ℤ) : Prop := ∃ s t : ℤ, e = addZ (smulZ s u) (smulZ t w)

/-- **Lagrange's identity.**  `|u × w|² = |u|² |w|² - (u·w)²`. -/
theorem crs_nrm (u w : ℤ × ℤ × ℤ) :
    nrm (crs u w) = nrm u * nrm w - dot u w ^ 2 := by
  simp only [nrm, dot, crs]
  ring

theorem dot_comm (u w : ℤ × ℤ × ℤ) : dot u w = dot w u := by
  simp only [dot]; ring

theorem dot_crs_left (u w : ℤ × ℤ × ℤ) : dot u (crs u w) = 0 := by
  simp only [dot, crs]; ring

theorem dot_crs_right (u w : ℤ × ℤ × ℤ) : dot w (crs u w) = 0 := by
  simp only [dot, crs]; ring

/-- The norm of `s u + t w` in terms of the Gram data. -/
theorem dot_span (u w : ℤ × ℤ × ℤ) (s t : ℤ) :
    dot (addZ (smulZ s u) (smulZ t w)) (addZ (smulZ s u) (smulZ t w))
      = s ^ 2 * dot u u + 2 * (s * t) * dot u w + t ^ 2 * dot w w := by
  simp only [dot, addZ, smulZ]
  ring_nf

/-- Every element of the span of `u`, `w` is orthogonal to the cross product. -/
theorem dot_crs_span (u w : ℤ × ℤ × ℤ) {e : ℤ × ℤ × ℤ} (he : InSpan u w e) :
    dot (crs u w) e = 0 := by
  obtain ⟨s, t, rfl⟩ := he
  simp only [dot, crs, addZ, smulZ]; ring

/-! ## §2. The value-1 criterion -/

/-- **Value-1 criterion.**  Let `F = (a,b,c)` be reduced with `a > 1` and let
`u,w ∈ ℤ³` have Gram data `|u|² = 2a`, `u·w = b`, `|w|² = 2c` and span the whole
saturated lattice orthogonal to `v = u×w`.  Then no integer vector of squared
norm `2` is orthogonal to `v`.

Indeed such an `e` is `s u + t w` with `s,t ∈ ℤ`, so
`2 = |e|² = 2 (a s² + b st + c t²)` and `(s,t) ≠ (0,0)`, contradicting the
minimality `a ≤ q_F(s,t)` of a reduced form. -/
theorem no_norm_two_orthogonal {F : ℤ × ℤ × ℤ} (hF : A343099Red.ReducedBoxed F)
    (ha : 1 < F.1) {u w : ℤ × ℤ × ℤ}
    (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1) (hww : dot w w = 2 * F.2.2)
    (hspan : ∀ e : ℤ × ℤ × ℤ, dot (crs u w) e = 0 → InSpan u w e)
    {e : ℤ × ℤ × ℤ} (he : dot e e = 2) : dot (crs u w) e ≠ 0 := by
  intro hzero
  obtain ⟨s, t, hst⟩ := hspan e hzero
  rw [hst] at he
  rw [dot_span, huu, huw, hww] at he
  have hq : A343099Red.q F s t = 1 := by
    simp only [A343099Red.q]
    linarith
  have hne : s ≠ 0 ∨ t ≠ 0 := by
    by_contra h
    push Not at h
    obtain ⟨hs, ht⟩ := h
    rw [hs, ht] at he
    omega
  have hle := A343099Red.fst_le_q F hF (by linarith) hne
  rw [hq] at hle
  linarith

/-- **Repeated coordinates give the value `1`.**  If a norm-`2` integer vector is
orthogonal to `v = u×w`, then `F` represents `1`. -/
theorem q_represents_one_of_repeat {F : ℤ × ℤ × ℤ} {u w : ℤ × ℤ × ℤ}
    (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1) (hww : dot w w = 2 * F.2.2)
    (hspan : ∀ e : ℤ × ℤ × ℤ, dot (crs u w) e = 0 → InSpan u w e)
    {e : ℤ × ℤ × ℤ} (he : dot e e = 2) (horth : dot (crs u w) e = 0) :
    ∃ s t : ℤ, (s ≠ 0 ∨ t ≠ 0) ∧ A343099Red.q F s t = 1 := by
  obtain ⟨s, t, hst⟩ := hspan e horth
  refine ⟨s, t, ?_, ?_⟩
  · by_contra h
    push Not at h
    obtain ⟨hs, ht⟩ := h
    rw [hst, hs, ht] at he
    simp only [addZ, smulZ, dot] at he
    norm_num at he
  · rw [hst, dot_span, huu, huw, hww] at he
    simp only [A343099Red.q]
    linarith

/-! ## §3. Pairwise distinct coordinates -/

/-- **Distinctness.**  Under the hypotheses of the value-1 criterion the cross
product `v = u×w` has no two coordinates equal up to sign. -/
theorem crs_distinct {F : ℤ × ℤ × ℤ} (hF : A343099Red.ReducedBoxed F)
    (ha : 1 < F.1) {u w : ℤ × ℤ × ℤ}
    (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1) (hww : dot w w = 2 * F.2.2)
    (hspan : ∀ e : ℤ × ℤ × ℤ, dot (crs u w) e = 0 → InSpan u w e) :
    (crs u w).1 ≠ (crs u w).2.1 ∧ (crs u w).1 ≠ -(crs u w).2.1 ∧
    (crs u w).1 ≠ (crs u w).2.2 ∧ (crs u w).1 ≠ -(crs u w).2.2 ∧
    (crs u w).2.1 ≠ (crs u w).2.2 ∧ (crs u w).2.1 ≠ -(crs u w).2.2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro hc
    apply no_norm_two_orthogonal hF ha huu huw hww hspan (e := (1, -1, 0)) (by norm_num [dot])
    simp only [dot]; linarith
  · intro hc
    apply no_norm_two_orthogonal hF ha huu huw hww hspan (e := (1, 1, 0)) (by norm_num [dot])
    simp only [dot]; linarith
  · intro hc
    apply no_norm_two_orthogonal hF ha huu huw hww hspan (e := (1, 0, -1)) (by norm_num [dot])
    simp only [dot]; linarith
  · intro hc
    apply no_norm_two_orthogonal hF ha huu huw hww hspan (e := (1, 0, 1)) (by norm_num [dot])
    simp only [dot]; linarith
  · intro hc
    apply no_norm_two_orthogonal hF ha huu huw hww hspan (e := (0, 1, -1)) (by norm_num [dot])
    simp only [dot]; linarith
  · intro hc
    apply no_norm_two_orthogonal hF ha huu huw hww hspan (e := (0, 1, 1)) (by norm_num [dot])
    simp only [dot]; linarith

/-! ## §3b. The exact dictionary: repeated coordinates ⟺ the form represents `1` -/

/-- `v` has two coordinates that agree up to sign. -/
def HasRepeat (v : ℤ × ℤ × ℤ) : Prop :=
  v.1 = v.2.1 ∨ v.1 = -v.2.1 ∨ v.1 = v.2.2 ∨ v.1 = -v.2.2 ∨
    v.2.1 = v.2.2 ∨ v.2.1 = -v.2.2

/-- Any integer vector of squared norm `2` is `±eᵢ ± eⱼ`; hence a norm-`2`
vector orthogonal to `v` forces two coordinates of `v` to agree up to sign. -/
theorem hasRepeat_of_norm_two {v e : ℤ × ℤ × ℤ} (he : dot e e = 2) (hv : dot v e = 0) :
    HasRepeat v := by
  simp only [HasRepeat, dot] at he hv ⊢
  have b1 : -1 ≤ e.1 ∧ e.1 ≤ 1 := by
    constructor <;> by_contra h <;> push Not at h <;> nlinarith [sq_nonneg e.2.1, sq_nonneg e.2.2]
  have b2 : -1 ≤ e.2.1 ∧ e.2.1 ≤ 1 := by
    constructor <;> by_contra h <;> push Not at h <;> nlinarith [sq_nonneg e.1, sq_nonneg e.2.2]
  have b3 : -1 ≤ e.2.2 ∧ e.2.2 ≤ 1 := by
    constructor <;> by_contra h <;> push Not at h <;> nlinarith [sq_nonneg e.1, sq_nonneg e.2.1]
  have c1 : e.1 = -1 ∨ e.1 = 0 ∨ e.1 = 1 := by omega
  have c2 : e.2.1 = -1 ∨ e.2.1 = 0 ∨ e.2.1 = 1 := by omega
  have c3 : e.2.2 = -1 ∨ e.2.2 = 0 ∨ e.2.2 = 1 := by omega
  by_contra hconj
  push Not at hconj
  rcases c1 with h | h | h <;> rcases c2 with h2 | h2 | h2 <;> rcases c3 with h3 | h3 | h3 <;>
    rw [h, h2, h3] at he hv <;> omega

/-- **Exact dictionary.**  For a saturated Gram lift `(u,w)` of the form `F`, the
cross product `u×w` has a repeated absolute coordinate **iff** `F` represents `1`
(and then, `F` being reduced, `F.1 = 1`).  So the boundary/interior dichotomy of
reduced forms is precisely the repeated/distinct dichotomy of representations. -/
theorem hasRepeat_iff_represents_one {F : ℤ × ℤ × ℤ} {u w : ℤ × ℤ × ℤ}
    (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1) (hww : dot w w = 2 * F.2.2)
    (hspan : ∀ e : ℤ × ℤ × ℤ, dot (crs u w) e = 0 → InSpan u w e) :
    HasRepeat (crs u w) ↔ ∃ s t : ℤ, A343099Red.q F s t = 1 := by
  constructor
  · intro h
    have key : ∀ e : ℤ × ℤ × ℤ, dot e e = 2 → dot (crs u w) e = 0 →
        ∃ s t : ℤ, A343099Red.q F s t = 1 := by
      intro e he ho
      obtain ⟨s, t, -, hq⟩ := q_represents_one_of_repeat huu huw hww hspan he ho
      exact ⟨s, t, hq⟩
    rcases h with h | h | h | h | h | h
    · exact key (1, -1, 0) (by norm_num [dot]) (by simp only [dot]; linarith)
    · exact key (1, 1, 0) (by norm_num [dot]) (by simp only [dot]; linarith)
    · exact key (1, 0, -1) (by norm_num [dot]) (by simp only [dot]; linarith)
    · exact key (1, 0, 1) (by norm_num [dot]) (by simp only [dot]; linarith)
    · exact key (0, 1, -1) (by norm_num [dot]) (by simp only [dot]; linarith)
    · exact key (0, 1, 1) (by norm_num [dot]) (by simp only [dot]; linarith)
  · rintro ⟨s, t, hq⟩
    have he : dot (addZ (smulZ s u) (smulZ t w)) (addZ (smulZ s u) (smulZ t w)) = 2 := by
      rw [dot_span, huu, huw, hww]
      simp only [A343099Red.q] at hq
      linarith
    exact hasRepeat_of_norm_two he (dot_crs_span u w ⟨s, t, rfl⟩)

/-! ## §4. Reduced-form membership, and `a > 1` for interior forms -/

/-- Membership in the project's finite reduced-form set gives the boxed
reduction data. -/
theorem reducedBoxed_of_mem {n : ℕ} {F : ℤ × ℤ × ℤ}
    (hF : F ∈ A343099.reducedPrimFormTriples n) : A343099Red.ReducedBoxed F := by
  rw [A343099.reducedPrimFormTriples, Finset.mem_filter] at hF
  obtain ⟨-, -, hBleA, hAleC, hc1, hc2, -⟩ := hF
  exact ⟨⟨hBleA, hAleC⟩, hc1, hc2⟩

/-- The discriminant equation of a member of the finite reduced-form set. -/
theorem disc_of_mem {n : ℕ} {F : ℤ × ℤ × ℤ}
    (hF : F ∈ A343099.reducedPrimFormTriples n) :
    F.2.1 ^ 2 - 4 * F.1 * F.2.2 = -(n : ℤ) := by
  rw [A343099.reducedPrimFormTriples, Finset.mem_filter] at hF
  exact hF.2.1

/-- A strictly interior reduced primitive form has leading coefficient `> 1`
(it is odd and at least `2`). -/
theorem one_lt_fst {n : ℕ} (hn8 : n % 8 = 3) {F : ℤ × ℤ × ℤ}
    (hF : F ∈ A343099.reducedPrimFormTriples n)
    (hInt : A343099.Ambig.StrictInt F) : 1 < F.1 := by
  have hB := A343099.Ambig.basic hn8 hF
  obtain ⟨hble, -⟩ := hInt
  have hb0 : F.2.1 ≠ 0 := by
    intro h
    have h1 : A343099.Ambig.cB F = 0 := by
      have h2 : (A343099.Ambig.cB F : ℤ) = 0 := by rw [hB.Bint, h]; simp
      exact_mod_cast h2
    obtain ⟨k, hk⟩ := hB.Bodd
    omega
  have hge : (1 : ℤ) ≤ |F.2.1| := by
    rcases lt_or_ge F.2.1 0 with h | h
    · rw [abs_of_neg h]; linarith
    · rw [abs_of_nonneg h]; omega
  have hne2 : F.1 ≠ 2 := by
    intro h
    have h1 : A343099.Ambig.cA F = 2 := by
      have h2 : (A343099.Ambig.cA F : ℤ) = 2 := by rw [hB.Aint, h]
      exact_mod_cast h2
    obtain ⟨k, hk⟩ := hB.Aodd
    omega
  omega

/-- The cross product of a pair with the form's Gram data has squared norm `n`. -/
theorem nrm_crs_eq {n : ℕ} {F : ℤ × ℤ × ℤ}
    (hF : F ∈ A343099.reducedPrimFormTriples n) {u w : ℤ × ℤ × ℤ}
    (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1) (hww : dot w w = 2 * F.2.2) :
    (crs u w).1 ^ 2 + (crs u w).2.1 ^ 2 + (crs u w).2.2 ^ 2 = (n : ℤ) := by
  have hdisc := disc_of_mem hF
  have hv : nrm (crs u w) = (n : ℤ) := by
    rw [crs_nrm]
    simp only [nrm]
    rw [huu, huw, hww]
    linarith
  simpa only [nrm, dot, pow_two] using hv

/-! ## §5. Three pairwise distinct odd values are a representation -/

/-- Sorting three pairwise distinct odd natural numbers into increasing order
preserves oddness and the sum of squares. -/
theorem sort_three {p q r : ℕ} (hp : Odd p) (hq : Odd q) (hr : Odd r)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) :
    ∃ x y z : ℕ, x < y ∧ y < z ∧ Odd x ∧ Odd y ∧ Odd z ∧
      x ^ 2 + y ^ 2 + z ^ 2 = p ^ 2 + q ^ 2 + r ^ 2 := by
  rcases lt_trichotomy p q with h | h | h
  · rcases lt_trichotomy q r with h2 | h2 | h2
    · exact ⟨p, q, r, h, h2, hp, hq, hr, rfl⟩
    · exact absurd h2 hqr
    · rcases lt_trichotomy p r with h3 | h3 | h3
      · exact ⟨p, r, q, h3, h2, hp, hr, hq, by ring⟩
      · exact absurd h3 hpr
      · exact ⟨r, p, q, h3, h, hr, hp, hq, by ring⟩
  · exact absurd h hpq
  · rcases lt_trichotomy q r with h2 | h2 | h2
    · rcases lt_trichotomy p r with h3 | h3 | h3
      · exact ⟨q, p, r, h, h3, hq, hp, hr, by ring⟩
      · exact absurd h3 hpr
      · exact ⟨q, r, p, h2, h3, hq, hr, hp, by ring⟩
    · exact absurd h2 hqr
    · exact ⟨r, q, p, h2, h, hr, hq, hp, by ring⟩

/-- Three pairwise distinct odd natural numbers whose squares sum to `n` give a
representation of `n` by three distinct positive odd squares. -/
theorem representable_of_three {n p q r : ℕ} (hp : Odd p) (hq : Odd q) (hr : Odd r)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) (hsum : p ^ 2 + q ^ 2 + r ^ 2 = n) :
    A343099.Representable n := by
  obtain ⟨x, y, z, hxy, hyz, hox, hoy, hoz, hsum2⟩ := sort_three hp hq hr hpq hpr hqr
  obtain ⟨a, ha⟩ := hox
  obtain ⟨b, hb⟩ := hoy
  obtain ⟨c, hc⟩ := hoz
  refine ⟨a, b, c, by omega, by omega, ?_⟩
  rw [← hsum, ← hsum2, ha, hb, hc]

/-! ## §6. Main result -/

/-- **The distinctness half of the Gauss correspondence.**  A strictly interior
reduced primitive form of discriminant `-n` together with a *saturated* Gram lift
`(u,w)` (a `ℤ`-spanning pair of the orthogonal complement of `v = u×w`) produces a
representation of `n` by three pairwise distinct positive odd squares — exactly
the conclusion of `BadUpper.InteriorRepWitness`. -/
theorem witness_of_spanning_pair {n : ℕ} (hn8 : n % 8 = 3) {F : ℤ × ℤ × ℤ}
    (hF : F ∈ A343099.reducedPrimFormTriples n) (hInt : A343099.Ambig.StrictInt F)
    {u w : ℤ × ℤ × ℤ} (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1)
    (hww : dot w w = 2 * F.2.2)
    (hspan : ∀ e : ℤ × ℤ × ℤ, dot (crs u w) e = 0 → InSpan u w e) :
    ∃ x y z : ℕ, 0 < x ∧ x < y ∧ y < z ∧ Odd x ∧ Odd y ∧ Odd z ∧
      x ^ 2 + y ^ 2 + z ^ 2 = n := by
  have hbox : A343099Red.ReducedBoxed F := reducedBoxed_of_mem hF
  have ha : 1 < F.1 := one_lt_fst hn8 hF hInt
  have hdist := crs_distinct hbox ha huu huw hww hspan
  have hsumZ := nrm_crs_eq hF huu huw hww
  have hodd := A343099.odd_natAbs_of_three_mod_eight hn8 hsumZ
  have hsumN := A343099.three_squares_natAbs_eq (crs u w).1 (crs u w).2.1 (crs u w).2.2 hsumZ
  have hpq : (crs u w).1.natAbs ≠ (crs u w).2.1.natAbs := by
    intro h
    rw [Int.natAbs_eq_natAbs_iff] at h
    rcases h with h | h
    · exact hdist.1 h
    · exact hdist.2.1 h
  have hpr : (crs u w).1.natAbs ≠ (crs u w).2.2.natAbs := by
    intro h
    rw [Int.natAbs_eq_natAbs_iff] at h
    rcases h with h | h
    · exact hdist.2.2.1 h
    · exact hdist.2.2.2.1 h
  have hqr : (crs u w).2.1.natAbs ≠ (crs u w).2.2.natAbs := by
    intro h
    rw [Int.natAbs_eq_natAbs_iff] at h
    rcases h with h | h
    · exact hdist.2.2.2.2.1 h
    · exact hdist.2.2.2.2.2 h
  have hrep := representable_of_three hodd.1 hodd.2.1 hodd.2.2 hpq hpr hqr hsumN
  rw [A343099.representable_iff_exists_odd] at hrep
  obtain ⟨x, y, z, hox, hoy, hoz, hxy, hyz, hsum⟩ := hrep
  exact ⟨x, y, z, hox.pos, hxy, hyz, hox, hoy, hoz, hsum.symm⟩

/-! ## §6b. Replacing saturation by primitivity of the cross product -/

/-- Primitivity of `v = u×w` yields the saturation hypothesis, by the project's
index-one theorem `A343099.GaussBasis.span_eq_orthogonal_of_cross`. -/
theorem inSpan_of_primitive {u w : ℤ × ℤ × ℤ}
    (hprim : Int.gcd (crs u w).1 (Int.gcd (crs u w).2.1 (crs u w).2.2) = 1) :
    ∀ e : ℤ × ℤ × ℤ, dot (crs u w) e = 0 → InSpan u w e := by
  intro e he
  have hdot : A343099.GaussBasis.dot e (crs u w) = 0 := by
    simp only [A343099.GaussBasis.dot, dot] at he ⊢
    linarith
  have hcross : A343099.GaussBasis.cross u w = crs u w := rfl
  obtain ⟨α, β, hαβ⟩ :=
    ((A343099.GaussBasis.span_eq_orthogonal_of_cross (crs u w) hprim hcross) e).mp hdot
  exact ⟨α, β, by
    simpa only [addZ, smulZ, A343099.GaussBasis.vadd, A343099.GaussBasis.vsmul] using hαβ⟩

/-- **Main result, hypothesis-light form.**  A strictly interior reduced
primitive form of discriminant `-n` (`n ≡ 3 mod 8`) with a Gram lift whose cross
product is *primitive* produces three pairwise distinct positive odd squares
summing to `n`. -/
theorem witness_of_primitive_cross {n : ℕ} (hn8 : n % 8 = 3) {F : ℤ × ℤ × ℤ}
    (hF : F ∈ A343099.reducedPrimFormTriples n) (hInt : A343099.Ambig.StrictInt F)
    {u w : ℤ × ℤ × ℤ} (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1)
    (hww : dot w w = 2 * F.2.2)
    (hprim : Int.gcd (crs u w).1 (Int.gcd (crs u w).2.1 (crs u w).2.2) = 1) :
    ∃ x y z : ℕ, 0 < x ∧ x < y ∧ y < z ∧ Odd x ∧ Odd y ∧ Odd z ∧
      x ^ 2 + y ^ 2 + z ^ 2 = n :=
  witness_of_spanning_pair hn8 hF hInt huu huw hww (inSpan_of_primitive hprim)

/-- **Exact dictionary, hypothesis-light form**: for a primitive cross product the
derived form represents `1` exactly when the representation has a repeated
absolute coordinate. -/
theorem hasRepeat_iff_represents_one' {F : ℤ × ℤ × ℤ} {u w : ℤ × ℤ × ℤ}
    (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1) (hww : dot w w = 2 * F.2.2)
    (hprim : Int.gcd (crs u w).1 (Int.gcd (crs u w).2.1 (crs u w).2.2) = 1) :
    HasRepeat (crs u w) ↔ ∃ s t : ℤ, A343099Red.q F s t = 1 :=
  hasRepeat_iff_represents_one huu huw hww (inSpan_of_primitive hprim)

/-! ## §6c. The unconditional representation-side statement -/

/-- **Halved form of a repeated representation represents `1`.**  For a primitive
`v = u×w` of norm `n`, a repeated coordinate forces the halved complement form
`(|u|²/2, u·w, |w|²/2)` to represent `1`. -/
theorem halved_represents_one_of_repeat {n : ℕ} (hn8 : n % 8 = 3) {u w : ℤ × ℤ × ℤ}
    (hnrm : nrm (crs u w) = (n : ℤ))
    (hprim : Int.gcd (crs u w).1 (Int.gcd (crs u w).2.1 (crs u w).2.2) = 1)
    (hrep : HasRepeat (crs u w)) :
    ∃ s t : ℤ, A343099Red.q (nrm u / 2, dot u w, nrm w / 2) s t = 1 := by
  have hv' : A343099.GaussBasis.nrm (crs u w) = (n : ℤ) := hnrm
  have hu : A343099.GaussBasis.dot u (crs u w) = 0 := dot_crs_left u w
  have hw : A343099.GaussBasis.dot w (crs u w) = 0 := dot_crs_right u w
  obtain ⟨a, ha⟩ := A343099.GaussBasis.even_nrm_of_orth hn8 hv' hu
  obtain ⟨c, hc⟩ := A343099.GaussBasis.even_nrm_of_orth hn8 hv' hw
  have hua : nrm u = 2 * a := ha
  have hwc : nrm w = 2 * c := hc
  have hadiv : nrm u / 2 = a := by rw [hua]; omega
  have hcdiv : nrm w / 2 = c := by rw [hwc]; omega
  have hua' : dot u u = 2 * a := hua
  have hwc' : dot w w = 2 * c := hwc
  have huu : dot u u = 2 * (nrm u / 2, dot u w, nrm w / 2).1 := by
    show dot u u = 2 * (nrm u / 2)
    rw [hadiv]
    exact hua'
  have hww : dot w w = 2 * (nrm u / 2, dot u w, nrm w / 2).2.2 := by
    show dot w w = 2 * (nrm w / 2)
    rw [hcdiv]
    exact hwc'
  exact (hasRepeat_iff_represents_one' huu (by simp) hww hprim).mp hrep

/-- **Unconditional representation-side statement.**  Every primitive
representation `v` of `n ≡ 3 (mod 8)` with a repeated absolute coordinate
produces a positive-definite integral binary form of discriminant `-n` that
represents `1`; equivalently, its proper class is the class of `(1,1,(n+1)/4)`.
Hence a representation whose derived class is *any other* class has pairwise
distinct coordinates. -/
theorem exists_form_represents_one_of_repeat {n : ℕ} (hn8 : n % 8 = 3) {v : ℤ × ℤ × ℤ}
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1) (hnrm : nrm v = (n : ℤ))
    (hrep : HasRepeat v) :
    ∃ F : ℤ × ℤ × ℤ, 0 < F.1 ∧ A343099Red.disc F = -(n : ℤ) ∧
      ∃ s t : ℤ, A343099Red.q F s t = 1 := by
  have hnrm' : A343099.GaussBasis.nrm v = (n : ℤ) := hnrm
  obtain ⟨u, w, hu, hw, hcross, hu0, hw0, hspan⟩ :=
    A343099.GaussBasis.exists_normalized_complement_basis v hprim
  have hnrmc : nrm (crs u w) = (n : ℤ) := by
    have h1 : A343099.GaussBasis.nrm (A343099.GaussBasis.cross u w) = (n : ℤ) :=
      hcross ▸ hnrm'
    exact h1
  have hrepc : HasRepeat (crs u w) := by
    have h1 : HasRepeat (A343099.GaussBasis.cross u w) := hcross ▸ hrep
    exact h1
  have hprimc : Int.gcd (crs u w).1 (Int.gcd (crs u w).2.1 (crs u w).2.2) = 1 := by
    have h1 := hcross ▸ hprim
    exact h1
  obtain ⟨s, t, hq⟩ := halved_represents_one_of_repeat hn8 hnrmc hprimc hrepc
  have hdisc := A343099.GaussBasis.halved_form_disc hn8 hnrm' hu hw hcross
  have hpos := A343099.GaussBasis.halved_form_pos
    (A343099.GaussBasis.even_nrm_of_orth hn8 hnrm' hu) hu0
  refine ⟨(nrm u / 2, dot u w, nrm w / 2), ?_, ?_, s, t, hq⟩
  · exact hpos
  · exact hdisc

/-- **Repeated coordinates force the boundary.**  If a norm-`2` integer vector is
orthogonal to `v = u×w`, then the reduced form `F` has `F.1 = 1`: repeated
coordinates can only produce boundary classes. -/
theorem fst_eq_one_of_repeat {F : ℤ × ℤ × ℤ} (hF : A343099Red.ReducedBoxed F)
    (hpos : 0 < F.1) {u w : ℤ × ℤ × ℤ}
    (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1) (hww : dot w w = 2 * F.2.2)
    (hspan : ∀ e : ℤ × ℤ × ℤ, dot (crs u w) e = 0 → InSpan u w e)
    {e : ℤ × ℤ × ℤ} (he : dot e e = 2) (horth : dot (crs u w) e = 0) : F.1 = 1 := by
  obtain ⟨s, t, hne, hq⟩ := q_represents_one_of_repeat huu huw hww hspan he horth
  have hle := A343099Red.fst_le_q F hF hpos hne
  rw [hq] at hle
  omega

/-- An odd integer of absolute value at most `1` has absolute value exactly `1`. -/
theorem odd_abs_eq_one {b : ℤ} (hb : |b| ≤ 1) (hodd : Odd b) : |b| = 1 := by
  obtain ⟨k, hk⟩ := hodd
  rw [hk] at hb ⊢
  obtain ⟨hb1, hb2⟩ := abs_le.mp hb
  have hk01 : k = 0 ∨ k = -1 := by omega
  rcases hk01 with h | h
  · rw [h]; norm_num
  · rw [h]; norm_num

/-- **Bridge to the project's boundary predicate.**  If the representation
`v = u×w` has a repeated absolute coordinate, then the reduced form `F` is
*ambiguous* in the sense of `A343099.Ambig.Ambig` (its class is the class of
`(1,1,(n+1)/4)`), hence cannot be strictly interior.  This is the statement the
boundary/interior counting machinery (`hPrim = 2^(ω-1) + i(n)`) consumes. -/
theorem ambig_of_repeat {F : ℤ × ℤ × ℤ} (hF : A343099Red.ReducedBoxed F)
    (hpos : 0 < F.1) (hbodd : Odd F.2.1) {u w : ℤ × ℤ × ℤ}
    (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1) (hww : dot w w = 2 * F.2.2)
    (hspan : ∀ e : ℤ × ℤ × ℤ, dot (crs u w) e = 0 → InSpan u w e)
    {e : ℤ × ℤ × ℤ} (he : dot e e = 2) (horth : dot (crs u w) e = 0) :
    A343099.Ambig.Ambig F := by
  have h1 : F.1 = 1 := fst_eq_one_of_repeat hF hpos huu huw hww hspan he horth
  obtain ⟨hb, -⟩ := hF.1
  have habs : |F.2.1| = 1 := odd_abs_eq_one (by rw [h1] at hb; exact hb) hbodd
  left
  rw [h1, habs]

/-- **The exact shape of a repeated representation's form**: reduced, `a = 1`, and
`b = ±1`. -/
theorem form_shape_of_repeat {F : ℤ × ℤ × ℤ} (hF : A343099Red.ReducedBoxed F)
    (hpos : 0 < F.1) (hbodd : Odd F.2.1) {u w : ℤ × ℤ × ℤ}
    (huu : dot u u = 2 * F.1) (huw : dot u w = F.2.1) (hww : dot w w = 2 * F.2.2)
    (hspan : ∀ e : ℤ × ℤ × ℤ, dot (crs u w) e = 0 → InSpan u w e)
    {e : ℤ × ℤ × ℤ} (he : dot e e = 2) (horth : dot (crs u w) e = 0) :
    F.1 = 1 ∧ (F.2.1 = 1 ∨ F.2.1 = -1) := by
  have h1 : F.1 = 1 := fst_eq_one_of_repeat hF hpos huu huw hww hspan he horth
  obtain ⟨hb, -⟩ := hF.1
  have habs : |F.2.1| = 1 := odd_abs_eq_one (by rw [h1] at hb; exact hb) hbodd
  refine ⟨h1, ?_⟩
  rcases lt_trichotomy F.2.1 0 with h | h | h
  · right
    rw [abs_of_neg h] at habs
    linarith
  · rw [h] at habs
    norm_num at habs
  · left
    rw [abs_of_pos h] at habs
    linarith

/-! ## §7. A verified instance: `n = 59`, the interior form `(3,1,5)` -/

/-- The Gram lift of the interior form `(3,1,5)` of discriminant `-59`:
`u = (1,1,2)`, `w = (0,3,-1)`, `u×w = (-7,1,3)` of norm `59`. -/
theorem instance_59_gram :
    dot (1, 1, 2) (1, 1, 2) = 2 * 3 ∧ dot (1, 1, 2) (0, 3, -1) = 1 ∧
      dot (0, 3, -1) (0, 3, -1) = 2 * 5 ∧ crs (1, 1, 2) (0, 3, -1) = (-7, 1, 3) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [dot, crs]

/-- The pair `(1,1,2)`, `(0,3,-1)` spans the saturated orthogonal complement of
`(-7,1,3)`: every integer vector orthogonal to `(-7,1,3)` is
`e.1·(1,1,2) + (2e.1 - e.2.2)·(0,3,-1)`. -/
theorem instance_59_span :
    ∀ e : ℤ × ℤ × ℤ, dot (crs (1, 1, 2) (0, 3, -1)) e = 0 → InSpan (1, 1, 2) (0, 3, -1) e := by
  intro e he
  refine ⟨e.1, 2 * e.1 - e.2.2, ?_⟩
  simp only [addZ, smulZ, dot, crs] at he ⊢
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> linarith

/-- `(3,1,5)` is a strictly interior reduced primitive form of discriminant `-59`. -/
theorem instance_59_mem :
    ((3, 1, 5) : ℤ × ℤ × ℤ) ∈ A343099.reducedPrimFormTriples 59 ∧
      A343099.Ambig.StrictInt ((3, 1, 5) : ℤ × ℤ × ℤ) := by
  refine ⟨A343099Red.mem_reducedPrimFormTriples_of_reducedBoxed 59 (by norm_num)
    (by norm_num [A343099Red.disc]) ⟨⟨by norm_num, by norm_num⟩, by norm_num, by norm_num⟩
    (by decide), ?_⟩
  simp only [A343099.Ambig.StrictInt]
  norm_num

/-- **Verified instance.**  The `n = 59` interior form `(3,1,5)` really does
produce three distinct positive odd squares summing to `59` by the main theorem. -/
theorem witness_59 :
    ∃ x y z : ℕ, 0 < x ∧ x < y ∧ y < z ∧ Odd x ∧ Odd y ∧ Odd z ∧
      x ^ 2 + y ^ 2 + z ^ 2 = 59 := by
  obtain ⟨hmem, hInt⟩ := instance_59_mem
  obtain ⟨hg1, hg2, hg3, hg4⟩ := instance_59_gram
  have hspan := instance_59_span
  rw [hg4] at hspan
  exact witness_of_spanning_pair (n := 59) (by norm_num) hmem hInt hg1 hg2 hg3 hspan

#print axioms A343099.Distinct.no_norm_two_orthogonal
#print axioms A343099.Distinct.crs_distinct
#print axioms A343099.Distinct.hasRepeat_iff_represents_one
#print axioms A343099.Distinct.witness_of_spanning_pair
#print axioms A343099.Distinct.witness_of_primitive_cross
#print axioms A343099.Distinct.halved_represents_one_of_repeat
#print axioms A343099.Distinct.exists_form_represents_one_of_repeat
#print axioms A343099.Distinct.ambig_of_repeat
#print axioms A343099.Distinct.form_shape_of_repeat
#print axioms A343099.Distinct.witness_59

end A343099.Distinct
