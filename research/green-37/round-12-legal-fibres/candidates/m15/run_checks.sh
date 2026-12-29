#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B countercontrol.py > countercontrol.out 2> countercontrol.err
test ! -s countercontrol.err
python3 -B kernel_countercontrol.py > kernel_countercontrol.out 2> kernel_countercontrol.err
test ! -s kernel_countercontrol.err
python3 -B review_m14.py > review_m14.out 2> review_m14.err
test ! -s review_m14.err
printf 'ALL M15 LOCAL CHECKS PASS\n'
