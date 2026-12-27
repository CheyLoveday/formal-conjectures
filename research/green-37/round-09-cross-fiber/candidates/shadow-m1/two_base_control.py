#!/usr/bin/env python3
"""Exact finite genuine-chain control with at least two U=P_s base fibers.

This is NOT a full-premise Green-37 counterexample and does not realize Sat(5/3),
an extremal sequence, moving heights, or moving q-maximality.  Its purpose is to
check recovery maps and the actual sampled-walk posterior on a probability law.
All probability/support/collision checks use fractions.Fraction.  Logarithms are
used only for clearly labelled floating-point entropy diagnostics.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import log

s, u, v, r, t = 0, 1, 2, 3, 4
c = F(1)
lam = c * F(r - s, r - u)
lam_t = c * F(t - s, t - u)
mu = F(5, 2)
assert len({s, u, v, r, t}) == 5 and c and len({lam, lam_t, mu}) == 3

# A line is (intercept,direction); every direction occurs at most once.
# Deterministic nondegenerate nine-line graph: the support search found an
# observed (Z,Y) fiber with two distinct candidate U base values (seed 8).
G = [(F(a), F(d)) for d, a in enumerate([-2, 0, 1, -3, -2, -5, -4, -3, -2])]
assert len({d for a, d in G}) == len(G)
by_direction = {d: line for line in G for d in [line[1]]}
assert len(by_direction) == len(G)

def P(line, ell):
    a, d = line
    return a + ell * d

def line_through(projections):
    """Recover a line from two (parameter,value) projections, exactly."""
    (l1, x1), (l2, x2) = projections
    assert l1 != l2
    d = (x2 - x1) / (l2 - l1)
    return (x1 - l1 * d, d)

# Genuine chain support: B uniform; conditional on B, A and C are independent
# uniform on their respective meeting-line fibers.
chains = []
for B in G:
    As = [A for A in G if P(A, s) == P(B, s)]
    Cs = [C for C in G if P(C, v) == P(B, v)]
    assert As and Cs
    for A in As:
        for C in Cs:
            p = F(1, len(G) * len(As) * len(Cs))
            chains.append((A, B, C, p))
assert sum(p for A, B, C, p in chains) == 1
assert len({P(A, s) for A, B, C, p in chains}) >= 2
assert len({P(B, v) for A, B, C, p in chains}) >= 2

law = Counter()
for A, B, C, p in chains:
    law[A, B, C] += p
assert set(law) == {(A, B, C) for A, B, C, p in chains}
assert sum(law.values()) == 1

# Exact marginal and conditional-independence checks on the actual law.
def marginal(key):
    out = Counter()
    for (A, B, C), p in law.items():
        out[key(A, B, C)] += p
    return out

pU = marginal(lambda A, B, C: P(A, s))
pV = marginal(lambda A, B, C: P(B, v))
pADU = marginal(lambda A, B, C: (A, C[1], P(A, s)))
pADV = marginal(lambda A, B, C: (A, C[1], P(B, v)))
pDU = marginal(lambda A, B, C: (C[1], P(A, s)))
pDV = marginal(lambda A, B, C: (C[1], P(B, v)))
pAU = marginal(lambda A, B, C: (A, P(A, s)))
pAV = marginal(lambda A, B, C: (A, P(B, v)))

for base, pjoint, pDbase, pAbase in (
    ('U', pADU, pDU, pAU), ('V', pADV, pDV, pAV)
):
    for (A, D, b), p in pjoint.items():
        assert pAbase[A, b] and (pU if base == 'U' else pV)[b]
        # A is uniform on each legal U-fiber; the general V-fiber check is CI.
        expected = pAbase[A, b] * pDbase[D, b] / (pU if base == 'U' else pV)[b]
        assert p == expected, (base, A, D, b, p, expected)

# Coordinate and recovery coverage: every occurring chain, both extra maps,
# all pairwise output-coordinate inverses, and the signed shift identities.
Y_values = set()
O_law = Counter()
UO_law = Counter()
for (A, B, C), p in law.items():
    U = P(A, s)
    assert U == P(B, s)
    V = P(B, v)
    assert V == P(C, v)
    D = C[1]
    X = P(A, u)
    Y = X + c * D
    Z = P(A, r)
    W = U + lam * D
    T = P(A, t)
    S = U + lam_t * D
    Smu = U + mu * D
    Y_values.add(Y)

    # Interpolation and invertibility of the output coordinates.
    X2 = F(r - u, r - s) * U + F(u - s, r - s) * Z
    Y2 = F(u - s, r - s) * Z + F(r - u, r - s) * W
    assert X == X2 and Y == Y2
    W2 = F(r - s, r - u) * (Y - F(u - s, r - s) * Z)
    assert W == W2
    Z2 = F(r - s, u - s) * (Y - F(r - u, r - s) * W)
    assert Z == Z2
    S2 = F(t - s, t - u) * (Y - F(u - s, t - s) * T)
    assert S == S2
    T2 = F(t - s, u - s) * (Y - F(t - u, t - s) * S)
    assert T == T2

    # (A,Y) recovers D,C,V,B, and (A,Y) has the chain's information.
    D_rec = (Y - P(A, u)) / c
    C_rec = by_direction[D_rec]
    V_rec = P(C_rec, v)
    B_rec = line_through(((s, U), (v, V_rec)))
    assert (D_rec, C_rec, B_rec) == (D, C, B)

    # Valid A-recovery routes.  Deliberately do NOT assert (Z,D)->A: D gives
    # C,V but not the other meeting line B.  Adding U, X, or Y does recover A.
    assert line_through(((r, Z), (u, X))) == A
    assert line_through(((r, Z), (s, U))) == A
    C_from_D = by_direction[D]
    V_from_D = P(C_from_D, v)
    B_from_UD = line_through(((s, U), (v, V_from_D)))
    assert B_from_UD == B
    assert line_through(((r, Z), (s, P(B_from_UD, s)))) == A
    X_from_DY = Y - c * D
    assert line_through(((r, Z), (u, X_from_DY))) == A

    # Extra same-base Z_t: (Z,T) -> A; then O,Y -> D -> C,B.
    A_extra = line_through(((r, Z), (t, T)))
    assert A_extra == A
    D_extra = (Y - P(A_extra, u)) / c
    assert by_direction[D_extra] == C
    assert line_through(((s, U), (v, P(C, v)))) == B

    # Extra W_mu: two channel values recover D,U, then X,A,C,B.
    D_chan = (Smu - W) / (mu - lam)
    U_chan = W - lam * D_chan
    assert (D_chan, U_chan) == (D, U)
    X_chan = Y - c * D_chan
    A_chan = line_through(((r, Z), (u, X_chan)))
    assert A_chan == A
    assert by_direction[D_chan] == C
    assert line_through(((s, U_chan), (v, P(C, v)))) == B

    # Signed P_l=a+l*d shift: preserve Z and shift the meeting value at s.
    for tau in (F(-1), F(1, 3), F(2)):
        U_t = U + tau
        dA_t = A[1] - tau / (r - s)
        aA_t = U_t - s * dA_t
        A_t = (aA_t, dA_t)
        assert P(A_t, r) == Z
        assert P(A_t, s) == U_t
        for ell in (s, u, r, t):
            assert P(A_t, ell) == P(A, ell) + F(r - ell, r - s) * tau
        D_t = D - tau / lam
        X_t = P(A_t, u)
        W_t = U_t + lam * D_t
        Y_t = X_t + c * D_t
        assert W_t == W and Y_t == Y

    O = (Z, Y)
    O_law[O] += p
    UO_law[U, O] += p

assert len(Y_values) >= 2
assert len(O_law) and abs(sum(O_law.values()) - 1) == 0
assert sum(UO_law.values()) == 1

# Genuine sampled-walk U-posterior and its exact collision expectation.
posterior_collision = F(0)
max_fiber = 0
multi_U_output_fibers = 0
for O, Q in O_law.items():
    q = {U: p for (U, OO), p in UO_law.items() if OO == O}
    assert sum(q.values()) == Q
    max_fiber = max(max_fiber, len(q))
    if len(q) >= 2:
        multi_U_output_fibers += 1
    posterior_collision += sum((p * p for p in q.values()), F(0)) / Q

assert multi_U_output_fibers >= 1, 'control must genuinely mix distinct U base fibers'
for O, Q in O_law.items():
    q = {U: p for (U, OO), p in UO_law.items() if OO == O}
    if len(q) >= 2:
        print('exact mixed output O=(Z,Y)=', O, 'Q=', Q,
              'unnormalized q=', q,
              'posterior=', {U: p / Q for U, p in q.items()})

# Entropy diagnostics in nats; exact identities are checked to 1e-12 only.
def H(dist):
    return -sum(float(p) * log(float(p)) for p in dist.values() if p)

chain_H = H(law)
O_H = H(O_law)
UO_H = H(UO_law)
U_H = H(pU)
w = UO_H - O_H
w_chain = chain_H - O_H
assert abs(w - w_chain) < 1e-12
assert abs(UO_H - chain_H) < 1e-12
# Shannon/Renyi polarity: H(U|O) >= -log E collision.
assert w + 1e-12 >= -log(float(posterior_collision))

print('PASS exact finite genuine-chain control')
print('lines', len(G), 'occuring chains', len(law))
print('U base fibers', len(pU), 'V base fibers', len(pV), 'Y fibers', len(Y_values))
print('output fibers', len(O_law), 'with >=2 candidate U', multi_U_output_fibers)
print('maximum candidate-U roster in one output fiber', max_fiber)
print('exact posterior collision expectation', posterior_collision, '=', float(posterior_collision))
print('floating nats: H(chain)=', chain_H, 'H(O)=', O_H, 'H(U|O)=', w)
print('checked every chain: all pairwise Z/W/Y and T/S/Y inverse maps; A,Y chain recovery;')
print('Z,X / U,Z / U,Z,D / Z,D,Y maps; extra Z_t and W_mu recovery; signed shifts; U/V CI.')
print('SCOPE: no Sat(5/3), no extremal sequence, no moving-height or moving-q premise;')
print('this is a probability-law control, not a target counterexample or joint-cap proof.')
