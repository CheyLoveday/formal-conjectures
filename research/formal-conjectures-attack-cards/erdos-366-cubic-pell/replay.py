"""Recompute the retained arithmetic outputs using Python 3 and PARI/GP."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


ROOT = Path(__file__).resolve().parent


def replay(mordell_dir):
    gp = shutil.which("gp")
    if gp is None:
        raise SystemExit("Install PARI/GP and put gp on PATH.")
    jobs = [
        ("inputs/baseline.py", "inputs/baseline.json", []),
        ("round1/check_local.py", "round1/local-controls.json", []),
        ("round1/check_places.py", "round1/places.json", []),
        ("round2/guarded_thue.py", "round2/guarded_thue.json", []),
        ("round2/independent.py", "round2/independent.json", []),
        ("round2/endpoint_phase.py", "round2/phase-1000.json", ["1000"]),
        ("round2/endpoint_phase_check.py", "round2/phase-1000-check.json", ["phase-1000.json", "1000"]),
        ("round2/cube_endpoint.py", "round2/cube_endpoint.json", []),
        ("round3/common_h_checks.py", "round3/common_h_checks.json", []),
        ("round3/mixed_control.py", "round3/mixed-control.json", []),
        ("round3/pell_checks.py", "round3/pell-output.json", []),
        ("round3/large_connectors.py", "round3/large-connectors.json", []),
        ("round3/check_large_connectors.py", "round3/large-connectors-check.json", ["large-connectors.json"]),
        ("supplement/check_composite.py", "supplement/composite-check.json", []),
        ("round3/round3_checks.py", "round3/round3-output.json", []),
    ]
    if mordell_dir:
        jobs.append(("round2/cube_mordell_control.py", "round2/cube_mordell_control.json",
                     [str(mordell_dir.resolve())]))
    jobs.append(("round2/compare_cube_outputs.py", "round2/cube_comparison.json", []))

    verified = {}
    env = dict(os.environ, PYTHONDONTWRITEBYTECODE="1", PYTHONOPTIMIZE="")
    with tempfile.TemporaryDirectory(prefix="e366-replay-") as workdir:
        work = Path(workdir)
        wrapper = work / "gp"
        wrapper.write_text('#!/bin/sh\nexec "$E366_GP_BINARY" --default nbthreads=1 "$@"\n')
        wrapper.chmod(0o755)
        if not mordell_dir:
            shutil.copyfile(ROOT / "round2/cube_mordell_control.json", work / "cube_mordell_control.json")
        for script, receipt, args in jobs:
            print(f"Checking {script}", file=sys.stderr, flush=True)
            job_env = env
            if script == "inputs/baseline.py":
                job_env = dict(env, E366_GP_BINARY=str(Path(gp).resolve()),
                               PATH=os.pathsep.join([str(work), env["PATH"]]))
            result = subprocess.check_output([sys.executable, str(ROOT / script), *args],
                                             cwd=work, env=job_env)
            expected = (ROOT / receipt).read_bytes()
            if json.loads(result) != json.loads(expected):
                raise ValueError(f"Different mathematical output for {receipt}")
            if script == "inputs/baseline.py" and result != expected:
                raise ValueError("The pinned baseline differs byte for byte.")
            (work / Path(receipt).name).write_bytes(result)
            verified[receipt] = hashlib.sha256(result).hexdigest()
    return {"recomputed_outputs": verified,
            "mordell_source_tables": "replayed" if mordell_dir else "retained receipt used for intersection"}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--mordell-dir", type=Path,
                        help="Directory containing the ten original negative Mordell files, t0.pdf to t9.pdf.")
    print(json.dumps(replay(parser.parse_args().mordell_dir), indent=2))
