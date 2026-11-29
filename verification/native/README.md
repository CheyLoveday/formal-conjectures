# Native A343099 additions

This directory preserves scoped results checked during the parallel workstreams.
It does **not** prove the unconditional OEIS A343099 conjecture.

* `RootCRT.lean`: a reconstruction, not recovered archive text. It proves the
  actual native `residues` counts multiply over coprime moduli, factor over
  prime factors of squarefree moduli, and vanish in the even/ramified-square
  cases. It does not prove unramified Hensel lifting, the full root/Jacobi
  equality, or `PintzCutoff.RootLower`.
* `PintzScalarBudget.lean`: proves `budgetC A` for `A ≥ log 10`; taking
  `A = log 10` gives the exact sharp constant for the four scalar hypotheses,
  approximately `0.39652624`. The previous `288/625` is the `A = 3` relaxation.
  `lt_cutoff_of_half` also supplies the already sufficient constant `1/2`.
  Its optimality witness is scalar, not a bad squarefree core. No Pintz/L-one
  estimate or class-number formula is assumed or proved here.
* `JacobiCharacterBridge.lean`: constructs the actual Dirichlet character
  `JacobiCoeff.jacobiChar` from Jacobi coefficients, proves quadratic character
  properties and nontriviality, and supplies the Mathlib differentiability and
  `Re s > 1` series results. The file name deliberately differs from the native
  `JacobiCharacter` module so they cannot shadow one another. Near-one reality,
  primitivity, a sign, and quantitative L-one estimates remain open here.
* `ZeroFreeIntervalAudit.lean`: proves the conditional coverage and
  exceptional-zero bookkeeping, and separates the point sign, interval signs,
  and nonvanishing hypotheses. It is not a Pintz estimate or a zero-free theorem.
* `BadCoreSeed.lean`: derives, for a squarefree bad core, an odd coprime seed
  `d = 2a²+b²` and the restriction that its prime divisors are `1,3 (mod 8)`.
  It uses the existing Legendre three-square theorem and native `Bad` definition;
  it does not establish PT2–PT6 or the unrestricted gcd-free support reduction.
* `IntervalSign.lean`: sign transfer by the positive factor `1 + 2^{-s}` and
  adverse controls distinguishing signs, nonvanishing, points and intervals.
* `SevenEighthsPin.lean`: source-compatible *interface* for the donor statement,
  with its exact open-strip reduction using Mathlib's `Re s ≥ 1` results.
  It supplies no donor proof, no sign, and no L-one estimate. The full donor's
  2923-module branch and its two foreign dependencies were not built.
* `ThresholdReduction.lean`: an independent threshold-generic `sSup`/margin
  argument, including `7/8` and `31/32` instances, not an analytic zero-free
  theorem.
* `InterfaceAudit.lean`: consumes the scalar proof at the **exact** existing
  native `PintzCutoff.lt_cutoff` argument type, and prints the relevant axiom
  footprints.

Sources came from `.ultramath/smx1yknqk/m7` (CRT),
`.ultramath/smx1yknwj/m2` (bad-core seed), and `.ultramath/smx1yko1h/m2`, `/m3`,
`/m5`, `/m8` (zero-free, scalar/sign, Jacobi, and donor-interface work). Full
member reports are preserved under `verification/reports/`; they are records of
scoped submissions, not claims that the original conjecture is proved.
Only comments clarifying unavailable archive provenance were changed in the
preserved CRT source. The archived density/closure URLs returned HTTP 404; they
are not silently replaced by fabricated recovered sources.

## Reproduce

Lean 4.35.0, Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`.
From the repository root:

```sh
python3 verification/build_native_additions.py
```

This first runs `make check`, then builds the native RootDensity chain and
native additions into `.scratch/a343099-additions/native/`, and the main seed
and root-pair modules into `.scratch/a343099-additions/main/`. The main and
native `A343099.Bad` declarations cannot share an import environment, so their
audits are deliberately separate; see `verification/main/README.md`.
The archived candidate sources are not edited. Logs accompany the `.olean`
files. The separately checked native and main audits ran in 3.84 s and 4.92 s.
