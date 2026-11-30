# Verified zero-symmetry and classical-window result

Fresh coordinator replay of the three `smx2ew3i8/m5` source files succeeded in
53.74 s total: logs `.scratch/ZeroSymmetry.replay.log`,
`.scratch/ClassicalWindow.replay.log`, and
`.scratch/ExceptionalZero.replay.log`.

Every axiom report in them has exactly `[propext, Classical.choice,
Quot.sound]`; no `sorry`, `native_decide` or added axiom was introduced.

## Actual acccepted content

`A343099.ZeroSymmetry.Lreal_zero_iff_one_sub`, for real
`0 < β < 1` and `d % 8 = 3`, states

```lean
Lreal d β = 0 ↔ Lreal d (1 - β) = 0
```

The primitive quadratic Jacobi character is self-dual; the primitive companion
has completed-L symmetry. The correct `LFunction_changeLevel` factor has no
zeros on re s > 0, so the root-data convention is preserved when passing from
the primitive companion to the original (not necessarily primitive) character.

`A343099.ClassicalWindow.noRealZeroAbove_iff_no_zero_below` proves the strip
premise *same exact statement* as no real zeros on `(0,1/20]` (the latter could
be useful to a future low-s argument). Other checked results put all real zeros
in `(1/20, 19/20)` only under the already strong no-real-zero premise, align
its related no-Siegel / GRH formulations and isolate the residual window
`[19/20, 1 - c/log d]`.

`A343099.ExceptionalZero.not_exists_exceptional_zero` requires BOTH a supplied
`OddIntervalSign` and an explicit `ZeroChangesSign` input. That input has not
been proved. So simplicity is an additional classical input, not a free corollary
of positivity, continuity or the target. A residual critical zero need not
change sign, so this does not imply all zeros vanish.

## Status boundary

No constant-width zero-free region is supplied. These are unavailable as
solutions of `OddIntervalSign`, `LOneLower` or the native classification. What
changed is that an exact symmetry between the two endpoints is now kernel-checked
and can direct the next sign work at the alternative interval `(0,1/20]`.
No claimed equivalence to quasi-Riemann-strength need be over-simplified here:
LargeBad remains a distinguished candidate population, but its analytic
obstacles are not generically removed by these exact window identities.
