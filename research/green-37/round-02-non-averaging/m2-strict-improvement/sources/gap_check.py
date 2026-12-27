"""Exact arithmetic checks for the gap argument. Python 3.12+, no packages."""

from fractions import Fraction as F
from itertools import permutations, product


def cubic(t):
    return t**3 - 4*t + 2


def polynomial_checks():
    # Cleared differences are polynomials of degree at most three in t,
    # affine separately in the deficit and rho. Test determining grids.
    for t, f, rho in product(map(F, (2, 3, 4, 5)), (0, 1), (0, 1)):
        g = t - f
        z = (t*(2-rho) - 2*g + 1)/(t-1)
        y = (t*(1+z) - 3*g + 2)/(t-1)
        a = (3 + 2*t/(t-1))/(t-1)
        b = (t/(t-1))**2
        assert (y - t - a*f + b*rho)*(t-1)**2 == -cubic(t)
        assert (t*(1 + 1/(t-1) - t) - (2*t-2))*(t-1) == -cubic(t)


def budget():
    # The cubic is strictly increasing on this interval and thereafter.
    lo, hi = F(1675, 1000), F(1676, 1000)
    assert cubic(lo) < 0 < cubic(hi) and 3*lo**2 > 4
    amax = (3 + 2*lo/(lo-1))/(lo-1)
    bmin = (hi/(hi-1))**2
    assert amax < 12 and bmin > 6 and (amax+1)/(bmin-1) < 3
    assert 1+2/(lo-1) < 4 and 4*hi < 7
    cap = F(81, 100)
    tau = F(1, 10**6)
    delta = F(1, 1000)
    assert 2-2/lo > F(4, 5)
    assert 2-2/hi + 4*tau/30 < cap
    assert (4*hi+15)/F(4, 5) < 30

    # Coefficients of tau and delta in the direction-set calculation.
    steps, factor = 1700, 200
    assert hi + factor*tau < steps*delta
    density = 2
    walks = 5*density
    restriction = 2*4**2
    output = 12*(restriction//4) + 1
    witnesses = restriction + density + 1
    overlap = 2*witnesses + output
    assert overlap == 167 and overlap < factor
    growth = overlap + walks + witnesses + density
    terms = 2*5
    total_tau = terms*growth + 1
    total_delta = terms*(4+1)
    assert (total_tau, total_delta) == (2141, 50)

    # Losses in the outer graph, six successive lifts, final packing.
    assert restriction*cap + F(7+16, 30) < 34
    allowance = F(43, 1000)
    assert 4*hi*tau/30 + cap*(total_delta*delta + total_tau*tau) < allowance
    power_cost = factor**(steps-1)*30
    assert power_cost*35 <= 10**3920
    exponent = 24000
    for _ in range(6):
        assert power_cost <= tau*10**exponent
        exponent -= 3920
    assert exponent == 480
    assert 12 - 7*hi > 6*allowance + F(5, 10**exponent)


def linear_checks():
    parameters = tuple(map(F, (-3, 0, 1, 2))) + (F(-1, 2), F(2, 3))
    basis = tuple(tuple(int(i == j) for i in range(4)) for j in range(4))
    cuts = 0
    for s, v, t, u, r in permutations(parameters, 5):
        for c in (F(-2), F(1, 3)):
            # Test coefficients on the intercept and three directions.
            for a, da, db, dc in basis:
                # B=(a,db), A meets B at s, C meets B at v.
                pa = lambda x: a + s*db + (x-s)*da
                pb = lambda x: a + x*db
                pc = lambda x: a + v*db + (x-v)*dc
                lam = c*(r-s)/(r-u)
                other = v + lam*(t-v)/(t-s)
                z = pb(s) + lam*dc
                assert z == ((s-v)*pb(t) + (t-s)*pc(other))/(t-v)
                assert pa(u)+c*dc == ((u-s)*pa(r) + (r-u)*z)/(r-s)
                cuts += 1
    # Small graph, with collisions at both 0 and 1.
    lines = ((1, -2), (0, -1), (0, 0), (-1, 1))
    images = [[tuple(t**j*(a+t*d) for t in parameters) for a, d in lines]
              for j in range(5)]
    codes = {tuple(map(sum, zip(*values))) for values in product(*images)}
    assert len(codes) == len(lines)**5
    print(f"Passed polynomial and budget checks, {cuts} cut tests, {len(codes)} distinct codes")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O so the checks are active")
    polynomial_checks()
    budget()
    linear_checks()
