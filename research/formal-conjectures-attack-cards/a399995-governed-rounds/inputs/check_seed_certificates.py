"""Standalone exact verifier. Uses only Python's standard library.

Rechecks the full source prefix by a direct multiplicity formula, then checks
every explicit positional witness. Hashes alone never admit a source prefix.
"""
from copy import deepcopy
from hashlib import sha256
from pathlib import Path
import json
from time import perf_counter

SEED_CONTRACTS = {64: 47, 512: 511, 16384: 11711}


def count_pairs(counts, target):
    midpoint = (target+1)//2
    total = sum(counts[x]*counts[target-x] for x in range(midpoint))
    if target % 2 == 0:
        c = counts[target//2]
        total += c*(c-1)//2
    return total


def check_source(values):
    if not values or values[0] != 0 or any(type(v) is not int or v < 0 for v in values):
        raise ValueError('invalid initial condition or value domain')
    counts = [0]*(max(values)+1)
    for offset, value in enumerate(values):
        if offset:
            target = values[offset-1]
            expected = count_pairs(counts, target)
            if value != expected:
                raise ValueError(f'illegal source transition at official index{offset+1}')
        counts[value] += 1
    return counts


def check(payload):
    if payload['schema'] != 'a399995/finite-seed-certificate-v1' or payload['scope'] != 'finite':
        raise ValueError('wrong certificate kind or scope')
    values = payload['prefix']
    length = payload['prefix_length']
    if length != len(values):
        raise ValueError('prefix length mismatch')
    digest = sha256(''.join(f'{v}\n' for v in values).encode()).hexdigest()
    if digest != payload['prefix_sha256_decimal_lf']:
        raise ValueError('prefix hash mismatch')
    counts = check_source(values)
    lower, upper = payload['target_range']
    if lower != 10 or upper != SEED_CONTRACTS.get(length) or payload['pairs_per_target'] != 8:
        raise ValueError('wrong target interval or pair count')
    successor = count_pairs(counts, values[-1])
    if any(v in (5, 9) for v in values) or successor < 10:
        raise ValueError('seed does not satisfy the induction boundary')
    rows = payload['witness_positions']
    if set(rows) != {str(s) for s in range(lower, upper+1)}:
        raise ValueError('incomplete or extra target coverage')
    for target in range(lower, upper+1):
        pairs = rows[str(target)]
        if len(pairs) != 8 or len({tuple(p) for p in pairs}) != 8:
            raise ValueError(f'wrong count or repeated pair for target{target}')
        for pair in pairs:
            if len(pair) != 2:
                raise ValueError('malformed pair')
            i, j = pair
            if not (type(i) is int and type(j) is int and 1 <= i < j <= length):
                raise ValueError('invalid position pair')
            if values[i-1]+values[j-1] != target:
                raise ValueError('wrong witness sum')
    return {'prefix_length': length, 'target_range': [lower, upper],
            'recurrence_edges': length-1, 'checked_witness_pairs': (upper-lower+1)*8,
            'forbidden_values_in_seed': any(v in (5, 9) for v in values),
            'seed_successor': successor,
            'verdict': 'VERIFIED_FINITE_SEED_ONLY'}


def expect_rejected(payload):
    try:
        check(payload)
    except ValueError as error:
        return str(error)
    raise AssertionError('invalid certificate accepted')


if __name__ == '__main__':
    root = Path(__file__).resolve().parent.parent
    started = perf_counter()
    results = []
    for path in sorted((root/'certificates').glob('seed-*.json')):
        result = check(json.loads(path.read_text()))
        result['file'] = path.name
        result['certificate_sha256'] = sha256(path.read_bytes()).hexdigest()
        results.append(result)
    base = json.loads((root/'certificates/seed-64.json').read_text())
    repeated = deepcopy(base)
    repeated['witness_positions']['10'][1] = repeated['witness_positions']['10'][0]
    changed_source = deepcopy(base)
    changed_source['prefix'][8] = 5
    changed_source['prefix_sha256_decimal_lf'] = sha256(''.join(f'{v}\n' for v in changed_source['prefix']).encode()).hexdigest()
    missing = deepcopy(base)
    del missing['witness_positions']['47']
    weakened = deepcopy(missing)
    weakened['target_range'][1] = 46
    reordered = deepcopy(base)
    reordered['witness_positions']['10'].reverse()
    controls = {'duplicate_witness': expect_rejected(repeated),
                'mutated_source_with_updated_hash': expect_rejected(changed_source),
                'missing_target': expect_rejected(missing),
                'weakened_consumer_interval': expect_rejected(weakened),
                'legitimate_reordering': check(reordered)['verdict']}
    report = {'results': results, 'controls': controls,
              'elapsed_seconds': perf_counter()-started,
              'assurance': 'Standard-library exact verifier; not Lean verification.'}
    (root/'certificates/verification.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))
