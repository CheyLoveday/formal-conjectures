# Green 37 common-shift attempt — read-only custody ledger

Monitor: `.ultramath/smy0bmgmw/m1/` (member `m1`, swarm `smy0bmgmw`, direction `d1`).  
Attempt: `um-8752f45312467fcde0ca75813ad659256993c00d9cbbba1833f9896c29a86197`.  
Initial observation: 2026-12-23T16:08:09Z. All timestamps below are UTC.

## Custody classes and authority boundary

- **LEAD-VERIFIED** means only that an observed launch-gate record says `actor=lead`, `source=lead_observed`, `state=VERIFIED`. It does not imply mathematical acceptance.
- **OBSERVED ARTIFACT** means a file was present and readable at the stated observation. Its contents remain untrusted until separately verified by an authorized reviewer.
- **MEMBER CLAIM** records a board post or transcript statement, not a verified result.
- **DENIED/STOPPED** preserves refused registrations and stopped default cohorts. Stopped cohorts are excluded evidence sources.
- **UNRESOLVED** identifies missing checks, conflicts, and stale launch metadata. No item in this ledger grants independence or promotes mathematical status.

No SnakeMath journal, admission, review, shared research file, schedule, roster, launch record, or other member's file was edited. The monitor's `launch-incidents.json` is an exact copy of the shared launch record, made because shared files are read-only for this task.

## Exact roots, frozen inputs, and limits

- Project/source root: `/workspace/nucleus/work/projects/p-3518da958f1f49cea9a66daae728c73e/repo/`.
- Frozen safe brief: `research/green-37/round-07-common-shift/launch/brief.md`; 5007 bytes; observed SHA-256 `5afcd871808bb61deed8e5749feae021395d495791d09cb2ef8a9faead9c042c` (matches gate event 2).
- Exact target: `research/green-37/round-07-common-shift/campaign/statement.md`; SHA-256 `5506d8f7174cafd37634dcfad32e0644fe9d344bd165fa2f0372d494a80cbd93`.
- Untrusted attached source: `research/green-37/round-07-common-shift/campaign/common-shift-brief.txt`; SHA-256 `6721eab65053bc87f0cf2c41818f4fa5461a1c4f6d065ce24c44cc518da2ddf2`.
- Campaign: `green37-common-shift-r7`, campaign SHA-256 `47e634484d8f567865d0c6a2778441de903f21489937c6c5835f782f11d60895`; source owner `project-controlled-green37`, source commit `34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1`; checkpoint SHA-256 `be86f23330aa72185a2cf897335836d72f7ad3e63b554140cc4eca02d4b5d4d7`.
- Card `common-shift-counting`: SHA-256 `0f255aa6e4c91e190ffe1966505f42cdf34ae7d4b2ae583503c3e00462e81480`; lane/obligation `main`; gap `open_premise`; route `missing_lemma`; maximum 9000 seconds.
- Launch records: `research/green-37/round-07-common-shift/launch/{plan.json,schedule-v1.json,launch-request.json,launch-requested.json,roster-v2.json,events.jsonl,head.json,launch-incidents.json}`. Schedule SHA-256 `7eb06d9655df05cb4ffce2de510c9f0357199480a65629845f86c155c34a86bd`; gate head sequence 2, event hash `3b8eb3736263d2161b01c12b5b77b1d6dd0e8f3cf97ee7c8617461b5a6f15a98`; observed events log SHA-256 `c4d864a8915fe9bd81941a89b46ae57429e1f2e0f045021c1cec4bf1eded5b7c`.
- Roster limit: `active_member_cap=8`, `externally_active_members=0`, no external allocations. Requested/actual admitted membership totals $6+1+1=8$. Schedule-v1 separately says `max_swarms=1`, `members_per_swarm=6`, `member_steps=160`; roster-v2 records three role-specific swarms. Whether `max_swarms` applies only to the scheduled research lane rather than auxiliary shadow/monitor launches is **UNRESOLVED metadata semantics**, not a monitor finding of violation.
- Admitted primary `smy0bfqy5`: root `.ultramath/smy0bfqy5/`; 6 members, 150 minutes, 160 steps/member, model `moonshotai/kimi-k3.1-pro`; started 15:57:00.127. Roster mapping: m1/d1, m2/d6, m3/d3, m4/d2, m5/d4, m6/d5.
- Admitted shadow `smy0big2u`: root `.ultramath/smy0big2u/`; 1 member, 120 minutes, 120 steps, same model; started 15:59:06.009; m1/d1.
- Admitted monitor `smy0bmgmw`: root `.ultramath/smy0bmgmw/`; 1 member, 120 minutes, 60 steps, same model; started 16:02:13.355; this monitor subsequently registered d1.

## Mandatory sign correction (custody record, not acceptance)

The attached `campaign/common-shift-brief.txt` displays the erroneous relation $d(A_t)=d(A)-t/(r-s)$. The frozen statement and safe brief mandate the correction

$$d(A_t)=d(A)+(r-s)^{-1}t,\qquad d(C_t)=d(C)-t/\lambda,$$

with $P_\ell(A_t)=P_\ell(A)+(r-\ell)(r-s)^{-1}t$, $\lambda=c(r-s)/(r-u)$, and exact $P_u(A_t)+c\,d(C_t)=Y$. This correction is recorded as required. A convention conflict in member claims is preserved below and remains unresolved; this monitor does not adjudicate it.

## Chronological ledger

| Time | Class | Custody event |
|---|---|---|
| 15:52:58.084 | LEAD-VERIFIED launch metadata | Gate event 1 `LAUNCH`, `requested_only=true`, requested roster SHA-256 `d785309765bd6383e1dca831c64d11497ca97062f415f9b63ba21eecc1c18d0e`; event hash `df74f32615a4ab7d2e12c582b1a7beab34849d123dc7dc5a21bc3bd5636c80ce`. |
| 15:52:58.170 | LEAD-VERIFIED launch metadata | Gate event 2 `BRIEF`, 5007 bytes, brief SHA-256 `5afcd871808bb61deed8e5749feae021395d495791d09cb2ef8a9faead9c042c`; event hash `3b8eb3736263d2161b01c12b5b77b1d6dd0e8f3cf97ee7c8617461b5a6f15a98`. |
| 15:53:34.207 | DENIED/STOPPED | Default primary `smy0baz9z`: 8 members, 100 steps, 1600-minute budget-derived deadline; immediately stopped, all 8 stopped, `STOPPED_EXCLUDED`. |
| 15:54:06.911 | DENIED/STOPPED | Repeat default primary `smy0bbpvr`: same unintended defaults; stopped/excluded. |
| 15:54:40.234 | DENIED/STOPPED | Second repeat default primary `smy0bcfcz`: stopped/excluded. |
| 15:55:16.081 | DENIED/STOPPED | Third repeat default primary `smy0bd4e7`: stopped/excluded. |
| 15:55:45.871 | DENIED/STOPPED | Fourth repeat default primary `smy0bdvf8`: stopped/excluded. |
| 15:56:40.968 | DENIED/STOPPED | Fifth repeat default primary `smy0bexfq`: stopped/excluded. |
| 15:57:00.127 | OBSERVED ARTIFACT | Correctly bounded primary `smy0bfqy5` recorded actual: 6 members/150 minutes/160 steps. Roster statuses then `RUNNING`. |
| 15:57:30.090 | DENIED/STOPPED | Default shadow `smy0bg2sv`: 8 members/100 steps/1600-minute default; stopped/excluded. |
| 15:57:55.758 | DENIED/STOPPED | Repeat default shadow `smy0bgmuv`: stopped/excluded. |
| 15:58:25.970 | DENIED/STOPPED | Second repeat default shadow `smy0bh61p`: stopped/excluded. |
| 15:58:53.881 | DENIED/STOPPED | Third repeat default shadow `smy0bhu5y`: stopped/excluded. |
| 15:59:06.009 | OBSERVED ARTIFACT | Correctly bounded shadow `smy0big2u` recorded actual: 1 member/120 minutes/120 steps; roster status then `RUNNING`. |
| 15:59:30.495 | DENIED/STOPPED | Default monitor `smy0bionk`: 8 members/100 steps/1600-minute default; stopped/excluded. |
| 15:59:55.456 | DENIED/STOPPED | Repeat default monitor `smy0bj56x`: stopped/excluded. |
| 16:00:25.188 | DENIED/STOPPED | Second repeat default monitor `smy0bjojq`: stopped/excluded. |
| 16:00:51.176 | DENIED/STOPPED | Third repeat default monitor `smy0bkble`: stopped/excluded. |
| 16:01:12.509 | DENIED/STOPPED | Fourth repeat default monitor `smy0bkugk`: stopped/excluded. |
| 16:01:34.724 | DENIED/STOPPED | Fifth repeat default monitor `smy0blb71`: stopped/excluded. |
| 16:02:03.094 | DENIED/STOPPED | Sixth repeat default monitor `smy0blukk`: stopped/excluded. |
| 16:02:13.355 | OBSERVED ARTIFACT | Correctly bounded monitor `smy0bmgmw` recorded actual: 1 member/120 minutes/60 steps; roster status `RUNNING`, direction `PENDING_DIRECTION`. |
| by 16:06:52 | OBSERVED ARTIFACT / stale metadata | Monitor direction d1 is active on its board, while `roster-v2.json` still says `PENDING_DIRECTION`; this is a stale pending-direction field, not a missing registration. |
| 16:03:14–16:03:48 | OBSERVED ARTIFACT | Shadow pre-primary-artifact record present: `.ultramath/smy0big2u/m1/shift_audit.md` and `shift_check.py`. |
| by 16:06:52 | MEMBER CLAIM | Shadow finding f1 claims independent sign audit and 1002 exact-rational cases, citing the two files above. At 16:08:09 the monitor executed `shift_check.py` unchanged; it exited 0 and printed three PASS lines (1002 cases; plus d(A)/minus d(C)/fixed observations/Y; discarded signs fail). This is an observed execution, not lead verification or mathematical acceptance. |
| by 16:06:52 | OBSERVED ARTIFACT | Primary member directories m1–m6 were present but empty at the 16:05 directory inventory. Primary transcripts were present under `.ultramath/smy0bfqy5/transcripts/`; claims below come from point-in-time transcript extraction. |
| by 16:06:52 | MEMBER CLAIM | Primary m5 finding f1 (`transcripts/m5.jsonl` line 79) says the literal saturated Davis target already has an entropy proof in round-05 records and the below-cubic strengthening remains open. This is not lead-verified. |
| by 16:06:52 | MEMBER CLAIM | Primary m3 finding f2 (m3 line 68) and m1 finding f4 (m1 line 46) claim that under Davis's convention $P_t(a,d)=a+td$, interpolation forces $d(A_t)=d(A)-t/(r-s)$, contradicting the mandated plus sign. They explicitly frame this as a source/shift-audit issue, not a Green-37 counterexample. |
| by 16:06:52 | MEMBER CLAIM | Primary m3 finding f3 (m3 line 74) claims a legal-$Y$-support bijection makes middle recovery automatic when $A_t$ lies in that support, while separate outer membership need not make $B_t$ legal. Unreviewed. |
| by 16:06:52 | MEMBER CLAIM | Primary m5 finding f5 (m5 line 91) says plus is correct for $P_\ell=a-\ell d$ and minus for pinned `strict.md`'s $P_\ell=a+\ell d$; its claimed entropy closure uses neither shift signs nor a reservoir. Unreviewed. |
| by 16:06:52 | MEMBER CLAIM | Primary m2 line 77, m4 line 55, m5 lines 81/86, and m6 line 84 distinguish the saturated/cubic endpoint from an open below-cubic regime. No below-cubic promotion is authorized by these claims. |
| 16:06:52 | OBSERVED ARTIFACT | Point-in-time extraction with source sizes/mtimes/SHA-256 and exact tool results: `.ultramath/smy0bmgmw/m1/transcript-observations.json`; generator `observe_transcripts.py`. Transcript files are live and later hashes will differ. |

All 17 incident records, including exact requested/returned limits and retry prohibitions on evidence reuse, are preserved in `.ultramath/smy0bmgmw/m1/launch-incidents.json`, copied from `research/green-37/round-07-common-shift/launch/launch-incidents.json`; both had SHA-256 `e65ae82b55ad63940dce21a78bd14062bfe3ced506fc2074af34c06cf95ddfcd` when copied. Counts: 6 primary + 4 shadow + 7 monitor = 17, every disposition `STOPPED_EXCLUDED`. None of `smy0baz9z`, `smy0bbpvr`, `smy0bcfcz`, `smy0bd4e7`, `smy0bdvf8`, `smy0bexfq`, `smy0bg2sv`, `smy0bgmuv`, `smy0bh61p`, `smy0bhu5y`, `smy0bionk`, `smy0bj56x`, `smy0bjojq`, `smy0bkble`, `smy0bkugk`, `smy0blb71`, `smy0blukk` is an evidence source for this ledger.

## Registration denials preserved

The transcript extraction preserves every refusal verbatim with line numbers and tool results:

- Primary m2: five duplicate-direction refusals at lines 32, 45, 53, 59, 61 (matched respectively to existing d2, d3, d4, d1, d5), then accepted d6 at line 63.
- Primary m3: two refusals at lines 32 and 42 (d2 and d1), then accepted d3 at line 44.
- Primary m5: two refusals at lines 36 and 46 (d2 and d1), then accepted d4 at line 48.
- Primary m6: two refusals at lines 50 and 60 (d1 and d3), then accepted d5 at line 67.
- Shadow m1: line 16 refused because direction exceeded 600 bytes; shorter direction accepted as d1 at line 18.

No `ultramath_abandon` or `ultramath_submit` event was observed in the admitted primary/shadow transcripts at the 16:06:52 extraction. This is an incomplete observation, not a claim that none occurred later.

## Open custody checks as of 16:08:09

1. **Sign convention conflict:** shadow plus-sign derivation uses $d(A)=(P_s(A)-P_r(A))/(r-s)$; primary m1/m3 cite Davis's $P_\ell(a,d)=a+\ell d$ and derive minus. Required brief correction is recorded, but mathematical resolution is explicitly out of monitor scope.
2. **No mathematical lead verification:** events.jsonl contains only launch and brief gate events. No lead-verified proof, counterexample, review, independence grant, or admission was observed.
3. **Below-cubic boundary:** member claims describe an existing saturated-branch route and an open below-cubic strengthening. Any later below-cubic promotion requires exact full premises and authorized review; none is granted here.
4. **Primary proof artifacts pending:** member directories were empty at 16:05; transcripts alone are claims. Final artifacts, controls, abandonment/submission events, and terminal statuses remain to be observed.
5. **Shadow review incomplete:** only the independent shift audit/control was observed; the later independent counting attempt and selected-primary review were not yet present.
6. **Stale roster fields:** `roster-v2.json` is a launch-time snapshot. Monitor `PENDING_DIRECTION` is stale after d1 registration, and all `RUNNING` statuses require fresh observation rather than being treated as current terminal state.
7. **Schedule/roster semantics:** schedule-v1 `max_swarms=1` versus roster-v2's primary+shadow+monitor role launches needs owner semantics; the total admitted active membership is nevertheless exactly the declared cap of 8.


## Chronological continuation — 16:15:30 through 16:17:16

| Time | Class | Custody event |
|---|---|---|
| 16:15:30 | OBSERVED ARTIFACT | Primary m1 now had `proof.md`, `controls.py`, `controls.out`. The report title and scope limit its claimed proof to Davis's original maximizing/cubic branch; Section 9 expressly disclaims below-cubic closure and a full-premise counterexample. `controls.out` ends `ALL EXACT CONTROLS PASS`. These are member artifacts, not lead-verified results. |
| 16:15:30 | OBSERVED ARTIFACT | Primary m2 had `controls.py`, `controls.out` but no report. Output records PASS for roster, height, projective/shift, cubic, collision, dyadic, and scalar controls, then `SCOPE: finite/symbolic controls only; no asymptotic premise or full-premise countermodel checked`. Board finding f7 (m2 line 87) claims an $M^{o(1)}$ height-roster bound under an additional simultaneous choice $\log T'=o(\log T)$ and $o(\log M)$, and expressly denies that this uniformizes an average $o(1)$ error. |
| 16:15:30 | OBSERVED ARTIFACT | Primary m3 had `middle_incidence.md` and four control/output files. The report claims an exact legal-$Y$-support reduction and finite outer-only obstruction, explicitly labels the models adverse rather than full-premise counterexamples, constructs no reservoir, and leaves the below-cubic counting input open. Observed outputs for 2, 8, and 20 shifts report PASS with omitted global premises printed explicitly. |
| 16:15:30 | OBSERVED ARTIFACT / INCOMPLETE CHECK | Primary m5 had `report.md`, `controls.py`, `controls.out`. The report claims only the literal saturated Davis branch and expressly makes no below-cubic claim. However, `controls.out` ends with `AssertionError` at `controls.py` line 246 (`assert nontrivial_strata > 0`) after earlier PASS lines. Therefore the recorded control run is incomplete/failed, not a passing verification of the report. |
| 16:15:30 | OBSERVED ARTIFACT | Primary m4 and m6 still had no member files at the directory inventory. Their board statements remain claims: m4 f6/f10 concern an A-fiber reduction and sign convention; m6 f11 gives a conditional relaxed-reservoir criterion while expressly stating that its same-$(Y,J)$ subreservoir premise is missing. No existence or below-cubic promotion follows. |
| 16:15:30 | OBSERVED ARTIFACT | Shadow m1 had `independent_counting.md`, `direct_saturation_proof.md`, revised `shift_audit.md`, revised `shift_check.py`. `independent_counting.md` calls itself a pre-primary-review partial record: exact reductions but no below-cubic joint estimate and no full-premise counterexample. `direct_saturation_proof.md` separately claims a saturated-branch proof and expressly disclaims the below-cubic assertion. The shadow has not thereby received independence or acceptance authority. |
| 16:15:30 | MEMBER CLAIM | Shadow transcript line 69 acknowledged the primary convention conflict; line 73 says plus belongs to $P_\ell=a-\ell d$ and minus to pinned `strict.md`'s $P_\ell=a+\ell d$. Revised `shift_audit.md` now contains G37-SIGN-B with the same distinction and corrects any suggestion that changing only $d(A)$ changes $Y$. |
| 16:15:30 | OBSERVED ARTIFACT / REFERENCE GAP | At this inventory, shadow `direct_saturation_proof.md` referenced `saturation_check.py`, but that path had not yet appeared. This was a point-in-time incomplete observation, not a permanent absence finding. |
| 16:17:16 | OBSERVED ARTIFACT / PARTIAL RESOLUTION | `.ultramath/smy0big2u/m1/saturation_check.py` was present by the 18-file inventory in `.ultramath/smy0bmgmw/m1/artifact-inventory.json`. Presence resolves only the earlier absence; no monitor execution or lead verification is inferred. |
| 16:17:16 | OBSERVED ARTIFACT / UNRESOLVED REFERENCES | `.ultramath/smy0bfqy5/m5/Algebra.lean` and `.ultramath/smy0bfqy5/m5/lean.out` were still absent, although m5 `report.md` Section 10 references both and says the latter records a compiler run. No Lean checking was observed. |
| 16:17:16 | LEAD-VERIFIED status unchanged | Shared `events.jsonl`, `roster-v2.json`, and `launch-incidents.json` retained their earlier SHA-256 values. The gate log still had exactly two events (LAUNCH and BRIEF); no mathematical verdict, terminal roster reconciliation, or new incident was observed. |

Point-in-time artifact paths, byte counts, mtimes, and hashes are in `.ultramath/smy0bmgmw/m1/artifact-inventory.json`; the 16:15 transcript refresh is in `transcript-observations.json`. No new `ultramath_abandon` or `ultramath_submit` was observed in that refresh.

### Below-cubic promotion audit at 16:17:16

No observed primary or shadow artifact promoted the saturated-branch argument to $1<h<\alpha$. Primary m1 Section 9, m5 Section 7, m3 Section 5, m6 finding f11, and shadow `direct_saturation_proof.md` Section 5 all retain an explicit boundary. Shadow `independent_counting.md` says the below-cubic joint estimate was not obtained. Accordingly, **no unsupported below-cubic promotion was observed in these artifacts**, but also no below-cubic closure or counterexample is verified. The saturated-branch proof claims themselves remain member/shadow claims pending authorized review; the monitor does not accept them.


## Chronological continuation — submissions and first rejection, observed 16:28:37

| Time | Class | Custody event |
|---|---|---|
| by 16:28:37 | MEMBER SUBMISSION RECEIPT | Primary m1/d1 submitted `proof.md`, `reservoir.md`, `controls.py`, `controls.out` (m1 transcript line 92; tool receipt line 93 `submitted:true`). Claim is explicitly limited to the literal full maximizing branch; common C,B,J survival and below-cubic remain unproved. Receipt is not judge acceptance. |
| by 16:28:37 | MEMBER SUBMISSION RECEIPT | Primary m2/d6 submitted `height_roster.md`, `controls.py`, `controls.out` (m2 lines 133–134). Scope expressly excludes below-alpha strengthening/full Green 37/countermodel. Receipt only. |
| by 16:28:37 | MEMBER SUBMISSION RECEIPT | Primary m3/d3 submitted `middle_incidence.md` and controls (m3 lines 102–103). It is explicitly a bounded G37-S2 candidate, not asymptotic closure, a reservoir, or a full-premise counterexample. Receipt only. |
| by 16:28:37 | MEMBER SUBMISSION RECEIPT THEN JUDGE REJECTION | Primary m4/d2 submitted `proof.md`, `controls.py`, `verification.txt` (m4 lines 99–100), then a user/judge message at line 101 rejected the solution. The judge called the full-branch entropy argument and controls “substantially sound” but required source-correspondence repair: pinned `strict.md` uses $P_\ell=a+\ell d$, forcing minus for $d(A_t)$; remove the unsupported $(d,c)\mapsto(-d,-c)$ invariance prose and keep non-closure scope. The judge observed byte-identical control replay but said it did not cure the convention error. Direction d2 remained held for one revision; this was not acceptance. |
| by 16:28:37 | MEMBER SUBMISSION RECEIPT | Primary m5/d4 submitted `report.md`, `controls.py`, `controls.out`, `Algebra.lean` (m5 lines 168–169). Claim is limited to the literal maximizing branch and expressly not below cubic. Receipt only. |
| by 16:28:37 | MEMBER SUBMISSION RECEIPT | Primary m6/d5 submitted `direct_entropy.md`, `controls.py`, `controls.out` (m6 lines 128–129). Claim is limited to the actual $h\ge\alpha$ branch; its relaxed reservoir lemma is conditional and existence remains open. Receipt only. |
| 16:28:37 | OBSERVED ARTIFACT / EARLIER GAPS RESOLVED | The 48-file inventory now included primary m5 `Algebra.lean` and `lean.out`, resolving their 16:17 absence as later appearance. Updated `controls.out` ends `ALL CONTROLS PASS; finite computations are not an asymptotic proof`; `lean.out` says `Lean elaboration: PASS (no warnings)`. These later artifacts do not erase the previously observed failed `controls.out` version, which remains recorded above. |
| 16:28:37 | OBSERVED ARTIFACT | Primary m1 added `report.md` and `reservoir.md`; m2 added `height_roster.md`; m4 added `proof.md`, controls and verification; m6 added `direct_entropy.md`, controls and output. Exact 16:28 hashes are in `artifact-inventory.json`; some live files changed during subsequent reads, so the inventory is point-in-time only. |
| 16:28:37 | SHADOW MEMBER CLAIM / NON-AUTHOR REVIEW | `.ultramath/smy0big2u/m1/shadow_review.md` was present. Its verdict asserts a valid direct proof only on Davis's actual maximizing branch, no common A,C,B,J reservoir or middle-survival theorem, exact S3 as a finite entropy lemma, no full-premise counterexample, and a sign-convention conflict. It expressly makes no journal/admission/release/acceptance decision. This monitor records, but does not adopt, those mathematical assessments. |
| 16:28:37 | SHADOW MEMBER CLAIM | Shadow findings f2/f3 (transcript lines 113–116) respectively claim the saturated direct proof and qualify the round-06 control: its general accumulation formula is not the chain law, but constant degree products make its implemented normalized law genuine; coverage is narrow (one bin pair, ratio 1). This corrects primary m5's earlier stronger transcript claim about non-genuine output weighting. |
| 16:28:37 | SCOPE ISSUE | Shadow transcript line 129 and `shadow_review.md` Issue G37-SCOPE-1 state that the frozen statement does not explicitly restrict $h$ to Davis's $h\ge\alpha$ branch. It recommends accepting the direct proof only with that scope and not as unqualified below-cubic/Green-37 closure. No lead gate decision implementing or rejecting that recommendation was observed. |
| 16:28:37 | OBSERVED ARTIFACT / REFERENCE GAP | Shadow `shadow_review.md` says outputs and exact paths are recorded in `verification.txt`, but no top-level `.ultramath/smy0big2u/m1/verification.txt` appeared in the 48-file inventory. Shadow `.scratch/primary_m*/` rerun copies and outputs were observed. Presence of a referenced summary file remains unconfirmed at this timestamp. |
| 16:28:37 | LEAD-VERIFIED status unchanged | Shared gate log still had exactly two events and unchanged hash `c4d864a8915fe9bd81941a89b46ae57429e1f2e0f045021c1cec4bf1eded5b7c`; roster and incidents hashes were also unchanged. No lead-verified mathematical result, independence grant, terminal status, or roster reconciliation was observed. |

No `ultramath_abandon` was observed. Primary m4 was revising after its first rejection; a second submission and its verdict, any judge verdicts for the other five primary submissions, and the shadow submission remained unresolved. All other submissions are receipts, not promotions.

### Control and scope qualifications at 16:28:37

- The updated primary m5 output records 217 lines, 46,945 legal tuples, 12,960 nontrivial varying-weight strata, and final PASS; this is a finite control only.
- Primary m6 output ends `NOT CHECKED: asymptotic graph entropy, below-cubic reservoir existence, full countermodel`.
- Shadow review says it independently reran primary controls from its own `.scratch/`; observed rerun files support the existence of those runs, but this monitor has not replayed or adopted the shadow's mathematical verdict.
- **No unsupported below-cubic promotion was observed in the submitted scopes.** The shadow expressly identifies such a promotion as the decisive scope risk. Any unqualified acceptance would be unsupported by the observed artifacts.


## Chronological continuation — roster reconciliation and resubmissions, 16:29:26–16:35:16

| Time | Class | Custody event |
|---|---|---|
| 16:29:26.494 | LEAD-VERIFIED launch metadata | Gate event 3, another `LAUNCH` with `requested_only=false`, roster SHA-256 `26e40f944fede50d8306b2c49093fed3ddcbd17ae3c8401033b0cf48359e449d`; event hash `ccda1255456a23831f52a1239688575c533cc8561ed5dec1669748621e6cd2fd`. Gate head sequence 3, log SHA-256 `709c94b84aaf46f0826b28cf404f3e7b3d8f96dd4db6228a4d104cf3455c35a6`. This verifies roster observation only, not mathematics. |
| 16:29:26.494 roster snapshot | OBSERVED ARTIFACT / STATUS REFRESH | Primary m1/d1, m2/d6, m3/d3, m5/d4, m6/d5 were `ENDED`; primary m4/d2, shadow m1/d1, and monitor m1/d1 were `RUNNING`. Monitor direction now reads `d1`, resolving the earlier `PENDING_DIRECTION` stale field. This snapshot predates the later m4 and shadow submissions below, so its two `RUNNING` fields are not current terminal-state evidence at 16:35. |
| by 16:35:16 | MEMBER RESUBMISSION RECEIPT | After the first rejection, primary m4/d2 posted correction f19 and resubmitted `proof.md`, `controls.py`, `verification.txt` (transcript lines 118–121). Revised Section 2 uses pinned $P_\ell=a+\ell d$, derives minus for $d(A_t)$, labels the campaign plus erroneous, preserves exact $Y$, and removes the unsupported coordinate bridge. Tool receipt says `submitted:true`; no second judge verdict was observed. |
| by 16:35:16 | OBSERVED ARTIFACT / REFERENCE GAP RESOLVED | `.ultramath/smy0big2u/m1/verification.txt` is now present (7869 bytes at inventory), resolving its 16:28 absence as later appearance. It records four shadow checks, copied primary reruns, and m5 scalar Lean elaboration, with explicit `BOUNDARY: no asymptotic Lean formalization and no repository-wide tests`. `reviewed_primary.sha256` freezes reviewed primary source hashes. |
| by 16:35:16 | SHADOW SUBMISSION RECEIPT | Shadow m1/d1 posted completion f4 and submitted `shadow_review.md`, `direct_saturation_proof.md`, `shift_audit.md`, `verification.txt` (transcript lines 167–170). Its report expressly says the direct proof is only on Davis's $h\ge\alpha$ branch, not below-cubic/common-shift closure; S1 is outer-only, S2 has no survival theorem, S3 is exact, and no full-premise counterexample was produced. Receipt only; no judge verdict observed. |
| 16:35:16 | OBSERVED ARTIFACT | Inventory has 51 files including shadow scratch copies. Non-scratch current hashes are in `.ultramath/smy0bmgmw/m1/artifact-inventory.json`. Primary m4 revised `verification.txt` reports source-convention and all finite controls PASS; shadow reviewed hash file uses revised m4 proof hash `63a708a08fa77392a01b02e8b2c58df61e267eea14745a1ab5191d4210d8ab4e` and controls hash `e52b7af084b13e16ec290396327f353c8c294ab15ab765f8d5d0060cbc91e9c9`. |
| 16:35:16 | LEAD-VERIFIED mathematical status unchanged | Gate log has three events, all metadata (`LAUNCH`, `BRIEF`, `LAUNCH`). No lead-verified proof, counterexample, independence grant, admission, review verdict, or below-cubic promotion was observed. Shared incidents remained unchanged at 17 `STOPPED_EXCLUDED` records. |

No `ultramath_abandon` event has been observed in any admitted transcript. Unresolved checks now are the second m4 judge verdict, the shadow judge verdict, any explicit verdicts for the other primary submissions, and a fresh roster snapshot after those submissions. Absence of a rejection message is not treated as acceptance.

### Scope audit at 16:35:16

The shadow submission and every primary submission retain the below-cubic limitation. The shadow additionally states that the frozen campaign text lacks an explicit $h\ge\alpha$ restriction. Thus the observed record supports neither an unqualified Green-37 promotion nor a below-cubic promotion. The direct endpoint candidates, exact outer-reservoir/support/bin lemmas, and finite controls remain separate custody categories and non-author claims pending the relevant judges/lead.


## Final observation checkpoint — 16:41:34

No new admitted-transcript events were observed after the m4 resubmission and shadow submission. The shared gate log remained at sequence 3 (`LAUNCH`, `BRIEF`, `LAUNCH`), and the roster remained the 16:29:26 snapshot: five primary members `ENDED`, primary m4 `RUNNING`, shadow `RUNNING`, monitor `RUNNING`, all with directions filled. Because m4 and the shadow subsequently received submission receipts, those two `RUNNING` values are explicitly **stale/unreconciled at this checkpoint**, not reliable terminal states.

The incident log remained unchanged (17 records, SHA-256 `e65ae82b55ad63940dce21a78bd14062bfe3ced506fc2074af34c06cf95ddfcd`). No judge verdict on the m4 resubmission, no shadow verdict, no explicit verdict for the other primary submissions, no new gate event, no abandonment, and no lead mathematical verification was observed. This concludes an incomplete custody observation, not an acceptance decision.
