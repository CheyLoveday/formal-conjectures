# Banked replay evidence — 2026-11-30

Command: `python3 verification/build_native_additions.py`, with `make check` in
its separately constructed main environment, and rerouting any native/target
sources as encoded in that script. This is the routine shared build, not an
independent semantic audit of all 2,781 declaration sites.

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
