# Generic Pintz lower bound: isolated donor replay

## Historical replay status

This document describes an isolated donor replay from before the production
reimplementation. It was accurate at that time, not a current open-supplier
list. `verification/analytic/PintzCore.lean` and `PintzExport.lean` now prove
the exact generic predicate independently of this unlicensed donor, and are
part of `verification/build_native_additions.py`. See
`verification/reports/analytic-production-sources.md` for the current receipt.
No donor source below is imported by that production proof.

The exact abstract predicate `A343099.PintzCutoff.GeneralPintzLower` has been
established by a separately replayed third-party proof, with only the three
allowed foundational axioms. This is useful mathematical evidence and a checked
native application, not a licensing-cleared production module in this
repository. The public A343099 conjecture and its `LOneLower` premise remain
unproved here.

The donor source is the pinned revision

* `LW56e2/Idoneal-Completeness`, revision
  `1d34517dcd0bf8c63b3def11d71023dd7de84953`, `Idoneal/Pintz.lean`;
* public HTML record:
  <https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/Idoneal/Pintz.lean#L553>;
* the earlier local provenance record:
  `erdos-code/docs/research/2026-11-29-a343099-completion/PINTZ_CUTOFF.md`.

The project documentation says that the project sources carrying this estimate
have no explicit reuse licence in that revision. Consequently no donor source
is imported into or committed under `verification/` by this result. The
extracted source, HTML, adapter, and Lean logs are retained only in `.scratch/`,
as research artifacts.

## What was actually read and checked

The source has only `import Mathlib` and 640 lines. It is distinct from the much
larger 2,924-module near-one/zero-free donor closure that has not been built.
It defines `Idoneal.PintzData` with these exact assumptions:

1. `|a n| ≤ 1`;
2. bounded ordered partial sums by `M`;
3. nonnegative divisor convolution `1*a`;
4. that convolution is at least one on positive squares;
5. ordered negative-power convergence to `L(s)` for every `s>0`;
6. nonnegativity of `L(s)` for `19/20≤s<1`.

The proof uses bounded-partial-sum Abel estimates, a hyperbola lower bound
for the convolution sum, estimates for finite weighted harmonic sums, and a
five-term square contribution. Choosing `X = 1000Y` and
`Y = ⌈1000 M (log M + 16)⌉₊` at `β = 1 - 1/log X` yields the stated lower
bound. These are deductions from the inspected argument, not a citation of an
external theorem as a replacement for Lean proof.

The unmodified source lines extracted from the pinned GitHub HTML blob have
sha256

```text
a1ee04d1a41173d42386cb5bd16444449a6e5f6b483cbf346ae448a3ca6eb250
```

The extraction is `.scratch/idoneal-pintz-0.lean`; its sha256 was identical to
`.scratch/PintzDonorAudit.lean` before adding imports and the exact-consumer
adapter to that separate audit copy.

Direct replay on the active Lean 4.35.0 / Mathlib toolchain:

```text
lean -o .scratch/idoneal-pintz-0.olean .scratch/idoneal-pintz-0.lean
exit 0, 13.92 s, max RSS 6,724,968 KiB
log: .scratch/idoneal-pintz-replay.log
```

There are no `sorry`, custom axioms, `admit`, `native_decide`, or `unsafe`
declarations in the donor file. Warnings are compatibility/style warnings.
Compilation alone is not the axiom check, so a separate audit copy was compiled
with `PintzInputs` and three explicit axiom reports.

## Exact native consumer

The research-only audit adapter is
`A343099.PintzLower.general_from_replayed_donor`. Its return type is exactly

```lean
A343099.PintzCutoff.GeneralPintzLower
```

It constructs `Idoneal.PintzData` from the six native hypotheses, rewriting
`a n / (n : ℝ) ^ s` to `a n * (n : ℝ) ^ (-s)` by the standard real-power
identities, and applies `Idoneal.PintzData.one_le` at `M ≥ 1000000`.
No `OddIntervalSign` or other unproved supplier is supplied to the data beyond
the sign premise which is genuinely in `GeneralPintzLower`.

Build:

```sh
SRC="$PWD/erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate"
export LEAN_PATH="$PWD/.scratch/a343099-additions/native:$SRC:$LEAN_PATH"
lean -o .scratch/PintzDonorAudit.olean .scratch/PintzDonorAudit.lean
```

Result: exit 0 in 76.67 seconds, max RSS 7,003,292 KiB, with these reports:

```text
Idoneal.PintzData.sum_conv_ge:
  [propext, Classical.choice, Quot.sound]
Idoneal.PintzData.one_le:
  [propext, Classical.choice, Quot.sound]
A343099.PintzLower.general_from_replayed_donor:
  [propext, Classical.choice, Quot.sound]
```

Full log: `.scratch/PintzDonorAudit.log`. The additional time includes loading
the exact native analytic dependency environment; the raw donor's sole import
is `Mathlib`.

## Remaining boundaries

* `GeneralPintzLower` has not been added as a supplier to the committed
  `verification/build_native_additions.py`, because its replayed source is not
  licensing-cleared for vendoring. A new formalization of the mathematical
  argument with appropriate attribution is still needed for a durable
  production module.
* The generic estimate's nonnegativity assumption on `[19/20,1)` is not proved
  by this replay. `RealAbelSign.oddIntervalSign_iff_nonneg` makes that same
  interval nonnegativity equivalent to the required native `OddIntervalSign`.
* Positivity at 1 and on `[1,∞)`, continuity, bounded numerical checks, and
  nonvanishing on `[1,2]` do not provide this sub-one interval sign.
* Thus this replay closes the abstract quantitative part of one sufficient
  analytic route. It does **not** prove native `LOneLower`, discharge
  `OddIntervalSign`, finish the public conjecture, or qualify the donor licences.
* The unrelated publisher's freely available Pintz paper *On Siegel's theorem*
  was inspected as a possible provenance lead, but its paper body was not used
  as a proof of `GeneralPintzLower`. The native adapter was checked against the
  exact generic Lean proof above, not against a title or bibliographic guess.
