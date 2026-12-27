#!/usr/bin/env python3
"""Append a read-only custody inventory; writes only this monitor's inventory.jsonl."""
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
ROUND = REPO / "research/green-37/round-09-cross-fiber"
LAUNCH_FILES = [
    "brief.md", "LAUNCH.md", "README.md", "launch-request.json",
    "launch-requested.json", "plan.json", "role-policy.json", "roster-v2.json",
    "schedule-v1.json", "head.json", "primary-swarm.txt", "events.jsonl",
    "campaign/statement.md", "campaign/research-notes.md", "campaign/Mathfile.yaml",
]

def record(path, root):
    st = path.stat()
    h = sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return {
        "path": path.relative_to(root).as_posix(),
        "bytes": st.st_size,
        "mtime_ns": st.st_mtime_ns,
        "mtime_utc": datetime.fromtimestamp(st.st_mtime, timezone.utc).isoformat(),
        "sha256": h.hexdigest(),
    }

snapshot = {
    "observed_at_utc": datetime.now(timezone.utc).isoformat(),
    "repo_root": str(REPO),
    "attempt": "um-0352a17aae63de2c6685654b4b11654216c8fd94541ce543841d068eb2735ec7",
    "launch_files": [record(ROUND / f, REPO) for f in LAUNCH_FILES],
    "cohorts": {},
}
for role, swarm, members in [
    ("primary", "smy69ddkf", range(1, 7)),
    ("shadow", "smy69dur7", range(1, 2)),
]:
    root = REPO / ".ultramath" / swarm
    artifacts = []
    for member in members:
        directory = root / f"m{member}"
        for path in sorted(directory.rglob("*")):
            if path.is_file():
                artifacts.append(record(path, REPO))
    transcripts = [record(root / "transcripts" / f"m{m}.jsonl", REPO) for m in members]
    snapshot["cohorts"][role] = {
        "swarm": swarm,
        "artifact_root": f".ultramath/{swarm}",
        "artifacts": artifacts,
        "transcripts": transcripts,
    }
with (HERE / "inventory.jsonl").open("a", encoding="utf-8") as f:
    f.write(json.dumps(snapshot, sort_keys=True) + "\n")
print(json.dumps({
    "observed_at_utc": snapshot["observed_at_utc"],
    "artifacts": {role: len(data["artifacts"]) for role, data in snapshot["cohorts"].items()},
    "transcript_records_note": "Hashes are point-in-time; live transcripts may change immediately.",
}, sort_keys=True))
