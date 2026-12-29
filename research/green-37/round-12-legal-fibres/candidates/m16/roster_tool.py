#!/usr/bin/env python3
"""Record and reconcile m16's Ultramath board observations; no promotion authority."""
from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
from typing import Any

import monitor as mon

MEMBER_DIR = mon.MEMBER_DIR
CHRONOLOGY = MEMBER_DIR / "roster-chronology.jsonl"
RECONCILIATION = MEMBER_DIR / "roster-reconciliation.json"
RAW_INITIAL = "board-snapshots/0001-initial-empty.json"
RAW_LATEST = "board-snapshots/0004-20261229T092816Z.json"


def read_json_path(path: Path) -> Any:
    if path.is_symlink() or not path.is_file():
        raise mon.CustodyError(f"not a direct regular JSON file: {path}")
    return mon.strict_decode(path.read_bytes())


def validate_board(value: Any) -> dict[str, Any]:
    if not isinstance(value, dict) or set(value) != {"board", "you"}:
        raise mon.CustodyError("board snapshot must contain exactly board and you")
    board = value["board"]
    you = value["you"]
    if not isinstance(board, dict) or set(board) != {"directions"} or not isinstance(board["directions"], list):
        raise mon.CustodyError("invalid board object")
    if not isinstance(you, dict) or not {"direction", "member", "model"} <= set(you):
        raise mon.CustodyError("invalid you object")
    direction_ids: set[str] = set()
    active_members: set[str] = set()
    for row in board["directions"]:
        required = {"findings", "id", "member", "model", "reason", "rejections", "state", "text"}
        if not isinstance(row, dict) or set(row) != required:
            raise mon.CustodyError("direction fields differ from board return")
        for key in ("id", "member", "model", "reason", "state", "text"):
            if not isinstance(row[key], str):
                raise mon.CustodyError(f"invalid direction {key}")
        if type(row["findings"]) is not int or type(row["rejections"]) is not int:
            raise mon.CustodyError("non-integer direction counters")
        if not row["id"] or row["id"] in direction_ids:
            raise mon.CustodyError(f"empty or duplicate direction ID: {row['id']!r}")
        direction_ids.add(row["id"])
        if row["state"] == "active":
            if row["member"] in active_members:
                raise mon.CustodyError(f"multiple active directions for {row['member']}")
            active_members.add(row["member"])
            if not row["text"]:
                raise mon.CustodyError(f"empty active direction text: {row['id']}")
    return value


def load_chronology() -> list[dict[str, Any]]:
    raw = mon.read_direct(MEMBER_DIR, "roster-chronology.jsonl")
    records = []
    for line in raw.splitlines():
        record = mon.strict_decode(line)
        if not isinstance(record, dict):
            raise mon.CustodyError("non-object chronology record")
        validate_board({"board": record["board"], "you": record["you"]})
        records.append(record)
    for index, record in enumerate(records, 1):
        if record.get("sequence") != index:
            raise mon.CustodyError("chronology sequence is not contiguous")
        raw_path = record.get("raw_snapshot")
        if raw_path is not None:
            raw = mon.read_direct(MEMBER_DIR, raw_path)
            if mon.sha256(raw) != record.get("raw_sha256"):
                raise mon.CustodyError(f"raw snapshot hash mismatch at sequence {index}")
            if mon.strict_decode(raw) != {"board": record["board"], "you": record["you"]}:
                raise mon.CustodyError(f"raw snapshot content mismatch at sequence {index}")
    return records


def _record(sequence: int, event: str, board: dict[str, Any], utc_sample: str | None,
            sample_relation: str, raw_snapshot: str | None, derivation: str) -> dict[str, Any]:
    value = validate_board(board)
    raw_hash = None
    if raw_snapshot is not None:
        raw_hash = mon.sha256(mon.read_direct(MEMBER_DIR, raw_snapshot))
    return {
        "sequence": sequence,
        "event": event,
        "observed_at_utc": None,
        "utc_sample": utc_sample,
        "utc_sample_relation": sample_relation,
        "board": value["board"],
        "you": value["you"],
        "raw_snapshot": raw_snapshot,
        "raw_sha256": raw_hash,
        "derivation": derivation,
    }


def build_initial_chronology() -> None:
    if CHRONOLOGY.exists():
        raise mon.CustodyError("chronology already exists; append rather than rebuild")
    initial = read_json_path(MEMBER_DIR / RAW_INITIAL)
    latest = read_json_path(MEMBER_DIR / RAW_LATEST)
    validate_board(initial)
    validate_board(latest)
    rows = latest["board"]["directions"]
    by_id = {row["id"]: row for row in rows}
    if set(by_id) != {f"d{i}" for i in range(1, 16)}:
        raise mon.CustodyError("retained latest snapshot is not the expected d1-d15 observation")

    early_rows = []
    for index in range(1, 8):
        row = dict(by_id[f"d{index}"])
        row["findings"] = 0  # Matches the earlier seven-direction board return, including m13.
        early_rows.append(row)
    early = {"board": {"directions": early_rows}, "you": latest["you"]}
    fifteen = {"board": {"directions": [dict(row) for row in rows]}, "you": latest["you"]}
    records = [
        _record(1, "BOARD_BEFORE_REGISTRATION", initial, None, "NOT_SAMPLED", RAW_INITIAL, "RAW"),
        _record(2, "BOARD_AFTER_M16_REGISTRATION_SEVEN_DIRECTIONS", early,
                "2026-12-29T09:23:51Z", "UTC_SAMPLED_AFTER_OBSERVATION", None,
                "NORMALIZED_FROM_RETAINED_LATER_RAW_AND_EARLIER_RETURN; earlier m13 findings=0 restored"),
        _record(3, "BOARD_FIFTEEN_DIRECTIONS_M9_NOT_REGISTERED", fifteen,
                "2026-12-29T09:26:45Z", "UTC_SAMPLED_AFTER_OBSERVATION", None,
                "NORMALIZED_FROM_RETAINED_LATER_RAW_AND_EARLIER_RETURN; fields match the fifteen-direction return"),
        _record(4, "BOARD_POLL_M9_STILL_NOT_REGISTERED", latest,
                "2026-12-29T09:28:16Z", "UTC_SAMPLED_IN_PARALLEL_WITH_OBSERVATION", RAW_LATEST, "RAW"),
    ]
    payload = b"".join(mon.wire_encode(record) for record in records)
    mon._atomic_write(CHRONOLOGY, payload)
    loaded = load_chronology()
    if len(loaded) != 4:
        raise mon.CustodyError("chronology replay count mismatch")


def append_raw(raw_relative: str, event: str, utc_sample: str | None, sample_relation: str,
               derivation: str = "MANUALLY_RETAINED_BOARD_RETURN_NOT_HOST_BYTE_PROOF") -> None:
    records = load_chronology()
    raw_path = mon.direct_path(MEMBER_DIR, raw_relative)
    board = read_json_path(raw_path)
    validate_board(board)
    record = _record(len(records) + 1, event, board, utc_sample, sample_relation,
                     raw_relative, derivation)
    flags = os.O_WRONLY | os.O_APPEND
    if hasattr(os, "O_NOFOLLOW"):
        flags |= os.O_NOFOLLOW
    descriptor = os.open(CHRONOLOGY, flags)
    original_size = CHRONOLOGY.stat().st_size
    try:
        payload = mon.wire_encode(record)
        written = os.write(descriptor, payload)
        if written != len(payload):
            raise mon.CustodyError("short chronology append")
        os.fsync(descriptor)
    except Exception:
        os.ftruncate(descriptor, original_size)
        os.fsync(descriptor)
        raise
    finally:
        os.close(descriptor)
    if len(load_chronology()) != len(records) + 1:
        raise mon.CustodyError("chronology append replay failed")


def _actual_and_requested() -> tuple[dict[str, Any], dict[str, Any]]:
    root = mon.direct_path(mon.REPO_ROOT, mon.ROUND12_REL)
    actual = mon.load_json(root, "actual-limits.json")
    launch = mon.load_json(root, "launch-request.json")
    requested = launch["requested_launches"][0]["requested"]
    return actual, requested


def reconcile(latest: dict[str, Any], actual: dict[str, Any], requested: dict[str, Any]) -> dict[str, Any]:
    validate_board({"board": latest["board"], "you": latest["you"]})
    details = actual["members_detail"]
    actual_by_member = {row["member"]: row for row in details}
    expected_members = {f"m{i}" for i in range(1, 17)}
    failures = []
    if set(actual_by_member) != expected_members or len(details) != 16:
        failures.append("actual file member IDs are not exactly m1-m16")
    for member, row in actual_by_member.items():
        expected_root = f".ultramath/{mon.SWARM}/{member}"
        if row.get("artifact_root") != expected_root:
            failures.append(f"actual root mismatch: {member}")
    limits_match = all(actual.get(key) == requested.get(key) for key in ("members", "minutes", "member_steps", "model"))
    if not limits_match:
        failures.append("actual and requested limits differ")
    actual_counts: dict[str, int] = {}
    for row in details:
        model = row["model"]
        actual_counts[model] = actual_counts.get(model, 0) + 1
    if actual_counts != mon.EXPECTED_TEAM:
        failures.append("actual model totals differ from requested team")

    rows = latest["board"]["directions"]
    observed_members = {row["member"] for row in rows}
    active_rows = [row for row in rows if row["state"] == "active"]
    active_members = {row["member"] for row in active_rows}
    model_mismatches = []
    for row in rows:
        actual_row = actual_by_member.get(row["member"])
        if actual_row is None:
            model_mismatches.append({"direction": row["id"], "member": row["member"], "error": "UNEXPECTED_MEMBER"})
        elif row["model"] != actual_row["model"]:
            model_mismatches.append({
                "direction": row["id"], "member": row["member"],
                "board_model": row["model"], "actual_model": actual_row["model"],
            })
    if model_mismatches:
        failures.append("board/actual member-model mismatches")
    unexpected = sorted(observed_members - expected_members)
    if unexpected:
        failures.append("unexpected board members")

    text_groups: dict[tuple[str, str], list[str]] = {}
    for row in rows:
        text_groups.setdefault((row["model"], row["text"]), []).append(row["id"])
    duplicate_text = [
        {"model": model, "directions": direction_ids}
        for (model, _), direction_ids in sorted(text_groups.items()) if len(direction_ids) > 1
    ]
    missing_active = sorted(expected_members - active_members, key=lambda member: int(member[1:]))
    missing_observed = sorted(expected_members - observed_members, key=lambda member: int(member[1:]))
    if failures:
        status = "MISMATCH"
    elif missing_observed:
        status = "PARTIAL_REGISTRATION"
    elif missing_active:
        status = "COMPLETE_REGISTRATION_WITH_NONACTIVE_DIRECTIONS"
    else:
        status = "COMPLETE_ACTIVE_IDENTITY_MATCH"
    nonactive = [
        {"direction": row["id"], "member": row["member"], "state": row["state"],
         "reason": row["reason"], "findings": row["findings"], "rejections": row["rejections"]}
        for row in rows if row["state"] != "active"
    ]

    members = []
    for member in sorted(expected_members, key=lambda item: int(item[1:])):
        actual_row = actual_by_member.get(member, {})
        member_rows = [row for row in rows if row["member"] == member]
        members.append({
            "member": member,
            "actual_model": actual_row.get("model"),
            "actual_root": actual_row.get("artifact_root"),
            "logical_role_in_actual_file": actual_row.get("logical_role"),
            "observed_directions": [row["id"] for row in member_rows],
            "active_directions": [row["id"] for row in member_rows if row["state"] == "active"],
            "observed_states": {row["id"]: row["state"] for row in member_rows},
            "observed_models": sorted({row["model"] for row in member_rows}),
        })
    return {
        "schema": "green37/m16-roster-reconciliation-v1",
        "swarm": mon.SWARM,
        "member": mon.MEMBER,
        "direction": mon.DIRECTION,
        "model": mon.MODEL,
        "attempt": mon.ATTEMPT,
        "latest_chronology_sequence": latest.get("sequence"),
        "status": status,
        "failures": failures,
        "requested_limits": requested,
        "actual_launch_limits": {key: actual.get(key) for key in ("members", "minutes", "member_steps", "model", "swarm", "budget", "reasoning_effort")},
        "task_message_limits": {
            "member_steps_at_most": 500,
            "approximate_minutes_remaining_at_task_start": 1439,
            "status": "USER_TASK_REPORT_NOT_INDEPENDENT_HOST_MEASUREMENT",
        },
        "limits_match": limits_match,
        "requested_team": mon.EXPECTED_TEAM,
        "actual_model_counts": actual_counts,
        "observed_board_model_counts": _model_counts(rows),
        "active_board_model_counts": _model_counts(active_rows),
        "nonactive_directions": nonactive,
        "missing_active_members": missing_active,
        "missing_observed_members": missing_observed,
        "unexpected_members": unexpected,
        "model_mismatches": model_mismatches,
        "exact_duplicate_direction_text_groups": duplicate_text,
        "direction_text_assessment": "EXACT_DUPLICATES_ONLY_SEMANTIC_DISTINCTNESS_NOT_ASSESSED",
        "members": members,
        "board_roots": "NOT_RETURNED_BY_BOARD_ACTUAL_FILE_ROOTS_CHECKED_AGAINST_ASSIGNMENT_PATTERN",
        "normalization": "NOT_PERFORMED",
        "mathematical_assessment": "NOT_PERFORMED",
        "promotion_authority": "NONE",
    }


def _model_counts(rows: list[dict[str, Any]]) -> dict[str, int]:
    counts: dict[str, int] = {}
    for row in rows:
        counts[row["model"]] = counts.get(row["model"], 0) + 1
    return dict(sorted(counts.items()))


def check() -> dict[str, Any]:
    records = load_chronology()
    if not records:
        raise mon.CustodyError("empty chronology")
    latest = dict(records[-1])
    actual, requested = _actual_and_requested()
    result = reconcile(latest, actual, requested)
    result["chronology_records"] = len(records)
    result["latest_event"] = latest["event"]
    result["latest_utc_sample"] = latest["utc_sample"]
    result["latest_raw_snapshot"] = latest["raw_snapshot"]
    result["latest_raw_sha256"] = latest["raw_sha256"]
    mon._atomic_write(RECONCILIATION, mon._json_bytes(result))
    return result


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="action", required=True)
    sub.add_parser("build-initial", help="build the four-record initial chronology once")
    append = sub.add_parser("append", help="append one retained raw board snapshot")
    append.add_argument("raw_relative")
    append.add_argument("event")
    append.add_argument("utc_sample", help="UTC sample or NOT_SAMPLED")
    append.add_argument("sample_relation")
    append.add_argument("--derivation", default="MANUALLY_RETAINED_BOARD_RETURN_NOT_HOST_BYTE_PROOF")
    sub.add_parser("check", help="reconcile latest board bytes with actual launch files")
    args = parser.parse_args()
    try:
        if args.action == "build-initial":
            build_initial_chronology()
            result = {"status": "PASS", "records": 4}
        elif args.action == "append":
            utc = None if args.utc_sample == "NOT_SAMPLED" else args.utc_sample
            append_raw(args.raw_relative, args.event, utc, args.sample_relation, args.derivation)
            result = {"status": "PASS", "appended": args.raw_relative}
        else:
            result = check()
        print(json.dumps(result, indent=2, sort_keys=True, ensure_ascii=False))
        return 0 if result.get("status") in (
            "PASS", "PARTIAL_REGISTRATION", "COMPLETE_ACTIVE_IDENTITY_MATCH",
            "COMPLETE_REGISTRATION_WITH_NONACTIVE_DIRECTIONS",
        ) else 1
    except Exception as exc:
        print(f"ROSTER_CUSTODY_FAIL: {exc}", file=os.sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
