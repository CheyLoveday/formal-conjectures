import Mathlib

/-- The old conditional projection cap is the desired cap at the cubic root. -/
theorem davis_cap_at_cubic (h : ℝ) (hh : h ≠ 0) (hh1 : h - 1 ≠ 0)
    (cubic : h ^ 3 - 4 * h + 2 = 0) :
    1 + 1 / (h - 1) - h = (2 * h - 2) / h := by
  field_simp
  nlinarith

/-- Exact gap between the old cap and the desired cap. -/
theorem davis_cap_gap (h : ℝ) (hh : h ≠ 0) (hh1 : h - 1 ≠ 0) :
    1 + 1 / (h - 1) - h - (2 * h - 2) / h =
      -(h ^ 3 - 4 * h + 2) / (h * (h - 1)) := by
  field_simp
  ring

/-- The equivalent strengthening of the first-cut entropy cap has the same gap. -/
theorem davis_first_cut_gap (h : ℝ) (hh : h ≠ 0) (hh1 : h - 1 ≠ 0) :
    1 / (h - 1) - (h + 1 - 2 / h) =
      -(h ^ 3 - 4 * h + 2) / (h * (h - 1)) := by
  field_simp
  ring

/-- Exact numerical adverse profile; this is only a local scalar control. -/
theorem davis_gap_five_thirds :
    (1 + 1 / ((5 : ℝ) / 3 - 1) - (5 : ℝ) / 3) -
      ((2 * (5 : ℝ) / 3 - 2) / ((5 : ℝ) / 3)) = 1 / 30 := by
  norm_num
