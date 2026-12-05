#!/usr/bin/env python3
"""Read-only evidence snapshot for monitor smx9fg29d/m1.

Writes only beneath this script's own member directory. Hashes are over bytes read
at snapshot time; a before/after stat mismatch is explicitly marked MUTATED_DURING_READ.
"""
from __future__ import annotations

import datetime as dt
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

OWN = Path(__file__).resolve().parent
REPO = OWN.parents[2]
TARGETS = {
    "primary": REPO / ".ultramath/smx9ff8n0",
    "shadow": REPO / ".ultramath/smx9ffsk9",
    "controller": REPO / "results/erdos939/round-01-abc-identities",
}
INTERESTING = {"ultramath_register", "ultramath_post", "ultramath_abandon", "ultramath_submit"}


def utc() -> str:
    return dt.datetime.now(dt.timezone.utc).isoformat(timespec="microseconds").replace("+00:00", "Z")


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def file_record(path: Path, rel: str) -> dict:
    before = path.stat()
    h = hashlib.sha256()
    with path.open("rb") as f:
        while True:
            chunk = f.read(1024 * 1024)
            if not chunk:
                break
            h.update(chunk)
    after = path.stat()
    return {
        "path": rel,
        "bytes_before": before.st_size,
        "bytes_after": after.st_size,
        "mtime_ns_before": before.st_mtime_ns,
        "mtime_ns_after": after.st_mtime_ns,
        "mtime_utc": dt.datetime.fromtimestamp(after.st_mtime, dt.timezone.utc).isoformat(),
        "sha256": h.hexdigest(),
        "stable_during_read": (before.st_size, before.st_mtime_ns, before.st_ino) == (after.st_size, after.st_mtime_ns, after.st_ino),
    }


def transcript_record(path: Path, rel: str) -> dict:
    before = path.stat()
    data = path.read_bytes()
    after = path.stat()
    lines = data.splitlines(keepends=True)
    roles: dict[str, int] = {}
    calls_by_id: dict[str, dict] = {}
    events: list[dict] = []
    errors: list[dict] = []
    assistant_texts: list[dict] = []
    for number, raw in enumerate(lines, 1):
        try:
            obj = json.loads(raw)
        except Exception as exc:
            errors.append({"line": number, "bytes": len(raw), "error": str(exc), "sha256": sha(raw)})
            continue
        role = str(obj.get("role"))
        roles[role] = roles.get(role, 0) + 1
        if role == "assistant":
            if obj.get("content"):
                assistant_texts.append({"line": number, "content": obj["content"]})
            for call in obj.get("tool_calls", []):
                cid = call.get("id")
                if cid:
                    calls_by_id[cid] = call
        elif role == "tool":
            cid = obj.get("tool_call_id")
            call = calls_by_id.get(cid, {})
            name = call.get("name")
            if name in INTERESTING:
                events.append({
                    "kind": "MEMBER_TRANSCRIPT_TOOL_RESULT",
                    "line": number,
                    "call_id": cid,
                    "name": name,
                    "arguments": call.get("arguments"),
                    "result": obj.get("content"),
                })
    return {
        "path": rel,
        "bytes": len(data),
        "mtime_ns": after.st_mtime_ns,
        "sha256": sha(data),
        "stable_during_read": (before.st_size, before.st_mtime_ns, before.st_ino) == (after.st_size, after.st_mtime_ns, after.st_ino),
        "ends_newline": data.endswith(b"\n"),
        "physical_lines": len(lines),
        "roles": roles,
        "parse_errors": errors,
        "interesting_events": events,
        "assistant_texts": assistant_texts,
    }


def process_records() -> list[dict]:
    wanted = ("smx9ff8n0", "smx9ffsk9", "smx9fg29d")
    out = []
    for proc in Path("/proc").iterdir():
        if not proc.name.isdigit():
            continue
        try:
            args = (proc / "cmdline").read_bytes().split(b"\0")
            text = b" ".join(args).decode("utf-8", "replace")
            if "nucleus-chat-agent" not in text or not any(w in text for w in wanted):
                continue
            decoded = [a.decode("utf-8", "replace") for a in args if a]
            def option(name: str):
                return decoded[decoded.index(name) + 1] if name in decoded and decoded.index(name) + 1 < len(decoded) else None
            ps = subprocess.run(["ps", "-p", proc.name, "-o", "pid=,ppid=,lstart=,etime=,stat="], text=True, capture_output=True, check=False).stdout.strip()
            out.append({
                "pid": int(proc.name), "ps": ps,
                "model": option("--model"), "max_steps": option("--max-steps"),
                "model_deadline_ms": option("--model-deadline-ms"),
                "transcript": option("--transcript"), "swarm_member_arg": option("--swarm-member"),
            })
        except (FileNotFoundError, ProcessLookupError, PermissionError):
            continue
    return sorted(out, key=lambda x: (x.get("transcript") or "", x["pid"]))


def main() -> None:
    label = sys.argv[1] if len(sys.argv) > 1 else utc().replace(":", "").replace(".", "")
    if not label or any(c not in "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-_" for c in label):
        raise SystemExit("label must be nonempty [A-Za-z0-9_-]+")
    snap = {"schema": "erdos939-monitor-snapshot-v1", "label": label, "started_utc": utc(), "roots": {}, "processes": process_records()}
    for name, root in TARGETS.items():
        records = []
        if root.exists():
            for path in sorted(root.rglob("*")):
                if path.is_symlink():
                    records.append({"path": str(path.relative_to(REPO)), "type": "symlink", "target": os.readlink(path)})
                elif path.is_file():
                    rel = str(path.relative_to(REPO))
                    rec = file_record(path, rel)
                    if path.suffix == ".jsonl" and path.parent.name == "transcripts":
                        rec["transcript"] = transcript_record(path, rel)
                    records.append(rec)
        snap["roots"][name] = {"path": str(root.relative_to(REPO)), "exists": root.exists(), "files": records}
    snap["finished_utc"] = utc()
    outdir = OWN / "snapshots"
    outdir.mkdir(exist_ok=True)
    dest = outdir / f"{label}.json"
    temp = outdir / f".{label}.tmp"
    temp.write_text(json.dumps(snap, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    os.replace(temp, dest)
    print(json.dumps({"snapshot": str(dest.relative_to(REPO)), "sha256": sha(dest.read_bytes()), "bytes": dest.stat().st_size, "finished_utc": snap["finished_utc"]}, indent=2))


if __name__ == "__main__":
    main()
