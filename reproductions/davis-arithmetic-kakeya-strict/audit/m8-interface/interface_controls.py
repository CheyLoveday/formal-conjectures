"""Independent exact controls for interface_independent.md.

Stdlib only. This does not import or execute Davis's gap_check.py. These are
finite sanity controls, not a proof of the qualitative graph theorem.
"""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, lcm


def ap_index_control(parameters):
    q = 1
    for t in parameters:
        q = lcm(q, t.denominator)
    m = max(2, max(abs(1 - t).numerator // abs(1 - t).denominator + 1
                   for t in parameters))
    # The preceding expression is floor(|1-t|)+1, hence M>|1-t|.
    assert all(m > abs(1 - t) for t in parameters)
    k = 2 * m * q
    for t in parameters:
        j = q * (m + 1 - t)
        assert j.denominator == 1
        assert 0 < j < k
        assert j - m * q == q * (1 - t)
    assert 0 <= m * q < k and 0 <= (m + 1) * q < k
    return q, m, k


def residue_control(N, L, k0):
    assert L >= k0 >= 1 and N >= 1
    q = 1
    while Fraction(2 * q) <= Fraction(L, k0):
        q *= 2
    assert Fraction(q) <= Fraction(L, k0) < Fraction(2 * q)
    assert q * 2 * k0 > L
    # Deliberately vary and sometimes negate the AP starts.
    starts = {d: (d * d) % 7 - 3 * d for d in range(1, N + 1)}
    S = {a + j * d for d, a in starts.items() for j in range(L)}
    Br = [{ (s-r)//q for s in S if s % q == r % q } for r in range(q)]
    assert sum(map(len, Br)) == len(S)
    checked = 0
    for d in range(1, N + 1, 2):
        a = starts[d]
        for r in range(q):
            j0 = next(j for j in range(q) if (a + j*d-r) % q == 0)
            js = [j0 + ell*q for ell in range((L-1-j0)//q + 1)]
            assert len(js) >= (L//q) >= k0
            b = (a + j0*d-r)//q
            assert all(b + ell*d in Br[r] for ell in range(k0))
            checked += 1
    return q, checked


def affine_control():
    # G is a set of (a,d) lines with distinct directions.
    G = [(Fraction(2, 3), -2), (Fraction(-1, 5), 1), (Fraction(4, 7), 3)]
    R = [Fraction(-3, 2), Fraction(0), Fraction(2, 5), Fraction(7, 4)]
    lam = 1
    for t in R:
        for u in R:
            lam = lcm(lam, (t-u).denominator)
    mu = -lam * min(R)
    ell = [lam*t+mu for t in R]
    assert all(s.denominator == 1 and s >= 0 for s in ell)
    H = [(a+mu*d, lam*d) for a, d in G]
    assert len({d for a, d in H}) == len(G)
    for (a, d), (aa, dd) in zip(G, H):
        for t in R:
            assert aa+t*dd == a+(lam*t+mu)*d
    return lam, mu, ell


def small_type_control():
    # Joint letters are (x,y), with multiplicities giving a rational type.
    letters = ((0, 0), (1, 0), (2, 1))
    counts = (2, 1, 1)
    n = sum(counts)
    words = []
    for w in product(letters, repeat=n):
        if tuple(Counter(w)[z] for z in letters) == counts:
            words.append(w)
    assert words
    direction = [tuple(x-y for x, y in w) for w in words]
    direction_set = set(direction)
    expected_direction_counts = Counter(x-y for x, y in
                                        (z for z, c in zip(letters, counts) for _ in range(c)))
    all_direction_words = {w for w in product(set(expected_direction_counts), repeat=n)
                           if Counter(w) == expected_direction_counts}
    assert direction_set == all_direction_words
    for t in map(Fraction, (0, 1, 2, -1, Fraction(1, 2), Fraction(-2, 3))):
        outputs = [tuple(t*x+(1-t)*y for x, y in w) for w in words]
        output_counts = [Counter(o) for o in outputs]
        assert all(c == output_counts[0] for c in output_counts)
    return len(words), len(direction_set)


def main():
    parameter_sets = [
        [Fraction(0), Fraction(1)],
        [Fraction(0), Fraction(1), Fraction(2), Fraction(3)],
        [Fraction(-3, 2), Fraction(-1, 3), Fraction(0), Fraction(2, 5), Fraction(7, 4)],
        [Fraction(-9, 7), Fraction(11, 5), Fraction(1, 12)],
    ]
    thresholds = [ap_index_control(rs) for rs in parameter_sets]
    residue_cases = [(N, L, k0) for N in range(1, 8)
                     for k0 in range(1, 5) for L in range(k0, 4*k0+3)]
    residue_results = [residue_control(*case) for case in residue_cases]
    affine_result = affine_control()
    words, directions = small_type_control()
    print("AP index controls:", thresholds)
    print("Affine normalization control:", affine_result)
    print("Residue controls:", len(residue_results), "cases;",
          sum(x[1] for x in residue_results), "odd-step/residue APs")
    print("Type control:", words, "joint words;", directions, "direction words")
    print("All independent exact controls passed.")


if __name__ == "__main__":
    main()
