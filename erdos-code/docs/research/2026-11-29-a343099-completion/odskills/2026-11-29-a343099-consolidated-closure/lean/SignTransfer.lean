import Mathlib.Analysis.PSeries
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace A343099.Consolidated.Sign

open Filter Set
open scoped Topology BigOperators

/-- Strict positivity transfers from the endpoint if the entire interval has no zeros. -/
theorem positive_left_of_nonzero (f : ℝ → ℝ) {a b : ℝ} (hab : a ≤ b)
    (hcontinuous : ContinuousOn f (Icc a b))
    (hnonzero : ∀ x ∈ Icc a b, f x ≠ 0) (hright : 0 < f b) :
    0 < f a := by
  by_contra! hleft
  obtain ⟨x, hx, hz⟩ := intermediate_value_Icc hab hcontinuous
    ⟨hleft, hright.le⟩
  exact hnonzero x hx hz

/-- A negative left endpoint and a positive right endpoint force an interior zero. -/
theorem interior_zero_of_opposite_signs (f : ℝ → ℝ) {a b : ℝ} (hab : a ≤ b)
    (hcontinuous : ContinuousOn f (Icc a b))
    (hleft : f a < 0) (hright : 0 < f b) :
    ∃ x ∈ Ioo a b, f x = 0 := by
  obtain ⟨x, hx, hz⟩ := intermediate_value_Icc hab hcontinuous
    ⟨hleft.le, hright.le⟩
  refine ⟨x, ⟨?_, ?_⟩, hz⟩
  · exact lt_of_le_of_ne hx.1 (fun h => hleft.ne (h ▸ hz))
  · exact lt_of_le_of_ne hx.2 (fun h => hright.ne' (h ▸ hz))

/-- Index zero is the first Dirichlet coefficient, indexed by one. -/
noncomputable def endpointTerm (coeff : ℕ → ℝ) (k : ℕ) : ℝ :=
  coeff (k + 1) / ((k : ℝ) + 1)^2

private theorem term_lower {coeff : ℕ → ℝ} (hbound : ∀ n, |coeff n| ≤ 1) (k : ℕ) :
    -(1 / ((k : ℝ) + 1)^2) ≤ endpointTerm coeff k := by
  rw [← neg_div]
  exact div_le_div_of_nonneg_right (abs_le.mp (hbound (k + 1))).1 (sq_nonneg _)

private theorem reciprocal_step (t : ℝ) (ht : 0 < t) :
    1 / (t+1)^2 ≤ 1/t - 1/(t+1) := by
  have ht1 : 0 < t+1 := by positivity
  calc
    1 / (t+1)^2 ≤ 1 / (t * (t+1)) := by
      apply one_div_le_one_div_of_le (by positivity)
      rw [pow_two]
      gcongr
      linarith
    _ = 1/t - 1/(t+1) := by
      field_simp
      ring

private theorem partial_lower {coeff : ℕ → ℝ} (hfirst : coeff 1 = 1)
    (hbound : ∀ n, |coeff n| ≤ 1) (n : ℕ) :
    (1 / 4 : ℝ) + 1 / ((n : ℝ) + 2) ≤
      ∑ k ∈ Finset.range (n + 2), endpointTerm coeff k := by
  induction n with
  | zero =>
      rw [Finset.sum_range_succ, Finset.sum_range_one]
      have second := term_lower hbound 1
      norm_num [endpointTerm, hfirst] at second ⊢
      linarith
  | succ n ih =>
      rw [show n.succ + 2 = (n + 2).succ by omega, Finset.sum_range_succ]
      have step := reciprocal_step ((n : ℝ) + 2) (by positivity)
      have term := term_lower hbound (n + 2)
      push_cast at term ⊢
      rw [show (n : ℝ) + 1 + 2 = (n : ℝ) + 2 + 1 by ring]
      linarith only [ih, step, term]

private theorem endpoint_summable (coeff : ℕ → ℝ) (hbound : ∀ n, |coeff n| ≤ 1) :
    Summable (endpointTerm coeff) := by
  have pSeries : Summable (fun k : ℕ => (1 : ℝ) / (k : ℝ)^2) :=
    Real.summable_one_div_nat_pow.mpr (by decide)
  have shifted : Summable (fun k : ℕ => (1 : ℝ) / ((k : ℝ) + 1)^2) := by
    simpa only [Nat.cast_add, Nat.cast_one] using (summable_nat_add_iff 1).mpr pSeries
  exact shifted.of_norm_bounded (fun k => by
    rw [Real.norm_eq_abs, endpointTerm, abs_div, abs_of_nonneg (sq_nonneg ((k : ℝ) + 1))]
    exact div_le_div_of_nonneg_right (hbound (k + 1)) (sq_nonneg _))

/-- The absolutely convergent real Dirichlet series is positive at two. -/
theorem endpoint_two_bound (coeff : ℕ → ℝ) (hfirst : coeff 1 = 1)
    (hbound : ∀ n, |coeff n| ≤ 1) : (1 / 4 : ℝ) ≤ ∑' k, endpointTerm coeff k := by
  have series := endpoint_summable coeff hbound
  apply ge_of_tendsto series.hasSum.tendsto_sum_nat
  filter_upwards [eventually_ge_atTop (2 : ℕ)] with k hk
  have bound := partial_lower hfirst hbound (k - 2)
  rw [Nat.sub_add_cancel hk] at bound
  exact le_trans (le_add_of_nonneg_right (by positivity)) bound

/-- Transfer the endpoint estimate when the selected real L-value is its ordered series limit. -/
theorem endpoint_two_of_ordered_value (coeff : ℕ → ℝ) (v : ℝ) (hfirst : coeff 1 = 1)
    (hbound : ∀ n, |coeff n| ≤ 1)
    (hordered : Tendsto (fun n : ℕ => ∑ k ∈ Finset.range n, endpointTerm coeff k)
      atTop (𝓝 v)) : (1 / 4 : ℝ) ≤ v := by
  have same := tendsto_nhds_unique hordered (endpoint_summable coeff hbound).hasSum.tendsto_sum_nat
  rw [same]
  exact endpoint_two_bound coeff hfirst hbound

/-- The corrected sign transfer at 31/32 uses the endpoint 2 and the whole interval. -/
theorem positive_at_candidate_of_interval
    (coeff : ℕ → ℝ) (L : ℝ → ℝ) (hfirst : coeff 1 = 1) (hbound : ∀ n, |coeff n| ≤ 1)
    (hordered : Tendsto (fun n : ℕ => ∑ k ∈ Finset.range n, endpointTerm coeff k)
      atTop (𝓝 (L 2)))
    (hcontinuous : ContinuousOn L (Icc (31/32 : ℝ) 2))
    (hnonzero : ∀ s ∈ Icc (31/32 : ℝ) 2, L s ≠ 0) :
    0 < L (31/32) :=
  positive_left_of_nonzero L (by norm_num) hcontinuous hnonzero
    (lt_of_lt_of_le (by norm_num) (endpoint_two_of_ordered_value coeff _ hfirst hbound hordered))

#print axioms positive_left_of_nonzero
#print axioms interior_zero_of_opposite_signs
#print axioms endpoint_two_bound
#print axioms positive_at_candidate_of_interval

end A343099.Consolidated.Sign
