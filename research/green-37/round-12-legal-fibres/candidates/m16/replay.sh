#!/bin/bash
# Fixed m16 custody replay. No command is read from another member's artifact.
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
scratch=.scratch/replay
mkdir -p "$scratch"
trap 'rm -f "$scratch"/*; rmdir "$scratch" 2>/dev/null || true' EXIT

python3 monitor.py check > "$scratch/monitor.json"
python3 -c 'import json,sys; d=json.load(sys.stdin); print("monitor",d["status"],[(x["name"],x["status"]) for x in d["checks"]])' < "$scratch/monitor.json"

python3 roster_tool.py check > "$scratch/roster.json"
python3 -c 'import json,sys; d=json.load(sys.stdin); print("roster",d["status"],"records",d["chronology_records"],"missing_observed",d["missing_observed_members"],"nonactive",[x["direction"] for x in d["nonactive_directions"]])' < "$scratch/roster.json"

python3 command_log.py check > "$scratch/commands.json"
python3 -c 'import json,sys; d=json.load(sys.stdin); print("command_log",d["status"],"records",d["records"],"failed_commands_preserved",d["failed_commands"],"not_retained",d["not_retained_output_records"])' < "$scratch/commands.json"

python3 -m unittest -v test_custody.py
python3 validate_artifacts.py > "$scratch/validation.json"
python3 -c 'import json,sys; d=json.load(sys.stdin); print("artifacts",d["status"],"utf8",d["utf8_files"],"json",d["strict_json_files"],"jsonl",d["strict_jsonl_records"],"commands",d["command_records"],"roster",d["roster_records"])' < "$scratch/validation.json"
python3 monitor.py check-artifacts
printf '%s\n' 'CUSTODY REPLAY PASS — byte/hash/replay evidence only, not mathematical approval'
