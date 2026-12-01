import PintzPoint
import JacobiAbel

/-!
# REAL-MVT-02: a real mean-value estimate at the Pintz moving point

This file proves only a generic quantitative variation estimate and its exact
specialization to the native `Lreal`.  Differentiability and a derivative
magnitude bound are explicit hypotheses.  No point-sign assertion is made.
-/

namespace A343099.PointMVT

open Set
open A343099.JacobiAbel
open A343099.PintzPoint

/-- A derivative bound on the half-open segment controls the average variation
over the whole segment.  No differentiability is needed outside `[a,b]`. -/
theorem abs_average_variation_le {f : ℝ → ℝ} {a b B : ℝ} (hab : a < b)
    (hdiff : ∀ t ∈ Icc a b, DifferentiableAt ℝ f t)
    (hbound : ∀ t ∈ Ico a b, ‖deriv f t‖ ≤ B) :
    |f b - f a| / (b - a) ≤ B := by
  have hdiffWithin : ∀ t ∈ Icc a b,
      HasDerivWithinAt f (deriv f t) (Icc a b) t :=
    fun t ht => (hdiff t ht).hasDerivAt.hasDerivWithinAt
  have h := norm_image_sub_le_of_norm_deriv_le_segment' hdiffWithin hbound b
    (right_mem_Icc.mpr hab.le)
  rw [Real.norm_eq_abs] at h
  exact (div_le_iff₀ (sub_pos.mpr hab)).2 h

/-- The unnormalised form of the same mean-value estimate. -/
theorem abs_variation_le {f : ℝ → ℝ} {a b B : ℝ} (hab : a ≤ b)
    (hdiff : ∀ t ∈ Icc a b, DifferentiableAt ℝ f t)
    (hbound : ∀ t ∈ Ico a b, ‖deriv f t‖ ≤ B) :
    |f b - f a| ≤ B * (b - a) := by
  have hdiffWithin : ∀ t ∈ Icc a b,
      HasDerivWithinAt f (deriv f t) (Icc a b) t :=
    fun t ht => (hdiff t ht).hasDerivAt.hasDerivWithinAt
  have h := norm_image_sub_le_of_norm_deriv_le_segment' hdiffWithin hbound b
    (right_mem_Icc.mpr hab)
  simpa only [Real.norm_eq_abs] using h

/-- The moving-point gap identity is algebraic and needs no logarithm
positivity hypothesis. -/
theorem one_sub_signPoint (M : ℝ) :
    1 - signPoint M =
      1 / Real.log ((1000 : ℝ) *
        ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) := by
  simp only [signPoint]
  ring

/-- The native moving-point average variation is bounded by any supplied
magnitude for the real derivative on the selected interval. -/
theorem Lreal_average_variation_le (d : ℕ) (M B : ℝ) (hM : 1 ≤ M)
    (hdiff : ∀ t ∈ Icc (signPoint M) 1, DifferentiableAt ℝ (Lreal d) t)
    (hbound : ∀ t ∈ Ico (signPoint M) 1, ‖deriv (Lreal d) t‖ ≤ B) :
    |Lreal d 1 - Lreal d (signPoint M)| / (1 - signPoint M) ≤ B :=
  abs_average_variation_le (signPoint_lt_one hM) hdiff hbound

/-- The same native estimate after exposing exactly `1 - β = 1 / log X`. -/
theorem Lreal_average_variation_log_le (d : ℕ) (M B : ℝ) (hM : 1 ≤ M)
    (hdiff : ∀ t ∈ Icc (signPoint M) 1, DifferentiableAt ℝ (Lreal d) t)
    (hbound : ∀ t ∈ Ico (signPoint M) 1, ‖deriv (Lreal d) t‖ ≤ B) :
    |Lreal d 1 - Lreal d (signPoint M)| /
      (1 / Real.log ((1000 : ℝ) *
        ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ))) ≤ B := by
  rw [← one_sub_signPoint]
  exact Lreal_average_variation_le d M B hM hdiff hbound

/-- A separate endpoint lower bound and a variation budget yield
nonnegativity.  This is an elementary transformation, not an analytic input. -/
theorem nonnegative_of_variation_le {f : ℝ → ℝ} {a A : ℝ}
    (hendpoint : A ≤ f 1) (hvariation : |f 1 - f a| ≤ A) : 0 ≤ f a := by
  have hupper := (abs_le.mp hvariation).2
  linarith

/-- Exact sufficient arithmetic gate at the moving point: the derivative
budget times `1 - β` must fit below the separately supplied endpoint lower
bound.  The hypotheses are deliberately named and are not proved here. -/
theorem Lreal_signPoint_nonneg_of_margin (d : ℕ) {M A B : ℝ} (hM : 1 ≤ M)
    (hdiff : ∀ t ∈ Icc (signPoint M) 1, DifferentiableAt ℝ (Lreal d) t)
    (hbound : ∀ t ∈ Ico (signPoint M) 1, ‖deriv (Lreal d) t‖ ≤ B)
    (hendpoint : A ≤ Lreal d 1)
    (hmargin : B * (1 - signPoint M) ≤ A) :
    0 ≤ Lreal d (signPoint M) := by
  apply nonnegative_of_variation_le hendpoint
  exact (abs_variation_le (signPoint_lt_one hM).le hdiff hbound).trans hmargin

#print axioms A343099.PointMVT.abs_average_variation_le
#print axioms A343099.PointMVT.abs_variation_le
#print axioms A343099.PointMVT.one_sub_signPoint
#print axioms A343099.PointMVT.Lreal_average_variation_le
#print axioms A343099.PointMVT.Lreal_average_variation_log_le
#print axioms A343099.PointMVT.nonnegative_of_variation_le
#print axioms A343099.PointMVT.Lreal_signPoint_nonneg_of_margin

end A343099.PointMVT
