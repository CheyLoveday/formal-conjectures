#!/usr/bin/env python3
"""Read-only custody snapshot for round-03 monitor smx9hyqjd/m1.

Writes only beneath this script's directory. Source bytes are opened read-only.
A transcript may be actively appended; the manifest records the bytes actually
read and whether stat metadata stayed unchanged across that read.
"""
from __future__ import annotations
import datetime as dt
import hashlib
import json
import os
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
CONTROLLER = REPO / "results/erdos939/round-03-new-mechanisms"
ROOTS = {
    "controller": CONTROLLER,
    "primary": REPO / ".ultramath/smx9hxdu7",
    "shadow": REPO / ".ultramath/smx9hydfx",
}
WATCH_PROCESSES = {
    "smx9hxdu7", "smx9hydfx", "smx9hyqjd",
    "smx9ff8n0", "smx9fg29d", "smx9gsl8i",
}
MAX_COPY = 20 * 1024 * 1024


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def utc_now() -> dt.datetime:
    return dt.datetime.now(dt.timezone.utc)


def processes():
    wanted = re.compile(r"\.ultramath/(smx9[a-z0-9]+)/transcripts/m(\d+)\.jsonl$")
    ans = []
    for entry in os.listdir("/proc"):
        if not entry.isdigit():
            continue
        try:
            args = Path(f"/proc/{entry}/cmdline").read_bytes().decode(
                errors="replace").split("\0")
        except OSError:
            continue
        if not args or "nucleus-chat-agent" not in args[0]:
            continue
        hits = [wanted.search(x) for x in args]
        hits = [h for h in hits if h and h.group(1) in WATCH_PROCESSES]
        if not hits:
            continue
        hit = hits[-1]

        def val(key):
            try:
                return args[args.index(key) + 1]
            except (ValueError, IndexError):
                return None

        try:
            stat = os.stat(f"/proc/{entry}")
            proc_ctime = dt.datetime.fromtimestamp(
                stat.st_ctime, dt.timezone.utc).isoformat()
        except OSError:
            proc_ctime = None
        ans.append({
            "pid": int(entry), "swarm": hit.group(1),
            "member": f"m{hit.group(2)}", "model": val("--model"),
            "max_steps": val("--max-steps"), "proc_ctime": proc_ctime,
        })
    return sorted(ans, key=lambda x: (x["swarm"], x["member"], x["pid"]))


def source_files():
    for label, root in ROOTS.items():
        if not root.exists():
            yield label, root, None, "MISSING_ROOT"
            continue
        for base, dirs, files in os.walk(root):
            dirs.sort()
            files.sort()
            for name in files:
                p = Path(base) / name
                if p.is_symlink():
                    yield label, root, p, "SYMLINK_NOT_FOLLOWED"
                elif p.is_file():
                    yield label, root, p, None


def main():
    label = re.sub(r"[^A-Za-z0-9_.-]", "_", sys.argv[1] if len(sys.argv) > 1 else "snapshot")
    start = utc_now()
    stamp = start.strftime("%Y%m%dT%H%M%S.%fZ")
    dest = HERE / "snapshots" / f"{stamp}_{label}"
    dest.mkdir(parents=True, exist_ok=False)
    records = []
    for label_root, root, p, special in source_files():
        if p is None:
            records.append({"root": label_root, "path": str(root.relative_to(REPO)),
                            "special": special})
            continue
        rel = p.relative_to(REPO)
        rec = {"root": label_root, "path": str(rel), "special": special}
        if special:
            records.append(rec)
            continue
        try:
            before = p.stat()
            data = p.read_bytes()
            after = p.stat()
        except OSError as e:
            rec["read_error"] = repr(e)
            records.append(rec)
            continue
        rec.update({
            "bytes": len(data), "sha256": sha(data),
            "mtime_ns_before": before.st_mtime_ns,
            "mtime_ns_after": after.st_mtime_ns,
            "size_before": before.st_size, "size_after": after.st_size,
            "stable_during_read": (before.st_size == after.st_size == len(data)
                                   and before.st_mtime_ns == after.st_mtime_ns),
        })
        rec["mtime_utc_after"] = dt.datetime.fromtimestamp(
            after.st_mtime, dt.timezone.utc).isoformat()
        if p.suffix == ".jsonl":
            lines = data.splitlines()
            errors = []
            for i, line in enumerate(lines, 1):
                try:
                    json.loads(line)
                except Exception as e:
                    errors.append({"line": i, "error": str(e)})
            rec["jsonl_lines"] = len(lines)
            rec["jsonl_parse_errors"] = errors
            rec["ends_newline"] = data.endswith(b"\n")
        if len(data) <= MAX_COPY:
            out = dest / "bytes" / rel
            out.parent.mkdir(parents=True, exist_ok=True)
            out.write_bytes(data)
            rec["snapshot_copy"] = str(out.relative_to(HERE))
            rec["snapshot_copy_sha256"] = sha(out.read_bytes())
        else:
            rec["snapshot_copy"] = None
            rec["copy_limitation"] = f"exceeds {MAX_COPY} bytes"
        records.append(rec)
    end = utc_now()
    manifest = {
        "schema": "readonly-monitor-snapshot-v1",
        "monitor": ".ultramath/smx9hyqjd/m1",
        "attempt": "um-52ae7b77a791f1335ad4dedb1c703758a2325f56ec77d3e943ded1df6886b7d1",
        "started_utc": start.isoformat(), "finished_utc": end.isoformat(),
        "label": label, "files": records, "processes": processes(),
        "notes": [
            "Source reads are not transactional across files.",
            "A stable file hash is custody evidence, not mathematical verification.",
            "Processes are observed /proc command lines at the end of the snapshot.",
            "Files over the copy limit are hashed but not copied.",
        ],
    }
    raw = json.dumps(manifest, ensure_ascii=False, indent=2, sort_keys=True).encode() + b"\n"
    (dest / "manifest.json").write_bytes(raw)
    digest = sha(raw)
    (dest / "manifest.sha256").write_text(f"{digest}  manifest.json\n")
    summary = {
        "snapshot": str(dest.relative_to(HERE)), "started_utc": start.isoformat(),
        "finished_utc": end.isoformat(), "manifest_sha256": digest,
        "file_count": len(records), "processes": manifest["processes"],
        "primary_shadow_artifacts": [
            {k: r.get(k) for k in ("path", "bytes", "sha256", "stable_during_read")}
            for r in records if r["root"] in ("primary", "shadow")
            and "/transcripts/" not in r.get("path", "") and r.get("bytes") is not None
        ],
        "unstable_or_partial": [
            {"path": r["path"], "stable": r.get("stable_during_read"),
             "parse_errors": r.get("jsonl_parse_errors"), "ends_newline": r.get("ends_newline")}
            for r in records if r.get("stable_during_read") is False or r.get("jsonl_parse_errors")
        ],
    }
    with (HERE / "observations.jsonl").open("ab") as f:
        line = json.dumps(summary, ensure_ascii=False, sort_keys=True).encode() + b"\n"
        f.write(line)
    print(json.dumps(summary, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
