import A343099.StructuralComparison

/-!
# Direction 3: replacing the third interface input by a `Bad`-free
classical lower bound for the reduced-form count

The registered third input

`BadSquarefreeClassNumberComparison : ∀ {d}, Squarefree d → Bad d →
   √d / (14 log d) < 2 ^ (ω d - 1)`

mentions `Bad`, i.e. the *representation-theoretic* predicate the whole
development is about, so it is not a statement of classical analytic number
theory.  This file proves that it is implied by a statement which does have
the classical shape — a lower bound for the number of reduced primitive forms
of discriminant `-d` that quantifies over **all** squarefree `d ≡ 3 (mod 4)`
above the cutoff:

`ReducedFormLowerBoundWith C : ∀ {d}, Squarefree d → d % 4 = 3 → 10^8 ≤ d →
   √d / (C log d) ≤ hPrim d`.

Two facts are proved here:

* `ReducedFormLowerBoundWith 14` implies `BadSquarefreeClassNumberComparison`
  (`comparison_of_reducedFormLowerBound`), by one-sided Gauss
  (`hPrim_upper_of_bad`) plus the elementary cutoff in both `ω`-branches; the
  range `d < 10^8` is discharged by the chunked sieve and `√d < 14 log d` on
  `cores`;
* the constant is not delicate: any `C ≤ 14` works
  (`reducedFormLowerBound_mono`), so a published bound
  `h(-d) ≥ √d / (C log d)` with `C ≤ 14` slots straight in.

Consequently A343099 follows from one-sided Gauss, the strict interior form and
`ReducedFormLowerBoundWith C` for any `0 < C ≤ 14`.

The remaining mathematical gap is exactly `ReducedFormLowerBoundWith C`
(`ASSESSMENT.md` in this directory explains which classical theorems give it
and why its hypotheses and constants are the ones used here).
-/

namespace A343099

open Finset

/-! ## The `Bad`-free lower bound, with a general constant -/

/-- A lower bound `√d / (C log d) ≤ hPrim d` for the concrete reduced-form count,
for **every** squarefree `d ≡ 3 (mod 4)` at or above the cutoff `10^8`.  No
reference to `Bad` or to three-square representations occurs. -/
def ReducedFormLowerBoundWith (C : ℝ) : Prop :=
  ∀ {d : ℕ}, Squarefree d → d % 4 = 3 → 100000000 ≤ d →
    Real.sqrt (d : ℝ) / (C * Real.log (d : ℝ)) ≤ (hPrim d : ℝ)

/-- The constant `14` used by the registered comparison. -/
def ReducedFormLowerBound : Prop := ReducedFormLowerBoundWith 14

lemma reducedFormLowerBound_iff :
    ReducedFormLowerBound ↔ ReducedFormLowerBoundWith 14 := Iff.rfl

/-- A bound with a *smaller* constant is stronger; any `C ≤ 14` suffices. -/
lemma reducedFormLowerBound_mono {C C' : ℝ} (hC : 0 < C) (hCC : C ≤ C')
    (h : ReducedFormLowerBoundWith C) : ReducedFormLowerBoundWith C' := by
  intro d hdsq hd4 hd
  have hd3 : (3 : ℝ) ≤ d := by
    have : (100000000 : ℝ) ≤ d := by exact_mod_cast hd
    linarith
  have hlog : 0 < Real.log (d : ℝ) := Real.log_pos (by linarith)
  have hb : 0 < C * Real.log (d : ℝ) := mul_pos hC hlog
  have hc : C * Real.log (d : ℝ) ≤ C' * Real.log (d : ℝ) :=
    mul_le_mul_of_nonneg_right hCC hlog.le
  exact le_trans (div_le_div_of_nonneg_left (Real.sqrt_nonneg _) hb hc) (h hdsq hd4 hd)

/-! ## Elementary facts about the eleven squarefree cores -/

lemma cores_le_627 {d : ℕ} (hd : d ∈ cores) : d ≤ 627 := by
  rw [mem_cores_iff] at hd
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    norm_num

lemma cores_ge_three {d : ℕ} (hd : d ∈ cores) : 3 ≤ d := by
  rw [mem_cores_iff] at hd
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    norm_num

/-- Each core is either at most `67` or at least `100`; this is the split used to
get `√d < 14 log d` without computing `log` at eleven points. -/
lemma cores_small_or_large {d : ℕ} (hd : d ∈ cores) : d ≤ 67 ∨ 100 ≤ d := by
  rw [mem_cores_iff] at hd
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    omega

/-- On the cores, `√d / (14 log d) < 1 ≤ 2 ^ (ω d - 1)`. -/
lemma sqrt_div_log_lt_one_of_mem_cores {d : ℕ} (hd : d ∈ cores) :
    Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) < 1 := by
  have hd3 : (3 : ℝ) ≤ d := by exact_mod_cast cores_ge_three hd
  have hlog : (1.0986122885 : ℝ) < Real.log (d : ℝ) := by
    calc (1.0986122885 : ℝ) < Real.log 3 := Real.log_three_gt_d9
      _ ≤ Real.log (d : ℝ) := Real.log_le_log (by norm_num) hd3
  have hsqrt_le : Real.sqrt (d : ℝ) ≤ 26 := by
    have hle : (d : ℝ) ≤ 676 := by
      have h627 : (d : ℝ) ≤ 627 := by exact_mod_cast cores_le_627 hd
      linarith
    calc Real.sqrt (d : ℝ) ≤ Real.sqrt 676 := Real.sqrt_le_sqrt hle
      _ = 26 := by
        rw [show (676 : ℝ) = 26 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hlogpos : (0 : ℝ) < 14 * Real.log (d : ℝ) := by linarith
  rcases cores_small_or_large hd with hsmall | hlarge
  · have hsqrt9 : Real.sqrt (d : ℝ) < 9 := by
      have h81 : (d : ℝ) < 81 := by
        have h67 : (d : ℝ) ≤ 67 := by exact_mod_cast hsmall
        linarith
      calc Real.sqrt (d : ℝ) < Real.sqrt 81 := Real.sqrt_lt_sqrt (by norm_num) h81
        _ = 9 := by
          rw [show (81 : ℝ) = 9 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    rw [div_lt_one hlogpos]
    linarith
  · have hlog100 : 2 * Real.log 10 ≤ Real.log (d : ℝ) := by
      have h100 : Real.log (100 : ℝ) = 2 * Real.log 10 := by
        rw [show (100 : ℝ) = 10 ^ 2 by norm_num, Real.log_pow]
        push_cast
        ring
      calc 2 * Real.log 10 = Real.log 100 := h100.symm
        _ ≤ Real.log (d : ℝ) :=
            Real.log_le_log (by norm_num) (by exact_mod_cast hlarge)
    have h26 : (26 : ℝ) < 14 * Real.log (d : ℝ) := by
      have hten := log_ten_gt
      nlinarith
    rw [div_lt_one hlogpos]
    linarith

/-! ## The registered comparison from the `Bad`-free bound -/

/-- **Main reduction.**  One-sided Gauss, the chunked finite sieve and the
`Bad`-free reduced-form lower bound imply the registered arithmetic comparison.
In the range `d ≥ 10^8` one-sided Gauss caps `hPrim d` at `2 ^ (ω d - 1)`
while the elementary cutoff forces the opposite strict inequality, so that
range is empty; below `10^8` the sieve puts `d` on the core list, where
`√d < 14 log d ≤ 14 log d · 2 ^ (ω d - 1)`. -/
theorem comparison_of_reducedFormLowerBound (hG : OneSidedGauss)
    (hsieve : FiniteCoreSieve) (hLB : ReducedFormLowerBound) :
    BadSquarefreeClassNumberComparison := by
  intro d hdsq hbad
  have hd8 : d % 8 = 3 := hbad.1
  have hd4 : d % 4 = 3 := by omega
  rcases lt_or_ge d 100000000 with hsmall | hlarge
  · have hcores := hsieve hdsq hbad hsmall
    have hlt := sqrt_div_log_lt_one_of_mem_cores hcores
    have hone : (1 : ℝ) ≤ (2 : ℝ) ^ (d.primeFactors.card - 1) :=
      one_le_pow₀ (by norm_num)
    linarith
  · have hd3 : 3 < d := by omega
    have hupper : hPrim d ≤ 2 ^ (d.primeFactors.card - 1) :=
      hPrim_upper_of_bad hG hbad hd3
    have hupperR : (hPrim d : ℝ) ≤ (2 : ℝ) ^ (d.primeFactors.card - 1) := by
      exact_mod_cast hupper
    have hle : Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) ≤
        (2 : ℝ) ^ (d.primeFactors.card - 1) :=
      le_trans (hLB hdsq hd4 hlarge) hupperR
    have hlt : (2 : ℝ) ^ (d.primeFactors.card - 1) <
        Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) := by
      by_cases hk : d.primeFactors.card ≤ 6
      · exact cutoff_small d (by exact_mod_cast hlarge) (by omega) hk
      · have hk7 : 7 ≤ d.primeFactors.card := by omega
        have hprod := oneBillion_mul_59_pow_lt_primeFactors_prod_of_bad
          (primeSupport_of_interface hG) hbad hk7
        rw [Nat.prod_primeFactors_of_squarefree hdsq] at hprod
        exact cutoff_large hprod.le hk7
    exact absurd hlt (not_lt.mpr hle)

/-- The same, with the finite sieve derived from the two structural inputs
rather than assumed. -/
theorem comparison_of_reducedFormLowerBound' (hG : OneSidedGauss)
    (hE : StrictInteriorSplitPrimeForm) (hLB : ReducedFormLowerBound) :
    BadSquarefreeClassNumberComparison :=
  comparison_of_reducedFormLowerBound hG
    (finite_core_sieve_chunked (smallSplitPrime_of_interface hG hE)) hLB

/-! ## A343099 from the `Bad`-free bound -/

/-- **A343099 with the third input replaced.**  The only arithmetic input is
`√d / (C log d) ≤ hPrim d` for all squarefree `d ≡ 3 (mod 4)`, `d ≥ 10^8` and
any `0 < C ≤ 14`; nothing in it refers to the representation predicate. -/
theorem bad_iff_mem_exceptions_of_reducedFormLowerBound (hG : OneSidedGauss)
    (hE : StrictInteriorSplitPrimeForm) (hLB : ReducedFormLowerBound) {n : ℕ} :
    (Bad n ↔ n ∈ exceptions) := by
  have hsplit : SmallSplitPrimeObstruction := smallSplitPrime_of_interface hG hE
  have hsupport : PrimeSupportObstruction := primeSupport_of_interface hG
  have hcomp : BadSquarefreeClassNumberComparison :=
    comparison_of_reducedFormLowerBound hG (finite_core_sieve_chunked hsplit) hLB
  exact bad_iff_mem_exceptions_of_obstructions hsupport hsplit
    (coreClassification_of_cutoff_and_sieve
      (squarefreeCoreCutoff_of_classNumberComparison hsupport hcomp)
      (finite_core_sieve_chunked hsplit))

/-- The registered OMA-shaped conclusion from the two structural inputs and the
`Bad`-free reduced-form lower bound. -/
theorem a343099_of_reducedFormLowerBound (hG : OneSidedGauss)
    (hE : StrictInteriorSplitPrimeForm) (hLB : ReducedFormLowerBound) {n : ℕ} :
    (n % 8 = 3 ∧ ¬ ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
      n ∈ [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627] :=
  bad_iff_mem_exceptions_of_reducedFormLowerBound hG hE hLB

/-- Version with an arbitrary constant `C ≤ 14`, matching the constants that
actually appear in the literature. -/
theorem comparison_of_reducedFormLowerBound_with {C : ℝ} (hC : 0 < C) (hC14 : C ≤ 14)
    (hG : OneSidedGauss) (hsieve : FiniteCoreSieve) (hLB : ReducedFormLowerBoundWith C) :
    BadSquarefreeClassNumberComparison :=
  comparison_of_reducedFormLowerBound hG hsieve
    (reducedFormLowerBound_mono hC hC14 hLB)

end A343099

#print axioms A343099.comparison_of_reducedFormLowerBound
#print axioms A343099.bad_iff_mem_exceptions_of_reducedFormLowerBound
#print axioms A343099.a343099_of_reducedFormLowerBound
#print axioms A343099.reducedFormLowerBound_mono
