# Read-only custody report — Green 37 common-shift attempt

**Checkpoint:** 2026-12-23T16:41:34Z.  
**Attempt:** `um-8752f45312467fcde0ca75813ad659256993c00d9cbbba1833f9896c29a86197`.  
**Monitor:** `.ultramath/smy0bmgmw/m1/`, swarm `smy0bmgmw`, direction d1.

This is a custody report only. It does not accept a proof or counterexample, promote mathematical status, grant independence, write the SnakeMath journal, or make an admission/review decision. No shared file was edited.

## Outcome

- All six admitted primary members and the admitted shadow produced artifacts and received submission receipts. Primary m4/d2 was rejected once for a source-convention correspondence error, revised, and resubmitted. A submission receipt is not acceptance.
- The lead gate log contains only three verified metadata events: `LAUNCH`, `BRIEF`, `LAUNCH`. **No lead-verified mathematical result, independence grant, admission, or final judge verdict was observed.** The second m4 verdict, shadow verdict, and explicit verdicts for the other primary submissions remain unobserved.
- The required custody correction is recorded: the attached brief's $d(A_t)=d(A)-t/(r-s)$ is flagged, and the frozen safe brief requires $d(A_t)=d(A)+(r-s)^{-1}t$, while $d(C_t)=d(C)-t/\lambda$, with exact $P_u(A_t)+c\,d(C_t)=Y$. A separate source-convention conflict remains in the record: primary m1/m3/m4 and the judge critique say pinned `strict.md`'s $P_\ell=a+\ell d$ instead forces minus; the shadow distinguishes that from $P_\ell=a-\ell d$, which gives plus. This report preserves both and does not adjudicate the mathematics.
- **No unsupported below-cubic promotion was observed in the submitted artifact scopes.** Every primary submission and the shadow submission limits the direct proof to Davis's $h\ge\alpha$ maximizing branch. The shadow expressly warns that the frozen campaign text lacks an explicit $h$ restriction and that $1<h<\alpha$ retains deficit $\delta(h)=-F(h)/(h(h-1))>0$. No common A,C,B,J reservoir or positive middle-line survival theorem is claimed by the shadow review; S3 is a separate exact dyadic lemma. These remain non-author claims, not monitor acceptance.

## Sources and launch limits

Project/source root: `/workspace/nucleus/work/projects/p-3518da958f1f49cea9a66daae728c73e/repo/`.

- Safe brief: `research/green-37/round-07-common-shift/launch/brief.md`, SHA-256 `5afcd871808bb61deed8e5749feae021395d495791d09cb2ef8a9faead9c042c`.
- Exact target: `research/green-37/round-07-common-shift/campaign/statement.md`, SHA-256 `5506d8f7174cafd37634dcfad32e0644fe9d344bd165fa2f0372d494a80cbd93`.
- Attached untrusted source: `research/green-37/round-07-common-shift/campaign/common-shift-brief.txt`, SHA-256 `6721eab65053bc87f0cf2c41818f4fa5461a1c4f6d065ce24c44cc518da2ddf2`.
- Launch records: `research/green-37/round-07-common-shift/launch/{plan.json,schedule-v1.json,launch-request.json,launch-requested.json,roster-v2.json,events.jsonl,head.json,launch-incidents.json}`.
- Campaign `green37-common-shift-r7`; source owner `project-controlled-green37`; commit `34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1`; attempt limit 9000 seconds; schedule SHA-256 `7eb06d9655df05cb4ffce2de510c9f0357199480a65629845f86c155c34a86bd`.
- Active-member cap 8; external allocations/members 0. Admitted total is exactly 8: primary `smy0bfqy5` = 6 members/150 minutes/160 steps; shadow `smy0big2u` = 1/120/120; monitor `smy0bmgmw` = 1/120/60; all model `moonshotai/kimi-k3.1-pro`.
- Schedule-v1 separately declares `max_swarms=1`; roster-v2 records three role-specific swarms. Whether that limit applies only to the scheduled research lane rather than auxiliary roles remains an owner-semantics check, not a monitor ruling.

Primary roster mapping: m1/d1, m2/d6, m3/d3, m4/d2, m5/d4, m6/d5. Shadow and monitor are m1/d1.

## Stopped/excluded default cohorts

The monitor-owned exact copy `.ultramath/smy0bmgmw/m1/launch-incidents.json` preserves all 17 shared incident records and their prohibition on evidence reuse. Source: `research/green-37/round-07-common-shift/launch/launch-incidents.json`. Both had SHA-256 `e65ae82b55ad63940dce21a78bd14062bfe3ced506fc2074af34c06cf95ddfcd` when copied; the source still had that hash at the final checkpoint.

- Six primary: `smy0baz9z`, `smy0bbpvr`, `smy0bcfcz`, `smy0bd4e7`, `smy0bdvf8`, `smy0bexfq`.
- Four shadow: `smy0bg2sv`, `smy0bgmuv`, `smy0bh61p`, `smy0bhu5y`.
- Seven monitor: `smy0bionk`, `smy0bj56x`, `smy0bjojq`, `smy0bkble`, `smy0bkugk`, `smy0blb71`, `smy0blukk`.

Each unintended default returned 8 members, 100 steps, and a 1600-minute budget-derived deadline instead of explicit role limits. Every record says immediate stop, all eight stopped, `STOPPED_EXCLUDED`. **None is an evidence source for this report.**

## Observed admitted artifacts

Primary root `.ultramath/smy0bfqy5/`:

- m1: `m1/proof.md`, `m1/reservoir.md`, `m1/report.md`, `m1/controls.py`, `m1/controls.out`; submitted d1 candidate limited to the literal Davis branch.
- m2: `m2/height_roster.md`, `m2/controls.py`, `m2/controls.out`; submitted d6 candidate with explicit below-alpha limitation.
- m3: `m3/middle_incidence.md`, `m3/middle_incidence_control.py`, and three observed output files (`middle_incidence_control.out`, `_8.out`, `_20.out`); submitted bounded d3 support/adverse-control artifact, not asymptotic closure.
- m4: `m4/proof.md`, `m4/controls.py`, `m4/verification.txt`; first d2 submission rejected at `transcripts/m4.jsonl` line 101, revised source convention, resubmitted at lines 120–121.
- m5: `m5/report.md`, `m5/controls.py`, `m5/controls.out`, `m5/Algebra.lean`, `m5/lean.out`; submitted d4 literal-branch candidate. An earlier observed `controls.out` ended in `AssertionError` at line 246, and the Lean files were initially absent; later versions appeared and reported PASS. Both states are retained chronologically in the ledger.
- m6: `m6/direct_entropy.md`, `m6/controls.py`, `m6/controls.out`; submitted d5 literal-branch candidate with conditional, not constructed, reservoir criterion.

Shadow root `.ultramath/smy0big2u/m1/`: `shift_audit.md`, `shift_check.py`, `independent_counting.md`, `direct_saturation_proof.md`, `saturation_check.py`, `entropy_countercontrol.py`, `round06_control_audit.py`, `shadow_review.md`, `verification.txt`, `reviewed_primary.sha256`, plus member-owned `.scratch/primary_m*/` rerun copies. Shadow d1 submitted `shadow_review.md`, `direct_saturation_proof.md`, `shift_audit.md`, `verification.txt`; receipt observed at `transcripts/m1.jsonl` lines 169–170. `verification.txt` expressly says no asymptotic Lean formalization and no repository-wide tests.

Point-in-time hashes and byte counts are in `.ultramath/smy0bmgmw/m1/artifact-inventory.json` (16:35:16 inventory); source-linked transcript events, exact tool receipts, registration denials, and judge text are in `transcript-observations.json` (16:41:34 extraction), generated by `observe_transcripts.py`.

## Denials, abandonment, stale status, unresolved checks

- Preserved duplicate-direction registration denials: primary m2 five before d6; m3 two before d3; m5 two before d4; m6 two before d5. Shadow had one over-600-byte denial before d1. Exact text/results and transcript lines are in the ledger/extraction.
- **No `ultramath_abandon` event was observed.** This is an incomplete observation, not proof that no direction was abandoned elsewhere.
- The initial roster's monitor `PENDING_DIRECTION` was stale after d1 registration. Gate event 3 at 16:29:26.494 corrected it to d1 and marked five primary members ENDED. At the final checkpoint, that same snapshot still called primary m4 and shadow RUNNING even though both later received submission receipts; these fields are stale/unreconciled, not current terminal-state evidence.
- Gate head at final observation: sequence 3, event hash `ccda1255456a23831f52a1239688575c533cc8561ed5dec1669748621e6cd2fd`, log SHA-256 `709c94b84aaf46f0826b28cf404f3e7b3d8f96dd4db6228a4d104cf3455c35a6`.
- Unresolved: second m4 judge verdict; shadow verdict; explicit verdicts for other primary submissions; fresh terminal roster reconciliation; owner interpretation of schedule/roster swarm semantics; authorized mathematical review and the sign-convention/source-scope disposition. No gate event supplies these.

Full chronology, including failed then repaired controls, later appearance of initially missing referenced files, all launch incidents, member claims, submission receipts, and the judge rejection, is in `.ultramath/smy0bmgmw/m1/custody-ledger.md`.
