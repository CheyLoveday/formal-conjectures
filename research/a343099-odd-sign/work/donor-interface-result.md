# Source-qualified, conditional donor bridge

`verification/analytic/OddIntervalDonorBridge.lean` proves

```lean
A343099.OddSignAudit.oddIntervalSign_of_donor_sevenEighths :
  A343099Pin.DonorSevenEighths → A343099.PintzCutoff.OddIntervalSign
```

with only `propext`, `Classical.choice` and `Quot.sound`. The old
`A343099Pin.DonorSevenEighths` is definitionally the same proposition as the
OAI statement at `fd4aeeb` (with the explicit ∀q binder).

The bridge applies the characteristic-specific nonvanishing statement to
`complexCharacter d` and a real `β ∈ [19/20,1)`. Here `7/8 < β`, and
`complexCharacter d ≠ 1` is the valid existing theorem for `d % 8 = 3`.
Therefore the donor's principal-character pole clause cannot accidentally be
ignored or fused incorrectly.

## Donor inspection records

Official sources read, distinct from the small earlier unlicensed Pintz donor:

* `lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean`, at the same pinned
  openai/math revision, contains the exact theorem `∀ q [NeZero q] χ`,
  `7/8 < s.re`, excluding `χ=1 ∧ s=1`, returning the actual continued
  Mathlib `DirichletCharacter.LFunction`.
* `lean/OAI/NumberTheory/DirichletL/Detector/FinalAssemblyUnconditional.lean`
  proves `detector_certified_bands` from `terminal_certificate` with numerical
  normalization constants, then applies `dirichlet_of_certified`.
* `FinalAssemblyCertifiedBands.lean` gives the genuine `DetectorCertifiedBands`
  universal premise about a `HeckeZeroSupremum.beta`, source data and bands;
  it is not the trivial empty predicate which could close the goal by fake
  elimination. The input involves new real analytic and moment bounds.
* `FinalAssemblyChosenData`, `Energy.CertifiedExistence`, and other methods
  transitively import two external packages, including the previous
  `RellichKondrachov` Sobolev layer and `PrimeNumberTheoremAnd`. Those package
  proof chains have not been replayed here.

No inference that the theorem is locally proved is intended. Being absent from
Mathlib is not an assertion it is false. The step proved here is only the
interface truth, not source admission or the 7/8 result itself.

Official documentation check `lean/docs/003.md` on openai/math main describes
the 7/8 result and a separate logarithmic exclusion of real Landau–Siegel
zeros. These are different statements: the narrower, conductor-dependent
Landau bound alone CANNOT guarantee the fixed-width `[19/20,1)` interval. There
is no legitimate substitution of the latter for the former merely because both
concern Siegel zeros.

Replay: log `research/a343099-odd-sign/checks/OddIntervalDonorBridge.log`,
exit 0; one axiom report with the three allowed foundational axioms only.
Remaining main issue: admitted proof of `DonorSevenEighths`, or a direct proof
of `NonnegativeLFunctionAt 19/20` (the exact target).
