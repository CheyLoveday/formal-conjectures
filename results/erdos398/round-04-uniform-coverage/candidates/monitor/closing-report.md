# Erdős 398 Round 4 — closing monitor report

**Status: OBSERVATIONAL EVIDENCE ONLY; the record is not mathematically qualified or lifecycle-closed.** Closing observation: **2026-12-03T17:24:01.015Z**. The lead retains every qualification, review, admission, release, and lifecycle decision.

Erdős 398 remains OPEN on this record. All six primary members and the shadow obtained host `submitted:true` receipts, and all six primary candidates have lead normalization receipts. No `VERIFY`, `REVIEW`, `PREFLIGHT`, `DRY_RUN`, `APPLY`, `IDEMPOTENT_CHECK`, or `CLOSE` gate event was observed. The gate log contains only `LAUNCH` and `NORMALIZE` events. No lead validation of a complete card result is present. Host state, JSON labels, monitor replay, and member claims are not mathematical approval.

## 1. Scope, evidence boundaries, and methods

Monitored roots:

- lead: `results/erdos398/round-04-uniform-coverage/`;
- primary: `.ultramath/smx7qu942/`, members m1–m6;
- shadow: `.ultramath/smx7qun9q/m1/`;
- monitor output: `.ultramath/smx7quxpi/m1/` only.

The monitor registered direction d1, did not launch agents, and did not write campaign, controller, canonical, ledger, journal, review, admission, release, or another member's files. `monitor_scan.py` hashed regular files and indexed transcript calls without executing their commands. Exact replays were limited to the lead gate-log implementation, the shadow precheck, and the lead-written m6 control. `check_candidate_manifests.py` and `check_report_custody.py` performed read-only byte/hash comparisons.

Timestamps prefixed as gate/receipt times are lead-recorded `at_ms`/`observed_at_ms`; scan times are monitor-observed UTC milliseconds. Filesystem mtimes are not asserted to be creation times. Transcript assistant-line numbers identify records in the hashed JSONL files, not wall-clock timestamps. “Original manifest passed” establishes byte custody, not correctness of a derivation. No exclusive host-liveness or fresh-context independence claim is made.

Key frozen/lead bytes at 17:13:32.705Z (and rechecked at closing):

| Artifact | SHA-256 |
|---|---|
| `brief.md` | `fe35d2dd45820c5141285fb94bb5943f6d2dfd95669e9b776c9ff550af5f1b80` |
| `campaign/statement.md` | `18182f37e0265ccc6b2b6e3fd327986830f955c06d6a9bb1c4b9b07ff0d4cf39` |
| `launch-request.json` | `3b227554eca3651a64f767ca0005cf8c844013fe3759a18aa1720280f51c6c4a` |
| `schedule-v1.json` | `1d2d35d4925dfb5b3d187ffd0944f3333986a37f7927fba1c0925680710b32cb` |
| `launch-incidents.json` | `26c669aa92a84c668f2d0c3617e4a297151960f569a66806a7d822e80690f60c` |
| `registered-directions.json` | `a5efdfd5da1a44a3b91a611c1c883857964462a0e171deff5c31338d21b09459` |
| final roster `roster-v2.json` | `19d7608a87dd2649ea98a302aeb67890c3b659b61b6d043f1f986e5cea2476ee` |
| final observed `events.jsonl` | `007db77352c7b5980c4a2f5f9178edb50727d10d32cd0b0ca5568a0d7eb3c2fd` |
| final observed `head.json` | `8a1432e62d578599d817c9e9627fc7cc744e0889fadec57abb85d96fa383d29d` |

## 2. Requested versus returned limits, roots, and directions

Requested and roster-returned tuples were equal for every role:

| Role | Swarm/root | Requested = returned members, minutes, steps, model | Roster-reported actual start |
|---|---|---|---|
| primary | `smx7qu942`, `.ultramath/smx7qu942/m1`…`m6` | 6, 90, 100, `moonshotai/kimi-k3.1-pro` | 2026-12-03T16:02:51.988Z |
| shadow | `smx7qun9q`, `.ultramath/smx7qun9q/m1` | 1, 90, 100, `moonshotai/kimi-k3.1-pro` | 2026-12-03T16:03:10.337Z |
| monitor | `smx7quxpi`, `.ultramath/smx7quxpi/m1` | 1, 90, 100, `moonshotai/kimi-k3.1-pro` | 2026-12-03T16:03:23.865Z |

All eight declared roots existed in the baseline scan. The actual member total is eight, matching `active_member_cap: 8`; `external_allocations` is empty and `externally_active_members` is zero. These are roster comparisons, not independent provider authentication of model identity, budget accounting, or host deadline enforcement.

At the 16:05:33.274Z baseline all eight roster directions were `pending-direction`. By 16:07:14.824Z all were resolved. Final unresolved placeholders: **none**. Final registered assignments, corroborated by transcript registration receipts, were:

| Member | Board id | Registered direction (abbreviated) | Host submission transcript line |
|---|---:|---|---:|
| primary m1 | d6 | Route A variant: valuation-decorated unitary-divisor character moments/L2/L4 identities | 121 |
| primary m2 | d2 | Route B: exact Archimedean linear forms and theorem budgets | 156 |
| primary m3 | d4 | Route C: modular/Wilson/quadratic-residue constraints | 149 |
| primary m4 | d3 | Route D: two-adic complete-block subset dissociation | 86 |
| primary m5 | d5 | Route E: primitive-divisor/consecutive-smooth/Pell methods with variable support | 112 |
| primary m6 | d1 | Route F: AND/OR coverage budgets and adversarial countermodels | 75 |
| shadow m1 | d1 | Two-phase independent countercontrol, then primary-byte review | 120 |
| monitor m1 | d1 | Monitor-only chronology, custody, and exact replays | this report |

No `ultramath_abandon` call was observed in primary or shadow transcripts. Primary m1 had two failed duplicate-check service calls and one duplicate-direction refusal before d6; m5 had one failed duplicate-check service call before d5. These are failed registrations, not lost mathematical directions. Shadow's first relative-path precheck `fs_create` was `permission_denied`; an explicit in-root retry succeeded. Various pre-registration invalid board lookups are preserved in transcripts and had no lifecycle effect.

## 3. Lead event chronology

All event times below are on 2026-12-03 UTC.

The initial incident record says `REQUESTED_INITIALIZATION / DENIED_NO_HOST_EFFECT`: `gap=uniform_cofactor_coverage` was rejected as an unknown obligation gap; the label was corrected to `uniform_bound` without changing mathematics, budgets, roles, or model, and the failed call created no launch/roster/brief/host agent. This denied incident is separate from the subsequent gate log.

| Seq. | UTC (lead `at_ms`) | Type/state | Bound role/result |
|---:|---|---|---|
| 1 | 16:02:26.933 | LAUNCH / VERIFIED | initial launch; brief/request hashes match observed bytes |
| 2 | 16:02:58.102 | LAUNCH / VERIFIED | primary `smx7qu942` |
| 3 | 16:03:14.007 | LAUNCH / VERIFIED | shadow `smx7qun9q` |
| 4 | 16:03:28.784 | LAUNCH / VERIFIED | monitor `smx7quxpi` |
| 5 | 16:06:38.634 | LAUNCH / VERIFIED | actual roster reconciled |
| 6 | 16:18:33.594 | LAUNCH / VERIFIED | actual roster reconciled |
| 7 | 16:18:33.675 | NORMALIZE / VERIFIED | m6 return `a0497dd4ab5bec20367d1b427e089b2eebfc49976b2df6bba169150091b40a7e` |
| 8 | 16:20:20.754 | LAUNCH / VERIFIED | actual roster reconciled |
| 9 | 16:20:20.835 | NORMALIZE / VERIFIED | m4 return `e24877f2c82c7c634da4fcf8ae3a30eaf7a9cc97febfe3ac8124a324df4f9d6b` |
| 10 | 16:20:20.909 | LAUNCH / VERIFIED | actual roster reconciled |
| 11 | 16:20:21.002 | NORMALIZE / VERIFIED | m5 return `d78321ef565ba81b7c7945d0d28835e9d61b2d36ed6a713a8322ab9ffac90ea7` |
| 12 | 16:22:44.467 | LAUNCH / VERIFIED | actual roster reconciled |
| 13 | 16:22:44.579 | NORMALIZE / VERIFIED | m2 return `42bcb3f31133497f26e861905b807aeec5fcb266098b149dbe607022d19b22f7` |
| 14 | 16:22:44.674 | LAUNCH / VERIFIED | actual roster reconciled |
| 15 | 16:22:44.788 | NORMALIZE / VERIFIED | m3 return `3c636b40ab3b95d85cbf21865bd78411037680a5f2b6bb83f8572d01ce0d2ac8` |
| 16 | 16:26:28.618 | LAUNCH / VERIFIED | actual roster reconciled |
| 17 | 16:26:28.752 | NORMALIZE / VERIFIED | m1 return `ff62c25f768f3154bb642ab961bc348392b6195d4c4324f045a918b58c5e1c2d` |

Every state above is explicitly `lead_observed / VERIFIED` for that operational stage only. Monitor replay used `adapter_v2.GateLog.verify` (adapter SHA-256 `bc58c3812c44a53edb156fcb0ecd66b75d76a1670e1c641acf86e83c462a876b`, schema `a34ad6e5e3a001155abb45b187ecb30fb31926b931d2bda6545d3dfaf0b3ba90`, wire implementation `ec6b95aca8c90eefec8b4919041c07f2e2296a7348787520e8e4a95fee3520b2`). It passed the 17-event log at 17:13:32.837Z and again at closing. Independent sorted-key/compact-JSON/LF hash replay also passed every event, with contiguous sequences, predecessor links, nondecreasing times, and matching head/log bytes.

## 4. Independent-precheck and report chronology

Shadow phase ordering is supported by complementary evidence:

- `independent_precheck.py` mtime 16:08:24.479Z, report mtime 16:09:03.521Z;
- precheck outputs and `SHA256SUMS.precheck` mtimes 16:09:14.645–.666Z;
- the transcript places primary inventory/read operations only after precheck execution, report creation, hashing, and a board post;
- first retained primary snapshot mtimes are 16:10:33.956–.962Z;
- the shadow host submission was present by monitor scan 16:22:20.087Z (line 120 in the hashed shadow transcript).

This establishes observable operation order, not semantic independence or a verified fresh-context boundary. The shadow report is `.ultramath/smx7qun9q/m1/shadow_report.md`, SHA-256 `ba80a3feef776e66891ab22598441ef297df9ea091b9f8d09c7c1e9eb4272a5b`; its final 58-entry manifest is `5058dcd545c25e1f57da718f70db42c6b73edd90c86868f353ce263ee2650348`.

Lead-recorded primary report observation and normalization chronology:

| Member | Receipt `observed_at_ms` in UTC | `wall_ms` | Raw report SHA-256 | Normalize event |
|---|---|---:|---|---:|
| m1 | 16:23:20.369 | 1228381 | `f83fc340d30e4a06a8745a59b5ae3ec7fb547232c267fefd8f84e5ab4a7121ae` | 17 |
| m2 | 16:17:52.965 | 900977 | `d69b9d17bef550654b4666a83b7acdd856c041f1afcf45531d7d9513386e4096` | 13 |
| m3 | 16:19:46.825 | 1014837 | `b10fb55c4804ec2d23dc70b51a1e476af9d0e895b0ef769438527ac78793c97c` | 15 |
| m4 | 16:16:36.682 | 824694 | `8dcc80de0ce71f1e376090132a8a43323d6b3b65d07b0908f7f983f0301e8beb` | 9 |
| m5 | 16:16:26.423 | 814435 | `64376b9470dbe5ebca67827d23db1e804b709932d236aec708b73e9a8ca9ea59` | 11 |
| m6 | 16:16:15.642 | 803654 | `488a7c9d25ec04a9b40e52d903c5595f63f00b2954c5237ab7d31450302fd3b5` | 7 |

All host submissions were observed by 16:23:38.055Z. Transcript receipts alone do not supply exact host submit timestamps; the table therefore uses the lead's receipt times and does not invent millisecond host times.

## 5. Candidate and retained-check custody

Primary originals under `.ultramath/smx7qu942/`; lead copies under `results/erdos398/round-04-uniform-coverage/candidates/`:

| Member | Main proof hash | Exact-control script hash | Final original stdout hash | Original manifest hash / result |
|---|---|---|---|---|
| m1 | `5318c7ed7290a5c50d9f8efceac6d266059ce98ae06f6c596725498a54186693` | `0edc206c111d308851343b6befa90a4cbba203cd5addc37ee7203afab229717e` | `bda5dcf8a0846fccb95b23e7d0edf2e3c772b7786bf941f71e0eb826442fb343` | `67679aab945f193cc73d07343df186d60ff04c31a75ea4a0a47c1b254c85b17b`; 10/10 |
| m2 | `729e40af0c53c7ad6c604c1052dad0a73f4c7455e77cf79f6e05c74911c1873b` | `1e774ef86caf3bd102721536a1db1edd2d8a0d28134e06c4bd994e57f2b276ef` | `da85e0cc26bf6d6f6ce3cb163e46ee1869aeaf954d0d692add1616fe7bf0f91d` | `7331ea306b73e1e38094473b71ec821518be2e24b4bbf0a6317e83ed2597f945`; 26/26 |
| m3 | `f6056a5055f2d33e295c80453a2f65132e084c2af02cc19da9e47090b3377759` | `616181e3d9185eab6c723f4bd2b2acee33e748085a2ec4299c8aafdea862ea6f` | `305db522c679edb095bc827abdb1edb1712a5bc6c1f71510da79c1ed9109c291` | `620b6bd2fbc6a0ce57186dfa181bddb3beae3735e7d06c7b55a6cb580448f765`; 5/5 |
| m4 | `4612472bb7a12571989538ffd767e87e44c08473504f776100cb61fe887d6c58` | `7342039613468542930b0e7aba0c738c8ada1fb2a78a7f4fc8995c6d82b3c0c9` | `c7f77135997bb7496a1a884061a0418aafd3c50ca16d335a760fa9aeb7dcef50` | `824de8118fa3cc115431124afe984719e755edfee0f81e60e774a5b4b65b72ee`; 6/6 |
| m5 | `57d0801eaf450b3729195a31cd7884b89c54cc927367abe86feda04388be5008` | `6dc3e790d14e5bb5a5645036c6629a89901b52eeb8b8e5c3fe2008bd4c2f0ae7` | `1f1d685228212781d41d5979fab17099e92f7c77e4b9902b45f465edc890f3b1` | `35ad5d6a38d87fab031e8ea6f0df235c01faf07b4cfc66b7a987ce10b10f7e5e`; 5/5 |
| m6 | `8f42a27b9fcc7e812077d771a22a59a5e08f1643beba0e105f995fbf0c6190fd` | `0e9da0ab6117c1f2c084fdb0ab249ed55f5a478c9edb493eb38f660a08d6b79e` | `00449eb7642d5acffe1b848092df060da3e16325bde09146c5f4c9c3383b0de8` | `a1e57c82bbb7c040bbe0a78c8c7f14223c29c899a3c75fbc32fbbea40d71bde5`; 8/8 |

At 17:13:32.957Z the monitor rechecked that, for each primary, `raw-submission.txt` equals host report UTF-8 plus exactly one LF; normalized summary equals the host report; receipt raw-report and return hashes match retained files; and every normalized artifact hash matches the original member bytes. All six checks passed in `checks/report-custody-late.json` and again in `checks/report-custody-final.json` at closing.

The final top-level `return.json` is m1 because it was the last normalization, not because the gate log selected or qualified m1. Candidate-specific `return.json`/`receipt.json` files preserve all six returns. Shadow selected m5 for its strongest-review route; there is no observed lead `REVIEW` selecting or qualifying a candidate.

Lead-retained replay status: m1 exact and numeric replays exited 0 with outputs matching originals; m2/m3/m5/m6 author replays matched final stdout; m4 raw replay stdout differs because of timing (`0bc0eb05…` versus original `c7f77135…`), while retained non-timing projections are byte-identical (`010af816…` each). Shadow precheck, m3/m4/m5 replay and independent audit logs all have recorded exit 0. m2 source-check files, m4 source hashes, m6 failed logs, and shadow audit/snapshot files remain in their original roots.

Monitor controls actually executed:

1. Shadow precheck manifest passed; exact replay at 16:13:05.835–.858Z exited 0 and reproduced stdout, stderr, and exit-code bytes. Script hash `15a33f34d693afd363f7206e84d65dc0d670c2f02ec5f5fa6b7f3f88050b0b1c`; stdout `a5b8413211c7316b9c6ea80f158777d2c93d1fe146efedba48fd24bdff47894a`.
2. Corrected lead-written m6 control replay at 16:27:23.527Z exited 0 and exactly reproduced all retained streams/status. Script `bc8b6e6def7fedf61226fac226da64047a28e6828ce278048d4a069be50b64f4`; stdout `9ed9c16d1b9d3318694cef9fbe11dcea0d98747e6c286f7e6235f2a64fac6e9e`.
3. Original and lead-copy manifest comparisons, raw-report/receipt checks, and gate-log replays described above. No unrun check is reported as run, and no execution check is promoted to proof of its claimed asymptotic interpretation.

## 6. Operational discrepancies, drift, and unresolved states

1. **Swarm-count field needs lead interpretation.** `schedule-v1.json` has `limits.max_swarms: 1`; requested and actual role rosters contain primary, shadow, and monitor swarms sharing one declared attempt. The runbook explicitly supports these roles sharing an attempt, and total actual members equal the cap eight. The monitor records rather than resolves the literal field mismatch; it does not infer an extra attempt or unauthorized launch.
2. **Status lag.** Final roster primary statuses are `SUBMITTED`, but shadow remained `RUNNING` after its host `submitted:true` receipt; monitor is `RUNNING` until this submission. These labels are not current terminal state or liveness evidence.
3. **Lead copies are not all standalone against full author manifests.** In the closing check, lead-copy matches were m1 9/10 (missing `source-inputs.sha256`), m2 5/26, m3 5/5, m4 5/6 (missing `source-input-hashes.txt`), m5 5/5, m6 5/8 (three failed-run logs omitted), shadow 10/58 (audits/snapshots omitted). There were no hash mismatches among entries present, and every original manifest passed completely. Exact absence lists are in `checks/candidate-manifests-final.json`.
4. **Primary drift is preserved, not hidden.** Shadow reviewed m5 proof `a02a1f5694c3cf89f0ddf6cb62d1d1b9a35f0d08b350728ef560d0a274440426`; normalized m5 is `57d0801e…`. Shadow retained the snapshot and inspected the entire one-line correction, reporting selected Theorem 2/source-map findings unchanged. This is semantic drift review, but selected snapshot and normalized bytes remain distinct and require explicit final-byte binding by the lead. Shadow's m3 replay used script `bf1a4520…`; normalized m3 uses `616181e3…`. Early m4 `mod_explore.*` files were removed/replaced in the live root but survive byte-identically in shadow `primary_snapshot_m4/`.
5. **Failed lead control lacks frozen failed script bytes.** m6 lead controls failed at 16:17:14.946Z, then the corrected script passed at 16:17:23.953Z. Failed stdout/stderr/exit files survive, but the pre-correction script was overwritten at the same path and is not separately retained; its failed traceback does not match current line 42. Only the final corrected control was exactly replayable by this monitor.
6. **Post-normalization gates absent.** There is no lead verification manifest, non-author lead review, qualification decision, dry-run/application, terminal review, or close record in the observed lead directory. Author replay is not independent semantic checking. The shadow review is member evidence, not lead qualification. No mathematical approval should be inferred from `NORMALIZE / VERIFIED`.
7. **Scope remains short of demonstrated card closure.** Members report scoped bounds, no-go calculations, and relaxed countermodels; no report claims uniform cofactor coverage or Brocard finiteness. m5 reports a Pell/kernel asymptotic but explicitly no global $n$-bound or fixed-$k/r$ coverage; shadow leaves its possible “new global Archimedean bound” qualification to the lead. This monitor did not independently judge novelty or full semantic validity.
8. **Unobserved internals remain unverified.** Direct provider receipts/host budgets, actual model execution, precise host submit times, per-member step consumption, fresh-context isolation, and exclusive process liveness were not available independently. No Lean proof was produced or checked in this record. The monitor did not rerun every computational control and did not validate all external literature hypotheses.

## 7. Closing observation and monitor artifacts

Every hashed lead/primary/shadow file at closing was byte-identical to the 16:27:00.641Z scan. The gate and candidate states above are therefore the full observed state through 17:24:01.015Z.

Separate monitor failure: the first closing shell wrapper used an erroneous `python3 monitor_scan_rc=$?` token and a later bad parameter expansion, so that wrapper returned exit 1 after the actual scan/check commands had produced their outputs. This is retained in `checks/closing-wrapper.failed-01.txt`. A corrected status pass at 17:24:20.050Z (`checks/closing-final-status.json`) confirmed gate replay exit 0/PASS, all six raw-report/receipt checks true, all normalized original-artifact hashes true, and every original manifest complete. No cohort check was recategorized by the wrapper error.

Final observed scope had 134 lead files (including campaign/configuration), 78 primary-root files including six transcripts, and 60 shadow-root files including its transcript. This count is an inventory description, not a completeness certificate. The record remains open at post-normalization gates as of the closing scan.

Monitor artifacts, all under `.ultramath/smx7quxpi/m1/`:

- `closing-report.md` — this report;
- `monitor-log.md` — incremental timestamped observations;
- `observations/` — labelled JSON snapshots, with final pointer `latest-observation.json`;
- `monitor_scan.py`, `check_gate_log.py`, `check_candidate_manifests.py`, `check_report_custody.py` — retained methods;
- `checks/` — raw stdout/stderr/exit/status and JSON results for gate, manifest, report-custody, shadow-precheck, and m6-control checks;
- `SHA256SUMS.txt` — final manifest of every monitor artifact other than the manifest itself, using project-relative paths. The manifest is excluded to avoid self-reference.

Closing snapshot: `.ultramath/smx7quxpi/m1/observations/scan-1796318641015-closing.json`; snapshot SHA-256 `bb745c145c8652090575fcfc168dfc4cf22f82fff52f9646978d7c257f5e598a`. The hashes in that snapshot cover every observed lead/primary/shadow file at closing, including complete transcripts and source files not individually tabulated here. This closing report supplies observation and custody evidence only and makes no admission, release, or qualification decision.
