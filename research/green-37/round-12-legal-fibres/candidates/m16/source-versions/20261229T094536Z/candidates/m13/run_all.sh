#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1

python3 -B oracle.py > oracle_six_line.json 2> oracle_six_line.err
python3 -B controls.py > controls.out 2> controls.err
python3 -B independent_check.py > independent_check.out 2> independent_check.err
python3 -B kernel_replay.py > kernel_replay.out 2> kernel_replay.err
python3 -B verify_artifacts.py > verify_artifacts.out 2> verify_artifacts.err

ARTIFACTS=(
  oracle.py controls.py independent_check.py kernel_replay.py verify_artifacts.py run_all.sh
  REPORT.md DEVELOPMENT.md
  oracle_six_line.json oracle_six_line.err
  controls.json controls.out controls.err
  independent_check.json independent_check.out independent_check.err
  kernel_replay.json kernel_replay.out kernel_replay.err
  source_hashes.json verification.json verify_artifacts.out verify_artifacts.err
)
sha256sum "${ARTIFACTS[@]}" > SHA256SUMS
sha256sum -c SHA256SUMS > sha256_check.out
