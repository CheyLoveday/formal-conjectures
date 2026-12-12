"""Reconstruct the degree-23 curve and the five abelian integrals at 23.

Polynomial coefficients are in ascending degree. All arithmetic before
reduction, including formal binomial coefficients, is rational and exact.
"""
import json
from fractions import Fraction
from itertools import permutations
from math import comb

P = 23
GENUS = 5
ABSCISSAE = (-1, 0, 1, 2)


def multiply(f, g):
    h = [0] * (len(f) + len(g) - 1)
    for i, a in enumerate(f):
        for j, b in enumerate(g):
            h[i+j] += a*b
    return h


def evaluate(f, x, modulus=None):
    acc = 0
    for c in reversed(f):
        acc = acc*x + c
        if modulus:
            acc %= modulus
    return acc


def connector():
    a, b = [1], [-1, 1]
    for _ in range(2, 12):
        c = [0, *b]
        for i, v in enumerate(a):
            c[i] -= v
        a, b = b, c
    return b


def integer_mod(r, modulus):
    r = Fraction(r)
    if r.denominator % P == 0:
        raise ArithmeticError("nonintegral coefficient in a restricted series")
    return r.numerator * pow(r.denominator, -1, modulus) % modulus


def integral_series(j, g, digits):
    # g(v)=t^22 F(t^-2-2), v=t^2. Coefficients of g−1 lie in 23Z.
    # For 1 <= digits <= 3, binomial terms n >= digits+1 vanish:
    # n−floor(log_23(22n+9)) >= digits for all such n (proof in the note).
    assert digits in (1,2,3)
    modulus = P**digits
    perturbation = [0, *g[1:]]
    assert all(c % P == 0 for c in perturbation)
    power = [1]
    series = [0] * (22*digits + 2*j + 2)
    coefficient = Fraction(1)
    for n in range(digits + 1):
        for i, a in enumerate(power):
            degree = 2*i + 2*j + 1
            series[degree] += integer_mod(coefficient*a/degree, modulus)
        power = multiply(power, perturbation)
        coefficient = coefficient * (Fraction(-1,2)-n) / (n+1)
    return [c % modulus for c in series]


def kernel_from_minors(matrix, modulus):
    dims = len(matrix)
    out = []
    for col in range(dims+1):
        minor = [r[:col]+r[col+1:] for r in matrix]
        determinant = 0
        for perm in permutations(range(dims)):
            inversions = sum(perm[i]>perm[j] for i in range(dims) for j in range(i+1,dims))
            term = (-1)**inversions
            for i,k in enumerate(perm):
                term *= minor[i][k]
            determinant += term
        out.append((-1)**col * determinant % modulus)
    return out


def subgroup_point_parameter(x, digits):
    # y=+1, sign is fixed by t^11 y = +sqrt(g), reducing to 1.
    roots = [t for t in range(P) if (x+2)*t*t % P==1 and pow(t,11,P)==1]
    assert len(roots)==1
    t = roots[0]
    for k in range(1,digits):
        modulus = P**(k+1)
        t = (t - ((x+2)*t*t-1)*pow(2*(x+2)*t,-1,modulus))%modulus
    return t


def certify():
    f=connector()
    assert f==[1,-6,-15,35,35,-56,-28,36,9,-10,-1,1]
    assert [evaluate(f,k) for k in ABSCISSAE]==[1]*4
    shifted=[sum(c*comb(d,k)*(-2)**(d-k) for d,c in enumerate(f) if d>=k)
             for k in range(len(f))]
    g=list(reversed(shifted))
    assert g[-1]==-P and g[0]==1 and all(c%P==0 for c in g[1:])
    surviving=[0]
    checks=[]
    for digits in (1,2,3):
        modulus=P**digits
        series=[integral_series(k,g,digits) for k in range(GENUS)]
        parameters=[subgroup_point_parameter(x,digits) for x in ABSCISSAE]
        matrix=[[evaluate(fn,t,modulus) for fn in series] for t in parameters]
        kernel=kernel_from_minors(matrix,modulus)
        assert any(v%P for v in kernel)
        assert all(sum(v*w for v,w in zip(row,kernel))%modulus==0 for row in matrix)
        if digits==1:
            # The term in t^23 survives integration. Its derivative vanishes modulo 23.
            naive=[[(pow(t,2*j+1,P)*pow(2*j+1,-1,P))%P for j in range(5)] for t in parameters]
            assert all(row!=na for row,na in zip(matrix,naive))
            anomaly=[series[j][23] for j in range(5)]
            assert sum(v*w for v,w in zip(anomaly,kernel))%P==11
        def value(t):
            return sum(w*evaluate(fn,t,modulus) for fn,w in zip(series,kernel))%modulus
        candidates=(t+(modulus//P)*i for t in surviving for i in range(P))
        surviving=sorted(t for t in candidates if value(t)==0)
        known=sorted({0,*parameters,*((-t)%modulus for t in parameters)})
        assert surviving==known and len(surviving)==9
        derivatives=[sum(w*pow(t,2*j,P) for j,w in enumerate(kernel))%P for t in surviving]
        assert all(derivatives)
        checks.append({"digits":digits,"parameters_for_positive_unit_ordinates":parameters,
                       "logarithms":matrix,"cofactor_kernel":kernel,"zero_residues":surviving,
                       "derivatives_mod_23_in_zero_order":derivatives})
    assert [evaluate(f,-2+P*k,P**2) for k in range(P)]==[P**2-P]*P
    return {"F_ascending":f,"integrand_shift_ascending_in_t_squared":g,
            "all_height_rank_upper_source":"Daniels, Lozano-Robledo and Wallace, published genus-five example",
            "exceptional_t23_coefficients_in_five_primitives":anomaly,
            "three_checked_precisions":checks,
            "rational_point_count_including_infinity":len(surviving)}


if __name__=="__main__":
    if not __debug__:
        raise SystemExit("This checker requires ordinary Python assertions")
    print(json.dumps(certify(),indent=2))
