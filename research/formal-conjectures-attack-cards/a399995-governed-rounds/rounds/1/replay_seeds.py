"""Replay the submitted position certificates and check their use at a record boundary."""

import gzip
import hashlib
import importlib.util
import json
from collections import Counter
from copy import deepcopy
from itertools import combinations
from pathlib import Path


def require(test, reason):
    if not test:
        raise ValueError(reason)


def main():
    inputs = Path(__file__).resolve().parents[2] / "inputs"
    spec = importlib.util.spec_from_file_location("submitted", inputs / "check_seed_certificates.py")
    submitted = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(submitted)
    report = {"certificates": []}
    source = json.loads((inputs / "import.json").read_text())
    for n in (64, 512, 16384):
        path = inputs / f"seed-{n}.json.gz"
        original = gzip.decompress(path.read_bytes())
        expect = source["imported"][f"inputs/{path.name}"]["original_sha256"]
        require(hashlib.sha256(original).hexdigest() == expect, "import differs")
        cert = json.loads(original)
        outcome = submitted.check(cert)
        zero_witnesses = sum(
            1 for pairs in cert["witness_positions"].values() for i, j in pairs
            if min(cert["prefix"][i - 1], cert["prefix"][j - 1]) == 0
        )
        report["certificates"].append({**outcome, "witnesses_with_zero": zero_witnesses})
        if n == 64:
            seed = cert
    terms = [0]
    for _ in range(63):
        terms.append(sum(x + y == terms[-1] for x, y in combinations(terms, 2)))
    require(terms == seed["prefix"], "literal 64-term recurrence disagrees")
    sums = Counter(x + y for x, y in combinations(terms, 2))
    positive = Counter(x + y for x, y in combinations(terms, 2) if min(x, y) > 0)
    lower = {s: [sums[s], positive[s]] for s in range(6, 10)}
    require(min(sums[s] for s in range(6, 48)) >= 4, "5 base boundary")
    require(min(sums[s] for s in range(10, 48)) >= 8, "9 base boundary")
    require(sums[terms[-1]] == 44 and max(terms) == 47, "seed endpoints")
    controls = {}
    for name in ("duplicate", "rehashed_term", "missing", "shorter", "reorder"):
        changed = deepcopy(seed)
        rows = changed["witness_positions"]
        if name == "duplicate":
            rows["10"][1] = rows["10"][0]
        elif name == "rehashed_term":
            changed["prefix"][8] = 5
            raw = "".join(f"{x}\n" for x in changed["prefix"]).encode()
            changed["prefix_sha256_decimal_lf"] = hashlib.sha256(raw).hexdigest()
        elif name in ("missing", "shorter"):
            del rows["47"]
            if name == "shorter":
                changed["target_range"][1] = 46
        else:
            rows["10"].reverse()
        try:
            submitted.check(changed)
        except ValueError as exc:
            require(name != "reorder", "valid reordering rejected")
            controls[name] = str(exc)
        else:
            require(name == "reorder", "invalid certificate accepted")
            controls[name] = "accepted"
    report.update({"checked_witnesses": sum(c["checked_witness_pairs"] for c in report["certificates"]),
                   "seed_64_low_total_and_positive": lower, "controls": controls})
    require(report["checked_witnesses"] == 97936, "missing certificate")
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
