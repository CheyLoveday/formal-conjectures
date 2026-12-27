import Mathlib

/-!
Exact scalar controls for the below-cubic interpolation interface.

No graph theorem, entropy inequality, or projection strengthening is assumed or proved.
The main result identifies exactly when some finite interpolation arity can give a
strict margin, and records the losses in the saturated branch `a = 2h - 2`.
-/

namespace BelowCubic

noncomputable section

open scoped BigOperators

/-- The cubic in Davis's endpoint proof. -/
def F (h : ℝ) : ℝ := h ^ 3 - 4 * h + 2

/-- Conditional size exponent in the independently saturated branch. -/
def a (h : ℝ) : ℝ := 2 * h - 2

/-- Source projection cap in the same branch. -/
def b (h : ℝ) : ℝ := h * (2 - h) / (h - 1)

/-- Finer projection cap requested by repair (A). -/
def c (h : ℝ) : ℝ := a h / h

lemma hb_sub_a {h : ℝ} (hh : h ≠ 1) :
    h * b h - a h = -F h / (h - 1) := by
  dsimp [a, b, F]
  field_simp [sub_ne_zero.mpr hh]
  ring

lemma b_sub_c {h : ℝ} (hh0 : h ≠ 0) (hh1 : h ≠ 1) :
    b h - c h = -F h / (h * (h - 1)) := by
  dsimp [a, b, c, F]
  field_simp [hh0, sub_ne_zero.mpr hh1]
  ring

/-- The exact margin after `k + 1` lifts, final retained-exponent loss `eta`,
and sumset-exponent loss `delta`, in the saturated branch. -/
def margin (h eta delta : ℝ) (k : ℕ) : ℝ :=
  (k : ℝ) * (h - eta) - ((k : ℝ) + 1) * (a h + delta)

lemma margin_eq (h eta delta : ℝ) (k : ℕ) :
    margin h eta delta k =
      2 * ((k : ℝ) + 1) - ((k : ℝ) + 2) * h -
        (k : ℝ) * eta - ((k : ℝ) + 1) * delta := by
  dsimp [margin, a]
  ring

lemma margin_eq_linear (h eta delta : ℝ) (k : ℕ) :
    margin h eta delta k =
      (k : ℝ) * (2 - h - eta - delta) - (2 * (h - 1) + delta) := by
  dsimp [margin, a]
  ring

/-- If the output exponent is strictly below the retained graph exponent,
some finite interpolation arity gives a strict counting margin. -/
lemma exists_arity_of_lt {g s : ℝ} (hs : s < g) :
    ∃ k : ℕ, 0 < k ∧ ((k : ℝ) + 1) * s < (k : ℝ) * g := by
  have hgap : 0 < g - s := sub_pos.mpr hs
  obtain ⟨k, hk⟩ := exists_nat_gt (max (s / (g - s)) 0)
  have hk' : s / (g - s) < (k : ℝ) :=
    lt_of_le_of_lt (le_max_left _ _) hk
  have hkpos : 0 < (k : ℝ) :=
    lt_of_le_of_lt (le_max_right _ _) hk
  have hknat : 0 < k := by exact_mod_cast hkpos
  have hmul : s < (k : ℝ) * (g - s) := by
    exact (div_lt_iff₀ hgap).mp hk'
  refine ⟨k, hknat, ?_⟩
  nlinarith

/-- No interpolation arity helps when `g <= s` and the retained exponent is
nonnegative. This is the scalar converse to `exists_arity_of_lt`. -/
lemma no_arity_of_le {g s : ℝ} (hg : 0 ≤ g) (hs : g ≤ s) (k : ℕ) :
    (k : ℝ) * g ≤ ((k : ℝ) + 1) * s := by
  have hk : 0 ≤ (k : ℝ) := Nat.cast_nonneg k
  have hs0 : 0 ≤ s := le_trans hg hs
  nlinarith

lemma exists_arity_iff {g s : ℝ} (hg : 0 ≤ g) :
    (∃ k : ℕ, 0 < k ∧ ((k : ℝ) + 1) * s < (k : ℝ) * g) ↔ s < g := by
  constructor
  · intro hex
    by_contra hn
    have hs : g ≤ s := le_of_not_gt hn
    obtain ⟨k, _, hk⟩ := hex
    exact (not_lt_of_ge (no_arity_of_le hg hs k)) hk
  · exact exists_arity_of_lt

/-- In the lossless saturated branch, a strict margin exists at some arity
for every `h < 2`. -/
lemma exists_arity_saturated {h : ℝ} (hh : h < 2) :
    ∃ k : ℕ, 0 < k ∧ ((k : ℝ) + 1) * a h < (k : ℝ) * h := by
  apply exists_arity_of_lt
  dsimp [a]
  linarith

/-- The source's fixed arity `k = 5` has its exact threshold at `h = 12/7`. -/
lemma margin_five (h : ℝ) :
    margin h 0 0 5 = (12 - 7 * h) := by
  rw [margin_eq]
  norm_num

lemma strict_margin_five {h : ℝ} (hh : h < 12 / 7) :
    0 < margin h 0 0 5 := by
  rw [margin_five]
  linarith

/-- With constant losses, the large-arity slope in the saturated branch. -/
lemma margin_linear_slope (h eta delta : ℝ) (k : ℕ) :
    margin h eta delta k =
      (k : ℝ) * (2 - h - eta - delta) - (2 * (h - 1) + delta) :=
  margin_eq_linear h eta delta k

/-- Positive large-arity slope gives a strict margin at some finite arity. -/
lemma exists_arity_margin_of_slope {h eta delta : ℝ}
    (hslope : 0 < 2 - h - eta - delta) :
    ∃ k : ℕ, 0 < k ∧ 0 < margin h eta delta k := by
  obtain ⟨k, hk⟩ := exists_nat_gt
    (max ((2 * (h - 1) + delta) / (2 - h - eta - delta)) 0)
  have hk' : (2 * (h - 1) + delta) / (2 - h - eta - delta) < (k : ℝ) :=
    lt_of_le_of_lt (le_max_left _ _) hk
  have hkpos : 0 < (k : ℝ) := lt_of_le_of_lt (le_max_right _ _) hk
  have hknat : 0 < k := by exact_mod_cast hkpos
  refine ⟨k, hknat, ?_⟩
  rw [margin_eq_linear]
  have hmul : 2 * (h - 1) + delta < (k : ℝ) * (2 - h - eta - delta) := by
    exact (div_lt_iff₀ hslope).mp hk'
  linarith

/-- If the large-arity slope is nonpositive and the constant term is
nonnegative, no arity has a strict margin. -/
lemma no_arity_margin_of_slope {h eta delta : ℝ}
    (hslope : 2 - h - eta - delta ≤ 0) (hconst : 0 ≤ 2 * (h - 1) + delta)
    (k : ℕ) : margin h eta delta k ≤ 0 := by
  rw [margin_eq_linear]
  have hk : 0 ≤ (k : ℝ) := Nat.cast_nonneg k
  nlinarith

/-- Margin obtained by reserving the node `t = 0`. Only `k` generic lifted
sumsets are needed; the remaining evaluation lies in `P_0(G)`, of exponent at
most one. -/
def zeroNodeMargin (h eta delta : ℝ) (k : ℕ) : ℝ :=
  (k : ℝ) * (h - eta) - 1 - (k : ℝ) * (a h + delta)

lemma zeroNodeMargin_eq_linear (h eta delta : ℝ) (k : ℕ) :
    zeroNodeMargin h eta delta k =
      (k : ℝ) * (2 - h - eta - delta) - 1 := by
  dsimp [zeroNodeMargin, a]
  ring

/-- General reserved-zero margin for retained exponent `g` and common generic
output exponent `s`. -/
def zeroNodeMarginGeneral (g s : ℝ) (k : ℕ) : ℝ :=
  (k : ℝ) * g - 1 - (k : ℝ) * s

lemma zeroNodeMarginGeneral_eq (g s : ℝ) (k : ℕ) :
    zeroNodeMarginGeneral g s k = (k : ℝ) * (g - s) - 1 := by
  dsimp [zeroNodeMarginGeneral]
  ring

lemma exists_zeroNode_arity_iff {g s : ℝ} :
    (∃ k : ℕ, 0 < k ∧ 0 < zeroNodeMarginGeneral g s k) ↔ s < g := by
  constructor
  · rintro ⟨k, _, hk⟩
    rw [zeroNodeMarginGeneral_eq] at hk
    by_contra hn
    have hs : g - s ≤ 0 := by linarith [le_of_not_gt hn]
    have hk0 : 0 ≤ (k : ℝ) := Nat.cast_nonneg k
    nlinarith
  · intro hs
    have hgap : 0 < g - s := sub_pos.mpr hs
    obtain ⟨k, hk⟩ := exists_nat_gt (1 / (g - s))
    have hkpos : 0 < (k : ℝ) := lt_trans (div_pos one_pos hgap) hk
    have hknat : 0 < k := by exact_mod_cast hkpos
    refine ⟨k, hknat, ?_⟩
    rw [zeroNodeMarginGeneral_eq]
    have hmul : 1 < (k : ℝ) * (g - s) := (div_lt_iff₀ hgap).mp hk
    linarith

/-- Reserving zero improves the lossless source arity from five recovered
lines to four, or gives the larger margin `9 - 5h` with five lines. -/
lemma zeroNodeMargin_four (h : ℝ) :
    zeroNodeMargin h 0 0 4 = 7 - 4 * h := by
  rw [zeroNodeMargin_eq_linear]
  norm_num
  ring

lemma zeroNodeMargin_five (h : ℝ) :
    zeroNodeMargin h 0 0 5 = 9 - 5 * h := by
  rw [zeroNodeMargin_eq_linear]
  norm_num
  ring

lemma strict_zeroNodeMargin_four {h : ℝ} (hh : h < 7 / 4) :
    0 < zeroNodeMargin h 0 0 4 := by
  rw [zeroNodeMargin_four]
  linarith

lemma strict_zeroNodeMargin_five {h : ℝ} (hh : h < 9 / 5) :
    0 < zeroNodeMargin h 0 0 5 := by
  rw [zeroNodeMargin_five]
  linarith

lemma exists_zeroNode_margin_of_slope {h eta delta : ℝ}
    (hslope : 0 < 2 - h - eta - delta) :
    ∃ k : ℕ, 0 < k ∧ 0 < zeroNodeMargin h eta delta k := by
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / (2 - h - eta - delta))
  have hkpos : 0 < (k : ℝ) := lt_trans (div_pos one_pos hslope) hk
  have hknat : 0 < k := by exact_mod_cast hkpos
  refine ⟨k, hknat, ?_⟩
  rw [zeroNodeMargin_eq_linear]
  have hmul : 1 < (k : ℝ) * (2 - h - eta - delta) :=
    (div_lt_iff₀ hslope).mp hk
  linarith

lemma no_zeroNode_margin_of_slope {h eta delta : ℝ}
    (hslope : 2 - h - eta - delta ≤ 0) (k : ℕ) :
    zeroNodeMargin h eta delta k ≤ 0 := by
  rw [zeroNodeMargin_eq_linear]
  have hk : 0 ≤ (k : ℝ) := Nat.cast_nonneg k
  nlinarith

end

end BelowCubic
