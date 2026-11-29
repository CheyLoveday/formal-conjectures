import Mathlib
import A343099.ThreeSquares

/-!
# A343099 / Direction (A): an explicit normalized complement basis of `v^⊥ ∩ ℤ³`

For a **primitive** integral vector `v ∈ ℤ³` (integer gcd of the coordinates one) this
file

* constructs, explicitly and unconditionally, integer vectors `u, w` with
  `u · v = 0`, `w · v = 0` and `u × w = v`  (`exists_normalized_complement_basis`);
* proves that the sublattice `ℤu + ℤw` is **all** of `v^⊥ ∩ ℤ³`, i.e. that the two
  vectors index the full orthogonal lattice and not a proper sublattice
  (`span_eq_orthogonal_of_primitive`).  Naive choices can be off by an index
  (`n = 11`, `v = (1,1,3)`): the construction below is designed so that the three
  `2 × 2` minors of `(u | w)` are exactly the coordinates of `v`, whose gcd is one;
* derives the determinant normalization `|u|²|w|² - (u·w)² = |v|²` from Lagrange's
  identity and `u × w = v`;
* instantiates the halved-form computation of
  `.ultramath/smx1gcpo9/m2/GaussThreeSquare.lean` (copied verbatim in Section 0,
  with credit) for the constructed basis: for `n ≡ 3 (mod 8)` and `|v|² = n` the
  form with coefficients `(|u|²/2, u·w, |w|²/2)` is integral, has discriminant `-n`,
  and is positive definite.

## The construction

Write `v = (a,b,c)`.  If `a = b = 0` then primitivity forces `c = ±1` and
`u = (1,0,0)`, `w = (0,c,0)` works.  Otherwise let `g = gcd(a,b) > 0`,
`a = a₀g`, `b = b₀g` (`gcd(a₀,b₀) = 1`, so by Bézout `p a₀ + q b₀ = 1`) and set

  `u = (b₀, -a₀, 0)`,   `w = (p c, q c, -g)`.

Then `u · v = 0`, `w · v = 0`, and `u × w = (a₀g, b₀g, c(p a₀ + q b₀)) = v`.

For the index statement: given `x` with `x · v = 0`, the relation
`g(a₀x₁ + b₀x₂) = -c x₃`, together with `gcd(g,c) = 1` (a consequence of
`gcd(a,b,c) = 1`), gives `g ∣ x₃`; then `x - (-x₃/g) w` has third coordinate zero
and lies in the span of `u`, and `gcd(a₀,b₀) = 1` finishes.  So the three
`2 × 2` minors of `(u | w)`, namely the coordinates of `u × w = v`, have gcd one —
the lattice is saturated.

No `sorry`, no custom axiom, no `native_decide`.
-/

namespace A343099.GaussBasis

/-! ## 0. Base bilinear algebra on `ℤ³`

Copied verbatim from `.ultramath/smx1gcpo9/m2/GaussThreeSquare.lean` (direction C),
so that the instantiation at the end of this file is literally of the checked
statements `halved_form_disc` and `halved_form_pos`. -/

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

/-- `x² - x` is even, for every integer `x`. -/
lemma two_dvd_sq_sub_self (x : ℤ) : 2 ∣ x ^ 2 - x := by
  rcases Int.even_or_odd x with ⟨t, ht⟩ | ⟨t, ht⟩
  · exact ⟨2 * t ^ 2 - t, by rw [ht]; ring⟩
  · exact ⟨2 * t ^ 2 + t, by rw [ht]; ring⟩

/-- **The parity mechanism behind `-n` versus `-4n`.**
If `n ≡ 3 (mod 8)`, `v` has `q v = n` (so all coordinates of `v` are odd), and
`u ⊥ v`, then `|u|²` is even. -/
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
(and integrality `2 ∣ |u|²` holds): positivity of the halved form. -/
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

/-! ## 1. Vector operations on `ℤ³` -/

/-- Scalar multiple of an integer triple. -/
def vsmul (α : ℤ) (u : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (α * u.1, α * u.2.1, α * u.2.2)

/-- Sum of integer triples. -/
def vadd (u w : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (u.1 + w.1, u.2.1 + w.2.1, u.2.2 + w.2.2)

@[simp] lemma dot_vsmul (α : ℤ) (u v : ℤ × ℤ × ℤ) :
    dot (vsmul α u) v = α * dot u v := by
  simp only [dot, vsmul]; ring

@[simp] lemma dot_vadd (u w v : ℤ × ℤ × ℤ) :
    dot (vadd u w) v = dot u v + dot w v := by
  simp only [dot, vadd]; ring

lemma nrm_vsmul (α : ℤ) (u : ℤ × ℤ × ℤ) : nrm (vsmul α u) = α ^ 2 * nrm u := by
  simp only [nrm, dot, vsmul]; ring

/-! ## 2. Bézout in the coprime form used below -/

/-- If `a` and `b` are coprime and `a y₁ + b y₂ = 0`, then `(y₁, y₂)` is an
integer multiple of `(b, -a)`. -/
lemma exists_mul_of_gcd_eq_one {a b y1 y2 : ℤ} (hcop : Int.gcd a b = 1)
    (hrel : a * y1 + b * y2 = 0) :
    ∃ α : ℤ, y1 = α * b ∧ y2 = -α * a := by
  have hbez : (1 : ℤ) = a * Int.gcdA a b + b * Int.gcdB a b := by
    have h := Int.gcd_eq_gcd_ab a b
    rw [hcop] at h
    simpa using h
  by_cases hb : b = 0
  · have ha : a.natAbs = 1 := by
      rw [hb] at hcop
      simpa using hcop
    have ha1 : a = 1 ∨ a = -1 := by
      rcases Int.natAbs_eq a with h | h
      · left; rw [h]; simp [ha]
      · right; rw [h]; simp [ha]
    have hy1 : y1 = 0 := by
      have h0 : a * y1 = 0 := by rw [hb] at hrel; simpa using hrel
      rcases ha1 with rfl | rfl <;> simpa using h0
    refine ⟨-y2 * a, ?_, ?_⟩
    · rw [hy1, hb]; ring
    · rcases ha1 with rfl | rfl <;> ring
  · have key : y1 = (Int.gcdB a b * y1 - Int.gcdA a b * y2) * b := by
      linear_combination (y1) * hbez + Int.gcdA a b * hrel
    refine ⟨Int.gcdB a b * y1 - Int.gcdA a b * y2, key, ?_⟩
    have hzero : b * (y2 + (Int.gcdB a b * y1 - Int.gcdA a b * y2) * a) = 0 := by
      rw [key] at hrel
      linear_combination hrel
    have h2 : y2 + (Int.gcdB a b * y1 - Int.gcdA a b * y2) * a = 0 :=
      (Int.mul_eq_zero.mp hzero).resolve_left hb
    linear_combination h2

/-! ## 3. Explicit identities for the constructed completion -/

/-- The first constructed vector is orthogonal to `v`. -/
lemma dot_completion_left {a b c a0 b0 : ℤ} {g : ℕ}
    (ha : a = a0 * g) (hb : b = b0 * g) :
    dot (b0, -a0, 0) (a, b, c) = 0 := by
  simp only [dot]
  rw [ha, hb]
  ring

/-- The second constructed vector is orthogonal to `v`. -/
lemma dot_completion_right {a b c a0 b0 p q : ℤ} {g : ℕ}
    (ha : a = a0 * g) (hb : b = b0 * g) (hbez : (1 : ℤ) = a0 * p + b0 * q) :
    dot (p * c, q * c, -(g : ℤ)) (a, b, c) = 0 := by
  simp only [dot]
  rw [ha, hb]
  linear_combination (-(c * (g : ℤ))) * hbez

/-- The cross product of the two constructed vectors is `v` itself. -/
lemma cross_completion {a b c a0 b0 p q : ℤ} {g : ℕ}
    (ha : a = a0 * g) (hb : b = b0 * g) (hbez : (1 : ℤ) = a0 * p + b0 * q) :
    cross (b0, -a0, 0) (p * c, q * c, -(g : ℤ)) = (a, b, c) := by
  simp only [cross]
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · rw [ha]; ring
  · rw [hb]; ring
  · linear_combination (-c) * hbez

/-- The first constructed vector is nonzero (coprimality of `a₀, b₀`). -/
lemma completion_left_ne_zero {a0 b0 : ℤ} (hcop : Int.gcd a0 b0 = 1) :
    (b0, -a0, (0 : ℤ)) ≠ 0 := by
  intro h
  have hb0 : b0 = 0 := (Prod.ext_iff.mp h).1
  have htail := (Prod.ext_iff.mp h).2
  have ha0 : a0 = 0 := neg_eq_zero.mp (Prod.ext_iff.mp htail).1
  rw [hb0, ha0] at hcop
  simp at hcop

/-- The second constructed vector is nonzero. -/
lemma completion_right_ne_zero {c p q : ℤ} {g : ℕ} (hg : 0 < g) :
    (p * c, q * c, -(g : ℤ)) ≠ 0 := by
  intro h
  have htail := (Prod.ext_iff.mp h).2
  have h3 : -(g : ℤ) = 0 := (Prod.ext_iff.mp htail).2
  have hg' : (g : ℤ) ≠ 0 := by exact_mod_cast (ne_of_gt hg)
  exact hg' (by omega)

/-! ## 4. The constructed pair spans the full orthogonal lattice -/

/-- **Index-one statement.**  With `a = a₀g`, `b = b₀g`, `gcd(a₀,b₀) = 1`,
`gcd(g,c) = 1` and a Bézout solution `1 = a₀p + b₀q`, the two integer vectors
`(b₀,-a₀,0)` and `(pc, qc, -g)` are a `ℤ`-basis of the full orthogonal lattice
`{x : x·(a,b,c) = 0}`.  (Not merely a finite-index sublattice: every orthogonal
integer vector is an integral combination.) -/
lemma span_eq_orthogonal_of_primitive {a b c a0 b0 p q : ℤ} {g : ℕ}
    (hg : 0 < g) (hcop : Int.gcd a0 b0 = 1) (hgc : Int.gcd (g : ℤ) c = 1)
    (ha : a = a0 * g) (hb : b = b0 * g) (hbez : (1 : ℤ) = a0 * p + b0 * q) :
    ∀ x : ℤ × ℤ × ℤ, dot x (a, b, c) = 0 ↔
      ∃ α β : ℤ, x = vadd (vsmul α (b0, -a0, 0)) (vsmul β (p * c, q * c, -(g : ℤ))) := by
  intro x
  constructor
  · intro hx
    rcases x with ⟨x1, x2, x3⟩
    have hx' : x1 * a + x2 * b + x3 * c = 0 := by
      simpa [dot] using hx
    -- `g` divides `x₃`
    have hgdvd : (g : ℤ) ∣ c * x3 := by
      refine ⟨-(x1 * a0 + x2 * b0), ?_⟩
      rw [ha, hb] at hx'
      linear_combination hx'
    have hgx3 : (g : ℤ) ∣ x3 :=
      Int.dvd_of_dvd_mul_left_of_gcd_one (by simpa [mul_comm] using hgdvd) hgc
    obtain ⟨k, hk⟩ := hgx3
    -- the remainder has third coordinate zero
    have hrel : a0 * (x1 + k * (p * c)) + b0 * (x2 + k * (q * c)) = 0 := by
      have h1 : (g : ℤ) * (x1 * a0 + x2 * b0 + k * c) = 0 := by
        rw [ha, hb, hk] at hx'
        linear_combination hx'
      have h2 : x1 * a0 + x2 * b0 + k * c = 0 := by
        have hg' : (g : ℤ) ≠ 0 := by exact_mod_cast (ne_of_gt hg)
        rcases Int.mul_eq_zero.mp h1 with h | h
        · exact absurd h hg'
        · exact h
      linear_combination h2 - (k * c) * hbez
    obtain ⟨α, hα1, hα2⟩ := exists_mul_of_gcd_eq_one hcop hrel
    refine ⟨α, -k, ?_⟩
    simp only [vadd, vsmul]
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · linear_combination hα1
    · linear_combination hα2
    · rw [hk]; ring
  · rintro ⟨α, β, rfl⟩
    have h1 : dot (b0, -a0, 0) (a, b, c) = 0 := dot_completion_left ha hb
    have h2 : dot (p * c, q * c, -(g : ℤ)) (a, b, c) = 0 :=
      dot_completion_right ha hb hbez
    rw [dot_vadd, dot_vsmul, dot_vsmul, h1, h2]
    ring

/-! ## 5. The main existence theorem -/

/-- **Existence of a normalized complement basis for every primitive `v`.**
For primitive `v ∈ ℤ³` there are `u, w ∈ ℤ³` with `u·v = w·v = 0`, `u × w = v`,
and `ℤu + ℤw = v^⊥ ∩ ℤ³` (the full orthogonal lattice). -/
theorem exists_normalized_complement_basis (v : ℤ × ℤ × ℤ)
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1) :
    ∃ u w : ℤ × ℤ × ℤ,
      dot u v = 0 ∧ dot w v = 0 ∧ cross u w = v ∧ u ≠ 0 ∧ w ≠ 0 ∧
      (∀ x : ℤ × ℤ × ℤ, dot x v = 0 ↔
        ∃ α β : ℤ, x = vadd (vsmul α u) (vsmul β w)) := by
  rcases v with ⟨a, b, c⟩
  by_cases hdeg : a = 0 ∧ b = 0
  · -- degenerate case: `a = b = 0` forces `c = ±1`
    obtain ⟨ha0, hb0⟩ := hdeg
    subst ha0
    subst hb0
    have h1 : c.natAbs = 1 := by
      have h := hprim
      simp only [Int.gcd_zero_left, Int.natAbs_natCast] at h
      exact h
    have hc : c = 1 ∨ c = -1 := by
      rcases Int.natAbs_eq c with h | h
      · left; rw [h]; simp [h1]
      · right; rw [h]; simp [h1]
    rcases hc with rfl | rfl
    · refine ⟨(1, 0, 0), (0, 1, 0), ?_, ?_, ?_, ?_, ?_, ?_⟩
      · simp [dot]
      · simp [dot]
      · simp [cross]
      · simp
      · simp
      · intro x
        constructor
        · intro hx
          rcases x with ⟨x1, x2, x3⟩
          have hx3 : x3 = 0 := by simpa [dot] using hx
          exact ⟨x1, x2, by simp [vadd, vsmul, hx3]⟩
        · rintro ⟨α, β, rfl⟩
          simp [dot, vadd, vsmul]
    · refine ⟨(1, 0, 0), (0, -1, 0), ?_, ?_, ?_, ?_, ?_, ?_⟩
      · simp [dot]
      · simp [dot]
      · simp [cross]
      · simp
      · simp
      · intro x
        constructor
        · intro hx
          rcases x with ⟨x1, x2, x3⟩
          have hx3 : x3 = 0 := by
            have h := hx
            simp [dot] at h
            omega
          exact ⟨x1, -x2, by simp [vadd, vsmul, hx3]⟩
        · rintro ⟨α, β, rfl⟩
          simp [dot, vadd, vsmul]
  · -- main case: `(a,b) ≠ (0,0)`, use the explicit Bézout construction
    have hpos : 0 < Int.gcd a b := by
      rcases not_and_or.mp hdeg with h | h
      · exact Int.gcd_pos_of_ne_zero_left b h
      · exact Int.gcd_pos_of_ne_zero_right a h
    obtain ⟨g, a0, b0, hgpos, hcop, ha, hb⟩ := Int.exists_gcd_one' hpos
    set p : ℤ := Int.gcdA a0 b0 with hp
    set q : ℤ := Int.gcdB a0 b0 with hq
    have hbez : (1 : ℤ) = a0 * p + b0 * q := by
      have h := Int.gcd_eq_gcd_ab a0 b0
      rw [hcop] at h
      simpa [hp, hq] using h
    -- `gcd(g, c) = 1` from primitivity
    have hgc : Int.gcd (g : ℤ) c = 1 := by
      have hcnat : (c.natAbs : ℤ) ∣ c := by
        rcases Int.natAbs_eq c with h | h
        · rw [h]; simp
        · rw [h]; simp
      have hdvd : Nat.gcd g c.natAbs ∣ Int.gcd a (Int.gcd b c) := by
        rw [Int.dvd_gcd_iff]
        refine ⟨?_, ?_⟩
        · exact Int.dvd_trans (Int.natCast_dvd_natCast.mpr (Nat.gcd_dvd_left _ _))
            ⟨a0, by rw [ha]; ring⟩
        · rw [Int.dvd_coe_gcd_iff]
          exact ⟨Int.dvd_trans (Int.natCast_dvd_natCast.mpr (Nat.gcd_dvd_left _ _))
              ⟨b0, by rw [hb]; ring⟩,
            Int.dvd_trans (Int.natCast_dvd_natCast.mpr (Nat.gcd_dvd_right _ _)) hcnat⟩
      rw [hprim] at hdvd
      have h1 : Nat.gcd g c.natAbs = 1 := Nat.dvd_one.mp hdvd
      have h2 : Int.gcd (g : ℤ) c = Nat.gcd g c.natAbs := by
        rw [Int.gcd_eq_natAbs_gcd_natAbs]
        simp
      rw [h2, h1]
    exact ⟨(b0, -a0, 0), (p * c, q * c, -(g : ℤ)),
      dot_completion_left ha hb,
      dot_completion_right ha hb hbez,
      cross_completion ha hb hbez,
      completion_left_ne_zero hcop,
      completion_right_ne_zero hgpos,
      span_eq_orthogonal_of_primitive hgpos hcop hgc ha hb hbez⟩

/-! ## 6. Determinant normalization and the halved form

With `u × w = v` and *both* vectors orthogonal to `v`, Lagrange's identity gives
`|u|²|w|² - (u·w)² = |v|²`.  Since the pair is a basis of the full orthogonal
lattice, this is the determinant of that lattice — the normalization that turns
`-4n` into `-n`. -/

/-- Determinant normalization of a normalized complement basis: the Gram
determinant of `(u, w)` equals `|v|²`. -/
theorem gram_det_eq_of_cross {u w v : ℤ × ℤ × ℤ} (hcross : cross u w = v) :
    nrm u * nrm w - (dot u w) ^ 2 = nrm v := by
  have h := lagrange u w
  rw [hcross] at h
  exact h

/-- **Instantiation of the halved-form computation for the constructed basis.**
For `n ≡ 3 (mod 8)` and primitive `v` with `|v|² = n` there is a normalized
complement basis `u, w` whose halved form `(|u|²/2, u·w, |w|²/2)` is integral,
positive definite, and of discriminant `-n`:

  `(u·w)² - 4·(|u|²/2)·(|w|²/2) = -n`,   `|u|²/2 > 0`,   `|w|²/2 > 0`,
  `|u|²|w|² - (u·w)² = n`. -/
theorem exists_normalized_basis_halved_form {n : ℕ} (hn8 : n % 8 = 3)
    {v : ℤ × ℤ × ℤ} (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : nrm v = (n : ℤ)) :
    ∃ u w : ℤ × ℤ × ℤ,
      dot u v = 0 ∧ dot w v = 0 ∧ cross u w = v ∧
      (∀ x : ℤ × ℤ × ℤ, dot x v = 0 ↔
        ∃ α β : ℤ, x = vadd (vsmul α u) (vsmul β w)) ∧
      (dot u w) ^ 2 - 4 * (nrm u / 2) * (nrm w / 2) = -(n : ℤ) ∧
      0 < nrm u / 2 ∧ 0 < nrm w / 2 ∧
      nrm u * nrm w - (dot u w) ^ 2 = (n : ℤ) := by
  obtain ⟨u, w, hu, hw, hcross, hu0, hw0, hspan⟩ :=
    exists_normalized_complement_basis v hprim
  have h2u : 2 ∣ nrm u := even_nrm_of_orth hn8 hv hu
  have h2w : 2 ∣ nrm w := even_nrm_of_orth hn8 hv hw
  exact ⟨u, w, hu, hw, hcross, hspan,
    halved_form_disc hn8 hv hu hw hcross,
    halved_form_pos h2u hu0,
    halved_form_pos h2w hw0,
    by rw [← hv]; exact gram_det_eq_of_cross hcross⟩


/-! ## 7. Any pair with cross product `v` is automatically a basis

The index-one statement above is not an artefact of the particular construction:
if `u', w'` are any two integral vectors with `u' × w' = v` for a **primitive**
`v`, then `u', w'` already span the full orthogonal lattice `v^⊥ ∩ ℤ³`.  Indeed,
by Section 5 write `u' = αu + βw`, `w' = γu + δw`; Cauchy–Binet in the form
`(αu+βw) × (γu+δw) = (αδ-βγ)·(u×w)` then gives `αδ-βγ = 1` because `v ≠ 0`, so
the integral matrix `[[α,γ],[β,δ]]` has the integral inverse
`[[δ,-γ],[-β,α]]`, and `u, w` lie in the span of `u', w'`.  A "naive" pair with
`u' × w' = k v`, `|k| > 1`, is therefore only a finite-index sublattice, and
`k = ±1` is exactly the index-one condition. -/

/-- **Cauchy–Binet for two vectors.**  Bilinearity of the cross product in the
form needed below. -/
lemma cross_vadd_vsmul (u w : ℤ × ℤ × ℤ) (α β γ δ : ℤ) :
    cross (vadd (vsmul α u) (vsmul β w)) (vadd (vsmul γ u) (vsmul δ w)) =
      vsmul (α * δ - β * γ) (cross u w) := by
  simp only [cross, vadd, vsmul]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> ring

/-- The dot product is symmetric. -/
lemma dot_comm (u v : ℤ × ℤ × ℤ) : dot u v = dot v u := by
  simp only [dot]; ring

/-- **Change of basis with determinant one.**  If `αδ - βγ = 1` then the pair
`(a,b)` in the basis `(u,w)` is the pair `(aδ - bγ, -aβ + bα)` in the basis
`(αu + βw, γu + δw)`. -/
lemma vadd_vsmul_change (u w : ℤ × ℤ × ℤ) (a b α β γ δ : ℤ)
    (hdet : α * δ - β * γ = 1) :
    vadd (vsmul a u) (vsmul b w) =
      vadd (vsmul (a * δ - b * γ) (vadd (vsmul α u) (vsmul β w)))
           (vsmul (-a * β + b * α) (vadd (vsmul γ u) (vsmul δ w))) := by
  simp only [vadd, vsmul]
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · rw [show (a * δ - b * γ) * (α * u.1 + β * w.1) +
        (-a * β + b * α) * (γ * u.1 + δ * w.1)
          = (α * δ - β * γ) * (a * u.1 + b * w.1) by ring, hdet, one_mul]
  · rw [show (a * δ - b * γ) * (α * u.2.1 + β * w.2.1) +
        (-a * β + b * α) * (γ * u.2.1 + δ * w.2.1)
          = (α * δ - β * γ) * (a * u.2.1 + b * w.2.1) by ring, hdet, one_mul]
  · rw [show (a * δ - b * γ) * (α * u.2.2 + β * w.2.2) +
        (-a * β + b * α) * (γ * u.2.2 + δ * w.2.2)
          = (α * δ - β * γ) * (a * u.2.2 + b * w.2.2) by ring, hdet, one_mul]

/-- `v ≠ 0` for a primitive vector. -/
lemma ne_zero_of_primitive {v : ℤ × ℤ × ℤ}
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1) : v ≠ 0 := by
  intro h0
  rw [h0] at hprim
  simp at hprim

/-- **Any pair with `u × w = v` spans the full orthogonal lattice**, for
primitive `v`.  (Both vectors are then automatically orthogonal to `v`.) -/
theorem span_eq_orthogonal_of_cross (v : ℤ × ℤ × ℤ)
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    {u' w' : ℤ × ℤ × ℤ} (hcross : cross u' w' = v) :
    ∀ x : ℤ × ℤ × ℤ, dot x v = 0 ↔
      ∃ α β : ℤ, x = vadd (vsmul α u') (vsmul β w') := by
  obtain ⟨u, w, hu, hw, hcross0, hu0, hw0, hspan⟩ :=
    exists_normalized_complement_basis v hprim
  have hvne : v ≠ 0 := ne_zero_of_primitive hprim
  have hu' : dot u' v = 0 := by
    have h := dot_cross_left u' w'
    rw [hcross, dot_comm] at h
    exact h
  have hw' : dot w' v = 0 := by
    have h := dot_cross_right u' w'
    rw [hcross, dot_comm] at h
    exact h
  obtain ⟨α, β, hu'eq⟩ := (hspan u').mp hu'
  obtain ⟨γ, δ, hw'eq⟩ := (hspan w').mp hw'
  -- Cauchy–Binet gives the determinant of the change-of-basis matrix
  have hB : cross u' w' = vsmul (α * δ - β * γ) (cross u w) := by
    rw [hu'eq, hw'eq]
    exact cross_vadd_vsmul u w α β γ δ
  have hdet : α * δ - β * γ = 1 := by
    have h := hB
    rw [hcross, hcross0] at h
    have h1 : v.1 = (α * δ - β * γ) * v.1 := by
      have := (Prod.ext_iff.mp h).1
      simpa [vsmul] using this
    have h2 : v.2.1 = (α * δ - β * γ) * v.2.1 := by
      have := (Prod.ext_iff.mp (Prod.ext_iff.mp h).2).1
      simpa [vsmul] using this
    have h3 : v.2.2 = (α * δ - β * γ) * v.2.2 := by
      have := (Prod.ext_iff.mp (Prod.ext_iff.mp h).2).2
      simpa [vsmul] using this
    have hv : v.1 ≠ 0 ∨ v.2.1 ≠ 0 ∨ v.2.2 ≠ 0 := by
      by_contra hcon
      simp only [not_or, not_not] at hcon
      obtain ⟨e1, e2, e3⟩ := hcon
      exact hvne (Prod.ext e1 (Prod.ext e2 e3))
    rcases hv with hv | hv | hv
    · exact mul_right_cancel₀ hv (by rw [one_mul]; exact h1.symm)
    · exact mul_right_cancel₀ hv (by rw [one_mul]; exact h2.symm)
    · exact mul_right_cancel₀ hv (by rw [one_mul]; exact h3.symm)
  intro x
  constructor
  · intro hx
    obtain ⟨a, b, rfl⟩ := (hspan x).mp hx
    refine ⟨a * δ - b * γ, -a * β + b * α, ?_⟩
    rw [hu'eq, hw'eq]
    exact vadd_vsmul_change u w a b α β γ δ hdet
  · rintro ⟨A, B, rfl⟩
    rw [dot_vadd, dot_vsmul, dot_vsmul, hu', hw']
    ring


/-! ## 8. Concrete illustrations at `n = 11`, `v = (1,1,3)`

These are illustrations of the general theorems above, not a substitute for them:
`v = (1,1,3)` is primitive with `|v|² = 11`, and its orthogonal lattice has
determinant `11`.  The pair `(1,-1,0)`, `(3,0,-1)` has cross product exactly `v`,
hence by `span_eq_orthogonal_of_cross` it spans the whole orthogonal lattice.
Scaling one vector by `2` gives cross product `2v` and the resulting sublattice has
index `2`: it misses `(1,-1,0)`. -/

/-- The concrete pair for `v = (1,1,3)`. -/
theorem example_11_normalized :
    cross (1, -1, 0) (3, 0, -1) = ((1, 1, 3) : ℤ × ℤ × ℤ) ∧
      (∀ x : ℤ × ℤ × ℤ, dot x (1, 1, 3) = 0 ↔
        ∃ α β : ℤ, x = vadd (vsmul α (1, -1, 0)) (vsmul β (3, 0, -1))) := by
  have hprim : Int.gcd (1 : ℤ) (Int.gcd 1 3) = 1 := by decide
  exact ⟨by decide, span_eq_orthogonal_of_cross (1, 1, 3) hprim (by decide)⟩

/-- **The index-two trap.**  The naive pair `(2,-2,0)`, `(3,0,-1)` satisfies
`u × w = 2v`, and it does *not* span the orthogonal lattice of `v = (1,1,3)`: the
vector `(1,-1,0)`, which is orthogonal to `v`, is not an integral combination of
the pair.  So `u × w = v` (not `2v`) is exactly the index-one condition. -/
theorem example_11_naive_has_index_two :
    cross (2, -2, 0) (3, 0, -1) = ((2, 2, 6) : ℤ × ℤ × ℤ) ∧
      ¬ (∀ x : ℤ × ℤ × ℤ, dot x (1, 1, 3) = 0 ↔
        ∃ α β : ℤ, x = vadd (vsmul α (2, -2, 0)) (vsmul β (3, 0, -1))) := by
  refine ⟨by decide, ?_⟩
  intro h
  have hx : dot (1, -1, 0) (1, 1, 3) = 0 := by decide
  obtain ⟨α, β, hβ⟩ := (h (1, -1, 0)).mp hx
  have h3 : (0 : ℤ) = -(β * 1) := by
    have := congrArg (fun t : ℤ × ℤ × ℤ => t.2.2) hβ
    simpa [vadd, vsmul] using this
  have hβ0 : β = 0 := by omega
  have h1 : (1 : ℤ) = α * 2 + β * 3 := by
    have := congrArg (fun t : ℤ × ℤ × ℤ => t.1) hβ
    simpa [vadd, vsmul] using this
  omega

end A343099.GaussBasis
