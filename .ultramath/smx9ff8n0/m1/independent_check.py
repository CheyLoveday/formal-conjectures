#!/usr/bin/env python3
"""Independent full-bound enumeration and adverse catalogue-parser controls."""
from pathlib import Path
import gzip
import hashlib
import json
import math

from full4_catalogue import generate_full4, load_binary, parse_rows, LIMIT


def primes_upto(n: int) -> list[int]:
    sieve = bytearray(b"\x01") * (n + 1)
    if n >= 0:
        sieve[0] = 0
    if n >= 1:
        sieve[1] = 0
    for p in range(2, math.isqrt(n) + 1):
        if sieve[p]:
            sieve[p*p:n+1:p] = b"\x00" * (((n - p*p)//p) + 1)
    return [p for p in range(2, n + 1) if sieve[p]]


def enumerate_by_prime_valuations(limit: int) -> set[int]:
    """Canonical increasing-prime recursion; every emitted exponent is >=4."""
    # A larger prime cannot occur to the fourth power in a value <= limit.
    root = 1
    while (root + 1)**4 <= limit:
        root += 1
    primes = primes_upto(root)
    answer = {1}

    def visit(current: int, first_prime_index: int) -> None:
        for j in range(first_prime_index, len(primes)):
            p = primes[j]
            p4 = p**4
            if current * p4 > limit:
                break
            prime_power = p4
            while current * prime_power <= limit:
                value = current * prime_power
                answer.add(value)
                # Later prime factors must be strictly larger, ensuring a
                # unique recursion path for each prime factorization.
                visit(value, j + 1)
                prime_power *= p

    visit(1, 0)
    return answer


def expect_parser_failure(name: str, data: bytes, failures: list[str]) -> None:
    path = Path("parser_control_tmp.gz")
    with gzip.open(path, "wb") as f:
        f.write(data)
    try:
        list(parse_rows(path, LIMIT))
    except (ValueError, EOFError, gzip.BadGzipFile) as exc:
        failures.append(name + ": " + type(exc).__name__)
    else:
        raise AssertionError("adverse parser control passed: " + name)
    path.unlink()


def parser_controls() -> list[str]:
    path = Path("parser_control_tmp.gz")
    good = b"9 1\n32 5\n81 1\n81 32\n"
    with gzip.open(path, "wb") as f:
        f.write(good)
    assert [(r, c, a, b) for r, c, a, b in parse_rows(path, LIMIT)] == [
        (1, 9, 1, 8), (2, 32, 5, 27), (3, 81, 1, 80), (4, 81, 32, 49)
    ]
    path.unlink()
    failures: list[str] = []
    expect_parser_failure("blank line", b"9 1\n\n", failures)
    expect_parser_failure("unterminated final row", b"9 1", failures)
    expect_parser_failure("decreasing c", b"32 5\n9 1\n", failures)
    expect_parser_failure("duplicate row", b"9 1\n9 1\n", failures)
    expect_parser_failure("c equals boundary", b"1000000000000000000 1\n", failures)
    expect_parser_failure("extra whitespace", b"9  1\n", failures)
    expect_parser_failure("noncoprime row", b"9 3\n", failures)
    # Truncate the gzip trailer after writing an otherwise valid row.
    with gzip.open(path, "wb") as f:
        f.write(b"9 1\n")
    compressed = path.read_bytes()
    path.write_bytes(compressed[:-8])
    try:
        list(parse_rows(path, LIMIT))
    except (EOFError, gzip.BadGzipFile) as exc:
        failures.append("truncated gzip: " + type(exc).__name__)
    else:
        raise AssertionError("truncated gzip passed")
    path.unlink()
    return failures


def main() -> None:
    independent = enumerate_by_prime_valuations(LIMIT)
    binary = load_binary(Path("full4_u64le.bin"))
    regenerated, representations = generate_full4(LIMIT)
    assert independent == binary == regenerated
    report = {
        "full_bound": LIMIT,
        "independent_prime_valuation_count": len(independent),
        "binary_count": len(binary),
        "regenerated_count": len(regenerated),
        "regenerated_representations": representations,
        "all_three_sets_equal": True,
        "independent_sorted_sha256": hashlib.sha256(
            b"".join(n.to_bytes(8, "little") for n in sorted(independent))
        ).hexdigest(),
        "parser_adverse_controls_rejected": parser_controls(),
        "status": "PASS",
    }
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
