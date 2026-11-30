import SubOneContinuation

namespace A343099.OddSignAudit

open scoped Topology
open A343099.SubOneContinuation

/-- The native interval premise stated directly with Mathlib's continued L-function.
This is nonnegativity, NOT nonvanishing: touching multiple zeros are allowed. -/
def NonnegativeLFunctionAt (α : ℝ) : Prop :=
  ∀ (d : ℕ) [NeZero d], A343099.Consolidated.Cutoff.LargeBad d →
    ∀ s : ℝ, α ≤ s → s < 1 →
      0 ≤ ((A343099.JacobiCharacter.complexCharacter d).LFunction (s : ℂ)).re

/-- The exact odd-supported ordered convergence statement is interval nonnegativity
of the continued candidate L-function. No stronger no-zero statement is needed. -/
theorem oddIntervalSign_iff_nonneg_LFunction :
    A343099.PintzCutoff.OddIntervalSign ↔ NonnegativeLFunctionAt (19 / 20) := by
  constructor
  · intro h d _ hd s hsα hs1
    have hnonneg := A343099.RealAbelSign.oddIntervalSign_iff_nonneg.mp h d hd s hsα hs1
    rw [Lreal_eq_LFunction_re_of_pos d hd.2.1.1 (by linarith)] at hnonneg
    exact hnonneg
  · intro h
    refine A343099.RealAbelSign.oddIntervalSign_iff_nonneg.mpr ?_
    intro d hd s hsα hs1
    haveI : NeZero d := ⟨by have := hd.2.2.2; omega⟩
    have hnonneg := h d hd s hsα hs1
    rw [Lreal_eq_LFunction_re_of_pos d hd.2.1.1 (by linarith)]
    exact hnonneg

/-- The required specialization to `[19/20,1)`. -/
def NearOneNonnegativeLFunction : Prop := NonnegativeLFunctionAt (19 / 20)

theorem nearOneOddIntervalSign_iff :
    A343099.PintzCutoff.OddIntervalSign ↔ NearOneNonnegativeLFunction :=
  oddIntervalSign_iff_nonneg_LFunction

/-- A real zero-free strip is a *sufficient* stronger input. In particular this
file deliberately does NOT assert the converse, which would need additional
zero multiplicity or sign-change control. -/
theorem oddIntervalSign_of_LFunction_strip
    (H : StripZeroFreeLFunction (19 / 20)) : A343099.PintzCutoff.OddIntervalSign :=
  A343099.RealAbelSign.oddIntervalSign_of_strip
    ((noRealZeroAbove_iff_LFunction (19 / 20) (by norm_num)).mpr H)

/-- Interface control: merely nonnegative functions are allowed to have zeros.
This is an abstract function example, not a counterexample to the candidate L-functions. -/
theorem nonnegative_can_have_touching_zero {α : ℝ} (hα : α < 1) :
    (∀ s : ℝ, α ≤ s → s < 1 → 0 ≤ (s - α) ^ 2) ∧ ∃ s : ℝ, α ≤ s ∧ s < 1 ∧ (s - α) ^ 2 = 0 := by
  refine ⟨fun s _ _ => (sq_nonneg (s - α)), α, le_rfl, hα, ?_⟩
  ring

#print axioms A343099.OddSignAudit.oddIntervalSign_iff_nonneg_LFunction
#print axioms A343099.OddSignAudit.nearOneOddIntervalSign_iff
#print axioms A343099.OddSignAudit.oddIntervalSign_of_LFunction_strip
#print axioms A343099.OddSignAudit.nonnegative_can_have_touching_zero

end A343099.OddSignAudit
