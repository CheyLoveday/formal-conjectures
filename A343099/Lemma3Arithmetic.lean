import A343099.ClassicalLowerBound

namespace A343099

/-- Arithmetic comparison of the coefficient in Lemma 3 of
Elsenhans--Klüners--Nicolae (arXiv:1803.02056v1, p.3) with the coefficient
`1/14` required by this project.  This is not a proof of the underlying
L-function estimate or of its nonvanishing hypothesis. -/
lemma one_div_fourteen_lt_lemma3_multiplier :
    (1 : ℝ) / 14 < 0.655 / (Real.pi * Real.exp 1) := by
  have hpi_e : Real.pi * Real.exp 1 < (0.655 : ℝ) * 14 := by
    calc
      Real.pi * Real.exp 1 < 3.15 * Real.exp 1 :=
        mul_lt_mul_of_pos_right Real.pi_lt_d2 (Real.exp_pos 1)
      _ < 3.15 * 2.7182818286 :=
        mul_lt_mul_of_pos_left Real.exp_one_lt_d9 (by norm_num)
      _ < 0.655 * 14 := by norm_num
  rw [div_lt_div_iff₀ (by norm_num) (mul_pos Real.pi_pos (Real.exp_pos 1))]
  nlinarith

/-- A lower bound with the lemma's coefficient implies the required
`sqrt(d)/(14*log(d))` bound, provided the logarithm is positive.  The source
estimate itself is an input here; this lemma only checks the real arithmetic. -/
lemma sqrt_fourteen_log_le_of_lemma3_lower {d : ℕ} (hd : 1 < d)
    {H : ℝ}
    (h : (0.655 / (Real.pi * Real.exp 1)) * (Real.sqrt d / Real.log d) ≤ H) :
    Real.sqrt d / (14 * Real.log d) ≤ H := by
  have hlog : 0 < Real.log (d : ℝ) := Real.log_pos (by exact_mod_cast hd)
  have hsqrt : 0 < Real.sqrt (d : ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast (show 0 < d by omega))
  have hmul := mul_lt_mul_of_pos_right one_div_fourteen_lt_lemma3_multiplier hsqrt
  apply le_of_lt
  calc
    Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) =
        (Real.sqrt (d : ℝ) / 14) / Real.log (d : ℝ) := (div_div _ _ _).symm
    _ < (((0.655 / (Real.pi * Real.exp 1)) * Real.sqrt (d : ℝ)) /
        Real.log (d : ℝ)) := by
      apply (div_lt_div_iff_of_pos_right hlog).mpr
      convert hmul using 1; ring
    _ = (0.655 / (Real.pi * Real.exp 1)) * (Real.sqrt (d : ℝ) / Real.log (d : ℝ)) :=
      mul_div_assoc _ _ _
    _ ≤ H := h

#print axioms A343099.one_div_fourteen_lt_lemma3_multiplier
#print axioms A343099.sqrt_fourteen_log_le_of_lemma3_lower

end A343099
