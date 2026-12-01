import PintzPoint
import CutoffJoin

namespace A343099.ClassNumberGap

open A343099.PintzPoint

/-- The selected moving point lies strictly left of the near-one interval used in
Elsenhans--Klüners--Nicolae, Lemma 3.  This is only an arithmetic domain check;
it asserts no zero-free region and no sign of an L-function. -/
theorem signPoint_lt_tatuzawa_start {d : ℕ} (hd : 100000000 ≤ d) :
    signPoint (d : ℝ) < 1 - 1 / (4 * Real.log (d : ℝ)) := by
  have hdR : (100000000 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd
  have hdpos : (0 : ℝ) < (d : ℝ) := by linarith
  have hd1 : (1 : ℝ) < (d : ℝ) := by linarith
  have hlog : 0 < Real.log (d : ℝ) := Real.log_pos hd1
  have hlog0 : 0 ≤ Real.log (d : ℝ) := hlog.le
  have hlog_le : Real.log (d : ℝ) ≤ (d : ℝ) - 1 :=
    Real.log_le_sub_one_of_pos hdpos
  have hT : Real.log (d : ℝ) + 16 ≤ 17 * (d : ℝ) := by nlinarith
  set K : ℕ := ⌈1000 * (d : ℝ) * (Real.log (d : ℝ) + 16)⌉₊ with hK
  have hKhi : (K : ℝ) < 1000 * (d : ℝ) * (Real.log (d : ℝ) + 16) + 1 := by
    rw [hK]
    exact Nat.ceil_lt_add_one (by positivity)
  have hfactor : 1000 * (d : ℝ) * (Real.log (d : ℝ) + 16) ≤
      17000 * (d : ℝ) ^ 2 := by
    calc
      1000 * (d : ℝ) * (Real.log (d : ℝ) + 16)
          ≤ 1000 * (d : ℝ) * (17 * (d : ℝ)) :=
        mul_le_mul_of_nonneg_left hT (by positivity)
      _ = 17000 * (d : ℝ) ^ 2 := by ring
  have hsq1 : (1 : ℝ) ≤ (d : ℝ) ^ 2 := by nlinarith [sq_nonneg ((d : ℝ) - 1)]
  have hcubic : 17001 * (d : ℝ) ^ 2 ≤ (d : ℝ) ^ 3 := by
    have h17001 : (17001 : ℝ) ≤ (d : ℝ) := by linarith
    have hmul := mul_le_mul_of_nonneg_right h17001 (sq_nonneg (d : ℝ))
    nlinarith
  have hbase : 1000 * (d : ℝ) * (Real.log (d : ℝ) + 16) + 1 ≤ (d : ℝ) ^ 3 := by
    nlinarith
  have hKcube : (K : ℝ) < (d : ℝ) ^ 3 := hKhi.trans_le hbase
  have hXlt : (1000 : ℝ) * (K : ℝ) < 1000 * (d : ℝ) ^ 3 :=
    mul_lt_mul_of_pos_left hKcube (by norm_num)
  have hKlo : 1000 * (d : ℝ) * (Real.log (d : ℝ) + 16) ≤ (K : ℝ) := by
    rw [hK]
    exact Nat.le_ceil _
  have hone : (1 : ℝ) ≤ 1000 * (d : ℝ) * (Real.log (d : ℝ) + 16) := by
    have hprod : 0 ≤ (1000 * (d : ℝ)) * Real.log (d : ℝ) :=
      mul_nonneg (by positivity) hlog0
    nlinarith
  have hK1 : (1 : ℝ) ≤ (K : ℝ) := hone.trans hKlo
  have hX1 : (1 : ℝ) < (1000 : ℝ) * (K : ℝ) := by nlinarith
  have hlogX : 0 < Real.log ((1000 : ℝ) * (K : ℝ)) := Real.log_pos hX1
  have hd1000 : (1000 : ℝ) < (d : ℝ) := by exact_mod_cast (show 1000 < d by omega)
  have hlog1000 : Real.log 1000 < Real.log (d : ℝ) :=
    Real.log_lt_log (by norm_num) hd1000
  have hlogformula : Real.log ((1000 : ℝ) * (d : ℝ) ^ 3) =
      Real.log 1000 + 3 * Real.log (d : ℝ) := by
    rw [Real.log_mul (by norm_num) (by positivity), Real.log_pow]
    push_cast
    ring
  have hlogXlt : Real.log ((1000 : ℝ) * (K : ℝ)) <
      Real.log 1000 + 3 * Real.log (d : ℝ) := by
    rw [← hlogformula]
    exact Real.log_lt_log (by positivity) hXlt
  have hlogX4 : Real.log ((1000 : ℝ) * (K : ℝ)) < 4 * Real.log (d : ℝ) := by
    linarith
  have hinv : 1 / (4 * Real.log (d : ℝ)) <
      1 / Real.log ((1000 : ℝ) * (K : ℝ)) :=
    one_div_lt_one_div_of_lt hlogX hlogX4
  simp only [signPoint, ← hK]
  linarith

/-- The same domain obstruction on the exact native `LargeBad` predicate. -/
theorem signPoint_lt_tatuzawa_start_of_largeBad {d : ℕ}
    (hd : A343099.Consolidated.Cutoff.LargeBad d) :
    signPoint (d : ℝ) < 1 - 1 / (4 * Real.log (d : ℝ)) :=
  signPoint_lt_tatuzawa_start hd.2.2.2

#print axioms A343099.ClassNumberGap.signPoint_lt_tatuzawa_start
#print axioms A343099.ClassNumberGap.signPoint_lt_tatuzawa_start_of_largeBad

end A343099.ClassNumberGap
