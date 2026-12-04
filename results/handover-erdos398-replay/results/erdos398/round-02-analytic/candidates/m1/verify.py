#!/usr/bin/env python3
"""Exact checks for the scoped Erdos 398 note. No floating-point search."""
from decimal import Decimal, getcontext
from fractions import Fraction
import hashlib, json, math
from pathlib import Path

DIRECT_CUTOFF = 1999             # proof gives n < 2000
MACHINE_CUTOFF = 29             # exhaustive partition machine, separately scoped
getcontext().prec = 60

def primes_up_to(n):
    sieve = bytearray([True]) * (n + 1)
    if n >= 0: sieve[0] = False
    if n >= 1: sieve[1] = False
    for p in range(2, math.isqrt(n) + 1):
        if sieve[p]: sieve[p*p:n+1:p] = bytes([False]) * (((n-p*p)//p)+1)
    return [p for p in range(2, n+1) if sieve[p]]

def vp(n, p):
    answer = 0
    while n % p == 0:
        answer += 1
        n //= p
    return answer

def vp_factorial(n, p):
    answer, q = 0, p
    while q <= n:
        answer += n//q
        q *= p
    return answer

def factor(n):
    assert n >= 1
    result = {}
    for p in primes_up_to(math.isqrt(n)):
        while n % p == 0:
            result[p] = result.get(p, 0)+1
            n //= p
    if n > 1: result[n] = result.get(n, 0)+1
    return result

def is_prime_power(n):
    return n > 1 and len(factor(n)) == 1

def direct_solutions(limit):
    """Reference predicate: n!+1 is exactly a square, all 1<=n<=limit."""
    f, answer = 1, []
    for n in range(1, limit+1):
        f *= n
        x = math.isqrt(f+1)
        if x*x == f+1: answer.append((n, x))
    return answer

def partition_machine(n):
    """Complete odd-prime-block assignment search; independent of isqrt search."""
    assert n >= 4
    f = math.factorial(n)
    V = vp_factorial(n, 2)
    odd_primes = [p for p in primes_up_to(n) if p != 2]
    blocks = [p**vp_factorial(n, p) for p in odd_primes]
    O = f//(2**V)
    found, records = set(), []
    for mask in range(1 << len(blocks)):
        S = 1
        for j, block in enumerate(blocks):
            if (mask >> j) & 1: S *= block
        assert O % S == 0
        A, B = 2*S, (2**(V-1))*(O//S)
        if abs(A-B) == 2:
            assert A > 0 and B > 0 and A*B == f and (A+B) % 2 == 0
            x = (A+B)//2
            assert x*x == f+1
            found.add(x)
            records.append({"mask": mask, "x": x})
    return sorted((n, x) for x in found), 1 << len(blocks), records

def certificate(n, x):
    f, V = math.factorial(n), vp_factorial(n, 2)
    signatures = []
    for p in primes_up_to(n):
        if p == 2: continue
        block = p**vp_factorial(n, p)
        hits = [eps for eps in (-1, 1) if (x-eps) % block == 0]
        assert len(hits) == 1
        signatures.append({"p": p, "factorial_exponent": vp_factorial(n, p),
                           "epsilon_in_x_minus_epsilon": hits[0]})
    valuations = {str(eps): vp(x-eps, 2) for eps in (-1, 1)}
    assert sorted(valuations.values()) == [1, V-1]
    assert math.gcd((x-1)//(2**valuations["1"]), (x+1)//(2**valuations["-1"])) == 1
    return {"n": n, "x": x, "v2_factorial": V,
            "v2_x_minus_epsilon": valuations, "odd_prime_signatures": signatures}

def D(x): return Decimal(x)

direct = direct_solutions(DIRECT_CUTOFF)
assert direct == [(4, 5), (5, 11), (7, 71)]
prime_power = []
for n, x in direct:
    ds = {str(eps): (x-eps) for eps in (-1, 1) if x-eps > 0}
    assert all(math.factorial(n) % d == 0 for d in ds.values())
    memberships = {d: is_prime_power(d) for d in ds.values()}
    if any(memberships.values()): prime_power.append((n, x, memberships))
assert [row[:2] for row in prime_power] == [(4, 5)]
# False global application: the restricted conclusion is not Brocard's theorem.
assert not any(is_prime_power(11-eps) for eps in (-1, 1))
assert not any(is_prime_power(71-eps) for eps in (-1, 1))

machine_solutions, machine_candidates, machine_hits = [], 0, []
for n in range(4, MACHINE_CUTOFF+1):
    sols, count, records = partition_machine(n)
    machine_solutions.extend(sols)
    machine_candidates += count
    machine_hits.extend({"n": n, **record} for record in records)
expected_small = [(n, x) for n, x in direct if n <= MACHINE_CUTOFF]
assert machine_solutions == expected_small == [(4, 5), (5, 11), (7, 71)]

# Rounding-free certificate that the a=8, r=1 analytic bound is <2000.
assert 2 < Fraction(63, 50)**3       # cube root of 2 < 63/50
assert 3 < Fraction(29, 20)**3       # cube root of 3 < 29/20
assert 9 < Fraction(21, 10)**3       # cube root of 9 < 21/10
rational_upper = (3*Fraction(29, 20)*Fraction(63, 50)*81*Fraction(21, 10)**2)
assert rational_upper < 2000         # also uses the elementary inequality e<3

E = Decimal(1).exp()
source_controls = {
    "source_prime_power_4e2_9to8": str(4*E**2*9**8),
    "source_cutoff_is_below_1e9": bool(4*E**2*9**8 < D(10)**9),
    "seven_free_loose_substitution_k7_2e22": str(2*E**22),
    "seven_free_sharp_K_at_most6_2e19": str(2*E**19),
    "sharp_seven_free_cutoff_is_below_1e9": bool(2*E**19 < D(10)**9),
    "source_lower_chebyshev_at_n2": {"pi_2": 1, "n_over_log_n": str(D(2)/D(2).ln()),
        "claimed_lower_inequality_holds": bool(D(2)/D(2).ln() <= 1)}
}
output = {
 "schema": "erdos398-m1-verification-v1",
 "direct_search": {"predicate": "math.isqrt(n!+1)^2 == n!+1", "domain": [1, DIRECT_CUTOFF],
     "solutions": direct, "prime_power_either_x_plus_or_minus_1": prime_power},
 "analytic_bound_certificate": {"parameters": {"a": 8, "r": 1, "n_at_least": 4},
     "real_bound": "2^(1/3)*e^(4/3)*9^(8/3)", "rational_strict_upper_bound": str(rational_upper),
     "rational_upper_decimal": str(Decimal(rational_upper.numerator)/Decimal(rational_upper.denominator)),
     "conclusion": "n < 2000", "a_equals_2_control": "excluded: 1-2/a=0 and all n powers cancel"},
 "partition_machine": {"domain": [4, MACHINE_CUTOFF],
     "candidate_unordered_factor_pairs_checked": machine_candidates, "solutions": machine_solutions,
     "hits": machine_hits,
     "coverage": "all subsets of all odd prime-power blocks of n!, with the exact 2-adic split"},
 "solution_certificates": [certificate(n, x) for n, x in direct],
 "source_controls": source_controls,
 "residual": "The machine beyond 29 and Brocard beyond 1999 are not searched or proved; fixed-r hypotheses are not known to cover all solutions."
}
text = json.dumps(output, indent=2, sort_keys=True)+"\n"
Path("verification-output.json").write_text(text, encoding="utf-8")
print(text, end="")
print("verify.py sha256:", hashlib.sha256(Path("verify.py").read_bytes()).hexdigest())
print("verification-output.json sha256:", hashlib.sha256(text.encode()).hexdigest())
