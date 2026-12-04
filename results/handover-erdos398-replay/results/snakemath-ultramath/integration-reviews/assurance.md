# Assurance-skill integration review

**Scope:** `audit-mathematical-claim`, `audit-computational-evidence`, and `audit-lean-correspondence`, reviewed against the existing SnakeMath/Ultramath prototype. This is planning only. I read the cited sources and the recorded test/live artifacts; I did **not** rerun tests, execute the proposed acceptance checks, or contact external services.

## Recommendation

Adopt all three as **selective, non-author reviewer workflows**, not as always-on gates and not as agent-scheduling logic. They fill different gaps in the current prototype:

| Skill | Integrate when | Primary caller | Do not use it for |
|---|---|---|---|
| `audit-mathematical-claim` | Human-written proofs, disputed inference steps, or synthesis across evidence types | Ultramath lead requests it; a non-author reviewer performs it | Discovering a proof, copyediting, or turning the lead's synthesis of peer reports into another independent review |
| `audit-computational-evidence` | A `finite_result`, sieve/enumeration, exact certificate, or bounded-to-general reduction is load-bearing | Non-author reviewer, coordinated by the lead; SnakeMath supplies only deterministic records/checks | Generic software test selection, benchmarks, or extrapolating a successful finite run to a broader theorem |
| `audit-lean-correspondence` | A Lean declaration is evidence for a paper/natural-language target, or semantics/axioms/replay are disputed | Non-author reviewer, coordinated by the lead; the lead may separately run a mechanical checker | Routine tactic completion, or treating compilation/clean axioms as semantic correspondence or release certification |

A producing member may use any of these for self-checking, but that output remains a candidate and `SELF_REVIEW`; it cannot qualify a return. SnakeMath must not invoke these agent workflows, and no Snakemake rule may start an agent. The Ultramath lead remains the sole swarm lifecycle owner and sole SnakeMath journal/review writer. Reviewer reports are evidence for the lead's separate `adapter.py review` decision, never admissions.

## Why these add capability

The prototype already binds campaign/card/attempt identities, artifact hashes and UTF-8 bytes; rejects late/stale/tampered reports and qualified self-review; creates a separate return-bound review; and keeps admission separate (`results/snakemath-ultramath/DESIGN.md` §§2–3, 5; `adapter.py`, `normalize_report` and `make_review`). Those are essential integrity checks, but JSON Schema validation and successful compilation do not establish mathematical semantics. The assurance skills supply that missing review discipline.

The recorded live control is narrower than a general assurance result: `live-test/verification.txt` records unchanged-source Lean compilation, version and hashes, while `live-test/review.json` says the simple theorem statement was checked. It contains no general claim-to-declaration crosswalk, axiom-policy result, computational-coverage argument, or reviewer-independence protocol. The report's 11 passing tests establish the tested plumbing; they do not supply those semantic guarantees.

### 1. `audit-mathematical-claim`

**Integration role.** Independent audit of the exact target/revision and its load-bearing implications. It is the generalist for textual proofs and the synthesizer for genuinely mixed human/formal/computational evidence. The skill explicitly separates valid mathematics, a defective proof, a refuted claim, missing evidence, and an incomplete review (`.skill/audit-mathematical-claim/SKILL.md`, Procedure and Outputs).

**When it adds value.** Use it when the Ultramath judge needs more than artifact completeness or a checker exit code: hidden premises, quantifier order, inference direction, case coverage, projection/reconstruction, or compatibility across sources. A narrow Lean or computation question can go directly to its specialist; this skill is not a prerequisite. For a single-source textual proof, it can be used directly in the first rollout wave.

**Required inputs.** Frozen card and original claim/revision; exact normalized return and `return_sha256`; all cited artifact bytes/hashes and reviewed derivation IDs; assumptions, domains, quantifiers and definitions; candidate author and actual reviewer identity/independence; selected sources; authorized checks, effects, budget and review depth. Review the original before considering any separately labelled repair.

**Required outputs.** A reviewer-owned UTF-8 audit sidecar containing target/return/source identities, authorship and independence basis, argument/dependency trace, located findings and supporting evidence, checks actually performed, unverified obligations, a bounded verdict, and the smallest next action. Keep repaired/revised targets distinct. The lead cites the sidecar path and SHA-256 in the SnakeMath review's `findings` text and makes the separate qualification decision.

**Proposed next-step acceptance check (not run).** On controlled single-source fixtures, require a non-author reviewer to (a) catch a quantifier-order or hidden-premise defect in an otherwise plausible proof, (b) preserve independently valid branches rather than rejecting the whole target, and (c) accept a legitimate alternative proof with its bridge checked. A lead merely synthesizing two member reports must be labelled non-independent and must not qualify the textual proof. Verify that the reviewed return hash and derivation IDs match, rejected derivations are omitted by `make_review`, no admission is created, and release/owner acceptance remain `NOT_REQUESTED`.

### 2. `audit-computational-evidence`

**Integration role.** Audit the chain **mathematical target → required predicate/reduction → implemented predicate/checker → actual domain coverage → completed run/provenance → scoped mathematical conclusion**. It does not treat a return code or survivor count as the theorem (`.skill/audit-computational-evidence/SKILL.md`; `references/predicate-and-coverage.md`).

**When it adds value.** The adapter currently prevents a `finite_result` from directly grounding a universal claim, but does not check predicate necessity/sufficiency, endpoint and exceptional-case coverage, missed shards, stopping rules, checker soundness, or whether a receipt is current. Use this skill whenever those issues are load-bearing. Source-only review is valid when execution is unauthorized or unavailable; the dependent replay/check layer then remains incomplete.

**Required inputs.** Exact target/revision and return hash; mathematical reduction and claimed bounds/domain; source, input and checker bytes/hashes; dependency/tool versions; commands, logs, outputs and return codes when supplied; run status including skipped/failed/timeout work; derivation IDs; permitted replay/isolation and budget; producer/reviewer identities. Do not import another project's gates or authority.

**Required outputs.** Audit sidecar with artifact identities, predicate/reduction map, necessary/sufficient/equivalent relation and its proof or residual obligation, coverage and completion ledger, provenance/replay status, independent valid/invalid/boundary controls and actual results, layer-specific findings, scoped verdict and unresolved obligations. Historical or supplied logs must be labelled as such. A checker defect is not a refutation of the target theorem.

**Proposed next-step acceptance check (not run).** Use the skill's own countercontrols: (1) zero reporting period plus empty final mask → reject invalid period; (2) positive period plus empty input roster for a nonempty population → incomplete coverage; (3) positive period with every eligible phase checked and zero survivors → accept only the scoped exclusion if arithmetic also checks. Also require rejection of a deliberately wrong certificate, acceptance of a legitimate valid alternative, and preservation of nonzero/error/timeout outcomes. Confirm that no finite fixture directly grounds a universal lane and that qualification, if separately recommended, still requires the lead's review and independent admission.

**Current boundary.** Limit initial integration to reviewer inspection and UTF-8/textual evidence supported by the prototype. Do not claim support for arbitrary binary certificates, huge logs, or multi-artifact/joined derivations: v1 normalizes UTF-8 artifacts and deliberately supports leaf derivations only (`DESIGN.md` §§5.2, 9). Those need a separately designed artifact/schema version, not hidden adapter inference.

### 3. `audit-lean-correspondence`

**Integration role.** Independent four-layer review of (1) intended-target/declaration semantic correspondence, (2) transitive axioms under an explicit policy, (3) exact-source build/replay status, and (4) actual independent checks. These layers must be reported separately (`.skill/audit-lean-correspondence/SKILL.md`; `references/semantic-checks.md`).

**When it adds value.** Existing unchanged-byte compilation can establish that Lean accepted particular source; it does not by itself establish that the declaration means the frozen paper statement. Use this skill for coercions, binder order, implicit hypotheses, changed definitions/instances, vacuity, domain bridges, suspicious axioms, native evaluation, stale logs, or disputed replay. Do not require a full mathematical audit first.

**Required inputs.** Independently frozen intended claim and non-claims; exact normalized return and proof bytes/hash; declaration names and transitive load-bearing definitions/imports; source, toolchain and dependency revisions; elaborated statement and logs when available; axiom/assurance policy; permitted isolated build/replay commands and budget; author/checker/reviewer identities.

**Required outputs.** Claim-to-declaration crosswalk with explicit bridges/gaps; distinct semantic, axiom, build/replay and independent-review outcomes; exact commands and declaration scope only when actually run; observed-now versus supplied/historical evidence labels; missing evidence and smallest correction. A source-only review or absent Lean toolchain yields a conditional/incomplete result, never an invented kernel pass.

**Proposed next-step acceptance check (not run).** Use three matched fixtures: (a) compilable declaration with clean reported axioms but a semantic mismatch (for example an unbridged `Nat`/integer domain or truncated-subtraction change) must not qualify the original target; (b) a legitimate alternate formal representation with an independently checked bridge may pass only the scoped review; (c) a stale log or failed/empty axiom command must remain unverified, not clean. Require exact source/log/toolchain binding and actual transitive axiom output when execution is authorized. The separate Lean result remains a lead verification/review basis; it must not change SnakeMath `native_assurance` from `NOT_RUN`.

## Shared evidence and independence boundary

1. Normalize the selected candidate first, then give the reviewer the **exact immutable return** and original target. A board finding is never admitted merely because an auditor cites it; it must be reconstructed or checked against returned artifacts.
2. Store the audit as a sidecar bound to `return_sha256`, source/artifact hashes, reviewer, and derivation IDs. Do not append it to the returned artifact map afterward, which would change the return hash. Until a richer review schema exists, cite its path and digest in `findings`; the v1 review has no structured audit-artifact or independence fields. In v1, `make_review` either reviews every listed derivation or clears them all for `REJECTED`: a defect in any required derivation therefore rejects that return; independently valid branches remain audit findings/candidates, not a partially qualified review.
3. A reviewer must be non-author and independent of peer verdicts for the reasoning being claimed. A coordinator reading reports performs synthesis, not an additional independent review (`.skill/audit-mathematical-claim/references/handoffs.md`). A mechanical `INDEPENDENT_CHECK` and a textual `INDEPENDENT_REVIEW` must not be relabelled as one another.
4. Keep the sequence distinct: **Ultramath judge accepts a candidate → reviewer returns bounded audit evidence → lead creates a separate SnakeMath review → SnakeMath qualification mechanics → independent admission → separately owner-controlled release**. The audit may recommend; it cannot perform or collapse these steps.
5. Builds/replays happen only within existing authorization, supported isolation and budgets. Missing tools block only dependent checks. No skill may start swarms, alter schedules, edit campaign/journal/admission state, promote releases, or modify owner acceptance.

## Overlap and combinations to avoid

- **Do not run all three by default.** Pure textual proof: mathematical audit. Narrow computation/certificate: computational audit only. Narrow paper-to-Lean issue: Lean-correspondence audit only. Mixed evidence: one primary mathematical audit may consume specialist sidecars after checking target/revision and bridge compatibility.
- **Do not double-count composition as independence.** A mathematical auditor who only reads a specialist verdict is synthesizing it, not reproducing it. Multiple agreeing agents or checkers are not a quorum and do not repair a shared semantic gap.
- **Do not duplicate producer and reviewer.** Running the same audit checklist in the producing member does not create independent review; preserve it as useful `SELF_REVIEW` evidence only.
- **Do not substitute adjacent workflows.** The computational audit is not `select-code-tests` or `profile-hotspot`; Lean correspondence is not `write-lean-proofs`; mathematical audit is not `attack-mathematical-claim` or proof discovery. A deeper falsification task can be separately delegated by the lead, but is not automatically launched.
- **Do not weaken existing fail-closed checks.** Hash/binding/wall-time validation, exact-byte review, leaf/universal restrictions, rejected-review derivation clearing, and separate admission remain necessary even with a favorable audit.

## Dependency-ordered rollout waves

### Wave 1 — Manual, single-source review sidecars

Use existing roles and v1 records; no scheduler or schema change. Define the common sidecar fields, reviewer-independence declaration, trigger rules, and immutable-return handoff. Pilot mathematical audits on textual proofs and source-only Lean/computational reviews where relevant. **Exit:** for every controlled candidate, the sidecar identifies exact return/artifacts/derivations, real reviewer and independence, checks versus supplied evidence, scoped verdict and unresolved layers; self-review and lead synthesis negative controls cannot qualify; no journal/admission write occurs without the lead's explicit separate operation.

### Wave 2 — Authorized semantic/replay controls

Add independently authorized Lean axiom/build checks and computational checker/coverage replays, each on exact frozen bytes in isolated disposable destinations. Keep mathematical synthesis limited to reviewed, identity-matched inputs. **Exit:** all skill-specific countercontrols above pass; stale/mismatched evidence fails closed; valid alternatives are not falsely rejected; failed layers do not erase independently valid ones; audit sidecars remain hash-bound and reproducible. No automatic qualification or agent launch is introduced.

### Wave 3 — Selective composed review and production retention

Only after Waves 1–2, compose specialists under `audit-mathematical-claim` for mixed-evidence candidates and decide how sidecars are retained/exported. If structured audit linkage, non-UTF-8 artifacts, premises or witness joins are needed, specify and adversarially review a new schema/artifact version before use; do not overload v1. **Exit:** a controlled mixed-evidence return preserves revision/witness compatibility, recomputes affected reviews after revision, distinguishes qualification from admission, and leaves release and owner acceptance `NOT_REQUESTED` unless a separate owner process explicitly changes them.

**Not yet integrating:** automatic skill selection by Snakemake, review-triggered swarm creation, automatic journal/review/admission writes from audit output, binary/large-certificate ingestion, multi-hop derivation inference, or any release/owner-acceptance automation.
