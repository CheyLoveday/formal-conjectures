"""Independently exercise all three private-kernel branches and a two-step tower."""

from itertools import count
from math import isqrt
import json

from transfer_controls import DF, F, cheb, crt, horner, prime, v


# Dense polynomial exponentiation by repeated division in (Z/4)[X].
def multiply_mod_four(a, b):
    product = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            product[i + j] += x * y
    while len(product) >= len(F):
        start = len(product) - len(F)
        factor = product[-1]
        for j, coeff in enumerate(F):
            product[start + j] -= factor * coeff
        assert product.pop() == 0
    return [x % 4 for x in product]


def fp_mod_four(a):
    power = [1]
    for digit in bin(2047)[2:]:
        power = multiply_mod_four(power, power)
        if digit == "1":
            power = multiply_mod_four(power, a)
    power[0] = (power[0] - 1) % 4
    assert all(x % 2 == 0 for x in power)
    return sum((x // 2) << j for j, x in enumerate(power))


def census(bound):
    isprime = bytearray(b"\x01") * (bound + 1)
    isprime[:2] = b"\x00\x00"
    for n in range(2, isqrt(bound) + 1):
        if isprime[n]:
            isprime[n * n : bound + 1 : n] = b"\x00" * ((bound - n * n) // n + 1)
    labels = [n for n in range(2, bound + 1) if isprime[n] and n % 46 in (1, 45)]
    by_residue = {r: {} for r in (1, 505, 551)}

    def extend(d, next_index, length):
        for i in range(next_index, len(labels)):
            product = d * labels[i]
            if product > bound:
                break
            r = product % 552
            if r in by_residue:
                counts = by_residue[r]
                counts[length] = counts.get(length, 0) + 1
            if i + 1 < len(labels) and product * labels[i + 1] <= bound:
                extend(product, i + 1, length + 1)

    extend(1, 0, 1)
    return {
        r: {"total": sum(a.values()), "by_number_of_primes": a}
        for r, a in by_residue.items()
    }


def nth_connector(stage, B, mod):
    S = cheb(23 ** (stage - 1), B, mod)
    return horner(F, 2 * S, mod)


def nth_derivative(stage, B, p):
    a, b = 1, B
    da, db = 0, 1
    for _ in range(23 ** (stage - 1)):
        a, b = b, (2 * B * b - a) % p
        da, db = db, (2 * a + 2 * B * db - da) % p
    return (2 * da * horner(DF, 2 * a, p)) % p


def tower_control():
    rows = []
    for i in (1, 2):
        order = 2 * 23**i
        q = next(1 + k * order for k in count(1) if prime(1 + k * order))
        for n in range(2, q):
            u = pow(n, (q - 1) // order, q)
            if pow(u, order // 2, q) != 1 and pow(u, order // 23, q) != 1:
                break
        assert pow(u, order, q) == 1
        B = (u + pow(u, -1, q)) * pow(2, -1, q) % q
        assert nth_connector(i, B, q) == 0
        inverse = pow(nth_derivative(i, B, q), -1, q)
        modulus = q
        for _ in range(3):
            next_modulus = modulus * q
            error = (nth_connector(i, B, next_modulus) - q**3) % next_modulus
            assert error % modulus == 0
            B = (B - modulus * (error // modulus) * inverse) % next_modulus
            assert (nth_connector(i, B, next_modulus) - q**3) % next_modulus == 0
            modulus = next_modulus
        rows.append(
            {"stage": i, "private_prime": q, "order_at_base": order, "base_residue": B}
        )
    common = crt(
        [(row["private_prime"] ** 4, row["base_residue"]) for row in rows] + [(2, 1)]
    )
    for row in rows:
        q = row["private_prime"]
        residues = [nth_connector(j, common, q**4) for j in (1, 2)]
        assert all(residues)
        depths = [v(r, q) for r in residues]
        upper = (cheb(23**2, common, q**7) + 1) * pow(2, -1, q**7) % q**7
        assert v(upper, q) == 6
        assert depths == ([3, 0] if row["stage"] == 1 else [0, 3])
        row.update({"connector_depths": depths, "top_depth": 6})
    return {"base": common, "steps": rows}


def compute():
    fps = [fp_mod_four(a) for a in [[2, -1], [-1], [2, 1]]]
    assert fps == [0, 1, 1]
    branch = {}
    for S in range(1, 2 * 23 * 23, 2):
        Q = horner(F, 2 * S, 23**2)
        if Q % 23 == 0:
            assert Q == 23**2 - 23 and (S + 1) % 23 == 0
            label = "ramified negative"
        elif Q % 23 == 1:
            label = "unramified positive"
        else:
            assert Q % 23 == 22
            label = "unramified negative"
        branch[label] = branch.get(label, 0) + 1
    assert branch == {
        "ramified negative": 23,
        "unramified positive": 253,
        "unramified negative": 253,
    }
    return {
        "fingerprints": {"2-alpha": fps[0], "-1": fps[1], "2+alpha": fps[2]},
        "odd_S_residues_mod_1058": branch,
        "kernel_counts_through_ten_million": census(10**7),
        "two_step_crt_control": tower_control(),
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(compute(), indent=2, sort_keys=True))
