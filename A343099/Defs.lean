import Mathlib

/-!
# Definitions for OEIS A343099

`Representable n` uses precisely the quantifiers in the upstream statement:
three increasing natural indices `a < b < c`, whose odd squares
`(2a+1)^2`, `(2b+1)^2`, and `(2c+1)^2` sum to `n`.
-/

namespace A343099

/-- `n` is a sum of three distinct positive odd squares, with the increasing
index convention used by the original Lean statement. -/
def Representable (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧
    n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2

/-- The congruence class $3\pmod8$ has no such representation. -/
def Bad (n : ℕ) : Prop := n % 8 = 3 ∧ ¬ Representable n

/-- The eleven squarefree cores in the closure analysis. -/
def cores : List ℕ := [3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627]

/-- The thirteen putative exceptions. -/
def exceptions : List ℕ := [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627]

/-- A nonzero residue `r` modulo `q` whose square is `-n` modulo `q`.
This elementary form avoids choosing a particular representative modulo `q`. -/
def NonzeroRootNegMod (n q : ℕ) : Prop :=
  ∃ r : ℕ, 0 < r ∧ ¬ q ∣ r ∧ q ∣ r ^ 2 + n

/-- The prime-support obstruction from the structural class-group argument. -/
def PrimeSupportObstruction : Prop :=
  ∀ {n p : ℕ}, Bad n → p.Prime → p ∣ n → p % 8 = 1 ∨ p % 8 = 3

/-- The small split-prime obstruction from the additional strictly reduced
binary quadratic form in the closure analysis. -/
def SmallSplitPrimeObstruction : Prop :=
  ∀ {n q : ℕ}, Bad n → q.Prime → q % 2 = 1 → 4 * q ^ 2 < n →
    NonzeroRootNegMod n q → False

/-- Combined form of the bad-class-number equality and the effective
analytic lower bound.  Keeping this arithmetic comparison explicit avoids
inventing a placeholder definition of the class number. -/
def BadSquarefreeClassNumberComparison : Prop :=
  ∀ {d : ℕ}, Squarefree d → Bad d →
    Real.sqrt d / (14 * Real.log d) < (2 : ℝ) ^ (d.primeFactors.card - 1)

/-- The effective analytic cutoff for squarefree bad integers. -/
def SquarefreeCoreCutoff : Prop :=
  ∀ {d : ℕ}, Squarefree d → Bad d → d < 100000000

/-- The finite residue-sieve input below the analytic cutoff. -/
def FiniteCoreSieve : Prop :=
  ∀ {d : ℕ}, Squarefree d → Bad d → d < 100000000 → d ∈ cores

/-- The combined classification of squarefree bad integers. -/
def SquarefreeCoreClassification : Prop :=
  ∀ {d : ℕ}, Squarefree d → Bad d → d ∈ cores

lemma coreClassification_of_cutoff_and_sieve
    (hcutoff : SquarefreeCoreCutoff) (hsieve : FiniteCoreSieve) :
    SquarefreeCoreClassification :=
  fun hdsq hdbad ↦ hsieve hdsq hdbad (hcutoff hdsq hdbad)

end A343099
