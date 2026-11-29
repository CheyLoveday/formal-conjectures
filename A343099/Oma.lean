import A343099.SieveCompletion

/- The exact registered target, reproduced from the supplied handover.
This file is for local statement/proof auditing; it does not shadow the
placeholder `main` or depend on it. -/
namespace OMA.S_oeis_a343099

def IsSumThreeDistinctOddSquares (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧
    n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2

def exceptions : Finset ℕ :=
  {3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627}

lemma isSum_iff_representable {n : ℕ} :
    IsSumThreeDistinctOddSquares n ↔ A343099.Representable n := Iff.rfl

lemma mem_exceptions_iff_mem_list {n : ℕ} :
    n ∈ exceptions ↔ n ∈ A343099.exceptions := by
  simp [exceptions, A343099.exceptions]

/-- The exact registered conclusion, under the four obligations named in the
handover. The unqualified theorem name is intentionally not `main`: the
unconditional registered `main` remains unfinished. -/
theorem main_of_cutoff_and_sieve
    (hsupport : A343099.PrimeSupportObstruction)
    (hsplit : A343099.SmallSplitPrimeObstruction)
    (hcutoff : A343099.SquarefreeCoreCutoff) (hsieve : A343099.FiniteCoreSieve) :
    ∀ n : ℕ, n % 8 = 3 →
      (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) := by
  intro n hn
  have hbad : A343099.Bad n ↔ n ∈ A343099.exceptions :=
    A343099.bad_iff_mem_exceptions_of_cutoff_and_sieve hsupport hsplit hcutoff hsieve
  have hneg : (¬ IsSumThreeDistinctOddSquares n) ↔ n ∈ exceptions := by
    constructor
    · intro hnr
      exact mem_exceptions_iff_mem_list.mpr (hbad.mp ⟨hn, hnr⟩)
    · intro hne
      exact (hbad.mpr (mem_exceptions_iff_mem_list.mp hne)).2
  constructor
  · intro hrep hne
    exact hneg.mpr hne hrep
  · intro hne
    by_contra hnr
    exact hne (hneg.mp hnr)

/-- Stronger computational interface: the finite sieve is discharged by one
ordinary-kernel equation rather than accepted as `FiniteCoreSieve`. -/
theorem main_of_cutoff_and_kernel_sieve
    (hsupport : A343099.PrimeSupportObstruction)
    (hsplit : A343099.SmallSplitPrimeObstruction)
    (hcutoff : A343099.SquarefreeCoreCutoff)
    (hcomp : A343099.KernelSieveEquation) :
    ∀ n : ℕ, n % 8 = 3 →
      (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) :=
  main_of_cutoff_and_sieve hsupport hsplit hcutoff
    (A343099.finiteCoreSieve_of_kernelSieveEquation hsplit hcomp)

end OMA.S_oeis_a343099
