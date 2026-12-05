"""Check the rational jets, denominator, and inert-chart residue certificate."""
import argparse
from fractions import Fraction
from itertools import permutations
import json
from math import prod
from pathlib import Path
import re


def polynomial_sum(a, b):
    return [(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0)
            for i in range(max(len(a), len(b)))]


def polynomial_product(a, b):
    result = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            result[i + j] += x * y
    return result


def evaluate(a, x):
    result = 0
    for coefficient in reversed(a):
        result = result * x + coefficient
    return result


def trace_polynomial():
    old, current = [2], [0, 2]
    for _ in range(1, 23):
        old, current = current, polynomial_sum([0] + [2*x for x in current],
                                                [-2*x for x in old])
    assert all(coefficient % 4096 == 0 for coefficient in current)
    return [coefficient // 4096 for coefficient in current]


def binomial_series(b, c, n, inverse, reduce):
    """Coefficients of (1+bz+cz²)^(-3/2) through z^n."""
    h = [1]
    for j in range(1, n + 1):
        previous_two = h[j-2] if j >= 2 else 0
        h.append(reduce(-((2*j+1)*b*h[j-1] + (2*j+2)*c*previous_two)
                        * inverse(2*j)))
    return h


def jet73(reverse_trace, b, c, q):
    series = binomial_series(b, c, 22, lambda n: pow(n, -1, q), lambda n: n % q)
    return tuple(sum(reverse_trace[i] * series[j-i] for i in range(j+1)) % q
                 for j in (21, 22))


def determinant(matrix, p):
    n = len(matrix)
    return sum((-1)**sum(i > j for k, i in enumerate(order) for j in order[k+1:])
               * prod(matrix[i][order[i]] for i in range(n))
               for order in permutations(range(n))) % p


def minor_by_first_differences(function, point, p, n):
    previous = function(point, p*p)
    assert all(v % p == 0 for v in previous)
    columns = []
    for i in range(len(point)):
        neighbour = list(point)
        neighbour[i] += p
        new = function(neighbour, p*p)
        assert all((v-u) % p == 0 for u,v in zip(previous, new))
        columns.append([(v-u)//p % p for u,v in zip(previous[:n], new[:n])])
    return list(map(list, zip(*columns)))


def check_univariate(trace):
    reverse = trace[::-1]
    roots = [(b,c) for b in range(73) for c in range(73)
             if jet73(reverse, b, c, 73) == (0,0)]
    assert roots == [(0,72)]
    jacobian = minor_by_first_differences(lambda point, q: jet73(reverse, *point, q),
                                          roots[0], 73, 2)
    assert jacobian == [[50,0],[0,50]]
    series = binomial_series(0, -1, 24, lambda n: Fraction(1,n), lambda n: n)
    product = polynomial_product(reverse, series)
    assert product[21:25] == [0,0,0,Fraction(483,2048)]
    a = product[20::-1]
    numerator = [int(coefficient * 128) for coefficient in a]
    assert all(Fraction(coefficient,128) == exact for coefficient,exact in zip(numerator,a))
    assert numerator[0] == 151 and all(coefficient % 2 == 0 for coefficient in numerator[1:])

    square = polynomial_product(trace, trace)
    cube = polynomial_product(polynomial_product([-1,0,1], [-1,0,1]), [-1,0,1])
    trial = polynomial_product(polynomial_product(a, a), cube)
    gap = polynomial_sum(square, [-coefficient for coefficient in trial])
    assert gap[22] == 966 and all(v == 0 for v in gap[23:])
    return a, {"prime": 73, "residue_solutions": roots, "jacobian": jacobian,
               "multiplier_numerator_ascending": numerator, "gap_degree": 22, "gap_lead": 966}


def check_orbit(trace, a):
    def multiply(x,y):
        return x[0]*y[0]+23*x[1]*y[1], x[0]*y[1]+x[1]*y[0]

    t,s=5,1
    residues = []
    for j in range(8):
        residues.append((t % 8, s % 8))
        assert t*t - 23*s*s == 2
        result = (1,0)
        for _ in range(23):
            result = multiply(result, (t,s))
        x, rest = divmod(result[0], 2048)
        y, rest_y = divmod(result[1], 2048 * 23)
        assert rest == rest_y == 0 and x*x - 23**3*y*y == 2
        assert x == evaluate(trace, t)
        b=t*t-1
        assert b % 16 == 8
        candidate = evaluate(a, t)**2 * b**3
        assert (x-2)**2 < candidate < x*x-2
        assert candidate.denominator == 32
        t,s=multiply((t,s),(24,5))
    assert residues == [(5,1),(3,1),(3,7),(5,7)] * 2
    return {"controls_with_strict_window": 8, "residue_cycle": residues[:4],
            "value_denominator": 32, "multiplier_denominator": 128}


def inert_jet(parameters, modulus):
    def mul(a,b):
        return ((a[0]*b[0]+23*a[1]*b[1]) % modulus, (a[0]*b[1]+a[1]*b[0]) % modulus)
    def scale(a,k):
        return (a[0]*k % modulus, a[1]*k % modulus)
    def conjugate(a):
        return (a[0], -a[1] % modulus)
    def add(a,b):
        return ((a[0]+b[0]) % modulus, (a[1]+b[1]) % modulus)
    def inverse(a):
        return scale(conjugate(a), pow((a[0]**2-23*a[1]**2) % modulus, -1, modulus))

    gamma = (1,parameters[0])
    d = tuple(parameters[1:3])
    e = (parameters[3],0)
    c = mul(gamma,gamma)
    cinv = inverse(c)
    gi = inverse(gamma)
    prefactor = mul(gi,mul(gi,gi))
    q = [(1,0),mul(d,cinv),mul(e,cinv),
         scale(mul(conjugate(d),cinv),2),scale(mul(conjugate(c),cinv),4)]
    h = [(1,0)]
    for n in range(1,23):
        accum = (0,0)
        for i in range(1,min(4,n)+1):
            accum = add(accum,scale(mul(q[i],h[n-i]),-(2*n+i)*pow(2*n,-1,modulus)))
        h.append(accum)
    g = [mul(prefactor,h[i]) for i in range(18,23)]
    return (g[2][1], *add(g[3],scale(conjugate(g[1]),-2)),
            *add(g[4],scale(conjugate(g[0]),-4)))


def check_inert(path):
    p = 53
    assert pow(23,(p-1)//2,p)==p-1
    lines = path.read_text().splitlines()
    tally = re.fullmatch(r"prime (\d+), tested (\d+), constant (\d+), linear (\d+), all (\d+)", lines[-1])
    assert tally is not None
    prime, count, constant, linear, final = map(int, tally.groups())
    assert (prime,count,constant,linear,final)==(53,(p+1)*p**3,158311,405,5)
    results = []
    for line in lines[:-1]:
        key,gx,gy,dx,dy,e=line.split()
        assert key=="solution"
        gx,gy,dx,dy,e=map(int,(gx,gy,dx,dy,e))
        assert (gx,gy,dy)==(1,0,0)
        point=(gy,dx,dy,e)
        assert inert_jet(point,p)==(0,0,0,0,0)
        minor=minor_by_first_differences(inert_jet,point,p,4)
        det=determinant(minor,p)
        assert det != 0
        results.append({"chart": point,"jacobian_minor_determinant": det})
    assert [(*r["chart"],r["jacobian_minor_determinant"]) for r in results] == [
        (0,0,0,0,30), (0,4,0,20,26), (0,22,0,21,34), (0,31,0,21,34), (0,49,0,20,26)]
    return {"prime": p, "regular_chart_points": count, "constant_row_pass": constant,
            "constant_and_linear_pass": linear, "residue_solutions": results}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("inert_scan",type=Path,help="stdout from inert_scan.cpp at its default prime")
    args=parser.parse_args()
    if not __debug__:
        raise SystemExit("Run without -O so the arithmetic assertions execute.")
    trace=trace_polynomial()
    a,univariate=check_univariate(trace)
    result={"univariate": univariate, "orbit": check_orbit(trace,a),
            "two_coordinates":check_inert(args.inert_scan)}
    print(json.dumps(result,sort_keys=True,indent=2))


if __name__=="__main__":
    main()
