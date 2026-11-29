# Production analytic sources: the generic Pintz bound and sub-one continuation

## Scope

The accepted `smx27oj82` m3 and m5 sources are preserved byte-for-byte in
`verification/analytic/`. They prove two previously opaque interface facts:
`GeneralPintzLower` and the identification of native `Lreal` with Mathlib's
continued `LFunction` on the positive real axis. They do not prove the near-one
zero-free strip or the public A343099 conjecture.

## Preserved sources and provenance

* `PintzCore.lean`: accepted `smx27oj82/m3/PintzCore.lean`;
  sha256 `fe0a431d56053199a7575f3c70f4dc7f686cc04cd9fea8db25fcbd1d1c03243b`.
* `PintzExport.lean`: accepted `smx27oj82/m3/PintzExport.lean`;
  sha256 `c69b48b4a0ba6ddea112805719571f7c04475e17dd8bd9f50f934f32b885ccd3`.
* `SubOneContinuation.lean`: accepted `smx27oj82/m5/build/SubOneContinuation.lean`;
  sha256 `ad69e02b7ad7d4f0438f1ee683941076d34a91d023f5590e8e0bdb202656830f`.

The first two are the new, self-contained reimplementation discussed in m3's
`notes.md`, not the original unlicensed donor `PintzData` module. They do not
import the earlier research-only donor replay. The generic argument uses an
integral-test error estimate, Abel summation, divisor interchange, a separate
floor-deviation estimate and the hyperbola upper/lower estimate at the stated
constants. All six hypotheses of the native `GeneralPintzLower` are retained.
In particular its nonnegativity hypothesis on `[19/20,1)` is not dropped.

The third complexifies the Abel kernel, establishes differentiability on
`Re s > 0` with an integrable dominating function and uses the identity theorem
on a convex half-plane against the already established `s > 1` bridge. Nothing
here assumes a zero-free strip. The reported larger 2,924-module near-one donor
is still not a dependency.

## Axiom checks actually rerun on the packaged paths

The native replay rebuilds `PintzCore`, `PintzExport`, then
`SubOneContinuation` after `RealAbelSign`. A focused run from the delivered
paths succeeded before the enlarged replay:

```text
PintzCore             exit 0, 49.72 s, max RSS 6,909,360 KiB
PintzExport           exit 0,  2.35 s, max RSS 6,662,212 KiB
SubOneContinuation    exit 0,  2.81 s, max RSS 6,708,912 KiB
InterfaceAudit        exit 0,  2.32 s, max RSS 6,669,232 KiB
```

Minor deprecation/linter/unused-binder warnings were reviewed; there are no
`sorry`, custom axioms or `native_decide` declarations in these three files.
The exported `A343099.PintzBound.generalPintzLower`,
`target_from_pintz_oddSign` and `lOneLower_of_oddIntervalSign` all print
only `propext`, `Classical.choice`, `Quot.sound`.

The native `verification/native/InterfaceAudit.lean` now additionally checks
`A343099.PintzBound.pintzLowerBound`, the sub-one continuation itself, its
strip equivalence, the 7/8-to-19/20 implication, candidate-sign conversion,
and the sharper `M = d/2` corollary. Their reports also contain only those
three permitted foundational axioms.

## Exact remaining premises, not inferred closure

The native interface audit has two independently checked registered consumers:

```lean
A343099.QuaternionTarget.registeredTarget_of_oddIntervalSign
  (oddSign : A343099.PintzCutoff.OddIntervalSign) :
    A343099.RegisteredSpec.MainType

A343099.QuaternionTarget.registeredTarget_of_realZeroStrip
  (H : A343099.SubOneContinuation.StripZeroFreeLFunction (19 / 20)) :
    A343099.RegisteredSpec.MainType
```

Both use the existing quaternion structural suppliers and
`RootConsumerCheck.rootLower`, and now the proved `GeneralPintzLower`.
`OddIntervalSign`, equivalently native nonnegativity on `[19/20,1)`, is not supplied.
`StripZeroFreeLFunction (19/20)` is the equivalent exclusion of zeros
of the actual candidate's continued `LFunction` in that interval. Neither is
proved by `GeneralPintzLower` or the continuation bridge.

`GeneralPintzLower → (OddIntervalSign → LOneLower)` and
`(GeneralPintzLower ∧ StripZeroFreeLFunction (19/20)) → LOneLower`
are theorems; `LOneLower` itself remains open. The public conjecture is not
proved. These declarations expose its remaining analytically equivalent
sign/nonvanishing obligation, not a finite scan or a weakening of the target.

The full separate native/main replay passed in the foreground in 294.76
seconds, with max RSS 7,041,760 KiB and log
`.scratch/analytic-production-replay.log`. All 465 native and 123 main
collected axiom reports use only the permitted foundational axioms, and there
are no `sorryAx` occurrences in the collected output. The build remains split: main and native
`A343099.Bad` environments are never co-imported.
