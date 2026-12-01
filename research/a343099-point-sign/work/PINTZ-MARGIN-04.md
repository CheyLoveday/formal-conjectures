# PINTZ-MARGIN-04 result

## Proved and replayed

File: `PintzMargin.lean` (502 lines; SHA-256 `92a5006132267fb5643f325dadc0c6d2e437244ef4d8f49896fdb75a85fc4134`).

Let
`X(M) = 1000 * ((ceil (1000*M*(log M+16)) : ℕ) : ℝ)`, exactly the scale in
`PintzPoint.signPoint M`.

* `head_bound_of_lower` and `G_upper_of_lower` replace `0 ≤ L β` by
  `0 ≤ δ` and `-δ ≤ L β`. Their upper bound contains `(1-β)⁻¹*(E+δ)`
  instead of `(1-β)⁻¹*E`; equivalently, exactly `δ/(1-β)` is added.
* `pintzLowerBound_of_lower` keeps the banked conclusion
  `1/(2*(log M+16)) ≤ L 1`, under the additional numerical gate
  `log (X M) * δ ≤ 0.008502`.
* `pintzLowerBound_of_negative_allowance` packages the result with no extra
  parameter or budget premise: its point assumption is exactly
  `-0.008502/log (X M) ≤ L (signPoint M)`. The sign point, all coefficient
  hypotheses, `M ≥ 1000000`, and the quantitative conclusion are unchanged.

All four `#print axioms` commands report exactly
`[propext, Classical.choice, Quot.sound]`. Focused `lean PintzMargin.lean`
completed with exit status 0 in 57 seconds (only four inherited unused-simp
warnings). No custom axioms, `sorry`, or `native_decide` occur.

## Exact derivation and arithmetic gate

Write `E = 2*M/(Y+1)^β`, `S_Y = ∑ d∈[1,Y], a d*d^(-β)`. The only use of
nonnegativity in `head_bound` is after `L_tail`:
`|L β-S_Y| ≤ E` and `0 ≤ L β` imply `-(E) ≤ S_Y`.
With `L β ≥ -δ`, the same estimate yields `-(E+δ) ≤ S_Y`.
Since `0 ≤ Del β X ≤ 1/(1-β)`, the `hT1` term loses at most
`δ/(1-β)`; the floor-deviation and tail arguments are untouched.
At the banked point `1-β = 1/log X`, this loss is `log X*δ`.

After the original numerical error estimates, the relaxed proof has
`1.4356-log X*δ ≤ exp(1)*log X*L 1`.
Using `exp(1)*log X ≤ 2.854196*T`, `T=log M+16`, gives
`L 1 ≥ (1.4356-log X*δ)/(2.854196*T)` (the numerator is positive at the gate).
Consequently the unchanged `L 1 ≥ 1/(2*T)` follows precisely when
`2*(1.4356-log X*δ) ≥ 2.854196`, i.e. `log X*δ ≤ 0.008502`.
The direct corollary takes `δ=0.008502/log X`.

## Scope / still open

This is a genuine strictly weaker point input inside the generic Pintz proof,
not a proof of nonnegativity or of the new negative allowance for the native
`JacobiAbel.Lreal`. The frozen native sign target remains open; no LOneLower,
OMA, interval-sign, Gauss, or registration closure is claimed. Coordinator
files were read only; all created files are in this member directory.
