#!/usr/bin/env bash
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
PRIMARY=$(cd "$HERE/../../smy69ddkf/m4" && pwd)
M3=$(cd "$HERE/../../smy69ddkf/m3" && pwd)
M5=$(cd "$HERE/../../smy69ddkf/m5" && pwd)
cd "$HERE"

printf '%s\n' "$(
  cat <<'EOF'
ed871695f376562b468de60d9e22afad3deedd371bb2e7b3bb0eec82063fc2b7  two_base_obstruction.md
3e8e4d720715692b7696108a697691ac57035561c65c9d9a7606c0680ff150af  two_base_certificate.py
f8ab2a67dd57438f5fe1fb9dfdec65a59596f53296a505b3b01e7a54f0e66123  two_base_certificate.out
a9a2fb7f73a6cd9d453391e9f09a6c9a4fd7d8e8f6b5b2454a550fa4d82ba35d  model_lp_no_typeI_solution.npz
EOF
)" | while read -r hash file; do
  printf '%s  %s\n' "$hash" "$PRIMARY/$file"
done | sha256sum -c -
printf '%s\n' \
  "d640fcd44d42a740172d4fca93d425edd95eba62d26bcb93959380ac212045e3  $M3/controls.py" \
  "86dfe78d63b282579d8257961cbb97ae70d53ddeda44ca3175522b27b77feebc  $M3/controls.out" \
  "7461cf4bdb1cd1912e766167b33c92f1321a896db13592b7a7cff6b012bcfdaa  $M3/ingleton_elimination.cpp" \
  "5f75025996c8bba03c45c06dd9c0dfdb99daef3f748fcc2d6b5fd8ed9a4f8ed1  $M5/moving_height_variational.md" \
  "010d95b5c390939fa25a4c4e869e664d2eb7e0ac26c2636ccb7e28f6a3ee6910  $M5/variational_certificate.py" \
  "82d5354c5a85ae86d9d17cf4cd7c2c34d7e23d3f78b489793acf5e914e3f81a9  $M5/variational_certificate.out" | sha256sum -c -

python3 - <<'PY'
from fractions import Fraction as F
h=F(5,3); R=2*(h-1)**2/h; target=h+(2*h-2)/h
old=1+1/(h-1); delta=-(h**3-4*h+2)/(h*(h-1))
reservoir=(h-1)*(2-h)/h
assert (R,target,old,delta,reservoir)==(F(8,15),F(37,15),F(5,2),F(1,30),F(2,15))
print('PASS budgets:',R,target,old,delta,reservoir)
PY

python3 two_base_control.py
python3 "$PRIMARY/two_base_certificate.py"

# Confirm that the published integer table and audited LP vector are identical.
cp "$PRIMARY/model_lp_no_typeI_solution.npz" model_lp_no_typeI_solution.npz
python3 - <<'PY'
import importlib.util,numpy as np
p='../../smy69ddkf/m4/two_base_certificate.py'
spec=importlib.util.spec_from_file_location('cert',p)
m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
z=np.load('model_lp_no_typeI_solution.npz')
ranks={}; floats={}
with open('m4_no_typeI_ranks.txt','w') as f:
    for s,v in zip(z['closed'],z['x']):
        k=int(round(float(v))); assert abs(float(v)-k)<1e-6,(s,v,k)
        ranks[int(s)]=k; floats[int(s)]=float(v); f.write(f'{int(s)} {k}\n')
assert ranks==m.RANK
print('PASS published RANK == audited vector on',len(ranks),'closed classes')
import m4_corrected_replay as fixed
with open('m4_corrected_ranks.txt','w') as f:
    for s,r in sorted(fixed.RANK.items()): f.write(f'{s} {r}\n')
print('PASS full-recovery correction on',len(fixed.RANK),'closed classes')
PY
python3 recovery_map_audit.py
python3 m4_corrected_replay.py
python3 m5_corrected_driver.py

g++ -O3 -std=c++17 grouped_zy_exact.cpp -o grouped_zy_exact
g++ -O3 -std=c++17 grouped_mmrv_exact.cpp -o grouped_mmrv_exact
./grouped_zy_exact < m4_corrected_ranks.txt
./grouped_mmrv_exact 2 < m4_corrected_ranks.txt
./grouped_mmrv_exact 3 < m4_corrected_ranks.txt

# Negative controls use the superseded vector and must fail (status 1).
python3 - <<'PY'
import numpy as np
from m4_corrected_replay import closure
z=np.load('../../smy69ddkf/m4/model_lp_ingleton_two_bad_solution.npz')
raw={}
for s,v in zip(z['closed'],z['x']):
    k=int(round(float(v))); assert abs(float(v)-k)<1e-6; raw[int(s)]=k
closed=sorted({closure(s) for s in range(1<<11)})
with open('m4_bad_control_corrected_ranks.txt','w') as f:
    for s in closed: f.write(f'{s} {raw[s]}\n')
PY
set +e
./grouped_zy_exact < m4_bad_control_corrected_ranks.txt > grouped-zy-negative-control.out
zy_status=$?
./grouped_mmrv_exact 2 < m4_bad_control_corrected_ranks.txt > grouped-mmrv2-negative-control.out
mmrv_status=$?
set -e
printf 'negative controls: ZY status=%s MMRV2 status=%s (both must be 1)\n' "$zy_status" "$mmrv_status"
test "$zy_status" -eq 1
test "$mmrv_status" -eq 1
tail -1 grouped-zy-negative-control.out
tail -1 grouped-mmrv2-negative-control.out

# Independently rebuild and run the current full-recovery m3 controls.
cp "$M3/controls.py" m3_controls_replay.py
g++ -O3 -std=c++17 -shared -fPIC "$M3/ingleton_elimination.cpp" -o ingleton_elimination.so
python3 m3_controls_replay.py
printf '%s\n' 'ALL RUN CHECKS PASS; entropy-only and finite-coverage scopes still apply.'
