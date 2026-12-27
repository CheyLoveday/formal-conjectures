#!/usr/bin/env python3
"""Extract custody-relevant events from admitted attempt transcripts.

Inputs are read-only. Output is a point-in-time observation, not verification.
"""
import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).with_name("transcript-observations.json")
SOURCES = {
    "primary": [ROOT / ".ultramath" / "smy0bfqy5" / "transcripts" / f"m{i}.jsonl" for i in range(1, 7)],
    "shadow": [ROOT / ".ultramath" / "smy0big2u" / "transcripts" / "m1.jsonl"],
}
INTERESTING = {
    "ultramath_register", "ultramath_post", "ultramath_abandon",
    "ultramath_submit", "ultramath_board",
}


def sha256(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def main():
    report = {
        "schema": "green37-monitor/transcript-observations-v1",
        "observed_at": datetime.now(timezone.utc).isoformat(),
        "authority": "point-in-time observation only; transcript claims are not lead-verified",
        "sources": [],
    }
    for role, paths in SOURCES.items():
        for path in paths:
            source = {
                "role": role,
                "path": str(path.relative_to(ROOT)),
                "exists": path.exists(),
            }
            if not path.exists():
                report["sources"].append(source)
                continue
            stat = path.stat()
            source.update(size=stat.st_size, mtime_ns=stat.st_mtime_ns, sha256=sha256(path), events=[])
            records = []
            with path.open(encoding="utf-8") as f:
                for line_no, line in enumerate(f, 1):
                    try:
                        records.append((line_no, json.loads(line)))
                    except json.JSONDecodeError as exc:
                        source["events"].append({"line": line_no, "kind": "unparsed_record", "error": str(exc)})
            tool_results = {}
            for line_no, rec in records:
                if rec.get("role") == "tool":
                    tool_results[rec.get("tool_call_id")] = {"line": line_no, "content": rec.get("content")}
            for line_no, rec in records:
                content = rec.get("content") or ""
                if rec.get("role") == "user" and line_no > 1 and content.strip():
                    source["events"].append({"line": line_no, "kind": "user_message", "text": content})
                if rec.get("role") != "assistant":
                    continue
                if content.strip():
                    source["events"].append({"line": line_no, "kind": "assistant_message", "text": content})
                for call in rec.get("tool_calls") or []:
                    name = call.get("name")
                    if name not in INTERESTING:
                        continue
                    event = {
                        "line": line_no,
                        "kind": "tool_call",
                        "name": name,
                        "call_id": call.get("id"),
                        "arguments": call.get("arguments"),
                    }
                    if call.get("id") in tool_results:
                        event["result"] = tool_results[call["id"]]
                    source["events"].append(event)
            report["sources"].append(source)
    OUT.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    for source in report["sources"]:
        print(source["path"], "exists=" + str(source["exists"]), "events=" + str(len(source.get("events", []))))
    print("wrote", OUT.relative_to(ROOT))


if __name__ == "__main__":
    main()
