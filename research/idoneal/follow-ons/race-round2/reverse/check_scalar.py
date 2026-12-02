"""Bound a scalar test's range by Bernstein subdivision and evaluate exact moments."""
import hashlib
import json
from fractions import Fraction as F
from math import comb, factorial
from check_reverse import CENSUS, SCALE, transfer

WEIGHTS = (330, 195, 154, 122, 109, 93, 86, 78, 71)
CHEBYSHEV = (
    101375703184, -191767519228, 162019316766, -116968096356, 64734780550,
    -11925239245, -33974367557, 68499900630, -89240051269, 96271595786,
    -92269818990, 80155948008, -64381691254, 47538607394, -32729461319,
    20583541172, -12042483250, 6280726528, -3019608641, 1217583172,
    -446252430, 112952139, -26065788,
)


def monomials(linear, constant):
    # Expand sum c_k T_k(linear*x+constant) using T_(k+1)=2t T_k - T_(k-1).
    degree = len(CHEBYSHEV) - 1
    poly = [0] * (degree + 1)
    previous, current = [0], [1]
    for n, c in enumerate(CHEBYSHEV):
        for i, a in enumerate(current):
            poly[i] += c*a
        nxt = [0] * (len(current) + 1)
        for i, a in enumerate(current):
            nxt[i] += 2*constant*a
            nxt[i+1] += 2*linear*a
        for i, a in enumerate(previous):
            nxt[i] -= a
        previous, current = current, [constant, linear] if n == 0 else nxt
    poly[0] += 1000
    return [F(a, 10**12 + 2000) for a in poly]


def certify_range(bernstein):
    # Values on [0,1] are convex combinations of the coefficients. When the
    # control polygon exceeds the range, bisect by de Casteljau and retry.
    pending = [(0, bernstein)]
    leaves = 0
    deepest = 0
    while pending:
        depth, row = pending.pop()
        if min(row) >= 0 and max(row) <= 1:
            leaves += 1
            deepest = max(deepest, depth)
            continue
        if depth == 40:
            raise ValueError("Cannot certify polynomial in [0,1]")
        left, right = [], []
        while row:
            left.append(row[0])
            right.append(row[-1])
            row = [(x + y)/2 for x,y in zip(row,row[1:])]
        pending.extend([(depth + 1, left), (depth + 1, right[::-1])])
    return leaves, deepest


def sine_moment(k):
    return F(0) if k % 2 else F(comb(k, k//2), 2**k)


def torus_integral(poly, extra):
    # Product exponential generating series. If extra is j, insert one
    # sin(theta_j) before taking the ordinary expectation in all coordinates.
    degree = len(poly)-1
    series = [F(1)] + [F(0)]*degree
    for j, weight in enumerate(WEIGHTS):
        b = F(weight, sum(WEIGHTS))
        gen = [b**k*sine_moment(k + int(j == extra))/factorial(k) for k in range(degree+1)]
        series = [sum(gen[k]*series[n-k] for k in range(n+1)) for n in range(degree+1)]
    return sum(a*factorial(k)*series[k] for k,a in enumerate(poly))


def check():
    if not __debug__:
        raise RuntimeError("Run without -O so all exact checks are active.")
    raw = CENSUS.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == "9a813e175dba97ecbd3d8816543fdd096f2dec478b077cd198cedb5273c4cb18"
    centers = list(map(int, raw.splitlines()))[:len(WEIGHTS)]
    degree = len(CHEBYSHEV)-1
    unit_power = monomials(2, -1)
    bernstein = [sum(unit_power[k]*F(comb(i,k),comb(degree,k)) for k in range(i+1))
                 for i in range(degree+1)]
    leaves, depth = certify_range(bernstein)
    poly = monomials(1, 0)
    weighted_mean_upper = torus_integral(poly, None)
    for j, center in enumerate(centers):
        # The cosine contribution integrates to zero. Use both enclosure
        # endpoints for the sine coefficient to handle the sign of the moment.
        endpoints = [F(center+h, SCALE) for h in (-1,1)]
        assert endpoints[0] > F(1,2)
        integral = torus_integral(poly, j)
        weighted_mean_upper += max(integral*2*g/(F(1,4)+g*g) for g in endpoints)
    kappa = F(12,10**7)
    assert -weighted_mean_upper > kappa
    # Transfer is the same truncation as the Riesz certificate.
    transfer()
    d = F(1,10**8)
    gap = kappa - 103*d
    assert gap > 0 and F(75,10**8)*d < gap**2
    vectors = sum(2**j*comb(len(WEIGHTS),j)*comb(degree,j) for j in range(len(WEIGHTS)+1))
    return {"degree": degree, "ordinates": len(WEIGHTS), "spectral_vectors": vectors,
            "bernstein_leaves": leaves, "maximum_subdivision_depth": depth,
            "negative_weighted_mean_lower": str(kappa), "strict_reverse_lower": str(d)}


if __name__ == "__main__":
    print(json.dumps(check(), indent=2))
