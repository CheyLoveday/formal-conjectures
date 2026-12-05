# Final observations and limitations — round-01 r=4 monitor

Attempt: `um-7c636977da02d5d3cfa55254496d6e67c9371fea29e198ab2a751e36bf74ceb7`. Monitor: `.ultramath/smx9fg29d/m1/`. Full chronological evidence is in `monitor-log.md`; this file is a compact index, not a replacement for it.

Final cutoff: `2026-12-04T21:47:25.119233Z`.

Final source snapshot: `.ultramath/smx9fg29d/m1/snapshots/final-20261204T2148Z.json`, 315,157 bytes, SHA-256 `0e454d7286552e9d76d93ab9ab53c98017a45b3daa84a3d27c72a2452c534995`. No target file changed between the 21:44:47Z and final snapshots. At final cutoff there were 261 primary files, 83 shadow files, and 118 controller files, all stable during hashing. All seven primary/shadow JSONL transcripts end with newlines and have no parse errors. No primary/shadow process remained; separate round-02/round-03 monitors are not round-01 members. The final controller head still has sequence 4 and the events file still has four lines.

## Scope and evidence boundary

The mathematical target for recognizing (not judging) evidence is positive distinct coprime `a,b`, `c=a+b`, with every prime exponent in each of `a,b,c` at least 4. A candidate needs exact all-leg factorizations plus arithmetic/gcd/distinctness checks; a negative needs a named source/program, exact completed domain, and coverage argument. No exact witness package was observed.

This monitor made no solution, independence, admission, ingestion, release, or lifecycle decision. **MEMBER-REPORTED** computations and **LEAD-RECORDED** states were not converted to **INDEPENDENTLY-RECHECKED** mathematics. The latter label is used only for fresh SHA-256/manifest controls on current bytes. The monitor did not replay the rows, generator, direct search, or factorization work and is not the mathematical shadow.

## Roster and terminal member states

Requested and returned launch parameters matched throughout the frozen roster: primary `smx9ff8n0/m1..m6`, shadow `smx9ffsk9/m1`, monitor `smx9fg29d/m1`, each 100 steps and 90 minutes, model `moonshotai/kimi-k3.1-pro`. Process arguments independently confirmed the model and step arguments for the observed agents. The roster's direction/status values were launch-time `pending-direction`/`RUNNING`; actual directions below come from transcript registration results.

| Member | Registered direction | Terminal evidence observed | Submission / process evidence |
|---|---|---|---|
| Primary m1 | `d1`, below-10^18 catalogue | Strict 14,482,065-row stream and generated-set logs, zero all-three-leg rows; saved seven-entry manifest | **No `ultramath_submit` observed.** Inactive by 20:28:10Z; final transcript has malformed tool markup and promises absent `REPORT.md` / `final_artifacts.sha256`. This was not repaired. |
| Primary m2 | `d6`, mixed exponent signatures | Strongest scope `N=2^63-1`, coefficient kernels `<=100000`, all 64 signatures: 61,139,842,832 pairs / 821,385 raw matches / zero valid witnesses | `submitted:true`, then inactive |
| Primary m3 | `d2`, direct structured search | Inclusive `c<=10^20`: 815,514 values / 306,824,607,475 pairs / 5,159,378 sum hits / zero coprime hits; exit 0 | `submitted:true`, then inactive |
| Primary m4 | `d5`, quartic Gaussian norm | Specialized `s=u+v<=10^18` exhaustion, zero preliminary survivors; exact first residual | `submitted:true`, then inactive |
| Primary m5 | `d3`, transfer/Pell/elliptic | Coefficient-lifted transfer seeds through `10^16`, zero powerful-difference completions; scoped Nitaj/Walsh rejects and five unresolved Walsh cases | `submitted:true`, then inactive |
| Primary m6 | `d4`, quartic/Jacobian | 26,840 distinct normalized ratios, 296 two-leg near misses, every sum rejected, zero unresolved in declared point scope | `submitted:true`, then inactive |
| Shadow m1 | `d1`, independent precheck then replay | Saved/hashed Phase 1 before first primary inspection; catalogue replay plus direct `COMPLETE` at `c<=10^14` and `c<=10^18` | `submitted:true`, then inactive |
| Monitor m1 | `d1`, read-only custody | Chronological snapshots, source/file hashes, manifest checks, this report | No round-01 primary/shadow process remained at the 21:36 checkpoint; final near-cap status is in the final snapshot |

No submission above claims a witness. `submitted:true` is an OBSERVED tool result, not a mathematical or lead-gate verdict.

## Principal negative scopes (not interchangeable)

* **Direct:** m3 reports general direct exhaustion through inclusive `c=10^20`; first untested 4-full sum `100001681864144640000=2^11*3^12*5^4*43^5`. A second full `10^20` run was NOT_RUN. The lead's m3 control audited generator/boundary/pair count but explicitly did not rerun the 3565-second coprime-hit search.
* **Shadow direct:** completed independently coded replay through `10^18`, not `10^20`. Its earlier submission called the then-unfinished primary `10^20` run incomplete; primary completed later, and the chronology records both states.
* **Below-10^18 catalogue:** primary, shadow, and a lead-screen report each describe all 14,482,065 rows with zero all-three-leg hits. The source is a named gzip with matching compressed hash; advertised catalogue completeness is an external source assertion, not a fact established by matching rows. Shadow direct supplies a source-independent bounded result through `10^18`.
* **Large-c file:** corrected controller-side primary/replay packages each describe 9,345,651 discovered rows in `[10^18,2^63)` with zero hits. They explicitly do **not** claim exhaustive interval coverage. The initial `2^63` inclusive-generator/count-control discrepancy and stale metadata are preserved in `large-c/superseded/`; the corrected maximum is `2^63-1`.
* **Specialized searches:** m2, m4, m5, and m6 have different restricted domains and residuals. Their zero results do not combine into a universal negative.

No positive exact candidate arrived, so candidate-specific full three-leg factorization, `rad(abc)`, numerical quality, and Lean Finset witness replay are **NOT_RUN / NO_CANDIDATE_OBSERVED**. Nothing here addresses general nonexistence or finiteness.

## Shadow pre-primary ordering

OBSERVED transcript ordering: Phase 1 notes/hashes were written at lines 46–49; the first primary-directory listing is line 50 and first primary content reads are line 52. File mtimes agree with this order. The Phase 1 seven-file manifest and envelope recomputed cleanly. The later 76-file final shadow manifest also recomputed cleanly from the shadow root. These establish byte custody and chronology, not an unrestricted grant of independence.

## Lead gate and verification custody

The lead controller log has four `LAUNCH` events only through the recorded checkpoints. Its raw event-log hash initially matched `head.log_sha256`; the event-hash chaining algorithm was NOT_RUN by the monitor. Lead-side verification directories appeared for m2, m3, m4, m5, m6, and shadow; `verification/lead-screen-*` and `large-c/` computations also appeared. These files are not gate events. Any gate transition after the final cutoff is UNOBSERVED.

INDEPENDENTLY-RECHECKED manifest/hash controls completed successfully for primary m1's saved seven files, m2's final `SHA256SUMS`, m3/m4/m5/m6 `artifacts.sha256`, shadow final `SHA256SUMS`, lead-screen input hashes, big-triples gzip checksum, and `large-c/MANIFEST.sha256`. Monitor outputs are retained as `*_manifest_check.txt` and `large-c-manifest-check.txt`. These are evidence that logs/hashes fit current bytes at their check times, not computational certification.

## Denied, failed, incomplete, and out-of-scope records

* Registration duplicate refusals and `Length` service failures were retained. Successful eventual direction IDs are `d1`–`d6`; no failed attempt was counted as registered.
* Primary m1/m4/m5 and this monitor each had an `fs_create` outside the held member scope denied. Other parent-segment file reads were denied by path parsing. No successful write is inferred from a denied call.
* Development failures were observed and retained, including primary m1's generator/self-test defects, m4's `NameError`, m6's initial Sage error, shadow's initial recursion/radical defects and version-race audit, m3's provisional stale manifest, and the large-c bound/count-control failure. Final passing logs apply only to identified later bytes.
* m1's missing final report/manifest remains an unresolved finalization defect. Its actually saved manifest passed; its transcript prose was not copied into an artifact or verified status.
* No successful out-of-scope primary/shadow write was established, but a command-by-command filesystem-wide write attestation was NOT_RUN.
* Separate monitors for round 02 (`smx9gsl8i`) and round 03 (`smx9hyqjd`) appeared and referenced round-01 members as external allocations. Minimal process arguments distinguished them from round-01 work; their target roots were OUT_OF_SCOPE and were not inspected.

## Unresolved chronology / liveness / verification questions

1. Will the lead append a return/review/other gate event after the final cutoff? No such event was observed through the checkpoints; later state is unobserved.
2. Did the lead formally receive or reconstruct primary m1's malformed final prose? A lead-screen computation exists, but explicit report ingestion was not observed.
3. Exact per-call wall timestamps are unavailable in JSONL transcripts. Line order, controller `at_ms`, file mtimes, and snapshot process sets bound chronology but do not supply every event time.
4. The exact primary m1 process-exit time is unknown within the observed inactivation window; absence of a process is not proof of judge disposition.
5. Mathematical reruns by this monitor were NOT_RUN. In particular there is no monitor or shadow full `10^20` replay, no exhaustive big-c interval result, no completion of unresolved Walsh cofactors, and no witness-only Lean/radical/quality check.
6. Any liveness or file mutation after the final snapshot is UNOBSERVED. Separate round-02/round-03 activity is outside this report.
7. Canonical Lean bytes/builds and gate event-hash serialization were NOT_RUN. Source authenticity/completeness beyond retained primary/source evidence was not independently proved by the monitor.
