import GaussCount
import HyperbolaError

namespace A343099.RemainingAudit

open Consolidated.Cutoff
open FiniteConvolution (partialCoeff)
open GaussCount (SquarefreeGauss repeatedPairs)
open RootDensity (roots)

theorem density_from_roots_and_tail (f : ℕ → ℕ → ℤ) (L : ℕ → ℝ → ℝ)
    (hroot : ∀ d, LargeBad d →
      ((roots d (d^4)).card : ℤ) = partialCoeff (f d) (d^4))
    (htail : ∀ d, LargeBad d →
      |(partialCoeff (f d) (d^4) : ℝ) - (d : ℝ)^4 * L d 1| ≤
        2*(d : ℝ)^2*Real.sqrt d + (d : ℝ)/2) :
    Density L := by
  intro d hd u hu hud
  have htailD := htail d hd
  have hsf := hd.1
  have hb := hd.2.1
  have hlarge := hd.2.2.2
  have hcount :
      ((roots d (d^4)).card : ℝ) = (partialCoeff (f d) (d^4) : ℝ) := by
    exact_mod_cast hroot d hd
  have he := neg_abs_le ((partialCoeff (f d) (d^4) : ℝ) - (d : ℝ)^4 * L d 1)
  have h := RootDensity.cutoff_density_from_roster (ell := L d 1) hsf hb.1 hlarge hcount
    (by linarith only [he, htailD])
  have hsquare : (u^32)^2 = (d : ℝ) := by rw [← pow_mul]; exact hud
  rw [← hsquare, Real.sqrt_sq (pow_nonneg hu.le _)] at h
  exact h

/-- The remaining arithmetic and analytic inputs reach the exact OMA type. -/
theorem registered_from_count_and_analytic_inputs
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
    RegisteredSpec.MainType := by
  have hupp (d : ℕ) (hsf : Squarefree d) (hb : Bad d) (hd : 3 < d) :
      h d ≤ 2^(d.primeFactors.card-1) :=
    (GaussCount.forms_le_repeatedPairs gauss hsf hd hb).trans (repeated d hsf hb hd)
  have obstructions : Consolidated.SquarefreeObstructions := by
    intro d hsf hb
    refine ⟨support d hsf hb, ?_⟩
    by_cases hd : 3 < d
    · exact SquarefreeBoundary.noSmallSplit_from_upper hsf hb.1 (hupp d hsf hb hd)
    · intro q hq _ hsize
      have h2 : 2 ≤ q := hq.two_le
      have h4 := Nat.pow_le_pow_left h2 2
      omega
  exact registered_from_revised_suppliers L obstructions
    (fun d hd => hupp d hd.1 hd.2.1 (by have := hd.2.2.2; omega))
    (density_from_roots_and_tail f L hroot htail) abel sign

theorem exact_target : Target = RegisteredSpec.MainType :=
  StatementAudit.target_matches_registration

-- Small controls exercise the exceptional Gauss input and the ramification guard.
example : GaussCount.r3 3 = 8 ∧ h 3 = 1 := by decide +kernel

example : (roots 11 4).card = 4 := by decide +kernel

example : (1,9,1) ∈ roots 27 9 := by decide +kernel

#print axioms density_from_roots_and_tail
#print axioms registered_from_count_and_analytic_inputs
#print axioms exact_target

end A343099.RemainingAudit
