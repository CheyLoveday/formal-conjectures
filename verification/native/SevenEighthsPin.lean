/-
  A343099 — analytic sign work package
  Donor-admission interface, verified at the REQUIRED pin:
  Lean 4.35.0 / Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679.

  Nothing here is an axiom, a `sorry`, or a `native_decide`.  Sections 1-2 are
  `#check`s against the live library.  Section 4 is a theorem: it isolates
  EXACTLY the mathematical content that the donor's 7/8 result adds on top of
  what this pin already proves, and nothing else.
-/
import Mathlib

open scoped DirichletCharacter

namespace A343099Pin

/-! ## 1. The seven Mathlib APIs the work package names, at this pin -/

#check @jacobiSym
#check @jacobiSym.mod_left
#check @jacobiSym.mul_left
#check @jacobiSym.eq_zero_iff_not_coprime   -- carries an `[NeZero b]` premise
#check @jacobiSym.at_neg_one                -- carries an `Odd b` premise
#check @DirichletCharacter.LFunction
#check @DirichletCharacter.LFunction_eq_LSeries
#check @DirichletCharacter.differentiable_LFunction
#check @SummableLocallyUniformlyOn.differentiableOn

/-! ## 2. Adverse controls: what the pin does NOT give.

`LFunction_eq_LSeries` needs `1 < s.re`.  Every real-Abel sign point in the
work package (31/32) lies below 1, so that bridge is unavailable there; the
value at 31/32 is a *continuation* value, not a Dirichlet-series value. -/

example : ¬ (1 < ((31/32 : ℂ).re)) := by norm_num
example : ¬ (1 < ((19/20 : ℂ).re)) := by norm_num

-- `differentiable_LFunction` is only stated away from the principal character:
-- its premise `χ ≠ 1` is a genuine restriction, not a formality.
example (q : ℕ) [NeZero q] : ¬ ((1 : DirichletCharacter ℂ q) ≠ 1) := by simp

-- The object in the hypothesis really is the meromorphic continuation,
-- not the Dirichlet series: `LFunction` is `ZMod.LFunction` by `rfl`, and
-- `riemannZeta` is `hurwitzZetaEven 0` by `rfl`.
example (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (s : ℂ) :
    DirichletCharacter.LFunction χ s = ZMod.LFunction χ s := rfl

example (s : ℂ) : riemannZeta s = HurwitzZeta.hurwitzZetaEven 0 s := rfl

-- At `s = 1` the pin's `riemannZeta` is a *regularised* value, not a pole,
-- and it is non-zero there.  `ζ 1 ≠ 0` is therefore junk-value bookkeeping and
-- must never be read as "no pole" or as positivity of a limit.
#check @riemannZeta_one
#check @riemannZeta_one_ne_zero
#check @riemannZeta_zero          -- ζ 0 = -1/2 : a genuinely NEGATIVE value

example : riemannZeta (1 : ℂ) = ((Real.eulerMascheroniConstant : ℂ)
    - Complex.log (4 * (Real.pi : ℂ))) / 2 := riemannZeta_one

-- Even for the principal character of conductor 1 the excluded point is not a
-- zero, so the donor's exclusion clause is conservative, not load-bearing.
example : DirichletCharacter.LFunction (1 : DirichletCharacter ℂ 1) 1 ≠ 0 := by
  simpa using riemannZeta_one_ne_zero

/-! ## 3. The strongest non-vanishing this pin actually has -/

#check @DirichletCharacter.LFunction_ne_zero_of_one_le_re   -- 1 ≤ s.re
#check @riemannZeta_ne_zero_of_one_le_re                   -- 1 ≤ s.re
#check @riemannZeta_ne_zero_of_one_lt_re                   -- 1 < s.re

/-! ## 4. The donor's two headline statements, ported verbatim. -/

/-- Donor `OAI.DirichletCharacter.LFunction_ne_zero_of_seven_eighths_lt_re`. -/
def DonorSevenEighths : Prop :=
  ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (s : ℂ),
    (7 / 8 : ℝ) < s.re → ¬ (χ = 1 ∧ s = 1) →
      DirichletCharacter.LFunction χ s ≠ 0

/-- Donor `OAI.riemannZeta_ne_zero_of_seven_eighths_lt_re`. -/
def DonorZetaSevenEighths : Prop :=
  ∀ (s : ℂ), (7 / 8 : ℝ) < s.re → riemannZeta s ≠ 0

/-- The same statement with the region `1 ≤ s.re` removed. -/
def SevenEighthsStrip : Prop :=
  ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (s : ℂ),
    (7 / 8 : ℝ) < s.re → s.re < 1 → ¬ (χ = 1 ∧ s = 1) →
      DirichletCharacter.LFunction χ s ≠ 0

/-- The same statement with the region `1 ≤ s.re` removed. -/
def ZetaSevenEighthsStrip : Prop :=
  ∀ (s : ℂ), (7 / 8 : ℝ) < s.re → s.re < 1 → riemannZeta s ≠ 0

/-- **The exact content of the donor's Dirichlet result.**
The hypothesis set is unchanged (`¬ (χ = 1 ∧ s = 1)` survives); the only thing
dropped is `1 ≤ s.re`, which this pin already proves.  So the donor's entire
analytic content is the open strip `7/8 < Re s < 1`. -/
theorem donor_iff_strip : DonorSevenEighths ↔ SevenEighthsStrip := by
  constructor
  · intro H q _inst χ s hs _hstrip hexc
    exact H q χ s hs hexc
  · intro H q _inst χ s hs hexc
    by_cases hlt : s.re < 1
    · exact H q χ s hs hlt hexc
    · push Not at hlt
      exact DirichletCharacter.LFunction_ne_zero_of_one_le_re χ
        (not_and_or.mp hexc) hlt

/-- **The exact content of the donor's zeta corollary.** -/
theorem donorZeta_iff_strip : DonorZetaSevenEighths ↔ ZetaSevenEighthsStrip := by
  constructor
  · intro H s hs _
    exact H s hs
  · intro H s hs
    by_cases hlt : s.re < 1
    · exact H s hs hlt
    · push Not at hlt
      exact riemannZeta_ne_zero_of_one_le_re hlt

/-! ## 5. What the 7/8 half-plane does give for the archived interval

`[31/32, 1)` sits strictly inside `(7/8, ∞)`, and on that interval the donor's
exclusion clause `¬ (χ = 1 ∧ s = 1)` is satisfied automatically, because
`s.re < 1`. So the donor's result would deliver non-vanishing on the whole
archived interval for every character, including principal ones — with no
pole caveat. What it does *not* deliver is the sign `≥ 0` on that interval,
nor any value bound at `s = 1`. -/

example : (7 / 8 : ℝ) < 31 / 32 := by norm_num

/-- Donor 7/8 ⟹ non-vanishing on all of `[31/32, 1)`, exclusion free. -/
theorem donor_gives_interval_nonvanishing (H : DonorSevenEighths)
    (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (s : ℂ)
    (hs : (31 / 32 : ℝ) ≤ s.re) (hs1 : s.re < 1) :
    DirichletCharacter.LFunction χ s ≠ 0 := by
  refine H q χ s (by linarith) ?_
  rintro ⟨-, h1⟩
  rw [h1] at hs1
  norm_num at hs1

/-- Donor ζ-7/8 ⟹ non-vanishing of `ζ` on all of `[31/32, 1)`. -/
theorem donorZeta_gives_interval_nonvanishing (H : DonorZetaSevenEighths)
    (s : ℂ) (hs : (31 / 32 : ℝ) ≤ s.re) (hs1 : s.re < 1) :
    riemannZeta s ≠ 0 :=
  H s (by linarith)

/-! ## 6. Axiom footprints -/

#print axioms donor_iff_strip
#print axioms donorZeta_iff_strip
#print axioms donor_gives_interval_nonvanishing
#print axioms donorZeta_gives_interval_nonvanishing

end A343099Pin
