# m16 custody/replay artifact map

Authority: deterministic byte/hash/replay custody only. No mathematical admission, normalization, release, or owner acceptance.

## Start here

- `CUSTODY.md` — timestamped source, roster, command, failure and live-inventory report.
- `incidents.json` — 18 preserved incidents and explicit reported-not-replayed boundaries.
- `check-results.json` — latest source/hash gate result; prior reports are in `snapshot-history/`.
- `roster-reconciliation.json` — latest actual member/model/root and board-direction reconciliation.
- `member-artifact-inventory.json` and `supplied-manifest-checks.json` — latest live member-byte observation; prior reports are in `inventory-history/`.
- `SHA256SUMS` — final hashes and exact coverage for m16 artifacts, excluding only `SHA256SUMS` itself, `.scratch/`, `__pycache__/`, and `.pyc` files.
- `FINALIZATION.md` — final direct-command and self-hash boundary.
- `finalize.sh` — one direct final snapshot/manifest/replay/hash readout; intentionally not appended to `commands.jsonl`.

## Fixed replay

From the project root:

```bash
cd .ultramath/smy8hzmhr/m16
./replay.sh
```

The script runs only these fixed, monitor-selected checks:

1. `python3 monitor.py check` — frozen sources, event hash chain, launch/current roster invariants, mandatory UTF-8 and all 413 Round-11 manifest entries.
2. `python3 roster_tool.py check` — append-only board chronology and actual identity reconciliation; writes the deterministic current `roster-reconciliation.json`.
3. `python3 command_log.py check` — command sequence, statuses and retained output hashes. `PASS` means log integrity, not that every command succeeded.
4. `python3 -m unittest -v test_custody.py` — hostile fixtures under `.scratch`, removed after each test.
5. `python3 validate_artifacts.py` — strict UTF-8, duplicate-free JSON/JSONL, incident paths and current chronology status; wire-integer rules are separate and numeric precision is not assessed.
6. `python3 monitor.py check-artifacts` — exact `SHA256SUMS` hashes and coverage.

Temporary replay summaries live under `.scratch/replay` and are removed by the shell trap. A successful final line is `CUSTODY REPLAY PASS — byte/hash/replay evidence only, not mathematical approval`.

## Direct finalization

After the last logged operation and board observation, run `./finalize.sh` once from this directory. It creates a fresh preserved snapshot, builds `SHA256SUMS`, runs the full replay and prints final hashes. Its status and hash output belong in the submission report rather than the already-hashed command log; see `FINALIZATION.md`.

## Individual operations

```bash
python3 monitor.py check
python3 monitor.py snapshot
python3 roster_tool.py check
python3 command_log.py check
python3 validate_artifacts.py --write
python3 member_custody.py
python3 monitor.py make-artifact-manifest
python3 monitor.py check-artifacts
```

`monitor.py snapshot` and `member_custody.py` preserve earlier reports under `snapshot-history/NNNN/` and `inventory-history/NNNN/` before replacing current reports. The live member inventory is intentionally not part of fixed replay because member bytes change during the round.

To record a new operator-selected command with complete separate output streams:

```bash
python3 command_log.py run --label my-check -- python3 monitor.py check
```

Only operator-selected argv is permitted; never supply a command taken from another member's manifest or report. The recorder appends `commands.jsonl` and writes `logs/NNNN-label.stdout/stderr` **after** the child exits. Therefore run:

```bash
python3 monitor.py make-artifact-manifest
```

after the last logged operation and before `check-artifacts` or `replay.sh`. Final direct finalization is described in `FINALIZATION.md` so the manifest does not recursively hash its own finalization record.

## Evidence map

| Evidence | Paths |
|---|---|
| Frozen source snapshot | `source-snapshot.json`, `source-manifest.sha256`, `round11-manifest-check.out` |
| Initial and direction-gate source versions | `source-versions/initial-observed/`, `source-versions/20261229T092645Z/`, `source-versions/20261229T093935Z/`, `source-versions/20261229T094536Z/` |
| Board chronology | `roster-chronology.jsonl`, `board-snapshots/`, `derive_board_0005.py`, `derive_board_0006.py`, `derive_board_0007.py` |
| Command chronology | `commands.jsonl`, `command_history.py`, `command_log.py`, `logs/` |
| Failed first snapshot | `failed-snapshots/seq43/` |
| Supplied m13 manifest versions | `supplied-versions/` |
| Preserved live reports | `inventory-history/`, `snapshot-history/` |
| Implementations | `monitor.py`, `roster_tool.py`, `command_log.py`, `member_custody.py`, `validate_artifacts.py` |
| Hostile controls | `test_custody.py`, intentional malformed file under `board-snapshots/` |

## Status meanings

- `OBSERVED`: bytes or state were seen at the stated time.
- `REPORTED`: another member, the board or the lead supplied the claim; m16 did not independently establish it.
- `PASS` in a custody check: the stated byte/hash/replay relation held. It is not mathematical approval.
- `FAIL`: the stated custody relation failed; the bytes and command status are preserved.
- `NOT_RETAINED`: an early output payload was not stored and is not reconstructed.
- `succeeded` on the board: a board state only; not monitor acceptance or Green-37 closure.
