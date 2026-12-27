# Read-only custody evidence — conditional reverse-fiber defect

Monitor: `smy062z9i/m1`. Attempt: `um-30a132a17e3e51f24d4dbe8910e84a3447a5ecc6b764a56d933192ce677c48bf`.
Scope: custody and evidence provenance only. This record does **not** promote mathematical status, grant independence, write the SnakeMath journal, or edit shared files. Primary: `smy05zxft`; bounded shadow: `smy0618c1`. All observations below are read-only.

## Source roots and frozen custody

Project root: `/workspace/nucleus/work/projects/p-3518da958f1f49cea9a66daae728c73e/repo`.

- Frozen brief: `research/green-37/round-05-conditional-defect/launch/brief.md` (3645 bytes; observed SHA-256 `cccac94db1bb7646b4eed1bccb6986f0e62fd6707c9fa56a2769f3d7afd91d6d`, matching launch event 2).
- Exact source statement: `research/green-37/round-05-conditional-defect/campaign/statement.md` (928 bytes per Mathfile; observed SHA-256 `2662da21ddc6ffb472eeb00243e5cdd7eb4429200c541308ef0a33529c65bd0d`, matching claim revision/source hash).
- Campaign control: `research/green-37/round-05-conditional-defect/campaign/Mathfile.yaml`; source owner `project-controlled-green37`, source commit `34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1`, allocation `green37-conditional-defect-r5`, authority SHA-256 `2add57a26c497f92e8f8c589a6d0a0caaa073ac19b68d90b8f59d4bc6f94d418`.
- Launch records: `research/green-37/round-05-conditional-defect/launch/{launch-requested.json,launch-request.json,plan.json,schedule-v1.json,events.jsonl,head.json,launch-incidents.json}`.
- Campaign SHA-256 `72964a79326f0a4175eef4a643f034e0ca8d10b1877d58aa90e10598a4a28656`; card SHA-256 `3b98253f14e2d90c9fe12e2f2ae3ef03a07d244a66cf7830ea96af666b030f3e`; checkpoint SHA-256 `3879ebfa5755cb4720042d75cb87ee6c8dbee7ac9b4fad37b822c52490a15449`; schedule SHA-256 `61145355cabe09bf0e5d612f948c8c3867ded45f446c1976c992f1cbddeaa296`.
- Referenced briefing roots in member assignments: `research/green-37/round-04-reverse-fiber/README.md` and `research/green-37/round-03-subextremal-fibers/m8-reverse-fiber/below_cubic_reverse_fiber.md`.

## Roster and limits

`launch-requested.json` specifies active member cap **8**, externally active members **0**, and no external allocations. Requested/observed cohorts:

| Role | Swarm | Members | Minutes | Member steps | Model |
|---|---|---:|---:|---:|---|
| primary | `smy05zxft` | 6 (`m1`–`m6`) | 120 | 150 | `moonshotai/kimi-k3.1-pro` |
| shadow | `smy0618c1` | 1 (`m1`) | 90 | 120 | `moonshotai/kimi-k3.1-pro` |
| monitor | `smy062z9i` | 1 (`m1`) | 90 | 60 | `moonshotai/kimi-k3.1-pro` |

Total requested active members: 8. The attempt/card limit is 7200 seconds. `schedule-v1.json` separately records primary-schedule limits `max_swarms: 1`, `members_per_swarm: 6`, `member_steps: 150`, `active_member_cap: 8`; this is not silently treated as a description of the three-role requested roster.

Stopping requires 7200 seconds **or** a checked proof/counterexample **and independent shadow review**. Re-entry requires roster/current-state reconciliation and no duplicate attempt. Local XOR, dropped outer caps, absent q-maximality, and scalar-only models are adverse controls, not closure.

## Chronological evidence ledger

Each entry has exactly one evidence class. Transcript line numbers refer to the JSONL snapshot at the stated observation time and may grow by append only.

### Observed artifacts

- **2026-12-23T13:30:04Z — launch/source custody.** Observed all files listed under Source roots. `events.jsonl` SHA-256 is `50834833620f251dddcecb2056204bbb25651ab433ecf47fb9844913965bee7e`, matching `head.json.log_sha256`; `head.json` is sequence 2 with event hash `0547be952f964c79ee90731ac7c86f64b0b4cde8303f73b4b6885fdcdf86f7c9`.
- **2026-12-23T13:30:04Z — roster directories.** Observed `.ultramath/smy05zxft/{m1,m2,m3,m4,m5,m6,transcripts}/` and `.ultramath/smy0618c1/{m1,transcripts}/`. Primary transcript line counts were m1=65, m2=42, m3=70, m4=47, m5=69, m6=54; shadow m1=37. Every primary/shadow member artifact directory was empty at this snapshot. No proof, counterexample, independent-review artifact, submission, or verdict file was observed.
- **2026-12-23T13:30:04Z — round tree.** The exact observed root is `research/green-37/round-05-conditional-defect/`. Its only files were the two campaign files and eight launch files named above. No admission, review, return, or journal artifact was observed in that tree.
- **2026-12-23T13:32Z — board registrations reconstructed from observed tool results.** Primary registrations: m4=`d1` (direct q-maximality/CI-recovery), m2=`d2` (projective/height transport), m5=`d3` (exact finite full-chain controls), m6=`d4` (recovery-to-sumset), m3=`d5` (variational/convex dual), m1=`d6` (algebraic-matroid linearization). Shadow m1=`d1` (independent derivation, then primary-artifact audit). These observed registration results supersede the earlier transient pending-registration concern; they do not certify any result.

### Member-reported claims (not lead-verified)

- **Primary m4, transcript L36, observed 2026-12-23T13:29Z:** reported that recovery gives only `0 <= w_r <= b_u` and unconditional q-maximality does not itself control the conditional interaction. This is a member derivation claim, not an accepted obstruction.
- **Primary m4, transcript L42, observed 2026-12-23T13:29Z:** reported a possible saturated second-cut route through `H(Y,P_r(A)) <= 1+z_0+o(1)` and `a_y=b_r+w_r`, explicitly saying it was still being checked. Not closure.
- **Primary m5, transcript L54/L64, observed 2026-12-23T13:29Z:** announced exact finite controls and later claimed the frozen text contains a saturated projection-cap route. No artifact was present.
- **Primary m5, transcript L68, observed 2026-12-23T13:30Z:** reported that the cap calculation closes only at the cubic root and below it exceeds `a_y/h` by `-(h^3-4h+2)/(h(h-1))` for `q=2,y=h`; reported testing whether q-supremum supplies another cut. This qualifies rather than verifies m4's possible route.
- **Shadow m1, transcript L24, observed 2026-12-23T13:29Z:** stated an intention to keep independent derivation separate from later artifact audit. This is a protocol statement, not evidence that independence or review has completed.

### Lead-verified results

- **2026-12-23T13:23:57.110Z — event 1, `LAUNCH`:** actor `lead`, source `lead_observed`, state `VERIFIED`; detail explicitly says `requested_only: true`, roster SHA-256 `21aaf8c83ad50812496fa8540d2bc0f72afc080e2e822ae221bbb960aa1dcac1`. This verifies the recorded request only, not mathematical completion.
- **2026-12-23T13:24:05.487Z — event 2, `BRIEF`:** actor `lead`, source `lead_observed`, state `VERIFIED`; brief SHA-256 and 3645-byte size match the observed brief. Event hash is the sequence-2 head hash above.
- **As of 2026-12-23T13:30:04Z:** no lead-verified proof, counterexample, witness check, independent review, admission, return, stop gate, or journal event was observed. Mathematical status remains unpromoted.

### Denied/stopped actions and operational incidents

- **2026-12-23T13:25:29.128Z — `smy060c09`, requested shadow:** `launch-incidents.json` records invocation without explicit members/minutes/member_steps; returned an unintended 8-member cohort (`m1`–`m8`), 100 steps and 1600-minute budget-derived deadline instead of 1/90/120. Recorded action: immediate `ultramath_stop`, all eight stopped; disposition `STOPPED_EXCLUDED`; every artifact/evidence item excluded; no evidence reuse.
- **2026-12-23T13:26:24.638Z — `smy061mwf`, requested monitor:** same omitted-limits error; unintended 8 members, 100 steps, 1600 minutes instead of 1/90/60. Immediate stop recorded; all eight stopped; `STOPPED_EXCLUDED`; no evidence reuse.
- **2026-12-23T13:26:56.341Z — `smy062beo`, requested monitor:** repeat omitted-limits error; unintended 8 members, 100 steps, 1600 minutes instead of 1/90/60. Immediate stop recorded; all eight stopped; `STOPPED_EXCLUDED`; no evidence reuse. These three cohorts are incident records only, not valid cohorts or evidence sources.
- **Primary startup, observed 2026-12-23T13:31Z:** numerous malformed board lookups were denied with `no direction ...` before registration (counts at that snapshot: m1=22, m2=10, m3=24, m4=16, m5=24, m6=12; shadow m1=9). These are operational denials, not findings.
- **Primary duplicate-direction refusals, observed 2026-12-23T13:32Z:** m1 was refused against d2/d1/d3/d1/d5 before obtaining d6; m3 against d1/d4 before d5; m5 against d1 before d3; m6 against d1/d2/d3 before d4. m2 and m4 obtained d2/d1 without a duplicate refusal. Shadow m1 obtained d1. Refused proposals are not abandoned accepted directions.
- **Parent-path file reads, observed 2026-12-23T13:32Z:** `fs_read` calls using `../../../research/...` were denied as `invalid resource path segment`: primary m1 one, m2 four, m3 four, m6 four; shadow m1 three. These denials are preserved even where later shell reads occurred; they do not establish missing source files or mathematical failure.
- **Monitor setup, 2026-12-23T13:33Z:** an attempted `fs_create` at bare path `evidence.md` was denied as outside the held scope; the record was then created at the explicit own-directory path `.ultramath/smy062z9i/m1/evidence.md`. No shared file was written.

### Abandoned directions

- **As of 2026-12-23T13:32Z:** no `ultramath_abandon` result was observed in the valid primary or shadow transcripts. Duplicate-registration refusals above are not relabeled as abandonments.

### Unresolved checks / pending or stale-status problems

- **Open:** no complete primary candidate artifact, exact full-premise counterexample, runnable witness check, independent shadow artifact, or lead verdict has been observed.
- **Open:** m4/m5 projection-cap remarks require an artifact and checking of moving-height uniformity, q-supremum, all recovery maps, outer caps, conditional independence, direction uniqueness, and quantifier order. m5's reported below-cubic deficit must not be omitted if that route is later presented as closure.
- **Open:** shadow independence is a requirement to verify from chronology/artifacts, not a status granted by its role or prose. At the snapshot no independent derivation artifact existed.
- **Resolved transient:** primary m1 initially had no accepted direction while trying duplicates; d6 was subsequently registered. All six primary members and the one shadow member then had observed accepted registrations.
- **Stale-status caution:** board pages embedded in transcripts are historical snapshots, not a live lead gate. No successful gate is inferred from them or from member prose.


## Update — 2026-12-23T13:40Z

### Observed artifacts

- **Shadow files first observed in `scan-001.txt` at 2026-12-23T13:39:55Z:**
  - `.ultramath/smy0618c1/m1/independent_review.md` — 7444 bytes, SHA-256 `ad23bc16e8934b9393a46df1df4030fec654054d9c8f4d488b51af6764eca770`, mtime `2026-12-23 13:39:42.705403623 +0000`.
  - `.ultramath/smy0618c1/m1/independent_checks.py` — 1907 bytes, SHA-256 `9d53583b12e8ef4b16deb71a04f9e303aec9023cbb8e253a0e86bf8be13576ba`, mtime `2026-12-23 13:39:42.705624154 +0000`.
  - `.ultramath/smy0618c1/m1/independent_checks.out` — 376 bytes, SHA-256 `1c3520dc48f6191c03f5f683dc6872e5914b0da797a990bf8c8aff6728621212`, mtime `2026-12-23 13:39:42.926354466 +0000`.
  The observed output ends `ALL INDEPENDENT ALGEBRA CHECKS PASS`. This is the shadow's recorded output; the monitor had not rerun the script at this observation, and algebra output alone is not a full-premise proof check or lead verdict.
- **Primary artifact inventory at 2026-12-23T13:39:55Z:** all six primary member directories remained empty. Primary board posts are claims/findings, not artifact files.
- **Lead head at 2026-12-23T13:39:55Z:** unchanged at sequence 2; `events.jsonl` remained two lines with the same hash. No new lead-verified event.
- **Additional source roots observed and hashed:** `research/green-37/round-04-reverse-fiber/README.md` (4839 bytes, SHA-256 `437610494c32ee05ae3c1df112426dae9e661c58cf5d7f1910f1f768e01923b2`); `research/green-37/round-03-subextremal-fibers/m8-reverse-fiber/below_cubic_reverse_fiber.md` (11318 bytes, SHA-256 `ef4bdc1eaebdfd05147729311b1a2d6add55dcacc01a67d561c05e68b25172bf`); and the shadow artifact's declared additional source `research/green-37/round-02-non-averaging/m2-strict-improvement/sources/strict.md` (23669 bytes, SHA-256 `b377f4fc27d2a375cc39a17a09a5847b213f19841fd6cd4392dd1d93761a3f0c`). `strict.md` line 3 itself says author-checked, with no independent review or Lean verification.

### Member-reported claims (not lead-verified)

- **Primary m2 finding f1 (`smy05zxft/transcripts/m2.jsonl` L43–44):** posted the projective second-cut closure candidate and explicitly said moving-r uniformity and recovery maps were still being checked. At L47 m2 reported discarding the endpoint-only closure claim because the live problem was described as below-cubic; this is a claim refinement, not a formal direction abandonment.
- **Primary m4 finding f2 (`smy05zxft/transcripts/m4.jsonl` L48–50):** posted the same general second-cut route from projective mobility/q-supremum, with checks still pending; stated the required smaller-height family is outside `F ∪ {s,u}`.
- **Primary m5 finding f3 (`smy05zxft/transcripts/m5.jsonl` L76–77):** posted an adversarial scope correction: the saturated scalar equality uses `h^3-4h+2=0`; below the cubic the old cap has positive defect and a stronger cut would be needed. This directly limits any unqualified closure reading of f1/f2.
- **Primary m3 (`smy05zxft/transcripts/m3.jsonl` L77/L82):** reported the same possible route and said a proof with cubic-root scope was being written. No artifact was yet present.
- **Primary m6 (`smy05zxft/transcripts/m6.jsonl` L59/L63):** reported that three small linear projections cannot model the regime and reformulated the target as a stronger joint cap. These are member derivations without an artifact at the snapshot.
- **Shadow m1 finding f1 (`smy0618c1/transcripts/m1.jsonl` L46–47):** reported an independent derivation completed before primary artifacts, pointing to the three observed files. The artifact claims the bound after forced full-chain saturation `h=alpha,q=2,y=h`, for available `r` outside `{s,u}` in the original smaller-height range. It explicitly excludes `r=u` and makes no separate claim at `r=s`.
- **Shadow audit chronology:** the derivation file write precedes the first observed primary-artifact search at transcript L52, and the shadow states at L48 that it is beginning that audit. This supports the observed ordering only; it is not a grant of independence and does not exclude other unobserved context.

### Denied/stopped actions and incomplete observations

- **Shadow transcript L38–39:** bare-path `fs_create independent_review.md` was denied `permission_denied` as outside held scope. The actual files later appeared through other commands; the denial remains recorded and is not treated as artifact absence.
- **Shadow transcript L52–53:** a broad read-only listing/search command ran but its 66298-character result exceeded the 64000-character return limit; the model did not receive the whole output. That observation is explicitly incomplete and no fact is inferred from the unseen portion.
- **Shadow transcript L62–63:** bare-path `fs_read independent_review.md` failed `No such file or directory`; the explicit project-relative artifact path was subsequently observed by the monitor. This tool-path failure is not evidence that the artifact did not exist.
- No additional stopped valid cohort was observed. `smy060c09`, `smy061mwf`, and `smy062beo` remain excluded incident cohorts only.

### Abandoned directions

- No `ultramath_abandon` call/result was observed through 2026-12-23T13:39:55Z. m2's statement that it is discarding an endpoint-only **claim** is not relabeled as abandoning d2.

### Unresolved checks / stale-status problems

- **Source-status tension:** round-04 `README.md` lines 68–78 says the bound was not proved and that the requested estimate still requires (T), while also saying this is exactly what the original projection bound supplied at the endpoint. `strict.md` second cut/equation (7) states `H(P_r(A)|Y) <= b+o(1)` with `b=a_y/h` at the cubic, uniformly outside `F ∪ {s,u}`. The shadow's candidate is precisely a derivation from that existing bound. The lead must reconcile why this was classified as missing; the monitor does not resolve it.
- **Quantifier reconciliation:** frozen `statement.md` introduces `Z_r` for available `r != u` and asks for every available `r` in the required smaller-height range; `strict.md` and the shadow candidate use available `r != s,u`, with the finite exception set `F` in the uniform smaller-height statement. Whether `s` and `F` are intended exceptions must be checked explicitly rather than silently widening or narrowing the target.
- **Below-cubic language:** m2/m5 describe a live below-cubic saturated scalar branch, whereas `strict.md` assumes `h >= alpha` and derives forced saturation at `h=alpha`. Any candidate must state which full-chain regime it addresses; scalar below-cubic calculations are not automatically full-premise obstructions.
- **Review status:** the shadow has an independent derivation candidate and recorded algebra checks, but no completed primary-artifact audit, independent-review verdict, lead verification, or stopping-gate event was observed. Primary candidates still lack artifact files.


## Update — 2026-12-23T13:50Z

### Observed artifacts

- **New launch record:** `research/green-37/round-05-conditional-defect/launch/roster-v2.json` is present. It records actual starts: primary `smy05zxft` at ms `1798032283964`, 6 members/120 minutes/150 steps, all six `RUNNING`; shadow `smy0618c1` at ms `1798032344740`, 1 member/90 minutes/120 steps, `SUBMITTED`; monitor `smy062z9i` at `2026-12-23T13:27:06.297Z`, 1 member/90 minutes/60 steps, `RUNNING`. Actual and requested limits match; total remains 8, externally active 0. The file's ordinary SHA-256 is `a970f06174a61475ce63023cfd2551bfcf35a0f4322eab4f12cac4c8624969a4`; the event's `roster_sha256` is a distinct recorded field and is not assumed to be this file hash.
- **Primary m3 candidate:** `.ultramath/smy05zxft/m3/proof.md` appeared during `scan-002.txt` at 12371 bytes/SHA-256 `d38089288848dff5bdf9c64df4c4dd96f3429e4a98cd1ef006264c5d83822048`, then changed before a subsequent read to 12717 bytes/SHA-256 `7658ac22b14decfe7cb63296680ead24e299c1ea89153c3378689c7dc7735b1b`, mtime `2026-12-23 13:48:36.714537998 +0000`. This proves the earlier inventory was a moving snapshot, not a stable final hash. `.ultramath/smy05zxft/m3/probe.txt` also exists (6 bytes, SHA-256 `25be323556dad377abb57fe7ec8c4b99a6527f488dda28d0c9b686528659c909`).
- **Primary m4 candidate:** `.ultramath/smy05zxft/m4/proof.md`, 13941 bytes, SHA-256 `959373767936026f3549719bee22622360f349eb2baac37dd2c9b2d769712a8c`, mtime `2026-12-23 13:48:01.313862629 +0000`.
- **Shadow final review/update:** `.ultramath/smy0618c1/m1/shadow_review.md`, 5770 bytes, SHA-256 `2772a711fb63e3c2776ddd6b56b4af5ab9e32d4d46b79e1f10ddd2538bcf4775`; `independent_checks.py` updated to 2699 bytes/SHA-256 `2d190ac5850c597bbee527b13ee3f4026dad3bbec5a821e7e8b0fd67d1a701eb`; `independent_checks.out` updated to 557 bytes/SHA-256 `f1554c342f0f6749d3aac747b60dc4263baf2e0573e0b8f50da9ee7bacae0ded`. The updated recorded output includes below-alpha and sufficient-vs-necessary cap controls and ends `ALL INDEPENDENT ALGEBRA CHECKS PASS`; this remains a member artifact, not a lead check.

### Member-reported claims (not lead-verified)

- **Primary m3 proof:** claims a full-chain endpoint proof under `h >= alpha`, deriving saturation and stating uniformity for available `r` outside `F ∪ {s,u}`, `ht(r) <= T'`; explicitly makes no stand-alone below-cubic claim and no claim at the deleted joining parameters. It says `controls.py` checks scalar/projective identities.
- **Primary m4 proof:** claims endpoint closure plus an exact below-cubic residual `delta(h)=-(h^3-4h+2)/(h(h-1))`; labels its `h=5/3` graph model an adverse control, not a full-premise counterexample. Its verification section names `controls.py`, `local_control.out`, and `Algebra.lean`.
- **Primary m2 finding f4 (`smy05zxft/transcripts/m2.jsonl` L65–66):** formally posted a scope correction to f1: cubic endpoint only; no below-alpha closure claimed.
- **Primary m4 transcript L54–56:** explicitly retracted an unqualified general closure reading and described a bounded split between the actual extremal branch and below-cubic remainder.
- **Shadow finding f2 and submission (`smy0618c1/transcripts/m1.jsonl` L80–85):** reported a completed audit of primary m2–m6 transcript claims and submitted four files. The tool result was `{"direction":"d1","submitted":true}`. This confirms submission custody only, not judge acceptance, mathematical verification, or independence. No full-premise counterexample was reported.
- **Shadow review coverage statement:** `shadow_review.md` says it inspected transcript claims when no primary non-transcript proof files existed and no primary return artifact existed. It checks the endpoint route, below-cubic correction, sufficient-vs-necessary auxiliary cap wording, and quantifier controls. It also says the launch log then stopped at `LAUNCH` and `BRIEF`; that was time-bounded and is now stale after events 3–4.

### Lead-verified results

- **2026-12-23T13:46:52.936Z — event 3, `LAUNCH`, `DENIED`:** lead-observed validation error: `'members' is a required property` for `launches[2].actual` (monitor `smy062z9i`). The displayed actual object had swarm/member_steps/minutes/model/start/member detail but lacked the required numeric `members`. Event hash `0ae3d5ec499176b9c763fd8303d21e68568810360fafee7b056b04d2e3f076d6`; error was not truncated.
- **2026-12-23T13:47:00.518Z — event 4, `LAUNCH`, `VERIFIED`:** `requested_only:false`, roster SHA-256 field `862bf6e0ce0eef459cc8175a733a034d3f3d5e169d9308f089aec0589c31cbd0`; event/head hash `82d5169960dc84f903524fd78d898dedb3042cc6b8b5c699890a29619a652413`. `events.jsonl` is four lines, SHA-256 `5c7691ccff11f7660425ee22b45bfb2e2a757f9b5955ea4ef04dfd398b4e34ae`, matching the sequence-4 head. This verifies corrected actual launch custody only.
- **Still absent:** no lead-verified proof/counterexample, witness validation, shadow-review acceptance, return/admission, stopping gate, or journal event. Sequence 4 must not be read as mathematical acceptance.

### Denied/stopped actions

- Primary m3 transcript L84–85 and m4 L56–57 record bare-path `fs_create proof.md` denials (`permission_denied`), followed by explicit own-path writes. Those denied writes did not modify shared files; the observed artifacts are separate later writes.
- Event 3 is a lead-observed denied launch-record validation action, preserved above. No new cohort stop was recorded; the three unintended 8-member cohorts remain `STOPPED_EXCLUDED` and unused as evidence.

### Abandoned directions

- No `ultramath_abandon` result was observed through `scan-002.txt`. Claim retractions/corrections by m2 and m4 are not formal direction abandonment.

### Unresolved checks / stale-status problems

- **Shadow coverage gap:** the submitted shadow audit explicitly predates and therefore does not inspect the newly appeared primary m3/m4 `proof.md` files. Do not infer that those final primary artifacts have independent shadow review from the shadow's earlier transcript audit.
- **Referenced-file completeness at the 13:48:28Z scan:** primary m3's proof referenced `controls.py`, but only `proof.md` and `probe.txt` were observed in m3; primary m4's proof referenced `controls.py`, `local_control.out`, and `Algebra.lean`, but only `proof.md` was observed in m4. These references remain unresolved until the files and run evidence appear; no claim that the checks ran is promoted from the prose.
- **Volatile candidate status:** m3's proof changed after the scanner hashed it. Any later custody report must rehash the exact submitted version rather than reuse the earlier hash.
- **Scope/status reconciliation remains:** all three candidate/review documents limit the literal endpoint result to `r` outside `{s,u}` (with `F` in the moving range), while the frozen statement's abbreviated wording says available `r != u`. Below-cubic residual claims are not full-premise counterexamples. Round-04's unproved label versus `strict.md` equation (7) still requires lead reconciliation.


## Update — 2026-12-23T13:56Z

### Observed artifacts and submissions

- **Primary m3/d5 submitted at transcript L127–128:** `submitted:true` for `proof.md`, `controls.py`, `controls.out`. Direct 13:56 inventory hashes: `proof.md` 13921 bytes/SHA-256 `fec4a305217fed5af9f50890e8e6980254a58d07ae8cc2c7a48e54439923c3c4`; `controls.py` 2727 bytes/`0f955bc5f42ae2d310bb40443c09a2d00eb4418818f01f2d7289d222c8edf7f7`; `controls.out` 319 bytes/`fc69a008f1a0240e55ddfd26b85e74e77fb00bf52850b1895a2232bd28f1e90b`. This supersedes the earlier moving m3 hashes. Submission is not acceptance.
- **Primary m4/d1 submitted at transcript L85–86:** `submitted:true` for `proof.md`, `controls.py`, `Algebra.lean`, `local_control.out`. Direct 13:56 hashes: `proof.md` 14029 bytes/`57a1f2c4f1ccd23c887dc65398490d107378a7179b5d328ad95a8eda28a2e7bf`; `controls.py` 2578 bytes/`b0df9a61f9c5c29914fdf4f402b0b548c32c3f0b1f09fd8b500ba6fe7276fbfd`; `Algebra.lean` 1022 bytes/`662cfd4e0dd2aa51bcb45a8c42be8ff9b101faba997972be2d290bae47e0e791`; `local_control.out` 449 bytes/`7e9edd00fb8df17419821a4202c7b2cbf928d93fec9db63dfc35e121e1fbf8ed`. Additional observed files: `controls.out` 392 bytes/`8fff0a028ffb06202f53760496c8fc91be4309d27205c696340ba48c95ecf8c1` and `lean.out` zero bytes/`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`. A zero-byte Lean output file is not by itself treated as proof of a successful exit.
- **Primary m2:** `projective_transfer.md` 11888 bytes/SHA-256 `474e80bebb0d9a25234ddb9409b56e45c88d4de51918f0c2d6dbad0b9bc306f0`; at the direct 13:56 inventory `projective_controls.py` (4528 bytes) and `controls.out` (254 bytes) had also appeared. No m2 submission observed yet.
- **Primary m5:** `random_full_chain.py` 4040 bytes/SHA-256 `edcc3815ff72b2371fd64bb886db2703e8fea9bc95c8f693b461566061b053eb`; no run output or submission observed yet. m1 and m6 artifact directories remained empty.
- **Actual removal:** m3's 6-byte `probe.txt`, present at 13:48Z, was absent in the direct 13:56 inventory. It was a scratch probe, not a submitted artifact.
- **Scanner correction:** premature repeated `ARTIFACT REMOVED` lines for m3/m4 in `scan-003.txt` were a monitor delta-walking bug (global old-set compared before all members had been scanned), not observed deletions. Direct inventory confirms m3/m4 proof files remained. The scanner was corrected to compare only the current member subtree; only the repeated m3 `probe.txt` removal is confirmed by direct inventory. No custody conclusion uses the erroneous lines.
- **Lead head:** unchanged at sequence 4 in `scan-003.txt` (13:54:51Z); no mathematical gate.

### Member-reported claims (not lead-verified)

- **m3 findings f7/f9 and submission:** claims a complete full-chain `h>=alpha` endpoint proof with moving-height/rational-height checks and an exact below-alpha `K_r` bottleneck. It reports exact SymPy/projective controls and 244904 rational-height tuples passed; it expressly disclaims stand-alone below-alpha closure, a full-premise counterexample, and Green 37 closure.
- **m4 findings f6/f8 and submission:** claims the same bounded endpoint/below-cubic split and reports SymPy, four Lean scalar checks, and an exhaustive `2^18`-point local finite-field control passed. It expressly says `r=s` and the below-cubic assertion remain unproved, and its graph law is an adverse control only.
- **m1 finding f5 (`smy05zxft/transcripts/m1.jsonl` L99–100):** posted under kind `counterexample`, but its text is an algebraic scope correction showing the old cap's below-cubic gap; it supplies no full-chain witness. It must not be counted as a full-premise counterexample. m1 says cubic endpoint closure is valid and below-cubic closure remains missing.
- **m2 transcript L67:** reports an affine-covariance obstruction and a failed virtual-line transfer due to direction uniqueness; labels this a bounded partial, not below-cubic closure.
- **m5 transcript L80:** reports a random bipartite-graph asymptotic template with only two outer projection caps and expressly labels any resulting defect an adverse control, not a full counterexample.

### Denied/stopped actions

- Bare-path writes were denied for m2 `projective_transfer.md` (L67–69) and m5 `random_full_chain.py` (L80–81), followed by explicit own-path writes. No shared file was written by the monitor.

### Abandoned directions

- No `ultramath_abandon` result observed through 13:54:51Z. Scope corrections, bounded-partial submissions, and the virtual-line obstruction are not formal direction abandonment.

### Unresolved checks / stale-status problems

- m3 and m4 submission acknowledgments have no observed judge verdict or lead verification. The shadow's submitted review predates both final proof artifacts, so independent final-artifact coverage is still not observed.
- m2/m5 checks and any final report remain in progress; m1/m6 have no artifact. Four primary members had not submitted at the 13:54:51Z scan.
- Referenced m3/m4 check files have now appeared, resolving the earlier file-existence gap but not establishing lead verification. Exact output/exit provenance remains separate from member prose.


## Final observed update — through 2026-12-23T14:25:09Z

### Observed artifacts and submission custody

- **All six primary directions have submitted.** Submission results (`submitted:true`, not verdicts): m1/d6 at `smy05zxft/transcripts/m1.jsonl` L173–174; m2/d2 at m2 L106–107; m3/d5 at m3 L127–128; m4/d1 at m4 L85–86; m5/d3 at m5 L113–114; m6/d4 at m6 L131–132. Shadow m1/d1 submitted at `smy0618c1/transcripts/m1.jsonl` L84–85.
- **Final submitted artifact paths by direction:**
  - d6/m1: `.ultramath/smy05zxft/m1/report.md`, `controls.py`, `controls.out` (observed hashes respectively `1605490b6eb7214518e6fc061c6e455ad285dc8c36ee086cb97588de54c4cd56`, `8f73221477c017c8f67257ec0d15f5af157dc3991bbe89e8b1c43e9730014ff2`, `3fb9ab03b06789cb8eed75238752afb6f7032e1b1bda97ca0cda6effc983c622`).
  - d2/m2: `.ultramath/smy05zxft/m2/projective_transfer.md`, `projective_controls.py`, `controls.out` (final observed hashes `8dc5ea0d53aab32a68b77974c95ea73e1ad8acc1bf3301d455a05c9596b2dd97`, `cdc54fc563309add22c81cf67f1be31434c06e63ea479827a5d68293dafafc08`, `36c2ab3083938c3c3e99d37f1950235bf016f2d6f0ed36b7a7cb6e958a4585a6`).
  - d5/m3 and d1/m4: exact paths and final submitted hashes are recorded in the 13:56 update above.
  - d3/m5: `.ultramath/smy05zxft/m5/saturated_chain_control.md`, `.py`, `.out`, and `saturated_chain_control_p7.out` (observed hashes `89f348fbc57eb5979bae46fa232b5bb82b607d431d324c9519fb9bddd2aa66cb`, `9f9e5f2f721eaa871d9063ff219694324baad6f40d85263b17fe1f06103118e9`, `1d228dff12bb9e1fa02cb2cd15ba4ae8c6a3394aec4632cd0d39a6d5a38e3eb1`, `7a9b9e069643037bd496d55bb9caebdd30e794f1be38f575c4b54043d651894d`). Separate random-control artifacts also exist but were not the final submission's four paths.
  - d4/m6: `.ultramath/smy05zxft/m6/reverse_fiber_sumset.md`, `controls.py`, `controls.out` (observed hashes `aa4fc2d676fef7dcb57c928459d9cb047cdb246fc085bd28d899e5d8a9b80f9a`, `7373baaa9478f8130642b2ff9f6e8b4e5821ee76e53f1a38cb86298032d59755`, `a06b05835923d76b3bfee2b55bab423732660d9e9ef508176c56a010ea7566b6`).
  - Shadow d1: `.ultramath/smy0618c1/m1/{independent_review.md,shadow_review.md,independent_checks.py,independent_checks.out}`; final observed sizes/hashes are in the 13:50 update.
- **Quiescence:** at 14:25:09Z the transcript lengths remained m1=174, m2=107, m3=128, m4=86, m5=114, m6=132, shadow m1=85, unchanged from 14:16:12Z. No new artifact changes appeared in `scan-006.txt`.

### Member-reported claims (not independently promoted by monitor)

- All primary submissions describe bounded results: a cubic-endpoint argument and/or direction-specific partial analysis, with the below-cubic/general premise repair not closed. None claims a checked full-premise counterexample or Green 37 closure.
- m5/d3's deterministic `h=5/3` control reports `w_2=0` versus target `8/15`, with exhaustive p=5/p=7 outputs. Its own submission and output expressly disqualify it as a full counterexample: `P_2` is injective, `|P_2G|=M^(5/3)>M`, and rational growing-height/global-q premises are absent. The observed output ends `LOCAL TWO-CAP CONTROL ONLY: P2 is injective, so growing-height availability fails.` Thus board kind `counterexample` is not evidence of a valid full-premise counterexample.
- m1/d6 reports a linearization no-go and a finite boundary model that satisfies its local target; this is not a global extremal/growing-height witness. m2/d2 reports projective-transfer obstructions. m6/d4 reports an exact weighted-sumset representation. These remain scoped member claims except where a direct judge verdict is noted below.

### Primary judge verdicts directly observed (bounded only; not a SnakeMath launch gate)

The following are observed `verdicts` in board tool outputs, not inferred from member prose:

- **d1/m4, state `succeeded`:** `accepted:true` as a bounded cubic-endpoint proof plus exact below-cubic deficit reformulation, **not general closure**. Latest directly observed page: `smy05zxft/transcripts/m6.jsonl` L82–83 (also m1 L143–144 and m2 L96–97).
- **d2/m2, state `succeeded`:** `accepted:true` as bounded projective-transfer analysis and endpoint proof, **not below-cubic closure**. Latest directly observed page: m6 L82–84 (also m1 L145–146).
- **d5/m3, state `succeeded`:** `accepted:true` as an independent full-chain endpoint proof with variational/quantifier audit, **not below-cubic closure**. Directly observed at `smy05zxft/transcripts/m5.jsonl` L107 (and m1 L151–152, m2 L100).
- **d6/m1, state `succeeded`:** `accepted:true` as bounded cap analysis plus algebraic-matroid no-go and finite boundary control, **not below-cubic closure**. Directly observed at `smy05zxft/transcripts/m5.jsonl` L108.
- **d3/m5 and d4/m6:** their submissions are observed, but no subsequent judge verdict is visible in any valid transcript available to this monitor. Latest board pages seen before their submissions still said `active`; those pages are stale historical status, not current pending verdict proof.
- **Shadow d1:** no judge verdict is visible in its transcript; the last board page at L22–23 predates its findings/submission. Do not infer shadow acceptance or independence from submission.

These primary-judge acceptances are recorded with their exact limited scope. They are not equivalent to a lead `events.jsonl` mathematical verification, a SnakeMath return/admission, or final-artifact shadow review.

### Lead-verified launch results and stale roster status

- At 14:25:09Z `head.json` remained sequence 4, event hash `82d5169960dc84f903524fd78d898dedb3042cc6b8b5c699890a29619a652413`; `events.jsonl` remained four lines with SHA-256 `5c7691ccff11f7660425ee22b45bfb2e2a757f9b5955ea4ef04dfd398b4e34ae`. The four events are verified requested launch, verified brief, denied actual-roster validation, and verified corrected actual launch. There is no observed lead mathematical result or stopping event.
- `roster-v2.json` still lists every primary member `RUNNING`, although all six later submitted. It is the event-4 historical roster, not a reconciled current-state roster. Any re-entry must perform the required roster/current-state reconciliation rather than rely on these labels.

### Denied/stopped actions and monitor incidents

- Primary m6 had a bare-path `fs_create` denial (L68–70) and an edit denial at L107–108 because `old` occurred more than once; it later made explicit own-path writes/edits. Other bare-path denials are recorded in earlier updates.
- Monitor startup repeatedly used malformed board lookup parameters and received `no direction ...` errors before registering d1. An initial transcript-extraction command ran but its 69335-character output exceeded the 64000-character read limit; the monitor reran a bounded extraction and inferred nothing from the unseen output. These operational failures are not evidence about the mathematics.
- The unintended cohorts `smy060c09`, `smy061mwf`, `smy062beo` remain stopped/excluded and were never used as evidence sources.

### Abandoned directions

- No `ultramath_abandon` result was observed in any valid primary or shadow transcript through 14:25:09Z. Direction states `succeeded` above are bounded judge outcomes, not general problem closure; claim corrections are not formal abandonment.

### Final unresolved checks

1. No SnakeMath lead mathematical verification, return/admission, journal action, or successful stopping gate was observed; the launch log stops at sequence 4.
2. Judge verdict visibility is incomplete for primary d3/d4 and shadow d1. Submission acknowledgments do not fill that gap.
3. The shadow audit predates all final primary proof/control artifacts; no final-artifact shadow review is observed. The shadow's earlier independent derivation is not independently granted status by this monitor.
4. The exact target quantifier must be reconciled with the candidates' `r` outside `F ∪ {s,u}` scope; below-cubic/pre-saturation claims remain explicitly open in the submitted bounded results.
5. Round-04's unproved framing versus `strict.md` equation (7) remains a source-status reconciliation issue for the lead.
6. The historical roster says primary `RUNNING` despite completed submissions; current-state reconciliation is unresolved in the observed launch records.
7. The monitor did not rerun mathematical controls or judge mathematical acceptance; it checked custody, paths, hashes, chronology, denials, and observed verdict provenance only.
