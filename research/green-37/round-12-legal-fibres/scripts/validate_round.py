#!/usr/bin/env python3
"""Validate Round-12 JSON, manifests, replay custody and canonical identity."""
import hashlib
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REPO = ROOT.parents[2]
CANDIDATES = ROOT / "candidates"
errors = []


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def commit_eligible(path):
    return (not {".scratch", "__pycache__"}.intersection(path.parts)
            and path.suffix != ".pyc")


def parse_json_stream(text):
    decoder = json.JSONDecoder()
    values = []
    offset = 0
    while True:
        while offset < len(text) and text[offset].isspace():
            offset += 1
        if offset == len(text):
            return values
        value, offset = decoder.raw_decode(text, offset)
        values.append(value)


json_count = jsonl_count = json_stream_files = json_stream_values = 0
expected_malformed = {
    "candidates/m16/board-snapshots/0004-20261229T092816Z.malformed-first.json"
}
expected_malformed_seen = set()
for path in sorted(p for p in ROOT.rglob("*.json") if commit_eligible(p)):
    try:
        text = path.read_text(encoding="utf-8")
    except Exception as exc:
        errors.append(f"{path.relative_to(ROOT)}: UTF-8 read failure: {exc}")
        continue
    try:
        json.loads(text)
        json_count += 1
        continue
    except json.JSONDecodeError as standalone_error:
        rel = path.relative_to(ROOT).as_posix()
        if rel in expected_malformed:
            expected_malformed_seen.add(rel)
            continue
        try:
            values = parse_json_stream(text)
            if len(values) < 2:
                raise ValueError("not a multi-value JSON stream")
            json_stream_files += 1
            json_stream_values += len(values)
        except Exception:
            errors.append(f"{path.relative_to(ROOT)}: {standalone_error}")
for path in sorted(p for p in ROOT.rglob("*.jsonl") if commit_eligible(p)):
    try:
        for lineno, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            if line.strip():
                json.loads(line)
                jsonl_count += 1
    except Exception as exc:
        errors.append(f"{path.relative_to(ROOT)}:{lineno}: {exc}")

manifest = json.loads((CANDIDATES / "manifest.json").read_text())
artifact_count = 0
for record in manifest["candidates"]:
    base = CANDIDATES / record["member"]
    for artifact in record["artifacts"]:
        path = base / artifact["path"]
        if not path.is_file():
            errors.append(f"missing {path}")
            continue
        data = path.read_bytes()
        if len(data) != artifact["bytes"] or hashlib.sha256(data).hexdigest() != artifact["sha256"]:
            errors.append(f"hash/length mismatch {path}")
        artifact_count += 1

root_lines = (ROOT / "MANIFEST.sha256").read_text().splitlines()
root_seen = set()
root_count = 0
for line in root_lines:
    try:
        digest, rel = line.split("  ", 1)
    except ValueError:
        errors.append(f"malformed root manifest line: {line!r}")
        continue
    if rel in root_seen:
        errors.append(f"duplicate root manifest path {rel}")
    root_seen.add(rel)
    path = ROOT / rel
    if not path.is_file() or sha(path) != digest:
        errors.append(f"root manifest mismatch {rel}")
    root_count += 1
actual_files = {
    p.relative_to(ROOT).as_posix()
    for p in ROOT.rglob("*")
    if p.is_file() and p != ROOT / "MANIFEST.sha256" and commit_eligible(p)
}
ignored_cache_files = [
    p.relative_to(ROOT).as_posix()
    for p in ROOT.rglob("*")
    if p.is_file() and not commit_eligible(p)
]
for rel in sorted(actual_files - root_seen):
    errors.append(f"root manifest missing {rel}")
for rel in sorted(root_seen - actual_files):
    errors.append(f"root manifest names non-file {rel}")

if expected_malformed_seen != expected_malformed:
    errors.append(f"intentional malformed JSON controls not found: {expected_malformed - expected_malformed_seen}")

# Verify current member/custody manifests at their natural relative roots.
original_manifest_entries = 0
original_manifest_files = []
for path in sorted(CANDIDATES.rglob("*")):
    if not path.is_file() or "source-versions" in path.parts or "supplied-versions" in path.parts:
        continue
    if path.name not in {"SHA256SUMS", "MANIFEST.sha256", "verification-SHA256SUMS"}:
        continue
    original_manifest_files.append(path.relative_to(ROOT).as_posix())
    for line in path.read_text().splitlines():
        if not line.strip():
            continue
        try:
            digest, rel = line.split("  ", 1)
        except ValueError:
            errors.append(f"malformed original manifest {path.relative_to(ROOT)}: {line!r}")
            continue
        target = path.parent / rel
        if not target.is_file() or sha(target) != digest:
            errors.append(f"original manifest mismatch {path.relative_to(ROOT)}: {rel}")
        original_manifest_entries += 1

# The later m16 finalization file is a historical receipt, not a clean current
# manifest: replay refreshed two outputs after its entries were written.
# Preserve and quantify that boundary instead of silently accepting or hiding it.
finalize_receipt = CANDIDATES / "m16/verification-finalize-SHA256SUMS"
finalize_receipt_entries = 0
finalize_receipt_differences = []
for line in finalize_receipt.read_text().splitlines():
    if not line.strip():
        continue
    digest, rel = line.split("  ", 1)
    target = finalize_receipt.parent / rel
    if not target.is_file() or sha(target) != digest:
        finalize_receipt_differences.append({
            "path": rel,
            "receipt_sha256": digest,
            "current_sha256": sha(target) if target.is_file() else None,
        })
    finalize_receipt_entries += 1
expected_finalize_differences = {"artifact-validation.json", "check-results.json"}
if {item["path"] for item in finalize_receipt_differences} != expected_finalize_differences:
    errors.append(f"unexpected m16 finalization receipt differences: {finalize_receipt_differences}")

replay_pairs = []
lead_only = {
    ("m13", "verification-run-all.out"),
    ("m15", "verification-run-checks.out"),
    ("m15", "verification-m13-independent-check.out"),
}
manual = {
    ("m9", "verification-checks.out"): "checks.stdout",
    ("m11", "verification-quick.out"): "out/run_all_quick.json",
    ("m11", "verification-e2.out"): "out/run_all.json",
    ("m14", "verification-certificate.out"): "certificate-isolated.out",
}
normalized_path_reviews = []
for member_dir in sorted(p for p in CANDIDATES.iterdir() if p.is_dir() and p.name != "m16"):
    member = member_dir.name
    for got in sorted(member_dir.rglob("verification-*")):
        if not got.is_file() or got.suffix not in {".out", ".json"}:
            continue
        rel_got = got.relative_to(member_dir).as_posix()
        if (member, rel_got) in lead_only:
            continue
        if member == "m15" and rel_got == "verification-review_m14.out":
            expected = member_dir / "review_m14.out"
            got_lines = got.read_text().splitlines()
            expected_lines = expected.read_text().splitlines()
            if (len(got_lines) == len(expected_lines) and got_lines[1:] == expected_lines[1:]
                    and got_lines[0].startswith("read-only source: ")
                    and expected_lines[0].startswith("read-only source: ")):
                normalized_path_reviews.append(f"{member}/{rel_got}")
            else:
                errors.append("m15 shadow review differs beyond the read-only source path")
            continue
        if (member, rel_got) in manual:
            expected = member_dir / manual[(member, rel_got)]
        else:
            name = got.name[len("verification-"):]
            options = []
            for base in (got.parent, member_dir, member_dir / "out", member_dir / "artifacts",
                         member_dir / "work", member_dir / "src"):
                candidate = base / name
                if candidate.exists() and candidate != got and candidate not in options:
                    options.append(candidate)
            if len(options) != 1:
                errors.append(f"unresolved replay counterpart {member}/{rel_got}: {options}")
                continue
            expected = options[0]
        replay_pairs.append((member, got, expected))

for member, got, expected in replay_pairs:
    if got.read_bytes() != expected.read_bytes():
        errors.append(f"non-identical replay {member}/{got.relative_to(CANDIDATES / member)} "
                      f"versus {expected.relative_to(CANDIDATES / member)}")

# m9 also preserves the documented terminal-newline-only difference from checks.out.
m9 = CANDIDATES / "m9"
if (m9 / "verification-checks.out").read_bytes() != (m9 / "checks.out").read_bytes() + b"\n":
    errors.append("m9 checks.out difference is not exactly one terminal newline")

empty_verification_stderr = 0
timing_only_stderr = []
for path in sorted(CANDIDATES.rglob("verification-*.err")):
    if "source-versions" in path.parts or any(part == "m16" for part in path.relative_to(CANDIDATES).parts[:1]):
        continue
    data = path.read_text()
    if not data:
        empty_verification_stderr += 1
    elif path.parent.name == "m11" and re.fullmatch(r"elapsed=\d+\.\d+ exit=0\n", data):
        timing_only_stderr.append(path.relative_to(ROOT).as_posix())
    else:
        errors.append(f"nonempty verification stderr {path.relative_to(ROOT)}")
if (CANDIDATES / "m11/independent_controls.err").stat().st_size:
    errors.append("nonempty m11 independent-controls stderr")

# Roster and canonical source guards.
verdicts = json.loads((CANDIDATES / "lead-verdicts.json").read_text())
roster = json.loads((ROOT / "roster-v2.json").read_text())
if len(verdicts["records"]) != 14 or len(roster["accepted_members"]) != 14:
    errors.append("expected fourteen scoped acceptances")
if roster["running_members"]:
    errors.append(f"running members remain: {roster['running_members']}")
canonical = REPO / "FormalConjectures/GreensOpenProblems/37.lean"
canonical_hash = sha(canonical)
if canonical_hash != "e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f":
    errors.append("canonical Green-37 source hash changed")
if "sorry" not in canonical.read_text():
    errors.append("canonical source no longer contains the expected sorry")

result = {
    "status": "PASS" if not errors else "FAIL",
    "standalone_json_files": json_count,
    "json_stream_files": json_stream_files,
    "json_stream_values": json_stream_values,
    "jsonl_records": jsonl_count,
    "intentional_malformed_json_files": sorted(expected_malformed_seen),
    "candidate_records": len(manifest["candidates"]),
    "candidate_artifacts": artifact_count,
    "root_manifest_entries": root_count,
    "root_manifest_coverage": len(actual_files),
    "ignored_cache_files_excluded": ignored_cache_files,
    "original_manifest_files": len(original_manifest_files),
    "original_manifest_entries": original_manifest_entries,
    "historical_finalize_receipt_entries": finalize_receipt_entries,
    "historical_finalize_receipt_differences": finalize_receipt_differences,
    "byte_identical_replay_comparisons": len(replay_pairs),
    "normalized_path_review_comparisons": len(normalized_path_reviews),
    "lead_only_execution_outputs": len(lead_only),
    "empty_verification_stderr_files": empty_verification_stderr,
    "timing_only_stderr_files": timing_only_stderr,
    "scoped_acceptances": len(verdicts["records"]),
    "canonical_sha256": canonical_hash,
    "errors": errors,
}
print(json.dumps(result, indent=2, sort_keys=True))
raise SystemExit(bool(errors))
