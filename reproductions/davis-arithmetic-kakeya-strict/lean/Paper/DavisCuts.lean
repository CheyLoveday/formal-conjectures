import Mathlib

/-!
# Exact finite algebra in Davis's cuts (source `strict.md`, Section 2)

This file does **not** formalize entropy, extremal sequences, or the passage to
limits. Those appear only as explicit real-inequality hypotheses. The lemmas
below check the algebra after those passages to the limit.

Source: `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md`,
lines 81--157 and 286--298, pinned by the task to upstream commit
`77db719ac21bf1eb4dfcf9634c3c79864dc99934`.

Toolchain used: Lean 4.35.0 (the repository pin, 4.33.1, is different).
-/

namespace Davis

/-- The cubic in the statement of Davis's theorem. -/
def cubic (x : ℝ) : ℝ := x ^ 3 - 4 * x + 2

/-- The displayed formula defining `z₀` after the first cut. -/
noncomputable def z0 (h q : ℝ) : ℝ := (h * q - 2 * h + 1) / (h - 1)

/-- The displayed upper bound in (5), with `ρ = 2-q`. -/
noncomputable def cutUpper (h q : ℝ) : ℝ :=
  h - cubic h / (h - 1) ^ 2 - h ^ 2 / (h - 1) ^ 2 * (2 - q)

/-- The displayed `b` in (7). -/
noncomputable def fiberExponent (h : ℝ) : ℝ := 1 + 1 / (h - 1) - h

/-- Exact rearrangement of the limiting first-cut inequality. -/
lemma le_z0_of_first_cut {h q z : ℝ} (hh : 1 < h)
    (hcut : 2 * h - 1 - z ≤ h * (q - z)) : z ≤ z0 h q := by
  apply (le_div_iff₀ (sub_pos.mpr hh)).2
  nlinarith

/-- Exact rearrangement of the limiting second-cut inequality before
substituting the first-cut formula. -/
lemma second_cut_raw {h z y : ℝ} (hh : 1 < h)
    (hcut : 3 * h - 2 - y ≤ h * (1 + z - y)) :
    y ≤ h * z / (h - 1) - 2 := by
  rw [le_sub_iff_add_le]
  apply (le_div_iff₀ (sub_pos.mpr hh)).2
  nlinarith

/-- Substitution of (4) into the limiting second cut gives exactly the upper
bound printed in (5). -/
lemma le_cutUpper_of_second_cut {h q y : ℝ} (hh : 1 < h)
    (hcut : 3 * h - 2 - y ≤ h * (1 + z0 h q - y)) :
    y ≤ cutUpper h q := by
  have hz : (h - 1) ≠ 0 := ne_of_gt (sub_pos.mpr hh)
  have hraw := second_cut_raw hh hcut
  have hid : h * z0 h q / (h - 1) - 2 = cutUpper h q := by
    dsimp [z0, cutUpper, cubic]
    field_simp
    ring
  rwa [hid] at hraw

/-- At `q=2`, the first-cut bound is `1/(h-1)`, with no cubic needed. -/
lemma z0_at_q_two {h : ℝ} (hh : 1 < h) : z0 h 2 = 1 / (h - 1) := by
  have hz : (h - 1) ≠ 0 := ne_of_gt (sub_pos.mpr hh)
  dsimp [z0]
  field_simp
  ring

/-- The identity `b=a/h` in (7) is exactly the cubic identity. -/
lemma fiberExponent_eq_div_of_cubic {h : ℝ} (hh : 1 < h)
    (hc : cubic h = 0) : fiberExponent h = (2 * h - 2) / h := by
  have hz : (h - 1) ≠ 0 := ne_of_gt (sub_pos.mpr hh)
  have h0 : h ≠ 0 := ne_of_gt (lt_trans zero_lt_one hh)
  dsimp [fiberExponent, cubic] at *
  field_simp
  nlinarith

/-- Equivalent exact residual identity, useful for an independent audit:
`b-a/h = -cubic(h)/(h(h-1))`. -/
lemma fiberExponent_sub_div (h : ℝ) :
    fiberExponent h - (2 * h - 2) / h = -cubic h / (h * (h - 1)) := by
  by_cases h0 : h = 0
  · subst h
    norm_num [fiberExponent, cubic]
  by_cases h1 : h = 1
  · subst h
    norm_num [fiberExponent, cubic]
  have h0' : h ≠ 0 := h0
  have h1' : h - 1 ≠ 0 := sub_ne_zero.mpr h1
  dsimp [fiberExponent, cubic]
  field_simp
  ring

/-- On the stated range `1<h<2`, all exponents used in the conditional lifting
have the expected signs: `0<a<h`, `0<b<1`, and `a=b*h`. -/
lemma lifting_exponent_bounds {h : ℝ} (hh : 1 < h) (hh2 : h < 2)
    (hc : cubic h = 0) :
    0 < 2 * h - 2 ∧ 2 * h - 2 < h ∧
      0 < fiberExponent h ∧ fiberExponent h < 1 ∧
      2 * h - 2 = fiberExponent h * h := by
  have hb : fiberExponent h = (2 * h - 2) / h :=
    fiberExponent_eq_div_of_cubic hh hc
  have hpos : 0 < h := lt_trans zero_lt_one hh
  have ha : 0 < 2 * h - 2 := by linarith
  have ha' : 2 * h - 2 < h := by linarith
  have hbpos : 0 < fiberExponent h := by
    rw [hb]
    exact div_pos ha hpos
  have hble : fiberExponent h < 1 := by
    rw [hb]
    exact (div_lt_one hpos).2 ha'
  have hba : 2 * h - 2 = fiberExponent h * h := by
    rw [hb]
    field_simp
  exact ⟨ha, ha', hbpos, hble, hba⟩

/-- The cubic is nonnegative at and to the right of any root `α>1`.
The proof uses only the root identity and the order, not decimals. -/
lemma cubic_nonneg_of_ge_root {α h : ℝ} (ha : 1 < α) (hh : α ≤ h)
    (hc : cubic α = 0) : 0 ≤ cubic h := by
  have ha0 : 0 < α := lt_trans zero_lt_one ha
  have hh0 : 0 < h := lt_of_lt_of_le ha0 hh
  have hcoefα : 0 < 3 * α ^ 2 - 4 := by
    by_contra hn
    have hsq : α ^ 2 ≤ 4 / 3 := by nlinarith
    have hmul := mul_le_mul_of_nonneg_left hsq (le_of_lt ha0)
    dsimp [cubic] at hc
    nlinarith
  have hsq : 0 ≤ (h - α) * (h + α) :=
    mul_nonneg (sub_nonneg.mpr hh) (add_nonneg (le_of_lt hh0) (le_of_lt ha0))
  have hcross : 0 ≤ α * (h - α) :=
    mul_nonneg (le_of_lt ha0) (sub_nonneg.mpr hh)
  have hcoef : 0 < h ^ 2 + α * h + α ^ 2 - 4 := by nlinarith
  have hfac : cubic h = (h - α) * (h ^ 2 + α * h + α ^ 2 - 4) := by
    calc
      cubic h = cubic h - cubic α := by rw [hc]; ring
      _ = (h - α) * (h ^ 2 + α * h + α ^ 2 - 4) := by
        dsimp [cubic]
        ring
  rw [hfac]
  exact mul_nonneg (sub_nonneg.mpr hh) (le_of_lt hcoef)

/-- The root above one is strictly below `12/7`. This proves the numerical
comparison in Section 5 without any floating-point approximation. -/
lemma root_lt_twelve_sevenths {α : ℝ} (ha : 1 < α) (hc : cubic α = 0) :
    α < 12 / 7 := by
  by_contra hn
  have hge : (12 / 7 : ℝ) ≤ α := le_of_not_gt hn
  have hc0 : (0 : ℝ) < 12 / 7 := by norm_num
  have ha0 : 0 < α := lt_trans zero_lt_one ha
  have hsq : 0 ≤ (α - 12 / 7) * (α + 12 / 7) :=
    mul_nonneg (sub_nonneg.mpr hge) (add_nonneg (le_of_lt ha0) (le_of_lt hc0))
  have hcross : 0 ≤ (12 / 7 : ℝ) * (α - 12 / 7) :=
    mul_nonneg (le_of_lt hc0) (sub_nonneg.mpr hge)
  have hcoef : 0 < α ^ 2 + α * (12 / 7) + (12 / 7) ^ 2 - 4 := by
    nlinarith
  have hval : cubic (12 / 7 : ℝ) = 62 / 343 := by
    norm_num [cubic]
  have hfac : cubic α = cubic (12 / 7 : ℝ) +
      (α - 12 / 7) * (α ^ 2 + α * (12 / 7) + (12 / 7) ^ 2 - 4) := by
    dsimp [cubic]
    ring
  have hnonneg : 0 ≤ (α - 12 / 7) *
      (α ^ 2 + α * (12 / 7) + (12 / 7) ^ 2 - 4) :=
    mul_nonneg (sub_nonneg.mpr hge) (le_of_lt hcoef)
  rw [hfac, hval] at hc
  norm_num at hc
  nlinarith

/-- Every real root above one is also above `3/2`. This implies `a-1>0`
at the endpoint, a sign needed for the fiber exponents in Section 4. -/
lemma root_gt_three_halves {α : ℝ} (ha : 1 < α) (hc : cubic α = 0) :
    3 / 2 < α := by
  by_contra hn
  have hle : α ≤ 3 / 2 := le_of_not_gt hn
  have hc0 : (1 : ℝ) < 3 / 2 := by norm_num
  have hsq : 0 ≤ (3 / 2 - α) * (3 / 2 + α) :=
    mul_nonneg (sub_nonneg.mpr hle)
      (add_nonneg (by norm_num) (le_trans zero_le_one (le_of_lt ha)))
  have hcross : 0 ≤ (3 / 2 : ℝ) * (3 / 2 - α) :=
    mul_nonneg (by norm_num) (sub_nonneg.mpr hle)
  have hcoef : 0 < α ^ 2 + α * (3 / 2) + (3 / 2) ^ 2 - 4 := by
    nlinarith
  have hval : cubic (3 / 2 : ℝ) = -5 / 8 := by norm_num [cubic]
  have hfac : cubic α = cubic (3 / 2 : ℝ) +
      (α - 3 / 2) * (α ^ 2 + α * (3 / 2) + (3 / 2) ^ 2 - 4) := by
    dsimp [cubic]
    ring
  have hnonpos : (α - 3 / 2) *
      (α ^ 2 + α * (3 / 2) + (3 / 2) ^ 2 - 4) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle) (le_of_lt hcoef)
  rw [hfac, hval] at hc
  norm_num at hc
  nlinarith

/-- **Saturation step (5).** All entropy and limit content is in the two
explicit hypotheses `hylow` and `hcut`; the conclusion is the exact algebraic
saturation asserted at `strict.md:125`.

`hylow` is the lower bound in (5), using `x_u,x_v≤1`.
`hcut` is the limiting second application of (2), after substituting (4).
-/
theorem saturation {α h q y xu xv : ℝ}
    (ha : 1 < α) (hcα : cubic α = 0) (hh : α ≤ h)
    (hq : q ≤ 2) (hxu : xu ≤ 1) (hxv : xv ≤ 1)
    (hylow : h + q - xu - xv ≤ y)
    (hcut : 3 * h - 2 - y ≤ h * (1 + z0 h q - y)) :
    h = α ∧ q = 2 ∧ y = h := by
  have hh1 : 1 < h := lt_of_lt_of_le ha hh
  have hD : 0 < (h - 1) ^ 2 := sq_pos_of_pos (sub_pos.mpr hh1)
  have hρ : 0 ≤ 2 - q := sub_nonneg.mpr hq
  have hyup : y ≤ cutUpper h q := le_cutUpper_of_second_cut hh1 hcut
  have hylo : h - (2 - q) ≤ y := by nlinarith
  have huv : h - (2 - q) ≤ cutUpper h q := le_trans hylo hyup
  have hmul := mul_le_mul_of_nonneg_left huv (le_of_lt hD)
  have hDne : (h - 1) ^ 2 ≠ 0 := ne_of_gt hD
  have hid : (cutUpper h q - (h - (2 - q))) * (h - 1) ^ 2 =
      -cubic h + (1 - 2 * h) * (2 - q) := by
    dsimp [cutUpper]
    field_simp
    ring
  have hnonneg : 0 ≤ (cutUpper h q - (h - (2 - q))) * (h - 1) ^ 2 :=
    mul_nonneg (sub_nonneg.mpr huv) (le_of_lt hD)
  rw [hid] at hnonneg
  have hcubic : 0 ≤ cubic h := cubic_nonneg_of_ge_root ha hh hcα
  have hrhs : (1 - 2 * h) * (2 - q) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by nlinarith) hρ
  have hc0 : cubic h = 0 := by nlinarith
  have hr0 : (1 - 2 * h) * (2 - q) = 0 := by nlinarith
  have hρ0 : 2 - q = 0 := by
    have hfac : (1 - 2 * h) ≠ 0 := by nlinarith
    exact (mul_eq_zero.mp hr0).resolve_left hfac
  have hq2 : q = 2 := by linarith
  have hfac : cubic h = (h - α) * (h ^ 2 + α * h + α ^ 2 - 4) := by
    calc
      cubic h = cubic h - cubic α := by rw [hcα]; ring
      _ = (h - α) * (h ^ 2 + α * h + α ^ 2 - 4) := by
        dsimp [cubic]
        ring
  have hcoefα : 0 < 3 * α ^ 2 - 4 := by
    have ha0 : 0 < α := lt_trans zero_lt_one ha
    by_contra hn
    have hsq : α ^ 2 ≤ 4 / 3 := by nlinarith
    have hmulα := mul_le_mul_of_nonneg_left hsq (le_of_lt ha0)
    dsimp [cubic] at hcα
    nlinarith
  have hh0 : 0 < h := lt_trans zero_lt_one hh1
  have ha0 : 0 < α := lt_trans zero_lt_one ha
  have hsq : 0 ≤ (h - α) * (h + α) :=
    mul_nonneg (sub_nonneg.mpr hh) (add_nonneg (le_of_lt hh0) (le_of_lt ha0))
  have hcross : 0 ≤ α * (h - α) :=
    mul_nonneg (le_of_lt ha0) (sub_nonneg.mpr hh)
  have hcoef : 0 < h ^ 2 + α * h + α ^ 2 - 4 := by nlinarith
  have hhα : h = α := by
    rw [hfac] at hc0
    have hz := mul_eq_zero.mp hc0
    rcases hz with hz | hz
    · linarith
    · exfalso
      have : h ^ 2 + α * h + α ^ 2 - 4 = 0 := by linarith
      linarith
  subst h
  subst q
  have hylo' : α ≤ y := by nlinarith
  have hyup' : y ≤ α := by
    simpa [cutUpper, hc0] using hyup
  exact ⟨rfl, rfl, le_antisymm hyup' hylo'⟩

/-- At `q=2`, joint entropy at least two and both marginal entropies at most
one force both marginals to be one. This is the `x_u=x_v=1` assertion at
`strict.md:125`, stated here after taking limits. -/
lemma projections_eq_one_of_joint_two {xu xv : ℝ}
    (hxu : xu ≤ 1) (hxv : xv ≤ 1) (hjoint : 2 ≤ xu + xv) :
    xu = 1 ∧ xv = 1 := by
  constructor <;> nlinarith

/-- The upper side of the last application of (2) is exactly `a=2h-2` at the
saturated endpoint. -/
lemma last_cut_upper_at_endpoint {h : ℝ} (hh : 1 < h) (hc : cubic h = 0) :
    h * (1 + z0 h 2 - h) = 2 * h - 2 := by
  rw [z0_at_q_two hh]
  have hid : 1 + 1 / (h - 1) - h = (2 * h - 2) / h :=
    fiberExponent_eq_div_of_cubic hh hc
  change h * (fiberExponent h) = 2 * h - 2
  rw [fiberExponent_eq_div_of_cubic hh hc]
  have h0 : h ≠ 0 := ne_of_gt (lt_trans zero_lt_one hh)
  field_simp

/-- Reconstruction of `x_s=1` at `strict.md:125`. The exact expression for
`H(A|Y)` is `hA`; the other hypothesis is the last limiting application of (2).
No appeal to an unexamined “equality case” is needed. -/
lemma xs_eq_one_at_endpoint {h xs xv y hA : ℝ}
    (hh : 1 < h) (hc : cubic h = 0) (hxs : xs ≤ 1)
    (hxv : xv = 1) (hy : y = h)
    (hAexpr : hA = 3 * h - xs - xv - y)
    (hAupper : hA ≤ h * (1 + z0 h 2 - y)) : xs = 1 := by
  rw [hy, last_cut_upper_at_endpoint hh hc] at hAupper
  rw [hxv, hy] at hAexpr
  nlinarith

/-- The final line of (7) is exactly the joint entropy bound after `q=2` and
`y=h`; its right side is definitionally Davis's `b`. -/
lemma conditional_fiber_le_endpoint {h c : ℝ} (hh : 1 < h)
    (hc : c ≤ 1 + z0 h 2 - h) : c ≤ fiberExponent h := by
  rw [z0_at_q_two hh] at hc
  exact hc

/-- The final interpolation inequality is incompatible with the saturated
endpoint. Its sole interpolation premise is `5h≤6a`, `a=2h-2`. -/
theorem interpolation_contradiction {α h : ℝ}
    (ha : 1 < α) (hcα : cubic α = 0) (hhα : h = α)
    (hinterp : 5 * h ≤ 6 * (2 * h - 2)) : False := by
  have halt := root_lt_twelve_sevenths ha hcα
  subst h
  nlinarith

/-- A convenient single conditional theorem: exact limiting cut inequalities,
projection entropy bounds and the final interpolation inequality cannot all
hold under `h≥α`. -/
theorem no_endpoint_under_finite_premises {α h q y xu xv : ℝ}
    (ha : 1 < α) (hcα : cubic α = 0) (hh : α ≤ h)
    (hq : q ≤ 2) (hxu : xu ≤ 1) (hxv : xv ≤ 1)
    (hylow : h + q - xu - xv ≤ y)
    (hcut : 3 * h - 2 - y ≤ h * (1 + z0 h q - y))
    (hinterp : 5 * h ≤ 6 * (2 * h - 2)) : False := by
  obtain ⟨hhα, hq2, hy⟩ := saturation ha hcα hh hq hxu hxv hylow hcut
  exact interpolation_contradiction ha hcα hhα hinterp

end Davis

#print axioms Davis.saturation
#print axioms Davis.no_endpoint_under_finite_premises
#print axioms Davis.root_lt_twelve_sevenths
#print axioms Davis.fiberExponent_eq_div_of_cubic
#print axioms Davis.xs_eq_one_at_endpoint
#print axioms Davis.last_cut_upper_at_endpoint
