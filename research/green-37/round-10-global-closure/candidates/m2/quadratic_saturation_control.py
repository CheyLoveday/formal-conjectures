#!/usr/bin/env python3
"""Exact integer controls for a nonlinear finite-field Sat(h) adverse family.

G_p has intercept (0,0,l,m,n) and direction
  (a,b,-l/2+am+bn,-m,-n), all in F_p^5, p odd.
Use s=0,u=v=1,r=2,c=1 and M=p^3. Every chain atom has weight 1/p^9.
The script uses integer multiplicities; math.log is used only to print the
resulting exact-count entropies. No asymptotic/full outer-cap claim is made.
"""
import math
import sys
from collections import Counter, defaultdict


def main(p):
    assert p % 2 == 1 and p > 2
    inv2 = (p+1)//2
    M = p**3
    N = p**5

    def add(x, y, mult=1):
        return tuple((a+mult*b) % p for a, b in zip(x, y))

    def scale(k, x):
        return tuple((k*a) % p for a in x)

    lines = []
    for l in range(p):
        for m in range(p):
            for n in range(p):
                for a in range(p):
                    for b in range(p):
                        F = (a*m+b*n) % p
                        p0 = (0, 0, l, m, n)
                        d = (a, b, (-l*inv2+F) % p, (-m) % p, (-n) % p)
                        p1 = add(p0, d)
                        p2 = add(p0, d, 2)
                        lines.append((l, m, n, a, b, p0, p1, p2, d))
    assert len(lines) == N
    P0 = [g[5] for g in lines]
    P1 = [g[6] for g in lines]
    P2 = [g[7] for g in lines]
    DIR = [g[8] for g in lines]
    dir_decode = {d:i for i, d in enumerate(DIR)}
    assert len(dir_decode) == N
    assert len(set(P0)) == len(set(P1)) == M
    assert len(set(P2)) == p**4
    assert set(Counter(P0).values()) == {p**2}
    assert set(Counter(P1).values()) == {p**2}
    assert set(Counter(P2).values()) == {p}
    uv_decode = {(P0[i], P1[i]):i for i in range(N)}
    uz_decode = {(P0[i], P2[i]):i for i in range(N)}
    ux_decode = {(P0[i], P1[i]):i for i in range(N)}
    xz_decode = {(P1[i], P2[i]):i for i in range(N)}
    assert len(uv_decode) == len(uz_decode) == len(ux_decode) == len(xz_decode) == N

    fibers0, fibers1 = defaultdict(list), defaultdict(list)
    for i in range(N):
        fibers0[P0[i]].append(i)
        fibers1[P1[i]].append(i)

    # The maximizing-pair law (A,B), joined at s=0, has p^7 equal atoms.
    qcounts = Counter()
    for ib in range(N):
        for ia in fibers0[P0[ib]]:
            qcounts[(P1[ia], P1[ib])] += 1
    assert sum(qcounts.values()) == p**7
    multiplicity_hist = Counter(qcounts.values())
    assert multiplicity_hist == Counter({p:p**6-p**4, p**2:p**3})
    qentropy = -sum((v/p**7)*math.log(v/p**7) for v in qcounts.values())
    expected_qentropy = (6-p**-2)*math.log(p)
    assert abs(qentropy-expected_qentropy) < 1e-9

    ycounts, ocounts = Counter(), Counter()
    zcounts = Counter(P2)
    posterior_l_mask = {}
    ci_u_joint, ci_u_a, ci_u_d, ci_u_base = Counter(), Counter(), Counter(), Counter()
    ci_v_joint, ci_v_a, ci_v_d, ci_v_base = Counter(), Counter(), Counter(), Counter()
    recovery_count = 0
    for ib, B in enumerate(lines):
        l, m, n, a, b = B[:5]
        U, V = P0[ib], P1[ib]
        for ia in fibers0[U]:
            X, Z = P1[ia], P2[ia]
            for ic in fibers1[V]:
                D = DIR[ic]
                Y = add(X, D)
                W = add(U, D, 2)
                key = (Z, Y)
                ycounts[Y] += 1
                ocounts[key] += 1
                posterior_l_mask[key] = posterior_l_mask.get(key, 0) | (1 << l)
                # Direction and all full-chain recoveries.
                assert dir_decode[D] == ic
                assert uv_decode[(U, V)] == ib
                assert uz_decode[(U, Z)] == ia
                assert ux_decode[(U, X)] == ia
                assert xz_decode[(X, Z)] == ia
                drec = add(Y, X, -1)
                assert drec == D
                assert dir_decode[drec] == ic
                assert uv_decode[(P0[ia], P1[ic])] == ib
                assert add(Z, W) == add(Y, Y)
                zrec = add(Y, Y, 1)
                zrec = add(zrec, W, -1)
                assert zrec == Z
                wrec = add(Y, Y, 1)
                wrec = add(wrec, Z, -1)
                assert wrec == W
                # Second-base recovery (S,Y)->T at t=-1, not an outer-cap claim.
                T = add(P0[ia], DIR[ia], -1)
                S = add(U, D, inv2)
                assert add(S, S) == add(Y, T)
                trec = add(S, S, 1)
                trec = add(trec, Y, -1)
                assert trec == T
                # (U,W) recovers D,C,B; (D,O) recovers X,A,B,C.
                dw = add(W, U, -1)
                assert scale(inv2, dw) == D
                assert uv_decode[(U, P1[dir_decode[D]])] == ib
                xrec = add(Y, D, -1)
                assert xz_decode[(xrec, Z)] == ia
                recovery_count += 1
                if p <= 3:
                    ci_u_joint[(U, ia, D)] += 1
                    ci_u_a[(U, ia)] += 1
                    ci_u_d[(U, D)] += 1
                    ci_u_base[U] += 1
                    ci_v_joint[(V, ia, D)] += 1
                    ci_v_a[(V, ia)] += 1
                    ci_v_d[(V, D)] += 1
                    ci_v_base[V] += 1

    walks = p**9
    assert recovery_count == walks
    assert sum(ycounts.values()) == sum(ocounts.values()) == walks
    assert len(ycounts) == p**5
    assert min(ycounts.values()) >= p**4-p**2
    assert max(ycounts.values()) <= p**4+p**3
    assert len(ocounts) == p**8
    assert set(ocounts.values()) == {p}
    assert len(posterior_l_mask) == p**8
    assert all(mask.bit_count() == p for mask in posterior_l_mask.values())
    # Every output has p legal walks, one per l. U and D are injective in l,
    # so distinct off-diagonal walks have U!=U' and D!=D' (r=2!=u=1).
    # Both joining degrees are p^2, hence there is only one dyadic J stratum.
    yentropy = -sum((v/walks)*math.log(v/walks) for v in ycounts.values())
    oentropy = math.log(p**8)
    assert all(v == p for v in ocounts.values())
    assert abs(oentropy-8*math.log(p)) < 1e-12
    # Exact scalar projection entropies.
    for projection, expected in ((P0, 3), (P1, 3), (P2, 4)):
        cnt = Counter(projection)
        ent = -sum((v/N)*math.log(v/N) for v in cnt.values())
        assert abs(ent-expected*math.log(p)) < 1e-9
    # The abstract identity H(A,Y)=H(A,B,C)=9 log p is checked by the recoveries.
    # Every O fiber has p atoms, hence H(O)=8 log p and H(A|O)=log p exactly.
    # The legal count L_{Z,W,J} is p on every output, with uniform posterior.
    if p <= 3:
        for joint, aa, dd, base in ((ci_u_joint, ci_u_a, ci_u_d, ci_u_base),
                                    (ci_v_joint, ci_v_a, ci_v_d, ci_v_base)):
            for key, value in joint.items():
                conditioning = key[0]
                assert value*base[conditioning] == aa[key[:2]]*dd[(conditioning, key[2])]

    print("p", p, "N", N, "M", M, "walks", walks)
    print("projection supports P0,P1,P2", len(set(P0)), len(set(P1)), len(set(P2)))
    print("directions and all A/B recovery decoders", N)
    print("q multiplicity histogram", dict(multiplicity_hist))
    print("q normalized", qentropy/(3*math.log(p)), "expected", 2-1/(3*p*p))
    print("Y support", len(ycounts), "fiber min/max", min(ycounts.values()), max(ycounts.values()))
    print("y normalized", yentropy/(3*math.log(p)), "h", 5/3)
    print("O support", len(ocounts), "walks per output", set(ocounts.values()))
    print("H(Z,Y)/(log M)", oentropy/(3*math.log(p)), "w=H(A|Z,Y)/(log M)", 1/3)
    print("target joint", 37/15, "fixed excess", 8/3-37/15)
    print("target reverse", 8/15, "fixed deficit", 8/15-1/3)
    print("legal L on every output", p, "single J degree pair", (p*p, p*p))
    print("recoveries including (W,Y)->Z and (S,Y)->T", recovery_count)
    print("conditional independence exhaustive", p <= 3, "(universal proof used for larger p)")
    print("EXACT INTEGER CHECKS PASS")
    print("SCOPE: P2 has exponent 4/3, so the available-r outer cap FAILS; no growing-height/rational/global-q claim")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 3)
