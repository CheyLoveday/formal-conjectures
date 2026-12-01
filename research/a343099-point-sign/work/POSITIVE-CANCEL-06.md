# POSITIVE-CANCEL-06 — compiled finite gap and exact stop test

HEAD audited: `b3726e7de6594ac11662a3d9eea1d0ae673d80c1`.

## Proved and replayed

See `PositiveCancel.lean` and `positive-cancel-build.log` in this directory. The focused Lean replay succeeded; peak RSS was about 3.86 GiB. All four declarations below print exactly `[propext, Classical.choice, Quot.sound]`.

Let

```text
S(a,s,N) = sum_{1≤n≤N} a n * n^(-s),
F(beta,N) = (1-beta) N^(1-beta) log N (1+log N).
```

1. `rpow_gap_le` proves, for `beta≤1` and `1≤x≤N`,

   ```text
   x^(-beta)-x^(-1) ≤ (1-beta)N^(1-beta)(log x * x^(-1)).
   ```

   The proof uses the exact exponent identity and `1-exp(-y)≤y`; there is no differentiability or zero-free premise.

2. `finite_gap_bound` proves, for real coefficients with `|a n|≤1`, `beta≤1`, and `1≤N`,

   ```text
   |S(a,1,N)-S(a,beta,N)| ≤ F(beta,N).
   ```

   It uses `log n≤log N` and the exact harmonic bound `sum n⁻¹≤1+log N`. No finite computation or numerical table occurs.

3. `Lreal_one_gap_bound` specializes to the native `JacobiCharacter.chi` and combines that finite bound with two applications of the banked `JacobiAbel.ordered_error`. For `d%8=3`, `0<beta≤1`, and `1≤N`, it proves

   ```text
   |Lreal d 1-Lreal d beta| ≤ d*N^(-1)+d*N^(-beta)+F(beta,N).
   ```

   This is an actual estimate for `A343099.JacobiAbel.Lreal`, not a statement about a proxy L-function.

4. `gap_rhs_ge_half` gives the arithmetic obstruction. If

   ```text
   1≤N, 100000000≤d, 0<log X,
   log X≤1.05*(log d+16), 1-beta=1/log X,
   ```

   then the entire right-hand side above is at least `1/2`, **for every choice of N**.

   Indeed `d≥1e8` gives `18≤log d`, hence `log X≤2 log d`. If `N≤d`, the first tail alone satisfies `d*N^(-1)≥1`. If `d≤N`, all terms are nonnegative and

   ```text
   F(beta,N) ≥ (1/log X)*log N ≥ log d/log X ≥ 1/2.
   ```

   This identifies the two inequalities that fail: the `s=1` Abel tail for small cutoffs, and the finite logarithmic gap for large cutoffs. Replacing the first tail bound by half as much would not change the `1/2` screen.

## Native moving-point gate

Take the native quantities exactly as in `A343099.PintzPoint`:

```text
X(d) = 1000 * ceil(1000*d*(log d+16)),
β(d) = signPoint d = 1-1/log X(d).
```

The comparison `log X(d)≤1.05*(log d+16)` is proved inline in the existing `verification/analytic/PintzPoint.lean` as `hlogX105`; `LargeBad` supplies `d≥1e8`, and the identity `1-β(d)=1/log X(d)` is definitional. Thus `gap_rhs_ge_half` applies at the actual moving point. Its `X` hypothesis is arithmetic already present in the banked proof, not a new analytic hypothesis.

The derivative/endpoint strategy requires an upper estimate `B(d)` for the gap to satisfy `B(d)≤A(d)` whenever one has the separate endpoint lower bound `A(d)≤Lreal d 1`. For the **source-qualified candidate** recorded in `research/a343099-point-sign/notes.md`,

```text
A(d)=0.655/(exp 1*log d),
```

`18≤log d` and `exp 1>2.7` give `A(d)<1/70`. But the bound compiled here has `B_N(d)≥1/2>1/70>A(d)` for every `N`. Therefore the required gate `B_N(d)≤A(d)` is false for this estimate on every `LargeBad` input. This is not a comparison with a new proved endpoint bound: the candidate `A(d)` retains all its source, class-number, and near-one-zero qualifications.

## Still open / stop conclusion

- This estimate discards oscillation in the finite head through `|chi|≤1`; the only character cancellation used is the banked period partial-sum estimate inside `ordered_error`. Multiplicativity and the nonnegative divisor coefficients lead back to the existing `G_lower`/`G_upper` Pintz hyperbola step, not to another finite endpoint margin.
- Obtaining a useful bound would require genuinely new cancellation in the logarithmically weighted head (or separate analytic endpoint/zero information). The period estimate alone does not supply it, and improving unspecified constants cannot repair the cutoff-wise `1/2` obstruction above.
- I therefore stop direction 06 with a compiled reusable inequality and an exact insufficient-margin result. I do **not** claim the frozen moving-point sign, `LOneLower`, a no-Siegel-zero statement, or any registered/OMA closure, and this report is not a proof that the frozen sign statement is false.

## Replay

From `.ultramath/smx44bych/m6`, with `ROOT` the repository root:

```sh
export LEAN_PATH="$ROOT/.scratch/a343099-additions/native:$ROOT/verification/analytic:$ROOT/verification/root-equality:$ROOT/erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate:$PWD:${LEAN_PATH:-}"
lean PositiveCancel.lean
```

The successful captured output is in `positive-cancel-build.log`.
