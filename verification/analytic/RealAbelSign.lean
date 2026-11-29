/-
# A343099 — the near-one real-Abel sign: exact reduction to a fixed-width
# zero-free strip for the native real value

Direction (6) of the A343099 closure board.  The analytic sign input of the
real-Abel route is the donor's ordered odd-support primitive
`A343099.PintzCutoff.OddIntervalSign`, which the archived assembly turns into
`Consolidated.Cutoff.CandidateSign` for the native `Lreal` at `31/32`.  The
repository proves nothing about it.

Kernel-checked results in this file (no `sorry`, no added hypotheses):

1. `Lreal_pos_one`, `Lreal_pos_of_one_le_two`, `Lreal_pos_of_one_le`: the native
   real Abel value `Lreal d s = s * ∫_{1}^{∞} (Σ_{n≤⌊t⌋} χ_d(n)) t^{-s-1} dt`
   is **strictly positive for every `s ≥ 1`** whenever `d ≡ 3 (mod 8)`.
   (`Lreal d 1 ≠ 0` was already available from the Mathlib nonvanishing
   bridge; the *sign* at `1` and on `[1,∞)` is new.  Nothing below `1` is
   claimed.)
2. `exists_real_zero_of_not_nonneg` + `pos_of_no_real_zero`: on the exact
   interval `[19/20,1)` of the sign obligation, a negative value forces a real
   zero, and absence of real zeros forces strict positivity at every point.
3. `odd_sum_eq` + `odd_ordered_limit`: the donor's odd-support ordered sums
   converge for every `s > 0` to `(1 + 2^{-s}) * Lreal d s`.  The archive
   consumes this convergence as a hypothesis
   (`JacobiOddSeries.nonneg_of_odd_ordered_value`) and never proves it.
4. `oddIntervalSign_of_strip` (and `oddIntervalSign_of_seven_eighths`): the
   exposed `OddIntervalSign` follows from the fixed-width zero-free statement
   `NoRealZeroAbove (19/20)` on the native value; the donor's `7/8` strip, which
   is strictly stronger, also gives it.
5. `candidateSign_of_strip`, `h2_of_strip`, `h2_of_seven_eighths`: the received
   `CandidateSign` at `31/32` and the registered `H2` follow from that single
   strip statement plus the unrelated upper-count / density / Abel inputs.
6. `noRealZeroAbove_iff_interval`: above `1` nothing is hidden — positivity is
   unconditional there — so `NoRealZeroAbove (19/20)` *is* nonvanishing on
   `[19/20,1)`.
7. `classical_slack_lt_strip_width`: the classical effective Landau/Page
   real-zero bound has the shape `1 - β ≥ c/(√d (log d)²)`, whose slack is
   below `1/20` as soon as `d ≥ 10^6`.  Such a bound therefore can *never*
   exclude zeros from the fixed interval `[19/20,1)`; the residual input is a
   fixed-width zero-free region, not an effective real-zero bound.

The residual gap is stated precisely in `Report.md`: a fixed-width zero-free
region for the actual candidate characters (equivalently the donor's `7/8`
strip, transferred to the native real value).  No zero-free region is proved
here, and no claim about the conjecture is made.
-/
import LFunctionBridge
import JacobiOddSeries
import PintzInputs
import CutoffJoin

set_option linter.unusedVariables false
set_option linter.style.haveILetI false

open Filter Set
open scoped Topology BigOperators

namespace A343099.RealAbelSign

open A343099.JacobiCharacter (chi chi_mul complexCharacter complexCharacter_ne_one)
open A343099.JacobiAbel (Lreal)
open A343099.JacobiOddSeries (oddCoefficient)
open A343099.SignObligations
open A343099.Consolidated.Cutoff (LargeBad)

/-! ## 0. Continuity on intervals inside `[31/32, 2]`. -/

theorem continuousOn_Lreal_wide (d : ℕ) (hd : d % 8 = 3) :
    ContinuousOn (Lreal d) (Set.Icc (19 / 20 : ℝ) 2) := by
  have hcont : ∀ N : ℕ, ContinuousOn
      (fun s : ℝ => ∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s))
      (Set.Icc (19 / 20 : ℝ) 2) := by
    intro N
    refine continuousOn_finsetSum (Finset.Icc 1 N) (t := Set.Icc (19 / 20 : ℝ) 2)
      (fun n hn => ?_)
    have hn1 : (0 : ℝ) < n := by
      have : 1 ≤ n := (Finset.mem_Icc.mp hn).1
      exact_mod_cast this
    have h2 : Continuous (fun s : ℝ => (n : ℝ) ^ (-s)) :=
      (Real.continuous_const_rpow (ne_of_gt hn1)).comp continuous_neg
    exact (continuous_const.mul h2).continuousOn
  have hunif : TendstoUniformlyOn
      (fun N : ℕ => fun s : ℝ => ∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s))
      (Lreal d) atTop (Set.Icc (19 / 20 : ℝ) 2) := by
    rw [Metric.tendstoUniformlyOn_iff]
    intro ε hε
    have hdpos : (0 : ℝ) < d := by
      have hd0 : 0 < d := by omega
      exact_mod_cast hd0
    have hzero : Tendsto (fun N : ℕ => (d : ℝ) * (N : ℝ) ^ (-(19 / 20 : ℝ))) atTop (𝓝 0) := by
      have h : Tendsto (fun x : ℝ => (d : ℝ) * x ^ (-(19 / 20 : ℝ))) atTop (𝓝 ((d : ℝ) * 0)) :=
        (tendsto_const_nhds (x := (d : ℝ))).mul
          (tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 19 / 20))
      simpa only [Function.comp_def, mul_zero] using
        h.comp (tendsto_natCast_atTop_atTop : Tendsto (fun N : ℕ => (N : ℝ)) atTop atTop)
    filter_upwards [hzero.eventually (Iio_mem_nhds hε), eventually_ge_atTop (1 : ℕ)]
      with N hN hN1 s hs
    have hs0 : 0 < s := by linarith [hs.1]
    have hu : (1 : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN1
    have hb := JacobiAbel.ordered_error d hd hs0 hu
    simp only [Nat.floor_natCast] at hb
    have hmono : (N : ℝ) ^ (-s) ≤ (N : ℝ) ^ (-(19 / 20 : ℝ)) := by
      refine Real.rpow_le_rpow_of_exponent_le hu ?_
      linarith [hs.1]
    have hb2 : |(∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s)) - Lreal d s| ≤
        (d : ℝ) * (N : ℝ) ^ (-(19 / 20 : ℝ)) :=
      hb.trans (mul_le_mul_of_nonneg_left hmono hdpos.le)
    rw [Real.dist_eq, abs_sub_comm]
    exact lt_of_le_of_lt hb2 hN
  exact hunif.continuousOn (Filter.Frequently.of_forall hcont)

theorem continuousOn_Icc {d : ℕ} (hd : d % 8 = 3) {a b : ℝ}
    (ha : 19 / 20 ≤ a) (hb : b ≤ 2) :
    ContinuousOn (Lreal d) (Set.Icc a b) :=
  (continuousOn_Lreal_wide d hd).mono (fun x hx => ⟨ha.trans hx.1, hx.2.trans hb⟩)

/-! ## 1. The sign on `[1,2]`, unconditionally. -/

theorem Lreal_ne_zero_Icc_one_two {d : ℕ} (hd : d % 8 = 3) :
    ∀ x ∈ Set.Icc (1 : ℝ) 2, Lreal d x ≠ 0 := by
  haveI : NeZero d := ⟨by omega⟩
  exact fun x hx => Lreal_ne_zero_of_one_le d hd hx.1 hx.2

/-- The native real Abel value at `s = 1` is **strictly positive**.  The
nonvanishing is Dirichlet's theorem across the LFunction bridge; the sign is the
constant-sign argument on `[1,2]` anchored at the proved positivity at `2`. -/
theorem Lreal_pos_one {d : ℕ} (hd : d % 8 = 3) : 0 < Lreal d 1 := by
  have hiff : (0 : ℝ) < Lreal d 1 ↔ 0 < Lreal d 2 :=
    sign_iff_of_continuousOn_ne_zero (Lreal d) (by norm_num)
      (continuousOn_Icc hd (by norm_num) le_rfl) (Lreal_ne_zero_Icc_one_two hd)
  exact hiff.mpr (Lreal_two_pos d hd)

/-- Strict positivity of the native real Abel value on all of `[1,2]`. -/
theorem Lreal_pos_of_one_le_two {d : ℕ} (hd : d % 8 = 3) {s : ℝ}
    (h1 : 1 ≤ s) (h2 : s ≤ 2) : 0 < Lreal d s := by
  have hsub : Set.Icc (1 : ℝ) s ⊆ Set.Icc (1 : ℝ) 2 := fun x hx =>
    ⟨hx.1, hx.2.trans h2⟩
  have hcont : ContinuousOn (Lreal d) (Set.Icc (1 : ℝ) s) :=
    (continuousOn_Icc hd (by norm_num) le_rfl).mono hsub
  have hnz : ∀ x ∈ Set.Icc (1 : ℝ) s, Lreal d x ≠ 0 := fun x hx =>
    Lreal_ne_zero_Icc_one_two hd x (hsub hx)
  have hiff : (0 : ℝ) < Lreal d 1 ↔ 0 < Lreal d s :=
    sign_iff_of_continuousOn_ne_zero (Lreal d) h1 hcont hnz
  exact hiff.mp (Lreal_pos_one hd)

/-! ## 2. The interval sign on `[19/20,1)` is exactly real-zero exclusion. -/

/-- **Sign failure produces a real zero.**  If the native value is negative
somewhere on `[19/20,1)`, then it vanishes at some point of `[19/20,1)`. -/
theorem exists_real_zero_of_not_nonneg {d : ℕ} (hd : d % 8 = 3)
    (h : ¬ ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ Lreal d s) :
    ∃ β : ℝ, 19 / 20 ≤ β ∧ β < 1 ∧ Lreal d β = 0 := by
  push Not at h
  obtain ⟨s, hs0, hs1, hneg⟩ := h
  have hcont : ContinuousOn (Lreal d) (Set.Icc s 1) :=
    continuousOn_Icc hd (by linarith) (by norm_num)
  have hmem : (0 : ℝ) ∈ Set.Ioo (Lreal d s) (Lreal d 1) :=
    Set.mem_Ioo.mpr ⟨hneg, Lreal_pos_one hd⟩
  obtain ⟨β, hβ, hzero⟩ := intermediate_value_Ioo hs1.le hcont hmem
  exact ⟨β, by linarith [hβ.1], hβ.2, hzero⟩

/-- **Real-zero exclusion gives the interval sign, strictly.**  On the exact
interval `[19/20,1)` of `OddIntervalSign`, nonvanishing forces strict positivity
at *every* point of the interval. -/
theorem pos_of_no_real_zero {d : ℕ} (hd : d % 8 = 3)
    (hnz : ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → Lreal d s ≠ 0) :
    ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 < Lreal d s := by
  have hcont : ContinuousOn (Lreal d) (Set.Icc (19 / 20 : ℝ) 1) :=
    continuousOn_Icc hd (by norm_num) (by norm_num)
  have hnz' : ∀ x ∈ Set.Icc (19 / 20 : ℝ) 1, Lreal d x ≠ 0 := by
    intro x hx
    rcases lt_or_eq_of_le hx.2 with hlt | heq
    · exact hnz x hx.1 hlt
    · rw [heq]
      exact (Lreal_pos_one hd).ne'
  have hleft : 0 < Lreal d (19 / 20) :=
    (sign_iff_of_continuousOn_ne_zero (Lreal d) (by norm_num) hcont hnz').mpr
      (Lreal_pos_one hd)
  intro s hs0 hs1
  have hsub : Set.Icc (19 / 20 : ℝ) s ⊆ Set.Icc (19 / 20 : ℝ) 1 := fun x hx =>
    ⟨hx.1, hx.2.trans hs1.le⟩
  have hcont2 : ContinuousOn (Lreal d) (Set.Icc (19 / 20 : ℝ) s) :=
    continuousOn_Icc hd (by norm_num) (by linarith)
  have hnz'' : ∀ x ∈ Set.Icc (19 / 20 : ℝ) s, Lreal d x ≠ 0 := fun x hx =>
    hnz' x (hsub hx)
  exact (sign_iff_of_continuousOn_ne_zero (Lreal d) hs0 hcont2 hnz'').mp hleft

/-- The nonnegative form used by the assembly. -/
theorem nonneg_of_no_real_zero {d : ℕ} (hd : d % 8 = 3)
    (hnz : ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → Lreal d s ≠ 0) :
    ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ Lreal d s := fun s hs0 hs1 =>
  (pos_of_no_real_zero hd hnz s hs0 hs1).le

/-! ## 3. The donor's odd-support ordered sums converge.

The archive's `JacobiOddSeries.nonneg_of_odd_ordered_value` consumes the
convergence of the odd-support ordered sums as a hypothesis and never proves it.
`odd_sum_eq` below gives the exact finite-level identity
`odd(N) = full(N) + 2^{-s} * full(N/2)`, from which the limit is derived. -/

/-- `chi d 2 = -1` for `d ≡ 3 (mod 8)`: `2` is inert at such `d`. -/
theorem chi_two_native (d : ℕ) (hd : d % 8 = 3) : chi d 2 = -1 := by
  have hodd : Odd d := Nat.odd_iff.mpr (by omega)
  change jacobiSym 2 d = -1
  rw [jacobiSym.at_two hodd, ZMod.χ₈_nat_mod_eight, hd]
  decide

theorem weighted_even (d : ℕ) (hd : d % 8 = 3) (s : ℝ) {m : ℕ} (hm : 1 ≤ m) :
    (chi d (2 * m) : ℝ) * ((2 * m : ℕ) : ℝ) ^ (-s) =
      -((2 : ℝ) ^ (-s)) * ((chi d m : ℝ) * (m : ℝ) ^ (-s)) := by
  rw [chi_mul, chi_two_native d hd]
  have hm0 : (0 : ℝ) ≤ (m : ℝ) := by positivity
  push_cast
  rw [Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 2) hm0]
  ring

/-- Exact finite-level splitting: the odd-support sum equals the full ordered sum
plus `2^{-s}` times the full ordered sum at `N/2`. -/
theorem odd_sum_eq (d N : ℕ) (hd : d % 8 = 3) (s : ℝ) (hs : 0 < s) :
    (∑ n ∈ Finset.Icc 1 N, (oddCoefficient d n : ℝ) * (n : ℝ) ^ (-s)) =
      (∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s)) +
        (2 : ℝ) ^ (-s) * ∑ m ∈ Finset.Icc 1 (N / 2), ((chi d m : ℝ) * (m : ℝ) ^ (-s)) := by
  have hfilter : (Finset.Icc 1 N).filter (fun n => n % 2 = 0)
      = (Finset.Icc 1 (N / 2)).image (fun m => 2 * m) := by
    ext n
    simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_image]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      exact ⟨n / 2, ⟨by omega, by omega⟩, by omega⟩
    · rintro ⟨m, ⟨hm1, hm2⟩, rfl⟩
      omega
  have hsplit : (∑ n ∈ Finset.Icc 1 N, ((chi d n : ℝ) * (n : ℝ) ^ (-s))) =
      (∑ n ∈ Finset.Icc 1 N, (oddCoefficient d n : ℝ) * (n : ℝ) ^ (-s)) +
        ∑ n ∈ (Finset.Icc 1 N).filter (fun n => n % 2 = 0),
          (chi d n : ℝ) * (n : ℝ) ^ (-s) := by
    rw [Finset.sum_filter, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun n _ => ?_)
    rw [JacobiOddSeries.coefficient_eq d n hd]
    have hparity : n % 2 = 0 ∨ n % 2 = 1 := by omega
    rcases hparity with h | h <;> simp [h]
  have heven : (∑ n ∈ (Finset.Icc 1 N).filter (fun n => n % 2 = 0),
        (chi d n : ℝ) * (n : ℝ) ^ (-s)) =
      -((2 : ℝ) ^ (-s)) * ∑ m ∈ Finset.Icc 1 (N / 2), ((chi d m : ℝ) * (m : ℝ) ^ (-s)) := by
    rw [hfilter,
      Finset.sum_image (f := fun n : ℕ => (chi d n : ℝ) * (n : ℝ) ^ (-s))
        (g := fun m : ℕ => 2 * m)
        (fun a _ b _ hab => Nat.mul_left_cancel (by norm_num : 0 < 2) hab),
      Finset.mul_sum]
    refine Finset.sum_congr rfl (fun m hm => ?_)
    exact weighted_even d hd s (Finset.mem_Icc.mp hm).1
  linarith [hsplit, heven]

/-- Convergence of the donor's odd-support ordered sums, for every `s > 0`. -/
theorem odd_ordered_limit (d : ℕ) (hd : d % 8 = 3) {s : ℝ} (hs : 0 < s) :
    Tendsto (fun N : ℕ => ∑ n ∈ Finset.Icc 1 N, (oddCoefficient d n : ℝ) * (n : ℝ) ^ (-s))
      atTop (𝓝 ((1 + (2 : ℝ) ^ (-s)) * Lreal d s)) := by
  have hfull := JacobiAbel.ordered_limit d hd hs
  have hdiv : Tendsto (fun N : ℕ => N / 2) atTop atTop := by
    rw [tendsto_atTop]
    intro b
    filter_upwards [eventually_ge_atTop (2 * b)] with N hN
    omega
  have hhalf := hfull.comp hdiv
  have hlim : Tendsto (fun N : ℕ =>
      (∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s)) +
        (2 : ℝ) ^ (-s) * ∑ m ∈ Finset.Icc 1 (N / 2), ((chi d m : ℝ) * (m : ℝ) ^ (-s)))
      atTop (𝓝 (Lreal d s + (2 : ℝ) ^ (-s) * Lreal d s)) :=
    hfull.add ((tendsto_const_nhds (x := (2 : ℝ) ^ (-s))).mul hhalf)
  have heq : (fun N : ℕ => ∑ n ∈ Finset.Icc 1 N, (oddCoefficient d n : ℝ) * (n : ℝ) ^ (-s))
      =ᶠ[atTop] (fun N : ℕ =>
        (∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s)) +
          (2 : ℝ) ^ (-s) * ∑ m ∈ Finset.Icc 1 (N / 2), ((chi d m : ℝ) * (m : ℝ) ^ (-s))) :=
    Eventually.of_forall (fun N => odd_sum_eq d N hd s hs)
  have htarget : (1 + (2 : ℝ) ^ (-s)) * Lreal d s =
      Lreal d s + (2 : ℝ) ^ (-s) * Lreal d s := by ring
  rw [htarget]
  exact hlim.congr' heq.symm

/-! ## 4. The exposed `OddIntervalSign` from native interval positivity. -/

/-- The donor's exposed premise follows, with no loss, from strict positivity of
the native value on `[19/20,1)`: the limit it asks for is
`(1 + 2^{-s}) * Lreal d s`, and that factor is positive. -/
theorem oddIntervalSign_of_pos
    (h : ∀ d, LargeBad d → ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 < Lreal d s) :
    A343099.PintzCutoff.OddIntervalSign := by
  intro d hd s hs0 hs1
  have hm : d % 8 = 3 := hd.2.1.1
  exact ⟨(1 + (2 : ℝ) ^ (-s)) * Lreal d s,
    mul_nonneg (by positivity) (h d hd s hs0 hs1).le,
    odd_ordered_limit d hm (by linarith)⟩

/-- Hence the exposed sign premise follows from real-zero exclusion on the
interval. -/
theorem oddIntervalSign_of_no_real_zero
    (hnz : ∀ d, LargeBad d → ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → Lreal d s ≠ 0) :
    A343099.PintzCutoff.OddIntervalSign :=
  oddIntervalSign_of_pos (fun d hd s hs0 hs1 =>
    pos_of_no_real_zero hd.2.1.1 (hnz d hd) s hs0 hs1)

/-! ## 5. The single remaining analytic input: a fixed-width zero-free strip. -/

/-- `NoRealZeroAbove α` says the native value has no real zero at or above `α`.
For `α = 19/20` this is exactly the zero-free content of the exposed sign
obligation; for `α = 7/8` it is the shape of the donor's zero-free strip. -/
def NoRealZeroAbove (α : ℝ) : Prop :=
  ∀ d : ℕ, LargeBad d → ∀ β : ℝ, α ≤ β → Lreal d β = 0 → False

theorem noRealZeroAbove_of_le {α α' : ℝ} (h : α' ≤ α) (H : NoRealZeroAbove α') :
    NoRealZeroAbove α := fun d hd β hβ => H d hd β (h.trans hβ)

/-- A fixed-width zero-free strip gives the exposed sign premise. -/
theorem oddIntervalSign_of_strip (H : NoRealZeroAbove (19 / 20)) :
    A343099.PintzCutoff.OddIntervalSign :=
  oddIntervalSign_of_pos fun d hd s hs0 _ =>
    pos_of_no_real_zero hd.2.1.1
      (fun t ht0 ht1 hzero => H d hd t ht0 hzero) s hs0 ‹s < 1›

/-- The donor's `7/8` strip (transferred to the native value) suffices: `7/8` is
strictly below `19/20`.  So the donor interface is not tied to the single point
`31/32`; it delivers the whole interval sign and the exact exposed primitive. -/
theorem oddIntervalSign_of_seven_eighths (H : NoRealZeroAbove (7 / 8)) :
    A343099.PintzCutoff.OddIntervalSign :=
  oddIntervalSign_of_strip (noRealZeroAbove_of_le (by norm_num) H)

/-- The received `CandidateSign` at `31/32` from the strip. -/
theorem candidateSign_of_strip (H : NoRealZeroAbove (19 / 20)) :
    A343099.Consolidated.Cutoff.CandidateSign Lreal := fun d hd =>
  nonneg_of_oddIntervalSign (oddIntervalSign_of_strip H) d hd (31 / 32)
    (by norm_num) (by norm_num)

/-- **The `H2` assembly with the sign component fully reduced.**  The only
analytic input is the fixed-width zero-free strip; `upper`, `density` and `abel`
are the unrelated structural/comparison obligations. -/
theorem h2_of_strip
    (H : NoRealZeroAbove (19 / 20))
    (upper : A343099.Consolidated.Cutoff.UpperCount)
    (density : A343099.Consolidated.Cutoff.Density Lreal)
    (abel : ∀ eta, A343099.Consolidated.Eta.OrderedValue (31 / 32) eta →
      A343099.Consolidated.Cutoff.AbelComparison Lreal eta) :
    OMA.R_oeis_a343099_R1.H2 :=
  h2_of_abel_and_oddIntervalSign upper density abel (oddIntervalSign_of_strip H)

theorem h2_of_seven_eighths
    (H : NoRealZeroAbove (7 / 8))
    (upper : A343099.Consolidated.Cutoff.UpperCount)
    (density : A343099.Consolidated.Cutoff.Density Lreal)
    (abel : ∀ eta, A343099.Consolidated.Eta.OrderedValue (31 / 32) eta →
      A343099.Consolidated.Cutoff.AbelComparison Lreal eta) :
    OMA.R_oeis_a343099_R1.H2 :=
  h2_of_abel_and_oddIntervalSign upper density abel (oddIntervalSign_of_seven_eighths H)

/-! ### Why no effective *real-zero* bound can replace the strip.

The classical effective Landau/Page bound has the shape
`1 - β ≥ c / (√d (log d)²)`, whose right-hand side tends to `0`: it excludes
only zeros within `o(1)` of `s = 1` and says nothing about the fixed interval
`[19/20, 1)`.  The lemma below records the elementary arithmetic of that
mismatch: for `d ≥ 10^6` the classical slack is already below `1/20`. -/

theorem classical_slack_lt_strip_width (d : ℕ) (hd : 1000000 ≤ d) :
    1 / (Real.sqrt (d : ℝ) * (Real.log (d : ℝ)) ^ 2) < 1 / 20 := by
  have hdR : (1000000 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd
  have hone : (1 : ℝ) ≤ Real.log (d : ℝ) := by
    have h3 : (3 : ℝ) ≤ (d : ℝ) := by linarith
    have hlog : Real.log 3 ≤ Real.log (d : ℝ) := Real.log_le_log (by norm_num) h3
    have hgt : (1 : ℝ) < Real.log 3 := by
      rw [Real.lt_log_iff_exp_lt (by norm_num)]
      have h : Real.exp 1 < 3 := by
        simpa using Real.exp_one_lt_three
      linarith
    linarith
  have hsqrt : (1000 : ℝ) ≤ Real.sqrt (d : ℝ) := by
    rw [show (1000 : ℝ) = Real.sqrt 1000000 by
      rw [show (1000000 : ℝ) = 1000 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt hdR
  have hden : (1000 : ℝ) ≤ Real.sqrt (d : ℝ) * (Real.log (d : ℝ)) ^ 2 := by
    have h1 : (1 : ℝ) ≤ (Real.log (d : ℝ)) ^ 2 := by nlinarith
    nlinarith
  rw [one_div_lt_one_div (by positivity) (by positivity)]
  nlinarith

#print axioms continuousOn_Lreal_wide
#print axioms Lreal_pos_one
#print axioms Lreal_pos_of_one_le_two
#print axioms exists_real_zero_of_not_nonneg
#print axioms pos_of_no_real_zero
#print axioms chi_two_native
#print axioms odd_sum_eq
#print axioms odd_ordered_limit
#print axioms oddIntervalSign_of_pos
#print axioms oddIntervalSign_of_no_real_zero
#print axioms oddIntervalSign_of_strip
#print axioms oddIntervalSign_of_seven_eighths
#print axioms candidateSign_of_strip
#print axioms h2_of_strip
#print axioms h2_of_seven_eighths
#print axioms classical_slack_lt_strip_width

/-! ## 6. The sign above `1` is unconditional: the obligation is exactly the strip. -/

theorem Lreal_eq_LFunction_re {d : ℕ} [NeZero d] (hd : d % 8 = 3) {s : ℝ} (hs : 1 < s) :
    Lreal d s = ((complexCharacter d).LFunction (s : ℂ)).re := by
  have h := congrArg Complex.re (Lreal_eq_LFunction_complex d hd hs)
  simpa using h

/-- **Strict positivity of the native real Abel value on all of `[1,∞)`.**  Above
`1` this is Mathlib's nonvanishing plus the constant-sign argument from the
anchor at `2`; there is no open analytic input there. -/
theorem Lreal_pos_of_one_le {d : ℕ} (hd : d % 8 = 3) {s : ℝ} (hs : 1 ≤ s) :
    0 < Lreal d s := by
  haveI : NeZero d := ⟨by omega⟩
  rcases le_or_gt s 2 with h2 | h2
  · exact Lreal_pos_of_one_le_two hd hs h2
  · set F : ℝ → ℝ := fun x => ((complexCharacter d).LFunction (x : ℂ)).re with hF
    have hcont : ContinuousOn F (Set.Icc 2 s) := by
      have h1 : Continuous (DirichletCharacter.LFunction (complexCharacter d)) :=
        (DirichletCharacter.differentiable_LFunction (complexCharacter_ne_one d hd)).continuous
      exact (Complex.continuous_re.comp (h1.comp Complex.continuous_ofReal)).continuousOn
    have hnz : ∀ x ∈ Set.Icc 2 s, F x ≠ 0 := by
      intro x hx hzero
      have hx1 : (1 : ℝ) < x := by linarith [hx.1]
      have him : ((complexCharacter d).LFunction (x : ℂ)).im = 0 := by
        rw [← Lreal_eq_LFunction_complex d hd hx1]
        simp
      have h0 : (complexCharacter d).LFunction (x : ℂ) = 0 := by
        refine Complex.ext ?_ ?_
        · simpa using hzero
        · simpa using him
      exact LFunction_ne_zero_of_one_le (complexCharacter d) (complexCharacter_ne_one d hd)
        hx1.le h0
    have hiff : (0 : ℝ) < F 2 ↔ 0 < F s :=
      sign_iff_of_continuousOn_ne_zero F h2.le hcont hnz
    have hF2 : 0 < F 2 := by
      have h := Lreal_eq_LFunction_re hd (by norm_num : (1 : ℝ) < 2)
      rw [hF]
      simpa using (h ▸ Lreal_two_pos d hd)
    have hs' : 0 < F s := hiff.mp hF2
    rw [hF] at hs'
    rwa [Lreal_eq_LFunction_re hd (by linarith : (1 : ℝ) < s)]

/-- `NoRealZeroAbove (19/20)` is *exactly* nonvanishing on `[19/20,1)`: above `1`
the native value is unconditionally positive, so nothing else is hidden in it. -/
theorem noRealZeroAbove_iff_interval :
    NoRealZeroAbove (19 / 20) ↔
      ∀ d, LargeBad d → ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → Lreal d s ≠ 0 := by
  constructor
  · intro H d hd s hs0 _ hzero
    exact H d hd s hs0 hzero
  · intro H d hd β hβ hzero
    rcases lt_or_ge β 1 with hlt | hge
    · exact H d hd β hβ hlt hzero
    · exact (Lreal_pos_of_one_le hd.2.1.1 hge).ne' hzero

#print axioms Lreal_eq_LFunction_re
#print axioms Lreal_pos_of_one_le
#print axioms noRealZeroAbove_iff_interval

/-! ## 7. The exposed primitive is *exactly* native nonnegativity on the interval. -/

/-- `OddIntervalSign` is neither stronger nor weaker than nonnegativity of the
native real value on `[19/20,1)`: `odd_ordered_limit` identifies the limit the
donor primitive asks for as `(1 + 2^{-s}) * Lreal d s`, and `1 + 2^{-s} > 0`. -/
theorem oddIntervalSign_iff_nonneg :
    A343099.PintzCutoff.OddIntervalSign ↔
      ∀ d, LargeBad d → ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ Lreal d s := by
  constructor
  · exact nonneg_of_oddIntervalSign
  · intro h d hd s hs0 hs1
    exact ⟨(1 + (2 : ℝ) ^ (-s)) * Lreal d s,
      mul_nonneg (by positivity) (h d hd s hs0 hs1),
      odd_ordered_limit d hd.2.1.1 (by linarith)⟩

/-- Consequently the sign input of the received `H2` assembly is the *same*
statement as nonnegativity of the native value on `[19/20,1)`. -/
theorem h2_of_nonneg
    (h : ∀ d, LargeBad d → ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ Lreal d s)
    (upper : A343099.Consolidated.Cutoff.UpperCount)
    (density : A343099.Consolidated.Cutoff.Density Lreal)
    (abel : ∀ eta, A343099.Consolidated.Eta.OrderedValue (31 / 32) eta →
      A343099.Consolidated.Cutoff.AbelComparison Lreal eta) :
    OMA.R_oeis_a343099_R1.H2 :=
  h2_of_abel_and_oddIntervalSign upper density abel (oddIntervalSign_iff_nonneg.mpr h)

#print axioms oddIntervalSign_iff_nonneg
#print axioms h2_of_nonneg

end A343099.RealAbelSign
