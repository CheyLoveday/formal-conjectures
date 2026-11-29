import JacobiAbel
import JacobiCharacter
import JacobiOddSeries
import SignTransfer
import CutoffJoin
import PintzInputs

/-!
# A343099 analytic sign obligations: checked reductions

This file adds, on top of the archived (reconstructed) closure, three things:

* `Lreal_two_pos` : the anchor `0 < Lreal d 2` for the actual Jacobi character,
  proved from the archive's Abel summation plus the absolutely convergent
  series bound `1/4 <= sum chi(n)/n^2`.  No hypothesis.
* `candidateSign_of_intervalSign` / `candidateSign_of_oddIntervalSign` :
  the real-Abel route's premise `0 <= Lreal d (31/32)` follows from the
  Pintz-type interval sign on `[19/20, 1)`, because `31/32` lies in it.
* `Lreal_pos_of_interval_nonzero` : the nonvanishing version: interval
  nonvanishing on `[19/20,1)`, nonvanishing on `[1,2]` and continuity on
  `[31/32,2]` give strict positivity at `31/32` (using the anchor at 2).
-/

open Filter Set
open scoped Topology BigOperators

namespace A343099.SignObligations

open JacobiCharacter (chi chi_one chi_bounded)
open JacobiAbel (Lreal)
open Consolidated.Cutoff (LargeBad)

/-! ## 1. The anchor at `s = 2` for the actual Jacobi character. -/

/-- The archived `endpointTerm` partial sums are the ordered Dirichlet
partial sums of the character at `s = 2`. -/
theorem endpoint_sum_eq (d N : ℕ) :
    (∑ k ∈ Finset.range N,
        Consolidated.Sign.endpointTerm (fun n => (chi d n : ℝ)) k)
      = ∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-(2 : ℝ)) := by
  induction N with
  | zero => simp
  | succ N ih =>
      rw [Finset.sum_range_succ, ih, Finset.sum_Icc_succ_top (by omega)]
      congr 1
      simp only [Consolidated.Sign.endpointTerm]
      rw [Real.rpow_neg (by positivity), Real.rpow_two, div_eq_mul_inv]
      push_cast
      ring

/-- The absolutely convergent value at `2` is positive for the actual
Jacobi character: `1/4 <= Lreal d 2`. -/
theorem Lreal_two_pos (d : ℕ) (hd : d % 8 = 3) : 0 < Lreal d 2 := by
  have hordered : Tendsto (fun n : ℕ =>
      ∑ k ∈ Finset.range n,
        Consolidated.Sign.endpointTerm (fun m => (chi d m : ℝ)) k)
      atTop (𝓝 (Lreal d 2)) := by
    simpa only [endpoint_sum_eq]
      using JacobiAbel.ordered_limit d hd (s := (2 : ℝ)) (by norm_num)
  have hquarter : (1 / 4 : ℝ) ≤ Lreal d 2 :=
    Consolidated.Sign.endpoint_two_of_ordered_value (fun n => (chi d n : ℝ))
      (Lreal d 2) (by simp [chi_one]) (fun n => by
        have h := chi_bounded d n
        exact_mod_cast h) hordered
  linarith

/-! ## 2. The interval sign on `[19/20, 1)` implies the sign at `31/32`. -/

/-- The archive's odd-support interval sign gives nonnegativity of the real
Abel value on the whole interval `[19/20, 1)`. -/
theorem nonneg_of_oddIntervalSign (oddSign : PintzCutoff.OddIntervalSign) :
    ∀ d, LargeBad d → ∀ s : ℝ, 19/20 ≤ s → s < 1 → 0 ≤ Lreal d s := by
  intro d hd s hs0 hs1
  have hd8 : d % 8 = 3 := hd.2.1.1
  obtain ⟨v, hv, hlim⟩ := oddSign d hd s hs0 hs1
  exact JacobiOddSeries.nonneg_of_odd_ordered_value hd8 (by linarith) hv hlim

/-- Plain interval-sign form.  `31/32` lies inside `[19/20, 1)`, so this is
immediate: the point sign is a special case of the interval sign. -/
theorem candidateSign_of_intervalSign
    (h : ∀ d, LargeBad d → ∀ s : ℝ, 19/20 ≤ s → s < 1 → 0 ≤ Lreal d s) :
    ∀ d, LargeBad d → 0 ≤ Lreal d (31/32) := by
  intro d hd
  exact h d hd (31/32) (by norm_num) (by norm_num)

/-- Same, from the archive's concrete odd-support interval sign. -/
theorem candidateSign_of_oddIntervalSign (oddSign : PintzCutoff.OddIntervalSign) :
    ∀ d, LargeBad d → 0 ≤ Lreal d (31/32) := by
  intro d hd
  exact nonneg_of_oddIntervalSign oddSign d hd (31/32) (by norm_num) (by norm_num)

/-! ## 3. Nonvanishing version: interval nonvanishing plus the anchor at 2. -/

/-- Strict positivity at `31/32` from interval nonvanishing on `[19/20,1)`,
nonvanishing on `[1,2]`, continuity on `[31/32,2]`, and the (proved) anchor at
`2`.  This is the form that matches a *nonvanishing* interval theorem. -/
theorem Lreal_pos_of_interval_nonzero (d : ℕ) (hd : d % 8 = 3)
    (hcont : ContinuousOn (Lreal d) (Set.Icc (31/32 : ℝ) 2))
    (hpintz : ∀ s : ℝ, 19/20 ≤ s → s < 1 → Lreal d s ≠ 0)
    (hge1 : ∀ s : ℝ, 1 ≤ s → s ≤ 2 → Lreal d s ≠ 0) :
    0 < Lreal d (31/32) := by
  refine Consolidated.Sign.positive_left_of_nonzero (Lreal d) (by norm_num) hcont ?_
    (Lreal_two_pos d hd)
  intro s hs
  rcases lt_trichotomy s 1 with hlt | heq | hgt
  · exact hpintz s (by linarith [hs.1]) hlt
  · subst heq
    exact hge1 1 le_rfl hs.2
  · exact hge1 s hgt.le hs.2


/-! ## 3b. Continuity of the real Abel value on `[31/32, 2]` (unconditional). -/

/-- `Lreal d` is continuous on `[31/32,2]`: the ordered partial sums converge
uniformly there with error `d * N ^ (-31/32)`, and each partial sum is
continuous.  This discharges the continuity hypothesis used by the transfer
lemma. -/
theorem continuousOn_Lreal (d : ℕ) (hd : d % 8 = 3) :
    ContinuousOn (Lreal d) (Set.Icc (31/32 : ℝ) 2) := by
  have hcont : ∀ N : ℕ, ContinuousOn
      (fun s : ℝ => ∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s))
      (Set.Icc (31/32 : ℝ) 2) := by
    intro N
    refine continuousOn_finsetSum (Finset.Icc 1 N) (t := Set.Icc (31/32 : ℝ) 2)
      (fun n hn => ?_)
    have hn1 : (0 : ℝ) < n := by
      have : 1 ≤ n := (Finset.mem_Icc.mp hn).1
      exact_mod_cast this
    have h2 : Continuous (fun s : ℝ => (n : ℝ) ^ (-s)) :=
      (Real.continuous_const_rpow (ne_of_gt hn1)).comp continuous_neg
    exact (continuous_const.mul h2).continuousOn
  have hunif : TendstoUniformlyOn
      (fun N : ℕ => fun s : ℝ => ∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s))
      (Lreal d) atTop (Set.Icc (31/32 : ℝ) 2) := by
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    have hdpos : (0 : ℝ) < d := by
      have hd0 : 0 < d := by omega
      exact_mod_cast hd0
    have hzero : Tendsto (fun N : ℕ => (d : ℝ) * (N : ℝ) ^ (-(31/32 : ℝ))) atTop (𝓝 0) := by
      have h : Tendsto (fun x : ℝ => (d : ℝ) * x ^ (-(31/32 : ℝ))) atTop (𝓝 ((d : ℝ) * 0)) :=
        (tendsto_const_nhds (x := (d : ℝ))).mul
          (tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 31/32))
      simpa only [Function.comp_def, mul_zero] using
        h.comp (tendsto_natCast_atTop_atTop : Tendsto (fun N : ℕ => (N : ℝ)) atTop atTop)
    filter_upwards [hzero.eventually (Iio_mem_nhds hε), eventually_ge_atTop (1 : ℕ)]
      with N hN hN1 s hs
    have hs0 : 0 < s := by linarith [hs.1]
    have hu : (1 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN1
    have hb := JacobiAbel.ordered_error d hd hs0 hu
    simp only [Nat.floor_natCast] at hb
    have hmono : (N : ℝ) ^ (-s) ≤ (N : ℝ) ^ (-(31/32 : ℝ)) := by
      refine Real.rpow_le_rpow_of_exponent_le hu ?_
      linarith [hs.1]
    have hb2 : |(∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s)) - Lreal d s| ≤
        (d : ℝ) * (N : ℝ) ^ (-(31/32 : ℝ)) :=
      hb.trans (mul_le_mul_of_nonneg_left hmono hdpos.le)
    rw [Real.dist_eq, abs_sub_comm]
    exact lt_of_le_of_lt hb2 hN
  exact hunif.continuousOn (Filter.Frequently.of_forall hcont)


/-- The nonvanishing version with continuity discharged: only the two interval
nonvanishing statements are hypotheses. -/
theorem Lreal_pos_of_pintz_nonzero (d : ℕ) (hd : d % 8 = 3)
    (hpintz : ∀ s : ℝ, 19/20 ≤ s → s < 1 → Lreal d s ≠ 0)
    (hge1 : ∀ s : ℝ, 1 ≤ s → s ≤ 2 → Lreal d s ≠ 0) :
    0 < Lreal d (31/32) :=
  Lreal_pos_of_interval_nonzero d hd (continuousOn_Lreal d hd) hpintz hge1


/-! ## 4. The real-Abel H2 assembly with the interval sign in place of the
point sign. -/

theorem h2_of_abel_and_interval_sign
    (upper : Consolidated.Cutoff.UpperCount)
    (density : Consolidated.Cutoff.Density Lreal)
    (abel : ∀ eta, Consolidated.Eta.OrderedValue (31 / 32) eta →
      Consolidated.Cutoff.AbelComparison Lreal eta)
    (intervalSign : ∀ d, LargeBad d → ∀ s : ℝ, 19/20 ≤ s → s < 1 → 0 ≤ Lreal d s) :
    OMA.R_oeis_a343099_R1.H2 := by
  obtain ⟨eta, heta, hordered⟩ :=
    Consolidated.Eta.exists_ordered_eta_positive (by norm_num : (0 : ℝ) < 31/32)
  exact Consolidated.Cutoff.h2_from_revised_comparison Lreal eta heta.le upper density
    (abel eta hordered) (candidateSign_of_intervalSign intervalSign)

theorem h2_of_abel_and_oddIntervalSign
    (upper : Consolidated.Cutoff.UpperCount)
    (density : Consolidated.Cutoff.Density Lreal)
    (abel : ∀ eta, Consolidated.Eta.OrderedValue (31 / 32) eta →
      Consolidated.Cutoff.AbelComparison Lreal eta)
    (oddSign : PintzCutoff.OddIntervalSign) :
    OMA.R_oeis_a343099_R1.H2 :=
  h2_of_abel_and_interval_sign upper density abel (fun d hd s hs0 hs1 =>
    nonneg_of_oddIntervalSign oddSign d hd s hs0 hs1)


/-! ## 6. The donor `7/8` theorem, and what it would give for the sign.

The external openai/math theorem `LFunction_ne_zero_of_seven_eighths_lt_re` states:
for `7/8 < re s`, `LFunction χ s ≠ 0` (except the principal pole at `1`).  It is a
*nonvanishing* statement.  With (i) real-valuedness of `LFunction χ` on the real
line, (ii) the positivity anchor at `s = 2`, and (iii) Mathlib's own
nonvanishing for `re s ≥ 1`, nonvanishing on `[31/32, 2]` becomes available, and
the interval transfer gives the sign at `31/32`.  This theorem isolates exactly
that: the donor theorem would close the `31/32` sign obligation modulo (i) and
(ii) alone. -/

/-- Mathlib's nonvanishing at `re s ≥ 1`, in real-parameter form. -/
theorem LFunction_ne_zero_of_one_le {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N)
    (hχ : χ ≠ 1) {s : ℝ} (hs : 1 ≤ s) :
    DirichletCharacter.LFunction χ (s : ℂ) ≠ 0 :=
  DirichletCharacter.LFunction_ne_zero_of_one_le_re χ (Or.inl hχ) (by simpa using hs)

theorem LFunction_sign_at_31_32_of_seven_eighths {N : ℕ} [NeZero N]
    (χ : DirichletCharacter ℂ N) (hχ : χ ≠ 1)
    (hreal : ∀ s : ℝ, (DirichletCharacter.LFunction χ (s : ℂ)).im = 0)
    (hanchor : 0 < (DirichletCharacter.LFunction χ (2 : ℂ)).re)
    (h78 : ∀ s : ℝ, 7/8 < s → DirichletCharacter.LFunction χ (s : ℂ) ≠ 0) :
    0 < (DirichletCharacter.LFunction χ ((31/32 : ℝ) : ℂ)).re := by
  set f : ℝ → ℝ := fun s => (DirichletCharacter.LFunction χ (s : ℂ)).re with hf
  have hcont : ContinuousOn f (Set.Icc (31/32 : ℝ) 2) := by
    have h1 : Continuous (DirichletCharacter.LFunction χ) :=
      (DirichletCharacter.differentiable_LFunction hχ).continuous
    exact (Complex.continuous_re.comp (h1.comp Complex.continuous_ofReal)).continuousOn
  refine Consolidated.Sign.positive_left_of_nonzero f (by norm_num) hcont ?_
    (by simpa [hf] using hanchor)
  intro s hs hs0
  have him : (DirichletCharacter.LFunction χ (s : ℂ)).im = 0 := hreal s
  have hz : DirichletCharacter.LFunction χ (s : ℂ) = 0 := by
    apply Complex.ext
    · simpa [hf] using hs0
    · simpa using him
  rcases lt_trichotomy s 1 with hlt | heq | hgt
  · exact h78 s (by linarith [hs.1]) hz
  · subst heq
    exact DirichletCharacter.LFunction_apply_one_ne_zero hχ hz
  · exact LFunction_ne_zero_of_one_le χ hχ hgt.le hz

/-! ## 5. Adverse controls: nonvanishing is not a sign. -/

/-- Interval nonvanishing on the half-open `[31/32,1)` alone does not give the
sign at `31/32`.  So a premise stated only as nonvanishing cannot replace
nonnegativity without an anchor. -/
theorem nonvanishing_interval_alone_insufficient :
    ¬ ∀ L : ℝ → ℝ,
        (∀ s ∈ Set.Ico (31/32 : ℝ) 1, L s ≠ 0) → 0 ≤ L (31/32) := by
  intro h
  have h' : ∀ s ∈ Set.Ico (31/32 : ℝ) 1, (fun x : ℝ => x - 1) s ≠ 0 := by
    intro s hs hzero
    have h1 : s = 1 := by linarith
    exact absurd h1 (ne_of_lt hs.2)
  have := h (fun x : ℝ => x - 1) h'
  norm_num at this

/-- Continuity and nonvanishing on the closed interval still do not give the
direction of the sign. -/
theorem nonvanishing_closed_interval_no_sign :
    ¬ ∀ L : ℝ → ℝ, ContinuousOn L (Set.Icc (31/32 : ℝ) 1) →
        (∀ s ∈ Set.Icc (31/32 : ℝ) 1, L s ≠ 0) → 0 ≤ L (31/32) := by
  intro h
  have hc : ContinuousOn (fun _ : ℝ => (-1 : ℝ)) (Set.Icc (31/32 : ℝ) 1) :=
    continuous_const.continuousOn
  have hn : ∀ s ∈ Set.Icc (31/32 : ℝ) 1, (fun _ : ℝ => (-1 : ℝ)) s ≠ 0 := by
    intro s hs
    norm_num
  have := h (fun _ => (-1 : ℝ)) hc hn
  norm_num at this

/-- The correct content of interval nonvanishing: the sign is constant, so an
anchor at one endpoint fixes it everywhere. -/
theorem sign_iff_of_continuousOn_ne_zero (f : ℝ → ℝ) {a b : ℝ} (hab : a ≤ b)
    (hcont : ContinuousOn f (Set.Icc a b)) (hnz : ∀ x ∈ Set.Icc a b, f x ≠ 0) :
    (0 < f a ↔ 0 < f b) := by
  constructor
  · intro ha
    by_contra! hb
    have hcont' : ContinuousOn (fun x => -f x) (Set.Icc a b) := hcont.neg
    have hle : -f a ≤ 0 := by linarith
    have hge : 0 ≤ -f b := by linarith
    obtain ⟨x, hx, hz⟩ := intermediate_value_Icc hab hcont' ⟨hle, hge⟩
    exact hnz x hx (by linarith [hz])
  · intro hb
    by_contra! ha
    obtain ⟨x, hx, hz⟩ := intermediate_value_Icc hab hcont ⟨ha, hb.le⟩
    exact hnz x hx hz

#print axioms Lreal_two_pos
#print axioms candidateSign_of_intervalSign
#print axioms nonneg_of_oddIntervalSign
#print axioms candidateSign_of_oddIntervalSign
#print axioms continuousOn_Lreal
#print axioms Lreal_pos_of_interval_nonzero
#print axioms Lreal_pos_of_pintz_nonzero
#print axioms h2_of_abel_and_interval_sign
#print axioms h2_of_abel_and_oddIntervalSign
#print axioms nonvanishing_interval_alone_insufficient
#print axioms nonvanishing_closed_interval_no_sign
#print axioms sign_iff_of_continuousOn_ne_zero
#print axioms LFunction_ne_zero_of_one_le
#print axioms LFunction_sign_at_31_32_of_seven_eighths

end A343099.SignObligations
