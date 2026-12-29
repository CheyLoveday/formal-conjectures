#!/usr/bin/env python3
"""Derive the 2026-12-29T09:40:28Z board snapshot from the retained 09:34 derivative."""
import monitor as mon
import roster_tool as roster

SOURCE_REL = "board-snapshots/0005-20261229T093445Z.derived.json"
TARGET_REL = "board-snapshots/0006-20261229T094028Z.derived.json"
SIDECAR_REL = "board-snapshots/0006-20261229T094028Z.derivation.json"
SOURCE_SHA256 = "a4d9e3514b615b14cc3a00d98429a9c40e20b79cf643645b69062fc24dc2df04"
UTC = "2026-12-29T09:40:28Z"


def main() -> None:
    source = mon.MEMBER_DIR / SOURCE_REL
    target = mon.MEMBER_DIR / TARGET_REL
    sidecar = mon.MEMBER_DIR / SIDECAR_REL
    if target.exists() or sidecar.exists():
        raise mon.CustodyError("refusing to overwrite derived snapshot or sidecar")
    source_raw = source.read_bytes()
    if mon.sha256(source_raw) != SOURCE_SHA256:
        raise mon.CustodyError("derivation source hash mismatch")
    value = roster.read_json_path(source)
    roster.validate_board(value)
    rows = value["board"]["directions"]
    by_id = {row["id"]: row for row in rows}
    if len(rows) != 16:
        raise mon.CustodyError("unexpected derivation baseline")
    changes = {
        "d3": {"old": {"findings": 2}, "new": {"findings": 4}},
        "d12": {"old": {"state": "active", "findings": 4}, "new": {"state": "succeeded", "findings": 4}},
        "d13": {"old": {"findings": 0}, "new": {"findings": 1}},
    }
    for direction, change in changes.items():
        for key, expected in change["old"].items():
            if by_id[direction][key] != expected:
                raise mon.CustodyError(f"unexpected old value for {direction}.{key}")
        by_id[direction].update(change["new"])
    roster.validate_board(value)
    mon._atomic_write(target, mon._json_bytes(value))
    record = {
        "schema": "green37/m16-board-derivation-v1",
        "source_path": SOURCE_REL,
        "source_sha256": SOURCE_SHA256,
        "target_path": TARGET_REL,
        "target_sha256": mon.sha256(target.read_bytes()),
        "utc_sample": UTC,
        "utc_sample_relation": "UTC_SAMPLED_IN_PARALLEL_WITH_OBSERVATION",
        "semantic_source": "ultramath_board return observed by m16",
        "derivation": "NORMALIZED_DELTA_DERIVATIVE_NOT_RAW_HOST_BYTES",
        "host_byte_proof": "NONE",
        "changes": changes,
        "new_direction": None,
    }
    mon._atomic_write(sidecar, mon._json_bytes(record))
    print("target_sha256", record["target_sha256"])
    print("sidecar_sha256", mon.sha256(sidecar.read_bytes()))
    print("directions", len(rows))


if __name__ == "__main__":
    main()
