---
name: discover-mathlib
description: Discover and verify existing Lean and Mathlib definitions, instances, theorems and mathematical abstractions against a pinned project before choosing a formal representation, creating infrastructure or repairing a proof. Use for exact obligation-to-library discovery, reuse gates, and import or version mismatches; not routine tactic completion with known suppliers or an independent proof audit alone.
---

# Discover Mathlib suppliers before formal construction

## When to use

Activate before nontrivial Lean formalization when the representation, imports or suppliers are not yet established; before defining a new algebraic, arithmetic, analytic or geometric abstraction; when a proof stalls on an apparently missing lemma; and when a dependency, import rule, target or representation changes. Also activate during paper-level research if a library abstraction could change the mathematical route. Skip a new search for a routine known-supplier step when the evidence is current and the goal and constraints are unchanged.

## Inputs

Obtain the exact mathematical target or Lamport-Plus obligation IDs, consumer statement and proof context; the actual project revision, `lean-toolchain`, Mathlib revision and dependency manifest; permitted imports and checker/axiom policy; existing project and authorised prior-work sources. Record missing pins, inaccessible sources, and whether a Lean environment is available. Do not silently substitute current Mathlib, update dependencies or widen import permissions.

## Procedure

1. **Decompose without implementing.** For each load-bearing obligation, record the mathematical objects, quantified inputs, hypotheses, conclusion and intended consumer. Separate standard infrastructure from the novel bridge. Identify alternate carriers and equivalent formulations (e.g. multiplicative norm, module basis, map or equivalence rather than custom coordinate algebra). Do not change the target merely to fit a library lemma.
2. **Search two directions.** Search the goal's type/shape and its mathematical concepts, including synonyms, adjacent namespaces, generalized structures, bundled homomorphisms, typeclass instances and generic lemmas. Search from relevant definitions outward to their API and reverse dependencies; inspect the consumer and existing project lemmas. Search the pinned Mathlib source, Lean core/dependencies and authorised related projects as appropriate. Use semantic search tools as leads, not evidence. Follow the [search and probe runbook](references/search-and-probe.md).
3. **Verify and classify.** Read the exact declaration and source at the target revision. Check the full type, implicit arguments, instances, coefficient ring, coercions, quantifier order, assumptions, direction and required imports. Compare them with the obligation; check policy eligibility. Prefer a direct supplier, then a short adapter, then a useful partial result. Mark stale, forbidden, incompatible and unavailable candidates explicitly. An empty or interrupted search is not proof of absence.
4. **Probe the real interface.** In an isolated scratch file at the actual pins, use the narrow imports and concrete goal; check declaration signatures and try a minimal consuming example. Where permitted, compile using the project-approved workflow and inspect assumptions. A source hit or `#check` alone does not establish that the consumer works. If no approved checker is available, mark the candidate `SOURCE_VERIFIED` or `UNVERIFIED` as appropriate, never compiled. Do not modify the target, add axioms, weaken assumptions or hide a missing bridge.
5. **Choose the smallest honest residual.** Map each obligation to a supplier, explicit adapter, partial supplier plus residual, or an unresolved discovery state using the [ledger template](assets/discovery-ledger.md). Prefer existing abstractions when their exact semantics and admission match. If a custom definition/lemma is needed, record what was searched, why plausible matches fail, and the precise missing capability. A bounded negative search permits an explicitly provisional design decision, not a universal nonexistence claim.
6. **Feed the result back.** Reassess the mathematical route and Lamport-Plus outline in light of reusable structure. Hand the reduced dependency graph, actual imports, pins and residual goals to `write-lean-proofs`; route semantic mismatches to `audit-lean-correspondence`, a blocked route to `reframe-mathematical-bottleneck` when available, and performance-only problems to `profile-lean-kernel`. Trigger discovery again at a material change in goal, supplier, representation, pin or checker policy. Reuse earlier search evidence only within its recorded scope.

## Outputs

A revision-bound discovery ledger: obligation IDs and exact interfaces, search coverage, declaration names and pinned source references, required hypotheses/imports, eligibility, adapter or residual goals, probe commands/results, route changes and justification for any new infrastructure. Distinguish source evidence, signature elaboration, consumer compilation and final theorem/axiom audit.

## Verification

Recheck load-bearing candidates in the receiving project's environment and policy; test a plausible wrong match (wrong coefficient assumptions, wrong implication or a theorem unavailable at the pin). Retain failed probes. Ensure every dependency in the handoff is tied to an exact obligation and that outstanding residuals remain open. The [quaternion example](examples/quaternion.md) illustrates a reusable API and the limits of discovery evidence.

## Stop

Stop when every selected obligation has a documented supplier decision or explicit unresolved state and the next proof obligation is clear. No new infrastructure before the bounded discovery gate; permit a provisional exception only with a recorded access or scope limitation and unresolved status. No unrequested dependency changes, installation, external disclosure, repository writes, or final proof certification.
