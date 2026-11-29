# Compressed sieve certificate: historical measurements

> **Update: the chunked certificate has now completed.** All 142 chunks and the
> low-range component compile, and `finite_core_sieve_chunked` proves full
> finite coverage from only the split-prime obstruction. See `CHUNK_STATUS.md`.
> The measurements below are retained as a failure/restructuring record, not
> as the current proof status.

# Historical measurements and the path to the completed certificate


## Statement being checked

The current H3 candidate is `KernelSmallWheelSieveEquation`:

```lean
(smallWheelSieveSurvivors 100000000).toFinset = sieve39n.toFinset
```

The high wheel stops at 17 (9,072 residues), all remaining primes through 97 are
applied by exact modular filters, and the low activation range is checked with
strict inequalities. Its `Finset` form avoids ordering and duplicate-removal
work that is irrelevant to H3.

The source in `A343099/CrtSieveSmallWheel.lean` proves coverage: every integer
that passes the mathematical necessary conditions belongs to the certificate.
The only unfinished part is evaluation of the final finite-set equality.

## Measured attempts

| Attempt | Exit / result | Time | Peak RSS |
|---|---|---:|---:|
| Flat 12,500,000-entry `decide` | 134, stack overflow | 96.98 s | 10.6 GB |
| 19-wheel plus list sorting | 137, signal 9 | 235.53 s | 11.64 GB |
| Early list formulation `+kernel`, range 10,000 | 137, signal 9 | 48.51 s | 12.71 GB |
| 17-wheel `toFinset`, range 10,000 | **proof accepted** | 46.39 s | 6.54 GB |
| 17-wheel `toFinset`, first full run | 137, signal 9 | 522.04 s | 12.35 GB |
| 17-wheel `toFinset`, isolated retry after swarm workers stopped | 137, signal 9 | 139.15 s | 11.19 GB |
| 17-wheel `toFinset`, final attempt with no other Lean processes | 137, signal 9 | 233.92 s | 12.60 GB |

Peak RSS includes roughly 6.5–6.9 GB of mapped dependencies, so these are not
isolated algorithmic heap measurements. The failures are not reported as Lean
proofs or as proof of resource impossibility.

The first full-bound benchmark was `jmx162eh0`, followed by `jmx16e6m4` and a
final foreground run with no other Lean processes. All used
`lean -o A343099/CrtSmallWheelCertificate.olean
A343099/CrtSmallWheelCertificate.lean`. The theorem's proof script uses ordinary
`decide`; separate small experiments used `decide +kernel`. No `native_decide`
is used.

## Analytic cutoff: independently completed

`A343099/CutoffPrimes.lean` and `A343099/CutoffReal.lean` compile and prove
`A343099.squarefreeCoreCutoff_of_classNumberComparison`.

Prime support plus `BadSquarefreeClassNumberComparison` therefore proves the
exclusive `10^8` cutoff without an additional cutoff hypothesis. The comparison
still packages the bad-class-number equality and effective analytic lower bound;
Gauss–Tatuzawa/zero-free integration is not claimed.

`A343099/Assembly.lean` connects this to the exact registered OMA statement.
`make check` passed after these additions and `#print axioms` showed only the
standard foundational axioms.

## What was not claimed by the monolithic certificate

At that stage, the characterization remained conditional on the structural
obstructions, the arithmetic class-number comparison, and finite coverage. The
full small-wheel certificate had not completed. Three full evaluations were killed; the last
foreground run had no other Lean processes and reached 12.60 GB peak RSS. No
further automatic retries are scheduled. Earlier experiments,
Python sieves, and manuscript arguments are not substitutes for it.

## Chunked continuation

The monolithic attempts above were not followed by another full retry. Instead,
`A343099/ChunkSieve.lean` now proves generic chunk indexing and assembly, and
`A343099/ChunkZero.lean` proves the first independent chunk coverage theorem.
Using 64-residue chunks, the measured peak was 8.90 GB and elapsed time 17.45 s.
See `CHUNK_STATUS.md`; the remaining 141 chunks and the low-range certificate
are not yet complete.
