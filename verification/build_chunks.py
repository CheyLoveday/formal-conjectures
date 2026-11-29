#!/usr/bin/env python3
"""Generate and sequentially compile independent 17-wheel chunk certificates."""
import argparse, json, os, subprocess, sys, time
from pathlib import Path

ROOT = Path.cwd().resolve()
CHUNK_DIR = ROOT / 'A343099' / 'Chunks'
RESULTS = ROOT / 'results' / 'chunks'


def write_sources():
    CHUNK_DIR.mkdir(parents=True, exist_ok=True)
    RESULTS.mkdir(parents=True, exist_ok=True)
    for i in range(1, 142):
        (CHUNK_DIR / f'Chunk{i:03d}.lean').write_text(f'''import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_{i:03d}_subset : chunkSurvivors {i} ⊆ sieve39n := by decide

theorem chunk_{i:03d}_covered : ChunkCovered {i} :=
  covered_of_chunk_subset chunk_{i:03d}_subset

end A343099
''')


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--start', type=int, default=1)
    p.add_argument('--end', type=int, default=141)
    args = p.parse_args()
    if not (1 <= args.start <= args.end <= 141):
        p.error('chunk range must be within 1..141')
    write_sources()
    records = []
    for i in range(args.start, args.end + 1):
        name = f'Chunk{i:03d}'
        lean = CHUNK_DIR / f'{name}.lean'
        out = CHUNK_DIR / f'{name}.olean'
        log = RESULTS / f'{name}.log'
        cmd = ['/usr/bin/time', '-f', 'elapsed %e maxrss %MKB', 'lean', '-o',
               str(out), str(lean)]
        env = dict(os.environ)
        env['LEAN_PATH'] = f"{ROOT}:{env.get('LEAN_PATH', '')}"
        started = time.perf_counter()
        try:
            proc = subprocess.run(cmd, cwd=ROOT, env=env, text=True,
                                  stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                  timeout=240)
            record = {'chunk': i, 'exit': proc.returncode,
                      'wall_seconds': time.perf_counter() - started,
                      'output': proc.stdout}
            log.write_text(proc.stdout)
            print(f'{name}: exit {proc.returncode}, wall {record["wall_seconds"]:.2f}s, {proc.stdout.strip()}',
                  flush=True)
        except subprocess.TimeoutExpired as e:
            record = {'chunk': i, 'exit': 'timeout',
                      'wall_seconds': time.perf_counter() - started,
                      'output': (e.stdout or '')}
            log.write_text(str(record['output']))
            print(f'{name}: timeout after {record["wall_seconds"]:.2f}s', flush=True)
        records.append(record)
        (RESULTS / 'progress.json').write_text(json.dumps(records, indent=2))
        if record['exit'] != 0:
            sys.exit(record['exit'] if isinstance(record['exit'], int) else 1)
    print(f'Completed chunks {args.start} through {args.end}.', flush=True)


if __name__ == '__main__':
    main()
