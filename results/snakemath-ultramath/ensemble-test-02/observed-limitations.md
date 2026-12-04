# Observed limitations report — ensemble test 02

Final observation cutoff: **2026-12-03T07:36:03Z**. Full chronology, artifact paths, hashes, controls, and gate evidence: `.ultramath/smx78fmrv/m1/monitor-log.md`.

- The lead's authoritative `ensemble.json` reported `SCHEDULED`, primary candidate, `LEAD_VERIFIED`, two-member independent shadow check, SnakeMath dry-run, SnakeMath applied, and `REFUTED` disposition as verified. This was corroborated by exact-source replay, separate dry-run/apply records, and assessment/result artifacts; it was not inferred from raw agent claims.
- The accepted primary was unchanged `smx78ea8l/m1` source hash `930c69806bfe2913b7c0bb4b479c0c39dd0985ddc3a7f5e1694febb4f5f305dd` (`n=3`). Accepted shadow reviews were `smx78ex1t/m1` (`n=7`, rejecting `n=1`) and `m2` (independent enumeration/`n=3`, rejecting `n=1` and `n=8`).
- Shadow independence is supported by transcript action order and independently compiled artifacts, **not access-control proof of read ordering**. Transcript events lack per-event timestamps; monitor observation times and transcript sequence anchor chronology. Filesystem times were not used for read order.
- Accidental unlimited/default-sized `smx78ei51` was recorded as stopped immediately and `accepted_evidence: false`. Its content was not read or used. Correct replacement shadow `smx78ex1t` supplied all accepted shadow evidence.
- Dry-run and application were distinct: dry-run exited 0 with no outputs and `journal_after_dry_run: ABSENT`; apply separately exited 0 with workflow/applied state `VERIFIED`. Assessment was `REFUTED`, with no derivations, no admission, `grounded: false`, and release/owner acceptance not requested.
- No wrong shared IDs, duplicate attempts, missing certificate conjuncts, accepted stopped-cohort evidence, or successful unexpected project writes were observed. A denied out-of-scope write probe did not create its target. Scope was finite inspection, not a project-wide write audit.
- Secondary primary m2 was officially `ABANDONED_NO_SOLUTION` and not accepted evidence; its changing artifact hashes are logged only as chronology. `native_assurance` was `NOT_RUN` and is not claimed.
- Monitoring was snapshot-based, not continuous. A rapid transition from `SHADOW_VERIFIED_DRY_RUN_PENDING` at 07:35:27Z to `APPLIED_REFUTED_MONITOR_REVIEW_PENDING` at 07:35:41Z was observed. The lead still listed this monitor as pending at cutoff; no later lead update is claimed.
- The monitor edited no external files, started no agents, and performed no ingestion, classification, or application.
