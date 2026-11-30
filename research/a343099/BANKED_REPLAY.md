# Banked replay evidence — 2026-11-30

Command: `python3 verification/build_native_additions.py`, with `make check` in
its separately constructed main environment, and rerouting any native/target
sources as encoded in that script. This is the routine shared build, not an
independent semantic audit of all 2,972 declaration sites in the expanded
inventory.

The driver's sources now include the preserved `ZeroSymmetry`,
`ClassicalWindow`, `ExceptionalZero`, `OddIntervalAudit`,
`OddIntervalDonorBridge`, `OddSignInterface`, and
`OddIntervalPartialSums` modules. These are banked for reuse only. Pipeline
success, axiom count and conditional final theorem do not establish the
native interval sign, L-one bound, Gauss correspondence or registered target.

Raw log: `.scratch/a343099-scope/rebank-replay.log` (not a source dependency or
a committed proof certificate). The exact new module receipts are also
available in `.scratch/a343099-additions/native/*`. See `PROOF_MAP.md` for the
manual semantic reading and for which premises remain inputs.

## Observed receipt

The full replay exited **0**, elapsed **472.63 s**, peak RSS **7,120,368 KiB**.
It printed **649 axiom reports**, all containing only `propext`,
`Classical.choice` and `Quot.sound`. A search of the collected log found no
`sorryAx` or `ofReduceBool` occurrences. Non-fatal style warnings remain in some
preserved files. The source copies of the three previously ignored analytic
modules were included by the updated replay driver; the script's dependency
order is `SubOneContinuation`/`RealAbelSign` before `ZeroSymmetry` and
`ClassicalWindow` before `ExceptionalZero`.

## Additional scoped research replay

`smx2js8ff` submissions m1–m8 were read with their actual source types. Fresh
coordinator replays succeeded for the wall semantic adapter, m2's transposition,
m3's unit frames, m8's seed and transport controls, m6's class-number ledger,
m4's positive diagonal decomposition and m5's corrected scalar arithmetic. The
first m5 submission was rejected for a false Tatuzawa conclusion and accepted
only after correction. m4's sign-factor step and genus input are not claimed
compiled. Separate replay verified both the m7 generic moving-point Pintz proof
and its exact native `lOneLower_of_pintzPoint` consumer; this is a real weaker
sufficient input, not a mere renaming of the interval hypothesis. Files and
precise outcome boundaries are in `REPORTED_RESULTS.md`.

The normal replay has been extended to include all newly banked modules in
their appropriate environments. Its receipt is under
`.scratch/a343099-scope/rebank-results-replay.log` which was rerun to completion before this checkpoint was finalized: exit 0,
elapsed **436.53 s**, peak RSS **7,164,992 KiB**, and **762 axiom reports**
(all only `propext`, `Classical.choice`, `Quot.sound`). Searches of the collected
log found no `sorryAx`, `ofReduceBool` or Lean error. It is not independent verification of the
external donor source, the native/Target correspondence, or the moving-point
sign itself.
