# Chunked finite certificate: completed

## Completed proof

All 142 residue chunks and the literal low-range component are independently
proved. `A343099/ChunkAll.lean` proves

```lean
theorem every_chunk_covered : ∀ i < chunkCount, ChunkCovered i

theorem finite_core_sieve_chunked (hsplit : SmallSplitPrimeObstruction) :
    FiniteCoreSieve
```

The exact registered OMA theorem is now available as
`OMA.S_oeis_a343099.main_of_classNumberComparison_of_chunkedFinite`.
Only these three mathematical inputs remain:

1. `PrimeSupportObstruction`;
2. `SmallSplitPrimeObstruction`;
3. `BadSquarefreeClassNumberComparison`.

No finite-coverage or cutoff proposition is left as an extra assumption.
The full unconditional characterization is still not claimed.

## Verified configuration

* Wheel modulus: 2,042,040.
* Registry: 9,072 residues.
* Chunk size: 64 residues.
* Chunk count: 142 (141 chunks of 64, one chunk of 48).
* Maximum direct candidates per chunk: `64 * 49 = 3136`.
* `LowCovered`, covering the literal activation range, is proved in
  `A343099/ChunkLow.lean`.

Each chunk independently establishes

```lean
ChunkCovered i :=
  ∀ n, n < 100000000 → sieveActivation ≤ n → n % 8 = 3 →
    n % smallWheelModulus ∈ wheelChunk i → ChunkNecessary n →
    n ∈ sieve39n
```

Assembly uses chunk-index coverage and direct case dispatch. It does not
normalize or compare the complete wheel in one computation.

## Measured evidence

| Component | Result |
|---|---|
| Initial 128-residue chunk zero | passed, 32.10 s, 10.78 GB peak RSS |
| 64-residue chunk framework | passed, 22.74 s, 8.68 GB peak RSS |
| 64-residue chunks 0–141 | all passed; sequential chunk time 3,654.54 s |
| Low-range literal component | passed, 7.21 s, 7.59 GB peak RSS |
| All-chunk assembly | passed, 2.16 s, 6.96 GB peak RSS |
| Exact target with completed finite certificate | passed in ordinary `make check` |

The maximum per-chunk RSS across the sequential run was about 10.33 GiB; peak
RSS includes mapped dependencies. No chunks should be built concurrently.

All axiom checks report only `propext`, `Classical.choice`, and `Quot.sound`.
There is no `sorry`, custom axiom, `native_decide`, or dependency on the
uncompiled global evaluation in `CrtSmallWheelCertificate.lean`.

Per-chunk logs and a machine-readable aggregate are in `results/chunks/`, with
totals in `results/chunks/summary.json`.

## Reproduction and cache discipline

`verification/build_chunks.py` generates and compiles each chunk independently.
Use a limited range for diagnostics, for example:

```sh
python3 verification/build_chunks.py --start 1 --end 1
```

A full fresh replay must be sequential and takes about an hour. Ordinary
`make check` uses the completed per-chunk proof modules. Mandatory explicit
re-evaluation belongs to `make check-finite` or the Python build script, not to
incidental dependency rebuilds.
