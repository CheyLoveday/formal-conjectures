#!/usr/bin/env python3
"""
Round-12 / member m9 (direction d16, limit-object reconstruction): exact checks.

Objects (frozen source, Davis strict.md Section 2 + Round-11 GEOMETRY.md Section 1):
  * a finite direction-unique rational graph G = {(a,d)} in one-dimensional line
    coordinates, P_t(a,d) = a + t*d;
  * the genuine three-line chain for parameters (s,u,v): B uniform on G,
    A uniform on the s-fibre of P_s(B), C uniform on the v-fibre of P_v(B),
    walk mass 1/(N deg_s(B) deg_v(B));
  * the output at slope r and cut c:  Y = P_u(A) + c d(C), Z_r = P_r(A),
    W_r = U + lambda_r d(C), lambda_r = c (r-s)/(r-u).

Checked claims (all identities are EXACT, in integers / Fractions):
  C1  slope partition of the legal Y-fibre: for every walk xi,
      sum over r in Q of (L_r(xi) - 1) = n_{y(xi)} - 1, where L_r(xi) counts the
      walks sharing (Z_r, Y) with xi and n_y counts the walks sharing Y.
      Direct grouping and the pair-slope enumeration must agree slope by slope.
  C2  dyadic-bin version: sum over r of (L_{r,J(xi)}(xi) - 1) <= n_{y,J(xi)} - 1.
  C1b fibre second moment: for each Y-fibre and each slope r,
      sum over the fibre's walks of (L_r - 1) = sum_z L_r(z,y)^2 - n_y, and the total over all
      slopes is n_y (n_y - 1) (ordered pairs of walks of the fibre).
  C3  reservoir identities: sum_z n_z(n_z-1) over one slope equals the number of
      ordered line pairs colliding at that slope; summed over all slopes it is N(N-1).
  C4  walk law: A, B, C marginals uniform on G; total walk mass 1.
Diagnostics (floating point, NOT certificates): walk-weighted log-fibre sizes,
slicing loss log(n_{Y,J}/L_{r,J}) per slope; used only to display where the
countermodels lose the budget. D1 is a floating sanity check of the averaged spread
inequality (Lemma 3 of LIMIT_OBJECT.md) on three slope sets.
Countermodel coverage: the Round-11 m7 62-line and 45-line graphs, with the
outer-cap failures listed exactly.
Hostile control: a walk whose Y-fibre has companions at one small-height slope but
none at another (the identity does not force equity).
Random replay: random direction-unique graphs, several seeds.
"""
from fractions import Fraction as F
from collections import defaultdict, Counter
import math, random, hashlib, json, sys

OUT = {"script_sha256": hashlib.sha256(open(__file__, "rb").read()).hexdigest()}


def bits(n):
    return n.bit_length() - 1


def build_graph(X, Y, Z):
    """Round-11 m7 construction: one witnessing pair per distinct nonzero difference."""
    Xs, Ys, Zs = set(X), set(Y), set(Z)
    witness = {}
    for x in X:
        for y in Y:
            if 2 * y - x in Zs:
                d = y - x
                if d != 0 and d not in witness:
                    witness[d] = (x, y)
    G = [(F(x), F(d)) for d, (x, y) in sorted(witness.items())]
    return G


def chain(G, s, u, v, r, c):
    """Enumerate every legal walk with exact data. Returns walks, degree maps."""
    N = len(G)
    bys, byv = defaultdict(list), defaultdict(list)
    for i, (a, d) in enumerate(G):
        bys[a + s * d].append(i)
        byv[a + v * d].append(i)
    deg_s = {k: len(l) for k, l in bys.items()}
    deg_v = {k: len(l) for k, l in byv.items()}
    lam = None
    if r != u:
        lam = c * (r - s) / (r - u)
    walks = []
    for b, (a, d) in enumerate(G):
        U = a + s * d
        V = a + v * d
        for A in bys[U]:
            aA, dA = G[A]
            X = aA + u * dA
            Zr = aA + r * dA
            for C in byv[V]:
                D = G[C][1]
                Y = X + c * D
                Wr = (U + lam * D) if lam is not None else None
                walks.append({
                    "A": A, "B": b, "C": C, "U": U, "V": V, "Y": Y, "Z": Zr, "W": Wr,
                    "w": F(1, N * deg_s[U] * deg_v[V]),
                    "bin": (bits(deg_s[U]), bits(deg_v[V])),
                })
    return walks, deg_s, deg_v


def check_identity(G, walks, r):
    """C1/C2/C1b: pair-slope enumeration vs direct grouping, for every walk and every Y-fibre."""
    byY = defaultdict(list)
    for k, x in enumerate(walks):
        byY[x["Y"]].append(k)
    byZY = defaultdict(int)
    for x in walks:
        byZY[(x["Z"], x["Y"])] += 1
    slope_sum_total = 0
    for y, idx in byY.items():
        n_y = len(idx)
        fib_pairs = Counter()      # companions at each slope, summed over the fibre
        fib_direct = {}            # for each slope: sum_z L_r(z,y)^2 - n_y (direct grouping)
        for k in idx:
            x = walks[k]
            a0, d0 = G[x["A"]]
            comp = Counter()
            comp_bin = Counter()
            for k2 in idx:
                if k2 == k:
                    continue
                a1, d1 = G[walks[k2]["A"]]
                if d1 == d0:
                    return False, "direction collision (not direction-unique)", None
                rr = -(a1 - a0) / (d1 - d0)
                comp[rr] += 1
                if walks[k2]["bin"] == x["bin"]:
                    comp_bin[rr] += 1
            # C1: each companion lies on exactly one line through A
            if sum(comp.values()) != n_y - 1:
                return False, "C1 sum mismatch", None
            for rr, cnt in comp.items():
                a0r = a0 + rr * d0
                direct = sum(1 for k2 in idx
                             if G[walks[k2]["A"]][0] + rr * G[walks[k2]["A"]][1] == a0r)
                if direct != cnt + 1:
                    return False, "C1 slope-by-slope mismatch", None
                fib_pairs[rr] += cnt
                if rr not in fib_direct:
                    g2 = Counter(G[walks[k2]["A"]][0] + rr * G[walks[k2]["A"]][1] for k2 in idx)
                    fib_direct[rr] = sum(m * m for m in g2.values()) - n_y
            # diagnostic slope r: L_r from grouping equals 1 + companions at r
            if byZY[(x["Z"], x["Y"])] != 1 + comp.get(r, 0):
                return False, "C1 mismatch at diagnostic slope r", None
            # C2
            n_yj = sum(1 for k2 in idx if walks[k2]["bin"] == x["bin"])
            if sum(comp_bin.values()) > n_yj - 1:
                return False, "C2 violated", None
            slope_sum_total += len(comp)
        # C1b: fibre-level second moment, slope by slope, and the total
        for rr, cnt in fib_pairs.items():
            if fib_direct[rr] != cnt:
                return False, "C1b second-moment mismatch", None
        if sum(fib_pairs.values()) != n_y * (n_y - 1):
            return False, "C1b fibre total mismatch", None
    return True, "ok", slope_sum_total


def collision_identity(G, r):
    s = set(r for _, r in G)
    assert len(s) == len(G)
    cnt = Counter(a + r * d for a, d in G)
    at_r = sum(n * (n - 1) for n in cnt.values())
    return at_r


def all_pair_slopes(G):
    N = len(G)
    slopes = Counter()
    for i in range(N):
        a0, d0 = G[i]
        for j in range(i + 1, N):
            a1, d1 = G[j]
            slopes[-(a1 - a0) / (d1 - d0)] += 1
    return slopes


def diagnostics(G, walks, r, c, slopes_scan):
    tot = sum(x["w"] for x in walks)
    assert tot == 1
    N = len(G)
    byY = defaultdict(list)
    for k, x in enumerate(walks):
        byY[x["Y"]].append(k)
    byZYJ = Counter((x["Z"], x["Y"], x["bin"]) for x in walks)
    byYJ = Counter((x["Y"], x["bin"]) for x in walks)
    def wlog(fn):
        return float(sum(x["w"] * math.log(fn(x)) for x in walks if fn(x) > 0))
    E_logL = wlog(lambda x: byZYJ[(x["Z"], x["Y"], x["bin"])])
    E_logNyJ = wlog(lambda x: byYJ[(x["Y"], x["bin"])])
    E_logNy = wlog(lambda x: len(byY[x["Y"]]))
    # per-slope scan: E_w log(n_{Y,J} / L_{r',J})
    scan = {}
    for rr in slopes_scan:
        cnt = Counter((G[x["A"]][0] + rr * G[x["A"]][1], x["Y"], x["bin"]) for x in walks)
        loss = float(sum(x["w"] * math.log(byYJ[(x["Y"], x["bin"])] / cnt[(G[x["A"]][0] + rr * G[x["A"]][1], x["Y"], x["bin"])]) for x in walks))
        scan[str(rr)] = round(loss, 6)
    # D1 (float sanity check of the averaged spread inequality, Lemma 3 / Theorem 4(1))
    d1 = {}
    for name, R in {"scan_all": slopes_scan, "capped_0_1_2": [F(0), F(1), F(2)],
                    "others": [F(t) for t in [-2, -1, F(1, 2), 3, 4, 5]]}.items():
        k = len(R)
        tot = 0.0
        for rr in R:
            cnt = Counter((G[x["A"]][0] + rr * G[x["A"]][1], x["Y"], x["bin"]) for x in walks)
            tot += float(sum(x["w"] * math.log(cnt[(G[x["A"]][0] + rr * G[x["A"]][1], x["Y"], x["bin"])]) for x in walks))
        avg = tot / k
        pr = float(sum(x["w"] for x in walks if byYJ[(x["Y"], x["bin"])] < k))
        rhs = E_logNyJ - math.log(k) + math.log(2) + pr * math.log(1 + k)
        d1[name] = {"k": k, "avg_Ew_logL": round(avg, 9), "rhs": round(rhs, 9),
                    "Pr_w(n<k)": round(pr, 6), "holds": avg <= rhs + 1e-9}
    return {
        "walks": len(walks), "N": N, "logN": round(math.log(N), 6), "D1_spread_inequality_float_check": d1,
        "Ew_log_nY": round(E_logNy, 6), "Ew_log_nYJ": round(E_logNyJ, 6),
        "Ew_log_L_rJ_at_r": round(E_logL, 6),
        "slicing_loss_at_r_nats_over_logN": round((E_logNyJ - E_logL) / math.log(N), 6),
        "slicing_loss_scan_nats": scan,
    }


def hostile_equity_control(G, walks, r, slopes_scan):
    """Find a walk with >=2 companions at one scanned slope and none at another."""
    byY = defaultdict(list)
    for k, x in enumerate(walks):
        byY[x["Y"]].append(k)
    for y, idx in byY.items():
        if len(idx) < 3:
            continue
        for k in idx:
            x = walks[k]
            a0, d0 = G[x["A"]]
            have = {}
            for rr in slopes_scan:
                z = a0 + rr * d0
                have[rr] = sum(1 for k2 in idx if G[walks[k2]["A"]][0] + rr * G[walks[k2]["A"]][1] == z)
            rich = [rr for rr, n in have.items() if n >= 3]
            poor = [rr for rr, n in have.items() if n == 1 and rr != u_global]
            if rich and poor:
                return {"walk_A": (int(a0), int(d0)), "Y": str(x["Y"]), "n_y": len(idx),
                        "slope_with_3plus_companions": [str(t) for t in rich[:4]],
                        "slope_with_no_companion": [str(t) for t in poor[:4]]}
    return None


def projection_sizes(G, ts):
    return {str(t): len({a + t * d for a, d in G}) for t in ts}


def run_model(name, G, s, u, v, r, c):
    global u_global
    u_global = u
    walks, deg_s, deg_v = chain(G, s, u, v, r, c)
    ok, msg, _ = check_identity(G, walks, r)
    # C4 marginals uniform
    N = len(G)
    cntA = Counter(x["A"] for x in walks)
    cntB = Counter()
    for x in walks:
        cntB[x["B"]] += float(x["w"]) * N  # each B carries total mass 1/N
    marg_ok = all(abs(v_ - 1.0) < 1e-12 for v_ in cntB.values()) and len(cntB) == N
    # C3
    pairs = all_pair_slopes(G)
    c3a = (sum(pairs.values()) * 2 == N * (N - 1))
    c3b = (collision_identity(G, r) == 2 * sum(n for rr, n in pairs.items() if rr == r))
    # walk law check: for every A exactly mass 1/N
    massA = defaultdict(F)
    for x in walks:
        massA[x["A"]] += x["w"]
    c4 = all(m == F(1, N) for m in massA.values()) and len(massA) == N
    # C5 exact dyadic bracket: within one (Z_r, Y, J) group the walk masses have
    # max/min < 4, so H(posteror in group) >= log L - log 4 (link entropy/counting forms).
    grp = defaultdict(list)
    for x in walks:
        grp[(x["Z"], x["Y"], x["bin"])].append(x["w"])
    c5 = all(max(l) < 4 * min(l) for l in grp.values())
    scan = [F(t) for t in [-2, -1, F(1, 2), 0, 1, 2, 3, 4, 5]]
    diag = diagnostics(G, walks, r, c, scan)
    hostile = hostile_equity_control(G, walks, r, scan)
    return {"model": name, "N": N, "params": {"s": s, "u": u, "v": v, "r": str(r), "c": str(c)},
            "C1_C2_identity": ok, "C1_C2_message": msg, "C3_pair_slopes_sum_is_N(N-1)": c3a,
            "C3_single_slope_matches_pair_count": c3b, "C4_A_marginal_uniform": c4,
            "C4_B_marginal_uniform": marg_ok, "C5_within_bin_weight_bracket_lt_4": c5,
            "diagnostics_not_certificates": diag,
            "hostile_equity_control": hostile}


X62 = [9, 23, 25, 57, 59, 67, 69, 79, 83, 113, 127, 129]
Y62 = [35, 40, 57, 62, 63, 64, 65, 69, 70, 86, 87, 92]
Z62 = [1, 11, 13, 45, 47, 55, 57, 61, 71, 105, 115, 117]
X45 = [16, 20, 24, 26, 38, 42, 44, 48, 66, 70]
Y45 = [33, 35, 44, 46, 47, 49, 51, 58, 60, 63]
Z45 = [22, 28, 46, 50, 54, 68, 72, 76, 78, 100]

results = []
G62 = build_graph(X62, Y62, Z62)
G45 = build_graph(X45, Y45, Z45)
assert len(G62) == 62 and len(G45) == 45, (len(G62), len(G45))
ts = [F(t) for t in [-2, -1, F(1, 3), F(1, 2), F(2, 3), 3, 4, 5, 7, 10]]
sizes62 = projection_sizes(G62, ts)
results.append(run_model("m7_62_line_graph_diag_s1_u2_v2_r0_c-2", G62, 1, 2, 2, 0, -2))
results.append(run_model("m7_62_line_graph_alt_s0_u1_v2_r3_c1", G62, 0, 1, 2, 3, 1))
results.append(run_model("m7_45_line_graph_diag_s0_u1_v1_r2_c1", G45, 0, 1, 1, 2, 1))
results.append({"model": "m7_62_outer_caps", "projection_sizes": {k: int(v) for k, v in sizes62.items()},
                "slopes_outside_0_1_2_with_size_above_2x12": [k for k, v in sizes62.items() if v > 24]})
sizes45 = projection_sizes(G45, ts)
results.append({"model": "m7_45_outer_caps", "projection_sizes": {k: int(v) for k, v in sizes45.items()},
                "slopes_outside_0_1_2_with_size_above_2x10": [k for k, v in sizes45.items() if v > 20]})

# random replay
rnd_ok = True
rnd_runs = 0
for seed in range(24):
    rng = random.Random(20261229 + seed)
    n = rng.randint(6, 22)
    dirs = rng.sample([d for d in range(-40, 41) if d != 0], n)
    G = [(F(rng.randint(-30, 30)), F(d)) for d in dirs]
    while True:
        s, u, v, r = rng.sample(range(-4, 5), 4)
        c = F(rng.randint(1, 4), rng.randint(1, 3))
        if s != v and r != s and r != u:
            break
    walks, _, _ = chain(G, s, u, v, r, c)
    if not walks:
        continue
    ok, msg, _ = check_identity(G, walks, r)
    rnd_runs += 1
    if not ok:
        rnd_ok = False
        results.append({"random_seed": seed, "FAILED": msg})
        break
results.append({"random_replay": {"runs": rnd_runs, "all_identity_checks_pass": rnd_ok, "seeds": "20261229..20261252"}})

OUT["results"] = results
OUT["all_exact_checks_pass"] = all(
    (r.get("C1_C2_identity", True) and r.get("C3_pair_slopes_sum_is_N(N-1)", True)
     and r.get("C3_single_slope_matches_pair_count", True) and r.get("C4_A_marginal_uniform", True)
     and r.get("C4_B_marginal_uniform", True) and r.get("C5_within_bin_weight_bracket_lt_4", True)) for r in results if "model" in r and "N" in r
) and rnd_ok
json.dump(OUT, open("checks.out", "w"), indent=1, default=str)
print(json.dumps(OUT, indent=1, default=str))
if not OUT["all_exact_checks_pass"]:
    sys.exit(1)
