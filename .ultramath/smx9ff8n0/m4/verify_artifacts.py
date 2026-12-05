#!/usr/bin/env python3
"""Mechanical audit of the retained D-Gaussian evidence (does not rerun search)."""
import hashlib
import math
import re
from pathlib import Path

EXPECTED_1E18 = (
    "NATIVE_SEARCH_EXHAUSTED bound=1000000000000000000 odd_4full_count=62641 "
    "unordered_s_d_pairs=1961916120 coprime_s_d=1013769616 "
    "uv_odd_parts_pass=0 survivor_file=native-survivors-1000000000000000000.txt"
)
EXPECTED_1E16 = (
    "NATIVE_SEARCH_EXHAUSTED bound=10000000000000000 odd_4full_count=18979 "
    "unordered_s_d_pairs=180091731 coprime_s_d=94803254 "
    "uv_odd_parts_pass=0 survivor_file=native-survivors-10000000000000000.txt"
)


def check_values(path: str, bound: int, count: int) -> None:
    fields = Path(path).read_text().split()
    assert list(map(int, fields[:2])) == [bound, count]
    vals = list(map(int, fields[2:]))
    assert len(vals) == count
    assert vals == sorted(set(vals))
    assert vals[0] == 1 and all(0 < n <= bound and n & 1 for n in vals)


def main() -> None:
    script_hash = hashlib.sha256(Path("gaussian_search.py").read_bytes()).hexdigest()
    for log in ("run-100000000000000.log", "run-10000000000000000.log"):
        text = Path(log).read_text()
        assert f"script_sha256={script_hash}" in text
        assert "CONTROLS_PASS" in text
    for log, expected in (
        ("native-10000000000000000.log", EXPECTED_1E16),
        ("native-1000000000000000000.log", EXPECTED_1E18),
    ):
        assert Path(log).read_text().strip() == expected
    for bound, count in ((10**16, 18979), (10**18, 62641)):
        check_values(f"odd4full-{bound}.txt", bound, count)
        assert Path(f"native-survivors-{bound}.txt").stat().st_size == 0
        assert Path(f"native-survivors-{bound}.log").read_text().strip() == (
            "SURVIVOR_POSTPROCESS_COMPLETE rows=0 full_hits=0"
        )
    n = 1000028258199628641
    assert 3**4 * 83**4 * 127**4 == n
    assert "CONTROLS_PASS" in Path("run-10000.log").read_text()
    assert "DIRECT_SD_CROSSCHECK_PASS max_u=1000 preliminary=0 all6=0" in Path(
        "crosscheck-1000.log").read_text()
    assert "SEARCH_EXHAUSTED s_limit=10000000000000000 unordered_s_d_pairs=180091731 " \
           "coprime_s_d=94803254 uv_odd_parts_pass=0 f1_pass=0 f2_tested=0 " \
           "witnesses=0" in Path("run-10000000000000000.log").read_text()
    print("ARTIFACT_AUDIT_PASS")
    print(f"current_gaussian_search_sha256={script_hash}")
    print("native_search_rerun=NOT_RUN_by_this_audit; retained exact logs checked")


if __name__ == "__main__":
    main()
