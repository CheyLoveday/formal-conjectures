# PT5 wall-equation adapter: checked result and exact boundary

## Result

`verification/transport/PT5Arith.lean` preserves the earlier scratch arithmetic
module byte-for-byte. Its standalone coordinator replay succeeded in 9.12 s;
all 18 printed theorem axioms are within `propext`, `Classical.choice`,
`Quot.sound`. It proves the reduced-form boundary and no-small-split
consequences from `Transport` / `TransportInt`, and proves `TransportInt 59`
false. It does not construct that transport for bad discriminants.

`verification/transport/PT5WallAdapter.lean` is a new elementary adapter. From

```
WallEquation d :=
  ∀ p r, p.Prime → p % 2 = 1 → ¬p ∣ r → p ∣ r^2+d →
    ∃ k c : ℤ, (c=1 ∨ c=2 ∨ c=4) ∧
      (d:ℤ) * k^2 + (r:ℤ)^2 = c * (p:ℤ)^2
```

it proves the following, conditional on `WallEquation d` and the stated
squarefree/residue premises:

- the individual `c=1`, `c=2`, `c=4` conversion to
  `t² + ℓ²d = 4p²`, with `ℓ ≠ 0` (`transport_at_root_of_wall`);
- the complete `TransportInt` relation (`transportInt_of_wall`);
- native no-small-split and no-interior statements
  (`native_noSmallSplit_of_wall`, `native_no_interior_reducedForms_of_wall`);
- the native `Canonical` boundary alternative
  (`native_canonical_boundary_of_wall`).

The direct compile succeeded in 2.27 s with standard axioms for all ten printed
results. `Split`, `NoSmallSplit` and `reducedForms` in the original PT5 scratch
module also compare with their native literal counterparts by equality.
The combined native/main replay now includes both files; its completion is
reported separately from the focused successful replay.

## Necessary source-fidelity clarification

The reported equation is not yet checked: the local search found no source for
`primitive_norm_equation_of_bad_split`, and `research/external-suppliers.md`
records only an earlier authenticated report identifying it.

A subsequent premise audit exposed a real defect in the first version of this
adapter: it required `b=r`, confusing the independent integral witness with a
selected modular root. At `11,3,7` this gives `11k²+49=9c`, with the left side
at least `49` and the right side at most `36`. The interface is now an
**abbreviation of the already existing `WallEq.WallZ`**, whose independent
`b,k` witnesses have the correct source shape. `WallPremiseAudit.lean` proves
both the falsity of that retired root-tied predicate and the replacement
example `WallEq.WallAtZ 11 3`, with `b=5,k=1,c=4`.

There was a second documentation error: `p ∤ k` **does** imply `k ≠ 0`, because
`0` is divisible by every integer. No split-root nonvanishing argument is
needed for that implication. The earlier `p ∤ b` lemma remains true in its
special root-tied setting but is not used to justify the repaired interface.

For `d ≡ 3 (mod 8)` and odd `p`, `c=2` is impossible modulo four; `c=1` is
converted to `c=4` by doubling both integral coordinates; `c=4` only needs
commutativity. These are elementary algebra checks, not a proof of the external
wall-equation theorem.

## Native upper count and exact conditional target

The pending native converse already exists locally as
`A343099.PrimeTransport.upper_count_of_boundary` in
`TransportBoundaryCount.lean`: it explicitly constructs the factor pair for
each canonical boundary form. It was previously absent from the replay driver,
not absent from the source tree. Its focused compile passed in 1.53 s with
standard axioms. Native `PrimeTransport.support_of_bad` likewise passed in
2.36 s, so the bad-core prime-support premise is discharged independently.

New `PT5NativeUpper.lean` supplies that boundary theorem from the wall adapter.
It proves the exact native upper count and `Cutoff.UpperCount`, with the native
no-small-split consumer; it also proves `SquarefreeObstructions`. Its updated
focused compile took 2.15 s and all six exported results use standard axioms.

New `PT5ConditionalTarget.lean` uses the actual proved RootLower and these
structural results. Its theorem

```
target_of_wall_and_pintz_lower
  (hWall : ∀ d, Squarefree d → Bad d → WallEquation d)
  (lower : PintzCutoff.LOneLower) : A343099.Target
```

compiled in 2.17 s with standard axioms. These two premises are the **remaining
explicit inputs to this hybrid route**. It is not necessary to add Gauss,
an interval sign or an extra independent no-small-split premise to this
particular assembly.

## Exact residual gap

The `hWall` argument is only an interface. The literal external
`primitive_norm_equation_of_bad_split` remains uninspected; whether it can be
converted for every nonzero split root, as `WallEquation` requires, has not
been checked. The quantitative $L(1)$ lower bound `LOneLower` remains open;
`GeneralPintzLower` plus `OddIntervalSign` is one independently proposed way to
obtain it, but not a completed input. No independent PT2.1/PT4 or quaternion
transport follows.

This is a conditional native assembly. It has not replayed the named original
public declaration, supplied either of its two explicit premises, or proved
unconditional A343099. The first full integrated PT5 replay exited 0 in 177 s;
the subsequent two-premise additions were then included in job `jmx23w5j2`,
which exited 0 in 221 s. The final replay log is `.scratch/wall-target-replay.log`;
it includes both suppliers, all PT5 files, RootLower, and the separate interface
audits, with standard axioms for the new target.
See `research/CONTEXT_CHECKPOINT.md` and `verification/transport/README.md`.
