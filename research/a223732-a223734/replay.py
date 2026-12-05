"""Replay the received packet in a work copy and compare its mathematical outputs."""

import argparse
import csv
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import platform
import shutil
import stat
import subprocess
import sys
import tempfile
from zipfile import ZipFile


PACKET = "A223732_A223733_A223734_first_attack_2026-12-04"
ROOT = "a223732_a223734_first_attack_2026-12-04"
ARCHIVE_SHA256 = "7a223d2af8f6c15dc79a1500e49d47316eac8a858b1a0197209dd364b9037abd"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def read_packet(archive, manuscript):
    if digest(archive.read_bytes()) != ARCHIVE_SHA256:
        raise ValueError("Expected the received archive bytes")
    with ZipFile(archive) as zip_file:
        payload = {}
        for entry in zip_file.infolist():
            path = PurePosixPath(entry.filename)
            if (path.parts[:1] != (ROOT,) or len(path.parts) < 2
                    or ".." in path.parts or "\\" in entry.filename
                    or not stat.S_ISREG(entry.external_attr >> 16)):
                raise ValueError(f"Invalid archive member {entry.filename!r}")
            relative = path.relative_to(ROOT).as_posix()
            if relative in payload:
                raise ValueError(f"Duplicate archive member {relative}")
            payload[relative] = zip_file.read(entry)
    manifest = json.loads(payload["MANIFEST.json"])["files"]
    expected = {entry["path"]: (entry["bytes"], entry["sha256"]) for entry in manifest}
    observed = {path: (len(data), digest(data)) for path, data in payload.items()
                if path != "MANIFEST.json"}
    if len(expected) != len(manifest) or expected != observed:
        raise ValueError("Archive members differ from the source manifest")
    if manuscript.read_bytes() != payload["PROOF.md"]:
        raise ValueError("Standalone manuscript differs from archive PROOF.md")
    return payload


def read_received_packet():
    intake = Path(__file__).resolve().with_name("intake")
    return read_packet(intake / (PACKET + ".zip"), intake / (PACKET + ".md"))


def run(label, command, directory, evidence, input_text=None):
    completed = subprocess.run(command, cwd=directory, input=input_text,
                               stdin=subprocess.DEVNULL if input_text is None else None,
                               text=True, capture_output=True, check=False)
    (evidence / f"{label}.stdout").write_text(completed.stdout)
    (evidence / f"{label}.stderr").write_text(completed.stderr)
    status = {"command": command, "exit_code": completed.returncode}
    (evidence / f"{label}.json").write_text(json.dumps(status, indent=2) + "\n")
    completed.check_returncode()
    return completed.stdout


def compare(payload, directory, files, volatile=frozenset()):
    identical = []
    for path in files:
        original = payload[path]
        regenerated = (directory / path).read_bytes()
        if path.rsplit("/", 1)[-1] in {"report.json", "summary.json"} and volatile:
            expected = json.loads(original)
            observed = json.loads(regenerated)
            for name in volatile:
                expected.pop(name, None)
                observed.pop(name, None)
            matches = observed == expected
        else:
            matches = regenerated == original
        if not matches:
            raise ValueError(f"Fresh output differs: {path}")
        identical.append(path)
    return identical


def pari_class_numbers(directory, evidence):
    gp = shutil.which("gp")
    if gp is None:
        return {"status": "unavailable", "reason": "gp absent from PATH"}
    orders = directory / "root/results/quadratic_orders.csv"
    with orders.open(newline="") as stream:
        rows = list(csv.DictReader(stream))
    pairs = [(int(row["D"]), int(row["h_order"])) for row in rows]
    # PARI documents the Shanks computation as unconditional for |D| < 2e10.
    if any(not -20_000_000_000 < d < 0 for d, _ in pairs):
        raise ValueError("Discriminant outside PARI's documented unconditional range")
    queries = "\n".join(f'print({d}, " ", qfbclassno({d}))' for d, _ in pairs)
    stdout = run("pari", [gp, "-q", "-f"], directory, evidence, queries + "\nquit\n")
    if [tuple(map(int, line.split())) for line in stdout.splitlines()] != pairs:
        raise ValueError("PARI's exact class number list differs from the order ledger")
    version = subprocess.run([gp, "--version"], text=True, capture_output=True, check=True)
    return {"status": "matched", "orders": len(pairs),
            "version": (version.stdout + version.stderr).strip()}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, required=True, help="new evidence directory")
    args = parser.parse_args()
    evidence = args.out.resolve()
    evidence.mkdir(parents=True, exist_ok=False)
    payload = read_received_packet()
    (evidence / "intake.json").write_text(json.dumps({
        "archive": PACKET + ".zip", "sha256": ARCHIVE_SHA256,
        "verified_manifest_members": len(payload) - 1,
        "manifest_sha256": digest(payload["MANIFEST.json"]),
        "standalone_proof_sha256": digest(payload["PROOF.md"]),
    }, indent=2) + "\n")
    # The packet's scripts write output relative to their own file locations.
    # All execution therefore uses this disposable extraction, not the source.
    with tempfile.TemporaryDirectory(prefix="a22373x-replay-") as tmp:
        directory = Path(tmp)
        for path, data in payload.items():
            destination = directory / path
            destination.parent.mkdir(parents=True, exist_ok=True)
            destination.write_bytes(data)
        if os.environ.get("PYTHONOPTIMIZE"):
            raise ValueError("Replay requires Python assertions enabled")
        python = [sys.executable, "-B", "-I"]
        commands = (
            ("classify", ["root/classify.py"]),
            ("census", ["agent_compute/census.py", "--limit", "1000000", "--output",
                        "agent_compute/result_1000000"]),
            ("catalogue", ["agent_compute/audit_global.py"]),
            ("witnesses", ["agent_compute/verify_witnesses.py", "agent_compute/result_1000000"]),
            ("reduction", ["agent_reduction/audit_reduction.py", "--limit", "20000"]),
        )
        for label, command in commands:
            run(label, python + command, directory, evidence)
        # Python isolated mode drops the script's own directory from sys.path.
        run("catalogue_reduced_forms", [sys.executable, "-B", "-E", "-s",
                                        "agent_reduction/compare_catalogue.py"], directory, evidence)
        files = [p for p in payload if p.startswith(("root/results/", "agent_compute/result_1000000/",
                                                     "agent_compute/global_audit/"))]
        files += ["agent_reduction/catalogue_crosscheck.json", "agent_reduction/reduction_audit.json"]
        same = compare(payload, directory, files, {"census_seconds", "total_seconds", "elapsed_seconds", "python"})
        pari = pari_class_numbers(directory, evidence)
        result = {
            "python": platform.python_version(), "matched_outputs": same,
            "comparison_exclusions": ["census_seconds", "total_seconds", "elapsed_seconds", "python"],
            "classifications": json.loads((directory / "root/results/summary.json").read_text()),
            "verified_witnesses": json.loads((evidence / "witnesses.stdout").read_text()),
            "pari_control": pari,
        }
        (evidence / "result.json").write_text(json.dumps(result, indent=2) + "\n")
        print(json.dumps({"outputs_matched": len(same), "pari": pari["status"],
                          "maxima": result["classifications"]["maxima"]}, indent=2))


if __name__ == "__main__":
    main()
