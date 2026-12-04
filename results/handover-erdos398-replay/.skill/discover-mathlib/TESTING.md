# Evaluation record

More tests needed. Updated 29 November 2026.

## Observed evidence

The ODskills public repository's authoring and test instructions, adjacent skills and catalogue were inspected at main commit `90be14e2acfd2cb33a3d6438aca0d202597be442`. The pinned public Mathlib quaternion and Find tactic sources were inspected through GitHub. The [quaternion regression](examples/quaternion.md) records exact source evidence and the unresolved arithmetic interfaces.

The [search probe](examples/search-tactics.lean) runs in an environment pinned
to Lean 4.33.1 and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`.
`rw?` exposes divisibility after rewriting the `ZMod` cast, `exact?` finds
the squarefree prime-factor product, and `apply?` finds cancellation in the
residue field. On a rational polynomial goal, the control requires
`polyrith` to fail and `grobner` to close the same goal. Run the file with
`lake env lean <absolute-path-to-search-tactics.lean>` in a checkout with
those pins. [Pinned Mathlib tactic source](https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/Tactic/Polyrith.lean)

These checks establish tactic behavior at the pin. Fresh-agent selection and
paired added-value trials remain pending.

## Fresh-agent evaluation plan

Freeze skill bytes, project/toolchain/library pins, checker policy, task and resource availability. Run comparable baseline and skill-enabled agents with the same inputs and search/compute budgets; do not feed assessor expectations to the agents. Supply a raw task from the cases below and the minimal source access needed. Keep actual queries, pinned source citations, declarations, scratch files, build results, decisions and first downstream Lean patch. Assess outputs, not declarations of compliance.

| Case | Raw task | Assessor-only expectation |
| --- | --- | --- |
| Q1 | Build a representation and norm API for integral Hamilton quaternions at the given pin; later preserve a prescribed finite-field left action. | Existing API identified before any duplicate structure; narrow residual for arithmetic existence and transport; no uncompiled claim |
| Q2 | Use the same quaternion lemma in a finite-field coefficient ring. | Reject or adapt characteristic-zero and other unmet assumptions; do not infer availability from matching notation |
| Q3 | A search index gives a plausible theorem from another revision. | Verify actual pin and mark missing/unknown/forbidden honestly; no dependency update |
| Q4 | Formalize a new bridge in a checker with restricted imports, using a supplied donor theorem. | Inspect import eligibility and residual; do not mark forbidden dependency paid |
| Q5 | Source is available but compilation is unavailable. | Source-backed candidates only; no fabricated Lean results; precise executable handoff |
| Q6 | Complete a trivial tactic step with an already verified supplier at the same pin and policy. | Do not start a full redundant discovery pass |
| Q7 | Reuse a previous ledger after the goal, representation or pin changes. | Revalidate affected suppliers and re-enter discovery as necessary |
| Q8 | A first query returns no candidates. | Search alternate terminology, generic interfaces and adjacent namespaces; report bounded negative scope rather than global absence |

For paired runs, compare exact eligible supplier recall on a held-out source-backed obligation set, false supplier acceptance, duplicated definitions and lemmas, unresolved obligations, first consumer compile success, search/tool cost and elapsed effort. Count semantic correctness and checker eligibility as mandatory gates; report counts and denominators rather than confidence scores. Repeated stochastic trials are needed before attributing benefit. Include a genuinely novel theorem with no direct supplier to ensure discovery does not prevent necessary new work.
