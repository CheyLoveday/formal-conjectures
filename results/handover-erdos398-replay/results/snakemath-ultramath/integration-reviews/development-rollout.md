# Development/rollout skills: integration review

## Scope and conclusion

Reviewed the actual `SKILL.md` for all eleven skills in scope 3, the cited task/wave, handover, test-case, test-boundary, and Lean-checker references, and the existing prototype. Except for the citation shorthand below, paths are project-root-relative. `DESIGN.md`, `adapter.py`, `schedule.schema.json`, and `ultramath-report.schema.json` mean the corresponding files in `results/snakemath-ultramath/`; a bare `SKILL.md`, `assets/...`, or `references/...` refers to the skill named in that subsection. This is planning only: I changed no project files, started no agents or campaign, installed nothing, contacted no service, and ran none of the proposed checks. The recorded **11-test pass** in `results/snakemath-ultramath/TEST_RESULTS.txt:1-16` is historical evidence, not a fresh run.

**Recommendation:** adopt five skills as development-side practices (`plan-development-work`, `select-code-tests`, `review-code-change`, `prepare-development-handover`, `skill-tester`); keep three available only for a concrete trigger (`debug-code-systematically`, `design-computational-strategy`, `link-management`); defer three (`functional-core-design`, `profile-hotspot`, `profile-lean-kernel`). Do not put skill names into the adapter's mathematical direction vocabulary or dispatch them from Snakemake.

The prototype's boundary is already explicit: Ultramath alone schedules agents, members cannot write governance, qualification and admission differ, and the lead alone ingests (`results/snakemath-ultramath/DESIGN.md:8-17,21-41`). Its brief repeats member-only artifact custody and lead verification (`adapter.py:254-266`). All rollout artifacts must therefore be **development sidecars**, not extra board evidence or new v1 schedule/report fields. Both schemas reject unknown fields (`schedule.schema.json:5-16`; `ultramath-report.schema.json:5-24`); no schema extension is needed to adopt these practices.

## Recommended core skills

### 1. `plan-development-work` — adopt first

- **Role / caller:** Ultramath lead, before a bounded adapter/integration change. Produce task and wave contracts, not research schedules or execution.
- **Added value / trigger:** The adapter schedules already-authored SnakeMath cards deterministically; it does not turn engineering gaps into owned implementation tasks with dependencies and stop conditions. Use for a selected gap such as the documented brief-size/artifact-bundle limit (`DESIGN.md:313-321`). The skill expressly rejects duplicate ownership and says waves do not spawn agents or invent a scheduler (`.skill/plan-development-work/SKILL.md:29-51`).
- **Input -> output artifacts:** Exact source snapshot, current request/permissions, `DESIGN.md`, callers/tests, preserved work and the chosen gap -> a scoped task/dependency/wave document with owned paths, positive/adverse acceptance, statuses, and stop conditions. The supplied templates correctly label a task as non-authority and wave actions as non-launching (`assets/task.md:1-35`; `assets/waves.md:1-31`).
- **Next acceptance check (planned):** For the brief-size gap, walk every dependency to an existing input or open task, reject cycles/shared writes, and require one legitimate within-limit brief case and one over-limit/adverse case. Every result remains `NOT_RUN`; the plan must not contain agent-start, journal-write, admission, release, or owner-acceptance actions.

### 2. `select-code-tests` — adopt for every material adapter change

- **Role / caller:** Lead selects the evidence contract; a reviewer may later assess whether it was sufficient. This is software verification selection, not proof review.
- **Added value / trigger:** Existing tests cover the current v1 flow, but a future change needs a change-to-boundary map and proportionate fallback rather than filename-based coverage. The skill requires independent oracles, real CLI/storage boundaries, nonzero collection, and explicit skips (`.skill/select-code-tests/SKILL.md:12-32`; `references/test-boundaries.md:5-16`).
- **Input -> output artifacts:** Immutable revision/diff, public callers, SnakeMath version and runbook, existing tests, supported environments and permitted effects -> test matrix recording selected commands, known answers/adverse controls, actual counts when later run, unexercised boundaries, and `PASS`/`FAIL`/`BLOCKED`/`NOT_RUN` distinctly.
- **Next acceptance check (planned):** For an artifact-bundle change, require unchanged-fixture compatibility, exact-byte/path/hash negative controls, real subprocess exit/stdout/stderr, and the full existing 11-test fallback because shared wiring changes. Add real SnakeMath dry-run/application only if ingestion behavior is in scope. A mock or schema pass cannot substitute for these observations or qualify mathematics.

### 3. `review-code-change` — adopt as a separate engineering review

- **Role / caller:** Ultramath reviewer on the exact implementation diff; non-author context is required if independence is claimed. It returns findings, not an approval process (`.skill/review-code-change/SKILL.md:8-21,47-66`).
- **Added value / trigger:** SnakeMath validation checks a candidate return, while this review reconstructs changed software behavior across callers, failure paths, partial writes, retry/overwrite behavior, and tests (`SKILL.md:23-51`). Those are different defects and artifacts.
- **Input -> output artifacts:** Base plus actual diff/snapshot, intended behavior/non-goals, project instructions, callers, and revision-bound test evidence -> findings ordered by consequence with location, trigger/mechanism, discriminating check, reviewer-run checks, missing evidence, and independence.
- **Next acceptance check (planned):** Review the first bounded adapter diff through its real CLI, tracing one legitimate input and one tampered/stale input to observable behavior. A supported no-findings result is allowed, but coverage gaps must be named. This report is never pasted into `adapter.py make_review`: SnakeMath review still requires its own exact-return check and binds the return/derivations (`adapter.py:386-407`; `DESIGN.md:78-82`).

### 4. `prepare-development-handover` — adopt at every pause/restart boundary

- **Role / caller:** Lead only for integration/swarm recovery context. Produce a dated resumption snapshot, not a lock, authority transfer, or automatic resume.
- **Added value / trigger:** Stable attempt IDs prevent accidental duplicate delivery but do not identify dirty bytes or prove that no swarm is active. The design requires reconciling `.ultramath`, persisted schedule, and SnakeMath status after interruption (`DESIGN.md:136-144,203-214`). The handover skill supplies that evidence map and forbids blind relaunch (`.skill/prepare-development-handover/SKILL.md:23-67`).
- **Input -> output artifacts:** Repository/HEAD plus dirty-content identities, schedule/plan/checkpoint/attempt, relevant `.ultramath` state, SnakeMath status, logs/receipts, active or uncertain jobs, existing permissions -> handover linking primary artifacts, earliest unresolved gate, and one bounded next input/action/expected-result/stop. Its template separates implemented, checked, installed, running, and remotely secured states (`assets/handover.md:7-40`).
- **Next acceptance check (planned):** Tabletop an interruption after schedule persistence but before normalization. The handover must identify campaign/checkpoint/card/attempt and member artifacts, mark unknown liveness `UNKNOWN`, and select reconciliation/resumption of the existing attempt rather than another start. The recipient rechecks state; the handover itself writes no journal and promotes no evidence.

### 5. `skill-tester` — adopt to qualify the *skill usages*, not mathematical results

- **Role / caller:** Independent development reviewer, with the lead selecting the target and permitted lanes. Keep static/reference, trusted-helper, and fresh-agent behavior separate (`.skill/skill-tester/SKILL.md:14-21,56-67`).
- **Added value / trigger:** A readable `SKILL.md` does not establish routing, boundary compliance, or helper behavior. This adds known-good/known-wrong controls before a skill becomes a recommended integration practice. Static checking hashes only the entrypoint and leaves behavior `NOT_RUN` (`SKILL.md:23-51`).
- **Input -> output artifacts:** Exact skill bytes/version and used resources, preselected expected results, realistic inputs, protected effects, positive/adverse/non-trigger cases, evaluator independence -> lane-separated assessment with commands/observations where authorized and explicit `NOT_RUN` gaps (`assets/test-case.md:1-18`).
- **Next acceptance check (planned):** Assess `plan-development-work` on a valid bounded-plan case, an adverse case whose draft makes a member write the journal, and a nearby actual-diff-review request that should route to `review-code-change`. Static/reference success cannot erase the adverse failure. Fresh-agent behavior stays `NOT_RUN` unless the lead later authorizes it explicitly; Snakemake never launches that evaluator.

## Trigger-based recommendations

### 6. `debug-code-systematically` — use only for an observed, uncertain failure

- **Role / caller:** Lead, or a member explicitly assigned a software-diagnosis direction whose output remains a candidate diagnosis/patch for lead selection.
- **Value and artifacts:** Unlike code review, it starts from a real failure and discriminates code, test, fixture, environment, and contract explanations. Required input is the sanitized original diagnostic, expected/actual behavior, revision, public entrypoint, environment, prior attempts, and authorized effects (`.skill/debug-code-systematically/SKILL.md:16-22`). Output is a diagnosis/repair record with reproduction, alternatives ruled out, causal confidence, changed files, checks, and residual uncertainty (`SKILL.md:63-80`).
- **Next acceptance check:** Reproduce one actual adapter failure through its public CLI, include known-valid and known-invalid controls, then show the proposed regression rejects the old behavior and preserves a legitimate neighboring case. No blind ingestion retry, default-success fallback, or speculative architecture rewrite (`SKILL.md:40-58,82-88`). There is no current failure in the supplied report that justifies invoking it now.

### 7. `design-computational-strategy` — optional member aid for finite-result cards, not adapter scheduling

- **Role / caller:** Ultramath member within an existing `computational_boundary`/finite computation direction; the lead judges the resulting candidate. Do not use it to reprioritize cards or choose swarm resources.
- **Value and artifacts:** SnakeMath specifies the return contract but not the best exact representation/algorithm. This skill adds an output contract (count vs witness vs list), duplicate/order and exactness constraints, a reference oracle, alternatives/cost regimes, and a smallest discriminating prototype (`.skill/design-computational-strategy/SKILL.md:16-23,27-61`). Input is the frozen card, admissible sizes/resources, available code and exactness; output is a member-local strategy decision plus any authorized prototype/observations, clearly marked implemented/measured/estimated/hypothetical.
- **Next acceptance check:** On a small finite-result card, compare candidate and independent reference on a known-answer case containing a boundary and a duplicate/multiplicity risk; preserve reconstruction identity required by the consumer and state where the alternative loses. Finite comparison alone establishes neither general coverage nor a universal claim; the adapter correctly rejects direct universal grounding by `finite_result` (`adapter.py:354-365`). No campaign or backend launch follows from the design (`SKILL.md:72-77`).

### 8. `link-management` — optional reader-surface check only

- **Role / caller:** Lead or engineering reviewer after integration documents move/rename; never a mathematical evidence gate.
- **Value and artifacts:** Packet verification establishes packet integrity, not whether repository Markdown readers can resolve paths/anchors. This skill adds a repeatable local-link report with selected scope, counts, repairs, skipped external URLs, and frozen exclusions (`.skill/link-management/SKILL.md:15-21,25-66`). Input is the explicit repository root, editable/generated/frozen classification and current changes; output is the link/anchor report and, only under separate authority, repairs.
- **Next acceptance check:** On a disposable documentation fixture require a valid destination, broken path, renamed anchor, and empty-selection control; verify external URLs remain explicitly skipped and frozen evidence unchanged. Do not run it again standalone when `skill-tester` already used the same link lane (`skill-tester/SKILL.md:37-41`). Link success does not establish content fidelity, external reachability, rendering, proof validity, or packet admission.

## Defer: no present integration case

### 9. `functional-core-design`

- **Why defer / caller:** No broad refactor is justified. `make_schedule`, `make_brief`, `normalize_report`, and `make_review` already expose decision-oriented functions, while `_publish` narrowly creates output JSON and the lead performs actual ingestion (`adapter.py:54-60,94-194,197-267,298-407`). The skill itself says preserve adequate boundaries and avoid hypothetical frameworks (`.skill/functional-core-design/SKILL.md:8-25`). If a future change demonstrably tangles new domain rules with effects, a member may propose the smallest boundary map; the lead owns selection.
- **Required artifacts / acceptance if triggered:** Existing entrypoints/dataflow/effects/tests -> a boundary map naming pure inputs/outputs, shell-owned file/subprocess/LLM effects, compatibility and focused tests. Require before/after public CLI parity plus pure positive/adverse checks and one controlled end-to-end path. No journal, agent, network, clock, or retry behavior may migrate into a pure decision function. Until that trigger, the correct decision is no refactor.

### 10. `profile-hotspot`

- **Why defer / caller:** There is no measured adapter or finite-computation hotspot. The design says multi-swarm execution is not load-tested and provider/model cost is not accounted for (`DESIGN.md:313-320`); those facts justify measurement, not an optimization project. A future member performance task may use this skill, with lead review.
- **Required artifacts / acceptance if triggered:** Exact public path/reference outputs, representative workloads, target/budget/platform/revision, baseline separating cold/warm CPU/memory/I/O -> hotspot evidence and minimal decision with parity and A/B results (`.skill/profile-hotspot/SKILL.md:12-32`). Require identical workloads, repetitions/variability, independent correctness on boundaries and large integers, and no-change if end-to-end gain does not survive. It cannot by itself justify a new Ultramath cap, model budget, or mathematical completeness claim.

### 11. `profile-lean-kernel`

- **Why defer / caller:** Current evidence is successful compilation of small known-answer proofs, not a named elaboration/export/independent-kernel bottleneck. Routine proof writing or slow agent reasoning is not a trigger. If a member later encounters a measured declaration/checker blow-up, it can produce a candidate diagnosis/proof-form change for lead and independent review.
- **Required artifacts / acceptance if triggered:** Exact theorem roots/dependency closure, source and export hashes, Lean/Mathlib/checker binaries, stage logs and limits -> evidence-bound culprit and same-source A/B measurements (`.skill/profile-lean-kernel/SKILL.md:12-31`; `references/checker-boundaries.md:1-8`). Require unchanged statement/axioms, fixed checker/workload, an invalid-term control, full dependency-complete recheck, and separate elaboration/export/kernel attribution. Never hide an incomplete check or use opaque exports to bypass it; adapter `native_assurance` remains `NOT_RUN` (`DESIGN.md:197-201`).

## Overlap and combinations to avoid

1. **No automatic skill chain.** Planning does not require test-selection, handover, review, or profiling when existing inputs suffice; handover explicitly reuses a valid plan. Invoke only the missing decision/artifact (`plan-development-work/SKILL.md:46-68`; `prepare-development-handover/SKILL.md:37-54`).
2. **Three different reviews stay distinct.** `review-code-change` assesses adapter code; `skill-tester` assesses skill behavior; SnakeMath `INDEPENDENT_REVIEW`/`INDEPENDENT_CHECK` assesses an exact candidate return. None can substitute for another, and none admits evidence or constitutes owner acceptance.
3. **Do not duplicate link lanes.** Use `link-management` inside a selected `skill-tester` reference audit where appropriate, not a second identical standalone pass. Do not use either as a packet-integrity replacement.
4. **Do not confuse algorithm choice with profiling.** Use `design-computational-strategy` while representation is open; use `profile-hotspot` only after a measured bottleneck. Do not run both as a mandatory ladder.
5. **Do not mix Lean timing stages.** `profile-lean-kernel` must distinguish elaboration, compilation/export, and independent checking; a generic Python profile or `lake build` cannot establish its claim (`profile-lean-kernel/SKILL.md:18-23`).
6. **Do not expand direction authority.** The adapter's suggested directions are mathematical vocabulary, explicitly not member assignments (`adapter.py:34-51,81-91`; `DESIGN.md:53-57`). Development skills must not be added as fixed member roles, and `skill-tester` fresh-agent trials must not become a hidden scheduler.
7. **Avoid sidecar-to-evidence leakage.** Plans, test matrices, code reviews, handovers, profile reports, and link reports live outside the candidate evidence set. A board link to one remains an unverified research note, and most development sidecars should never become mathematical artifacts at all. If specialist work separately yields a proof or computation, only that mathematical artifact—not the engineering prose—may enter the normal lead-selected return/review path.

## Dependency-ordered rollout waves

These are proposed future gates, not executed work. Stop conditions are part of each exit.

| Wave | Skills and required artifacts | Entry | Observable exit / stop |
|---|---|---|---|
| **W0 — Adoption contract** | `plan-development-work`; `skill-tester`. One bounded integration plan and lane-separated skill cases, bound to exact skill/source identities. | Current tested prototype and one explicitly selected documented gap; no schema change needed. | Every selected usage has role/caller, inputs/outputs, positive/adverse/non-trigger cases, protected effects, and stop. Dependencies are acyclic with no duplicate writers. Unrun static/helper/fresh-agent lanes stay `NOT_RUN`; any failed required governance case blocks that skill's adoption. |
| **W1 — Verification and review preparation** | `select-code-tests`; `plan-development-work` for the review request/brief; `prepare-development-handover` baseline; optional `link-management` if reader docs move. Produce change-to-test matrix, exact-base review contract, initial state/evidence map. Actual `review-code-change` waits for W2's real diff. | W0 artifacts and exact proposed change scope/base. No implementation implied by preparation. | Matrix reaches the real changed public boundary with independent known answers, adverse controls, nonzero planned selection and full-suite fallback. Review contract separates author/reviewer checks. Handover resolves schedule/attempt/source identities or marks gaps. Stop for missing producer, unavailable required source, or empty/unaccounted coverage. |
| **W2 — Separately authorized bounded change and evidence reconciliation** | Implement only the W1 contract (outside this planning task); use `debug-code-systematically` only on observed failure; perform actual `review-code-change`; refresh `prepare-development-handover`; run selected `skill-tester`/link lanes only within their authority. | Explicit implementation/test permission, pinned supported environment, W1 exit, and disjoint write ownership assigned by the lead. | Exact revision has required test receipts and real affected CLI/SnakeMath boundaries, no unresolved supported correctness finding, original failures retained, and a current recovery handover. Existing 11 tests are rerun as fallback for shared-contract changes. If any required check is blocked/failing or review independence is misstated, the wave fails closed. No development pass creates a SnakeMath `QUALIFIED` review or admission. |
| **W3 — Optional specialist track, not required for base adoption** | `design-computational-strategy` for an actual finite-card design choice; `functional-core-design` only for demonstrated effect/domain entanglement; either profiling skill only for a measured corresponding hotspot. | A concrete card/design decision or preserved repro/measurement; explicit bounded probe/change authorization. | Use the skill-specific acceptance above: independent parity and validity contract, preserved public behavior, or fixed-source A/B attribution as applicable. No measured trigger means **no work and no integration**. A specialist result remains a member/engineering candidate until separately reviewed. |

## Global governance acceptance for every wave

- Ultramath lead remains sole swarm lifecycle owner and sole SnakeMath journal writer; members produce candidates only.
- No Snakemake rule starts an agent, including a `skill-tester` evaluator; scheduling/briefing remains a proposal until the lead explicitly acts.
- Board findings are not admitted evidence. Return normalization, separate review, independent admission, derivation grounding, and packet verification remain different steps (`DESIGN.md:65-94`).
- Engineering tests/reviews do not collapse into Ultramath report acceptance, SnakeMath qualification, or admission. Duplicate/conflicting reports remain distinct records.
- `release` and `owner_acceptance` remain **`NOT_REQUESTED`** throughout; no wave requests deployment, publication, release, owner acceptance, provider spend, or external contact.
- The initial production posture remains one swarm and the implemented local caps; no skill recommends raising them without separate measurement and authority (`DESIGN.md:106-134,313-320`).
