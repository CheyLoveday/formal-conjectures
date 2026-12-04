#!/usr/bin/env python3
"""Lead-controlled harness for the coordinate-snakemath-ultramath skill.

The harness creates and validates fixtures, records actual launch receipts,
normalizes candidates, performs explicit checks, and invokes SnakeMath only
through logged lead-selected commands. It cannot start or stop Ultramath swarms.
"""

from __future__ import annotations

import argparse
import copy
import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path
from typing import Any

import jsonschema
import yaml

import adapter_v2 as v2
from snakemath import application as app, rounds
from snakemath.core.wire import decode, encode, sha256
from snakemath.packet import publish_new, read_local

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
MODEL = "moonshotai/kimi-k3.1-pro"


def _read(path: Path) -> Any:
    return decode(read_local(path.parent.resolve(strict=True), path.name))


def _write(path: Path, value: Any) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    publish_new(path, encode(value))


def _replace_own(path: Path, value: Any) -> None:
    """Atomically replace only this harness's explicitly owned result files."""
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, name = tempfile.mkstemp(dir=path.parent, prefix=f".{path.name}-")
    try:
        with os.fdopen(fd, "wb") as stream:
            stream.write(encode(value))
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(name, path)
    finally:
        if os.path.exists(name):
            os.unlink(name)


class HarnessWorkflow:
    def __init__(self, root: Path) -> None:
        self.root = root
        self.mathfile = root / "campaign/Mathfile.yaml"
        self.authority = root / "authority"
        self.schedule_path = root / "schedule-v1.json"
        self.plan_path = root / "plan.json"
        self.requested_path = root / "launch-requested.json"
        self.roster_path = root / "roster-v2.json"

    @classmethod
    def initialize(cls, root: Path, card_spec: dict[str, Any] | None = None) -> "HarnessWorkflow":
        if root.exists():
            raise ValueError("refusing to initialize an occupied harness destination")
        self = cls(root)
        self.authority.mkdir(parents=True)
        (root / "campaign").mkdir()
        source = (
            "Controlled v2 operational stress run.\n"
            "For every natural number n, n + 3 * n = 4 * n.\n"
            "Exact declaration: theorem add_three_mul (n : Nat) : n + 3 * n = 4 * n.\n"
            "No sorry, admit, new axioms, unsafe shortcuts or changed statement.\n"
        ).encode()
        (root / "campaign/statement.md").write_bytes(source)
        revision = sha256(source)
        commit = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=PROJECT, text=True).strip()
        card = {
            "id": "prove-add-three-mul",
            "round": "r1",
            "obligation": "main",
            "gap": "open_premise",
            "route": "missing_lemma",
            "representation": "Lean 4 source",
            "preservation": "exact statement revision",
            "method": "Prove the exact identity with independent shadow checks and monitored execution.",
            "inputs": [revision],
            "conclusions": ["main"],
            "adverse": "Wrong root, changed statement, missing receipt or unverified report is not qualified.",
            "stop": "Stop at 900 seconds or after a checked candidate and shadow checking.",
            "reentry": "Resume the same attempt only after roster/current-state reconciliation.",
            "return_contract": "Standalone Lean file importing Mathlib and declaring add_three_mul exactly.",
            "seconds": 900,
            "parent": None,
        }
        value = {
            "schema": "snakemath/campaign-v2",
            "campaign": "v2-operational-harness-control",
            "claims": [{"lane": "main", "claim": "integration/add_three_mul", "revision": revision, "scope": "universal"}],
            "derivations": [],
            "budget": {"per_lane": 1, "total_attempts": 1, "seconds_per_attempt": 900, "total_seconds": 900},
            "members": {"statement.md": {"bytes": len(source), "sha256": revision}},
            "research": {
                "source": {"owner": "project-controlled-v2-harness", "commit": commit, "path": "results/snakemath-ultramath/harness_v2.py", "member": "statement.md", "sha256": revision},
                "allocation": {"id": "v2-stress-control", "authority_sha256": sha256(str(self.authority.resolve()).encode())},
                "cards": [card],
            },
        }
        if card_spec is not None:
            source = card_spec["statement"].encode("utf-8") if isinstance(card_spec["statement"], str) else card_spec["statement"]
            (root / "campaign/statement.md").write_bytes(source)
            revision = sha256(source)
            card.update(card_spec["card"])
            card["inputs"] = [revision]
            value["campaign"] = card_spec.get("campaign", value["campaign"])
            value["claims"][0].update(card_spec.get("claim", {}))
            value["claims"][0]["revision"] = revision
            card["obligation"] = value["claims"][0]["lane"]
            card["conclusions"] = [value["claims"][0]["lane"]]
            value["research"]["source"].update(card_spec.get("source", {}))
            value["research"]["source"]["sha256"] = revision
            value["research"]["source"]["member"] = "statement.md"
            value["members"] = {"statement.md": {"bytes": len(source), "sha256": revision}}
            seconds = card["seconds"]
            value["budget"].update(
                card_spec.get(
                    "budget",
                    {
                        "seconds_per_attempt": seconds,
                        "total_seconds": seconds,
                    },
                )
            )
            (root / "role-policy.json").write_text(json.dumps(card_spec.get("roles", {}), sort_keys=True) + "\n")
        self.mathfile.write_text(yaml.safe_dump(value, sort_keys=False), encoding="utf-8")
        return self
    def _schedule(self) -> tuple[dict[str, Any], dict[str, Any]]:
        return _read(self.schedule_path), _read(self.plan_path)

    def _card_id(self) -> str:
        return yaml.safe_load(self.mathfile.read_text())["research"]["cards"][0]["id"]

    def _round_id(self) -> str:
        selected = [card for card in rounds.cards(app.load_campaign(self.mathfile)) if card.id == self._card_id()]
        if len(selected) != 1:
            raise ValueError("the selected card must have exactly one governed round")
        return selected[0].round

    def _requested(self) -> dict[str, Any]:
        return _read(self.requested_path)

    def _role_settings(self, role: str, defaults: dict[str, Any]) -> dict[str, Any]:
        policy_path = self.root / "role-policy.json"
        policy = _read(policy_path) if policy_path.exists() else {}
        allowed = {"members", "minutes", "member_steps", "model"}
        row = dict(defaults)
        row.update({key: value for key, value in policy.get(role, {}).items() if key in allowed})
        return row

    def _roster(self) -> dict[str, Any]:
        return _read(self.roster_path)

    def _log(self) -> v2.GateLog:
        return v2.GateLog(self.root / "events.jsonl", self.root / "head.json", actor="lead-harness")

    def _record(self, event_type: str, state: str, context: str, detail: dict[str, Any]) -> None:
        self._log().append(event_type, state, self._requested()["attempt"], context, detail)

    def _current(self) -> tuple[dict[str, Any], list[dict[str, Any]]]:
        c = app.load_campaign(self.mathfile)
        state = rounds.journal(c, rounds.authority_path(c, self.authority))
        return rounds.planned(c, state), list(state.records)

    def requested(self) -> Path:
        if (self.root / "launch-request.json").exists():
            previous_schedule, previous_plan = self._schedule()
            schedule, plan = v2_adapter_make_schedule(self)
            if encode(previous_schedule) != encode(schedule) or encode(previous_plan) != encode(plan):
                context = v2._launch_context(previous_schedule, self._requested(), plan)
                self._log().append("LAUNCH", "DENIED", self._requested()["attempt"], context, {
                    "error": "campaign/state changed after freeze; initialize a fresh harness rather than overwrite the request"
                })
                raise ValueError("campaign/state changed after freeze; initialize a fresh harness")
            return self.root / "launch-request.json"
        schedule, plan = v2_adapter_make_schedule(self)
        a = schedule["assignments"][0]
        requested = {
            "schema": "snakemath-ultramath/launch-roster-v2",
            "schedule_sha256": sha256(encode(schedule)),
            "attempt": a["attempt"],
            "active_member_cap": schedule["limits"]["active_member_cap"],
            "externally_active_members": schedule["limits"]["externally_active_members"],
            "external_allocations": [],
            "launches": [
                {"role": role, "requested": self._role_settings(role, defaults)}
                for role, defaults in (
                    ("primary", {"members": a["members"], "minutes": a["minutes"], "member_steps": a["member_steps"], "model": MODEL}),
                    ("shadow", {"members": 2, "minutes": min(12, a["minutes"]), "member_steps": 30, "model": MODEL}),
                    ("monitor", {"members": 1, "minutes": min(12, a["minutes"]), "member_steps": 30, "model": MODEL}),
                )
            ],
        }
        log = self._log()
        context = sha256(encode(schedule))

        def operation() -> tuple[Any, dict[str, Any]]:
            result = v2.requested_launch_preflight(
                schedule, requested, plan, plan, authority=self.authority
            )
            # Publish only a validated request. Failed draft schedules and role
            # policies never become the input for actual delegation.
            _write(self.schedule_path, schedule)
            _write(self.plan_path, plan)
            _write(self.requested_path, requested)
            _write(self.roster_path, requested)
            safe = v2.make_safe_brief(schedule, a["card_id"])
            (self.root / "brief.md").write_text(safe, encoding="utf-8")
            task = {
                "schema": "snakemath-ultramath/lead-launch-request-v2",
                "attempt": a["attempt"],
                "card_id": a["card_id"],
                "context_sha256": result,
                "task_brief": "brief.md",
                "controller_skill": ".skill/coordinate-snakemath-ultramath/SKILL.md",
                "runbook": ".skill/coordinate-snakemath-ultramath/runbooks/controlled-ensemble.md",
                "requested_launches": requested["launches"],
            }
            _write(self.root / "launch-request.json", task)
            return result, {"request_sha256": sha256(encode(task)), "brief_sha256": sha256(safe.encode())}

        result = v2.guarded(log, "LAUNCH", a["attempt"], context, operation)
        return self.root / "launch-request.json"

    def capture_actual(
        self,
        role: str,
        launch: dict[str, Any],
        *,
        deadline_at_ms: int,
        minutes: int,
        members: list[str],
        member_steps: int,
        model: str,
        directions: dict[str, str] | None = None,
    ) -> None:
        requested = next(l for l in self._requested()["launches"] if l["role"] == role)
        supplied = {
            "members": len(members),
            "minutes": minutes,
            "member_steps": member_steps,
            "model": model,
        }
        def operation() -> tuple[Any, dict[str, Any]]:
            roster = self._roster()
            entry = next(l for l in roster["launches"] if l["role"] == role)
            if "actual" in entry:
                raise ValueError(f"duplicate actual {role} capture is not a new launch")
            if any(requested["requested"][key] != value for key, value in supplied.items()):
                raise ValueError(f"actual launch limits differ from checked request: {supplied}")
            # Current host receipts reserve two budget units per member step.
            # Compare the returned value against that convention, independently
            # of wall time or the requested member field.
            expected_budget = len(members) * member_steps * 2
            if launch["budget"] != expected_budget:
                raise ValueError(
                    f"actual host budget {launch['budget']} differs from expected {expected_budget}"
                )
            entry["actual"] = {
                "swarm": launch["swarm"],
                **supplied,
                "started_at_ms": deadline_at_ms - minutes * 60_000,
                "members_detail": [
                    {
                        "member": member,
                        "direction": (directions or {}).get(member, "pending-direction"),
                        "artifact_root": f".ultramath/{launch['swarm']}/{member}",
                        "status": "RUNNING",
                    }
                    for member in members
                ],
            }
            _replace_own(self.roster_path, roster)
            if role == "primary":
                (self.root / "primary-swarm.txt").write_text(entry["actual"]["swarm"] + "\n")
            return entry["actual"], {"role": role, "swarm": entry["actual"]["swarm"], "supplied": supplied}

        schedule, plan = self._schedule()
        roster = self._roster()
        v2.guarded(
            self._log(),
            "LAUNCH",
            self._requested()["attempt"],
            v2._launch_context(schedule, roster, plan),
            operation,
        )

    def set_directions(self, role: str, directions: dict[str, str]) -> None:
        roster = self._roster()
        entry = next(l for l in roster["launches"] if l["role"] == role)
        for member in entry["actual"]["members_detail"]:
            if member["member"] not in directions:
                raise ValueError("direction mapping is incomplete")
            if directions[member["member"]].strip() in ("", "pending-direction"):
                raise ValueError("a nonempty registered direction is required")
            member["direction"] = directions[member["member"]]
            member["status"] = "SUBMITTED"
        _replace_own(self.roster_path, roster)

    def _ready(self) -> tuple[dict[str, Any], dict[str, Any], dict[str, Any], str]:
        schedule, plan = self._schedule()
        roster = self._roster()
        current, records = self._current()
        log = self._log()
        def operation() -> tuple[Any, dict[str, Any]]:
            if any("actual" not in entry for entry in roster["launches"]):
                raise ValueError("actual roster is incomplete for primary/shadow/monitor")
            if any(
                member["direction"].strip() == "pending-direction"
                for entry in roster["launches"]
                for member in entry["actual"]["members_detail"]
            ):
                raise ValueError("registered member directions must be reconciled before normalization")
            context = v2.launch_preflight(schedule, roster, plan, current, authority=self.authority)
            return context, {"actual_roster": "reconciled"}
        context = v2.guarded(log, "LAUNCH", roster["attempt"], v2._launch_context(schedule, roster, plan), operation)
        return schedule, roster, current, context

    def _supersede_preapplication_receipts(self, attempt: str, context: str) -> None:
        """Archive an incomplete roster version before re-normalizing it.

        Direction registration commonly completes after the first launch. If it
        arrives after normalization, the receipt/roster no longer matches. This
        is a denied stage in unapplied history—not a new attempt or authorization
        to mutate returned bytes.
        """
        receipt_path = self.root / "receipt.json"
        roster = self._roster()
        if not receipt_path.exists():
            return
        prior = _read(receipt_path)
        current_hash = sha256(encode(roster))
        if prior["roster_sha256"] == current_hash:
            return
        archive = self.root / "superseded" / f"{len(list((self.root / 'superseded').glob('*'))) + 1:02d}"
        archive.mkdir(parents=True)
        for relative in ("return.json", "receipt.json", "review.json", "verification/manifest.json"):
            source = self.root / relative
            if source.exists():
                os.replace(source, archive / Path(relative).name)
        report = {
            "previous_receipt_sha256": sha256(encode(prior)),
            "previous_roster_sha256": prior["roster_sha256"],
            "current_roster_sha256": current_hash,
            "reason": "Directions and actual roster identities were reconciled before application. Previous receipt was not current for the pending preflight, so its stage was denied and a new normalization is required—not a change to an accepted attempt.",
        }
        self._log().append("NORMALIZE", "REPORTED", attempt, context, report)

    def normalize(
        self,
        report: dict[str, Any],
        artifact_root: Path,
        raw_report_path: Path,
        observed_at_ms: int,
    ) -> tuple[dict[str, Any], dict[str, Any]]:
        schedule, roster, current, context = self._ready()
        self._supersede_preapplication_receipts(report["attempt"], context)
        log = self._log()

        def operation() -> tuple[Any, dict[str, Any]]:
            returned, receipt = v2.normalize_strict(
                schedule, roster, self._schedule()[1], current, report, artifact_root, raw_report_path,
                observed_at_ms, [f"lead-verification.txt={self.root / 'verification.txt'}"] if (self.root / "verification.txt").exists() else [],
                authority=self.authority,
            )
            _write(self.root / "return.json", returned)
            _write(self.root / "receipt.json", receipt)
            return (returned, receipt), {"return_sha256": receipt["return_sha256"]}

        return v2.guarded(log, "NORMALIZE", report["attempt"], context, operation)

    def check_and_review(self, returned: dict[str, Any], receipt: dict[str, Any], artifact: str) -> dict[str, Any]:
        roster = self._roster()
        member = (self.root / "verification" / "logs")
        member.mkdir(parents=True, exist_ok=True)
        relative = next(row["path"] for row in _read(self.root / "member-report.json")["artifacts"] if row["name"] == artifact)
        candidate_root = v2._canonical_member_root(PROJECT, receipt["candidate"]["artifact_root"])
        proof = candidate_root / relative
        command = ["lean", str(proof)]
        completed = subprocess.run(command, cwd=PROJECT, capture_output=True)
        stdout = (self.root / "verification/logs/compile.stdout")
        stderr = (self.root / "verification/logs/compile.stderr")
        stdout.write_bytes(completed.stdout)
        stderr.write_bytes(completed.stderr)
        if completed.returncode != 0:
            self._log().append("REVIEW", "DENIED", returned["attempt"], receipt["launch_context_sha256"], {
                "error": "explicit lead Lean check failed",
                "exit_code": completed.returncode,
                "stdout_sha256": sha256(completed.stdout),
                "stderr_sha256": sha256(completed.stderr),
            })
            raise ValueError("explicit lead Lean check failed; review denied")
        toolchain = subprocess.check_output(["lean", "--version"], cwd=PROJECT, text=True).strip()
        derivations = [app.parse_derivation(row).identity for row in returned.get("derivations", [])]
        check = {
            "id": "lead-exact-byte-lean-check",
            "kind": "compile" if returned["kind"] == "proof_candidate" else "witness_check",
            "command": " ".join(command),
            "exit_code": completed.returncode,
            "outcome": "PASS",
            "evidence_status": "CURRENT",
            "target": {"artifact": artifact, "sha256": sha256(returned["artifacts"][artifact].encode())},
            "stdout": {"path": "logs/compile.stdout", "sha256": sha256(completed.stdout)},
            "stderr": {"path": "logs/compile.stderr", "sha256": sha256(completed.stderr)},
            "derivation_ids": derivations,
        }
        manifest = {
            "schema": "snakemath-ultramath/verification-manifest-v2",
            "return_sha256": sha256(encode(returned)),
            "candidate": {key: receipt["candidate"][key] for key in ("swarm", "member", "direction")},
            "reviewer": {
                "identity": "lead-harness-explicit-check",
                "role": "lead",
                "independence_basis": "The lead did not author the candidate; executed Lean on exact member bytes. Shadow findings remain separate supporting evidence, not claimed command authorship.",
            },
            "basis": "INDEPENDENT_CHECK",
            "toolchain": toolchain,
            "checks": [check],
            "limitations": "Mechanical check only. Independent semantic review and fresh-context isolation are separate evidence lanes.",
            "release": "NOT_REQUESTED",
            "owner_acceptance": "NOT_REQUESTED",
        }
        manifest_path = self.root / "verification/manifest.json"
        _write(manifest_path, manifest)
        context = self._schedule()[1]["checkpoint_sha256"]
        def operation() -> tuple[Any, dict[str, Any]]:
            review = v2.review_strict(returned, receipt, roster, manifest_path, self.root / "verification")
            _write(self.root / "review.json", review)
            return review, {"return_sha256": review["return_sha256"], "review_sha256": sha256(encode(review))}
        return v2.guarded(self._log(), "REVIEW", returned["attempt"], receipt["launch_context_sha256"], operation)

    def ingest(self, returned: dict[str, Any], receipt: dict[str, Any]) -> dict[str, Any]:
        schedule = _read(self.schedule_path)
        persisted = _read(self.plan_path)
        current, records = self._current()
        manifest = self.root / "verification/manifest.json"
        roster = self._roster()
        context = receipt["launch_context_sha256"]
        def preflight_operation() -> tuple[Any, dict[str, Any]]:
            mode = v2.ingestion_preflight(
                schedule, persisted, current, returned, _read(self.root / "review.json"), receipt,
                roster, manifest, self.root / "verification", records, authority=self.authority,
            )
            return mode, {"mode": mode}
        mode = v2.guarded(self._log(), "PREFLIGHT", returned["attempt"], context, preflight_operation)
        _write(self.root / f"submissions/{self._card_id()}.json", returned)
        _write(self.root / f"reviews/{self._card_id()}.json", _read(self.root / "review.json"))
        env = dict(os.environ, TMPDIR=str(self.root / "tmp"))
        (self.root / "tmp").mkdir(exist_ok=True)
        base = [
            str(Path(sys.executable).with_name("snakemath")), "--mathfile", str(self.mathfile),
            "--authority", str(self.authority), "run", "--round", self._round_id(),
            "--submissions", str(self.root / "submissions"), "--reviews", str(self.root / "reviews"),
            "--directory", str(self.root / "work"),
        ]
        before = os.environ.get("TMPDIR")
        os.environ.update(env)
        try:
            v2.run_and_log(self._log(), "DRY_RUN", returned["attempt"], context, base + ["--dry-run"], cwd=PROJECT)
            result = v2.run_and_log(self._log(), "APPLY", returned["attempt"], context, base, cwd=PROJECT)
        finally:
            if before is None:
                os.environ.pop("TMPDIR", None)
            else:
                os.environ["TMPDIR"] = before
        applied = decode(result.stdout)
        current_plan, current_records = self._current()
        retry = v2.ingestion_preflight(
            schedule, persisted, current_plan, returned, _read(self.root / "review.json"), receipt,
            roster, manifest, self.root / "verification", current_records, authority=self.authority,
        )
        summary = {"workflow_state": applied["state"], "dry_run": "VERIFIED", "apply": "VERIFIED", "retry_mode": retry}
        if retry != "IDEMPOTENT_RECORDED":
            raise ValueError("fresh authority record did not support exact idempotent retry")
        _write(self.root / "result.json", summary)
        return summary


def v2_adapter_make_schedule(self: HarnessWorkflow) -> tuple[dict[str, Any], dict[str, Any]]:
    """Version-pin v2 schedule construction without exposing new SnakeMath state."""
    import adapter as v1

    policy_path = self.root / "role-policy.json"
    primary_policy = _read(policy_path).get("primary", {}) if policy_path.exists() else {}
    return v1.make_schedule(
        self.mathfile,
        self.authority,
        active_member_cap=8,
        max_swarms=1,
        members_per_swarm=primary_policy.get(
            "members", 2
        ),
        member_steps=primary_policy.get("member_steps", 30),
        externally_active_members=0,
    )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    init_cmd = commands.add_parser("initialize")
    init_cmd.add_argument("root", type=Path)
    requested_cmd = commands.add_parser("requested")
    requested_cmd.add_argument("root", type=Path)
    capture = commands.add_parser("capture")
    capture.add_argument("root", type=Path)
    capture.add_argument("--role", choices=("primary", "shadow", "monitor"), required=True)
    capture.add_argument("--swarm", required=True)
    capture.add_argument("--deadline-at-ms", type=int, required=True)
    capture.add_argument("--budget", type=int, required=True)
    capture.add_argument("--minutes", type=int, required=True)
    capture.add_argument("--members", nargs="+", required=True)
    capture.add_argument("--member-steps", type=int, required=True)
    capture.add_argument("--model", required=True)
    args = parser.parse_args(argv)
    if args.command == "initialize":
        HarnessWorkflow.initialize(args.root)
        result = {"initialized": str(args.root)}
    elif args.command == "requested":
        result = {"launch_request": str(HarnessWorkflow(args.root).requested())}
    else:
        h = HarnessWorkflow(args.root)
        h.capture_actual(args.role, {"swarm": args.swarm, "budget": args.budget}, deadline_at_ms=args.deadline_at_ms, minutes=args.minutes, members=args.members, member_steps=args.member_steps, model=args.model)
        result = {"captured": args.role, "swarm": args.swarm}
    print(encode(result).decode("ascii"), end="")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (ValueError, TypeError, OSError, jsonschema.ValidationError, subprocess.CalledProcessError) as exc:
        print(f"{Path(__file__).name}: {exc}", file=sys.stderr)
        raise SystemExit(1)
