"""Certify the rank of the Jacobian of y^2=Q23(X/2) by elementary 2-descent checks."""

import json
from math import factorial, isqrt

# Integral polynomials are in ascending coefficient order.
F = (1, -6, -15, 35, 35, -56, -28, 36, 9, -10, -1, 1)
PRINCIPAL = {
    23: (2, 1),
    47: (-1, -2, 1),
    137: (-3, -2, 1, 1),
    139: (1, -1, -2, 1),
    229: (1, -1, 0, 1),
    277: (-3, -1, 1),
    367: (-3, -2, 2),
    461: (2, -2, -2, 0, 1),
    599: (-1, -1, 0, 1),
    643: (1, 0, 0, -2, 0, 1),
    691: (-1, 0, 0, -2, 0, 1),
    827: (-1, 0, 0, 0, 2, 1),
    829: (-1, -2, 2),
}
LOCAL_DIVISORS = [
    ((0, 1), (1,)),
    ((1, 1), (1,)),
    ((3, 1), (1,)),
    ((1, 7, 1), (2, 1)),
    ((1, 0, 3, 1), (2, 2, 1)),
]
GLOBAL_FACTORS = [(-1, 1), (0, 1), (1, 1), (-3, 0, 1)]


class PowerBasis:
    """Coefficient arithmetic in (Z/mZ)[x]/h, with m=0 denoting Z."""
    def __init__(self, monic, modulus=0):
        assert monic[-1] == 1
        self.monic = monic
        self.degree = len(monic) - 1
        self.modulus = modulus
        self.one = self.reduce((1,))
        self.x = self.reduce((0, 1))

    def reduce(self, coefficients):
        v = list(coefficients)
        n = self.degree
        v.extend([0] * max(0, n-len(v)))
        for i in range(len(v)-1, n-1, -1):
            leading = v[i]
            for j, coeff in enumerate(self.monic[:-1]):
                v[i-n+j] -= leading*coeff
        if self.modulus:
            return tuple(a % self.modulus for a in v[:n])
        return tuple(v[:n])

    def mul(self, a, b):
        v = [0] * (2*self.degree-1)
        for i, c in enumerate(a):
            for j, d in enumerate(b):
                v[i+j] += c*d
        return self.reduce(v)

    def power(self, a, n):
        value = self.one
        while n:
            if n % 2:
                value = self.mul(value, a)
            a = self.mul(a, a)
            n //= 2
        return value


def determinant(matrix):
    """Fraction-free Gaussian elimination over the integers."""
    a = [list(row) for row in matrix]
    n = len(a)
    sign, previous = 1, 1
    for i in range(n-1):
        pivot_row = next((j for j in range(i,n) if a[j][i]), None)
        if pivot_row is None:
            return 0
        if pivot_row != i:
            a[i], a[pivot_row] = a[pivot_row], a[i]
            sign = -sign
        pivot = a[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                value = a[j][k]*pivot - a[j][i]*a[i][k]
                assert value % previous == 0
                a[j][k] = value//previous
        previous = pivot
    return sign*a[-1][-1]


def norm(ring, polynomial):
    a = ring.reduce(polynomial)
    rows = []
    for _ in range(ring.degree):
        rows.append(a)
        a = ring.mul(a,ring.x)
    return determinant(rows)


def directions(numbers):
    space = {0}
    for n in numbers:
        space.update({v ^ n for v in space})
    return space


def fingerprint(ring, polynomial):
    # Encoded coefficients of (u^2047-1)/2 in F_2[alpha]/F.
    v = list(ring.power(ring.reduce(polynomial), 2047))
    v[0] = (v[0]-1) % 4
    assert all(c % 2 == 0 for c in v)
    return sum((c//2) << i for i,c in enumerate(v))


def divisor_image(ring, h):
    # Norm(x_P-alpha) for all conjugates of a root x_P of the monic h.
    return fingerprint(ring, [(-1)**(len(h)-1)*v for v in h])


def compute():
    field = PowerBasis(F)
    sieve_ring = PowerBasis(F,4)
    assert -norm(field, [i*c for i,c in enumerate(F) if i]) == 23**10
    minkowski = (factorial(11)*23**5)//11**11
    assert minkowski == 900
    possible = [23]
    for p in range(2,minkowski+1):
        if p == 23 or any(p % k == 0 for k in range(2,isqrt(p)+1)):
            continue
        f = next(j for j in range(1,12) if pow(p,j,23) in (1,22))
        if p == 2:
            assert f == 11
        if p**f <= minkowski:
            possible.append(p)
    assert sorted(possible) == sorted(PRINCIPAL)
    norms = {p:norm(field,coeff) for p,coeff in PRINCIPAL.items()}
    assert all(abs(n) == p for p,n in norms.items())

    # C_a(alpha) = 2 cos(a pi/23); order embeddings by increasing real root.
    cosines = [field.reduce([2]),field.x]
    for _ in range(2,22):
        curr = field.mul(field.x,cosines[-1])
        cosines.append(field.reduce(b-c for b,c in zip(curr,cosines[-2])))
    labels = range(21,0,-2)
    assert all(norm(field,cosines[a]) == -1 for a in labels)
    classes = [(0,0)]
    for a in labels:
        sign = sum(1<<j for j,b in enumerate(labels) if min((a*b)%46,(-a*b)%46)>11)
        unit_image = fingerprint(sieve_ring, cosines[a])
        classes += [(s ^ sign, u ^ unit_image) for s,u in classes]
    assert len({s for s,u in classes}) == 2**11
    real = directions([3 << (2*i+1) for i in range(5)])
    real_masks = [m for m,(s,u) in enumerate(classes) if s in real]
    assert len(real_masks) == 32

    local_witnesses = []
    for h,y in LOCAL_DIVISORS:
        d = len(h)-1
        # A quadratic or cubic over F_2 is irreducible iff it has no root.
        if d > 1:
            assert d in (2,3) and h[0] % 2 and sum(h) % 2
        ring = PowerBasis(h,8)
        assert any(c % 2 for c in y)
        assert ring.mul(ring.reduce(y),ring.reduce(y)) == ring.reduce(F)
        local_witnesses.append(divisor_image(sieve_ring,h))
    local = directions(local_witnesses)
    assert len(local) == 32
    admitted = [m for m in real_masks if classes[m][1] in local]
    assert len(admitted) == 16

    # These closed point divisors are defined globally with ordinate 1.
    minus_one = list(F)
    minus_one[0] -= 1
    for h in GLOBAL_FACTORS:
        assert not any(PowerBasis(h).reduce(minus_one))
    global_images = [divisor_image(sieve_ring,h) for h in GLOBAL_FACTORS]
    assert len(directions(global_images)) == 16
    assert directions(global_images) == {classes[m][1] for m in admitted}
    assert divisor_image(sieve_ring,(-2,1)) == 0
    return {
        "degree":11, "genus":5, "minkowski_bound_floor":minkowski,
        "principal_element_signed_norms":norms,
        "unit_signature_count":len(classes), "real_squareclasses":len(real_masks),
        "local_fingerprints":local_witnesses, "local_image_size":len(local),
        "surviving_global_masks":admitted, "global_divisor_fingerprints":global_images,
        "rank_lower":4, "rank_upper":4,
        "boundary_x2_unit_fingerprint":0,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Please run without Python optimization")
    print(json.dumps(compute(),indent=2))
