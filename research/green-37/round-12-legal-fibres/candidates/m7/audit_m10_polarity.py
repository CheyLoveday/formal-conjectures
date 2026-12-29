#!/usr/bin/env python3
"""Exact scalar countercontrol for m10 Corollary D3's polarity.

This checks logical compatibility only. It does not construct a graph or a
Sat(h) sequence and makes no full-premise claim.
"""
from fractions import Fraction as F

h = F(5, 3)
a = 2 * h - 2
z0 = 1 / (h - 1)
target = h + a / h
delta = 1 + z0 - target
z_star = h + 1 - F(2) / h
assert (a, z0, target, delta, z_star) == (
    F(4, 3), F(3, 2), F(37, 15), F(1, 30), F(22, 15)
)
assert z0 - z_star == delta

# D1 with eps=1/300 versus Round-05 (6.4): a common permitted value.
eps = F(1, 300)
z_interval = z_star - eps
assert z_interval == F(439, 300)
assert z_interval >= z0 - delta - eps       # D1 lower bound
assert z_interval <= z_star                  # Round-05 upper bound
assert z0 - delta - eps < z_star             # nonempty intersection

# An exact profile paying the complete localized premium.
x, z, K, Qstar = F(1), z_star, F(0), F(149, 75)
premium = h * (2 - Qstar) / (h - 1)
assert premium == delta
assert z == z0 - premium == z_star
assert x + z - K == target
assert premium + (1 - x) + K == delta        # Theorem E's sufficient sum

# Every sufficiently small positive epsilon admits this profile under D1.
for eps_test in (F(1, 1000), F(1, 300), F(1, 100), F(1, 60)):
    assert x >= 1 - delta - eps_test
    assert z >= z0 - delta - eps_test
    assert F(0) <= K <= delta + eps_test

# The inference needed to reject Round-05 is different and is NOT supplied.
# A refutation would require, for some fixed eta>0, z > z_star + eta.
# Our permitted interval lies on the other side of z_star.
assert not (z_interval > z_star)

print("h,a,z0,target,delta,z_star =", h, a, z0, target, delta, z_star)
print("D1/Round-05 common z =", z_interval)
print("Q* =", Qstar, "premium =", premium)
print("x+z-K =", x + z - K, "Theorem-E sum =", premium + (1 - x) + K)
print("D3(i) and 'premium < delta' do not follow from D1")
print("M10 D3 POLARITY COUNTERCONTROL PASS")
