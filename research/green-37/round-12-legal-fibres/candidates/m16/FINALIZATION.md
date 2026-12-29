# Finalization and self-hash boundary

The exact final direct command is:

```bash
cd .ultramath/smy8hzmhr/m16
./finalize.sh
```

`finalize.sh` performs the following in order, stopping on any failure:

1. Checks the existing append-only command log.
2. Runs `monitor.py snapshot`, preserving the previous four reports under `snapshot-history/NNNN/` before writing current source results.
3. Refreshes deterministic roster reconciliation and writes current `artifact-validation.json`.
4. Runs all hostile fixture tests.
5. Builds and immediately checks `SHA256SUMS`.
6. Runs the complete fixed `replay.sh`, including exact artifact coverage.
7. Rechecks the command log and artifact manifest, then prints SHA-256 for `SHA256SUMS` and the principal custody artifacts.

The final direct command is deliberately **not** appended to `commands.jsonl`: doing so after `SHA256SUMS` was built would change a hashed file and create a recursive finalization problem. Its actual exit status, output and final hashes are recorded in the m16 submission report and chat response. Every earlier shell command remains in `commands.jsonl`; the final script also prints a fresh command-log integrity result before any manifest is built.

No file is written after the final `sha256sum` readout. Temporary summaries under `.scratch/finalize` and `.scratch/replay` are excluded from the artifact manifest and removed by traps. `SHA256SUMS` excludes only itself, `.scratch/`, `__pycache__/`, and `.pyc` files; there is no detached unhashed final-receipt artifact.

A passing result establishes custody and replay consistency only. It is not mathematical admission, independent mathematical review, normalization, release, owner acceptance, or Green-37 closure.
