# Read-only monitor log — Erdős 939 r=4 constructive round 03

Attempt `um-52ae7b77a791f1335ad4dedb1c703758a2325f56ec77d3e943ded1df6886b7d1`.
Monitor `.ultramath/smx9hyqjd/m1`, direction `d1`.  All times UTC.
This is a custody/liveness record, not a mathematical judgment, independence grant,
ingest, admission, release, or lifecycle decision.  The lead retains those roles.

## Evidence-state vocabulary

- **OBSERVED**: bytes, process command lines, tool results, or ordering directly seen by this monitor.
- **MEMBER-REPORTED**: a primary/shadow assertion or proposed interpretation; not endorsed here.
- **LEAD-RECORDED**: a controller/roster/event assertion; not independently inferred by this monitor.
- **INDEPENDENTLY-RECHECKED**: reserved for an identified checker's actual retained recomputation; no such grant is made by this monitor.
- **DENIED**: an explicit refusal.  Service errors and unobserved checks are kept separate.
- **UNOBSERVED / NOT_RUN**: no evidence observed / the monitor did not execute that check.

## Scope and immutable reference inputs

PRIMARY `smx9hxdu7` (m1,m2,m3), SHADOW `smx9hydfx` (m1), controller
`results/erdos939/round-03-new-mechanisms/`.  Requested model for every local lane is
`moonshotai/kimi-k3.1-pro`, 90 minutes and 100 member steps.  Exact target: positive,
distinct, coprime `a,b`, with `a,b,c=a+b` all 4-full.  A candidate record must retain `c=a+b`,
complete factorizations of all three legs, gcd and distinctness, and executable checks; a
scoped negative must give its exact parameter/domain coverage.  Controller brief SHA-256:
`86c96536a15170096bd824a7648a62aa9a61bd0dd6e9e36f2fa09453f9d280d1`.
Frozen statement SHA-256:
`19a42c410447da9642715cb60b9f95330f137d9b3c0c982dd2cf606ddf17a520`.

The frozen brief excludes merely larger repetitions of the stated old searches: direct
`c<=10^20`, ABC catalogue below `10^18`, mixed canonical coefficients `<=100000`, the
stated fourth-power Gaussian specialization, transfer seeds `<=10^16`, and the stated
square-coefficient Jacobian scan.  Those are LEAD-RECORDED frozen inputs; this monitor did
not rerun or validate their mathematics.

## Requested versus actual roster and allocation

LEAD-RECORDED (`launch-requested.json`, `roster-v2.json`, observed 2026-12-04 21:31):
requested local primary 3 + shadow 1 + monitor 1; actual local 3 + 1 + 1, all at the
requested model/90 minutes/100 steps.  Actual roots are exactly
`.ultramath/smx9hxdu7/m{1,2,3}`, `.ultramath/smx9hydfx/m1`, and
`.ultramath/smx9hyqjd/m1`.  Roster start fields decode to primary
2026-12-04T21:28:53.889Z, shadow 21:29:40.032Z, monitor 21:29:57.003Z.
The roster fields `direction: pending-direction` were still present at 21:31 and are not
treated as current registration evidence.

Declared external ACTIVE allocations are R1 primary `smx9ff8n0` one, R1 monitor
`smx9fg29d` one, R2 monitor `smx9gsl8i` one: three external plus five local = eight,
exactly the declared combined cap eight.  OBSERVED `/proc` at 21:33:03 had processes for
all five local members and both external monitors, each command line showing the stated
Kimi model and `--max-steps 100`; no process whose transcript argument named `smx9ff8n0`
was observed.  R1 primary does have six historical transcript files, and m2/m3/m4/m5/m6
end in `submitted:true` tool results (m3 transcript mtime 21:30:00.928639652).  This does
not prove global inactivity; reconciliation of the one declared ACTIVE R1 primary slot is
an outstanding lead/liveness question.

## Lead chronology (LEAD-RECORDED in events.jsonl)

1. sequence 1, 21:28:38.103Z: aggregate LAUNCH, state VERIFIED, source `lead_observed`; event hash `10965339ebd45f6d13fe3c7fde2577722457d28e79e05465d3beb3b8784374bd`.
2. sequence 2, 21:29:15.252Z: primary `smx9hxdu7`, 3/90/100/Kimi; event hash `4b7f2b183920ef3b4fb64ec74f2c84b0c84243e94246fdbd91905c4aeeeb1c65`.
3. sequence 3, 21:29:44.834Z: shadow `smx9hydfx`, 1/90/100/Kimi; event hash `f0e65b26b97eed977d467436fba071bb4a4452a412916fd66c688a001d6b1ba6`.
4. sequence 4, 21:30:01.880Z: monitor `smx9hyqjd`, 1/90/100/Kimi; event hash `19c45dfd1ffbc1387946c382ddf0b92fc304a54a1abc1f8719eb2f2fd2bb3b53`.

At initial capture `head.json` pointed to sequence 4, with log SHA-256
`c47a972114266cb8432658a7bb1f494fe607472f7217f28cd6d2ab48950cb4a3`.
No candidate/return/admission/release event was observed.  Later controller changes require
new snapshots; no lifecycle inference is made from silence.

## Registration chronology and mechanism taxonomy (initial)

OBSERVED through transcript bytes first normalized at 21:33:50 (record numbers refer to
`.ultramath/.../transcripts/*.jsonl`; observation time is not original event time):

- **Primary m2, REGISTERED `d1`** (record 25): mixed-exponent Gaussian/Lucas/cyclotomic
  norm construction, `X^2+Y^2=Z^e`, `e=5,6,7` or prime-power factors; exact valuations
  and transport promised.  This is the declared non-fourth-norm route, not evidence yet
  that a construction or scoped result exists.
- **Primary m3, REGISTERED `d2`** (record 40): non-square coupled Jacobian route, with
  powerful sum/difference as a second exact constraint.  Declared coupled-genus route.
- **Primary m1, P1 ATTEMPTED, NOT REGISTERED in the observed prefix**: Gaussian-power
  Pythagorean construction with exact residual powerful-leg equations.  Three registration
  calls (records 36,38,40) returned duplicate-check `service_error ... Length; nothing was
  registered`; record 46 was DENIED as duplicating m2 `d1` (record 47).  Board outputs at
  records 49 and 51 showed m1 `direction:null`.  Repeated earlier board-name lookups also
  failed.  Do not count P1 as an active registered direction without a later success.
- **Shadow m1, REGISTERED `d1`** (record 39): independently derive/hash the transfer and
  norm controls before primary-artifact inspection, then adversarially audit all routes.

Mechanism labels above are registrations/proposals only.  No merely-larger-old-search run
had been observed in the local primary member roots at 21:33, but no retained derivation
had yet established novelty either.  `genuinely new` remains an evidence question, not a
monitor verdict.

## Derivation-before-computation and artifact timeline

- 21:31–21:33 OBSERVED primary m2 transcript: an algebraic valuation assertion at record 34
  preceded symbolic resultant/factor calculations at record 38 and PARI/GP Thue calls at
  record 40.  No derivation note, source script, or computation log had appeared in m2's
  artifact root by 21:33:16.  MEMBER-REPORTED only; original timestamp available only as
  transcript mtime/order.
- 21:31–21:33 OBSERVED primary m3 transcript: reads of frozen/prior material and symbolic
  experiments (records 43–54) preceded the Jacobian-map prose at record 56; record 58 then
  MEMBER-REPORTED a non-square `A`, square `d=r^2`, coprime 4-full `A,d`, residual
  `m^4 n^6 - A U^4 = d` with `V=m^2 n^3`.  The same record explicitly claims this is a new
  mixed `(4,6,4)` condition; that novelty statement is not independently checked here.
  No retained derivation file or exact candidate log had appeared by 21:33:16.
- SHADOW: registration and frozen-brief reads observed; no saved/hash precheck was observed
  by 21:33:16.  Its transcript prefix inspected here did not show a primary-artifact read.
  Therefore the required precheck-before-primary ordering remains UNOBSERVED, not passed.
- At the initial manifest all four primary/shadow member roots contained zero artifact files.
  Candidate, negative-domain, near-miss, adverse-control, exact-factorization, Lean, and
  independently-recomputed checks were all **NOT_RUN by this monitor** and no complete
  candidate/scoped negative was **OBSERVED**.

## Failures, denials, and custody limitations through initial snapshot

- Primary m1 registration service failures and the explicit duplicate DENIAL are listed above;
  they are not mathematical results.
- Multiple agents initially used nonexistent board selectors.  Successful registrations are
  distinguished from these errors by their returned direction IDs.
- Monitor `fs_create` using a session-relative filename returned `permission_denied` before
  any file was created.  The monitor then used its shell to write strictly inside its assigned
  root.  This was a monitor tooling DENIAL, not an authorization to touch any other root.
- Source files are actively appended and multi-file reads are non-transactional.  Manifest
  stability only covers each file across its own read.  Transcript observation times are
  later bounds, not exact original event timestamps.
- Full source bytes (including reasoning fields) remain in timestamped snapshot copies;
  `transcript-events.jsonl` intentionally omits initial prompts and reasoning fields.

## Initial custody snapshot

`snapshots/20261204T213303.432704Z_initial/manifest.json`, SHA-256
`3320b58d41a5ee249e78d72c5f8afaede3d19dfe9ecd756238f71a4d35e255ed`;
16 files (12 controller + four watched transcripts), no unstable/partial JSONL detected,
no primary/shadow artifacts.  The manifest preserves per-file bytes, mtime, SHA-256,
parse/stability status, and snapshot-copy path.  `observations.jsonl` indexes later snapshots.

## Update at 2026-12-04 21:37:52 — first retained artifacts

Custody snapshot `snapshots/20261204T213725.758205Z_poll_02/manifest.json`,
SHA-256 `e91d173b42f40755fcc08d8766d5b26c1fb759717e6f26874366afe65de6e0cd`,
captured 27 files and no unstable/partial JSONL.  All five local processes and both
external-monitor processes were still visible; no R1-primary process was visible.
Controller `events.jsonl`, `head.json`, and `roster-v2.json` hashes remained respectively
`c47a972114266cb8432658a7bb1f494fe607472f7217f28cd6d2ab48950cb4a3`,
`b21205fd3474dbbe6be14c4867faf0079decdf3bb8c80234652828a371971c35`, and
`19186fef12467c1655507506e6e1a88c7acab2f5e34bbfb5e1582c8e2f6390f0`.

### Registration and genuinely-new versus old-work evidence

- Primary m1 is now OBSERVED REGISTERED `d3` (transcript result at record 53), using the
  cube/Pell transfer family `R=(n^3+m^3)/2`, `S=(n^3-m^3)/2`, coprime odd `m<n`.
  This supersedes the initial unregistered status, without erasing the earlier failures.
- Primary m1 MEMBER-REPORTED exact residuals `D=(mn)^3 A`,
  `A=(m^6+n^6)/2`, `8C=m^12+6m^6n^6+n^12`, with `D` powerful iff `A` is powerful and
  `C` still required powerful.  This is a named algebraic reparametrization, not an
  observed larger old-search rerun.  Exact proof/completeness/novelty judgment: NOT_RUN here.
- Primary m2 posted board finding `f1`: sixth-Gaussian/Pell bridge
  `X+iY=(u+iv)^6`, `K=u^2-4uv+v^2=1`, Pell `r^2-3v^2=1`, with
  `X=A L`, `Y=2uvRS`, `L=2Z-1`, and odd-prime residual valuations on `AL` and `uvRS`.
  It reports `(r,v,u)=(2,1,4)`, `X=495=3^2*5*11`, `Y=4888=2^3*13*47`, `Z=17`
  as a non-witness.  No m2 derivation/source/log artifact was present at this poll;
  this exact near miss is MEMBER-REPORTED (board), not an OBSERVED executed artifact.
- Primary m3 OBSERVED itself rejecting novelty for a bare non-square coefficient change:
  its small symbolic/point experiment found `(A,d,U,V)=(128,2401,3,113)` already in a
  retained old reject log.  It narrowed the proposed deliverable to the coupled mixed
  `(4,6,4)` condition.  The small experiment is not logged here as a scoped negative:
  no complete retained domain result was asserted or evidenced.

### Primary m1 executed controls and near miss

Artifacts `.ultramath/smx9hxdu7/m1/check.py` (7136 bytes, SHA-256
`3ddbfa1ea3c9d1c2380b064a0a8ec991c017655acea2b85e2b09f772e707ae9c`) and
`controls.log` (1368 bytes, SHA-256
`0c68ea184e79ad444b93cece54e473ca3fd8c7818acfb2d15261fceee434a847`).
The source mtime is 21:37:20.190899809, log mtime 21:37:23.115961473.  The observed
registration and algebraic prose precede these artifacts; an inline exploratory bounded
loop also appears in the transcript before the saved checker and is not promoted to a
scoped negative.  The retained tool result for `python3 check.py 2>&1 | tee controls.log`
had exit code 0.  Monitor replay: NOT_RUN.

The log retains `16+81=97` with `16=2^4`, `81=3^4`, `97=97^1`; the coprime defect
`1296+2592=3888`, gcd 1296; parity rejection `(m,n)=(1,2)`; and noncoprime rejection
`(3,9)`.  Exact default near-miss identity:

`4388797504 + 97121025 = 4485918529`, gcd 1 and distinct true, but
`a=4388797504=2^6*7^4*13^4`, `D=9855=3^3*5*73`, `b=D^2`,
`C=66977` prime-factor exponent 1 as logged, and `c=C^2`; hence the log explicitly says
`FULL VALID WITNESS: False`.  `rad/quality branch: NOT_RUN (no valid candidate)` is
preserved.  This is a near miss, not a candidate satisfying the target.

### Shadow precheck-before-primary chronology and controls

OBSERVED ordering in shadow transcript: notes create/edit, control-script creation,
execution/hash command at records 52–55, and board post `f1` at records 56–57 all precede
its first primary locating/hash/read commands at records 58–75.  Artifact mtimes:
`independent-controls.md` 21:35:04.201032979, control log/hash about 21:35:33,
`primary-sources.sha256` 21:36:01.313236980, primary excerpts about 21:36:32.
This supports only the observed save/hash-before-read chronology; independence is not
granted by this monitor.  A first shadow notes-write attempt was DENIED
`permission_denied` (record 47); a subsequent scoped create succeeded, then a correction
changed the stated same-parity `B` factorization before execution.

Retained shadow files and initial SHA-256 values:

- `independent-controls.md`, 7045 bytes, `a5051308ae46a514587dd1570fb2bcc93d7bce4d041633e7779bfb420c028a67`;
- `independent_controls.py`, 5192 bytes, `812810c7275d2a7b960f7e028f8ae0b81add7084cb5e4792d7784635a2c35050`;
- `independent_controls.log`, 1313 bytes, `4585730344e582797c1e6ef4ee2a03c537da01229ba3cae4b0f3fbad3a722838`;
- `independent-controls.sha256`, 271 bytes, `ba86da212384e164678857956044142ae8b1e3a511f71f55037ca24c2a84896f`.

The actual log exits through the tool wrapper with code 0 and retains exact quartic expansion,
`1<=Y<X<=60` equivalence tests, transfer inverse `(65,72,97)`, the original-target near
miss `(16,81,97)`, fourth-norm near miss
`(A,B,C)=(83521,840000,923521)=(17^4,2^6*3*5^4*7,31^4)` and same-parity defect
`(A,B,C)=(16,240,256)`, gcd(A,B)=16.  These are shadow executed controls, not a checked
primary candidate and not an independently rechecked primary result.  Monitor replay:
NOT_RUN; mathematical judgment: NOT_RUN.

### Current unresolved observations

No complete candidate or scoped negative observed.  Primary m2/m3 saved derivation/check
artifacts: UNOBSERVED at this poll.  Shadow recomputation of primary maps:
not yet retained/observed.  Lead events after sequence 4: UNOBSERVED.  Final roster status,
R1-primary ACTIVE-slot reconciliation, and exact original times for transcript events remain
open questions.

## Update at 2026-12-04 21:42:02 — m1 submission, m2 evidence, shadow audit

Snapshot `snapshots/20261204T214140.667346Z_poll_03/manifest.json`, SHA-256
`b7176047a74e0c811791c62e02dc26cdea31b14f1227019975789b65779c197e`, captured 53
files, no unstable/partial JSONL.  Primary m1's process was no longer observed; m2, m3,
shadow, this monitor, and both external monitors remained visible.  This is process
observation, not a lead roster/lifecycle update.

### Primary m1 retained bridge and submission

OBSERVED `ultramath_submit` for m1 direction `d3` returned `submitted:true` at transcript
record 102.  The transcript mtime was 2026-12-04T21:39:57.857Z (nanoseconds retained in
source stat/snapshot).  Submission is not lead acceptance.  The returned report says no
witness, gives the two residual cube-square equations, and marks rad/quality NOT_RUN.

Key retained initial files:

- `derivation.md`, 6876 bytes, SHA-256 `6eb01f164263f50865f71daf3452e946f73331bd215cda6aa5b3b0bd8f79855e`;
- `bridge.lean`, 2496 bytes, `da118f5bc34b64a3a59fb4fb945fbd14e72896c4631ccba746771a9b86769e03`;
- `lean.log`, 259 bytes, `cbbeb36ca7622469aaab1d6ee39e7b7f9a08083d91d54d735959afe81bd25c5d`;
- `evidence.log`, 2873 bytes, `e2bd07a197f24893031af0468be4a1c4ada2df73c52f2ec5ca384c814880c09b`;
- source snapshots of the brief and canonical 939 file, hashes respectively
  `86c96536a15170096bd824a7648a62aa9a61bd0dd6e9e36f2fa09453f9d280d1` and
  `d0be86b6940893ffd1a73a25597187ab3625578889ceeddeb3348eba14a7a180`.

OBSERVED compiler tool result for `lean bridge.lean` was exit 0; the log lists only
`propext`, `Classical.choice`, and/or `Quot.sound` for the printed declarations, and the
member's evidence log contains a no-sorry/admit token scan.  Monitor Lean replay and
mathematical assessment are NOT_RUN.  The derivation's stated original map is
`(E^2,D^2,C^2)` and its stated criterion is both `A` and `C` powerful.  A later shadow
challenge to that wording is preserved separately below, not silently resolved here.

### Primary m2 retained sixth-power/Pell near miss and checks

Initial key artifacts and SHA-256:

- `derivation.md` 9164 bytes, `181e142e5d6ee12270fde19adc8d8dd01c81c559dd8e3c53d51bf69d022e2404`;
- `check_bridge.py` 6893 bytes, `5817b89400f6fff90ae89e1ebefd16253f671cc5e7ed7c2ab4ccb8884ea90286`;
- `check_bridge.stdout.txt` 2418 bytes, `75f8f3d6b41d038c06b2cdf4bee45120acf2b303dd36dcf0fe4e8d53c02b7927`;
- `factor_checks.gp` 1033 bytes, `df593ebdb2772deb34d250778e10a094e7e6ec3e11c7bcaa88f08822abe23aa0`;
- `factor_checks.stdout.txt` 293 bytes, `1d5b75b2b2544d8bd7ee98c8482b1bb1fa3335737a014ed6aaa7bbfa00882e34`;
- `PellNormBridge.lean` 3088 bytes, `ba6eceae589648918bc212e985fef6287f71da0d068c61c7760000e84d6e38b2`;
- `PellNormBridge.stdout.txt` 841 bytes, `cc8bd14e22ce41345a9f639a91629f139c4725b980bfc818d7b0c8e0c90fc923`.
  All three corresponding final stderr files were empty, SHA-256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.

OBSERVED final Python/GP/Lean tool results exited 0.  Python prints `ALL_ASSERTIONS_PASSED`;
corrected GP prints `PARI_INDEPENDENT_FACTOR_CHECKS_PASSED`; Lean prints axioms for its
algebra declarations.  Member-reported Lean/no-sorry conclusion is not monitor-certified.
The exact original-identity near miss retained in both derivation and logs is

`372430133805601 + 467218371597120 = 839648505402721`, gcd=1, distinct=true, with
`a=23^4*191^4`, `b=2^6*3^2*5*11*13*17^6*47`, `c=7^4*769^4`.
The outer legs are 4-full and `b` has defects at 3 (exponent 2), 5, 11, 13, and 47
(exponent 1).  `rad(abc)=81056837351490`, `rad^4<=abc` false, `4abc<c^3` true,
quality printout `1.072997571313` (display-only in member source).  It is not a witness.
The dropped-`Z^6` middle is `19356480`, with residual `c-a-b_dropped=467218352240640`;
common-scaling adverse triple `10000+800000=810000` has all legs 4-full but gcd=10000;
`16+81=97` remains the two-leg near miss.  GP independently (in m2's wording) recomputed
these factorizations; this is MEMBER-REPORTED internal cross-checking, not shadow/lead
independence.

Failure custody: the first GP source used unsupported `assert()` and could return status 0
with diagnostics.  The member explicitly declined to count it, replaced guards with
`error()` via `require`, reran with empty-stderr and success-marker checks, and retained the
failure in transcript records 63–69.  The final empty GP stderr and marker are the observed
success evidence.  An initial checker-factorization assertion edit is also retained at
records 55–61.  No failed check is silently counted as passed.

### Shadow route audit, including unresolved contradiction and old-scope match

Shadow source `route_audit.py` and executed logs are present; snapshot initial source hash
`469c31a56f6eec4bf81508912351571df406096a6201cdbddab9b79956054fd9` and then-current
log hash `ba6398bc6f6df8ea554f1c24a6ab90124c1d59a5ddf3dde3a0988d090afb1dec` were only
intermediate (the audit was still being repaired).  Final hashes must come from a later
snapshot.  Three failures are thus far retained in transcript/current files:

1. `route_audit.failed-01.log`: symbolic `m,n` passed to integer gcd, TypeError;
2. `route_audit.failed-02.log`: nonexistent `sympy.isqrt`, AttributeError;
3. `route_audit.failed-03.log`: expected `gcd(U,d)==gcd(a,b)==729`, but actual
   `gcd(U,d)=9`, `gcd(a,b)=729`, AssertionError.

After targeted edits, final observed tool result at shadow transcript record 99 exited 0.
OBSERVED shadow-executed log evidence, with correctness still MEMBER-REPORTED and no
independence grant from this monitor:

- P1 controls `(m,n)=(1,3),(1,7)` recompute factorizations and symbolic identities.
  Shadow text asserts the needed residual is `A` powerful **and `C` 4-full**, and calls the
  primary's `C` merely powerful wording one grade too weak.  This directly conflicts with
  m1's retained map/criterion.  Monitor adjudication: NOT_RUN; status is a reported review
  discrepancy for the lead, not an accepted correction.
- P2 recomputes sixth-power identities and residual criteria for Pell indices 1,2,3,4,
  including stated exceptional 3-adic split weights, and reproduces the fully factored
  original near miss above.  It notes norm `17^6` is not an integer fourth power.  This is
  the observed non-fourth-Pell evidence; no global or exhaustive negative is reported.
- P3 checks forward/inverse maps and exact doubling for `(128,2401,3,113)` and the adverse
  `(32,729,9,459)` case.  Factorizations include `10368=2^7*3^4`, `2401=7^4`,
  `12769=113^2`; and `209952=2^5*3^8`, `729=3^6`, `210681=3^6*17^2`.
  It reports `gcd(U,d)=1,gcd(a,b)=1` in the first and `9,729` in the second.  It also
  reports `V=m^2n^3` is only the general representation of powerful `V`, and matches the
  first seed to old m6 `REJECT_TWO_LEG 128 2401 ... ('k',2) ... obstruction (113,1)`.
  Shadow therefore MEMBER-REPORTS that the proposed P3 family/novelty claim is already in
  old scope.  This is not a lead verdict.

The observed mathematical novelty picture is therefore mixed and attributed: P2 has a
non-fourth Pell construction with retained controls; P1 has a cube/Pell bridge plus an
unresolved shadow wording challenge; P3's bare non-square/Jacobian substitution has both
self-acknowledged and shadow-reported old-scope overlap.  None is a complete witness or a
scoped negative with full domain coverage.  Lead adjudication and any judge rejection/
restart remain UNOBSERVED.

## Update at 2026-12-04 21:48:07 — all primary submissions; review corrections in flight

Snapshot `snapshots/20261204T214806.963127Z_poll_05/manifest.json`, SHA-256
`3e9dfaa68e28ece3e464305902bed287fcdb1ee955b72d0c5125afec61325422`, captured 111
files with no unstable/partial JSONL.  No primary process was visible.  Shadow, this
monitor, and both external-monitor processes remained visible; no R1-primary process was
visible.  This is not a lead roster change.

### Final primary submission chronology observed so far

- m1/d3 `submitted:true`: first observed at poll_03; transcript mtime 21:39:57.857223605.
- m2/d1 `submitted:true`: transcript result record 88; transcript mtime
  21:42:39.365628373.  Final wrapper `run_checks.stdout.txt` prints PASS for Python,
  corrected PARI factors/gcds, and Lean; wrapper stderr is empty.  `SHA256SUMS` hash is
  `81f4bd95f371a181755c10a323feeef844e0bfbe3198fbd74563041e113ede57`, and it indexes
  the derivation/source/logs whose key hashes are recorded above.
- m3/d2 `submitted:true`: transcript result record 116, observed by poll_05.  Exact
  submission time within the transcript is UNOBSERVED; file mtimes/custody snapshots give
  ordering.  Submission remains distinct from lead acceptance for all three.

### m3 final mechanism, exact near miss, and corrected Lean chronology

The final m3 artifact is not merely the earlier bare non-square mixed equation.  It gives:

`16fgS^4+(g-f)^4=H^2`, `H=f^2+6fg+g^2`, for coprime opposite-parity
`0<f<g`, `f+g=S^2`.  MEMBER-REPORTED remaining conditions are odd-prime exponents in
`fg` at least 4 and `H` powerful.  Its stronger square-cover branch imposes `H=F^2`, hence
`F^2+T^2=2S^4`, and reports Pythagorean descent to coprime opposite-parity `m,n` with
`m^2+n^2=S^2`, `T=m^2-2mn-n^2>0`, `F=m^2+2mn-n^2`, and
`16mn(m^2-n^2)S^4+T^4=F^4`.  The stated exact residual is this square-sum system,
`T>0`, and every odd prime in `mn(m^2-n^2)` having exponent at least 4.
Whether this clears novelty/correctness review is not judged by the monitor.

Final m3 key artifact hashes:

- `DERIVATION.md` 6175 bytes, `976df5031d5b90483858e8de802360baebbca3873d0caea802908551e8d43da3`;
- `RESULT.md` 3194 bytes, `198337d01418e9b13e136552ef37ecc7342a6a276c525aad85b75aa3f3339dd4`;
- `Bridge.lean` 2776 bytes, `af351abf1795c158c40ab740f886075c400a7734440105b019466c7985c0f452`;
- `src/check_bridge.py` 6314 bytes, `f5e3c608ef2dcd49d5ac36539ca9bc62f72866abeae02edc13281c385ecfeb6f`;
- `src/independent_factor_check.py` 998 bytes, `3d19743d34e8b1d791b9843d16bbadacc0c14b3212bab99322cdf781cb127787`;
- final `artifacts.sha256` 2143 bytes, `4069ccc8d29aa1a69663be41ecfc284af33ee8cd105a83ed94aee819cdc1ddc0`;
- final `logs/manifest-check.txt` 717 bytes, `721e8b2f169896755a4ccc54921a7550cb6677f1adfc99fd98ad2ab66d759e7d`.

OBSERVED final Python status 0, independent-factor status 0, Lean status 0, all final
stderr empty, and manifest-check output retained.  Monitor reruns: NOT_RUN.

Failure custody is explicit.  Initial `Bridge.lean` SHA-256
`0e827527335cf4eaec05a4c079ab5beb564d80d0f2cc16217024cfd012e5d140` had Lean status 1
and a ring failure; its output named `sorryAx` in the failed `jacobian_descent` declaration.
The initial log remains as `logs/lean.initial.stdout.txt`, hash
`bd005a8129b7d76900084764d076d2b17eafa2430a26edb3f438ec8404d12702`, with status file `1`.
Changing `linear_combination S^2*h` to `-S^2*h` produced final source/status 0; final
`logs/lean.stdout.txt` hash is `b1048d841b170ecb3fb9bbe154c4a09c4b054c3f08ad7d06e347ce50e2ef0d97`,
with standard propext/choice/Quot.sound dependencies and no sorryAx printed.  Only the
corrected run is recorded as the member's final compile.

The exact near miss is `10368+2401=12769`, with
`10368=2^7*3^4`, `2401=7^4`, `12769=113^2`; gcd 1 and distinct, but sum fails at
valuation 2.  Dropping 16 yields `648+2401=3049 !=12769`.  Adverse parity/coprime control
`768+16=784` has gcd 16.  Square-cover transport control `(m,n,S)=(35,12,37)` has
`T=241,F=1921`, `c=13617878638081=17^4*113^4`, but first-leg odd valuations fail,
including `(3,1)`.  Logged `RAD_QUALITY NOT_RUN` and `TARGET_LEAN_NONEMPTY NOT_RUN` are
preserved; `witness_count=0` is only this checker's control output, not a scoped negative.

### Shadow self-correction and P1 retraction

At shadow transcript records 102–123 it MEMBER-REPORTED a substantive correction to its
own precheck: `32=2^5` is 4-full but nonsquare, so the integer primitive-Pythagorean
transfer needs `ab` square in addition to 4-full `4ab`.  Exact adverse control:
`a=32,b=81`, `4ab=10368=2^7*3^4` 4-full nonsquare, `d=49=7^2`, and
`49^2+4ab=113^2`, but no integer even leg `E` exists; `c=113` separately fails the
powerful guard.  The member explicitly limits this example to refuting `4-full=>square`,
not claiming a complete corrected-seed counterexample.  Specialized P1/P2 maps are said
to be unaffected because their products are square.  This is shadow-reported, not a
monitor-issued mathematical correction to the frozen brief.

Pre-correction notes/script/log/hash are preserved with suffix `pre-square-correction`;
their original hashes remain those logged at poll_02.  Corrected control log SHA-256 is
`a33e83fc3cb9a46e840d39c241aec72fb3a46244858a2f7f2fafdd54e9823b28` and bytes 1624.
Notes/script continued to receive small scope edits through poll_05, so final hashes must
be taken after shadow submission.

Most importantly for chronology, shadow transcript record 148 explicitly retracts its
previous P1 criticism after reading the appended m1 submission: it states that the final
map is `(E^2,D^2,C^2)`, not seed `(S^4,R^4,C)`, and that powerful `A,C` are indeed the
exact residual.  The earlier claim that `C` must itself be 4-full is therefore a retained
superseded shadow assertion, **not an unresolved monitor discrepancy**.  Shadow says it
will correct its route-audit prose and executable checks; those corrections were still in
flight at poll_05.  Lead adjudication: UNOBSERVED.

### Mechanism/novelty status at this snapshot

P1 cube/Pell bridge and P2 sixth-power/Pell bridge retain exact residual conditions and
controls, not scoped negative searches.  P3's earlier bare Jacobian/mixed-representation
proposal was reported old-scope, but its final square-cover descent adds a new algebraic
second condition and requires separate shadow review.  Applying the earlier P3 old-scope
statement to this later final bridge would be chronologically wrong.  No valid witness or
scoped negative has arrived.  Shadow final review of the final m1/m2/m3 artifacts and any
judge restarts or lead events after sequence 4 remain UNOBSERVED.

## Update at 2026-12-04 21:56:18 — shadow final artifacts, replay termination, hash probes

Snapshots:

- `snapshots/20261204T215100.181917Z_poll_06/manifest.json`, SHA-256
  `2d364e31f55a63be733bc53b591a5e3ccac6ecea70ed006e4638d65d82b9148a` (126 files);
- `snapshots/20261204T215306.897910Z_poll_07/manifest.json`, SHA-256
  `68e6cf9cf2f5724d7789db608d1d4fbbf3ac264cd70dd743690852aca00c3976` (128 files);
- `snapshots/20261204T215453.732713Z_poll_08/manifest.json`, SHA-256
  `1ec625091adab35fe4b1e6f0cb1bf5afed0c4da16e689f13e1daea03eceae8e0` (160 files).

No unstable/partial JSONL was reported.  Liveness progression: R1-monitor process was
absent by poll_06, R2-monitor absent by poll_07, and at poll_08 only this monitor process
remained among all watched swarms.  Primary and shadow processes were absent.  The lead
roster nevertheless remained the initial RUNNING/pending-direction document and continued
to declare all three external slots ACTIVE.  It is a launch-time record, not current
observed liveness.  No controller event after sequence 4 was present at 21:55:27.

### Shadow final review artifacts (not submitted)

Shadow's final revised route text/source/log were present before its process disappeared:

- `route-audit.md`, 11655 bytes at poll_07, SHA-256
  `2a7a28c7e7e63a4ca34a0fc121a299153f8cd3829b3635e8e59162c748ebf264`;
- `route_audit.py`, 12913 bytes, SHA-256
  `93620006630fd7907106816def35a9db549c4c8713d2822dc7cf79afca34aa45`;
- `route_audit.log`, 4776 bytes, SHA-256
  `57375905001943a1062177d53d5804f3f07b84f074c1b09261e11668e20d35d5`;
- `review-corrections.diff`, 1589 bytes, SHA-256
  `e487dd5733340edf9cbeabc4b7f87c766b811e9168164b9050cb3d8a7193e3c3`;
- `independent-controls.md`, 9205 bytes at poll_06, SHA-256
  `f901558a9a58ab3a8c8a3e538beb2e601d93ce9c573ec26839ff9bf00a44fec0`;
- `independent_controls.py`, 6421 bytes, SHA-256
  `41a6b5c44b747c934b88c87d00d7bb6ac37190222d0d1801ec4ef82b7012cc00`.

Pre-final-tail files are retained separately.  The final route log tool result at shadow
record 196 exited 0.  It reports the corrected squared P1 output, exact P2 product-level
conditions and shared-3 controls, and final P3 square-cover identities.  It explicitly
says the earlier P3 rejection applied only to the abandoned draft.  These are observed
shadow-executed logs and MEMBER-REPORTED independent verdicts; no lead acceptance or
monitor independence grant is attached.

Additional exact retained controls: Pell 3-adic tuples at indices 1,4,13,26,27, including
index 13 where `v3(A)=3,v3(L)=1`, so only the product reaches exponent 4, and index 26
where `v3(u)=3,v3(S)=1`; these are valuation controls, not a scope negative.  Final P3
square-cover output is `a=13614505235520=2^6*3*5*7*23*37^4*47`,
`b=3373402561=241^4`, `c=13617878638081=17^4*113^4`; the latter two legs pass but
`Odd4(A)` fails.  Shadow dropped its own stronger per-factor shortcut after noting
`gcd(A,L)=3` at `(u,v)=(4,1)`.

### Shadow replay exit and missing final submission

The shadow transcript contains exactly 100 assistant records (plus 103 tool responses and
one initial user record), matching the declared 100-step cap numerically.  Its process was
absent by poll_08.  No `ultramath_submit` tool call or `submitted:true` result exists in
that shadow transcript.  The runtime supplied no explicit exit reason; “step-cap stop” is
therefore a consistent interpretation, not an OBSERVED cause.

Last command (record 203, result 204) replayed copied primary files under shadow's own
`primary-replay/` directory and returned exit 1 after `m1 replay: PASS` and
`m2 replay: PASS`.  For m3, the replay generated Python, independent-factor, and Lean
outputs with empty stderr and hashes byte-identical to the primary final logs.  No m3 PASS
marker was printed, and `primary-final-after.log` was not created because the shell chain
stopped.  The retained wrapper used unanchored `! rg -q '\bsorry\b|\badmit\b'
Bridge.lean`; a read-only source scan shows matches in comments at lines 7 and 74 (“no
`sorry`, `admit`” and “No occurrence of sorry/admit”).  The monitor therefore preserves:
computational output files present and matching, wrapper overall failed, exact after-hash
step not run by shadow, and no final report submission.  It does not silently relabel the
whole replay as passed or failed mathematics.

At 21:56:18 this monitor ran only **hash-custody** rechecks, logged in
`custody-checks.log` (SHA-256
`78fe7d7745891ad5b4895d835034c60a7e679b5ab16335277f61a1ddf97418e3`):

- all eight primary source hashes named by shadow's `primary-final-before.sha256` match
  current primary bytes;
- all 15 entries in primary m2 `SHA256SUMS` and all 23 entries in primary m3
  `artifacts.sha256` match current bytes;
- shadow `recheck-logs.sha256` matches its two retained recheck logs.

This is INDEPENDENTLY-RECHECKED **hash custody by this monitor only**, not independent
mathematical verification, replay, or an independence grant.  Monitor Python/GP/Lean
replays remain NOT_RUN.

### Historical shadow manifests versus later edits

The same custody log explicitly probes old manifests against current bytes:

- `independent-controls.sha256`: current notes and script FAILED to match its historical
  hashes; current control log and all pre-square-correction files match;
- `route-audit.sha256`: current final `route-audit.md`, `route_audit.py`,
  `route_audit.log`, and `review-corrections.diff` FAILED to match its historical hashes;
  all three failed-run logs and frozen excerpt/hash-list files match.

These mismatches are explained chronologically by retained later edits (manifest mtimes
precede final files).  They do not erase the older versions, which are preserved in
`pre-square-correction` and `pre-final-tail` artifacts and in monitor snapshots.  They do
mean the old manifests must not be presented as final hash coverage.  The shadow reached
its step cap before creating a replacement final manifest/report, if that was intended.

### Outstanding state at 21:56

All three primary submissions exist; no shadow submission exists.  Lead-recorded judging,
returns, roster reconciliation, and events after LAUNCH sequence 4 are UNOBSERVED.
There is no complete valid candidate and no scoped negative.  Candidate rad/quality and
`(Erdos939Sums 4).Nonempty` branches remain member-marked NOT_RUN.  Whether a judge will
restart any primary, whether the shadow can resume to submit its retained final review,
and whether the lead will reconcile current process/roster states are open liveness
questions.  Monitor work does not answer them by inference.

## Final observation at 2026-12-04 21:57:55

Final custody manifest
`snapshots/20261204T215754.996647Z_final/manifest.json`, SHA-256
`1a136104fb85b764b8673c1d41df08f0c010cc3d2313ab04cff5f29acc290dbf`.
It covers the same 160 source files as poll_08 with no unstable or partial JSONL and only
this monitor process visible.  Transcript terminal offsets were unchanged from poll_08:
primary m1 line 102 / 311152 bytes, m2 line 88 / 418190 bytes, m3 line 116 / 505635 bytes;
shadow m1 line 204 / 933167 bytes.  Final controller hashes remained roster
`19186fef12467c1655507506e6e1a88c7acab2f5e34bbfb5e1582c8e2f6390f0`, events
`c47a972114266cb8432658a7bb1f494fe607472f7217f28cd6d2ab48950cb4a3`, head
`b21205fd3474dbbe6be14c4867faf0079decdf3bb8c80234652828a371971c35`, sequence 4.

The complete current source inventory with hashes is `source-final-inventory.tsv`; all
snapshot summaries are indexed in `snapshot-index.tsv` and `observations.jsonl`.
`final-report.md` is the concise closing summary.  No source root, controller, canonical,
campaign, or journal file was edited by this monitor, and no swarm or campaign was started.

Semantic verification of lead VERIFIED labels/event-chain signatures: NOT_RUN.  Mathematical
review, candidate validation, domain-completeness proofs, and Python/GP/Lean replay by this
monitor: NOT_RUN.  Hash-custody checks actually run are only those in `custody-checks.log`
plus the final snapshot hashes.  Monitoring ends with the outstanding lead/shadow/liveness
questions listed above and in `final-report.md`; silence is not a lifecycle decision.
