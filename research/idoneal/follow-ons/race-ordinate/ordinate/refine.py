"""Replay the pinned FLINT bracket verifier in ten independent local blocks."""

from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import os
import subprocess
import sys
import tempfile


BITS = 256
BATCH = 313


def build(source, output, definitions=()):
    default = (
        Path.home()
        / "Applications/SageMath-10-9.app/Contents/Frameworks/Sage.framework/Versions/10.9/local"
    )
    prefix = Path(os.environ.get("FLINT_PREFIX", default))
    env = dict(os.environ)
    if sys.platform == "darwin":
        env["DYLD_LIBRARY_PATH"] = (
            str(prefix / "lib") + os.pathsep + env.get("DYLD_LIBRARY_PATH", "")
        )
    subprocess.run(
        [
            os.environ.get("CC", "cc"),
            "-O2",
            "-std=c11",
            *definitions,
            "-isystem",
            str(prefix / "include"),
            str(source),
            "-L" + str(prefix / "lib"),
            "-Wl,-rpath," + str(prefix / "lib"),
            "-lflint",
            "-lmpfr",
            "-lgmp",
            "-o",
            str(output),
        ],
        check=True,
    )
    return env


def refine(source, seeds, workers=4):
    if len(seeds) != 3130:
        raise ValueError("Expected the full first 3,130 positive beta-zero seeds")
    with tempfile.TemporaryDirectory(prefix="beta-farey-") as scratch:
        scratch = Path(scratch)
        cfile = scratch / "bracket.c"
        cfile.write_bytes(source)
        exe = scratch / "verify"
        env = build(cfile, exe, [f"-DBRACKET_BITS={BITS}", f"-DBRACKET_COUNT={BATCH}"])

        def block(start):
            data = "".join(f"{x}\n" for x in seeds[start : start + BATCH]).encode()
            return subprocess.check_output([exe], input=data, env=env)

        with ThreadPoolExecutor(max_workers=workers) as pool:
            raw = b"".join(pool.map(block, range(0, len(seeds), BATCH)))
    result = [int(x) for x in raw.splitlines()]
    if len(result) != len(seeds) or result != sorted(set(result)):
        raise ValueError("Unexpected refined bracket output")
    return result
