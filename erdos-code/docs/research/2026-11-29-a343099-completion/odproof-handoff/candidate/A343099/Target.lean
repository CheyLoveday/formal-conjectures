import Mathlib.Data.Finset.Basic
import Mathlib.Data.Nat.Squarefree

namespace OMA.S_oeis_a343099

/-- Positive odd squares indexed in strictly increasing order. -/
def IsSumThreeDistinctOddSquares (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧ n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2

/-- The exception set in the upstream statement. -/
def exceptions : Finset ℕ := {3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627}

end OMA.S_oeis_a343099

namespace A343099

open OMA.S_oeis_a343099

/-- The type of the upstream declaration, retained independently of its proof body. -/
def Target : Prop :=
  ∀ n : ℕ, n % 8 = 3 → (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions)

def Bad (n : ℕ) : Prop :=
  n % 8 = 3 ∧ ¬ IsSumThreeDistinctOddSquares n

def PrimeSupport (n : ℕ) : Prop :=
  ∀ p : ℕ, p.Prime → p ∣ n → p % 8 = 1 ∨ p % 8 = 3

/-- For prime q, the residue of -n modulo q is a nonzero square. -/
def Split (n q : ℕ) : Prop :=
  ∃ r : ℕ, ¬ q ∣ r ∧ q ∣ r ^ 2 + n

def NoSmallSplit (n : ℕ) : Prop :=
  ∀ q : ℕ, q.Prime → q % 2 = 1 → 4 * q ^ 2 < n → ¬ Split n q

def squarefreeCores : Finset ℕ :=
  {3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627}

end A343099
