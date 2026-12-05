#!/usr/bin/env python3
"""Read-only Erdos 939 round-02 monitor. Writes only below this member root."""
from pathlib import Path
import argparse, datetime, hashlib, json, os, time

HERE = Path.cwd().resolve()
REPO = HERE.parents[2]
OBS = HERE / "observations"
SNAP = OBS / "snapshots"
LOG = OBS / "chronology.jsonl"
STATE = OBS / "monitor-state.json"
HEARTBEAT = OBS / "heartbeat.json"
ATTEMPT = "um-80fb2cf3149d63ea436164c6951198fd3a9193b75465fef21f3a5cb5c7afdf0e"
ROOTS = {
    "controller": REPO / "results/erdos939/round-02-lean-six-plus",
    "primary_smx9gqm2m": REPO / ".ultramath/smx9gqm2m",
    "shadow_smx9gr36x": REPO / ".ultramath/smx9gr36x",
}
SELECTED = {
    "external_round01_controller": [
        REPO / "results/erdos939/round-01-abc-identities/roster-v2.json",
        REPO / "results/erdos939/round-01-abc-identities/launch-request.json",
        REPO / "results/erdos939/round-01-abc-identities/launch-requested.json",
        REPO / "results/erdos939/round-01-abc-identities/events.jsonl",
        REPO / "results/erdos939/round-01-abc-identities/head.json",
    ],
    "external_round01_monitor": [REPO / ".ultramath/smx9fg29d/m1/monitor-log.md"],
}
MAX_SNAPSHOT = 4 * 1024 * 1024


def utc():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()


def sha(b):
    return hashlib.sha256(b).hexdigest()


def append(record):
    record.setdefault("observed_at", utc())
    record.setdefault("observer", "smx9gsl8i/m1")
    record.setdefault("attempt", ATTEMPT)
    with LOG.open("a", encoding="utf-8") as f:
        f.write(json.dumps(record, ensure_ascii=False, sort_keys=True) + "\n")
        f.flush()
        os.fsync(f.fileno())


def load_state():
    try:
        return json.loads(STATE.read_text())
    except (FileNotFoundError, json.JSONDecodeError):
        return {"files": {}, "transcript_lines": {}}


def save_state(state):
    tmp = OBS / "monitor-state.json.tmp"
    tmp.write_text(json.dumps(state, indent=2, sort_keys=True) + "\n")
    os.replace(tmp, STATE)


def iter_sources():
    for label, base in ROOTS.items():
        if not base.exists():
            yield label, base, None
            continue
        for p in base.rglob("*"):
            if p.is_file() and not p.is_symlink():
                yield label, p, base
    for label, paths in SELECTED.items():
        for p in paths:
            yield label, p, p.parent


def stable_read(p):
    try:
        a = p.stat()
        b = p.read_bytes()
        z = p.stat()
    except (FileNotFoundError, PermissionError, OSError) as e:
        return None, None, f"{type(e).__name__}: {e}"
    if (a.st_size, a.st_mtime_ns) != (z.st_size, z.st_mtime_ns) or len(b) != z.st_size:
        return None, None, "stat changed during read or byte count differed"
    return b, z, None


def snapshot(label, rel, b, digest):
    name = hashlib.sha256(rel.encode()).hexdigest()[:12] + "-" + digest + "-" + Path(rel).name
    dest = SNAP / label / name
    if not dest.exists():
        dest.parent.mkdir(parents=True, exist_ok=True)
        tmp = dest.with_name(dest.name + ".tmp")
        tmp.write_bytes(b)
        os.replace(tmp, dest)
    return str(dest.relative_to(HERE))


def scan(state):
    seen = set()
    for label, p, base in iter_sources():
        key = f"{label}:{p}"
        if base is None:
            if key not in state["files"]:
                append({"event": "SOURCE_ROOT_MISSING", "evidence_state": "OBSERVED", "label": label, "path": str(p)})
                state["files"][key] = {"missing": True}
            continue
        rel = str(p.relative_to(REPO))
        seen.add(key)
        b, st, err = stable_read(p)
        if err is not None:
            append({"event": "READ_UNSTABLE_OR_DENIED", "evidence_state": "OBSERVED", "path": rel, "detail": err})
            continue
        digest = sha(b)
        old = state["files"].get(key)
        if old and old.get("sha256") == digest and old.get("size") == len(b):
            continue
        event = "INITIAL_FILE" if old is None else ("FILE_CHANGED" if not old.get("missing") else "FILE_REAPPEARED")
        rec = {"event": event, "evidence_state": "OBSERVED", "label": label,
               "path": rel, "size": len(b), "mtime_ns": st.st_mtime_ns, "sha256": digest}
        if len(b) <= MAX_SNAPSHOT and "transcripts" not in p.parts:
            try:
                b.decode("utf-8")
                rec["snapshot"] = snapshot(label, rel, b, digest)
            except UnicodeDecodeError:
                rec["snapshot"] = "NOT_RUN_BINARY_OR_NON_UTF8"
        else:
            rec["snapshot"] = "NOT_RUN_TRANSCRIPT_OR_TOO_LARGE"
        if p.suffix == ".lean":
            text = b.decode("utf-8", errors="replace")
            rec["lexical_target_flags"] = {
                "exact_unicode_target": "∀ r ≥ 6, (Erdos939Sums r).Nonempty" in text,
                "r_ge_4": "r ≥ 4" in text,
                "infinite": ".Infinite" in text or " Infinite" in text,
                "sorry": "sorry" in text,
                "admit": "admit" in text,
                "print_axioms": "#print axioms" in text,
            }
        append(rec)
        state["files"][key] = {"sha256": digest, "size": len(b), "mtime_ns": st.st_mtime_ns}
        if p.parts[-2:-1] == ("transcripts",) and p.suffix == ".jsonl":
            parse_transcript(state, key, rel, b)
    for key, old in list(state["files"].items()):
        if key not in seen and not old.get("missing"):
            append({"event": "FILE_NOT_SEEN", "evidence_state": "OBSERVED", "source_key": key,
                    "limitation": "May be deletion, rename, or scan error; no cause inferred."})
            state["files"][key] = {"missing": True}


def parse_transcript(state, key, rel, b):
    try:
        lines = b.decode("utf-8").splitlines()
    except UnicodeDecodeError:
        append({"event": "TRANSCRIPT_PARSE_ERROR", "evidence_state": "OBSERVED", "path": rel, "detail": "non-UTF8"})
        return
    oldn = state["transcript_lines"].get(key, 0)
    if len(lines) < oldn:
        append({"event": "TRANSCRIPT_TRUNCATED_OR_REPLACED", "evidence_state": "OBSERVED", "path": rel,
                "old_lines": oldn, "new_lines": len(lines)})
        oldn = 0
    calls = {}
    for line in lines:
        try:
            x = json.loads(line)
        except json.JSONDecodeError:
            continue
        if x.get("role") == "assistant":
            for c in x.get("tool_calls") or []:
                calls[c.get("id")] = c
    for i in range(oldn, len(lines)):
        line_no = i + 1
        try:
            x = json.loads(lines[i])
        except json.JSONDecodeError as e:
            append({"event": "TRANSCRIPT_PARSE_ERROR", "evidence_state": "OBSERVED", "path": rel,
                    "line": line_no, "detail": str(e)})
            continue
        common = {"evidence_state": "OBSERVED", "claim_state": "MEMBER-REPORTED", "path": rel, "line": line_no}
        if x.get("role") == "assistant":
            if x.get("content"):
                append({**common, "event": "MEMBER_MESSAGE", "text": x["content"]})
            for c in x.get("tool_calls") or []:
                name = c.get("name", "")
                args = c.get("arguments", {})
                if name.startswith("ultramath_"):
                    append({**common, "event": "MEMBER_TOOL_CALL", "tool": name, "call_id": c.get("id"), "arguments": args})
                elif name in ("fs_create", "fs_edit", "fs_append"):
                    append({**common, "event": "MEMBER_FILE_TOOL_CALL", "tool": name, "call_id": c.get("id"),
                            "path_argument": args.get("path"), "old_sha256": sha(args["old"].encode()) if isinstance(args, dict) and "old" in args else None})
                elif name == "shell_exec" and any(t in args.get("command", "") for t in ("lean", "sha256", "axioms", "lake env")):
                    append({**common, "event": "MEMBER_CHECK_COMMAND", "tool": name, "call_id": c.get("id"), "arguments": args})
        elif x.get("role") == "tool":
            c = calls.get(x.get("tool_call_id"))
            if not c:
                continue
            name = c.get("name", "")
            content = x.get("content", "")
            try:
                parsed = json.loads(content)
            except Exception:
                parsed = None
            is_denied = isinstance(parsed, dict) and parsed.get("error", {}).get("code") == "permission_denied"
            if is_denied:
                append({**common, "event": "DENIED", "tool": name,
                        "call_id": x.get("tool_call_id"), "content": content[:20000]})
            elif name.startswith("ultramath_"):
                append({**common, "event": "MEMBER_TOOL_RESULT", "tool": name,
                        "call_id": x.get("tool_call_id"), "content": content[:20000]})
            elif name == "shell_exec" and any(t in c.get("arguments", {}).get("command", "") for t in ("lean", "sha256", "axioms", "lake env")):
                append({**common, "event": "MEMBER_CHECK_RESULT", "tool": name, "call_id": x.get("tool_call_id"),
                        "content": content[:30000]})
    state["transcript_lines"][key] = len(lines)


def heartbeat(state):
    data = {"observed_at": utc(), "observer": "smx9gsl8i/m1", "attempt": ATTEMPT,
            "tracked_file_records": len(state["files"]), "transcript_line_records": len(state["transcript_lines"]),
            "scope": "read-only sources; writes only in .ultramath/smx9gsl8i/m1"}
    tmp = OBS / "heartbeat.json.tmp"
    tmp.write_text(json.dumps(data, indent=2) + "\n")
    os.replace(tmp, HEARTBEAT)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--seconds", type=float, default=0)
    ap.add_argument("--interval", type=float, default=5)
    args = ap.parse_args()
    OBS.mkdir(exist_ok=True)
    SNAP.mkdir(exist_ok=True)
    state = load_state()
    start = time.monotonic()
    append({"event": "MONITOR_SCAN_START", "evidence_state": "OBSERVED", "seconds": args.seconds, "interval": args.interval})
    while True:
        scan(state)
        save_state(state)
        heartbeat(state)
        if time.monotonic() - start >= args.seconds:
            break
        time.sleep(min(args.interval, max(0, args.seconds - (time.monotonic() - start))))
    append({"event": "MONITOR_SCAN_END", "evidence_state": "OBSERVED", "elapsed_monotonic_seconds": time.monotonic() - start})
    print(json.dumps({"ended_at": utc(), "log": str(LOG.relative_to(HERE)), "state": str(STATE.relative_to(HERE)),
                      "files": len(state["files"]), "transcripts": len(state["transcript_lines"])}, indent=2))

if __name__ == "__main__":
    main()
