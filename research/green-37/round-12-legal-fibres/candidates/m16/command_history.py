"""Initial exact shell commands for command_log.py; raw triple-single quotes preserve bytes."""
from __future__ import annotations
from typing import Any
import monitor as mon


def h(command: str, exit_code: int, *, note: str = "", artifacts: list[str] | None = None,
      capture: str = "NOT_RETAINED", observed_utc: str | None = None) -> dict[str, Any]:
    roles = {"combined": "MANUALLY_COPIED_COMBINED_TOOL_RETURN", "stdout": "REDIRECTED_STDOUT", "stderr": "REDIRECTED_STDERR"}
    rows = []
    for item in artifacts or []:
        role, path = item.split(":", 1)
        rows.append({"path": path, "role": roles[role]})
    return {
        "command": command, "argv": None, "cwd": str(mon.MEMBER_REL),
        "exit_code": exit_code, "status": "PASS" if exit_code == 0 else "FAIL",
        "timed_out": False, "note": note, "artifacts": rows,
        "output_capture": capture, "observed_utc": observed_utc,
        "recorder": "INITIAL_RECONSTRUCTION_FROM_TOOL_RETURNS",
    }


HISTORY = [
    h(r'''pwd && printf '\nTop-level entries:\n' && ls -la && printf '\nRelevant files from project root:\n' && rg --files /workspace/nucleus/work/projects/*/repo/research/green-37 2>/dev/null | rg 'round-1[12]|README|FRONTIER|THEOREMS|NEXT_ROUND|CORRECTION' | head -200''', 0),
    h(r'''sha256sum research/green-37/round-12-legal-fibres/brief.md research/green-37/round-12-legal-fibres/campaign/statement.md research/green-37/round-12-legal-fibres/campaign/research-notes.md research/green-37/round-12-legal-fibres/campaign/dependency-map.json research/green-37/round-12-legal-fibres/schedule-v1.json research/green-37/round-12-legal-fibres/events.jsonl research/green-37/round-11-geometric-reconstruction/README.md research/green-37/round-11-geometric-reconstruction/FRONTIER.md research/green-37/round-11-geometric-reconstruction/THEOREMS.md research/green-37/round-11-geometric-reconstruction/NEXT_ROUND.md research/green-37/round-11-geometric-reconstruction/issues/01-lead-review-corrections/README.md''', 1,
      note='All paths unresolved because shell starts in m16; preserved as an initial operational failure.',
      artifacts=['combined:logs/0002-sha256-cwd-failure.combined'], capture='MANUALLY_COPIED_COMBINED_TOOL_RETURN'),
    h(r'''cd ../../.. && sha256sum research/green-37/round-12-legal-fibres/brief.md research/green-37/round-12-legal-fibres/campaign/statement.md research/green-37/round-12-legal-fibres/campaign/research-notes.md research/green-37/round-12-legal-fibres/campaign/dependency-map.json research/green-37/round-12-legal-fibres/schedule-v1.json research/green-37/round-12-legal-fibres/events.jsonl research/green-37/round-11-geometric-reconstruction/README.md research/green-37/round-11-geometric-reconstruction/FRONTIER.md research/green-37/round-11-geometric-reconstruction/THEOREMS.md research/green-37/round-11-geometric-reconstruction/NEXT_ROUND.md research/green-37/round-11-geometric-reconstruction/issues/01-lead-review-corrections/README.md''', 0,
      artifacts=['combined:logs/0003-sha256-corrected.combined'], capture='MANUALLY_COPIED_COMBINED_TOOL_RETURN'),
    h(r'''cd ../../.. && printf 'utc=' && date -u +%Y-%m-%dT%H:%M:%SZ && printf 'root=' && git rev-parse --show-toplevel && printf 'head=' && git rev-parse HEAD && printf '%s\n' 'status:' && git status --short -- research/green-37/round-12-legal-fibres research/green-37/round-11-geometric-reconstruction .ultramath/smy8hzmhr/m16 && printf '%s\n' 'round12 hashes:' && sha256sum research/green-37/round-12-legal-fibres/launch-request.json research/green-37/round-12-legal-fibres/launch-requested.json research/green-37/round-12-legal-fibres/plan.json research/green-37/round-12-legal-fibres/roster-v2.json research/green-37/round-12-legal-fibres/head.json research/green-37/round-12-legal-fibres/campaign/Mathfile.yaml''', 0,
      artifacts=['combined:logs/0004-git-root.combined'], capture='MANUALLY_COPIED_COMBINED_TOOL_RETURN', observed_utc='2026-12-29T09:23:51Z'),
    h(r'''cd ../../.. && rg -n "event_hash|log_sha256|previous_event_hash|context_sha256" results/snakemath-ultramath/harness_v2.py results/snakemath-ultramath/adapter_v2.py research/green-37/round-12-legal-fibres/scripts/prepare_launch.py | head -120''', 0),
    h(r'''cd ../../.. && rg -n -A 18 -B 3 '^def (encode|sha256)|^    def verify|^def verify' results/snakemath-ultramath/adapter_v2.py | head -160 && sed -n '590,635p' results/snakemath-ultramath/adapter_v2.py''', 0),
    h(r'''cd ../../.. && rg -n "^(from|import) |def encode|def sha256|encode =|sha256 =" results/snakemath-ultramath/adapter_v2.py | head -60 && rg -n -A 8 -B 2 '^def (encode|sha256|decode)' results/snakemath-ultramath/adapter.py''', 1,
      note='Second rg found no matching definition in adapter.py; first rg output was returned but not retained as a file.'),
    h("cd ../../.. && python3 -c 'import snakemath.core.wire as w; print(w.__file__)'", 1,      note='System python3 lacks snakemath; no dependency installation performed.',
      artifacts=['combined:logs/0008-python-import-failure.combined'], capture='MANUALLY_COPIED_COMBINED_TOOL_RETURN'),
    h(r'''cd ../../.. && python3 - <<'PY'
import hashlib, json
from pathlib import Path
p=Path('research/green-37/round-12-legal-fibres/events.jsonl')
e=json.loads(p.read_text())
target=e['event_hash']
c={k:v for k,v in e.items() if k!='event_hash'}
for sort in (True,False):
  for ascii_ in (True,False):
    for sep in (None,(',',':'),(', ',': ')):
      for newline in (False,True):
        kw={'sort_keys':sort,'ensure_ascii':ascii_}
        if sep is not None: kw['separators']=sep
        b=json.dumps(c,**kw).encode()+ (b'\n' if newline else b'')
        if hashlib.sha256(b).hexdigest()==target:
          print('MATCH',sort,ascii_,sep,newline,repr(b[-20:]))
print('target',target)
PY''', 0, note='Encoding hypothesis only; the installed wire.py source was read afterwards.'),
    h(r'''cd ../../.. && if [ -x .research-venv/bin/python ]; then .research-venv/bin/python -c 'import snakemath.core.wire as w; print(w.__file__)'; else printf '%s\n' 'NO_PROJECT_VENV_PYTHON'; fi''', 0),
    h(r'''cd ../../.. && sha256sum research/green-37/round-11-geometric-reconstruction/MANIFEST.sha256 results/snakemath-ultramath/adapter_v2.py .research-venv/lib/python3.12/site-packages/snakemath/core/wire.py && wc -l research/green-37/round-11-geometric-reconstruction/MANIFEST.sha256''', 0),
    h(r'''set +e; PYTHONDONTWRITEBYTECODE=1 python3 monitor.py check > initial-check.out 2> initial-check.err; status=$?; set -e; printf 'exit_code=%s\n' "$status"; printf 'stdout_bytes='; wc -c < initial-check.out; printf 'stderr_bytes='; wc -c < initial-check.err; if [ -s initial-check.err ]; then cat initial-check.err; fi; exit "$status"''', 1,
      note='Initial integrated check: mutable launch files had changed and the draft incorrectly required a top-level plan attempt. Later checks do not erase this failure.',
      artifacts=['stdout:initial-check.out', 'stderr:initial-check.err'], capture='REDIRECTED_OUTPUTS_RETAINED_FINAL_SHELL_SUMMARY_NOT_RETAINED'),
    h(r'''cd ../../.. && printf 'utc=' && date -u +%Y-%m-%dT%H:%M:%SZ && printf '%s\n' 'current round12 files:' && rg --files research/green-37/round-12-legal-fibres | sort && printf '%s\n' 'current key hashes:' && sha256sum research/green-37/round-12-legal-fibres/events.jsonl research/green-37/round-12-legal-fibres/head.json research/green-37/round-12-legal-fibres/roster-v2.json research/green-37/round-12-legal-fibres/plan.json research/green-37/round-12-legal-fibres/launch-requested.json''', 0, observed_utc='2026-12-29T09:26:45Z'),
    h(r'''set -e; current=source-versions/20261229T092645Z; initial=source-versions/initial-observed; mkdir -p "$current" "$initial"; cp -a ../../../research/green-37/round-12-legal-fibres/. "$current"/; head -n 1 "$current/events.jsonl" > "$initial/events.jsonl"; cp "$current/launch-requested.json" "$initial/roster-v2.json"; cp "$current/plan.json" "$initial/plan.json"; printf '%s\n' '{"event_hash":"aa85f3f749499693a4751ff676804646f48d62eb581b4ab8a2841fb10d86e620","log_sha256":"d184b903aea6562397248cdc6cb5b6ab4f7c164863b5581af0ac2d420bc238c5","schema":"snakemath-ultramath/gate-head-v2","sequence":1}' > "$initial/head.json"; sha256sum "$initial/events.jsonl" "$initial/head.json" "$initial/roster-v2.json" "$initial/plan.json" "$current/events.jsonl" "$current/head.json" "$current/roster-v2.json"''', 0,
      artifacts=['combined:logs/0014-source-version-copy.combined'], capture='MANUALLY_COPIED_COMBINED_TOOL_RETURN'),
    h(r'''set +e; PYTHONDONTWRITEBYTECODE=1 python3 monitor.py check > second-check.out 2> second-check.err; status=$?; set -e; printf 'exit_code=%s\n' "$status"; printf 'stdout_bytes='; wc -c < second-check.out; printf 'stderr_bytes='; wc -c < second-check.err; if [ -s second-check.err ]; then cat second-check.err; fi; exit "$status"''', 0,
      artifacts=['stdout:second-check.out', 'stderr:second-check.err'], capture='REDIRECTED_OUTPUTS_RETAINED_FINAL_SHELL_SUMMARY_NOT_RETAINED'),
    h(r'''date -u +%Y-%m-%dT%H:%M:%SZ''', 0, observed_utc='2026-12-29T09:28:16Z'),
    h(r'''mkdir -p board-snapshots && printf '%s\n' '{"board":{"directions":[]},"you":{"direction":null,"member":"m16","model":"mistralai/mistral-5-flash"}}' > board-snapshots/0001-initial-empty.json''', 0, capture='EMPTY_OBSERVED'),
    h(r'''set +e; PYTHONDONTWRITEBYTECODE=1 python3 roster_tool.py build-initial > roster-build.out 2> roster-build.err; status=$?; set -e; printf 'exit_code=%s\n' "$status"; cat roster-build.out; if [ -s roster-build.err ]; then cat roster-build.err; fi; exit "$status"''', 2,
      note='Malformed manually transcribed raw board snapshot; no chronology file was written.',
      artifacts=['stdout:roster-build.out', 'stderr:roster-build.err'], capture='REDIRECTED_OUTPUTS_RETAINED_FINAL_SHELL_SUMMARY_NOT_RETAINED'),
    h(r'''python3 - <<'PY'
from pathlib import Path
import json
p=Path('board-snapshots/0004-20261229T092816Z.json')
s=p.read_text()
print('length',len(s))
print('start',repr(s[:80]))
print('end',repr(s[-180:]))
try:
    json.loads(s)
except json.JSONDecodeError as e:
    print('error',e)
    print('context',repr(s[max(0,e.pos-80):e.pos+80]))
PY''', 0),
    h(r'''python3 - <<'PY'
from pathlib import Path
s=Path('board-snapshots/0004-20261229T092816Z.json').read_text()
print([(c,ord(c)) for c in s[-12:]])
print('newline positions', [i for i,c in enumerate(s) if c=='\n'][-10:])
PY''', 0),
    h(r'''PYTHONDONTWRITEBYTECODE=1 python3 - <<'PY'
from pathlib import Path
import monitor as mon
import roster_tool as roster
p=Path('board-snapshots/0004-20261229T092816Z.json')
value=roster.read_json_path(p)
roster.validate_board(value)
print('valid_board_directions',len(value['board']['directions']))
print('sha256',mon.sha256(p.read_bytes()))
print('bytes',p.stat().st_size)
PY''', 0),
    h(r'''set +e; PYTHONDONTWRITEBYTECODE=1 python3 roster_tool.py build-initial > roster-build-second.out 2> roster-build-second.err; status=$?; set -e; printf 'exit_code=%s\n' "$status"; cat roster-build-second.out; if [ -s roster-build-second.err ]; then cat roster-build-second.err; fi; exit "$status"''', 0,
      artifacts=['stdout:roster-build-second.out', 'stderr:roster-build-second.err'], capture='REDIRECTED_OUTPUTS_RETAINED_FINAL_SHELL_SUMMARY_NOT_RETAINED'),
    h(r'''set +e; PYTHONDONTWRITEBYTECODE=1 python3 roster_tool.py check > roster-check-initial.out 2> roster-check-initial.err; status=$?; set -e; printf 'exit_code=%s\n' "$status"; python3 - <<'PY'
import json
from pathlib import Path
p=Path('roster-check-initial.out')
if p.stat().st_size:
    d=json.loads(p.read_text())
    print(json.dumps({k:d.get(k) for k in ('status','failures','missing_active_members','missing_observed_members','model_mismatches','exact_duplicate_direction_text_groups','chronology_records','latest_event')},indent=2))
PY
if [ -s roster-check-initial.err ]; then cat roster-check-initial.err; fi; exit "$status"''', 0,
      artifacts=['stdout:roster-check-initial.out', 'stderr:roster-check-initial.err'], capture='REDIRECTED_OUTPUTS_RETAINED_FINAL_SHELL_SUMMARY_NOT_RETAINED'),
    h(r'''python3 - <<'PY'
from pathlib import Path
import hashlib
source=Path('board-snapshots/0004-20261229T092816Z.json')
target=Path('board-snapshots/0004-20261229T092816Z.malformed-first.json')
if target.exists():
    raise SystemExit('refusing to overwrite existing failure artifact')
text=source.read_text(encoding='utf-8')
needle='empty pinned adverse regime."}]},"you":'
replacement='empty pinned adverse regime."}],"you":'
if text.count(needle)!=1:
    raise SystemExit('expected snapshot boundary not found exactly once')
raw=text.replace(needle,replacement).encode('utf-8')
target.write_bytes(raw)
for path in (target,source):
    data=path.read_bytes()
    print(hashlib.sha256(data).hexdigest(),len(data),path)
PY''', 0, note='Reconstructed only the malformed transcription for failure custody; this is not raw board evidence.'),
    h(r'''set +e; PYTHONDONTWRITEBYTECODE=1 python3 -m unittest -v test_custody.py > tests-initial.out 2> tests-initial.err; status=$?; set -e; printf 'exit_code=%s\n' "$status"; cat tests-initial.out; cat tests-initial.err; exit "$status"''', 0,
      artifacts=['stdout:tests-initial.out', 'stderr:tests-initial.err'], capture='REDIRECTED_OUTPUTS_RETAINED_FINAL_SHELL_SUMMARY_NOT_RETAINED'),
    h(r'''mkdir -p logs''', 0, capture='EMPTY_OBSERVED'),
    h(r'''set +e; PYTHONDONTWRITEBYTECODE=1 python3 -c 'from pathlib import Path; p=Path("command_log.py"); compile(p.read_bytes(), str(p), "exec")' > command-log-compile.out 2> command-log-compile.err; status=$?; set -e; printf 'exit_code=%s\n' "$status"; cat command-log-compile.out; cat command-log-compile.err; exit "$status"''', 0,
      artifacts=['stdout:command-log-compile.out', 'stderr:command-log-compile.err'], capture='REDIRECTED_OUTPUTS_RETAINED_FINAL_SHELL_SUMMARY_NOT_RETAINED'),
    h(r'''PYTHONDONTWRITEBYTECODE=1 python3 - <<'PY'
import command_log
for i in (0,1,3,11,13,14,17,21,22,24):
    print(i+1,repr(command_log.HISTORY[i]['command'][-160:]))
PY''', 0, note='Exposed unwanted backslashes in the draft history; that draft was not used to build commands.jsonl.'),
    h(r'''PYTHONDONTWRITEBYTECODE=1 python3 - <<'PY'
from pathlib import Path
import os
p=Path('command_log.py')
s=p.read_text(encoding='utf-8')
start=s.index('def h(')
end=s.index('\n\ndef load_records',start)
clean=s[:start]+'from command_history import HISTORY\n'+s[end:]
clean=clean.replace('reconstruct the 26 initial shell records once','reconstruct the initial shell records once')
tmp=Path('command_log.py.cleaned')
try:
    tmp.write_text(clean,encoding='utf-8')
    compile(tmp.read_bytes(),str(tmp),'exec')
    os.replace(tmp,p)
finally:
    if tmp.exists():
        tmp.unlink()
compile(p.read_bytes(),str(p),'exec')
import command_history
print('clean_command_log_bytes',p.stat().st_size)
print('clean_history_records',len(command_history.HISTORY))
PY''', 0, note='Removed the unused malformed draft block through a compiled temporary file and atomic rename.'),
    h(r'''PYTHONDONTWRITEBYTECODE=1 python3 command_log.py build-initial''', 0,
      note='Build record is included only after this exact command succeeds; failure would leave commands.jsonl absent for correction.'),
]
