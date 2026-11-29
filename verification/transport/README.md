# Checked quaternion components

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
