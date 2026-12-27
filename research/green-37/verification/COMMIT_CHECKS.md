# Pre-commit verification — Green 37 / Davis package

## Scope

Staged paths are restricted to `research/green-37/` and `reproductions/davis-arithmetic-kakeya-strict/`. There are 407 staged files. No canonical `FormalConjectures/` file is staged. Remote `main` was fetched before staging and remained `34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1`, so no rebase was needed.

Ultramath is off. All primary/shadow cohorts are closed and the round-08 monitor ended exhausted; there is no active run to stop.

## Checks

- Link gate: 106 documents, 39 local links, no issues; 79 external links skipped. The frozen raw monitor ledger is excluded and its two relative-link destinations are documented in `round-08-legal-support/candidates/monitor-m1/README.md`.
- Davis checker: fresh `source/gap_check.py` run passed 5,760 cut tests and 1,024 distinct codes. Its bytes match all three programme copies, SHA-256 `542e3eea42981426463969e1d7d5d6de8318053a033f242be43e625a2fcb8bf9`.
- Manifests: all seven round/package manifests passed, plus the round-07 issue-m3 manifest, round-07 verification/shadow hash sets, and the monitor manifests. The issue-m3 entries are repository-root-relative; round/package manifests are package-root-relative.
- Credential-pattern scan: no private-key blocks or common GitHub/OpenAI/Google token patterns matched in the staged scope.
- Canonical target: SHA-256 `e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f`, unchanged and still containing `sorry`.

`git diff --cached --check` reports eight historical whitespace findings: one blank line at EOF and seven trailing-whitespace lines, mostly Markdown hard line breaks in frozen monitor reports. These evidence bytes were intentionally not normalized, avoiding invalidation of their manifests.

No repository-wide Lean build or test suite was run for this documentation/evidence commit. Mathematical scope remains as stated in the round reports; Green 37 is not solved, and no admission or release is claimed.

Unrelated pre-existing dirty/untracked work, `.research-venv/`, and `.scratch/` are not staged.
