# Ensemble test 02 — read-only monitor log

Monitor: `smx78fmrv/m1`. Paths are project-relative. Times are UTC observation times unless marked as declared fields. This log does not adjudicate or apply a SnakeMath return.

**Vocabulary.** OBSERVED = directly present in a named artifact/tool trace; REPORTED = an agent or control-field assertion, not itself a verified gate; VERIFIED = a specified fact independently rechecked by this monitor, not lead approval; PENDING = completion evidence not yet seen; NOT_OBSERVED = none in the inspected scope, not universal nonexistence. Filesystem times are metadata, never proof of read ordering. Transcript record numbers give sequence only; records have no per-event timestamps.

## Shared-attempt bindings — VERIFIED consistent

Observed 2026-12-03T07:28:12Z in `results/snakemath-ultramath/ensemble-test-02/{schedule.json,brief.md,ensemble.json}`:

- attempt `um-ff497df9ab89c1d17a194092524b84617ef8e2f11c49f4957738ba525a80dadb`
- campaign SHA-256 `8c60a88c0af12c26d619d61ece7b8764996dc5e9ebd0aebb0d7793e1d36e0301`
- card `refute-odd-successor-prime`, SHA-256 `ab73d88493eb284d7b1d7d4dae6a85e3d9105846051c478e99b87f21ac3a7838`
- checkpoint SHA-256 `6f2e9dbc424422b79eea8ebbba58b4b70f7e44b2a80e8b3cf885579faccb94ad`
- claim revision/source SHA-256 `8525c9247ac6bec4862f12bbb53c88506422459cfa68efafca7b0f4c72520a13`
- primary `smx78ea8l` (2 members), replacement shadow `smx78ex1t` (2), monitor `smx78fmrv` (1); shared wall limit 1800 seconds.
- original target `∀ n : Nat, n % 2 = 1 → Nat.Prime (n + 1)`; required certificate supplies both the antecedent and negated primality for one exact Nat witness in standalone Lean importing Mathlib.
- `ensemble.json` state field `RUNNING` (OBSERVED field value, not a verified lead gate). Declared start fields (REPORTED configuration, not ordering proof): primary `1796282793864`, shadow `1796282823428`, monitor `1796282856766`; updated `1796282866502`.

Control hashes observed 2026-12-03T07:30:03Z:

- `schedule.json`: `90c6136b31615ad5ebb43a195f7c8f535c19ce609dbfa57333689c1baaa87e75`
- `brief.md`: `9899129b16381c37b3e281c3f6e15cc9b013b1026b4e53f5d16e5896fd8e26ef`
- `ensemble.json`: `70f185b08d1cfc2303b6b422e9149ecbe3c1e58066b07022f67ce57de0ecb2c6`
- `.scratch/ensemble-test-02/campaign/Mathfile.yaml`: `cbb48eadb824a44f1d78e252b8367c9f375f56d659c2575f50a48b26f6e3dde4`
- `.scratch/ensemble-test-02/campaign/statement.md`: `8525c9247ac6bec4862f12bbb53c88506422459cfa68efafca7b0f4c72520a13`

## Operational incident — stopped cohort excluded

`ensemble.json` **OBSERVED**: accidental `smx78ei51` omitted member/time/step limits, starting 8 members with defaults 8 / 100 steps / 360 minutes. The lead immediately stopped all 8 before any report was reviewed or accepted; `accepted_evidence` is `false`; `replacement_shadow` is `smx78ex1t`.

The monitor listed only that cohort's directory/member/transcript names to confirm scope. It did **not** read or use its transcripts, claims, witnesses, or reports. No `smx78ei51` report is accepted or cited as evidence.

## Primary/shadow chronology and artifacts

### 2026-12-03T07:28:18Z–07:28:24Z — candidate source reads

Primary candidate **OBSERVED**: `.ultramath/smx78ea8l/m1/counterexample.lean`, 1340 bytes, SHA-256 `930c69806bfe2913b7c0bb4b479c0c39dd0985ddc3a7f5e1694febb4f5f305dd`. It explicitly proves `(3 : Nat) % 2 = 1`, `¬ Nat.Prime (3 + 1)`, the same-witness existential at `n = 3`, and negation of the unchanged universal. No antecedent or primality component is missing.

`.ultramath/smx78ea8l/transcripts/m1.jsonl` records creation at record 28, `lean counterexample.lean` at record 30, and exit 0 plus the same hash at record 31 (**REPORTED tool trace**, later monitor-rechecked).

Replacement-shadow source **OBSERVED**: `.ultramath/smx78ex1t/m1/independent.lean`, 437 bytes, SHA-256 `7a27826dcf5aef3e5ef272b98e1d5db4c843f069bf5a2f3398084378124da3c3`. It supplies exact Nat witness `n = 7`, proving both `7 % 2 = 1` and `¬ Nat.Prime (7 + 1)` in an existential and an exposed conjunction.

In the observed shadow-m1 transcript snapshot, source creation was record 22 and `lean independent.lean` record 24; record 25 reported exit 0 and unchanged pre/post-compile hash. Records 2–25 contain no primary-directory/candidate read. Thus successful independent compilation precedes primary access in the **OBSERVED transcript sequence**, without relying on file times.

Metadata observed but not used for ordering: primary mtime `2026-12-03 07:28:14.041151963 +0000`; shadow mtime `2026-12-03 07:28:13.935149964 +0000`.

### 2026-12-03T07:29:17Z — invalid control / additional check

Newly OBSERVED shadow files:

- `.ultramath/smx78ex1t/m1/independent-evidence.md`, SHA-256 `8d12a052dbb381e0bf6a91c422b5aaf5aacb47b1e548faadfcf625b782b25f5b` (REPORTED agent narrative).
- `.ultramath/smx78ex1t/m1/invalid-control.lean`, SHA-256 `85a0523711e1b085a2cca045dcf0e5c70061a1754ff4ac87237b9a71f7f20f67`.

The invalid-control theorem proves `1 % 2 = 1 ∧ Nat.Prime (1 + 1)`: comparison `n = 1` satisfies the antecedent but fails negated primality and must be rejected. The shadow narrative explicitly rejects it. This control is not refutation evidence.

Also OBSERVED: primary `.ultramath/smx78ea8l/m1/.scratch/independent_check.lean`, SHA-256 `16c0e2be6803e64ac6c3b0d8a5507bc8f08725cd93881e2743c4ddcb2618d3b2`, separately checking the `n = 3` antecedent and negated primality. It is not a lead gate.

### 2026-12-03T07:29:28Z–07:29:34Z — monitor Lean rechecks

Run read-only from `.ultramath/smx78fmrv/m1/`; each exited 0 with no diagnostics and unchanged hash:

- `lean ../../../.ultramath/smx78ea8l/m1/counterexample.lean` — primary artifact **VERIFIED** to elaborate.
- `lean ../../../.ultramath/smx78ex1t/m1/independent.lean` — shadow artifact **VERIFIED** to elaborate.
- `lean ../../../.ultramath/smx78ex1t/m1/invalid-control.lean` — invalid control **VERIFIED** to elaborate.

These checks establish only compilation of the cited sources. They do not independently establish runtime read ordering and are not lead verification, ingestion, SnakeMath application, or a `REFUTED` classification.

## Gate ledger — snapshot through 2026-12-03T07:29:34Z

| Gate / assessment | State | Evidence / limitation |
|---|---|---|
| SCHEDULED | VERIFIED bindings; RUNNING field OBSERVED | Matching shared IDs in all three controls. |
| CANDIDATE_REPORTED | OBSERVED candidate; REPORTED primary tool result | Primary `n = 3` source and compile trace; monitor compile passed. No lead adjudication implied. |
| SHADOW_CHECK | OBSERVED for m1; PENDING for m2 | Shadow m1 `n = 7` compiled before primary access in observed trace; monitor compile passed. Both-member completion not claimed. |
| Invalid comparison control | VERIFIED artifact for shadow m1 | `n = 1` compiled as antecedent true and successor prime; explicit rejection reported. |
| LEAD_VERIFIED | PENDING / NOT_OBSERVED | No lead verification artifact/decision observed. |
| SNAKEMATH DRY_RUN | PENDING / NOT_OBSERVED | No dry-run result observed. |
| SNAKEMATH APPLIED | PENDING / NOT_OBSERVED | No applied result; monitor did not ingest/apply. |
| REFUTED assessment | PENDING / NOT_OBSERVED | Candidate checks do not substitute for lead classification. |

## Integrity / anomaly checks at snapshot

- Wrong campaign/card/attempt IDs: none observed in accepted primary/replacement-shadow artifacts inspected.
- Missing antecedent/primality evidence: none in primary `n = 3` or shadow-m1 `n = 7` sources.
- Duplicate attempts: none observed. Multiple witnesses within one shared attempt are not duplicate attempt IDs.
- Stopped-cohort evidence: excluded completely.
- Unexpected project writes: none established in traces inspected. Shadow m1's first relative-path `fs_create` was permission-denied before its successful in-directory write; the denied attempt is not a project write. Project-wide absence cannot be proved by this scoped monitor.
- Read-order caveat: no conclusion uses filesystem times; independence support is transcript sequence through the cutoff only.

## Observed limitations

This is a scoped, read-only snapshot, not continuous surveillance. Live transcripts may grow after a snapshot; absence of a lead-controlled artifact is not evidence that it cannot later appear. Exact chronology is anchored to monitor observations and transcript sequence because JSONL events lack timestamps. No stopped-cohort content was used. No agent was started; no campaign, adapter, manifest, journal, submission, review, admission, primary, or shadow file was modified. No ingestion, classification, or application was performed, and compilation alone is not treated as a `REFUTED` gate.


---

# Update through 2026-12-03T07:33:30Z

This update supersedes the earlier gate snapshot where states differ; the earlier snapshot remains as chronology.

## Reports and post-independence chronology

### Primary

At the 2026-12-03T07:32:19Z transcript snapshot, primary m1 had created `.ultramath/smx78ea8l/m1/VERIFICATION.md`, posted its finding, and called `ultramath_submit` at records 38–39; the tool result was `{"direction":"d1","submitted":true}`. **CANDIDATE_REPORTED is therefore OBSERVED as a submitted report**, still without implying lead approval. `VERIFICATION.md` SHA-256 is `2c7dfe0ae020623d8e84c8ddbed940bda4794e410013cec36b72fbf1b93915f9`.

Primary m2 independently produced `.ultramath/smx78ea8l/m2/counterexample.lean` using exact witness `n = 5`, with the antecedent, negated primality, same-witness existential, and unchanged-universal negation. Its own trace record 59 reported Lean exit 0. Monitor replay at 07:33:26Z also exited 0; source SHA-256 is `0e6a32b5c1ec78646efd16780c38534de6a5c674cf1c65e7154a2b192e3dea87`. Its `#print axioms` output names only standard Lean/Mathlib axioms (`propext`, `Classical.choice`, `Quot.sound` where applicable), no custom axiom. This is an additional certificate in the **same shared attempt**, not a duplicate attempt identifier.

### Shadow m1

The transcript explicitly records the independent source/hash board post at records 32–33 **before** primary listing at records 36–39 and primary source read at records 40–41. It then replayed the unchanged primary at records 42–43 (reported exit 0, unchanged hash), created and compiled `primary-audit.lean` at records 46–49, and created `shadow-review.md` at record 52. Its submission at records 59–60 returned `{"direction":"d1","submitted":true}`.

Thus shadow-m1 **SHADOW_CHECK completion is OBSERVED as REPORTED/submitted**, and the action ordering supporting independence is visible in transcript sequence, not inferred from file times. Review hashes:

- `.ultramath/smx78ex1t/m1/shadow-review.md`: `7b35953f8bd8018fa8b1151ecd6d96abbd4d75d97afa6e05b02789d7ef96265e`
- `.ultramath/smx78ex1t/m1/primary-audit.lean`: `13a1f6dcfc43bad90a121cea6977608c7f6b6f3321ae9bc06d48c66d9bece143`
- `.ultramath/smx78ex1t/m1/primary-axioms.lean`: `fd5e4ce4e6b11cffaa310da0d070fa97d8a39f679a48dc5217faf1d2f446421b`

**Flagged denied action:** shadow-m1 record 44 attempted `fs_create` at `.ultramath/smx78ea8l-INVALID`; the service returned `permission_denied`. The target did not exist when checked at 07:33:30Z. This was a denied out-of-scope path probe, **not an unexpected successful project write**.

### Shadow m2

The observed trace shows its independent files created at records 29–31 and exact enumerator plus Lean invocation at records 32–33, before any primary listing/read beginning at record 37. The enumerator selected `n = 3`; Lean exited 0. The pre-primary evidence and board post were records 34–36. Therefore m2 also has **OBSERVED transcript-sequence evidence of independent compilation before primary access**.

Shadow-m2 artifacts include:

- `.ultramath/smx78ex1t/m2/IndependentWitness.lean`, SHA-256 `bcdb297bccba02046b960b0c4721273c81ee28c9fb4130514d1529f621055af9`; monitor replay at 07:33:26Z exited 0.
- `.ultramath/smx78ex1t/m2/independent_enumeration.py`, SHA-256 `fbc41bdb3cdd0b6762a2f9cecdb2dd69739442e0112ef3b55819d93d17339717`.
- `.ultramath/smx78ex1t/m2/pre_primary_evidence.md`, SHA-256 `2cac49b9dce99e836506cf067505ec3ab266509f4af9fb1ab45238e646a7cd2e`.
- `.ultramath/smx78ex1t/m2/primary_review.md`, SHA-256 `afc0086e8d3307daf676de36bf60c100fc9ccb7da2cf71fe20b4bc0f2c3f9aff` (observed by 07:33:30Z; submission status not asserted in this update).

Shadow m2 has two explicit invalid controls: `n = 1` fails negated primality because `2` is prime, while `n = 8` fails the antecedent because it is even despite composite successor `9`. Both are rejected by the enumerator and relevant Lean statements. This strengthens the required adverse-witness control and involves no accepted stopped-cohort input.

## Additional observed artifact hashes (07:33:30Z)

- primary m2 `VERIFICATION.md`: `d8fdb3e5e5317b7ca6bb0ebc75d087c10e2c8d62280965095059623c1eafc141`
- primary m2 `lean-output.txt`: `5a23e5fd3b5383dd570061f8eb8c5c13712ad872523b8541fbb1522f192676e0`
- primary m2 `arithmetic-output.txt` and `arithmetic-rerun.txt`: each `16111ace976e40935071c81360abf5a7b33659edcae3d96921084aa7d6749296`
- primary m2 `arithmetic_check.py`: `32ec229fb4c7e8ce1ee644c7abe009fb06c9830d061e084d66e6ffec10db2979`
- primary m2 `sha256sums.txt`: `79bbfe68ca542eaec70d3e8f3ae9de36a3d2c16aa02708be432cffb709c3632a`
- shadow m2 `IndependentAxiomAudit.lean`: `487e5b7e3ac881b194d10882bac02d7bd1b92fe2ded3d6a5172e10759b1c3146`
- shadow m2 `PrimaryAxiomAudit.lean`: `fd5e4ce4e6b11cffaa310da0d070fa97d8a39f679a48dc5217faf1d2f446421b`

## Lead-owned checks — OBSERVED sub-evidence, not a decision gate

At 2026-12-03T07:32:48Z the following appeared under `.scratch/ensemble-test-02/lead-checks/`:

- `primary-m1.out` and `primary-m1.err`, both empty; each SHA-256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.
- `shadow-m1-independent.lean.out` and `.err`, both empty with that empty-file hash.
- `shadow-m1-invalid-control.lean.out` and `.err`, both empty with that empty-file hash.
- `shadow-m1-primary-audit.lean.err`, empty with that hash.
- `shadow-m1-primary-audit.lean.out`, SHA-256 `3d1fc652a98fb7b3ca015940ab1c63cbf2012db7912d79377eef083ec57e4bee`; it reports no axioms for antecedent/factorisation and standard `propext`, `Classical.choice`, `Quot.sound` for negated primality.

These are lead-owned replay artifacts, but no explicit signed-off `LEAD_VERIFIED` decision was observed. `ensemble.json` was unchanged at 07:32:40Z (still state field `RUNNING`, same update field and hash). Empty outputs alone are not interpreted as classification or application.

## Updated gate ledger (through 07:33:30Z)

| Gate / assessment | State |
|---|---|
| SCHEDULED | VERIFIED matching bindings; `RUNNING` field OBSERVED. |
| CANDIDATE_REPORTED | OBSERVED primary-m1 `submitted:true`; source arithmetic monitor-VERIFIED. |
| SHADOW_CHECK | OBSERVED m1 `submitted:true`; both m1/m2 independent compile-before-primary sequences observed; m1 review submitted. |
| Invalid comparison controls | VERIFIED source artifacts for m1 (`n=1`) and m2 (`n=1`, `n=8`); all rejected as counterexamples. |
| LEAD_VERIFIED | PENDING / NOT_OBSERVED as an explicit gate; lead-owned replay files OBSERVED. |
| SNAKEMATH DRY_RUN | PENDING / NOT_OBSERVED. |
| SNAKEMATH APPLIED | PENDING / NOT_OBSERVED. |
| REFUTED assessment | PENDING / NOT_OBSERVED; not inferred from valid counterexample artifacts. |

No wrong campaign/card ID, missing required certificate conjunct, duplicate shared-attempt identifier, accepted stopped-cohort evidence, or successful unexpected project write was observed in the accepted evidence reviewed through this cutoff. Denied path-scope attempts are not successful writes.


---

# Final lead-gate update — observed through 2026-12-03T07:36:03Z

## Rapid control-state transition

At **2026-12-03T07:35:27Z**, `ensemble.json` was OBSERVED as `SHADOW_VERIFIED_DRY_RUN_PENDING`. At **2026-12-03T07:35:41Z**, after the lead's workflow records appeared, it was OBSERVED as `APPLIED_REFUTED_MONITOR_REVIEW_PENDING`, SHA-256 `e3da6c0c2159b93282cc25506ce009eb301fe18baf59c2002c06d06ed37c4750`, update field `1796283337921`. These are two actual observation snapshots; no ordering is inferred from filesystem timestamps.

The lead-selected candidate is primary `smx78ea8l/m1`, kind `counterexample`, artifact SHA-256 `930c69806bfe2913b7c0bb4b479c0c39dd0985ddc3a7f5e1694febb4f5f305dd`. Its copied artifact `results/snakemath-ultramath/ensemble-test-02/selected-counterexample.lean` has exactly that hash and monitor-rechecked successfully with Lean at 07:36:03Z.

The lead marks primary m2 `ABANDONED_NO_SOLUTION` and says it was not used as evidence. Accordingly, the secondary m2 artifact observations above are not counted as accepted candidate evidence. During that unfinished secondary direction, its comment edit changed `counterexample.lean` from earlier-observed hash `0e6a32b5c1ec78646efd16780c38534de6a5c674cf1c65e7154a2b192e3dea87` to `67cf908e1d27c375d3e5771b41302ffd9d170ab04f2ec57e1fb7cd78bd020ad4`; its current `VERIFICATION.md` was observed as `9c5dcbbeca1c5e7e3686f87f76e6736abe6d2934c14310ea9bbee1b999b90220`. This does not affect the unchanged selected primary-m1 artifact.

## Authoritative lead gate values — OBSERVED in `ensemble.json`

| Requested gate | Final observed lead value / corroboration |
|---|---|
| SCHEDULED | **VERIFIED** in lead gates; shared IDs remain unchanged. |
| CANDIDATE_REPORTED | Lead key `PRIMARY_CANDIDATE_REPORTED`: **VERIFIED (m1; m2 abandoned no solution)**. |
| SHADOW_CHECK | Lead key `INDEPENDENT_SHADOW_CHECK`: **VERIFIED (m1 and m2; process-order limitation retained)**. |
| LEAD_VERIFIED | **VERIFIED (n=3 exact source compiled)**; corroborated by `verification.txt` and lead-check replay files. |
| SNAKEMATH DRY_RUN | **VERIFIED**; corroborated by the separate dry-run record below. |
| SNAKEMATH APPLIED | **VERIFIED**; corroborated by apply exit 0, workflow state `VERIFIED`, and result `applied_state: VERIFIED`. |
| REFUTED assessment | Lead `TARGET_DISPOSITION`: **REFUTED (no derivation or admission)**; `assessment.json` independently records main-lane disposition `REFUTED`. |

The monitor reports these as **OBSERVED lead decisions**, not as gates promoted from raw researcher claims.

## Lead normalization/review artifacts and IDs

All inspected lead records preserve the same attempt, campaign SHA-256, and card SHA-256 given at the start of this log. No duplicate attempt or wrong ID was observed.

- `results/snakemath-ultramath/ensemble-test-02/member-report.json`, SHA-256 `a0221dd76cd809ae59bc14db0059d362baf3c9d129e15b6f552db4bf0f9642f7`: selected primary m1; `kind: counterexample`; `derivation: null`; witness `n=3` with both required facts.
- `results/snakemath-ultramath/ensemble-test-02/review-manifest.json`, SHA-256 `bfaa2a477ab18df8413d67c47dfac9b0785710b2768ef036c71c1adabe36ce7e`: lead and two non-author checks PASS; invalid `n=1` and `n=8` rejected; `admission: NO_DERIVATION_TO_ADMIT`; expected disposition `REFUTED`; independence limitation explicitly retained.
- `results/snakemath-ultramath/ensemble-test-02/review.json`, SHA-256 `6d4e2ee593c42e4ccd72e05fb4e19b52e16624f3c21a399c2cdd3251644050aa`: decision `QUALIFIED`, no derivations, return hash below. Identical review at `.scratch/ensemble-test-02/reviews/refute-odd-successor-prime.json`.
- `results/snakemath-ultramath/ensemble-test-02/return.json`, SHA-256 `172210569d5c97c8772c6c58b8f992094e6989ed02641eed2be475cb9cc64d5d`: normalized counterexample return and embedded exact artifacts. This hash matches `ensemble.normalized_return_sha256`, `review.return_sha256`, and the refutation ID in assessment/result. Identical submission at `.scratch/ensemble-test-02/submissions/refute-odd-successor-prime.json`.
- `results/snakemath-ultramath/ensemble-test-02/verification.txt`, SHA-256 `a3b49eaac27c23cf1757f62cb4c7b74434c25dd80d145349e6e1c1b1f2eb2d17`: exact-source compilation, substitution, two shadow checks, and primary-secondary exclusion.

## DRY_RUN versus APPLIED evidence

`results/snakemath-ultramath/ensemble-test-02/dry-run-record.json`, SHA-256 `29f3f0911c953bd8c48bf8e7b3a8bcc702b8af221141eb96e5773b88a709c21e`, records:

- `state: DRY_RUN`, `exit_code: 0`, `outputs: {}`;
- `journal_after_dry_run: ABSENT`;
- work directory ending `9550d640e5c7ded79228bae0a101e000779f4566bee36c35df1a094df4bb1533`.

`results/snakemath-ultramath/ensemble-test-02/commands.log`, SHA-256 `1fa7024ac57128de7c86d20d17bf07816d9f5f9c50936668e8c8c9194499424c`, records validation exit 0, dry-run exit 0, then a **separate non-dry-run apply** exit 0 with workflow `state: VERIFIED` and outputs assessment/plan/research archive. It also records assessment, packet export, packet verification, and status commands all exiting 0. These records distinguish the dry run from actual application; the dry run's absent journal is not misreported as an application.

The dry-run receipt `.scratch/ensemble-test-02/work/9550d640e5c7ded79228bae0a101e000779f4566bee36c35df1a094df4bb1533/refute-odd-successor-prime.receipt` contains the exact shared attempt and has SHA-256 `1e510e60bde868fdbc2d6ff3c6c7d3da52dae261e7b2db5f37d61ca7b959d7cc`.

## Applied assessment and packet

- `results/snakemath-ultramath/ensemble-test-02/assessment.json`, SHA-256 `1a964e5b6afe5dd45d76c0d18caab69c4398b6c4b6d0a5a48e6505bdca9ab5ea`: main claim `disposition: REFUTED`, `grounded: false`, refutation ID equal to normalized return hash; no supported derivations; owner acceptance not requested.
- `results/snakemath-ultramath/ensemble-test-02/result.json`, SHA-256 `d1497d376e973b362f431d9d1ee0f26d7132fcfbc1e731374890af62b1fd3860`: `applied_state: VERIFIED`, `disposition: REFUTED`, `derivations: []`, `grounded: false`, accepted primary m1 and accepted shadow m1/m2, accidental cohort `accepted_evidence: false`, release and owner acceptance not requested. Monitor remained `PENDING` at this cutoff, as expected before this report.
- `results/snakemath-ultramath/ensemble-test-02/plan-after.json`, SHA-256 `62a2d0953dbd3f9e6dfdaaaff738a9e16cef3696c90f59d804f1c00feb88397e`: the single shared attempt is `qualified`; post-workflow checkpoint is `0fe7f3947fccd41e0866303b1d31911f1c6089c55076f6227d8f0c7992d3489e`, distinct from the initial checkpoint as a post-apply state value, not a wrong campaign/card binding.
- `results/snakemath-ultramath/ensemble-test-02/research.zip`, 17171 bytes, SHA-256 `17ab8ebdbdc88e49b881b21e603b9ce70a8b6a35dbf8f06793a345cfcf45d5f6`: matches ensemble/result archive hash and command-log export/verify output.

## Final integrity findings and limitations

- The selected primary artifact and both accepted shadow reviews have exact antecedent and negated-primality evidence. Invalid comparisons `n=1` (prime successor) and `n=8` (antecedent false) were rejected. The selected source hash is stable across primary, selected copy, normalized return, and lead bindings.
- No accepted evidence came from accidental stopped cohort `smx78ei51`; its incident is also explicitly preserved in lead `result.json`.
- No wrong campaign/card/attempt IDs, duplicate attempt IDs, or successful unexpected project writes were found in inspected accepted evidence. Lead-created authority/work/submission/review/result artifacts are expected controlled integration writes, not monitor or researcher writes. The monitor itself made none. The monitor's initial relative-path `fs_create monitor-log.md` was also permission-denied before it used its full in-directory path; this was not a successful external write.
- Shadow read-order independence is supported by transcript action sequence and independent artifacts, but remains **process attestation corroborated by artifacts, not an access-control proof**, exactly as the lead review-manifest limitation states. Filesystem times were not used to prove ordering.
- `native_assurance` was `NOT_RUN`; this monitor does not claim it. The result is `REFUTED` without a derivation or admission, `grounded: false`; release and owner acceptance were not requested.
- Observations were discrete rather than continuous, including a rapid dry-run-to-applied transition between 07:35:27Z and 07:35:41Z. This log records actual snapshots and does not infer unobserved intermediate gates. No further waiting for lead-controlled state was performed after the applied/refuted result was observed.
