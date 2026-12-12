"""Verify the rank test in the upper cubic parametrisation."""

import json
from math import gcd, prod
from gaussian import connector as exact_connector
from gaussian import prime


def connector(c, h, d, n, sign=1):
    a, b = 0, 1
    for _ in range(d // 2):
        a, b = b, (2 * sign * (2 * c * h**3 - 1) * b - a) % n
    return (b - a) % n


def check(c, q, indices):
    assert prime(q) and q % 3 == 2 and (6 * c) % q
    rows = []
    seen = set()
    for d in indices:
        assert d > 1 and d % 2 and (q - 1) % (2 * d) == 0
        roots = {
            h
            for h in range(q)
            if not connector(c, h, d, q)
            and all(connector(c, h, i, q) for i in range(1, d) if d % i == 0)
        }
        assert not (seen & roots)
        seen.update(roots)
        assert 2 * len(roots) == sum(gcd(i, d) == 1 for i in range(1, d + 1))
        ranks = set()
        for w in range(2, q - 1):
            if pow(w, d, q) != q - 1 or any(
                pow(w, i, q) == q - 1 for i in range(1, d) if d % i == 0
            ):
                continue
            value = (w + 1) ** 2 * pow(4 * c * w, -1, q) % q
            ranks.add(pow(value, pow(3, -1, q - 1), q))
        assert ranks == roots
        for h in roots:
            assert c * h**3 % q not in (0, 1)
            assert sum(not connector(c, h + j * q, d, q * q) for j in range(q)) == 1
        rows.append([d, len(roots), len(roots) * (q - 1)])
    return dict(c=c, q=q, degree_roots_single_depth_lifts=rows)


def mod_seven():
    # For d = a*b with distinct prime factors this is the isolating product.
    def layer(a, b):
        return [
            exact_connector(s, a * b)
            * pow(exact_connector(s, a) * exact_connector(s, b), -1, 7)
            % 7
            for s in range(7)
        ]

    good = layer(5, 17)
    bad = layer(5, 11)
    assert set(good) <= {1, 6} and bad[2] == 3
    samples = 0
    for ell in (17, 41):
        for r in (5, 11, 13, 19):
            for i in (1, 2):
                for j in (1, 2):
                    d = ell**i * r**j
                    for s in range(7):

                        def at(e):
                            a, b = 0, 1
                            for _ in range(e // 2):
                                a, b = b, (2 * s * b - a) % 7
                            return (b - a) % 7

                        # Two positive and two negative Möbius weights.
                        v = (
                            prod([at(d), at(d // (ell * r))])
                            * pow(at(d // ell) * at(d // r), -1, 7)
                            % 7
                        )
                        assert v in (1, 6)
                        samples += 1
    return {"tested": samples, "d_85": good, "adverse_d_55": bad}


def control():
    assert 5441 % (8 * 85) == 1 and 5441 % 7 == 5441 % 3 == 2
    # H=343 is already cube-full. At degree 3, all new upper factors
    # are deep enough. The lower half remains deficient.
    c, h, m = 1, 7, 3
    H = c * h**3
    assert connector(c, h, m, 10**6) == 37**2
    lower_connector = 1 - 4 * H
    assert connector(c, h, m, 10**6, -1) == lower_connector % 10**6
    assert (H - 1) * lower_connector**2 + 1 == H * 37**4
    assert (H - 1) % 4 == 2 and connector(c, h, m, 2, -1)
    # Dropping the q=2 mod 3 condition: cube roots can split or be absent.
    assert [sum(x**3 % 31 == i for x in range(31)) for i in (1, 3)] == [3, 0]
    return {"H": H, "m": m, "upper": H * 37**4, "lower_depth_2": 1}


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(
        json.dumps(
            {
                "panels": [check(c, 281, [5, 7, 35]) for c in (1, 6, 18)],
                "control": control(),
                "mod_seven": mod_seven(),
                "progression": check(6, 5441, [5, 17, 85]),
            },
            indent=2,
        )
    )
