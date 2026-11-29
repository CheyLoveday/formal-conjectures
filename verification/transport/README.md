# Checked quaternion and wall-adapter components

- `Transport.lean`: exact integral PT3 transport without purity of `β`, its
  norm/eigenline identities, parity and the PT4 commuting sandwich.
- `PureNormForm.lean`: divisibility and combinatorial norm arithmetic, including
  the counterexample to an erroneous *pure*-norm-p lift.
- `PT2Support.lean`: box pigeonhole, bounds, and integral eigen-delta interface.
- `PureLiftObstruction.lean`: the Cauchy/parity obstruction for `p > d`.

All four compiled with only `propext`, `Classical.choice`, and `Quot.sound`.
This is not the boundary theorem. PT2.1 (finite-field image/eigenspaces),
normalisation by 2 and 3, the centralizer `k ≠ 0`, PT5/PT6, and the final count
remain open. Paths were checked independently from their original swarm copies;
these are unchanged source copies imported only from Mathlib.

## Conditional PT5 wall-equation adapter

`PT5Arith.lean` is byte-for-byte the previous scratch arithmetic component. It
proves the sharp transport/boundary/no-small-split consequences **from its
explicit `Transport` or `TransportInt` premise**, with the `d=59` adverse
control. Coordinator replay, before preservation: 9.12 s, standard axioms only.
`QuatAPI.lean` already supplies the PT2.3 normalization, so the README's
historical “normalisation by 2 and 3 remains open” line is superseded; it does
not supply the complete norm-p lift or PT4 coefficient.

`PT5WallAdapter.lean` proves the modulo-four `c=2` exclusion, `c=1` doubling,
and `c=4` identity for an explicitly declared `WallEquation`. It derives the
nonzero transport coefficient from the nonzero split root and primality. It
then checks `Split`, `NoSmallSplit` and `reducedForms` against the native
literal definitions by equality, and proves native no-small-split,
`Canonical` boundary, and no-interior consequences.

The compile replay for this adapter took 2.27 s; all ten printed results use
only `propext`, `Classical.choice`, `Quot.sound`. The two preserved native
bridges are elaborated using the separate native build environment; the main
`A343099.Bad` environment must not be imported into this adapter.

This file alone does **not** prove `primitive_norm_equation_of_bad_split`,
`WallEquation`, or independent PT2–PT4; the later native count consumer is in
the next section. The source theorem is
only reported externally and remains uninspected. Its reported `p ∤ k` does
not by itself exclude `k=0`; the adapter instead uses the split root's `p ∤ b`.
No final nonzero centralizer coefficient or Pintz estimate is supplied.

For the combined reproducibility check, run
`python3 verification/build_native_additions.py`; it builds the modules in the
native, not main, environment.

## Native count and two-premise assembly

The native inventory contains two useful suppliers that had not previously been
included in the expanded replay:

- `TransportBoundaryCount.lean`, whose
  `PrimeTransport.upper_count_of_boundary` explicitly constructs factor pairs
  for both canonical boundary cases and proves the required exact form bound;
- `PrimeTransportSeed.lean`, whose `PrimeTransport.support_of_bad` proves bad
  squarefree prime support via the primitive repeated-coordinate seed.

Both were independently compiled (1.53 s and 2.36 s). `PT5NativeUpper.lean`
combines the first with the checked wall adapter, and the second with the native
`SquarefreeObstructions` interface. Its exports `h_upper_of_wall` and
`upperCount_of_wall`, plus the exact `noSmallSplit_from_upper` consumer, compiled
in 2.15 s with only standard axioms.

`PT5ConditionalTarget.lean` additionally imports the proved
`RootConsumerCheck.rootLower`. Its `target_of_wall_and_pintz_lower` reaches
`A343099.Target` from precisely a wall-equation supplier on squarefree bad cores
and `PintzCutoff.LOneLower`. It compiled in 2.17 s with standard axioms only.
These two premises are explicit function arguments, not discharged facts.
The exact external Shallit source and its arbitrary-split-root compatibility
remain unverified. The required $L(1)$ lower estimate is also unresolved.
This is a **conditional native assembly**, not independent PT2--PT4 completion,
not a replay of `OeisA343099.israel_three_odd_squares_conjecture`, and not an
unconditional classification.
