import PintzCutoff
import RootDensity
import JacobiHyperbola
import SquarefreeBoundary

namespace A343099.PintzCutoff

open Consolidated (SquarefreeObstructions)
open Consolidated.Cutoff (LargeBad h)
open JacobiAbel (Lreal)
open JacobiCharacter (chi)

/-- Only a lower bound on the root count is needed for the upper density estimate. -/
def RootLower : Prop :=
  ∀ d, LargeBad d →
    FiniteConvolution.partialCoeff (chi d) (d ^ 4) ≤
      ((RootDensity.roots d (d ^ 4)).card : ℤ)

/-- The Pintz lower bound for the same real character value used by the density estimate. -/
def LOneLower : Prop :=
  ∀ d, LargeBad d → 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lreal d 1

theorem density_of_root_lower (rootLower : RootLower)
    {d : ℕ} (hd : LargeBad d) :
    Lreal d 1 * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h d : ℝ) := by
  have hcases : d % 8 = 3 := hd.2.1.1
  have herror := JacobiAbel.cutoff_error d hcases
  have he := neg_abs_le
    ((FiniteConvolution.partialCoeff (chi d) (d ^ 4) : ℝ) - (d : ℝ) ^ 4 * Lreal d 1)
  have hroot :
      (FiniteConvolution.partialCoeff (chi d) (d ^ 4) : ℝ) ≤
        ((RootDensity.roots d (d ^ 4)).card : ℝ) := by
    exact_mod_cast rootLower d hd
  exact RootDensity.cutoff_density_from_roster hd.1 hcases hd.2.2.2 rfl
    (by linarith only [herror, he, hroot])

theorem h2_from_pintz (upper : Consolidated.Cutoff.UpperCount)
    (roots : RootLower) (lower : LOneLower) : OMA.R_oeis_a343099_R1.H2 := by
  intro d hsf hmod hbad hsupport
  by_contra! hd
  have hc : LargeBad d := ⟨hsf, ⟨hmod, hbad⟩, hsupport, hd⟩
  exact (not_lt_of_ge hd) (lt_cutoff d (h d) (d.primeFactors.card - 6) (Lreal d 1)
    (Consolidated.Cutoff.support_growth d hsf hsupport hd)
    ((upper d hc).trans (Consolidated.Cutoff.count_le d.primeFactors.card))
    (lower d hc) (density_of_root_lower roots hc))

/-- The four remaining suppliers imply the full OEIS equivalence. -/
theorem target_from_pintz (obstructions : SquarefreeObstructions)
    (upper : Consolidated.Cutoff.UpperCount) (roots : RootLower) (lower : LOneLower) :
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
        n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
        n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) :=
  Consolidated.registered_after_direct_lifting obstructions (h2_from_pintz upper roots lower)

end A343099.PintzCutoff
