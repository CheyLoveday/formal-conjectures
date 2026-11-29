# Conditional native consumer bridge

`ConcreteDensityBridge.lean` pins the native `partialCoeff` type and proves the
namespace mappings by `rfl`. From the *hypothesis* `RootCountStatement`, it
produces the real native `RootLower`, displayed divisor bound, density consumer,
and H2 consumer. It contains two finite kernel-checked instances.

It is not a proof of `RootCountStatement`; that root/Jacobi equality remains
open. The file was compiled successfully in the complete native candidate
closure (`PintzJoin`, `RemainingAudit`, `A343099.H2Reconstruction` and their
imports), and must not be added to the separate main-development environment.
Its report is `verification/reports/root-consumer-bridge.md`.
