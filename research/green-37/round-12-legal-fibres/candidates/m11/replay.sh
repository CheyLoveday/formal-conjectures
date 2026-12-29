#!/usr/bin/env bash
# Deterministic replay of the quick checks (P1-P4, E1) and of the per-line diagnostics on the small chains.
set -euo pipefail
cd "$(dirname "$0")"
python3 src/pencil_modification.py all > out/replay_run_all_quick.json 2> out/replay_run_all_quick.err
python3 src/per_line_effect.py varying matched pencil > out/replay_per_line_small.json 2> out/replay_per_line_small.err
cmp out/run_all_quick.json out/replay_run_all_quick.json && echo "run_all_quick: byte-identical replay"
cmp out/per_line_small.json out/replay_per_line_small.json && echo "per_line_small: byte-identical replay"
