# Monitor limitations (living)

- Read-only observation only: no mathematical judgment, independence grant, ingest, admission, release, lifecycle action, campaign, or new swarm.
- Monitor mathematical candidate checks, scoped-negative coverage proofs, Lean compilation, and independent witness factorization: **NOT_RUN**, because no candidate has been observed as of the initial snapshot. Frozen prior claims have not been rerun.
- Shadow independence/precheck ordering: **UNOBSERVED** as of 2026-12-04T21:33:16Z; no saved precheck artifact was present and no primary read was seen in the inspected shadow prefix. This is not a denial that later evidence may exist.
- Process observation uses visible `/proc` command lines at isolated times. Absence of an R1-primary process is not proof of global inactivity.
- Transcript records lack per-record UTC timestamps. Ordering and file mtimes are retained; monitor observation time is only a later bound.
- Multi-source snapshots are not globally atomic. Per-file pre/post stat and byte hashes are retained; any parse error, non-newline ending, or unstable read will be listed explicitly.
- Snapshot copies are capped at 20 MiB per file. Larger files, symlinks, read errors, or missing roots would be recorded in the manifest rather than silently repaired. No such primary/shadow artifact case occurred initially.
- The lead roster remained `pending-direction` and declared three external ACTIVE slots at initial capture; actual registration and process observations are logged separately.

Update 21:37:52Z: shadow save/hash-before-primary-read ordering is now OBSERVED as detailed in `monitor-log.md`; this is not an independence grant. Primary m1 has an executed control log; the monitor has NOT_RUN its replay. Primary m2's sixth-power near miss remains board-only at this poll, and m3 has no retained new-mechanism artifact. No complete candidate or scoped negative has been observed.

Update 21:56:18Z: primary m1/m2/m3 submitted; shadow did not submit and its process ended after 100 assistant records. Exit cause is UNOBSERVED (step-cap-compatible only). Shadow's final files and replay are retained, but its replay wrapper returned 1 and its after-hash step did not execute. The monitor independently rechecked hash custody only in `custody-checks.log`; this is not mathematical verification. Historical shadow manifests do not cover its later final edits; exact current mismatches are logged. No lead event after sequence 4 or current roster reconciliation was observed.
