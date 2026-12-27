#!/usr/bin/env python3
"""Exact finite multi-fiber graph certificate; standard library only.

The graph is in (Z/5Z)^6. Entropies are normalized by log(64) = 6 log(2).
All probability masses are Fractions. Displayed entropy intervals use rational
lower/upper bounds for logarithms; no floating point is used in a verdict.
"""
from __future__ import annotations

import json
from collections import defaultdict
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parent
MOD = 5
PARAM = (0, 3, 1)  # 0, 1/2, 1 in F_5
PARAM_TEXT = ("0", "1/2", "1")
N = 1024
LOG_M_DEN = 6
H = Fraction(5, 3)
TARGET_JOINT = Fraction(37, 15)
OLD_JOINT = Fraction(5, 2)
TARGET_W = Fraction(8, 15)
OLD_W = Fraction(1, 2)
TARGET_K = Fraction(1, 30)
TERMS = 14
SCALE = 10 ** 18


def vadd(a, b, ca=1, cb=1):
    return tuple((ca * x + cb * y) % MOD for x, y in zip(a, b))


def vscale(a, c):
    return tuple((c * x) % MOD for x in a)


def proj(line, t):
    x, y, _ = line
    tv = PARAM[t]
    return tuple(((1 - tv) * x[j] + tv * y[j]) % MOD for j in range(6))


def direction(line):
    x, y, _ = line
    return tuple((y[j] - x[j]) % MOD for j in range(6))


def inv(a):
    a %= MOD
    if not a:
        raise ZeroDivisionError("zero has no inverse in F_5")
    return pow(a, -1, MOD)


def add(dist, key, weight):
    dist[key] += weight


def floor_scaled(x):
    return (x.numerator * SCALE) // x.denominator


def ceil_scaled(x):
    return -((-x.numerator * SCALE) // x.denominator)


def scaled_log_fraction(x):
    nlo, nhi = log_int_bounds(x.numerator)
    dlo, dhi = log_int_bounds(x.denominator)
    return floor_scaled(nlo - dhi), ceil_scaled(nhi - dlo)


def entropy_bounds(dist):
    """Outward fixed-scale integer interval for natural-log entropy."""
    mass = sum(dist.values(), Fraction(0))
    assert mass == 1, ("nonprobability law", mass, len(dist))
    lo = hi = 0
    for p in dist.values():
        if not p:
            continue
        llo, lhi = scaled_log_fraction(p)
        # llo <= log(p) <= lhi < 0, with logs stored at SCALE.
        lo += floor_scaled(-p * lhi / SCALE)
        hi += ceil_scaled(-p * llo / SCALE)
    return Fraction(lo, SCALE), Fraction(hi, SCALE)


_LOG2 = {}
_LOGINT = {}


def _atanh_log_bounds(m, terms=TERMS):
    """Bounds log(m) for 1 <= m <= 2 using the atanh series."""
    m = Fraction(m)
    z = (m - 1) / (m + 1)
    z2 = z * z
    term = z
    series = Fraction(0)
    for j in range(terms):
        series += 2 * term / (2 * j + 1)
        term *= z2
    # term is now z^(2*terms+1); this is a rigorous tail majorant.
    tail = 2 * term / ((2 * terms + 1) * (1 - z2))
    return series, series + tail


def log2_bounds():
    if TERMS not in _LOG2:
        _LOG2[TERMS] = _atanh_log_bounds(Fraction(2))
    return _LOG2[TERMS]


def log_int_bounds(n):
    if n == 1:
        return Fraction(0), Fraction(0)
    key = (n, TERMS)
    if key in _LOGINT:
        return _LOGINT[key]
    k = n.bit_length() - 1
    m = Fraction(n, 1 << k)
    l2lo, l2hi = log2_bounds()
    lmlo, lmhi = _atanh_log_bounds(m)
    ans = (k * l2lo + lmlo, k * l2hi + lmhi)
    _LOGINT[key] = ans
    return ans


def log_fraction_bounds(x):
    nlo, nhi = log_int_bounds(x.numerator)
    dlo, dhi = log_int_bounds(x.denominator)
    return nlo - dhi, nhi - dlo


def normalized_bounds(bounds):
    lo, hi = bounds
    l2lo, l2hi = log2_bounds()
    dlo, dhi = LOG_M_DEN * l2lo, LOG_M_DEN * l2hi
    return lo / dhi, hi / dlo


def sub_bounds(a, b):
    return a[0] - b[1], a[1] - b[0]


def add_bounds(a, b):
    return a[0] + b[0], a[1] + b[1]


def midpoint(bounds):
    return float((bounds[0] + bounds[1]) / 2)


def outward_rational(x, lower, places=12):
    """Conservative small rational endpoint, never rounding toward the interior."""
    scale = 10 ** places
    q, rem = divmod(x.numerator * scale, x.denominator)
    if not lower and rem:
        q += 1
    return str(Fraction(q, scale))


def enc_bounds(bounds):
    nlo, nhi = normalized_bounds(bounds)
    return {
        "natural_log_lower": outward_rational(bounds[0], True),
        "natural_log_upper": outward_rational(bounds[1], False),
        "normalized_lower": outward_rational(nlo, True),
        "normalized_upper": outward_rational(nhi, False),
        "normalized_midpoint": midpoint((nlo, nhi)),
        "normalized_radius": float((nhi - nlo) / 2),
    }


def marginal(lines, t):
    out = defaultdict(Fraction)
    for line in lines:
        add(out, proj(line, t), Fraction(1, len(lines)))
    return out


def chain_indices(lines, s, v):
    bs, bv = defaultdict(list), defaultdict(list)
    for i, line in enumerate(lines):
        bs[proj(line, s)].append(i)
        bv[proj(line, v)].append(i)
    return bs, bv


def q_law(lines, s, u, v, bs=None):
    if bs is None:
        bs, _ = chain_indices(lines, s, v)
    out = defaultdict(Fraction)
    for ib, b in enumerate(lines):
        ids = bs[proj(b, s)]
        wt = Fraction(1, len(lines) * len(ids))
        vv = proj(b, v)
        for ia in ids:
            add(out, (proj(lines[ia], u), vv), wt)
    return out


def habc_bounds(lines, bs, bv, s, v):
    nlo, nhi = log_int_bounds(len(lines))
    lo, hi = floor_scaled(nlo), ceil_scaled(nhi)
    elo = ehi = 0
    for b in lines:
        da = len(bs[proj(b, s)])
        dc = len(bv[proj(b, v)])
        for d in (da, dc):
            dlo, dhi = log_int_bounds(d)
            elo += floor_scaled(Fraction(dlo, len(lines)))
            ehi += ceil_scaled(Fraction(dhi, len(lines)))
    return Fraction(lo + elo, SCALE), Fraction(hi + ehi, SCALE)


def chain_laws(lines, s, u, v, r, coefficients, full=False, posterior=False):
    """Sample the exact genuine chain; return requested output laws."""
    bs, bv = chain_indices(lines, s, v)
    ys = {c: defaultdict(Fraction) for c in coefficients}
    ws = {c: defaultdict(Fraction) for c in coefficients} if full else None
    joints = {c: defaultdict(Fraction) for c in coefficients} if full else None
    zlaw = marginal(lines, r) if full else None
    post_joint = defaultdict(Fraction) if posterior else None
    post_output = defaultdict(Fraction) if posterior else None
    ci_joint = defaultdict(Fraction) if posterior else None
    ci_au = defaultdict(Fraction) if posterior else None
    ci_du = defaultdict(Fraction) if posterior else None
    ci_u = defaultdict(Fraction) if posterior else None
    markov_uzw = defaultdict(Fraction) if posterior else None
    markov_uz = defaultdict(Fraction) if posterior else None
    markov_uw = defaultdict(Fraction) if posterior else None
    recovery_count = 0
    habc = habc_bounds(lines, bs, bv, s, v)
    dir_decode = {direction(line): i for i, line in enumerate(lines)}
    join_decode = {}
    for i, line in enumerate(lines):
        key = (proj(line, s), proj(line, v))
        assert key not in join_decode, "two projections do not recover a line"
        join_decode[key] = i
    for ib, b in enumerate(lines):
        a_ids = bs[proj(b, s)]
        c_ids = bv[proj(b, v)]
        wt = Fraction(1, len(lines) * len(a_ids) * len(c_ids))
        for ia in a_ids:
            a = lines[ia]
            z = proj(a, r)
            ubase = proj(a, s)
            for ic in c_ids:
                c_line = lines[ic]
                d = direction(c_line)
                for c in coefficients:
                    y = vadd(proj(a, u), d, 1, c)
                    add(ys[c], y, wt)
                    lam = c * (PARAM[r] - PARAM[s]) * inv(PARAM[r] - PARAM[u]) % MOD
                    w = vadd(proj(b, s), d, 1, lam)
                    if full:
                        add(ws[c], w, wt)
                        add(joints[c], (z, w), wt)
                    # Every recovery is checked directly on the sampled law.
                    d_rec = vscale(vadd(y, proj(a, u), 1, -1), inv(c))
                    assert d_rec == d
                    assert dir_decode[d_rec] == ic
                    assert join_decode[(proj(a, s), proj(c_line, v))] == ib
                    alpha = (PARAM[u] - PARAM[s]) * inv(PARAM[r] - PARAM[s]) % MOD
                    beta = (PARAM[r] - PARAM[u]) * inv(PARAM[r] - PARAM[s]) % MOD
                    assert vadd(z, w, alpha, beta) == y
                    u_rec = proj(b, s)
                    d_from_w = vscale(vadd(w, u_rec, 1, -1), inv(lam))
                    assert d_from_w == d
                    assert dir_decode[d_from_w] == ic
                    assert join_decode[(u_rec, proj(c_line, v))] == ib
                    recovery_count += 1
                    if posterior and c == coefficients[0]:
                        add(post_joint, (z, y, ubase), wt)
                        add(post_output, (z, y), wt)
                        add(ci_joint, (ubase, ia, d), wt)
                        add(ci_au, (ubase, ia), wt)
                        add(ci_du, (ubase, d), wt)
                        add(ci_u, ubase, wt)
                        add(markov_uzw, (ubase, z, w), wt)
                        add(markov_uz, (ubase, z), wt)
                        add(markov_uw, (ubase, w), wt)
    result = {"ys": ys, "habc": habc, "q": q_law(lines, s, u, v, bs),
              "recovery_count": recovery_count}
    if full:
        result.update({"ws": ws, "joints": joints, "zlaw": zlaw})
    if posterior:
        # A and D are independent conditional on U=P_s(A)=P_s(B).
        for (ub, ia, d), p in ci_joint.items():
            pu = ci_u[ub]
            assert p * pu == ci_au[(ub, ia)] * ci_du[(ub, d)]
        # Z and W are independent conditional on U for the posterior coefficient.
        for (ub, z, w), p in markov_uzw.items():
            assert p * ci_u[ub] == markov_uz[(ub, z)] * markov_uw[(ub, w)]
        result.update({"post_joint": post_joint, "post_output": post_output})
    return result


def full_stats(laws, c):
    hy = entropy_bounds(laws["ys"][c])
    hw = entropy_bounds(laws["ws"][c])
    hz = entropy_bounds(laws["zlaw"])
    hj = entropy_bounds(laws["joints"][c])
    habc = laws["habc"]
    w = sub_bounds(habc, hj)
    k = sub_bounds(add_bounds(hz, hw), hj)
    b = sub_bounds(hj, hy)
    ay = sub_bounds(habc, hy)
    return {"y": hy, "x_r": hz, "z_r": hw, "joint": hj,
            "w": w, "K": k, "b_r": b, "a_y": ay}


def export_posteriors(laws, path):
    by_output = defaultdict(list)
    for (z, y, u), p in laws["post_joint"].items():
        by_output[(z, y)].append((u, p))
    candidates = []
    for output, rows in by_output.items():
        if len(rows) < 2:
            continue
        total = laws["post_output"][output]
        candidates.append((len(rows), output, rows, total))
    candidates.sort(key=lambda item: (item[0], item[1]))
    chosen = []
    used_y = set()
    for _, output, rows, total in candidates:
        z, y = output
        if y in used_y:
            continue
        posterior = []
        collision = Fraction(0)
        for u, mass in sorted(rows):
            p = mass / total
            collision += p * p
            posterior.append({"U_mod5": list(u), "probability": str(p)})
        assert sum((Fraction(row["probability"]) for row in posterior), Fraction(0)) == 1
        chosen.append({"Z_mod5": list(z), "Y_mod5": list(y),
                       "output_probability": str(total),
                       "posterior": posterior,
                       "collision_probability": str(collision)})
        used_y.add(y)
        if len(chosen) == 2:
            break
    assert len(chosen) == 2 and chosen[0]["Y_mod5"] != chosen[1]["Y_mod5"]
    payload = {
        "law": "genuine B-uniform chain, then A and C uniform in their joining fibers",
        "base_variable": "U=P_s(A)=P_s(B); (U,Z) recovers A",
        "two_distinct_Y_fibers": chosen,
    }
    path.write_text(json.dumps(payload, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    return chosen


def main():
    raw = json.loads((ROOT / "graph.json").read_text(encoding="utf-8"))
    lines = [tuple(tuple(int(v) for v in coord) for coord in triple) for triple in raw]
    assert len(lines) == N and len(set(lines)) == N
    assert all(len(triple) == 3 and all(len(coord) == 6 for coord in triple) for triple in lines)
    # Exact integer zero-sum provenance; no parity-separation claim is made.
    assert all(triple[0][j] + triple[1][j] + triple[2][j] == 0
               for triple in lines for j in range(6))
    assert len({direction(line) for line in lines}) == N
    supports = [len({proj(line, t) for line in lines}) for t in range(3)]
    assert supports == [64, 64, 64]
    # Two distinct projections recover A for every orientation used below.
    for s, u, r in ((s, u, r) for s in range(3) for u in range(3) for r in range(3)
                    if s != u and r != s and r != u):
        assert len({(proj(line, s), proj(line, r)) for line in lines}) == N
        assert len({(proj(line, r), proj(line, u)) for line in lines}) == N

    coefficients = (1, 2, 3, 4)
    rows = []
    for s, v in ((s, v) for s in range(3) for v in range(3) if s != v):
        for u in range(3):
            if u == s:
                continue
            r = next(t for t in range(3) if t != s and t != u)
            laws = chain_laws(lines, s, u, v, r, coefficients, full=False)
            qb = entropy_bounds(laws["q"])
            row = {"s": PARAM_TEXT[s], "u": PARAM_TEXT[u], "v": PARAM_TEXT[v],
                   "r": PARAM_TEXT[r], "q": enc_bounds(qb),
                   "y_by_c": {str(c): enc_bounds(entropy_bounds(laws["ys"][c]))
                              for c in coefficients}}
            rows.append(row)
            print(f"s={row['s']} u={row['u']} v={row['v']} r={row['r']} "
                  f"q={midpoint(normalized_bounds(qb)):.9f} "
                  + " ".join(f"y(c={c})={midpoint(normalized_bounds(entropy_bounds(laws['ys'][c]))):.9f}"
                             for c in coefficients), flush=True)

    def q_upper(row):
        return Fraction(row["q"]["normalized_upper"])
    assert all(q_upper(row) < 2 for row in rows)
    top = max(rows, key=lambda row: row["q"]["normalized_midpoint"])
    s, u, v, r = (PARAM_TEXT.index(top[k]) for k in ("s", "u", "v", "r"))
    top_laws = chain_laws(lines, s, u, v, r, coefficients, full=True, posterior=True)
    profiles = {}
    for c in coefficients:
        stats = full_stats(top_laws, c)
        profiles[str(c)] = {name: enc_bounds(bounds) for name, bounds in stats.items()}
        print(f"FULL c={c}: " + " ".join(
            f"{name}={midpoint(normalized_bounds(bounds)):.9f}"
            for name, bounds in stats.items()), flush=True)
    chosen = export_posteriors(top_laws, ROOT / "posteriors.json")
    print("two posterior bases Y:", chosen[0]["Y_mod5"], chosen[1]["Y_mod5"])
    print("posterior supports:", len(chosen[0]["posterior"]), len(chosen[1]["posterior"]))
    print("posterior collisions:", chosen[0]["collision_probability"], chosen[1]["collision_probability"])

    max_q_upper = max(q_upper(row) for row in rows)
    y_min_lower = min(Fraction(row["y_by_c"][str(c)]["normalized_lower"])
                      for row in rows for c in coefficients)
    result = {
        "representation": "exact graph and genuine probability law in (Z/5Z)^6; not merely an entropy assignment",
        "scope": "fixed finite three-slope model; not a growing-height extremal sequence and not a full-premise counterexample",
        "N": N, "M": 64, "h": str(H),
        "projection_supports": supports,
        "direction_unique_mod5": True,
        "orientation_count": len(rows), "coefficient_count_per_orientation": len(coefficients),
        "targets": {"joint": str(TARGET_JOINT), "old_joint": str(OLD_JOINT),
                    "w": str(TARGET_W), "old_w": str(OLD_W), "K": str(TARGET_K)},
        "all_q_normalized_upper_below_2": True,
        "max_q_normalized_upper_exact": str(max_q_upper),
        "max_q_upper_minus_2_exact": str(max_q_upper - 2),
        "min_y_normalized_lower": str(y_min_lower),
        "min_y_lower_minus_h_exact": str(y_min_lower - H),
        "orientations": rows,
        "q_maximizing_orientation": top,
        "q_maximizing_full_profiles": profiles,
        "conditional_independence_A_D_given_U": True,
        "conditional_independence_Z_W_given_U": True,
        "two_base_posterior_file": "posteriors.json",
    }
    (ROOT / "certificate.json").write_text(json.dumps(result, indent=2, sort_keys=True) + "\n",
                                            encoding="utf-8")
    print("TARGETS: joint 37/15 vs old 5/2; w 8/15 vs old 1/2; K 1/30 vs old 0")
    print("EXACT VERDICT: every one of 12 q values is rigorously below 2; Sat(5/3) fails in this graph")
    print("SCOPE: fixed finite graph only; no moving-height, global-q, J-stratification, or asymptotic claim")
    print("ALL EXACT GRAPH, RECOVERY, PROBABILITY, POSTERIOR, AND INTERVAL CHECKS PASS")


if __name__ == "__main__":
    main()
