#!/usr/bin/env python3
"""Independent exact-arithmetic audit of the three smx9hxdu7 routes."""
from fractions import Fraction
from math import gcd, isqrt
import json
from pathlib import Path
import sympy as sp


def fac(n):
    n = abs(int(n))
    assert n > 0
    f = sp.factorint(n)
    assert sp.prod(p**e for p, e in f.items()) == n
    return f


def powerful(n):
    n = abs(int(n))
    assert n > 0
    return n == 1 or all(e >= 2 for e in fac(n).values())


def full4(n):
    n = abs(int(n))
    assert n > 0
    return n == 1 or all(e >= 4 for e in fac(n).values())


def odd_part(n):
    n = abs(int(n))
    assert n > 0
    while n % 2 == 0:
        n //= 2
    return n


def full4_off3(n):
    """No exponent 1,2,3 at any prime other than 3; no condition at 3."""
    return all(p == 3 or e >= 4 for p, e in fac(n).items())


def show(label, n):
    print(f"{label}: {n} = {fac(n)}; powerful={powerful(n)}; 4-full={full4(n)}")


def p1_values(m, n):
    R, S = (n**3 + m**3)//2, (n**3 - m**3)//2
    a, b, c, d = S**4, R**4, R**4 + S**4, R**4 - S**4
    A = (m**6 + n**6)//2
    return R, S, a, b, c, d, A


def gaussian6(u, v):
    Xr = (u*u-v*v)*(u**4-14*u*u*v*v+v**4)
    Yr = 2*u*v*(3*u*u-v*v)*(u*u-3*v*v)
    return Xr, Yr


def pell_uv(k):
    w, v = 2, 1
    for _ in range(1, k):
        w, v = 2*w+3*v, w+2*v
    return w+2*v, v


def pell_residual_criterion(u, v):
    """Exact odd-part criterion proved in route-audit.md on P_-=1."""
    assert u*u-4*u*v+v*v == 1 and gcd(u, v) == 1 and u % 2 != v % 2
    G = u*u+4*u*v+v*v
    H = 3*u*u-v*v
    K = u*u-3*v*v
    basic = (full4(abs(u-v)) and full4(abs(u+v)) and full4(G)
             and full4_off3(odd_part(u)) and full4_off3(odd_part(v))
             and full4_off3(H) and full4_off3(K))
    special = True
    if u % 3 == 0:
        special = sp.multiplicity(3, u) >= 3 and sp.multiplicity(3, K) == 1
    elif v % 3 == 0:
        special = sp.multiplicity(3, v) >= 3 and sp.multiplicity(3, H) == 1
    return basic and special


def powerful_representation(V):
    """Return m,n with V=m^2*n^3 exactly when V is powerful."""
    if not powerful(V):
        return None
    fm, fn = {}, {}
    for p, e in fac(V).items():
        if e % 2 == 0:
            fm[p] = e//2
        else:
            assert e >= 3
            fm[p] = (e-3)//2
            fn[p] = 1
    m = int(sp.prod(p**e for p, e in fm.items()))
    n = int(sp.prod(p**e for p, e in fn.items()))
    assert V == m*m*n**3
    return m, n


def p3_forward(A, d, U, V):
    r = sp.isqrt(d)
    assert r*r == d and V*V == A*U**4+d and U != 0 and V+r != 0
    X = Fraction(2*r*(V+r), U*U)
    Z = Fraction(4*r*r*(V+r), U**3)
    assert Z*Z == X**3-4*A*d*X
    Ui = 2*r*X/Z
    Vi = r*(X*X+4*A*d)/(X*X-4*A*d)
    assert Ui == U and Vi == V
    return r, X, Z


def p3_double(A, d, X, Z):
    lam = (3*X*X-4*A*d)/(2*Z)
    X2 = lam*lam-2*X
    Z2 = lam*(X-X2)-Z
    assert Z2 != 0 and X2*X2-4*A*d != 0
    r = sp.isqrt(d)
    U2 = 2*r*X2/Z2
    V2 = r*(X2*X2+4*A*d)/(X2*X2-4*A*d)
    assert Z2*Z2 == X2**3-4*A*d*X2
    assert V2*V2 == A*U2**4+d
    return X2, Z2, U2, V2


def main():
    print("== P1 cube/Pell transfer: symbolic identities ==")
    m, n = sp.symbols("m n")
    R = (n**3+m**3)/2
    S = (n**3-m**3)/2
    assert sp.expand(R+S-n**3) == 0 and sp.expand(R-S-m**3) == 0
    assert sp.expand(R**4-S**4-(m*n)**3*(m**6+n**6)/2) == 0
    assert sp.expand(R**4+S**4-(m**12+6*m**6*n**6+n**12)/8) == 0
    print("PASS R^4-S^4=(mn)^3*(m^6+n^6)/2 and the displayed C formula")

    for mm, nn in [(1, 3), (1, 7)]:
        R, S, a, b, c, d, A = p1_values(mm, nn)
        print(f"P1 control (m,n)=({mm},{nn}), R,S={R},{S}")
        for label, value in [("a=S^4", a), ("b=R^4", b), ("c=a+b", c),
                             ("d=b-a", d), ("A=(m^6+n^6)/2", A), ("4ab", 4*a*b)]:
            show(label, value)
        assert gcd(mm, nn) == gcd(R, S) == gcd(a, b) == 1
        assert R > S > 0 and R % 2 != S % 2 and a % 2 != b % 2
        assert d == (mm*nn)**3*A and gcd(A, mm*nn) == 1
        assert d*d+4*a*b == c*c and full4(4*a*b)
        assert powerful(d) == powerful(A)
        assert full4(a) and full4(b) and not full4(c)
        # Correct original-target residual, stronger than C merely powerful.
        assert (full4(a) and full4(b) and full4(c) and powerful(d)) == (full4(c) and powerful(A))
    print("PASS P1 exact transport; correct target residual is A powerful AND C 4-full")

    print("\n== P2 sixth-power/Pell branch: symbolic identities ==")
    u, v = sp.symbols("u v")
    Xr = (u*u-v*v)*(u**4-14*u*u*v*v+v**4)
    Yr = 2*u*v*(3*u*u-v*v)*(u*u-3*v*v)
    assert sp.expand(Xr-(u**6-15*u**4*v**2+15*u**2*v**4-v**6)) == 0
    assert sp.expand(Yr-(6*u**5*v-20*u**3*v**3+6*u*v**5)) == 0
    assert sp.expand(Xr**2+Yr**2-(u*u+v*v)**6) == 0
    assert sp.factor(u**4-14*u*u*v*v+v**4) == (u*u-4*u*v+v*v)*(u*u+4*u*v+v*v)
    print("PASS Gaussian-sixth coordinates, norm=(u^2+v^2)^6, and quadratic factor split")

    for k in (1, 2, 3, 4):
        uu, vv = pell_uv(k)
        xr, yr = gaussian6(uu, vv)
        print(f"Pell k={k}: (u,v)=({uu},{vv}), raw X={xr}, raw Y={yr}")
        assert uu*uu-4*uu*vv+vv*vv == 1
        assert gcd(uu, vv) == 1 and uu % 2 != vv % 2
        assert xr*xr+yr*yr == (uu*uu+vv*vv)**6
        actual = full4(odd_part(xr)) and full4(odd_part(yr))
        criterion = pell_residual_criterion(uu, vv)
        assert actual == criterion, (k, actual, criterion)
        if uu % 3 == 0:
            assert sp.multiplicity(3, yr) == sp.multiplicity(3, uu)+1
        if vv % 3 == 0:
            assert sp.multiplicity(3, yr) == sp.multiplicity(3, vv)+1
    print("PASS exact residual criterion on Pell k=1..4, including exceptional 3-adic split weights")

    # First Pell point is a fully factored, original-identity near miss.
    uu, vv = pell_uv(1)
    assert (uu, vv) == (4, 1)
    xr, yr = gaussian6(uu, vv)
    assert (xr, yr) == (495, 4888)
    X, Y = max(abs(xr), abs(yr)), min(abs(xr), abs(yr))
    Aleg = (X-Y)**4
    Bleg = 8*X*Y*(X*X+Y*Y)
    Cleg = (X+Y)**4
    assert Aleg+Bleg == Cleg and X*X+Y*Y == 17**6
    for label, value in [("Pell/quartic A", Aleg), ("Pell/quartic B", Bleg), ("Pell/quartic C", Cleg)]:
        show(label, value)
    assert fac(xr) == {3: 2, 5: 1, 11: 1}
    assert fac(yr) == {2: 3, 13: 1, 47: 1}
    assert fac(X-Y) == {23: 1, 191: 1} and fac(X+Y) == {7: 1, 769: 1}
    assert fac(Aleg) == {23: 4, 191: 4}
    assert fac(Bleg) == {2: 6, 3: 2, 5: 1, 11: 1, 13: 1, 17: 6, 47: 1}
    assert fac(Cleg) == {7: 4, 769: 4}
    assert gcd(Aleg, Bleg) == 1 and Aleg != Bleg and full4(Aleg) and full4(Cleg) and not full4(Bleg)
    # Old fourth-Gaussian norms have integer fourth-power coordinate norm.
    assert sp.multiplicity(17, X*X+Y*Y) == 6 and 6 % 4 != 0
    print("PASS sixth-power Pell near miss; norm 17^6 is not an integer fourth power")

    print("\n== P3 quartic/Jacobian transport and original-integer controls ==")
    for A, d, U, V in [(128, 2401, 3, 113), (32, 729, 9, 459)]:
        r, Xe, Ze = p3_forward(A, d, U, V)
        print(f"P3 (A,d,U,V)=({A},{d},{U},{V}): r={r}, X={Xe}, Z={Ze}")
        a, b, c = A*U**4, d, V*V
        for label, value in [("a=A*U^4", a), ("b=d", b), ("c=V^2", c), ("V", V)]:
            show(label, value)
        assert a+b == c and full4(a) and full4(b)
        assert gcd(A, d) == 1
        print(f"  gcd(U,d)={gcd(U,d)}, gcd(a,b)={gcd(a,b)}, distinct={a != b}")
        if (A, d) == (128, 2401):
            assert (Xe, Ze) == (Fraction(1764), Fraction(57624))
            assert fac(a) == {2: 7, 3: 4} and fac(b) == {7: 4} and fac(c) == {113: 2}
            assert gcd(a, b) == 1 and a != b and not powerful(V) and not full4(c)
            X2, Z2, U2, V2 = p3_double(A, d, Xe, Ze)
            print(f"  exact doubling transport: U2={U2}, V2={V2}")
            assert U2.denominator != 1 or V2.denominator != 1
        else:
            assert fac(a) == {2: 5, 3: 8} and fac(b) == {3: 6} and fac(c) == {3: 6, 17: 2}
            assert gcd(U, d) == gcd(a, b) == 729 and a != b
    print("PASS P3 forward/inverse map, exact doubling control, and missing gcd(U,d) adverse case")

    for V in (72, 2**4*3**5, 113, 459):
        rep = powerful_representation(V)
        print(f"powerful representation V={V}: {rep}")
        if rep is not None:
            mm, nn = rep
            assert V == mm*mm*nn**3 and full4(V*V)
    assert powerful_representation(113) is None and powerful_representation(459) is None
    print("PASS V=m^2*n^3 is only a representation of powerful V, not a new constraint")

    old = Path("../../../results/erdos939/round-01-abc-identities/verification/m6-quartic/replay-reject-rows.txt")
    rows = [line.strip() for line in old.open() if line.startswith("REJECT_TWO_LEG 128 2401 1 ('k', 2) ")]
    assert len(rows) == 1 and "x,y,Sbits 3 1 7" in rows[0] and "(113, 1)" in rows[0]
    print("OLD-SCOPE MATCH:", rows[0])
    print("CONFIRMED: the same (128,2401,U,V)=(128,2401,3,113) seed was already an old m6 rejection")


if __name__ == "__main__":
    main()
