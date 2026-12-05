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
    """Exact product-level criterion; do not split shared 3-adic weights."""
    assert u*u-4*u*v+v*v == 1 and gcd(u, v) == 1 and u % 2 != v % 2
    A = u*u-v*v
    L = u*u+4*u*v+v*v
    R = 3*u*u-v*v
    S = u*u-3*v*v
    return full4(A*L) and full4(odd_part(u*v*R*S))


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
    A, U, V = int(A), Fraction(U), Fraction(V)
    r = isqrt(d)
    assert r*r == d and V*V == A*U**4+d and U != 0 and V+r != 0
    X = 2*r*(V+r)/(U*U)
    Z = 4*r*r*(V+r)/(U**3)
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
    r = isqrt(d)
    U2 = 2*r*X2/Z2
    V2 = r*(X2*X2+4*A*d)/(X2*X2-4*A*d)
    assert Z2*Z2 == X2**3-4*A*d*X2
    assert V2*V2 == A*U2**4+d
    return X2, Z2, U2, V2


def odd4(n):
    return all(p == 2 or e >= 4 for p, e in fac(n).items())


def p3_coupled(f, g, require_guards=True):
    if require_guards:
        assert 0 < f < g and gcd(f, g) == 1 and f % 2 != g % 2
    S2 = f+g
    S = isqrt(S2)
    assert S*S == S2
    T, H = g-f, f*f+6*f*g+g*g
    a, b, c = 16*f*g*S**4, T**4, H*H
    assert a+b == c and H == 2*S**4-T*T
    return S, T, H, a, b, c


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
        # The original output is the SQUARED transfer, not the halved seed.
        alpha, beta, gamma = 4*a*b, d*d, c*c
        show("original alpha=4ab", alpha)
        show("original beta=d^2", beta)
        show("original gamma=c^2", gamma)
        assert alpha + beta == gamma and gcd(alpha, beta) == 1 and alpha != beta
        assert full4(alpha)
        assert full4(beta) == powerful(A)
        assert full4(gamma) == powerful(c)
        assert (full4(alpha) and full4(beta) and full4(gamma)) == (powerful(A) and powerful(c))
    print("PASS P1 original squared transport; exact residual is A powerful AND C powerful")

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
    print("PASS exact product residual criterion on Pell k=1..4")

    # Exact valuation-only controls for shared exceptional prime 3 weights.
    expected_v3 = {
        1: ([0, 0, 1, 1, 0, 0], 2, 0),
        4: ([0, 0, 2, 1, 0, 0], 3, 0),
        13: ([0, 0, 3, 1, 0, 0], 4, 0),
        26: ([3, 0, 0, 0, 0, 1], 0, 4),
        27: ([0, 3, 0, 0, 1, 0], 0, 4),
    }
    for k, (expected, total_x, total_y) in expected_v3.items():
        uu, vv = pell_uv(k)
        A0, L0 = uu*uu-vv*vv, uu*uu+4*uu*vv+vv*vv
        R0, S0 = 3*uu*uu-vv*vv, uu*uu-3*vv*vv
        got = [sp.multiplicity(3, z) for z in (uu, vv, A0, L0, R0, S0)]
        assert got == expected, (k, got)
        assert sum(got[2:4]) == total_x and got[0]+got[1]+got[4]+got[5] == total_y
        print(f"3-adic Pell control k={k}: v3(u,v,A,L,R,S)={got}; X,Y totals={total_x},{total_y}")
    u4, v4 = pell_uv(13)
    assert sp.multiplicity(3, u4*u4-v4*v4) + sp.multiplicity(3, u4*u4+4*u4*v4+v4*v4) == 4
    assert sp.multiplicity(3, u4*u4+4*u4*v4+v4*v4) == 1
    print("PASS split-weight control: at k=13 the product AL passes at 3 although L alone has exponent 1")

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
            assert gcd(U, d) == 9 and gcd(a, b) == 729 and a != b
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
    print("CONFIRMED: the initial P3 draft used an old m6 rejection")

    print("\n== FINAL P3 coupled identity and square-cover bridge ==")
    f, g = sp.symbols("f g")
    assert sp.expand(16*f*g*(f+g)**2+(g-f)**4-(f*f+6*f*g+g*g)**2) == 0
    mm, nn = sp.symbols("mm nn")
    ff = nn*(mm+nn)
    gg = mm*(mm-nn)
    TT = mm**2-2*mm*nn-nn**2
    FF = mm**2+2*mm*nn-nn**2
    assert sp.expand(TT-(gg-ff)) == 0
    assert sp.expand(ff*ff+6*ff*gg+gg*gg-FF**2) == 0
    assert sp.expand(16*mm*nn*(mm**2-nn**2)*(mm**2+nn**2)**2+TT**4-FF**4) == 0
    print("PASS 16fg(f+g)^2+T^4=H^2 and polynomial square-cover identity")

    S, T, H, a, b, c = p3_coupled(1, 8)
    assert (S, T, H) == (3, 7, 113)
    for label, value in [("P3 final near a", a), ("P3 final near b", b), ("P3 final near c", c)]:
        show(label, value)
    assert fac(a) == {2: 7, 3: 4} and fac(b) == {7: 4} and fac(c) == {113: 2}
    assert gcd(a, b) == 1 and a != b and odd4(8) and full4(a) and full4(b) and not full4(c)
    assert full4(c) == powerful(H)
    assert a//16+b == 3049 and a//16+b != c
    r, Xe, Ze = p3_forward(8, 1, Fraction(2*S, T), Fraction(H, T*T))
    assert (r, Xe, Ze) == (1, Fraction(9), Fraction(21))
    assert Xe == S*S and Ze == S*T
    assert H*H == 8*(2*S)**4+T**4
    print("PASS final P3 near miss, dropped 16, and exact Jacobian round trip")

    S, T, H, a, b, c = p3_coupled(1, 3, require_guards=False)
    assert (a, b, c) == (768, 16, 784) and gcd(a, b) == 16
    print("PASS final P3 same-parity adverse control: 768+16=784, gcd(a,b)=16")

    m0, n0 = 35, 12
    S = isqrt(m0*m0+n0*n0)
    f0, g0 = n0*(m0+n0), m0*(m0-n0)
    T0 = m0*m0-2*m0*n0-n0*n0
    F0 = m0*m0+2*m0*n0-n0*n0
    A0 = m0*n0*(m0*m0-n0*n0)
    assert S == 37 and (f0, g0, T0, F0) == (564, 805, 241, 1921)
    assert gcd(m0, n0) == 1 and m0 % 2 != n0 % 2 and T0 > 0
    factors_fg = (n0, m0+n0, m0, m0-n0)
    for i, x0 in enumerate(factors_fg):
        for y0 in factors_fg[i+1:]:
            assert gcd(x0, y0) == 1
    assert f0*g0 == A0 and f0+g0 == S*S and g0-f0 == T0
    assert F0*F0+T0*T0 == 2*S**4
    S1, T1, H1, a, b, c = p3_coupled(f0, g0)
    assert (S1, T1) == (S, T0) and H1 == F0*F0
    for label, value in [("P3 square-cover a", a), ("P3 square-cover b", b), ("P3 square-cover c", c)]:
        show(label, value)
    assert fac(A0) == {2: 2, 3: 1, 5: 1, 7: 1, 23: 1, 47: 1}
    assert fac(a) == {2: 6, 3: 1, 5: 1, 7: 1, 23: 1, 37: 4, 47: 1}
    assert fac(b) == {241: 4} and fac(c) == {17: 4, 113: 4}
    assert gcd(a, b) == 1 and a != b and full4(b) and full4(c) and not odd4(A0) and not full4(a)
    print("PASS final P3 square-cover control; only Odd4(A) fails")


if __name__ == "__main__":
    main()
