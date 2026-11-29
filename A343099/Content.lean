/-
# A343099 / direction (B): content invariance under the form action

`A343099Red.act M F` is the pullback of the quadratic function of `F` along the
column map of the integral `2 × 2` matrix `M` (`A343099/Reduction.lean`).

Here we prove that the *content* `gcd(a,b,c)` of a form is invariant under every
integral matrix of determinant `±1`.  The mechanism: a positive integer `d`
divides all three coefficients of `F` exactly when it divides all three
coefficients of `M·F`, and for `det M = ±1` the matrix is invertible over `ℤ`,
so the set of common divisors is unchanged.

Main results:
* `content_act_eq` : the content is preserved;
* `primitive_act_iff` : primitivity is preserved (both directions).
-/
import A343099.Reduction

namespace A343099Red

/-! ## Common divisors of the coefficients -/

/-- The content of a form, as a natural number. -/
def content (F : ℤ × ℤ × ℤ) : ℕ := F.1.gcd (F.2.1.gcd F.2.2)

lemma content_eq_natAbs_gcd (F : ℤ × ℤ × ℤ) :
    content F = F.1.natAbs.gcd (F.2.1.natAbs.gcd F.2.2.natAbs) := by
  rw [content, Int.gcd_eq_natAbs_gcd_natAbs, Int.gcd_eq_natAbs_gcd_natAbs,
    Int.natAbs_natCast]

/-- The content divides each coefficient. -/
lemma content_dvd (F : ℤ × ℤ × ℤ) :
    ((content F : ℕ) : ℤ) ∣ F.1 ∧ ((content F : ℕ) : ℤ) ∣ F.2.1 ∧
      ((content F : ℕ) : ℤ) ∣ F.2.2 :=
  ⟨Int.gcd_dvd_left _ _, Int.dvd_trans (Int.gcd_dvd_right _ _) (Int.gcd_dvd_left _ _),
    Int.dvd_trans (Int.gcd_dvd_right _ _) (Int.gcd_dvd_right _ _)⟩

/-- If `d` divides the three coefficients of `F`, it divides the three
coefficients of `M·F` (each one is a `ℤ`-linear combination). -/
theorem dvd_act_of_dvd (M : Mat) (F : ℤ × ℤ × ℤ) {d : ℤ}
    (h1 : d ∣ F.1) (h2 : d ∣ F.2.1) (h3 : d ∣ F.2.2) :
    d ∣ (act M F).1 ∧ d ∣ (act M F).2.1 ∧ d ∣ (act M F).2.2 := by
  obtain ⟨k1, hk1⟩ := h1
  obtain ⟨k2, hk2⟩ := h2
  obtain ⟨k3, hk3⟩ := h3
  refine ⟨⟨k1 * M.p ^ 2 + k2 * (M.p * M.r) + k3 * M.r ^ 2, ?_⟩,
          ⟨2 * k1 * M.p * M.q + k2 * (M.p * M.s + M.q * M.r) + 2 * k3 * M.r * M.s, ?_⟩,
          ⟨k1 * M.q ^ 2 + k2 * (M.q * M.s) + k3 * M.s ^ 2, ?_⟩⟩
  · simp only [act, hk1, hk2, hk3]; ring
  · simp only [act, hk1, hk2, hk3]; ring
  · simp only [act, hk1, hk2, hk3]; ring

/-- The inverse of a unimodular integral matrix, with the determinant absorbed
into the adjugate so that the entries stay integral. -/
def inv (M : Mat) : Mat := ⟨M.det * M.s, -(M.det * M.q), -(M.det * M.r), M.det * M.p⟩

/-- `M · M⁻¹ = 1` for a unimodular matrix. -/
theorem mul_inv (M : Mat) (hM : M.det = 1 ∨ M.det = -1) : Mat.mul M (inv M) = Mat.id := by
  have hd : M.p * M.s - M.q * M.r = 1 ∨ M.p * M.s - M.q * M.r = -1 := hM
  rcases hd with hd | hd
  · refine Mat.mk.injEq .. |>.mpr ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [inv, Mat.det, hd] <;> nlinarith [hd]
  · refine Mat.mk.injEq .. |>.mpr ⟨?_, ?_, ?_, ?_⟩ <;>
      simp only [inv, Mat.det, hd] <;> nlinarith [hd]

/-- **Content invariance.**  Every unimodular integral matrix preserves the
content `gcd(a,b,c)` of a form. -/
theorem content_act_eq (M : Mat) (F : ℤ × ℤ × ℤ) (hM : M.det = 1 ∨ M.det = -1) :
    content (act M F) = content F := by
  have key : ∀ d : ℤ, (d ∣ (act M F).1 ∧ d ∣ (act M F).2.1 ∧ d ∣ (act M F).2.2) ↔
      (d ∣ F.1 ∧ d ∣ F.2.1 ∧ d ∣ F.2.2) := by
    intro d
    constructor
    · intro ⟨h1, h2, h3⟩
      have h' := dvd_act_of_dvd (inv M) (act M F) h1 h2 h3
      rw [act_act, mul_inv M hM, act_id] at h'
      exact h'
    · rintro ⟨h1, h2, h3⟩
      exact dvd_act_of_dvd M F h1 h2 h3
  have h1 : content F ∣ content (act M F) := by
    obtain ⟨h1, h2, h3⟩ := content_dvd F
    obtain ⟨g1, g2, g3⟩ := (key (content F : ℤ)).mpr ⟨h1, h2, h3⟩
    refine Int.natCast_dvd_natCast.mp ?_
    simp only [content]
    rw [Int.dvd_coe_gcd_iff]
    exact ⟨g1, by rw [Int.dvd_coe_gcd_iff]; exact ⟨g2, g3⟩⟩
  have h2 : content (act M F) ∣ content F := by
    obtain ⟨h1, h2, h3⟩ := content_dvd (act M F)
    obtain ⟨g1, g2, g3⟩ := (key (content (act M F) : ℤ)).mp ⟨h1, h2, h3⟩
    refine Int.natCast_dvd_natCast.mp ?_
    simp only [content]
    rw [Int.dvd_coe_gcd_iff]
    exact ⟨g1, by rw [Int.dvd_coe_gcd_iff]; exact ⟨g2, g3⟩⟩
  exact Nat.dvd_antisymm h2 h1

/-- **Primitivity is invariant** under unimodular integral changes of variable. -/
theorem primitive_act_iff (M : Mat) (F : ℤ × ℤ × ℤ) (hM : M.det = 1 ∨ M.det = -1) :
    content (act M F) = 1 ↔ content F = 1 := by
  rw [content_act_eq M F hM]

end A343099Red
