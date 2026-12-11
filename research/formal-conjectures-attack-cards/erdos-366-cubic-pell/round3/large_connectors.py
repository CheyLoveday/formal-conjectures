"""Exclude perfect squares in seven odd-prime Pell connectors at all heights."""

from fractions import Fraction
from math import comb, isqrt, lcm
import json


def difference(a, b):
    return [(a[i] if i < len(a) else 0) - (b[i] if i < len(b) else 0)
            for i in range(max(len(a), len(b)))]


def evaluate(coefficients, x):
    result = 0
    for c in reversed(coefficients):
        result = result*x+c
    return result


def positive_from(coefficients, start):
    # Taylor coefficients at start, in increasing order.
    translated = [sum(c * comb(i, j) * start**(i-j)
                      for i, c in enumerate(coefficients) if i >= j)
                  for j in range(len(coefficients))]
    return translated[0] > 0 and all(x >= 0 for x in translated)


def connector(prime):
    previous, current = [], [1]
    for _ in range((prime-1)//2):
        previous, current = current, difference([0, *(2*c for c in current)], previous)
    return difference(current, previous)


def square_comparison(prime):
    q = connector(prime)
    k = (len(q)-1)//2
    leading = isqrt(q[-1])
    assert len(q) == 2*k+1 and leading**2 == q[-1]
    # Match all terms of Q from degree 2k down through degree k.
    root = [Fraction(0) for _ in range(k)] + [Fraction(leading)]
    for j in reversed(range(k)):
        known = sum(root[i]*root[k+j-i] for i in range(j+1, k))
        root[j] = (q[k+j]-known)/(2*root[k])
    scale = lcm(*(c.denominator for c in root))
    center = [int(c*scale) for c in root]
    square = [sum(center[j]*center[i-j] for j in range(max(0,i-k),min(k,i)+1))
              for i in range(2*k+1)]
    remainder = difference([scale**2*c for c in q], square)
    while remainder and remainder[-1] == 0:
        remainder.pop()
    assert remainder and len(remainder) <= k
    sign = 1 if remainder[-1] > 0 else -1
    absolute = [sign*r for r in remainder]
    gap = [2*c for c in center]
    gap[0] += sign  # upper gap (C+1)^2-C^2, or lower gap C^2-(C-1)^2
    room = difference(gap, absolute)

    def covers(start):
        return all(positive_from(polynomial, start) for polynomial in (center, absolute, room))

    upper = 2
    while not covers(upper):
        upper *= 2
    lower = 1
    while lower+1 < upper:
        middle = (upper+lower)//2
        if covers(middle):
            upper = middle
        else:
            lower = middle
    return q, scale, center, remainder, upper


def verify(prime):
    q, scale, center, remainder, start = square_comparison(prime)
    # Filter the small range by necessary square residues, then check its survivors exactly.
    moduli = [64, 63, 65, 11, 17, 19, 23, 29, 31]
    admissible = []
    for modulus in moduli:
        squares = {x*x % modulus for x in range(modulus)}
        admissible.append({s for s in range(modulus) if evaluate(q,s) % modulus in squares})
    survivors = [s for s in range(2, start)
                 if all(s % modulus in good for modulus, good in zip(moduli, admissible))]
    square_inputs = [s for s in survivors if isqrt(evaluate(q,s))**2 == evaluate(q,s)]
    assert not square_inputs
    return {"prime": prime, "connector_low_to_high": q, "scale": scale,
            "center_low_to_high": center, "remainder_low_to_high": remainder,
            "square_sandwich_from": start, "finite_inputs": start-2,
            "finite_survivors_after_quadratic_residues": len(survivors),
            "square_inputs_at_or_above_two": square_inputs}


if __name__ == "__main__":
    print(json.dumps([verify(p) for p in (13, 17, 29, 37, 41, 53, 61)], indent=2))
