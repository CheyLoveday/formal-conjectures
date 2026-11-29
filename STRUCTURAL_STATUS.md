# Structural continuation: checked status

This records the continuation after `CHUNK_STATUS.md`. It does not change the
status of the final theorem: **the full A343099 characterization is still
conditional**. The chunk certificates and elementary $10^8$ cutoff remain as
recorded there.

## New locally compiled results

* `A343099/Forms.lean` now compiles. In particular, `factor_discriminant`,
  `factor_primitive`, `factor_reduced`, `factor_positive_definite`, and
  `factor_inj` establish the properties of both explicit boundary-form
  families. The final positivity failures were unreduced `Bqf` structure
  projections; `dsimp` now exposes those projections before arithmetic.
* `A343099/Structural.lean` integrates the independently checked finite
  definitions of reduced primitive forms, primitive representations, and
  repeated-coordinate solutions. It derives the two original structural
  obstructions from the remaining explicit inputs, with the repeated-coordinate
  count discharged below.
* `boundary_one_mem` and `hPrim_pos_of_three_mod_eight` prove that the single
  form `(1, 1, (n+1)/4)` makes `hPrim n` positive for `n % 8 = 3`. The independently
  checked Gauss-route audit also supplied finite-box bounds and the
  sign/cyclic-rotation preservation lemmas.
* `primeSupport_of_interface` now needs only `OneSidedGauss`. It uses the
  proved single-form positivity and the repeated-coordinate orbit theorem,
  rather than either `BoundaryFormLowerBound` or `RootPairCountBound`. The
  proved full boundary count is used in the split-prime contradiction.
* `A343099/GaussFamilies.lean` proves that primitive representations of $n>3$
  have nonconstant absolute-value pattern and that the sign/cyclic-rotation
  family has exactly 24 elements for $n%8=3$. It derives `OneSidedGauss` from
  `GaussFormSelection`, but that selection remains an unproved classical
  correspondence, not an unconditional theorem.
* `A343099/StructuralOma.lean` proves
  `OMA.S_oeis_a343099.main_of_structural_interface`, the exact registered
  conclusion from the named structural and analytic inputs. It is not an
  unconditional replacement for the registered `main`.
* `A343099/ComparisonLE.lean` proves that the non-strict arithmetic comparison
  suffices for the cutoff. `A343099/StructuralComparison.lean` derives that
  comparison from the one-sided form-count upper bound and an explicitly
  defined effective lower bound on `hPrim`; $n=3$ is checked separately.
* `A343099/ClassicalLowerBound.lean` adds an alternative `Bad`-free analytic
  interface `ReducedFormLowerBoundWith C`, quantifying over all squarefree
  $d\equiv3\pmod4$ above $10^8$. It derives the registered comparison using
  one-sided Gauss, both cutoff branches, and the completed finite sieve. A
  bound with any $0<C\leq14$ can be transported to the registered constant.
  `main_of_reducedFormLowerBound` provides the exact OMA-shaped conclusion
  from one-sided Gauss, the strict-interior form, and that analytic bound. The
  bound remains a hypothesis: the ideal-class-number bridge, class-number
  formula, and required effective L-value estimate are not proved. The
  numerical assessment supplied with this interface was not accepted as proof.
  [ANALYTIC_STATUS.md](ANALYTIC_STATUS.md) records the exact conditional
  Lemma 3 in the cited paper and its checked sufficiently strong coefficient.
* `A343099/ThreeSquares.lean` proves that all coordinates of a three-square
  representation of $n\equiv3\pmod8$ are odd. It then proves
  `not_pairwise_distinct_squares_of_bad`: such a representation of a bad $n$
  cannot have pairwise distinct absolute coordinates.
* `A343099/CoincidenceCount.lean` integrates the independently checked
  coincidence-set estimate. `A343099/RepresentationBounds.lean` combines it
  with the preceding premise to prove the unconditional consequence
  `r3prim n ≤ 6 * (A343099S.pairForm n).card` for bad $n$. The sharper primitive orbit count is proved separately in `Orbit.lean`.

* `A343099/Orbit.lean` supplies the exact count. It constructs three disjoint eight-element sign/position pieces for each positive coprime solution, proves distinct solutions index disjoint families, and covers every bad primitive representation. Hence `repeatedCoordinateCount` proves the original `RepeatedCoordinateCount` proposition, with the essential `3 < n` guard. It is no longer a hypothesis in the final reduction.

* `A343099/BoundaryLower.lean` proves both reduced primitive boundary families, their joint injectivity, and the required factor-pair subset cardinality. The namespaced `boundaryFormLowerBound` transfers definitionally to the original interface and discharges that input. Reverse surjectivity/equality for factor pairs is not needed.
* `A343099/RootPair.lean` proves root-pair injectivity, the two-element root-pair decomposition, prime-power root uniqueness, and the CRT upper bound on roots of $x^2=-2$. The namespaced `rootPairCountBound` transfers definitionally to the original interface and discharges that input.

* `A343099/Interior.lean` proves `strictInteriorSplitPrimeForm` by choosing an odd root representative $b$, constructing $(q,b,(b^2+n)/(4q))$, proving it strictly reduced and primitive, and observing that its first two and first/third coefficients differ, unlike every boundary form. This gives a strict finite-cardinality inequality. The exact final reductions now have only one-sided Gauss and one analytic input.

The checked modular proof uses ordinary kernel `decide` only on explicit
`ZMod 8` residue facts, not `native_decide`.

## Inputs that remain mathematical obligations

For `hPrim`, `r3prim`, and `nCount` as defined in `A343099/Structural.lean`:

1. `OneSidedGauss`.

`RepeatedCoordinateCount`, `BoundaryFormLowerBound`, `RootPairCountBound`, and
`StrictInteriorSplitPrimeForm` have all been discharged. The exact reduction
`OMA.S_oeis_a343099.main_of_gauss_and_comparison` therefore needs only
one-sided Gauss and the analytic comparison. Alternatively,
`main_of_gauss_and_reducedFormLowerBound` uses one-sided Gauss and the
`Bad`-free analytic bound.

The earlier exact reduction instead uses the two original obstructions and
`BadSquarefreeClassNumberComparison`; those inputs have not been discharged.
The alternative effective-form-lower-bound and `Bad`-free
`ReducedFormLowerBound` interfaces are also not proved.
It deliberately talks about the concrete reduced-form count, without silently
identifying it with an ideal class number.

The explicit boundary-form lower bound and the modular-root bound are now
proved, including the finite-set cardinality work, and are integrated with
their original definitionally identical counting functions.

The ideal-class-number/Gauss bridge and effective
Tatuzawa/class-number argument remain substantive gaps. New checked
orthogonal-lattice parity and normalized-form arithmetic resolve the $-n$
versus $-4n$ issue, and a normalized full-complement basis is now proved
constructively in `A343099/GaussComplementBasis.lean`. Proper reduced-form
existence and finite-box completeness are also proved. Primitivity/content,
restricted uniqueness, and the global bijection still remain open; see
`GAUSS_STATUS.md`.
No external zero-free declaration, numeric experiment, or accepted interface
is counted as a proof of any of them. OMA admission has not been run.
