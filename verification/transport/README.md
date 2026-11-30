# Checked quaternion and wall-adapter components

## Banked semantic wall source qualification (main-literal environment)

`WallSemanticAdapter.lean`, `WallDonorShapeCheck.lean` and
`OMAStatements/S_oeis_a004432.lean` preserve a replayed partial source
qualification. The pinned external theorem has exactly the required independent
integer wall witnesses; local Legendre and congruence arguments supply the other
native-arithmetic premises. The donor proof is not replayed, and this is not a
full PT5/native-OMA consumption proof. The main-tree `Bad` here must not be
accidentally identified with the native candidate's qualified namespace.

See `research/a343099/REPORTED_RESULTS.md` for its precise acceptance boundary.
The independent quaternion route below does not use the donor theorem.

## Current conditional quaternion/Pintz assembly

The previously open normalized lift is proved in `PT2Normalize.lean`, preserving the accepted `smx25u2fd/m4/PT2Lift.lean`. Its `A343099.PT2Lift.exists_norm_p_eigen`, the `IsDiv` form, and `transport_seed_of_pt22` replay with only standard axioms. β and the residual are general integral quaternions; only the seed is pure. The sharp floor-box bound is essential for excluding the `3p` branch at `p=3`.

`PT5QuaternionTarget.lean` now compiles independently of an external wall equation. Its final error was only the quotient scalar-action cast in `hcong`: after `map_add`/`map_zsmul` on the normalized eigenline, `Int.cast_smul_eq_zsmul` identifies the quotient scalar action. Its five final declarations, including `transport_at_root`, `upperCount_of_squarefree_bad`, `squarefreeObstructions_of_squarefree_bad`, and `target_of_pintz_lower`, all print only `propext`, `Classical.choice`, and `Quot.sound`.

The exact export remains

```lean
theorem A343099.QuaternionTarget.target_of_pintz_lower
    (lower : A343099.PintzCutoff.LOneLower) : A343099.Target
```

The corresponding native consumer `registeredTarget_of_pintz_lower : A343099.RegisteredSpec.MainType` was checked in `verification/native/InterfaceAudit.lean` and has only standard axioms. These are conditional native routes, not a replay of the public `OeisA343099.israel_three_odd_squares_conjecture`. `LOneLower`, the analytic bound on every `LargeBad d`, remains unresolved. Both files are included in `verification/build_native_additions.py`; the expanded fresh replay `jmx27vezp` passed, exit 0 in 368.33 s. The existing `PT5ConditionalTarget.lean` remains the alternative wall/Pintz route and is not a premise of the independent quaternion target.

The earlier review sections below describe their state before normalized PT2 was completed. `smx25u2fd` has ended with four accepted scoped submissions and no pending reports; the focused run noted at the end is no longer live. The failed PT2Complete draft is excluded.

## Earlier checked transport and wall-adapter components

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
and `c=4` identity, then checks `Split`, `NoSmallSplit` and `reducedForms`
against the native literals and derives native boundary consequences.
Its `WallEquation` now **abbreviates the already established
`A343099.WallEq.WallZ` interface**. That interface has independent `b,k`
witnesses with `k≠0` and `p∤k`, never the invalid identification `b=r`.
The old duplicate root-tied interface is retained only in
`WallPremiseAudit.lean` as a counterexample: `d=11,p=3,r=7` forces a left
side at least 49 against a right side at most 36. The same audit checks the
valid independent witness `b=5,k=1,c=4`.

The `p ∤ b` nonzero lemma from the first special-case adapter remains true,
but it is not used to support the repaired alias. The earlier claim that
`p ∤ k` does not imply `k≠0` was false: every integer divides zero.

The repaired adapter, both native wall consumers, the premise audit, and the
hybrid target compile with standard axioms. This does **not** prove
`primitive_norm_equation_of_bad_split` or `WallEquation`; the external supplier
is still only reported and uninspected. It also does not prove the quaternion
chain, nonzero centralizer coefficient, or any Pintz estimate.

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

## Reviewed PT2/PT4 and wall packages

`PT21.lean` and `PT22.lean` are coordinator-replayed copies of the accepted
`smx23gemu/m8` finite-field eigenspace and box-lift proofs. Purity is required
only for the seed `alpha`, not for the output `B`. They establish the eigenspace
cardinality and an integral nonzero box difference with the exact left-residual
relation and strong floor-square norm bound. These files do not by themselves
supply normalized PT2 or PT3.

`PT4NonzeroCentralizer.lean`, from accepted `smx23gemu/m4`, closes PT4.1's
nonzero coefficient under its explicit seed/eigenline hypotheses. It includes
the non-vacuity instance at `187,7`, with a general non-pure beta. PT2's
normalized norm-p representative and its full PT3 assembly are still not
claimed here.

`WallCore.lean`, `WallPT5.lean`, `WallFactorPair.lean`, and `WallSharp.lean`
preserve the independently reviewed `smx23gemu/m2` wall package. In addition to
the initial adapter, it exposes the sharp `SquareAt` form and reaches the native
factor-pair upper-count consumer. Its `wallRel_iff_transportRel` equivalence
omits the source side condition `q ∤ k`; that condition is unused for the
implication but not proved equivalent to PT4. The finite `equiv.py` experiment
through 5000 is not a proof of global equivalence or hardness: it checks all
squarefree candidates in its range, including interior-free good `d=35`, not
just bad cores. No external wall theorem is inferred. See
`verification/reports/smx23gemu-review.md`.

The unsuccessful integration scratch `.scratch/transport-closure/PT2Complete-draft.lean`
is deliberately excluded from this directory and from the replay. The focused
run `smx25u2fd` subsequently supplied the independently accepted replacement
`PT2Normalize.lean`; it is the current normalization result described at the
top of this README, not the abandoned draft.
