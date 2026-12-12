"""Independent GP reconstruction of integral forms and affine local testing."""

from collections import Counter
from functools import lru_cache
from hashlib import sha256
from pathlib import Path
import subprocess
import json

HERE = Path(__file__).resolve().parent


@lru_cache(None)
def source(B, c, b, p):
    modulus = {2: 8, 3: 9}.get(p, p)
    for h in range(modulus):
        if c % p == 0 and h % p:
            continue
        H = c * h**3
        if p == 2 and (H % 8 != 0 if b else H % 2 == 0):
            continue
        for u in range(modulus):
            if B % p == 0 and u % p:
                continue
            if (H - 1 - B * u * u) % modulus == 0:
                return True
    return False


def trace(T, b, p):
    m = 9 if p == 3 else p
    A, B, C, D = T
    for x in range(m):
        for y in range(m):
            if (A * x**3 + B * x * x * y + C * x * y * y + D * y**3 - (2 - b)) % m == 0:
                return True
    return False


def verify(raw, primes, table):
    total = Counter()
    passed = Counter()
    discarded = Counter()
    for B, C, T in raw:
        if 19 not in primes and B * C % 19 == 0:
            continue
        for b in (0, 1):
            if not b:
                if C % 2 == 0:
                    continue
                c = C
            else:
                if B % 8 != 7:
                    continue
                c = C * 4 if C % 2 else C // 2
            key = (B, c, b)
            total[key] += 1
            p = next((p for p in primes if not source(B, c, b, p)), None)
            if p:
                discarded[f"source_mod_{p}"] += 1
                continue
            p = next(
                (p for p in primes if (p % 3 == 1 or p == 3) and not trace(T, b, p)),
                None,
            )
            if p:
                discarded[f"trace_mod_{p}"] += 1
                continue
            passed[key] += 1
    amounts = []
    for B, c, b, C, n, h, t in table:
        key = (B, c, b)
        assert total[key] == t
        amounts.append([B, c, b + 1, t, passed[key]])
    assert sum(r[3] for r in amounts) == total.total()
    return {
        "bound": primes[-1],
        "forms": total.total(),
        "rejected": dict(sorted(discarded.items())),
        "passed": passed.total(),
        "row_counts_hash": sha256(
            json.dumps(amounts, separators=(",", ":")).encode()
        ).hexdigest(),
    }


def main():
    result = subprocess.run(
        ["gp", "-q", "-f", "-s", "256M", str(HERE / "rec.gp")],
        capture_output=True,
        check=True,
    )
    assert not result.stderr
    raw = [json.loads(row) for row in result.stdout.splitlines()]
    report = []
    for path in ["classes.json", "classes19.json"]:
        table = json.loads((HERE / path).read_bytes())
        report.append(verify(raw, table["primes"], table["rows"]))
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    main()
