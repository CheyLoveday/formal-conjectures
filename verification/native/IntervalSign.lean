/-
A343099 — sign transfer across the ordered/non-ordered bridge, and the adverse
controls that forbid silent premise upgrades.

Context.  The native Pintz input is available for the *ordered* (odd-supported,
`η`-like) value, which equals `(1 + 2^{-s}) * L_d(s)` for `s > 0` because
`χ_d(2) = -1`.  The factor `1 + 2^{-s}` is strictly positive, so sign and
nonvanishing transfer pointwise on any interval and in particular on
`[19/20, 1)`.  What does *not* transfer is anything across the interval
hypothesis itself: a single value, or the wrong interval, is strictly weaker.
The controls below make each of those failures explicit.
-/
import Mathlib

namespace A343099.IntervalSign

open Set

/-- A strictly positive pointwise factor preserves nonnegativity on a set. -/
theorem nonneg_of_nonneg_mul {f g : ℝ → ℝ} {S : Set ℝ}
    (hf : ∀ s ∈ S, 0 < f s) (h : ∀ s ∈ S, 0 ≤ f s * g s) : ∀ s ∈ S, 0 ≤ g s := by
  intro s hs
  by_contra hg
  have hneg : f s * g s < 0 := mul_neg_of_pos_of_neg (hf s hs) (not_le.mp hg)
  linarith [h s hs]

/-- The same for strict positivity. -/
theorem pos_of_pos_mul {f g : ℝ → ℝ} {S : Set ℝ}
    (hf : ∀ s ∈ S, 0 < f s) (h : ∀ s ∈ S, 0 < f s * g s) : ∀ s ∈ S, 0 < g s := by
  intro s hs
  by_contra hg
  have hle : f s * g s ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (hf s hs).le (not_lt.mp hg)
  linarith [h s hs]

/-- A nonzero factor preserves nonvanishing. -/
theorem ne_zero_of_mul_ne_zero {f g : ℝ → ℝ} {S : Set ℝ}
    (_hf : ∀ s ∈ S, f s ≠ 0) (h : ∀ s ∈ S, f s * g s ≠ 0) : ∀ s ∈ S, g s ≠ 0 := by
  intro s hs hg
  exact h s hs (by simp [hg])

/-- The ordered coefficient is `(1 + 2^{-s})` times the ordinary one, and that
factor is strictly positive for every real `s`. -/
theorem one_add_two_neg_rpow_pos (s : ℝ) : 0 < 1 + (2 : ℝ) ^ (-s) := by
  have h := Real.rpow_pos_of_pos (by norm_num : (0 : ℝ) < 2) (-s)
  linarith

/-- **Exact native interval sign transfer.**  Nonnegativity of the ordered value
on `[19/20, 1)` gives nonnegativity of `L_d` there, with no loss and no change of
interval. -/
theorem interval_sign_transfer {L : ℝ → ℝ}
    (h : ∀ s ∈ Ico (19/20) 1, 0 ≤ (1 + (2 : ℝ) ^ (-s)) * L s) :
    ∀ s ∈ Ico (19/20) 1, 0 ≤ L s :=
  nonneg_of_nonneg_mul (fun s _ => one_add_two_neg_rpow_pos s) h

/-- The strict form (positivity, not merely nonnegativity). -/
theorem interval_pos_transfer {L : ℝ → ℝ}
    (h : ∀ s ∈ Ico (19/20) 1, 0 < (1 + (2 : ℝ) ^ (-s)) * L s) :
    ∀ s ∈ Ico (19/20) 1, 0 < L s :=
  pos_of_pos_mul (fun s _ => one_add_two_neg_rpow_pos s) h

/-- **The transfer is lossless.**  The ordered sign on `[19/20, 1)` and the
ordinary sign on `[19/20, 1)` are *equivalent*, not merely one-way: the factor
`1 + 2^{-s}` is strictly positive, so no hypothesis is weakened or strengthened
by moving between them. -/
theorem interval_sign_iff {L : ℝ → ℝ} :
    (∀ s ∈ Ico (19/20) 1, 0 ≤ (1 + (2 : ℝ) ^ (-s)) * L s) ↔
      ∀ s ∈ Ico (19/20) 1, 0 ≤ L s := by
  constructor
  · exact interval_sign_transfer
  · intro h s hs
    exact mul_nonneg (one_add_two_neg_rpow_pos s).le (h s hs)

/-- Nonvanishing transfers on the same interval. -/
theorem interval_nonvanishing_transfer {L : ℝ → ℝ}
    (h : ∀ s ∈ Ico (19/20) 1, (1 + (2 : ℝ) ^ (-s)) * L s ≠ 0) :
    ∀ s ∈ Ico (19/20) 1, L s ≠ 0 :=
  ne_zero_of_mul_ne_zero (fun s _ => (one_add_two_neg_rpow_pos s).ne') h

/-! ### Adverse controls

Each statement below exhibits an inference that the assembly must therefore
*not* make.  They are deliberately phrased about `[19/20, 1)` and
`[31/32, 1)`, the two intervals the work package actually uses. -/

/-- A sign at the single point `31/32` is not a sign on `[31/32, 1)`. -/
theorem sign_at_point_not_interval_sign :
    ∃ L : ℝ → ℝ, 0 ≤ L (31/32) ∧ ¬ ∀ s ∈ Ico (31/32) 1, 0 ≤ L s := by
  refine ⟨fun s => 31/32 - s, by norm_num, ?_⟩
  intro h
  have h1 := h (63/64) (by constructor <;> norm_num)
  norm_num at h1

/-- Interval nonvanishing is not nonnegativity. -/
theorem interval_nonvanishing_not_nonneg :
    ∃ L : ℝ → ℝ, (∀ s ∈ Ico (19/20) 1, L s ≠ 0) ∧ ∃ s ∈ Ico (19/20) 1, L s < 0 := by
  refine ⟨fun _ => -1, fun _ _ => by norm_num, 19/20, by constructor <;> norm_num, by norm_num⟩

/-- A sign on the narrow interval `[31/32, 1)` does not give a sign on the wider
one `[19/20, 1)`: the two intervals of the work package are not
interchangeable. -/
theorem sign_narrow_not_sign_wide :
    ∃ L : ℝ → ℝ, (∀ s ∈ Ico (31/32) 1, 0 ≤ L s) ∧ ∃ s ∈ Ico (19/20) 1, L s < 0 := by
  refine ⟨fun s => s - 31/32 + 1/1000, ?_, 24/25, by constructor <;> norm_num, by norm_num⟩
  intro s hs
  linarith [hs.1]

/-- Positivity on the half-open interval says nothing at `s = 1`; this is why the
hypothesis is stated on `[19/20, 1)` and not on `[19/20, 1]`. -/
theorem pos_on_interval_not_at_one :
    ∃ L : ℝ → ℝ, (∀ s ∈ Ico (19/20) 1, 0 < L s) ∧ L 1 = 0 :=
  ⟨fun s => 1 - s, fun s hs => by linarith [hs.2], by norm_num⟩

/-- Nonnegativity on the interval is not positivity at an interior point either:
`L(31/32) = 0` while `L > 0` on `(31/32, 1)`.  So "`≥ 0` at 31/32" and
"`> 0` on `[31/32, 1)`" are genuinely different premises. -/
theorem nonneg_at_endpoint_not_pos_in_interval :
    ∃ L : ℝ → ℝ, L (31/32) = 0 ∧ (∀ s ∈ Ioc (31/32) 1, 0 < L s) :=
  ⟨fun s => s - 31/32, by norm_num, fun s hs => by linarith [hs.1]⟩

#print axioms A343099.IntervalSign.interval_sign_transfer
#print axioms A343099.IntervalSign.interval_pos_transfer
#print axioms A343099.IntervalSign.interval_sign_iff
#print axioms A343099.IntervalSign.interval_nonvanishing_transfer
#print axioms A343099.IntervalSign.sign_at_point_not_interval_sign
#print axioms A343099.IntervalSign.interval_nonvanishing_not_nonneg
#print axioms A343099.IntervalSign.sign_narrow_not_sign_wide
#print axioms A343099.IntervalSign.pos_on_interval_not_at_one
#print axioms A343099.IntervalSign.nonneg_at_endpoint_not_pos_in_interval

end A343099.IntervalSign
