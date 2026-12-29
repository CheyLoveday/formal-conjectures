#!/usr/bin/env python3
"""Read-only streaming custody inventory for all assigned member roots; no code execution."""
from __future__ import annotations

import codecs
import datetime as dt
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import re
from typing import Any

import monitor as mon

SWARM_ROOT_REL = PurePosixPath(f".ultramath/{mon.SWARM}")
INVENTORY_REL = "member-artifact-inventory.json"
MANIFEST_REPORT_REL = "supplied-manifest-checks.json"
GENERATED_REPORTS = {INVENTORY_REL, MANIFEST_REPORT_REL}
MAX_FILE_BYTES = 128 * 1024 * 1024
MAX_TOTAL_BYTES = 4 * 1024 * 1024 * 1024
CHUNK = 1024 * 1024


def utc_now() -> str:
    return dt.datetime.now(dt.timezone.utc).isoformat(timespec="seconds").replace("+00:00", "Z")


def hash_file(path: Path) -> dict[str, Any]:
    before = path.lstat()
    if path.is_symlink() or not path.is_file():
        return {"status": "SYMLINK_OR_NONREGULAR_REFUSED", "bytes": before.st_size}
    if before.st_size > MAX_FILE_BYTES:
        return {"status": "TOO_LARGE_NOT_HASHED", "bytes": before.st_size, "limit": MAX_FILE_BYTES}
    digest = hashlib.sha256()
    decoder = codecs.getincrementaldecoder("utf-8")("strict")
    total = 0
    utf8 = "VALID"
    try:
        with path.open("rb") as handle:
            while True:
                chunk = handle.read(CHUNK)
                if not chunk:
                    break
                total += len(chunk)
                digest.update(chunk)
                if utf8 == "VALID":
                    try:
                        decoder.decode(chunk, final=False)
                    except UnicodeDecodeError:
                        utf8 = "NOT_UTF8"
        if utf8 == "VALID":
            try:
                decoder.decode(b"", final=True)
            except UnicodeDecodeError:
                utf8 = "NOT_UTF8"
    except Exception as exc:
        return {"status": "READ_FAILED", "bytes": total, "error": str(exc)}
    after = path.lstat()
    stable = (before.st_dev, before.st_ino, before.st_size, before.st_mtime_ns) == (
        after.st_dev, after.st_ino, after.st_size, after.st_mtime_ns
    ) and total == before.st_size
    return {
        "status": "OBSERVED_STABLE" if stable else "CHANGED_DURING_READ",
        "bytes": total,
        "sha256": digest.hexdigest(),
        "utf8": utf8,
        "mtime_ns_before": before.st_mtime_ns,
        "mtime_ns_after": after.st_mtime_ns,
    }


def inventory() -> dict[str, Any]:
    rows: list[dict[str, Any]] = []
    total_bytes = 0
    truncated = False
    for index in range(1, 17):
        member = f"m{index}"
        root_rel = SWARM_ROOT_REL / member
        root = mon.direct_path(mon.REPO_ROOT, root_rel)
        for directory, dirnames, filenames in os.walk(root, followlinks=False):
            directory_path = Path(directory)
            kept = []
            for name in sorted(dirnames):
                path = directory_path / name
                rel = path.relative_to(mon.REPO_ROOT).as_posix()
                if path.is_symlink():
                    rows.append({"path": rel, "member": member, "status": "SYMLINK_DIR_REFUSED"})
                else:
                    kept.append(name)
            dirnames[:] = kept
            for name in sorted(filenames):
                path = directory_path / name
                rel_path = path.relative_to(mon.REPO_ROOT)
                rel = rel_path.as_posix()
                if member == mon.MEMBER and path.relative_to(root).as_posix() in GENERATED_REPORTS:
                    continue
                if path.is_symlink():
                    rows.append({"path": rel, "member": member, "status": "SYMLINK_REFUSED"})
                    continue
                direct = mon.direct_path(root, path.relative_to(root).as_posix())
                if direct != path:
                    raise mon.CustodyError(f"path alias changed during inventory: {path}")
                if total_bytes > MAX_TOTAL_BYTES:
                    truncated = True
                    rows.append({"path": rel, "member": member, "status": "TOTAL_LIMIT_EXCEEDED_NOT_HASHED"})
                    continue
                result = hash_file(path)
                total_bytes += result.get("bytes", 0)
                if total_bytes > MAX_TOTAL_BYTES:
                    truncated = True
                rows.append({"path": rel, "member": member, **result})
    rows.sort(key=lambda row: row["path"])
    per_member = {}
    for index in range(1, 17):
        member = f"m{index}"
        member_rows = [row for row in rows if row["member"] == member]
        per_member[member] = {
            "files": len(member_rows),
            "bytes": sum(row.get("bytes", 0) for row in member_rows),
            "hashed": sum("sha256" in row for row in member_rows),
            "changed_during_read": sum(row["status"] == "CHANGED_DURING_READ" for row in member_rows),
        }
    return {
        "schema": "green37/m16-member-artifact-inventory-v1",
        "captured_utc": utc_now(),
        "swarm": mon.SWARM,
        "monitor": mon.MEMBER,
        "roots": [str(SWARM_ROOT_REL / f"m{i}") for i in range(1, 17)],
        "excluded": [" .ultramath/smy8hzmhr/transcripts (not an assigned member root)".strip(), *GENERATED_REPORTS],
        "snapshot_atomicity": "NONE_PER_FILE_BEFORE_AFTER_STAT_ONLY",
        "code_execution": "NONE",
        "mathematical_admission": "NONE",
        "limits": {"per_file_bytes": MAX_FILE_BYTES, "total_bytes": MAX_TOTAL_BYTES},
        "truncated": truncated,
        "total_bytes": total_bytes,
        "per_member": per_member,
        "files": rows,
    }


def supplied_manifest(root: Path, manifest: Path) -> dict[str, Any]:
    rel_manifest = manifest.relative_to(mon.REPO_ROOT).as_posix()
    result: dict[str, Any] = {
        "manifest": rel_manifest,
        "root": root.relative_to(mon.REPO_ROOT).as_posix(),
        "code_execution": "NONE",
        "entries": [],
    }
    try:
        raw = mon.read_direct(root, manifest.relative_to(root).as_posix())
        result["manifest_sha256"] = mon.sha256(raw)
        listed: set[str] = set()
        failures: list[str] = []
        for line_number, line in enumerate(raw.decode("utf-8", "strict").splitlines(), 1):
            if not line.strip():
                continue
            parts = line.split("  ", 1)
            if len(parts) != 2 or not mon.SHA256_RE.fullmatch(parts[0]):
                raise mon.CustodyError(f"malformed manifest line {line_number}")
            expected, rel = parts
            safe = mon.safe_relative(rel)
            if rel in listed:
                failures.append(f"duplicate path {rel}")
            listed.add(rel)
            try:
                path = mon.direct_path(root, safe)
                hashed = hash_file(path)
                actual = hashed.get("sha256")
                status = "PASS" if actual == expected else "FAIL"
                result["entries"].append({"path": rel, "expected": expected, "actual": actual, "status": status, "read": hashed["status"]})
                if status != "PASS":
                    failures.append(f"hash mismatch {rel}")
            except Exception as exc:
                result["entries"].append({"path": rel, "expected": expected, "status": "FAIL", "error": str(exc)})
                failures.append(f"{rel}: {exc}")
        actual_files = set()
        for directory, _, filenames in os.walk(root, followlinks=False):
            for name in filenames:
                path = Path(directory) / name
                if path.is_symlink() or path == manifest:
                    continue
                actual_files.add(path.relative_to(root).as_posix())
        unlisted = sorted(actual_files - listed)
        missing = sorted(listed - actual_files)
        result["listed"] = len(listed)
        result["hash_failures"] = failures
        result["unlisted_files"] = unlisted
        result["listed_but_absent"] = missing
        result["hash_status"] = "PASS" if not failures else "FAIL"
        result["coverage_status"] = "EXACT" if not unlisted and not missing else "INCOMPLETE"
        result["meaning"] = "SUPPLIED_BYTE_CUSTODY_ONLY_NOT_MATHEMATICAL_OR_CODE_APPROVAL"
    except Exception as exc:
        result["hash_status"] = "INVALID_OR_UNSUPPORTED"
        result["coverage_status"] = "NOT_ASSESSED"
        result["error"] = str(exc)
    return result


def source_hashes_m13() -> dict[str, Any]:
    root = mon.direct_path(mon.REPO_ROOT, SWARM_ROOT_REL / "m13")
    relative = "source_hashes.json"
    value = mon.load_json(root, relative)
    rows = []
    failures = []
    if not isinstance(value, dict):
        raise mon.CustodyError("m13 source_hashes.json is not an object")
    for rel, expected in sorted(value.items()):
        try:
            safe = mon.safe_relative(rel)
            raw = mon.read_direct(mon.REPO_ROOT, safe)
            actual = mon.sha256(raw)
            status = "PASS" if actual == expected.get("sha256") and len(raw) == expected.get("bytes") else "FAIL"
            rows.append({"path": rel, "status": status, "expected": expected, "actual_sha256": actual, "actual_bytes": len(raw)})
            if status != "PASS":
                failures.append(rel)
        except Exception as exc:
            rows.append({"path": rel, "status": "FAIL", "error": str(exc)})
            failures.append(rel)
    return {"artifact": str(SWARM_ROOT_REL / "m13" / relative), "entries": rows, "failures": failures,
            "status": "PASS" if not failures else "FAIL", "code_execution": "NONE"}


def certificate_link_m14() -> dict[str, Any]:
    root = mon.direct_path(mon.REPO_ROOT, SWARM_ROOT_REL / "m14")
    output_raw = mon.read_direct(root, "certificate-verify.out")
    match = re.search(rb"certificate\.json sha256 ([0-9a-f]{64})", output_raw)
    if not match:
        raise mon.CustodyError("m14 supplied certificate hash not found")
    expected = match.group(1).decode("ascii")
    hashed = hash_file(root / "certificate.json")
    actual = hashed.get("sha256")
    return {
        "artifact": str(SWARM_ROOT_REL / "m14" / "certificate.json"),
        "expected_from": str(SWARM_ROOT_REL / "m14" / "certificate-verify.out"),
        "expected_sha256": expected,
        "actual_sha256": actual,
        "read_status": hashed["status"],
        "bytes": hashed.get("bytes"),
        "status": "PASS" if actual == expected else "FAIL",
        "meaning": "HASH_LINK_ONLY_NOT_REPLAY_OR_MATHEMATICAL_ADMISSION",
        "code_execution": "NONE",
    }


def preserve_previous_reports() -> str | None:
    current = [mon.MEMBER_DIR / INVENTORY_REL, mon.MEMBER_DIR / MANIFEST_REPORT_REL]
    if not any(path.exists() for path in current):
        return None
    history = mon.MEMBER_DIR / "inventory-history"
    if history.is_symlink():
        raise mon.CustodyError("symlinked inventory history refused")
    sequences = [int(path.name) for path in history.iterdir() if path.is_dir() and path.name.isdigit()] if history.exists() else []
    sequence = max(sequences, default=0) + 1
    target = history / f"{sequence:04d}"
    target.mkdir(parents=True, exist_ok=False)
    hashes = {}
    for path in current:
        if path.exists():
            raw = mon.read_direct(mon.MEMBER_DIR, path.name)
            mon._atomic_write(target / path.name, raw)
            hashes[path.name] = mon.sha256(raw)
    record = {
        "schema": "green37/m16-inventory-preservation-v1",
        "sequence": sequence,
        "preserved_utc": utc_now(),
        "reason": "PREVIOUS_LIVE_OBSERVATION_PRESERVED_BEFORE_ATOMIC_REPORT_REPLACEMENT",
        "files": hashes,
    }
    mon._atomic_write(target / "preservation.json", mon._json_bytes(record))
    return target.relative_to(mon.MEMBER_DIR).as_posix()


def snapshot() -> dict[str, Any]:
    previous = preserve_previous_reports()
    inventory_report = inventory()
    manifests = []
    for index in range(1, 17):
        root = mon.direct_path(mon.REPO_ROOT, SWARM_ROOT_REL / f"m{index}")
        for directory, _, filenames in os.walk(root, followlinks=False):
            for name in sorted(filenames):
                if name in ("SHA256SUMS", "MANIFEST.sha256"):
                    manifests.append(supplied_manifest(root, Path(directory) / name))
    supplied = {
        "schema": "green37/m16-supplied-manifest-checks-v1",
        "captured_utc": utc_now(),
        "code_execution": "NONE",
        "mathematical_admission": "NONE",
        "manifests": manifests,
        "m13_source_hashes": source_hashes_m13(),
        "m14_certificate_hash_link": certificate_link_m14(),
    }
    mon._atomic_write(mon.MEMBER_DIR / INVENTORY_REL, mon._json_bytes(inventory_report))
    mon._atomic_write(mon.MEMBER_DIR / MANIFEST_REPORT_REL, mon._json_bytes(supplied))
    return {
        "status": "OBSERVED",
        "previous_reports_preserved": previous,
        "inventory": INVENTORY_REL,
        "supplied_checks": MANIFEST_REPORT_REL,
        "files": len(inventory_report["files"]),
        "bytes": inventory_report["total_bytes"],
        "changed_during_read": sum(row["status"] == "CHANGED_DURING_READ" for row in inventory_report["files"]),
        "manifests": len(manifests),
        "manifest_hash_failures": sum(len(row.get("hash_failures", [])) for row in manifests),
        "manifests_with_coverage_gaps": sum(row.get("coverage_status") == "INCOMPLETE" for row in manifests),
        "m13_sources_status": supplied["m13_source_hashes"]["status"],
        "m14_certificate_link_status": supplied["m14_certificate_hash_link"]["status"],
        "code_execution": "NONE",
    }


def main() -> int:
    try:
        result = snapshot()
        print(json.dumps(result, indent=2, sort_keys=True))
        return 0
    except Exception as exc:
        print(f"MEMBER_CUSTODY_FAIL: {exc}", file=os.sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
