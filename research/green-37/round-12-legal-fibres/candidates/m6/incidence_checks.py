#!/usr/bin/env python3
"""Exact controls for HIGH_DEFECT_INCIDENCE.md (Round 12, m6).

Only Python integers and fractions.Fraction are used for certificates.  The
finite checks are controls for universal algebraic proofs, not asymptotic
Sat(h), P1, Green-37, or legal-fibre entropy evidence.
"""
from __future__ import annotations

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from math import gcd

F = Fraction


def scalar_line(a, d):
    return (F(a), F(d))


def projection_values(G, t):
    t = F(t)
    return {a + t * d for a, d in G}


def projection_size(G, t):
    return len(projection_values(G, t))


def collision_roster(G):
    """All scalar slopes at which two distinct lines have equal projections."""
    slopes = set()
    for (a, d), (ap, dp) in combinations(G, 2):
        assert d != dp, "direction uniqueness failed"
        slopes.add((ap - a) / (d - dp))
    return slopes


def dual_pencils(G, roster):
    """Return dual lines as (slope t, value b), and exact incidence data."""
    lines = set()
    incidences = 0
    projection_sizes = {}
    for t in roster:
        values = projection_values(G, t)
        projection_sizes[t] = len(values)
        for b in values:
            key = (F(t), b)
            assert key not in lines
            lines.add(key)
            # a+t*d=b is exactly the dual-line membership equation.
            incidences += sum(a + F(t) * d == b for a, d in G)
    assert incidences == len(roster) * len(G)
    assert len(lines) == sum(projection_sizes.values())
    return lines, incidences, projection_sizes


def check_st_exact(N, L, I):
    """Check I <= 4(N^(2/3)L^(2/3)+N+L) without floating point.

    If A=I-4N-4L>0, the assertion is equivalent to A^3<=64N^2L^2.
    """
    A = I - 4 * N - 4 * L
    assert A <= 0 or A**3 <= 64 * N**2 * L**2, (N, L, I, A)


def check_graph_capacities(G, extra_roster=()):
    N = len(G)
    assert len({d for _, d in G}) == N
    roster = sorted(collision_roster(G) | {F(t) for t in extra_roster})
    sizes = {t: projection_size(G, t) for t in roster}
    checked = 0
    for M in sorted(set(sizes.values())):
        capped = [t for t in roster if sizes[t] <= M]
        m = len(capped)
        if m < 2:
            continue
        assert F(N) <= F(M) ** 2, "two-cut recovery"
        lines, I, actual_sizes = dual_pencils(G, capped)
        L = len(lines)
        assert L <= m * M
        check_st_exact(N, L, I)
        if N > M:
            assert F(m) <= F(M * (N - 1), N - M), "pair capacity"
        if N >= 2 * M:
            assert m * N <= 512 * M * M, ("main theorem", N, M, m)
            checked += 1
    return checked, len(roster)


def visible_lambdas(K):
    ans = set()
    for q in range(1, K + 1):
        for p in range(0, K - q + 1):
            if gcd(p, q) == 1:
                ans.add(F(p, q))
    assert all(0 <= lam and lam.numerator + lam.denominator <= K for lam in ans)
    return ans


def sheared_grid(L, K):
    E = L + K + 1
    G = [scalar_line(y, F(x) + F(y, E)) for x in range(1, L + 1)
         for y in range(1, L + 1)]
    roster = set()
    for lam in visible_lambdas(K):
        # E>L+K excludes lambda=1/E on the whole visible roster.
        assert lam != F(1, E)
        roster.add(F(1) / (lam - F(1, E)))
    return G, roster, E


def check_sheared_grids():
    total_caps = 0
    sharp_rows = []
    for L in range(2, 8):
        for K in range(1, 7):
            G, roster, E = sheared_grid(L, K)
            N = len(G)
            assert N == L * L
            assert len({d for _, d in G}) == N
            assert all(d > 0 for _, d in G)
            M = K * (L - 1) + 1
            assert len(roster) == len(visible_lambdas(K))
            Q = K // 2
            assert F(len(roster)) >= F(11 * Q * Q, 36)
            for lam in visible_lambdas(K):
                t = F(1) / (lam - F(1, E))
                direct = projection_values(G, t)
                formula = {t * (F(x) + lam * y)
                           for x in range(1, L + 1)
                           for y in range(1, L + 1)}
                assert direct == formula
                p, q = lam.numerator, lam.denominator
                assert len(direct) <= (p + q) * (L - 1) + 1 <= M
            if N >= 2 * M and len(roster) >= 2:
                assert len(roster) * N <= 512 * M * M
                total_caps += 1
            caps, _ = check_graph_capacities(G, roster)
            total_caps += caps
            if (L, K) in {(5, 3), (7, 4)}:
                sharp_rows.append((L, K, N, len(roster), M,
                                   F(M * M, N)))
    return total_caps, sharp_rows


def vector_line(a1, a2, d1, d2):
    return ((F(a1), F(a2)), (F(d1), F(d2)))


def vector_projection_values(G, t):
    t = F(t)
    return {(a[0] + t * d[0], a[1] + t * d[1]) for a, d in G}


def check_vector_scalarization():
    G = []
    for i in range(1, 8):
        G.append(vector_line((i * i) % 5, (3 * i) % 7,
                             i, i * i - 3 * i + 2))
    roster = [F(-1), F(0), F(1), F(2), F(3)]
    directions = [d for _, d in G]
    assert len(set(directions)) == len(G)
    finite_vectors = {(F(0), F(0))} | set(directions)
    for t in roster:
        finite_vectors |= vector_projection_values(G, t)
    chosen = None
    for c in range(-50, 51):
        phi = lambda v, c=F(c): v[0] + c * v[1]
        images = [phi(v) for v in finite_vectors]
        if len(set(images)) == len(finite_vectors):
            chosen = F(c)
            break
    assert chosen is not None
    phi = lambda v: v[0] + chosen * v[1]
    scalarG = [scalar_line(phi(a), phi(d)) for a, d in G]
    assert len({d for _, d in scalarG}) == len(G)
    assert all(d != 0 for _, d in scalarG)
    for t in roster:
        before = len(vector_projection_values(G, t))
        after = projection_size(scalarG, t)
        assert before == after, (t, before, after)
    return chosen, len(G), len(finite_vectors)


def Jbin(degree):
    assert degree >= 1
    return degree.bit_length() - 1


def chain_controls():
    # Round-11 m9's genuine rational nonuniform-posterior control.
    G = [scalar_line(a, d) for a, d in
         [(-3, 0), (-3, 4), (-2, 1), (3, 2), (3, 3), (3, 5)]]
    N = len(G)
    s, v, u, r, c = F(0), F(1), F(2), F(3), F(1)
    lam_r = c * (r - s) / (r - u)

    def P(g, t):
        a, d = g
        return a + F(t) * d

    walks = []
    for B in G:
        for A in G:
            if P(A, s) != P(B, s):
                continue
            for C in G:
                if P(C, v) != P(B, v):
                    continue
                deg_s = sum(P(X, s) == P(B, s) for X in G)
                deg_v = sum(P(X, v) == P(B, v) for X in G)
                mass = F(1, N * deg_s * deg_v)
                U, V, D = P(A, s), P(B, v), C[1]
                Y = P(A, u) + c * D
                Z = P(A, r)
                W = U + lam_r * D
                J = (Jbin(deg_s), Jbin(deg_v))
                walks.append(dict(A=A, B=B, C=C, mass=mass, U=U, V=V,
                                  D=D, Y=Y, Z=Z, W=W, O=(Z, Y), J=J,
                                  deg=(deg_s, deg_v)))
    assert len(walks) == 14
    assert sum((w["mass"] for w in walks), F(0)) == 1
    for endpoint in ("A", "B", "C"):
        for g in G:
            assert sum((w["mass"] for w in walks if w[endpoint] == g), F(0)) == F(1, N)

    outputs = defaultdict(list)
    for w in walks:
        outputs[w["O"]].append(w)
    assert len(outputs) == 13

    target = outputs[(F(9), F(9))]
    assert len(target) == 2
    target_mass = sum((w["mass"] for w in target), F(0))
    target_post = sorted((w["mass"] / target_mass for w in target), reverse=True)
    assert target_post == [F(3, 5), F(2, 5)]
    assert {w["J"] for w in target} == {(1, 0)}
    assert {w["mass"] for w in target} == {F(1, 12), F(1, 18)}

    # Legal middle completion and output+U recovery use the actual walks.
    for w in walks:
        middle = [B for B in G if P(B, s) == w["U"] and P(B, v) == w["V"]]
        assert middle == [w["B"]]
        recovered = [x for x in walks if x["O"] == w["O"] and x["U"] == w["U"]]
        assert len(recovered) == 1 and recovered[0] is w

    T = sum((max(w["mass"] for w in ws) for ws in outputs.values()), F(0))
    EC = sum(((sum((w["mass"] ** 2 for w in ws), F(0)) /
               sum((w["mass"] for w in ws), F(0))) for ws in outputs.values()), F(0))
    strata = defaultdict(list)
    for w in walks:
        strata[(w["O"], w["J"])].append(w)
    TJ = sum((max(w["mass"] for w in ws) for ws in strata.values()), F(0))
    assert T * T <= EC <= T, (T, EC)
    assert T <= TJ <= 9 * T, (T, TJ)
    for ws in strata.values():
        mass = sum((w["mass"] for w in ws), F(0))
        posts = [w["mass"] / mass for w in ws]
        assert max(posts) < 4 * min(posts)

    # Rational multi-height control: pair recovery and at most one O_r collision.
    heights = [F(-3), F(-1), F(1), F(3), F(4)]
    for w in walks:
        w["allO"] = {t: (P(w["A"], t), w["Y"]) for t in heights}
    for w in walks:
        for t in heights:
            recovered = [x for x in walks
                         if x["allO"][t] == w["allO"][t] and x["U"] == w["U"]]
            assert len(recovered) == 1
    for w1, w2 in combinations(walks, 2):
        collision_heights = [t for t in heights if w1["allO"][t] == w2["allO"][t]]
        assert len(collision_heights) <= 1
    for t1, t2 in combinations(heights, 2):
        joint_sections = [(w["allO"][t1], w["allO"][t2]) for w in walks]
        assert len(set(joint_sections)) == len(walks)

    h = F(5, 3)
    R = 2 * (h - 1) ** 2 / h
    assert R == F(8, 15)
    assert R - F(1, 2) == F(1, 30)
    assert 2 - h == F(1, 3)
    assert 1 - h / 2 == F(1, 6)
    return dict(walks=len(walks), outputs=len(outputs), strata=len(strata),
                T=T, EC=EC, TJ=TJ, target_post=target_post)


def main():
    print("EXACT HIGH-DEFECT INCIDENCE CONTROLS")
    graphs = []
    graphs.append(("parabola", [scalar_line(d * d, d) for d in range(-6, 7)]))
    graphs.append(("six-line-chain", [scalar_line(a, d) for a, d in
                   [(-3, 0), (-3, 4), (-2, 1), (3, 2), (3, 3), (3, 5)]]))
    graphs.append(("deterministic-generic",
                   [scalar_line((17 * i * i + 3 * i) % 23, i + 1)
                    for i in range(12)]))
    cap_checks = 0
    for name, G in graphs:
        caps, roster_size = check_graph_capacities(G, [0, 1, 2, -1])
        cap_checks += caps
        print(f"graph {name}: N={len(G)}, roster={roster_size}, capped checks={caps}")

    grid_checks, sharp_rows = check_sheared_grids()
    cap_checks += grid_checks
    print(f"sheared-grid direct controls: {grid_checks}; rows (L,K,N,m,M,M^2/N):")
    for row in sharp_rows:
        print("  " + repr(row))

    c, n, nv = check_vector_scalarization()
    print(f"vector scalarization: phi(x,y)=x+({c})y, N={n}, separated vectors={nv}")

    chain = chain_controls()
    print("genuine-chain/full-J control:")
    for key, value in chain.items():
        print(f"  {key}={value}")
    print("polarity: R(5/3)=8/15, old reverse=1/2, gap=1/30")
    print("new graph-only exponents at h=5/3: roster 1/3 (old 1), height 1/6 (old 1/2)")
    print(f"total explicit capped-theorem checks: {cap_checks}")
    print("ALL EXACT HIGH-DEFECT INCIDENCE CONTROLS PASS")


if __name__ == "__main__":
    main()
