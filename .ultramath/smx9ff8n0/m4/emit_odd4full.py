#!/usr/bin/env python3
"""Emit or byte-check the odd4full_upto input used by gaussian_native."""
import argparse
import hashlib
from pathlib import Path
from gaussian_search import odd4full_upto


def main():
    p = argparse.ArgumentParser()
    p.add_argument("bound", type=int)
    p.add_argument("path")
    p.add_argument("--check", action="store_true", help="require exact existing bytes; do not write")
    args = p.parse_args()
    vals = sorted(odd4full_upto(args.bound))
    data = (f"{args.bound}\n{len(vals)}\n" + "\n".join(map(str, vals)) + "\n").encode()
    target = Path(args.path)
    if args.check:
        assert target.read_bytes() == data
        status = "EXPECTED_FILE_BYTE_MATCH"
    else:
        target.write_bytes(data)
        status = "WROTE_FILE"
    print(f"GENERATOR {status} bound={args.bound} count={len(vals)} "
          f"min={vals[0]} max={vals[-1]} bytes={len(data)} sha256={hashlib.sha256(data).hexdigest()}")


if __name__ == "__main__":
    main()
