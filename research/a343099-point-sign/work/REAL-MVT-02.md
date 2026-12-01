# REAL-MVT-02 report

## Proved and replayed

`RealMVT.lean` proves the generic segment estimate

```lean
|f b - f a| / (b - a) ≤ B
```

from `a < b`, `DifferentiableAt ℝ f t` for every `t ∈ Set.Icc a b`, and
`‖deriv f t‖ ≤ B` for every `t ∈ Set.Ico a b`.  The proof applies Mathlib's
`norm_image_sub_le_of_norm_deriv_le_segment'`; differentiability outside the
segment is not assumed.  An unnormalised estimate
`|f b - f a| ≤ B * (b-a)` is also proved.

The native specialisation `Lreal_average_variation_le` gives, for `1 ≤ M` and
`β = PintzPoint.signPoint M`,

```lean
|Lreal d 1 - Lreal d β| / (1 - β) ≤ B
```

under the same explicitly named differentiability and derivative-bound
hypotheses on `[β,1]` and `[β,1)`.  The theorem
`Lreal_average_variation_log_le` exposes the denominator as `1 / log X(M)`,
using the separately proved algebraic identity `one_sub_signPoint`:

```lean
1 - signPoint M = 1 / Real.log (1000 * (⌈1000*M*(log M+16)⌉₊ : ℕ))
```

(no logarithm positivity is needed for that identity).  The nonnegativity
transformation is isolated under named hypotheses: if `A ≤ Lreal d 1` and
`B * (1-β) ≤ A`, then the mean-value estimate gives `0 ≤ Lreal d β`.  After
`one_sub_signPoint`, the arithmetic gate is exactly `B / log X(M) ≤ A`.
Nothing in these theorems supplies either analytic inequality.

`RealMVTCorollaries.lean` imports the checked REAL-DERIV-01 statement.  Its
`Lreal_average_variation_le_of_mod` discharges differentiability using
`d % 8 = 3` and proves the same native quotient bound for `1000000 ≤ M`, now
requiring only the real derivative magnitude.  The interval is positive
because `signPoint_ge_nineteen_twentieths` gives `19/20 ≤ β` and
`signPoint_lt_one` gives `β < 1`.

`Lreal_average_variation_le_of_complex_bound` replaces the real derivative
bound by

```lean
‖(deriv (complexCharacter d).LFunction (t : ℂ)).re‖ ≤ B
```

on `[β,1)`.  The equality with `deriv (Lreal d)` is obtained from m7's checked
`hasDerivAt_Lreal_of_pos`, not asserted.  This complex-character version has
an explicit `[NeZero d]` parameter (already implied by `d % 8 = 3`).

## Dependency and replay

`RealDifferentiability.lean` is a verbatim, `cmp`-checked copy of m7's checked
REAL-DERIV-01 source, copied only so Lean can build its olean inside this
member directory.  No coordinator or other-member file was modified.

Each source was replayed with Lean 4.35.0 and the requested focused
`LEAN_PATH`, sequentially:

```text
lean -o RealMVT.olean RealMVT.lean
lean -o RealDifferentiability.olean RealDifferentiability.lean
lean -o RealMVTCorollaries.olean RealMVTCorollaries.lean
```

The imports resolved through `.scratch/a343099-additions/native`, the analytic,
root-equality and candidate directories, this directory, and the existing
Mathlib path.  Final logs are `replay-main.log`, `replay-deriv.log`, and
`replay-corollaries.log`; all exited 0.  Largest reported maximum RSS was
6,902,380 KiB (about 6.59 GiB).  Every printed theorem, including all native
variation and margin corollaries, has exactly
`[propext, Classical.choice, Quot.sound]`.

## Still open / exact obstruction to using the margin

No derivative magnitude `B_d` and no endpoint lower-bound/margin pair has been
proved.  Specifically, with `β_d = signPoint d` and the exact `X(d)` above,
the remaining analytic requirements are

1. `A_d ≤ Lreal d 1`;
2. a uniform bound on `‖deriv (Lreal d) t‖` (or its identified complex real
   part) for every `t ∈ [β_d,1)`; and
3. `B_d / log X(d) ≤ A_d`.

The MVT closes only the variation inequality between (2) and (3).  It does not
prove those inequalities, exclude a real zero, or prove the frozen moving-point
sign.  In particular, an unspecified `O((log d)^2)` derivative estimate cannot
discharge (2), and even an explicit `B_d` is insufficient unless its comparison
in (3) with the independently established `A_d` succeeds.
