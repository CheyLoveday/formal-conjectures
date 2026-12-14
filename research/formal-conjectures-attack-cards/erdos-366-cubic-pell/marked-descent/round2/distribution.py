"""Check the finite Galois image calculation from two split primes."""

from fractions import Fraction
from itertools import permutations, product
from pathlib import Path
import json

here = Path(__file__).resolve().parent
data = map(json.loads, (here / "ray_3_23.jsonl").read_bytes().splitlines())
records = {p: [r[2] for r in rows] for k, p, rows, *_ in data if k == "prime"}
assert records[23] == [[2, 0, 0]]
assert records[5] == [[2, 1, 0]] and records[59] == [[2, 0, 1]]
assert records[7][0][0] == 1
assert [r[1:] for r in records[181]] == [[1, 1], [0, 1], [2, 1]]
assert [r[1:] for r in records[499]] == [[2, 1], [2, 2], [2, 0]]
span = {(0,) * 7}
for p in (181, 499, 7):
    for u, v, w in permutations(records[p]):
        assert u[0] == v[0] == w[0]
        vector = (u[0], *u[1:], *v[1:], *w[1:])
        span = {
            tuple((a + n * b) % 3 for a, b in zip(r, vector, strict=True))
            for r in span
            for n in range(3)
        }
plane = list(product(range(3), repeat=2))
possible = {
    (x, s, t, u, v, (-s - u) % 3, (-t - v) % 3)
    for x in range(3)
    for (s, t), (u, v) in product(plane, repeat=2)
}
assert span == possible
split = [tuple(row[i : i + 2] for i in (1, 3, 5)) for row in span if row[0] == 2]
assert len(split) == 81
success = sum((0, 2) in r for r in split)
assert success == 25
directions = []
for step in ((0, 1), (1, 0), (1, 1), (1, 2)):
    multiples = {step, tuple(-v % 3 for v in step)}
    directions.append(
        sum(
            tuple((x - y) % 3 for x, y in zip(r[1], r[0], strict=True)) in multiples
            for r in split
        )
    )
assert directions == [18] * 4
eligible = Fraction(1, 6) + Fraction(1, 18)
survive = Fraction(1, 6) * Fraction(1, 9) + Fraction(1, 18) * Fraction(
    success, len(split)
)
assert 1 - survive / eligible == Fraction(68, 81)
print(
    json.dumps(
        dict(
            image=len(span),
            split=len(split),
            success=success,
            direction_counts=directions,
            eligible=str(eligible),
            survive=str(survive),
            relative_rejected=str(1 - survive / eligible),
        ),
        indent=2,
    )
)
