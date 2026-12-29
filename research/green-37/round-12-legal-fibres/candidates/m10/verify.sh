#!/usr/bin/env bash
# Replay of the m10 controls. Exit 0 iff both scripts rerun cleanly and reproduce the preserved stdout.
set -u
cd "$(dirname "$0")"
mkdir -p .scratch/replay
python3 controls.py > .scratch/replay/controls.out 2> .scratch/replay/controls.err; c1=$?
python3 thresholds.py > .scratch/replay/thresholds.out 2> .scratch/replay/thresholds.err; c2=$?
ok=1
[ $c1 -eq 0 ] || { echo "controls.py exit $c1"; ok=0; }
[ $c2 -eq 0 ] || { echo "thresholds.py exit $c2"; ok=0; }
[ -s .scratch/replay/controls.err ] && { echo "controls stderr nonempty"; ok=0; }
[ -s .scratch/replay/thresholds.err ] && { echo "thresholds stderr nonempty"; ok=0; }
cmp -s .scratch/replay/controls.out controls.out && echo "controls.out reproduced byte-identically" || { echo "controls.out differs"; ok=0; }
cmp -s .scratch/replay/thresholds.out thresholds.out && echo "thresholds.out reproduced byte-identically" || { echo "thresholds.out differs"; ok=0; }
grep -q ALL_CHECKS_PASS controls.out && grep -q ALL_THRESHOLDS_PASS thresholds.out && echo "PASS markers present" || { echo "PASS marker missing"; ok=0; }
python3 - <<'PY'
import json,sys
d=json.load(open('controls.json')); sys.exit(0 if d['all_pass'] else 1)
PY
[ $? -eq 0 ] && echo "controls.json all_pass=true" || { echo "controls.json all_pass=false"; ok=0; }
sha256sum THEOREM.md README.md controls.py thresholds.py controls.out controls.json thresholds.out verify.sh
[ $ok -eq 1 ] && echo "REPLAY_CLEAN" || echo "REPLAY_FAILED"
exit $((1-ok))
