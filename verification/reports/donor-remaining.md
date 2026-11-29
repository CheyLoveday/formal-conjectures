# Exact residual obligations for the donor route (part 3 of the work package)

Companion to `AUDIT.md`. File: `Lean/SevenEighthsPin.lean` — compiles at the
required pin (Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`).
`#print axioms A343099Pin.donor_iff_strip` →
`[propext, Classical.choice, Quot.sound]` (same for `donorZeta_iff_strip`).

## The one theorem proved here, and why it matters

```lean
def DonorSevenEighths : Prop :=
  ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (s : ℂ),
    (7 / 8 : ℝ) < s.re → ¬ (χ = 1 ∧ s = 1) → DirichletCharacter.LFunction χ s ≠ 0

def SevenEighthsStrip : Prop :=
  ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (s : ℂ),
    (7 / 8 : ℝ) < s.re → s.re < 1 → ¬ (χ = 1 ∧ s = 1) → DirichletCharacter.LFunction χ s ≠ 0

theorem donor_iff_strip : DonorSevenEighths ↔ SevenEighthsStrip
theorem donorZeta_iff_strip : DonorZetaSevenEighths ↔ ZetaSevenEighthsStrip
```

Reading: at this pin, the region `1 ≤ Re s` of the donor's statement is already
a theorem of Mathlib
(`DirichletCharacter.LFunction_ne_zero_of_one_le_re`, `riemannZeta_ne_zero_of_one_le_re`).
Therefore **the entire mathematical content of the donor's 7/8 result is the
open strip `7/8 < Re s < 1`** (plus, for ζ, the single point `Re s = 1` and its
`0 < Im` lines, already covered). The hypothesis set is unchanged — the
`¬ (χ = 1 ∧ s = 1)` exclusion is carried through, not weakened, not dropped.

This is the exact measure of what must be ported. Nothing in the donor's
`7/8 < Re s`, `1 ≤ Re s` region needs to be ported at all.

## The pin has nothing below Re = 1

`Mathlib/NumberTheory/LSeries/Nonvanishing.lean` proves
`LFunction_ne_zero_of_re_eq_one` and `LFunction_ne_zero_of_one_le_re`.
There is no fixed-strip zero-free result anywhere at the pin. So the donor's
content is genuinely new and cannot be discharged by a citation to Mathlib.

## Semantic traps that must not be silently crossed

These are compiled as adverse controls in `Lean/SevenEighthsPin.lean`.

1. **`LFunction_eq_LSeries` is unusable at 31/32 and at 19/20.**
   It requires `1 < s.re`. Both `¬ (1 < ((31/32 : ℂ).re))` and
   `¬ (1 < ((19/20 : ℂ).re))` are proved. Consequence: `L_d(31/32)` is a
   *continuation* value, not a Dirichlet-series value. Any argument that
   "the series at 31/32 has nonnegative terms, hence the sign" is crossing this
   line silently. The recovered real-Abel route must go through
   `ZMod.LFunction` / `hurwitzZetaEven`, not `LSeries`.

2. **`s = 1` is a regularised value, not a pole, on the ζ side.**
   `riemannZeta_one : riemannZeta 1 = (γ - log (4π)) / 2` and
   `riemannZeta_one_ne_zero`. So `ζ 1 ≠ 0` is junk-value bookkeeping and must
   never be read as "no pole at 1" or as a limit sign. Conversely
   `riemannZeta_zero : riemannZeta 0 = -1/2` is genuinely *negative* — a value
   sign that an Euler-product argument would not see.
   The donor's exclusion `¬ (χ = 1 ∧ s = 1)` is conservative: at conductor 1
   the excluded point is already non-zero
   (`LFunction (1 : DirichletCharacter ℂ 1) 1 ≠ 0`, proved here by `simpa` from
   `riemannZeta_one_ne_zero`). It is not load-bearing, and it must not be read
   as evidence of a pole.

3. **`differentiable_LFunction` carries the non-principal premise `χ ≠ 1`.**
   It is not a differentiability statement for principal characters. Any use of
   it to build a contour/continuation argument must first have established
   `χ ≠ 1` from the actual character, not from `q > 1`.

4. **`jacobiSym.eq_zero_iff_not_coprime` needs `[NeZero b]`** and
   **`jacobiSym.at_neg_one` needs `Odd b`.** For squarefree cores `d ≥ 2` both
   are available, but they must be supplied, not assumed.

## The residual obligation, stated once

To obtain `L_d(31/32) ≥ 0` (or `CandidateNonvanishing` on `[31/32,1)`) from the
donor route you must prove, at the pin:

> **(R)** For every `q ≥ 1` and every `χ : DirichletCharacter ℂ q` with
> `Re s ∈ (7/8, 1)`, `χ ≠ 1` (or `s ≠ 1`), one has `LFunction χ s ≠ 0`;

and the donor supplies a 2923-module proof of (R) that this VM cannot build
(`AUDIT.md` §4). Note (R) is a *non-vanishing* statement; it does **not** by
itself give the sign `≥ 0`, and it does not give `L_d(1) ≥ c/(log d + 16)`
which is a value bound at `s = 1`, a different point and a different kind of
statement. Non-vanishing on an interval and non-negativity on that interval are
not interchangeable, and neither is a value bound at an endpoint.

## Addendum: a donor-free, threshold-generic port of the 7/8 reduction

`Lean/ThresholdReduction.lean` (compiles, imports only
`Mathlib.Algebra.Order.Archimedean.Real.Basic` and `Mathlib.Tactic.Linarith`,
zero errors, zero warnings):

```lean
def margin (β θ ω σ : ℝ) : ℝ := min (β - θ - ω) σ

theorem sSup_le_of_uniform_margin :
    S.Nonempty → BddAbove S →
    (θ < sSup S → ∃ ω σ, 0 < ω ∧ ω < sSup S - θ ∧ 0 < σ ∧
        ∀ x ∈ S, x ≤ sSup S - margin (sSup S) θ ω σ) →
    sSup S ≤ θ

theorem sSup_insert_le_of_uniform_margin :     -- with sentinel a ≤ θ
theorem sevenEighths_of_uniform_margin         -- θ = 7/8
theorem sevenEighths_of_uniform_margin_with_sentinel
theorem thirtyOneThirtySecondths_of_uniform_margin   -- θ = 31/32
theorem sevenEighths_le_thirtyOneThirtySecondths
```

`#print axioms` for all five: `[propext, Classical.choice, Quot.sound]`.

Why this matters: the donor's `Supremum.lean` hard-codes `7/8` in
`continuationMargin`. The work package's stated sufficient alternative is a
sign at `31/32`, which needs the *same* mechanism at a different threshold.
`margin β θ ω σ` and `sSup_le_of_uniform_margin` are the threshold-generic
form, so both routes share one verified step instead of two copies. The last
lemma records the direction of strength: `sSup S ≤ 7/8` gives
`sSup S ≤ 31/32`, never the reverse — so a `31/32` threshold must not be
reported as if it discharged the `7/8` obligation.

## Addendum end



| claim | status |
|---|---|
| all seven named APIs exist at the pin, with the types quoted | **verified** (`#check`, compiled) |
| donor statements are well-typed at the pin against Mathlib's own `LFunction` / `riemannZeta` | **verified** (`def`s compile) |
| `donor_iff_strip`, `donorZeta_iff_strip` | **verified**, axioms `[propext, Classical.choice, Quot.sound]` |
| the pin's non-vanishing stops at `Re s ≥ 1` | **verified** (`#check` + source read) |
| 2924-module / 486k-line closure, 0 `sorry`/`axiom`/`native_decide` | **verified** by BFS over fetched sources |
| all 248 Mathlib module paths exist at the pin | **verified** on the filesystem |
| two foreign Lake packages are required and absent | **verified** |
| donor leaf modules elaborate at 4.35.0 with zero errors | **verified**, 26 of 26 Mathlib-only leaves |
| `Supremum.lean` (the 7/8 threshold skeleton) ports unchanged | **verified**, 101 lines, Mathlib-only, 0 errors |
| the 2923-module proof actually builds at the pin | **NOT verified** — requires `PrimeNumberTheoremAnd` and `rellich-kondrachov`; not attempted |
| the donor's analytic mathematics is correct | **NOT verified** — out of scope for this direction |
