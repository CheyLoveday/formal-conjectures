# Monitor report — ensemble test 01

At the 2026-12-03T07:25:46Z snapshot, the lead-controlled manifest reported VERIFIED for scheduling, both primary candidate reports, lead verification, both accepted shadow checks, SnakeMath dry-run, and application. Its state was `APPLIED_GROUNDED_MONITOR_REVIEW_PENDING`; controlled-fixture admission was GROUNDED, with release and owner acceptance not requested. The monitor itself did not qualify the return.

Observed selected evidence: primary `smx782l1e/m1/mul_add_two.lean` and normalized `selected-proof.lean` were byte-identical, SHA-256 `a2f1b710cf0e2bee516f5855c12fc2c90735c06082b02cc3eca2cffa44572f9f`. Lead and two shadow replays reported exit 0 and no axioms for this selected source. Normalized return SHA-256 was `d8e12e2166ddddc4df3e6b9643ab349103fe80669e4c4109d55d14c91a9bfb51`. `commands.log` reports application/assess/export/verify/status exit 0; final status contains exactly the expected attempt. Full hashes, timestamps and gate transitions are in `monitor-log.md`.

Identity checks observed only the expected attempt, campaign, card and claim revision; no changed theorem statement, duplicate attempt or missing final selected artifact was observed. Packaged proof/report/provenance/verification payloads matched their source bytes/hashes.

Independence limitation: shadow transcript order and distinct prior candidates corroborate own compilation before primary access, but file order and agent assertions do not prove independence. The lead review explicitly retains this process-order limitation. No suspected copying was established. The exact standalone dry-run command was not present in `commands.log`; its VERIFIED state is the manifest's, supported by the recorded dry-run directory/receipt, not a monitor replay.

No unauthorized research-member project-state write was observed in audited commands; lead-phase integration writes were observed. The monitor ran only read-only checks, did not rerun Lean, start agents, edit others' files, or execute SnakeMath ingestion. No policy violation was established; filesystem attribution and transcript completeness remain limitations.
