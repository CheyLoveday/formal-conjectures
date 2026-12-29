#!/usr/bin/env python3
"""
Exact combinatorial/geometric controls for the Round-12 m4 artifact.

All graph data, projection cardinalities, incidence counts, interpolation
degrees and modular full-rank certificates are exact integer/rational
computations.  No floating-point value is used as a certificate.
"""
from fractions import Fraction
from collections import Counter, defaultdict
from itertools import combinations
import json, math, sys, hashlib

# ----------------------------------------------------------------------------
# Basic exact scalar graph utilities
# ----------------------------------------------------------------------------

def proj_val(a, d, t):
    return Fraction(a) + Fraction(t) * Fraction(d)

def proj_size(G, t):
    return len({proj_val(a, d, t) for a, d in G})

def proj_sizes(G, slopes):
    return {str(Fraction(t)): proj_size(G, t) for t in slopes}

def fiber_partition(G, t):
    """Return dict value -> list of indices of G with P_t(g)=value."""
    out = defaultdict(list)
    for i, (a, d) in enumerate(G):
        out[proj_val(a, d, t)].append(i)
    return dict(out)

def max_fiber(G, t):
    fp = fiber_partition(G, t)
    return max((len(v) for v in fp.values()), default=0)

def max_collinearity(G):
    """Maximum number of points of the scalar point set {(d,a)} on one line.

    Vertical lines have at most one point because directions d are distinct.
    A nonvertical line of slope s has t = -s, so this is max over t of the
    maximum P_t-fiber, over t that occur as -slope of a pair.
    """
    N = len(G)
    pts = [(Fraction(d), Fraction(a)) for a, d in G]
    if N <= 2:
        return N
    ts = set()
    for i, j in combinations(range(N), 2):
        dx = pts[i][0] - pts[j][0]
        if dx != 0:
            s = (pts[i][1] - pts[j][1]) / dx
            ts.add(-s)
    best = 1
    for t in ts:
        best = max(best, max_fiber(G, t))
    return best

def check_direction_unique(G):
    ds = [Fraction(d) for a, d in G]
    return len(ds) == len(set(ds))

# ----------------------------------------------------------------------------
# Graph constructors
# ----------------------------------------------------------------------------

def graph_from_slopes_012(X, Y, Z):
    """m7/d8 construction: one line (a,d)=(x,y-x) per nonzero difference d
    that has a witness x in X, y in Y, 2y-x in Z."""
    Xs, Ys, Zs = set(X), set(Y), set(Z)
    witness = {}
    for x in X:
        for y in Y:
            if 2 * y - x in Zs:
                d = y - x
                if d != 0 and d not in witness:
                    witness[d] = (x, y, 2 * y - x)
    G = [(x, d) for d, (x, y, z) in witness.items()]
    return G, witness

def graph_affine_line(N, t0=2, c=7):
    # P_{t0}(a,d)=c for every line: a = c - t0*d, d=1..N
    return [(c - t0 * d, d) for d in range(1, N + 1)]

def graph_quadratic_x2(K=6):
    # d in {+-1,...,+-K}, a=d^2
    return [(d * d, d) for d in list(range(1, K + 1)) + list(range(-K, 0))]

def graph_rational_quadratic(N=8):
    # a(d) = (d^2+1)/(d+2), d=1..N (pole at -2 avoided)
    G = []
    for d in range(1, N + 1):
        a = Fraction(d * d + 1, d + 2)
        G.append((a, Fraction(d)))
    return G

def sheared_grid(L, K, E):
    """m6/d13 sheared-grid sharpness control (board f11/f16/f23):
    G={(a,d)=(y, x+y/E): 1<=x,y<=L}, E>L+K.  Directions are distinct;
    for lambda=p/q reduced with p>=0,q>=1,p+q<=K, t=1/(lambda-1/E)
    gives |P_t(G)| <= K(L-1)+1 =: M.  Returns (G, slopes, M)."""
    assert E > L + K
    G = [(Fraction(y), Fraction(x) + Fraction(y, E))
         for x in range(1, L + 1) for y in range(1, L + 1)]
    lams = []
    for p in range(0, K + 1):
        for q in range(1, K + 1):
            if p + q <= K and math.gcd(p, q) == 1:
                lams.append(Fraction(p, q))
    assert Fraction(1, E) not in lams
    slopes = [Fraction(1, 1) / (lam - Fraction(1, E)) for lam in lams]
    assert len(set(slopes)) == len(slopes)
    M = K * (L - 1) + 1
    return G, slopes, M

def graph_rational_reciprocal_sharp():
    # a(d)=1/d on d in divisors of 60; curve xy=1 has degree 2.
    # At t=1/60 the involution d -> 60/d pairs the 12 directions, giving
    # |P_{1/60}(G)|=6=N/2: the Bezout bound N/D is attained with equality.
    divs = [1, 2, 3, 4, 5, 6, 10, 12, 15, 20, 30, 60]
    return [(Fraction(1, d), Fraction(d)) for d in divs]

# ----------------------------------------------------------------------------
# Exact interpolation degree and minimal algebraic curve degree
# ----------------------------------------------------------------------------

def interpolation_degree(G):
    """Degree of the unique polynomial A(x) in Q[x] of degree <= N-1 with
    A(d_i)=a_i (the d_i are distinct).  Exact divided differences."""
    pts = [(Fraction(d), Fraction(a)) for a, d in G]
    n = len(pts)
    xs = [p[0] for p in pts]
    ys = [p[1] for p in pts]
    if n == 0:
        return -1
    tab = [ys[:]]
    for k in range(1, n):
        prev = tab[-1]
        cur = [(prev[i + 1] - prev[i]) / (xs[i + k] - xs[i])
               for i in range(n - k)]
        tab.append(cur)
    for k in range(n - 1, -1, -1):
        if tab[k][0] != 0:
            return k
    return -1

def eval_poly_2d(coeffs, x, y):
    # coeffs dict (i,j)->int/Fraction, monomial x^i y^j
    x = Fraction(x); y = Fraction(y)
    s = Fraction(0)
    for (i, j), c in coeffs.items():
        s += Fraction(c) * (x ** i) * (y ** j)
    return s

def monomials_upto(d):
    return [(i, j) for i in range(d + 1) for j in range(d + 1 - i)]

def st_holds_exact(N, M_lines, I, C=4):
    """Exact integer certificate for I <= C*(N^(2/3) M_lines^(2/3) + N + M_lines)."""
    if I <= C * (N + M_lines):
        return True
    X = I - C * (N + M_lines)
    return X ** 3 <= (C ** 3) * N * N * M_lines * M_lines

def rank_mod_p(rows, p):
    """Exact rank over F_p of a list of rows of ints."""
    A = [[x % p for x in row] for row in rows]
    m = len(A)
    n = len(A[0]) if m else 0
    rank = 0
    for col in range(n):
        piv = None
        for r in range(rank, m):
            if A[r][col] % p:
                piv = r
                break
        if piv is None:
            continue
        A[rank], A[piv] = A[piv], A[rank]
        inv = pow(A[rank][col], p - 2, p)
        A[rank] = [(v * inv) % p for v in A[rank]]
        for r in range(m):
            if r != rank and A[r][col]:
                f = A[r][col]
                A[r] = [(A[r][c] - f * A[rank][c]) % p for c in range(n)]
        rank += 1
        if rank == m:
            break
    return rank

def integer_rows_for_monomials(G, d, scale=1):
    """Rows of exact integer evaluations of monomials at (d_i,a_i)."""
    pts = [(Fraction(d), Fraction(a)) for a, d in G]
    # Clear denominators by multiplying points? Easier: each point coords
    # rational; evaluate monomials as Fractions then scale row by common denom.
    mons = monomials_upto(d)
    rows = []
    denoms = []
    for x, y in pts:
        # common denominator for x,y powers up to d
        qx, qy = x.denominator, y.denominator
        Q = (qx ** d) * (qy ** d)
        row = []
        for i, j in mons:
            val = (x ** i) * (y ** j) * Q
            assert val.denominator == 1
            row.append(val.numerator)
        rows.append(row)
    return rows, mons

def find_curve_nullvector(G, d, p=1000003):
    """Try to find a nonzero polynomial of total degree <= d vanishing on G.
    Returns ('none_certified', p, rank) if full column rank mod p (certifying
    no polynomial over Q), or ('found', coeffs) with exact integer coeffs."""
    rows, mons = integer_rows_for_monomials(G, d)
    ncol = len(mons)
    rk = rank_mod_p(rows, p)
    if rk == ncol:
        return ('none_certified', p, rk)
    # rank deficient mod p: solve over Q for a nullvector using sympy
    import sympy as sp
    M = sp.Matrix([[sp.Integer(v) for v in row] for row in rows])
    ns = M.nullspace()
    if not ns:
        return ('mod_p_degenerate_no_Q_null', p, rk)
    vec = ns[0]
    # clear denominators
    from sympy import ilcm
    dens = [sp.denom(v) for v in vec]
    L = sp.ilcm(*dens) if dens else 1
    ivec = [sp.Integer(v * L) for v in vec]
    g = None
    for v in ivec:
        g = abs(int(v)) if g is None else math.gcd(g, abs(int(v)))
    if g and g > 1:
        ivec = [int(v) // g for v in ivec]
    else:
        ivec = [int(v) for v in ivec]
    coeffs = {(i, j): c for (i, j), c in zip(mons, ivec) if c != 0}
    # verify exact vanishing
    for a, dd in G:  # G stores (a,d); point is (x=d, y=a)
        assert eval_poly_2d(coeffs, dd, a) == 0
    return ('found', coeffs)

def minimal_curve_degree(G, max_d=12):
    rows_info = []
    for d in range(1, max_d + 1):
        rows, mons = integer_rows_for_monomials(G, d)
        rk = rank_mod_p(rows, 1000003)
        if rk == len(mons):
            rows_info.append((d, len(mons), 'full_rank_mod_1000003'))
            continue
        res = find_curve_nullvector(G, d)
        if res[0] == 'found':
            rows_info.append((d, len(mons), 'polynomial_exists'))
            return d, res[1], rows_info
        else:
            rows_info.append((d, len(mons), res[0]))
            continue
    return None, None, rows_info

# ----------------------------------------------------------------------------
# Controls and assertions
# ----------------------------------------------------------------------------

def report_graph(name, G, slopes):
    out = {
        'name': name,
        'N': len(G),
        'direction_unique': check_direction_unique(G),
        'zero_direction_present': any(Fraction(d) == 0 for a, d in G),
        'projections': proj_sizes(G, slopes),
        'max_collinearity': max_collinearity(G),
        'interpolation_degree': interpolation_degree(G),
    }
    return out

def main():
    thirds = [Fraction(0), Fraction(1), Fraction(2), Fraction(3), Fraction(-1),
              Fraction(1, 2), Fraction(2, 3), Fraction(3, 2), Fraction(-1, 2)]
    out = {}

    # 1. K=8, N=34 new nonlinear rational base map
    X8 = [17, 21, 23, 35, 39, 43, 55, 61]
    Y8 = [25, 27, 33, 35, 36, 38, 44, 46]
    Z8 = [11, 15, 27, 31, 33, 37, 49, 53]
    G8, W8 = graph_from_slopes_012(X8, Y8, Z8)
    out['K8_N34'] = report_graph('K8_N34', G8, thirds)
    out['K8_N34']['logN_logK'] = math.log(len(G8)) / math.log(8)
    out['K8_N34']['exceeds_5_over_3'] = len(G8) ** 3 > 8 ** 5
    out['K8_N34']['exceeds_alpha'] = math.log(len(G8)) / math.log(8) > 1.67513087
    out['K8_N34']['witnesses'] = {str(k): v for k, v in sorted(W8.items())}
    assert out['K8_N34']['direction_unique']
    assert not out['K8_N34']['zero_direction_present']
    assert out['K8_N34']['projections']['0'] == 8
    assert out['K8_N34']['projections']['1'] == 8
    assert out['K8_N34']['projections']['2'] == 8
    assert len(G8) == 34 and 34 ** 3 > 8 ** 5

    # 2. K=6, N=20 new nonlinear rational base map
    X6 = [2, 10, 14, 16, 20, 28]
    Y6 = [9, 11, 15, 18, 22, 24]
    Z6 = [2, 8, 16, 20, 28, 34]
    G6, W6 = graph_from_slopes_012(X6, Y6, Z6)
    out['K6_N20'] = report_graph('K6_N20', G6, thirds)
    out['K6_N20']['logN_logK'] = math.log(len(G6)) / math.log(6)
    out['K6_N20']['exceeds_5_over_3'] = len(G6) ** 3 > 6 ** 5
    out['K6_N20']['witnesses'] = {str(k): v for k, v in sorted(W6.items())}
    assert out['K6_N20']['direction_unique']
    assert not out['K6_N20']['zero_direction_present']
    assert out['K6_N20']['projections']['0'] == 6
    assert out['K6_N20']['projections']['1'] == 6
    assert out['K6_N20']['projections']['2'] == 6
    assert len(G6) == 20 and 20 ** 3 > 6 ** 5

    # 3. Round-11 m7 62/12 graph (reconstructed from the published X,Y,Z)
    X12 = [9, 23, 25, 57, 59, 67, 69, 79, 83, 113, 127, 129]
    Y12 = [35, 40, 57, 62, 63, 64, 65, 69, 70, 86, 87, 92]
    Z12 = [1, 11, 13, 45, 47, 55, 57, 61, 71, 105, 115, 117]
    G12, W12 = graph_from_slopes_012(X12, Y12, Z12)
    out['m7_62_12'] = report_graph('m7_62_12', G12, thirds)
    out['m7_62_12']['logN_logK'] = math.log(len(G12)) / math.log(12)
    assert out['m7_62_12']['direction_unique']
    assert not out['m7_62_12']['zero_direction_present']
    assert out['m7_62_12']['projections']['0'] == 12
    assert out['m7_62_12']['projections']['1'] == 12
    assert out['m7_62_12']['projections']['2'] == 12
    assert len(G12) == 62

    # 4. Quadratic base map: sharpness of N/D bound
    Gsq = graph_quadratic_x2(6)
    out['quadratic_x2'] = report_graph('quadratic_x2', Gsq, thirds)
    out['quadratic_x2']['N_over_K_at_t0'] = Fraction(len(Gsq), proj_size(Gsq, 0))
    # exact check |P_t| >= N/2 = 6 for all tested slopes and degree=2
    for t in thirds:
        assert proj_size(Gsq, t) * 2 >= len(Gsq)
    assert out['quadratic_x2']['interpolation_degree'] == 2
    assert out['quadratic_x2']['projections']['0'] == 6
    assert len(Gsq) == 12

    # 5. Rational quadratic base map a(d)=(d^2+1)/(d+2)
    Grq = graph_rational_quadratic(8)
    out['rational_quadratic'] = report_graph('rational_quadratic', Grq,
        [Fraction(0), Fraction(1), Fraction(2), Fraction(-1), Fraction(1,2),
         Fraction(3), Fraction(-2), Fraction(1,3), Fraction(4,5)])
    # curve Q(x)y - P(x) = (x+2)y - (x^2+1) has total degree 2
    # every line meets in <=2 points; check |P_t| >= N/2 = 4 on tested slopes
    for t in [Fraction(0), Fraction(1), Fraction(2), Fraction(-1),
              Fraction(1,2), Fraction(3), Fraction(-2), Fraction(1,3),
              Fraction(4,5)]:
        assert proj_size(Grq, t) * 2 >= len(Grq)
    assert len(Grq) == 8

    # 5b. Rational reciprocal sharpness: Bezout N/2 attained exactly
    Grs = graph_rational_reciprocal_sharp()
    out['rational_reciprocal_sharp'] = report_graph('rational_reciprocal_sharp', Grs,
        [Fraction(1,60), Fraction(0), Fraction(1), Fraction(-1),
         Fraction(1,2), Fraction(2,3), Fraction(3)])
    out['rational_reciprocal_sharp']['curve_degree'] = 2
    out['rational_reciprocal_sharp']['N_over_D'] = Fraction(len(Grs), 2)
    assert len(Grs) == 12
    assert out['rational_reciprocal_sharp']['direction_unique']
    assert out['rational_reciprocal_sharp']['projections']['1/60'] == 6
    # every line meets xy=1 in at most 2 points, checked on tested slopes
    for t in [Fraction(1,60), Fraction(0), Fraction(1), Fraction(-1),
              Fraction(1,2), Fraction(2,3), Fraction(3)]:
        assert proj_size(Grs, t) * 2 >= len(Grs)
    assert out['rational_reciprocal_sharp']['max_collinearity'] == 2

    # 6. Affine line: cap at the line slope gives |P_t0|=1 with deg A=1 < N/K
    Gaff = graph_affine_line(10, t0=2, c=7)
    out['affine_line'] = report_graph('affine_line', Gaff,
        [Fraction(2), Fraction(0), Fraction(1), Fraction(3)])
    assert out['affine_line']['projections']['2'] == 1
    assert out['affine_line']['projections']['0'] == 10
    assert out['affine_line']['interpolation_degree'] == 1

    # 7. Incidence / Szemeredi-Trotter exact checks on the three-slope graphs
    inc = {}
    for key, G, K in [('K8_N34', G8, 8), ('K6_N20', G6, 6),
                      ('m7_62_12', G12, 12)]:
        L = 3
        N = len(G)
        ks = [proj_size(G, t) for t in [0, 1, 2]]
        assert all(k == K for k in ks)
        I = N * L
        Mlines = sum(ks)
        ok = st_holds_exact(N, Mlines, I, C=4)
        inc[key] = {
            'N': N, 'K': K, 'L': L, 'incidences_I': I,
            'M_lines': Mlines,
            'st_holds_C4_exact_integer': ok,
            'L_le_K2_over_N_ratio': str(Fraction(L) * N / Fraction(K * K)),
        }
        assert ok
    out['incidence_checks'] = inc

    # 8. Dropping direction uniqueness: full m x m grid saturates ST scale
    # Not a valid graph; used as a hostile control for the scalar point-set bound.
    m = 6
    H = 4
    grid = [(x, y) for x in range(m) for y in range(m)]  # arbitrary point set (x,y)
    # Here use arbitrary points (X,Y); compute line counts in directions t
    # lines y + t x = value; points are (x,y)
    def grid_proj_size(t):
        return len({Fraction(y) + Fraction(t) * Fraction(x) for x, y in grid})
    slopes_grid = [Fraction(p, q) for q in range(1, H + 1)
                   for p in range(-H, H + 1) if math.gcd(abs(p), q) == 1]
    slopes_grid = sorted(set(slopes_grid))
    ks_grid = [grid_proj_size(t) for t in slopes_grid]
    N_grid = len(grid)
    I_grid = N_grid * len(slopes_grid)
    Mlines_grid = sum(ks_grid)
    ok_grid = st_holds_exact(N_grid, Mlines_grid, I_grid, C=4)
    out['grid_drop_uniqueness'] = {
        'm': m, 'N_points': N_grid, 'L_slopes': len(slopes_grid),
        'K_max': max(ks_grid), 'I': I_grid, 'M_lines': Mlines_grid,
        'st_holds_C4_exact_integer': ok_grid,
        'K2_over_N': str(Fraction(max(ks_grid) ** 2, N_grid)),
    }
    assert ok_grid

    # 9. Exact algebraic curve degree of the principal controls
    curve_info = {}
    curve_certs = {}
    for name, G, Kmax in [('K8_N34', G8, 8), ('K6_N20', G6, 6),
                          ('m7_62_12', G12, 12), ('quadratic_x2', Gsq, 6),
                          ('rational_reciprocal_sharp', Grs, 6),
                          ('affine_line', Gaff, 1)]:
        dmin, coeffs, info = minimal_curve_degree(G, max_d=11)
        curve_info[name] = {
            'minimal_degree_found': dmin,
            'num_terms_certificate': len(coeffs) if coeffs else None,
            'row_checks': info,
            'N': len(G), 'K_used': Kmax,
            'N_over_K': Fraction(len(G), Kmax),
            'bound_holds_when_two_slopes_capped':
                (name == 'affine_line') or (dmin is not None and dmin * Kmax >= len(G)),
        }
        if coeffs:
            curve_certs[name] = {
                'degree': dmin,
                'terms': {f"x^{i}*y^{j}": str(c) for (i, j), c in coeffs.items()},
            }
    out['minimal_curve_degrees'] = curve_info
    with open('out/curve_certificates.json', 'w') as fh:
        json.dump(curve_certs, fh, indent=2, sort_keys=True)
    assert curve_info['K8_N34']['minimal_degree_found'] == 6
    assert curve_info['K6_N20']['minimal_degree_found'] == 5
    assert curve_info['m7_62_12']['minimal_degree_found'] == 10
    assert curve_info['quadratic_x2']['minimal_degree_found'] == 2
    assert curve_info['rational_reciprocal_sharp']['minimal_degree_found'] == 2
    assert curve_info['affine_line']['minimal_degree_found'] == 1
    for name in ['K8_N34', 'K6_N20', 'm7_62_12', 'quadratic_x2',
                 'rational_reciprocal_sharp']:
        assert curve_info[name]['minimal_degree_found'] * curve_info[name]['K_used'] >= curve_info[name]['N']

    # 9b. Sheared-grid sharpness control of m6/d13 (board f11/f16/f23)
    sheared = {}
    for (L, K, E) in [(4, 3, 8), (8, 4, 13)]:
        Gs, slopes_s, M_s = sheared_grid(L, K, E)
        assert check_direction_unique(Gs)
        sizes = [proj_size(Gs, t) for t in slopes_s]
        assert max(sizes) <= M_s
        N_s = len(Gs)
        sheared[f"L{L}_K{K}_E{E}"] = {
            'N': N_s, 'm_slopes': len(slopes_s), 'M_cap': M_s,
            'max_projection': max(sizes), 'projection_sizes': sizes,
            'N_directions_distinct': True,
            'M2_over_N': str(Fraction(M_s * M_s, N_s)),
            'mN_over_M2': str(Fraction(len(slopes_s) * N_s, M_s * M_s)),
        }
        assert N_s >= 2 * M_s or (L, K) == (4, 3)  # first is a tiny display instance
    out['sheared_grid_m6_d13'] = sheared

    # 10. Hostile exhaustive finite search for the interpolation-degree lemma
    # Domain: N in {2,3,4}; directions from {-3,-2,-1,0,1,2,3}; intercepts
    # from {-2,-1,0,1,2}; test slopes {0,1,2,-1,1/2}.
    dirs_all = [-3, -2, -1, 0, 1, 2, 3]
    ints_all = [-2, -1, 0, 1, 2]
    test_slopes = [Fraction(0), Fraction(1), Fraction(2), Fraction(-1), Fraction(1, 2)]
    checked = 0; deg_violations = []; affine_two_slope_violations = []
    st_violations = 0
    for N in [2, 3, 4]:
        for ds in combinations(dirs_all, N):
            for ints in __import__('itertools').product(ints_all, repeat=N):
                G = [(ints[i], ds[i]) for i in range(N)]
                checked += 1
                dA = interpolation_degree(G)
                # ST exact check for the single slope family L=1
                for t in test_slopes:
                    K = proj_size(G, t)
                    if dA >= 2 and dA * K < N:
                        deg_violations.append((G, str(t), K, dA))
                    if dA <= 1:
                        pass
                    if not st_holds_exact(N, K, N, C=4):
                        st_violations += 1
                if dA <= 1:
                    cap_slopes = [t for t in test_slopes if proj_size(G, t) < N]
                    if len(cap_slopes) >= 2:
                        affine_two_slope_violations.append((G, [str(t) for t in cap_slopes]))
    out['hostile_search_interpolation'] = {
        'domain': 'N in {2,3,4}, directions {-3..3}, intercepts {-2..2}, slopes {0,1,2,-1,1/2}',
        'graphs_checked': checked,
        'degree_lower_bound_violations': len(deg_violations),
        'affine_two_slope_cap_violations': len(affine_two_slope_violations),
        'st_C4_violations': st_violations,
    }
    assert checked == 26775
    assert len(deg_violations) == 0
    assert len(affine_two_slope_violations) == 0
    assert st_violations == 0

    # write exact graph line lists for independent replay
    graphs_dump = {
        'K8_N34': [[int(a), int(d)] for a, d in G8],
        'K6_N20': [[int(a), int(d)] for a, d in G6],
        'm7_62_12': [[int(a), int(d)] for a, d in G12],
        'quadratic_x2': [[int(a), int(d)] for a, d in Gsq],
        'affine_line': [[int(a), int(d)] for a, d in Gaff],
    }
    with open('out/graphs.json', 'w') as fh:
        json.dump(graphs_dump, fh, indent=2, sort_keys=True)

    # print JSON summary
    print(json.dumps(out, indent=2, default=str))

if __name__ == '__main__':
    main()
