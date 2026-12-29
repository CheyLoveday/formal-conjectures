#!/usr/bin/env python3
"""Build a deterministic artifact manifest from lead-verdicts.json."""
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CANDIDATES = ROOT / "candidates"
verdicts = json.loads((CANDIDATES / "lead-verdicts.json").read_text())


def commit_eligible(path):
    return (not {".scratch", "__pycache__"}.intersection(path.parts)
            and path.suffix != ".pyc")


records = []
for verdict in verdicts["records"]:
    if not verdict.get("accepted") or verdict.get("custody_only"):
        continue
    member = verdict["member"]
    source = CANDIDATES / member
    if not source.is_dir():
        raise SystemExit(f"missing accepted candidate directory: {source}")
    artifacts = []
    for path in sorted(p for p in source.rglob("*") if p.is_file() and commit_eligible(p)):
        data = path.read_bytes()
        artifacts.append({
            "path": path.relative_to(source).as_posix(),
            "bytes": len(data),
            "sha256": hashlib.sha256(data).hexdigest(),
        })
    records.append({
        "member": member,
        "direction": verdict["direction"],
        "swarm": verdict["swarm"],
        "source_root": verdict["source_root"],
        "accepted_scope": verdict["scope"],
        **({"erratum": verdict["erratum"]} if "erratum" in verdict else {}),
        "artifacts": artifacts,
    })
out = {"schema": "green37/round-12-candidate-copies-v1", "candidates": records}
(CANDIDATES / "manifest.json").write_text(json.dumps(out, indent=2) + "\n")
print(f"wrote {len(records)} accepted candidate records and "
      f"{sum(len(r['artifacts']) for r in records)} artifact hashes")
