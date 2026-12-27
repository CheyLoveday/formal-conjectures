"""Exact controls for proof.md (run with python3 verify.py)."""
from itertools import combinations
import sympy as sp

# Section 4: uniform law on {(1,1),(0,1),(1,0)}.
F = ((1, 1), (0, 1), (1, 0))
assert len({x - y for x, y in F}) == len(F)
assert sorted(x + y for x, y in F) == [1, 1, 2]
log2 = lambda x: sp.log(x, 2)
h2 = -(sp.Rational(1, 3) * log2(sp.Rational(1, 3))
       + sp.Rational(2, 3) * log2(sp.Rational(2, 3)))
residual = sp.simplify(3 * h2 - 2 * log2(3))
assert residual < 0
print("graph counterexample residual (bits):", residual)
print("numeric:", sp.N(residual, 20))

# Lemma 2.1: exhaust all nonempty subsets of {0,1,2}^2.
# For each set, select the first point in every output-fiber.
def project(p, slope):
    x, y = p
    return y if slope == "infinity" else x + slope * y

points = [(x, y) for x in range(3) for y in range(3)]
checks = 0
for size in range(1, len(points) + 1):
    for subset_tuple in combinations(points, size):
        E = set(subset_tuple)
        for s in (-1, 0, 1, "infinity"):
            outputs = {project(p, s) for p in E}
            section = set()
            for z in outputs:
                section.add(next(p for p in sorted(E) if project(p, s) == z))
            assert len(section) == len(outputs)
            assert len({project(p, s) for p in section}) == len(section)
            for r in (-2, -1, 0, 1, 2, "infinity"):
                assert len({project(p, r) for p in section}) <= len(
                    {project(p, r) for p in E})
            checks += 1
print("fiber-section subset/slope checks:", checks)
