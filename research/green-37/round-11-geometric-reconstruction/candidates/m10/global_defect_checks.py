#!/usr/bin/env python3
"""Exact controls for GLOBAL_DEFECT.md; standard library only."""
from fractions import Fraction
from itertools import combinations


def as_vector_graph(lines):
    return [((a,), (d,)) for a, d in lines]


def product_graph(G, H):
    return [(a + b, d + e) for a, d in G for b, e in H]


def collision_slopes(G):
    """All pair-witnessed finite rational collision slopes, exactly."""
    slopes = set()
    for g, h in combinations(G, 2):
        a, d = g
        b, e = h
        candidate = None
        compatible = True
        for aa, bb, dd, ee in zip(a, b, d, e):
            if dd == ee:
                if aa != bb:
                    compatible = False
                    break
            else:
                t = Fraction(bb - aa, dd - ee)
                if candidate is None:
                    candidate = t
                elif candidate != t:
                    compatible = False
                    break
        if compatible and candidate is not None:
            assert all(
                aa + candidate * dd == bb + candidate * ee
                for aa, bb, dd, ee in zip(a, b, d, e)
            )
            slopes.add(candidate)
        else:
            # Distinct product lines cannot have identical directions.
            assert any(dd != ee for dd, ee in zip(d, e))
    return slopes


def projection_size(G, t):
    return len({tuple(aa + t * dd for aa, dd in zip(a, d)) for a, d in G})


def defect_exp(G):
    """exp(B(G)) as an exact Fraction."""
    N = len(G)
    answer = Fraction(1)
    for t in collision_slopes(G):
        p = projection_size(G, t)
        assert 1 <= p < N
        answer *= Fraction(N, p)
    return answer


def check_direction_unique(G):
    assert len(G) == len({d for _, d in G})


def check_roster_inequality(G, roster):
    if not roster:
        return
    N = len(G)
    max_projection = max(projection_size(G, t) for t in roster)
    left = Fraction(N, max_projection) ** len(roster)
    right = defect_exp(G)
    assert left <= right, (G, roster, left, right)


def check_graph(G, label):
    check_direction_unique(G)
    N = len(G)
    slopes = collision_slopes(G)
    assert len(slopes) <= N * (N - 1) // 2
    generic = Fraction(10007, 97)
    assert generic not in slopes
    assert projection_size(G, generic) == N
    Bexp = defect_exp(G)
    assert Bexp <= N ** len(slopes)
    roster_pool = sorted(slopes) + [generic, Fraction(-7, 11), Fraction(5, 13)]
    roster_pool = list(dict.fromkeys(roster_pool))
    checks = 0
    for size in range(1, min(4, len(roster_pool)) + 1):
        for roster in combinations(roster_pool, size):
            check_roster_inequality(G, roster)
            checks += 1
    check_roster_inequality(G, tuple(roster_pool))
    print(f"{label}: N={N} collision_slopes={len(slopes)} exp(B)={Bexp} roster_checks={checks + 1}")
    return Bexp, checks + 1


def main():
    total = 0
    scalar_examples = {
        "G2": [(0, 0), (0, 1)],
        "H2": [(0, 0), (1, 1)],
        "G3": [(0, 0), (0, 1), (1, 2)],
        "H3": [(0, 0), (1, 1), (2, 2)],
        "G4": [(0, 0), (1, 1), (0, 2), (2, 3)],
        "H4": [(0, 1), (1, 2), (-1, 4), (2, 7)],
    }
    vectors = {name: as_vector_graph(lines) for name, lines in scalar_examples.items()}
    exponents = {}
    for name in ("G2", "H2", "G3", "H3", "G4", "H4"):
        exponents[name], count = check_graph(vectors[name], name)
        total += count

    product_pairs = [("G2", "H2"), ("G2", "G3"), ("H2", "H3"), ("G3", "H3"), ("G4", "H2")]
    for left_name, right_name in product_pairs:
        G, H = vectors[left_name], vectors[right_name]
        P = product_graph(G, H)
        check_direction_unique(P)
        Bp, count = check_graph(P, f"{left_name}x{right_name}")
        total += count
        assert Bp == exponents[left_name] * exponents[right_name]
        union = sorted(collision_slopes(G) | collision_slopes(H))
        assert collision_slopes(P).issubset(set(union))
        for t in union:
            assert projection_size(P, t) == projection_size(G, t) * projection_size(H, t)
        # Common-roster restrictions: outside the union, every subset is injective.
        generic = Fraction(10007, 97)
        assert generic not in union
        for size in range(1, min(4, len(P)) + 1):
            for subset in combinations(P, size):
                assert projection_size(list(subset), generic) == size
        print(f"  product additivity and {sum(len(list(combinations(P, s))) for s in range(1, min(4, len(P)) + 1))} common-roster restrictions verified")

    # Bounded-size class: B(G) <= binom(N*,2) log N, checked as exp(B) <= N^b.
    for bound in (2, 3, 4):
        b = bound * (bound - 1) // 2
        for name, G in vectors.items():
            if len(G) <= bound:
                assert defect_exp(G) <= len(G) ** b
        for left_name, right_name in product_pairs:
            P = product_graph(vectors[left_name], vectors[right_name])
            # This product belongs to the class obtained from its two actual factors,
            # not necessarily to the class with the smaller artificial bound.
            if len(vectors[left_name]) <= bound and len(vectors[right_name]) <= bound:
                assert defect_exp(P) <= len(P) ** b
        print(f"bounded-factor class N*={bound}: b={b} exact exponential bounds verified")

    # h=5/3 explicit constants: N*=3, b=3, L=8 gives exponent 8/5 < h.
    h = Fraction(5, 3)
    kappa = 1 - 1 / h
    b = Fraction(3)
    L = Fraction(8)
    beta = L / (L - b)
    assert kappa == Fraction(2, 5)
    assert L * kappa > b
    assert beta == Fraction(8, 5) < h
    # The general equivalence L*kappa>b iff L/(L-b)<h.
    for bb in (Fraction(0), Fraction(1), Fraction(3), Fraction(6)):
        for LL in range(int(bb) + 1, 20):
            ratio = Fraction(LL) / (Fraction(LL) - bb)
            assert (LL * kappa > bb) == (ratio < h)
            assert (LL > 3 * bb) == (ratio < Fraction(3, 2))
    print(f"h={h} kappa={kappa}; N*=3 gives b=3, L=8, beta={beta}<h; h and 3/2 equivalence sweeps passed")
    print(f"ALL EXACT GLOBAL-DEFECT CONTROLS PASS ({total} roster inequalities plus product/class checks)")


if __name__ == "__main__":
    main()
