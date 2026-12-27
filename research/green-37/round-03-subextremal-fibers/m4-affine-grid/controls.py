#!/usr/bin/env python3
"""Exact finite controls for the affine-grid note.

This is a finite-slope model, NOT a realization of Davis's unbounded
available-height hypothesis or of the three-line chain construction.
"""
from fractions import Fraction as F
from itertools import product


def add(u, v):
    return tuple(x + y for x, y in zip(u, v))


def mul(c, u):
    return tuple(c * x for x in u)


def line(x1, x2, z):
    # a,d in Q^3; the distinguished old parameter is u=0.
    a = (F(x1), F(x2), F(0))
    d = (F(-x1), -F(x2, 2), F(z - x1 - x2))
    return a, d


def projection(g, r):
    a, d = g
    return add(a, mul(F(r), d))


def shear(g):
    """New P_t equals old P_(t-1); old u=0 becomes new u=1."""
    a, d = g
    return add(a, mul(F(-1), d)), d


def grid(n):
    return list(product(range(1, n + 1), repeat=2)), list(range(1, n + 1))


def sum_dilates(u, w):
    # Independent choices, exactly as in source (10), including w^0=1.
    out = {tuple(F(0) for _ in range(3))}
    for j in range(5):
        c = F(w) ** j
        out = {add(s, mul(c, x)) for s in out for x in u}
    return out


def one_dimensional_weight_count(w, n):
    vals = {sum(F(w) ** j * x for j, x in enumerate(xs))
            for xs in product(range(1, n + 1), repeat=5)}
    return len(vals)


def run():
    checked_fibers = 0
    for n in (2, 3, 4, 5):
        xs, zs = grid(n)
        g = [line(x[0], x[1], z) for z in zs for x in xs]
        assert len({d for _, d in g}) == n ** 3
        sizes = {r: len({projection(v, F(r)) for v in g})
                 for r in (-1, 0, 1, 2, 3)}
        # The three selected outer projections have exactly rank two.
        assert sizes[0] == n ** 2
        assert n ** 2 <= sizes[1] <= 4 * n ** 2
        assert n ** 2 <= sizes[2] <= 4 * n ** 2
        # Generic outer projections have rank three. Exact finite checks
        # below also certify the named failure of the all-height cap (3).
        assert sizes[1] == n * (2 * n - 1)
        assert sizes[2] == n * (2 * n - 1)
        assert sizes[3] == n ** 3
        assert sizes[-1] == n ** 3
        sheared = [shear(v) for v in g]
        sheared_sizes = {r: len({projection(v, F(r)) for v in sheared})
                         for r in (1, 2, 3, 4)}
        assert sheared_sizes[1] == n ** 2
        assert sheared_sizes[2] == sheared_sizes[3] == n * (2 * n - 1)
        assert sheared_sizes[4] == n ** 3

        for z in zs:
            e = [line(x[0], x[1], z) for x in xs]
            assert len(e) == n ** 2
            # Every conditional projection is injective on the x-grid.
            # Its entropy is log(n^2), or exponent 1 at B0=n^2.
            for r in (-3, -1, 0, 1, 2, 3, 7):
                assert len({projection(v, F(r)) for v in e}) == n ** 2
            checked_fibers += 1

            # At old w=0 the prescribed sum is just P_0(E).
            u0 = {projection(v, F(0)) for v in e}
            assert len(sum_dilates(u0, 0)) == n ** 2
            # After shearing, u=1 is nonzero and the sum in (10) is 5U.
            es = [shear(v) for v in e]
            u1 = {projection(v, F(1)) for v in es}
            s1 = sum_dilates(u1, 1)
            assert len(u1) == n ** 2
            assert len(s1) == (5 * n - 4) ** 2 <= 25 * n ** 2

            # Nonzero-w affine-grid controls.
            if n <= 3:
                for w in (1, 2):
                    uw = {projection(v, F(w)) for v in e}
                    sw = sum_dilates(uw, w)
                    c = one_dimensional_weight_count(w, n)
                    assert c <= (1 + 4 * w ** 4) * n
                    assert len(sw) <= c ** 2
                    assert len(sw) <= ((1 + 4 * w ** 4) * n) ** 2

        # Old P_0/new P_1 outer fibers have size exactly n.
        p0 = {projection(v, F(0)) for v in g}
        for value in p0:
            assert sum(projection(v, F(0)) == value for v in g) == n
        p1s = {projection(v, F(1)) for v in sheared}
        for value in p1s:
            assert sum(projection(v, F(1)) == value for v in sheared) == n

        print(f"N={n}: |G|={len(g)}, outer projection sizes={sizes}; "
              f"conditional fibers checked so far={checked_fibers}")

    # B0=N^2, h=3/2, a=1, b0=3/2, a/h=2/3.
    print("PASS: directions unique; outer slopes {0,1,2} have exponent 1;")
    print("      every tested conditional projection has exponent 1 > 2/3;")
    print("      outer new-P_1-fibers have exponent 1/2;")
    print("      nonzero-u prescribed sum has size (5N-4)^2 <= 25N^2;")
    print("      affine-grid sum controls pass.")
    print("LIMIT: generic outer slopes have exponent 3/2; no chain realization is asserted.")


if __name__ == "__main__":
    run()
