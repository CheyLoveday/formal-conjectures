"""Cross-check the two larger panels. --solve also reruns all Thue solves."""

import argparse
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
from check_monic import expected_inputs

HERE = Path(__file__).resolve().parent
R2 = HERE.parent / "round2"
GP = HERE.parents[1] / "p23/integral-descent/round4/exhaust.gp"
sys.path.insert(0, str(R2))
import complement  # noqa: E402


def check(name, args):
    p = subprocess.run(args, cwd=HERE, capture_output=True, check=True)
    assert not p.stderr and p.stdout == (HERE / name).read_bytes(), name


def verify(solve):
    if solve:
        check("direct.json", [sys.executable, "-E", "-B", R2 / "complement.py", GP])
        check("monic.jsonl", ["gp", "-q", "-f", "-s", "256M", "monic.gp"])
    check(
        "monic-check.json",
        [sys.executable, "-E", "-B", "check_monic.py", "monic.jsonl"],
    )
    direct = json.loads((HERE / "direct.json").read_bytes())
    rows = [(c, complement.partition(c)) for c in range(1, 10001)]
    assert direct["counts"] == Counter(tag for c, tag in rows)
    assert direct["partition_sha256"] == sha256(json.dumps(rows).encode()).hexdigest()
    panel = [c for c, tag in rows if tag == "solve"]
    assert direct["bound"] == 10000 and len(panel) == 565
    assert panel == direct["cases"] == sorted(expected_inputs(10000)[-1])
    short = json.loads((R2 / "fast.json").read_bytes())
    assert all(
        a == 6 and p == 23 and c in panel and roots == []
        for (a, p, c), roots in short[:-2]
    )
    assert len(set(row[0][2] for row in short[:-2])) == 54
    assert [[r["case"], r["solutions"]] for r in direct["nonempty"]] == short[-2:]
    for row in direct["nonempty"]:
        assert [
            complement.inverse(*row["case"], *xy) for xy in row["solutions"]
        ] == row["inverse"]
    monic = list(map(json.loads, (HERE / "monic.jsonl").read_bytes().splitlines()))
    assert monic[:-2] == [["nonempty", 49, 7, 5796, [[18, 1]], []]]
    assert 18**3 - 5796 == 36 and 18 % 36 and 1 % 7 and 5796 * 7**3 == 828 * 49**2
    return {
        "basic_cases": len(panel),
        "signed_direct_roots": 0,
        "signed_monic_roots": 1,
        "marked_roots": 0,
        "files": {
            p.name: sha256(p.read_bytes()).hexdigest()
            for p in sorted(HERE.iterdir())
            if p.suffix in (".gp", ".py", ".json", ".jsonl")
            and p.name != "agreement.json"
        },
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--solve", action="store_true")
    print(json.dumps(verify(parser.parse_args().solve), indent=2))
