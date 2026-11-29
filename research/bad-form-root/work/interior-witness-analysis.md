# Interior witness: accepted analysis components, not a witness proof

Origin: `.ultramath/smx1s9efi/m4/{TargetForm,BoundaryFromRepeated,NoGoConstruction}.lean`.
Integrated as `A343099/InteriorWitnessReduction.lean`,
`A343099/RepeatedBoundary.lean`, and `A343099/NoPolynomialWitness.lean`.

## Exact equivalence

`interiorRepWitness_iff_badClassNumberMaximal` proves
`InteriorRepWitness ↔ ∀ bad n > 3, hPrim n = 2^(ω(n)-1)`.
Forward uses the direct witness-to-upper-bound assembly and the existing
boundary lower bound. Conversely, maximal class number plus badness excludes
interior forms; if `n` is not bad, `Representable n` supplies the desired triple
independently of the given interior form. `three_lt_of_strictInt` obtains the
needed `n>3` from the exact discriminant equation and strict reduction bounds.

## Repeated coordinates

For `v=(x,x,y)`, the explicit normalized pair is `u=(1,-1,0)`,
`w=(y,0,-x)`. The module verifies `u×w=v`, orthogonality, and halved form
`(1,y,(x²+y²)/2)` of discriminant `-n`. Since the proper class represents 1,
reduced-minimum and reduced-uniqueness identify its unique reduced member as
the principal form `(1,1,(n+1)/4)`. This is a true one-way statement, not a
representation-to-class surjection theorem and not the sought witness.

Independent recomputation at `n=51` found repeated solutions `(1,7),(5,1)` and
reduced forms `(1,1,13),(3,3,5)`. The normalized pair for `(5,5,1)` gives
`(1,1,13)`, with disc `-51`, and `gcd(5,gcd(5,1))=1`. This is consistent with
the compiled theorem and emphasizes that the normalized complement map need
not reproduce all proper classes.

## Polynomial obstruction

`no_polynomial_identity_on_infinite_set` extends a hypothetical identity from
infinitely many integer `c` to an identity of polynomials, evaluates where
`4Ac-B²<0`, and contradicts non-negativity. The file then handles any tail and
any finite selection of polynomial triples. This rules out polynomial and
finitely piecewise-polynomial constructions, including `a=3,b=1`; it does not
rule out Euclidean, lattice, class-number, or other non-polynomial proofs.

## Checks and boundary

The three originating files compiled in dependency order in 7.52 s. Integrated
`make check` passed in 10.73 s. Audited declarations use only `propext`,
`Classical.choice`, and `Quot.sound`; no `sorry`, custom axiom, or
`native_decide` was introduced. Log:
`.scratch/interior-witness-analysis-check.log`.

`InteriorRepWitness` itself and the universal bad upper bound remain open.
The cited coverage scans are not accepted as proof of any universal result.

## Repeated coordinates through improper self-equivalence

`smx1s9efi/m7/RepeatedCore.lean`, integrated as
`A343099/RepeatedReflection.lean`, strengthens the repeated-coordinate result.
For any primitive `v` and normalized complement pair, a signed coordinate
reflection fixing repeated absolute coordinates preserves the Gram data and
reverses cross-product orientation. Expressing the transformed basis in the
old lattice basis gives determinant `-1` and an improper self-equivalence of
its halved form. After determinant-one reduction and conjugation, the reduced
form is properly equivalent to its own mirror. Strict interiority forces that
mirror to be reduced, so uniqueness would give middle coefficient zero and
`4 ∣ n`, impossible for `n ≡ 3 (mod 8)`.

Consequences checked: `not_strictInt_of_repeated`,
`ambig_of_repeated`, and `distinct_of_strictInt`. These establish that a
strictly interior class can only be realized with three pairwise distinct
absolute coordinates. `ClassRealization → InteriorRepWitness` remains a
conditional reduction; that stronger realization premise is not proved here
and reported coverage failures mean it cannot be adopted casually.

The original file compiled with only standard foundational axioms. The first
integrated root-build attempt failed on a duplicate `end A343099` introduced
during import editing; the extra line was removed and `make check` was rerun
successfully in 2.24 s with the same axiom lists.

`smx1s9efi/m6/Reduction.lean` also compiled, but was rejected as duplicating
the already accepted global equivalence and introducing only further
conditional counting inputs, not a new witness construction.
