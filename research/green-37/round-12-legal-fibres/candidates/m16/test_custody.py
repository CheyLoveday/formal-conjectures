#!/usr/bin/env python3
"""Hostile fixture tests for m16 custody tools; standard library only."""
from __future__ import annotations

import copy
import os
from pathlib import Path
import tempfile
import unittest
from unittest import mock

import monitor as mon
import roster_tool as roster
import command_log
import member_custody
import validate_artifacts


class CustodyTests(unittest.TestCase):
    def setUp(self) -> None:
        scratch = mon.MEMBER_DIR / ".scratch"
        scratch.mkdir(exist_ok=True)
        self.temporary = tempfile.TemporaryDirectory(dir=scratch)
        self.root = Path(self.temporary.name)

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def test_generic_json_scope_allows_finite_float_data_only(self) -> None:
        value = validate_artifacts.generic_json_decode(b'{"x":1.25}\n')
        self.assertEqual(str(value["x"]), "1.25")
        for raw in (b'{"x":1,"x":2}', b'{"x":NaN}', b'{"x":Infinity}'):
            with self.subTest(raw=raw), self.assertRaises(ValueError):
                validate_artifacts.generic_json_decode(raw)

    def test_wire_encoding_and_strict_json_controls(self) -> None:
        value = {"b": 1, "a": "é"}
        encoded = b'{"a":"\\u00e9","b":1}\n'
        self.assertEqual(mon.wire_encode(value), encoded)
        self.assertEqual(mon.strict_decode(encoded), value)
        for raw in (b'{"a":1,"a":2}\n', b'{"a":1.5}\n', b'{"a":NaN}\n', b'\xff'):
            with self.subTest(raw=raw), self.assertRaises(mon.CustodyError):
                mon.strict_decode(raw)

    def test_path_traversal_alias_and_symlink_are_refused(self) -> None:
        root = self.root / "root"
        root.mkdir()
        (root / "ok.txt").write_bytes(b"ok")
        self.assertEqual(mon.read_direct(root, "ok.txt"), b"ok")
        for rel in ("../outside", "/absolute", "./ok.txt", "a//b", "a\\b"):
            with self.subTest(rel=rel), self.assertRaises(mon.CustodyError):
                mon.direct_path(root, rel)
        outside = self.root / "outside.txt"
        outside.write_bytes(b"outside")
        (root / "alias").symlink_to(outside)
        with self.assertRaises(mon.CustodyError):
            mon.read_direct(root, "alias")

    def test_expected_hash_mismatch_is_fatal(self) -> None:
        path = self.root / "a.txt"
        path.write_bytes(b"abc")
        wanted = mon.sha256(b"abc")
        self.assertEqual(mon.inspect_expected_files(self.root, {"a.txt": wanted})[0]["status"], "PASS")
        path.write_bytes(b"abd")
        with self.assertRaisesRegex(mon.CustodyError, "expected-file failures"):
            mon.inspect_expected_files(self.root, {"a.txt": wanted})

    def _event(self) -> dict:
        event = {
            "schema": "snakemath-ultramath/gate-event-v2",
            "sequence": 1,
            "previous_event_hash": None,
            "event_type": "LAUNCH",
            "state": "VERIFIED",
            "source": "lead_observed",
            "actor": "fixture",
            "attempt": mon.ATTEMPT,
            "context_sha256": "0" * 64,
            "at_ms": 0,
            "detail": {"fixture": True},
        }
        event["event_hash"] = mon.sha256(mon.wire_encode(event))
        return event

    def _write_gate(self, event: dict) -> tuple[Path, Path]:
        log = self.root / "events.jsonl"
        head = self.root / "head.json"
        raw = mon.wire_encode(event)
        log.write_bytes(raw)
        head_value = {
            "event_hash": event["event_hash"],
            "log_sha256": mon.sha256(raw),
            "schema": "snakemath-ultramath/gate-head-v2",
            "sequence": 1,
        }
        head.write_bytes(mon.wire_encode(head_value))
        return log, head

    def test_gate_log_positive_and_event_tamper_control(self) -> None:
        event = self._event()
        log, head = self._write_gate(event)
        result = mon.verify_gate_log(log, head)
        self.assertEqual(len(result["events"]), 1)
        tampered = copy.deepcopy(event)
        tampered["detail"]["fixture"] = False
        self._write_gate(tampered)
        with self.assertRaisesRegex(mon.CustodyError, "event hash mismatch"):
            mon.verify_gate_log(log, head)

    def _row(self, direction: str, member: str, model: str, text: str | None = None, state: str = "active") -> dict:
        return {
            "findings": 0,
            "id": direction,
            "member": member,
            "model": model,
            "reason": "",
            "rejections": 0,
            "state": state,
            "text": text if text is not None else f"direction {direction}",
        }

    def _board(self, rows: list[dict]) -> dict:
        return {
            "board": {"directions": rows},
            "you": {"direction": "d1", "member": "m16", "model": mon.MODEL},
        }

    def test_board_duplicate_id_and_multiple_active_member_are_refused(self) -> None:
        row = self._row("d1", "m1", "deepseek/deepseek-v4.1-flash")
        with self.assertRaisesRegex(mon.CustodyError, "duplicate direction ID"):
            roster.validate_board(self._board([row, dict(row)]))
        second = self._row("d2", "m1", "deepseek/deepseek-v4.1-flash")
        with self.assertRaisesRegex(mon.CustodyError, "multiple active directions"):
            roster.validate_board(self._board([row, second]))

    def _actual(self) -> tuple[dict, dict]:
        models = (
            ["deepseek/deepseek-v4.1-flash"] * 5
            + ["moonshotai/kimi-k3.1-pro"] * 2
            + ["z-ai/glm-5.4"] * 5
            + ["mistralai/mistral-5-flash"] * 4
        )
        details = [
            {
                "member": f"m{index}",
                "model": models[index - 1],
                "direction": None,
                "status": "RUNNING",
                "artifact_root": f".ultramath/{mon.SWARM}/m{index}",
                "logical_role": "fixture",
            }
            for index in range(1, 17)
        ]
        requested = {"member_steps": 500, "members": 16, "minutes": 1440, "model": "team"}
        actual = dict(requested)
        actual.update({"swarm": mon.SWARM, "budget": 16000, "reasoning_effort": "max", "members_detail": details})
        return actual, requested

    def test_roster_partial_complete_model_mismatch_and_duplicate_text(self) -> None:
        actual, requested = self._actual()
        first = self._row("d1", "m1", "deepseek/deepseek-v4.1-flash")
        partial = self._board([first])
        partial["sequence"] = 1
        result = roster.reconcile(partial, actual, requested)
        self.assertEqual(result["status"], "PARTIAL_REGISTRATION")
        self.assertEqual(result["missing_active_members"], [f"m{i}" for i in range(2, 17)])

        wrong = copy.deepcopy(partial)
        wrong["board"]["directions"][0]["model"] = "z-ai/glm-5.4"
        self.assertEqual(roster.reconcile(wrong, actual, requested)["status"], "MISMATCH")

        models = [row["model"] for row in actual["members_detail"]]
        rows = [self._row(f"d{i}", f"m{i}", models[i - 1]) for i in range(1, 17)]
        complete = self._board(rows)
        complete["sequence"] = 2
        self.assertEqual(roster.reconcile(complete, actual, requested)["status"], "COMPLETE_ACTIVE_IDENTITY_MATCH")
        nonactive = copy.deepcopy(complete)
        nonactive["board"]["directions"][0]["state"] = "succeeded"
        nonactive_result = roster.reconcile(nonactive, actual, requested)
        self.assertEqual(nonactive_result["status"], "COMPLETE_REGISTRATION_WITH_NONACTIVE_DIRECTIONS")
        self.assertEqual(nonactive_result["missing_active_members"], ["m1"])
        self.assertEqual(nonactive_result["missing_observed_members"], [])
        rows[1]["text"] = rows[0]["text"]
        duplicate = roster.reconcile(complete, actual, requested)
        self.assertEqual(len(duplicate["exact_duplicate_direction_text_groups"]), 1)
        self.assertEqual(duplicate["direction_text_assessment"], "EXACT_DUPLICATES_ONLY_SEMANTIC_DISTINCTNESS_NOT_ASSESSED")

    def test_raw_snapshot_tamper_and_short_append_rollback(self) -> None:
        old_member_dir = roster.MEMBER_DIR
        old_chronology = roster.CHRONOLOGY
        try:
            roster.MEMBER_DIR = self.root
            roster.CHRONOLOGY = self.root / "roster-chronology.jsonl"
            first = self._board([self._row("d1", "m1", "deepseek/deepseek-v4.1-flash")])
            raw_path = self.root / "raw1.json"
            raw_path.write_bytes(mon.wire_encode(first))
            record = roster._record(1, "FIXTURE", first, None, "NOT_SAMPLED", "raw1.json", "RAW")
            roster.CHRONOLOGY.write_bytes(mon.wire_encode(record))
            self.assertEqual(len(roster.load_chronology()), 1)
            before = roster.CHRONOLOGY.read_bytes()

            second = self._board([self._row("d2", "m2", "deepseek/deepseek-v4.1-flash")])
            (self.root / "raw2.json").write_bytes(mon.wire_encode(second))
            real_write = os.write

            def short_write(fd: int, data: bytes) -> int:
                return real_write(fd, data[: max(1, len(data) // 2)])

            with mock.patch("roster_tool.os.write", side_effect=short_write):
                with self.assertRaisesRegex(mon.CustodyError, "short chronology append"):
                    roster.append_raw("raw2.json", "SHORT_WRITE", None, "NOT_SAMPLED")
            self.assertEqual(roster.CHRONOLOGY.read_bytes(), before)

            raw_path.write_bytes(mon.wire_encode(self._board([])))
            with self.assertRaisesRegex(mon.CustodyError, "raw snapshot hash mismatch"):
                roster.load_chronology()
        finally:
            roster.MEMBER_DIR = old_member_dir
            roster.CHRONOLOGY = old_chronology

    def test_snapshot_preservation_is_append_only(self) -> None:
        old_member_dir = mon.MEMBER_DIR
        try:
            mon.MEMBER_DIR = self.root
            for name in mon.SNAPSHOT_REPORTS:
                (self.root / name).write_bytes(b"first-" + name.encode())
            self.assertEqual(mon.preserve_previous_snapshot(), "snapshot-history/0001")
            for name in mon.SNAPSHOT_REPORTS:
                (self.root / name).write_bytes(b"second-" + name.encode())
            self.assertEqual(mon.preserve_previous_snapshot(), "snapshot-history/0002")
            self.assertEqual(
                (self.root / "snapshot-history/0001" / mon.SNAPSHOT_REPORTS[0]).read_bytes(),
                b"first-" + mon.SNAPSHOT_REPORTS[0].encode(),
            )
            self.assertEqual(
                (self.root / "snapshot-history/0002" / mon.SNAPSHOT_REPORTS[0]).read_bytes(),
                b"second-" + mon.SNAPSHOT_REPORTS[0].encode(),
            )
        finally:
            mon.MEMBER_DIR = old_member_dir

    def test_inventory_preservation_is_append_only(self) -> None:
        old_member_dir = mon.MEMBER_DIR
        try:
            mon.MEMBER_DIR = self.root
            (self.root / member_custody.INVENTORY_REL).write_bytes(b"first-inventory")
            (self.root / member_custody.MANIFEST_REPORT_REL).write_bytes(b"first-supplied")
            self.assertEqual(member_custody.preserve_previous_reports(), "inventory-history/0001")
            (self.root / member_custody.INVENTORY_REL).write_bytes(b"second-inventory")
            (self.root / member_custody.MANIFEST_REPORT_REL).write_bytes(b"second-supplied")
            self.assertEqual(member_custody.preserve_previous_reports(), "inventory-history/0002")
            self.assertEqual((self.root / "inventory-history/0001" / member_custody.INVENTORY_REL).read_bytes(), b"first-inventory")
            self.assertEqual((self.root / "inventory-history/0002" / member_custody.INVENTORY_REL).read_bytes(), b"second-inventory")
        finally:
            mon.MEMBER_DIR = old_member_dir

    def test_monitor_roster_invariants_allow_versioned_status_only(self) -> None:
        launch = {
            "member": "m1", "model": "deepseek/deepseek-v4.1-flash",
            "artifact_root": f".ultramath/{mon.SWARM}/m1", "logical_role": "fixture",
            "direction": None, "status": "RUNNING",
        }
        current = dict(launch, direction="d9", status="STOPPED", accepted=True)
        self.assertEqual(mon._roster_invariants([launch]), mon._roster_invariants([current]))
        wrong = dict(current, model="z-ai/glm-5.4")
        self.assertNotEqual(mon._roster_invariants([launch]), mon._roster_invariants([wrong]))

    def test_streaming_hash_and_supplied_manifest_coverage(self) -> None:
        artifact = self.root / "a.txt"
        artifact.write_bytes(b"abc")
        hashed = member_custody.hash_file(artifact)
        self.assertEqual(hashed["sha256"], mon.sha256(b"abc"))
        self.assertEqual(hashed["utf8"], "VALID")
        manifest = self.root / "SHA256SUMS"
        manifest.write_text(f"{mon.sha256(b'abc')}  a.txt\n", encoding="utf-8")
        result = member_custody.supplied_manifest(self.root, manifest)
        self.assertEqual(result["hash_status"], "PASS")
        self.assertEqual(result["coverage_status"], "EXACT")
        (self.root / "new.out").write_bytes(b"new")
        result = member_custody.supplied_manifest(self.root, manifest)
        self.assertEqual(result["hash_status"], "PASS")
        self.assertEqual(result["coverage_status"], "INCOMPLETE")
        self.assertEqual(result["unlisted_files"], ["new.out"])
        artifact.write_bytes(b"abd")
        result = member_custody.supplied_manifest(self.root, manifest)
        self.assertEqual(result["hash_status"], "FAIL")
        binary = self.root / "binary.dat"
        binary.write_bytes(b"\xff")
        self.assertEqual(member_custody.hash_file(binary)["utf8"], "NOT_UTF8")

    def test_command_recorder_preserves_empty_argv_and_failure(self) -> None:
        old_member_dir = mon.MEMBER_DIR
        old_repo_root = mon.REPO_ROOT
        old_log = command_log.LOG
        try:
            mon.REPO_ROOT = self.root
            mon.MEMBER_DIR = self.root / str(mon.MEMBER_REL)
            mon.MEMBER_DIR.mkdir(parents=True)
            (mon.MEMBER_DIR / "logs").mkdir()
            command_log.LOG = mon.MEMBER_DIR / "commands.jsonl"
            command_log.LOG.write_bytes(b"")
            self.assertEqual(command_log.run(["/usr/bin/printf", "%s", ""], str(mon.MEMBER_REL), "empty", 10), 0)
            self.assertEqual(command_log.run(["/bin/bash", "-c", "exit 7"], str(mon.MEMBER_REL), "failure", 10), 7)
            records = command_log.load_records()
            self.assertEqual(records[0]["argv"], ["/usr/bin/printf", "%s", ""])
            self.assertEqual(records[1]["exit_code"], 7)
            result = command_log.check()
            self.assertEqual(result["records"], 2)
            self.assertEqual(result["failed_commands"], 1)
            self.assertEqual(result["hashed_output_artifacts"], 4)
        finally:
            mon.MEMBER_DIR = old_member_dir
            mon.REPO_ROOT = old_repo_root
            command_log.LOG = old_log

    def test_retained_transcription_failure_is_not_silently_accepted(self) -> None:
        bad = mon.MEMBER_DIR / "board-snapshots/0004-20261229T092816Z.malformed-first.json"
        good = mon.MEMBER_DIR / "board-snapshots/0004-20261229T092816Z.json"
        with self.assertRaises(mon.CustodyError):
            mon.strict_decode(bad.read_bytes())
        value = roster.read_json_path(good)
        roster.validate_board(value)
        self.assertEqual(len(value["board"]["directions"]), 15)


if __name__ == "__main__":
    unittest.main()
