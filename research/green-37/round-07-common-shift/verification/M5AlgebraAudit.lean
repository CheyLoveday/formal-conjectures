import Mathlib

/-- The old conditional projection cap minus the desired cap is the exact cubic gap. -/
theorem davis_cap_gap (h : ℝ) (hh : h ≠ 0) (hh1 : h - 1 ≠ 0) :
    1 + 1 / (h - 1) - h - (2 * h - 2) / h =
      -(h ^ 3 - 4 * h + 2) / (h * (h - 1)) := by
  field_simp
  ring

/-- At Davis's cubic endpoint the old cap is exactly the desired cap. -/
theorem davis_cap_at_cubic (h : ℝ) (hh : h ≠ 0) (hh1 : h - 1 ≠ 0)
    (cubic : h ^ 3 - 4 * h + 2 = 0) :
    1 + 1 / (h - 1) - h = (2 * h - 2) / h := by
  field_simp
  nlinarith

/-- The sufficient individual W-cap strengthening has the same exact gap. -/
theorem davis_first_cut_gap (h : ℝ) (hh : h ≠ 0) (hh1 : h - 1 ≠ 0) :
    1 / (h - 1) - (h + 1 - 2 / h) =
      -(h ^ 3 - 4 * h + 2) / (h * (h - 1)) := by
  field_simp
  ring

/-- Common-shift interpolation in the source convention P_l(a,d)=a+l*d. -/
theorem common_shift_source_convention
    (a d r s ell t : ℝ) (hrs : r - s ≠ 0) :
    a + ell * d + (r - ell) / (r - s) * t =
      (a + r / (r - s) * t) + ell * (d - t / (r - s)) := by
  field_simp
  ring

/-- The same interpolation in the opposite convention P_l(a,d)=a-l*d. -/
theorem common_shift_opposite_convention
    (a d r s ell t : ℝ) (hrs : r - s ≠ 0) :
    a - ell * d + (r - ell) / (r - s) * t =
      (a + r / (r - s) * t) - ell * (d + t / (r - s)) := by
  field_simp
  ring

/-- With lambda=c*(r-s)/(r-u), the two corrected shifts preserve Y exactly. -/
theorem common_shift_preserves_Y
    (ps dA dC r s u c t : ℝ)
    (hrs : r - s ≠ 0) (hc : c ≠ 0) :
    (ps + (u - s) * dA + (r - u) / (r - s) * t) +
        c * (dC - t / (c * (r - s) / (r - u))) =
      ps + (u - s) * dA + c * dC := by
  field_simp
  ring

/-- The first-cut affine recovery identity. -/
theorem first_cut_affine
    (ps dB dC lam s v t : ℝ) (htv : t - v ≠ 0) (hts : t - s ≠ 0) :
    (s - v) / (t - v) * (ps + (t - s) * dB) +
        (t - s) / (t - v) *
          (ps + (v - s) * dB +
            ((v + lam * (t - v) / (t - s)) - v) * dC) =
      ps + lam * dC := by
  field_simp
  ring

/-- The second-cut relation between Y, Z_r and W_r. -/
theorem second_cut_affine
    (ps dA dC r s u c : ℝ) (hrs : r - s ≠ 0) (hru : r - u ≠ 0) :
    (u - s) / (r - s) * (ps + (r - s) * dA) +
        (r - u) / (r - s) *
          (ps + (c * (r - s) / (r - u)) * dC) =
      ps + (u - s) * dA + c * dC := by
  field_simp
  ring

/-- Exact numerical scope control: the below-cubic gap at h=5/3 is positive. -/
theorem davis_gap_five_thirds :
    (1 + 1 / ((5 : ℝ) / 3 - 1) - (5 : ℝ) / 3) -
      ((2 * (5 : ℝ) / 3 - 2) / ((5 : ℝ) / 3)) = 1 / 30 := by
  norm_num

#print axioms davis_cap_gap
#print axioms davis_cap_at_cubic
#print axioms davis_first_cut_gap
#print axioms common_shift_source_convention
#print axioms common_shift_opposite_convention
#print axioms common_shift_preserves_Y
#print axioms first_cut_affine
#print axioms second_cut_affine
#print axioms davis_gap_five_thirds
