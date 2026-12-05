# Read-only monitor log — Erdős #939, r=4, attempt um-7c636977da02d5d3cfa55254496d6e67c9371fea29e198ab2a751e36bf74ceb7

Monitor: `smx9fg29d/m1`; direction `d1` (read-only monitor). Controller root: `results/erdos939/round-01-abc-identities/`. Primary root: `.ultramath/smx9ff8n0/`; shadow root: `.ultramath/smx9ffsk9/`.

This log records evidence custody only. It does **not** judge or proclaim a solution, confer independence, ingest/admit/release a result, or make any lifecycle decision. Board posts, transcript assertions, and lead states are untrusted until separately labelled. No mathematical witness replay is performed by this monitor. Fresh hashing and small manifest checks below are byte-custody controls, not mathematical shadow verification.

## Evidence labels

* **OBSERVED**: bytes, tool results, metadata, or processes directly inspected by this monitor.
* **MEMBER-REPORTED**: an assertion in a member transcript, artifact, or board post; not promoted merely because it was observed as text.
* **LEAD-RECORDED**: a controller event or roster field, including a controller string `state: VERIFIED`; this is not a monitor verification verdict.
* **INDEPENDENTLY-RECHECKED**: an exact small byte/hash control recomputed by this monitor from current bytes.
* **DENIED**: a returned refusal/error; no successful execution is inferred.
* **NOT_RUN / UNOBSERVED**: no supporting execution was observed; these are not failures of the underlying mathematics.

## Requested versus returned roster and limits

OBSERVED in frozen `launch-requested.json`, `launch-request.json`, and `roster-v2.json`, with no requested/returned mismatch:

| Role | Swarm | Members requested/returned | Steps requested/returned | Minutes requested/returned | Model requested/returned | Returned artifact roots |
|---|---|---:|---:|---:|---|---|
| primary | `smx9ff8n0` | 6 / 6 | 100 / 100 | 90 / 90 | `moonshotai/kimi-k3.1-pro` / same | `.ultramath/smx9ff8n0/m1` through `m6` |
| shadow | `smx9ffsk9` | 1 / 1 | 100 / 100 | 90 / 90 | same / same | `.ultramath/smx9ffsk9/m1` |
| monitor | `smx9fg29d` | 1 / 1 | 100 / 100 | 90 / 90 | same / same | `.ultramath/smx9fg29d/m1` |

Roster statuses were `RUNNING` and directions `pending-direction`; these roster fields are LEAD-RECORDED launch-time data, not live direction/liveness updates. OBSERVED `/proc/*/cmdline` at about 20:21–20:22 UTC contained the six primary agents, the shadow agent, and this monitor with `--model moonshotai/kimi-k3.1-pro` and `--max-steps 100`. Their process model-deadline argument was 1800000 ms; this is not itself evidence of the 5400-second swarm cap being enforced.

LEAD-RECORDED launch chronology (`at_ms` converted exactly to UTC):

| UTC | Controller event / roster time |
|---|---|
| 2026-12-04T20:18:22.101Z | event 1, initial `LAUNCH` |
| 2026-12-04T20:18:48.111Z | primary roster `started_at_ms` |
| 2026-12-04T20:18:53.843Z | event 2, primary `LAUNCH`, six members |
| 2026-12-04T20:19:13.931Z | shadow roster `started_at_ms` |
| 2026-12-04T20:19:17.596Z | event 3, shadow `LAUNCH`, one member |
| 2026-12-04T20:19:26.500Z | monitor roster `started_at_ms` |
| 2026-12-04T20:19:29.919Z | event 4, monitor `LAUNCH`, one member |

At the initial checkpoint, controller `head.json` named sequence 4 and event hash `dc477cb39ae22e732b5af8172e89557edba0ec015afbba31a35547a020efa066`. Events 1–4 were all `LAUNCH`; no candidate, return, review, admission, release, or other lead gate event was present. Their `VERIFIED` strings are LEAD-RECORDED. Gate event-hash chaining/serialization was **NOT_RUN** by this monitor.

## Registered directions (early chronology)

Registration results below were OBSERVED in the primary/shadow transcript tool calls/results. Transcript lines have no individual wall-clock timestamps, so line order is exact but times are bounded by file mtimes/snapshots rather than invented per-line times.

Primary successful registrations by that checkpoint:

* `m1`, `d1`:Route A, below-10^18 ABC catalogue acquisition/streaming and exact 4-full generator/membership screening.
* `m3`, `d2`: Route C, direct structured/meet-in-the-middle exact 4-full sum/difference search.
* `m5`, `d3`: Route E, documented ABC transfer/Pell/elliptic valuation-lifting transformations.
* `m6`, `d4`: weighted diagonal quartics, algebraic-number-theoretic/descent route (after an initial generic F proposal was refused as duplicate of `d2`).

At the same early checkpoint `m2` and `m4` had **no observed successful registration**:

* `m2`: broad Route B refused as duplicate of `d1`; three subsequent algebraic-D attempts returned `service_error` because the duplicate check did not finish (`Length`), explicitly saying nothing was registered. A later registration call was still pending at that byte snapshot.
* `m4`: initial D refused as duplicate of `d2`; three narrowed attempts returned the same `service_error`; a later symbolic proposal was refused as duplicate of `d3`.

Shadow `m1` successfully registered `d1`: independent Phase 1 exact oracle/reference precheck, hash/freeze, then Phase 2 replay. The direction text alone is not evidence that those steps occurred; chronology is addressed separately below.

## Source hashes and lead-log controls

INDEPENDENTLY-RECHECKED raw SHA-256 values at approximately 2026-12-04T20:23Z:

| Current controller bytes | SHA-256 | Reference comparison |
|---|---|---|
| `brief.md` | `a38286d7305a5fe0f3c9ac3467a15242e70bc97d8599e47d4b5fb6b01a471840` | matches event-1 `brief_sha256` |
| `launch-request.json` | `971b4953d905d069f2bf5906d8c6bee24c4c3ed49784e0db90d1e8358e51eb75` | matches event-1 `request_sha256` |
| `launch-requested.json` | `d20b1078222a2ced121fee761d574e863ae8ffad0b3b4c2ce1475f7986cfd475` | raw value recorded; no claimed match assumed |
| `roster-v2.json` | `27616de042e98521a635a0eb727aaf0fb54b565d52fd4a98844caa5f61f5c965` | live roster may later change |
| `schedule-v1.json` | `35e9bc96235932cf261fa79b190e201830ccc7ece191f3abec92435e8f34bfd0` | matches roster and event-1 schedule/context hash |
| `plan.json` | `1147b89d9198600b407969eec0e453ebb39128140e9024d467a0992b27d8f255` | matches schedule `source_plan_sha256` |
| `events.jsonl` | `274e55c6925d8cab0799cd3fe7b24c7a77c6a9ba9efc516be59c508e11e82e42` | matches `head.log_sha256` at sequence 4 |
| `campaign/statement.md` | `9d8c059346934c22d37b9580fcd8779c9c30838493a1956a5636f643dc56529d` | matches Mathfile/plan/claim source revision |
| `campaign/Mathfile.yaml` | `ad1beae6549e8d95296586deb73a77a29a1384a2fef22b5871afb09065f22bd4` | raw bytes; no assertion that semantic `campaign_sha256` should equal this raw hash |

The canonical Lean file was not edited or compiled by this monitor. Its current Git bytes/hash were **NOT_RUN** in the initial byte-control pass. The `campaign_sha256` and event `event_hash` algorithms were not inferred from familiar names.

## Artifact arrivals and claimed checks versus logs (early)

### Primary m1

OBSERVED: `.ultramath/smx9ff8n0/m1/abctriples_below_1018.gz` arrived from the transcript-command URL `https://pub.math.leidenuniv.nl/~desmit/abc/abctriples_below_1018.gz`. `download.stdout.txt` records start `2026-12-04T20:20:03Z`, curl status 0, end `20:20:22Z`; current size in a slightly later inventory was 187,442,951 bytes. The initially observed `.part` file was replaced by the final `.gz` before this control.

INDEPENDENTLY-RECHECKED: fresh SHA-256 of the current gzip is

`8d40b46d6962aa14b2f4723eafcbaa68644a786a5b35db0d706a22ce51fd912c`

and equals the member-saved `abctriples_below_1018.gz.sha256`. This matches current bytes to that log only. Source authenticity, complete domain semantics, total decompressed row count, all-row ordering/syntax, and exhaustive mathematical coverage were **NOT_RUN** by the monitor.

MEMBER-REPORTED in transcript: the index page returned HTTP 503 while the canonical gzip HEAD/object worked. This was observed as a logged member tool result, not freshly refetched by the monitor. No access-control bypass was observed.

OBSERVED at the first Phase 2 shadow inspection: `full4_catalogue.py` existed, but retained `self_test.stderr.txt` then contained an `AssertionError` at `assert generated == independent`; `self_test.stdout.txt` was empty. This is a failed development log, not evidence of a passed scan. Later code/log versions require new snapshots and must not silently replace this chronology.

### Primary m3 and others

OBSERVED early arrivals included downloaded `joaquimmj/erdos-939` source snapshots and a small `gen_1e14.log`, source code/binaries, and source documents for m5/m6. Their provenance and assertions were not yet fully audited. A downloaded report's claims of exhaustive external searches remain MEMBER-REPORTED source content, not this run's coverage or independent negative evidence.

No exact witness candidate with all three factorizations and no `ultramath_submit` result was observed in the initial snapshot. **UNOBSERVED** is not a declaration that none will arrive later.

### Shadow m1 and pre-primary ordering

OBSERVED transcript chronology:

1. Phase 1 was developed and executed; an early recursion failure and radical-helper defect were corrected.
2. Transcript line 46 wrote notes/run/hash manifests; line 47 returned the hashes; lines 48–49 posted Phase 1.
3. Line 50 announced Phase 2 and performed the first observed primary-directory listing; line 52 contained the first observed primary file-content reads.

OBSERVED filesystem mtimes: final `precheck.py`/output about 20:21:45Z; `NOTES.md`, `RUN.txt`, `SHA256SUMS`, and envelope about 20:22:12Z. These are consistent with save/hash preceding primary content reads. Transcript ordering is the stronger ordering evidence because individual lines lack timestamps.

INDEPENDENTLY-RECHECKED at about 20:23Z: `sha256sum -c SHA256SUMS` returned OK for `NOTES.md`, `RUN.txt`, `precheck.py`, `results.json`, `stdout.txt`, `stderr.txt`, and `exit-status.txt`. Fresh `SHA256SUMS` hash is `e8e6e7c3b09c3087c36e8301af90a948a8a913b2864d697f5fd6e07e1b126caa`, matching `SHA256SUMS.sha256` and the member post. This supports byte custody and the pre-primary ordering; it does not confer broad independence or certify later reviews.

MEMBER-REPORTED Phase 1 logs claim exit 0, empty final stderr, mandated positive/adverse controls, agreement at 15 inclusive bounds through 1,000,000, 117 unique values versus 156 raw generator rows, and coverage/inequality derivations. The monitor has not rerun the mathematical precheck and labels that replay **NOT_RUN**. The retained notes explicitly preserve the intermediate recursion/radical defects rather than concealing them.

## DENIED and out-of-scope operations

* Primary registration refusals/service failures are recorded above as DENIED; no registration is inferred from failed calls.
* This monitor's initial `ultramath_board` calls using guessed direction names returned `no direction ...`; registration then succeeded as `d1`. These were tool-query errors, not lead gate events.
* This monitor's attempted file-tool reads using `../../../...` path segments returned `invalid resource path segment`; subsequent read-only shell inspection succeeded. No content was returned by the denied file-tool calls.
* This monitor's first `fs_create` with service-relative path `snapshot.py` returned `permission_denied` because it was outside the held member scope. No file was created by that denied call. The script was then created at `.ultramath/smx9fg29d/m1/snapshot.py`. Two temporary probe files were created only inside the assigned member root and removed there.
* No out-of-scope **write by primary or shadow** was confirmed in the early pass. Their commands include read-only inspection of named canonical/controller/source locations allowed by the brief. A complete audit of every shell command for writes outside member roots is **NOT_RUN**; later transcript review may add findings.
* No permission/CAPTCHA workaround, lifecycle tool, swarm/campaign launch, or controller edit was performed by this monitor.

## Snapshot integrity and limitations

Initial full metadata/hash/transcript snapshot: `.ultramath/smx9fg29d/m1/snapshots/initial-20261204T2023Z.json`, 56,937 bytes, SHA-256 `e9ba3b6f4b66049f0dd545067afdbe6e2c1582250b6c855b59fcd2038d0d035c`, finished `2026-12-04T20:22:34.272324Z`. Collector source: `.ultramath/smx9fg29d/m1/snapshot.py`.

Snapshots hash live files and record before/after size/mtime/inode stability. They do not make the live sources immutable and do not prove an external author's execution merely from a retained log. Transcript JSONL parse failures and files without trailing newlines are to be retained as truncation signals, never repaired. The broad initial parent-directory listing was truncated; scoped target-root listings were complete at their own times. All unobserved checks remain explicitly **UNOBSERVED** or **NOT_RUN**. Later snapshots supersede only current-byte descriptions, not this chronology.


## Checkpoint 2026-12-04T20:24:28.853166Z

Snapshot: `.ultramath/smx9fg29d/m1/snapshots/checkpoint-20261204T2025Z.json`, 80,845 bytes, SHA-256 `84a29a7dd9fe673f48e0c5d3a0e91560787ba1ee9b1b8391d75ec6a71632f56e`. All eight target agent processes were observed alive with their original model/step arguments. All seven primary/shadow transcripts parsed as complete JSONL at this snapshot; that is only a point-in-time result.

### Registration update

OBSERVED successful primary `m4` registration `d5`: the Gaussian-norm specialization `X+iY=(u+iv)^4`, with explicit scoped bounds and no general-completeness assertion. OBSERVED successful primary `m2` registration `d6`: mixed-signature equations such as `A*x^4+B*y^5=C*z^6`, after more failed duplicate checks. With earlier `d1,d2,d3,d4`, all six primary members now have one observed successful direction each. Failed attempts remained explicit DENIED history; for example m2's mixed-exponent long form failed before a shorter form returned `d6`.

### Primary m1 current logs versus superseded failure logs

OBSERVED chronology: the pairwise-gcd generator changed after earlier failures. Current `full4_catalogue.py` at the checkpoint had SHA-256 `9bbeaa0a864265542888cf2c76f52be75f77d411db62a77ab1c1a9a9c46e3414`, replacing earlier hash `34acb280c4f9143524bb26c05b9398845a6171561c9fbab46466e0eec357250f`. Current `self_test.stdout.txt` says `PASS`, bound 200,000, count 72, with stderr empty. Earlier failing stderr and empty stdout are preserved in the initial snapshot hashes and must not be read as simultaneous current results.

MEMBER-REPORTED execution backed by retained generation logs: `generate.stdout.txt` reports exact limit `10^18`, 246,653 unique values, 513,206 representations, 1,973,224-byte binary, exit status 0 in `generate.stderr.txt`; the binary's saved/current snapshot SHA-256 is `479e8bb8acfd37fa4e6529c3467f19aafa22bad5ae53bc5d9e45a59b4f356a1a`.

MEMBER-REPORTED execution backed by retained `screen_report.json`, byte-identical `screen.stdout.txt`, and `screen.stderr.txt` exit status 0:

* input `abctriples_below_1018.gz` and set `full4_u64le.bin`;
* 14,482,065 rows, matching the stated expected row count;
* exact claimed row interpretation `0<a<b<c<10^18`, nondecreasing `c`, `gcd(a,b)=1`;
* last pair `(999999998000000001,1)`, reported max `c=999999998000000001`;
* 1,269,560 rows with `c` full, 100,171 with exactly two of three legs full;
* `witness_count=0`, `witnesses=[]`, elapsed about 20.40 s in the JSON / 20.51 s in `/usr/bin/time` output.

These are logs of a completed member scan, not an INDEPENDENTLY-RECHECKED negative result. The monitor did not replay the 14-million-row screen. Third-party source completeness/authenticity and generator coverage for the full `10^18` domain remain outside the byte-hash control. The small generator self-test alone does not establish source-catalogue semantics. No general nonexistence conclusion is attached to this scoped zero.

### Shadow Phase 2 arrival

OBSERVED new `phase2/` files. The shadow copied primary source after its Phase 1 manifest freeze and recorded both source and copy hash `9bbeaa0a864265542888cf2c76f52be75f77d411db62a77ab1c1a9a9c46e3414`, matching the primary hash in the monitor's checkpoint. Its current-source self-test replay returned exit 0 with the same 200,000-bound/count-72 output as primary.

MEMBER-REPORTED `primary_m1_audit.json` claims current generator/reference equality at 200,000 (72 values, no missing/extra values, 91 representations). It explicitly preserves the race/version issue: an old pairwise-gcd version omitted `512=2^9`, represented by `(x,y,z,w)=(2,2,1,1)` with non-coprime `x,y`; those filters were removed before the passing snapshot. `primary_m1_outdated_assumption.stderr.txt` retains an AssertionError from an audit of the outdated assumption. This chronology prevents treating that retained failure as the current final replay result. Later full-row/source/row-order audits remain to be inspected; they are **UNOBSERVED** at this checkpoint.

### Other scoped logs; no exact candidate arrival

* Primary m3 retained small-validation output claiming predicate controls, exponent coverage through 502, generator counts through `10^6`, and brute-force comparisons. `search_r4_1e20.stdout` held only a generator line (`N=815514`), not a `COMPLETE` line or scoped exhaustion conclusion. Therefore the `10^20` pair-sum run was **INCOMPLETE/UNESTABLISHED** at this checkpoint. `gen_1e20.log` alone must not be promoted to a negative result. `validation_small.log` had changed/shrunk from the initial bytes; both versions' hashes remain in snapshots.
* Primary m4 had corrected an earlier `NameError` in its crosscheck and retained scoped Gaussian logs. At `s_limit=10^12`, the log reports 1,674 odd 4-full values, 1,400,301 unordered pairs, 779,271 coprime pairs, zero preliminary `uv_odd_parts_pass`, and `witnesses=0`. This is only the program's explicitly scoped path, not the exact general target. The very long `odd_4full_values` list was observed as complete file bytes in the snapshot, not silently shortened in storage.
* Primary m5 `seeds-B1e8/1e10/1e12/1e16.txt` contained headers only. Corresponding stderr logs end in `DONE`, including at `B=10^16`: 73,699 summands, 2,715,734,451 unordered distinct pairs, 1,475 sum hits before gcd, and zero coprime/opposite-parity seeds. These are member claims about transfer-seed eligibility, not direct all-three-4-full witness exhaustion.
* No member exact witness package, `ultramath_submit` result, controller event beyond sequence 4, or new lead gate event was observed at this checkpoint.

### Additional DENIED operations

OBSERVED transcript errors: primary m1, m4, and m5 each attempted an `fs_create` at a service-root-relative source path and received `permission_denied` (`resource is outside ... held tool scopes`); the denied creations are not counted as artifact arrivals. Their later artifacts were created in assigned member roots via shell commands. Several primary `fs_read` calls using parent segments returned `invalid resource path segment`; successful later read paths are separate events. m3's first attempted canonical-file shell read used a wrong relative depth and returned `sed: can't read ...`; it was a failed read, not evidence of reading/editing canonical bytes. m4's first Gaussian crosscheck exited on `NameError: bound`; its corrected output is a later version. m6's first Sage Jacobian scan exited on `AttributeError: 'int' object has no attribute 'is_square'`; no successful scan is inferred from that log.

No out-of-scope successful write was established by this checkpoint. This remains an observed-operation audit, not a filesystem-wide attestation.


## Timed observation checkpoint 2026-12-04T20:36:11.584495Z

Five timed snapshots were retained as `snapshots/periodic-1.json` through `periodic-5.json`; their finish times range from 20:28:10Z to 20:36:11Z. Their SHA-256 values, in order, are `125ee88169fa44184e320ca1cf8d5acb71df13b4a112f4daeb17e013edd00944`, `3d00eca2794b297e2be78a2afa31def174d1bd5e440efbce8b0a3b3dac529795`, `853971d41ed117512132ebb822149e5fab1f2e34ee3e10ceddde095e1414ff69`, `6d06f5ae85af42857dca78fbc633d2698c9d697cc90ee14dbf0feedad1da1914`, and `7853f097d4da7cbf390bb9c7fdeda110b2a27b2e5b846a8a5e3b46b0a2c54577`. They include every target file's then-current bytes/hash and transcript registration/post/submit events.

### Primary m1 report arrival and incomplete finalization

OBSERVED: primary m1's process was already absent at the first timed snapshot, 20:28:10Z; it had still been present at 20:24:28Z. Its final transcript mtime is 20:26:06.488051Z, with 93 JSONL lines and SHA-256 `395149dcc548ae236a7a8b309c41edbcec20e34e7b9db16640610d9bc2288f92`, unchanged through 20:36:11Z. This bounds the observed inactivation window but does not establish an exact process-exit time.

No `ultramath_submit` call/result was observed. The final assistant entry contains a detailed scoped report, then literal malformed tool-markup text naming `.ultramath/smx9ff8n0/m1/REPORT.md`; it has no actual tool-call array. At inspection, neither `REPORT.md` nor the report-promised `final_artifacts.sha256` existed. This is explicitly recorded as **INCOMPLETE/MALFORMED FINALIZATION**. The monitor did not create either missing artifact and does not elevate the transcript prose to verified status.

The actually saved `artifacts.sha256` (mtime 20:24:44.866568Z) has seven entries. INDEPENDENTLY-RECHECKED from primary m1's own directory: all seven current hashes returned OK (`full4_catalogue.py`, `independent_check.py`, its stdout/stderr, binary set, `screen_report.json`, and source gzip). This custody check does not certify the report prose or gate receipt. Two initial monitor checksum invocations used the wrong cwd and returned missing-file errors; rerunning the same manifests from the path base their entries require returned OK. Those were monitor invocation errors, not missing primary bytes.

MEMBER-REPORTED m1 post `f1` and final transcript text say the full below-`10^18` source stream was parsed under strict `c,a` semantics, all exact generated sets agree at 246,653 values, and zero all-three-4-full rows occur. Its residual is the strict boundary `c=10^18` and beyond. Source completeness is described as externally advertised/corroborated, not proved by the row count. No exact witness is reported, so witness factorizations/radical/quality/Lean replay are marked NOT_RUN by the member.

### Shadow-reported independent catalogue and direct controls

MEMBER-REPORTED shadow post `f2` and retained `independent_catalogue_report.json`: a separately coded generator produced 246,653 values / 513,206 representations and exactly the same sorted uint64le digest as primary, `479e8bb8acfd37fa4e6529c3467f19aafa22bad5ae53bc5d9e45a59b4f356a1a`. It streamed all 14,482,065 rows / 461,648,558 decompressed bytes in about 28.77 s, computed decompressed SHA-256 `a1f8a67ce3825fb2baf22de2b14a140ff7ef65c04f0a4714b3c2b0ee5f5aff6e`, and reports `c_full=1,269,560`, exactly-two-legs `100,171`, zero witnesses, first `(c,a)=(9,1)`, last `(999999998000000001,1)`, strict exclusive bound `10^18`, and zero duplicate `c,a` pairs within every `c` group. The source-gzip hash matches the independently observed value above. The report itself says universal catalogue completeness remains a cited source assertion.

OBSERVED `binary_and_controls.json` explicitly records one parser limitation rather than hiding it: primary rejects adjacent duplicates but accepts a nonadjacent duplicate `(c,a)` within the same `c` group; the shadow's independent full scan checks all `a` per group and found zero real duplicates. It also records accepted/rejected boundary, blank, whitespace, ordering, gcd, equal-leg, unterminated-row, and truncated-gzip controls. This is shadow evidence, not a monitor mathematical replay.

MEMBER-REPORTED shadow direct m3 replay: source/copy hashes match; build and small validation status 0; completed direct `c<=10^14` replay has `COMPLETE`, 21,661 values, 215,276,034 pairs, 88,627 sum hits, zero coprime hits, exit 0. At 20:36 the separate `10^18` replay had only a generator line and empty stderr. It therefore remained INCOMPLETE at that time. The shadow explicitly said its `10^18` direct replay would not support a bound unless it prints `COMPLETE`.

The shadow's Phase 1 chronology remains as established above; these Phase 2 results were only later. Calling its Phase 2 computation independent is reported as **MEMBER-REPORTED/SHADOW-REPORTED**, not a monitor grant of independence.

### Controller-side verification/data arrivals; no new gate event

OBSERVED new files under the named controller root after the original inventory:

* `verification/lead-screen-report.json` (mtime 20:31:08.493846Z) and identical stdout, empty stderr, exit status `0`. It reports a 33.899-second rerun over primary m1's source and generated set, with the same 14,482,065 rows, counts, max `c`, and zero witnesses. Its name/path is the basis for calling it lead-screen evidence; no separate actor attestation was observed.
* `verification/lead-screen-inputs.sha256` binds primary source code, binary set, and gzip to the expected hashes. INDEPENDENTLY-RECHECKED from repository root: all three returned OK.
* `data/big_triples.gz`, 138,738,310 bytes, arrived at mtime 20:35:27.406297Z with HTTP 301/200 headers, and its saved SHA-256 is `a7e6b9c755a156f44407fb944d425faf688e9a1398ca66015f8ca6afd0979c2b`. INDEPENDENTLY-RECHECKED from repository root: its saved checksum returned OK. No mathematical screen/completeness claim for these big rows was observed at this checkpoint. The controller's earlier brief describes big tables as discovered identities whose exhaustiveness must not be assumed.

OBSERVED `head.json` still names sequence 4 and the same `events.jsonl` hash; only the four original LAUNCH events were present. The new verification/data artifacts are **not** lead gate events. No ingest, admission, release, return, or candidate gate event was observed.

### Other member reports and exact near misses

* m4 posts `f2`/`f3` report scoped Gaussian-family exhaustions, extended to `s=u+v<=10^18`: 62,641 odd values, 1,961,916,120 unordered pairs, 1,013,769,616 coprime pairs, zero preliminary survivors and empty survivor file. Its retained `NOTES.md` states the direct small crosscheck, native/Python agreement at `10^16`, residuals above the bound and outside the fourth-power-norm specialization, and that the witness-only quadratic-factor branch was never exercised. The first untested odd 4-full `s` is `1000028258199628641=3^4*83^4*127^4`. At the timed snapshot, the notes-promised final `artifacts.sha256` had not yet arrived; later inspection must distinguish any later arrival. These are scoped zeros, not general negative evidence.
* m2's `pure_1e18.log` ends `SUMMARY pairs=1273347729 raw_matches=187 valid_witnesses=0 stopped_on_hit=0`, `COMPLETENESS exhaustive_for_declared_term_sets_and_signatures`, and `SEARCH_EXIT=1`. The latter is preserved exactly rather than relabelled a successful exit without interpreting the program's return convention. The small audit reports generator equality at 100,000, 1,318 pairs, six raw matches and zero valid witnesses. No candidate survived.
* m5's relaxed transfer logs end `DONE` through seed bound `10^16`; the broadest retained run reports 4,796,660,485 pairs, ten coprime powerful-sum seeds, and zero powerful-difference completion. Its `transfer2-witnesses-*` files contain headers only. These seed conditions are not direct all-three-4-full exhaustions.
* m6's point-conversion log records exact two-leg-only near misses. One small example has two fourth-power-full summands whose sum is `5^2*313^2*4969^2`, explicitly exponent 2 rather than 4-full; larger examples similarly have all displayed sum exponents 2. No exact three-leg candidate package is present.

OBSERVED process set at 20:36:11Z: primary m2–m6, shadow m1, and monitor remained; primary m1 was absent. Primary m3's transcript had not advanced since the previous checkpoint while its direct computation was active. No `ultramath_submit` result had appeared in any observed primary/shadow transcript.


## Submission and large-c checkpoint 2026-12-04T20:48:58.838940Z

Snapshot: `.ultramath/smx9fg29d/m1/snapshots/periodic-10.json`, 264,228 bytes, SHA-256 `fbec856bde55bae33b22698184de097835f65a007c84754592cea83cfe34ff7d`. Preceding `periodic-6` through `periodic-9` snapshots are retained as independent chronology points.

### Accepted submission tool results (not solution verdicts)

OBSERVED primary `ultramath_submit` results with `submitted:true`:

* **m4 / d5**, transcript line 145: scoped Gaussian negative, exact residual, no witness, no Lean branch, and a claimed 36-file hash verification. Manifest `m4/artifacts.sha256` SHA-256 `5162b40c9b0c3f068fa7051db0b700d4dd1b4e7ccad9a18fb309e8f7f159133d`. The manifest arrived after the previous checkpoint, resolving only its earlier absence.
* **m5 / d3**, line 156: transfer-family negative through seed bound `10^16`, Nitaj/Walsh scoped results, five explicitly unresolved Walsh cases, no general negative. Manifest SHA-256 `061f46edcddf786a52d6fafbcfe7b8cc9aff883ee72b7c7679a89bb26fa8f14e`.
* **m6 / d4**, line 114: quartic/Jacobian scoped point search, 26,840 distinct normalized ratios, 296 two-leg near misses, all sums rejected, zero unresolved/zero witnesses after a clean 40,000-bit rerun closed an earlier 91-ratio size skip. Manifest SHA-256 `6651c77ec4e0fc5705f5b41d25e18ad2c82e9c801ba0fed4924e0a54712974fd`.

INDEPENDENTLY-RECHECKED byte custody at approximately 20:50Z: running each member's saved manifest from its own artifact root returned exit 0; every listed file hashed OK. Monitor-retained outputs are `.ultramath/smx9fg29d/m1/m4_manifest_check.txt`, `m5_manifest_check.txt`, and `m6_manifest_check.txt`. This validates current bytes against those manifests, not the submitted mathematical arguments, and says nothing about the judge's acceptance beyond the explicit `submitted:true` tool result.

OBSERVED process set at 20:48:58Z was primary m2 and m3, shadow m1, and this monitor only. Thus m4/m5/m6 had become inactive after their submissions by this checkpoint. Inactivation alone is not interpreted as a gate verdict.

### m2 continued computations

MEMBER-REPORTED m2 post `f7` describes pure and weighted mixed-signature scopes only: pure `K=1` all 64 signatures through `2^63-1`; weighted `K<=100000` six permutations of `(4,5,6)` through `2^63-1`, with zero valid witnesses in the reported runs. Its current transcript says all four large logs passed independent row audits and an all-64 weighted run was still being used to broaden/cross-check the scope. No `ultramath_submit` from m2 was observed. Its earlier explicit `SEARCH_EXIT=1` remains in the log; return-code semantics are not silently rewritten.

### Shadow direct replay now complete at 10^18

MEMBER-REPORTED shadow post `f3`, with retained log and certificate: primary m3's source was compiled in shadow after source-copy hash matching; small predicate/brute comparisons passed. `search_1e18.stdout.txt` now contains:

`COMPLETE R=4 X=1000000000000000000 N=246653 tested_a_le_b_pairs=28031495188 all_sum_hits=1383570 coprime_hits_including_repeated=0 table_capacity=1048576 search_seconds=698.537 total_seconds=698.58`

The retained exit status is 0. `replay_certificate.json` also retains the completed `10^14` run, exact generator-count comparisons against the shadow's own complete generator, and a pair-coverage review. This is shadow-reported direct bounded negative evidence independent of catalogue completeness. The monitor did not rerun this 698.58-second computation. Primary m3's larger `10^20` output remained generation-only and **NOT accepted by the shadow as complete**.

### Controller-side large-c discovered-row package

OBSERVED new `large-c/` artifacts. Current primary report and independent replay agree on all decisive row/set counts:

* source `data/big_triples.gz`, SHA-256 `a7e6b9c755a156f44407fb944d425faf688e9a1398ca66015f8ca6afd0979c2b`;
* 9,345,651 discovered rows, declared source interval `[10^18,2^63)`, strict arithmetic domain `0<a<b<c<2^63`;
* 439,775 exact 4-full values through inclusive maximum `2^63-1`, primary/replay sorted binaries byte-equal with SHA-256 `d87dd370e5079e0d582a6d5d9242ee99090f987c665c238a246f6f26c9a57dc3`;
* 630,346 rows with full `c`, 32,620 exactly-two-leg rows, zero witnesses;
* replay decompressed content 335,600,136 bytes, SHA-256 `be3b1e70c1707d498f5fe8f1da4d34cecf64c404d24641b32982d4b2f20ced03`;
* corrected primary/replay exit statuses 0 and comparison `PASS`.

Both reports explicitly state **every row of the discovered-triples byte stream** was scanned, not that ABC@home exhaustively enumerated the interval. This negative computation must not be promoted to universal coverage of `[10^18,2^63)`.

The package preserves failures under `large-c/superseded/`: the initial primary generator included `2^63`, producing 439,776 values; the replay correctly produced 439,775 and failed its pre-scan assertion, so that failed replay did not scan the catalogue. `discrepancy.json` diagnoses inclusive-vs-exclusive bound confusion and also preserves a stale below-`10^18` row-format metadata description in the first primary report. It says the extra `2^63` could not be any leg under the strict row domain but both implementations were rerun. Current artifacts use the corrected maximum. This chronology is not a monitor endorsement of that diagnosis or of mathematical correctness; it is an observed retained failure/correction trail.

### Lead verification files and gate state

OBSERVED new `verification/m4-gaussian/` control/crosscheck outputs and `verification/m5-transfer/` manifest/audit/Nitaj/seed outputs. Their claims remain controller-side evidence pending full review, not new gate events. No analogous m6 verification directory was present at this byte snapshot.

OBSERVED `head.json` still has sequence 4 and the unchanged event-log hash; no candidate, return, ingest, admission, release, or lifecycle event had been appended. Thus member `submitted:true` results and controller verification artifacts must remain distinct from LEAD-RECORDED gate events.


## Shadow submission and round-02 liveness note, 2026-12-04T21:00:27.382844Z

Snapshot: `.ultramath/smx9fg29d/m1/snapshots/periodic-15.json`, 284,094 bytes, SHA-256 `b1b2e9ef6e9e1ff6e9bd64897543f1bcf7f1d992c94bc6ef1a33e0d4a11bb4b4`.

OBSERVED shadow `ultramath_submit` at transcript line 200 returned `submitted:true`, direction `d1`. The submitted report says Phase 1 was frozen before primary inspection; Phase 2 directly reached `COMPLETE` at `c<=10^14` and `c<=10^18`; it separately scanned the complete below-`10^18` byte stream; no witness is claimed. It explicitly leaves current primary `10^20`, big/curated screens, unresolved Walsh cofactors, and witness-only Lean/radical checks NOT_RUN. Shadow process was absent from the 21:00:27 process set, after this submission.

Shadow final report: `.ultramath/smx9ffsk9/m1/SHADOW_REPORT.md`, 10,832 bytes at snapshot, SHA-256 `4c7ea63b963a5fa095aa1e578b830cc5ec3c5d97a8b6754323de0f83e7756868`. Final 76-entry manifest `SHA256SUMS` hash is `1e6ebf4581767a233b53219c21c214ce27268fef6e2802a5883ec64161ba349a`, matching `SHA256SUMS.sha256` and the submission. INDEPENDENTLY-RECHECKED from the shadow member root: `sha256sum -c SHA256SUMS` returned exit 0 for all entries. Monitor output: `.ultramath/smx9fg29d/m1/shadow_manifest_check.txt`. `HASH_CHECK.sha256` binds the retained hash-check stdout/stderr/status. This remains byte custody, not a monitor mathematical approval.

New controller-side `verification/shadow-r1/` files independently record a manifest check, direct validation, and a direct `10^14` replay. New `verification/m6-quartic/` files include a final-search replay and original/replay reject-row files with identical hash `cadde25b280840ec7f37df7918763b8c11108655cce70b46ef8f136330261c2a`. These are observed verification artifacts; no new gate event is inferred.

Only primary m2/m3 plus this monitor from the requested round-01 launches remained in the process snapshot. Primary m2's all-signature weighted log was still growing and had no final summary in the captured tail. Its size was 91,522,881 bytes in the 21:00:27 snapshot and 113,135,974 bytes during a subsequent read; this is explicitly a live file, not a final artifact. Primary m3 retained only a generator stdout line plus progress stderr `next_i=163864/815514` at the subsequent inspection. The `10^20` run remains INCOMPLETE and its progress is not domain coverage.

OBSERVED an extra process labelled `smx9gsl8i`, initially unresolved. Minimal process-argument inspection established that it is a **round-02 monitor** for attempt `um-80fb2cf3149d63ea436164c6951198fd3a9193b75465fef21f3a5cb5c7afdf0e`, watching primary `smx9gqm2m`, shadow `smx9gr36x`, and `results/erdos939/round-02-lean-six-plus/`. Its prompt declares four external active round-01 members at its launch: two from primary `smx9ff8n0`, shadow `smx9ffsk9/m1`, and monitor `smx9fg29d/m1`. This matches the then-live round-01 process set before shadow submission. It is not a new member of the current round-01 roster and its separate target/controller was not inspected (`OUT_OF_SCOPE` for this monitor). No round-01 launch/gate event was added to this controller log.

OBSERVED round-01 `head.json` remains sequence 4; event types are still only the four initial LAUNCH events. Member/shadow submissions and controller verification directories have not been accompanied by a new recorded gate event as of this checkpoint.


## m2 submission checkpoint 2026-12-04T21:11:38.596317Z

Snapshot: `.ultramath/smx9fg29d/m1/snapshots/periodic-20.json`, 299,839 bytes, SHA-256 `6ef724cc00b36f68e4928e66c634c43cac1492cfcb1c3f0ade736de7b5d46ca2`.

OBSERVED primary m2 `ultramath_submit` returned `submitted:true`, direction `d6`. Its final `weighted_2p63_k1e5_all.log` (128,760,463 bytes at snapshot) ends with 61,139,842,832 pairs, 821,385 raw matches, zero valid witnesses, `stopped_on_hit=0`, a declared term-set/signature completeness line, and `SEARCH_EXIT=1`. Its independent row-audit log says `AUDIT_OK`, repeats the same domain/counts, and gives main-log SHA-256 `8d430f9449112c95fe713a11acce6c39f762de54fbf5b889c6ec7450295878d1`. The member's stated residual is not global nonexistence: a missed witness below the bound would require a leg whose canonical reduced coefficient exceeds 100,000.

Member README hash: `b9641466157ec5ad1fc06d29ed81b0d4c4bbe47346615fcff170329bff69a172`; manifest `SHA256SUMS` hash: `2aae7f22a361b1ca0a904ec443e7ddf646e1e344aabc3629eb3fee95e3527424`. INDEPENDENTLY-RECHECKED from m2's root: all manifest entries returned OK, including the complete 123-MiB-class raw log. Monitor output: `.ultramath/smx9fg29d/m1/m2_manifest_check.txt`. Controller-side `verification/m2-mixed/` also arrived with audit/controls/crosscheck/manifest outputs. Again, custody is not a mathematical or gate verdict.

Primary m2 was absent from the process set after submission. Only primary m3 and this round-01 monitor remained; the separate round-02 monitor process is not counted in this round.

OBSERVED m3 direct compute process command `./search_r4_128 4 100000000000000000000 4`, started 20:22:59Z. At approximately 21:12 it had run about 49 minutes and stderr had progressed through `next_i=360472/815514`; stdout still had only the generator line. No `COMPLETE`, exit-status file, member report, or submission was present. These counters demonstrate activity only, not completed coverage. Its current process showed active cumulative CPU use; no liveness judgment beyond the observed running state is made.

Controller `head.json` remains sequence 4 with no new event despite the additional m2 submit and controller verification files.


## m3 submission and all-primary terminal-work checkpoint, 2026-12-04T21:36:22.578928Z

Snapshot: `.ultramath/smx9fg29d/m1/snapshots/periodic-29.json`, 315,148 bytes, SHA-256 `48d77d916e972c0af0b578cf058726520fc5b2d149261df0a0d08e29532cb03f`.

OBSERVED m3's final main stdout now has `COMPLETE` at inclusive `X=10^20`: `N=815514`, `tested_a_le_b_pairs=306824607475`, `all_sum_hits=5159378`, `coprime_hits_including_repeated=0`, exit status 0, total 3565.35 seconds / 59:25.35 wall time. This supersedes only the earlier incomplete status. A separate primary `X=10^18` run has the same decisive totals as the shadow replay: 246,653 values, 28,031,495,188 pairs, 1,383,570 sum hits, zero coprime hits; primary run total 73.1443 seconds versus shadow 698.58 seconds. Equality of logged totals is not a new monitor rerun.

M3's final boundary report says inclusive bound `10^20=2^20*5^20`, with first untested 4-full sum value `100001681864144640000=2^11*3^12*5^4*43^5`. Its `NOTES.md` explicitly says the full `10^20` computation was run once, not independently rerun a second time; small brute-force/set comparisons, bisection pair-count audits, and public-generator count checks are controls. No witness, radical/quality branch, or Lean proof applies.

OBSERVED m3 `ultramath_submit` returned `submitted:true`, direction `d2`. **Submission tally clarification:** only five of six primary members (`m2,m3,m4,m5,m6`) have accepted submission results. Primary m1 has terminal logs/report prose but no submission, as recorded above. Shadow has one accepted submission. No exact witness was submitted in any observed submit report.

The final m3 `artifacts.sha256` is 2,665 bytes with hash `869aa455f22101da8746f0ed32d59264742cafa2c7f014841651d41c0cd214f0`; final `NOTES.md` hash is `4cb7848cf98f5b1688bc6602fe3040392095f2358f7dd1fe1cc891adbcd98d43`. An earlier provisional manifest snapshot still named prior validation-script/log hashes while newer validation bytes were present. It was rebuilt before submission. INDEPENDENTLY-RECHECKED from m3's root: the final manifest returned OK for all 31 entries, including current `validate_generator.py` and `validation_small.log`. Monitor output: `.ultramath/smx9fg29d/m1/m3_manifest_check.txt`.

Controller-side `verification/m3-direct/manifest-check.stdout.txt` matches the 31 OK lines. Its `independent-boundary-and-count.json` independently reports the same 815,514 count, 306,824,607,475 bisection pair count, inclusive bound and first residual factorization; its scope explicitly says the 3565-second coprime-hit search was **not rerun by the lead**. This distinction must survive any summary.

OBSERVED process set after m3 submission contains no primary or shadow round-01 agents; only this round-01 monitor plus separate monitors for other rounds. A new `smx9hyqjd` process was minimally identified as a **round-03 constructive-attempt monitor**, attempt `um-52ae7b77a791f1335ad4dedb1c703758a2325f56ec77d3e943ded1df6886b7d1`, watching `smx9hxdu7` / `smx9hydfx`. Its prompt declared R1 primary m3 and this monitor, plus the R2 monitor, as then-active external allocations. Round-03 artifacts are OUT_OF_SCOPE here; it is not a reactivation/submission of R1 m3.

OBSERVED round-01 lead gate head still remains sequence 4. No lead return/candidate/ingest/admission/release event followed m3's submission by this checkpoint. Any later lead action is UNOBSERVED as of the snapshot cutoff.


## Final near-cap cutoff, 2026-12-04T21:47:25.119233Z

Final snapshot: `.ultramath/smx9fg29d/m1/snapshots/final-20261204T2148Z.json`, 315,157 bytes, SHA-256 `0e454d7286552e9d76d93ab9ab53c98017a45b3daa84a3d27c72a2452c534995`. Comparison with the 21:44:47.348607Z snapshot found **no new, removed, or hash-changed target files**. Final inventories contain 261 primary files, 83 shadow files, and 118 controller files. Every target file was stable during its before/after hash stat; every primary/shadow transcript ends with a newline and has zero JSONL parse errors.

Final transcript byte hashes are: primary m1 `395149dcc548ae236a7a8b309c41edbcec20e34e7b9db16640610d9bc2288f92` (93 lines), m2 `6b8d45804e3db7d91999e33660396ea66bc7c780f6656e9e132633425985a351` (190), m3 `f64c8625d367cae02b4163b1ac6a1f1d29db4f00e5358e797a4c4ae9575bd04e` (92), m4 `d63d238399d8ede61ff368fb96e4d05fc52258fec71a4a5e3298bf614c280423` (145), m5 `58e9c42274227865442da8ccc21755b2d1f5cb60c5d75ec7bbd5c90c065819d6` (156), m6 `7525796e57e66401f3e60dd3994656bf8c9bc63dce816b71d48634e9d7ac01ad` (114), and shadow m1 `6138e665c5670afea58afc70f9654643876dfa21893ccf0faf87303c2717c9b3` (200).

OBSERVED final process set: this round-01 monitor plus separately identified round-02 monitor `smx9gsl8i` and round-03 monitor `smx9hyqjd`. No round-01 primary or shadow process remained. This is final-cutoff process evidence, not a gate disposition.

OBSERVED final `head.json` still names sequence 4 / `dc477cb39ae22e732b5af8172e89557edba0ec015afbba31a35547a020efa066`, `events.jsonl` contains exactly four lines, and its raw hash remains the head-recorded `274e55c6925d8cab0799cd3fe7b24c7a77c6a9ba9efc516be59c508e11e82e42`. No subsequent gate event was observed.

`final-observations.md` contains the compact outcome/limitations register. `final-artifact-hashes.tsv` binds all final target paths to their current hashes/sizes/stability, and `snapshot-index.tsv` indexes every retained chronological snapshot. `final-hashes.sha256` covers the monitor deliverables and snapshots; its own envelope hash is `final-hashes.sha256.sha256`. All states/events after this cutoff are UNOBSERVED; all limitations and NOT_RUN items remain in force.
