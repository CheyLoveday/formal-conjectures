"""Check disjoint simple-root families directly against the marked Chebyshev trace."""

from json import dumps


def connector(x, modulus):
    last, current = 1, x - 1
    for _ in range(2, 12):
        last, current = current, (x * current - last) % modulus
    return current


def trace(n, x, modulus):
    # C_n(x)=2T_n(x/2). Use the linear trace recurrence modulo the requested power.
    last, current = 2, x
    for _ in range(2, n + 1):
        last, current = current, (x * current - last) % modulus
    return current


def factors(h, d, a, modulus):
    upper_half = d * h**3 % modulus
    result = [(upper_half - 1) % modulus]
    x = (4 * upper_half - 2) % modulus
    for _ in range(a):
        result.append(connector(x, modulus))
        x = trace(23, x, modulus)
    return result


def actual_endpoints(h, d, a, modulus):
    # Use T_n itself, applied once at the full index, to check correctness of the mark.
    s = (2 * d * h**3 - 1) % modulus
    t0, t1 = 1, s
    for _ in range(2, 23**a + 1):
        t0, t1 = t1, (2 * s * t1 - t0) % modulus
    inv_two = pow(2, -1, modulus)
    return (t1 - 1) * inv_two % modulus, (t1 + 1) * inv_two % modulus


def panel(p, d, a):
    roots = [[] for _ in range(a + 1)]
    for h in range(p):
        zeros = [j for j, z in enumerate(factors(h, d, a, p)) if z == 0]
        assert len(zeros) <= 1
        if zeros:
            roots[zeros[0]].append(h)
    expected = [1] + [
        11 * 23 ** (j - 1) if p % (23**j) in (1, 23**j - 1) else 0
        for j in range(1, a + 1)
    ]
    assert [len(rs) for rs in roots] == expected
    p2, p3 = p**2, p**3
    for j, rows in enumerate(roots):
        for h in rows:
            f0 = factors(h, d, a, p2)[j]
            f1 = factors(h + p, d, a, p2)[j]
            slope = ((f1 - f0) // p) % p
            assert slope != 0
            lift = (-(f0 // p) * pow(slope, -1, p)) % p
            assert factors(h + p * lift, d, a, p2)[j] == 0
            adverse = h + p * ((lift + 1) % p)
            assert factors(adverse, d, a, p2)[j] % p2 != 0
            lower, upper = actual_endpoints(adverse, d, a, p3)
            if j == 0:
                assert lower % p == 0 and lower % p2 != 0
            else:
                assert upper % p2 == 0 and upper % p3 != 0
    expected_bad = sum(expected) * (p - 1)
    if p <= 137:
        seen = sum(
            any(f % p == 0 and f % p2 for f in factors(h, d, a, p2)) for h in range(p2)
        )
        assert seen == expected_bad
    return {
        "p": p,
        "d": d,
        "a": a,
        "root_counts_lower_then_connectors": expected,
        "forbidden_classes_mod_p_squared": expected_bad,
        "direct_complete_classes_through_p_squared": p <= 137,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with Python assertions enabled")
    controls = [
        panel(p, d, a)
        for p, d, a in (
            (5, 6, 1),
            (11, 529, 1),
            (47, 6, 1),
            (137, 23, 1),
            (47, 6, 2),
            (9521, 6, 2),
        )
    ]
    print(
        dumps(
            {
                "method": "separate single-stage trace for every checked source-depth defect",
                "panels": controls,
            },
            indent=2,
        )
    )
