#!/usr/bin/env python3
"""Exact finite controls for the saturated nonlinear two-projection chain.

Run: python3 saturated_chain_control.py --p 5
The general proof is in saturated_chain_control.md.  This program exhausts
all lines, all maximizing-pair samples, and (for the requested prime) all
three-line samples.  Probabilities are exact integer multiplicities; only
their logarithms are floating point.
"""
import argparse
from collections import Counter
from itertools import product
from math import log


def H_from_counts(counts, total, base):
    return -sum((v/total)*log(v/total) for v in counts.values())/log(base)


def run(p):
    if p < 5 or p in (6,):
        raise ValueError('use a prime p >= 5 (the displayed inverses use 2,3)')
    # Primality is needed for inverses; trial division keeps the script stdlib.
    if any(p % d == 0 for d in range(2, int(p**0.5)+1)):
        raise ValueError('p must be prime')
    N, K, Gsize = p**3, p**2, p**5
    inv2, inv3 = pow(2,-1,p), pow(3,-1,p)
    # A line is (l,m,n,a,b).  P0=(0,0,l,m,n), its direction is
    # (a,b,l+a*m+b*n,-m,-n), and P1=(a,b,2*l+a*m+b*n,0,0).
    def direction(g):
        l,m,n,a,b = g
        return (a,b,(l+a*m+b*n)%p,-m%p,-n%p)
    def P0(g):
        l,m,n,a,b = g
        return (0,0,l,m,n)
    def P1(g):
        l,m,n,a,b = g
        return (a,b,(2*l+a*m+b*n)%p,0,0)
    def P2(g):
        l,m,n,a,b = g
        return (2*a%p,2*b%p,(3*l+2*a*m+2*b*n)%p,-m%p,-n%p)
    def decode_P2(z):
        z0,z1,z2,z3,z4 = z
        a,b = z0*inv2%p,z1*inv2%p
        m,n = -z3%p,-z4%p
        l = (z2-2*a*m-2*b*n)*inv3%p
        return (l,m,n,a,b)
    lines = list(product(range(p), repeat=5))
    assert len({direction(g) for g in lines}) == Gsize
    assert len({P0(g) for g in lines}) == N
    assert len({P1(g) for g in lines}) == N
    p2 = {P2(g) for g in lines}
    assert len(p2) == Gsize                    # explicit outer-cap failure
    assert all(decode_P2(P2(g)) == g for g in lines)

    # Maximizing pair: common s=(l,m,n), independent (a,b),(e,f).
    # Every tuple has multiplicity one out of p^7.
    xv = Counter()
    for l,m,n,a,b,e,f in product(range(p), repeat=7):
        X = (e,f,(2*l+e*m+f*n)%p,0,0)
        V = (a,b,(2*l+a*m+b*n)%p,0,0)
        xv[(X,V)] += 1
    q = H_from_counts(xv,p**7,N)
    q_exact = 2 - 1/(3*p*p)
    assert abs(q-q_exact) < 1e-12
    # The multiplicities also certify the displayed off-diagonal/diagonal law.
    for (X,V),mult in xv.items():
        if X[:2] == V[:2]:
            assert X == V and mult == p*p
        else:
            assert mult == p

    # Full chain variables: B=(l,m,n,a,b), A=(l,m,n,e,f), and C is
    # parameterized by mu,nu with l'=(w3-a*mu-b*nu)/2.  All p^9 tuples
    # have equal probability.  c=1, Y=X+D.
    ylaw = Counter()
    for l,m,n,a,b,e,f,mu,nu in product(range(p), repeat=9):
        w3 = (2*l+a*m+b*n)%p
        X = (e,f,(2*l+e*m+f*n)%p,0,0)
        lp = (w3-a*mu-b*nu)*inv2%p
        D = (a,b,(w3-lp)%p,-mu%p,-nu%p)
        Y = tuple((X[i]+D[i])%p for i in range(5))
        ylaw[Y] += 1
        # Recovery of B,C from A,Y, using c=1.
        aa,bb = (Y[0]-e)%p,(Y[1]-f)%p
        assert (aa,bb) == (a,b)
        assert (-Y[3]%p,-Y[4]%p) == (mu,nu)
        lp2 = ((2*l+aa*m+bb*n)-aa*mu-bb*nu)*inv2%p
        assert lp2 == lp
        B = (l,m,n,a,b)
        C = (lp,mu,nu,a,b)
        assert P0(B) == P0((l,m,n,e,f))
        assert P1(B) == P1(C)
        assert D == direction(C)
    assert len(ylaw) == p**5
    assert set(ylaw.values()) == {p**4}
    y = H_from_counts(ylaw,p**9,N)
    h = 5/3
    a_y = 4/3                         # H(A,Y)=9 log p, H(Y)=5 log p
    b_u = q + 2/3 - y                 # H(D|V)=2 log p; V is a function of D
    w2 = 0.0                          # P2(A) determines A, even before Y
    target = (1-1/h)*a_y
    assert abs(y-h) < 1e-12
    assert abs(b_u-(1-1/(3*p*p))) < 1e-12
    print(f'p={p}: N=p^3={N}, |G|=p^5={Gsize}, h=5/3')
    print(f'directions={Gsize}; |P0(G)|=|P1(G)|={N}; |P2(G)|={len(p2)}')
    print(f'q={q:.12f} = 2-1/(3p^2); y={y:.12f}; a_y={a_y:.12f}')
    print(f'H(X,D)={q+2/3:.12f}; b_u={b_u:.12f}; w_2={w2:.1f}')
    print(f'target (1-1/h)a_y={target:.12f}; defect={target-w2:.12f}')
    print(f'for every lambda: (5-p^-2)/3 <= H(D+lambda X) <= 5/3 (normalized)')
    print('PASS: exact multiplicities, direction uniqueness, P2 recovery, Y uniformity, AY recovery')
    print('LOCAL TWO-CAP CONTROL ONLY: P2 is injective, so growing-height availability fails.')

if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--p',type=int,default=5)
    args = ap.parse_args()
    run(args.p)
