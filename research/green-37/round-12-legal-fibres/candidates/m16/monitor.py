#!/usr/bin/env python3
"""Deterministic custody checks for swarm smy8hzmhr member m16.

This tool checks bytes and hash links only. It does not assess mathematics,
admit candidates, normalize reports, or write outside the m16 directory.
Only Python's standard library is required.
"""
from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import re
import sys
import tempfile
from typing import Any, Callable

sys.dont_write_bytecode = True

SWARM = "smy8hzmhr"
MEMBER = "m16"
DIRECTION = "d1"
MODEL = "mistralai/mistral-5-flash"
ATTEMPT = "um-08eb616cf6a257f6666da53811ca2f42894607cfe4821def0cfdb8db08287cde"
MEMBER_REL = PurePosixPath(".ultramath/smy8hzmhr/m16")
MEMBER_DIR = Path(__file__).resolve().parent
REPO_ROOT = MEMBER_DIR.parents[2]
ROUND12_REL = PurePosixPath("research/green-37/round-12-legal-fibres")
ROUND11_REL = PurePosixPath("research/green-37/round-11-geometric-reconstruction")
MAX_SOURCE_BYTES = 128 * 1024 * 1024
SHA256_RE = re.compile(r"^[0-9a-f]{64}$")

EXPECTED_ROUND12 = {
    "brief.md": "55ba5649d47fb9cde391f7baccf3b54a5c9e10f3298ca36a48bfa53c93e6cb4c",
    "campaign/statement.md": "c2a2e81ee6ad26de5c3a14a4a88d737f15f55b45c437f1835b4838239dd600cd",
    "campaign/research-notes.md": "052f6e6af94d3ff8abdf5f8f2404db971b149198ffa7b66556fab24e93dd29cb",
    "campaign/dependency-map.json": "25353d8997865bc676d6d9a4bd55f3eab9700d43c52187337fe61a159a886459",
    "schedule-v1.json": "63785adc6501a54f45623da6820514db327487846d995b93d0ffaca91f53347c",
    "launch-request.json": "c746a3f2526cf5788ea507f72aff9d48332c55e6b0e847b376dfd2534a95545f",
    "launch-requested.json": "54edc4896f761cfd8330effa6cecea8d7468bac64f370f6071b40815850f777f",
    "plan.json": "e547173af5208627adfb5a90186d4064490f8855d7c5b0d38011efdbd99ef935",
}
INITIAL_COPY_EXPECTED = {
    "source-versions/initial-observed/events.jsonl": "d184b903aea6562397248cdc6cb5b6ab4f7c164863b5581af0ac2d420bc238c5",
    "source-versions/initial-observed/head.json": "9552b1154d0e2c18fd55690e4f8c18802ced03ca9d1292dbdd699ab5511c9ae2",
    "source-versions/initial-observed/roster-v2.json": "54edc4896f761cfd8330effa6cecea8d7468bac64f370f6071b40815850f777f",
    "source-versions/initial-observed/plan.json": "e547173af5208627adfb5a90186d4064490f8855d7c5b0d38011efdbd99ef935",
}
INITIAL_MUTABLE_HASHES = {
    "events.jsonl": "d184b903aea6562397248cdc6cb5b6ab4f7c164863b5581af0ac2d420bc238c5",
    "head.json": "9552b1154d0e2c18fd55690e4f8c18802ced03ca9d1292dbdd699ab5511c9ae2",
    "roster-v2.json": "54edc4896f761cfd8330effa6cecea8d7468bac64f370f6071b40815850f777f",
}
EXPECTED_TEAM = {
    "deepseek/deepseek-v4.1-flash": 5,
    "mistralai/mistral-5-flash": 4,
    "moonshotai/kimi-k3.1-pro": 2,
    "z-ai/glm-5.4": 5,
}
ROUND11_MANIFEST_SHA256 = "82eba633e6397aeffeba29413581add8f18da26f1396f1abd22dc9f57502d194"
MANDATORY_ROUND11 = (
    "README.md",
    "FRONTIER.md",
    "THEOREMS.md",
    "NEXT_ROUND.md",
    "issues/01-lead-review-corrections/README.md",
)
REFERENCE_REL = tuple(
    PurePosixPath(p)
    for p in (
        ".skill/coordinate-snakemath-ultramath/SKILL.md",
        ".skill/coordinate-snakemath-ultramath/runbooks/controlled-ensemble.md",
        ".skill/coordinate-snakemath-ultramath/runbooks/stress-replay.md",
        ".skill/coordinate-snakemath-ultramath/assets/ensemble-checklist.md",
        "results/snakemath-ultramath/README.md",
        "results/snakemath-ultramath/adapter_v2.py",
        "results/snakemath-ultramath/gate-event-v2.schema.json",
        "results/snakemath-ultramath/verification-manifest-v2.schema.json",
        "results/snakemath-ultramath/ultramath-report.schema.json",
        ".research-venv/lib/python3.12/site-packages/snakemath/core/wire.py",
    )
)


class CustodyError(Exception):
    """A bounded custody-check failure."""


def sha256(raw: bytes) -> str:
    return hashlib.sha256(raw).hexdigest()


def _unique(pairs: list[tuple[str, Any]]) -> dict[str, Any]:
    result: dict[str, Any] = {}
    for key, value in pairs:
        if key in result:
            raise CustodyError(f"duplicate JSON key: {key!r}")
        result[key] = value
    return result


def _reject_float(value: str) -> None:
    raise CustodyError(f"non-integer JSON number: {value}")


def _validate_wire(value: Any) -> None:
    if isinstance(value, str):
        try:
            value.encode("utf-8", "strict")
        except UnicodeEncodeError as exc:
            raise CustodyError("invalid UTF-8 string") from exc
    elif isinstance(value, dict):
        for key, item in value.items():
            if type(key) is not str:
                raise CustodyError("non-string JSON key")
            _validate_wire(key)
            _validate_wire(item)
    elif isinstance(value, (list, tuple)):
        for item in value:
            _validate_wire(item)
    elif value is not None and type(value) not in (bool, int):
        raise CustodyError("JSON value outside the strict wire model")


def strict_decode(raw: bytes) -> Any:
    try:
        text = raw.decode("utf-8", "strict")
        value = json.loads(
            text,
            object_pairs_hook=_unique,
            parse_float=_reject_float,
            parse_constant=_reject_float,
        )
        _validate_wire(value)
        return value
    except (UnicodeDecodeError, json.JSONDecodeError) as exc:
        raise CustodyError(f"invalid strict UTF-8 JSON: {exc}") from exc


def wire_encode(value: Any) -> bytes:
    """Match snakemath.core.wire.encode: sorted ASCII JSON plus final LF."""
    _validate_wire(value)
    data = json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False)
    return (data + "\n").encode("ascii")


def safe_relative(value: str | PurePosixPath) -> PurePosixPath:
    text = str(value)
    path = PurePosixPath(text)
    if (
        not text
        or "\\" in text
        or "\x00" in text
        or path.is_absolute()
        or path.as_posix() != text
        or any(part in ("", ".", "..") for part in path.parts)
    ):
        raise CustodyError(f"unsafe or non-canonical relative path: {text!r}")
    return path


def direct_path(root: Path, relative: str | PurePosixPath) -> Path:
    """Resolve a path while rejecting every symlink component and alias."""
    rel = safe_relative(relative)
    if root.is_symlink() or not root.is_dir():
        raise CustodyError(f"root is a symlink or not a directory: {root}")
    current = root
    for part in rel.parts:
        current = current / part
        if current.is_symlink():
            raise CustodyError(f"symlink component refused: {current}")
    try:
        current.resolve().relative_to(root.resolve())
    except ValueError as exc:
        raise CustodyError(f"path escapes root: {current}") from exc
    return current


def read_direct(root: Path, relative: str | PurePosixPath) -> bytes:
    path = direct_path(root, relative)
    if not path.is_file():
        raise CustodyError(f"not a regular file: {path}")
    size = path.stat().st_size
    if size > MAX_SOURCE_BYTES:
        raise CustodyError(f"source exceeds {MAX_SOURCE_BYTES} bytes: {path}")
    raw = path.read_bytes()
    if len(raw) != size:
        raise CustodyError(f"file changed while reading: {path}")
    return raw


def load_json(root: Path, relative: str | PurePosixPath) -> Any:
    return strict_decode(read_direct(root, relative))


def _digest(value: Any, label: str) -> str:
    if not isinstance(value, str) or not SHA256_RE.fullmatch(value):
        raise CustodyError(f"invalid SHA-256 at {label}")
    return value


def inspect_expected_files(root: Path, expected: dict[str, str]) -> list[dict[str, Any]]:
    rows: list[dict[str, Any]] = []
    failures: list[str] = []
    for rel, wanted in sorted(expected.items()):
        _digest(wanted, rel)
        try:
            raw = read_direct(root, rel)
            actual = sha256(raw)
            row = {
                "path": rel,
                "bytes": len(raw),
                "expected_sha256": wanted,
                "actual_sha256": actual,
                "status": "PASS" if actual == wanted else "FAIL",
            }
            if actual != wanted:
                failures.append(f"{rel}: expected {wanted}, got {actual}")
        except Exception as exc:
            row = {"path": rel, "expected_sha256": wanted, "status": "FAIL", "error": str(exc)}
            failures.append(f"{rel}: {exc}")
        rows.append(row)
    if failures:
        raise CustodyError("expected-file failures: " + " | ".join(failures))
    return rows


def _validate_command(command: Any, log_root: Path) -> None:
    if not isinstance(command, dict):
        raise CustodyError("event command is not an object")
    required = {
        "argv", "cwd", "exit_code", "stdout_path", "stderr_path",
        "stdout_sha256", "stderr_sha256",
    }
    if set(command) != required:
        raise CustodyError("event command fields differ from schema")
    if not isinstance(command["argv"], list) or not command["argv"] or not all(
        isinstance(arg, str) for arg in command["argv"]
    ):
        raise CustodyError("invalid event command argv")
    if not isinstance(command["cwd"], str) or not command["cwd"]:
        raise CustodyError("invalid event command cwd")
    if type(command["exit_code"]) is not int:
        raise CustodyError("invalid event command exit code")
    for label in ("stdout", "stderr"):
        rel = safe_relative(command[f"{label}_path"])
        raw = read_direct(log_root, rel)
        if sha256(raw) != _digest(command[f"{label}_sha256"], f"command.{label}_sha256"):
            raise CustodyError(f"event command {label} hash mismatch")


def verify_gate_log(log_path: Path, head_path: Path, expected_attempt: str = ATTEMPT) -> dict[str, Any]:
    """Independently replay the adapter_v2 GateLog.verify hash relations."""
    if log_path.is_symlink() or head_path.is_symlink():
        raise CustodyError("symlinked gate log or head refused")
    raw = log_path.read_bytes()
    head = strict_decode(head_path.read_bytes())
    if not isinstance(head, dict) or head.get("schema") != "snakemath-ultramath/gate-head-v2":
        raise CustodyError("unknown gate-head schema")
    if set(head) != {"event_hash", "log_sha256", "schema", "sequence"}:
        raise CustodyError("unexpected gate-head fields")
    if sha256(raw) != _digest(head.get("log_sha256"), "head.log_sha256"):
        raise CustodyError("gate log differs from retained head")
    events: list[dict[str, Any]] = []
    previous: str | None = None
    required = {
        "schema", "sequence", "previous_event_hash", "event_type", "state",
        "source", "actor", "attempt", "context_sha256", "at_ms", "detail", "event_hash",
    }
    for line in raw.splitlines():
        event = strict_decode(line)
        if not isinstance(event, dict) or not required.issubset(event) or not set(event) <= required | {"command"}:
            raise CustodyError("event fields differ from gate-event-v2")
        if event["schema"] != "snakemath-ultramath/gate-event-v2":
            raise CustodyError("unknown gate-event schema")
        expected_sequence = len(events) + 1
        if type(event["sequence"]) is not int or event["sequence"] != expected_sequence:
            raise CustodyError("gate event sequence mismatch")
        if event["previous_event_hash"] != previous:
            raise CustodyError("gate event predecessor mismatch")
        if previous is not None:
            _digest(previous, "previous_event_hash")
        if event["attempt"] != expected_attempt:
            raise CustodyError("gate event attempt mismatch")
        if type(event["at_ms"]) is not int or event["at_ms"] < 0:
            raise CustodyError("invalid event at_ms")
        if not isinstance(event["detail"], dict) or len(event["detail"]) > 32:
            raise CustodyError("invalid event detail")
        for key in ("event_type", "state", "source", "actor"):
            if not isinstance(event[key], str) or not event[key]:
                raise CustodyError(f"invalid event {key}")
        _digest(event["context_sha256"], "event.context_sha256")
        content = {key: value for key, value in event.items() if key != "event_hash"}
        if event["event_hash"] != sha256(wire_encode(content)):
            raise CustodyError(f"event hash mismatch at sequence {expected_sequence}")
        if "command" in event:
            _validate_command(event["command"], log_path.parent)
        events.append(event)
        previous = event["event_hash"]
    if head["sequence"] != len(events) or type(head["sequence"]) is not int:
        raise CustodyError("head sequence mismatch")
    if head["event_hash"] != previous:
        raise CustodyError("head terminal event hash mismatch")
    return {"events": events, "log_sha256": sha256(raw), "terminal_event_hash": previous}


def inspect_round11_manifest() -> dict[str, Any]:
    root = direct_path(REPO_ROOT, ROUND11_REL)
    manifest_rel = PurePosixPath("MANIFEST.sha256")
    manifest_raw = read_direct(root, manifest_rel)
    manifest_actual = sha256(manifest_raw)
    if manifest_actual != ROUND11_MANIFEST_SHA256:
        raise CustodyError(
            f"Round-11 manifest drift: expected {ROUND11_MANIFEST_SHA256}, got {manifest_actual}"
        )
    entries: list[dict[str, Any]] = []
    failures: list[str] = []
    seen: set[str] = set()
    for line_number, line in enumerate(manifest_raw.decode("utf-8", "strict").splitlines(), 1):
        if not line:
            raise CustodyError(f"blank Round-11 manifest line {line_number}")
        parts = line.split("  ", 1)
        if len(parts) != 2 or not SHA256_RE.fullmatch(parts[0]):
            raise CustodyError(f"malformed Round-11 manifest line {line_number}")
        wanted, rel = parts
        try:
            safe_relative(rel)
            if rel in seen:
                raise CustodyError(f"duplicate manifest path: {rel}")
            seen.add(rel)
            raw = read_direct(root, rel)
            actual = sha256(raw)
            status = "PASS" if actual == wanted else "FAIL"
            entries.append({
                "path": rel, "bytes": len(raw), "expected_sha256": wanted,
                "actual_sha256": actual, "status": status,
            })
            if status == "FAIL":
                failures.append(f"{rel}: expected {wanted}, got {actual}")
        except Exception as exc:
            entries.append({"path": rel, "expected_sha256": wanted, "status": "FAIL", "error": str(exc)})
            failures.append(f"{rel}: {exc}")
    for rel in MANDATORY_ROUND11:
        if rel not in seen:
            failures.append(f"mandatory document absent from manifest: {rel}")
    return {
        "root": root,
        "manifest_sha256": manifest_actual,
        "entries": entries,
        "failures": failures,
        "count": len(entries),
    }


def verify_round12_gate() -> dict[str, Any]:
    root = direct_path(REPO_ROOT, ROUND12_REL)
    result = verify_gate_log(root / "events.jsonl", root / "head.json")
    events = result["events"]
    if not events or events[0]["event_type"] != "LAUNCH":
        raise CustodyError("Round-12 log does not start with LAUNCH")
    launch = events[0]
    detail = launch["detail"]
    brief_hash = sha256(read_direct(root, "brief.md"))
    request_hash = sha256(read_direct(root, "launch-request.json"))
    schedule_hash = sha256(read_direct(root, "schedule-v1.json"))
    if detail.get("brief_sha256") != brief_hash:
        raise CustodyError("launch event brief hash mismatch")
    if detail.get("request_sha256") != request_hash:
        raise CustodyError("launch event request hash mismatch")
    if launch["context_sha256"] != schedule_hash:
        raise CustodyError("launch event context is not the schedule hash")
    return {
        "event_count": len(events),
        "log_sha256": result["log_sha256"],
        "terminal_event_hash": result["terminal_event_hash"],
        "launch_hash_links": "PASS",
        "launch_semantics": "NOT_ASSESSED",
    }


def verify_round12_cross_links() -> dict[str, Any]:
    root = direct_path(REPO_ROOT, ROUND12_REL)
    plan_raw = read_direct(root, "plan.json")
    schedule_raw = read_direct(root, "schedule-v1.json")
    plan = strict_decode(plan_raw)
    schedule = strict_decode(schedule_raw)
    roster = load_json(root, "roster-v2.json")
    requested_roster = load_json(root, "launch-requested.json")
    preflight = load_json(root, "requested-preflight.json")
    launch = load_json(root, "launch-request.json")
    policy = load_json(root, "role-policy.json")
    brief = read_direct(root, "brief.md").decode("utf-8", "strict")
    mathfile = read_direct(root, "campaign/Mathfile.yaml").decode("utf-8", "strict")
    if ATTEMPT not in brief:
        raise CustodyError("attempt absent from brief")
    for label, obj in (("roster", roster), ("requested_roster", requested_roster), ("preflight", preflight), ("launch", launch)):
        if obj.get("attempt") != ATTEMPT:
            raise CustodyError(f"attempt mismatch in {label}")
    if plan.get("attempts") != []:
        raise CustodyError("frozen pre-launch plan attempts list changed")
    assignments = schedule.get("assignments", [])
    if len(assignments) != 1 or assignments[0].get("attempt") != ATTEMPT:
        raise CustodyError("schedule assignment/attempt mismatch")
    if schedule.get("source_plan_sha256") != sha256(plan_raw):
        raise CustodyError("schedule source-plan hash mismatch")
    schedule_hash = sha256(schedule_raw)
    if roster.get("schedule_sha256") != schedule_hash or preflight.get("schedule_sha256") != schedule_hash:
        raise CustodyError("schedule hash link mismatch")
    if launch.get("requested_launches") != requested_roster.get("launches"):
        raise CustodyError("launch request and requested-roster launches differ")
    roster_launches = roster.get("launches", [])
    requested_launches = requested_roster.get("launches", [])
    if len(roster_launches) != len(requested_launches):
        raise CustodyError("actual roster launch count differs from request")
    for actual_launch, requested_launch in zip(roster_launches, requested_launches):
        if actual_launch.get("role") != requested_launch.get("role") or actual_launch.get("requested") != requested_launch.get("requested"):
            raise CustodyError("actual roster does not preserve the requested launch")
    if preflight.get("requested_launch") != requested_launches[0]:
        raise CustodyError("preflight launch differs from requested roster")
    if launch.get("context_sha256") != preflight.get("context_sha256"):
        raise CustodyError("launch/preflight context mismatch")
    for key in ("campaign_sha256", "checkpoint_sha256"):
        if not (plan.get(key) == schedule.get(key) == preflight.get(key)):
            raise CustodyError(f"cross-file mismatch: {key}")
    card = assignments[0].get("card")
    if card != plan.get("cards", [None])[0]:
        raise CustodyError("schedule and plan card bytes differ semantically")
    for key in ("card_sha256", "claim_revision"):
        if card.get(key) not in brief:
            raise CustodyError(f"card {key} absent from brief")
    source = plan.get("source", {})
    statement_hash = sha256(read_direct(root, "campaign/statement.md"))
    if source.get("sha256") != statement_hash or source.get("sha256") != card.get("claim_revision"):
        raise CustodyError("statement/claim revision mismatch")
    expected_inputs = {
        EXPECTED_ROUND12["campaign/statement.md"],
        EXPECTED_ROUND12["campaign/research-notes.md"],
        EXPECTED_ROUND12["campaign/dependency-map.json"],
    }
    if set(card.get("inputs", [])) != expected_inputs:
        raise CustodyError("card input set mismatch")
    for name in ("statement.md", "research-notes.md", "dependency-map.json"):
        raw = read_direct(root, f"campaign/{name}")
        pattern = rf'(?m)^  {re.escape(name)}:\n    bytes: (\d+)\n    sha256: ([0-9a-f]{{64}})$'
        match = re.search(pattern, mathfile)
        if not match or int(match.group(1)) != len(raw) or match.group(2) != sha256(raw):
            raise CustodyError(f"Mathfile member mismatch: {name}")
    requested = launch.get("requested_launches", [])
    if len(requested) != 1:
        raise CustodyError("requested launch count is not one")
    limits = requested[0].get("requested", {})
    if limits != {"member_steps": 500, "members": 16, "minutes": 1440, "model": "team"}:
        raise CustodyError("requested limits differ from frozen request")
    if policy.get("primary") != limits:
        raise CustodyError("role-policy primary limits differ")
    team = launch.get("requested_team", {})
    if team != EXPECTED_TEAM:
        raise CustodyError("requested team counts are inconsistent")
    return {
        "attempt": ATTEMPT,
        "requested_limits": limits,
        "requested_team": team,
        "actual_limits_file": "ABSENT" if not (root / "actual-limits.json").exists() else "PRESENT",
        "actual_host_limits": "SEE_ACTUAL_ROSTER_CHECK",
        "live_direction_registration": "NOT_ASSESSED_HERE",
        "cross_links": "PASS",
    }


def verify_initial_copy() -> dict[str, Any]:
    rows = inspect_expected_files(MEMBER_DIR, INITIAL_COPY_EXPECTED)
    initial = MEMBER_DIR / "source-versions/initial-observed"
    gate = verify_gate_log(initial / "events.jsonl", initial / "head.json")
    if len(gate["events"]) != 1:
        raise CustodyError("initial preserved log is not the one-event version")
    return {"files": rows, "initial_event_count": 1, "reconstruction_hashes": "PASS"}


def observe_source_drift() -> dict[str, Any]:
    root = direct_path(REPO_ROOT, ROUND12_REL)
    rows = []
    for rel, initial_hash in sorted(INITIAL_MUTABLE_HASHES.items()):
        actual = sha256(read_direct(root, rel))
        rows.append({
            "path": rel,
            "initial_sha256": initial_hash,
            "current_sha256": actual,
            "status": "UNCHANGED" if actual == initial_hash else "DRIFT_OBSERVED",
        })
    return {
        "status": "DRIFT_OBSERVED" if any(row["status"] != "UNCHANGED" for row in rows) else "UNCHANGED",
        "meaning": "Version observation only; current internal consistency is checked separately.",
        "files": rows,
    }


def _roster_invariants(rows: Any) -> dict[str, dict[str, Any]]:
    if not isinstance(rows, list):
        raise CustodyError("roster members_detail is not a list")
    result: dict[str, dict[str, Any]] = {}
    for row in rows:
        if not isinstance(row, dict):
            raise CustodyError("roster member row is not an object")
        member = row.get("member")
        if not isinstance(member, str) or not member or member in result:
            raise CustodyError(f"empty or duplicate roster member: {member!r}")
        result[member] = {
            key: row.get(key) for key in ("member", "model", "artifact_root", "logical_role")
        }
    return result


def verify_actual_roster() -> dict[str, Any]:
    root = direct_path(REPO_ROOT, ROUND12_REL)
    if not (root / "actual-limits.json").exists():
        return {"availability": "NOT_YET_PRESENT", "reconciliation": "INCOMPLETE"}
    actual = load_json(root, "actual-limits.json")
    roles = load_json(root, "role-assignments.json")
    receipt = load_json(root, "launch-receipts.json")
    roster = load_json(root, "roster-v2.json")
    launch = load_json(root, "launch-request.json")
    requested = launch["requested_launches"][0]["requested"]
    for key in ("members", "minutes", "member_steps", "model"):
        if actual.get(key) != requested.get(key):
            raise CustodyError(f"actual/requested limit mismatch: {key}")
    if actual.get("swarm") != SWARM or roles.get("swarm") != SWARM:
        raise CustodyError("actual swarm identity mismatch")
    if roles.get("attempt") != ATTEMPT or receipt.get("attempt") != ATTEMPT:
        raise CustodyError("actual roster attempt mismatch")
    details = actual.get("members_detail", [])
    expected_members = [f"m{i}" for i in range(1, 17)]
    if len(details) != 16 or {row.get("member") for row in details} != set(expected_members):
        raise CustodyError("actual member IDs are not exactly m1 through m16")
    if len({row.get("member") for row in details}) != 16:
        raise CustodyError("duplicate actual member ID")
    counts: dict[str, int] = {}
    for row in details:
        member = row["member"]
        if row.get("artifact_root") != f".ultramath/{SWARM}/{member}":
            raise CustodyError(f"artifact root mismatch: {member}")
        model = row.get("model")
        counts[model] = counts.get(model, 0) + 1
    if counts != EXPECTED_TEAM:
        raise CustodyError(f"actual model counts differ: {counts}")
    launch_invariants = _roster_invariants(details)
    role_details = roles.get("members", [])
    roster_actual = roster["launches"][0].get("actual", {})
    current_details = roster_actual.get("members_detail", [])
    if _roster_invariants(role_details) != launch_invariants:
        raise CustodyError("role-assignment identity fields differ from actual limits")
    if _roster_invariants(current_details) != launch_invariants:
        raise CustodyError("current roster identity fields differ from actual limits")
    for key in ("members", "minutes", "member_steps", "model", "swarm", "budget", "reasoning_effort"):
        if roster_actual.get(key) != actual.get(key):
            raise CustodyError(f"current roster limit mismatch: {key}")
    receipt_actual = receipt.get("actual", {})
    if _roster_invariants(receipt_actual.get("members_detail", [])) != launch_invariants:
        raise CustodyError("launch receipt identity fields differ from actual limits")
    for key in ("members", "minutes", "member_steps", "model", "swarm", "budget", "reasoning_effort"):
        if receipt_actual.get(key) != actual.get(key):
            raise CustodyError(f"launch receipt limit mismatch: {key}")
    if receipt.get("requested") != requested or receipt.get("limits_match") is not True:
        raise CustodyError("launch receipt limits link mismatch")
    receipt_team = {row["model"]: row["members"] for row in receipt.get("team", [])}
    if receipt_team != counts:
        raise CustodyError("launch receipt team counts mismatch")
    launch_directions = [row.get("direction") for row in details]
    if all(direction is None for direction in launch_directions):
        launch_direction_state = "PENDING_REGISTRATION_IN_LAUNCH_FILE"
    elif all(isinstance(direction, str) and direction for direction in launch_directions):
        launch_direction_state = "REGISTERED_IN_LAUNCH_FILE"
    else:
        launch_direction_state = "MIXED_IN_LAUNCH_FILE"
    directions = [row.get("direction") for row in current_details]
    if all(direction is None for direction in directions):
        direction_state = "PENDING_REGISTRATION_IN_CURRENT_FILE"
    elif all(isinstance(direction, str) and direction for direction in directions):
        if len(set(directions)) != 16:
            raise CustodyError("current roster direction IDs are not unique")
        direction_state = "REGISTERED_IN_CURRENT_FILE"
    else:
        direction_state = "MIXED_IN_CURRENT_FILE"
    gate = verify_gate_log(root / "events.jsonl", root / "head.json")
    roster_versions = [roster]
    for path in sorted(MEMBER_DIR.glob("source-versions/*/roster-v2.json")):
        if not path.is_symlink():
            roster_versions.append(strict_decode(path.read_bytes()))
    known_contexts = {sha256(wire_encode(version)) for version in roster_versions}
    linked_actual_events = 0
    for event in gate["events"][1:]:
        if event["detail"].get("actual_roster") == "recorded":
            if event["context_sha256"] not in known_contexts:
                raise CustodyError(f"no preserved roster matches event {event['sequence']} context")
            linked_actual_events += 1
    direction_gate_observation: dict[str, Any] = {"availability": "ABSENT"}
    if (root / "direction-gate.json").exists():
        direction_gate = load_json(root, "direction-gate.json")
        if direction_gate.get("attempt") != ATTEMPT:
            raise CustodyError("direction-gate attempt mismatch")
        expected_map = {row["member"]: row.get("direction") for row in current_details}
        if direction_gate.get("direction_map") != expected_map:
            raise CustodyError("direction-gate map differs from current roster")
        registered = sum(isinstance(direction, str) and bool(direction) for direction in directions)
        pending = sum(direction is None for direction in directions)
        if direction_gate.get("registered_directions") != registered or direction_gate.get("pending_directions") != pending:
            raise CustodyError("direction-gate counts differ from current roster")
        if direction_gate.get("context_sha256") not in known_contexts:
            raise CustodyError("direction-gate context has no preserved roster")
        if direction_gate.get("accepted_members", []) != roster.get("accepted_members", []):
            raise CustodyError("direction-gate and roster accepted-member lists differ")
        direction_gate_observation = {
            "availability": "PRESENT",
            "registered_directions": registered,
            "pending_directions": pending,
            "context_link": "PASS",
            "accepted_members_reported": direction_gate.get("accepted_members", []),
            "mathematical_closure_reported": direction_gate.get("mathematical_closure"),
            "assessment": "LEAD_SUPPLIED_FIELDS_NOT_MONITOR_ADMISSION",
        }
    return {
        "availability": "PRESENT",
        "requested_limits": requested,
        "actual_limits": {key: actual[key] for key in ("members", "minutes", "member_steps", "model", "swarm", "budget", "reasoning_effort")},
        "limits_match": "PASS",
        "model_counts": counts,
        "members_detail": current_details,
        "launch_file_members_detail": details,
        "launch_file_direction_gate": launch_direction_state,
        "direction_gate_in_files": direction_state,
        "direction_gate_observation": direction_gate_observation,
        "accepted_members_in_current_file": roster.get("accepted_members", []),
        "running_members_in_current_file": roster.get("running_members", []),
        "acceptance_assessment": "LEAD_SUPPLIED_NOT_MONITOR_ADMISSION",
        "live_board_reconciliation": "NOT_ASSESSED_HERE",
        "linked_actual_roster_events": linked_actual_events,
        "normalization": "NOT_PERFORMED",
    }


def verify_mandatory_utf8() -> dict[str, Any]:
    round12 = direct_path(REPO_ROOT, ROUND12_REL)
    round11 = direct_path(REPO_ROOT, ROUND11_REL)
    rows = []
    for root, rel in [(round12, PurePosixPath("brief.md"))] + [
        (round11, PurePosixPath(rel)) for rel in MANDATORY_ROUND11
    ]:
        raw = read_direct(root, rel)
        text = raw.decode("utf-8", "strict")
        if not text:
            raise CustodyError(f"empty mandatory document: {rel}")
        rows.append({"path": str(root.relative_to(REPO_ROOT) / rel), "bytes": len(raw), "sha256": sha256(raw)})
    return {"documents": rows, "count": len(rows), "utf8": "PASS"}


def run_verifications() -> dict[str, Any]:
    checks: list[dict[str, Any]] = []

    def run(name: str, function: Callable[[], Any]) -> None:
        try:
            detail = function()
            checks.append({"name": name, "status": "PASS", "detail": detail})
        except Exception as exc:
            checks.append({"name": name, "status": "FAIL", "error": str(exc)})

    round12 = direct_path(REPO_ROOT, ROUND12_REL)
    run("round12_expected_hashes", lambda: inspect_expected_files(round12, EXPECTED_ROUND12))
    run("round12_initial_version_custody", verify_initial_copy)
    run("round12_gate_hash_chain", verify_round12_gate)
    run("round12_cross_links", verify_round12_cross_links)
    run("round12_actual_roster", verify_actual_roster)
    run("round12_version_observation", observe_source_drift)
    run("mandatory_utf8", verify_mandatory_utf8)

    def round11_check() -> dict[str, Any]:
        report = inspect_round11_manifest()
        if report["failures"]:
            raise CustodyError(" | ".join(report["failures"]))
        return {
            "manifest_sha256": report["manifest_sha256"],
            "files_checked": report["count"],
            "failures": 0,
        }

    run("round11_full_manifest", round11_check)
    status = "PASS" if all(check["status"] == "PASS" for check in checks) else "FAIL"
    return {
        "schema": "green37/m16-custody-check-v1",
        "swarm": SWARM,
        "member": MEMBER,
        "direction": DIRECTION,
        "model": MODEL,
        "attempt": ATTEMPT,
        "status": status,
        "meaning": "BYTE_AND_HASH_CUSTODY_ONLY_NOT_MATHEMATICAL_APPROVAL",
        "checks": checks,
    }


def _atomic_write(path: Path, raw: bytes) -> None:
    if path.is_symlink():
        raise CustodyError(f"refusing symlink output: {path}")
    path.parent.mkdir(parents=True, exist_ok=True)
    if not path.parent.resolve().is_relative_to(MEMBER_DIR):
        raise CustodyError(f"output escapes m16: {path}")
    temporary_name = None
    try:
        with tempfile.NamedTemporaryFile(dir=path.parent, prefix=".m16-", delete=False) as handle:
            temporary_name = handle.name
            handle.write(raw)
            handle.flush()
            os.fsync(handle.fileno())
        temporary = Path(temporary_name)
        if temporary.is_symlink() or sha256(temporary.read_bytes()) != sha256(raw):
            raise CustodyError("temporary output validation failed")
        os.replace(temporary, path)
    finally:
        if temporary_name is not None:
            temporary = Path(temporary_name)
            if temporary.exists():
                temporary.unlink()


def _json_bytes(value: Any) -> bytes:
    return (json.dumps(value, indent=2, sort_keys=True, ensure_ascii=False) + "\n").encode("utf-8")


def source_inventory() -> list[dict[str, Any]]:
    """Hash every source used by m16 and every file in the Round-12 source root."""
    paths: set[PurePosixPath] = set(REFERENCE_REL)
    round12_root = direct_path(REPO_ROOT, ROUND12_REL)
    for path in round12_root.rglob("*"):
        rel = PurePosixPath(path.relative_to(REPO_ROOT).as_posix())
        if path.is_symlink():
            paths.add(rel)
        elif path.is_file():
            paths.add(rel)
    round11 = inspect_round11_manifest()
    paths.add(ROUND11_REL / PurePosixPath("MANIFEST.sha256"))
    for entry in round11["entries"]:
        paths.add(ROUND11_REL / PurePosixPath(entry["path"]))
    rows = []
    for rel in sorted(paths, key=str):
        try:
            raw = read_direct(REPO_ROOT, rel)
            rows.append({
                "path": str(rel), "bytes": len(raw), "actual_sha256": sha256(raw),
                "utf8": _utf8_status(raw), "status": "OBSERVED",
            })
        except Exception as exc:
            rows.append({"path": str(rel), "status": "FAIL", "error": str(exc)})
    return rows


def _utf8_status(raw: bytes) -> str:
    try:
        raw.decode("utf-8", "strict")
        return "VALID"
    except UnicodeDecodeError:
        return "NOT_UTF8"


SNAPSHOT_REPORTS = (
    "check-results.json",
    "source-snapshot.json",
    "source-manifest.sha256",
    "round11-manifest-check.out",
)


def preserve_previous_snapshot() -> str | None:
    current = [MEMBER_DIR / name for name in SNAPSHOT_REPORTS]
    if not any(path.exists() for path in current):
        return None
    history = MEMBER_DIR / "snapshot-history"
    if history.is_symlink():
        raise CustodyError("symlinked snapshot history refused")
    sequences = [int(path.name) for path in history.iterdir() if path.is_dir() and path.name.isdigit()] if history.exists() else []
    sequence = max(sequences, default=0) + 1
    target = history / f"{sequence:04d}"
    target.mkdir(parents=True, exist_ok=False)
    hashes = {}
    for path in current:
        if path.exists():
            raw = read_direct(MEMBER_DIR, path.name)
            _atomic_write(target / path.name, raw)
            hashes[path.name] = sha256(raw)
    record = {
        "schema": "green37/m16-snapshot-preservation-v1",
        "sequence": sequence,
        "preserved_utc": dt.datetime.now(dt.timezone.utc).isoformat(timespec="seconds").replace("+00:00", "Z"),
        "reason": "PREVIOUS_SOURCE_SNAPSHOT_PRESERVED_BEFORE_ATOMIC_REPORT_REPLACEMENT",
        "files": hashes,
    }
    _atomic_write(target / "preservation.json", _json_bytes(record))
    return target.relative_to(MEMBER_DIR).as_posix()


def write_snapshot() -> dict[str, Any]:
    previous = preserve_previous_snapshot()
    results = run_verifications()
    results["previous_reports_preserved"] = previous
    round11 = inspect_round11_manifest()
    inventory = source_inventory()
    observed_lines = [
        f"{row['actual_sha256']}  {row['path']}\n" for row in inventory if "actual_sha256" in row
    ]
    snapshot = {
        "schema": "green37/m16-source-snapshot-v1",
        "swarm": SWARM,
        "member": MEMBER,
        "direction": DIRECTION,
        "model": MODEL,
        "attempt": ATTEMPT,
        "repo_root_observed": str(REPO_ROOT),
        "member_root_observed": str(MEMBER_DIR),
        "time_note": "No timestamp is embedded; chronology is in roster-chronology.jsonl and commands.jsonl.",
        "sources": inventory,
    }
    _atomic_write(MEMBER_DIR / "check-results.json", _json_bytes(results))
    _atomic_write(MEMBER_DIR / "source-snapshot.json", _json_bytes(snapshot))
    _atomic_write(MEMBER_DIR / "source-manifest.sha256", "".join(sorted(observed_lines)).encode("utf-8"))
    round11_lines = [
        f"{entry['status']} {entry['path']}" +
        (f" expected={entry['expected_sha256']} actual={entry.get('actual_sha256', 'UNREADABLE')}" if entry["status"] != "PASS" else "")
        + "\n"
        for entry in round11["entries"]
    ]
    round11_lines.append(
        f"SUMMARY files={round11['count']} failures={len(round11['failures'])} manifest_sha256={round11['manifest_sha256']}\n"
    )
    _atomic_write(MEMBER_DIR / "round11-manifest-check.out", "".join(round11_lines).encode("utf-8"))
    return results


def artifact_files() -> list[Path]:
    files = []
    for path in MEMBER_DIR.rglob("*"):
        rel = path.relative_to(MEMBER_DIR)
        if rel.parts[0] in (".scratch", "__pycache__") or "__pycache__" in rel.parts:
            continue
        if path.is_symlink():
            raise CustodyError(f"symlink in artifact root refused: {path}")
        if path.is_file() and rel.as_posix() != "SHA256SUMS" and path.suffix != ".pyc":
            files.append(path)
    return sorted(files, key=lambda p: p.relative_to(MEMBER_DIR).as_posix())


def write_artifact_manifest() -> None:
    lines = []
    for path in artifact_files():
        rel = path.relative_to(MEMBER_DIR).as_posix()
        safe_relative(rel)
        raw = path.read_bytes()
        lines.append(f"{sha256(raw)}  {rel}\n")
    _atomic_write(MEMBER_DIR / "SHA256SUMS", "".join(lines).encode("utf-8"))


def check_artifact_manifest() -> dict[str, Any]:
    raw = read_direct(MEMBER_DIR, "SHA256SUMS")
    listed: set[str] = set()
    failures = []
    for line_number, line in enumerate(raw.decode("utf-8", "strict").splitlines(), 1):
        parts = line.split("  ", 1)
        if len(parts) != 2 or not SHA256_RE.fullmatch(parts[0]):
            raise CustodyError(f"malformed SHA256SUMS line {line_number}")
        wanted, rel = parts
        safe_relative(rel)
        if rel in listed:
            failures.append(f"duplicate: {rel}")
        listed.add(rel)
        try:
            actual = sha256(read_direct(MEMBER_DIR, rel))
            if actual != wanted:
                failures.append(f"hash mismatch: {rel}")
        except Exception as exc:
            failures.append(f"{rel}: {exc}")
    actual_files = {path.relative_to(MEMBER_DIR).as_posix() for path in artifact_files()}
    for rel in sorted(actual_files - listed):
        failures.append(f"unlisted artifact: {rel}")
    for rel in sorted(listed - actual_files):
        failures.append(f"listed but absent: {rel}")
    if failures:
        raise CustodyError(" | ".join(failures))
    return {"status": "PASS", "files_checked": len(listed), "coverage": "EXACT_EXCLUDING_SHA256SUMS_SCRATCH_AND_PYCACHE"}


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="action", required=True)
    sub.add_parser("check", help="read-only frozen-source and hash-chain checks")
    sub.add_parser("snapshot", help="write deterministic source snapshots inside m16")
    sub.add_parser("make-artifact-manifest", help="hash all m16 artifacts except SHA256SUMS itself")
    sub.add_parser("check-artifacts", help="read-only exact artifact hash and coverage check")
    args = parser.parse_args(argv)
    try:
        actual_member = MEMBER_DIR.relative_to(REPO_ROOT).as_posix()
        if actual_member != str(MEMBER_REL):
            raise CustodyError(f"wrong member root: {actual_member}")
        if args.action == "check":
            result = run_verifications()
            print(json.dumps(result, indent=2, sort_keys=True, ensure_ascii=False))
            return 0 if result["status"] == "PASS" else 1
        if args.action == "snapshot":
            result = write_snapshot()
            print(json.dumps({"status": result["status"], "previous_reports_preserved": result.get("previous_reports_preserved"), "outputs": [
                "check-results.json", "source-snapshot.json", "source-manifest.sha256",
                "round11-manifest-check.out",
            ]}, indent=2, sort_keys=True))
            return 0 if result["status"] == "PASS" else 1
        if args.action == "make-artifact-manifest":
            write_artifact_manifest()
            result = check_artifact_manifest()
            print(json.dumps(result, indent=2, sort_keys=True))
            return 0
        result = check_artifact_manifest()
        print(json.dumps(result, indent=2, sort_keys=True))
        return 0
    except Exception as exc:
        print(f"CUSTODY_FAIL: {exc}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
