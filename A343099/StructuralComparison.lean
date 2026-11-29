import A343099.Structural
import A343099.ComparisonLE

/-!
# The analytic input attached to the concrete reduced-form count

This file does not identify `hPrim` with an ideal class number.  It states the
effective lower bound directly for that count, proves the elementary
consequences for the arithmetic comparison, and handles the exceptional `n = 3`
case explicitly.  The ideal-class-number/Gauss/Tatuzawa bridge remains external
to this interface.
-/

namespace A343099

/-- The upper half of the structural sandwich.  No explicit-form lower bound
is needed for the direction used in the analytic comparison. -/
theorem hPrim_upper_of_bad (hG : OneSidedGauss)
    {n : ℕ} (hb : Bad n) (hn : 3 < n) :
    hPrim n ≤ 2 ^ (n.primeFactors.card - 1) := by
  have hg := hG n hb.1 hn
  have hd := repeatedCoordinateCount n hb hn
  have hr := rootPairCountBound n hb.1
  omega

/-- The effective lower bound, explicitly on the concrete number of reduced
primitive forms rather than on an as-yet-unidentified ideal class number. -/
def EffectiveReducedFormLowerBound : Prop :=
  ∀ {n : ℕ}, Squarefree n → Bad n → 3 < n →
    Real.sqrt n / (14 * Real.log n) ≤ (hPrim n : ℝ)

/-- The registered comparison follows from the one-sided form-count upper bound
and the effective lower bound. -/
theorem comparisonLE_of_effectiveReducedFormLowerBound
    (hG : OneSidedGauss) (heff : EffectiveReducedFormLowerBound) :
    BadSquarefreeClassNumberComparisonLE := by
  intro n hnsq hbad
  by_cases hn : 3 < n
  · have hu : (hPrim n : ℝ) ≤ (2 : ℝ) ^ (n.primeFactors.card - 1) := by
      exact_mod_cast hPrim_upper_of_bad hG hbad hn
    exact (heff hnsq hbad hn).trans hu
  · -- The remaining congruence class is exactly `n = 3`; its comparison is
    -- checked directly and does not need an effective class-number input.
    have hn8 : n % 8 = 3 := hbad.1
    have hn3 : n = 3 := by simp only [not_lt] at hn; omega
    subst hn3
    have hcard : (3 : ℕ).primeFactors.card = 1 := by
      rw [Nat.Prime.primeFactors Nat.prime_three, Finset.card_singleton]
    rw [hcard]
    norm_num
    have hlog : 1 < Real.log (3 : ℝ) := lt_trans (by norm_num) Real.log_three_gt_d9
    have hsqrt : Real.sqrt (3 : ℝ) < 2 := by
      nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3), Real.sqrt_nonneg 3]
    apply le_of_lt
    rw [div_lt_one (by nlinarith : (0 : ℝ) < 14 * Real.log 3)]
    nlinarith

-- Only the non-strict comparison is needed by the cutoff; no strict inequality
-- is manufactured here from the non-strict effective lower bound.

/-- A compact exact characterization interface: one-sided Gauss, a
strict-interior split-prime form, and an effective reduced-form lower bound.
The boundary, root-pair, and repeated-coordinate counts are proved. -/
theorem bad_iff_mem_exceptions_of_effectiveReducedFormLowerBound
    (hG : OneSidedGauss) (hE : StrictInteriorSplitPrimeForm)
    (heff : EffectiveReducedFormLowerBound) {n : ℕ} :
    Bad n ↔ n ∈ exceptions :=
  bad_iff_mem_exceptions_of_le_comparison (primeSupport_of_interface hG)
    (smallSplitPrime_of_interface hG hE)
    (comparisonLE_of_effectiveReducedFormLowerBound hG heff)
    (finite_core_sieve_chunked (smallSplitPrime_of_interface hG hE))

end A343099

#print axioms A343099.hPrim_upper_of_bad
#print axioms A343099.comparisonLE_of_effectiveReducedFormLowerBound
#print axioms A343099.bad_iff_mem_exceptions_of_effectiveReducedFormLowerBound
