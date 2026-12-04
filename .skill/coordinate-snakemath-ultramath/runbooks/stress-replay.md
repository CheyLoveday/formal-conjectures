# Stress and replay runbook

Use each adverse case with a valid nearby positive case and a no-effect observation at the enforcing boundary. Tests may use controlled fixtures; live launch/model evidence must not be inferred from a mock.

| Case | Expected rejection/handling | Evidence to retain |
| --- | --- | --- |
| Missing requested member/minute/steps/model | Requested-only check fails before any lifecycle call | Denied event and zero launch/apply spy calls |
| Requested 2/25/40, actual 8/360/100/default model | Actual reconciliation fails; lead stops unintended cohort | Requested and actual values, stop evidence, no normalization |
| Duplicate active primary or `UNKNOWN` external liveness | Fail before new work, resume/reconcile only | Actual external roster and no new assignment |
| Stale checkpoint while campaign ID stays fixed | Launch and ingestion fail current/freshness checks | Persisted and fresh plans, no applied write |
| Identical proof in wrong/missing member root | Root binding fails despite valid artifact hashes | Both roots and identical proof hashes |
| `pending-direction` or empty direction before normalization | Deny within roster reconciliation; no provisional receipt | Roster history and pending member, valid later registered direction |
| Symlinked root/raw report | Reject aliases before checking resolved paths | Deny record; valid direct path still passes |
| Crafted heading/fence/instruction in source | Only encoded data exists in the brief | Exact source hash and task inactivity; no agent compliance claim |
| Artifact too large individually/aggregate/provenance | Deterministic pre-read/final-size failure | Limits and no truncated artifact accepted as proof |
| Long verifier exception | Original remains fatal, bounded denial is logged | Original exception text plus `error_truncated: true` |
| Reviewer is author or check missing/failed/stale/partial | No qualified review | Targeted return, derivation IDs and actual logs/outcomes |
| Crafted replay rows that differ from authority | Never `IDEMPOTENT_RECORDED` | Fresh history vs supplied rows and denial |
| Command argv contains empty argument | Preserve legal argv exactly | CWD, exit code, raw stdout/stderr files and hashes |
| Unknown card or bad sidecar JSON | CLI exits with bounded denial, no crash traceback | Error stream, DENIED event and absence of output |
| First candidate fails, later candidate passes | Preserve failed build before checking final bytes | Both timestamps/hashes; no retroactive upgrade |
| Monitor/shadow gets `permission_denied` | Denied action remains a process finding, not successful write | Actual denied path and nonexistence check |

## Replay closure

Run one legitimate proof and one legitimate zero-derivation counterexample only within the supported strict lane. Record actual dry-run/application and fresh-history idempotent verification separately. Preserve `native_assurance: NOT_RUN` and controlled admissions explicitly separate from owner acceptance.

Test only the selected harness entrypoints with actual exit/output evidence. A static renderer or hash relationship alone does not establish mathematical correctness, reviewer independence, production resource compliance, host denials coverage or fresh-agent behavior.
