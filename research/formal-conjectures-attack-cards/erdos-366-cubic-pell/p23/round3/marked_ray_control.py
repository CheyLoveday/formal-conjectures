"""Check a marked finite panel on one common degree-23 descent generator."""

from fractions import Fraction
from json import dumps
from math import prod

F = [1, -6, -15, 35, 35, -56, -28, 36, 9, -10, -1, 1]
N = len(F) - 1
X0 = 646
Q = 8163464078754032316632794368121
ONE = [1] + [0] * (N - 1)


def evaluate(coefficients, x):
    value = 0
    for a in reversed(coefficients):
        value = value * x + a
    return value


def valuation(n, p):
    if not n:
        raise ValueError("positive valuation of zero is infinite")
    d = 0
    while not n % p:
        d += 1
        n //= p
    return d


def multiply(a, b, m):
    total = [0] * (2 * N - 1)
    for i, ai in enumerate(a):
        for j, bj in enumerate(b):
            total[i + j] += ai * bj
    for i in range(2 * N - 2, N - 1, -1):
        for j, c in enumerate(F[:-1]):
            total[i - N + j] -= total[i] * c
    return [a % m for a in total[:N]]


def linear(x):
    return [x, -1] + [0] * (N - 2)


def small_root(x, p, power):
    # The quotient (F(X)-F(646))/(X-646) evaluated at alpha is q/pi.
    m = p**power
    c = [0] * N
    a = 1
    for i in reversed(range(N)):
        c[i] = a * pow(Q, -1, m) % m
        a = a * X0 + F[i]
    cpower = ONE
    solution = [0] * N
    choose = Fraction(1)
    for i in range(power + 1):
        term = choose * (x - X0) ** i
        factor = term.numerator * pow(term.denominator, -1, m)
        solution = [(u + factor * w) % m for u, w in zip(solution, cpower)]
        choose = choose * (Fraction(1, 2) - i) / (i + 1)
        cpower = multiply(cpower, c, m)
    return solution


def q_component():
    # Lift all roots to q^5 to allow division by the one factor of q in pi.
    precision = Q**5
    modulus = Q**4
    roots_mod_q = [X0]
    for _ in range(N - 1):
        s = roots_mod_q[-1]
        roots_mod_q.append((s**3 - 3 * s) % Q)
    assert len(set(roots_mod_q)) == N
    roots = []
    derivative = [i * c for i, c in enumerate(F) if i]
    for a in roots_mod_q:
        assert evaluate(F, a) % Q == 0
        for _ in range(3):
            a = (
                a - evaluate(F, a) * pow(evaluate(derivative, a), -1, precision)
            ) % precision
        assert evaluate(F, a) % precision == 0
        roots.append(a)
    r = roots[0]
    assert valuation(X0 - r, Q) == 1
    x = (r + Q**2 * (X0 - r)) % precision
    x += ((2 - x) * pow(precision, -1, 4) % 4) * precision
    assert valuation(evaluate(F, x), Q) == 3
    local_roots = [Q]
    for r in roots[1:]:
        a = ((x - r) * pow(X0 - r, -1, modulus)) % modulus
        assert a % Q == 1
        v = 1
        for _ in range(2):
            v = (v - (v * v - a) * pow(2 * v, -1, modulus)) % modulus
        assert v * v % modulus == a
        local_roots.append(v)
    z = prod(local_roots) % modulus
    assert valuation(z, Q) == 1 and (evaluate(F, x) - Q * z * z) % modulus == 0

    # Reconstruct integral-basis coefficients by interpolation on the split roots.
    coefficients = [0] * N
    for i, r in enumerate(roots):
        basis = [1]
        denominator = 1
        for j, s in enumerate(roots):
            if j == i:
                continue
            denominator = denominator * (r - s) % modulus
            basis = [(-s * u + v) % modulus for u, v in zip(basis + [0], [0] + basis)]
        weight = local_roots[i] * pow(denominator, -1, modulus)
        coefficients = [(a + weight * b) % modulus for a, b in zip(coefficients, basis)]
    assert [evaluate(coefficients, r) % modulus for r in roots] == local_roots
    return x, coefficients


def endpoint_depths(x, p):
    assert x % 4 == 2
    return [
        valuation((x - 2) // 4, p) + 2 * valuation(evaluate(F, -x), p),
        valuation((x + 2) // 4, p) + 2 * valuation(evaluate(F, x), p),
    ]


def crt(values, moduli):
    m = prod(moduli)
    return sum(a * (m // s) * pow(m // s, -1, s) for a, s in zip(values, moduli)) % m


def lift_cube_unit(x, root, p, power):
    modulus = p**power
    target = ((x + 2) // 4) * pow(6, -1, modulus) % modulus
    assert (root**3 - target) % p == 0
    while (root**3 - target) % modulus:
        root = (root - (root**3 - target) * pow(3 * root**2, -1, modulus)) % modulus
    return root


def sixth_class_panel(xq, vq):
    places = [
        (2, 8, 4, small_root(1534, 2, 8)),
        (3, 3, 3, ONE),
        (7, 3, lift_cube_unit(198, -1, 7, 3), small_root(198, 7, 3)),
        (23, 2, 3, ONE),
        (Q, 4, lift_cube_unit(xq, 3, Q, 4), vq),
    ]
    moduli = [p**k for p, k, _, _ in places] + [25]
    # This time choose h globally first, so H=6h^3 holds as an integer identity.
    h = crt([r for _, _, r, _ in places] + [1], moduli)
    x = 24 * h**3 - 2
    vector = [crt([w[i] for _, _, _, w in places] + [0], moduli) for i in range(N)]
    m = prod(moduli[:-1])
    assert multiply(linear(X0), multiply(vector, vector, m), m) == [
        a % m for a in linear(x)
    ]
    assert h % 6 == 0 and (x + 2) // 4 == 6 * h**3
    assert (x - 2) // 4 % 23 == 0 and valuation((x - 2) // 4, 23) == 1
    assert valuation((x + 2) // 4, 2) == 7
    assert endpoint_depths(x, 5)[0] == 1
    assert all(a % 25 == 0 for a in vector)
    assert multiply(linear(X0), multiply(vector, vector, 5), 5) != [
        a % 5 for a in linear(x)
    ]
    depths = {str(p): endpoint_depths(x, p) for p, _, _, _ in places}
    expected = {"2": [0, 7], "3": [0, 4], "7": [2, 0], "23": [3, 0], str(Q): [0, 6]}
    assert depths == expected
    return {
        "H": "6*h^3",
        "h": str(h),
        "global_H_cube_full": True,
        "x": str(x),
        "v_integral_basis": [str(a) for a in vector],
        "local_depths_lower_upper": depths,
        "outside_panel_defect_prime": 5,
    }


def compute():
    assert evaluate(F, X0) == Q
    xq, vq = q_component()
    places = [
        (2, 8, 30, small_root(30, 2, 8)),
        (3, 3, X0, ONE),
        (7, 3, 198, small_root(198, 7, 3)),
        (23, 2, X0, ONE),
        (Q, 4, xq, vq),
    ]
    panel = {}
    for p, k, x, vector in places:
        modulus = p**k
        assert multiply(linear(X0), multiply(vector, vector, modulus), modulus) == [
            u % modulus for u in linear(x)
        ]
        lower, upper = endpoint_depths(x, p)
        assert lower != 1 and upper not in (1, 2)
        panel[str(p)] = {"precision": k, "depths_lower_upper": [lower, upper]}
    assert panel["2"]["depths_lower_upper"] == [0, 3]
    assert panel["7"]["depths_lower_upper"] == [2, 0]
    assert panel["23"]["depths_lower_upper"] == [3, 0]
    assert panel[str(Q)]["depths_lower_upper"] == [0, 6]

    # Impose an adverse lower defect outside the marked panel and break equality at 5.
    moduli = [p**k for p, k, _, _ in places] + [25]
    x = crt([x for _, _, x, _ in places] + [22], moduli)
    v = [crt([w[i] for _, _, _, w in places] + [0], moduli) for i in range(N)]
    m = prod(moduli[:-1])
    assert multiply(linear(X0), multiply(v, v, m), m) == [u % m for u in linear(x)]
    assert endpoint_depths(x, 5)[0] == 1 and x % 5 == 2
    assert all(a % 5 == 0 for a in v)
    assert multiply(linear(X0), multiply(v, v, 5), 5) != [a % 5 for a in linear(x)]
    assert (
        int(x % 4) == 2
        and valuation((x + 2) // 4, 2) == 3
        and valuation((x - 2) // 4, 23) == 1
    )
    return {
        "fixed_positive_generator": "646-alpha",
        "norm_q": Q,
        "x0_L_H": [646, 161, 162],
        "marked_panel": panel,
        "baseline_unmodified_depths": {
            str(p): endpoint_depths(X0, p) for p in (2, 7, 23, Q)
        },
        "split_components_over_q": N,
        "z_valuation_at_q": 1,
        "mixed_x": str(x),
        "mixed_v_integral_basis": [str(a) for a in v],
        "cover_congruence_modulus": str(m),
        "outside_panel_defect_prime": 5,
        "fixed_coefficient_six_panel": sixth_class_panel(xq, vq),
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled")
    print(dumps(compute(), indent=2))
