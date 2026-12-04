# Quaternion supplier discovery (source-backed regression)

## Raw task

At Mathlib revision `56a005855ea17e0b0958f73ec801ae140b0a1679`, determine how to formalize an integral quaternion norm construction and subsequent finite-field conjugation without duplicating algebraic infrastructure. A later arithmetic step must construct an element of norm p with a specified left action modulo p. Do not assume that existence follows from the quaternion API.

## Source read and expected decomposition

The [pinned quaternion module](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Algebra/Quaternion.lean) was inspected via GitHub on 2026-11-29. The lines below are in that revision, not a claim about all versions.

| Need | Existing declaration or mechanism | Source lines | Decision / residual |
| --- | --- | --- | --- |
| Hamilton quaternions over integers | `Quaternion`, abbreviation of `QuaternionAlgebra` | 65, 684 | Reuse the representation; verify exact instances and imports in the receiving project |
| Four coordinates and basis | `QuaternionAlgebra.equivTuple`, `QuaternionAlgebra.basisOneIJK` | 96, 517 | Reuse coordinate equivalence and basis; use module/linear interfaces as required |
| Multiplicative four-square norm | `Quaternion.normSq`, `Quaternion.normSq_def'`, generic `map_mul` | 1008–1020 | Reuse bundled multiplicativity; do not reprove coordinate multiplication law |
| Conjugation identity | `Quaternion.self_mul_star`, `Quaternion.star_mul_self`, `Quaternion.normSq_star` | 1026, 1039–1041 | Reuse both orientations explicitly |
| Scalar normalization | `Quaternion.normSq_smul` | 1049 | Reuse scalar law; construct the integral quotient separately |
| Norm-p element with prescribed eigencondition | Not established by these declarations | — | Keep existence, integrality, finite-field reduction and preservation of the specified left action as exact residuals |

All rows are source-verified leads, not receiving-project compile receipts. Eligibility depends on its import policy. No complete source search for the norm-p existence theorem was performed for this fixture; do not label it absent from Mathlib. A proof that only establishes a norm-p element without the eigencondition does not satisfy the target.

## Adverse controls

- A `CharZero` theorem over an integral or real coefficient ring cannot be instantiated at `ZMod p` merely because the same quaternion notation is used. Inspect the section around `star_eq_self` (lines 978–985); it has extra assumptions.
- Do not use integer division as a quaternion field inverse. Establish coordinate divisibility and the exact scalar-multiple equality before using `normSq_smul` and integer cancellation.
- A quaternion Brauer class is not automatically a concrete integral Hamilton quaternion element, nor does a theorem about local norm existence automatically supply the required global integral witness.
- A valid declaration at another Mathlib commit or behind a forbidden checker import is not an admitted supplier at this pin.

## Intended handoff

Retain the existing quaternion structure, norm and basis. Investigate the arithmetic norm-p existence and modular-action transport independently; express their interfaces in Lamport-Plus form and prove the narrow adapters under permitted imports. See the [runbook](../references/search-and-probe.md) for a minimal uncompiled probe. The fixture assesses avoiding duplicated infrastructure without disguising the novel arithmetic problem as solved.
