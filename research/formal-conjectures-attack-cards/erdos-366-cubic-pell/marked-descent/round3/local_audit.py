#!/usr/bin/env python3
"""Replay the local receipt through a separate PARI Chebyshev checker."""

from pathlib import Path
import json
import subprocess
import sys
import tempfile


def main(source, script):
    payload = json.loads(Path(source).read_bytes())
    assert payload["columns"] == ["h", "H", "L", "F", "G", "N", "N+1"]
    assert payload["forced_external_defect"] == 7
    rows = payload["rows_p_h_depths_unit_roots"]
    assert len(rows) == 9 and all(
        len(r) == 4 and len(r[2]) == len(r[3]) == 7 for r in rows
    )
    first = [payload[key] for key in ["h0", "b", "c", "reference", "crt_h"]]
    text = "\n".join(json.dumps(row) for row in [first, *rows]).encode()
    with tempfile.TemporaryFile() as tmp:
        tmp.write(Path(script).read_bytes().rstrip() + b"\n" + text + b"\n")
        tmp.seek(0)
        result = subprocess.run(
            ["gp", "-q", "-f", "-s", "64M"], stdin=tmp, capture_output=True, check=True
        )
    assert not result.stderr, result.stderr.decode()
    checked = [json.loads(line) for line in result.stdout.splitlines()]
    assert len(checked) == 13
    assert [r[0] for r in checked[:9]] == [r[0] for r in rows]
    assert all(r[-1] == [1, 1] for r in checked[:9])
    assert checked[9:] == [[2, [0, 10]], [3, [0, 7]], [23, [3, 0]], [7, 1, 0]]
    print(result.stdout.decode(), end="")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Keep assertions enabled")
    path = Path(__file__).resolve().parent / "local_check.gp"
    main(sys.argv[1], path)
