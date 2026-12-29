# Lead custody replay note

The submitted 362-entry `SHA256SUMS` (cc8bff80...4cc4) verifies. The first
attempt to run `replay.sh` in a separate scratch directory was refused by the
monitor's intentional root guard and is preserved as
`verification-root-guard.out/.err`; the monitor source was not edited.

The documented in-place `replay.sh` then passed all 8 source gates, the 413/413
Round-11 manifest, 7 roster records, 70 command records, 362 UTF-8 files,
86 JSON files, 84 JSONL records, and all 14 hostile tests. A direct
`finalize.sh` also exited 0 and added `snapshot-history/0003`; the updated
artifact count is 367 with 89 JSON files, and its manifest is preserved
separately as `verification-finalize-SHA256SUMS` (e279b8e1...5133). The
unittest diagnostics on stderr are expected test output. Acceptance is for
custody only, with no other-member mathematical replay or admission.
