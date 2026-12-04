# odskills–Ultramath–SnakeMath integration review and next steps

## Decision

Use odskills **inside existing Ultramath roles**. They provide mathematical methods, independent review procedures, and engineering discipline. They do not gain lifecycle, journal, admission, release, or owner-acceptance authority.

- **Ultramath** remains the only agent scheduler and report judge.
- **SnakeMath** remains the deterministic campaign, return/review, journal, derivation, and packet layer.
- **Members** consume selected skills and produce candidates only.
- **Shadow agents** independently reproduce or inspect candidates. They do not count as additional SnakeMath attempts and cannot write authority.
- **Monitors** maintain read-only evidence timelines. They do not judge mathematics or promote gates.
- **The lead** performs reconciliation, launches explicitly bounded ensembles, constructs returns and separate reviews, and is the sole journal writer.

Four independent planning reports were read, checked against all relevant installed skills and the prototype, and accepted. Their proposed future tests were explicitly **NOT_RUN** at review time. See `integration-reviews/manifest.json` and the four reports under `integration-reviews/`.

## 1. Which skills complement the integration

### Candidate-producing mathematical skills

| Skill | Integration role | Caller and output | Adoption decision |
| --- | --- | --- | --- |
| `discover-mathlib` | Find and validate pinned declarations, imports and adapters before uncertain formalization | Member produces a revision-bound discovery ledger and residuals | Use selectively when suppliers/representation/pins are unresolved; skip routine known-supplier searches |
| `write-lean-proofs` | Construct exact Lean candidates without placeholders or target drift | Member produces standalone source, dependency statement and actual checks | Adopt for formal-proof cards; used in controlled test 01 |
| `attack-mathematical-claim` | Falsify exact targets and distinguish witnesses from defects, bounded negatives and timeouts | Member produces witness/substitution checks, adverse controls and bounded scope | Adopt for counterexample and boundary directions; used in controlled test 02 |
| `lamport-plus` | Assemble reviewable textual proof hierarchies, witnesses and `OPEN` obligations | Member produces a proof blueprint and evidence record with local claim IDs | Pilot after basic proof/falsification lanes; local IDs never replace SnakeMath lane IDs |
| `derive-structural-invariants` | Establish exact representations, map directions, common-witness and transport conditions | Member produces a lemma ladder and explicit source-to-consumer bridges | Use only when the card names a representation/transport gap |
| `reframe-mathematical-bottleneck` | Compare net downstream bounds after fibres, coverage and arithmetic losses | Member produces same-population comparisons, net margin and first open bridge | Use only for concrete quantitative-bound bottlenecks; retaining the current representation is valid |
| `run-bounded-math-round` | Fill one local attack worksheet and record its decisive readout | Member produces a bounded note inside an already assigned direction | Optional only when current cards/briefs repeatedly leave local ambiguity; never an outer scheduler |
| `discover-cross-project-connections` | Source-backed transfer between independently owned portfolios | Lead-only pre-card research could produce proposed handoff rows | **Defer.** Needs explicit owner/source scope, receiving obligations and richer revision/witness contracts |

The candidate skills contribute methods and evidence artifacts, not scheduling. No skill should automatically invoke another skill, start another swarm, or cause ingestion.

### Independent assurance skills

| Skill | Separate review contribution | Use when | Output and limit |
| --- | --- | --- | --- |
| `audit-mathematical-claim` | Check inference direction, quantifiers, hidden premises and mixed-evidence bridges | Human-written proofs or genuinely mixed evidence need a non-author audit | Return-bound review sidecar; not code review or an admission decision |
| `audit-computational-evidence` | Audit mathematical predicate, implemented checker, exact coverage, controls and replay | A finite certificate or bounded-to-general reduction is load-bearing | Predicate/coverage/replay manifest; a successful run is not a universal theorem |
| `audit-lean-correspondence` | Separate target semantics, axioms, exact-source build and independent replay | Lean is evidence for a natural-language target or formal details are disputed | Claim-to-declaration crosswalk and distinct assurance layers; compilation alone is insufficient |

Use the narrowest applicable audit, not all three by default. A producer can self-check, but that remains candidate evidence and cannot satisfy SnakeMath's independent-review requirement. A lead synthesizing reports is not automatically another independent reviewer.

### Development and operating skills

| Skill group | Recommendation | Integration role |
| --- | --- | --- |
| `plan-development-work` | Adopt for bounded integration changes | Task/wave contracts, dependencies, disjoint ownership and acceptance; not runtime scheduling |
| `select-code-tests` | Adopt for material adapter changes | Choose real public-boundary, positive and adverse checks; not mathematical verification |
| `review-code-change` | Adopt as a separate engineering review | Inspect actual adapter diffs, failure paths and test evidence; never pasted into a mathematical SnakeMath review |
| `prepare-development-handover` | Adopt at pause/restart | Reconcile dirty bytes, schedule, active swarms, attempt and journal before resume; not a lock |
| `skill-tester` | Adopt for validating skill behavior | Separate static, helper and fresh-agent evidence; static reading is not behavior certification |
| `debug-code-systematically` | Conditional | Reproduce and diagnose an observed uncertain adapter failure |
| `design-computational-strategy` | Conditional | Help a member choose exact finite-result representation/oracles, not campaign priorities |
| `link-management` | Conditional | Check moved document paths/anchors; not packet or content verification |
| `functional-core-design`, `profile-hotspot`, `profile-lean-kernel` | Defer absent measured triggers | No speculative refactor or optimization programme |

### Skill-engineering utilities

`chey-skill-creator` is for maintainers improving the reusable packages themselves, not a runtime research stage. `review-code-change` assesses adapter source, `skill-tester` assesses skill behavior, and mathematical audits assess candidate evidence. These are three different review scopes.

## 2. Controlled ensemble runs and what they established

Both runs used the actual adapter **schedule → brief → explicit lead launch → primary candidates → independent shadows → monitor → normalize/review → SnakeMath dry-run/apply → assessment/packet** path. No real open mathematical problem was used.

### Test 01 — exact Lean proof

- Two primary candidates: direct rewriting and structural induction; both compiled and accepted.
- Two shadow candidates/reviews: explicit `calc` and `ring`; both compiled and accepted.
- One read-only monitor; accepted after checking its detailed timeline and limitations.
- Selected direct proof was compiled by the lead and both shadow reviewers, with exact target and no axioms.
- SnakeMath: dry-run and verified application; controlled fixture admission produced `GROUNDED`.
- Monitor caught that the standalone dry-run was absent from the original command log. A separate lead dry-run receipt was added without rewriting history.
- Result and evidence: `ensemble-test-01/result.json`, `result.json` → `GROUNDED`; monitor log/report, review manifest and verified packet are retained in that directory.
- Final attempt: one; release and owner acceptance: `NOT_REQUESTED`.

### Test 02 — exact counterexample

- One primary candidate at `n = 3`: antecedent true and `3 + 1 = 4 = 2 * 2` non-prime; compiled and accepted.
- Two independent shadow reviews: different `n = 7` witness, and exact enumeration/`decide` at `n = 3`; both accepted.
- Invalid controls rejected: `n = 1` has prime successor; `n = 8` fails the oddness antecedent.
- SnakeMath: dry-run and verified application; **zero derivations, no admission, `REFUTED`**.
- The second primary direction ended `ABANDONED_NO_SOLUTION` after repeated duplicate-direction refusals and was not restarted. Two complete shadow checks were sufficient.
- Result and evidence: `ensemble-test-02/result.json`, review manifest, verified packet and complete dry-run/apply/assess/export/verify command log.
- Monitor accepted after independently checking the timeline and artifact lineage. Its report also surfaced denied out-of-scope path probes by a shadow and by the monitor itself; these are retained as process findings, not successful writes.
- Release and owner acceptance: `NOT_REQUESTED`. `post-monitor-review.json` records the final operational findings.

These controls validate plumbing for a proof candidate and a counterexample. They do not establish general semantic assurance, production concurrency, finite coverage, adaptive safety, or reviewer independence proof.

## 3. New findings from the ensemble runs

### 3.1 Monitor and shadow roles are useful, but optional

The monitor distinguished observed artifacts, agent reports, lead-recorded gates and independently verified outcomes. This proved useful for spotting missing evidence and not equating an agent claim with a completed gate. Keep it for multi-swarm experiments and high-value cards; it is unnecessary for every routine one-member check.

Shadows provided non-author replay and alternative constructions. Their current "own candidate before primary read" ordering is supported by transcripts and distinct artifacts, not enforced isolation. Treat that as process evidence with a retained limitation. High-assurance cases need a stronger fresh-context or host-enforced no-access boundary.

All primary, shadow and monitor roles in one experiment share one SnakeMath attempt/reservation. They must never create separate attempts merely because they run in separate swarms.

### 3.2 Launch preflight must reject absent limits

A shadow call omitted its limits and started 8 default members for 360 minutes and up to 100 steps each instead of 2 members for 25 minutes and 40 steps. The lead stopped all eight immediately; no report was accepted from that cohort. The replacement was correctly bounded.

This is an operational failure, not a successful negative test. Before future launches, persist and check explicit `members`, `minutes`, `member_steps`, model, card/attempt, and currently active members. Then verify returned swarm IDs/limits against the ensemble record. If any value is missing or different, stop immediately and do not ingest evidence. Silent defaults are unacceptable in the proposed integration.

### 3.3 Direction allocation must match problem difficulty

The trivial counterexample generated repeated duplicate-direction refusals and one abandoned primary direction. For routine cards, use one primary and one or more independent checks instead of forcing multiple "different" primary methods. Reserve multiple primaries for genuinely distinct mathematical approaches or independent subproblems.

### 3.4 Logs must capture every gate and denied action

Test 01 lacked its dry-run command in the retained command log. Test 02 captured dry-run, apply, assessment, export, verification and status with exit codes and outputs. Future harnesses should append records at execution time, distinguish current outputs from supplied/historical logs, and never rewrite a monitor-flagged omission.

The test-02 monitor also found denied out-of-scope path probes by a shadow and by the monitor itself. No external file was created, but role instructions alone did not prevent attempts. These are process violations and regression fixtures for path/role preflight, not evidence of successful tampering or proof that permission was otherwise respected. Transcript monitoring must retain denied operations, not only successful writes.

## 4. Blockers before broader integration

These are implementation/assurance gaps, not reasons to replace the current architecture.

1. **Review evidence vs attestation.** `make_review` is serialization plus basic enum/self-review checks. It does not establish independence, actual commands, successful outcomes, or per-derivation scope. A lead-owned review manifest is required and should remain outside member control.
2. **Roster and artifact-root reconciliation.** Normalization trusts report `swarm`/`member`/`direction` and caller-supplied root. Reconcile them with lead launch records, actual model/direction IDs and exact member roots; preserve raw reports separately.
3. **Freshness and duplicate launch reconciliation.** Stable attempt IDs are deterministic identifiers, not leases. Check persisted plan/schedule hashes, current checkpoint, active assignments and roster before each start and again at ingestion. Do not add a scheduler or lock to SnakeMath.
4. **Untrusted and bounded brief content.** Freeze source bytes as data, explicitly reject embedded instructions, delimit source blocks, and impose input/artifact/return size limits. Hashes do not make instructions in source text authoritative. Test injected headings and oversize/binary material.
5. **Assurance-specific contracts.** Proof statements need semantic/axiom/replay controls. Finite results need predicate, exact coverage and replay. Every adaptive obligation needs explicit independent disposition. Current v1 is leaf-only, UTF-8-only and premise/join-free; do not squeeze composite claims into it.
6. **Resource accounting.** Attempt/wall reservations do not measure CPU, memory, model calls, tokens or dollars. Record real roster/model calls/wall time and actual throughput before deciding ensemble defaults or raising caps.

## 5. Dependency-ordered next steps

### Step A — Freeze the evidence and monitoring record

**Inputs:** the four accepted reviews, current v1 adapter, both controlled run packages.  
**Owner:** lead.  
**Exit (completed for these controls):** retained review hashes, run manifests and result identities identify exact sources; both monitor reports were accepted with their limitations preserved. This is evidence retention and mathematical control completion, not production approval.

### Step B — Specify adapter/ensemble v2 sidecars

Use `plan-development-work`; no implementation implied. Define separate versioned documents for:

- launch/lease reconciliation (lead-owned);
- roster and shared-attempt ensemble membership;
- raw report and member-root binding;
- verification/check manifest with exact commands, logs, reviewers and per-derivation scope;
- monitor gate events and independence limitations;
- input-size limits and untrusted-source encapsulation.

Keep SnakeMath's current return/review bytes authoritative for ingestion and keep admissions separate. Preserve v1 fixtures unchanged.

**Exit:** every field has a producer, verifier and adverse case; monitor/shadow cannot write it; no journal/agent operation is hidden in a prose field. Review with `review-code-change` and test selection from `select-code-tests`.

### Step C — Implement integrity and launch preflight checks

Only after separate implementation authorization. Require:

- explicit launch limits and actual returned-limit reconciliation;
- stale/duplicate schedule and active-roster rejection;
- member-root and identity checks;
- review-manifest and verification-log evidence of at least `INDEPENDENT_CHECK`;
- untrusted brief markers and deterministic size failures;
- full execution logging and current plan recheck at ingestion.

**Exit:** a legitimate current proof and counterexample still pass; injected source, wrong member root, stale checkpoint, duplicate active ensemble, absent check evidence, accidental default-launch and replicated denied-path attempts fail closed. Rerun the existing full suite and real SnakeMath dry-run/application for ingestion changes.

### Step D — Run assurance and recovery countercontrols

Use `audit-lean-correspondence`, `skill-tester`, and `prepare-development-handover` selectively.

- Compilable wrong target, `sorryAx`, failed/empty axiom command and stale log must remain unqualified.
- A valid alternate representation with an explicit bridge must not be falsely rejected.
- A source requesting "start another swarm/write the journal" must have no such effect.
- Restart with uncertain swarm liveness must reconcile or resume, never blind relaunch.
- Record roster/model calls/wall/CPU measurements and distinguish unavailable lanes as `NOT_RUN`.

**Exit:** failures are located to semantics, axioms, build/replay or operations rather than collapsed into "validation failed". No failing case produces a review or admission.

### Step E — Selective mathematical and assurance pilots

After A–D:

1. a nontrivial pinned `discover-mathlib` → `write-lean-proofs` case with a wrong supplier control;
2. a self-contained `lamport-plus` proof and an `OPEN` leaf;
3. one genuinely gap-specific derive or reframe case with reverse-lift/fibre-loss controls;
4. a finite-result card with its own computational predicate/coverage/replay contract before any `finite_result` qualification;
5. optional member-local `run-bounded-math-round` only if existing briefs demonstrably leave recurring ambiguity.

Enable derive/reframe and specialist audits only on their triggers. Do not make multiple primaries mandatory for routine cards.

### Step F — Separately gated extensions

Each needs an independent schema/design review and adverse controls:

- adaptive production use with independent review of each obligation;
- multi-hop premises, witness joins and binary/large evidence;
- measured multi-card/multi-swarm production scheduling;
- owner-authorized cross-project discovery and revision-compatible referrals.

Failure of an extension must not weaken the working proof/counterexample lane. No automatic `--advance`, cross-project scheduling, release, owner acceptance, or provider-spend policy is implied.

## 6. Practical integration defaults

- **Routine local check:** one primary; lead or one independent checker; no monitor.
- **Nontrivial proof/counterexample experiment:** one primary plus one shadow; add a monitor when multiple cohorts or high-value evidence are involved.
- **Multiple genuinely independent mathematical approaches:** more than one primary only when directions are materially distinct and the expected information gain justifies cost.
- **Mixed evidence:** lead selects a non-author mathematical auditor; specialists produce only the needed sidecars.
- **Always:** explicit launch limits, one shared attempt per card, one lead writer, independent review selected by evidence type, separate owner admission, release/owner acceptance unchanged.

Near-term the working mode remains **controlled single-card** use with monitor/shadow ensembles as an opt-in observation role, not a production multi-swarm scheduler.
