"""Exact controls for frequency deletion and integral indices on model spectra."""
from fractions import Fraction
from itertools import combinations
import json
from math import gcd, lcm


def convex_hull(points):
    points = sorted(set(points))

    def cross(a, b, c):
        return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])

    def lower(sequence):
        vertices = []
        for point in sequence:
            while len(vertices) >= 2 and cross(*vertices[-2:], point) <= 0:
                vertices.pop()
            vertices.append(point)
        return vertices[:-1]

    return set(lower(points) + lower(reversed(points)))


def span_generator(numbers):
    scale = lcm(*(v.denominator for v in numbers))
    return Fraction(gcd(*(int(v * scale) for v in numbers)), scale)


def main():
    for n in range(2, 97):
        axis = [(i, 0) for i in range(1, 2 * n + 1)]
        off = [(1, i) for i in range(1, 2 * n + 1)]
        signed = set(axis + off) | {(-a, -b) for a, b in axis + off}
        vertices = convex_hull(signed)
        assert all(point not in vertices for point in axis[:n] + off[:n])
        surviving = [point for point in signed if point[1] != 0]
        assert (1, 1) in convex_hull(surviving)
        assert (1, 1) not in vertices
        dx, dy = axis[n][0] - axis[n - 1][0], off[n][1] - off[n - 1][1]
        assert dx * dy == 1

    primes = [3, 5, 7, 11, 13, 17, 19, 23, 29, 31]
    generator = span_generator([Fraction(1, p) for p in primes])
    checked = 0
    for size in range(1, 5):
        for deleted in combinations(primes, size):
            retained = [Fraction(1, p) for p in primes if p not in deleted]
            index = span_generator(retained) / generator
            assert index == lcm(*deleted)
            checked += 1

    return {"axis_block_sizes": [2, 96], "exact_hulls_checked": 190,
            "integer_group_deletion_checks": checked,
            "full_spectrum_has_low_vertex_control": False,
            "after_axis_deletion_has_low_vertex": True,
            "model": "rank two axis and line, and finite rational cyclic controls"}


if __name__ == "__main__":
    print(json.dumps(main(), sort_keys=True))
