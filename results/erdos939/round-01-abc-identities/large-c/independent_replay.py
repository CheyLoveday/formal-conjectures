#!/usr/bin/env python3
"""Independent large-c parser and prime-valuation replay for Erdos 939 r=4.

The primary binary is read only after this replay has independently generated
its own set and scanned every source row.  All arithmetic is exact integer
arithmetic; the largec file is a discovered-row catalogue, not an asserted
exhaustive enumeration of its c interval.
"""
from __future__ import annotations

import array
import gzip
import hashlib
import json
import math
from pathlib import Path
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[3]
DATA = PROJECT / 'results/erdos939/round-01-abc-identities/data/big_triples.gz'
PRIMARY_BINARY = HERE / 'primary-full4-u64le.bin'
REPLAY_BINARY = HERE / 'replay-full4-u64le.bin'
REPORT = HERE / 'replay-report.json'
LOWER = 10**18
UPPER_EXCLUSIVE = 2**63
UPPER_INCLUSIVE = UPPER_EXCLUSIVE - 1
EXPECTED_ROWS = 9_345_651
EXPECTED_GZIP_BYTES = 138_738_310


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1 << 20), b''):
            h.update(block)
    return h.hexdigest()


def fourth_root(limit: int) -> int:
    root = math.isqrt(math.isqrt(limit))
    while (root + 1)**4 <= limit:
        root += 1
    while root**4 > limit:
        root -= 1
    return root


def primes_through(limit: int) -> list[int]:
    composite = bytearray(limit + 1)
    result = []
    for p in range(2, limit + 1):
        if composite[p]:
            continue
        result.append(p)
        if p * p <= limit:
            composite[p*p:limit+1:p] = b'\x01' * (((limit - p*p)//p) + 1)
    return result


def generate_by_prime_valuations(limit: int) -> set[int]:
    """Canonical increasing-prime DFS; emits every exponent >=4 exactly."""
    primes = primes_through(fourth_root(limit))
    answer = {1}

    def visit(current: int, first: int) -> None:
        for index in range(first, len(primes)):
            p = primes[index]
            power = p**4
            if current * power > limit:
                break
            while current * power <= limit:
                value = current * power
                answer.add(value)
                visit(value, index + 1)
                power *= p

    visit(1, 0)
    return answer


def direct_factor_predicate(n: int) -> bool:
    if n < 1:
        return False
    m = n
    p = 2
    while p * p <= m:
        if m % p == 0:
            exponent = 0
            while m % p == 0:
                m //= p
                exponent += 1
            if exponent < 4:
                return False
        p = 3 if p == 2 else p + 2
    return m == 1


def factor(n: int) -> dict[int, int]:
    result: dict[int, int] = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            result[p] = result.get(p, 0) + 1
            n //= p
        p = 3 if p == 2 else p + 2
    if n > 1:
        result[n] = result.get(n, 0) + 1
    return result


def save_u64le(values: set[int], path: Path) -> bytes:
    packed = array.array('Q', sorted(values))
    if sys.byteorder != 'little':
        packed.byteswap()
    raw = packed.tobytes()
    assert len(raw) == 8 * len(values)
    path.write_bytes(raw)
    return raw


def parse_rows(path: Path):
    """Strict, streaming c,a grammar with complete source-domain checks."""
    previous_c = -1
    group_c = -1
    group_a: set[int] = set()
    with gzip.open(path, 'rb') as stream:
        for number, line in enumerate(stream, 1):
            if not line.endswith(b'\n') or line.count(b'\n') != 1:
                raise ValueError(f'blank/unterminated/multiline row {number}')
            fields = line[:-1].split(b' ')
            if len(fields) != 2 or not all(field.isdigit() for field in fields):
                raise ValueError(f'bad c,a grammar at row {number}: {line[:100]!r}')
            c, a = map(int, fields)
            b = c - a
            if not (LOWER <= c < UPPER_EXCLUSIVE):
                raise ValueError(f'c outside declared large-c domain at row {number}: {c}')
            if not (0 < a < b):
                raise ValueError(f'expected distinct ordered legs at row {number}: {c} {a}')
            if math.gcd(a, b) != 1:
                raise ValueError(f'noncoprime source row {number}: {c} {a}')
            if c < previous_c:
                raise ValueError(f'decreasing c at row {number}')
            if c != group_c:
                group_c = c
                group_a = set()
            if a in group_a:
                raise ValueError(f'duplicate c,a within c group at row {number}')
            group_a.add(a)
            previous_c = c
            yield number, c, a, b, line


def scan(path: Path, full4: set[int], *, require_real_source: bool) -> dict:
    started = time.monotonic()
    decompressed_hash = hashlib.sha256()
    decompressed_bytes = 0
    rows = c_full = two_legs = 0
    first_pair = last_pair = None
    min_c = None
    max_c = 0
    lexicographic_diagnostics = 0
    previous_pair = None
    witnesses = []
    for rows, c, a, b, raw in parse_rows(path):
        decompressed_hash.update(raw)
        decompressed_bytes += len(raw)
        pair = (c, a)
        if first_pair is None:
            first_pair = pair
        if previous_pair is not None and pair < previous_pair:
            lexicographic_diagnostics += 1
        previous_pair = pair
        last_pair = pair
        min_c = c if min_c is None else min(min_c, c)
        max_c = max(max_c, c)
        if c not in full4:
            continue
        c_full += 1
        afull = a in full4
        bfull = b in full4
        if afull + bfull == 1:
            two_legs += 1
        if afull and bfull:
            fa, fb, fc = factor(a), factor(b), factor(c)
            assert all(e >= 4 for e in (*fa.values(), *fb.values(), *fc.values()))
            assert math.gcd(a, b) == 1 and a != b and a + b == c
            merged = fa | fb | fc
            assert len(merged) == len(fa) + len(fb) + len(fc)
            radical = math.prod(merged)
            assert radical**4 <= a*b*c and 4*a*b*c < c**3
            witnesses.append({
                'a': a, 'b': b, 'c': c,
                'factorizations': {'a': fa, 'b': fb, 'c': fc},
                'rad_abc': radical,
                'quality_exact_inequality': 'rad(abc)^4 <= abc and 4*abc < c^3',
            })
    if require_real_source:
        assert rows == EXPECTED_ROWS, (rows, EXPECTED_ROWS)
        assert path.stat().st_size == EXPECTED_GZIP_BYTES
    return {
        'rows': rows,
        'first_c_a': first_pair,
        'last_c_a': last_pair,
        'min_c': min_c,
        'max_c': max_c,
        'decompressed_bytes': decompressed_bytes,
        'decompressed_sha256': decompressed_hash.hexdigest(),
        'c_full_rows': c_full,
        'exactly_two_of_three_legs_full_rows': two_legs,
        'lexicographic_pair_order_violations_diagnostic': lexicographic_diagnostics,
        'witness_count': len(witnesses),
        'witnesses': witnesses,
        'elapsed_seconds': time.monotonic() - started,
    }


def expect_control_failure(name: str, data: bytes, directory: Path, full4: set[int], reports: dict) -> None:
    path = directory / f'{name}.gz'
    with gzip.open(path, 'wb') as stream:
        stream.write(data)
    try:
        scan(path, full4, require_real_source=False)
    except (ValueError, EOFError, gzip.BadGzipFile) as exc:
        reports[name] = {'accepted': False, 'exception': type(exc).__name__}
    else:
        raise AssertionError(f'adverse parser control passed: {name}')


def parser_controls(full4: set[int]) -> dict:
    good = b'1000000000000000000 1\n'
    reports = {}
    with tempfile.TemporaryDirectory(dir=HERE) as tmp:
        directory = Path(tmp)
        path = directory / 'good.gz'
        with gzip.open(path, 'wb') as stream:
            stream.write(good)
        result = scan(path, full4, require_real_source=False)
        assert result['rows'] == 1
        reports['good_boundary_row'] = {'accepted': True, 'rows': 1}
        expect_control_failure('below_lower_bound', b'999999999999999999 1\n', directory, full4, reports)
        expect_control_failure('at_upper_bound', b'9223372036854775808 1\n', directory, full4, reports)
        expect_control_failure('blank_line', good + b'\n', directory, full4, reports)
        expect_control_failure('unterminated_final_row', good[:-1], directory, full4, reports)
        expect_control_failure('decreasing_c', good + b'999999999999999999 1\n', directory, full4, reports)
        expect_control_failure('noncoprime', b'1000000000000000000 2\n', directory, full4, reports)
        expect_control_failure('equal_legs', b'1000000000000000000 500000000000000000\n', directory, full4, reports)
        expect_control_failure('duplicate_row', good + good, directory, full4, reports)
        expect_control_failure('extra_whitespace', b'1000000000000000000  1\n', directory, full4, reports)
        path = directory / 'truncated.gz'
        with gzip.open(path, 'wb') as stream:
            stream.write(good)
        path.write_bytes(path.read_bytes()[:-8])
        try:
            scan(path, full4, require_real_source=False)
        except (EOFError, gzip.BadGzipFile) as exc:
            reports['truncated_gzip'] = {'accepted': False, 'exception': type(exc).__name__}
        else:
            raise AssertionError('truncated gzip passed')
    return reports


def main() -> None:
    total_started = time.monotonic()
    full4 = generate_by_prime_valuations(UPPER_INCLUSIVE)
    assert max(full4) <= UPPER_INCLUSIVE
    assert UPPER_EXCLUSIVE not in full4
    assert 512 in full4  # 2^9 adverse regression from the earlier generator.
    assert all(direct_factor_predicate(n) for n in (1, 16, 81, 2**4*3**5, 512))
    assert not any(direct_factor_predicate(n) for n in (2, 4, 8, 2**4*3**3))
    small = generate_by_prime_valuations(200_000)
    reference = {n for n in range(1, 200_001) if direct_factor_predicate(n)}
    assert small == reference
    replay_raw = save_u64le(full4, REPLAY_BINARY)
    replay_hash = hashlib.sha256(replay_raw).hexdigest()

    result = scan(DATA, full4, require_real_source=True)
    controls = parser_controls(full4)

    # First contact with primary-derived bytes: post-scan equality check only.
    primary_raw = PRIMARY_BINARY.read_bytes()
    assert primary_raw == replay_raw, 'independent and primary 4-full sets differ'
    report = {
        'schema': 'erdos939-r4-large-c-independent-replay-v1',
        'status': 'PASS',
        'source_gzip': str(DATA),
        'source_gzip_bytes': DATA.stat().st_size,
        'source_gzip_sha256': sha256_file(DATA),
        'declared_source_interval': '[10^18, 2^63)',
        'completeness_scope': 'Every row of this discovered-triples byte stream was scanned; the interval itself is not asserted to have been exhaustively enumerated by ABC@home.',
        'expected_rows': EXPECTED_ROWS,
        'generator': 'independent canonical increasing-prime valuation recursion; every emitted exponent >=4',
        'generator_inclusive_bound': UPPER_INCLUSIVE,
        'full4_count': len(full4),
        'small_factor_reference_bound': 200_000,
        'small_factor_reference_count': len(reference),
        'replay_sorted_u64le_sha256': replay_hash,
        'primary_sorted_u64le_sha256': hashlib.sha256(primary_raw).hexdigest(),
        'primary_replay_sets_byte_equal': True,
        'predicate_controls': [1, 16, 81, 2**4*3**5, 512, 2, 4, 8, 2**4*3**3],
        'parser_controls': controls,
        **result,
        'total_seconds': time.monotonic() - total_started,
    }
    REPORT.write_text(json.dumps(report, indent=2, sort_keys=True) + '\n')
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
