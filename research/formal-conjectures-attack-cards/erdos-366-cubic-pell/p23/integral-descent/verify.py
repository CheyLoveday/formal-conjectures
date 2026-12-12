"""Replay the arithmetic, source pins and five governed SnakeMath packets."""

import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parent
PYTHON = (sys.executable, "-E", "-B")
GP = ("gp", "-q", "-f", "-s", "256M")
ROUNDS = ("reduce", "matched", "family", "extension", "transfer")
JOBS = (
    (1, "descent_check.py", "descent-check.json"),
    (1, "reduced_classes.py", "reduced-classes.json"),
    (1, "orientation_review.py", "orientation-review.json"),
    (2, "solve.gp", "solve.jsonl"),
    (2, "thue_review.gp", "review.jsonl"),
    (3, "frobenius.py", "frobenius.json"),
    (3, "transport.py", "transport.txt"),
    (4, "classes.gp", "classes.json"),
    (4, "classes19.gp", "classes19.json"),
    (4, "mixed_panel.py", "mixed-panel.json"),
    (4, "mixed.py", "through17.json", "17"),
    (4, "screen.py", "through19.json", "19"),
    (4, "direct_screen.py", "direct-screen.json"),
    (4, "check_reduced.py", "reconstructed.json"),
    (4, "crosscheck.py", "crosscheck.json"),
    (5, "gaussian.py", "gaussian.json"),
    (5, "propagation_review.py", "propagation-review.json"),
    (5, "orders.py", "orders.json"),
    (5, "cube_orders.py", "cube-orders.json"),
    (5, "subsets.py", "subsets.json"),
)


def read(path):
    return json.loads(path.read_bytes())


def digest(data):
    return hashlib.sha256(data).hexdigest()


def output(command, cwd):
    result = subprocess.run(
        command, cwd=cwd, stdin=subprocess.DEVNULL, capture_output=True
    )
    if result.returncode or result.stderr:
        raise RuntimeError(
            f"{command} exited {result.returncode}\n{result.stderr.decode()}"
        )
    return result.stdout


def sources():
    pins = read(ROOT / "inputs/sources.json")
    assert (
        digest((ROOT / "inputs/366.lean").read_bytes()) == pins["catalogue"]["sha256"]
    )
    prior = pins["prior_campaign"]
    if (ROOT.parent / "Mathfile.yaml").is_file():
        for path, sha in prior["members"].items():
            assert digest((ROOT.parent / path).read_bytes()) == sha
    return prior["commit"]


def arithmetic(work):
    checked = {}
    for n, script, receipt, *args in JOBS:
        directory = ROOT / f"round{n}"
        command = GP if script.endswith(".gp") else PYTHON
        data = output([*command, directory / script, *args], work)
        if data != (directory / receipt).read_bytes():
            raise ValueError(f"Output differs from round{n}/{receipt}")
        checked[f"round{n}/{receipt}"] = digest(data)

    first = read(ROOT / "round1/descent-check.json")
    second = read(ROOT / "round1/reduced-classes.json")
    assert first["class_number"] == second["class_number"] == 493240
    assert first["B"] == -second["discriminant"] == 6 * 2418**3 - 1
    plain, transformed = [
        [
            json.loads(line)
            for line in (ROOT / "round2" / file).read_bytes().splitlines()
        ]
        for file in ("solve.jsonl", "review.jsonl")
    ]
    assert [form for form, _ in plain] == [row["trace"] for row in first["forms"]]
    assert [roots for _, roots in plain] == [[[1, 0]], []]
    assert [row[2] for row in transformed] == [[[[1, -1], [1, 0], 2418, 1]], []]
    assert [
        row["marks"].get("1,1", 0) for row in read(ROOT / "round4/crosscheck.json")
    ] == [0, 0]
    return checked


def verify_packets(work):
    command = ["snakemath", "-m", str(ROOT / "Mathfile.yaml")]
    packets = []
    earlier = []
    parent = None
    for n, lane in enumerate(ROUNDS, 1):
        records = ROOT / "records"
        checkpoint = records / f"checkpoint-{n}.json"
        admissions = records / f"admissions-{n}.json"
        flags = ["--checkpoint", checkpoint, "--admissions", admissions]
        packet = ROOT / f"evidence/round-{n}.zip"
        verified = json.loads(
            output(command + ["packet", "verify", packet, *flags], work)
        )
        archive_hash = digest(packet.read_bytes())
        assert verified["archive_sha256"] == archive_hash
        events = read(checkpoint)["records"]
        assert events[:-3] == earlier
        earlier = events
        reserve, retained, qualified = events[-3:]
        assert [event["action"] for event in events[-3:]] == [
            "reserve",
            "retained",
            "qualified",
        ]
        assert reserve == read(records / f"reserve-{n}.json")["event"]
        assert all(
            event["attempt"] == f"round{n}"
            and event["lane"] == reserve["lane"]
            and event["revision"] == reserve["revision"]
            for event in events[-3:]
        )
        filename = reserve["lane"] + ".json"
        submission = read(records / "returns" / filename)
        review = read(records / "reviews" / filename)
        assert retained["return"] == submission and qualified["review"] == review
        assert (
            review["decision"] == "QUALIFIED"
            and review["basis"] == "INDEPENDENT_REVIEW"
        )
        actual = {
            p.name: p.read_text() for p in (ROOT / f"round{n}").iterdir() if p.is_file()
        }
        assert submission["artifacts"] == actual
        with zipfile.ZipFile(packet) as archive:
            plan = json.loads(archive.read("plan.json"))
            assessment = json.loads(archive.read("assessment.json"))
        (card,) = (c for c in plan["cards"] if c["obligation"] == lane)
        assert (card["id"], card["parent"]) == (reserve["lane"], parent)
        parent = card["id"]
        rebuilt = work / packet.name
        output(command + ["packet", "export", rebuilt, *flags], work)
        assert rebuilt.read_bytes() == packet.read_bytes()
        packets.append(
            {
                "round": n,
                "lane": lane,
                "card": card["id"],
                "sha256": archive_hash,
                "bytes": packet.stat().st_size,
                "retained_files": len(actual),
            }
        )
    states = {c["lane"]: c["disposition"] for c in assessment["claims"]}
    assert states == {**dict.fromkeys(ROUNDS, "GROUNDED"), "catalogue": "OPEN"}
    changed = work / "changed.zip"
    with zipfile.ZipFile(packet) as source, zipfile.ZipFile(changed, "w") as dest:
        assert "inputs/366.lean" in source.namelist()
        for item in source.infolist():
            data = source.read(item)
            dest.writestr(
                item, data + b" " if item.filename == "inputs/366.lean" else data
            )
    controls = {}
    for label, archive, cp in (
        ("changed_member", changed, checkpoint),
        ("stale_checkpoint", packet, records / "checkpoint-4.json"),
    ):
        proc = subprocess.run(
            command
            + [
                "packet",
                "verify",
                archive,
                "--checkpoint",
                cp,
                "--admissions",
                admissions,
            ],
            cwd=work,
            capture_output=True,
        )
        assert proc.returncode
        controls[label] = proc.returncode
    return {
        "packets": packets,
        "recorded_events": len(earlier),
        "claim_dispositions": states,
        "adverse_exit_codes": controls,
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    with tempfile.TemporaryDirectory(prefix="e366-integral-verify-") as tmp:
        work = Path(tmp)
        result = {
            "parent_source_commit": sources(),
            "arithmetic_sha256": arithmetic(work),
            **verify_packets(work),
            "snakemath": output(["snakemath", "--version"], work).decode().strip(),
            "pari_gp": output(["gp", "--version-short"], work).decode().strip(),
        }
    print(json.dumps(result, indent=2))
