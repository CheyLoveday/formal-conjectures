#!/usr/bin/env python3
"""Derive the 2026-12-29T09:34:45Z board snapshot from retained bytes plus observed deltas."""
from pathlib import Path
import monitor as mon
import roster_tool as roster

SOURCE_REL = "board-snapshots/0004-20261229T092816Z.json"
TARGET_REL = "board-snapshots/0005-20261229T093445Z.derived.json"
SIDECAR_REL = "board-snapshots/0005-20261229T093445Z.derivation.json"
SOURCE_SHA256 = "037ac66b31876d896bf734576f3bbbe06223b68640a8d22eb70e25dff6bd926d"
UTC = "2026-12-29T09:34:45Z"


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
    if len(rows) != 15 or "d16" in by_id:
        raise mon.CustodyError("unexpected derivation baseline")
    changes = {
        "d3": {"old": {"findings": 1}, "new": {"findings": 2}},
        "d8": {"old": {"findings": 0, "state": "active"}, "new": {"findings": 1, "state": "succeeded"}},
        "d12": {"old": {"findings": 0}, "new": {"findings": 4}},
    }
    for direction, change in changes.items():
        for key, expected in change["old"].items():
            if by_id[direction][key] != expected:
                raise mon.CustodyError(f"unexpected old value for {direction}.{key}")
        by_id[direction].update(change["new"])
    new_direction = {
        "findings": 0,
        "id": "d16",
        "member": "m9",
        "model": "z-ai/glm-5.4",
        "reason": "",
        "rejections": 0,
        "state": "active",
        "text": "m9: limit-object classification by compactness. The uniform target with o(1) is equivalent to a statement about limit objects: an adverse full-premise sequence has a limit chain in which every frozen premise holds exactly and the counting inequality fails by a fixed margin. I construct this equivalence rigorously on the original graph (normalized posterior kept), then classify the limit objects geometrically: either they cannot exist (uniform target follows) or they pin down the one new exact geometric obligation. Not d12 (exact finite realization) or d6.",
    }
    rows.append(new_direction)
    roster.validate_board(value)
    if len(rows) != 16:
        raise mon.CustodyError("derived direction count is not 16")
    mon._atomic_write(target, mon._json_bytes(value))
    target_raw = target.read_bytes()
    record = {
        "schema": "green37/m16-board-derivation-v1",
        "source_path": SOURCE_REL,
        "source_sha256": SOURCE_SHA256,
        "target_path": TARGET_REL,
        "target_sha256": mon.sha256(target_raw),
        "utc_sample": UTC,
        "utc_sample_relation": "UTC_SAMPLED_IN_PARALLEL_WITH_OBSERVATION",
        "semantic_source": "ultramath_board return observed by m16",
        "derivation": "NORMALIZED_DELTA_DERIVATIVE_NOT_RAW_HOST_BYTES",
        "host_byte_proof": "NONE",
        "changes": changes,
        "new_direction": new_direction,
    }
    mon._atomic_write(sidecar, mon._json_bytes(record))
    print("target_sha256", mon.sha256(target_raw))
    print("sidecar_sha256", mon.sha256(sidecar.read_bytes()))
    print("directions", len(rows))


if __name__ == "__main__":
    main()
