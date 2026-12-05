#!/usr/bin/env bash
set -euo pipefail

python3 check_bridge.py > check_bridge.stdout.txt 2> check_bridge.stderr.txt
test ! -s check_bridge.stderr.txt
rg -q '^ALL_ASSERTIONS_PASSED$' check_bridge.stdout.txt

gp -q factor_checks.gp > factor_checks.stdout.txt 2> factor_checks.stderr.txt
test ! -s factor_checks.stderr.txt
rg -q '^PARI_INDEPENDENT_FACTOR_CHECKS_PASSED$' factor_checks.stdout.txt

lean PellNormBridge.lean > PellNormBridge.stdout.txt 2> PellNormBridge.stderr.txt
test ! -s PellNormBridge.stderr.txt
! rg -n '\bsorry\b|\badmit\b' PellNormBridge.lean
rg -q "SixthGaussianPell.pell_six.*depends on axioms" PellNormBridge.stdout.txt

printf '%s\n' 'PYTHON transport/factor/controls: PASS' \
  'PARI independent factors/gcds: PASS (empty stderr)' \
  'LEAN algebraic bridge: PASS (no sorry/admit)'
