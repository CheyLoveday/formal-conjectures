import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Order.Filter.AtTopBot.Archimedean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace A343099.Consolidated.Eta

open Filter
open scoped Topology BigOperators

noncomputable def weight (s : ℝ) (k : ℕ) : ℝ := ((k : ℝ) + 1)^(-s)

/-- The eta value uses the natural order of partial sums. -/
def OrderedValue (s v : ℝ) : Prop :=
  Tendsto (fun n : ℕ => ∑ k ∈ Finset.range n, (-1 : ℝ)^k * weight s k) atTop (𝓝 v)

private theorem weight_antitone {s : ℝ} (hs : 0 < s) : Antitone (weight s) := by
  intro a b hab
  unfold weight
  apply Real.rpow_le_rpow_of_nonpos (by positivity) _ (by linarith)
  have habReal : (a : ℝ) ≤ (b : ℝ) := by exact_mod_cast hab
  linarith

private theorem weight_tendsto_zero {s : ℝ} (hs : 0 < s) :
    Tendsto (weight s) atTop (𝓝 0) := by
  exact (tendsto_rpow_neg_atTop hs).comp (by
    apply tendsto_atTop_add_const_right
    exact tendsto_natCast_atTop_atTop)

theorem ordered_eta_positive {s v : ℝ} (hs : 0 < s) (h : OrderedValue s v) : 0 < v := by
  have low := (weight_antitone hs).alternating_series_le_tendsto h 1
  have first : (2 : ℝ)^(-s) < 1 :=
    Real.rpow_lt_one_of_one_lt_of_neg (by norm_num) (by linarith)
  norm_num [weight, Finset.sum_range_succ] at low
  linarith only [low, first]

theorem exists_ordered_eta_positive {s : ℝ} (hs : 0 < s) :
    ∃ v : ℝ, 0 < v ∧ OrderedValue s v := by
  obtain ⟨v, hv⟩ := (weight_antitone hs).tendsto_alternating_series_of_tendsto_zero
    (weight_tendsto_zero hs)
  exact ⟨v, ordered_eta_positive hs hv, hv⟩

#print axioms ordered_eta_positive
#print axioms exists_ordered_eta_positive

end A343099.Consolidated.Eta
