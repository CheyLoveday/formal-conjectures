# Baseline module/source constraints for ATK-MOVING-POINT-DERIVATIVE-01

Work only at explicitly named paths on that card. Do not edit the exact target,
`PintzPoint.signPoint`, local `LargeBad`, the registered predicate or accepted
proof library just to make a placeholder proof compile.

Normal run for the exact wrapper:
`python3 verification/build_native_additions.py`.
Its native path includes `PintzPoint` and the new native final interface. The main
lane keeps its independent `A343099.Bad`/`hPrim` types; these are not identified
by names alone with native candidate structures.

Frozen Lean `4.35.0`, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`.
Baseline branch/commit `codex/a343099-completion@845abc8887c59bc81e59d1f8143d8230c1092f5c`
plus `PointClosure`/moving-point-attack outlined patch.

A prior focused run of `verification/native/InterfaceAudit.lean` took 3 seconds
and printed standard foundational axioms for both new point-closure theorems.
Its log is recorded in `checks/wrapper-lean.log`. The full native/main replay is
separately required for the final integration and may take several minutes on
this 4 CPU/15 GiB VM. No performance optimization is being confused with proof
source closure; no dedicated `lean-elaboration` experiment has been run here.

## Bounded-run return

The card was subsequently executed as `smx44bych` from
`b3726e7de6594ac11662a3d9eea1d0ae673d80c1`. Its eight directions were accepted
only after independent coordinator replay and statement/source review. The
outcome is recorded in `research/a343099-point-sign/notes.md`: native real
differentiability and MVT machinery, exact domain and target audits, a strictly
weaker negative-allowance Pintz consumer, and source/cutoff-specific arithmetic
obstructions. It does **not** supply the moving-point sign, the new allowance,
`LOneLower`, Gauss, or the registered theorem. The next genuinely new analytic
step must provide a native analytic inequality rather than another wrapper.
