# A343099 — exact scalar budget and interval-sign transfer (member m3, direction d3)

Two self-contained Lean 4.35.0 files at Mathlib pin `56a005855ea17e0b0958f73ec801ae140b0a1679`,
importing only `Mathlib`. No `sorry`, no custom axiom, no `native_decide`.

* `PintzScalarBudget.lean` — the scalar core of obligation (2), with the constant *derived*.
* `IntervalSign.lean` — the order-theoretic interval-sign reduction, plus explicit adverse controls.

## 1. What is proved

`PintzScalarBudget.lean`, namespace `A343099.PintzBudget`:

| theorem | statement |
|---|---|
| `lt_cutoff_of_logBound` | for `A ≥ log 10`, `10^8·8^m ≤ d`, `h ≤ 32·2^m`, `c/(log d+16) ≤ ℓ`, `ℓ·√d ≤ (18/5)h` and `budgetC A < c`, one has `d < 10^8` |
| `lt_cutoff_of_gt` | same, with `sharpC = budgetC (log 10)` |
| `lt_cutoff_of_gt_288` | same, with `c > 288/625` (derived as the `A = 3` instance) |
| `lt_cutoff_of_half` | same, with `c = 1/2`, stated as `1/(2*(log d+16)) ≤ ℓ` and `d < 100000000` — statement-identical to the existing `A343099.PintzCutoff.lt_cutoff`, hence a drop-in replacement |
| `sharpC_optimal` | the four hypotheses are simultaneously satisfiable at `(d,h,m) = (10^8,32,0)`, `ℓ = (18/5)·32/10^4`, with `¬ d < 10^8` |
| `budgetC` | `A ↦ (18/5)·32·(8A+16)/10^4`; `budgetC_three : budgetC 3 = 288/625` |
| `pi_lt_eighteen_fifths` | `π < 18/5` (the density constant dominates the class-number-formula value) |

`IntervalSign.lean`, namespace `A343099.IntervalSign`:

| theorem | statement |
|---|---|
| `interval_sign_iff` | `(∀ s ∈ [19/20,1), 0 ≤ (1+2^{-s})·L s) ↔ (∀ s ∈ [19/20,1), 0 ≤ L s)` |
| `interval_pos_transfer`, `interval_nonvanishing_transfer` | strict and nonzero forms |
| `sign_at_point_not_interval_sign` | `∃ L, 0 ≤ L(31/32) ∧ ¬ ∀ s ∈ [31/32,1), 0 ≤ L s` |
| `interval_nonvanishing_not_nonneg` | `∃ L`, nowhere zero on `[19/20,1)` and negative there |
| `sign_narrow_not_sign_wide` | `∃ L`, `≥0` on `[31/32,1)` but negative somewhere in `[19/20,1)` |
| `pos_on_interval_not_at_one` | `∃ L`, `>0` on `[19/20,1)` and `L 1 = 0` |
| `nonneg_at_endpoint_not_pos_in_interval` | `∃ L`, `L(31/32) = 0` and `L > 0` on `(31/32,1)` |

## 2. The derivation (checkable by hand)

With `y = (d/10^8)^{1/6}` and `d ≥ 10^8` (`y ≥ 1`, `y^6 = d/10^8`, `√d = 10^4 y^3`):

1. `8^m ≤ y^6` from `size`; cube-root monotonicity gives `2^m ≤ y^2`; with `count`, `h ≤ 32 y^2`.
2. `log d = 8 log 10 + 6 log y` exactly. With `log y ≤ y - 1`:
   `log d + 16 = (8 log 10 + 16) + 6 log y ≤ (8A + 16) + (8A+16)(y-1) = (8A+16)y` for any `A ≥ log 10`.
   (The coarser `log d + 16 ≤ 40 y` used in the work package is the case `A = 3`.)
3. `c ≤ ℓ(log d+16)` from `lower` (the denominator is positive), and
   `c√d ≤ (18/5)h(log d+16) ≤ (18/5)·32y²·(8A+16)y = budgetC A · 10^4 y^3 = budgetC A · √d`.
4. `√d > 0`, so `c ≤ budgetC A`. Contradiction with `c > budgetC A`.

`H(d) ≤ 32y²` and the logarithm bound are therefore *derived*, not assumed: the only hypotheses
are `size`, `count`, `lower`, `density`.

## 3. Where the constants come from

`budgetC A = (18/5)·32·(8A+16)/10^4`.

* `A = 3` (using `log 10 < 3`, proved here from `log 10 ≤ log 16 = 4 log 2 < 3`):
  `budgetC 3 = 4608/10^4 = 288/625 = 0.4608` — the threshold stated in the work package.
* `A = log 10`: `sharpC = (18/5)·32·(8 log 10 + 16)/10^4 = 0.3965262421… < 0.4608`.

So `c > 0.3965262` already suffices; `c = 1/2` is admissible with room to spare; and `288/625`,
while valid, is **not** the boundary of the budget. This is a weakening of the required constant
(strictly stronger theorem), not a strengthening of any hypothesis.

**Optimality and its scope.** `sharpC_optimal` exhibits `(d,h,m) = (10^8,32,0)`, `ℓ = (18/5)·32/10^4`
where all four hypotheses hold (three with equality) and the conclusion fails. Hence no threshold
below `sharpC` follows from these four hypothesis shapes. Caveat, stated deliberately: `10^8 = 2^8·5^8`
is not squarefree and not `≡ 3 (mod 4)`, and `h = 32` is not its class number, so this is optimality
*for the hypothesis list*, not for the true family of bad squarefree cores. Any further improvement
must consume arithmetic structure of the actual cores (squarefreeness, `d ≡ 3 mod 4`, the true
relation between `m` and `ω(d)`) which these four hypothesis shapes do not encode.

## 4. The exact interval sign the native route needs

The consumer shape (see `odproof-handoff/candidate/PintzInputs.lean`, `GeneralPintzLower`) is
**nonnegativity on the half-open interval**:

  `∀ s : ℝ, 19/20 ≤ s → s < 1 → 0 ≤ L_d(s)`

for the ordered Jacobi value `Lreal d`. Nonnegativity, not nonvanishing; half-open, not closed.
`interval_sign_iff` shows the ordered value `(1+2^{-s})·L_d(s)` and `L_d(s)` carry the *same* sign
on that interval because `1 + 2^{-s} > 0` — so the donor's ordered coefficient convention transfers
with no loss and no change of interval.

Mapping onto what the repository already has (candidate tree, `odproof-handoff/candidate/`):

* `JacobiOddSeries.odd_sum_at_even` proves the partial-sum identity at the actual Jacobi
  coefficients: for `d % 8 = 3`, `Σ_{n≤2N} oddCoefficient d n · n^{-s} = Σ_{n≤2N} χ_d(n)n^{-s}
  + 2^{-s} Σ_{n≤N} χ_d(n)n^{-s}`, with `chi_two : χ_d(2) = -1`.  The limiting factor is therefore
  exactly `1 + 2^{-s}`, which is the factor `IntervalSign.one_add_two_neg_rpow_pos` states positive.
* `JacobiOddSeries.nonneg_of_odd_ordered_value` is the **donor → consumer** direction
  (ordered limit `≥ 0` implies `Lreal d s ≥ 0`), which is what the Pintz supplier needs.
* The **consumer → donor** direction is the one the Landau-positivity (board d6) and zero-free
  (board d7) routes need, since those prove things about the full Dirichlet series: full sign
  `⟹` ordered sign.  That is the second half of `interval_sign_iff`, and it is deliberately proved
  as an equivalence so that neither route has to re-derive it.

The substance is therefore *not* in this transfer, which is elementary once `χ_d(2) = -1` is known:
it is entirely in the sign itself (obligations 1 and 4 below). The five controls below rule out the
substitutions that would otherwise make the transfer look harder or easier than it is:

* a value at one point (`31/32`) is not an interval sign;
* nonvanishing on the interval is not nonnegativity;
* a sign on `[31/32,1)` is not a sign on the wider `[19/20,1)`;
* positivity on `[19/20,1)` says nothing at `s = 1` (the pole);
* `L(31/32) = 0` is compatible with `L > 0` on `(31/32,1)`, so `≥ 0` at the endpoint and `> 0`
  on the interval are different premises.

## 5. Axiom status (verbatim)

All theorems of both files: `[propext, Classical.choice, Quot.sound]`, e.g.

```
'A343099.PintzBudget.lt_cutoff_of_logBound' depends on axioms: [propext, Classical.choice, Quot.sound]
'A343099.PintzBudget.sharpC_optimal'       depends on axioms: [propext, Classical.choice, Quot.sound]
'A343099.IntervalSign.interval_sign_iff'   depends on axioms: [propext, Classical.choice, Quot.sound]
```

No `sorryAx`, no custom axiom appears in any `#print axioms` line of either file.

## 6. Exact remaining mathematical obligations

1. **L-one lower bound (the real content).** For some `c > 0.3965262` (e.g. `c = 1/2`):
   `L_d(1) ≥ c/(log d + 16)` for every bad squarefree core `d`. *Not proved here* — this is the
   Pintz-type analytic input. The file shows exactly what strength is needed and that the budget
   closes for any such `c`, so this is the single quantitative target the analyis must hit.
2. **Density input.** `L_d(1)·√d ≤ (18/5)·h(d)`. The constant is settled (`pi_lt_eighteen_fifths`),
   but the class-number-formula bridge `L_d(1)·√d = π·h(d)` is not proved (see `ANALYTIC_STATUS.md`).
3. **Structural suppliers.** `size : 10^8·8^m ≤ d` and `count : h ≤ 32·2^m`, with `m = max(ω(d)-6,0)`.
4. **The interval sign itself.** `0 ≤ L_d(s)` on `[19/20,1)` for the actual ordered value; the
   Landau/Euler-product route (board direction d6) and the zero-free route (d7) are the candidates.
   This file proves only that the transfer to and from the ordered series is lossless.
5. **Real-Abel analogue.** The same four-step shape with `[31/32,1)` and `CandidateNonvanishing`
   is untouched here; the archived file that states it is unrecoverable (see below).

## 7. What was not done

* The archived `ClosureWithPremises.lean` could not be read: the given raw URL returns HTTP 404 and
  `api.github.com/repos/CheyLoveday/odskills` returns 404 (private or removed). No local copy of
  `CandidateNonvanishing` or `ClosureWithPremises` exists anywhere in this repository; the nearest
  recoverable material is `erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/`.
* The donor `openai/math` 7/8 theorem was not fetched or ported (board direction d2).
* No claim is made that `sharpC` is attained by any actual bad squarefree core, nor that any
  analytic source supplies any particular `c`; the budget is a conditional implication only.
* The candidate dependency tree under `odproof-handoff/candidate/` was not compiled here; the two
  files in this directory are standalone and import only `Mathlib`.
