#!/usr/bin/env python3
"""End-to-end fixture tests for the Ultramath-side SnakeMath adapter prototype."""

from __future__ import annotations

import importlib.util
import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import yaml
from jsonschema import ValidationError

from snakemath import application as app, rounds
from snakemath.core.wire import decode, encode, sha256

PROJECT = Path(__file__).resolve().parents[2]
SCRATCH = PROJECT / ".scratch" / "snakemath-ultramath-tests"
SCRATCH.mkdir(parents=True, exist_ok=True)
SPEC = importlib.util.spec_from_file_location("um_sm_adapter", Path(__file__).with_name("adapter.py"))
assert SPEC is not None and SPEC.loader is not None
adapter = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(adapter)

PROOF = """import Mathlib

theorem add_two_mul (n : Nat) : n + 2 * n = 3 * n := by
  omega
"""


def write_json(path: Path, value: object) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(encode(value))


class AdapterFixture(unittest.TestCase):
    def setUp(self) -> None:
        self.temp = tempfile.TemporaryDirectory(dir=SCRATCH)
        self.root = Path(self.temp.name)
        self.campaign = self.root / "campaign"
        self.authority = self.root / "authority"
        self.member = self.root / "member"
        self.campaign.mkdir()
        self.authority.mkdir()
        self.member.mkdir()
        self.mathfile = self.campaign / "Mathfile.yaml"

    def tearDown(self) -> None:
        self.temp.cleanup()

    def make_campaign(
        self,
        *,
        card_seconds: tuple[int, ...] = (600,),
        total_attempts: int = 1,
        total_seconds: int = 600,
        seconds_per_attempt: int = 600,
        adaptive_policy: bool = False,
        statement_override: bytes | None = None,
    ) -> dict:
        statement = statement_override if statement_override is not None else (
            "Controlled integration statement.\n"
            "For every natural number n, n + 2 * n = 3 * n.\n"
            "The proof artifact must preserve this exact claim.\n"
        ).encode()
        (self.campaign / "statement.md").write_bytes(statement)
        revision = sha256(statement)
        claims = []
        cards = []
        for index, seconds in enumerate(card_seconds):
            lane = "main" if index == 0 else f"aux{index}"
            card_id = "prove-add-two-mul" if index == 0 else f"auxiliary-{index}"
            claims.append(
                {
                    "lane": lane,
                    "claim": f"integration/{card_id}",
                    "revision": revision,
                    "scope": "universal",
                }
            )
            cards.append(
                {
                    "id": card_id,
                    "round": "r1",
                    "obligation": lane,
                    "gap": "open_premise",
                    "route": "missing_lemma",
                    "representation": "Lean 4 source",
                    "preservation": "exact statement revision",
                    "method": "Prove or refute the exact controlled identity.",
                    "inputs": [revision],
                    "conclusions": [lane],
                    "adverse": "A proof of a different algebraic identity does not qualify.",
                    "stop": "Stop at the selected reservation or a checked candidate.",
                    "reentry": "Re-enter only the same unfinished attempt or a planned follow-up.",
                    "return_contract": "A standalone Lean file importing Mathlib.",
                    "seconds": seconds,
                    "parent": None,
                }
            )
        research = {
            "source": {
                "owner": "local integration fixture",
                "commit": subprocess.check_output(
                    ["git", "rev-parse", "HEAD"], cwd=PROJECT, text=True
                ).strip(),
                "path": "results/snakemath-ultramath/test_adapter.py",
                "member": "statement.md",
                "sha256": revision,
            },
            "allocation": {
                "id": "adapter-test",
                "authority_sha256": sha256(str(self.authority.resolve()).encode()),
            },
            "cards": cards,
        }
        if adaptive_policy:
            research["adaptive"] = {
                "max_depth": 1,
                "seconds_per_child": 300,
                "triggers": ["missing_lemma"],
            }
        value = {
            "schema": "snakemath/campaign-v2",
            "campaign": "ultramath-adapter-control",
            "claims": claims,
            "derivations": [],
            "budget": {
                "per_lane": 1,
                "total_attempts": total_attempts,
                "seconds_per_attempt": seconds_per_attempt,
                "total_seconds": total_seconds,
            },
            "members": {"statement.md": {"bytes": len(statement), "sha256": revision}},
            "research": research,
        }
        self.mathfile.write_text(yaml.safe_dump(value, sort_keys=False), encoding="utf-8")
        return value

    def schedule(self, **overrides) -> tuple[dict, dict]:
        options = {
            "active_member_cap": 6,
            "max_swarms": 1,
            "members_per_swarm": 4,
            "member_steps": 40,
            "externally_active_members": 0,
            **overrides,
        }
        return adapter.make_schedule(self.mathfile, self.authority, **options)

    def report(self, proof: bytes = PROOF.encode(), **overrides) -> dict:
        (self.member / "proof.lean").write_bytes(proof)
        schedule, _ = self.schedule()
        assignment = schedule["assignments"][0]
        value = {
            "schema": adapter.REPORT_SCHEMA_ID,
            "campaign_sha256": schedule["campaign_sha256"],
            "card_sha256": assignment["card_sha256"],
            "attempt": assignment["attempt"],
            "swarm": "fixture-swarm",
            "member": "fixture-member",
            "direction": "direct-proof",
            "model": "fixture-model",
            "kind": "proof_candidate",
            "scope": "universal",
            "artifacts": [
                {"name": "proof.lean", "path": "proof.lean", "sha256": sha256(proof)}
            ],
            "exceptions": [],
            "residual": "No residual for this candidate.",
            "stop_reason": "CANDIDATE_READY_FOR_INDEPENDENT_CHECK",
            "derivation": {"evidence_artifact": "proof.lean", "conclusion_lanes": ["main"]},
            "summary": "Standalone Lean proof candidate for the exact controlled identity.",
        }
        value.update(overrides)
        return value

    def cli(self, *arguments: str) -> dict:
        executable = Path(sys.executable).with_name("snakemath")
        env = dict(os.environ, TMPDIR=str(SCRATCH))
        completed = subprocess.run(
            [
                str(executable),
                "--mathfile",
                str(self.mathfile),
                "--authority",
                str(self.authority),
                *arguments,
            ],
            cwd=PROJECT,
            env=env,
            text=True,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
        )
        if completed.returncode:
            self.fail(
                f"SnakeMath exited {completed.returncode}\nstdout:\n{completed.stdout}\nstderr:\n{completed.stderr}"
            )
        return json.loads(completed.stdout)

    def test_schedule_is_deterministic_and_brief_is_self_contained(self) -> None:
        self.make_campaign()
        first, plan = self.schedule()
        second, _ = self.schedule()
        self.assertEqual(first, second)
        self.assertEqual(len(first["assignments"]), 1)
        assignment = first["assignments"][0]
        self.assertEqual(assignment["members"], 4)
        self.assertEqual(assignment["minutes"], 10)
        self.assertEqual(assignment["member_steps"], 40)
        self.assertTrue(assignment["attempt"].startswith("um-"))
        brief = adapter.make_brief(first, "prove-add-two-mul")
        self.assertIn(assignment["attempt"], brief)
        self.assertIn("n + 2 * n = 3 * n", brief)
        self.assertIn("Do not\nedit the Mathfile", brief)
        self.assertEqual(first["source_plan_sha256"], sha256(encode(plan)))

    def test_scheduler_accounts_for_parallel_wall_reservations(self) -> None:
        self.make_campaign(
            card_seconds=(600, 600),
            total_attempts=2,
            total_seconds=1000,
            seconds_per_attempt=600,
        )
        selected, _ = self.schedule(active_member_cap=8, max_swarms=2)
        self.assertEqual(len(selected["assignments"]), 1)
        reasons = {row["card_id"]: row["reason"] for row in selected["deferred"]}
        self.assertEqual(reasons["auxiliary-1"], "PROJECTED_WALL_BUDGET")

    def test_scheduler_accounts_for_external_ultramath_members(self) -> None:
        self.make_campaign()
        selected, _ = self.schedule(externally_active_members=5)
        self.assertEqual(selected["assignments"], [])
        self.assertEqual(selected["deferred"][0]["reason"], "ULTRAMATH_MEMBER_CAP")

    def test_scheduler_defers_sub_five_minute_cards(self) -> None:
        self.make_campaign(
            card_seconds=(299,), total_attempts=1, total_seconds=299, seconds_per_attempt=299
        )
        selected, _ = self.schedule()
        self.assertEqual(selected["assignments"], [])
        self.assertEqual(selected["deferred"][0]["reason"], "ULTRAMATH_MINIMUM_FIVE_MINUTES")

    def test_normalize_binds_artifacts_and_review(self) -> None:
        self.make_campaign()
        selected, _ = self.schedule()
        report = self.report()
        returned = adapter.normalize_report(selected, "prove-add-two-mul", report, self.member, 1234, [])
        self.assertEqual(returned["artifacts"]["proof.lean"], PROOF)
        self.assertEqual(returned["observed"], {"wall_ms": 1234, "native_assurance": "NOT_RUN"})
        self.assertIn(adapter.PROVENANCE_ARTIFACT, returned["artifacts"])
        review = adapter.make_review(
            returned, "QUALIFIED", "INDEPENDENT_CHECK", "fixture reviewer", "Lean exited zero."
        )
        self.assertEqual(review["return_sha256"], sha256(encode(returned)))
        self.assertEqual(len(review["derivations"]), 1)

    def test_tampering_and_stale_bindings_fail_closed(self) -> None:
        self.make_campaign()
        selected, _ = self.schedule()
        report = self.report()
        report["artifacts"][0]["sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "artifact hash differs"):
            adapter.normalize_report(selected, "prove-add-two-mul", report, self.member, 1000, [])
        report = self.report()
        report["attempt"] = "um-stale"
        with self.assertRaisesRegex(ValueError, "different campaign, card or attempt"):
            adapter.normalize_report(selected, "prove-add-two-mul", report, self.member, 1000, [])

    def test_schema_rejects_unknown_fields(self) -> None:
        self.make_campaign()
        report = self.report(unexpected="not allowed")
        selected, _ = self.schedule()
        with self.assertRaises(ValidationError):
            adapter.normalize_report(selected, "prove-add-two-mul", report, self.member, 1000, [])

    def test_self_review_cannot_qualify(self) -> None:
        self.make_campaign()
        selected, _ = self.schedule()
        returned = adapter.normalize_report(
            selected, "prove-add-two-mul", self.report(), self.member, 1000, []
        )
        with self.assertRaisesRegex(ValueError, "self-review cannot qualify"):
            adapter.make_review(returned, "QUALIFIED", "SELF_REVIEW", "author", "self approval")

    def test_late_report_cannot_exceed_reservation(self) -> None:
        self.make_campaign()
        selected, _ = self.schedule()
        with self.assertRaisesRegex(ValueError, "exceeds"):
            adapter.normalize_report(
                selected, "prove-add-two-mul", self.report(), self.member, 600001, []
            )

    def test_adapter_command_line_workflow(self) -> None:
        self.make_campaign()
        program = PROJECT / "results/snakemath-ultramath/adapter.py"
        schedule_path = self.root / "schedule.json"
        plan_path = self.root / "plan.json"
        brief_path = self.root / "brief.md"

        def run(*arguments: str) -> dict:
            completed = subprocess.run(
                [sys.executable, str(program), *arguments],
                cwd=PROJECT,
                text=True,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
            )
            self.assertEqual(completed.returncode, 0, completed.stderr)
            return json.loads(completed.stdout)

        scheduled = run(
            "schedule",
            "--mathfile",
            str(self.mathfile),
            "--authority",
            str(self.authority),
            "--member-steps",
            "40",
            "--schedule-out",
            str(schedule_path),
            "--plan-out",
            str(plan_path),
        )
        self.assertEqual(scheduled["assignments"], 1)
        run("brief", "--schedule", str(schedule_path), "--card-id", "prove-add-two-mul", "--output", str(brief_path))
        self.assertIn("n + 2 * n = 3 * n", brief_path.read_text(encoding="utf-8"))
        report_path = self.root / "report.json"
        write_json(report_path, self.report())
        submission = self.root / "submission.json"
        normalized = run(
            "normalize",
            "--schedule",
            str(schedule_path),
            "--card-id",
            "prove-add-two-mul",
            "--report",
            str(report_path),
            "--artifact-root",
            str(self.member),
            "--wall-ms",
            "1234",
            "--output",
            str(submission),
        )
        review_path = self.root / "review.json"
        reviewed = run(
            "review",
            "--submission",
            str(submission),
            "--decision",
            "QUALIFIED",
            "--basis",
            "INDEPENDENT_CHECK",
            "--reviewer",
            "CLI fixture reviewer",
            "--findings",
            "Independent check attested by this fixture.",
            "--output",
            str(review_path),
        )
        self.assertEqual(reviewed["decision"], "QUALIFIED")
        self.assertEqual(len(normalized["derivations"]), 1)
        self.assertEqual(normalized["return_sha256"], decode(review_path.read_bytes())["return_sha256"])

    def test_real_snakemath_qualifies_packet_and_adaptive_followup(self) -> None:
        self.make_campaign(total_attempts=2, total_seconds=900, adaptive_policy=True)
        selected, _ = self.schedule()
        report = self.report(
            obligations=[
                {
                    "kind": "missing_lemma",
                    "claim": "main",
                    "detail": "Identify the arithmetic mechanism in a separate follow-up card.",
                }
            ]
        )
        proof_path = self.member / "proof.lean"
        checked = subprocess.run(
            ["lean", str(proof_path)], cwd=PROJECT, text=True, capture_output=True
        )
        self.assertEqual(checked.returncode, 0, checked.stderr)
        verification = self.root / "verification.txt"
        verification.write_text(
            "Independent coordinator check: `lean proof.lean` exited 0.\n"
            "The checked bytes are the report's proof.lean bytes.\n",
            encoding="utf-8",
        )
        returned = adapter.normalize_report(
            selected,
            "prove-add-two-mul",
            report,
            self.member,
            1234,
            [f"verification.txt={verification}"],
        )
        review = adapter.make_review(
            returned,
            "QUALIFIED",
            "INDEPENDENT_CHECK",
            "coordinator plus Lean",
            "Standalone source compiled unchanged with Lean; exact theorem and artifact hash checked.",
        )
        submissions = self.root / "submissions"
        reviews = self.root / "reviews"
        write_json(submissions / "prove-add-two-mul.json", returned)
        write_json(reviews / "prove-add-two-mul.json", review)

        dry = self.cli(
            "run",
            "--round",
            "r1",
            "--submissions",
            str(submissions),
            "--reviews",
            str(reviews),
            "--directory",
            str(self.root / "work"),
            "--dry-run",
        )
        self.assertEqual(dry["state"], "DRY_RUN")
        self.assertEqual(list(self.authority.glob("*.sqlite")), [])

        applied = self.cli(
            "run",
            "--round",
            "r1",
            "--submissions",
            str(submissions),
            "--reviews",
            str(reviews),
            "--directory",
            str(self.root / "work"),
        )
        self.assertEqual(applied["state"], "VERIFIED")
        c = app.load_campaign(self.mathfile)
        state = rounds.journal(c, rounds.authority_path(c, self.authority))
        self.assertEqual([event.action for event in state.events], ["reserve", "retained", "qualified"])
        self.assertEqual(len(state.proposals), 1)

        next_schedule, next_plan = self.schedule(max_swarms=2)
        self.assertEqual(len(next_schedule["assignments"]), 1)
        child = next_schedule["assignments"][0]
        self.assertTrue(child["card_id"].startswith("child-"), child)
        self.assertEqual(child["seconds"], 300)
        self.assertEqual(len(child["input_returns"]), 1)
        child_brief = adapter.make_brief(next_schedule, child["card_id"])
        self.assertIn("retained parent return", child_brief)
        self.assertIn("Identify the arithmetic mechanism", child_brief)
        self.assertIn("theorem add_two_mul (n : Nat)", child_brief)
        self.assertIn('"proof.lean":"import Mathlib', child_brief)
        deferred = {row["card_id"]: row["reason"] for row in next_schedule["deferred"]}
        self.assertEqual(deferred["prove-add-two-mul"], "QUALIFIED_RETURN")
        self.assertEqual(len(next_plan["followups"]), 1)

        derivation_id = review["derivations"][0]
        admissions = self.root / "admissions.json"
        write_json(
            admissions,
            {
                "schema": "snakemath/admissions-v1",
                "campaign_sha256": c.identity,
                "admitted": [derivation_id],
            },
        )
        assessed = self.cli("assess", "--admissions", str(admissions))
        self.assertEqual(assessed["claims"][0]["grounded"], True)
        self.assertEqual(assessed["claims"][0]["disposition"], "GROUNDED")

        archive = self.root / "research.zip"
        exported = self.cli("packet", "export", str(archive), "--admissions", str(admissions))
        verified = self.cli("packet", "verify", str(archive), "--admissions", str(admissions))
        self.assertEqual(exported["archive_sha256"], verified["archive_sha256"])
        self.assertEqual(exported["release"], "NOT_REQUESTED")
        receipts = list((self.root / "work").rglob("prove-add-two-mul.receipt"))
        self.assertEqual(len(receipts), 1)
        round_workspace = receipts[0].parent
        self.assertTrue((round_workspace / "followups.json").is_file())
        triage = list(round_workspace.glob("triage-child-*.json"))
        self.assertEqual(len(triage), 1)


if __name__ == "__main__":
    unittest.main(verbosity=2)
