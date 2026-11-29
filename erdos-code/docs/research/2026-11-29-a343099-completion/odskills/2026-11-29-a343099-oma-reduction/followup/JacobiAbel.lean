import JacobiCharacter
import Mathlib.NumberTheory.AbelSummation
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Function.Floor

namespace A343099.JacobiAbel

open Filter MeasureTheory
open scoped BigOperators Topology
open JacobiCharacter (chi partialChi)

/-- The same ordered Abel integral used by the retained H2 source. -/
noncomputable def Lreal (d : ℕ) (s : ℝ) : ℝ :=
  s * ∫ t in Set.Ioi (1 : ℝ), (partialChi d ⌊t⌋₊ : ℝ) * t ^ (-s-1)

private theorem bound_kernel (d : ℕ) (hd : d % 8 = 3) (s : ℝ) {u : ℝ} (hu : 0 < u) :
    ∀ᵐ t ∂(volume.restrict (Set.Ioi u)),
      ‖(partialChi d ⌊t⌋₊ : ℝ) * t ^ (-s-1)‖ ≤
        (d : ℝ)/2 * t ^ (-s-1) := by
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  have hpow := Real.rpow_nonneg (hu.le.trans (Set.mem_Ioi.mp ht).le) (-s-1)
  rw [norm_mul, Real.norm_eq_abs, Real.norm_of_nonneg hpow]
  exact mul_le_mul_of_nonneg_right (JacobiCharacter.partialChi_real_bound d hd _) hpow

theorem integrable_kernel (d : ℕ) (hd : d % 8 = 3) {s u : ℝ}
    (hs : 0 < s) (hu : 0 < u) :
    IntegrableOn (fun t : ℝ => (partialChi d ⌊t⌋₊ : ℝ) * t ^ (-s-1)) (Set.Ioi u) := by
  have hi := (integrableOn_Ioi_rpow_of_lt (by linarith : -s-1 < -1) hu).const_mul ((d : ℝ)/2)
  have hm : Measurable (fun t : ℝ => (partialChi d ⌊t⌋₊ : ℝ)) :=
    (measurable_of_countable (fun n : ℕ => (partialChi d n : ℝ))).comp Nat.measurable_floor
  have hpow : Measurable (fun t : ℝ => t ^ (-s-1)) := measurable_id.pow_const _
  exact hi.mono' (hm.mul hpow).aestronglyMeasurable (bound_kernel d hd s hu)

theorem tail_bound (d : ℕ) (hd : d % 8 = 3) {s u : ℝ} (hs : 0 < s) (hu : 0 < u) :
    |∫ t in Set.Ioi u, (partialChi d ⌊t⌋₊ : ℝ) * t ^ (-s-1)| ≤
      ((d : ℝ)/2) * u ^ (-s) / s := by
  have hi := (integrableOn_Ioi_rpow_of_lt (by linarith : -s-1 < -1) hu).const_mul ((d : ℝ)/2)
  have hb := norm_integral_le_of_norm_le hi (bound_kernel d hd s hu)
  rw [Real.norm_eq_abs, integral_const_mul, integral_Ioi_rpow_of_lt (by linarith) hu,
    show -s-1+1 = -s by ring, neg_div_neg_eq, ← mul_div_assoc] at hb
  exact hb

private theorem sum_from_one (f : ℕ → ℝ) (h0 : f 0 = 0) (n : ℕ) :
    (∑ k ∈ Finset.Icc 0 n, f k) = ∑ k ∈ Finset.Icc 1 n, f k := by
  rw [Finset.Icc_eq_cons_Ioc (Nat.zero_le _), Finset.sum_cons, h0, zero_add,
    ← Finset.Icc_add_one_left_eq_Ioc, zero_add]

/-- Abel summation at an arbitrary real cut, for the actual Jacobi family. -/
theorem abel_at_cut (d : ℕ) (hd : d % 8 = 3) {s u : ℝ} (hs : 0 < s) (hu : 1 ≤ u) :
    Lreal d s =
      (∑ n ∈ Finset.Icc 1 ⌊u⌋₊, (chi d n : ℝ) * (n : ℝ)^(-s)) -
      (partialChi d ⌊u⌋₊ : ℝ) * u^(-s) +
      s * ∫ t in Set.Ioi u, (partialChi d ⌊t⌋₊ : ℝ) * t ^ (-s-1) := by
  let c (n : ℕ) : ℝ := chi d n
  have hzero : c 0 = 0 := by
    simpa [c, chi] using jacobiSym.zero_left (by omega : 1 < d)
  have hsum (n : ℕ) : (∑ k ∈ Finset.Icc 0 n, c k) = (partialChi d n : ℝ) := by
    rw [sum_from_one c hzero]
    simp [partialChi, c]
  let f (t : ℝ) := t ^ (-s)
  have hderiv {t : ℝ} (ht : 0 < t) : HasDerivAt f (-s * t^(-s-1)) t :=
    Real.hasDerivAt_rpow_const (Or.inl ht.ne')
  have hiDeriv : IntegrableOn (deriv f) (Set.Icc 1 u) := by
    have h : IntegrableOn (fun t : ℝ => -s * t^(-s-1)) (Set.Ioi (1/2:ℝ)) :=
      (integrableOn_Ioi_rpow_of_lt (by linarith : -s-1 < -1)
      (by norm_num : 0 < (1/2:ℝ))).const_mul (-s)
    refine (h.mono_set ?_).congr_fun ?_ measurableSet_Icc
    · intro t ht
      exact lt_of_lt_of_le (by norm_num) ht.1
    · intro t ht
      exact (hderiv (zero_lt_one.trans_le ht.1)).deriv.symm
  have hab := sum_mul_eq_sub_integral_mul₀ c hzero u
    (fun t ht => (hderiv (zero_lt_one.trans_le ht.1)).differentiableAt) hiDeriv
  rw [sum_from_one _ (by simp [hzero]), hsum] at hab
  simp_rw [hsum] at hab
  have hini :
      (∫ t in Set.Ioc (1:ℝ) u, deriv f t * (partialChi d ⌊t⌋₊ : ℝ)) =
        -s * ∫ t in Set.Ioc (1:ℝ) u, (partialChi d ⌊t⌋₊ : ℝ) * t ^ (-s-1) := by
    rw [← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioc ?_
    intro t ht
    change deriv f t * _ = -s * (_ * t^(-s-1))
    rw [(hderiv (zero_lt_one.trans ht.1)).deriv]
    ring
  rw [hini] at hab
  unfold Lreal
  rw [← Set.Ioc_union_Ioi_eq_Ioi hu, setIntegral_union Set.Ioc_disjoint_Ioi_same measurableSet_Ioi]
  · have he : (∑ n ∈ Finset.Icc 1 ⌊u⌋₊, f n * c n) =
        (∑ n ∈ Finset.Icc 1 ⌊u⌋₊, c n * f n) :=
      Finset.sum_congr rfl fun n _ => mul_comm (f n) (c n)
    rw [he] at hab
    change _ = (∑ n ∈ Finset.Icc 1 ⌊u⌋₊, c n * f n) - (partialChi d ⌊u⌋₊ : ℝ) * f u + _
    rw [hab]
    ring
  · exact (integrable_kernel d hd hs zero_lt_one).mono_set Set.Ioc_subset_Ioi_self
  · exact integrable_kernel d hd hs (zero_lt_one.trans_le hu)

theorem ordered_error (d : ℕ) (hd : d % 8 = 3) {s u : ℝ} (hs : 0 < s) (hu : 1 ≤ u) :
    |(∑ n ∈ Finset.Icc 1 ⌊u⌋₊, (chi d n : ℝ) * (n : ℝ)^(-s)) - Lreal d s| ≤
      (d : ℝ) * u^(-s) := by
  have hu0 := zero_lt_one.trans_le hu
  let I := ∫ t in Set.Ioi u, (partialChi d ⌊t⌋₊ : ℝ) * t^(-s-1)
  have hI : |I| ≤ ((d : ℝ)/2)*u^(-s)/s := tail_bound d hd hs hu0
  have htail : |s*I| ≤ ((d : ℝ)/2)*u^(-s) := by
    rw [abs_mul, abs_of_pos hs]
    calc
      _ ≤ s*(((d : ℝ)/2)*u^(-s)/s) := mul_le_mul_of_nonneg_left hI hs.le
      _ = _ := by field_simp
  have hpart : |(partialChi d ⌊u⌋₊ : ℝ)* u^(-s)| ≤ ((d : ℝ)/2)*u^(-s) := by
    have hpow := Real.rpow_nonneg hu0.le (-s)
    rw [abs_mul, abs_of_nonneg hpow]
    exact mul_le_mul_of_nonneg_right (JacobiCharacter.partialChi_real_bound d hd _) hpow
  have he := abel_at_cut d hd hs hu
  have halg :
      (∑ n ∈ Finset.Icc 1 ⌊u⌋₊, (chi d n : ℝ) * (n : ℝ)^(-s)) - Lreal d s =
        (partialChi d ⌊u⌋₊ : ℝ)*u^(-s) - s*I := by
    change Lreal d s = _ - _ + s*I at he
    linarith only [he]
  rw [halg]
  exact (abs_sub _ _).trans (by linarith only [hpart, htail])

theorem ordered_limit (d : ℕ) (hd : d % 8 = 3) {s : ℝ} (hs : 0 < s) :
    Tendsto (fun N : ℕ => ∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ)^(-s))
      atTop (𝓝 (Lreal d s)) := by
  let f (u : ℝ) := ∑ n ∈ Finset.Icc 1 ⌊u⌋₊, (chi d n : ℝ) * (n : ℝ)^(-s)
  have hmajor : Tendsto (fun u : ℝ => (d : ℝ)*u^(-s)) atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_const_nhds (x := (d : ℝ))).mul
      (tendsto_rpow_neg_atTop hs)
  have hdiff : Tendsto (fun u : ℝ => f u - Lreal d s) atTop (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    apply squeeze_zero' (Eventually.of_forall (fun u => norm_nonneg (f u - Lreal d s))) _ hmajor
    filter_upwards [eventually_ge_atTop (1 : ℝ)] with u hu
    simpa only [Real.norm_eq_abs] using ordered_error d hd hs hu
  have hf : Tendsto f atTop (𝓝 (Lreal d s)) := by
    have h := hdiff.add (tendsto_const_nhds (x := Lreal d s))
    simpa only [zero_add, sub_add_cancel] using h
  simpa only [f, Function.comp_def, Nat.floor_natCast] using hf.comp
    (tendsto_natCast_atTop_atTop : Tendsto (fun N : ℕ => (N : ℝ)) atTop atTop)

#print axioms ordered_limit
#print axioms tail_bound
#print axioms abel_at_cut

end A343099.JacobiAbel
