import RemainingAudit
import JacobiHyperbola
import SignTransfer

namespace A343099.ExpectedAnalytic
open Consolidated.Cutoff
open GaussCount (SquarefreeGauss repeatedPairs)
open RootDensity (roots)
open FiniteConvolution (partialCoeff)

theorem conditional_target
    (f : ℕ → ℕ → ℤ) (L : ℕ → ℝ → ℝ) (gauss : SquarefreeGauss)
    (repeated : ∀ d, Squarefree d → Bad d → 3 < d →
      (repeatedPairs d).card ≤ 2^(d.primeFactors.card-1))
    (support : ∀ d, Squarefree d → Bad d → PrimeSupport d)
    (hroot : ∀ d, LargeBad d →
      ((roots d (d^4)).card : ℤ) = partialCoeff (f d) (d^4))
    (htail : ∀ d, LargeBad d →
      |(partialCoeff (f d) (d^4) : ℝ) - (d : ℝ)^4 * L d 1| ≤
        2*(d : ℝ)^2*Real.sqrt d + (d : ℝ)/2)
    (abel : ∀ eta, Consolidated.Eta.OrderedValue (31/32) eta → AbelComparison L eta)
    (sign : CandidateSign L) :
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2) ↔ n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) := by
  exact RemainingAudit.registered_from_count_and_analytic_inputs f L gauss repeated support hroot htail abel sign

theorem cutoff_error (d : ℕ) (hd : d % 8 = 3) :
    |(partialCoeff (JacobiCharacter.chi d) (d^4) : ℝ) -
        (d : ℝ)^4 * JacobiAbel.Lreal d 1| ≤
      2*(d : ℝ)^2*Real.sqrt d+(d : ℝ)/2 := by
  exact JacobiAbel.cutoff_error d hd

end A343099.ExpectedAnalytic
