# A343099: sums of three distinct odd squares

The prime-mass development proves the registered characterization for every
natural number congruent to 3 modulo 8. A number in that class is a sum of
three distinct positive odd squares exactly when it lies outside the thirteen
exceptions in the registration. Its unconditional Lean theorem is
`A343099.solution`, in the source-bound prime-mass verification project.
[Registered statement](https://github.com/lefttosolve2/open-math-agents/blob/67bdb5b869f286a4459acd597ccc87ab04a6f6de/statements/oeis-a343099.lean)

## Start here

- **Read the proof:** [GitHub article](paper/A343099.md) or [PDF](paper/A343099.pdf).
- **Follow the argument:** [reader guide](paper/README.md) and [Lamport-Plus companion](paper/LAMPORT_PLUS.md).
- **Audit the theorem:** [theorem-to-Lean crosswalk](paper/CROSSWALK.md) and [source-matched odProof assurance](paper/ASSURANCE.md).
- **Inspect the finite evidence:** [independent computational archive](A343099_finite_complement_audit_2026-12-01.zip).
- **Review the release candidate:** [notes](paper/RELEASE-v1.0.0.md), [licence](LICENSE.md), and [citation](CITATION.cff).
- **Explore the research history:** [earlier proof map](research/a343099/PROOF_MAP.md) and [erdos-code intake](erdos-code/README.md).

## Status

The prime-mass proof uses the native quaternion transport and finite coverage
with explicitly attributed determinant and prime-mass lemmas. The full
Modal replay passed six checkers, complete export coverage, independent
statement comparison, and strict all-exported axiom auditing on Lean 4.35.0.
[Verification record](verification/prime-mass/README.md#full-verification)

## Earlier MathCode reduction

The two strongest exact statement reductions are

* `OMA.S_oeis_a343099.main_of_gauss_and_comparison`, whose only inputs are
  `OneSidedGauss` and `BadSquarefreeClassNumberComparison`;
* `OMA.S_oeis_a343099.main_of_gauss_and_reducedFormLowerBound`, replacing the
  arithmetic comparison by the `Bad`-free `ReducedFormLowerBound`.

The earlier `main_of_classNumberComparison_of_chunkedFinite` remains an
intermediate reduction from the two original structural obstructions and the
arithmetic comparison. All other structural counting inputs are now proved;
the remaining gaps are the classical Gauss correspondence and the analytic
class-number estimate.

The squarefree cutoff is proved from prime support and the comparison. All 142
residue-chunk coverage certificates plus the low-range component are compiled.
Thus the finite computation is no longer a hypothesis.

`make check` passes and prints only the standard axioms `propext`,
`Classical.choice`, and `Quot.sound`. No `sorry`, custom axioms,
`native_decide`, or original-placeholder dependency is used.

This route retains the structural Gauss/form-counting inputs and the effective
analytic comparison as premises. OMA admission was outside the verification scope.

## Files

* `A343099/Defs.lean`: statements and elementary predicates.
* `A343099/Basic.lean`: modular arithmetic, scaling, descent, and witnesses.
* `A343099/Finite.lean`: a kernel proof of the reverse implication.
* `A343099/Closure.lean`: root scaling, multiplier elimination, final assembly.
* `A343099/CutoffPrimes.lean`: sorted permitted-prime product bounds.
* `A343099/CutoffReal.lean`: compiled analytic cutoff from the arithmetic comparison.
* `A343099/ChunkSieve.lean`: chunk-indexing and generic coverage assembly.
* `A343099/Chunks/`: 141 independent residue-chunk proof modules.
* `A343099/ChunkZero.lean`: the first chunk, independently validated.
* `A343099/ChunkLow.lean`: the literal low-range certificate.
* `A343099/ChunkAll.lean`: full 142-chunk assembly and finite core sieve.
* `A343099/Assembly.lean`: the exact OMA theorem with all finite parts closed.
* `A343099/Forms.lean`: both boundary-form families, including injectivity.
* `A343099/Structural.lean` and `A343099/StructuralOma.lean`: concrete counts and the exact statement from the minimal structural interface.
* `A343099/Orbit.lean`: the completed proof of the 24-fold repeated-coordinate representation count.
* `A343099/BoundaryLower.lean`: both reduced boundary families and the complete explicit lower bound.
* `A343099/RootPair.lean`: prime-power/CRT modular-root counting and the completed root-pair upper bound.
* `A343099/ClassicalLowerBound.lean`: the `Bad`-free analytic interface and its checked comparison to the registered input; the effective bound itself remains open.
* `A343099/GaussFamilies.lean`: the completed free sign/rotation orbit proof and the reduction from the still-unproved Gauss selection.
* `A343099/Interior.lean`: the completed strict-interior split-prime construction, strict form-count bound, and final two-input reductions.
* `A343099/Tatuzawa.lean`: the checked conditional Lemma-3 application with explicit pointwise/class-number/nonvanishing inputs.
* `A343099/GaussThreeSquare.lean`: the parity/halving algebra for the orthogonal-lattice approach; the actual normalized-basis and equivalence steps remain open.
* `A343099/Threshold.lean`: improved logarithmic bounds and a generalized small-$\omega$ cutoff.
* `A343099/GaussComplementBasis.lean`: normalized full orthogonal-complement bases and the discriminant-$-n$ halved form.
* `A343099/Reduction.lean` and `A343099/ReductionBridge.lean`: proper reduced-form existence and completeness of the finite reduced-form box.
* `A343099/Content.lean`: content and primitivity invariance of binary forms under unimodular substitutions.
* `A343099/Field3.lean`: the no-isotropic-plane lemma used for halved-form primitivity.
* `A343099/HalvedContent.lean` and `A343099/HalvedReduced.lean`: primitive halved forms and membership in the exact reduced-form finite set for every primitive three-square representation.
* `A343099/Uniqueness.lean`: uniqueness of proper reduced representatives, including the minimum and exact reducedPrimFormTriples theorem.
* `A343099/BasisChange.lean`: proper basis-change classes, sign/mirror bookkeeping, and the explicit non-surjectivity example at $n=51$.
* `A343099/CompletionCriterion.lean`: exact completion for $n=X^2+2Y^2$ and the $n=35$ obstruction.
* `A343099/ExceptionCounts.lean`: reduced-form pair-box bounds and kernel computation of `hPrim` and `nCount` at all 13 listed exceptions. Their equality there is proved, but this is only the finite case, not the general `Bad` identity.
* `A343099/RootLift.lean`: every integer root of $-2$ modulo $n$ produces, for $n\equiv3\pmod8$, a positive coprime solution of $2a^2+b^2=n$, via reduction of the discriminant-$-8$ form $(n,2r,m)$.
* `A343099/RootCardinality.lean`: root tracking through the reduction and exact root-pair/root-set cardinalities of `nCount`. Prime support follows from Legendre's three-square theorem as an isolated hypothesis.
* `A343099/AmbiguousForms.lean`, `FactorPairCount.lean`, and `InteriorCount.lean`: the exact boundary count $2^{\omega(n)-1}$ and the decomposition $h(n)=2^{\omega(n)-1}+i(n)$, where $i(n)$ counts strictly interior reduced forms. The bad-case upper bound is reduced exactly to absence of interior forms.
* [GAUSS_STATUS.md](GAUSS_STATUS.md): precise status, including the disproved reverse-coverage strategy.
* `A343099/ThreeSquares.lean`, `A343099/CoincidenceCount.lean`, and `A343099/RepresentationBounds.lean`: parity, coincidence, and representation-count lemmas.
* `A343099/StructuralComparison.lean`: the effective-form-lower-bound interface and non-strict arithmetic comparison.
* `A343099.lean`: expanded conclusions and axiom checks.

See [STRUCTURAL_STATUS.md](STRUCTURAL_STATUS.md) for what the continuation proves and which interfaces remain open.

See [ANALYTIC_STATUS.md](ANALYTIC_STATUS.md) for the source-checked
conditional Lemma 3 and its checked constant comparison, together with the
remaining zero-free/class-number input.

See `AUDIT.md` for the exact source correspondence, open proof obligations,
external dependency checks, and the unsuccessful monolithic kernel replay.

## Reproduce

The environment supplies Lean 4.35.0 and a prebuilt Mathlib. From the project
root:

```sh
make check
```

The build uses direct `lean` invocations and the existing `LEAN_PATH`; it does
not download or modify dependencies.

## Reproduced finite oracle

Run `python3 verification/verify_sieve.py > results/sieve-verification.json`.
Two complete algorithms returned the same 39 survivors and every direct stage
count matched the handover. This is reproducible arithmetic evidence, not a
replacement for the outstanding Lean kernel certificate.

## Source and dependency audit

[OEIS A343099](https://oeis.org/A343099) defines the sequence as sums of three
distinct odd squares and currently labels the 13-exception characterization a
conjecture. The exact quantifier shape here follows the supplied handover; the
original upstream Lean source file itself was not supplied, so correspondence
to that file beyond the reported statement is unverified.

The external declaration
`OAI.DirichletCharacter.LFunction_ne_zero_of_seven_eighths_lt_re` does exist in
[OpenAI's source](https://github.com/openai/math/blob/main/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean).
It has not been imported or rebuilt in this project. The installed Mathlib
snapshot only exposes the corresponding nonvanishing result for `Re(s) ≥ 1`.
More importantly, the cited zero-free theorem alone does not discharge the
Gauss primitive-representation formula or the effective Tatuzawa class-number
bound. Those bridges remain the substantive blockers to an unconditional Lean
proof.

The direct interior route is now assembled in `A343099/InteriorReduction.lean`:
`BadUpper.target_of_interior_witness` derives the universal bad upper bound
from an explicitly stated construction of three distinct positive odd squares
for every strictly interior reduced form. The counting theorem and final
assembly are proved; that constructive witness remains open. The final integrated
check passed in 4.29 s.
