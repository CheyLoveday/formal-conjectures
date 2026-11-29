import A343099.Oma
import A343099.CutoffReal
import A343099.CrtSieveCompressed
import A343099.CrtSieveSmallWheel
import A343099.ChunkAll

namespace OMA.S_oeis_a343099

/-- The exact target with the analytic cutoff discharged, retaining the
finite-sieve proposition. -/
theorem main_of_classNumberComparison
    (hsupport : A343099.PrimeSupportObstruction)
    (hsplit : A343099.SmallSplitPrimeObstruction)
    (hcompare : A343099.BadSquarefreeClassNumberComparison)
    (hsieve : A343099.FiniteCoreSieve) :
    ∀ n : ℕ, n % 8 = 3 →
      (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) :=
  main_of_cutoff_and_sieve hsupport hsplit
    (A343099.squarefreeCoreCutoff_of_classNumberComparison hsupport hcompare) hsieve

/-- The exact target with both the analytic cutoff and the finite sieve reduced
to their remaining mathematical/computational inputs. -/
theorem main_of_classNumberComparison_and_compressedSieve
    (hsupport : A343099.PrimeSupportObstruction)
    (hsplit : A343099.SmallSplitPrimeObstruction)
    (hcompare : A343099.BadSquarefreeClassNumberComparison)
    (hcomp : A343099.KernelCompressedSieveEquation) :
    ∀ n : ℕ, n % 8 = 3 →
      (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) :=
  main_of_classNumberComparison hsupport hsplit hcompare
    (A343099.finiteCoreSieve_of_kernelCompressedSieveEquation hsplit hcomp)

/-- Variant using the lower-memory 17-wheel finite-set certificate. -/
theorem main_of_classNumberComparison_and_smallWheel
    (hsupport : A343099.PrimeSupportObstruction)
    (hsplit : A343099.SmallSplitPrimeObstruction)
    (hcompare : A343099.BadSquarefreeClassNumberComparison)
    (hcomp : A343099.KernelSmallWheelSieveEquation) :
    ∀ n : ℕ, n % 8 = 3 →
      (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) :=
  main_of_classNumberComparison hsupport hsplit hcompare
    (A343099.finiteCoreSieve_of_kernelSmallWheelSieveEquation hsplit hcomp)

/-- Exact target with the entire finite chunk certificate discharged. Only
structural class-number obstructions and the arithmetic comparison remain. -/
theorem main_of_classNumberComparison_of_chunkedFinite
    (hsupport : A343099.PrimeSupportObstruction)
    (hsplit : A343099.SmallSplitPrimeObstruction)
    (hcompare : A343099.BadSquarefreeClassNumberComparison) :
    ∀ n : ℕ, n % 8 = 3 →
      (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) :=
  main_of_classNumberComparison hsupport hsplit hcompare
    (A343099.finite_core_sieve_chunked hsplit)

end OMA.S_oeis_a343099
