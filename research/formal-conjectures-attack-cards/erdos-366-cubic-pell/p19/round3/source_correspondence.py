"""Independent integer checks of the p=19 source, norm, and boundary controls."""

import json
from math import isqrt


def connector(x, j):
    previous, current = 1, x - 1
    for _ in range(1, j):
        previous, current = current, x*current - previous
    return current


def pell_coordinates(s, k):
    a, b = 1, 0
    for _ in range(k):
        a, b = a*s + b*(s*s - 1), a + b*s
    return a, b


def cubic_norm(a, b, c):
    # Multiplication columns for a+b*t+c*t^2 in Z[t]/(t^3+t^2-6t-7).
    d, e, f = 7*c, a+6*c, b-c
    g, h, i = 7*f, d+6*f, e-f
    return a*(e*i-f*h) - d*(b*i-c*h) + g*(b*f-c*e)


def controls():
    # Twenty values settle the two polynomial identities of degree at most 19.
    for s in range(-9, 11):
        trace, _ = pell_coordinates(s, 19)
        _, u9 = pell_coordinates(s, 10)
        _, u8 = pell_coordinates(s, 9)
        q, p = u9-u8, u9+u8
        assert trace+1 == (s+1)*q*q and trace-1 == (s-1)*p*p
        assert q == connector(2*s, 9)
    # Ten values settle the norm identity of degree at most nine.
    for x in range(-3, 7):
        assert cubic_norm(x**3-5*x+6, x*x, x-1) == connector(x, 9)
    assert [connector(x, 9) for x in (-2, 0, 2)] == [-19, -1, 1]
    assert connector(6, 3) == 13**2
    rows = []
    for s, d, y in [(39, 95, 4), (685, 266, 42)]:
        l, h = (s-1)//2, (s+1)//2
        assert 2*s-2 == 4*l and l % 19 == 0 and l % 361 != 0
        assert s*s-d*y*y == 1 and all(isqrt(1+d*i*i)**2 != 1+d*i*i for i in range(1, y))
        q = connector(2*s, 9)
        root = isqrt(q)
        assert root*root < q < (root+1)**2
        local = next(r for r in range(361) if (r*r-q) % 361 == 0)
        rows.append(dict(S=s, L=l, H=h, D=d, fundamental_y=y, Q=q,
                         floor_sqrt=root, local_square_root_mod_361=local))
    return {"half_trace_identity_nodes": list(range(-9, 11)),
            "norm_identity_nodes": list(range(-3, 7)), "F_at_minus2_0_2": [-19,-1,1],
            "degree7_control_Q7_at_S3": 169, "degree19_fundamental_controls": rows}


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("run the verifier without Python optimization")
    print(json.dumps(controls(), indent=2))
