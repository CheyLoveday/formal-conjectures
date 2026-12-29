#!/usr/bin/env python3
"""Check that exactly the Round-12 work is staged and protected bytes are intact."""
import hashlib
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REPO = ROOT.parents[2]
PREFIX = ROOT.relative_to(REPO).as_posix() + "/"
BASE = "c00bc02fe8c6352f38b527e4e6b9ca8bae021820"
CANONICAL = "FormalConjectures/GreensOpenProblems/37.lean"
PROTECTED = [CANONICAL, "research/green-37/round-10-global-closure",
             "research/green-37/round-11-geometric-reconstruction"]
errors = []


def git(*args):
    return subprocess.run(["git", *args], cwd=REPO, text=True, capture_output=True)


raw = git("diff", "--cached", "--name-status", "-z")
entries = []
if raw.returncode:
    errors.append(raw.stderr)
else:
    fields = raw.stdout.split("\0")
    # With -z, Git separates both status/path and adjacent records by NUL.
    for index in range(0, len(fields) - 1, 2):
        status, path = fields[index], fields[index + 1]
        if not status and not path:
            continue
        entries.append((status, path))
        if status not in {"A", "M"}:
            errors.append(f"unexpected staged status {status} for {path}")
        if not path.startswith(PREFIX):
            errors.append(f"out-of-scope staged path {path}")

staged_paths = sorted(path for _, path in entries)
unstaged = git("diff", "--name-only", "--", PREFIX)
untracked = git("ls-files", "--others", "--exclude-standard", "--", PREFIX)
if unstaged.stdout:
    errors.append(f"unstaged Round-12 tracked changes: {unstaged.stdout!r}")
if untracked.stdout:
    errors.append(f"unstaged Round-12 untracked files: {untracked.stdout!r}")
whitespace = git("diff", "--cached", "--check")
allowed_whitespace = (PREFIX + "candidates/m11/src/chain_core.py:397: "
                      "new blank line at EOF.")
preserved_whitespace_warnings = []
if whitespace.returncode:
    unexpected = [line for line in whitespace.stdout.splitlines() if line != allowed_whitespace]
    preserved_whitespace_warnings = [line for line in whitespace.stdout.splitlines()
                                     if line == allowed_whitespace]
    if unexpected or whitespace.stderr or not preserved_whitespace_warnings:
        errors.append(f"git diff --cached --check: {whitespace.stdout}{whitespace.stderr}")
    elif hashlib.sha256((ROOT / "candidates/m11/src/chain_core.py").read_bytes()).hexdigest() != \
            "981354c0807464df468f4357f82f6cf7b2eab1ef0d32a9c931c8d59edc3450bc":
        errors.append("the allowed EOF whitespace warning no longer matches the frozen member source")
preservation = git("diff", "--quiet", BASE, "--", *PROTECTED)
if preservation.returncode:
    errors.append("canonical/Round-10/Round-11 preservation diff is nonempty")
canonical_hash = hashlib.sha256((REPO / CANONICAL).read_bytes()).hexdigest()
if canonical_hash != "e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f":
    errors.append("canonical source hash changed")

all_status = git("status", "--porcelain=v1", "-z")
unrelated = []
if all_status.returncode == 0:
    for record in all_status.stdout.split("\0"):
        if record and record[3:] and not record[3:].startswith(PREFIX):
            unrelated.append(record)
path_blob = ("\n".join(staged_paths) + "\n").encode()
result = {
    "status": "PASS" if not errors else "FAIL",
    "staged_file_count": len(staged_paths),
    "staged_added": sum(status == "A" for status, _ in entries),
    "staged_modified": sum(status == "M" for status, _ in entries),
    "staged_paths_sha256": hashlib.sha256(path_blob).hexdigest(),
    "staged_paths": staged_paths,
    "canonical_sha256": canonical_hash,
    "protected_diff_against_round12_base": "EMPTY" if preservation.returncode == 0 else "NONEMPTY",
    "preserved_source_whitespace_warnings": preserved_whitespace_warnings,
    "unrelated_workspace_records_excluded_count": len(unrelated),
    "errors": errors,
}
print(json.dumps(result, indent=2))
raise SystemExit(bool(errors))
