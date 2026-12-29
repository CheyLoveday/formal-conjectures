#!/usr/bin/env python3
"""Append-only command custody for m16. Operator-selected argv only; never use manifest-supplied commands."""
from __future__ import annotations

import argparse
import datetime as dt
import os
from pathlib import Path
import re
import shlex
import subprocess
import sys
import time
from typing import Any

import monitor as mon
from command_history import HISTORY

LOG = mon.MEMBER_DIR / "commands.jsonl"


def load_records() -> list[dict[str, Any]]:
    raw = mon.read_direct(mon.MEMBER_DIR, "commands.jsonl")
    records = [mon.strict_decode(line) for line in raw.splitlines()]
    for index, record in enumerate(records, 1):
        if record.get("sequence") != index:
            raise mon.CustodyError("command sequence is not contiguous")
        if not isinstance(record.get("command"), str) or not record["command"]:
            raise mon.CustodyError(f"missing command at sequence {index}")
        if type(record.get("exit_code")) is not int:
            raise mon.CustodyError(f"missing exit code at sequence {index}")
        expected_status = "PASS" if record["exit_code"] == 0 else "FAIL"
        if record.get("status") not in (expected_status, "TIMEOUT"):
            raise mon.CustodyError(f"status/exit mismatch at sequence {index}")
        for artifact in record.get("artifacts", []):
            raw_artifact = mon.read_direct(mon.MEMBER_DIR, artifact["path"])
            if mon.sha256(raw_artifact) != artifact["sha256"]:
                raise mon.CustodyError(f"command output hash mismatch at sequence {index}: {artifact['path']}")
    return records


def build_initial() -> None:
    if LOG.exists():
        raise mon.CustodyError("command log already exists; refusing to rebuild history")
    for template in HISTORY:
        command = template["command"]
        if chr(92) + chr(34) in command or command != command.strip() or any(
            line.endswith(" ") for line in command.splitlines()
        ):
            raise mon.CustodyError("unsafe whitespace or backslash-quote in reconstructed command")
    payload = bytearray()
    for sequence, template in enumerate(HISTORY, 1):
        record = dict(template)
        record["sequence"] = sequence
        record["artifacts"] = [
            {"path": row["path"], "role": row["role"], "sha256": mon.sha256(mon.read_direct(mon.MEMBER_DIR, row["path"]))}
            for row in record["artifacts"]
        ]
        payload.extend(mon.wire_encode(record))
    mon._atomic_write(LOG, bytes(payload))
    if len(load_records()) != len(HISTORY):
        raise mon.CustodyError("initial command log replay failed")


def check() -> dict[str, Any]:
    records = load_records()
    failures = [{"sequence": row["sequence"], "exit_code": row["exit_code"], "command": row["command"]}
                for row in records if row["exit_code"] != 0 or row.get("timed_out")]
    not_retained = sum(row.get("output_capture") == "NOT_RETAINED" for row in records)
    artifacts = sum(len(row.get("artifacts", [])) for row in records)
    return {
        "status": "PASS",
        "meaning": "COMMAND_LOG_INTEGRITY_ONLY_NOT_ALL_COMMANDS_SUCCEEDED",
        "records": len(records),
        "successful_commands": sum(row["exit_code"] == 0 and not row.get("timed_out") for row in records),
        "failed_commands": len(failures),
        "failures": failures,
        "not_retained_output_records": not_retained,
        "hashed_output_artifacts": artifacts,
    }


def _append(record: dict[str, Any]) -> None:
    records = load_records()
    record["sequence"] = len(records) + 1
    payload = mon.wire_encode(record)
    flags = os.O_WRONLY | os.O_APPEND
    if hasattr(os, "O_NOFOLLOW"):
        flags |= os.O_NOFOLLOW
    descriptor = os.open(LOG, flags)
    original_size = LOG.stat().st_size
    try:
        written = os.write(descriptor, payload)
        if written != len(payload):
            raise mon.CustodyError("short command-log append")
        os.fsync(descriptor)
    except Exception:
        os.ftruncate(descriptor, original_size)
        os.fsync(descriptor)
        raise
    finally:
        os.close(descriptor)


def run(argv: list[str], cwd: str, label: str, timeout: float) -> int:
    records = load_records()
    sequence = len(records) + 1
    if argv and argv[0] == "--":
        argv = argv[1:]
    if not argv:
        raise mon.CustodyError("empty operator-selected argv")
    if not re.fullmatch(r"[A-Za-z0-9_.-]+", label):
        raise mon.CustodyError("unsafe log label")
    cwd_path = mon.direct_path(mon.REPO_ROOT, cwd)
    if not cwd_path.is_dir():
        raise mon.CustodyError("command cwd is not a directory")
    stdout_rel = f"logs/{sequence:04d}-{label}.stdout"
    stderr_rel = f"logs/{sequence:04d}-{label}.stderr"
    environment = dict(os.environ)
    environment["PYTHONDONTWRITEBYTECODE"] = "1"
    started = time.monotonic()
    timed_out = False
    try:
        completed = subprocess.run(argv, cwd=cwd_path, capture_output=True, timeout=timeout, env=environment)
        stdout = completed.stdout
        stderr = completed.stderr
        exit_code = completed.returncode
    except subprocess.TimeoutExpired as exc:
        timed_out = True
        stdout = exc.stdout or b""
        stderr = exc.stderr or b""
        exit_code = 124
    duration_ms = round((time.monotonic() - started) * 1000)
    mon._atomic_write(mon.MEMBER_DIR / stdout_rel, stdout)
    mon._atomic_write(mon.MEMBER_DIR / stderr_rel, stderr)
    record = {
        "command": shlex.join(argv),
        "argv": argv,
        "cwd": cwd,
        "exit_code": exit_code,
        "status": "TIMEOUT" if timed_out else ("PASS" if exit_code == 0 else "FAIL"),
        "timed_out": timed_out,
        "duration_ms": duration_ms,
        "observed_utc": dt.datetime.now(dt.timezone.utc).isoformat(timespec="seconds").replace("+00:00", "Z"),
        "note": "OPERATOR_SELECTED_ARGV_NOT_FROM_ANY_ARTIFACT_MANIFEST",
        "artifacts": [
            {"path": stdout_rel, "role": "COMPLETE_STDOUT", "sha256": mon.sha256(stdout)},
            {"path": stderr_rel, "role": "COMPLETE_STDERR", "sha256": mon.sha256(stderr)},
        ],
        "output_capture": "COMPLETE_SEPARATE_STREAMS",
        "recorder": "command_log.py run",
    }
    _append(record)
    sys.stdout.buffer.write(stdout)
    sys.stdout.buffer.flush()
    sys.stderr.buffer.write(stderr)
    sys.stderr.buffer.flush()
    return exit_code if exit_code >= 0 else 128 - exit_code


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="action", required=True)
    sub.add_parser("build-initial", help="reconstruct the initial shell records once")
    sub.add_parser("check", help="validate sequence, statuses and retained output hashes")
    runner = sub.add_parser("run", help="run and record one operator-selected argv")
    runner.add_argument("--cwd", default=str(mon.MEMBER_REL))
    runner.add_argument("--label", default="command")
    runner.add_argument("--timeout", type=float, default=300.0)
    runner.add_argument("argv", nargs=argparse.REMAINDER)
    args = parser.parse_args()
    try:
        if args.action == "build-initial":
            build_initial()
            result = {"status": "PASS", "records": len(HISTORY)}
        elif args.action == "check":
            result = check()
        else:
            return run(args.argv, args.cwd, args.label, args.timeout)
        print(mon._json_bytes(result).decode("utf-8"), end="")
        return 0
    except Exception as exc:
        print(f"COMMAND_CUSTODY_FAIL: {exc}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
