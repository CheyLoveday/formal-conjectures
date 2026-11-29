# A343099 — native odProof handoff

Owner direction 29 November: use OMA for discovery only, develop against native Lean and capture reviewed solutions in our Formal Conjectures fork. This packet consolidates the currently available source chain and adds the missing finite-catalogue-to-full-target conditional join. It is an executable-input preparation package, not a solved theorem or a provider run.

The [current Pintz cutoff](../PINTZ_CUTOFF.md) uses the same frozen target and
the checked H3 and lifting consumers. The original routes below are recorded
for replay, with their source bytes at the original revisions.

Start with [RUNBOOK.md](RUNBOOK.md), [frozen statement](specification/STATEMENT.md), [Lamport-Plus proof map](specification/LAMPORT_PLUS.md), [open obligations](specification/OBLIGATIONS.md), [acceptance criteria](assurance/ACCEPTANCE_CRITERIA.md) and [fork integration](execution/FORK_INTEGRATION.md).

| Lane | Project | Outcome requested |
|---|---|---|
| Finite focused | finite-candidate | Exact 18-witness tail, finite partition, literal types and allowed axioms |
| Consolidated focused | candidate | Build all 34 source modules; conditional catalogue and analytic consumers, not final proof |
| Finite strict | finite-candidate + finite-reference | Six-checker audit, protected definitions and independent bounded reference |
| Unconditional T | Future frozen candidate | OPEN; prove catalogue membership or independent cutoff before strict assurance |

Existing sources are copied by their Git blob IDs from 76ee71eb781f1fe9c786b07a150cc7b6f2fdea2a; the immutable source map records all 32 inherited mathematical modules plus the two catalogue source placements. Jacobi source is explicitly a portability replay, not an inherited 4.35.0 verdict. New CatalogueJoin and separately written literal audit sources are uncompiled. No local Lean, cloud launch, full reference replay or independent human review took place. Historical proof packets/receipts are unchanged. The earlier untracked prime-transport handoff remains a separate exploratory source; see obligation S1. It is not a prerequisite for the immediate finite check.

ODskills actually read and applied at [90be14e](https://github.com/CheyLoveday/odskills-public/tree/90be14e2acfd2cb33a3d6438aca0d202597be442): Lamport-Plus (scope/claims), write-lean-proofs (exact consumer joins), audit-lean-correspondence (literal type witnesses), audit-computational-evidence (finite coverage and controls). The actual odProof configuration reader and assurance profile at [cecb980f](https://github.com/CheyLoveday/odproof/tree/cecb980fe7c3c7573418027e3a7b05002fdda442) govern the execution input. No new CLI, schema or alternate checker has been invented.

Issue [#339](https://github.com/CheyLoveday/erdos-code/issues/339). This new subtree follows the [2 October erdos-code owner direction](../../../../plans/source-observations/OWNER_DIRECTION_2026-10-02_ERDOS_CODE_ONLY.md). No canonical evidence admission, status promotion, merge, or publication.
