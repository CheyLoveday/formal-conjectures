"""Cross-check the numerical decisions made by the staged Lean certificates."""

import csv
import io
import json
from collections import defaultdict
from math import gcd, isqrt, prod
from pathlib import Path

from generate_lean_data import totients
from replay import PACKET, read_packet


def csv_rows(data):
    return [{key: int(value) for key, value in row.items()}
            for row in csv.DictReader(io.StringIO(data.decode()))]


def distinct_primes(n):
    factors = []
    for p in range(2, isqrt(n) + 1):
        if n % p == 0:
            factors.append(p)
            while n % p == 0:
                n //= p
        if n == 1:
            break
    if n > 1:
        factors.append(n)
    return factors


def fast_totient(n):
    ps = distinct_primes(n)
    return (n // prod(ps)) * prod(p - 1 for p in ps)


def reduced_form_count(q):
    count = 0
    for a in range(1, isqrt(q // 3) + 1):
        for b in range(a + 1):
            c, rem = divmod(q + b * b, 4 * a)
            if not rem and a <= c and gcd(gcd(a, b), c) == 1:
                count += 1 if b == 0 or b == a or a == c else 2
    return count


def euler_factor(d, p):
    if d % p == 0:
        return p
    if p == 2:
        return p - 1 if d % 8 in (1, 7) else p + 1
    return p - 1 if any((x * x + d) % p == 0 for x in range(p)) else p + 1


def candidates_for(fields, conductors):
    candidates = set()
    orders = {}
    for d, h in fields:
        unit_cap = 3 if d == 3 else 2 if d == 4 else 1
        for f, phi in conductors:
            if h * phi > 16 * unit_cap:
                continue
            q = d * f * f
            ps = distinct_primes(f)
            num = h * f * prod(euler_factor(d, p) for p in ps)
            den = (1 if f == 1 else unit_cap) * prod(ps)
            h_order, remainder = divmod(num, den)
            assert remainder == 0
            if num <= 16 * den:
                assert q not in orders
                orders[q] = (d, f, h, h_order)
                if q % 8 == 3 and num <= 6 * den:
                    candidates.add(q)
                elif q % 4 == 0 and q // 4 % 8 in (1, 2, 5, 6):
                    candidates.add(q // 4)
    return candidates, orders


def literal_triples(limit):
    triples = defaultdict(list)
    for a in range(1, isqrt(limit // 3) + 1):
        for b in range(a, isqrt((limit - a * a) // 2) + 1):
            for c in range(b, isqrt(limit - a * a - b * b) + 1):
                if gcd(gcd(a, b), c) == 1:
                    triples[a * a + b * b + c * c].append([a, b, c])
    return triples


def lean_count_model(n):
    triples = []
    for a in range(1, isqrt(n // 3) + 1):
        for b in range(a, isqrt((n - a * a) // 2) + 1):
            c = isqrt(n - a * a - b * b)
            if c >= b and a * a + b * b + c * c == n and gcd(gcd(a, b), c) == 1:
                triples.append([a, b, c])
    return triples


def main():
    root = Path(__file__).resolve().parents[2]
    packet = read_packet(root / (PACKET + ".zip"), root / (PACKET + ".md"))
    fields = [(abs(row["d"]), row["h_field"])
              for row in csv_rows(packet["root/results/fundamental_fields.csv"])]
    assert len({d for d, _ in fields}) == len(fields) == 1225
    assert all(reduced_form_count(d) == h for d, h in fields)

    phi = totients(4608)
    assert all(fast_totient(f) == phi[f] for f in range(4609))
    conductors = [(f, phi[f]) for f in range(1, 4609) if phi[f] <= 48]
    candidates, orders = candidates_for(fields, conductors)
    assert candidates == {row["n"] for row in csv_rows(packet["root/results/candidate_ledger.csv"])}
    assert orders == {abs(row["D"]): (abs(row["d"]), row["f"], row["h_field"], row["h_order"])
                      for row in csv_rows(packet["root/results/quadratic_orders.csv"])}

    direct = literal_triples(4075)
    solutions = json.loads(packet["root/results/solution_lists.json"])
    witnesses = json.loads(packet["root/results/solution_witnesses.json"])
    obtained = {str(k): [] for k in (1, 2, 3)}
    all_witnesses = {}
    for n in range(4076):
        assert direct[n] == lean_count_model(n)
        if 1 <= len(direct[n]) <= 3:
            obtained[str(len(direct[n]))].append(n)
            all_witnesses[str(n)] = direct[n]
    assert solutions == obtained and witnesses == all_witnesses

    assert [1, 1, 1] in direct[3]
    assert gcd(6, 9) > 1 and direct[793] == [[6, 9, 26]]
    without_five, _ = candidates_for(fields, [(f, phi_f) for f, phi_f in conductors if f != 5])
    assert orders[4075] == (163, 5, 1, 6) and 4075 not in without_five
    print(json.dumps({
        "role": "Python cross-check of numerical certificate predicates",
        "fields": len(fields), "conductor_initial_cases": 4609,
        "positive_conductors_with_totient_at_most_48": len(conductors),
        "max_such_conductor": max(f for f, _ in conductors),
        "orders": len(orders), "candidates": len(candidates), "largest_candidate": max(candidates),
        "literal_count_cases": 4076, "complete_witness_sets": len(all_witnesses),
        "controls": ["repeat allowed at 3", "common gcd at 793", "omitting f=5 loses 4075"],
    }, indent=2))


if __name__ == "__main__":
    main()
