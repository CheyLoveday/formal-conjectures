#!/usr/bin/env python3
"""Validate m16 artifact encoding, duplicate-free JSON, chronology and incident references."""
from __future__ import annotations

import argparse
import decimal
import json
import sys
from typing import Any

import monitor as mon
import command_log
import roster_tool

INTENTIONAL_INVALID = {
    "board-snapshots/0004-20261229T092816Z.malformed-first.json",
}


def _unique_object(pairs: list[tuple[str, Any]]) -> dict[str, Any]:
    result: dict[str, Any] = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f"duplicate JSON key: {key!r}")
        result[key] = value
    return result


def _reject_constant(value: str) -> None:
    raise ValueError(f"nonstandard JSON constant: {value}")


def generic_json_decode(raw: bytes) -> Any:
    """UTF-8, duplicate-free standard JSON; finite decimal numbers are data, not certificates."""
    return json.loads(
        raw.decode("utf-8", "strict"),
        object_pairs_hook=_unique_object,
        parse_float=decimal.Decimal,
        parse_constant=_reject_constant,
    )


def validate() -> dict[str, Any]:
    errors: list[str] = []
    utf8_files = 0
    json_files = 0
    jsonl_records = 0
    for path in mon.artifact_files():
        rel = path.relative_to(mon.MEMBER_DIR).as_posix()
        try:
            raw = mon.read_direct(mon.MEMBER_DIR, rel)
            raw.decode("utf-8", "strict")
            utf8_files += 1
            if rel in INTENTIONAL_INVALID:
                try:
                    mon.strict_decode(raw)
                except mon.CustodyError:
                    pass
                else:
                    errors.append(f"intentional invalid control unexpectedly parsed: {rel}")
            elif path.suffix == ".json":
                generic_json_decode(raw)
                json_files += 1
            elif path.suffix == ".jsonl":
                for line in raw.splitlines():
                    generic_json_decode(line)
                    jsonl_records += 1
        except Exception as exc:
            errors.append(f"{rel}: {exc}")
    for rel in INTENTIONAL_INVALID:
        if not (mon.MEMBER_DIR / rel).is_file():
            errors.append(f"missing intentional invalid control: {rel}")

    incident_paths = 0
    try:
        incidents = mon.load_json(mon.MEMBER_DIR, "incidents.json")
        for incident in incidents["incidents"]:
            for rel in incident.get("preserved", []):
                path = mon.direct_path(mon.MEMBER_DIR, rel)
                if not path.exists():
                    errors.append(f"incident path absent: {rel}")
                incident_paths += 1
    except Exception as exc:
        errors.append(f"incidents.json: {exc}")

    command_records = 0
    try:
        records = command_log.load_records()
        command_records = len(records)
        failed_sequences = {row["sequence"] for row in records if row["exit_code"] != 0}
        for sequence in (2, 7, 8, 12, 18, 43, 67):
            if sequence not in failed_sequences:
                errors.append(f"initial failure missing from command log: {sequence}")
    except Exception as exc:
        errors.append(f"commands.jsonl: {exc}")

    roster_records = 0
    try:
        records = roster_tool.load_chronology()
        roster_records = len(records)
        reconciliation = mon.load_json(mon.MEMBER_DIR, "roster-reconciliation.json")
        if reconciliation.get("failures") or reconciliation.get("model_mismatches") or reconciliation.get("missing_observed_members"):
            errors.append("current roster reconciliation is not complete at observed-identity level")
        if reconciliation.get("status") not in (
            "COMPLETE_ACTIVE_IDENTITY_MATCH", "COMPLETE_REGISTRATION_WITH_NONACTIVE_DIRECTIONS"
        ):
            errors.append(f"unexpected roster status: {reconciliation.get('status')}")
        if reconciliation.get("latest_chronology_sequence") != len(records):
            errors.append("roster reconciliation is stale relative to chronology")
    except Exception as exc:
        errors.append(f"roster custody: {exc}")

    result = {
        "schema": "green37/m16-artifact-validation-v1",
        "status": "PASS" if not errors else "FAIL",
        "meaning": "ARTIFACT_CUSTODY_ONLY_NOT_MATHEMATICAL_APPROVAL",
        "json_policy": "UTF8_DUPLICATE_FREE_STANDARD_JSON; WIRE_INTEGER_RULES_ENFORCED_SEPARATELY",
        "numeric_precision_assessment": "NONE; JSON_PARSING_IS_NOT_AN_EXACT_NUMERIC_CERTIFICATE",
        "utf8_files": utf8_files,
        "strict_json_files": json_files,
        "strict_jsonl_records": jsonl_records,
        "intentional_invalid_controls": sorted(INTENTIONAL_INVALID),
        "incident_paths_checked": incident_paths,
        "command_records": command_records,
        "roster_records": roster_records,
        "errors": errors,
    }
    return result


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="write artifact-validation.json inside m16")
    args = parser.parse_args()
    try:
        result = validate()
        if args.write:
            mon._atomic_write(mon.MEMBER_DIR / "artifact-validation.json", mon._json_bytes(result))
        print(json.dumps(result, indent=2, sort_keys=True))
        return 0 if result["status"] == "PASS" else 1
    except Exception as exc:
        print(f"ARTIFACT_VALIDATION_FAIL: {exc}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
