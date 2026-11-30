/-
#  Unit frames for the halved-complement construction

Direction ATK-GAUSS-EMBEDDING-01 (card 4): the optimal-embedding /
class-to-representation correspondence for Gauss's three-square count.

A primitive `v : ℤ³` with `x²+y²+z² = n` (`n ≡ 3 mod 8`) has complement lattice
`L = v^⊥ ∩ ℤ³` of discriminant `-n`; a normalised frame `u, w ⊥ v` with
`u × w = v` gives the halved binary form `(|u|²/2, u·w, |w|²/2)` of
discriminant `-n` (`A343099.halved_form_disc`).  That form has leading
coefficient `1` exactly when `|u|² = 2`.

`unit_frame_iff` : such a frame with `|u|² = 2` exists **iff** two coordinates of
`v` have equal squares, i.e. equal absolute values.  Sharpness: `v = (X,Y,Y)`
admits the explicit frame `u = (0,1,-1)`, `w = (-Y,X,0)`.

`no_unit_frame_35` : no normalised frame of a vector of squared norm `35` has
`|u|² = 2`, because `35 = 2x² + z²` is insoluble.  Hence the reduced primitive
form `(1,1,9)` of discriminant `-35` is the halved form of *no* complement basis
of *any* primitive representation of `35` --- although `24 * hPrim 35 = r3prim 35`.
That is the exact lap in the "reduced form ↦ its complement representation" map.
-/
import A343099.Structural
import A343099.GaussThreeSquare
import A343099.ReductionBridge

namespace A343099.UnitFrame

open A343099

/-! ## 0. Vectors of squared norm `2` and `1`, coordinatewise -/

lemma nrm_two_iff {u : ℤ × ℤ × ℤ} (h : nrm u = 2) :
    (u.1 = 0 ∧ u.2.1 ^ 2 = 1 ∧ u.2.2 ^ 2 = 1) ∨
    (u.2.1 = 0 ∧ u.1 ^ 2 = 1 ∧ u.2.2 ^ 2 = 1) ∨
    (u.2.2 = 0 ∧ u.1 ^ 2 = 1 ∧ u.2.1 ^ 2 = 1) := by
  have h' : u.1 * u.1 + u.2.1 * u.2.1 + u.2.2 * u.2.2 = 2 := by
    simpa [nrm, dot] using h
  have b1 : -1 ≤ u.1 ∧ u.1 ≤ 1 := by
    constructor <;> nlinarith [mul_self_nonneg u.2.1, mul_self_nonneg u.2.2]
  have b2 : -1 ≤ u.2.1 ∧ u.2.1 ≤ 1 := by
    constructor <;> nlinarith [mul_self_nonneg u.1, mul_self_nonneg u.2.2]
  have b3 : -1 ≤ u.2.2 ∧ u.2.2 ≤ 1 := by
    constructor <;> nlinarith [mul_self_nonneg u.1, mul_self_nonneg u.2.1]
  obtain ⟨h1a, h1b⟩ := b1
  obtain ⟨h2a, h2b⟩ := b2
  obtain ⟨h3a, h3b⟩ := b3
  interval_cases u.1 <;> interval_cases u.2.1 <;> interval_cases u.2.2 <;>
    first
      | (exfalso; omega)
      | (simp_all)

lemma nrm_one_iff {u : ℤ × ℤ × ℤ} (h : nrm u = 1) :
    (u.2.1 = 0 ∧ u.2.2 = 0 ∧ u.1 ^ 2 = 1) ∨
    (u.1 = 0 ∧ u.2.2 = 0 ∧ u.2.1 ^ 2 = 1) ∨
    (u.1 = 0 ∧ u.2.1 = 0 ∧ u.2.2 ^ 2 = 1) := by
  have h' : u.1 * u.1 + u.2.1 * u.2.1 + u.2.2 * u.2.2 = 1 := by
    simpa [nrm, dot] using h
  have b1 : -1 ≤ u.1 ∧ u.1 ≤ 1 := by
    constructor <;> nlinarith [mul_self_nonneg u.2.1, mul_self_nonneg u.2.2]
  have b2 : -1 ≤ u.2.1 ∧ u.2.1 ≤ 1 := by
    constructor <;> nlinarith [mul_self_nonneg u.1, mul_self_nonneg u.2.2]
  have b3 : -1 ≤ u.2.2 ∧ u.2.2 ≤ 1 := by
    constructor <;> nlinarith [mul_self_nonneg u.1, mul_self_nonneg u.2.1]
  obtain ⟨h1a, h1b⟩ := b1
  obtain ⟨h2a, h2b⟩ := b2
  obtain ⟨h3a, h3b⟩ := b3
  interval_cases u.1 <;> interval_cases u.2.1 <;> interval_cases u.2.2 <;>
    first
      | (exfalso; omega)
      | (simp_all)

/-! ## 1. A unit vector orthogonal to `v` forces two equal coordinate squares -/

theorem sq_eq_of_nrm_two {u v : ℤ × ℤ × ℤ} (hu : nrm u = 2) (hov : dot u v = 0) :
    v.1 ^ 2 = v.2.1 ^ 2 ∨ v.2.1 ^ 2 = v.2.2 ^ 2 ∨ v.1 ^ 2 = v.2.2 ^ 2 := by
  have hd : u.1 * v.1 + u.2.1 * v.2.1 + u.2.2 * v.2.2 = 0 := by
    simpa [dot] using hov
  have h' : u.1 * u.1 + u.2.1 * u.2.1 + u.2.2 * u.2.2 = 2 := by
    simpa [nrm, dot] using hu
  have b1 : -1 ≤ u.1 ∧ u.1 ≤ 1 := by
    constructor <;> nlinarith [mul_self_nonneg u.2.1, mul_self_nonneg u.2.2]
  have b2 : -1 ≤ u.2.1 ∧ u.2.1 ≤ 1 := by
    constructor <;> nlinarith [mul_self_nonneg u.1, mul_self_nonneg u.2.2]
  have b3 : -1 ≤ u.2.2 ∧ u.2.2 ≤ 1 := by
    constructor <;> nlinarith [mul_self_nonneg u.1, mul_self_nonneg u.2.1]
  obtain ⟨h1a, h1b⟩ := b1
  obtain ⟨h2a, h2b⟩ := b2
  obtain ⟨h3a, h3b⟩ := b3
  have sq_of_eq : ∀ x y : ℤ, x = y → x ^ 2 = y ^ 2 := by
    intro x y hxy; rw [hxy]
  have sq_of_eq_neg : ∀ x y : ℤ, x = -y → x ^ 2 = y ^ 2 := by
    intro x y hxy; rw [hxy]; ring
  interval_cases u.1 <;> interval_cases u.2.1 <;> interval_cases u.2.2 <;>
    first
      | (exfalso; omega)
      | (left; exact sq_of_eq _ _ (by linarith))
      | (left; exact sq_of_eq_neg _ _ (by linarith))
      | (right; left; exact sq_of_eq _ _ (by linarith))
      | (right; left; exact sq_of_eq_neg _ _ (by linarith))
      | (right; right; exact sq_of_eq _ _ (by linarith))
      | (right; right; exact sq_of_eq_neg _ _ (by linarith))

/-! ## 2. The converse: two equal coordinate squares give an explicit unit frame -/

/-- If two coordinates of `v` have equal squares, an explicit normalised frame
with `|u|² = 2` exists. -/
theorem exists_unit_frame_of_sq_eq (v : ℤ × ℤ × ℤ)
    (h : v.1 ^ 2 = v.2.1 ^ 2 ∨ v.2.1 ^ 2 = v.2.2 ^ 2 ∨ v.1 ^ 2 = v.2.2 ^ 2) :
    ∃ u w : ℤ × ℤ × ℤ, dot u v = 0 ∧ dot w v = 0 ∧ cross u w = v ∧ nrm u = 2 := by
  obtain ⟨v1, v2, v3⟩ := v
  simp at h
  have key : ∀ x y : ℤ, x ^ 2 = y ^ 2 → (x = y ∨ x = -y) := by
    intro x y hxy
    have h0 : (x - y) * (x + y) = 0 := by nlinarith
    rcases mul_eq_zero.mp h0 with h' | h'
    · exact Or.inl (by omega)
    · exact Or.inr (by omega)
  rcases h with h12 | h23 | h13
  · rcases key _ _ h12 with hv | hv
    · exact ⟨(1, -1, 0), (0, v3, -v1), by simp only [dot]; rw [hv]; ring,
        by simp only [dot]; rw [hv]; ring, by simp only [cross, Prod.mk.injEq]; rw [hv]; omega,
        by simp only [nrm, dot]; norm_num⟩
    · exact ⟨(1, 1, 0), (0, v3, v1), by simp only [dot]; rw [hv]; ring,
        by simp only [dot]; rw [hv]; ring, by simp only [cross, Prod.mk.injEq]; rw [hv]; omega,
        by simp only [nrm, dot]; norm_num⟩
  · rcases key _ _ h23 with hv | hv
    · exact ⟨(0, 1, -1), (-v2, v1, 0), by simp only [dot]; rw [hv]; ring,
        by simp only [dot]; ring, by simp only [cross, Prod.mk.injEq]; rw [hv]; omega,
        by simp only [nrm, dot]; norm_num⟩
    · exact ⟨(0, 1, 1), (v2, 0, v1), by simp only [dot]; rw [hv]; ring,
        by simp only [dot]; rw [hv]; ring, by simp only [cross, Prod.mk.injEq]; rw [hv]; omega,
        by simp only [nrm, dot]; norm_num⟩
  · rcases key _ _ h13 with hv | hv
    · exact ⟨(1, 0, -1), (0, v1, -v2), by simp only [dot]; rw [hv]; ring,
        by simp only [dot]; rw [hv]; ring, by simp only [cross, Prod.mk.injEq]; rw [hv]; omega,
        by simp only [nrm, dot]; norm_num⟩
    · exact ⟨(1, 0, 1), (0, v3, -v2), by simp only [dot]; rw [hv]; ring,
        by simp only [dot]; ring, by simp only [cross, Prod.mk.injEq]; rw [hv]; omega,
        by simp only [nrm, dot]; norm_num⟩

theorem unit_frame_iff (v : ℤ × ℤ × ℤ) :
    (∃ u w : ℤ × ℤ × ℤ, dot u v = 0 ∧ dot w v = 0 ∧ cross u w = v ∧ nrm u = 2) ↔
      (v.1 ^ 2 = v.2.1 ^ 2 ∨ v.2.1 ^ 2 = v.2.2 ^ 2 ∨ v.1 ^ 2 = v.2.2 ^ 2) := by
  constructor
  · rintro ⟨u, w, h1, -, -, h3⟩
    exact sq_eq_of_nrm_two h3 h1
  · exact exists_unit_frame_of_sq_eq v

/-- `35` is not of the shape `2x² + z²`. -/
theorem no_two_sq_add_35 : ¬ ∃ x z : ℤ, 2 * x ^ 2 + z ^ 2 = 35 := by
  rintro ⟨x, z, h⟩
  have hx : -4 ≤ x ∧ x ≤ 4 := by
    constructor <;> nlinarith [mul_self_nonneg z]
  obtain ⟨hxa, hxb⟩ := hx
  have hz : -6 ≤ z ∧ z ≤ 6 := by
    constructor <;> nlinarith [mul_self_nonneg x]
  obtain ⟨hza, hzb⟩ := hz
  interval_cases x <;> interval_cases z <;> omega

/-- **The lap.** No primitive representation of `35` carries a normalised
complement frame whose first vector has squared norm `2`; equivalently, the
leading coefficient of the halved complement form is never `1`. -/
theorem no_unit_frame_35 :
    ¬ ∃ v : ℤ × ℤ × ℤ, nrm v = 35 ∧
        ∃ u w : ℤ × ℤ × ℤ, dot u v = 0 ∧ dot w v = 0 ∧ cross u w = v ∧ nrm u = 2 := by
  rintro ⟨v, hv, u, w, h1, -, -, h3⟩
  have h35 : v.1 ^ 2 + v.2.1 ^ 2 + v.2.2 ^ 2 = 35 := by
    have hv' := hv
    simp only [nrm, dot] at hv'
    nlinarith
  rcases sq_eq_of_nrm_two h3 h1 with h | h | h
  · exact no_two_sq_add_35 ⟨v.1, v.2.2, by linarith⟩
  · exact no_two_sq_add_35 ⟨v.2.1, v.1, by linarith⟩
  · exact no_two_sq_add_35 ⟨v.1, v.2.1, by linarith⟩

/-! ## 4. The general obstruction: a unit frame forces `n = 2x² + z²` -/

/-- **A normalised complement frame with `|u|² = 2` forces `n = 2x² + z²`.**
This is the arithmetic shadow of `unit_frame_iff`; it is what fails at `n = 35`
and at `n = 219` (`(5,1,11)`, cf. `A343099.Refute` in `GramObstruction.lean`). -/
theorem two_sq_of_unit_frame {n : ℕ} {v u w : ℤ × ℤ × ℤ}
    (hv : nrm v = (n : ℤ)) (h1 : dot u v = 0) (h3 : nrm u = 2) :
    ∃ x z : ℤ, 2 * x ^ 2 + z ^ 2 = (n : ℤ) := by
  have hsum : v.1 ^ 2 + v.2.1 ^ 2 + v.2.2 ^ 2 = (n : ℤ) := by
    have hv' := hv
    simp only [nrm, dot] at hv'
    nlinarith
  rcases sq_eq_of_nrm_two h3 h1 with h | h | h
  · exact ⟨v.1, v.2.2, by linarith⟩
  · exact ⟨v.2.1, v.1, by linarith⟩
  · exact ⟨v.1, v.2.1, by linarith⟩

/-- **General obstruction.** If `n` is not of the shape `2x² + z²`, then no
primitive vector of squared norm `n` carries a normalised complement frame whose
first vector has squared norm `2`. -/
theorem no_unit_frame_of_no_two_sq {n : ℕ}
    (h : ¬ ∃ x z : ℤ, 2 * x ^ 2 + z ^ 2 = (n : ℤ)) :
    ¬ ∃ v : ℤ × ℤ × ℤ, nrm v = (n : ℤ) ∧
        ∃ u w : ℤ × ℤ × ℤ, dot u v = 0 ∧ dot w v = 0 ∧ cross u w = v ∧ nrm u = 2 := by
  rintro ⟨v, hv, u, w, h1, -, -, h3⟩
  exact h (two_sq_of_unit_frame (u := u) (w := w) hv h1 h3)

/-- The leading coefficient `|u|²/2` of the halved complement form is `1` exactly
when `|u|² = 2` (`|u|²` is always even for `n ≡ 3 mod 8`). -/
theorem halved_lead_eq_one_iff {u : ℤ × ℤ × ℤ} (h2 : 2 ∣ nrm u) :
    nrm u / 2 = 1 ↔ nrm u = 2 := by
  obtain ⟨k, hk⟩ := h2
  constructor <;> intro h <;> omega

/-- Non-vacuity control: the criterion holds at the repeated-coordinate
representation `(5,5,3)` of `59`, where the principal class `(1,1,15)` *is* a
complement class. -/
theorem unit_frame_59 :
    ∃ u w : ℤ × ℤ × ℤ, dot u (5, 5, 3) = 0 ∧ dot w (5, 5, 3) = 0 ∧
      cross u w = (5, 5, 3) ∧ nrm u = 2 :=
  exists_unit_frame_of_sq_eq (5, 5, 3) (Or.inl (by norm_num))

/-! ## 5. The lattice form: norm-two vectors in the complement -/

/-- **The invariant form of the criterion.**  The complement lattice
`v^⊥ ∩ ℤ³` contains a vector of squared norm `2` **iff** two coordinates of `v`
have equal squares.  This is the lattice-theoretic reason why the leading
coefficient `1` is special: it is `|u|²/2` for such a `u`. -/
theorem exists_norm_two_orth_iff (v : ℤ × ℤ × ℤ) :
    (∃ u : ℤ × ℤ × ℤ, dot u v = 0 ∧ nrm u = 2) ↔
      (v.1 ^ 2 = v.2.1 ^ 2 ∨ v.2.1 ^ 2 = v.2.2 ^ 2 ∨ v.1 ^ 2 = v.2.2 ^ 2) := by
  constructor
  · rintro ⟨u, h1, h2⟩
    exact sq_eq_of_nrm_two h2 h1
  · intro h
    obtain ⟨u, w, h1, -, -, h3⟩ := exists_unit_frame_of_sq_eq v h
    exact ⟨u, h1, h3⟩

/-- **The lap at `35`.**  The complement lattice of a vector of squared norm
`35` never contains a vector of squared norm `2`: `35 = 2x² + z²` is insoluble.
Hence the halved complement form of every basis of every such complement has
leading coefficient `≥ 2`, and in particular the reduced primitive form `(1,1,9)`
of discriminant `-35` is nobody's halved complement form. -/
theorem no_norm_two_in_complement_35 :
    ¬ ∃ v u : ℤ × ℤ × ℤ, nrm v = 35 ∧ dot u v = 0 ∧ nrm u = 2 := by
  rintro ⟨v, u, hv, h1, h3⟩
  have h35 : v.1 ^ 2 + v.2.1 ^ 2 + v.2.2 ^ 2 = 35 := by
    have hv' := hv
    simp only [nrm, dot] at hv'
    nlinarith
  rcases exists_norm_two_orth_iff v |>.mp ⟨u, h1, h3⟩ with h | h | h
  · exact no_two_sq_add_35 ⟨v.1, v.2.2, by linarith⟩
  · exact no_two_sq_add_35 ⟨v.2.1, v.1, by linarith⟩
  · exact no_two_sq_add_35 ⟨v.1, v.2.1, by linarith⟩

/-! ## 6. The missed class is a genuine reduced primitive form of discriminant `-35` -/

set_option maxRecDepth 100000 in
/-- `(1,1,9)` really is a reduced primitive form of discriminant `-35`, so
`no_unit_frame_35` is a statement about an element of
`A343099.reducedPrimFormTriples 35` and not about a phantom. -/
theorem nine_one_one_mem_35 :
    ((1, 1, 9) : ℤ × ℤ × ℤ) ∈ A343099.reducedPrimFormTriples 35 := by
  refine A343099Red.mem_reducedPrimFormTriples_of_reducedBoxed 35 (by norm_num) ?_ ?_ ?_
  · simp only [A343099Red.disc]; norm_num
  · refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> norm_num
  · decide

end A343099.UnitFrame

#print axioms A343099.UnitFrame.nrm_two_iff
#print axioms A343099.UnitFrame.nrm_one_iff
#print axioms A343099.UnitFrame.sq_eq_of_nrm_two
#print axioms A343099.UnitFrame.exists_unit_frame_of_sq_eq
#print axioms A343099.UnitFrame.unit_frame_iff
#print axioms A343099.UnitFrame.no_two_sq_add_35
#print axioms A343099.UnitFrame.no_unit_frame_35
#print axioms A343099.UnitFrame.two_sq_of_unit_frame
#print axioms A343099.UnitFrame.no_unit_frame_of_no_two_sq
#print axioms A343099.UnitFrame.halved_lead_eq_one_iff
#print axioms A343099.UnitFrame.unit_frame_59
#print axioms A343099.UnitFrame.exists_norm_two_orth_iff
#print axioms A343099.UnitFrame.no_norm_two_in_complement_35
#print axioms A343099.UnitFrame.nine_one_one_mem_35
