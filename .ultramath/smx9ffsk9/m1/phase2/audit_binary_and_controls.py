#!/usr/bin/env python3
"""Replay current primary parser and compare its binary to our own exact set."""
import array
import gzip
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[1]
PRIMARY_BINARY = ROOT.parents[1] / "smx9ff8n0/m1/full4_u64le.bin"
# ROOT.parents[1] is .ultramath; assert the intended read-only primary path.
assert str(PRIMARY_BINARY).endswith(".ultramath/smx9ff8n0/m1/full4_u64le.bin")

def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod

primary = load("primary_m1", ROOT / "phase2/primary_m1_full4_catalogue.snapshot.py")
own_scan = load("own_scan", ROOT / "phase2/independent_catalogue.py")
LIMIT = 10**18
ours, representations = own_scan.generate(LIMIT)
ours_hash = hashlib.sha256(b"".join(n.to_bytes(8, "little") for n in sorted(ours))).hexdigest()
arr = array.array("Q")
with PRIMARY_BINARY.open("rb") as f:
    arr.fromfile(f, PRIMARY_BINARY.stat().st_size // 8)
if sys.byteorder != "little":
    arr.byteswap()
assert PRIMARY_BINARY.stat().st_size == 8 * len(arr)
assert all(arr[i] < arr[i+1] for i in range(len(arr)-1))
theirs = set(arr)
assert len(theirs) == len(arr)
assert ours == theirs

TMP = ROOT / "phase2/parser-control.gz"
def invoke(data: bytes):
    with gzip.open(TMP, "wb") as f:
        f.write(data)
    try:
        answer = list(primary.parse_rows(TMP, LIMIT))
        return {"accepted": True, "rows": answer}
    except (ValueError, EOFError, gzip.BadGzipFile) as e:
        return {"accepted": False, "exception": type(e).__name__, "message": str(e)}

controls = {}
controls["good_order_and_repeated_c"] = invoke(b"9 1\n32 5\n81 1\n81 32\n")
assert [(r,c,a,b) for r,c,a,b in controls["good_order_and_repeated_c"]["rows"]] == [
    (1,9,1,8),(2,32,5,27),(3,81,1,80),(4,81,32,49)]
for name, data in {
    "blank_line": b"9 1\n\n",
    "unterminated_final_row": b"9 1",
    "decreasing_c": b"32 5\n9 1\n",
    "adjacent_duplicate_row": b"9 1\n9 1\n",
    "c_equals_exclusive_bound": b"1000000000000000000 1\n",
    "c_above_bound": b"1000000000000000001 1\n",
    "extra_whitespace": b"9  1\n",
    "noncoprime": b"9 3\n",
    "equal_legs": b"8 4\n",
    "zero_a": b"9 0\n",
}.items():
    controls[name] = invoke(data)
    assert not controls[name]["accepted"], name
controls["c_just_below_bound"] = invoke(b"999999999999999999 1\n")
assert controls["c_just_below_bound"]["accepted"]
# Diagnose the exact limitation of the primary's previous-pair duplicate check.
controls["nonadjacent_duplicate_same_c"] = invoke(b"9 1\n9 2\n9 1\n")
assert controls["nonadjacent_duplicate_same_c"]["accepted"]
# A physically truncated gzip must fail even though its first row can be read.
with gzip.open(TMP, "wb") as f:
    f.write(b"9 1\n")
compressed = TMP.read_bytes()
TMP.write_bytes(compressed[:-8])
try:
    list(primary.parse_rows(TMP, LIMIT))
except (EOFError, gzip.BadGzipFile) as e:
    controls["truncated_gzip"] = {"accepted": False, "exception": type(e).__name__}
else:
    raise AssertionError("truncated gzip accepted")
TMP.unlink()
result = {
    "primary_binary_path": str(PRIMARY_BINARY),
    "primary_binary_sha256": hashlib.sha256(PRIMARY_BINARY.read_bytes()).hexdigest(),
    "own_sorted_set_sha256": ours_hash,
    "own_count": len(ours),
    "primary_count": len(theirs),
    "representations_own": representations,
    "sets_exactly_equal": True,
    "parser_controls": controls,
    "duplicate_diagnostic": "Primary rejects only adjacent duplicate rows; the nonadjacent same-c duplicate is accepted. Our independent full scan tracks all a within each c group and found zero duplicates in the real source.",
    "status": "PASS with exact duplicate-check limitation recorded"
}
Path(__file__).with_name("binary_and_controls.json").write_text(
    json.dumps(result, indent=2, sort_keys=True, default=str) + "\n", encoding="utf-8")
print(json.dumps(result, indent=2, sort_keys=True, default=str))
