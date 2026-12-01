# Analytic components

## Native real differentiability

`RealDifferentiability.lean` proves `hasDerivAt_Lreal_of_pos`,
`differentiableAt_Lreal_of_pos`, and `differentiableOn_Lreal_Ioi`: the actual
native `Lreal` for `d % 8 = 3` is real differentiable at every positive real point,
with derivative `(deriv (complexCharacter d).LFunction (s:ℂ)).re`.
The proof uses the exact positive-real continued-function identity and real
restriction of scalars; it does not establish a magnitude or sign. The focused
replay has only the standard foundational axioms.

`RealMVT.lean` and `RealMVTCorollaries.lean` add a real segment variation bound
and its native derivative versions. Their gate separately requires an endpoint
positive lower bound $A_d$ and a derivative bound $B_d$ fitting
$B_d/\log X(d)\le A_d$. Neither an analytic magnitude nor that arithmetic
comparison has been obtained yet; the moving-point sign remains open.

`PointCounterAudit.lean` shows a negative selected value entails a real zero
strictly right of the selected point, while a zero at that point does not refute
the nonstrict target. `ClassNumberGap.lean` proves the point lies strictly left
of EKN Lemma 3's near-one interval on the actual domain, and also includes the
generic classical-threshold comparison for `$c \le 1/2$`. These are adverse
arithmetic/domain controls, not zero-free results. `TargetAudit08.lean` preserves
exact cast, point-range and local-RegisteredSpec checks; it is not an OMA
admission or proof of the upstream target.

## Pintz negative allowance and explicit adverse controls

`PintzMargin.lean` generalizes the selected-point argument: a lower bound
$-0.008502/\log X(M)\le L(\operatorname{signPoint}M)$ still gives the same
generic endpoint conclusion. The extra upper-bound loss is exactly
$\delta/(1-\beta)$, and the numerical gate is
$2(1.4356-0.008502)=2.854196$. `PintzMarginExport.lean` instantiates this at
the actual native character and defines the universal native condition
`PintzCutoff.NegativeAllowance`. Its theorem
`lOneLower_of_negative_allowance` remains conditional on that unproved input;
`nonneg_implies_negativeAllowance` makes the original nonnegative point
condition a special case. Neither theorem proves the point sign or `LOneLower`.

`SourceEst03.lean` preserves the logarithmic-scale and $\kappa\ge1$ arithmetic
controls for quadratic-log derivative envelopes. It is **not** a bound on the
actual derivative or a positive endpoint result. In the checked EKN and Saad
Eddin sources, the near-one nonvanishing interval is not supplied, the selected
point is strictly to its left, and the Laurent--Stieltjes theorem explicitly
excludes the first derivative. `PositiveCancel.lean` proves an explicit gap
between the native finite approximations and shows that this particular
cutoff-wise absolute-value estimate always loses at least $1/2$ on the tested
margin scale. It does not rule out a different cancellation argument or any
other analytic method.

## Scope-corrected registry and banked interfaces

The authority for target identity, remaining dependencies and bounded attacks is
[PROOF_MAP.md](../../research/a343099/PROOF_MAP.md). This README preserves older
component receipts and is not a claim that `OddIntervalSign`, `LOneLower` or
the registered theorem has been proved.

The already reviewed `ZeroSymmetry.lean`, `ClassicalWindow.lean` and
`ExceptionalZero.lean` are now banked here, in addition to the audited
`OddIntervalAudit`, `OddIntervalDonorBridge`, `OddSignInterface` and
`OddIntervalPartialSums`. They are included in the normal native replay driver.
These are conditional interface/semantic results, not suppliers of
nonnegativity or a shrinking/fixed zero-free region.

`LOneConstantLedger.lean` additionally preserves the independently replayed
$2\pi$ class-number consumer threshold and shaped obstructions. It assumes
`Tatuzawa.ClassNumberFormula` where needed; it does not supply that formula,
its native cut-h/hPrim identification, or LOneLower. See
`research/a343099/REPORTED_RESULTS.md` for precise partial-result boundaries.

## Proved generic Pintz bound and sub-one continuation

`PintzCore.lean` and `PintzExport.lean` preserve the accepted `smx27oj82/m3` self-contained reimplementation of Pintz's hyperbola argument. `A343099.PintzBound.generalPintzLower` now proves the exact native `A343099.PintzCutoff.GeneralPintzLower` from its six stated hypotheses. The supplied odd-series interval sign yields `LOneLower`; that sign itself remains unproved. The earlier 640-line donor replay, kept only in `.scratch/` due to its missing explicit reuse licence, is not used by these production files and is superseded by this separately formalized argument.

`SubOneContinuation.lean` preserves accepted `smx27oj82/m5/build/SubOneContinuation.lean`. It proves the exact bridge `Lreal d s = (DirichletCharacter.LFunction (complexCharacter d) (s:ℂ)).re` for `d ≡ 3 (mod 8)` and every real `s > 0`, including the previously missing sub-one range. The proof uses a complexified Abel integral and the identity theorem on the positive half-plane. This is not a zero-free-region or interval-sign theorem.

The native `InterfaceAudit.lean` now checks the generic bound and those continuation exports together with registered native consumers from `OddIntervalSign` and `StripZeroFreeLFunction (19/20)`. Both yielded declarations have only the permitted foundational axioms. Source hashes, focused timings and the full native/main replay receipt are in [analytic-production-sources.md](../reports/analytic-production-sources.md). The remaining genuinely open analytic premise is the explicit interval sign/zero-free strip; `LOneLower` and the public conjecture remain unproved.

### Historical donor replay

The earlier 640-line quantitative donor was independently replayed on Lean 4.35.0 as mathematical evidence only, with exact standard-axiom native application. It remains outside the build because of its source-licence status; see [pintz-generic-replay.md](../reports/pintz-generic-replay.md). It is no longer needed as a production supplier after the accepted m3 reimplementation above.

## Landau coefficient audit (narrow scope)

`LandauCoeffs.lean` proves local geometric-sum and multiplicative divisor-sum
nonnegativity for `jacobiAF d n = jacobiSym d n`, plus the `(1,∞)` positivity
step and positivity of the correcting Euler factor. It does **not** prove a
sub-one L-function sign, `CandidateNonvanishing`, or a quantitative L-one bound.

**Convention warning.** Its `J(d|n)` is not the native consumer's
`chi d n = J(n|d)`. No equality with the native `Lreal` or its Dirichlet
character is asserted or transferred by this preservation step. Earlier
submissions have already constructed that native character explicitly.

The member report and scripts are in `verification/reports/` as
`landau-coefficients.md`, `numerics2.py`, `probe2.py`, and `grid.py`.
Coordinator reruns reproduced all 485 positive sample values at `31/32` and the
Euler-factor controls. At `s = 1`, `numerics2.py` returned `nan` for its simple
Hurwitz-zeta checks. Those outputs are retained in
`landau-numerics2-check.log`: the numerical experiment gives no support for an
L-one bound and is not a near-one proof. The additional grid scan was not
rerun by the coordinator.

`Controls.lean` is the corrected and accepted adverse-control audit. It proves
reality of `L(σ,χ)` for a nontrivial real character using the identity theorem,
and keeps the native `jacobiSym n d` convention distinct from the reciprocal
`jacobiSym d n`; the withdrawn conductor-`4d` bridge is not used. It proves no
near-one sign or L-one estimate.

`SignObligations.lean` proves continuity of native `Lreal`, its positivity at
$s=2$, and reductions from interval sign/nonvanishing to the point sign.
`LFunctionBridge.lean` identifies the native Abel value with the continued
`LFunction` for $s>1$ by absolute convergence and at $s=1$ by continuity. It
also gives nonvanishing on $[1,2]$. The corresponding bridge for $0<s<1$ still
requires holomorphy/conditional-convergence input; it is not claimed here.
`ScalarBudget.lean` is the earlier coarse `288/625` scalar proof. The sharper
budget in `verification/native/PintzScalarBudget.lean`, approximately
`0.39652624`, remains the stronger scalar result.

The replay includes `roots_card_eq_partialCoeff` and a proved `RootLower`;
those are not premises supplied to `InterfaceAudit`. Structural Gauss/count,
`AbelComparison`, and the near-one sign/L-one estimates remain open.

## Semantic/numerical audit (corrected and verified)

`JacobiSemantics.lean` compiles cleanly and proves the Jacobi-even-modulus,
square-part, and positive Euler-factor controls. `semantics2.py` initially had
an incorrect hardcoded odd-denominator in its factor probe. The member has now
corrected it to use `1 - J_mathlib(d,2) * 2^{-s}` explicitly, including the
even-`d` case. The rerun passes 48 cases with worst error `5.16e-10`; the
previous `d=46` discrepancy is resolved. The file and regression log are
preserved in `verification/reports/`.

`checks2.py` also completed: class-formula comparison for 243 imaginary
quadratic fields has worst difference `1.034e-15`. The 176 real quadratic
ratios have zero mismatches; six no-unit-found cases are explicitly skipped,
not passed. Four Hurwitz comparisons agree within `5.74e-16`. The dense table has
24318 nonzero core values with all signs positive and minimum scaled value
about 5.19050805. Its extrema were recomputed independently, but the entire
dense table was not regenerated. These are bounded numerical checks, not a
near-one sign proof or a uniform quantitative estimate.

The initial probe defect was rejected and corrected. The resubmitted artifact
was rechecked and accepted as a scoped semantic and numerical audit. The analytic
swarm is complete at those scoped directions, not at the global theorem. No native `chi d n = jacobiSym n d`
bridge or quantitative L-one result is inferred from this coefficient family.

## Reviewed real-Abel and Pintz arithmetic components

`RealAbelSign.lean` (accepted m3) proves unconditional positivity at 1 and on
`[1,∞)` for the actual native real-Abel value, proves the odd-support ordered
sum convergence via the exact χ(2) = -1 factor `1 + 2^{-s}`, and reduces
`OddIntervalSign` to interval nonnegativity. It also gives the `H2` assembly
from an explicitly supplied zero-free strip. This is not a proof of that strip.
The later `SubOneContinuation.lean` above supplies the independently missing
continuation. The separately proved `GeneralPintzLower` does not discharge the
interval nonnegativity or `LOneLower`.
Coordinator rerun of the submitted build: 7.674 s; its 21 new exports and the
20 supporting bridge exports all use only the allowed foundational axioms.

`PintzAudit.lean` (accepted m6) audits the exact exposed `GeneralPintzLower`.
It proves `1 ≤ a 1` and the elementary nonnegative-series and regulator-arithmetic
steps. In particular it shows the usual minimal elementary regulator bound is
insufficient at the required scale, and converts L-one/density into a direction
opposite to what was already available. The real-quadratic class-number formula
is an explicit conditional premise in `loneLower_iff_regulator`, not a locally
proved supply. It did not prove the general bound by itself. The generic
`GeneralPintzLower` is now independently proved by the preserved m3 source at
the top of this file. The near-one interval sign and `LOneLower` still remain
open. Coordinator compilation: 3.538 s with all eight reports standard-axiom clean.
