# A343099 statement and proof-status audit

## Source correspondence

The supplied handover identifies the target namespace `OMA.S_oeis_a343099` and
the exact `Finset ℕ` exception statement. `A343099/Oma.lean` reproduces those
definitions and quantifiers. It does not import or use the registered
placeholder body. The present repository is an independent Lean development,
not the pinned OMA checkout; OMA admission has not been run.

## Proved locally

The following have compiled in Lean 4.35.0 with the installed Mathlib:

* `bad_of_mem_exceptions`: every listed exception is unrepresentable;
* squarefree descent and all square-multiplier elimination cases;
* `squarefreeCoreCutoff_of_classNumberComparison`: the full explicit 10^8
  cutoff from prime support and the arithmetic class-number comparison;
* `every_chunk_covered`: all 142 independent modular coverage components;
* `low_covered`: the separate low-range classification;
* `finite_core_sieve_chunked`: full finite core coverage from only the named
  split-prime obstruction.

`make check` passes. `#print axioms` reports only `propext`,
`Classical.choice`, and `Quot.sound`, including for the exact theorem
`main_of_classNumberComparison_of_chunkedFinite`.

## Exact remaining inputs

The exact OMA-shaped theorem still takes:

1. `PrimeSupportObstruction`;
2. `SmallSplitPrimeObstruction`;
3. `BadSquarefreeClassNumberComparison`.

The first two require the class-number/form-counting structural argument. The
third is the sign-correct consequence of the bad-class-number equality and the
effective class-number lower bound. No proof of these inputs is claimed.

The source handoff's one-sided Gauss bound does not eliminate those inputs:
its upper bound needs the explicit reduced-form lower bound to obtain the
required equality. Prime support also needs existence of a primitive form,
not merely the equality.

`make check` proves a conditional exact theorem, not the unconditional
registered `main` or an accepted OMA.solution.

The continuation has completed the boundary-factor positivity and injectivity
proof, added the exact `main_of_structural_interface` reduction, and checked
the bad-integer parity/coincidence premises. Positivity from the single
boundary form now makes prime support independent of both root-pair counting
and the full boundary-form lower bound. These do not discharge the remaining
counting, Gauss, or analytic inputs. See [STRUCTURAL_STATUS.md](STRUCTURAL_STATUS.md).

## Finite certificate, now complete

142 independently compiled residue chunks and the low-range component prove
complete coverage. Assembly takes about two seconds once their proof modules
exist. This replaces, rather than supplements, the failed global evaluations.
A detailed receipt is in `CHUNK_STATUS.md`; per-component logs and totals are in
`results/chunks/summary.json`.

Historical failures are retained only as diagnostics: a flat scan over 12.5
million candidates and earlier monolithic/list-heavy compressed attempts hit
memory limits. The current chunked proof does not depend on those unfinished
attempt modules or on the Python enumeration.

## Analytic boundary

`A343099/CutoffPrimes.lean` and `A343099/CutoffReal.lean` compile the permitted
prime-product bound and every real inequality needed for the 10^8 cutoff.
Formalizing `BadSquarefreeClassNumberComparison` itself remains the analytic
bridge: the Gauss/form-class-number identification, effective lower bound, and
admitted zero-free input still have to be provided and checked.

The external zero-free declaration was source-checked earlier, but its import
closure was not rebuilt here, and OMA's import admission is unresolved. The
cited effective class-number bound was read directly from arXiv:1803.02056v1.
Neither external certification nor numerical computation substitutes for
missing Lean declarations.
