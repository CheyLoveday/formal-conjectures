#!/usr/bin/env python3
"""Exact rational controls for the genuine-three-line posterior calculus.

The graph is a finite control, not a Sat(h) sequence. Every probability and
recovery check uses Fraction. Entropies are exact prime-log2-linear forms
with Fraction coefficients, never floating-point certificates.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import log2
import json

# Six lines (a,d), with distinct directions d. P_t(a,d)=a+t*d.
G = [(F(-3), F(0)), (F(-3), F(4)), (F(-2), F(1)),
     (F(3), F(2)), (F(3), F(3)), (F(3), F(5))]
N = len(G)
s, u, v, r, t, c = F(0), F(2), F(1), F(3), F(-1), F(1)
lam_r = c * (r-s) / (r-u)
lam_t = c * (t-s) / (t-u)
alpha_r, beta_r = (u-s)/(r-s), (r-u)/(r-s)
alpha_t, beta_t = (u-s)/(t-s), (t-u)/(t-s)
assert r not in (s, u) and t not in (s, u) and c != 0

ns, nv = Counter(), Counter()
for a, d in G:
    ns[a+s*d] += 1
    nv[a+v*d] += 1

walks = []
for ib, (ab, db) in enumerate(G):
    U, V = ab+s*db, ab+v*db
    As = [(i, a, d) for i, (a, d) in enumerate(G) if a+s*d == U]
    Cs = [(i, a, d) for i, (a, d) in enumerate(G) if a+v*d == V]
    for ia, aa, da in As:
        for ic, ac, dc in Cs:
            X = aa+u*da
            Z, T = aa+r*da, aa+t*da
            Y = X+c*dc
            W, S = U+lam_r*dc, U+lam_t*dc
            walks.append(dict(
                A=ia, B=ib, C=ic, U=U, V=V, D=dc, X=X, Y=Y,
                Z=Z, W=W, T=T, S=S,
                p=F(1, N*len(As)*len(Cs)),
                deg=(len(As), len(Cs)),
                J=(len(As).bit_length()-1, len(Cs).bit_length()-1)))

assert len({d for a, d in G}) == N
assert sum(w['p'] for w in walks) == 1

# Exact sampler formula and legal middle recoveries.
ad_mass = Counter()
for w in walks:
    ad_mass[(w['A'], w['D'])] += w['p']
for w in walks:
    U, V, D = w['U'], w['V'], w['D']
    expected = F(1, N*ns[U]*nv[V])
    assert w['p'] == expected
    assert ad_mass[(w['A'], D)] == expected
    assert G[w['C']][1] == D  # D<->C
    bs = [b for b in G if b[0]+s*b[1] == U and b[0]+v*b[1] == V]
    assert bs == [G[w['B']]]
for key in (lambda w:(w['A'],w['D']),
            lambda w:(w['U'],w['Z'],w['W']),
            lambda w:(w['D'],w['Z'],w['W']),
            lambda w:(w['A'],w['Y'])):
    assert len({key(w) for w in walks}) == len(walks)

# Exact interpolation, including both mandatory reverse recoveries.
for w in walks:
    assert w['X'] == alpha_r*w['Z'] + beta_r*w['U']
    assert w['Y'] == alpha_r*w['Z'] + beta_r*w['W']
    assert w['Y'] == alpha_t*w['T'] + beta_t*w['S']
    assert w['Z'] == (w['Y']-beta_r*w['W'])/alpha_r
    assert w['T'] == (w['Y']-beta_t*w['S'])/alpha_t
    # Output-only L=(Z,Y-Z) retains exactly the same output fibre.
    assert (w['Z'], w['Y']) == (w['Z'], (w['Y']-w['Z'])+w['Z'])

# Shift sign control; shifted lines are not asserted to belong to G.
shift = F(2)
for a, d in G:
    at = a+r*shift/(r-s)
    dt = d-shift/(r-s)
    assert dt == d-shift/(r-s)
    for ell in (s, u, v, r, t):
        assert at+ell*dt == a+ell*d+(r-ell)*shift/(r-s)

# Conditional independence A _||_ D | U and its projection consequence.
def mass(keys, filt=None):
    out = Counter()
    for w in walks:
        if filt is None or filt(w):
            k = tuple(w[x] for x in keys)
            if len(k) == 1:
                k = k[0]
            out[k] += w['p']
    return out

assert set(mass(['A']).values()) == {F(1,N)}
assert set(mass(['D']).values()) == {F(1,N)}
mU, mAU = mass(['U']), mass(['A','U'])
mDU, mADU = mass(['D','U']), mass(['A','D','U'])
for (a,d,U), p in mADU.items():
    assert p*mU[U] == mAU[(a,U)]*mDU[(d,U)]
mZU, mWU, mZWU = mass(['Z','U']), mass(['W','U']), mass(['Z','W','U'])
for (z,w,U), p in mZWU.items():
    assert p*mU[U] == mZU[(z,U)]*mWU[(w,U)]

# Exact prime-log forms: {p: coefficient} means sum coefficient*log2(p).
def factor_ratio(x):
    ans = {}
    for n, sign in ((x.numerator, 1), (x.denominator, -1)):
        q = 2
        while q*q <= n:
            while n % q == 0:
                ans[q] = ans.get(q, 0)+sign
                n //= q
            q += 1 if q == 2 else 2
        if n > 1:
            ans[n] = ans.get(n, 0)+sign
    return ans

def eadd(*xs):
    out = defaultdict(F)
    for x in xs:
        for p, a in x.items():
            out[p] += a
    return {p:a for p,a in out.items() if a}

def eneg(x):
    return {p:-a for p,a in x.items()}

def esub(x,y):
    return eadd(x,eneg(y))

def escale(c,x):
    return {p:c*a for p,a in x.items() if c*a}

def entropy_probs(probs):
    out = defaultdict(F)
    for p in probs:
        assert p > 0
        for q, exponent in factor_ratio(p).items():
            out[q] += -p*exponent
    return {p:a for p,a in out.items() if a}

def parts(key):
    return list(key) if isinstance(key, tuple) else [key]

def H(*keys):
    return entropy_probs(mass(keys).values())

def HC(key, given):
    return esub(H(*(parts(key)+parts(given))), H(*parts(given)))

def MI(x, y, given=None):
    if given is None:
        return esub(eadd(H(*parts(x)), H(*parts(y))),
                    H(*(parts(x)+parts(y))))
    return esub(eadd(HC(x,given), HC(y,given)),
                HC(tuple(parts(x)+parts(y)),given))

def approx(e):
    return float(sum(a*log2(p) for p,a in e.items()))

def json_logexpr(e):
    return {f'log2({p})':str(a) for p,a in sorted(e.items())}

# Equalities used in the report, checked as exact rational-log forms.
aD = HC('D','U')
w = HC('U',('Z','W'))
J = MI('U','W','Z')
K = MI('Z','W')
L = MI('Z','U','W')
assert H('Z','W') == H('Z','Y')
assert H('A','D') == eadd(H('A'),aD)
assert H('Z','W') == esub(H('A','D'),w)
assert H('Z','W') == eadd(H('Z'),aD,J)
assert eadd(J,K) == esub(H('W'),aD)
assert MI('Z','Y') == eadd(K,H('Y'),eneg(H('W')))
assert MI('A','Y') == eadd(J,K,H('Y'),eneg(H('W')))
assert MI('A','Y') == esub(H('Y'),aD)
assert K == esub(MI('Z','U'),L)
assert MI('Z','U') == esub(eadd(H('Z'),H('U')),H('A'))
assert L == esub(eadd(H('Z'),H('U')),eadd(H('A'),K))
assert L == esub(eadd(H('Z','W'),H('U')),eadd(H('W'),H('A')))
assert HC('U','W') == esub(eadd(H('U'),aD),H('W'))
assert L == esub(HC('U','W'),w)
assert HC('A','Y') == eadd(HC('Z','Y'),w)
assert MI('A','Y') == eadd(MI('Z','Y'),J)
Jt = MI('U','S','T')
assert MI('A','Y') == eadd(MI('T','Y'),Jt)

for O in (('Z','W'), ('T','S')):
    wo = HC('U',O)
    for X in ('U','A','X','D'):
        assert HC(X,O) == wo
    assert MI('A','D',O) == wo
    assert MI('X','D',O) == wo
assert HC('T',('Z','W')) == w

# pi_o(u)=q_o(u)/Q_o, q_o(u)=1/(n_s(u)n_v(v_o(u))),
# Pr(O=o)=Q_o/N.
outputs = defaultdict(list)
for walk in walks:
    outputs[(walk['Z'],walk['W'])].append(walk)
T_direct = F(0)
T_formula = F(0)
w_posterior = {}
for o, ws in outputs.items():
    p_o = sum(x['p'] for x in ws)
    Q = sum(N*x['p'] for x in ws)
    atoms = [x['p']/p_o for x in ws]
    w_posterior = eadd(w_posterior,escale(p_o,entropy_probs(atoms)))
    assert p_o == Q/N
    assert len({x['U'] for x in ws}) == len(ws)
    assert len({x['D'] for x in ws}) == len(ws)
    T_direct += p_o*max(x['p']/p_o for x in ws)
    T_formula += max(N*x['p'] for x in ws)/N
    for x in ws:
        q = F(1,ns[x['U']]*nv[x['V']])
        assert q == N*x['p']
        assert x['p']/p_o == q/Q
assert T_direct == T_formula
assert w == w_posterior

# Every (O,J) stratum is retained. Exact degree strata are uniform;
# dyadic strata have max/min posterior atom ratio < 4, not necessarily 1.
oj = defaultdict(list)
for walk in walks:
    oj[(walk['Z'],walk['W'],walk['J'])].append(walk)
nonuniform_dyadic = []
for key, ws in oj.items():
    atoms = [x['p']/sum(y['p'] for y in ws) for x in ws]
    assert max(atoms) < 4*min(atoms)
    exact_degrees = defaultdict(list)
    for x in ws:
        exact_degrees[x['deg']].append(x)
    for dws in exact_degrees.values():
        datoms = [x['p']/sum(y['p'] for y in dws) for x in dws]
        assert len(set(datoms)) == 1
    if len(set(atoms)) > 1:
        nonuniform_dyadic.append((key,ws,atoms))
assert len(nonuniform_dyadic) == 1
key, ws, atoms = nonuniform_dyadic[0]
assert sorted(atoms) == [F(2,5),F(3,5)]
assert [x['deg'] for x in ws] == [(2,1),(3,1)]
assert key[2] == (1,0)
C_post = sum(x*x for x in atoms)
assert C_post == F(13,25)
assert max(atoms) == F(3,5)
# H(3/5,2/5) != log2(2): equality would imply 5^5/3^3=2^7.
assert 5**5 != (2**7)*(3**3)

summary = {
    'graph': [[str(a),str(d)] for a,d in G],
    'lines': N,
    'legal_walks': len(walks),
    'outputs': len(outputs),
    'output_J_strata': len(oj),
    'T_r': str(T_direct),
    'nonuniform_same_dyadic_output': {
        'Z': str(key[0]), 'W': str(key[1]), 'J': list(key[2]),
        'degrees': [list(x['deg']) for x in ws],
        'walk_masses': [str(x['p']) for x in ws],
        'posterior_atoms': [str(x) for x in atoms],
        'posterior_collision': str(C_post),
        'conditional_entropy_bits': approx(entropy_probs(atoms)),
        'unweighted_log_fibre_bits': 1,
        'entropy_exact': 'log2(5)-(3/5)log2(3)-2/5 != 1'
    },
    'entropies_bits': {
        'H(A)':approx(H('A')), 'H(D|U)':approx(aD),
        'H(Z,W)':approx(H('Z','W')), 'H(U|Z,W)':approx(w),
        'J':approx(J), 'K':approx(K), 'L':approx(L),
        'I(Z;Y)':approx(MI('Z','Y')), 'I(A;Y)':approx(MI('A','Y'))
    },
    'false_identity_strict_differences_bits': {
        'K-I(Z;Y)':approx(esub(K,MI('Z','Y'))),
        '(J+K)-I(A;Y)':approx(esub(eadd(J,K),MI('A','Y'))),
        'L-(H(Z,W)-H(A))':approx(esub(L,esub(H('Z','W'),H('A'))))
    },
    'false_identity_differences_exact_prime_log_forms': {
        'K-I(Z;Y)':json_logexpr(esub(K,MI('Z','Y'))),
        '(J+K)-I(A;Y)':json_logexpr(esub(eadd(J,K),MI('A','Y'))),
        'L-(H(Z,W)-H(A))':json_logexpr(esub(L,esub(H('Z','W'),H('A'))))
    },
    'selected_exact_prime_log_forms': {
        'H(Z,W)':json_logexpr(H('Z','W')),
        'J':json_logexpr(J), 'K':json_logexpr(K), 'L':json_logexpr(L)
    },
    'checks': 'ALL EXACT RATIONAL / PRIME-LOG CHECKS PASS'
}
print(json.dumps(summary,indent=2,sort_keys=True))
