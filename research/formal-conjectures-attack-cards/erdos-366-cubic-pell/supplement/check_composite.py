"""Check the composite connector factorization, common primes and square exceptions."""
from math import gcd, isqrt
import json


def primes_of(n):
    return [p for p in range(2,n+1)
            if n % p == 0 and all(p % d for d in range(2,isqrt(p)+1))]


def trace(n,s):
    previous, current = 1,s
    for _ in range(1,n):
        previous, current = current, 2*s*current-previous
    return current


def q(n,s):
    square, residue = divmod(trace(n,s)+1,s+1)
    root = isqrt(square)
    assert residue == 0 and root*root == square
    return root


def run():
    rows = 0
    shared = set()
    for r in range(9,150,2):
        primes = primes_of(r)
        if r in primes:
            continue
        p = max(primes)
        h = r//p
        for s in range(3,202,2):
            first, second = q(p,s), q(h,trace(p,s))
            whole = q(r,s)
            assert whole == first*second and isqrt(whole)**2 != whole
            common = gcd(first,second)
            shared.add(common)
            while common % p == 0:
                common //= p
            assert common == 1
            rows += 1
    assert q(3,41) == 81
    return {"odd_seeds":[3,201],"odd_composite_degrees":[9,149],
            "pairs_checked":rows,"observed_gcd_values":sorted(shared),
            "prime_square_control":{"seed":41,"index":3,"connector":81}}


if __name__ == "__main__":
    print(json.dumps(run(),indent=2))
