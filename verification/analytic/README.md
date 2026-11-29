# Landau coefficient audit (narrow scope)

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
