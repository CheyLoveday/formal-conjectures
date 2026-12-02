"""Exact checks on the ordinary integral bounds and the direction of the product inequality."""
from fractions import Fraction
import json
from math import isqrt
from pathlib import Path
from zipfile import ZipFile


def main():
    with ZipFile(Path(__file__).resolve().parents[1] / "inputs/round2.zip") as packet:
        linear = Fraction(json.loads(packet.read("variance/receipt.json"))["linear_sum_upper"])
    lower = 2 - linear
    upper = 2 + linear
    derivative_margin = 1 / (2 * Fraction(179, 100)**2) - linear
    assert lower == Fraction("1.844432020") and upper == Fraction("2.155567980")
    assert derivative_margin > 0 and Fraction(145, 144) * linear < Fraction("0.157")

    limit = 500000
    is_prime = bytearray([1]) * (limit + 1)
    is_prime[:2] = b"\x00\x00"
    for prime in range(2, isqrt(limit) + 1):
        if is_prime[prime]:
            count = (limit - prime * prime) // prime + 1
            is_prime[prime * prime::prime] = bytes(count)
    products = {1: 1, 3: 1}
    difference = 0
    ties = []
    for prime in range(3, limit + 1, 2):
        if is_prime[prime]:
            cls = prime % 4
            difference += 1 if cls == 3 else -1
            products[cls] *= prime
            if difference == 0:
                assert products[1] > products[3]
                ties.append(prime)
    assert ties[0] == 5 and len(ties) == 10 and ties[-1] == 26921
    return {"integrated_lower": str(lower), "integrated_upper": str(upper),
            "uniform_derivative_margin_above_half": str(derivative_margin),
            "prime_limit": limit, "nonempty_ties_after_prime": len(ties),
            "first_tie": ties[0], "last_checked_tie": ties[-1]}


if __name__ == "__main__":
    print(json.dumps(main(), sort_keys=True))
