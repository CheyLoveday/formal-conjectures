#!/usr/bin/env python3
"""Strict v2 lead-side preflight and evidence logging for the v1 adapter.

This layer never starts/stops agents, writes a SnakeMath journal, creates an
admission, or executes a command found in a verification manifest. The legacy
adapter remains available for its original serialization behavior.
"""

from __future__ import annotations

import argparse
import json
import os
import subprocess
import tempfile
import time
from pathlib import Path, PurePosixPath
from typing import Any, Callable

import jsonschema

import adapter as v1
from snakemath import application as app, rounds
from snakemath.core.wire import decode, encode, sha256
from snakemath.packet import portable, publish_new, read_local

HERE = Path(__file__).resolve().parent


def _schema(name: str) -> dict[str, Any]:
    with (HERE / name).open(encoding="utf-8") as stream:
        return json.load(stream)


LAUNCH_SCHEMA = _schema("launch-v2.schema.json")
RECEIPT_SCHEMA = _schema("normalization-receipt-v2.schema.json")
MANIFEST_SCHEMA = _schema("verification-manifest-v2.schema.json")
EVENT_SCHEMA = _schema("gate-event-v2.schema.json")
MAX_SOURCE_BYTES = 65_536
MAX_ARTIFACTS = 16
MAX_ARTIFACT_BYTES = 65_536
MAX_AGGREGATE_ARTIFACT_BYTES = 131_072
MAX_RETURN_BYTES = 262_144
MAX_BRIEF_BYTES = 262_144
MAX_DETAIL_BYTES = 4_096


def read_document(path: Path, schema: dict[str, Any] | None = None) -> Any:
    value = decode(read_local(path.parent.resolve(strict=True), path.name))
    if schema is not None:
        jsonschema.validate(value, schema)
    return value


def _publish(path: Path, value: Any) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    publish_new(path, encode(value))


def _publish_text(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    publish_new(path, text.encode("utf-8"))


def _assignment(schedule: dict[str, Any], attempt: str) -> dict[str, Any]:
    matches = [a for a in schedule["assignments"] if a["attempt"] == attempt]
    if len(matches) != 1:
        raise ValueError("roster does not select exactly one scheduled attempt")
    return matches[0]


def _current_mode(
    schedule: dict[str, Any],
    persisted_plan: dict[str, Any],
    current_plan: dict[str, Any],
    returned: dict[str, Any] | None = None,
    review: dict[str, Any] | None = None,
    current_records: list[dict[str, Any]] | None = None,
) -> str:
    if schedule["source_plan_sha256"] != sha256(encode(persisted_plan)):
        raise ValueError("persisted plan does not match the schedule hash")
    schedule["checkpoint_sha256"] == persisted_plan["checkpoint_sha256"] or _fail(
        "schedule and persisted plan checkpoints differ"
    )
    if sha256(encode(current_plan)) == sha256(encode(persisted_plan)):
        return "CURRENT"
    if returned is None or review is None or current_records is None:
        raise ValueError("current plan is stale; reconcile or resume, do not relaunch")
    attempt = returned["attempt"]
    retained = [row for row in current_records if row.get("attempt") == attempt and row.get("action") == "retained"]
    terminal = [
        row
        for row in current_records
        if row.get("attempt") == attempt and row.get("action") in ("qualified", "failed")
    ]
    if len(retained) != 1 or len(terminal) != 1:
        raise ValueError("same attempt has changed or incomplete recorded phases")
    if encode(retained[0]["return"]) != encode(returned):
        raise ValueError("same attempt has different recorded return bytes")
    if encode(terminal[0]["review"]) != encode(review):
        raise ValueError("same attempt has different recorded review bytes")
    if (terminal[0]["action"] == "qualified") != (review["decision"] == "QUALIFIED"):
        raise ValueError("recorded terminal phase differs from the review decision")
    return "IDEMPOTENT_RECORDED"


def _fail(message: str) -> None:
    raise ValueError(message)


def _launch_context(
    schedule: dict[str, Any], roster: dict[str, Any], current_plan: dict[str, Any]
) -> str:
    return sha256(
        encode(
            {
                "schema": "snakemath-ultramath/launch-context-v2",
                "schedule_sha256": sha256(encode(schedule)),
                "roster_sha256": sha256(encode(roster)),
                "current_plan_sha256": sha256(encode(current_plan)),
            }
        )
    )


def requested_launch_preflight(
    schedule: dict[str, Any],
    requested_roster: dict[str, Any],
    persisted_plan: dict[str, Any],
    current_plan: dict[str, Any],
    *,
    authority: Path | None = None,
) -> str:
    """Check a proposed launch before any actual roster/host receipt exists."""
    jsonschema.validate(schedule, v1.SCHEDULE_SCHEMA)
    required = {
        "schema", "schedule_sha256", "attempt", "active_member_cap",
        "externally_active_members", "external_allocations", "launches",
    }
    if set(requested_roster) != required:
        raise ValueError("requested roster has missing or unknown top-level fields")
    if requested_roster["schema"] != "snakemath-ultramath/launch-roster-v2":
        raise ValueError("unsupported launch-roster schema")
    assignment = _assignment(schedule, requested_roster["attempt"])
    if requested_roster["schedule_sha256"] != sha256(encode(schedule)):
        raise ValueError("requested roster schedule hash differs")
    for field in ("active_member_cap", "externally_active_members"):
        if requested_roster[field] != schedule["limits"][field]:
            raise ValueError(f"requested roster {field} differs from approved schedule")
    for key in ("active_member_cap", "externally_active_members"):
        if type(requested_roster[key]) is not int or requested_roster[key] < 0:
            raise ValueError("requested member count must be a nonnegative integer")
    external = requested_roster["external_allocations"]
    for allocation in external:
        jsonschema.validate(
            allocation,
            {"$defs": LAUNCH_SCHEMA["$defs"], **LAUNCH_SCHEMA["$defs"]["external"]},
        )
        if allocation["liveness"] == "UNKNOWN":
            raise ValueError("unknown external allocation liveness requires reconciliation")
        if allocation["attempt"] == requested_roster["attempt"]:
            raise ValueError("active duplicate already exists for this attempt")
    if sum(item["members"] for item in external) != requested_roster["externally_active_members"]:
        raise ValueError("externally active count differs from the external roster")
    roles: set[str] = set()
    requested_members = requested_roster["externally_active_members"]
    for launch in requested_roster["launches"]:
        if set(launch) != {"role", "requested"}:
            raise ValueError("requested-only launch must contain exactly role and requested limits")
        jsonschema.validate(
            launch["requested"],
            {
                "$defs": LAUNCH_SCHEMA["$defs"],
                **LAUNCH_SCHEMA["$defs"]["launch"]["properties"]["requested"],
            },
        )
        role = launch["role"]
        if role not in ("primary", "shadow", "monitor"):
            raise ValueError("unknown launch role")
        if role in roles:
            raise ValueError(f"duplicate requested {role} launch")
        roles.add(role)
        if role == "primary":
            for field in ("members", "minutes", "member_steps"):
                if launch["requested"][field] != assignment[field]:
                    raise ValueError(f"requested primary {field} differs from schedule")
        requested_members += launch["requested"]["members"]
    if "primary" not in roles:
        raise ValueError("requested launch has no primary cohort")
    if requested_members > requested_roster["active_member_cap"]:
        raise ValueError("requested ensemble exceeds its active member cap")
    current_plan, _ = authority_current_state(schedule, current_plan, authority, None)
    if _current_mode(schedule, persisted_plan, current_plan) != "CURRENT":
        raise ValueError("requested launch requires unchanged current plan")
    return _launch_context(schedule, requested_roster, current_plan)


def reconcile_launch(
    schedule: dict[str, Any], roster: dict[str, Any]
) -> dict[str, Any]:
    jsonschema.validate(schedule, v1.SCHEDULE_SCHEMA)
    jsonschema.validate(roster, LAUNCH_SCHEMA)
    assignment = _assignment(schedule, roster["attempt"])
    if roster["schedule_sha256"] != sha256(encode(schedule)):
        raise ValueError("roster schedule hash differs from actual schedule")
    for field in ("active_member_cap", "externally_active_members"):
        if roster[field] != schedule["limits"][field]:
            raise ValueError(f"roster {field} differs from the approved schedule")
    external = roster["external_allocations"]
    if sum(item["members"] for item in external) != roster["externally_active_members"]:
        raise ValueError("externally active count differs from the actual external roster")
    for allocation in external:
        if allocation["liveness"] == "UNKNOWN":
            raise ValueError("unknown external allocation liveness requires reconciliation")
        if allocation["attempt"] == roster["attempt"]:
            raise ValueError("undeclared active cohort for this attempt")
    actual_total = roster["externally_active_members"]
    seen_roles: set[str] = set()
    seen_identities: set[tuple[str, str]] = set()
    seen_roots: set[str] = set()
    selected: dict[str, Any] = {}
    for launch in roster["launches"]:
        role = launch["role"]
        if role in seen_roles:
            raise ValueError(f"duplicate {role} launch for one attempt")
        seen_roles.add(role)
        requested = launch["requested"]
        actual = launch["actual"]
        for field in ("members", "minutes", "member_steps", "model"):
            if requested[field] != actual[field]:
                raise ValueError(
                    f"actual {field} {actual[field]!r} differs from requested {requested[field]!r}"
                )
        if len(actual["members_detail"]) != actual["members"]:
            raise ValueError("actual member count differs from roster entries")
        if role == "primary":
            for field in ("members", "minutes", "member_steps"):
                if actual[field] != assignment[field]:
                    raise ValueError(f"actual primary {field} differs from schedule")
            selected = launch
        actual_total += actual["members"]
        for member in actual["members_detail"]:
            identity = (actual["swarm"], member["member"])
            if identity in seen_identities:
                raise ValueError("duplicate swarm/member identity")
            seen_identities.add(identity)
            root = member["artifact_root"]
            expected = PurePosixPath(".ultramath") / actual["swarm"] / member["member"]
            if PurePosixPath(root) != expected or PurePosixPath(root).as_posix() != root:
                raise ValueError("member root is not the exact assigned .ultramath path")
            if root in seen_roots:
                raise ValueError("duplicate member artifact root")
            seen_roots.add(root)
    if not selected:
        raise ValueError("ensemble has no primary launch")
    if actual_total > roster["active_member_cap"]:
        raise ValueError("active ensemble exceeds the member cap")
    return {"assignment": assignment, "primary": selected, "actual_active_members": actual_total}


def authority_current_state(
    schedule: dict[str, Any],
    current_plan: dict[str, Any],
    authority: Path | None,
    supplied_records: list[dict[str, Any]] | None,
) -> tuple[dict[str, Any], list[dict[str, Any]] | None]:
    """Prefer a fresh read of SnakeMath's real authority for operational gates."""
    if authority is None:
        return current_plan, supplied_records
    campaign = app.load_campaign(Path(schedule["mathfile"]))
    if campaign.identity != schedule["campaign_sha256"]:
        raise ValueError("campaign differs from the schedule identity")
    state = rounds.journal(campaign, rounds.authority_path(campaign, authority))
    fresh = rounds.planned(campaign, state)
    if sha256(encode(fresh)) != sha256(encode(current_plan)):
        raise ValueError("current plan differs from a fresh authority read")
    actual_records = list(state.records)
    if supplied_records is not None and encode(supplied_records) != encode(actual_records):
        raise ValueError("supplied records differ from the current authority history")
    return fresh, actual_records


def launch_preflight(
    schedule: dict[str, Any],
    roster: dict[str, Any],
    persisted_plan: dict[str, Any],
    current_plan: dict[str, Any],
    *,
    authority: Path | None = None,
) -> str:
    reconcile_launch(schedule, roster)
    current_plan, _ = authority_current_state(schedule, current_plan, authority, None)
    if _current_mode(schedule, persisted_plan, current_plan) != "CURRENT":
        raise ValueError("launch requires unchanged current plan")
    return _launch_context(schedule, roster, current_plan)


def make_safe_brief(schedule: dict[str, Any], card_id: str) -> str:
    text = v1.make_brief(
        schedule,
        card_id,
        escape_sources=True,
        max_input_bytes=MAX_SOURCE_BYTES,
        max_input_count=MAX_ARTIFACTS,
    )
    if len(text.encode("utf-8")) > MAX_BRIEF_BYTES:
        raise ValueError("safe brief exceeds the selected output-byte limit")
    return text


def _reject_path_aliases(path: Path) -> None:
    if path.is_symlink() or any(parent.is_symlink() for parent in path.parents):
        raise ValueError("evidence paths must not contain symlink aliases")


def _canonical_member_root(project_root: Path, relative: str) -> Path:
    lexical = project_root.joinpath(*PurePosixPath(relative).parts)
    _reject_path_aliases(lexical)
    path = lexical.resolve(strict=True)
    if not path.is_dir():
        raise ValueError("member root is not a real directory")
    return path


def _bounded_member_inputs(root: Path, rows: list[dict[str, Any]]) -> int:
    if len(rows) > MAX_ARTIFACTS:
        raise ValueError("member artifact count exceeds the v2 limit")
    total = 0
    for row in rows:
        relative = portable(row["path"])
        metadata = root.joinpath(*PurePosixPath(relative).parts).lstat()
        if metadata.st_size > MAX_ARTIFACT_BYTES:
            raise ValueError("member artifact exceeds the per-file byte limit")
        raw = read_local(root, relative)
        if len(raw) != metadata.st_size:
            raise ValueError("member artifact changed while being measured")
        raw.decode("utf-8", "strict")
        total += len(raw)
        if total > MAX_AGGREGATE_ARTIFACT_BYTES:
            raise ValueError("member artifacts exceed the aggregate byte limit")
    return total


def normalize_strict(
    schedule: dict[str, Any],
    roster: dict[str, Any],
    persisted_plan: dict[str, Any],
    current_plan: dict[str, Any],
    report: dict[str, Any],
    artifact_root: Path,
    raw_report_path: Path,
    observed_at_ms: int,
    lead_artifacts: list[str],
    current_records: list[dict[str, Any]] | None = None,
    *,
    authority: Path | None = None,
) -> tuple[dict[str, Any], dict[str, Any]]:
    reconciled = reconcile_launch(schedule, roster)
    current_plan, current_records = authority_current_state(
        schedule, current_plan, authority, current_records
    )
    _current_mode(
        schedule,
        persisted_plan,
        current_plan,
        current_records=current_records,
    )
    primary = reconciled["primary"]
    actual = primary["actual"]
    matching = [
        m
        for m in actual["members_detail"]
        if actual["swarm"] == report["swarm"]
        and m["member"] == report["member"]
        and m["direction"] == report["direction"]
    ]
    if len(matching) != 1:
        raise ValueError("report does not match actual primary swarm/member/direction")
    member = matching[0]
    if report["model"] != actual["model"]:
        raise ValueError("report model differs from the actual roster")
    expected_root = _canonical_member_root(Path.cwd(), member["artifact_root"])
    _reject_path_aliases(artifact_root)
    selected_root = artifact_root.resolve(strict=True)
    if selected_root != expected_root:
        raise ValueError("artifact root differs from the reporting member's actual root")
    _reject_path_aliases(raw_report_path)
    raw_resolved = raw_report_path.resolve(strict=True)
    if raw_resolved.is_relative_to(selected_root):
        raise ValueError("raw report snapshot must be outside the member-controlled root")
    if not raw_resolved.is_file() or raw_resolved.is_symlink():
        raise ValueError("raw report snapshot must be a regular non-symlink file")
    raw = raw_resolved.read_bytes()
    if len(raw) > MAX_ARTIFACT_BYTES:
        raise ValueError("raw report exceeds the v2 byte limit")
    aggregate = _bounded_member_inputs(selected_root, report["artifacts"])
    if observed_at_ms < actual["started_at_ms"]:
        raise ValueError("observation predates the actual primary start")
    wall_ms = observed_at_ms - actual["started_at_ms"]
    for spec in lead_artifacts:
        if "=" not in spec:
            raise ValueError("lead artifacts use NAME=PATH")
        filename = spec.split("=", 1)[1]
        path = Path(filename)
        if not path.is_file() or path.is_symlink():
            raise ValueError("lead artifact must be a regular non-symlink file")
        if path.stat().st_size > MAX_ARTIFACT_BYTES:
            raise ValueError("lead artifact exceeds the v2 byte limit")
        aggregate += path.stat().st_size
    if aggregate > MAX_AGGREGATE_ARTIFACT_BYTES:
        raise ValueError("return evidence exceeds the aggregate artifact-byte limit")

    returned = v1.normalize_report(
        schedule,
        reconciled["assignment"]["card_id"],
        report,
        selected_root,
        wall_ms,
        lead_artifacts,
    )
    return_bytes = encode(returned)
    if len(return_bytes) > MAX_RETURN_BYTES:
        raise ValueError("canonical return exceeds the v2 byte limit")
    receipt = {
        "schema": "snakemath-ultramath/normalization-receipt-v2",
        "schedule_sha256": sha256(encode(schedule)),
        "roster_sha256": sha256(encode(roster)),
        "launch_context_sha256": _launch_context(schedule, roster, current_plan),
        "persisted_plan_sha256": sha256(encode(persisted_plan)),
        "current_plan_sha256": sha256(encode(current_plan)),
        "raw_report_sha256": sha256(raw),
        "candidate": {
            "swarm": actual["swarm"],
            "member": member["member"],
            "direction": member["direction"],
            "artifact_root": member["artifact_root"],
        },
        "started_at_ms": actual["started_at_ms"],
        "observed_at_ms": observed_at_ms,
        "wall_ms": wall_ms,
        "return_sha256": sha256(return_bytes),
    }
    jsonschema.validate(receipt, RECEIPT_SCHEMA)
    return returned, receipt


def _roster_reviewer(roster: dict[str, Any], reviewer: dict[str, Any]) -> str:
    identity = reviewer["identity"]
    if reviewer["role"] == "lead":
        if "swarm" in reviewer or "member" in reviewer:
            raise ValueError("lead reviewer must not claim member identity")
        return identity
    if "swarm" not in reviewer or "member" not in reviewer:
        raise ValueError("shadow reviewer needs actual swarm and member IDs")
    for launch in roster["launches"]:
        if launch["role"] != "shadow" or launch["actual"]["swarm"] != reviewer["swarm"]:
            continue
        if launch["actual"]["model"] and any(
            m["member"] == reviewer["member"] for m in launch["actual"]["members_detail"]
        ):
            return identity
    raise ValueError("reviewer is not in the actual accepted-shadow roster")
    return identity


def review_strict(
    returned: dict[str, Any],
    receipt: dict[str, Any],
    roster: dict[str, Any],
    manifest_path: Path,
    trusted_root: Path,
) -> dict[str, Any]:
    jsonschema.validate(receipt, RECEIPT_SCHEMA)
    if returned["kind"] not in ("proof_candidate", "counterexample"):
        raise ValueError("bounded v2 qualification supports only proof and counterexample returns")
    if receipt["return_sha256"] != sha256(encode(returned)):
        raise ValueError("normalization receipt selects different return bytes")
    if receipt["roster_sha256"] != sha256(encode(roster)):
        raise ValueError("normalization receipt selects a different roster")
    trusted_root = trusted_root.resolve(strict=True)
    manifest_path = manifest_path.resolve(strict=True)
    if not manifest_path.is_relative_to(trusted_root):
        raise ValueError("verification manifest must be inside the lead-selected trusted root")
    candidate_root = _canonical_member_root(
        Path.cwd(), receipt["candidate"]["artifact_root"]
    )
    if trusted_root == candidate_root or trusted_root.is_relative_to(candidate_root):
        raise ValueError("Verification manifest cannot be inside the candidate member root")
    manifest = read_document(manifest_path, MANIFEST_SCHEMA)
    if manifest["return_sha256"] != receipt["return_sha256"]:
        raise ValueError("verification manifest selects a different return hash")
    for field in ("swarm", "member", "direction"):
        if manifest["candidate"][field] != receipt["candidate"][field]:
            raise ValueError("verification manifest candidate differs from receipt")
    reviewer_identity = _roster_reviewer(roster, manifest["reviewer"])
    candidate_identity = f"{manifest['candidate']['swarm']}/{manifest['candidate']['member']}"
    if reviewer_identity == candidate_identity or (
        manifest["reviewer"]["role"] == "shadow"
        and manifest["reviewer"].get("swarm") == manifest["candidate"]["swarm"]
        and manifest["reviewer"].get("member") == manifest["candidate"]["member"]
    ):
        raise ValueError("reviewer must not be the candidate author")
    if not manifest["reviewer"]["independence_basis"].strip():
        raise ValueError("reviewer independence basis is required")

    returned_derivations = [app.parse_derivation(row).identity for row in returned.get("derivations", [])]
    if returned["kind"] == "proof_candidate" and not returned_derivations:
        raise ValueError("proof candidate needs a derivation to qualify")
    covered: set[str] = set()
    successful_kinds: set[str] = set()
    seen_checks: set[str] = set()
    for check in manifest["checks"]:
        if check["id"] in seen_checks:
            raise ValueError("duplicate verification check identity")
        seen_checks.add(check["id"])
        if check["outcome"] != "PASS" or check["exit_code"] != 0:
            raise ValueError("all required manifest checks must have a completed zero-exit PASS")
        artifact = check["target"]["artifact"]
        if artifact not in returned["artifacts"]:
            raise ValueError("verification check targets a missing returned artifact")
        actual_hash = sha256(returned["artifacts"][artifact].encode("utf-8"))
        if actual_hash != check["target"]["sha256"]:
            raise ValueError("verification check is stale for the returned artifact bytes")
        for label in ("stdout", "stderr"):
            raw = read_local(trusted_root, check[label]["path"])
            if sha256(raw) != check[label]["sha256"]:
                raise ValueError(f"verification {label} log hash differs")
        if set(check["derivation_ids"]) - set(returned_derivations):
            raise ValueError("verification check cites an unknown derivation")
        covered.update(check["derivation_ids"])
        successful_kinds.add(check["kind"])
    if covered != set(returned_derivations):
        raise ValueError("verification checks do not cover exactly every return derivation")
    if returned["kind"] == "proof_candidate" and not successful_kinds & {"compile", "exact_replay"}:
        raise ValueError("proof qualification needs an actual compile or exact replay")
    if returned["kind"] == "counterexample" and not successful_kinds & {"witness_check", "compile", "exact_replay"}:
        raise ValueError("counterexample qualification needs an actual witness check")
    manifest_hash = sha256(encode(manifest))
    return {
        "return_sha256": receipt["return_sha256"],
        "decision": "QUALIFIED",
        "basis": "INDEPENDENT_CHECK",
        "reviewer": reviewer_identity,
        "findings": f"v2 verification manifest sha256={manifest_hash}; checks={sorted(seen_checks)}; scope={len(covered)} derivations",
        "derivations": returned_derivations,
    }


def ingestion_preflight(
    schedule: dict[str, Any],
    persisted_plan: dict[str, Any],
    current_plan: dict[str, Any],
    returned: dict[str, Any],
    review: dict[str, Any],
    receipt: dict[str, Any],
    roster: dict[str, Any],
    manifest_path: Path,
    trusted_root: Path,
    current_records: list[dict[str, Any]] | None = None,
    *,
    authority: Path | None = None,
) -> str:
    expected_review = review_strict(returned, receipt, roster, manifest_path, trusted_root)
    if encode(expected_review) != encode(review):
        raise ValueError("review was not produced by this strict v2 evidence chain")
    if review["return_sha256"] != sha256(encode(returned)):
        raise ValueError("review selects different return bytes")
    current_plan, current_records = authority_current_state(
        schedule, current_plan, authority, current_records
    )
    return _current_mode(
        schedule,
        persisted_plan,
        current_plan,
        returned,
        review,
        current_records,
    )


class GateLog:
    """Append-only canonical event log with a separately persisted lead head."""

    def __init__(self, path: Path, head_path: Path, *, actor: str = "lead") -> None:
        self.path = path
        self.head_path = head_path
        self.actor = actor

    def verify(
        self, expected_head: dict[str, Any] | None = None
    ) -> list[dict[str, Any]]:
        if not self.path.exists() and not self.head_path.exists() and expected_head is None:
            return []
        if not self.path.is_file():
            raise ValueError("gate log is unavailable while a gate head exists")
        raw = self.path.read_bytes()
        if expected_head is None:
            if not self.head_path.is_file():
                raise ValueError("gate log and separately retained head must both exist")
            supplied_head = decode(self.head_path.read_bytes())
        else:
            supplied_head = expected_head
        if supplied_head.get("schema") != "snakemath-ultramath/gate-head-v2":
            raise ValueError("unknown gate-head schema")
        if sha256(raw) != supplied_head.get("log_sha256"):
            raise ValueError("gate log differs from separately retained head")
        events: list[dict[str, Any]] = []
        previous_hash: str | None = None
        for line in raw.splitlines():
            event = decode(line)
            jsonschema.validate(event, EVENT_SCHEMA)
            if "command" in event:
                for label in ("stdout", "stderr"):
                    log_name = event["command"][label + "_path"]
                    log_bytes = read_local(self.path.parent, log_name)
                    if sha256(log_bytes) != event["command"][label + "_sha256"]:
                        raise ValueError(f"command {label} bytes differ from event hash")
            expected_sequence = len(events) + 1
            if event["sequence"] != expected_sequence or event["previous_event_hash"] != previous_hash:
                raise ValueError("gate event sequence/predecessor mismatch")
            content = {k: v for k, v in event.items() if k != "event_hash"}
            if event["event_hash"] != sha256(encode(content)):
                raise ValueError("gate event hash differs")
            events.append(event)
            previous_hash = event["event_hash"]
        if supplied_head.get("sequence") != len(events):
            raise ValueError("separately retained head sequence differs")
        if supplied_head.get("event_hash") != previous_hash:
            raise ValueError("separately retained terminal event hash differs")
        return events

    def append(
        self,
        event_type: str,
        state: str,
        attempt: str,
        context_sha256: str,
        detail: dict[str, Any],
        *,
        source: str = "lead_observed",
        at_ms: int | None = None,
        command: dict[str, Any] | None = None,
    ) -> str:
        events = self.verify()
        previous_hash = events[-1]["event_hash"] if events else None
        if len(encode(detail)) > MAX_DETAIL_BYTES:
            raise ValueError("gate event detail exceeds the byte limit")
        content = {
            "schema": "snakemath-ultramath/gate-event-v2",
            "sequence": len(events) + 1,
            "previous_event_hash": previous_hash,
            "event_type": event_type,
            "state": state,
            "source": source,
            "actor": self.actor,
            "attempt": attempt,
            "context_sha256": context_sha256,
            "at_ms": int(time.time() * 1000) if at_ms is None else at_ms,
            "detail": detail,
            "event_hash": "",
        }
        if command is not None:
            content["command"] = command
        content["event_hash"] = "0" * 63 + "1"
        content["event_hash"] = sha256(
            encode({key: value for key, value in content.items() if key != "event_hash"})
        )
        jsonschema.validate(content, EVENT_SCHEMA)
        encoded = encode(content)
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self.head_path.parent.mkdir(parents=True, exist_ok=True)
        descriptor = os.open(self.path, os.O_WRONLY | os.O_APPEND | os.O_CREAT, 0o600)
        try:
            os.write(descriptor, encoded)
            os.fsync(descriptor)
        finally:
            os.close(descriptor)
        updated = self.path.read_bytes()
        head = {
            "schema": "snakemath-ultramath/gate-head-v2",
            "sequence": content["sequence"],
            "event_hash": content["event_hash"],
            "log_sha256": sha256(updated),
        }
        fd, temporary = tempfile.mkstemp(dir=self.head_path.parent, prefix=".gate-head-")
        try:
            with os.fdopen(fd, "wb") as stream:
                stream.write(encode(head))
                stream.flush()
                os.fsync(stream.fileno())
            os.replace(temporary, self.head_path)
        finally:
            if os.path.exists(temporary):
                os.unlink(temporary)
        self.verify()
        return content["event_hash"]

    def require_gate(
        self, event_type: str, state: str, attempt: str, context_sha256: str
    ) -> dict[str, Any]:
        matches = [
            event
            for event in self.verify()
            if event["event_type"] == event_type
            and event["attempt"] == attempt
            and event["context_sha256"] == context_sha256
        ]
        if not matches:
            raise ValueError(f"required gate is absent: {event_type}")
        if matches[-1]["state"] == state:
            return matches[-1]
        raise ValueError(f"latest matching gate is not {state}: {event_type}")


def run_and_log(
    log: GateLog,
    event_type: str,
    attempt: str,
    context_sha256: str,
    argv: list[str],
    *,
    cwd: Path | None = None,
    expected_exit_code: int = 0,
    detail: dict[str, Any] | None = None,
) -> subprocess.CompletedProcess[bytes]:
    if event_type == "APPLY":
        log.require_gate("DRY_RUN", "VERIFIED", attempt, context_sha256)
    elif event_type == "DRY_RUN":
        log.require_gate("PREFLIGHT", "VERIFIED", attempt, context_sha256)
    completed = subprocess.run(argv, cwd=cwd, capture_output=True)
    sequence = len(log.verify()) + 1
    stem = log.path.stem
    filenames = {
        label: f"{stem}-{sequence:06d}.{label}" for label in ("stdout", "stderr")
    }
    log.path.parent.mkdir(parents=True, exist_ok=True)
    for label, payload in (("stdout", completed.stdout), ("stderr", completed.stderr)):
        publish_new(log.path.parent / filenames[label], payload)
    command = {
        "argv": argv,
        "cwd": str((cwd or Path.cwd()).resolve()),
        "exit_code": completed.returncode,
        "stdout_path": filenames["stdout"],
        "stderr_path": filenames["stderr"],
        "stdout_sha256": sha256(completed.stdout),
        "stderr_sha256": sha256(completed.stderr),
    }
    context = dict(detail or {})
    context.update({"returncode": completed.returncode})
    log.append(
        event_type,
        "VERIFIED" if completed.returncode == expected_exit_code else "FAILED",
        attempt,
        context_sha256,
        context,
        command=command,
    )
    if completed.returncode != expected_exit_code:
        raise subprocess.CalledProcessError(
            completed.returncode, argv, completed.stdout, completed.stderr
        )
    return completed


def _denial_detail(error: Exception) -> dict[str, Any]:
    raw = str(error).encode("utf-8", "replace")
    truncated = len(raw) > 2048
    text = (raw[:2048].decode("utf-8", "replace") + "…[truncated]") if truncated else str(error)
    return {"error": text, "error_type": type(error).__name__, "error_truncated": truncated}


def guarded(
    log: GateLog,
    event_type: str,
    attempt: str,
    context_sha256: str,
    operation: Callable[[], tuple[Any, dict[str, Any]]],
) -> Any:
    """Record successful or denied adapter operations, never host-complete coverage."""
    try:
        result, detail = operation()
    except Exception as exc:
        log.append(event_type, "DENIED", attempt, context_sha256, _denial_detail(exc))
        raise
    log.append(event_type, "VERIFIED", attempt, context_sha256, detail)
    return result


def _fallback_context(schedule: dict[str, Any], roster: dict[str, Any], plan: dict[str, Any]) -> str:
    try:
        return _launch_context(schedule, roster, plan)
    except Exception:
        return sha256(encode({"schedule": schedule, "attempt": roster.get("attempt", "unknown")}))


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)

    def log_args(command: argparse.ArgumentParser) -> None:
        command.add_argument("--log", type=Path, required=True)
        command.add_argument("--head", type=Path, required=True)

    launch_cmd = commands.add_parser("launch-check", help="reconcile explicit launch limits and current plan")
    launch_cmd.add_argument("--schedule", type=Path, required=True)
    launch_cmd.add_argument("--roster", type=Path, required=True)
    launch_cmd.add_argument("--persisted-plan", type=Path, required=True)
    launch_cmd.add_argument("--current-plan", type=Path, required=True)
    launch_cmd.add_argument("--requested-only", action="store_true")
    launch_cmd.add_argument("--authority", type=Path, required=True)
    log_args(launch_cmd)

    brief_cmd = commands.add_parser("safe-brief", help="render bounded instruction-safe source inputs")
    brief_cmd.add_argument("--schedule", type=Path, required=True)
    brief_cmd.add_argument("--card-id", required=True)
    brief_cmd.add_argument("--output", type=Path, required=True)
    log_args(brief_cmd)

    normalize_cmd = commands.add_parser("normalize", help="strictly bind and normalize one candidate")
    for name in ("schedule", "roster", "persisted-plan", "current-plan", "report", "artifact-root", "raw-report", "output", "receipt"):
        normalize_cmd.add_argument("--" + name, type=Path, required=True)
    normalize_cmd.add_argument("--observed-at-ms", type=int, required=True)
    normalize_cmd.add_argument("--authority", type=Path, required=True)
    normalize_cmd.add_argument("--lead-artifact", action="append", default=[])
    log_args(normalize_cmd)

    review_cmd = commands.add_parser("review", help="require v2 non-author verification evidence")
    for name in ("submission", "receipt", "roster", "manifest", "trusted-root", "output"):
        review_cmd.add_argument("--" + name, type=Path, required=True)
    log_args(review_cmd)

    preflight_cmd = commands.add_parser("preflight", help="recheck freshness and strict evidence before ingestion")
    for name in ("schedule", "persisted-plan", "current-plan", "submission", "review", "receipt", "roster", "manifest", "trusted-root"):
        preflight_cmd.add_argument("--" + name, type=Path, required=True)
    preflight_cmd.add_argument("--current-records", type=Path)
    preflight_cmd.add_argument("--authority", type=Path, required=True)
    log_args(preflight_cmd)

    verify_cmd = commands.add_parser("verify-log", help="verify event chain and separately retained head")
    verify_cmd.add_argument("--log", type=Path, required=True)
    verify_cmd.add_argument("--head", type=Path, required=True)

    args = parser.parse_args(argv)
    log = GateLog(args.log, args.head)
    if args.command == "verify-log":
        events = log.verify()
        print(encode({"schema": "snakemath-ultramath/log-result-v2", "events": len(events)}).decode("ascii"), end="")
        return 0

    attempt = "unknown"
    context = sha256(b"v2-context-fallback")
    event_for_command = {
        "launch-check": "LAUNCH",
        "safe-brief": "BRIEF",
        "normalize": "NORMALIZE",
        "review": "REVIEW",
        "preflight": "PREFLIGHT",
    }[args.command]
    roster = receipt = submission = None
    try:
        schedule = read_document(args.schedule) if hasattr(args, "schedule") else None
        if args.command in ("launch-check", "normalize", "preflight", "review"):
            roster = read_document(args.roster)
        if args.command in ("launch-check", "normalize", "preflight"):
            attempt = roster["attempt"]
        if args.command in ("review", "preflight"):
            receipt = read_document(args.receipt)
            submission = read_document(args.submission)
            attempt = submission["attempt"]
        if schedule is not None and args.command in ("launch-check", "normalize", "preflight"):
            context = _fallback_context(schedule, roster, read_document(args.current_plan))
        if receipt is not None:
            context = receipt["launch_context_sha256"]
    except Exception as exc:
        log.append(
            event_for_command,
            "DENIED",
            attempt,
            context,
            _denial_detail(exc),
        )
        raise
    if args.command == "launch-check":
        launch_check = requested_launch_preflight if args.requested_only else launch_preflight
        operation = lambda: (
            {"context_sha256": launch_check(schedule, roster, read_document(args.persisted_plan), read_document(args.current_plan), authority=args.authority)},
            {"requested_only": args.requested_only, "roster_sha256": sha256(encode(roster))},
        )
        result = guarded(log, "LAUNCH", attempt, context, operation)
    elif args.command == "safe-brief":
        attempt = next((a["attempt"] for a in schedule["assignments"] if a["card_id"] == args.card_id), args.card_id)
        context = sha256(encode(schedule))
        def brief_operation() -> tuple[Any, dict[str, Any]]:
            text = make_safe_brief(schedule, args.card_id)
            _publish_text(args.output, text)
            return text, {"brief_sha256": sha256(text.encode("utf-8")), "bytes": len(text.encode("utf-8"))}
        result = guarded(log, "BRIEF", attempt, context, brief_operation)
    elif args.command == "normalize":
        def normalize_operation() -> tuple[Any, dict[str, Any]]:
            returned, receipt = normalize_strict(
                schedule,
                roster,
                read_document(args.persisted_plan),
                read_document(args.current_plan),
                read_document(args.report),
                args.artifact_root,
                args.raw_report,
                args.observed_at_ms,
                args.lead_artifact,
                authority=args.authority,
            )
            _publish(args.output, returned)
            _publish(args.receipt, receipt)
            context = receipt["launch_context_sha256"]
            return {"return_sha256": receipt["return_sha256"], "launch_context_sha256": context}, {"receipt_sha256": sha256(encode(receipt))}
        result = guarded(log, "NORMALIZE", attempt, context, normalize_operation)
    elif args.command == "review":
        context = receipt["launch_context_sha256"]
        def review_operation() -> tuple[Any, dict[str, Any]]:
            review = review_strict(submission, receipt, roster, args.manifest, args.trusted_root)
            _publish(args.output, review)
            return review, {"return_sha256": review["return_sha256"], "review_sha256": sha256(encode(review))}
        result = guarded(log, "REVIEW", attempt, context, review_operation)
    elif args.command == "preflight":
        context = receipt["launch_context_sha256"]
        def preflight_operation() -> tuple[Any, dict[str, Any]]:
            records = read_document(args.current_records) if args.current_records else None
            mode = ingestion_preflight(
                schedule,
                read_document(args.persisted_plan),
                read_document(args.current_plan),
                submission,
                read_document(args.review),
                receipt,
                roster,
                args.manifest,
                args.trusted_root,
                records,
                authority=args.authority,
            )
            return mode, {"mode": mode, "return_sha256": sha256(encode(submission))}
        # No SnakeMath write is performed by this command.
        result = guarded(log, "PREFLIGHT", attempt, context, preflight_operation)
    else:
        raise ValueError("unhandled v2 command")

    print(encode({"schema": "snakemath-ultramath/adapter-result-v2", "command": args.command, "result": result}).decode("ascii"), end="")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (ValueError, TypeError, KeyError, OSError, jsonschema.ValidationError, subprocess.CalledProcessError) as exc:
        print(f"{Path(__file__).name}: {exc}", file=os.sys.stderr)
        raise SystemExit(1)
