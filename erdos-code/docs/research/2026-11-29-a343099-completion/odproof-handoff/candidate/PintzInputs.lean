import PintzJoin
import JacobiOddSeries
import JacobiDivisorCoefficients

namespace A343099.PintzCutoff

open Filter Finset
open scoped Topology
open JacobiCharacter (chi)
open JacobiAbel (Lreal)

/-- The abstract lower-bound theorem used here, with ordered sums written
using multiplication by the negative real power. -/
def GeneralPintzLower : Prop :=
  ∀ (a : ℕ → ℝ) (M : ℝ) (L : ℝ → ℝ),
    (∀ n, |a n| ≤ 1) →
    (∀ N, |∑ n ∈ Icc 1 N, a n| ≤ M) →
    (∀ k : ℕ, 0 ≤ ∑ n ∈ k.divisors, a n) →
    (∀ j : ℕ, 0 < j → 1 ≤ ∑ n ∈ (j ^ 2).divisors, a n) →
    (∀ s : ℝ, 0 < s → Tendsto
      (fun N : ℕ => ∑ n ∈ Icc 1 N, a n * (n : ℝ) ^ (-s)) atTop (𝓝 (L s))) →
    (∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ L s) →
    1000000 ≤ M → 1 / (2 * (Real.log M + 16)) ≤ L 1

/-- A supplier for the ordered nonnegative value of the odd-supported
character on precisely the real interval required by Pintz's estimate. -/
def OddIntervalSign : Prop :=
  ∀ d, Consolidated.Cutoff.LargeBad d →
    ∀ s : ℝ, 19 / 20 ≤ s → s < 1 →
      ∃ v : ℝ, 0 ≤ v ∧ Tendsto (fun N : ℕ => ∑ n ∈ Icc 1 N,
        (JacobiOddSeries.oddCoefficient d n : ℝ) * (n : ℝ) ^ (-s)) atTop (𝓝 v)

theorem lOneLower_of_pintz (pintz : GeneralPintzLower)
    (oddSign : OddIntervalSign) : LOneLower := by
  intro d hd
  have hm := hd.2.1.1
  have hlarge := hd.2.2.2
  have hdpos : 1 < d := by omega
  refine pintz (fun n => (chi d n : ℝ)) d (Lreal d) ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · intro n
    exact_mod_cast JacobiCharacter.chi_bounded d n
  · intro N
    have hb := JacobiCharacter.partialChi_real_bound d hm N
    unfold JacobiCharacter.partialChi at hb
    push_cast at hb
    have hd0 : (0 : ℝ) ≤ d := by positivity
    exact hb.trans (by linarith)
  · intro k
    have h := JacobiDivisorCoefficients.coeff_nonneg d hdpos k
    unfold FiniteConvolution.coeff at h
    exact_mod_cast h
  · intro j hj
    have h := JacobiDivisorCoefficients.coeff_square_ge_one d hdpos j hj
    unfold FiniteConvolution.coeff at h
    exact_mod_cast h
  · intro s hs
    exact JacobiAbel.ordered_limit d hm hs
  · intro s hs hupper
    obtain ⟨v, hv, hlimit⟩ := oddSign d hd s hs hupper
    exact JacobiOddSeries.nonneg_of_odd_ordered_value hm (by linarith) hv hlimit
  · exact_mod_cast (show 1000000 ≤ d from le_trans (by decide) hd.2.2.2)

end A343099.PintzCutoff
