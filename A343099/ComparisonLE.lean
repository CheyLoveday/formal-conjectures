import A343099.CutoffReal
import A343099.Closure

/-!
# A weaker, sufficient form of `BadSquarefreeClassNumberComparison`

The registered input is strict:
`√d/(14 log d) < 2^(ω(d)-1)`.  The cutoff argument only ever uses it against a
strict lower bound `2^(ω(d)-1) < √d/(14 log d)`, so the non-strict form
`√d/(14 log d) ≤ 2^(ω(d)-1)` already suffices.  This matters because the
structural route (one-sided Gauss + signed-root pair count) produces exactly a
non-strict inequality `h(-d) ≤ 2^(ω(d)-1)`, and the analytic effective lower
bound `√d/(14 log d) ≤ h(-d)` is also only non-strict.
-/

namespace A343099

/-- Non-strict version of the class-number comparison. -/
def BadSquarefreeClassNumberComparisonLE : Prop :=
  ∀ {d : ℕ}, Squarefree d → Bad d →
    Real.sqrt d / (14 * Real.log d) ≤ (2 : ℝ) ^ (d.primeFactors.card - 1)

/-- The registered strict input implies the non-strict one. -/
theorem comparisonLE_of_comparison (h : BadSquarefreeClassNumberComparison) :
    BadSquarefreeClassNumberComparisonLE :=
  fun hd hb => (h hd hb).le

/-- The full explicit 10^8 cutoff follows from the non-strict comparison and
prime support. -/
theorem squarefreeCoreCutoff_of_le_comparison
    (hsupport : PrimeSupportObstruction) (hcompare : BadSquarefreeClassNumberComparisonLE) :
    SquarefreeCoreCutoff := by
  intro d hdsq hbad
  by_contra hd
  have hdge : 100000000 ≤ d := by omega
  have hcomp := hcompare (d := d) hdsq hbad
  by_cases hk : d.primeFactors.card ≤ 6
  · have hsmall : (2 : ℝ) ^ (d.primeFactors.card - 1) <
        Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) :=
      cutoff_small d (by exact_mod_cast hdge) (by omega) hk
    exact absurd hsmall (not_lt.mpr hcomp)
  · have hk7 : 7 ≤ d.primeFactors.card := by omega
    have hprod := oneBillion_mul_59_pow_lt_primeFactors_prod_of_bad hsupport hbad hk7
    rw [Nat.prod_primeFactors_of_squarefree hdsq] at hprod
    have hlarge : (2 : ℝ) ^ (d.primeFactors.card - 1) <
        Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) :=
      cutoff_large hprod.le hk7
    exact absurd hlarge (not_lt.mpr hcomp)

/-- Squarefree classification from the non-strict comparison plus the sieve. -/
theorem squarefreeCoreClassification_of_le_comparison
    (hsupport : PrimeSupportObstruction) (hcompare : BadSquarefreeClassNumberComparisonLE)
    (hsieve : FiniteCoreSieve) : SquarefreeCoreClassification :=
  coreClassification_of_cutoff_and_sieve
    (squarefreeCoreCutoff_of_le_comparison hsupport hcompare) hsieve

/-- The exact A343099 characterization, from the non-strict comparison, prime
support, the split-prime obstruction and the finite sieve. -/
theorem bad_iff_mem_exceptions_of_le_comparison
    (hsupport : PrimeSupportObstruction) (hsplit : SmallSplitPrimeObstruction)
    (hcompare : BadSquarefreeClassNumberComparisonLE) (hsieve : FiniteCoreSieve)
    {n : ℕ} :
    (n % 8 = 3 ∧ ¬ ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
      n ∈ [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627] := by
  change Bad n ↔ n ∈ exceptions
  exact bad_iff_mem_exceptions_of_obstructions hsupport hsplit
    (squarefreeCoreClassification_of_le_comparison hsupport hcompare hsieve)

end A343099
