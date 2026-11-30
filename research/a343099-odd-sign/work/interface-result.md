# Checked interface result

The coordinator-added file `verification/analytic/OddIntervalAudit.lean` imports
the production `SubOneContinuation` and records these verified statements:

```lean
A343099.OddSignAudit.oddIntervalSign_iff_nonneg_LFunction :
  A343099.PintzCutoff.OddIntervalSign ↔
    A343099.OddSignAudit.NonnegativeLFunctionAt (19 / 20)

A343099.OddSignAudit.oddIntervalSign_of_LFunction_strip :
  A343099.SubOneContinuation.StripZeroFreeLFunction (19 / 20) →
    A343099.PintzCutoff.OddIntervalSign
```

`NonnegativeLFunctionAt (19/20)` is `Re L(σ,χ_d) ≥ 0` on `[19/20,1)` for every
`LargeBad d`. The mpr direction first applies the native
`RealAbelSign.oddIntervalSign_iff_nonneg`; forward/backward conversion uses the
proved positive-real `LFunction` bridge. An attempted arbitrary α helper was
rejected because the native prerequisite is specifically at 19/20; there is no
unstated extension to other intervals.

The stronger no-zero route is sufficient, not automatically equivalent. The
additional control `nonnegative_can_have_touching_zero`, for `f(s)=(s-α)^2`,
shows this logical distinction at generic function level; it does not imply a
counterexample for actual L-functions. No theorem claiming `OddIntervalSign`
implies zero-freeness is declared.

Replay from the native packaged environment: exit 0, log at
`research/a343099-odd-sign/checks/OddIntervalAudit.log`; all four axiom outputs
are `[propext, Classical.choice, Quot.sound]`, despite one harmless linter warning.

The TRUE next analytic content is a proof of nonnegative real L-values on that
interval, or a proved zero-free strip, not more continuation.

8. Item 7's interface result is now compiled: exact odd sign ↔ nonnegativity of
   the continued candidate LFunction on `[19/20,1)`. The intermediate stronger
   `StripZeroFreeLFunction` can close the goal if actually established, but it is
   not necessary merely because the native real function might touch zero. A
   future no-real-zero "equivalence" must be rejected unless a new multiplicity
   or sign theorem is proved. No such missing bridge is assumed here.
