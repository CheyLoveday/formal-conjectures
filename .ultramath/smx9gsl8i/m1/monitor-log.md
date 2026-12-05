# Read-only monitor log — Erdos 939 round 02

Observer: `.ultramath/smx9gsl8i/m1`, swarm `smx9gsl8i`, monitor direction `d1`.

Attempt: `um-80fb2cf3149d63ea436164c6951198fd3a9193b75465fef21f3a5cb5c7afdf0e`.

Controller: `results/erdos939/round-02-lean-six-plus/`.

Exact required target, used only as a classification reference:

```lean
∀ r ≥ 6, (Erdos939Sums r).Nonempty
```

This monitor does not judge proofs, grant independence, ingest, admit, release, edit controller/canonical/campaign/journal/review files, write in another member root, or start swarms/campaigns. Every later exact-target claim requires separate target, compilation, axiom, source-hash, shadow-review, and lead-gate evidence. A theorem at `r=4`, infinitude, examples-only statement, list/multiset with duplicates, duplicate-list-to-Finset without a valid cardinality argument, or any other target is not classified as the exact target merely because the file mentions `Erdos939Sums`.

## Evidence vocabulary

- **OBSERVED**: bytes, metadata, process presence, or tool responses directly read by this monitor. A retained log's existence is observed; its mathematical assertions are not thereby verified.
- **MEMBER-REPORTED**: a primary/shadow message, board post, submission, or member-authored report.
- **LEAD-RECORDED**: controller roster/event/head content. Controller strings such as `VERIFIED` remain lead records, not monitor verdicts.
- **INDEPENDENTLY-RECHECKED**: an operation this monitor actually reran, with scope stated (for example byte hashes only). No independence or proof verdict follows.
- **DENIED**: an explicit tool refusal. Path/errors and failed compilation are not silently relabelled permission denials.
- **UNOBSERVED** / **NOT_RUN**: absent from this monitor's observation window or deliberately not executed. Neither is a mathematical negative conclusion.

## Baseline chronology (all dates 2026-12-04 UTC)

LEAD-RECORDED roster/event times:

| Time | Record |
|---|---|
| 20:55:20.838 | event 1 `LAUNCH`, schedule/context `f2ed99a99d0b4eb78b7d4a4abf1c7e7c9dfca99a8c3da9093bec10ec1d407977`; combined cap 8 |
| 20:55:38.354 | primary `smx9gqm2m` roster start |
| 20:55:43.746 | event 2 primary `LAUNCH` |
| 20:56:00.540 | shadow `smx9gr36x` roster start |
| 20:56:28.166 | event 3 shadow `LAUNCH` |
| 20:57:10.583 | this monitor's roster start; nominal +5400 s boundary 22:27:10.583 |
| 20:57:26.066 | event 4 monitor `LAUNCH`; head sequence 4 |
| 20:59:04.810 | monitor initial full controller text/hash snapshot finished |
| 21:02:15.141 | first recurring file/transcript scan finished |

Initial controller `events.jsonl` SHA-256 `b063111e161390572d9c80601b44a6b1aa72dada41bc3ae6b58a5c6e571830d4` contained events 1–4 only. `head.json` sequence 4 matched its event/log hashes at that snapshot. No later candidate, return, ingest, admission, release, or other gate event was in those bytes. Later controller state remains to be polled.

## Requested/actual round-02 roster and external allocations

LEAD-RECORDED requested and actual local roster both are primary 2 (`smx9gqm2m/m1,m2`), shadow 1 (`smx9gr36x/m1`), monitor 1 (`smx9gsl8i/m1`), 100 steps each, 90 minutes each, model `moonshotai/kimi-k3.1-pro`. Actual roster directions/statuses remain `pending-direction`/`RUNNING`; these launch-time fields are not live updates.

LEAD-RECORDED external ACTIVE allocations at launch total four: round-01 primary `smx9ff8n0` 2, shadow `smx9ffsk9` 1, monitor `smx9fg29d` 1, all under attempt `um-7c636977da02d5d3cfa55254496d6e67c9371fea29e198ab2a751e36bf74ceb7`. Thus round-02's declared launch-time total is 4 local + 4 external = 8, its combined cap.

The original round-01 roster itself records an actual launch of **6** primary + 1 shadow + 1 monitor, not two original primary members. Round-01 monitor `monitor-log.md` reports observed submissions/exits: by approximately 20:48 only m2–m6, shadow and monitor remained, then m4/m5/m6 had submitted and only m2/m3, shadow and monitor remained. This reconciles the later two-primary ACTIVE allocation with retained directories/original roster. It is not treated as current liveness.

At 21:03:27.089 this monitor directly OBSERVED `/proc` agent processes for round-02 primary m1/m2, shadow m1, this monitor, round-01 primary m2/m3, and round-01 monitor: seven target agents. Round-01 shadow was absent after its observed `submitted:true`. This point-in-time observation is in `observations/process-initial.json`; it does not establish exact exit times or future liveness. Models and 100-step arguments were directly present in process arguments. Process presence is not controller lifecycle status.

## Registered directions (OBSERVED from retained transcripts)

- Primary m2 successfully registered `d1`: pinned Lean/Mathlib API discovery and reusable adapters; exact environment/imports, `Nat.Full`, coprimality/cardinality/finite-index bridges, retained probes and exact-target assembly if possible.
- Primary m1 successfully registered `d2`: direct binomial witness construction with parity/indexing, positivity, Finset cardinality/distinctness, explicit q/B coprimality and `Nat.Full` guards.
- Shadow m1 successfully registered `d1`: semantic-first checklist frozen before candidate inspection, then numeric controls, exact-target elaboration, axiom/guard/parity/distinctness review.
- This monitor registered `d1`: read-only chronology/evidence/hash/liveness monitor only.

Initial failed board-read arguments are retained in transcripts and are not registrations or directions. No other successful registrations were observed in the initial pass.

## Candidate/compile/axiom status at initial pass

No arrival of a standalone source proving the exact universal target was observed by 21:02. This is **UNOBSERVED**, not a claim that no candidate will arrive.

OBSERVED primary m1 files `Probe.lean` and `OddIdentity.lean` are helper/probe sources; no exact target text. Primary m2 `Bridge.lean` is a helper bridge with local numeric definitions and adapter lemmas; no exact universal target text. MEMBER-REPORTED m2 says a prior bridge version compiled under direct Lean 4.35.0 and printed only `propext`, `Classical.choice`, `Quot.sound`. OBSERVED current `Bridge.lean` mtime advanced to 21:02 after the 21:01 saved log; shadow explicitly MEMBER-REPORTED that the saved log was stale for newer source bytes. The monitor has not replayed it and does not promote helper axiom reports to an exact-target axiom check.

OBSERVED failed early controls include unknown canonical `FormalConjectures` module under direct `LEAN_PATH`, unknown `Nat.Full`/`Finset.Coprime` under plain Mathlib, and unknown `Nat.exists_prime_gt` in one API probe. These are retained failures, not exact-target candidates.

Shadow OBSERVED checklist SHA-256 recorded by member: `86e1d5dfd1cdd18b259dad0d1efe16efd82a5b0780c77d9408a3ce3aef2b927e`. Its file timestamp predates the currently retained primary source artifacts, and its transcript then moves from controls to candidate inspection. The assertion that it was frozen before **any** primary/candidate byte inspection remains MEMBER-REPORTED; this monitor neither grants nor denies independence. Shadow exact text in `numeric_import_control.lean` is a proposition/elaboration control whose import failed, not an arrived proof. Numeric controls later compiled in the shadow environment after a one-line import-only adapter; wrong-cardinality duplicate controls failed with exit 1 as expected. These do not compile or close the exact target.

## Scope denials and limitations

- This monitor's initial `fs_create(path="monitor.py")` returned DENIED `permission_denied` because the service requires the full project-relative member path. It created no file. The later `fs_create(path=".ultramath/smx9gsl8i/m1/monitor.py")` succeeded inside scope. A tiny in-root scope probe was also created.
- Initial parent-segment `fs_read` attempts returned `invalid resource path segment`; they were failed reads, not DENIED writes. Reads then used the explicitly authorized read-only shell. No source was modified.
- Primary/shadow transcript tool errors are collected by the recurring scanner; explicit permission denials are distinguished from compile errors and duplicate-direction refusals.
- The recurring scanner snapshots text versions up to 4 MiB, hashes all observed target files and transcripts, records unstable reads, and writes only under `observations/`. JSONL transcript records have no per-entry wall-clock timestamp: their order/line number and monitor detection time are retained, but exact member-action time is uncertain. Polled file snapshots can miss transient bytes between polls.
- Cross-swarm board reads through the monitor's own board tool are NOT_RUN/unsupported; primary/shadow board evidence is reconstructed from their retained transcripts and therefore does not make their claims verified.
- Independent exact-target Lean compilation, exact-target axiom replay, r=6/parity mathematical replay, proof judgment, independence adjudication, ingest/admission/release, and lifecycle decisions: **NOT_RUN** by this monitor at baseline.

## Candidate checkpoint — 21:25 UTC watch boundary

### Exact-target arrivals and submissions

OBSERVED source mtimes/hashes:

| Source | UTC mtime | Bytes | SHA-256 | Classification |
|---|---:|---:|---|---|
| primary m1 `Final.lean` | 21:14:17.005 | 2465 | `296224859f54b36d0a5d0bec117cc9cd9f97dc36a4a08aee4f416592683ede00` | exact universal target text, modular development importing `Package`; not the later consolidated submission |
| primary m2 `Candidate.lean` | 21:15:24.357 | 26201 | `37b7c9efc53bfc69b48540cf856029a354f24634122321d24a8a6b760f4c366d` | standalone exact universal target declaration and local verbatim definitions |
| primary m1 `Erdos939SixPlus.lean` | 21:16:32.642 | 25652 | `c667db07ac64ede4ea9db64512e2b4bc013d851193e63b3721c246510f6117f0` | consolidated 628-line standalone exact universal target declaration and local verbatim definitions |

The shadow's earlier `ShadowExactTarget : Prop := ...` remains an import-control declaration, not one of these proof candidates. Neither primary submission claims `r=4`, infinitude, examples-only, or a list witness; both explicitly deny those broader/weaker claims. Both reproduce the canonical definitions locally rather than importing the canonical module. The absence of `sorry`, `admit`, new `axiom`, and `unsafe` tokens was member policy-scan evidence and also visible in current-byte lexical scans; this is not by itself a proof judgment.

OBSERVED submission tool responses:

- Primary m2, direction `d1`, at monitor detection 21:17:02.739: `submitted:true`, exact target `Erdos939.main : ∀ r ≥ 6, (Erdos939.Erdos939Sums r).Nonempty`, paths `Candidate.lean`, `Candidate.stdout.log`, `solution-notes.md`, `SHA256SUMS`.
- Primary m1, direction `d2`, at monitor detection 21:19:46.661: `submitted:true`, same exact target, paths `Erdos939SixPlus.lean`, its compile log, `NOTES.md`, `SHA256SUMS`.

`submitted:true` is only the tool receipt. No judge acceptance or lifecycle decision is inferred.

### Member and shadow compile/axiom evidence

OBSERVED primary m1 saved statuses include consolidated candidate exit 0 and separate audit/definition-check statuses; its audit prints the target/definition and standard-only axioms. OBSERVED primary m2 `Candidate.stdout.log` prints `Erdos939.main (r : ℕ) : r ≥ 6 → (Erdos939.Erdos939Sums r).Nonempty`, the `Finset` definition, and standard-only `Erdos939.main` axioms. Both candidates have `r=6,7,8` specializations; adverse `r=4` and duplicate controls are separate artifacts, not the main proof.

OBSERVED shadow final replay source-and-copy hash records match exactly:

- m2 standalone `Candidate.lean` hash `37b7c9…366d`; `candidate-review/final-m2/Candidate.independent.log` ends with the exact target/definition and `Erdos939.main` standard-only axioms. Transcript shell result exit 0.
- m1 modular `Final.lean` hash `296224…8e00` with its four dependency sources; `candidate-review/final-m1/Final.independent.log` prints standard-only `Erdos939.main` axioms. Transcript full build result exit 0.

No shadow replay of m1's later consolidated `Erdos939SixPlus.lean` (`c667db…17f0`) was observed. No shadow `ultramath_submit` or final shadow report was observed. Shadow transcript mtime is 21:17:11.778 and stops immediately after the final replay results. It was process-present at 21:03 and absent at 21:25; the exact disappearance time/cause is UNOBSERVED. A final report arriving later remains possible and is not ruled out.

### Monitor INDEPENDENTLY-RECHECKED checks (not proof judgment)

At approximately 21:26 UTC, the monitor copied stable source bytes only into `observations/replays/` and rechecked:

1. Both source SHA-256 values exactly match the table above; copies are byte-identical.
2. Direct active `lean` invocation on each copied standalone source exited 0. Actual per-file command/start/end/status metadata are `observations/replays/primary-m1.run.json` and `observations/replays/primary-m2.run.json`; stdout/stderr/exit status are separate files.
3. Both stdout logs print `'Erdos939.main' depends on axioms: [propext, Classical.choice, Quot.sound]`. The m2 log additionally prints the exact target and definition. Canonical imports were not used.
4. `(cd member-root && sha256sum -c SHA256SUMS)` exited 0 for both primary manifests. Retained stdout/stderr/status in `observations/replays/*.manifest.*` establish byte custody only.
5. Shadow checklist byte hash independently recomputed to the member-declared `86e1d5…927e`; this does not certify independence timing or semantics.

The exact replay toolchain version is retained in `observations/replays/lean-version.txt`; source hashes and replay log hashes are in `observations/replays.sha256`. No monitor mathematical proof judgment, independence grant, or lead gate is attached to these checks.

### Retained failures and semantic cautions

- Shadow's retained original m1 `Package.lean` replay found `constructSet_sum` used the odd-binomial equality in the wrong orientation and printed `sorryAx`; the shadow-only `.symm` patch compiled, and the later supplier source (`9cf1aa…d653b0`) independently compiled cleanly. The original failure and patch remain distinct from the revised candidate.
- An early m2 `Split.lean` snapshot failed `weight_injOn`, `sum_early_weights`, and `sum_weight`; a later corrected source compiled. No clean result is transferred backwards to the failed hash.
- A root-level `Full` namespace warning was raised by m2 for an earlier support state; the later development/final sources use `Nat.Full`.
- Direct `lean` cannot import the numeric canonical module in the supplied `LEAN_PATH`. The real `Nat.Full` source can be built locally, but actual `Finset.Coprime` hits the retained missing `Batteries.Data.Nat.Gcd` import dependency. Neither submitted candidate claims a canonical-import replay; both explicitly reproduce definitions instead.
- Boundary controls include terminal odd `j=r` and the fact that q-adic valuation alone cannot distinguish that leg from the difference leg. Split coefficients require separate injectivity and must themselves divide the selected modulus; they need not divide the original binomial coefficient.

### Lead gates and current liveness at 21:25

Controller `head.json` remained sequence 4 with unchanged event/log hashes; `events.jsonl` still contained only the four launch events. Candidate arrival, replay, return, ingestion, admission, release, and all other lead gates: **UNOBSERVED** at that checkpoint.

At 21:25, exact transcript-path `/proc` filtering showed only this round-02 monitor, round-01 primary m3, and round-01 monitor. Round-02 primary m1/m2 had exited after submission; round-02 shadow was absent without an observed submission. Round-01 primary m2 had also become absent since 21:03. Thus launch allocations must not be reused as current liveness. Exact exits and lead/controller lifecycle meanings remain UNOBSERVED.

## Final observed boundary — 2026-12-04 21:50 UTC

The second recurring watch ran from approximately 21:28 to 21:48:27. No round-02 primary/shadow/controller file changed and no primary/shadow transcript advanced during that interval. The only two recurring-scan changes were later versions of the external round-01 monitor's own log. Final direct reads through about 21:50:09 found the candidate sources and transcripts unchanged from the preceding checkpoint.

### Controller-side verification arrivals (OBSERVED; not automatically lead gates)

The controller acquired `verification/m2-candidate/` and `verification/m1-direct/` files. Their producer identity is attributed to the controller/lead side by path, not independently established by an actor attestation in each file. They remain distinct from LEAD-RECORDED gate-chain events.

- m2 candidate replay files arrived at monitor detection 21:18:21–24. `Candidate-replay.exit-status.txt` is 0; stdout prints the exact target, definition, and standard-only main/helper axiom lists. `forbidden-scan.txt` says `no forbidden constructs`. Manifest-check status is 0, with all listed hashes `OK`.
- m1 candidate replay files arrived at 21:20:10–17. Direct candidate-replay and manifest-check statuses are 0; main axioms are standard-only.
- The first m1 `audit-replay` and `adverse-r4-replay` both exited 1 for the retained invocation reason `unknown module prefix 'Erdos939SixPlus'`. They are not semantic audit/adverse results.
- The later m1 `candidate-olean-replay` built controller-side `build/Erdos939SixPlus.olean` and exited 0. `audit-replay-2` exited 0 and prints the exact target, exact Finset predicate, and standard-only main axioms. `adverse-r4-replay-2` exited 1 specifically because `decide` proves `4 ≥ 6` false. The earlier path failure and later intended adverse failure are both retained, not conflated.

Full text and SHA-256 for every final controller file, excluding binary text but including its hash/metadata, are retained in `observations/controller-final.json` (snapshot SHA-256 `f6ace4fe6e5125eca2b875538d870c549397aa3110e31d6f11c38e62fa13b076` at capture). Detection times and per-version hashes are also in `observations/chronology.jsonl`.

Despite those verification artifacts, at the final check `head.json` still had sequence 4 and SHA-256 `d2119edecaaffec43b7d8b4f2d77b33483d1a89e68ec4e54e25668181b1b6e95`; `events.jsonl` still had SHA-256 `b063111e161390572d9c80601b44a6b1aa72dada41bc3ae6b58a5c6e571830d4` and only LAUNCH events 1–4. `roster-v2.json` remained the launch-time bytes. **No candidate/return/ingest/admission/release/other gate-chain event was OBSERVED.** Verification artifacts must not be promoted to such an event.

### Canonical/source hash rechecks

At 21:49:47Z, read-only `git rev-parse HEAD` returned `9f0e8b3aadd2773d3deaee11b9e820b7938ca681`. INDEPENDENTLY-RECHECKED working-tree bytes matched `git show HEAD:<path>` for all three:

- `FormalConjectures/ErdosProblems/939.lean`: 6506 bytes, SHA-256 `d0be86b6940893ffd1a73a25597187ab3625578889ceeddeb3348eba14a7a180`.
- `FormalConjecturesForMathlib/Data/Nat/Full.lean`: 3208 bytes, SHA-256 `b91b72a3ebd38b686a0b695acd87799fa40053fc447a161e20a12de7f3b43e3f`.
- `FormalConjecturesForMathlib/Data/Nat/Prime/Finset.lean`: 1106 bytes, SHA-256 `e2aebf6f2be4c919d989e70934ccf3454b72d7a929c18a72bfcb748aaf316f08`.

Evidence: `observations/canonical-source-hashcheck.json`. This was not a canonical module build and not a write/test of Git cleanliness beyond these byte comparisons.

A separate literal declaration-block check (`observations/definition-source-hashcheck.json`) found both final standalone sources contain the exact canonical UTF-8 blocks for `Erdos939Sums` and `Finset.Coprime`. Their `Nat.Full` block is **not** literally byte-verbatim: candidates use `p ^ k`, canonical uses `p^k`. Removing whitespace makes the declaration strings identical. Thus earlier unqualified “verbatim” wording is refined at byte level; the observed difference is whitespace-only in this source check. No further semantic/proof conclusion is asserted by the monitor.

### Final transcript and process state

Final transcript submit-call inventory:

- primary m1: one submit call at transcript line 196; final response `submitted:true`;
- primary m2: one submit call at line 204; final response `submitted:true`;
- shadow m1: **no submit call**, 231 lines, SHA-256 `1c020e8378ac833fbdbcff7bfb44a6c1d2a83f56983c170035ab82d85edcaccb`, transcript mtime 21:17:11.778.

No judge critique, primary restart, or shadow final report/submission was observed. Absence of a restart is **not** converted into acceptance. At the final transcript-path-filtered `/proc` check, only this monitor remained among round-02 and declared round-01 target agents. Primary m1/m2 and shadow had become absent between 21:03 and 21:25; round-01 primary m3 and monitor, present at 21:25, were absent at the final check. Exact exits, process termination causes, and any events after observation end remain UNOBSERVED. Shadow independence/not-before-candidate timing remains MEMBER-REPORTED apart from the observed checklist/file/hash chronology; no independence is granted here.

### Closing limitations and explicit NOT_RUN list

- The final observed controller state predates this monitor's submission. Later lead gates are necessarily UNOBSERVED and should not be inferred from the verification directory.
- The scanner polls live files, so transient versions between three-second polls may have been missed. Stable-read checks reduce but do not eliminate filesystem race ambiguity. Transcript JSONL order and detection time are retained because individual records lack wall-clock timestamps.
- Monitor Lean replays established only that the two copied submitted standalone hashes elaborated with direct Lean exit 0 and printed the stated main axiom sets in this environment. The monitor did not mathematically judge the proof, certify canonical import identity, or make acceptance/lifecycle decisions.
- Canonical numeric-module import under the supplied direct environment remains an observed blocker; a successful canonical-import replay is NOT_RUN/unestablished by this monitor. Candidate local-definition syntax comparison is separately recorded above.
- Full independent mathematical verification, proof acceptance/rejection, independence adjudication, shadow-review completion, judge-verdict inference, ingestion, admission, release, infinitude/r=4 claims, and all lifecycle decisions: **NOT_RUN** by this monitor.

### Main retained artifacts

- This log: `monitor-log.md`.
- Full polling chronology and per-version hashes/snapshot pointers: `observations/chronology.jsonl` and `observations/snapshots/`.
- Initial/final controller text+hash snapshots: `observations/controller-initial.json`, `observations/controller-final.json`.
- Stable submitted-source copies, actual direct Lean commands/status/logs and manifest rechecks: `observations/replays/`, with `observations/replays.sha256`.
- Final candidate/transcript/process state: `observations/final-liveness.json`.
- Canonical/declaration comparisons: `observations/canonical-source-hashcheck.json`, `observations/definition-source-hashcheck.json`.
- Explicit backfilled primary/shadow permission denials and shadow checklist byte recheck: `observations/backfill-denials-and-hashcheck.json`.
- Collector source: `monitor.py`. A manifest of final monitor files is `final-artifacts.sha256`.
