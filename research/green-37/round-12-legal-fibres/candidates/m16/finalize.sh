#!/bin/bash
# Direct final m16 custody replay. Intentionally not appended to commands.jsonl;
# FINALIZATION.md and the submission report record this command and its status.
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
scratch=.scratch/finalize
mkdir -p "$scratch"
trap 'rm -f "$scratch"/*; rmdir "$scratch" 2>/dev/null || true' EXIT

python3 command_log.py check > "$scratch/pre-command-log.json"
python3 monitor.py snapshot > "$scratch/snapshot.json"
python3 roster_tool.py check > "$scratch/roster.json"
python3 validate_artifacts.py --write > "$scratch/validation.json"
python3 -m unittest -v test_custody.py
python3 monitor.py make-artifact-manifest > "$scratch/manifest.json"
./replay.sh
python3 command_log.py check > "$scratch/post-command-log.json"
python3 monitor.py check-artifacts > "$scratch/post-artifacts.json"
sha256sum SHA256SUMS commands.jsonl roster-chronology.jsonl check-results.json source-snapshot.json roster-reconciliation.json artifact-validation.json member-artifact-inventory.json supplied-manifest-checks.json
