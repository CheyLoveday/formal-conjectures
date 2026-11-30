/-
Transcription of the two predicate definitions of the pinned statement module
`OMAStatements.S_oeis_a004432` (`lefttosolve2/open-math-agents`,
`statements/oeis-a004432.lean`, revision
`f819bc658afbbdf8af8329decacc6335d1f13c9d`).

Fetched over HTTPS during this run (HTTP 200, `text/plain`,
`ETag "cd0cfd3e77e71b052145fa2b602a1a885dd6e90293f3c656dd4348f650621e98"`).
Only the two definitions below are reproduced; the statement module's
`theorem main` (which ends in `by sorry` at that revision) is deliberately
omitted, so no `sorryAx` enters this environment, and the file makes no claim
about the statement module's proposition.

The module name and namespace are the upstream ones so that
`DonorShapeCheck.lean` can state the external theorem's type with the real
qualified predicate names.
-/
import Mathlib

namespace OMA.S_oeis_a004432

/-- `n` is a sum of three squares of natural numbers (zeros allowed). -/
def IsSumOfThreeSquares (n : ℕ) : Prop :=
  ∃ a b c : ℕ, n = a ^ 2 + b ^ 2 + c ^ 2

/-- `n` is a sum of three distinct nonzero squares (membership in A004432). -/
def IsSumOfThreeDistinctNonzeroSquares (n : ℕ) : Prop :=
  ∃ a b c : ℕ, 0 < a ∧ a < b ∧ b < c ∧ n = a ^ 2 + b ^ 2 + c ^ 2

end OMA.S_oeis_a004432
