#!/usr/bin/env bash
set -euo pipefail
mkdir -p .scratch/sage logs results
export TMPDIR="$PWD/.scratch"
export DOT_SAGE="$PWD/.scratch/sage"
g++ -O3 -std=c++17 -Wall -Wextra -pedantic \
  transfer_lifted_seed_search.cpp -o transfer_lifted_seed_search
for spec in '100000000 B1e8' '10000000000 B1e10'; do
  set -- $spec
  ./transfer_lifted_seed_search "$1" "results/transfer-lifted-seeds-$2.txt" \
    >"logs/transfer-lifted-$2.stdout" 2>"logs/transfer-lifted-$2.stderr"
done
python3 audit_transfer_search.py >logs/audit-transfer-search.stdout 2>logs/audit-transfer-search.stderr
python3 verify_retained_seeds.py >logs/verify-retained-seeds.stdout 2>logs/verify-retained-seeds.stderr
python3 nitaj_transfer_check.py >logs/nitaj-transfer-check.stdout 2>logs/nitaj-transfer-check.stderr
python3 nitaj_extra_transfers.py >logs/nitaj-extra-transfers.stdout 2>logs/nitaj-extra-transfers.stderr
/opt/math/bin/sage walsh_transfer_search.sage 17 1 results/walsh-transfer-candidates-p17-k1.txt \
  >logs/walsh-transfer-p17-k1.stdout 2>logs/walsh-transfer-p17-k1.stderr
python3 resolve_transfer_candidates.py results/walsh-transfer-candidates-p17-k1.txt 1000000 \
  >logs/resolve-walsh-p17-to1e6.stdout 2>logs/resolve-walsh-p17-to1e6.stderr
python3 walsh_cofactor_status.py >logs/walsh-cofactor-status.stdout 2>logs/walsh-cofactor-status.stderr
printf '%s\n' 'Quick reproduction checks completed.'
if [[ "${RUN_LARGE:-0}" == 1 ]]; then
  ./transfer_lifted_seed_search 10000000000000000 results/transfer-lifted-seeds-B1e16.txt \
    >logs/transfer-lifted-B1e16.stdout 2>logs/transfer-lifted-B1e16.stderr
  printf '%s\n' 'Large B=10^16 transfer scan completed.'
else
  printf '%s\n' 'Large B=10^16 scan NOT_RUN (set RUN_LARGE=1 to rerun; uses about 6.5 GiB RSS).'
fi
