"""Rational bounds for the mod-four prime-race variance argument in VARIANCE.md."""

from fractions import Fraction as F


def reduced_log_interval(x):
    """Bound log(x) for 1 <= x <= 2 by the positive atanh series."""
    z = (x - 1) / (x + 1)
    terms = 12
    partial = 2 * sum(z ** (2*j + 1) / (2*j + 1) for j in range(terms))
    error = 2 * z ** (2*terms + 1) / ((2*terms + 1) * (1-z*z))
    return partial, partial + error


LOG2 = reduced_log_interval(F(2))
UNIT = 10**10


def log_interval(x):
    """Return a pair of integers bounding UNIT times log(x), for x >= 1."""
    x = F(x)
    k = 0
    while x > 2:
        x /= 2
        k += 1
    low, high = reduced_log_interval(x)
    low, high = UNIT * (low + k * LOG2[0]), UNIT * (high + k * LOG2[1])
    return low.__floor__(), high.__ceil__()


def check():
    # beta'(1) is dominated by an odd terminal index. Round each signed term upward.
    numerator = F(0)
    for k in range(1, 402):
        n = 2 * k + 1
        lo, hi = log_interval(n)
        numerator += F(hi if k % 2 else -lo, n * UNIT)
    denominator = sum(F((-1)**k, 2*k+1) for k in range(402))
    assert denominator > 0 and numerator / denominator < F(26, 100)
    gamma_lower = sum(F(1, k) for k in range(1, 101)) - F(log_interval(101)[1], UNIT)
    assert gamma_lower > F(57, 100)
    assert F(log_interval(F(4, 3))[1], UNIT) < F(29, 100)

    H = 10**6
    assert F(log_interval(2*H)[1], UNIT) < 15 and F(LOG2[1]) < 1
    # Sum_j (15 + j)^2 / 2^j = 2*15^2 + 4*15 + 6.
    tail = F(10 * (2*15**2 + 4*15 + 6), H)
    variance = F(29-57+52, 100) + tail
    assert variance < F(1, 4)
    print(f"Variance < {variance}; lower logarithmic density >= {1/(1+variance)} > 4/5.")


if __name__ == "__main__":
    check()
