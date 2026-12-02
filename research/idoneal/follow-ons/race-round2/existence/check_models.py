"""Exact controls for the two rational-convex-hull examples in RESEARCH.md."""

from fractions import Fraction
import json


def orientation(a, b, c):
    return (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0])


def extreme_points(points):
    """Vertices of the real hull coincide with rational extremes for rational inputs."""
    points = sorted(set(points))

    def side(ordered):
        boundary = []
        for p in ordered:
            while len(boundary) >= 2 and orientation(boundary[-2], boundary[-1], p) <= 0:
                boundary.pop()
            boundary.append(p)
        return boundary

    return set(side(points)[:-1] + side(reversed(points))[:-1])


def signed(points):
    return {(0, 0)} | set(points) | {(-x, -y) for x, y in points}


def run():
    if not __debug__:
        raise RuntimeError("Run without -O so every exact check remains enabled.")

    # (n,1) is the exact coordinate vector of n*sqrt(2)+1 over Q.
    for n in range(2, 65):
        positive = [(j, 1) for j in range(n + 1)]
        hull = extreme_points(signed(positive))
        assert hull == {(0, 1), (n, 1), (0, -1), (-n, -1)}
        assert all(y == 1 for _, y in positive)
        for j, y in positive:
            # Each frequency is rationally dependent on two of the other positives.
            i, k = sorted({0, 1, 2} - {j})[:2]
            w = Fraction(j - i, k - i)
            assert ((1 - w) * i + w * k, (1 - w) + w) == (j, y)

        # The newly added frequencies are all above the finite positive spectrum.
        multiplier = 256
        scaled = [(multiplier * x, multiplier * y) for x, y in positive]
        expanded = extreme_points(signed(positive + scaled))
        assert not expanded.intersection(signed(positive))
        for (x, y), (sx, sy) in zip(positive, scaled):
            assert (Fraction(sx, multiplier), Fraction(sy, multiplier)) == (x, y)

    # For the starting ordinate 1 and 256^j, log_2(2+256^j) <= 8j+1.
    costs = []
    for j in range(1, 13):
        height = 256**j
        assert 2 + height <= 2 ** (8 * j + 1)
        costs.append(Fraction(8 * j + 1, height))
    assert all(a > b for a, b in zip(costs, costs[1:]))
    assert costs[-1] < Fraction(1, 10**26)

    # An extreme can be dependent. A collinear midpoint is nonextreme.
    assert extreme_points({(1, 0), (2, 0), (3, 0)}) == {(1, 0), (3, 0)}
    result = {
        "scope": "synthetic arithmetic controls",
        "signed_progression_rows": 63,
        "high_multiple_extensions": 63,
        "logarithmic_cost_bounds": len(costs),
        "last_cost_upper": str(costs[-1]),
        "midpoint_control": "nonextreme",
        "status": "PASS",
    }
    print(json.dumps(result, sort_keys=True, indent=2))


if __name__ == "__main__":
    run()
