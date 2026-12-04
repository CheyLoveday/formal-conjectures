#!/usr/bin/env python3
"""Exact controls for the Erdos 398 valuation/cofactor report.

Everything searched is bounded.  Real-number comparisons used as proof
boundaries are backed by rational estimates, not binary floating point.
"""
from decimal import Decimal, getcontext
from fractions import Fraction
from math import factorial, gcd, isqrt
import json
import platform

getcontext().prec = 60


def vp(n, p):
    assert n > 0 and p >= 2
    a = 0
    while n % p == 0:
        a += 1
        n //= p
    return a


def factor_exponents(n):
    assert n > 0
    out = {}
    d = 2
    while d * d <= n:
        if n % d == 0:
            a = 0
            while n % d == 0:
                n //= d
                a += 1
            out[d] = a
        d = 3 if d == 2 else d + 2
    if n > 1:
        out[n] = 1
    return out


def K(n):
    return max(factor_exponents(n).values(), default=0)


def omega(n):
    return len(factor_exponents(n))


def primes_upto(n):
    return [p for p in range(2, n + 1) if factor_exponents(p) == {p: 1}]


def e_taylor_bounds(N=24):
    # Terms through 1/N! are summed.  The remaining tail is bounded by a
    # geometric series with ratio 1/(N+2), since successive ratios decrease.
    partial = sum((Fraction(1, factorial(j)) for j in range(N + 1)), Fraction(0))
    tail = Fraction(1, factorial(N + 1)) * Fraction(N + 2, N + 1)
    return partial, partial + tail


E_LO, E_HI = e_taylor_bounds()
assert E_LO < E_HI and E_LO > Fraction(27, 10) and E_HI < Fraction(272, 100)
# Explicit positive rational upper bounds for sqrt(2) and 2^(1/4).
SQRT2_HI = Fraction(1414213564, 10**9)
FOURTH2_HI = Fraction(1189208, 10**6)
assert SQRT2_HI**2 > 2
assert FOURTH2_HI**4 > 2

# For the k-free bound n <= 2^(1/4) exp(3k-2), k=2 gives n < 65.
K2_HI = FOURTH2_HI * E_HI**4
assert K2_HI < 65
# For the at-most-r-prime-divisors bound, r=1 gives n < 6532.
R1_HI = SQRT2_HI * E_HI**2 * 5**4
assert R1_HI < 6532
# The 7-free bound is below 10^9 (without claiming a new exhaustive search).
K7_HI = FOURTH2_HI * E_HI**19
assert K7_HI < 10**9
# But substituting k=7 into the earlier looser 2*exp(3*k+1) does not
# establish that comparison; the exact cap K<=6 must be used instead.
assert 2 * E_LO**22 > 10**9
# Adverse numerical control: Naciri's displayed loose prime-power expression
# 4 e^2 9^8 is NOT < 10^9.  e > 2.7 makes this an exact rational proof.
assert 4 * E_LO**2 * 9**8 > 10**9


def dec_k_bound(k):
    return Decimal(2) ** (Decimal(1) / Decimal(4)) * Decimal(3 * k - 2).exp()


# Use Decimal directly for readable values; exact Fraction comparisons above
# are what justify the integer cutoffs.
B_K2 = dec_k_bound(2)
B_K7 = dec_k_bound(7)
B_R1 = Decimal(2).sqrt() * Decimal(1).exp() ** 2 * Decimal(5) ** 4
SOURCE_R1 = Decimal(4) * Decimal(1).exp() ** 2 * Decimal(9) ** 8
assert B_K2 < 65 and B_K7 < 10**9 and B_R1 < 6532 and SOURCE_R1 > 10**9

# The two proved restrictions imply n <= 64 and n <= 6531 respectively.
SEARCH_LIMIT = 6531
squares = []
fact = 1
for n in range(1, SEARCH_LIMIT + 1):
    fact *= n
    N = fact + 1
    m = isqrt(N)
    if m * m == N:
        # Independent reconstruction through the consecutive-coprime machine.
        assert n >= 4 and m % 2 == 1
        a, b = (m - 1) // 2, (m + 1) // 2
        assert b - a == 1 and gcd(a, b) == 1 and a * b == fact // 4
        s = vp(fact, 2)
        assert sorted([vp(m - 1, 2), vp(m + 1, 2)]) == [1, s - 1]
        delta = 1 if vp(m - 1, 2) == s - 1 else -1
        u_num = m - delta
        u = u_num // (2 ** (s - 1))
        assert u_num == u * 2 ** (s - 1) and u % 2 == 1
        assert m % (2**s) == (delta + 2 ** (s - 1)) % (2**s)
        local = {}
        for p in primes_upto(n):
            vals = [vp(m - 1, p), vp(m + 1, p)]
            target = vp(fact, p)
            assert sum(vals) == target and min(vals) == (1 if p == 2 else 0)
            if p != 2:
                assert sorted(vals) == [0, target]
            local[str(p)] = vals
        squares.append({
            "n": n,
            "m": m,
            "a_b": [a, b],
            "v2_factorial": s,
            "m_mod_2^s": m % (2**s),
            "delta": delta,
            "K_omega_m_minus_1": [K(m - 1), omega(m - 1)],
            "K_omega_m_plus_1": [K(m + 1), omega(m + 1)],
            "prime_valuations_m_minus_plus": local,
        })

assert [(z["n"], z["m"]) for z in squares] == [(4, 5), (5, 11), (7, 71)]
squarefree_hits = [z["n"] for z in squares if z["n"] <= 64 and
                   min(z["K_omega_m_minus_1"][0], z["K_omega_m_plus_1"][0]) <= 1]
prime_power_hits = [z["n"] for z in squares if
                    min(z["K_omega_m_minus_1"][1], z["K_omega_m_plus_1"][1]) <= 1]
assert squarefree_hits == [4, 5, 7]
assert prime_power_hits == [4]

# Adverse hypotheses and endpoint controls.
assert gcd(4, 6) == 2                         # coprime after division by 2, not before
assert vp(factorial(4), 2) == 3 > Fraction(4, 2)  # n/(p-1), not n/p
assert 5 in factor_exponents(11 - 1)          # p=n is allowed; p<n would be wrong
assert vp(factorial(2), 2) == 1 and 29 > 27   # 29 > e^3 since e^3 < 27
assert 29 % 2 != 0 and factorial(2) % 29 != 0 # divisibility in Lemma 1 cannot be dropped
assert K(11 - 1) == 1 and K(11 + 1) == 2      # "some sign" differs from "both signs"
assert sorted([vp(71 - 1, 2), vp(71 + 1, 2)]) == [1, 3]  # not equal 2-adic split

result = {
    "python": platform.python_version(),
    "exact_derived_cutoffs": {
        "squarefree_some_sign": 64,
        "prime_power_some_sign": 6531,
        "seven_free_real_bound_below": 1000000000,
    },
    "decimal_bound_values_60_digit_precision": {
        "k=2_2^(1/4)e^4": str(B_K2),
        "k=7_2^(1/4)e^19": str(B_K7),
        "r=1_sqrt(2)e^2_5^4": str(B_R1),
        "source_loose_4e^2_9^8": str(SOURCE_R1),
    },
    "search": {
        "domain_n": [1, SEARCH_LIMIT],
        "predicate": "exact m=isqrt(n!+1), followed by m*m==n!+1",
        "n_values_checked": SEARCH_LIMIT,
        "all_square_hits": [[z["n"], z["m"]] for z in squares],
        "squarefree_cofactor_hits_within_proved_domain": squarefree_hits,
        "prime_power_cofactor_hits": prime_power_hits,
        "uniform_brocard_claim": False,
    },
    "known_solution_invariant_certificates": squares,
    "adverse_controls": {
        "gcd_before_halving_is_two": True,
        "wrong_n_over_p_valuation_bound_rejected": True,
        "prime_equal_n_boundary_retained": True,
        "nondivisor_lemma_counterexample_n2_x29": True,
        "some_sign_not_both_signs_n5": True,
        "source_loose_prime_power_number_exceeds_1e9": True,
        "source_k7_in_looser_formula_would_not_bound_below_1e9": True,
        "equal_2adic_split_rejected_n7": True,
    },
}
print(json.dumps(result, indent=2, sort_keys=True))
