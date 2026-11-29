# Zero-free-region audit of the analytic sign obligations (A343099)

Direction: the **analytic** content of the interval-shaped hypotheses — which zero-free input each
consumes, with constants, and what kind of statement each actually is. Machine-checked companion:
`ZeroFreeIntervalAudit.lean` (Lean 4.35.0 + Mathlib pin; compiles; `#print axioms` = only
`propext, Classical.choice, Quot.sound`).

## 0. What the archive actually says (and where)

* The upstream URL in the work package,
  `raw.githubusercontent.com/CheyLoveday/odskills/f8a27d85.../proof/A343099/ClosureWithPremises.lean`,
  is **HTTP 404**; the repository is 404 at the API and web endpoints. Not retrievable.
* The recoverable archive is local:
  `erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/`. There is **no**
  declaration named `CandidateNonvanishing` anywhere in it. What it consumes is a **point** sign:

  ```lean
  -- candidate/CutoffJoin.lean:143
  def CandidateSign (L : ℕ → ℝ → ℝ) : Prop :=
    ∀ d, LargeBad d → 0 ≤ L d (31 / 32)
  ```

  and the conditional target (`candidate/RemainingAudit.lean`, `candidate/scratch/AnalyticTypes.lean`)
  takes `(sign : CandidateSign L)`.
* The **interval** form is the *route* to that premise, as `specification/OBLIGATIONS.md` row B4
  says ("CandidateSign actual Lreal, via LFunction identity and interval nonvanishing"). Its
  mechanism is already in the tree: `candidate/SignTransfer.lean`,
  `Consolidated.Sign.positive_left_of_nonzero` — continuity plus `0 < f 1` plus nonvanishing on
  `[31/32,1]` gives `0 < f (31/32)`.
* The **other** interval hypothesis, on `[19/20,1)`, is consumed by Pintz's estimate:

  ```lean
  -- candidate/PintzInputs.lean, GeneralPintzLower
  (∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ L s) → 1000000 ≤ M → 1 / (2 * (Real.log M + 16)) ≤ L 1
  ```

  with supplier `OddIntervalSign` (convergence to a **nonnegative** value of the odd-ordered sums
  on the same interval, for every `LargeBad d`). That file also shows `LargeBad d → 10^6 ≤ d`.

Two different shapes, at two different thresholds, in two different roles. Neither is an interval
*nonvanishing* statement: one is a **point** sign, the other **nonnegativity** on a half-open
interval.

## 1. What a classical zero-free region gives

Reported in the standard reference (`Siegel zero`; citations there: Grönwall 1913, Landau 1918,
Titchmarsh 1930; Montgomery 1994 for the `γ`-form):

> there is an **effectively computable** `A > 0` such that `L(s,χ)`, `χ` mod `q`, has no zeros with
> `σ > 1 - A/(log q + log(|t|+2))` when `χ` is non-real; when `χ` is **real** there is **at most
> one** zero in that region, necessarily **real and simple** — the Siegel zero.

Machine-checked consequences (`ZeroFreeIntervalAudit.lean`):

| Lean name | content |
|---|---|
| `edgeAt_le_iff` | the region contains all of `[σ₀,1)` **iff** `A ≥ (1-σ₀)·x`, `x` the denominator |
| `exists_conductor_edge_gt` | for every `A > 0`, `σ₀ < 1` some conductor `q ≥ 1` is missed: **no fixed `A` covers a fixed interval** |
| `interval_nonvanishing_iff` | with at most the single exceptional real `β`, nonvanishing on `[σ₀,1)` ⟺ `β ∉ [σ₀,1)` |
| `noZeroAbove_of_halfplane`, `noZeroAbove_31_32_of_seven_eighths` | a half-plane statement to the left of `σ₀` gives the weakest sufficient input `NoZeroAbove Z σ₀ := ∀ β ∈ Z, β < 1 → β < σ₀` |
| `candidateSign_of_noZeroAbove` | `NoZeroAbove Z (31/32)` + continuity on `[31/32,1]` + `0 < L 1` gives `0 ≤ L (31/32)`, the shape of `CandidateSign` |

So an interval obligation is **exactly an exclusion of real zeros above the threshold**, and the
region's constant cannot supply it: coverage demands

    A ≥ (1 - σ₀) · (log q + 2)      (classical real-axis denominator, t = 0)

which **grows with the conductor**. No sharpening of a fixed constant bridges that.

## 2. Constants at the swarm's own scales

Required `A` (i.e. `(1-σ₀)(log q + 2)`), classical denominator; and in the archive's
`log d + 16` normalisation, which is what `coverage_31_32`/`coverage_19_20`/`coverage_7_8` state:

| interval | `1-σ₀` | `A` at `q = 10^6` | at `q = 10^8` | archive normalisation `A ≥ (1-σ₀)(log d+16)`, `d = 10^8` |
|---|---|---|---|---|
| `[31/32,1)` | `1/32` | `0.494` | `0.638` | `1.076` |
| `[19/20,1)` | `1/20` | `0.791` | `1.021` | `1.721` |
| `(7/8,1)` | `1/8` | `1.977` | `2.553` | `4.303` |

`required_at_eight`, `required_at_eight_gt_one'` (`two_lt_log_ten`) give the `31/32`,
`10^8` entry as `log 10/4 + 1/2 > 1`.

What the numbers say without any claim about the exact size of published constants: coverage of
`[19/20,1)` at `q = 10^6` already needs `A ≥ 0.79`, and coverage at `31/32` needs `A ≥ 0.49`.
Equivalently, a region with `A = 1` reaches `31/32` only for `q ≤ e^30 ≈ 1.1·10^13` and `19/20` only
for `q ≤ e^18 ≈ 6.6·10^7`; with `A = 1/2` those become `q ≲ 1.2·10^6` and `q ≲ 3000`. Since
`LargeBad d → 10^6 ≤ d` and the family is unbounded, no fixed `A` covers it — and the gap widens
like `log d`.

## 3. Strength lattice, machine-checked

* `nonneg_19_20_imp_nonneg_31_32`: the `19/20` interval hypothesis gives the `31/32` one.
* `nonneg_31_32_not_imp_nonneg_19_20`: it does **not** go back — the witness `σ ↦ σ - 31/32` is
  nonnegative on `[31/32,1)` and negative at `24/25 ∈ [19/20,1)`. So a `31/32` sign, pointwise or
  interval, cannot discharge `GeneralPintzLower`'s hypothesis.
* `point_sign_not_imp_interval_nonvanishing`: `CandidateSign` (point, at `31/32`) is strictly
  weaker than nonvanishing on `[31/32,1)` — the same witness vanishes at the endpoint.
* `separating_witness`: nonvanishing on `[31/32,1)` does not give nonvanishing on `[19/20,1)`.
* `Ico_subset_Ioi_seven_eighths`, `Ico_19_20_subset_Ioi_seven_eighths`: the donor's `7/8`
  half-plane contains both intervals.

So the donor's `7/8` theorem is strictly the strongest of the three, and the archive's consumed
point sign is strictly the weakest.

## 4. What kind of statement each obligation is

* **Absolute distance, not a Siegel-zero estimate.** Known bounds confine a real zero to
  `1 - β > C(ε)|D|^{-ε}` (Siegel 1935; Landau 1936), and "no Siegel zeros" is `1 - β ≫ 1/log|D|`.
  Both allow `β = 0.99` for large `d`. The nonvanishing form on `[31/32,1)` forbids **every** real
  zero there, i.e. demands a gap `1 - β ≥ 1/32` independent of `d`; the nonnegativity form on
  `[19/20,1)` forbids every **simple** (odd-order) real zero in the open interval, since one such
  zero together with `L(1) > 0` forces `L < 0` just below it. Either way the statement is about a
  `d`-independent distance from `1`, strictly stronger than any Landau/Siegel/Tatsuzawa input;
  Tatsuzawa 1951 gives only `L(1,χ_D) > 0.655·ε·|D|^{-ε}` (one possible exception).
* **The L-one bound does not substitute.** No zeros on `[19/20,1)` plus the classical machinery
  gives `L(1,χ) ≫ 1/log d`; conversely `L(1,χ) ≫ 1/log d` with `|L'(σ,χ)| = O(log² d)` on
  `1 - 1/log d ≤ σ ≤ 1` controls only `1 - β ≫ 1/log³ d`, no absolute gap. So
  `GeneralPintzLower`'s *conclusion* cannot replace its own interval hypothesis.
* **The donor is the quasi-Riemann hypothesis.** As reported for
  `OAI/NumberTheory/DirichletL/Nonvanishing.lean`, the half-plane `Re s > 7/8` for all Dirichlet
  L-functions, **uniform in `q` and in `Im s`**, is the 2026 "Quasi-Riemann Hypothesis" claim
  (OpenAI preprint 30 Sep 2026, with the Lean formalisation under audit; improved by Liu,
  arXiv:2610.12234), and it is stated to include the non-existence of Siegel zeros. It is not a
  shared standard theorem; for `ζ` a uniform `Re s > 7/8` bound is far beyond the
  Vinogradov–Korobov region `1 - c/(log t)^{2/3}(log log t)^{1/3}`. Admission is the whole claim
  (and independently blocked: 92% of the donor's 2924-module closure is gated by an import of
  `rellich-kondrachov`).

## 5. What remains (analytic branch)

1. Supply one of the two signs at the actual coefficients: `0 ≤ Lreal d (31/32)` for all
   `LargeBad d` (the consumed premise), or nonnegativity of the ordered sums on `[19/20,1)`.
2. Any route through **nonvanishing** needs an absolute-gap statement — no zero of the relevant
   real function above the threshold — and §1–§2 show that no zero-free region of classical shape
   supplies it, at the swarm's scales or asymptotically.
3. Not done here: a Lean statement of the zero-free region itself (absent from Mathlib at the pin).
   In `ZeroFreeIntervalAudit.lean` the region is an explicit hypothesis and every theorem is
   conditional only on it.
