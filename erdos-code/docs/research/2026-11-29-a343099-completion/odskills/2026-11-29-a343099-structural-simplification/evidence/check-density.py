from fractions import Fraction
from itertools import product
from math import gcd, isqrt

discriminants = (3, 11, 19, 35, 51, 67, 91, 163, 627)
bounds = (1, 16, 64, 128)

def jacobi(n, d):
    n %= d
    sign = 1
    while n:
        while n % 2 == 0:
            n //= 2
            if d % 8 in (3, 5):
                sign = -sign
        n, d = d, n
        if n % 4 == d % 4 == 3:
            sign = -sign
        n %= d
    return sign if d == 1 else 0

def reduced_form(a, b, c):
    x, y = 1, 0
    while True:
        shift = (a - b) // (2 * a)
        x -= shift * y
        a, b, c = a, b + 2 * a * shift, c + b * shift + a * shift**2
        if c >= a:
            if c == a and b < 0:
                a, b, c = c, -b, a
                x, y = y, -x
            return (a, b, c), (x, y)
        a, b, c = c, -b, a
        x, y = y, -x

def forms_of(d):
    for a in range(1, isqrt(d // 3) + 1):
        for b in range(-a + 1, a + 1):
            c, remainder = divmod(b*b + d, 4*a)
            if remainder == 0 and a <= c and (a != c or b >= 0) and gcd(a, gcd(b, c)) == 1:
                yield a, b, c

def norm(form, x, y):
    a, b, c = form
    return a*x*x + b*x*y + c*y*y

points_checked = 0
form_checks = 0
for d, bound in product(discriminants, bounds):
    forms = set(forms_of(d))
    marks = set()
    const = (d + 1) // 4
    divisor_count = sum(jacobi(k, d) * (bound // k) for k in range(1, bound + 1))
    for g in range(1, isqrt(bound) + 1):
        for n in range(1, bound // (g*g) + 1):
            for r in range(n):
                if (r*r + r + const) % n:
                    continue
                b = 2*r + 1
                form, (x, y) = reduced_form(n, b, (b*b+d)//(4*n))
                assert form in forms and gcd(x, y) == 1 and norm(form, x, y) == n
                for sign in (1, -1):
                    mark = (form, sign*g*x, sign*g*y)
                    assert mark not in marks, (d, bound, mark)
                    marks.add(mark)
    assert len(marks) == 2 * divisor_count
    points_checked += len(marks)
    box = range(-isqrt(2*bound), isqrt(2*bound) + 1)
    # Lower rational approximation of the proposed upper bound.
    scale = 10**6
    sqrt_d_upper = Fraction(isqrt(d * scale**2) + 1, scale)
    sqrt_x_lower = Fraction(isqrt(bound * scale**2), scale)
    strict_bound = Fraction(85*bound, 12)/sqrt_d_upper + 19*sqrt_x_lower + 1
    for form in forms:
        assert sum(norm(form, x, y) <= bound for x, y in product(box, repeat=2)) <= strict_bound
        form_checks += 1

# Without squarefreeness, a root can produce an imprimitive form.
d, n, r = 27, 3, 1
b = 2*r + 1
assert (r*r + r + (d+1)//4) % n == 0
assert gcd(n, gcd(b, (b*b+d)//(4*n))) == 3
print(f'{len(discriminants)*len(bounds)} density cases, {points_checked} distinct marked vectors, {form_checks} strip bounds.')
print('Adverse nonsquarefree input d=27, n=3, r=1 gives the imprimitive form [3,3,3].')
