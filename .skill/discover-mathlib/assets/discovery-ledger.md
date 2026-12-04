# Mathlib discovery ledger

## Environment

- Receiving project and commit:
- Lean toolchain / Mathlib commit / resolved dependencies:
- Import and axiom/checker policy, allowed execution environment:
- Target or Lamport-Plus claim IDs:
- Authorised prior-work sources and unavailable sources:
- Search scope and bounded stop criterion:

## Obligation and supplier map

| ID | Exact interface (carrier, assumptions, conclusion, consumer) | Candidate declaration(s), module, pinned source | Decision | Evidence | Eligibility | Adapter or residual |
| --- | --- | --- | --- | --- | --- | --- |
| M1 | ... | ... | ... | ... | ... | ... |

Use a separate decision and evidence state; do not equate an exact source match with a compiled result.

- Decision: `DIRECT`, `ADAPTER`, `PARTIAL`, `REJECTED`, `SEARCHED_NO_MATCH`, `UNAVAILABLE`, `NOT_SEARCHED`.
- Evidence: `UNVERIFIED`, `SOURCE_VERIFIED`, `SIGNATURE_CHECKED`, `CONSUMER_COMPILED` (record which checks actually ran).
- Eligibility: `ALLOWED`, `FORBIDDEN`, `UNKNOWN` (must not be treated as allowed).

A `DIRECT`, `ADAPTER` or `PARTIAL` decision at source-only evidence is provisional. For `ADAPTER`, state the exact intermediate proposition and its proof status. For `PARTIAL`, keep every remaining premise explicit. `SEARCHED_NO_MATCH` refers only to the searched scope. `UNAVAILABLE` and `NOT_SEARCHED` are not negative results.

## Search and probes

| Obligation | Query or command | Source, revision and scope | Actual hit/result/exit status | Limitation |
| --- | --- | --- | --- | --- |
| M1 | ... | ... | ... | ... |

- Adverse control (candidate, actual mismatch, evidence):
- Minimal import set actually tested:
- Unrun checks and reason:

## Gate and handoff

- Standard infrastructure to reuse (names, imports, evidence level):
- Exact new mathematical or formal obligations (including bridges):
- New definitions proposed, bounded negative search and why adapters fail:
- Route/representation changes and target equivalence obligations:
- Gate: `READY` (eligible suppliers checked or exact residuals justified), `PROVISIONAL` (source-only or missing access), or `BLOCKED` (material unknown/ineligible dependency prevents selected route).
- Re-entry condition (changed goal, pin, policy, supplier or new obstacle):
- Next skill / proof obligation / actual checker workflow:

A gate is permission to proceed with a documented implementation plan, not a theorem proof. A provisional design may be drafted under recorded limitations, but no uncertain dependency may be reported as discharged. Final consumer proof and axiom audit belong to the receiving proof workflow.
