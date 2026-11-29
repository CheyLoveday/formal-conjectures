import A343099.ThreeSquares
import A343099.Orbit
import A343099.StructuralComparison

/-!
# Direction C: the `-n` vs `-4n` step in Gauss's three-square correspondence

For `n ≡ 3 (mod 8)` every primitive representation of `n` by three squares has
odd coordinates (`A343099.odd_natAbs_of_three_mod_eight`).  The lattice that
Gauss's correspondence attaches to a primitive vector `v` with `q v = n` is the
orthogonal complement `v^⊥ ∩ ℤ³`.  Doubling the Gaussian form on `v^⊥` (that is,
using the form `Q = (1/2)·q|_{v^⊥}`) is exactly what moves the discriminant from
`-4n` to `-n`.  This file proves the two arithmetic facts behind that:

* (`even_nrm_of_orth`) for `n ≡ 3 (mod 8)` and `v` primitive of norm `n`, every
  integral vector orthogonal to `v` has **even** norm, so `q|` is a doubled form;
* (`halved_form_disc`) if moreover `u × w = v` — the normalisation satisfied by a
  basis of `v^⊥ ∩ ℤ³`, since that lattice has determinant `n` and `u × w` is an
  integral multiple of the primitive vector `v` — then the halved form
  `(|u|²/2, u·w, |w|²/2)` has discriminant exactly `-n`, not `-4n`.

The determinant/index computation `[ℤ³ : (v^⊥ ∩ ℤ³) + ℤv] = n` (equivalently
`det Gram(u,w) = n`) is *not* formalised here: it is the one lattice-theoretic
step that is still missing from this file, and with it `u × w = ±v` follows from
`lagrange`.

The classical identity itself is recorded as `GaussThreeSquareIdentity`; it is
*not* proved here and is not an axiom: it is a `def ... : Prop`.
-/

namespace A343099

/-! ## Bilinear algebra on `ℤ³` -/

/-- Dot product of integer triples. -/
def dot (u v : ℤ × ℤ × ℤ) : ℤ := u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2

/-- Squared norm `x² + y² + z²`. -/
def nrm (u : ℤ × ℤ × ℤ) : ℤ := dot u u

/-- Cross product of integer triples. -/
def cross (u v : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (u.2.1 * v.2.2 - u.2.2 * v.2.1,
   (u.2.2 * v.1 - u.1 * v.2.2,
    (u.1 * v.2.1 - u.2.1 * v.1)))

lemma nrm_eq (u : ℤ × ℤ × ℤ) : nrm u = u.1 ^ 2 + u.2.1 ^ 2 + u.2.2 ^ 2 := by
  simp [nrm, dot]; ring

/-- Lagrange's identity `|u|²|w|² - (u·w)² = |u × w|²`. -/
theorem lagrange (u w : ℤ × ℤ × ℤ) :
    nrm u * nrm w - (dot u w) ^ 2 = nrm (cross u w) := by
  simp only [nrm, dot, cross]; ring

/-- The cross product is orthogonal to its first factor. -/
theorem dot_cross_left (u w : ℤ × ℤ × ℤ) : dot (cross u w) u = 0 := by
  simp only [dot, cross]; ring

/-- The cross product is orthogonal to its second factor. -/
theorem dot_cross_right (u w : ℤ × ℤ × ℤ) : dot (cross u w) w = 0 := by
  simp only [dot, cross]; ring

/-! ## Parity: the complement lattice of a representation of `n ≡ 3 (mod 8)` is even -/

/-- `x² - x` is even, for every integer `x`. -/
lemma two_dvd_sq_sub_self (x : ℤ) : 2 ∣ x ^ 2 - x := by
  rcases Int.even_or_odd x with ⟨t, ht⟩ | ⟨t, ht⟩
  · exact ⟨2 * t ^ 2 - t, by rw [ht]; ring⟩
  · exact ⟨2 * t ^ 2 + t, by rw [ht]; ring⟩

/-- **The parity mechanism behind `-n` versus `-4n`.**
If `n ≡ 3 (mod 8)`, `v` has `q v = n` (so all coordinates of `v` are odd), and
`u ⊥ v`, then `|u|²` is even.  Hence the Gaussian form restricted to
`v^⊥ ∩ ℤ³` is a *doubled* form, and `(1/2) q|_{v^⊥}` is again integral. -/
theorem even_nrm_of_orth {n : ℕ} (hn8 : n % 8 = 3) {v u : ℤ × ℤ × ℤ}
    (hv : nrm v = (n : ℤ)) (hu : dot u v = 0) : 2 ∣ nrm u := by
  have hsum : v.1 ^ 2 + v.2.1 ^ 2 + v.2.2 ^ 2 = (n : ℤ) := by
    rw [nrm_eq] at hv; exact hv
  obtain ⟨h1, h2, h3⟩ := odd_natAbs_of_three_mod_eight hn8 hsum
  obtain ⟨k1, hk1⟩ := Int.natAbs_odd.mp h1
  obtain ⟨k2, hk2⟩ := Int.natAbs_odd.mp h2
  obtain ⟨k3, hk3⟩ := Int.natAbs_odd.mp h3
  have hu' : u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2 = 0 := by
    simpa [dot] using hu
  rw [hk1, hk2, hk3] at hu'
  have hsum3 : u.1 + u.2.1 + u.2.2 =
      -2 * (u.1 * k1 + u.2.1 * k2 + u.2.2 * k3) := by
    linear_combination hu'
  have key : nrm u = (u.1 + u.2.1 + u.2.2) +
      ((u.1 ^ 2 - u.1) + (u.2.1 ^ 2 - u.2.1) + (u.2.2 ^ 2 - u.2.2)) := by
    simp only [nrm, dot]; ring
  obtain ⟨s1, hs1⟩ := two_dvd_sq_sub_self u.1
  obtain ⟨s2, hs2⟩ := two_dvd_sq_sub_self u.2.1
  obtain ⟨s3, hs3⟩ := two_dvd_sq_sub_self u.2.2
  refine ⟨-(u.1 * k1 + u.2.1 * k2 + u.2.2 * k3) + (s1 + s2 + s3), ?_⟩
  rw [key, hsum3, hs1, hs2, hs3]; ring

/-! ## The halved form has discriminant `-n` -/

/-- **Gauss's halving step.**  Let `n ≡ 3 (mod 8)`, let `v` be a primitive vector
of norm `n` (witnessed by `u × w = v`, the normalised complement basis), and let
`u, w ⊥ v`.  Then the binary form with coefficients `(|u|²/2, u·w, |w|²/2)` has
integer coefficients and discriminant `-n`. -/
theorem halved_form_disc {n : ℕ} (hn8 : n % 8 = 3) {v u w : ℤ × ℤ × ℤ}
    (hv : nrm v = (n : ℤ)) (hu : dot u v = 0) (hw : dot w v = 0)
    (hcross : cross u w = v) :
    (dot u w) ^ 2 - 4 * (nrm u / 2) * (nrm w / 2) = -(n : ℤ) := by
  obtain ⟨a, ha⟩ := even_nrm_of_orth hn8 hv hu
  obtain ⟨c, hc⟩ := even_nrm_of_orth hn8 hv hw
  have hua : nrm u = 2 * a := ha
  have hwc : nrm w = 2 * c := hc
  have hadiv : nrm u / 2 = a := by rw [hua]; omega
  have hcdiv : nrm w / 2 = c := by rw [hwc]; omega
  have lag := lagrange u w
  rw [hcross, hv] at lag
  rw [hua, hwc] at lag
  rw [hadiv, hcdiv]
  nlinarith [lag]

/-- The halved leading coefficient is strictly positive as soon as `u ≠ 0`
(and integrality `2 ∣ |u|²` holds): this is the positive-definiteness of the
halved form. -/
theorem halved_form_pos {u : ℤ × ℤ × ℤ} (h2 : 2 ∣ nrm u) (hu0 : u ≠ 0) :
    0 < nrm u / 2 := by
  obtain ⟨a, ha⟩ := h2
  have hdiv : nrm u / 2 = a := by rw [ha]; omega
  have hpos : 0 < nrm u := by
    rw [nrm_eq]
    rcases u with ⟨x, y, z⟩
    have hne : ¬ (x = 0 ∧ y = 0 ∧ z = 0) := by
      rintro ⟨rfl, rfl, rfl⟩
      exact hu0 rfl
    by_cases hx : x = 0
    · by_cases hy : y = 0
      · have hz : z ≠ 0 := by
          intro hz
          exact hne ⟨hx, hy, hz⟩
        nlinarith [sq_nonneg x, sq_nonneg y, sq_pos_of_ne_zero hz]
      · nlinarith [sq_nonneg x, sq_nonneg z, sq_pos_of_ne_zero hy]
    · nlinarith [sq_nonneg y, sq_nonneg z, sq_pos_of_ne_zero hx]
  omega

/-! ## The classical identity, as a contentful proposition (not an axiom) -/

/-- **Gauss's three-square / class-number identity, in the project's own concrete
counts.**  For `n ≡ 3 (mod 8)`, `n > 3`:

  `r3prim n = 24 * hPrim n`.

Note that `24 = |A₃ ⋉ (ℤ/2)³|`: cyclic coordinate rotations times sign changes.
This is exactly the classical `r₃(n) = 24 h(-n)`, and it is an *equality*, not an
inequality, so `OneSidedGauss` is the `≤` half of it.  The classical content is
that reduced primitive forms of discriminant `-n` correspond bijectively to
`24`-element sign/rotation families of primitive representations of `n`.
Verified numerically for all `3 < n ≤ 1200`, `n ≡ 3 (mod 8)`: see
`verify_gauss.py` / `gauss-check.txt` in this directory. -/
def GaussThreeSquareIdentity : Prop :=
  ∀ n : ℕ, n % 8 = 3 → 3 < n → r3prim n = 24 * hPrim n

/-- One-sided Gauss is the `≤` half of the (equality-form) classical identity. -/
theorem oneSidedGauss_of_gaussThreeSquareIdentity (h : GaussThreeSquareIdentity) :
    OneSidedGauss := by
  intro n hn hn3
  rw [h n hn hn3]

/-- Consequently the project's upper bound `hPrim d ≤ 2^(ω d - 1)` on *bad* `d`
follows from the identity together with the already proved root-pair count
(`A343099.hPrim_upper_of_bad`). -/
theorem hPrim_upper_of_gaussThreeSquareIdentity (h : GaussThreeSquareIdentity)
    {d : ℕ} (hbad : Bad d) (hd3 : 3 < d) :
    hPrim d ≤ 2 ^ (d.primeFactors.card - 1) :=
  hPrim_upper_of_bad (oneSidedGauss_of_gaussThreeSquareIdentity h) hbad hd3

/-- For bad `n > 3` the identity collapses to a purely quadratic-form/root
identity: the number of reduced primitive forms of discriminant `-n` equals the
number of positive coprime representations of `n` by `2a² + b²`. -/
theorem hPrim_eq_nCount_of_gaussThreeSquareIdentity (h : GaussThreeSquareIdentity)
    {n : ℕ} (hbad : Bad n) (hn : 3 < n) : hPrim n = Orbit.nCount n := by
  have h1 : r3prim n = 24 * hPrim n := h n hbad.1 hn
  have h2 : r3prim n = 24 * Orbit.nCount n := Orbit.r3prim_eq_24_mul_nCount hbad hn
  rw [h1] at h2
  exact Nat.eq_of_mul_eq_mul_left (by norm_num) h2


/-! ## Where one-sided Gauss is actually used: the bad case is purely arithmetic

`A343099` only ever applies `OneSidedGauss` to *bad* `n` (`hPrim_upper_of_bad`).
For bad `n` the proved repeated-coordinate count gives `r3prim n = 24 * nCount n`,
so one-sided Gauss on bad `n` is *equivalent* to the concrete inequality
`hPrim n ≤ nCount n`, i.e. to a statement comparing two elementary arithmetic
counts: reduced primitive forms of discriminant `-n` versus coprime positive
solutions of `2a² + b² = n`.  No three-square orbit theory survives in the
obligation. -/

/-- One-sided Gauss, restricted to the bad integers, is *equivalent* to the
purely arithmetic inequality `hPrim n ≤ nCount n`. -/
theorem oneSidedGauss_bad_iff :
    (∀ n : ℕ, Bad n → 3 < n → 24 * hPrim n ≤ r3prim n) ↔
      (∀ n : ℕ, Bad n → 3 < n → hPrim n ≤ Orbit.nCount n) := by
  constructor
  · intro h n hb hn
    have h1 := h n hb hn
    have h2 : r3prim n = 24 * Orbit.nCount n := Orbit.r3prim_eq_24_mul_nCount hb hn
    omega
  · intro h n hb hn
    have h2 : r3prim n = 24 * Orbit.nCount n := Orbit.r3prim_eq_24_mul_nCount hb hn
    have h1 := h n hb hn
    omega

/-- The equality form of the bad-case obligation: `hPrim n = nCount n`.  This is
the classical Gauss/Dirichlet identity with all representation theory removed. -/
def BadFormRootIdentity : Prop :=
  ∀ n : ℕ, Bad n → 3 < n → hPrim n = Orbit.nCount n

/-- The classical identity for all `n ≡ 3 (mod 8)` implies its bad-case form. -/
theorem badFormRootIdentity_of_gaussThreeSquareIdentity
    (h : GaussThreeSquareIdentity) : BadFormRootIdentity :=
  fun n hb hn => hPrim_eq_nCount_of_gaussThreeSquareIdentity h hb hn

/-- The bad-case form gives one-sided Gauss exactly where the project uses it. -/
theorem oneSidedGauss_bad_of_badFormRootIdentity (h : BadFormRootIdentity) :
    ∀ n : ℕ, Bad n → 3 < n → 24 * hPrim n ≤ r3prim n := by
  intro n hb hn
  have h2 : r3prim n = 24 * Orbit.nCount n := Orbit.r3prim_eq_24_mul_nCount hb hn
  have h3 := h n hb hn
  omega

/-- Conversely, one-sided Gauss on bad `n` forces the bad-case identity, because
`A343099.boundaryFormLowerBound` provides the opposite inequality
`2^(ω n - 1) ≤ hPrim n` and `nCount n ≤ 2^(ω n - 1)` is proved:  hence at the
level of `hPrim` versus `nCount` the two counts coincide for every bad `n` on
which one-sided Gauss holds *with the boundary count tight*.  Stated in the
inequality form that the project actually needs. -/
theorem badFormRootIdentity_iff_oneSidedGauss_bad :
    BadFormRootIdentity ↔ (∀ n : ℕ, Bad n → 3 < n → 24 * hPrim n ≤ r3prim n) := by
  constructor
  · exact oneSidedGauss_bad_of_badFormRootIdentity
  · intro h
    intro n hb hn
    have h1 : hPrim n ≤ Orbit.nCount n :=
      (oneSidedGauss_bad_iff).mp h n hb hn
    have h2 : 2 ^ (n.primeFactors.card - 1) ≤ hPrim n := boundaryFormLowerBound n hb.1 (by omega)
    have h3 : Orbit.nCount n ≤ 2 ^ (n.primeFactors.card - 1) :=
      rootPairCountBound n hb.1
    omega

/-- **Corollary: on a bad `n`, one-sided Gauss pins the reduced-form count to the
boundary count.**  If one-sided Gauss holds for every bad `n > 3`, then for such `n`
both squeezed counts are exactly `2^(ω n - 1)`:

`2^(ω n - 1) ≤ hPrim n ≤ nCount n ≤ 2^(ω n - 1)`.

So the remaining input is equivalent to "for every bad `n`, the class group of
discriminant `-n` is as small as genus theory allows" — the exponent-2
(elementary abelian) case, matching the independent genus-theory analysis. -/
theorem hPrim_eq_pow_of_oneSidedGauss_bad
    (h : ∀ n : ℕ, Bad n → 3 < n → 24 * hPrim n ≤ r3prim n)
    {n : ℕ} (hb : Bad n) (hn : 3 < n) :
    hPrim n = 2 ^ (n.primeFactors.card - 1) ∧
      Orbit.nCount n = 2 ^ (n.primeFactors.card - 1) := by
  have h1 : hPrim n ≤ Orbit.nCount n := oneSidedGauss_bad_iff.mp h n hb hn
  have h2 : 2 ^ (n.primeFactors.card - 1) ≤ hPrim n :=
    boundaryFormLowerBound n hb.1 (by omega)
  have h3 : Orbit.nCount n ≤ 2 ^ (n.primeFactors.card - 1) :=
    rootPairCountBound n hb.1
  exact ⟨by omega, by omega⟩

end A343099

#print axioms A343099.oneSidedGauss_bad_iff
#print axioms A343099.badFormRootIdentity_iff_oneSidedGauss_bad
#print axioms A343099.hPrim_eq_pow_of_oneSidedGauss_bad

#print axioms A343099.lagrange
#print axioms A343099.even_nrm_of_orth
#print axioms A343099.halved_form_disc
#print axioms A343099.halved_form_pos
#print axioms A343099.oneSidedGauss_of_gaussThreeSquareIdentity
#print axioms A343099.hPrim_upper_of_gaussThreeSquareIdentity
#print axioms A343099.hPrim_eq_nCount_of_gaussThreeSquareIdentity
