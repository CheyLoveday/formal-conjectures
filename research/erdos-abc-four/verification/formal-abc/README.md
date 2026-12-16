# Formal abc verification

The baseline is `9ad40a689d9ea1e6e24164f56f502dbb5fb2d4f9`. This handoff places Open Math development and testing before the full odProof campaign. Both retained offline previews accepted the 15-target package. Eleven adverse intake fixtures caught missing or duplicate targets, omitted protected definitions and changed or missing source bytes. The Open Math return, hosted checks and independent mathematical review are pending. [Baseline](https://github.com/CheyLoveday/formal-conjectures/tree/9ad40a689d9ea1e6e24164f56f502dbb5fb2d4f9/research/erdos-abc-four) · [Open Math brief](../../OPEN_MATH.md) · [Adverse intake results](intake-controls.json)

## Source and mathematical scope

The official ClassicalABC challenge fixes the two abc signatures and the radical on naturals. Both statements quantify over positive real `ε` and triples of positive naturals with `a + b = c` and pairwise coprimality. The constant form has a strict upper inequality. The finite-exception form measures strict exceedances. The copied challenge is a statement source outside both Lean build roots. Read the proof-bearing witnesses and the independent reference restatements against it. [Challenge bytes](../../specification/ClassicalABC.lean.txt) · [Upstream challenge](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/ClassicalABC.lean)

| Role | Actual supplier |
| --- | --- |
| Constant form | `OAI.NumberTheory.ABC.finite_obstruction` supplies the hypothesis to `Rational.reduction`. The resulting weak bound gains a strict inequality by increasing the multiplier. |
| Finite exceptions | `OAI.NumberTheory.ABC.abc` uses the constant bound at half the requested exponent and bounds the radical and all three entries. |
| 393 | `JSP324.Direct.Pair` applies the constant form at exponent two. The pair bound feeds the span proof and sharper deficit. |
| 373 and 977 | `Four.Factorial` uses the finite-exception form directly for 373 and through `AbcConsequences.exists_const` for 977. |
| 935 | `Four.Conclusion` passes the constant form through `OpenAIAbcBridge.abcWeak_of_oai` to part (i). Part (iii) follows from (i). Part (ii) and the Pell witness use elementary arithmetic. |

The 507 OAI files trace to OpenAI revision `0a7d702ba75db81ba09de7600adeefcd637588c1`. The eight compatibility edits concern finite-dimensional kernels, redundant instances, the logarithm of a valuation, finite generation instances, xor case proofs and a Mathlib import. All eight original blobs were retrieved from that revision and matched their Git and SHA-256 digests. Applying the retained patch to those blobs reproduced the eight candidate files byte for byte. The separate comparison role restates the abc interfaces and radical and shares supporting proofs. Andrew Sutherland's external results concern the earlier upstream environment. [Per-file provenance](../abc-files.json) · [Port patch](../abc-lean435.diff) · [Upstream check record](https://math.mit.edu/~drew/abc/)

## After Open Math

1. Verify the returned ZIP and manifest, compare source inventories and exact contents with the return receipt, and review the diff. Check that the two abc readbacks and all 13 application readbacks refer to the returned bytes with the reviewed toolchain and definitions. Review the mathematical types and all protected definitions against the reference and pinned sources. Keep the reviewer and returned diagnostics in the assurance record.
2. Freeze the reviewed source, locks, axiom policy, witness and both role inventories. Use the published odProof 0.1.0rc1 wheel on Python 3.12 with Modal 1.6.4. Reconcile the existing authorised provider app, immutable image ID, Volume v2 and the `PREFIX@SHA256` Mathlib archive recorded in the selection. The placeholder previews establish packaging only. Check provider availability and costs before submission. [odProof release](https://github.com/CheyLoveday/odproof-public/releases/tag/v0.1.0rc1) · [Modal sandbox limits and billing](https://modal.com/docs/guide/sandbox-resources)
3. Copy the reviewed campaign policy once into the run directory outside the handoff, so its adjacent ledger lives with the receipts. Preview focused mode for the reviewed source. Use `odproof verify CANDIDATE RESULT --modal` with the app, image, volume, environment, focused allocation, `--focused-checks specification/focused.json`, `--keep-for-repair`, `--campaign-budget RUN_DIR/campaign.json` and `--check-only`. Save the JSON. Submit the identical selection with `--reviewed-preview PREVIEW.json --progress-json` in place of `--check-only`. Check all 15 types and actual axiom lists. Recover interrupted jobs by exact result identity. A confirmed eligible focused failure can be repaired within its original lease using `odproof recover RESULT --repair REVIEWED_CHECKOUT`. End a held lease with `--stop` when done.
4. After focused success and budget reconciliation, preview strict mode for fresh candidate and reference roles with their **same reviewed sources**. Use the strict allocation, `--reference REFERENCE`, the 15 `--target` flags, the eight `--protected-definition` flags and the dependency-owned `--dependency-protected-definition Nat.maxPrimeFac`, all from the selection. Use the same preview and submission procedure and campaign ledger. Confirm candidate and reference comparison and all six checker results for the same candidate export.
5. Authenticate the outputs with `odproof inspect RESULT --request RESULT.expected.json`. Retain expected request, receipt, per-stage status and log identities. Keep large checker files on the evidence Volume and link them with hashes. Record clean reproduction, closure of the worker and settled expenditure. If RC1 hits the earlier generated-name or binder issue, retain the exact failure, qualify the pinned repair commit against its fixtures and preview its distinct tool identity before any retry.

The initial full-lease reservations are **$8.36 focused** and **$19.80 strict**, including $1.50 per launch for storage and transfer. The total is $28.17 using unrounded values, leaving $1.83 within the cumulative **$30** ceiling. The 3-hour and 8-hour leases are planning bounds. Account for the actual provider rates, requests and limits, retained storage, pending reservations and settled charges when approving any submission or retry. [Campaign policy](../../specification/campaign.json) · [Sandbox prices](https://modal.com/pricing#modal-sandbox-pricing)

## Evidence required to close

| Gate | Required evidence |
| --- | --- |
| A01–A04 | Frozen provenance, exact specification, semantic review, and proof-to-declaration map |
| A05–A07 | Clean builds, 15 actual transitive axiom sets, and relevant positive and adverse controls |
| A08–A10 | Native replay, separate protected source comparison, and Leanchecker, Leanchecker-paranoid, Lean4Lean, Nanoda, Con-Leche and Con-Ron each completing against the bound export |
| A11 | Fresh isolated reproduction with recorded dependency and checker versions |
| A12 | Named independent mathematical review of the source proof, port and its use |
| A13 | Authenticated evidence index with output and source digests, status by declaration and limitations |

For the reusable abc entry, record each exact signature and radical body, exact upstream and patched source identities, actual axioms, checker implementations and shared exporter assumptions, and the four downstream uses. Reuse this evidence on another application only after matching the relevant source, definition and dependency closure. These checks cover the selected classical abc forms. Higher abc and further paper variants have separate evidence requirements. [Lean proof validation](https://lean-lang.org/doc/reference/latest/ValidatingProofs/)
