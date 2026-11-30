/-
# A343099 — the exposed sign premise excludes Landau–Siegel zeros

`ClassicalZeroTheory` (prose report) records the classical zero-free region: for
a primitive character `χ` modulo `q` there is an absolute `c > 0` such that
`L(s, χ)` has no zero with `Re s > 1 - c / log(q (|Im s| + 2))` except possibly a
single *simple real* zero.  On the real axis that means: every real zero other
than the possible exception satisfies a shrinking bound, and the exception
itself, if it exists, is simple.

This file records the consequence for the A343099 interface.  A simple zero at
`β` changes sign in every neighbourhood of `β`, so a simple zero in the exposed
interval `[19/20, 1)` contradicts the nonnegative form of `OddIntervalSign`.
Since an exceptional zero with `c / log (2 q) ≤ 1/20` lies inside `[19/20,1)`,
we obtain: **the exposed premise, together with the classical simplicity of the
exceptional zero, is incompatible with the existence of an exceptional zero for
any candidate `d`.**  Equivalently, any proof of `OddIntervalSign` settles the
non-existence of Landau–Siegel zeros for this family — a well-known open
problem.  Nothing here proves either side; the two classical inputs (the
zero-free region and the simplicity of its exception) are hypotheses with
explicit names.
-/
import ClassicalWindow

open scoped Classical
open A343099
open A343099.Consolidated.Cutoff (LargeBad)

namespace A343099.ExceptionalZero

noncomputable abbrev Lreal := JacobiAbel.Lreal

/-- Classical simplicity input, in the form actually consumed: a real zero of
the native value inside `[19/20,1)` is a *sign-changing* zero.  For a simple
zero this holds in every neighbourhood of the zero, so it is implied by the
classical theorem that the exceptional zero of a real character is simple. -/
def ZeroChangesSign : Prop :=
  ∀ d, LargeBad d → ∀ β : ℝ, Lreal d β = 0 → 19 / 20 ≤ β → β < 1 →
    ∃ s : ℝ, 19 / 20 ≤ s ∧ s < 1 ∧ Lreal d s < 0

/-- The nonnegative form of `OddIntervalSign` contradicts any sign-changing zero
in `[19/20,1)`. -/
theorem false_of_sign_change
    (hnonneg : ∀ d, LargeBad d → ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ Lreal d s)
    (hsign : ZeroChangesSign) {d : ℕ} (hd : LargeBad d) {β : ℝ}
    (hzero : Lreal d β = 0) (h19 : 19 / 20 ≤ β) (h1 : β < 1) : False := by
  obtain ⟨s, hs19, hs1, hneg⟩ := hsign d hd β hzero h19 h1
  exact absurd (hnonneg d hd s hs19 hs1) (not_le.mpr hneg)

/-- **`OddIntervalSign` excludes an exceptional zero.**  Given the classical
sign-change (simplicity) input, the exposed premise forbids a real zero of
`Lreal d` anywhere above `1 - c / log (2 d)` for every candidate `d` whose
classical region starts below `19/20`. -/
theorem not_exists_exceptional_zero (h : A343099.PintzCutoff.OddIntervalSign)
    (hsign : ZeroChangesSign) (c : ℝ)
    (hc : ∀ d, LargeBad d → c / Real.log (2 * (d : ℝ)) ≤ 1 / 20) :
    ¬ ∃ (d : ℕ) (hd : LargeBad d) (β : ℝ),
      Lreal d β = 0 ∧ 1 - c / Real.log (2 * (d : ℝ)) < β := by
  rintro ⟨d, hd, β, hzero, hβ⟩
  have hnonneg := RealAbelSign.oddIntervalSign_iff_nonneg.mp h
  have h19 : (19 / 20 : ℝ) ≤ β := by
    have := hc d hd
    linarith
  have h1 : β < 1 := by
    rcases lt_or_ge β 1 with hlt | hge
    · exact hlt
    · exact absurd hzero (RealAbelSign.Lreal_pos_of_one_le hd.2.1.1 hge).ne'
  exact false_of_sign_change hnonneg hsign hd hzero h19 h1

/-- Contrapositive reading: if some candidate `d` carries a real zero in the
classical exceptional range, then `OddIntervalSign` is false.  So a Siegel zero
for the family `d ≡ 3 (mod 8)` refutes the exposed premise. -/
theorem not_oddIntervalSign_of_exceptional_zero
    (hsign : ZeroChangesSign) (c : ℝ)
    (hc : ∀ d, LargeBad d → c / Real.log (2 * (d : ℝ)) ≤ 1 / 20)
    (hex : ∃ (d : ℕ) (hd : LargeBad d) (β : ℝ),
      Lreal d β = 0 ∧ 1 - c / Real.log (2 * (d : ℝ)) < β) :
    ¬ A343099.PintzCutoff.OddIntervalSign :=
  fun h => not_exists_exceptional_zero h hsign c hc hex

#print axioms A343099.ExceptionalZero.false_of_sign_change
#print axioms A343099.ExceptionalZero.not_exists_exceptional_zero
#print axioms A343099.ExceptionalZero.not_oddIntervalSign_of_exceptional_zero

end A343099.ExceptionalZero
