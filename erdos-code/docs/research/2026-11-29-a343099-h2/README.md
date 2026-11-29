# A343099 H2 cloud review

The reconstructed cutoff replaces Tatuzawa's bound with a direct reduced-form density identity and an explicit Abel bound. The Lean proof derives $d^{29} < (112h(-d))^{64}$ under its stated premises and gives the original H2 cutoff $d<10^8$ after the H1 count and prime-support contradiction. [Structured proof in issue #339](https://github.com/CheyLoveday/erdos-code/issues/339#issuecomment-7248488944)

## Start here

- [H2 reconstruction](lean/A343099/H2Reconstruction.lean) defines the Jacobi divisor sums and the ordered Abel integral. It contains the power bound, prime-support growth and conditional cutoff.
- [H2 bridge](lean/A343099/H2Bridge.lean) identifies the reconstructed cutoff with the [posted H2](lean/A343099/IssueReduction.lean) and proves equality of the reduced-form counts used by H1 and H2.
- [Focused results and input manifest](evidence/FOCUSED_CHECKS.json) record four passing H2 checks and seven passing checks of the earlier reduction. Both odProof runs used Lean 4.35.0 and the pinned [Mathlib lock](lean/lake-manifest.json). The selected declarations passed exact-type and transitive axiom checks. The summaries include the original receipt hashes.
- [Supplied archive](source/a343099_h2_source_handover.zip) and [intake inventory](source/INTAKE.json) preserve provenance. The incoming Lean, verifier and replay match the declared digests. The proof Markdown differs from the supplied manifest and is retained as delivered. [Lean repairs](source/reconstruction-source.diff)

## Proof obligations for review

| Step | Scope backed by the checked inputs | Open dependency |
|---|---|---|
| H1 | Squarefree and intermediate-divisor descent | Gauss's primitive three-square count and the two structural obstructions used in the reduction |
| H2 | Conditional power bound and cutoff, plus equality of the actual form counts | H1's minimal count, the form-density and Abel comparison proofs, the zeta sign and the character sign at $31/32$ |
| H3 | Implication from a bounded Lean certificate | Exhaustive kernel-checked coverage. The support-aware wheel in the supplied replay reports 103,633 direct visits |
| H4 | Exact square-multiplier proposition proved | Available to the conditional assembly |

For H2, check that a sign proof using Mathlib's Dirichlet L-function identifies it with the concrete Abel integral on the required domain. For H3, check coverage of the strict split-prime threshold and the nonzero-root and prime-support conditions. OMA acceptance and the unconditional conjecture remain open.

## Source binding

Review the [H2 selection](focused-checks.json) with its two [type witness files](lean/audit). The `input_path` and `review_path` fields in the [manifest](evidence/FOCUSED_CHECKS.json) map the checked bytes to this packet. The [Lake descriptor](lean/lakefile.toml.txt) is retained as source data. Its input name for a separate odProof replay is `lakefile.toml`. The [baseline selection](source/baseline-focused-checks.json) uses its recorded earlier root module. Check the packet hashes from this directory with `sha256sum -c SHA256SUMS`.

The [2 October owner direction](../../../plans/source-observations/OWNER_DIRECTION_2026-10-02_ERDOS_CODE_ONLY.md) routes these reference research inputs to erdos-code. They sit outside the parent package and build.

`problem_status_effect=NONE`, `canonical_evidence_state=null`, `closure_authorized=false`, `live_provider_execution=false` for this review checkpoint.
