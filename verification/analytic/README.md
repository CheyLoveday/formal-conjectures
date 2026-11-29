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

The analytic reality/control submission `smx1yko1h/m1` was **not** accepted:
its general reality lemmas are useful, but its report conflates the two Jacobi
argument orders and incorrectly identifies a primitive `χ_{4d}` normalization
for `d ≡ 3 (mod 4)`. Correction is pending in that direction.
