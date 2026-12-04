#!/usr/bin/env python3
"""Read-only replay for the Erdos 398 handover bundle.

Validates bytes, ledgers and journals, then executes a fixed allow-list of
already-reviewed mathematical controls. It never starts/stops agents and never
writes a research journal, admission, ledger or canonical theorem.
"""
from __future__ import annotations

import argparse
import json
import os
import shutil
import sqlite3
import subprocess
import sys
import tempfile
from pathlib import Path, PurePosixPath
import hashlib


def sha(raw: bytes) -> str:
    return hashlib.sha256(raw).hexdigest()


def file_bytes(root: Path, relative: str) -> bytes:
    path = PurePosixPath(relative)
    assert not path.is_absolute() and ".." not in path.parts, relative
    target = root.joinpath(*path.parts)
    for candidate in (target, *target.parents):
        if candidate.exists():
            assert not candidate.is_symlink(), f"symlink in input: {target}"
    return target.read_bytes()


def document(root: Path, relative: str):
    return json.loads(file_bytes(root, relative))


def run_checked(argv: list[str], cwd: Path, expected_stdout: Path | None) -> dict:
    env = dict(os.environ, PYTHONDONTWRITEBYTECODE="1")
    done = subprocess.run(argv, cwd=cwd, env=env, capture_output=True)
    if done.returncode != 0:
        raise AssertionError(
            f"failed {argv!r}: exit={done.returncode}\n"
            + done.stderr.decode("utf-8", errors="replace")
        )
    if expected_stdout is not None:
        assert done.stdout == expected_stdout.read_bytes(), (
            f"stdout differs from retained evidence for {argv!r}"
        )
    return {
        "argv": argv,
        "cwd": str(cwd),
        "exit": done.returncode,
        "stdout_matches": expected_stdout is not None,
        "stderr_bytes": len(done.stderr),
    }


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent)
    parser.add_argument("--tests", action="store_true", help="run the 38+10 controller fixture tests (needs a Git worktree and Lean)")
    parser.add_argument("--sympy", action="store_true", help="also run the SymPy 1.14 lead control")
    parser.add_argument("--lean", action="store_true", help="also compile the two R1 normalization lemmas when Lean is available")
    args = parser.parse_args()
    root = args.root.resolve()
    assert (root / "MANIFEST.sha256").is_file(), f"not an unpacked evidence bundle: {root}"
    # Some strict legacy helpers resolve the member root from cwd intentionally.
    os.chdir(root)
    root_bin = sys.executable
    report = {"schema": "erdos398-handover-replay-v1", "root": str(root), "primitive_checks": [], "mathematical_controls": [], "optional": []}

    def ok(label: str) -> None:
        report["primitive_checks"].append(label)

    # Verify the external byte manifest first, before importing/executing code.
    count = 0
    for line in file_bytes(root, "MANIFEST.sha256").decode("utf-8").splitlines():
        digest, relative = line.split("  ", 1)
        assert sha(file_bytes(root, relative)) == digest, f"manifest mismatch: {relative}"
        count += 1
    assert count > 0
    ok(f"bundle_manifest: {count} files match")

    for relative in [
        "FormalConjectures/ErdosProblems/398.lean",
        "results/erdos398/round-03-synthesis/candidates/m1/synthesis.md",
        "results/erdos398/round-02-analytic/candidates/m2/report.md",
        "results/erdos398/sources/naciri-2025-brocard-ramanujan.pdf",
    ]:
        assert (root / relative).is_file(), relative
    assert sha(file_bytes(root, "FormalConjectures/ErdosProblems/398.lean")) == "bad00332795365b3d3b95594b1b169f4f88b51bd70bf71edd8227bec27bdf26a"
    assert "sorry" in file_bytes(root, "FormalConjectures/ErdosProblems/398.lean").decode()
    assert sha(file_bytes(root, "results/erdos398/round-03-synthesis/candidates/m1/synthesis.md")) == "d748329861c69604fdda04a15f743d7b48f04a009a33a12df6a68c941ea32c72"
    assert sha(file_bytes(root, "results/erdos398/round-02-analytic/candidates/m2/report.md")) == "bc6b8eb1f171be8afe2e781cce9301ad7405d2d6a844bfd52e5eaf5d3bf26438"
    assert sha(file_bytes(root, "results/erdos398/sources/naciri-2025-brocard-ramanujan.pdf")) == "5140d5f9df63b52e9555098fe5216fc230730efe932f9f8912ea45f7fe51fa31"
    ok("canonical, selected reports and Naciri source identities")

    sys.path.insert(0, str(root / "results/snakemath-ultramath"))
    import adapter_v2 as v2
    from harness_v2 import _read
    from snakemath import application as app, rounds
    from snakemath.core.wire import decode, encode, sha256

    for slug, expected_return in [
        ("round-02-analytic", "28641aa67b37dd3879992d974a0b63d359ffe3946af4af7d8c50fb1e389d0c63"),
        ("round-03-synthesis", "16b0aa55ea9030553cc8a59bb242bd0423605f0debb71787572291ebf84b8b3e"),
    ]:
        base = root / "results/erdos398" / slug
        returned = _read(base / "return.json")
        receipt = _read(base / "receipt.json")
        expected_review = v2.review_strict(returned, receipt, _read(base / "roster-v2.json"), base / "verification/manifest.json", base / "verification")
        saved_review = _read(base / "review.json")
        assert encode(expected_review) == encode(saved_review)
        assert sha256(encode(returned)) == expected_return == receipt["return_sha256"] == saved_review["return_sha256"]
        assert returned["observed"]["native_assurance"] == "NOT_RUN"
        report_dict = _read(base / "member-report.json")
        member_root = root / receipt["candidate"]["artifact_root"]
        for artifact in report_dict["artifacts"]:
            assert sha(file_bytes(member_root, artifact["path"])) == artifact["sha256"] == sha256(returned["artifacts"][artifact["name"]].encode())
        raw_report = base / "candidates" / receipt["candidate"]["member"] / "raw-submission.txt"
        assert sha256(raw_report.read_bytes()) == receipt["raw_report_sha256"]
        v2.GateLog(base / "events.jsonl", base / "head.json").verify()
        c = app.load_campaign(base / "campaign/Mathfile.yaml")
        rounds.verify_source(c)
        databases = sorted((base / "authority").glob("*.sqlite"))
        assert len(databases) == 1
        con = sqlite3.connect(f"file:{databases[0]}?mode=ro", uri=True)
        try:
            assert con.execute("select selection from campaign").fetchall() == [(c.identity,)]
            payloads = [decode(raw[0]) for raw in con.execute("select payload from events order by seq")]
        finally:
            con.close()
        state = rounds.validate_history(c, payloads)
        assert [record["action"] for record in payloads] == ["reserve", "retained", "qualified"]
        assert state.events[-1].attempt == returned["attempt"]
        expected_round = "r2" if slug == "round-02-analytic" else "r3"
        assert state.events[-1].lane == next(card.id for card in rounds.cards(c) if card.round == expected_round)
        ok(f"{slug}: strict review, exact artifacts, raw report, gate log and validated authority history (read-only)")

    assert _read(root / "results/erdos398/round-01-invariants/result.json")["workflow_state"] == "NOT_INGESTED"
    archive = root / "results/erdos398/round-03-synthesis/superseded/01-m2-algebraic-gap"
    old_return = decode((archive / "return.json").read_bytes())
    assert sha256(encode(old_return)) == "77b0b82894f65a9dc8360cc3abb82bdca8bde472ccb7bd82bf49263345901477"
    assert _read(archive / "receipt.json")["candidate"]["member"] == "m2"
    assert "denied" in (archive / "lead-disposition.md").read_text().lower() or "reject" in (archive / "lead-disposition.md").read_text().lower()
    ok("R1 failed-wall-budget history and R3 rejected m2 preserved")

    ledger_done = subprocess.run(
        [root_bin, str(root / ".skill/siege-workflow/scripts/ledger.py"), "gate", str(root / "results/erdos398/research-ledger")],
        cwd=root,
        capture_output=True,
    )
    assert ledger_done.returncode == 0, ledger_done.stderr.decode("utf-8", errors="replace")
    assert b"NOT YET: the goal #1 is open" in ledger_done.stdout
    ok("Siege ledger remains NOT YET on full Brocard goal")

    scratch = root / ".scratch/handover-replay"
    scratch.mkdir(parents=True, exist_ok=True)
    temporary = tempfile.TemporaryDirectory(dir=scratch)
    scratch_dir = Path(temporary.name)
    try:
        math_specs = [
            ("R1 finite structural control", root / "results/erdos398/round-01-invariants/candidates/m2/m2-bounded-check.py", None),
            ("R2 selected exact control", root / "results/erdos398/round-02-analytic/candidates/m2/verify.py", root / "results/erdos398/round-02-analytic/candidates/m2/verification-output.json"),
            ("R2 accepted shadow exact control", root / ".ultramath/smx7gg08g/m2/boundary_checks.py", root / ".ultramath/smx7gg08g/m2/boundary_checks.out"),
            ("R3 corrected m1 exact control", root / "results/erdos398/round-03-synthesis/candidates/m1/exact_control.py", root / "results/erdos398/round-03-synthesis/candidates/m1/exact-control.stdout"),
            ("R3 rejected m2 finite examples only", root / "results/erdos398/round-03-synthesis/candidates/m2/control.py", root / "results/erdos398/round-03-synthesis/candidates/m2/control.stdout"),
            ("R3 independent shadow exact control", root / ".ultramath/smx7hjp6p/m1/independent_control.py", root / ".ultramath/smx7hjp6p/m1/independent_control.json"),
            ("R3 exact algebraic countercheck", root / ".ultramath/smx7hjp6p/m1/algebraic_step_control.py", root / ".ultramath/smx7hjp6p/m1/algebraic_step_control.stdout"),
        ]
        for label, script, expected in math_specs:
            done = run_checked([root_bin, str(script)], root, expected)
            report["mathematical_controls"].append({"label": label, **done})
            print(f"PASS {label}")

        # Primary R2 m1 writes its output beside the running cwd, so use an
        # independent scratch directory, not a member-controlled root.
        m1 = scratch_dir / "primary-r2-m1"
        m1.mkdir()
        shutil.copyfile(root / ".ultramath/smx7fgh1w/m1/verify.py", m1 / "verify.py")
        done = run_checked([root_bin, "verify.py"], m1, root / ".ultramath/smx7fgh1w/m1/run.log")
        assert (m1 / "verification-output.json").read_bytes() == (root / ".ultramath/smx7fgh1w/m1/verification-output.json").read_bytes()
        report["mathematical_controls"].append({"label": "R2 primary m1 exact control", **done})
        print("PASS R2 primary m1 exact control")
    finally:
        temporary.cleanup()

    if args.sympy:
        done = run_checked([root_bin, str(root / "results/erdos398/round-02-analytic/verification/lead_controls.py")], root, root / "results/erdos398/round-02-analytic/verification/logs/lead-independent-controls.stdout")
        report["optional"].append({"label": "SymPy 1.14 independent controls", **done})
        print("PASS optional SymPy controls")
    if args.lean:
        lean = shutil.which("lean")
        if lean is None:
            report["optional"].append({"label": "R1 normalization lemmas", "status": "SKIPPED_NO_LEAN"})
            print("SKIP R1 Lean normalization: Lean unavailable")
        else:
            done = run_checked([lean, str(root / "results/erdos398/round-01-invariants/candidates/m2/m2-normalized-invariants.lean")], root, None)
            report["optional"].append({"label": "R1 normalization lemmas only", **done})
            print("PASS optional R1 normalization lemmas (not Brocard)")
    if args.tests:
        test_tmp = root / ".scratch/handover-controller-tests"
        test_tmp.mkdir(parents=True, exist_ok=True)
        env = dict(os.environ, PYTHONDONTWRITEBYTECODE="1", TMPDIR=str(test_tmp))
        # test imports and fixture initialization genuinely require a Git HEAD.
        head = subprocess.run(["git", "rev-parse", "HEAD"], cwd=root, capture_output=True)
        if head.returncode != 0:
            raise AssertionError("--tests requires a real Git worktree; read-only replay does not")
        for name in ["test_adapter_v2.py", "test_harness_v2.py"]:
            done = subprocess.run([root_bin, str(root / "results/snakemath-ultramath" / name)], cwd=root, env=env, capture_output=True)
            if done.returncode != 0:
                raise AssertionError(f"{name} failed:\n" + done.stderr.decode("utf-8", errors="replace"))
            report["optional"].append({"label": name, "exit": done.returncode, "stderr": done.stderr.decode()})
            print(f"PASS controller fixture suite {name}")
    print(json.dumps(report, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (AssertionError, ValueError, KeyError, OSError, sqlite3.Error, subprocess.CalledProcessError, ImportError) as exc:
        print(f"REPLAY FAILED: {exc}", file=sys.stderr)
        raise SystemExit(1)
