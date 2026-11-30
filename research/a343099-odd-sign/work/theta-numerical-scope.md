# Bounded computational evaluation: theta identity and kernel obstruction

Coordinator checks on `smx2ew3i8/m4` accepted artefacts.

At `N = 24`, `kernel_certificate.py` exactly reproduces the negative enclosure
for the target-family Jacobian character at `d = 123`:

```text
f_1(1) ∈ [-3.14689605, -3.14653793] < 0
```

It certifies the alternating Taylor bounds with `Fraction` arithmetic, enclosing
π by 333/106 and 355/113, exp(-x) via partial-sum alternating bounds and
squaring, and the geometric tail. This is a valid pen-and-paper certificate after
reviewing the code deriving the ratio bound and error budget; it is not a Lean
proof. Other reported negative cases at `d = 19, 43, 67, 107, 163, 267` also
appeared. The canonical self-dual theta kernel cannot therefore be asserted
nonnegative.

The submitted theta evaluator was independently run with mpmath at dps = 35 for
`d = 3, 11, 123`, at `s = .95, .99, 1.5`. Agreement with the separate Hurwitz
zeta expression was exact up to displayed-digit rounding: residual errors were
zero in some cases and of size between `7.5e-37` and `1.5e-35` elsewhere. That
corroborates the analytic theta/L-function transformation, while not supplying a
formal proof of that identity. A mathematical review of its standard parity
argument also shows the +1 self-dual root-number possibility requires computing
both τ² = χ(-1)q and the compatibly signed functional equation, rather than a
mere numerical coincidence.

All 460 `largebad_scan.json` representation records were directly checked:
260 in window `10^8` and 200 in window `10^6`; every witness consists of
strictly increasing odd a < b < c satisfying a² + b² + c² = stored d. There
were zero invalid witnesses. Those stored triple assertions are computational
proofs of representation for those particular d, not a proof of classification.
The scattered positivity grids (729 small discriminants and 260 large-d d such
that d=3 mod 8 with prime support) remain sampled numerical evidence. Grid
points are not exhaustive interval certificates and cannot prove no-real-zero,
uniform interval nonnegativity, `OddIntervalSign`, or `LargeBad = ∅`.

Crucially, lack of kernel positivity refutes only the naive canonical
positive-kernel strategy, not all theta-series/functional-equation or moving
point Pintz approaches. The general theta integral reformulation still needs
integral/cancellation bounds and a Lean formalization. Exact sign input remains
OPEN; there is no completed computational proof of the public classification.
