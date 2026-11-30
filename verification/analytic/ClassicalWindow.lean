/-
# A343099 — where the fixed strip sits relative to classical zero theory

Companion file to `ZeroSymmetry.lean`.  Uses the functional-equation symmetry of
real zeros of the native real value `Lreal d` to state exactly what the exposed
premise `OddIntervalSign` asks the classical theory of `L`-functions for.

Kernel-checked content:

* `noRealZeroAbove_iff_no_zero_below` : the strip obligation on `[19/20,1)` is
  *the same statement* as absence of real zeros on `(0,1/20]`.  Hence a
  fixed-width strip is a statement about real zeros at distance `>= 1/20` from
  the classically controlled region near `s = 1`.
* `all_real_zeros_in_middle` : under the strip, every real zero of `Lreal d` in
  `(0,1)` lies in the middle window `[1/20,19/20]`.
* `no_half_strip_iff_no_zero_off_center` : "no Siegel zeros" (no real zeros in
  `(1/2,1)`) is *equivalent*, for this real character family, to absence of all
  real zeros in `(0,1)` off the centre `1/2`.
* `noRealZeroAbove_of_no_half_strip`, `noRealZeroAbove_of_grh` : the implication
  hierarchy `GRH => no Siegel zero => strip`.
* `classicalRegion_window` and `window_nonempty` : if the classical zero-free
  region (of width `c / log d` on the real axis) is granted, the strip
  obligation is *exactly* the residual window `[19/20, 1 - c/log d]`, and that
  window is non-empty for every `d` beyond an explicit threshold — so the
  classical region can never discharge the obligation.

No zero-free region is proved here; nothing here proves `OddIntervalSign`.
-/
import ZeroSymmetry
import RealAbelSign

open scoped Classical Topology
open A343099
open A343099.Consolidated.Cutoff (LargeBad)

namespace A343099.ClassicalWindow

noncomputable abbrev Lreal := JacobiAbel.Lreal
noncomputable abbrev complexCharacter := JacobiCharacter.complexCharacter

theorem largeBad_of_three {d : ℕ} (hd : d % 8 = 3) : d ≠ 0 := by omega

/-- **The strip obligation is symmetric.**  Excluding real zeros of the native
value on `[19/20,1)` is the same statement as excluding real zeros on
`(0,1/20]`. -/
theorem noRealZeroAbove_iff_no_zero_below :
    RealAbelSign.NoRealZeroAbove (19 / 20) ↔
      ∀ d, LargeBad d → ∀ β : ℝ, 0 < β → β ≤ 1 / 20 → Lreal d β ≠ 0 := by
  constructor
  · intro H d hd β h0 hβ hzero
    haveI : NeZero d := ⟨largeBad_of_three hd.2.1.1⟩
    have h2 : (19 / 20 : ℝ) ≤ 1 - β := by linarith
    have hz : JacobiAbel.Lreal d (1 - β) = 0 :=
      (ZeroSymmetry.Lreal_zero_iff_one_sub hd.2.1.1 h0 (by linarith)).mp hzero
    exact H d hd (1 - β) h2 hz
  · intro H d hd β hβ hzero
    haveI : NeZero d := ⟨largeBad_of_three hd.2.1.1⟩
    rcases lt_or_ge β 1 with hlt | hge
    · have h0 : (0 : ℝ) < 1 - β := by linarith
      have hle : (1 - β : ℝ) ≤ 1 / 20 := by linarith
      exact H d hd (1 - β) h0 hle
        ((ZeroSymmetry.Lreal_zero_iff_one_sub hd.2.1.1 (by linarith : (0:ℝ) < β) hlt).mp hzero)
    · exact (RealAbelSign.Lreal_pos_of_one_le hd.2.1.1 hge).ne' hzero

/-- Under the strip, every real zero of the native value in `(0,1)` lies in the
middle window: at distance at least `1/20` from both ends. -/
theorem all_real_zeros_in_middle (H : RealAbelSign.NoRealZeroAbove (19 / 20))
    {d : ℕ} (hd : LargeBad d) {β : ℝ} (h0 : 0 < β) (h1 : β < 1) (hzero : Lreal d β = 0) :
    1 / 20 ≤ β ∧ β ≤ 19 / 20 := by
  haveI : NeZero d := ⟨largeBad_of_three hd.2.1.1⟩
  constructor
  · by_contra hcon
    push_neg at hcon
    exact H d hd (1 - β) (by linarith)
      ((ZeroSymmetry.Lreal_zero_iff_one_sub hd.2.1.1 h0 h1).mp hzero)
  · by_contra hcon
    push_neg at hcon
    exact H d hd β hcon.le hzero

/-- "No Siegel zeros" for this family is equivalent to absence of *all* real
zeros of `Lreal d` in `(0,1)` except possibly the centre `1/2`. -/
theorem no_half_strip_iff_no_zero_off_center :
    (∀ d, LargeBad d → ∀ β : ℝ, 1 / 2 < β → β < 1 → Lreal d β ≠ 0) ↔
      (∀ d, LargeBad d → ∀ β : ℝ, 0 < β → β < 1 → β ≠ 1 / 2 → Lreal d β ≠ 0) := by
  constructor
  · intro H d hd β h0 h1 hne hzero
    haveI : NeZero d := ⟨largeBad_of_three hd.2.1.1⟩
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h0' : (0 : ℝ) < 1 - β := by linarith
      exact H d hd (1 - β) (by linarith) (by linarith)
        ((ZeroSymmetry.Lreal_zero_iff_one_sub hd.2.1.1 h0 h1).mp hzero)
    · exact H d hd β hgt h1 hzero
  · intro H d hd β hβ h1 hzero
    exact H d hd β (by linarith) h1 (by linarith) hzero

/-- Absence of Siegel zeros gives the fixed-width strip. -/
theorem noRealZeroAbove_of_no_half_strip
    (H : ∀ d, LargeBad d → ∀ β : ℝ, 1 / 2 < β → β < 1 → Lreal d β ≠ 0) :
    RealAbelSign.NoRealZeroAbove (19 / 20) := by
  refine noRealZeroAbove_iff_no_zero_below.mpr fun d hd β h0 hβ hzero => ?_
  haveI : NeZero d := ⟨largeBad_of_three hd.2.1.1⟩
  have hlt : β < 1 := by linarith
  have hne : β ≠ 1 / 2 := by linarith
  exact (no_half_strip_iff_no_zero_off_center.mp H) d hd β h0 hlt hne hzero

/-- The Riemann hypothesis for this family of `L`-functions (no zeros with real
part in `(1/2,1)`) gives the fixed-width strip. -/
theorem noRealZeroAbove_of_grh
    (H : ∀ (d : ℕ) [NeZero d], LargeBad d → ∀ z : ℂ, 1 / 2 < z.re → z.re < 1 →
      (complexCharacter d).LFunction z ≠ 0) :
    RealAbelSign.NoRealZeroAbove (19 / 20) := by
  intro d hd β hβ hzero
  haveI : NeZero d := ⟨largeBad_of_three hd.2.1.1⟩
  rcases lt_or_ge β 1 with hlt | hge
  · have hr : (1 / 2 : ℝ) < ((β : ℂ)).re := by simpa using (by linarith : (1:ℝ)/2 < β)
    have hr2 : ((β : ℂ)).re < 1 := by simpa using hlt
    exact H d hd (β : ℂ) hr hr2
      ((ZeroSymmetry.LFunction_ne_zero_iff d hd.2.1.1 (by linarith)).mpr hzero)
  · exact (RealAbelSign.Lreal_pos_of_one_le hd.2.1.1 hge).ne' hzero

/-- The classical zero-free region on the real axis, with width `c / log d`. -/
def ClassicalRegion (c : ℝ) : Prop :=
  ∀ d, LargeBad d → ∀ β : ℝ, Lreal d β = 0 → 0 < β → β ≤ 1 - c / Real.log d

/-- **The residual window.**  Given the classical region, the strip obligation
`NoRealZeroAbove (19/20)` is exactly exclusion of real zeros from the window
`[19/20, 1 - c/log d]`. -/
theorem classicalRegion_window {c : ℝ} (H : ClassicalRegion c) :
    RealAbelSign.NoRealZeroAbove (19 / 20) ↔
      ∀ d, LargeBad d → ∀ β : ℝ, 19 / 20 ≤ β → β ≤ 1 - c / Real.log d →
        Lreal d β ≠ 0 := by
  constructor
  · intro Hstrip d hd β hβ _
    exact Hstrip d hd β hβ
  · intro Hwin d hd β hβ hzero
    rcases lt_or_ge β 1 with hlt | hge
    · have hpos : (0 : ℝ) < β := by linarith
      exact Hwin d hd β hβ (H d hd β hzero hpos) hzero
    · exact (RealAbelSign.Lreal_pos_of_one_le hd.2.1.1 hge).ne' hzero

/-- **What the classical region does say, symmetrically.**  Granting the
classical real-axis zero-free region, a real zero of the native value in `(0,1)`
is confined to the middle window `[c/log d, 1 - c/log d]`: the upper bound is
the classical statement, the lower bound is its mirror image under `s ↦ 1-s`.
That window has length `1 - 2c/log d`, which tends to `1`. -/
theorem real_zero_confined_by_classicalRegion {c : ℝ} (hZ : ClassicalRegion c)
    {d : ℕ} (hd : LargeBad d) {β : ℝ} (hzero : Lreal d β = 0) (h0 : 0 < β) (h1 : β < 1) :
    c / Real.log (d : ℝ) ≤ β ∧ β ≤ 1 - c / Real.log (d : ℝ) := by
  haveI : NeZero d := ⟨largeBad_of_three hd.2.1.1⟩
  constructor
  · have h2 : (0 : ℝ) < 1 - β := by linarith
    have hz : Lreal d (1 - β) = 0 :=
      (ZeroSymmetry.Lreal_zero_iff_one_sub hd.2.1.1 h0 h1).mp hzero
    have hle := hZ d hd (1 - β) hz h2
    linarith
  · exact hZ d hd β hzero h0

/-- **The classical width can never reach a fixed window.**  For every `c > 0`
and every bound `D` there is `d ≥ D` whose classical threshold `1 - c/log d`
lies above `19/20`, so a zero at `19/20` is not excluded by the classical
region for that `d`. -/
theorem window_nonempty (c : ℝ) (hc : 0 < c) (D : ℕ) :
    ∃ d : ℕ, D ≤ d ∧ (19 / 20 : ℝ) < 1 - c / Real.log d := by
  set N : ℕ := D + Nat.ceil (Real.exp (20 * c)) + 1 with hN
  have hD : D ≤ N := by omega
  have hexp : Real.exp (20 * c) < (N : ℝ) := by
    have h1 : Real.exp (20 * c) ≤ (Nat.ceil (Real.exp (20 * c)) : ℝ) := Nat.le_ceil _
    have h2 : ((Nat.ceil (Real.exp (20 * c)) : ℕ) : ℝ) + 1 ≤ (N : ℝ) := by
      rw [hN]; push_cast; linarith [Nat.cast_nonneg (α := ℝ) D]
    linarith
  have hone : (1 : ℝ) < (N : ℝ) := by
    have hexp0 : Real.exp 0 ≤ Real.exp (20 * c) :=
      le_of_lt (Real.exp_lt_exp.mpr (by linarith))
    have hone' : (1 : ℝ) ≤ Real.exp (20 * c) := by simpa using hexp0
    linarith
  refine ⟨N, hD, ?_⟩
  have hlogpos : (0 : ℝ) < Real.log (N : ℝ) := Real.log_pos hone
  have hlog : 20 * c < Real.log (N : ℝ) := by
    have h := Real.log_lt_log (Real.exp_pos (20 * c)) hexp
    rwa [Real.log_exp] at h
  have hlt : c / Real.log (N : ℝ) < 1 / 20 := by
    rw [div_lt_iff₀ hlogpos]
    nlinarith
  linarith

/-- The sign obligation follows from absence of real zeros on `(0,1/20]`. -/
theorem oddIntervalSign_of_no_zero_below
    (H : ∀ d, LargeBad d → ∀ β : ℝ, 0 < β → β ≤ 1 / 20 → Lreal d β ≠ 0) :
    A343099.PintzCutoff.OddIntervalSign :=
  RealAbelSign.oddIntervalSign_of_strip (noRealZeroAbove_iff_no_zero_below.mpr H)

#print axioms A343099.ClassicalWindow.noRealZeroAbove_iff_no_zero_below
#print axioms A343099.ClassicalWindow.all_real_zeros_in_middle
#print axioms A343099.ClassicalWindow.no_half_strip_iff_no_zero_off_center
#print axioms A343099.ClassicalWindow.noRealZeroAbove_of_no_half_strip
#print axioms A343099.ClassicalWindow.noRealZeroAbove_of_grh
#print axioms A343099.ClassicalWindow.real_zero_confined_by_classicalRegion
#print axioms A343099.ClassicalWindow.classicalRegion_window
#print axioms A343099.ClassicalWindow.window_nonempty
#print axioms A343099.ClassicalWindow.oddIntervalSign_of_no_zero_below

end A343099.ClassicalWindow
