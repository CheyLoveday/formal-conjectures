# Representation counting: completed permutation/sign proof

Origin: `.ultramath/smx1s9efi/m6/{SignStep,Patterns,Application}.lean`,
integrated as `A343099/RepresentationSigns.lean`,
`RepresentationPatterns.lean`, and `CountingReduction.lean`.

## Unconditional results

- `A343099.Count.r3prim_le_eight_mul_Pos` bounds primitive signed integer
  triples by eight times the positive ordered primitive triples. Coordinates
  are nonzero odd in the required residue class, and each positive triple has
  at most eight signed lifts.
- `A343099.Count.pos_card_le` proves
  `Pos ≤ 6*Dset + 3*Rset`. The six strict orderings map by explicit coordinate
  permutations into `Dset`; the three equality patterns map into `Rset`.
  Sum-of-squares, content, and ordering are preserved and the class maps are
  injective on the stated finsets.
- Hence `r3prim_le_count`: `r3prim n ≤ 48*Dset(n) + 24*Rset(n)`, unconditionally.
  `Rset` is definitionally the project's `repeatedCoordSolutionsM`.

These are real proofs with finite maps, not numerical checks or a repackaged
hypothesis.

## Consequence still conditional on Gauss

Given `A343099.OneSidedGauss`, `Count.hPrim_le_two_mul` obtains
`hPrim n ≤ 2*Dset(n) + nCountM(n)` by cancelling 24. The subsequent
`interior_card_eq_zero_of_bad` and `hPrim_le_pow_of_bad` use the exact
boundary/interior decomposition, root-pair bound, and badness. Thus the
previously unproved RepFormCountBound is discharged **after supplying**
`OneSidedGauss`; that deep input is not independently proved.

## Verification

Originating modules compiled in dependency order in 11.54 s. Integrated
`make check` passed in 13.59 s and a final clean axiom audit passed in 2.22 s.
All audited declarations use only `propext`, `Classical.choice`, and
`Quot.sound`. Log: `.scratch/counting-reduction-check.log`.

The focused eight-member run is now complete. Its accepted submissions are
supporting arithmetic/refinement results; the universal InteriorRepWitness
and the class-number inequality remain unproved.
