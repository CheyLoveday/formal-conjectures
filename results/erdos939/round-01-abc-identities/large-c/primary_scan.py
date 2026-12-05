#!/usr/bin/env python3
"""Bind the audited below-1e18 scanner to the discovered large-c file."""
from __future__ import annotations
import argparse
import contextlib
import importlib.util
import json
from pathlib import Path
import time

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[3]
SCANNER = PROJECT / '.ultramath/smx9ff8n0/m1/full4_catalogue.py'
DATA = PROJECT / 'results/erdos939/round-01-abc-identities/data/big_triples.gz'
LIMIT = 2**63
EXPECTED_ROWS = 9_345_651

spec = importlib.util.spec_from_file_location('full4_catalogue', SCANNER)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
module.LIMIT = LIMIT
module.EXPECTED_ROWS = EXPECTED_ROWS

parser = argparse.ArgumentParser()
sub = parser.add_subparsers(dest='command', required=True)
sub.add_parser('generate')
sub.add_parser('screen')
args = parser.parse_args()
if args.command == 'generate':
    started = time.monotonic()
    values, representations = module.generate_full4(LIMIT - 1)
    module.save_binary(values, HERE / 'primary-full4-u64le.bin')
    print(json.dumps({
        'limit_exclusive_rows': LIMIT,
        'generator_inclusive_bound': LIMIT - 1,
        'count': len(values),
        'representations': representations,
        'binary_bytes': (HERE / 'primary-full4-u64le.bin').stat().st_size,
        'source_scanner': str(SCANNER),
        'elapsed_seconds': time.monotonic() - started,
    }, indent=2, sort_keys=True))
else:
    report_path = HERE / 'primary-report.json'
    # Keep the reused scanner's raw output, then correct its legacy row_format
    # label transparently. The parser itself already uses module.LIMIT = 2^63.
    with (HERE / 'primary-screen.raw-module.stdout.txt').open('w') as raw_stdout:
        with contextlib.redirect_stdout(raw_stdout):
            module.screen(DATA, HERE / 'primary-full4-u64le.bin', report_path)
    report = json.loads(report_path.read_text())
    report['row_format'] = 'exact ASCII decimal c,a; 10^18 <= c, 0<a<b<c<2^63; nondecreasing c; gcd(a,b)=1'
    report['source_scope'] = 'Every row of the discovered large-c file; no claim that ABC@home exhaustively enumerated the interval.'
    report['generator_inclusive_bound'] = LIMIT - 1
    report_path.write_text(json.dumps(report, indent=2, sort_keys=True) + '\n')
    print(json.dumps(report, indent=2, sort_keys=True))
