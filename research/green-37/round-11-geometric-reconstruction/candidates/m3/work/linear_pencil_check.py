#!/usr/bin/env python3
"""
Exact symbolic/arithmetic check for the linear-pencil rational-lift no-go:
  P_t(lambda) = (A + t D) lambda,  A,D in Q^{m x r}, rank(D)=r.
There is a nonzero r x r minor det((A+tD)_I) of degree <= r (leading coeff
det(D_I) != 0); for t outside its at most r roots, P_t is injective on Q^r.
"""
import sympy as sp
import itertools, random
from fractions import Fraction as F

t=sp.symbols('t')
def check(A,D,r,m,label):
    A=sp.Matrix(A); D=sp.Matrix(D)
    assert D.rank()==r, "rank D != r"
    # find row subset I with det(D_I) != 0
    rows=None
    for I in itertools.combinations(range(m),r):
        DI=D[list(I),:]
        if DI.det()!=0:
            rows=I; break
    assert rows is not None
    poly=sp.expand((A+t*D)[list(rows),:].det())
    P=sp.Poly(poly,t)
    assert P.degree()<=r and P.LC()!=0
    roots=sp.solve(sp.Eq(poly,0),t)
    # exact rational roots among them
    ratroots=[rt for rt in roots if rt.is_Rational]
    # test injectivity on a box S = {0,...,B-1}^r for several rational t
    B=3
    S=[tuple(v) for v in itertools.product(range(B),repeat=r)]
    def key(lam,p,q):
        # P_{p/q}(lam) = (qA+pD)lam / q ; hash numerator integer vector
        v=(q*A+p*D)*sp.Matrix(lam)
        return tuple(int(x) for x in v)
    tests=[F(0),F(1),F(-1),F(1,2),F(-2,3),F(3),F(5,2)]
    for tt in tests:
        if poly.subs(t,sp.Rational(tt.numerator,tt.denominator))==0:
            continue
        p,q=tt.numerator,tt.denominator
        imgs={key(lam,p,q) for lam in S}
        assert len(imgs)==len(S), (label,tt,len(imgs),len(S))
    drops=[rt for rt in ratroots if (A+rt*D).rank()<r]
    print(f"{label}: r={r}, m={m}, rowset={rows}, det poly deg={P.degree()}, rational roots of chosen minor={ratroots}, true rank-drops={drops}; injective outside roots on box {B}^{r} OK")

if __name__=='__main__':
    random.seed(7)
    r,m=3,5
    D=sp.Matrix([[random.randint(-2,2) for _ in range(r)] for _ in range(m)])
    while D.rank()<r:
        D=sp.Matrix([[random.randint(-2,2) for _ in range(r)] for _ in range(m)])
    A=sp.Matrix([[random.randint(-2,2) for _ in range(r)] for _ in range(m)])
    # force a true rank drop at t=1: A = -D + B with rank(B)<r
    B=sp.zeros(m,r); B[0,0]=1
    A=-D+B
    check(A,D,r,m,"pencil with true rank drop at t=1")
    A2=sp.Matrix([[random.randint(-2,2) for _ in range(r)] for _ in range(m)])
    check(A2,D,r,m,"generic random pencil")
    # second: r=2,m=3 with D=identity-ish and A chosen so roots 0,1
    r2,m2=2,3
    D2=sp.Matrix([[1,0],[0,1],[1,1]])
    A2=sp.Matrix([[0,0],[0,-1],[0,0]])  # row? compute
    check(A2,D2,r2,m2,"r=2 pencil")
    print("ALL LINEAR-PENCIL CHECKS PASSED")
