import SignObligations

/-!
# The `Lreal` ↔ `DirichletCharacter.LFunction` bridge at the required pin

The archive defines the real value `Lreal d s` as an Abel integral and proves
(`JacobiAbel.ordered_limit`) that it is the ordered Dirichlet sum for every
`s > 0`.  Here we add the missing bridge to Mathlib's continued L-function of
the actual Jacobi character `complexCharacter d`:

* for `1 < s`, `(Lreal d s : ℂ) = LFunction (complexCharacter d) (s : ℂ)`
  (both sides are the absolutely convergent Dirichlet series);
* at `s = 1`, by continuity of both sides from the right.

Consequences: `Lreal d s ≠ 0` for `1 ≤ s ≤ 2` follows from Mathlib's
`LFunction_ne_zero_of_one_le_re`, and `Im (LFunction (complexCharacter d) (s:ℂ)) = 0`
for `1 ≤ s ≤ 2`.
-/

open Filter Set
open scoped Topology BigOperators

namespace A343099.SignObligations

open JacobiCharacter (chi chi_bounded complexCharacter complexCharacter_natCast
  complexCharacter_ne_one)
open JacobiAbel (Lreal)

theorem summable_weighted (d : ℕ) {s : ℝ} (hs : 1 < s) :
    Summable (fun n : ℕ => (chi d n : ℝ) * (n : ℝ) ^ (-s)) := by
  refine Summable.of_norm_bounded (g := fun n : ℕ => (n : ℝ) ^ (-s)) ?_ ?_
  · exact Real.summable_nat_rpow.mpr (by linarith)
  · intro n
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (Real.rpow_nonneg (Nat.cast_nonneg n) _)]
    have hb : |(chi d n : ℝ)| ≤ 1 := by
      have h := chi_bounded d n
      exact_mod_cast h
    calc |(chi d n : ℝ)| * (n : ℝ) ^ (-s) ≤ 1 * (n : ℝ) ^ (-s) := by
          apply mul_le_mul_of_nonneg_right hb
          exact Real.rpow_nonneg (Nat.cast_nonneg n) _
      _ = (n : ℝ) ^ (-s) := one_mul _

theorem Lreal_eq_tsum (d : ℕ) (hd : d % 8 = 3) {s : ℝ} (hs : 1 < s) :
    Lreal d s = ∑' n : ℕ, (chi d n : ℝ) * (n : ℝ) ^ (-s) := by
  have hsumm := summable_weighted d hs
  have hzero : chi d 0 = 0 := by
    unfold JacobiCharacter.chi
    exact jacobiSym.zero_left (by omega)
  have hkey : ∀ N : ℕ, (∑ n ∈ Finset.range (N + 1), (chi d n : ℝ) * (n : ℝ) ^ (-s))
      = ∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s) := by
    intro N
    rw [Finset.sum_range_succ', hzero]
    simp only [Int.cast_zero, zero_mul, add_zero]
    rw [show Finset.Icc 1 N = Finset.Ico 1 (N + 1) by ext x; simp,
      Finset.sum_Ico_eq_sum_range]
    simp only [Nat.add_sub_cancel]
    congr 1 with k
    rw [Nat.add_comm]
  have h1 : Tendsto (fun N : ℕ => ∑ n ∈ Finset.range (N + 1),
      (chi d n : ℝ) * (n : ℝ) ^ (-s)) atTop (𝓝 (∑' n : ℕ, (chi d n : ℝ) * (n : ℝ) ^ (-s))) :=
    hsumm.hasSum.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1)
  have h2 : Tendsto (fun N : ℕ => ∑ n ∈ Finset.Icc 1 N,
      (chi d n : ℝ) * (n : ℝ) ^ (-s)) atTop (𝓝 (∑' n : ℕ, (chi d n : ℝ) * (n : ℝ) ^ (-s))) :=
    Tendsto.congr' (Eventually.of_forall hkey) h1
  have hlim : Tendsto (fun N : ℕ => ∑ n ∈ Finset.Icc 1 N,
      (chi d n : ℝ) * (n : ℝ) ^ (-s)) atTop (𝓝 (Lreal d s)) :=
    JacobiAbel.ordered_limit d hd (s := s) (by linarith)
  exact tendsto_nhds_unique hlim h2


theorem Lreal_eq_LFunction_complex (d : ℕ) [NeZero d] (hd : d % 8 = 3) {s : ℝ} (hs : 1 < s) :
    (Lreal d s : ℂ) = (complexCharacter d).LFunction (s : ℂ) := by
  rw [Lreal_eq_tsum d hd hs, Complex.ofReal_tsum,
    DirichletCharacter.LFunction_eq_LSeries (complexCharacter d) (by simpa using hs)]
  refine tsum_congr (fun n => ?_)
  by_cases hn : n = 0
  · subst hn
    have hz : chi d 0 = 0 := by
      unfold JacobiCharacter.chi
      exact jacobiSym.zero_left (by omega)
    simp [LSeries.term_zero, hz]
  · have hn1 : (0 : ℝ) < n := by
      have : 0 < n := Nat.pos_of_ne_zero hn
      exact_mod_cast this
    rw [LSeries.term_of_ne_zero hn, complexCharacter_natCast, Complex.ofReal_mul,
      Complex.ofReal_cpow hn1.le, Complex.ofReal_neg, Complex.cpow_neg,
      Complex.ofReal_natCast, div_eq_mul_inv]
    push_cast
    ring


/-- The bridge at `s = 1`, by continuity of both sides from the right. -/
theorem Lreal_one_eq_LFunction (d : ℕ) [NeZero d] (hd : d % 8 = 3) :
    (Lreal d 1 : ℂ) = (complexCharacter d).LFunction (1 : ℂ) := by
  have hcat : ContinuousAt (Lreal d) 1 :=
    (continuousOn_Lreal d hd).continuousAt (Icc_mem_nhds (by norm_num) (by norm_num))
  have hL : Tendsto (fun s : ℝ => (Lreal d s : ℂ)) (𝓝[Set.Ioi (1 : ℝ)] 1)
      (𝓝 ((Lreal d 1 : ℂ))) :=
    (Complex.continuous_ofReal.continuousAt.comp hcat).tendsto.mono_left nhdsWithin_le_nhds
  have hR : Tendsto (fun s : ℝ => (complexCharacter d).LFunction (s : ℂ))
      (𝓝[Set.Ioi (1 : ℝ)] 1) (𝓝 ((complexCharacter d).LFunction (1 : ℂ))) :=
    (((DirichletCharacter.differentiable_LFunction (complexCharacter_ne_one d hd)).continuous
      |>.continuousAt).comp Complex.continuous_ofReal.continuousAt).tendsto.mono_left
      nhdsWithin_le_nhds
  have heq : (fun s : ℝ => (Lreal d s : ℂ)) =ᶠ[𝓝[Set.Ioi (1 : ℝ)] 1]
      (fun s : ℝ => (complexCharacter d).LFunction (s : ℂ)) := by
    filter_upwards [self_mem_nhdsWithin] with s hs
    exact Lreal_eq_LFunction_complex d hd hs
  exact (tendsto_nhds_unique hR (hL.congr' heq)).symm

/-- `Lreal d 1 ≠ 0`: Dirichlet's nonvanishing at `1`, transported across the
bridge. -/
theorem Lreal_one_ne_zero (d : ℕ) [NeZero d] (hd : d % 8 = 3) : Lreal d 1 ≠ 0 := by
  intro h
  have hc : (complexCharacter d).LFunction (1 : ℂ) = 0 := by
    rw [← Lreal_one_eq_LFunction d hd, h]
    simp
  exact DirichletCharacter.LFunction_apply_one_ne_zero (complexCharacter_ne_one d hd) hc

/-- Nonvanishing of the real Abel value on `[1,2]`, free from Mathlib. -/
theorem Lreal_ne_zero_of_one_le (d : ℕ) [NeZero d] (hd : d % 8 = 3) {s : ℝ}
    (hs : 1 ≤ s) (hs2 : s ≤ 2) : Lreal d s ≠ 0 := by
  rcases eq_or_lt_of_le hs with h1 | h1
  · subst h1
    exact Lreal_one_ne_zero d hd
  · intro h0
    have hc : (complexCharacter d).LFunction (s : ℂ) = 0 := by
      rw [← Lreal_eq_LFunction_complex d hd h1, h0]
      simp
    exact DirichletCharacter.LFunction_ne_zero_of_one_le_re (complexCharacter d)
      (Or.inl (complexCharacter_ne_one d hd)) (by simpa using hs) hc

/-- **Pintz nonvanishing alone gives the sign at `31/32`.**
With the `Lreal` ↔ `LFunction` bridge, the `[1,2]` half of the nonvanishing is
Mathlib's, and the anchor at `2` is `Lreal_two_pos`; the only remaining
hypothesis is the interval nonvanishing on `[19/20, 1)`. -/
theorem Lreal_pos_of_pintz_only (d : ℕ) [NeZero d] (hd : d % 8 = 3)
    (hpintz : ∀ s : ℝ, 19/20 ≤ s → s < 1 → Lreal d s ≠ 0) :
    0 < Lreal d (31/32) :=
  Lreal_pos_of_interval_nonzero d hd (continuousOn_Lreal d hd) hpintz
    (fun s hs hs2 => Lreal_ne_zero_of_one_le d hd hs hs2)

#print axioms Lreal_eq_tsum
#print axioms Lreal_eq_LFunction_complex
#print axioms Lreal_one_eq_LFunction
#print axioms Lreal_one_ne_zero
#print axioms Lreal_ne_zero_of_one_le
#print axioms Lreal_pos_of_pintz_only

end A343099.SignObligations
