/-
A343099 / swarm smx23gemu, member m6, direction d6.

Scoped audit of the exposed abstract premise
`A343099.PintzCutoff.GeneralPintzLower`
(`erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/PintzInputs.lean`)
and of the quantitative `L(1)` lower bound it demands on the candidate characters.

Nothing here proves the A343099 conjecture, and nothing here reproves Pintz's theorem.
Proved here (each with only `propext`, `Classical.choice`, `Quot.sound`):

* `GenPintzLower` — the exposed premise, transcribed verbatim (same hypotheses, same
  order, same conclusion), so the audit can be checked against the source text.
* `one_le_a_one` — the premise's hypotheses force `1 ≤ a 1` (hypothesis 4 at `j = 1`).
  So the premise is non-vacuous and its conclusion can never exceed `1`.
* `genPintz_of_nonneg` — the premise holds outright for coefficient sequences with
  `0 ≤ a n`.  Hence its entire mathematical content lies in the sign-changing case.
* `loneLower_iff_regulator` — under the (unproved, classical) real-quadratic class
  number formula `L(1,chi_d) = 2 h(d) R(d) / sqrt d`, the pipeline's `LOneLower` is
  *equivalent* to the arithmetic statement `sqrt d / (4 (log d + 16)) ≤ h(d) R(d)`.
  This is the exact arithmetic form of the missing input.
* `log_regulator_insufficient` — for every `d ≥ 10^8`,
  `4 log((1 + sqrt d)/2) (log d + 16) < sqrt d`: the elementary unconditional data
  (`h ≥ 1` with the smallest possible fundamental-unit regulator
  `R ≥ log((1 + sqrt d)/2)`) is *strictly* weaker than what `LOneLower` needs.
  No argument resting on those two facts alone can close the obligation.
* `classNumber_lower_of_loneLower` — conversely, `LOneLower` together with the
  density inequality `L(1) sqrt d ≤ (18/5) h(-d)` (available in the pipeline) forces
  `5 sqrt d / (36 (log d + 16)) ≤ h(-d)`.  Every arithmetic inequality currently
  proved in the repository bounds `L(1)` and class numbers from *above*; this records
  the exact direction that is missing.
-/
import Mathlib

namespace A343099.PintzAudit

open Filter Finset
open scoped BigOperators Topology

/-! ## 1. The exposed abstract premise, transcribed verbatim -/

/-- The abstract lower-bound theorem used by the candidate tree, copied verbatim from
`candidate/PintzInputs.lean` (namespace `A343099.PintzCutoff`): same binder order,
same six hypotheses, same conclusion. -/
def GenPintzLower : Prop :=
  ∀ (a : ℕ → ℝ) (M : ℝ) (L : ℝ → ℝ),
    (∀ n, |a n| ≤ 1) →
    (∀ N, |∑ n ∈ Icc 1 N, a n| ≤ M) →
    (∀ k : ℕ, 0 ≤ ∑ n ∈ k.divisors, a n) →
    (∀ j : ℕ, 0 < j → 1 ≤ ∑ n ∈ (j ^ 2).divisors, a n) →
    (∀ s : ℝ, 0 < s → Tendsto
      (fun N : ℕ => ∑ n ∈ Icc 1 N, a n * (n : ℝ) ^ (-s)) atTop (𝓝 (L s))) →
    (∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ L s) →
    1000000 ≤ M → 1 / (2 * (Real.log M + 16)) ≤ L 1

/-! ## 2. What the hypotheses force -/

/-- Hypothesis 4 at `j = 1` (the divisor condition on the first square) reads
`1 ≤ a 1`: every admissible sequence has leading coefficient at least one. -/
theorem one_le_a_one {a : ℕ → ℝ}
    (h4 : ∀ j : ℕ, 0 < j → 1 ≤ ∑ n ∈ (j ^ 2).divisors, a n) : 1 ≤ a 1 := by
  simpa using h4 1 (by norm_num)

/-- A nonnegative admissible sequence satisfies the premise's conclusion outright:
`L 1` dominates `a 1 ≥ 1`, while the claimed lower bound is at most `1` because
`M ≥ 10^6` forces `log M + 16 ≥ 16`.  The content of `GenPintzLower` is therefore
entirely in the sign-changing case. -/
theorem genPintz_of_nonneg (a : ℕ → ℝ) (M : ℝ) (L : ℝ → ℝ)
    (h4 : ∀ j : ℕ, 0 < j → 1 ≤ ∑ n ∈ (j ^ 2).divisors, a n)
    (h5 : ∀ s : ℝ, 0 < s → Tendsto
      (fun N : ℕ => ∑ n ∈ Icc 1 N, a n * (n : ℝ) ^ (-s)) atTop (𝓝 (L s)))
    (hnonneg : ∀ n, 0 ≤ a n) (hM : 1000000 ≤ M) :
    1 / (2 * (Real.log M + 16)) ≤ L 1 := by
  have hMpos : (0 : ℝ) < M := by
    have : (0 : ℝ) < (1000000 : ℝ) := by norm_num
    linarith
  have hlogM : 0 ≤ Real.log M := Real.log_nonneg (by linarith)
  have hterm : ∀ N : ℕ, 1 ≤ N → a 1 ≤ ∑ n ∈ Icc 1 N, a n * (n : ℝ) ^ (-1 : ℝ) := by
    intro N hN
    have hmem : 1 ∈ Icc 1 N := Finset.mem_Icc.mpr ⟨le_rfl, hN⟩
    have hsplit := Finset.add_sum_erase (Icc 1 N) (fun n => a n * (n : ℝ) ^ (-1 : ℝ)) hmem
    simp only [Nat.cast_one] at hsplit
    have hnonneg' : 0 ≤ ∑ n ∈ (Icc 1 N).erase 1, a n * (n : ℝ) ^ (-1 : ℝ) := by
      refine Finset.sum_nonneg ?_
      intro n _
      have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
      have hr : (0 : ℝ) ≤ (n : ℝ) ^ (-1 : ℝ) := Real.rpow_nonneg hn _
      exact mul_nonneg (hnonneg n) hr
    have hone : a 1 * ((1 : ℝ) ^ (-1 : ℝ)) = a 1 := by norm_num
    rw [← hsplit, hone]
    linarith
  have hlim : Tendsto (fun N : ℕ => ∑ n ∈ Icc 1 N, a n * (n : ℝ) ^ (-1 : ℝ))
      atTop (𝓝 (L 1)) := h5 1 one_pos
  have hge : a 1 ≤ L 1 :=
    le_of_tendsto_of_tendsto tendsto_const_nhds hlim
      (eventually_atTop.mpr ⟨1, fun N hN => hterm N hN⟩)
  have ha1 : 1 ≤ a 1 := one_le_a_one h4
  have hconst : 1 / (2 * (Real.log M + 16)) ≤ 1 := by
    have hden : (0 : ℝ) < 2 * (Real.log M + 16) := by linarith
    rw [div_le_one hden]
    linarith
  linarith

/-! ## 3. The arithmetic content of the missing input -/

/-- Under the real-quadratic class number formula `L(1,chi_d) = 2 h(d) R(d) / sqrt d`
(stated as an explicit hypothesis: it is a separate classical identity, not available
in this repository), `LOneLower` is equivalent to the arithmetic lower bound
`sqrt d / (4 (log d + 16)) ≤ h(d) R(d)`, i.e. to a lower bound for
`h(d) · R(d) = h(d) · log eps_d`. -/
theorem loneLower_iff_regulator (Lfun hR : ℕ → ℝ)
    (hcnf : ∀ d : ℕ, Lfun d = 2 * hR d / Real.sqrt (d : ℝ)) :
    (∀ d : ℕ, 1 ≤ d → 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lfun d) ↔
      (∀ d : ℕ, 1 ≤ d → Real.sqrt (d : ℝ) / (4 * (Real.log (d : ℝ) + 16)) ≤ hR d) := by
  have key : ∀ d : ℕ, 1 ≤ d →
      (1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lfun d ↔
        Real.sqrt (d : ℝ) / (4 * (Real.log (d : ℝ) + 16)) ≤ hR d) := by
    intro d hd
    have hdpos : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
    have hsq : (0 : ℝ) < Real.sqrt (d : ℝ) := Real.sqrt_pos.mpr hdpos
    have hlogd : 0 ≤ Real.log (d : ℝ) := Real.log_nonneg (by exact_mod_cast hd)
    have hden : (0 : ℝ) < 4 * (Real.log (d : ℝ) + 16) := by linarith
    rw [hcnf d]
    constructor
    · intro h
      have h2 : (0 : ℝ) < 2 * (Real.log (d : ℝ) + 16) := by linarith
      have h3 : (1 : ℝ) ≤ (2 * hR d / Real.sqrt (d : ℝ)) * (2 * (Real.log (d : ℝ) + 16)) :=
        (div_le_iff₀ h2).mp h
      have h4 : Real.sqrt (d : ℝ) ≤ hR d * (4 * (Real.log (d : ℝ) + 16)) := by
        have h5 := mul_le_mul_of_nonneg_right h3 hsq.le
        have h6 : (2 * hR d / Real.sqrt (d : ℝ)) * (2 * (Real.log (d : ℝ) + 16)) * Real.sqrt (d : ℝ)
            = hR d * (4 * (Real.log (d : ℝ) + 16)) := by
          field_simp
          ring
        linarith [h6 ▸ h5]
      rw [div_le_iff₀ hden]
      linarith
    · intro h
      have h3 : Real.sqrt (d : ℝ) ≤ hR d * (4 * (Real.log (d : ℝ) + 16)) :=
        (div_le_iff₀ hden).mp h
      have h2 : (0 : ℝ) < 2 * (Real.log (d : ℝ) + 16) := by linarith
      have h4 : Real.sqrt (d : ℝ) ≤ hR d * (4 * (Real.log (d : ℝ) + 16)) := by linarith
      have h6 : (2 * hR d / Real.sqrt (d : ℝ)) * (2 * (Real.log (d : ℝ) + 16)) * Real.sqrt (d : ℝ)
          = hR d * (4 * (Real.log (d : ℝ) + 16)) := by
        field_simp
        ring
      have h7 : (1 : ℝ) * Real.sqrt (d : ℝ)
          ≤ ((2 * hR d / Real.sqrt (d : ℝ)) * (2 * (Real.log (d : ℝ) + 16))) * Real.sqrt (d : ℝ) := by
        rw [h6]; linarith
      have h8 : (1 : ℝ) ≤ (2 * hR d / Real.sqrt (d : ℝ)) * (2 * (Real.log (d : ℝ) + 16)) :=
        le_of_mul_le_mul_right h7 hsq
      rw [div_le_iff₀ h2]
      linarith
  exact ⟨fun h d hd => (key d hd).mp (h d hd), fun h d hd => (key d hd).mpr (h d hd)⟩

/-- The elementary unconditional facts give `h ≥ 1` and the smallest possible
fundamental-unit regulator `R ≥ log((1 + sqrt d)/2)` (a fundamental unit of a real
quadratic order of discriminant `d` is `(a + b sqrt d)/2` with `a, b ≥ 1`).  For every
`d ≥ 10^8` that data is *strictly weaker* than the requirement isolated in
`loneLower_iff_regulator`.  So no proof of `LOneLower` can rest on those facts alone. -/
theorem log_regulator_insufficient (d : ℕ) (hd : 10 ^ 8 ≤ d) :
    4 * Real.log ((1 + Real.sqrt (d : ℝ)) / 2) * (Real.log (d : ℝ) + 16) <
      Real.sqrt (d : ℝ) := by
  have hdpos : (0 : ℝ) < (d : ℝ) := by
    have h0 : (0 : ℝ) < (10 : ℝ) ^ 8 := by norm_num
    exact_mod_cast (by omega : 0 < d)
  set x : ℝ := Real.sqrt (d : ℝ) with hxdef
  have hxpos : (0 : ℝ) < x := by rw [hxdef]; exact Real.sqrt_pos.mpr hdpos
  have hx4 : 10000 ≤ x := by
    rw [hxdef]
    have h1 : Real.sqrt ((10 : ℝ) ^ 8) ≤ Real.sqrt (d : ℝ) :=
      Real.sqrt_le_sqrt (by exact_mod_cast hd)
    have h2 : Real.sqrt ((10 : ℝ) ^ 8) = 10000 := by
      rw [show ((10 : ℝ) ^ 8) = (10000 : ℝ) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    linarith
  have hlogd : Real.log (d : ℝ) = 2 * Real.log x := by
    rw [hxdef, Real.log_sqrt hdpos.le]; ring
  suffices h : 4 * Real.log ((1 + x) / 2) * (Real.log (d : ℝ) + 16) < x by
    simpa [hxdef] using h
  have hhalf : Real.log ((1 + x) / 2) ≤ Real.log x := by
    refine Real.log_le_log (by linarith) ?_
    linarith
  have hlognn : 0 ≤ Real.log x := Real.log_nonneg (by linarith)
  set v : ℝ := x ^ ((8 : ℝ)⁻¹) with hvdef
  have hvpos : (0 : ℝ) < v := Real.rpow_pos_of_pos hxpos _
  have hv8 : v ^ 8 = x := Real.rpow_inv_natCast_pow hxpos.le (by norm_num)
  have hv3 : 3 ≤ v := by
    by_contra hlt
    push_neg at hlt
    have h1 : v ^ 8 < (3 : ℝ) ^ 8 := pow_lt_pow_left₀ hlt hvpos.le (by norm_num)
    have h2 : (3 : ℝ) ^ 8 = 6561 := by norm_num
    rw [h2, hv8] at h1
    linarith
  have hlogx : Real.log x ≤ 8 * v := by
    have h := Real.log_le_rpow_div hxpos.le (show (0 : ℝ) < 1 / 8 by norm_num)
    have he : (1 : ℝ) / 8 = (8 : ℝ)⁻¹ := by norm_num
    have hval : x ^ ((8 : ℝ)⁻¹) / ((8 : ℝ)⁻¹) = 8 * v := by
      rw [hvdef]; field_simp
    rw [he] at h
    linarith [hval ▸ h]
  have hmain : 8 * (Real.log x) ^ 2 + 64 * Real.log x < x := by
    have hsq : (Real.log x) ^ 2 ≤ (8 * v) ^ 2 := pow_le_pow_left₀ hlognn hlogx 2
    have hv6 : (729 : ℝ) ≤ v ^ 6 := by
      have h3 : (3 : ℝ) ^ 6 = 729 := by norm_num
      calc (729 : ℝ) = 3 ^ 6 := h3.symm
        _ ≤ v ^ 6 := pow_le_pow_left₀ (by norm_num) hv3 6
    have hlt : (512 : ℝ) + 512 / v < 729 := by
      have h4 : 512 / v ≤ 512 / 3 :=
        div_le_div_of_nonneg_left (by norm_num) (by norm_num) hv3
      have h5 : (512 : ℝ) / 3 < 217 := by norm_num
      linarith
    have hkey : 512 * v ^ 2 + 512 * v < 729 * v ^ 2 := by
      have hv2 : (0 : ℝ) < v ^ 2 := by positivity
      have h6 := mul_lt_mul_of_pos_right hlt hv2
      have h7 : ((512 : ℝ) + 512 / v) * v ^ 2 = 512 * v ^ 2 + 512 * v := by
        field_simp
      linarith [h7 ▸ h6]
    have hbig : 729 * v ^ 2 ≤ v ^ 8 := by
      have h8 : v ^ 8 = v ^ 2 * v ^ 6 := by ring
      rw [h8]
      calc (729 : ℝ) * v ^ 2 ≤ v ^ 6 * v ^ 2 :=
            mul_le_mul_of_nonneg_right hv6 (by positivity : (0 : ℝ) ≤ v ^ 2)
        _ = v ^ 2 * v ^ 6 := by ring
    have hsq2 : 8 * (Real.log x) ^ 2 ≤ 512 * v ^ 2 := by nlinarith [hsq]
    have hlin : 64 * Real.log x ≤ 512 * v := by nlinarith [hlogx]
    linarith
  calc 4 * Real.log ((1 + x) / 2) * (Real.log (d : ℝ) + 16)
      ≤ 4 * Real.log x * (2 * Real.log x + 16) := by
        have h1 : 4 * Real.log ((1 + x) / 2) ≤ 4 * Real.log x := by linarith
        have h2 : (0 : ℝ) ≤ 2 * Real.log x + 16 := by linarith
        rw [hlogd]
        nlinarith [h1, h2, hlognn]
    _ = 8 * (Real.log x) ^ 2 + 64 * Real.log x := by ring
    _ < x := hmain

/-- Corollary: `LOneLower`, together with the density inequality
`L(1) sqrt d ≤ (18/5) h(-d)` that the pipeline already derives, *forces* a class-number
lower bound `5 sqrt d / (36 (log d + 16)) ≤ h(-d)`.  The repository's proved arithmetic
supplies upper bounds on `L(1)` and on class numbers; the missing input is this lower
bound, which is not available in it. -/
theorem classNumber_lower_of_loneLower (d : ℕ) (hd : 1 ≤ d) (Lfun hc : ℝ)
    (hdensity : Lfun * Real.sqrt (d : ℝ) ≤ (18 / 5) * hc)
    (hlow : 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lfun) :
    Real.sqrt (d : ℝ) / ((36 / 5) * (Real.log (d : ℝ) + 16)) ≤ hc := by
  have hdpos : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
  have hsq : (0 : ℝ) < Real.sqrt (d : ℝ) := Real.sqrt_pos.mpr hdpos
  have hlogd : 0 ≤ Real.log (d : ℝ) := Real.log_nonneg (by exact_mod_cast hd)
  have hmul : (1 / (2 * (Real.log (d : ℝ) + 16))) * Real.sqrt (d : ℝ)
      ≤ Lfun * Real.sqrt (d : ℝ) := mul_le_mul_of_nonneg_right hlow hsq.le
  have hchain : Real.sqrt (d : ℝ) / (2 * (Real.log (d : ℝ) + 16)) ≤ (18 / 5) * hc := by
    calc Real.sqrt (d : ℝ) / (2 * (Real.log (d : ℝ) + 16))
        = (1 / (2 * (Real.log (d : ℝ) + 16))) * Real.sqrt (d : ℝ) := by ring
      _ ≤ Lfun * Real.sqrt (d : ℝ) := hmul
      _ ≤ (18 / 5) * hc := hdensity
  have hchain2 : Real.sqrt (d : ℝ) ≤ (18 / 5) * hc * (2 * (Real.log (d : ℝ) + 16)) := by
    have h1 : Real.sqrt (d : ℝ) / (2 * (Real.log (d : ℝ) + 16)) * (2 * (Real.log (d : ℝ) + 16))
        ≤ (18 / 5) * hc * (2 * (Real.log (d : ℝ) + 16)) :=
      mul_le_mul_of_nonneg_right hchain (by linarith)
    have h2 : Real.sqrt (d : ℝ) / (2 * (Real.log (d : ℝ) + 16)) * (2 * (Real.log (d : ℝ) + 16))
        = Real.sqrt (d : ℝ) := by
      field_simp
    linarith [h2 ▸ h1]
  rw [div_le_iff₀ (by linarith : (0 : ℝ) < (36 / 5) * (Real.log (d : ℝ) + 16))]
  linarith [hchain2]

/-! ## 4. The exact consumer shape for the actual character data -/

/-- Abstract interface, machine-checked: the exposed premise applied to the actual
`chi d` data (with `M = d`) delivers exactly the pipeline's `LOneLower` conclusion.
The hypotheses are literally the five facts the candidate tree proves for `chi d`
(`JacobiCharacter.chi_bounded`, `JacobiCharacter.partialChi_real_bound` giving the
`d/2` bound, `JacobiDivisorCoefficients.coeff_nonneg`, `coeff_square_ge_one`,
`JacobiAbel.ordered_limit`) together with the unproved `OddIntervalSign`.  So the
whole content of the Pintz track is hypotheses `h1`–`h5` (all available) plus `h6`. -/
theorem genPintz_delivers_loneLower (hp : GenPintzLower)
    (a : ℕ → ℝ) (Lf : ℝ → ℝ) (d : ℕ) (hd : 1000000 ≤ d)
    (h1 : ∀ n, |a n| ≤ 1)
    (h2 : ∀ N, |∑ n ∈ Icc 1 N, a n| ≤ (d : ℝ))
    (h3 : ∀ k : ℕ, 0 ≤ ∑ n ∈ k.divisors, a n)
    (h4 : ∀ j : ℕ, 0 < j → 1 ≤ ∑ n ∈ (j ^ 2).divisors, a n)
    (h5 : ∀ s : ℝ, 0 < s → Tendsto
      (fun N : ℕ => ∑ n ∈ Icc 1 N, a n * (n : ℝ) ^ (-s)) atTop (𝓝 (Lf s)))
    (h6 : ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ Lf s) :
    1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lf 1 :=
  hp a (d : ℝ) Lf h1 h2 h3 h4 h5 h6 (by exact_mod_cast hd)

/-- The premise's output already dominates the coarser scalar threshold `288/625`
that the existing `A343099.PintzCutoff.lt_cutoff` is stated with, so the premise's
constant `1/2` is enough for the cutoff at `A = 3` (`budgetC 3 = 288/625 = 0.4608`,
approximately; see `verification/reports/scalar-budget.md`). -/
theorem budget_threshold_of_premise {M L1 : ℝ} (hM : 1000000 ≤ M)
    (h : 1 / (2 * (Real.log M + 16)) ≤ L1) :
    (288 / 625) / (Real.log M + 16) ≤ L1 := by
  have hMpos : (0 : ℝ) < M := by
    have : (0 : ℝ) < (1000000 : ℝ) := by norm_num
    linarith
  have hlogM : 0 ≤ Real.log M := Real.log_nonneg (by linarith)
  have hden : (0 : ℝ) < Real.log M + 16 := by linarith
  have hconst : (288 / 625 : ℝ) / (Real.log M + 16) ≤ 1 / (2 * (Real.log M + 16)) := by
    rw [div_le_iff₀ hden]
    have h2 : (1 : ℝ) / (2 * (Real.log M + 16)) * (Real.log M + 16) = 1 / 2 := by
      field_simp
    rw [h2]
    norm_num
  linarith

/-- Structural consequence of the divisor conditions in the finite-support regime:
if `a` vanishes off a finite set `s ⊆ {1, 2, 3, …}`, then the square-divisor condition
(hypothesis 4) already forces total mass `∑ a ≥ 1`.  Taking `j` to be the product of the
support, every support element divides `j ^ 2`, so the condition at that single `j` *is*
the total mass.  Hence any example separating hypotheses 1–5 from the premise's
conclusion would have to be infinite-support with a series converging for every `s > 0`. -/
theorem mass_ge_one_of_finset {a : ℕ → ℝ} {s : Finset ℕ} (hpos : ∀ n ∈ s, 1 ≤ n)
    (hzero : ∀ n, n ∉ s → a n = 0)
    (h4 : ∀ j : ℕ, 0 < j → 1 ≤ ∑ n ∈ (j ^ 2).divisors, a n) :
    1 ≤ ∑ n ∈ s, a n := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · have h1 : 1 ≤ a 1 := one_le_a_one h4
    have : a 1 = 0 := hzero 1 (by simp)
    linarith
  · obtain ⟨m, hm⟩ := hne
    set J : ℕ := s.prod id with hJ
    have hJpos : 0 < J := by
      rw [Nat.pos_iff_ne_zero, hJ]
      refine Finset.prod_ne_zero_iff.mpr ?_
      intro n hn
      exact Nat.one_le_iff_ne_zero.mp (hpos n hn)
    have hdvd : ∀ n ∈ s, n ∣ J ^ 2 := by
      intro n hn
      have h1 : n ∣ J := by
        have := Finset.dvd_prod_of_mem (f := id) hn
        simpa [hJ] using this
      exact h1.trans (dvd_pow_self J (by norm_num))
    have hsubset : s ⊆ (J ^ 2).divisors := by
      intro n hn
      refine Nat.mem_divisors.mpr ⟨hdvd n hn, ?_⟩
      positivity
    have hsum : ∑ n ∈ s, a n = ∑ n ∈ (J ^ 2).divisors, a n := by
      refine Finset.sum_subset hsubset ?_
      intro x _ hx
      exact hzero x hx
    rw [hsum]
    exact h4 J hJpos

end A343099.PintzAudit

#print axioms A343099.PintzAudit.one_le_a_one
#print axioms A343099.PintzAudit.genPintz_of_nonneg
#print axioms A343099.PintzAudit.loneLower_iff_regulator
#print axioms A343099.PintzAudit.log_regulator_insufficient
#print axioms A343099.PintzAudit.classNumber_lower_of_loneLower
#print axioms A343099.PintzAudit.genPintz_delivers_loneLower
#print axioms A343099.PintzAudit.budget_threshold_of_premise
#print axioms A343099.PintzAudit.mass_ge_one_of_finset
