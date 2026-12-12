"""Complete trace cubic cover for simultaneous square and cube coefficients."""

from collections import Counter
from functools import lru_cache
from itertools import product
from math import gcd, isqrt, prod
from pathlib import Path
import hashlib
import json
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
PRIMES = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31)


def digest(rows):
    return hashlib.sha256(json.dumps(rows, separators=(",", ":")).encode()).hexdigest()


def domain(bound):
    primes = [p for p in PRIMES if p <= bound]
    for assignment in product(range(4), repeat=len(primes)):
        B = prod(p for p, s in zip(primes, assignment) if s == 1)
        c = prod(p ** (s - 1) for p, s in zip(primes, assignment) if s >= 2)
        if c % 2:
            yield B, c, 1, c
        if B % 8 == 7:
            yield B, c, 2, c // 4 if c % 4 == 0 else 2 * c


def ring(B):
    # omega^2 = t*omega - n in the maximal order of Q(sqrt(-B)).
    return (1, (1 + B) // 4) if B % 4 == 3 else (0, B)


@lru_cache(maxsize=None)
def ideals(B):
    t, n = ring(B)
    D = 4 * n - t
    rows = []
    for m in range(1, isqrt(D // 3) + 1):
        for b in range(1 - m, m + 1):
            k, rem = divmod(b * b + D, 4 * m)
            if rem or k < m or (k == m and b < 0):
                continue
            assert (t + b) % 2 == 0 and gcd(m, b, k) == 1
            r = (t + b) // 2
            assert (r * r - t * r + n) == m * k
            rows.append((m, r))
    return rows


def generators(D, m, C):
    # Representatives g up to sign, by trace and coefficient of omega.
    target = 4 * C * m**3
    for y in range(1 + isqrt(target // D)):
        z = target - D * y**2
        x = isqrt(z)
        if x * x == z:
            yield x, y
            if x and y:
                yield -x, y


def cubics(B, C):
    t, n = ring(B)
    D = 4 * n - t
    for m, r in ideals(B):
        for trace, coeff in generators(D, m, C):
            assert (trace - t * coeff) % 2 == 0
            a, b = (trace - t * coeff) // 2, coeff
            assert a * a + t * a * b + n * b * b == C * m**3
            T, U, content = [], [], 0
            for i, binom in enumerate((1, 3, 3, 1)):
                div = m**i
                if a % div or b % div:
                    break
                v, w = a // div, b // div
                content = gcd(content, v, w)
                T.append(binom * (2 * v + t * w))
                U.append(binom * w)
                a, b = (t - r) * a + n * b, -a - r * b
            else:
                if content == 1:
                    A, E, F, G = T
                    assert (
                        E * E * F * F
                        - 4 * A * F**3
                        - 4 * E**3 * G
                        - 27 * A * A * G * G
                        + 18 * A * E * F * G
                        == 27 * D**3 * C**2
                    )
                    yield tuple(T), tuple(U)


def evaluate(coeffs, x, y):
    return sum(k * x ** (3 - i) * y**i for i, k in enumerate(coeffs))


def cover(bound):
    counts = Counter()
    coverage = []
    cases = []
    for B, c, a, C in sorted(domain(bound)):
        counts["parity_rows"] += 1
        # Every prime dividing C must split. At 2 the even case has B=7 mod8.
        if any(C % p == 0 and pow(-B, (p - 1) // 2, p) != 1 for p in PRIMES if p > 2):
            counts["nonsplit"] += 1
            continue
        start = len(cases)
        for T, U in cubics(B, C):
            cases.append((B, c, a, T, U))
        coverage.append((B, c, a, len(cases) - start))
        counts["forms"] += len(cases) - start
        if len(cases) == start:
            counts["no_class"] += 1
    return counts, coverage, cases


def request(cases):
    data = [str(len(cases))]
    for B, c, a, T, U in cases:
        data.append(json.dumps([T, 2 // a]))
    return ((ROOT / "exhaust.gp").read_text() + "\n".join(data) + "\n").encode()


def thue(cases):
    # Let GP read the whole job from a regular file. Early batches stalled.
    # Use a single GP thread. All diagnostics still fail the run, even with status 0.
    with tempfile.TemporaryFile() as src:
        src.write(request(cases))
        src.seek(0)
        result = subprocess.run(
            ["gp", "-q", "-f", "-s", "256M"],
            stdin=src,
            capture_output=True,
        )
    if result.stderr or result.returncode:
        raise ValueError(
            (result.stderr[:1000], result.returncode, len(result.stdout.splitlines()))
        )
    return parse_answers(cases, result.stdout)


def parse_answers(cases, output):
    rows = [json.loads(row) for row in output.splitlines()]
    assert [r[0] for r in rows] == list(range(1, len(cases) + 1))
    return [sorted(r[1]) for r in rows]


def cube_root(N):
    high = 1 << ((N.bit_length() + 2) // 3)
    low = 0
    while high - low > 1:
        mid = (low + high) // 2
        if mid**3 <= N:
            low = mid
        else:
            high = mid
    assert low**3 == N
    return low


def classify(cases, roots):
    seen = set()
    counts = Counter()
    for (B, c, a, T, U), sol in zip(cases, roots, strict=True):
        assert len(sol) == len(set(map(tuple, sol)))
        for x, y in sol:
            counts["signed_pairs"] += 1
            assert evaluate(T, x, y) == 2 // a
            u, rem = divmod(abs(a * evaluate(U, x, y)), 1 + ring(B)[0])
            if rem or not u:
                counts["half_integral" if rem else "zero"] += 1
                continue
            H = 1 + B * u**2
            if (a == 1 and not H % 2) or (a == 2 and H % 8):
                counts["wrong_depth_or_parity"] += 1
                continue
            assert not H % c
            h = cube_root(H // c)
            assert H == c * h**3
            counts["reconstructed"] += 1
            left = int(u % B == 0)
            right = int(all(h % p == 0 for p in PRIMES if c % p == 0))
            seen.add((H - 1, B, c, u, h, left, right))
    return counts, sorted(seen)


def run(bound, solver=thue):
    assert bound in PRIMES
    counts, coverage, cases = cover(bound)
    # Pure trace congruences are valid even without either fullness mark.
    # Check every affine pair. In particular form 3950 at bound 17 is
    # impossible modulo both 7 and 13 before invoking the Thue solver.
    selected = []
    active = []
    rejections = Counter()
    for i, row in enumerate(cases):
        B, c, a, T, U = row
        bad = next(
            (
                m
                for m in (9, 7, 13, 19)
                if all(
                    (evaluate(T, x, y) - 2 // a) % m for x in range(m) for y in range(m)
                )
            ),
            None,
        )
        if bad is None:
            selected.append(row)
            active.append(i)
        else:
            rejections[bad] += 1
    solutions = [[] for _ in cases]
    for i, sol in zip(active, solver(selected), strict=True):
        solutions[i] = sol
    checks, witnesses = classify(cases, solutions)
    return {
        "support_through": bound,
        "assignments": 4 ** (PRIMES.index(bound) + 1),
        "cover": dict(counts),
        "trace_rejections": dict(rejections),
        "solved": len(selected),
        "counts_hash": digest(coverage),
        "forms_hash": digest(cases),
        "solution_lists_hash": digest(solutions),
        "nonempty_solution_lists_one_based": [
            [i, r] for i, r in enumerate(solutions, 1) if r
        ],
        "roots": dict(checks),
        "unique_starts": len(witnesses),
        "both": sum(row[-1] * row[-2] for row in witnesses),
        "columns": ["N", "B", "c", "u", "h", "powerful", "cube_full"],
        "rows": witnesses,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(run(int(sys.argv[1])), indent=2))
