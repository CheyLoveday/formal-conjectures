#!/usr/bin/env python3
"""m10 / d3 adversary residual: exact finite controls and Green-Ruzsa height sweep.

Part A: exact identities of the violation budget on every walk of a genuine
        direction-unique graph (Green-Ruzsa squares graph, Q=3*5*7).
Part B: projection sweep of the Green-Ruzsa squares graphs (the only known
        all-slope family): effective height log|G|/log(max projection).
Part C: chain saturation diagnostics on the Green-Ruzsa graph Q=3*5*7*11.

Standard library only.  Run:  python3 -u checks.py > checks.out 2> checks.err
"""
import math
import time
from collections import Counter, defaultdict
from fractions import Fraction
from math import gcd

TOL = 1e-9


def H(counter):
    """Entropy (nats) of a Counter with exact Fraction masses."""
    tot = sum(counter.values())
    h = 0.0
    for p in counter.values():
        if p > 0:
            q = float(p / tot)
            h -= q * math.log(q)
    return h


def gr_graph(Q):
    """Lines (a, d), a = d^2 mod Q, d = 1..Q-1 (direction unique)."""
    return [((d * d) % Q, d) for d in range(1, Q)]


def P(g, t):
    a, d = g
    return a + t * d


def build_walks(G, s, v):
    fib_s = defaultdict(list)
    fib_v = defaultdict(list)
    for g in G:
        fib_s[P(g, s)].append(g)
        fib_v[P(g, v)].append(g)
    N = len(G)
    walks = []
    for b in G:
        fs = fib_s[P(b, s)]
        fv = fib_v[P(b, v)]
        pr = Fraction(1, N * len(fs) * len(fv))
        for a in fs:
            for c in fv:
                walks.append((a, b, c, pr))
    return walks


def vars_of(a, b, c, s, v, u, r, cc):
    U = P(a, s)
    V = P(b, v)
    D = c[1]
    X = P(a, u)
    Y = X + cc * D
    Z = P(a, r)
    lam = Fraction(cc) * (r - s) / (r - u)
    W = U + lam * D
    return dict(U=U, V=V, D=D, X=X, Y=Y, Z=Z, W=W)


def partA():
    print("== Part A: exact budget identities on a genuine graph (Q=105) ==")
    Q = 105
    G = gr_graph(Q)
    N = len(G)
    s, v, u, r, cc = 0, 1, 2, 3, 1
    assert len({g[1] for g in G}) == N, "directions not unique"
    walks = build_walks(G, s, v)
    print(f"lines N={N}  walks={len(walks)}  s={s} v={v} u={u} r={r} c={cc}")
    alpha = Fraction(u - s, r - s)
    beta = Fraction(r - u, r - s)
    uz = defaultdict(set)
    for a in G:
        uz[(P(a, s), P(a, r))].add(a)
    assert all(len(x) == 1 for x in uz.values()), "(U,Z_r) does not recover A"
    ud = defaultdict(set)
    ay = defaultdict(set)
    uo = defaultdict(set)
    do = defaultdict(set)
    for (a, b, c, pr) in walks:
        w = vars_of(a, b, c, s, v, u, r, cc)
        assert w["Y"] == alpha * w["Z"] + beta * w["W"], "(Z,W)->(Z,Y) failed"
        assert w["W"] == (w["Y"] - alpha * w["Z"]) / beta, "(Z,Y)->(Z,W) failed"
        ud[(w["U"], w["D"])].add((b, c))
        ay[(a, w["Y"])].add((a, b, c))
        uo[(w["U"], w["Z"], w["Y"])].add((a, b, c))
        do[(w["D"], w["Z"], w["Y"])].add((a, b, c))
    assert all(len(x) == 1 for x in ud.values()), "(U,D) does not recover (B,C)"
    assert all(len(x) == 1 for x in ay.values()), "(A,Y) does not recover the walk"
    assert all(len(x) == 1 for x in uo.values()), "(U,O_r) not injective"
    assert all(len(x) == 1 for x in do.values()), "(D,O_r) not injective"
    print("exact recovery checks PASS: (U,Z_r)->A, (U,D)->(B,C), (A,Y)->walk, "
          "(Z,W)<->(Z,Y), (U,O_r), (D,O_r)")
    jAD = Counter()
    jUD = Counter()
    for (a, b, c, pr) in walks:
        w = vars_of(a, b, c, s, v, u, r, cc)
        jAD[(a, w["D"])] += pr
        jUD[(w["U"], w["D"])] += pr
    margU = Counter()
    for (uu, dd), p in jUD.items():
        margU[uu] += p
    checked = 0
    for a in G:
        uu = P(a, s)
        if margU[uu] == 0:
            continue
        for dd in {d for (x, d) in jUD if x == uu}:
            lhs = jAD.get((a, dd), Fraction(0))
            rhs = jUD[(uu, dd)] / margU[uu] / N  # mu_u(d)/N
            assert lhs == rhs, "A perp D | U failed"
            checked += 1
    print(f"exact A perp D | U product law PASS ({checked} cells)")
    jZWoU = defaultdict(Counter)
    for (a, b, c, pr) in walks:
        w = vars_of(a, b, c, s, v, u, r, cc)
        jZWoU[w["U"]][(w["Z"], w["W"])] += pr
    cells = 0
    for uu, ctr in jZWoU.items():
        tot = sum(ctr.values())
        pz = Counter()
        pw = Counter()
        for (z, ww), p in ctr.items():
            pz[z] += p
            pw[ww] += p
        for (z, ww), p in ctr.items():
            assert p * tot == pz[z] * pw[ww], "Z perp W | U failed"
            cells += 1
    print(f"exact Z_r perp W_r | U PASS ({cells} cells, {len(jZWoU)} U-values)")
    C = defaultdict(Counter)
    for (a, b, c, pr) in walks:
        w = vars_of(a, b, c, s, v, u, r, cc)
        keys = {
            "A": a, "U": w["U"], "Z": w["Z"], "Y": w["Y"], "W": w["W"],
            "D": w["D"], "X": w["X"],
            "ZW": (w["Z"], w["W"]), "ZY": (w["Z"], w["Y"]), "UZY": (w["U"], w["Z"], w["Y"]),
            "UZW": (w["U"], w["Z"], w["W"]), "UW": (w["U"], w["W"]), "UZ": (w["U"], w["Z"]),
            "UWZ": (w["U"], w["W"], w["Z"]), "AY": (a, w["Y"]), "AD": (a, w["D"]),
            "UD": (w["U"], w["D"]), "ABC": (a, b, c),
        }
        for k, val in keys.items():
            C[k][val] += pr
    Hk = {k: H(ctr) for k, ctr in C.items()}
    IUW_Z = Hk["UZ"] + Hk["ZW"] - Hk["Z"] - Hk["UZW"]
    IUY_Z = Hk["UZ"] + Hk["ZY"] - Hk["Z"] - Hk["UZY"]
    K_ZW = Hk["Z"] + Hk["W"] - Hk["ZW"]
    K_ZY = Hk["Z"] + Hk["Y"] - Hk["ZY"]
    IAY = Hk["A"] + Hk["Y"] - Hk["AY"]
    IUZW = Hk["UW"] - Hk["W"] - Hk["UZW"] + Hk["ZW"]  # I(U;Z|W)
    IZU = Hk["U"] + Hk["Z"] - Hk["UZ"]                 # I(U;Z)
    HU_ZY = Hk["UZY"] - Hk["ZY"]
    HU_ZW = Hk["UZW"] - Hk["ZW"]
    HUD = Hk["UD"] - Hk["U"]
    HZ_Y = Hk["ZY"] - Hk["Y"]
    res = {
        "E1 H(Z,W)=H(Z,Y)": Hk["ZW"] - Hk["ZY"],
        "E2 H(Z,Y)=H(ABC)-H(U|Z,Y)": Hk["ZY"] - (Hk["ABC"] - HU_ZY),
        "E3 H(ABC)=H(A)+H(D|U)": Hk["ABC"] - (Hk["A"] + HUD),
        "E4 H(U|Z,Y)=H(U|Z,W)": HU_ZY - HU_ZW,
        "E5 I(U;W|Z)=I(U;Y|Z)": IUW_Z - IUY_Z,
        "E6 I(Z;Y)=I(Z;W)+H(Y)-H(W)": K_ZY - (K_ZW + Hk["Y"] - Hk["W"]),
        "E7 I(U;Y|Z)+I(Z;W)=I(A;Y)-H(Y)+H(W)": IUY_Z + K_ZW - (IAY - Hk["Y"] + Hk["W"]),
        "E8 I(Z;W)=I(Z;U)-I(Z;U|W)": K_ZW - (IZU - IUZW),
        "E9 H(Z|Y)=H(Z,W)-H(Y)": HZ_Y - (Hk["ZW"] - Hk["Y"]),
        "E10 H(Z,W)=H(A)+H(D|U)-H(U|Z,W)": Hk["ZW"] - (Hk["A"] + HUD - HU_ZW),
    }
    ok = True
    for k, val in res.items():
        flag = abs(val) <= TOL
        ok = ok and flag
        print(f"  {k:44s} residual {val:+.3e}  {'OK' if flag else 'FAIL'}")
    assert ok, "entropy identity failed"
    print("ALL BUDGET IDENTITIES PASS on this graph (float entropy, |res|<=1e-9)")
    print(f"  values (nats): H(Z,W)={Hk['ZW']:.6f} I(Z;W)={K_ZW:.6f} "
          f"H(U|Z,W)={HU_ZW:.6f} I(A;Y)={IAY:.6f} I(U;Z)={IZU:.6f}")
    return ok


def slope_family(T, qmax, pmax):
    fam = set()
    for t in range(-T, T + 1):
        fam.add((t, 1))
    for q in range(1, qmax + 1):
        for p in range(-pmax, pmax + 1):
            g = gcd(abs(p), q)
            if g > 0:
                fam.add((p // g, q // g))
    fam.discard((0, 0))
    return sorted(fam)


def proj_size(G, p, q):
    return len({q * a + p * d for (a, d) in G})


def partB():
    print("== Part B: Green-Ruzsa squares graphs: all-slope projection sweep ==")
    primes = [3, 5, 7, 11, 13, 17]
    Q = 1
    fam = slope_family(T=30, qmax=12, pmax=144)
    print(f"slopes tested: {len(fam)} (integers |t|<=30, p/q lowest terms 1<=q<=12, |p|<=144)")
    print(" r  Q         |G|     #sq   max_int  max_rat   h_eff(int)  h_eff(rat)")
    for i, pr in enumerate(primes, start=1):
        Q *= pr
        G = gr_graph(Q)
        sq = len({(d * d) % Q for d in range(1, Q)})
        mi = 0
        mr = 0
        viol = 0
        for (p, q) in fam:
            sz = proj_size(G, p, q)
            bound = (abs(p) + q) * (2 ** int(math.log(q, 3))) * sq
            if sz > bound:
                viol += 1
            if q == 1:
                mi = max(mi, sz)
            mr = max(mr, sz)
        assert viol == 0, f"projection bound violated {viol} times at Q={Q}"
        n = len(G)
        hi = math.log(n) / math.log(mi)
        hr = math.log(n) / math.log(mr)
        print(f"{i:2d}  {Q:8d} {n:8d} {sq:6d} {mi:8d} {mr:8d}   {hi:.6f}     {hr:.6f}")
    print("bound check: |P_{p/q}(G)| <= (|p|+q)*2^floor(log_3 q)*#squares holds on every tested slope")
    print("reference: a full-premise counterexample needs h_eff >= 3/2 at heights -> infinity")
    print("and Katz-Tao gives h <= alpha = 1.6751 for every such sequence.")


def partC():
    print("== Part C: chain saturation diagnostics, Green-Ruzsa graph Q=3*5*7*11 ==")
    Q = 3 * 5 * 7 * 11
    G = gr_graph(Q)
    s, v, u, r, cc = 0, 1, 2, 3, 1
    fam = slope_family(T=30, qmax=12, pmax=144)
    M = max(proj_size(G, p, q) for (p, q) in fam)
    logM = math.log(M)
    walks = build_walks(G, s, v)
    C = defaultdict(Counter)
    for (a, b, c, pr) in walks:
        w = vars_of(a, b, c, s, v, u, r, cc)
        for k, val in (("A", a), ("U", w["U"]), ("V", w["V"]), ("X", w["X"]),
                       ("D", w["D"]), ("Y", w["Y"]), ("XV", (w["X"], w["V"])),
                       ("UD", (w["U"], w["D"])), ("Z", w["Z"]), ("W", w["W"]),
                       ("ZW", (w["Z"], w["W"])), ("UZ", (w["U"], w["Z"]))):
            C[k][val] += pr
    Hk = {k: H(ctr) for k, ctr in C.items()}
    h = Hk["A"] / logM
    xs = Hk["U"] / logM
    xu = Hk["X"] / logM
    xv = Hk["V"] / logM
    q = Hk["XV"] / logM
    y = Hk["Y"] / logM
    z = Hk["W"] / logM
    xr = Hk["Z"] / logM
    hw = Hk["ZW"] / logM
    K = (Hk["Z"] + Hk["W"] - Hk["ZW"]) / logM
    IUZ = (Hk["U"] + Hk["Z"] - Hk["UZ"]) / logM
    print(f" walks={len(walks)}  M(max projection over slope family)={M}  h=H(A)/logM={h:.6f}")
    print(f" x_s={xs:.4f} x_u={xu:.4f} x_v={xv:.4f}  q=H(X,V)/logM={q:.4f} (Sat needs 2)")
    print(f" y=H(Y)/logM={y:.4f} (Sat needs h={h:.4f}); diff y-h={y-h:+.4f}; 2-q={2-q:+.4f}")
    print(f" x_r={xr:.4f} z_r={z:.4f} H(Z,W)/logM={hw:.4f} I(Z;W)/logM={K:.4f} I(Z;U)/logM={IUZ:.4f}")
    print(" NOTE: this finite graph is at h<3/2 and fails saturation; it is a diagnostic")
    print(" of the only known all-slope family, not a counterexample candidate.")


if __name__ == "__main__":
    t0 = time.time()
    partA()
    print()
    partB()
    print()
    partC()
    print(f"\nALL CHECKS DONE in {time.time()-t0:.2f}s")
