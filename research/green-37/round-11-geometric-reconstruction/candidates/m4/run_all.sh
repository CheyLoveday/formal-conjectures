#!/usr/bin/env bash
# Exact replay of every check reported in CHECKS.md.  No network, no writes
# outside the m4 directory.  Exit status is nonzero iff any checker fails.
set -u
cd "$(dirname "$0")"
status=0
run() {
  name="$1"; shift
  echo "=== RUN $name: $* ==="
  "$@" > "${name}.out" 2> "${name}.err"
  rc=$?
  echo "exit=$rc stderr_bytes=$(wc -c < "${name}.err")"
  if [ "$rc" -ne 0 ]; then status=1; fi
}
run run_checks       python3 run_checks.py
run run_incidence    python3 run_incidence.py
run run_samej        python3 run_samej.py
run verify_artifacts python3 verify_artifacts.py
run verify_board_lemmas python3 verify_board_lemmas.py
run witness_details  python3 witness_details.py
run minimal_search   python3 minimal_search.py
sha256sum oracle.py checks.py incidence.py run_checks.py run_incidence.py \
  run_samej.py verify_artifacts.py verify_board_lemmas.py witness_details.py \
  minimal_search.py \
  run_checks.out run_incidence.out run_samej.out verify_artifacts.out \
  verify_board_lemmas.out witness_details.out minimal_search.out > SHA256SUMS.txt
echo "=== FINAL STATUS: $status ==="
exit "$status"
