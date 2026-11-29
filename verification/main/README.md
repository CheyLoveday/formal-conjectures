# Main-development additions

`BadCoreSeed.lean` and `RootPairLower.lean` are located with the other preserved
sources in `verification/native/`, but are built into this separate main
environment by `verification/build_native_additions.py`.

Their audit is distinct from `verification/native/InterfaceAudit.lean`: the
archived native candidate and this main development both have a declaration
named `A343099.Bad`, so their modules cannot simply be imported together.
`RootPairLower` explicitly proves the literal archive representation and
reduced-form count bridges; it does not assume that the two declarations are
identical. The seed and exact repeated-count modules do not close the remaining
Gauss or boundary theorem.

## Reviewed bad-case and candidate interfaces

`CandidateGauss.lean` and `GaussOrbitCount.lean` preserve the accepted m5 results.
The first gives exact finite disjoint-family certificates for all twelve listed
candidates above 3, including non-fundamental 27 and 99. The second proves that
the free sign/rotation families partition primitive representations, yielding
`r3prim n = 24 * #orbits` and `GaussFormSelection ↔ OneSidedGauss`. Neither
produces one-sided Gauss for arbitrary `n`, and classification-dependent consumers
are explicitly not alternative proofs of the classification.

`SquarefreeBadCase.lean` (m1's `A343099.SqAudit`) exposes the bad-case root-pair
and boundary-count distinctions, including the exact squarefree/square-multiple
decomposition. It shows the squarefree bad Gauss inequality has no slack in its
appropriate root-pair vocabulary, and that `BadCaseUpper` is equivalent to
`InteriorRepWitness`, not that it is proved. It reduces the conditional target
to bad-case structure plus `BadHasSolution` and an effective lower bound.
The square-multiple case is kept explicit rather than hidden by badness descent.

`MinimalBadInterface.lean` (m7's `A343099Min`) similarly gives conditional
minimal bad-case interfaces. `BadBoundaryUpper` and `BadTwoSquareSolution` are
not discharged inputs. Their positive primitive-existence comparison uses the
actual primitive hypothesis; it does not falsely assume automatic primitivity
for square multiples. The associated analytic comparison remains separate.

All four main-tree additions are kept apart from the native tree and are not
imports into `OeisA343099.israel_three_odd_squares_conjecture`. See
`verification/reports/smx23gemu-review.md`.
