#!/usr/bin/env python3
"""Exact dyadic/adverse-fibre controls for the genuine sampled chain.

Member m2 (Flash 2), swarm smy7zdvbv, direction d6.
All structural identities, weights, counts, max atoms and comparisons are
checked in exact rational / integer arithmetic.  Logarithms are evaluated in
rigorous rational interval arithmetic via the atanh series, so the asymptotic
comparisons printed at the end are certified bounds, not floating-point
diagnostics.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import log2
import sys

# ---------------------------------------------------------------------------
# Exact rational vector helpers
# ---------------------------------------------------------------------------

def v_add(x, y):
    return tuple(a + b for a, b in zip(x, y))


def v_sub(x, y):
    return tuple(a - b for a, b in zip(x, y))


def v_mul(t, x):
    return tuple(t * a for a in x)


def P(t, line):
    a, d = line
    return v_add(a, v_mul(Fraction(t), d))


# ---------------------------------------------------------------------------
# Rigorous log2 interval arithmetic (Fractions)
# ---------------------------------------------------------------------------

def _atanh_series(z, terms):
    """Return (lower, upper) for atanh(z), 0 <= z < 1, z rational."""
    s = Fraction(0)
    zp = z
    z2 = z * z
    for k in range(terms):
        s += zp / (2 * k + 1)
        zp *= z2
    # atanh(z) - sum_{k<terms} z^{2k+1}/(2k+1) <= z^{2terms+1}/((2terms+1)(1-z^2))
    if z == 1:
        raise ValueError('atanh singular')
    rem = zp / ((2 * terms + 1) * (1 - z2)) if z != 0 else Fraction(0)
    return s, s + rem


def log2_interval(x, terms=10):
    """Certified rational interval (lo, hi) with lo <= log2(x) <= hi."""
    if not isinstance(x, Fraction):
        x = Fraction(x)
    if x <= 0:
        raise ValueError('log2 of nonpositive')
    # write x = 2**m * y with 1 <= y < 2
    num, den = x.numerator, x.denominator
    m = num.bit_length() - den.bit_length()
    while Fraction(2) ** m > x:
        m -= 1
    while Fraction(2) ** (m + 1) <= x:
        m += 1
    y = x / (Fraction(2) ** m)
    z = (y - 1) / (y + 1)
    sy_lo, sy_hi = _atanh_series(z, terms)
    # ln y = 2 atanh(z)
    ly_lo, ly_hi = 2 * sy_lo, 2 * sy_hi
    # ln 2 = 2 atanh(1/3)
    l2_lo, l2_hi = _atanh_series(Fraction(1, 3), terms)
    l2_lo, l2_hi = 2 * l2_lo, 2 * l2_hi
    # log2 = m + ln(y)/ln2
    if ly_lo >= 0:
        lo = Fraction(m) + ly_lo / l2_hi
        hi = Fraction(m) + ly_hi / l2_lo
    else:
        lo = Fraction(m) + ly_lo / l2_lo
        hi = Fraction(m) + ly_hi / l2_hi
    return lo, hi


def log2_frac_bound(x, terms=10):
    lo, hi = log2_interval(x, terms)
    return lo, hi


# ---------------------------------------------------------------------------
# Genuine sampled chain over exact rational lines
# ---------------------------------------------------------------------------

def build_chain_rational(lines, s, v, u, r, c):
    """Genuine chain B uniform; A uniform in P_s(B)-fiber; C uniform in P_v(B)-fiber.

    Returns rows, Nlines, deg_s, deg_v.  Each row carries the line indices and
    the degree product.  Projections are computed with exact Fractions.
    """
    lines = [(tuple(Fraction(x) for x in a), tuple(Fraction(x) for x in d))
             for (a, d) in lines]
    # direction uniqueness
    dirs = [line[1] for line in lines]
    assert len(set(dirs)) == len(dirs), 'directions not unique'
    by_s = defaultdict(list)
    by_v = defaultdict(list)
    for i, g in enumerate(lines):
        by_s[P(s, g)].append(i)
        by_v[P(v, g)].append(i)
    deg_s = {k: len(val) for k, val in by_s.items()}
    deg_v = {k: len(val) for k, val in by_v.items()}
    rows = []
    for ib, B in enumerate(lines):
        U = P(s, B)
        V = P(v, B)
        for ia in by_s[U]:
            A = lines[ia]
            X = P(u, A)
            Zr = P(r, A)
            for ic in by_v[V]:
                C = lines[ic]
                D = C[1]
                Y = v_add(X, v_mul(Fraction(c), D))
                lam = Fraction(c) * Fraction(r - s, r - u)
                W = v_add(U, v_mul(lam, D))
                rows.append({
                    'A': ia, 'B': ib, 'C': ic,
                    'U': U, 'V': V, 'D': D, 'X': X, 'Y': Y,
                    'Z': Zr, 'W': W,
                    'deg_s': deg_s[U], 'deg_v': deg_v[V],
                })
    Nlines = len(lines)
    return rows, Nlines, deg_s, deg_v


def check_recoveries(rows, lines, s, v, u, r, c, t_second=None):
    """Exact recovery sanity checks on every genuine walk.

    If t_second is supplied (t_second not in {s,u}), also verifies the
    mandatory second-base recovery (S,Y)->T at t=t_second.
    """
    lines = [(tuple(Fraction(x) for x in a), tuple(Fraction(x) for x in d))
             for (a, d) in lines]
    line_set = set(lines)
    alpha = Fraction(u - s, r - s)
    beta = Fraction(r - u, r - s)
    lam = Fraction(c) * Fraction(r - s, r - u)
    if t_second is not None:
        assert t_second not in (s, u)
        alpha_t = Fraction(u - s, t_second - s)
        beta_t = Fraction(t_second - u, t_second - s)
        lam_t = Fraction(c) * Fraction(t_second - s, t_second - u)
    seen_uo = set()
    seen_do = set()
    for row in rows:
        A, B, C = lines[row['A']], lines[row['B']], lines[row['C']]
        U, V, D = row['U'], row['V'], row['D']
        X, Y, Z, W = row['X'], row['Y'], row['Z'], row['W']
        assert P(s, A) == U and P(s, B) == U and P(v, B) == V and P(v, C) == V
        assert D == C[1] and B in line_set and A in line_set and C in line_set
        # two distinct projections recover a line: (U,Z)->A, (U,V)->B
        assert P(r, A) == Z and P(u, A) == X
        # affine interpolation X = alpha Z + beta U, Y = alpha Z + beta W
        assert X == v_add(v_mul(alpha, Z), v_mul(beta, U))
        assert Y == v_add(v_mul(alpha, Z), v_mul(beta, W))
        # (W,Y)->Z and (A,Y)->D->C->V->B
        assert Z == v_mul(1 / alpha, v_sub(Y, v_mul(beta, W)))
        assert W == v_add(U, v_mul(lam, D))
        # mandatory second-base (S,Y)->T at t_second, if requested
        if t_second is not None:
            Tt = P(t_second, A)
            St = v_add(U, v_mul(lam_t, D))
            assert Y == v_add(v_mul(alpha_t, Tt), v_mul(beta_t, St))
            assert Tt == v_mul(1 / alpha_t, v_sub(Y, v_mul(beta_t, St)))
        # (U,O) injective and (D,O) injective on legal walks
        seen_uo.add((U, Z, Y))
        seen_do.add((D, Z, Y))
    assert len(seen_uo) == len(rows), 'U,O is not injective on walks'
    assert len(seen_do) == len(rows), 'D,O is not injective on walks'


# ---------------------------------------------------------------------------
# Exact dyadic statistics
# ---------------------------------------------------------------------------

def dyadic_stats(rows, Nlines, label, check_logs=True):
    """Compute exact rational dyadic fibres and certified entropy bounds."""
    # exact mass Z_o = sum 1/(deg_s deg_v); total sum over walks = Nlines
    total = sum(Fraction(1, row['deg_s'] * row['deg_v']) for row in rows)
    assert total == Nlines, (total, Nlines)
    groups = defaultdict(list)
    for i, row in enumerate(rows):
        groups[(row['Z'], row['Y'])].append(i)

    T = Fraction(0)     # sum_o max_xi w_xi / Nlines
    TJ = Fraction(0)
    EC = Fraction(0)    # E posterior collision = sum_o p_o C_o
    E_invN = Fraction(0)  # E[1/N_o], dyadic effective fibre harmonic mean    # sum_{o,j} max_{xi in(o,j)} w_xi / Nlines
    E_invL = Fraction(0)
    ElogL_lo = Fraction(0)
    ElogL_hi = Fraction(0)
    H_lo = Fraction(0)  # H(U|O) rigorous interval
    H_hi = Fraction(0)
    max_bins = 0
    multi_outputs = 0
    multi_bin_examples = []
    bad_atom_bracket = 0
    max_bin_ratio = Fraction(0)
    n_o = 0
    # for reporting
    output_rows = []
    for o, idx in groups.items():
        n_o += 1
        Z_o = sum(Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in idx)
        p_o = Z_o / Nlines
        w_xi = {i: Fraction(1, rows[i]['deg_s'] * rows[i]['deg_v']) for i in idx}
        maxw = max(w_xi.values())
        a_o = maxw / Z_o
        T += maxw / Nlines
        C_o = sum(w * w for w in w_xi.values()) / (Z_o * Z_o)
        EC += p_o * C_o
        # dyadic bins j=(floor log2 deg_s, floor log2 deg_v)
        by_j = defaultdict(list)
        for i in idx:
            r = rows[i]
            j = (r['deg_s'].bit_length() - 1, r['deg_v'].bit_length() - 1)
            by_j[j].append(i)
        max_bins = max(max_bins, len(by_j))
        if len(by_j) > 1:
            multi_outputs += 1
            if len(multi_bin_examples) < 5:
                multi_bin_examples.append((o, {j: len(v) for j, v in by_j.items()},
                                           a_o, Z_o, p_o))
        # dyadic effective fibre N_o and j*
        jstar = min(j[0] + j[1] for j in by_j)
        N_o = Z_o * (2 ** jstar)
        assert Fraction(1, 4) < N_o <= len(idx)
        E_invN += p_o / N_o
        if not (Fraction(1, 4 * N_o) < a_o <= Fraction(1, N_o)):
            bad_atom_bracket += 1
        # per-bin contributions
        tj_o = Fraction(0)
        for j, ind in by_j.items():
            mw = max(w_xi[i] for i in ind)
            TJ += mw / Nlines
            L = len(ind)
            Zoj = sum(w_xi[i] for i in ind)
            p_oj = Zoj / Nlines
            E_invL += p_oj / L
            lo, hi = log2_interval(Fraction(L), terms=6)  # L integer exact enough
            ElogL_lo += p_oj * lo
            ElogL_hi += p_oj * hi
            tj_o += mw
            # entropy contribution -p_oj * sum pi log pi (walk posterior inside bin)
        if maxw > 0:
            max_bin_ratio = max(max_bin_ratio, tj_o / maxw)
        # entropy H_o = -(sum over walks Pr(ξ) log Pr(ξ))/p_o + log p_o? Use
        # H_o = log2 Z_o + E_pi[log2(1/w)].
        if check_logs:
            zoo_lo, zoo_hi = log2_interval(Z_o, terms=8)
            # H(U|O=o) over U equals over walks; U is injective on fibre so
            # H_o = -sum_{xi} (w/Z_o) log2(w/Z_o).  Compute interval.
            ho_lo = Fraction(0)
            ho_hi = Fraction(0)
            for i in idx:
                pi = w_xi[i] / Z_o
                lo, hi = log2_interval(pi, terms=8)
                ho_lo += -pi * hi
                ho_hi += -pi * lo
            H_lo += p_o * ho_lo
            H_hi += p_o * ho_hi
            la_lo, la_hi = log2_interval(a_o, terms=8)
            # excess H_o - log2(1/a_o) = H_o + log2(a_o)
            exc_lo = ho_lo + la_lo
            exc_hi = ho_hi + la_hi
            output_rows.append((o, p_o, a_o, N_o, jstar, len(by_j),
                                ho_lo, ho_hi, exc_lo, exc_hi))
    assert bad_atom_bracket == 0, bad_atom_bracket
    max_exc_lo = max_exc_hi = None
    if check_logs and output_rows:
        max_exc_lo = max(r[8] for r in output_rows)
        max_exc_hi = max(r[9] for r in output_rows)
    # exact bracket T <= TJ and TJ comparable to E_invL within factor 4
    assert T <= TJ
    assert E_invL / 4 <= TJ <= 4 * E_invL
    assert T * T <= EC <= T
    assert T <= E_invN < 4 * T
    assert E_invN == sum(Fraction(1, Nlines * (2 ** min(j[0] + j[1] for j in {(rows[i]['deg_s'].bit_length()-1, rows[i]['deg_v'].bit_length()-1) for i in idx}))) for idx in groups.values())
    # T_r between 1/(4N) and 1/N * sum_o 2^{-j*}; check using N_o relation
    print(f"=== {label} ===")
    print(f"  lines N={Nlines}, walks={len(rows)}, outputs={n_o}, "
          f"fibre sizes={sorted(Counter(len(v) for v in groups.values()).items())}")
    print(f"  exact T_r={T} ({float(T):.12g}), T_r^(J)={TJ} ({float(TJ):.12g}), "
          f"T_r^(J)/T_r={float(TJ/T):.6g}")
    print(f"  exact E[C_O]={EC} ({float(EC):.12g}); T^2={float(T*T):.12g} <= EC <= T")
    print(f"  exact E[1/N_O]={E_invN} ({float(E_invN):.12g}); T <= E[1/N] < 4T")
    print(f"  exact E[1/L_(O,J)]={E_invL} ({float(E_invL):.12g}), "
          f"TJ/E1L={float(TJ/E_invL):.6g}")
    print(f"  multi-bin outputs={multi_outputs}/{n_o}, max bins per output={max_bins}, "
          f"max per-output T^J_o/T_o={max_bin_ratio}")
    if multi_bin_examples:
        print(f"  sample multi-bin output (o, bin counts, max atom, Z_o, p_o): "
              f"{multi_bin_examples[0][1:]}")
    if check_logs:
        # round-6 dyadic sandwich: ElogL - log4 <= H <= ElogL + H(J)
        Jprob = defaultdict(Fraction)
        for o, idx in groups.items():
            for i in idx:
                r = rows[i]
                j = (r['deg_s'].bit_length() - 1, r['deg_v'].bit_length() - 1)
                Jprob[j] += Fraction(1, r['deg_s'] * r['deg_v']) / Nlines
        log4_lo, log4_hi = log2_interval(Fraction(4), terms=6)
        HJ_lo = Fraction(0)
        HJ_hi = Fraction(0)
        for j, pj in Jprob.items():
            if pj > 0:
                lo, hi = log2_interval(pj, terms=8)
                HJ_lo += -pj * hi
                HJ_hi += -pj * lo
        # Need ElogL - log4 <= H: ElogL_lo - log4_hi <= H_lo? check
        assert H_lo >= ElogL_lo - log4_hi - Fraction(1, 10**5)
        assert H_hi <= ElogL_hi + HJ_hi + Fraction(1, 10**5)
        print(f"  H(U|O) certified interval [{float(H_lo):.12g}, {float(H_hi):.12g}] bits")
        print(f"  max single-output entropy excess H_o-log2(1/a_o) in "
              f"[{float(max_exc_lo):.12g}, {float(max_exc_hi):.12g}] bits "
              f"(dyadic spread S_o+R_o)")
        print(f"  E log2 L_(O,J) certified interval [{float(ElogL_lo):.12g}, "
              f"{float(ElogL_hi):.12g}] bits; H(J) <= {float(HJ_hi):.12g} bits")
        print(f"  dyadic sandwich: Ebranch-log4={float(ElogL_lo-log4_hi):.12g} <= H, "
              f"H <= ElogL+H(J)={float(ElogL_hi+HJ_hi):.12g}")
        # dispersion D = T_r * 2^{H}; check T_r*2^{-H} <= T_r <= 1 and T >= 2^{-H}
        # certified: 2^{-H} <= T via lower bound on T (exact T) and upper H_hi?
        # 2^{-H} <= 2^{-H_lo}; compare T >= 2^{-H_hi}? Since H<=H_hi => 2^{-H} >= 2^{-H_hi}.
        # Jensen guarantees T >= 2^{-H} true; report intervals.
        # compute 2^{-H_hi} interval via exp: log2 of exact T gives H-critical compare
        lt_lo, lt_hi = log2_interval(T, terms=8) if T > 0 else (None, None)
        print(f"  -log2 T in [{float(-lt_hi):.12g}, {float(-lt_lo):.12g}] bits; "
              f"H interval [{float(H_lo):.12g}, {float(H_hi):.12g}]")
    return {
        'T': T, 'TJ': TJ, 'E_invL': E_invL, 'EC': EC, 'E_invN': E_invN,
        'ElogL_lo': ElogL_lo, 'ElogL_hi': ElogL_hi,
        'H_lo': H_lo, 'H_hi': H_hi,
        'groups': groups, 'output_rows': output_rows,
        'multi_outputs': multi_outputs, 'max_bins': max_bins,
    }


# ---------------------------------------------------------------------------
# Graph families
# ---------------------------------------------------------------------------

def graph_216():
    """The round-09/10 216-line rational graph, 46,656 genuine walks."""
    U_VALUES = list(range(6))
    V_VALUES = [4 ** j for j in range(36)]
    lines = [((u % 3, 0), (-u, v)) for u in U_VALUES for v in V_VALUES]
    return lines


def graph_squares(Q):
    """Green-Ruzsa squares graph mod Q: lines (x_d,d), d=1..Q-1."""
    lines = []
    for d in range(1, Q):
        x = (d * d) % Q
        lines.append(((x,), (d,)))
    return lines


def graph_union_216_bush():
    """216-line graph embedded in z=0 plus a 216-line s-bush in z=1 (Q^3)."""
    block1 = []
    for (a, d) in graph_216():
        block1.append(((a[0], a[1], 0), (d[0], d[1], 0)))
    # 216 positive integers avoiding the block-1 second directions 4^j (j<4)
    avoid = {1, 4, 16, 64}
    dirs = []
    n = 2
    while len(dirs) < 216:
        if n not in avoid:
            dirs.append(n)
        n += 1
    block2 = [((0, 0, 1), (0, D, 0)) for D in dirs]
    return block1 + block2


# ---------------------------------------------------------------------------
# Nonlinear finite-field family (independent verification, p=3)
# ---------------------------------------------------------------------------

def nonlinear_chain_p(p):
    """Exact genuine legal chain for the round-10 nonlinear F_p family, p=3."""
    inv2 = pow(2, p - 2, p)
    # Lines parameterized by (l,m,n,a,b) in F_p^5.
    # P_0=(0,0,l,m,n); d=(a,b,-l/2+am+bn,-m,-n).
    lines = []
    for l in range(p):
        for m in range(p):
            for n in range(p):
                for a in range(p):
                    for b in range(p):
                        d3 = (-l * inv2 + a * m + b * n) % p
                        lines.append(((0, 0, l, m, n), (a, b, d3, (-m) % p, (-n) % p)))

    def ff_add(x, y):
        return tuple((a + b) % p for a, b in zip(x, y))

    def ff_mul(t, x):
        return tuple((t * a) % p for a in x)

    def ff_P(t, line):
        return ff_add(line[0], ff_mul(t % p, line[1]))

    # direction uniqueness: d determines l via d3 = -l/2 + a m + b n
    ds = [g[1] for g in lines]
    assert len(set(ds)) == len(ds)
    s, v, u, r, c = 0, 1, 1, 2, 1 % p
    by_s = defaultdict(list)
    by_v = defaultdict(list)
    for i, g in enumerate(lines):
        by_s[ff_P(s, g)].append(i)
        by_v[ff_P(v, g)].append(i)
    deg_s = {k: len(x) for k, x in by_s.items()}
    deg_v = {k: len(x) for k, x in by_v.items()}
    assert set(deg_s.values()) == {p * p}
    assert set(deg_v.values()) == {p * p}
    rows = []
    for ib, B in enumerate(lines):
        U = ff_P(s, B)
        V = ff_P(v, B)
        for ia in by_s[U]:
            A = lines[ia]
            X = ff_P(u, A)
            Z = ff_P(r, A)
            for ic in by_v[V]:
                C = lines[ic]
                D = C[1]
                Y = ff_add(X, ff_mul(c, D))
                lam = (c * (r - s) * pow((r - u) % p, p - 2, p)) % p
                W = ff_add(U, ff_mul(lam, D))
                rows.append({'A': ia, 'B': ib, 'C': ic,
                             'U': U, 'V': V, 'D': D, 'Y': Y, 'Z': Z, 'W': W,
                             'deg_s': deg_s[U], 'deg_v': deg_v[V]})
    return rows, len(lines), p


# ---------------------------------------------------------------------------
# Main checks
# ---------------------------------------------------------------------------

def main():
    print("m2 dyadic/adverse-fibre exact controls; rigorous log intervals (atanh series)")
    # 1. Original 216-line rational graph at r=1 and r=-2.
    lines = graph_216()
    for r in (1, -2):
        rows, N, ds, dv = build_chain_rational(lines, s=0, v=1, u=2, r=r, c=2)
        assert len(rows) == 46656 and N == 216
        assert set(ds.values()) == {72} and set(dv.values()) == {3}
        check_recoveries(rows, lines, 0, 1, 2, r, 2, t_second=3)
        st = dyadic_stats(rows, N, f"216-line rational graph, r={r}")
        expected = {1: (Fraction(13, 18), Fraction(5, 9)),
                    -2: (Fraction(8, 9), Fraction(2, 9))}[r]
        assert st['T'] == expected[0]
        assert st['TJ'] == st['T'] == st['E_invL']
        # H(U|O) certified: interval must contain the exact rational value
        assert st['H_lo'] - Fraction(1, 10**9) <= expected[1] <= st['H_hi'] + Fraction(1, 10**9)

    # 2. Q=105 squares graph, several available r.
    lines = graph_squares(105)
    proj_sizes = {t: len({P(t, g) for g in lines}) for t in (0, 1, 2, 3, 4, -1)}
    assert proj_sizes == {0: 23, 1: 42, 2: 57, 3: 67, 4: 71, -1: 42}
    print(f"Q=105 exact projection sizes: {proj_sizes}")
    for r in (3, 4, -1):
        rows, N, ds, dv = build_chain_rational(lines, s=0, v=1, u=2, r=r, c=1)
        assert len(rows) == 1970 and N == 104
        check_recoveries(rows, lines, 0, 1, 2, r, 1, t_second=5)
        st = dyadic_stats(rows, N, f"Q=105 squares graph, r={r}")
        if r == 3:
            assert st['TJ'] > st['T']
            assert st['multi_outputs'] > 0 and st['max_bins'] >= 2

    # 3. Nonlinear finite-field family p=3.
    rows, N, p = nonlinear_chain_p(3)
    assert N == 243 and len(rows) == 19683
    st_nl = dyadic_stats(rows, N, "nonlinear F_3 family, s=0,u=v=1,r=2,c=1", check_logs=False)
    # explicit uniform p-walk posterior
    group_sizes = Counter(len(v) for v in st_nl['groups'].values())
    assert group_sizes == {p: len(st_nl['groups'])}
    assert st_nl['T'] == Fraction(1, p)
    assert st_nl['TJ'] == st_nl['T'] == st_nl['E_invL']
    print(f"  nonlinear p=3: every output has exactly {p} legal walks; "
          f"T=1/p={st_nl['T']}, all degrees p^2=9, single dyadic bin.")

    # 4. Union graph 216 + bush 216 in Q^3 (mixed J strata, dispersion > 1).
    lines_u = graph_union_216_bush()
    rows, N, ds, dv = build_chain_rational(lines_u, s=0, v=1, u=2, r=1, c=2)
    assert N == 432 and len(rows) == 93312
    check_recoveries(rows, lines_u, 0, 1, 2, 1, 2, t_second=3)
    st_u = dyadic_stats(rows, N, "union 216 graph + 216-line s-bush, r=1")
    assert st_u['multi_outputs'] == 0  # each output stays in one block/bin
    # T > 2^{-H}: check via log intervals: log2 T > -H
    T_lo, T_hi = log2_interval(st_u['T'], terms=8)
    assert T_lo > -st_u['H_lo']  # log2 T > -H_lower => T > 2^{-H}
    print(f"  union: log2 T in [{float(T_lo):.12g},{float(T_hi):.12g}], "
          f"-H in [{float(-st_u['H_hi']):.12g},{float(-st_u['H_lo']):.12g}] -> "
          f"T > 2^{{-H}} strictly")

    # 5. Certified strictness witness: Q=105, r=4, roster M=71.
    # h = log2(104)/log2(71), R(h)=2(h-1)^2/h, w_norm=H(U|O)/log2(71).
    lines = graph_squares(105)
    rows, N, ds, dv = build_chain_rational(lines, s=0, v=1, u=2, r=4, c=1)
    st4 = dyadic_stats(rows, N, "Q=105 r=4 strictness candidate", check_logs=True)
    H_lo, H_hi = st4['H_lo'], st4['H_hi']
    M = Fraction(71)
    lM_lo, lM_hi = log2_interval(M, terms=12)
    l104_lo, l104_hi = log2_interval(Fraction(104), terms=12)
    # h interval: increasing in numerator, decreasing in denominator
    h_lo, h_hi = l104_lo / lM_hi, l104_hi / lM_lo
    # R(h)=2(h-1)^2/h = 2h-4+2/h; derivative 2-2/h^2 >0 for h>1; h>1 verified
    assert h_lo > 1
    def R_val(h):
        return 2 * (h - 1) ** 2 / h
    R_lo, R_hi = R_val(h_lo), R_val(h_hi)
    # w_norm = H/log2 M
    wnorm_lo, wnorm_hi = H_lo / lM_hi, H_hi / lM_lo
    print(f"  certified h in [{float(h_lo):.12g}, {float(h_hi):.12g}], "
          f"R(h) in [{float(R_lo):.12g}, {float(R_hi):.12g}]")
    print(f"  certified w_norm in [{float(wnorm_lo):.12g}, {float(wnorm_hi):.12g}]")
    assert wnorm_lo > R_hi, (float(wnorm_lo), float(R_hi))
    # T > M^{-R}: compare ln T > -R ln M; equivalently log2 T > -R log2 M
    T4_lo, T4_hi = log2_interval(st4['T'], terms=12)
    # R*log2M interval (positive)
    prov_lo = R_lo * lM_lo
    prov_hi = R_hi * lM_hi
    assert -T4_hi > -prov_lo or T4_lo < -prov_hi  # need log2 T > -R log2 M
    # want log2 T (negative) > -R log2 M, i.e. T4_lo >= -prov_lo? careful:
    # T4_lo <= log2 T <= T4_hi and -prov_hi <= -RlogM <= -prov_lo.
    # Sufficient: T4_lo > -prov_lo? since log2 T>=T4_lo and -RlogM<=-prov_lo.
    EC4_lo, EC4_hi = log2_interval(st4['EC'], terms=12)
    print(f"  log2 T in [{float(T4_lo):.12g}, {float(T4_hi):.12g}], "
          f"log2 E[C] in [{float(EC4_lo):.12g}, {float(EC4_hi):.12g}], "
          f"-R log2 M in [{float(-prov_hi):.12g}, {float(-prov_lo):.12g}]")
    assert T4_lo > -prov_lo, (float(T4_lo), float(-prov_lo))
    if EC4_hi < -prov_lo:
        print("  NOTE: on this witness E[C] <= M^{-R} while T_r > M^{-R} (collision route holds, max-atom route fails).")
    else:
        print("  NOTE: on this witness both E[C] and T_r exceed M^{-R} while w_norm >= R.")
    print("  CERTIFIED: w_norm >= R(h) while T_r > M^{-R(h)} on this genuine rational chain.")

    # 6. Exact endpoint check for the h=5/3 arithmetic.
    h = Fraction(5, 3)
    R = 2 * (h - 1) ** 2 / h
    assert R == Fraction(8, 15)
    assert 3 * h - 2 - R == Fraction(37, 15)
    assert 3 * h - 2 - Fraction(1, 2) == Fraction(5, 2)
    assert R - Fraction(1, 2) == Fraction(1, 30)
    print("h=5/3 exact: R=8/15, joint target 37/15, old 5/2, reverse gap 1/30")
    print("ALL EXACT DYADIC/ADVERSE-FIBRE CONTROLS PASS")


if __name__ == '__main__':
    main()
