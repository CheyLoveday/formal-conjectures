#!/usr/bin/env python3
"""Union of quadratic AP components, then genuine-chain entropy diagnostics."""
import itertools
import math
import random
from collections import Counter, defaultdict

RNG = random.Random(370937)
MONOS = list(range(10))


def terms(t):
    x0, x1, x2 = t
    return (x0*x0, x0*x1, x0*x2, x1*x1, x1*x2, x2*x2,
            x0, x1, x2, 1)


def vadd(x, y, p, mult=1):
    return tuple((a+mult*b) % p for a, b in zip(x, y))


def make_qmap(p, coeff):
    out = {}
    for t in itertools.product(range(p), repeat=3):
        tt = terms(t)
        out[t] = tuple(sum(c*u for c, u in zip(coef, tt)) % p for coef in coeff)
    return out


def direction_index(a, b, p):
    aa = a[0]*p*p+a[1]*p+a[2]
    return aa*p*p+b[0]*p+b[1]


def component(p):
    coeff = [[[RNG.randrange(p) for _ in MONOS] for _ in range(2)] for _ in range(3)]
    QX, QY, QZ = (make_qmap(p, c) for c in coeff)
    X, Y, Z = set(), set(), set()
    for t, qx in QX.items():
        X.add(t+qx)
        Y.add(t+QY[t])
        Z.add(t+QZ[t])
    covered = {}
    for a in itertools.product(range(p), repeat=3):
        for t in itertools.product(range(p), repeat=3):
            ta = tuple((t[i]+a[i]) % p for i in range(3))
            taa = tuple((t[i]+2*a[i]) % p for i in range(3))
            if all((QZ[taa][j]-2*QY[ta][j]+QX[t][j]) % p == 0 for j in range(2)):
                b = tuple((QY[ta][j]-QX[t][j]) % p for j in range(2))
                x = t+QX[t]
                y = ta+QY[ta]
                z = taa+QZ[taa]
                d = direction_index(a, b, p)
                # Randomly replace the witness for this direction in this component.
                if d not in covered or RNG.random() < 0.1:
                    covered[d] = (x, y, z)
    return covered, X, Y, Z


def entropy(counts, logm):
    total = sum(counts.values())
    return -sum((v/total)*math.log(v/total) for v in counts.values() if v)/logm


def build(p, max_components):
    N = p**5
    uncovered = set(range(N))
    components = []
    X, Y, Z = set(), set(), set()
    best = len(uncovered)
    for trial in range(max_components*10):
        cov, xx, yy, zz = component(p)
        new = uncovered & cov.keys()
        if not new:
            continue
        components.append(cov)
        X |= xx
        Y |= yy
        Z |= zz
        uncovered -= cov.keys()
        if len(uncovered) < best:
            best = len(uncovered)
            print("components", len(components), "trial", trial,
                  "uncovered", best, "support", (len(X), len(Y), len(Z)), flush=True)
        if not uncovered:
            break
        if len(components) >= max_components:
            break
    return components, X, Y, Z, uncovered


def choose_f(p, components):
    witnesses = defaultdict(list)
    for cov in components:
        for d, triple in cov.items():
            witnesses[d].append(triple)
    f, g, h = {}, {}, {}
    for d in range(p**5):
        x, y, z = RNG.choice(witnesses[d])
        assert vadd(x, (0,)*5, p) == x
        f[d], g[d], h[d] = x, y, z
    return f, g, h


def choose_f_core(p, components, multiplier):
    """Concentrate witness choices on random cores of the three images."""
    witnesses = defaultdict(list)
    X, Y, Z = set(), set(), set()
    for cov in components:
        for d, triple in cov.items():
            witnesses[d].append(triple)
            X.add(triple[0])
            Y.add(triple[1])
            Z.add(triple[2])
    sizes = [min(len(S), max(1, int(multiplier*p**3))) for S in (X, Y, Z)]
    frequencies = [Counter(), Counter(), Counter()]
    for options in witnesses.values():
        for triple in options:
            for j in range(3):
                frequencies[j][triple[j]] += 1
    cores = []
    for j, size in enumerate(sizes):
        ranked = sorted(frequencies[j], key=lambda x: (-frequencies[j][x], x))
        cores.append(set(ranked[:size]))
    f, g, h = {}, {}, {}
    core_counts = [0, 0, 0]
    for d in range(p**5):
        options = witnesses[d]
        scored = []
        for triple in options:
            score = sum(triple[j] in cores[j] for j in range(3))
            scored.append((score, RNG.random(), triple))
        triple = max(scored)[2]
        f[d], g[d], h[d] = triple
        for j in range(3):
            core_counts[j] += triple[j] in cores[j]
    print("core sizes", sizes, "assigned-in-core", core_counts, flush=True)
    return f, g, h


def chain_stats(p, f, g, h):
    N = p**5
    M = p**3
    logm = math.log(M)
    df, dg = defaultdict(list), defaultdict(list)
    for d in range(N):
        df[f[d]].append(d)
        dg[g[d]].append(d)
    q, ylaw, joint, wlaw = Counter(), Counter(), Counter(), Counter()
    habc = math.log(N)/logm + sum(math.log(len(df[f[d]]))+math.log(len(dg[g[d]]))
                                  for d in range(N))/(N*logm)
    ci_bad = 0
    for d in range(N):
        for a in df[f[d]]:
            x = g[a]
            v = g[d]
            q[(x, v)] += 1/(N*len(df[f[d]]))
            z = h[a]
            for c in dg[g[d]]:
                yy = vadd(x, (c, 0, 0, 0, 0), p)  # replaced below: c is a full group element
                # Directions are vectors in H, encoded in the AP triples only through d.
                # Decode d and c to full vectors outside the hot x/y representation.
                raise RuntimeError("internal: vector direction decoding must be supplied")
    return {}


def vector_directions(p):
    out = []
    for a in itertools.product(range(p), repeat=3):
        for b in itertools.product(range(p), repeat=2):
            out.append(a+b)
    return out


def chain_stats_vector(p, f, g, h, dirs):
    N = p**5
    logm = math.log(p**3)
    df, dg = defaultdict(list), defaultdict(list)
    for d in range(N):
        df[f[d]].append(d)
        dg[g[d]].append(d)
    q = defaultdict(float)
    ylaw = defaultdict(float)
    joint = defaultdict(float)
    wlaw = defaultdict(float)
    habc = math.log(N)/logm + sum(math.log(len(df[f[d]]))+math.log(len(dg[g[d]]))
                                  for d in range(N))/(N*logm)
    recovery_count = 0
    for d in range(N):
        for a in df[f[d]]:
            x, v = g[a], g[d]
            q[(x, v)] += 1/(N*len(df[f[d]]))
            z = h[a]
            for c in dg[g[d]]:
                wt = 1/(N*len(df[f[d]])*len(dg[g[d]]))
                yy = vadd(x, dirs[c], p)
                ww = vadd(f[d], dirs[c], p, 2)
                ylaw[yy] += wt
                joint[(z, ww)] += wt
                wlaw[ww] += wt
                assert vadd(x, dirs[c], p) == yy
                assert vadd(z, ww, p) == vadd(yy, yy, p)
                # (A,Y) recovers c; (U,V) recovers d; (U,W) recovers c.
                assert vadd(yy, x, p, -1) == dirs[c]
                assert vadd(v, f[d], p, -1) == dirs[d]
                assert vadd(ww, f[d], p, -1) == tuple((2*t) % p for t in dirs[c])
                recovery_count += 1
    stats = {"x_s": entropy(Counter(f.values()), logm),
             "x_u": entropy(Counter(g.values()), logm),
             "x_r": entropy(Counter(h.values()), logm),
             "q": entropy(q, logm), "y": entropy(ylaw, logm),
             "z_r": entropy(wlaw, logm), "joint": entropy(joint, logm),
             "habc": habc, "recoveries": recovery_count}
    stats["w"] = habc-stats["joint"]
    stats["b_r"] = stats["joint"]-stats["y"]
    stats["a_y"] = habc-stats["y"]
    stats["K"] = stats["x_r"]+stats["z_r"]-stats["joint"]
    return stats


def main():
    import sys
    p = int(sys.argv[1]) if len(sys.argv) > 1 else 5
    maxc = int(sys.argv[2]) if len(sys.argv) > 2 else 60
    trials = int(sys.argv[3]) if len(sys.argv) > 3 else 3
    components, X, Y, Z, uncovered = build(p, maxc)
    print("BUILD RESULT p", p, "components", len(components), "uncovered", len(uncovered),
          "union_supports", (len(X), len(Y), len(Z)), "N", p**5, flush=True)
    if uncovered:
        print("FAILED FULL DIRECTION COVER", flush=True)
        return
    dirs = vector_directions(p)
    for trial in range(trials):
        multiplier = (1, 2, 5, 10)[trial % 4]
        f, g, h = choose_f_core(p, components, multiplier)
        assert all(vadd(f[d], dirs[d], p) == g[d] for d in range(p**5))
        assert all(vadd(g[d], dirs[d], p) == h[d] for d in range(p**5))
        stats = chain_stats_vector(p, f, g, h, dirs)
        print("TRIAL", trial, "multiplier", multiplier,
              {k: round(v, 9) if isinstance(v, float) else v for k, v in stats.items()}, flush=True)
    print("TARGET joint<=37/15=2.466666..., w>=8/15, K>=1/30 at q=2,y=5/3,x_s=x_u=x_v=1")
    print("DIAGNOSTIC float64 entropies; fixed finite-field graph, not all-height rational extremality")


if __name__ == "__main__":
    main()
