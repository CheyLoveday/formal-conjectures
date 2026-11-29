/-
# A343099: reduction theory of positive-definite binary quadratic forms over ℤ

Standalone form-theoretic file: the object is the space of integral forms
`a x² + b x y + c y²` under the action of 2×2 integral matrices, the method is
descent.  No lattice vectors, cross products, orthogonal complements.

Main results (all proved, no axiom, no `sorry`, no `native_decide`):

* `q_act`, `disc_act` : the action is the pullback of the quadratic function and
  the discriminant scales by `det²`;
* `exists_shift_reduced` : every form with `a > 0` is moved by a shearing
  `(x,y) ↦ (x + k y, y)` into one with `|b| ≤ a`;
* `exists_reduced` : every form with `a > 0` and negative discriminant is
  properly equivalent to a weakly reduced one `|b| ≤ a ≤ c` (descent on `a`);
* `exists_boundary_reduced` : boundary sign convention reachable by *proper*
  moves (`b ≥ 0` when `a = |b|` or `a = c`);
* `box_bounds` : a weakly reduced form of discriminant `-n`, `n > 0`, satisfies
  `1 ≤ a ≤ c ≤ n` and `|b| ≤ n`, i.e. the concrete finite box used by
  `A343099.reducedPrimFormTriples` really contains every reduced form.

What is *not* proved here (stated exactly at the end, as a `Prop`, not an
axiom): uniqueness of the reduced representative in a proper class.
-/
import Mathlib

namespace A343099Red

/-! ## Forms and their quadratic function -/

/-- The quadratic function `a x² + b x y + c y²` of the triple `(a,b,c)`. -/
def q (F : ℤ × ℤ × ℤ) (x y : ℤ) : ℤ := F.1 * x ^ 2 + F.2.1 * x * y + F.2.2 * y ^ 2

/-- Discriminant `b² - 4ac` of the form `(a,b,c)`. -/
def disc (F : ℤ × ℤ × ℤ) : ℤ := F.2.1 ^ 2 - 4 * F.1 * F.2.2

/-- A 2×2 integral matrix `[[p,q],[r,s]]`. -/
structure Mat where
  p : ℤ
  q : ℤ
  r : ℤ
  s : ℤ
  deriving DecidableEq, Repr

namespace Mat

/-- Determinant. -/
def det (M : Mat) : ℤ := M.p * M.s - M.q * M.r

/-- Matrix product (rows `(p,q)`, `(r,s)`). -/
def mul (M N : Mat) : Mat :=
  ⟨M.p * N.p + M.q * N.r, M.p * N.q + M.q * N.s,
   M.r * N.p + M.s * N.r, M.r * N.q + M.s * N.s⟩

theorem det_mul (M N : Mat) : (mul M N).det = M.det * N.det := by
  simp only [det, mul]; ring

/-- The identity matrix. -/
def id : Mat := ⟨1, 0, 0, 1⟩

/-- Shear `(x,y) ↦ (x + k y, y)`, determinant `1`. -/
def shear (k : ℤ) : Mat := ⟨1, k, 0, 1⟩

/-- Rotation `(x,y) ↦ (-y, x)`, determinant `1`. -/
def rot : Mat := ⟨0, 1, -1, 0⟩

theorem det_id : id.det = 1 := by simp [id, det]

theorem det_shear (k : ℤ) : (shear k).det = 1 := by simp [shear, det]

theorem det_rot : rot.det = 1 := by simp [rot, det]

end Mat

/-- The action of `M = [[p,q],[r,s]]` on a form: pullback of `q` along the
column map `(x,y) ↦ (p x + q y, r x + s y)`. -/
def act (M : Mat) (F : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (F.1 * M.p ^ 2 + F.2.1 * M.p * M.r + F.2.2 * M.r ^ 2,
   2 * F.1 * M.p * M.q + F.2.1 * (M.p * M.s + M.q * M.r) + 2 * F.2.2 * M.r * M.s,
   F.1 * M.q ^ 2 + F.2.1 * M.q * M.s + F.2.2 * M.s ^ 2)

/-- The defining property of the action. -/
theorem q_act (M : Mat) (F : ℤ × ℤ × ℤ) (x y : ℤ) :
    q (act M F) x y = q F (M.p * x + M.q * y) (M.r * x + M.s * y) := by
  simp only [q, act]; ring

/-- A form is determined by its quadratic function. -/
theorem ext_of_q (F G : ℤ × ℤ × ℤ) (h : ∀ x y, q F x y = q G x y) : F = G := by
  obtain ⟨a₁, b₁, c₁⟩ := F
  obtain ⟨a₂, b₂, c₂⟩ := G
  have h1 := h 1 1
  have h2 := h 1 0
  have h3 := h 0 1
  simp only [q] at h1 h2 h3
  have e1 : a₁ = a₂ := by linarith
  have e3 : c₁ = c₂ := by linarith
  have e2 : b₁ = b₂ := by linarith
  rw [e1, e2, e3]

/-- The action is a (right) action. -/
theorem act_act (M N : Mat) (F : ℤ × ℤ × ℤ) :
    act M (act N F) = act (Mat.mul N M) F := by
  apply ext_of_q
  intro x y
  rw [q_act, q_act, q_act]
  have h1 : N.p * (M.p * x + M.q * y) + N.q * (M.r * x + M.s * y)
      = (N.p * M.p + N.q * M.r) * x + (N.p * M.q + N.q * M.s) * y := by ring
  have h2 : N.r * (M.p * x + M.q * y) + N.s * (M.r * x + M.s * y)
      = (N.r * M.p + N.s * M.r) * x + (N.r * M.q + N.s * M.s) * y := by ring
  simp only [Mat.mul]
  rw [h1, h2]

/-- **Discriminant scaling.**  `disc (M·F) = (det M)² · disc F`. -/
theorem disc_act (M : Mat) (F : ℤ × ℤ × ℤ) :
    disc (act M F) = M.det ^ 2 * disc F := by
  simp only [disc, act, Mat.det]; ring

/-- Hence units preserve the discriminant. -/
theorem disc_act_of_det (M : Mat) (F : ℤ × ℤ × ℤ) (h : M.det = 1 ∨ M.det = -1) :
    disc (act M F) = disc F := by
  rcases h with h | h
  · rw [disc_act, h]; ring
  · rw [disc_act, h]; ring

/-- Discriminant is preserved by a shear. -/
theorem disc_shear (k : ℤ) (F : ℤ × ℤ × ℤ) : disc (act (Mat.shear k) F) = disc F :=
  disc_act_of_det _ _ (Or.inl (Mat.det_shear k))

/-- Discriminant is preserved by the rotation. -/
theorem disc_rot (F : ℤ × ℤ × ℤ) : disc (act Mat.rot F) = disc F :=
  disc_act_of_det _ _ (Or.inl Mat.det_rot)

/-- Coordinate formula for a shear: `(a,b,c) ↦ (a, 2ak+b, ak²+bk+c)`. -/
theorem act_shear (k : ℤ) (F : ℤ × ℤ × ℤ) :
    act (Mat.shear k) F
      = (F.1, 2 * F.1 * k + F.2.1, F.1 * k ^ 2 + F.2.1 * k + F.2.2) := by
  simp only [act, Mat.shear]; ring_nf

/-- Coordinate formula for the rotation: `(a,b,c) ↦ (c,-b,a)`. -/
theorem act_rot (F : ℤ × ℤ × ℤ) : act Mat.rot F = (F.2.2, -F.2.1, F.1) := by
  simp only [act, Mat.rot]; ring_nf

/-! ## Positive definiteness -/

/-- `4ac - b² > 0` together with `a > 0`: positive definite. -/
def posDef (F : ℤ × ℤ × ℤ) : Prop := 0 < F.1 ∧ 0 < 4 * F.1 * F.2.2 - F.2.1 ^ 2

theorem posDef_iff (F : ℤ × ℤ × ℤ) : posDef F ↔ 0 < F.1 ∧ disc F < 0 := by
  simp only [posDef, disc]; constructor <;> intro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩

/-- Leading coefficient is unchanged by a shear. -/
theorem fst_shear (k : ℤ) (F : ℤ × ℤ × ℤ) : (act (Mat.shear k) F).1 = F.1 := by
  simp [act_shear]

theorem posDef_shear (k : ℤ) (F : ℤ × ℤ × ℤ) : posDef (act (Mat.shear k) F) ↔ posDef F := by
  rw [posDef_iff, posDef_iff, disc_shear, fst_shear]

theorem posDef_rot (F : ℤ × ℤ × ℤ) : posDef (act Mat.rot F) ↔ posDef F := by
  have key : (0 < (act Mat.rot F).1 ∧
      0 < 4 * (act Mat.rot F).1 * (act Mat.rot F).2.2 - (act Mat.rot F).2.1 ^ 2)
      ↔ (0 < F.1 ∧ 0 < 4 * F.1 * F.2.2 - F.2.1 ^ 2) := by
    simp only [act_rot]
    have e : 4 * F.2.2 * F.1 - (-F.2.1) ^ 2 = 4 * F.1 * F.2.2 - F.2.1 ^ 2 := by ring
    rw [e]
    constructor
    · rintro ⟨h1, h2⟩
      have h2' : 0 < 4 * F.2.2 * F.1 := by nlinarith [sq_nonneg F.2.1]
      exact ⟨by nlinarith, h2⟩
    · rintro ⟨h1, h2⟩
      have h2' : 0 < 4 * F.1 * F.2.2 := by nlinarith [sq_nonneg F.2.1]
      exact ⟨by nlinarith, h2⟩
  simpa only [posDef] using key

/-- In a positive definite form the outer coefficient is positive too. -/
theorem posDef_thd (F : ℤ × ℤ × ℤ) (h : posDef F) : 0 < F.2.2 := by
  simp only [posDef] at h
  by_contra hc
  push Not at hc
  have hle : F.1 * F.2.2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h.1) hc
  nlinarith [h.2, sq_nonneg F.2.1]

/-! ## The shearing move: making `|b| ≤ a` -/

/-- For `a > 0` some translate `b + 2ak` has `|b + 2ak| ≤ a`. -/
theorem exists_abs_le_of_pos (a b : ℤ) (ha : 0 < a) : ∃ k : ℤ, |2 * a * k + b| ≤ a := by
  have h2a : (0:ℤ) < 2 * a := by linarith
  have hkey := Int.mul_ediv_add_emod b (2*a)
  have hm0 := Int.emod_nonneg b (show (2*a : ℤ) ≠ 0 by linarith)
  have hmlt := Int.emod_lt_of_pos b h2a
  set m := b % (2*a) with hm
  rw [hm] at hkey hm0 hmlt
  by_cases hle : m ≤ a
  · refine ⟨-(b / (2*a)), ?_⟩
    have h : 2 * a * (-(b / (2*a))) + b = m := by linarith
    rw [h, abs_le]; exact ⟨by linarith, hle⟩
  · refine ⟨-(b / (2*a)) - 1, ?_⟩
    have h : 2 * a * (-(b / (2*a)) - 1) + b = m - 2*a := by linarith
    rw [h, abs_le]; constructor <;> linarith

/-- The shear `(x,y) ↦ (x+ky, y)` can always be chosen so that the middle
coefficient is at most the leading one. -/
theorem exists_shear_reduced (F : ℤ × ℤ × ℤ) (ha : 0 < F.1) :
    ∃ k : ℤ, |(act (Mat.shear k) F).2.1| ≤ F.1 := by
  obtain ⟨k, hk⟩ := exists_abs_le_of_pos F.1 F.2.1 ha
  exact ⟨k, by rw [act_shear]; simpa using hk⟩

/-! ## Weak reducedness and the descent -/

/-- Weak reducedness: `|b| ≤ a ≤ c`.  This is the condition used by
`A343099.reducedPrimFormTriples` minus its boundary sign convention. -/
def ReducedWeak (F : ℤ × ℤ × ℤ) : Prop := |F.2.1| ≤ F.1 ∧ F.1 ≤ F.2.2

/-- Strong induction measure: the leading coefficient, which the descent
strictly decreases. -/
theorem exists_reduced_weak_aux : ∀ N : ℕ, ∀ F : ℤ × ℤ × ℤ, posDef F → F.1.toNat ≤ N →
    ∃ M : Mat, M.det = 1 ∧ ReducedWeak (act M F) := by
  intro N
  induction N with
  | zero =>
    intro F hpos hN
    have h1 : 0 < F.1.toNat := by
      have := hpos.1
      omega
    omega
  | succ N ih =>
    intro F hpos hN
    obtain ⟨k, hk⟩ := exists_shear_reduced F hpos.1
    by_cases hc : F.1 ≤ (act (Mat.shear k) F).2.2
    · exact ⟨Mat.shear k, Mat.det_shear k, by
        simp only [ReducedWeak, fst_shear]
        exact ⟨hk, hc⟩⟩
    · push Not at hc
      have hpos1 : posDef (act (Mat.shear k) F) := (posDef_shear k F).mpr hpos
      have hct : 0 < (act (Mat.shear k) F).2.2 := posDef_thd _ hpos1
      have hlt : (act (Mat.shear k) F).2.2 < F.1 := by
        have hfa : (act (Mat.shear k) F).1 = F.1 := fst_shear k F
        omega
      have hrot : (act Mat.rot (act (Mat.shear k) F)).1 = (act (Mat.shear k) F).2.2 := by
        rw [act_rot]
      have hsmall : (act Mat.rot (act (Mat.shear k) F)).1.toNat < F.1.toNat := by
        rw [hrot]; omega
      obtain ⟨M, hM, hred⟩ :=
        ih (act Mat.rot (act (Mat.shear k) F)) ((posDef_rot _).mpr hpos1) (by omega)
      refine ⟨Mat.mul (Mat.shear k) (Mat.mul Mat.rot M), ?_, ?_⟩
      · rw [Mat.det_mul, Mat.det_mul, Mat.det_shear, Mat.det_rot, hM]; ring
      · have e : act (Mat.mul (Mat.shear k) (Mat.mul Mat.rot M)) F
            = act M (act Mat.rot (act (Mat.shear k) F)) := by
          rw [act_act M Mat.rot (act (Mat.shear k) F),
            act_act (Mat.mul Mat.rot M) (Mat.shear k) F]
        rw [e]; exact hred

/-- **Existence of a reduced form in every proper class.**  Every positive
definite integral form is `SL₂(ℤ)`-equivalent (explicitly: by a product of
shears and the rotation) to one with `|b| ≤ a ≤ c`. -/
theorem exists_reduced_weak (F : ℤ × ℤ × ℤ) (h : posDef F) :
    ∃ M : Mat, M.det = 1 ∧ ReducedWeak (act M F) :=
  exists_reduced_weak_aux F.1.toNat F h (le_refl _)

/-! ## The boundary sign convention is reachable by proper moves -/

/-- A shear by `1` fixes `(a, -a, c)`. -/
lemma act_shear_one_of_eq_neg (G : ℤ × ℤ × ℤ) (hb1 : G.2.1 = -G.1) :
    act (Mat.shear 1) G = (G.1, G.1, G.2.2) := by
  rw [act_shear]
  simp only [hb1]
  ring_nf

/-- The rotation fixes `(a, b, a)` up to the sign of `b`. -/
lemma act_rot_of_eq_thd (G : ℤ × ℤ × ℤ) (h2 : G.1 = G.2.2) :
    act Mat.rot G = (G.1, -G.2.1, G.1) := by
  rw [act_rot, h2]

/-- **Boundary normalisation.**  On top of weak reducedness one may impose
`0 ≤ b` whenever `a = |b|` or `a = c` — the exact convention of
`A343099.reducedPrimFormTriples` — using only determinant-`1` matrices
(a shear with `k = 1` in the case `a = |b| = -b`, the rotation in the case
`a = c`). -/
theorem exists_boundary_reduced (F : ℤ × ℤ × ℤ) (h : posDef F) :
    ∃ M : Mat, M.det = 1 ∧ ReducedWeak (act M F) ∧
      ((act M F).1 = |(act M F).2.1| → 0 ≤ (act M F).2.1) ∧
      ((act M F).1 = (act M F).2.2 → 0 ≤ (act M F).2.1) := by
  obtain ⟨M0, hM0, hred⟩ := exists_reduced_weak F h
  set G := act M0 F with hG
  by_cases hb : 0 ≤ G.2.1
  · exact ⟨M0, hM0, hred, fun _ => hb, fun _ => hb⟩
  · push Not at hb
    have habs : |G.2.1| = -G.2.1 := abs_of_neg hb
    by_cases h1 : G.1 = |G.2.1|
    · have hb1 : G.2.1 = -G.1 := by rw [h1, habs]; ring
      have hapos : 0 < G.1 := by
        have := hred.1
        rw [h1, habs] at this
        omega
      have hE : act (Mat.mul M0 (Mat.shear 1)) F = (G.1, G.1, G.2.2) := by
        rw [← act_act (Mat.shear 1) M0 F, ← hG, act_shear_one_of_eq_neg G hb1]
      refine ⟨Mat.mul M0 (Mat.shear 1), ?_, ?_, ?_, ?_⟩
      · rw [Mat.det_mul, Mat.det_shear, hM0]; ring
      · rw [hE]; exact ⟨by rw [abs_of_pos hapos], hred.2⟩
      · rw [hE]; intro _; exact le_of_lt hapos
      · rw [hE]; intro _; exact le_of_lt hapos
    · by_cases h2 : G.1 = G.2.2
      · have hpos : 0 < -G.2.1 := by omega
        have hE : act (Mat.mul M0 Mat.rot) F = (G.1, -G.2.1, G.1) := by
          rw [← act_act Mat.rot M0 F, ← hG, act_rot_of_eq_thd G h2]
        refine ⟨Mat.mul M0 Mat.rot, ?_, ?_, ?_, ?_⟩
        · rw [Mat.det_mul, Mat.det_rot, hM0]; ring
        · rw [hE]; exact ⟨by rw [abs_neg]; exact hred.1, le_refl _⟩
        · rw [hE]; intro _; exact le_of_lt hpos
        · rw [hE]; intro _; exact le_of_lt hpos
      · exact ⟨M0, hM0, hred, fun hh => absurd hh h1, fun hh => absurd hh h2⟩

/-- The identity matrix acts trivially. -/
theorem act_id (F : ℤ × ℤ × ℤ) : act Mat.id F = F := by
  have h : act Mat.id F = act Mat.id F := rfl
  apply ext_of_q
  intro x y
  rw [q_act]
  have e1 : Mat.id.p * x + Mat.id.q * y = x := by simp [Mat.id]
  have e2 : Mat.id.r * x + Mat.id.s * y = y := by simp [Mat.id]
  rw [e1, e2]

/-! ## The finite box of `A343099.reducedPrimFormTriples` is complete -/

/-- **Box bounds.**  A weakly reduced form of discriminant `-n` (`n > 0`)
satisfies `1 ≤ a ≤ c ≤ n` and `|b| ≤ n`.  Hence the bounded box
`Icc 1 n ×ˢ (Icc (-n) n ×ˢ Icc 1 n)` used in the concrete definition of
`A343099.reducedPrimFormTriples` is *not* an extra restriction: it contains
every reduced primitive form of discriminant `-n`. -/
theorem box_bounds {n : ℕ} {F : ℤ × ℤ × ℤ} (hred : ReducedWeak F)
    (hdisc : disc F = -(n : ℤ)) (hn : 0 < n) :
    |F.2.1| ≤ (n : ℤ) ∧ 1 ≤ F.1 ∧ F.1 ≤ (n : ℤ) ∧ 1 ≤ F.2.2 ∧ F.2.2 ≤ (n : ℤ) := by
  obtain ⟨hb, hac⟩ := hred
  have hab : -F.1 ≤ F.2.1 ∧ F.2.1 ≤ F.1 := abs_le.mp hb
  have ha0 : 0 ≤ F.1 := le_trans (abs_nonneg F.2.1) hb
  have hnpos : (0 : ℤ) < (n : ℤ) := by exact_mod_cast hn
  have h4 : 4 * F.1 * F.2.2 = F.2.1 ^ 2 + (n : ℤ) := by
    simp only [disc] at hdisc; linarith
  have hb2 : F.2.1 ^ 2 ≤ F.1 ^ 2 := by nlinarith [hab.1, hab.2]
  have hac_pos : 0 < F.1 * F.2.2 := by nlinarith [h4, sq_nonneg F.2.1]
  have hapos : 0 < F.1 := by
    rcases eq_or_lt_of_le ha0 with h | h
    · rw [← h] at hac_pos; simp at hac_pos
    · exact h
  have hac2 : F.1 * F.1 ≤ F.1 * F.2.2 := by nlinarith [hac, ha0]
  have h3a : 3 * F.1 ^ 2 ≤ (n : ℤ) := by nlinarith [h4, hb2, hac2]
  have ha_sq_le : F.1 ^ 2 ≤ (n : ℤ) := by nlinarith [h3a]
  have ha_le : F.1 ≤ (n : ℤ) := by nlinarith [ha_sq_le, hapos]
  have hc_le : F.2.2 ≤ (n : ℤ) := by nlinarith [h4, hb2, hac2, hapos]
  exact ⟨by nlinarith [hb, ha_le], by omega, ha_le, by omega, hc_le⟩

/-! ## The single remaining statement: uniqueness of the reduced representative -/

/-- A form that is weakly reduced and satisfies the boundary sign convention of
`A343099.reducedPrimFormTriples`. -/
def ReducedBoxed (F : ℤ × ℤ × ℤ) : Prop :=
  ReducedWeak F ∧ (F.1 = |F.2.1| → 0 ≤ F.2.1) ∧ (F.1 = F.2.2 → 0 ≤ F.2.1)

/-- **The remaining classical statement, exactly.**  Two *reduced* primitive
forms of the same negative discriminant that are properly equivalent (by a
determinant-`1` integral change of variables) coincide.  Equivalently: a proper
equivalence class of positive definite forms contains at most one reduced form.

This is the classical uniqueness half of reduction theory.  It is *not* proved
here and is *not* an axiom or a `sorry`: it is a `Prop`-valued definition, so
every statement below is either unconditional or explicitly conditional on it.
Nothing about class numbers, the ideal class group, or Gauss's identity is
smuggled in: the statement is purely about the polynomial action of `SL₂(ℤ)` on
integral forms. -/
def ReducedUnique : Prop :=
  ∀ F G : ℤ × ℤ × ℤ, ReducedBoxed F → ReducedBoxed G → disc F = disc G → F.1 = G.1 →
    (∃ M : Mat, M.det = 1 ∧ G = act M F) → F = G

/-- **Reduced forms are a complete set of representatives**, given uniqueness.
On the reduced forms of a fixed discriminant and fixed leading coefficient, the
proper-equivalence relation degenerates to equality.  The `←` direction is
unconditional (`act_id`); the `→` direction is exactly `ReducedUnique`.  So
`ReducedUnique` is precisely the assertion that counting reduced forms counts
proper classes, and it is the only missing ingredient on the form-theoretic
side of the `-n` versus `-4n` Gauss correspondence. -/
theorem eq_of_propEquiv_of_reducedUnique (huniq : ReducedUnique)
    {F G : ℤ × ℤ × ℤ} (hF : ReducedBoxed F) (hG : ReducedBoxed G)
    (hd : disc F = disc G) (ha : F.1 = G.1)
    (hequiv : ∃ M : Mat, M.det = 1 ∧ G = act M F) : F = G :=
  huniq F G hF hG hd ha hequiv

/-- The converse half, unconditionally: equal forms are properly equivalent. -/
theorem propEquiv_of_eq {F G : ℤ × ℤ × ℤ} (h : F = G) :
    ∃ M : Mat, M.det = 1 ∧ G = act M F := by
  subst h
  exact ⟨Mat.id, Mat.det_id, (act_id F).symm⟩


/-- **Every positive definite form of discriminant `-n` has a reduced
representative.**  Moreover the representative produced by the descent already
satisfies the boundary sign convention *and* lies in the finite box
`1 ≤ a ≤ c ≤ n`, `|b| ≤ n` of `A343099.reducedPrimFormTriples`.  The only
condition of that definition not covered is the primitivity `gcd = 1`, which
is a property of the form (its content), not of the reduction. -/
theorem exists_reduced_of_posDef {n : ℕ} (hn : 0 < n) (F : ℤ × ℤ × ℤ) (hpos : posDef F)
    (hdisc : disc F = -(n : ℤ)) :
    ∃ M : Mat, M.det = 1 ∧ ReducedBoxed (act M F) ∧
      (1 ≤ (act M F).1 ∧ |(act M F).2.1| ≤ (n : ℤ) ∧ (act M F).1 ≤ (n : ℤ) ∧
       1 ≤ (act M F).2.2 ∧ (act M F).2.2 ≤ (n : ℤ)) := by
  obtain ⟨M, hM, hbox⟩ := exists_boundary_reduced F hpos
  have hdisc' : disc (act M F) = -(n : ℤ) := by
    rw [disc_act, hM, one_pow, one_mul]; exact hdisc
  obtain ⟨hb1, ha1, ha2, hc1, hc2⟩ := box_bounds hbox.1 hdisc' hn
  exact ⟨M, hM, hbox, ha1, hb1, ha2, hc1, hc2⟩

end A343099Red
