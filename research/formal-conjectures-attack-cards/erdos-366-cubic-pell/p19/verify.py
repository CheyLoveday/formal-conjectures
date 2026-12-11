"""Replay the arithmetic and verify the three reviewed SnakeMath packets."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile


ROOT = Path(__file__).resolve().parent
PYTHON = (sys.executable, "-E", "-B")


def digest(data):
    return hashlib.sha256(data).hexdigest()


def output(command, work, env=None):
    result = subprocess.run(command, cwd=work, capture_output=True, env=env)
    result.check_returncode()
    if result.stderr:
        raise ValueError(f"Diagnostics from {command[0]}: {result.stderr.decode()}")
    return result.stdout


def arithmetic(work, options):
    checks = {}
    jobs = [
        ("round1/check.py", "round1/controls.json"),
        ("round2/rank-bound.gp", "round2/rank-bound.txt"),
        ("round2/logs.gp", "round2/logs.txt"),
        ("round3/identities.gp", "round3/identities.txt"),
        ("round3/independent_rank.py", "round3/independent_rank.json"),
        ("round3/independent_directions.py", "round3/independent_directions.json"),
        ("round3/local_chords.py", "round3/local_chords.json"),
        ("round3/source_correspondence.py", "round3/source-correspondence.json"),
        ("checks/local_barrier.py", "checks/local_barrier.json"),
    ]
    if options.with_height:
        jobs.append(("checks/height.py", "checks/height.json"))
    for script, expected in jobs:
        command = ("gp", "-q", "-f") if script.endswith(".gp") else PYTHON
        data = output([*command, ROOT/script], work)
        if data != (ROOT/expected).read_bytes():
            raise ValueError(f"Arithmetic output differs from {expected}")
        checks[expected] = digest(data)

    if options.with_height:
        exe = work/"height_inverse"
        subprocess.run(["c++", "-std=c++17", "-O2", ROOT/"checks/height_inverse.cpp", "-o", exe],
                       cwd=work, check=True)
        rows = work/"rows.txt"
        inverse = output([exe, str(10**18), rows], work)
        forward = json.loads((ROOT/"checks/height.json").read_text())
        if inverse != (ROOT/"checks/inverse.json").read_bytes():
            raise ValueError("Independent height census disagrees")
        values = json.loads(inverse)
        if any(forward[k] != v for k, v in values.items()):
            raise ValueError("Height counts or winners differ")
        if digest(rows.read_bytes()) != forward["sha256_exact_depth_H_decimal_lines_in_increasing_order"]:
            raise ValueError("Independent height candidates differ")
        checks["checks/inverse.json"] = digest(inverse)
    if options.mordell_dir:
        result = output([*PYTHON, ROOT/"checks/mordell_wedge.py", options.mordell_dir.resolve()], work)
        if result != (ROOT/"checks/mordell-wedge.json").read_bytes():
            raise ValueError("Mordell table reconstruction differs")
        checks["checks/mordell-wedge.json"] = digest(result)
    if options.simon_dir:
        result = output(["gp", "-q", "-f", ROOT/"round2/simon.gp"], work,
                        env={**os.environ, "SIMON_DIR": str(options.simon_dir.resolve())})
        if not result.endswith(b"Certified rank [2, 2]\n") or result != (ROOT/"checks/simon.txt").read_bytes():
            raise ValueError("Simon's certified two-descent differs from its receipt")
        checks["checks/simon.txt"] = digest(result)
    return checks


def verify_packets(work):
    command = ["snakemath", "-m", str(ROOT/"Mathfile.yaml")]
    receipts = []
    earlier = []
    for number, (lane, name) in enumerate(zip(("normal", "global", "target"),
                                               ("round-1.zip", "round-2.zip", "research.zip")), 1):
        checkpoint = ROOT/f"records/checkpoint-{number}.json"
        policy = ROOT/f"records/admissions-{number}.json"
        flags = ["--checkpoint", checkpoint, "--admissions", policy]
        packet = ROOT/"evidence"/name
        receipt = json.loads(output(command + ["packet", "verify", packet, *flags], work))
        archive_hash = digest(packet.read_bytes())
        assert receipt["archive_sha256"] == archive_hash
        records = json.loads(checkpoint.read_bytes())["records"]
        assert records[:-3] == earlier
        earlier = records
        reserve, retained, reviewed = records[-3:]
        assert [e["action"] for e in records[-3:]] == ["reserve", "retained", "qualified"]
        assert reserve == json.loads((ROOT/f"records/reserve-{number}.json").read_bytes())["event"]
        assert {(e["attempt"], e["lane"], e["revision"]) for e in records[-3:]} == {
            (f"round{number}", reserve["lane"], reserve["revision"])}
        leaf = reserve["lane"] + ".json"
        submission = json.loads((ROOT/"records/returns"/leaf).read_bytes())
        review = json.loads((ROOT/"records/reviews"/leaf).read_bytes())
        assert retained["return"] == submission and reviewed["review"] == review
        assert review["decision"] == "QUALIFIED" and review["basis"] == "INDEPENDENT_REVIEW"
        for basename, contents in submission["artifacts"].items():
            paths = [ROOT/f"round{number}"/basename]
            if number == 3:
                paths.append(ROOT/"checks"/basename)
            actual, = [path for path in paths if path.is_file()]
            assert actual.read_bytes() == contents.encode(), actual
        with zipfile.ZipFile(packet) as archive:
            plan = json.loads(archive.read("plan.json"))
            assessment = json.loads(archive.read("assessment.json"))
        cards = {card["obligation"]: card for card in plan["cards"]}
        assert cards[lane]["id"] == reserve["lane"]
        parent = {"normal":None, "global":"normal", "target":"global"}[lane]
        assert cards[lane]["parent"] == (cards[parent]["id"] if parent else None)
        rebuilt = work/name
        output(command + ["packet", "export", rebuilt, *flags], work)
        assert rebuilt.read_bytes() == packet.read_bytes()
        receipts.append({"round":number, "lane":lane, "name":name, "bytes":packet.stat().st_size,
                         "sha256":archive_hash, "frozen_artifacts":len(submission["artifacts"])})
    states = {c["lane"]: c["disposition"] for c in assessment["claims"]}
    assert states == {"normal":"GROUNDED", "global":"GROUNDED", "target":"GROUNDED", "join":"OPEN"}
    corrupted = work/"changed.zip"
    with zipfile.ZipFile(packet) as archive, zipfile.ZipFile(corrupted, "w") as changed:
        for item in archive.infolist():
            member = archive.read(item)
            changed.writestr(item, member + b" " if item.filename == "inputs/366.lean" else member)
    errors = {}
    for label, file, cp in (("changed_member", corrupted, checkpoint),
                            ("stale_checkpoint", packet, ROOT/"records/checkpoint-2.json")):
        result = subprocess.run(command + ["packet", "verify", file, "--checkpoint", cp,
                                           "--admissions", policy], cwd=work, capture_output=True)
        if not result.returncode:
            raise ValueError(f"Accepted corrupt archive or journal: {label}")
        errors[label] = result.returncode
    return {"packets":receipts, "journal_events":len(earlier), "claim_dispositions":states,
            "negative_controls_exit_codes":errors}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--with-height", action="store_true")
    parser.add_argument("--simon-dir", type=Path)
    parser.add_argument("--mordell-dir", type=Path)
    args = parser.parse_args()
    if not __debug__:
        parser.error("Run without Python optimization so all checks execute")
    with tempfile.TemporaryDirectory(prefix="e366-p19-replay-") as tmp:
        work = Path(tmp)
        result = {"arithmetic_output_sha256":arithmetic(work, args), **verify_packets(work),
                  "snakemath":output(["snakemath","--version"],work).decode().strip(),
                  "pari_gp":output(["gp","--version-short"],work).decode().strip()}
    print(json.dumps(result, indent=2))
