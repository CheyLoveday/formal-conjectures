/-
# A343099 — the exact interface between `OddIntervalSign` and a fixed-width
# zero-free strip, with the gap named

The repository already proves (all kernel-checked, no `sorry`):

* `A343099.RealAbelSign.oddIntervalSign_iff_nonneg`:
  the exposed primitive `A343099.PintzCutoff.OddIntervalSign` (existence of a
  nonnegative limit `v` of the odd-support ordered sums at every `s ∈ [19/20,1)`)
  is *exactly* nonnegativity of the native real-Abel value `Lreal d` on that
  interval, because the limit is `(1 + 2^{-s}) * Lreal d s`.
* `A343099.RealAbelSign.oddIntervalSign_of_strip` and
  `A343099.SubOneContinuation.noRealZeroAbove_iff_LFunction`:
  a fixed-width zero-free strip (no real zero of the continued
  `DirichletCharacter.LFunction` of the Jacobi character on `[19/20,1)`)
  *sufficient* for the primitive.

Those give the implication strip ⇒ primitive.  What this file settles is the
**converse** — and it settles it in the only way that is honest: it is *not* a
consequence of continuity or real-analyticity, it is exactly a statement about
the *multiplicity* of a real zero of the L-function.  Concretely:

* `oddIntervalSign_of_intervalZeroFree` : zero freedom on the open interval
  `(19/20, 1)` (with continuity) already gives the primitive, endpoint included.
* `deriv_eq_zero_of_oddIntervalSign` : `OddIntervalSign` forces every real zero
  of `Lreal d` in `(19/20,1)` to be **degenerate** (`deriv = 0`): a simple zero
  there is incompatible with the primitive.
* `oddIntervalSign_and_zerosSimple_iff_intervalZeroFree` (capstone):
  `OddIntervalSign ∧ (no simple real zero on (19/20,1)) ↔ (no real zero on
  (19/20,1))`.
* `oddIntervalSign_and_simple_and_endpoint_iff_strip` (capstone, canonical form):
  `OddIntervalSign ∧ (no simple real zero on (19/20,1)) ∧ (Lreal d (19/20) ≠ 0
  for all `LargeBad d`) ↔ StripZeroFreeLFunction (19/20)`.
* `noRealZeroAbove_iff_intervalZeroFree_and_endpoint`,
  `strip_iff_pos`: the `β ≥ 1` half of the strip premise is *unconditional*
  (`Lreal_pos_of_one_le`), so nothing is hidden above `s = 1`.
* Sharpness (`exists_nonneg_analytic_with_degenerate_zero`,
  `exists_nonneg_analytic_simple_zero_at_endpoint`): real-analytic nonnegative
  functions on `[19/20,1)` may have a zero there, moreover a *simple* one at the
  left endpoint.  Hence neither the interior statement nor the endpoint value
  follows from the structure of `Lreal` as a continuous/analytic function: both
  are arithmetic inputs, and the interface below is the sharpest purely formal
  statement available.

So the difference between `OddIntervalSign` and the fixed-width strip is exactly
"interior real zeros are degenerate" plus "the value at `19/20` does not vanish".
Neither is proved here, and neither is a classical theorem: the classical
`simple exceptional zero` statement only covers real zeros inside the classical
zero-free region `σ > 1 - c/log d`, not a fixed interval `[19/20,1)` for
unbounded `d`.
-/
import RealAbelSign
import SubOneContinuation

set_option linter.unusedVariables false
set_option linter.style.haveILetI false

open Filter Set
open scoped Topology

namespace A343099.OddSignInterface

open A343099.JacobiCharacter (complexCharacter)
open A343099.JacobiAbel (Lreal)
open A343099.Consolidated.Cutoff (LargeBad)

/-! ## 0. The two multiplicity predicates -/

/-- No real zero of the native value in the *open* interval `(α, 1)`.

The interval is open on the left on purpose: see
`exists_nonneg_analytic_simple_zero_at_endpoint`. -/
def IntervalZeroFree (α : ℝ) : Prop :=
  ∀ d : ℕ, LargeBad d → ∀ β : ℝ, α < β → β < 1 → Lreal d β ≠ 0

/-- Every real zero of the native value in `(α,1)` is degenerate (`deriv = 0`),
i.e. no zero there is simple. -/
def ZerosDegenerate (α : ℝ) : Prop :=
  ∀ d : ℕ, LargeBad d → ∀ β : ℝ, α < β → β < 1 → Lreal d β = 0 → deriv (Lreal d) β = 0

/-- Every real zero of the native value in `(α,1)` is simple (`deriv ≠ 0`). -/
def ZerosSimple (α : ℝ) : Prop :=
  ∀ d : ℕ, LargeBad d → ∀ β : ℝ, α < β → β < 1 → Lreal d β = 0 → deriv (Lreal d) β ≠ 0

/-! ## 1. Continuity on `(0,∞)` and the `19/20` endpoint -/

theorem continuousAt_left {d : ℕ} (hd : d % 8 = 3) :
    ContinuousAt (Lreal d) (19 / 20) :=
  (A343099.SubOneContinuation.continuousOn_Lreal_Ioi d hd).continuousAt
    (isOpen_Ioi.mem_nhds (by norm_num : (0 : ℝ) < 19 / 20))

/-- Strict positivity on the open interval follows from zero freedom there. -/
theorem pos_of_intervalZeroFree {d : ℕ} (hd : d % 8 = 3)
    (H : ∀ γ : ℝ, 19 / 20 < γ → γ < 1 → Lreal d γ ≠ 0)
    {β : ℝ} (hβ1 : 19 / 20 < β) (hβ2 : β < 1) : 0 < Lreal d β := by
  have hcont : ContinuousOn (Lreal d) (Set.Icc β 1) :=
    A343099.RealAbelSign.continuousOn_Icc hd (le_of_lt hβ1) (by norm_num)
  have hnz : ∀ x ∈ Set.Icc β 1, Lreal d x ≠ 0 := by
    intro x hx
    rcases lt_or_eq_of_le hx.2 with hlt | heq
    · exact H x (lt_of_lt_of_le hβ1 hx.1) hlt
    · rw [heq]
      exact (A343099.RealAbelSign.Lreal_pos_one hd).ne'
  exact (A343099.SignObligations.sign_iff_of_continuousOn_ne_zero (Lreal d)
    hβ2.le hcont hnz).mpr (A343099.RealAbelSign.Lreal_pos_one hd)

/-- Nonnegativity at the left endpoint, from zero freedom on the open interval.
This is where continuity is used; the value at `19/20` itself is *not*
determined by the open-interval statement (see the sharpness section). -/
theorem nonneg_left_endpoint {d : ℕ} (hd : d % 8 = 3)
    (H : ∀ γ : ℝ, 19 / 20 < γ → γ < 1 → Lreal d γ ≠ 0) :
    0 ≤ Lreal d (19 / 20) := by
  by_contra hneg
  push Not at hneg
  have hnb : ∀ᶠ x in 𝓝 (19 / 20), Lreal d x < 0 :=
    (continuousAt_left hd).preimage_mem_nhds (Iio_mem_nhds hneg)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hnb
  have hδpos : 0 < min ε 1 := lt_min hε (by norm_num)
  set γ : ℝ := 19 / 20 + min ε 1 / 40 with hγ
  have hγgt : 19 / 20 < γ := by
    have : 0 < min ε 1 / 40 := by positivity
    rw [hγ]; linarith
  have hγlt : γ < 1 := by
    have h1 : min ε 1 ≤ 1 := min_le_right _ _
    rw [hγ]; linarith
  have hdist : dist γ (19 / 20) < ε := by
    have hle : min ε 1 ≤ ε := min_le_left _ _
    rw [Real.dist_eq, hγ, add_sub_cancel_left, abs_of_pos (by positivity)]
    linarith
  have hneg' : Lreal d γ < 0 := hball (by rw [Metric.mem_ball]; exact hdist)
  exact absurd (pos_of_intervalZeroFree hd H hγgt hγlt) (not_lt.mpr hneg'.le)

/-! ## 2. Zero freedom on `(19/20,1)` gives the exposed primitive -/

theorem oddIntervalSign_of_intervalZeroFree (H : IntervalZeroFree (19 / 20)) :
    A343099.PintzCutoff.OddIntervalSign := by
  refine A343099.RealAbelSign.oddIntervalSign_iff_nonneg.mpr ?_
  intro d hd s hs0 hs1
  rcases lt_or_eq_of_le hs0 with hlt | heq
  · exact (pos_of_intervalZeroFree hd.2.1.1 (fun γ h1 h2 => H d hd γ h1 h2) hlt hs1).le
  · rw [← heq]
    exact nonneg_left_endpoint hd.2.1.1 (fun γ h1 h2 => H d hd γ h1 h2)

/-! ## 3. `OddIntervalSign` forces interior zeros to be degenerate -/

/-- **The primitive excludes simple interior real zeros.**  `OddIntervalSign`
gives `Lreal d ≥ 0` on `[19/20,1)`; at an interior zero the function therefore
has a local minimum, so Fermat's theorem (`IsLocalMin.deriv_eq_zero`) forces the
derivative to vanish. -/
theorem deriv_eq_zero_of_oddIntervalSign
    (h : A343099.PintzCutoff.OddIntervalSign)
    {d : ℕ} (hd : LargeBad d) {β : ℝ} (hβ1 : 19 / 20 < β) (hβ2 : β < 1)
    (hzero : Lreal d β = 0) : deriv (Lreal d) β = 0 := by
  have hnonneg := A343099.SignObligations.nonneg_of_oddIntervalSign h
  have hnb : ∀ᶠ x in 𝓝 β, 19 / 20 ≤ x ∧ x < 1 := by
    have hmem : Set.Ioo (19 / 20 : ℝ) 1 ∈ 𝓝 β :=
      isOpen_Ioo.mem_nhds ⟨hβ1, hβ2⟩
    filter_upwards [hmem] with x hx using ⟨le_of_lt hx.1, hx.2⟩
  have hmin : IsLocalMin (Lreal d) β := by
    filter_upwards [hnb] with x hx
    rw [hzero]
    exact hnonneg d hd x hx.1 hx.2
  exact hmin.deriv_eq_zero

theorem zerosDegenerate_of_oddIntervalSign
    (h : A343099.PintzCutoff.OddIntervalSign) : ZerosDegenerate (19 / 20) :=
  fun d hd β h1 h2 hz => deriv_eq_zero_of_oddIntervalSign h hd h1 h2 hz

/-- Hence `OddIntervalSign` plus simplicity of interior zeros gives zero freedom
on `(19/20,1)`. -/
theorem intervalZeroFree_of_oddIntervalSign_of_zerosSimple
    (h : A343099.PintzCutoff.OddIntervalSign) (hs : ZerosSimple (19 / 20)) :
    IntervalZeroFree (19 / 20) :=
  fun d hd β h1 h2 hz =>
    (hs d hd β h1 h2 hz) (deriv_eq_zero_of_oddIntervalSign h hd h1 h2 hz)

/-- Zero freedom on the open interval gives simplicity vacuously. -/
theorem zerosSimple_of_intervalZeroFree (H : IntervalZeroFree (19 / 20)) :
    ZerosSimple (19 / 20) :=
  fun d hd β h1 h2 hz => absurd hz (H d hd β h1 h2)

/-- Monotonicity of the open-interval zero-free statement in its left endpoint. -/
theorem intervalZeroFree_mono {α α' : ℝ} (h : α ≤ α') (H : IntervalZeroFree α) :
    IntervalZeroFree α' :=
  fun d hd β hβ h1 => H d hd β (lt_of_le_of_lt h hβ) h1

/-- **Strength calibration.**  The exposed primitive follows from the real-axis
part of GRH for the candidate characters: if the native value has no real zero in
`(1/2,1)` (the real zeros of `L(s,chi_d)` with `Re s > 1/2` are excluded), then
`OddIntervalSign` holds.  No such input is used on the main path; the point is
that the target is *not* weaker than "no real zero of `L(s,chi_d)` above `1/2`",
so refuting it requires producing such a zero. -/
theorem oddIntervalSign_of_no_real_zero_above_half
    (H : ∀ d : ℕ, LargeBad d → ∀ β : ℝ, 1 / 2 < β → β < 1 → Lreal d β ≠ 0) :
    A343099.PintzCutoff.OddIntervalSign :=
  oddIntervalSign_of_intervalZeroFree (intervalZeroFree_mono (by norm_num) H)

/-! ## 4. Capstone: the primitive is zero freedom modulo multiplicity -/

/-- **The exact interface.**  `OddIntervalSign` and zero freedom on `(19/20,1)`
differ by exactly one statement: that no real zero of `Lreal` in `(19/20,1)` is
simple.  Neither side is proved anywhere in the repository, and the sharpness
lemmas below show the gap cannot be closed by continuity/analyticity alone. -/
theorem oddIntervalSign_and_zerosSimple_iff_intervalZeroFree :
    (A343099.PintzCutoff.OddIntervalSign ∧ ZerosSimple (19 / 20)) ↔
      IntervalZeroFree (19 / 20) := by
  constructor
  · rintro ⟨h, hs⟩
    exact intervalZeroFree_of_oddIntervalSign_of_zerosSimple h hs
  · intro H
    exact ⟨oddIntervalSign_of_intervalZeroFree H, zerosSimple_of_intervalZeroFree H⟩

/-! ## 5. Transport to the continued `LFunction`, and the `β ≥ 1` half -/

/-- Zero freedom on the open interval, transported to Mathlib's continued
`L`-function of the Jacobi character (`Lreal` is its real part on `(0,∞)`). -/
theorem intervalZeroFree_iff_LFunction :
    IntervalZeroFree (19 / 20) ↔
      ∀ (d : ℕ) [NeZero d], LargeBad d → ∀ β : ℝ, 19 / 20 < β → β < 1 →
        (complexCharacter d).LFunction (β : ℂ) ≠ 0 := by
  constructor
  · intro H d _ hd β h1 h2 hzero
    exact H d hd β h1 h2
      ((A343099.SubOneContinuation.Lreal_eq_zero_iff d hd.2.1.1
        (by linarith : (0 : ℝ) < β)).mpr hzero)
  · intro H d hd β h1 h2 hzero
    haveI : NeZero d := ⟨by have := hd.2.2.2; omega⟩
    exact H d hd β h1 h2
      ((A343099.SubOneContinuation.Lreal_eq_zero_iff d hd.2.1.1
        (by linarith : (0 : ℝ) < β)).mp hzero)

/-- `NoRealZeroAbove (19/20)` is zero freedom on the open interval plus the
value at the endpoint; everything at `β ≥ 1` is unconditional. -/
theorem noRealZeroAbove_iff_intervalZeroFree_and_endpoint :
    A343099.RealAbelSign.NoRealZeroAbove (19 / 20) ↔
      (IntervalZeroFree (19 / 20) ∧ ∀ d : ℕ, LargeBad d → Lreal d (19 / 20) ≠ 0) := by
  constructor
  · intro H
    refine ⟨fun d hd β h1 h2 hz => H d hd β (le_of_lt h1) hz, fun d hd => H d hd _ le_rfl⟩
  · rintro ⟨H, Hend⟩ d hd β hβ hz
    rcases lt_or_eq_of_le hβ with hlt | heq
    · rcases lt_or_ge β 1 with h1 | h1
      · exact H d hd β hlt h1 hz
      · exact (A343099.RealAbelSign.Lreal_pos_of_one_le hd.2.1.1 h1).ne' hz
    · exact Hend d hd (by rw [← heq] at hz; exact hz)

/-- **Capstone in canonical form.**  `OddIntervalSign` together with the two
multiplicity facts — no simple interior real zero, and a nonvanishing value at
`19/20` — is *exactly* the fixed-width strip statement for Mathlib's continued
`L`-function. -/
theorem oddIntervalSign_and_simple_and_endpoint_iff_strip :
    (A343099.PintzCutoff.OddIntervalSign ∧ ZerosSimple (19 / 20) ∧
        ∀ d : ℕ, LargeBad d → Lreal d (19 / 20) ≠ 0) ↔
      A343099.SubOneContinuation.StripZeroFreeLFunction (19 / 20) := by
  rw [← A343099.SubOneContinuation.noRealZeroAbove_iff_LFunction (19 / 20) (by norm_num),
    noRealZeroAbove_iff_intervalZeroFree_and_endpoint,
    ← oddIntervalSign_and_zerosSimple_iff_intervalZeroFree]
  constructor
  · rintro ⟨h, hs, he⟩
    exact ⟨⟨h, hs⟩, he⟩
  · rintro ⟨⟨h, hs⟩, he⟩
    exact ⟨h, hs, he⟩

/-- The same capstone phrased with `RealAbelSign.NoRealZeroAbove (19/20)`, the
exact predicate named in the direction brief. -/
theorem oddIntervalSign_and_simple_and_endpoint_iff_noRealZeroAbove :
    (A343099.PintzCutoff.OddIntervalSign ∧ ZerosSimple (19 / 20) ∧
        ∀ d : ℕ, LargeBad d → Lreal d (19 / 20) ≠ 0) ↔
      A343099.RealAbelSign.NoRealZeroAbove (19 / 20) := by
  rw [noRealZeroAbove_iff_intervalZeroFree_and_endpoint,
    ← oddIntervalSign_and_zerosSimple_iff_intervalZeroFree]
  constructor
  · rintro ⟨h, hs, he⟩
    exact ⟨⟨h, hs⟩, he⟩
  · rintro ⟨⟨h, hs⟩, he⟩
    exact ⟨h, hs, he⟩

/-- The unconditional half: no zeros of the native value at or above `1`.
(`Lreal_pos_of_one_le`; recorded here so the `β ≥ 1` part of the strip premise is
visibly discharged rather than assumed.) -/
theorem Lreal_ne_zero_of_one_le {d : ℕ} (hd : d % 8 = 3) {s : ℝ} (hs : 1 ≤ s) :
    Lreal d s ≠ 0 :=
  (A343099.RealAbelSign.Lreal_pos_of_one_le hd hs).ne'

/-- Equivalence of the strip with strict positivity of the native value on
`[19/20,1)`: the `β ≥ 1` and endpoint parts are supplied by unconditional
positivity and continuity, not by the strip. -/
theorem strip_iff_pos :
    A343099.SubOneContinuation.StripZeroFreeLFunction (19 / 20) ↔
      ∀ d : ℕ, LargeBad d → ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 < Lreal d s := by
  constructor
  · intro H
    have H' : A343099.RealAbelSign.NoRealZeroAbove (19 / 20) :=
      (A343099.SubOneContinuation.noRealZeroAbove_iff_LFunction (19 / 20)
        (by norm_num)).mpr H
    intro d hd
    exact A343099.RealAbelSign.pos_of_no_real_zero hd.2.1.1
      (fun t ht0 ht1 hzero => H' d hd t ht0 hzero)
  · intro H
    refine (A343099.SubOneContinuation.noRealZeroAbove_iff_LFunction (19 / 20)
      (by norm_num)).mp ?_
    intro d hd β hβ hzero
    rcases lt_or_ge β 1 with hlt | hge
    · exact (H d hd β hβ hlt).ne' hzero
    · exact (A343099.RealAbelSign.Lreal_pos_of_one_le hd.2.1.1 hge).ne' hzero

/-- The exposed primitive, restated through strict positivity: it says exactly
that no `Lreal d` with `d` `LargeBad` is negative on `[19/20,1)`. -/
theorem oddIntervalSign_iff_nonneg_repr :
    A343099.PintzCutoff.OddIntervalSign ↔
      ∀ d : ℕ, LargeBad d → ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ Lreal d s :=
  A343099.RealAbelSign.oddIntervalSign_iff_nonneg

/-- **Falsification test.**  A single *simple* real zero of the native value in
`(19/20,1)` refutes the exposed primitive.  So any numerical or analytic
detection of a real zero with nonvanishing derivative settles `OddIntervalSign`
negatively — the primitive is not merely "no zeros", it forbids the generic
(zero, nonzero derivative) configuration. -/
theorem not_oddIntervalSign_of_simple_zero
    (h : ∃ d : ℕ, ∃ β : ℝ, LargeBad d ∧ 19 / 20 < β ∧ β < 1 ∧
      Lreal d β = 0 ∧ deriv (Lreal d) β ≠ 0) :
    ¬ A343099.PintzCutoff.OddIntervalSign := by
  rintro hOIS
  obtain ⟨d, β, hd, h1, h2, hz, hderiv⟩ := h
  exact hderiv (deriv_eq_zero_of_oddIntervalSign hOIS hd h1 h2 hz)

/-! ## 6. Sharpness: the gap is not a continuity artefact

The two witnesses below show that the two multiplicity facts in the capstone
cannot be deduced from "`Lreal` is (real-)analytic and nonnegative on the
interval": an analytic nonnegative function may vanish inside the interval, and
may even have a *simple* zero at the left endpoint. -/

/-- A real-analytic nonnegative function on `[19/20,1)` with a (degenerate) zero
at `24/25` inside the interval. -/
theorem exists_nonneg_analytic_with_degenerate_zero :
    ∃ f : ℝ → ℝ, AnalyticOnNhd ℝ f Set.univ ∧
      (∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ f s) ∧
      ∃ β : ℝ, 19 / 20 < β ∧ β < 1 ∧ f β = 0 := by
  refine ⟨fun x : ℝ => (x - 24 / 25) * (x - 24 / 25), ?_, ?_,
    ⟨24 / 25, by norm_num, by norm_num, by norm_num⟩⟩
  · have h1 : AnalyticOnNhd ℝ (fun x : ℝ => x - 24 / 25) Set.univ :=
      analyticOnNhd_id.sub analyticOnNhd_const
    simpa using h1.mul h1
  · intro s _ _
    exact mul_self_nonneg _

/-- A real-analytic nonnegative function on `[19/20,1)` with a **simple** zero
at the left endpoint `19/20`.  This is why the interface theorem above is stated
on the open interval `(19/20,1)`: at the closed left endpoint, nonnegativity to
the right is compatible with a simple zero, so the endpoint value is a separate
arithmetic input. -/
theorem exists_nonneg_analytic_simple_zero_at_endpoint :
    ∃ f : ℝ → ℝ, AnalyticOnNhd ℝ f Set.univ ∧
      (∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ f s) ∧
      f (19 / 20) = 0 ∧ deriv f (19 / 20) ≠ 0 := by
  refine ⟨fun x : ℝ => x - 19 / 20, ?_, ?_, by norm_num, ?_⟩
  · exact analyticOnNhd_id.sub analyticOnNhd_const
  · intro s hs _
    linarith
  · rw [deriv_sub_const, deriv_id'']
    norm_num

/-! ## 7. The functional equation: the target is also a *near-zero* statement

The character `chi_d n = (n|d)` with `d ≡ 3 (mod 8)` is odd (`chi d (-1) = -1`, proved in
the candidate as `integerCharacter_neg_one`) and equals the Kronecker character of the
*imaginary* quadratic field of discriminant `-d` (quadratic reciprocity).  Its functional
equation (DLMF 25.15.5 with Gauss sum `tau = i√d`, root number `+1`) is

  `L(σ,χ_d) = (d/π)^(1/2-σ) * Γ(1-σ/2)/Γ((1+σ)/2) * L(1-σ,χ_d)`  (all `σ`),

whose factor is positive for `σ ∈ (0,1)`.  We do *not* reprove the functional equation
here: Mathlib *does* have the machinery (`IsPrimitive.completedLFunction_one_sub` in
`NumberTheory/LSeries/DirichletContinuation.lean`,
`completedLFunction χ (1-s) = N^(s-1/2) * rootNumber χ * completedLFunction χ⁻¹ s`),
but instantiating it for the candidate character needs two number-theoretic inputs that
are not in Mathlib: `IsPrimitive (complexCharacter d)` (the conductor of the Jacobi
character to a squarefree modulus is the modulus — a CRT + non-residue argument) and
`rootNumber (complexCharacter d) = 1`.  We therefore isolate the *sign content* as
`SignSymmetry` and derive the consequence.  The identity is verified numerically to
`1e-30` relative accuracy (`work/fe_hurwitz_check.py`).

Consequence: `OddIntervalSign` is *equivalently* a statement about `σ ∈ (0,1/20]` instead
of `[19/20,1)` — the near-`s=1` regime is the same as the near-`s=0` regime, where
`L(0,χ_d) = (1/d) Σ_{a<d} χ_d(a)(d-a) > 0` is explicit. -/

/-- Sign content of the functional equation for the candidate characters: on `(0,1)`
the native value at `σ` is a *positive* multiple of the value at `1-σ`. -/
def SignSymmetry : Prop :=
  ∀ d : ℕ, LargeBad d → ∃ c : ℝ → ℝ,
    (∀ σ : ℝ, 0 < σ → σ < 1 → 0 < c σ) ∧
      ∀ σ : ℝ, 0 < σ → σ < 1 → Lreal d σ = c σ * Lreal d (1 - σ)

theorem nonneg_iff_nonneg_reflect (hsym : SignSymmetry) {d : ℕ} (hd : LargeBad d)
    {σ : ℝ} (h0 : 0 < σ) (h1 : σ < 1) :
    0 ≤ Lreal d σ ↔ 0 ≤ Lreal d (1 - σ) := by
  obtain ⟨c, hcpos, heq⟩ := hsym d hd
  have hcp : 0 < c σ := hcpos σ h0 h1
  rw [heq σ h0 h1]
  constructor
  · intro hle
    by_contra hneg
    push Not at hneg
    nlinarith
  · intro hle
    exact mul_nonneg hcp.le hle

/-- **Second form of the exposed primitive.**  Given the sign symmetry of the
functional equation, `OddIntervalSign` on `[19/20,1)` is *the same statement* as
nonnegativity of the native value on the near-zero interval `(0,1/20]`. -/
theorem oddIntervalSign_iff_near_zero (hsym : SignSymmetry) :
    A343099.PintzCutoff.OddIntervalSign ↔
      ∀ d : ℕ, LargeBad d → ∀ σ : ℝ, 0 < σ → σ ≤ 1 / 20 → 0 ≤ Lreal d σ := by
  constructor
  · intro hOIS d hd σ h0 hσ
    have hσ1 : 1 - σ < 1 := by linarith
    have hnn := A343099.SignObligations.nonneg_of_oddIntervalSign hOIS d hd
      (1 - σ) (by linarith) hσ1
    have h := (nonneg_iff_nonneg_reflect (σ := 1 - σ) hsym hd
      (by linarith : (0 : ℝ) < 1 - σ) hσ1).mp hnn
    simpa using h
  · intro hpos
    refine A343099.RealAbelSign.oddIntervalSign_iff_nonneg.mpr ?_
    intro d hd s hs0 hs1
    have h0 : 0 < 1 - s := by linarith
    have h1 : 1 - s < 1 := by linarith
    have h := (nonneg_iff_nonneg_reflect (σ := 1 - s) hsym hd h0 h1).mp
      (hpos d hd (1 - s) h0 (by linarith))
    simpa using h

end A343099.OddSignInterface

#print axioms A343099.OddSignInterface.continuousAt_left
#print axioms A343099.OddSignInterface.pos_of_intervalZeroFree
#print axioms A343099.OddSignInterface.nonneg_left_endpoint
#print axioms A343099.OddSignInterface.oddIntervalSign_of_intervalZeroFree
#print axioms A343099.OddSignInterface.intervalZeroFree_mono
#print axioms A343099.OddSignInterface.oddIntervalSign_of_no_real_zero_above_half
#print axioms A343099.OddSignInterface.deriv_eq_zero_of_oddIntervalSign
#print axioms A343099.OddSignInterface.zerosDegenerate_of_oddIntervalSign
#print axioms A343099.OddSignInterface.intervalZeroFree_of_oddIntervalSign_of_zerosSimple
#print axioms A343099.OddSignInterface.oddIntervalSign_and_zerosSimple_iff_intervalZeroFree
#print axioms A343099.OddSignInterface.intervalZeroFree_iff_LFunction
#print axioms A343099.OddSignInterface.noRealZeroAbove_iff_intervalZeroFree_and_endpoint
#print axioms A343099.OddSignInterface.oddIntervalSign_and_simple_and_endpoint_iff_strip
#print axioms A343099.OddSignInterface.oddIntervalSign_and_simple_and_endpoint_iff_noRealZeroAbove
#print axioms A343099.OddSignInterface.Lreal_ne_zero_of_one_le
#print axioms A343099.OddSignInterface.strip_iff_pos
#print axioms A343099.OddSignInterface.oddIntervalSign_iff_nonneg_repr
#print axioms A343099.OddSignInterface.not_oddIntervalSign_of_simple_zero
#print axioms A343099.OddSignInterface.exists_nonneg_analytic_with_degenerate_zero
#print axioms A343099.OddSignInterface.exists_nonneg_analytic_simple_zero_at_endpoint
#print axioms A343099.OddSignInterface.nonneg_iff_nonneg_reflect
#print axioms A343099.OddSignInterface.oddIntervalSign_iff_near_zero
