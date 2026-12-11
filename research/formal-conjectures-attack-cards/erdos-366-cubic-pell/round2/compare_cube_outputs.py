"""Compare every shared cube-root index from the Thue and Mordell methods."""

import json
from pathlib import Path


def cubefree_part(n):
    h = 1
    p = 2
    while p*p <= n:
        e = 0
        while n % p == 0:
            e += 1
            n //= p
        h *= p**(e % 3)
        p += 1
    return h*n


def supported(h, primes):
    for p in primes:
        while h % p == 0:
            h //= p
    return h == 1


thue = json.loads(Path("cube_endpoint.json").read_text())
mordell = json.loads(Path("cube_mordell_control.json").read_text())
lookup = {m**3:m for m in range(1, thue["largest_index"]+1)}
thue_indices = {lookup[n] for n, _, side, _, _ in thue["endpoint_verdicts"]
                if side == "left_cube"}
assert len(thue_indices) == thue["distinct_positive_indices"]
shared_thue = {(m, cubefree_part(m*m-m+1)) for m in thue_indices}
shared_thue = {pair for pair in shared_thue if pair[1] <= mordell["maximum_cubefree_h"]}
allowed = (3, *thue["split_phase_primes"])
shared_mordell = {(m,h) for m,h,_ in mordell["lifted_m_h_root"] if supported(h, allowed)}
assert shared_thue == shared_mordell
print(json.dumps({"matched_positive_indices_and_phases": sorted(shared_thue)}, indent=2))
