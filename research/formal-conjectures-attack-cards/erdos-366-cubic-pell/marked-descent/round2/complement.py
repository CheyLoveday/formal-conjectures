"""Unrestricted signed Thue solves on the complementary cubic coordinate."""
from collections import Counter
from hashlib import sha256
import json
from math import gcd
from pathlib import Path
import subprocess
import sys
import tempfile


def factor(value):
    assert value > 0
    p = 2
    while p * p <= value:
        depth = 0
        while value % p == 0:
            depth += 1
            value //= p
        if depth:
            yield p, depth
        p += 1
    if value > 1:
        yield value, 1


def partition(c):
    support = list(factor(c))
    if any(e > 2 for _, e in support):
        return "cube_divisor"
    if gcd(c, 138) > 1:
        return "bad_gcd"
    if c % 9 not in (4, 5):
        return "mod_9"
    if any(p % 3 == 1 and pow(6, (p - 1) // 3, p) != 1 for p, _ in support):
        return "noncube_6"
    return "solve"


def solve(cases, gp):
    data = [str(len(cases))] + [str([[a, 0, 0, -p * c**2], 1]) for a, p, c in cases]
    with tempfile.TemporaryFile() as f:
        f.write(gp.read_bytes().rstrip() + b"\n" + ("\n".join(data) + "\n").encode())
        f.seek(0)
        run = subprocess.run(["gp", "-q", "-f", "-s", "256M"], stdin=f,
                             capture_output=True, check=True)
    if run.stderr:
        raise ValueError(run.stderr)
    rows = [json.loads(line) for line in run.stdout.splitlines()]
    assert [r[0] for r in rows] == list(range(1, len(cases) + 1))
    return [sorted(sol) for i, sol in rows]


def inverse(a, p, c, h, y):
    assert a * h**3 - p * c**2 * y**3 == 1
    if h <= 0 or y <= 0:
        return {"positive": False}
    b = w = 1
    for q, e in factor(y):
        w *= q ** (e // 2)
        b *= q ** (e % 2)
    t = c * w**3
    assert b * w**2 == y and p * b**3 * t**2 == a * h**3 - 1
    return dict(positive=True, h=h, b=b, t=t, w=w, p_coprime=gcd(p, b*t) == 1,
                six_divides_h=h % 6 == 0)


def main(gp):
    rows = [(c, partition(c)) for c in range(1, 10001)]
    cases = [(6, 23, c) for c, category in rows if category == "solve"]
    extra = [(1, 31, 2), (6, 1295, 1)]
    results = solve(cases + extra, gp)
    records = []
    for (a, p, c), sol in zip(cases + extra, results, strict=True):
        if sol:
            records.append(dict(case=[a, p, c], solutions=sol,
                                inverse=[inverse(a, p, c, *xy) for xy in sol]))
    assert [5, 1] in results[-2] and [6, 1] in results[-1]
    assert all(not sol for sol in results[:-2])
    # The identity y=b*w^2 permits the same prime in b, w and c.
    example = inverse(1, 31, 2, 5, 1)
    assert example["t"] == 2 and example["p_coprime"]
    return dict(bound=10000, counts=Counter(s for _, s in rows),
                cases=[c for _, _, c in cases], nonempty=records,
                partition_sha256=sha256(json.dumps(rows).encode()).hexdigest())


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("enable assertions")
    print(json.dumps(main(Path(sys.argv[1])), indent=2))
