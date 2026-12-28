#!/usr/bin/env python3
"""Read-only custody poll; writes only in this monitor member directory."""
from __future__ import annotations

import datetime as dt
import hashlib
import json
from pathlib import Path
from typing import Any

OWN = Path(__file__).resolve().parent
REPO = next(p for p in OWN.parents if p.name == "repo")
RECORDS = REPO / "research/green-37/round-10-global-closure"
ULTRA = REPO / ".ultramath"
STATE_PATH = OWN / "monitor-state.json"
LEDGER_PATH = OWN / "ledger.jsonl"
INVENTORY_PATH = OWN / "inventory.jsonl"
STATUS_PATH = OWN / "latest-status.md"
ATTEMPT = "um-1d3f50c14e016013b66de4f99333421af4acb02d59d936190738379cbc8fa4f8"
PRIMARY = "smy7q8r7q"
RECORD_FILES = [
    "brief.md", "launch-request.json", "launch-requested.json",
    "requested-preflight.json", "roster-v2.json", "schedule-v1.json",
    "head.json", "events.jsonl", "plan.json", "role-policy.json",
    "campaign/Mathfile.yaml", "campaign/statement.md", "campaign/research-notes.md",
]


def now() -> str:
    return dt.datetime.now(dt.timezone.utc).isoformat(timespec="microseconds").replace("+00:00", "Z")


def digest_bytes(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


def digest_file(p: Path) -> str:
    h = hashlib.sha256()
    with p.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def rel(p: Path) -> str:
    return p.relative_to(REPO).as_posix()


def load_json(p: Path, default: Any) -> Any:
    try:
        return json.loads(p.read_text())
    except FileNotFoundError:
        return default


def atomic_write(p: Path, text: str) -> None:
    tmp = OWN / ("." + p.name + ".tmp")
    tmp.write_text(text)
    tmp.replace(p)


def append_jsonl(p: Path, rows: list[dict[str, Any]]) -> None:
    if not rows:
        return
    with p.open("a", encoding="utf-8") as f:
        for row in rows:
            f.write(json.dumps(row, ensure_ascii=False, sort_keys=True) + "\n")


def parse_content(s: str) -> Any:
    try:
        return json.loads(s)
    except Exception:
        return None


def main() -> None:
    observed_at = now()
    state = load_json(STATE_PATH, {
        "version": 1, "record_hashes": {}, "record_lines": {},
        "transcripts": {}, "artifacts": {},
    })
    rows: list[dict[str, Any]] = []
    inventory: list[dict[str, Any]] = []
    unresolved: list[str] = []

    def emit(category: str, source: str, uid: str, details: Any, **extra: Any) -> None:
        row = {
            "observed_at": observed_at,
            "category": category,
            "source": source,
            "event_uid": uid,
            "details": details,
        }
        row.update(extra)
        rows.append(row)

    roster = None
    for name in RECORD_FILES:
        p = RECORDS / name
        source = rel(p)
        try:
            b = p.read_bytes()
            sha = digest_bytes(b)
            st = p.stat()
            inventory.append({"path": source, "kind": "launch_or_campaign_record", "size": len(b), "mtime_ns": st.st_mtime_ns, "sha256": sha})
            old = state["record_hashes"].get(source)
            if old != sha:
                category = "OBSERVED_RECORD" if old is None else "RECORD_CHANGED"
                details: Any = {"sha256": sha, "size": len(b), "mtime_ns": st.st_mtime_ns}
                if name == "roster-v2.json":
                    roster = json.loads(b)
                    details["roster"] = roster
                elif name == "head.json":
                    details["head"] = json.loads(b)
                elif name not in ("events.jsonl", "brief.md", "campaign/statement.md", "campaign/research-notes.md"):
                    try:
                        details["json"] = json.loads(b)
                    except Exception:
                        pass
                emit(category, source, source + "@" + sha, details, previous_sha256=old)
                state["record_hashes"][source] = sha
            if name == "roster-v2.json" and roster is None:
                roster = json.loads(b)
            if name == "events.jsonl":
                lines = b.splitlines()
                old_lines = state["record_lines"].get(source, [])
                new_lines = [digest_bytes(x) for x in lines]
                for i, line in enumerate(lines):
                    if i < len(old_lines) and old_lines[i] == new_lines[i]:
                        continue
                    uid = f"{source}#L{i + 1}"
                    try:
                        event = json.loads(line)
                    except Exception as e:
                        emit("INCOMPLETE_OBSERVATION", source, uid, {"parse_error": str(e), "raw_sha256": new_lines[i]})
                        continue
                    if i < len(old_lines):
                        emit("SOURCE_MUTATION", source, uid, {"old_line_sha256": old_lines[i], "new_line_sha256": new_lines[i]})
                    category = "LEAD_VERIFIED_RECORD" if event.get("source") == "lead_observed" and event.get("state") == "VERIFIED" else "LEAD_RECORD_UNMARKED"
                    emit(category, source, uid, event, record_sha256=sha)
                state["record_lines"][source] = new_lines
        except Exception as e:
            emit("INCOMPLETE_OBSERVATION", source, source + "#read", {"error": repr(e)})
            unresolved.append(f"Could not read {source}: {e!r}")

    swarms = {PRIMARY: "primary"}
    if roster:
        for launch in roster.get("launches", []):
            actual = launch.get("actual") or {}
            swarm = actual.get("swarm")
            role = launch.get("role")
            if swarm and role in ("primary", "shadow"):
                swarms[swarm] = role
            if role == "shadow" and not swarm:
                unresolved.append("Shadow swarm id is not yet available in roster-v2.json")
    else:
        unresolved.append("Roster unavailable; shadow discovery incomplete")
    if "smy7q9lom" not in swarms and (ULTRA / "smy7q9lom").exists():
        swarms["smy7q9lom"] = "shadow (directory fallback; roster confirmation unavailable this poll)"

    current_artifacts: dict[str, str] = {}
    transcript_status: list[dict[str, Any]] = []
    artifact_counts: dict[str, int] = {}

    for swarm, role in sorted(swarms.items()):
        root = ULTRA / swarm
        if not root.exists():
            emit("INCOMPLETE_OBSERVATION", rel(root), rel(root) + "#missing", {"role": role, "error": "swarm root not found"})
            unresolved.append(f"Missing swarm root {rel(root)}")
            continue
        artifact_counts[swarm] = 0
        members = sorted((p for p in root.iterdir() if p.is_dir() and p.name.startswith("m") and p.name[1:].isdigit()), key=lambda p: int(p.name[1:]))
        for member in members:
            for p in sorted((x for x in member.rglob("*") if x.is_file()), key=lambda x: str(x)):
                source = rel(p)
                try:
                    before = p.stat()
                    sha = digest_file(p)
                    after = p.stat()
                    stable = (before.st_size, before.st_mtime_ns) == (after.st_size, after.st_mtime_ns)
                    inventory.append({"path": source, "kind": "member_artifact", "swarm": swarm, "role": role, "size": after.st_size, "mtime_ns": after.st_mtime_ns, "sha256": sha, "stable_during_read": stable})
                    current_artifacts[source] = sha
                    artifact_counts[swarm] += 1
                    old = state["artifacts"].get(source)
                    if old != sha:
                        emit("OBSERVED_ARTIFACT" if old is None else "ARTIFACT_CHANGED", source, source + "@" + sha, {"swarm": swarm, "role": role, "sha256": sha, "size": after.st_size, "mtime_ns": after.st_mtime_ns, "stable_during_read": stable}, previous_sha256=old)
                    if not stable:
                        emit("INCOMPLETE_OBSERVATION", source, source + "#unstable@" + observed_at, {"sha256": sha, "before": [before.st_size, before.st_mtime_ns], "after": [after.st_size, after.st_mtime_ns]})
                except Exception as e:
                    emit("INCOMPLETE_OBSERVATION", source, source + "#read@" + observed_at, {"error": repr(e)})
                    unresolved.append(f"Could not hash {source}: {e!r}")

        tdir = root / "transcripts"
        tpaths = sorted(tdir.glob("m*.jsonl"), key=lambda p: int(p.stem[1:])) if tdir.exists() else []
        if not tpaths:
            unresolved.append(f"No transcript files visible for {swarm} at {observed_at}")
        expected = len(members)
        present = {p.stem for p in tpaths}
        for i in range(1, expected + 1):
            if f"m{i}" not in present:
                unresolved.append(f"Transcript {swarm}/m{i}.jsonl not visible at {observed_at}")
        for p in tpaths:
            source = rel(p)
            try:
                b = p.read_bytes()
                file_sha = digest_bytes(b)
                raw_lines = b.splitlines()
                line_hashes = [digest_bytes(x) for x in raw_lines]
                st = p.stat()
                inventory.append({"path": source, "kind": "transcript_snapshot", "swarm": swarm, "role": role, "size": len(b), "lines": len(raw_lines), "mtime_ns": st.st_mtime_ns, "sha256": file_sha})
                transcript_status.append({"swarm": swarm, "member": p.stem, "path": source, "lines": len(raw_lines), "bytes": len(b), "sha256": file_sha})
                old_t = state["transcripts"].get(source, {"line_hashes": []})
                old_lines = old_t.get("line_hashes", [])
                parsed: list[Any] = []
                for raw in raw_lines:
                    try:
                        parsed.append(json.loads(raw))
                    except Exception:
                        parsed.append(None)
                calls: dict[str, dict[str, Any]] = {}
                for obj in parsed:
                    if isinstance(obj, dict):
                        for tc in obj.get("tool_calls") or []:
                            if tc.get("id"):
                                calls[tc["id"]] = tc
                for i, (raw, obj) in enumerate(zip(raw_lines, parsed)):
                    if i < len(old_lines) and old_lines[i] == line_hashes[i]:
                        continue
                    uid = f"{source}#L{i + 1}"
                    common = {"swarm": swarm, "role": role, "member": p.stem, "line": i + 1, "line_sha256": line_hashes[i], "transcript_sha256": file_sha}
                    if i < len(old_lines):
                        emit("TRANSCRIPT_MUTATION", source, uid, {**common, "old_line_sha256": old_lines[i], "new_line_sha256": line_hashes[i]})
                    if obj is None:
                        emit("INCOMPLETE_OBSERVATION", source, uid, {**common, "error": "invalid JSONL line", "raw_sha256": line_hashes[i]})
                        continue
                    role_msg = obj.get("role")
                    if role_msg == "user":
                        if i == 0:
                            emit("OBSERVED_TASK_ENVELOPE", source, uid, {**common, "content_sha256": digest_bytes((obj.get("content") or "").encode()), "content_prefix": (obj.get("content") or "")[:240]})
                        else:
                            emit("RESTART_OR_EXTERNAL_MESSAGE", source, uid, {**common, "content": obj.get("content"), "note": "Transcript role=user; authorship/verdict not inferred beyond the text."})
                    elif role_msg == "assistant":
                        if obj.get("content"):
                            text = obj["content"]
                            closure_language = any(x in text.lower() for x in ["complete solution", "closure achieved", "proved the joint cap", "full closure", "solved green", "strict win"])
                            emit("MEMBER_CLAIM", source, uid, {**common, "content": text, "closure_language": closure_language, "lead_verified_mathematical_result_observed": False})
                        for tc in obj.get("tool_calls") or []:
                            name = tc.get("name")
                            args = tc.get("arguments")
                            cd = {**common, "call_id": tc.get("id"), "tool": name, "arguments": args}
                            if name == "ultramath_register":
                                emit("DIRECTION_ATTEMPT", source, uid + "#" + str(tc.get("id")), cd)
                            elif name == "ultramath_post":
                                emit("MEMBER_BOARD_CLAIM", source, uid + "#" + str(tc.get("id")), {**cd, "lead_verified_mathematical_result_observed": False})
                            elif name == "ultramath_submit":
                                emit("SUBMISSION_ATTEMPT", source, uid + "#" + str(tc.get("id")), {**cd, "lead_verified_mathematical_result_observed": False})
                            elif name == "ultramath_abandon":
                                emit("ABANDON_ATTEMPT", source, uid + "#" + str(tc.get("id")), cd)
                            elif name == "shell_exec":
                                a = args if isinstance(args, dict) else {}
                                emit("CONTROL_ATTEMPT", source, uid + "#" + str(tc.get("id")), {**cd, "arguments": {"command": a.get("command"), "timeout_ms": a.get("timeout_ms"), "stdin_sha256": digest_bytes((a.get("stdin") or "").encode()) if a.get("stdin") is not None else None}})
                            elif name in ("fs_create", "fs_edit", "fs_append"):
                                emit("ARTIFACT_WRITE_ATTEMPT", source, uid + "#" + str(tc.get("id")), cd)
                    elif role_msg == "tool":
                        content = obj.get("content") or ""
                        result = parse_content(content)
                        tc = calls.get(obj.get("tool_call_id"), {})
                        name = tc.get("name")
                        args = tc.get("arguments")
                        base = {**common, "call_id": obj.get("tool_call_id"), "tool": name, "arguments": args}
                        is_error = isinstance(result, dict) and "error" in result
                        failed_control = name == "shell_exec" and isinstance(result, dict) and (result.get("exit_code", 0) != 0 or result.get("timed_out"))
                        if is_error:
                            emit("TOOL_ERROR_OR_DENIAL", source, uid, {**base, "result": result if result is not None else content})
                        elif failed_control:
                            emit("FAILED_CONTROL", source, uid, {**base, "result": result})
                        elif name == "ultramath_submit":
                            emit("SUBMISSION_RECEIPT", source, uid, {**base, "result": result if result is not None else content, "note": "A submission receipt is not a lead-verified mathematical result."})
                        elif name == "ultramath_register":
                            emit("DIRECTION_RECEIPT", source, uid, {**base, "result": result if result is not None else content})
                        elif name == "ultramath_abandon":
                            emit("ABANDON_RECEIPT", source, uid, {**base, "result": result if result is not None else content})
                        elif name == "ultramath_post":
                            emit("BOARD_POST_RECEIPT", source, uid, {**base, "result": result if result is not None else content})
                        elif name == "shell_exec" and isinstance(result, dict):
                            out = result.get("output") or ""
                            emit("CONTROL_RESULT", source, uid, {**base, "elapsed_ms": result.get("elapsed_ms"), "exit_code": result.get("exit_code"), "timed_out": result.get("timed_out"), "truncated": result.get("truncated"), "output_sha256": digest_bytes(out.encode()), "output_tail": out[-2000:]})
                        elif name in ("fs_create", "fs_edit", "fs_append"):
                            emit("ARTIFACT_WRITE_RECEIPT", source, uid, {**base, "result": result if result is not None else content})
                state["transcripts"][source] = {"line_hashes": line_hashes, "file_sha256": file_sha}
            except Exception as e:
                emit("INCOMPLETE_OBSERVATION", source, source + "#read@" + observed_at, {"error": repr(e)})
                unresolved.append(f"Could not parse {source}: {e!r}")

    for source, old in list(state["artifacts"].items()):
        if source not in current_artifacts:
            emit("ARTIFACT_NOT_VISIBLE", source, source + "#missing@" + observed_at, {"previous_sha256": old, "note": "Not visible in this poll; deletion is not inferred without a later confirming poll."})
    state["artifacts"] = current_artifacts

    append_jsonl(LEDGER_PATH, rows)
    append_jsonl(INVENTORY_PATH, [{"observed_at": observed_at, "files": inventory}])

    status = [
        "# Custody monitor — latest snapshot", "",
        f"- Observed at: `{observed_at}`",
        f"- Attempt: `{ATTEMPT}`",
        f"- Project root: `{REPO}`",
        f"- Monitor directory: `{rel(OWN)}`",
        f"- Swarms observed: `{json.dumps(swarms, sort_keys=True)}`",
        "- Mathematical status: **not assessed by this monitor**. Member claims and submission receipts are not lead-verified results.",
        "- Observation times are poll times. Individual transcript lines have no original timestamp in the observed JSONL; line order is preserved.",
        "", "## Transcript snapshots", "",
        "| Swarm | Member | Lines | Bytes | SHA-256 |", "|---|---:|---:|---:|---|",
    ]
    for t in transcript_status:
        status.append(f"| {t['swarm']} | {t['member']} | {t['lines']} | {t['bytes']} | `{t['sha256']}` |")
    status += ["", "## Visible artifact counts", ""]
    for swarm, count in sorted(artifact_counts.items()):
        status.append(f"- `{swarm}`: {count} member artifact files")
    status += ["", "## Unresolved/incomplete observations this poll", ""]
    if unresolved:
        status += [f"- {x}" for x in unresolved]
    else:
        status.append("- No read/parse/visibility gap detected by this poll. Mathematical and independent-review checks remain outside monitor custody.")
    status += ["", "## Scope guard (from the frozen brief, not a monitor verdict)", "", "Strict closure at $h=5/3$ requires joint cap $37/15$ and reverse exponent $8/15$ (not $5/2$ and $1/2$), with full $\\mathrm{Sat}(h)$, moving-height/global-$q$ premises and genuine posterior premises. Bounded obstructions are fallback only. Under $P_\\ell=a+\\ell d$, $d(A_t)=d(A)-t/(r-s)$.", ""]
    atomic_write(STATUS_PATH, "\n".join(status))
    atomic_write(STATE_PATH, json.dumps(state, ensure_ascii=False, sort_keys=True))
    print(json.dumps({"observed_at": observed_at, "new_ledger_rows": len(rows), "inventory_files": len(inventory), "swarms": swarms, "artifact_counts": artifact_counts, "transcripts": transcript_status, "unresolved": unresolved}, ensure_ascii=False))


if __name__ == "__main__":
    main()
