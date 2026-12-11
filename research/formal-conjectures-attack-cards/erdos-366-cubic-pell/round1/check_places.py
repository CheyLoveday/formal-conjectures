"""Direct residue-set checks for the local-proof examples."""

import json
from functools import cache


@cache
def cubes(modulus):
    return {pow(x, 3, modulus) for x in range(modulus)}


def locally_soluble(a, b, modulus):
    return bool({(1 + a*c) % modulus for c in cubes(modulus)}
                & {b*c % modulus for c in cubes(modulus)})


cases = [(17**2, 2**4, 7), (3**2, 2**5, 3), (13**2, 17**4, 13), (13**2, 1, 0)]
probes = {2:128, 3:243, 5:125, 7:343, 11:121, 13:169, 17:289, 19:361, 23:529, 31:961}
reports = []
for a, b, only_bad in cases:
    observed = sorted(p for p, power in probes.items() if not locally_soluble(a, b, power))
    assert observed == ([only_bad] if only_bad else [])
    reports.append({"A": a, "B": b, "failed_probed_places": observed})
print(json.dumps({"probe_prime_powers": probes, "cases": reports}, indent=2))
