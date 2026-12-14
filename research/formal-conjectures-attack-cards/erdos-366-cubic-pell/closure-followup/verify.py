"""Replay exact arithmetic and all six governed research packets."""

import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parent
PARENT = ROOT.parent / "p23/integral-descent"


def read(path):
    return json.loads(path.read_bytes())


def sha(data):
    return hashlib.sha256(data).hexdigest()


def run(args, data=None):
    process = subprocess.run(args, input=data, capture_output=True, cwd=ROOT)
    assert not process.returncode and not process.stderr, (args, process.stderr)
    return process.stdout


def check(n, script, result, *args, input_name=None):
    folder = ROOT / f"round{n}"
    data = (folder / input_name).read_bytes() if input_name else None
    launcher = [folder / script]
    if script == "first23.py":
        launcher = [
            "-c",
            "import runpy,sys; sys.path.insert(0,sys.argv.pop(1)); "
            "runpy.run_path(sys.argv[1],run_name='__main__')",
            ROOT / "replay-support",
            folder / script,
        ]
    output = run([sys.executable, "-E", "-B", *launcher, *args], data)
    assert output == (folder / result).read_bytes(), result
    return sha(output)


def packets(work):
    command = ["snakemath", "-m", ROOT / "Mathfile.yaml", "packet"]
    receipts = []
    parent = None
    records = []
    for n in range(1, 7):
        folder = ROOT / "records"
        cp = folder / f"checkpoint-{n}.json"
        policy = folder / f"admissions-{n}.json"
        flags = ["--checkpoint", cp, "--admissions", policy]
        packet = ROOT / f"evidence/round-{n}.zip"
        receipt = json.loads(run([*command, "verify", packet, *flags]))
        workflow = read(ROOT / f"evidence/workflow-{n}.json")
        assert receipt == workflow["packet"]
        assert workflow["result"]["state"] == "VERIFIED"
        rebuilt = work / packet.name
        run([*command, "export", rebuilt, *flags])
        assert rebuilt.read_bytes() == packet.read_bytes()
        chain = read(cp)["records"]
        assert chain[:-3] == records
        records = chain
        reserve, retained, review = records[-3:]
        assert [e["action"] for e in records[-3:]] == [
            "reserve",
            "retained",
            "qualified",
        ]
        assert reserve == read(folder / f"reserve-{n}.json")["event"]
        lane = reserve["lane"]
        assert retained["return"] == read(folder / "returns" / f"{lane}.json")
        assert review["review"] == read(folder / "reviews" / f"{lane}.json")
        assert review["review"]["basis"] == "INDEPENDENT_REVIEW"
        arts = {
            p.name: p.read_text() for p in (ROOT / f"round{n}").iterdir() if p.is_file()
        }
        assert arts == retained["return"]["artifacts"]
        with zipfile.ZipFile(packet) as archive:
            plan = json.loads(archive.read("plan.json"))
            assessment = json.loads(archive.read("assessment.json"))
            for key, value in workflow["result"]["outputs"].items():
                assert value == sha(
                    packet.read_bytes() if key == "research.zip" else archive.read(key)
                )
        (card,) = [c for c in plan["cards"] if c["id"] == lane]
        assert card["parent"] == parent
        parent = lane
        receipts.append(receipt)
    states = {c["lane"]: c["disposition"] for c in assessment["claims"]}
    assert states["catalogue"] == "OPEN" and len(records) == 18
    changed = work / "changed-source.zip"
    with zipfile.ZipFile(packet) as source, zipfile.ZipFile(changed, "w") as target:
        assert "inputs/366.lean" in source.namelist()
        for name in source.namelist():
            payload = source.read(name)
            target.writestr(
                name, payload + (b" " if name == "inputs/366.lean" else b"")
            )
    bad_inputs = [
        ("changed_source", changed, cp),
        ("stale_checkpoint", packet, folder / "checkpoint-5.json"),
    ]
    adverse = {}
    for name, archive, checkpoint in bad_inputs:
        process = subprocess.run(
            [
                *command,
                "verify",
                archive,
                "--checkpoint",
                checkpoint,
                "--admissions",
                policy,
            ],
            cwd=ROOT,
            capture_output=True,
        )
        assert process.returncode != 0, name
        adverse[name] = process.returncode
    return {
        "packets": receipts,
        "events": len(records),
        "claims": states,
        "adverse": adverse,
    }


def main():
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    source = read(ROOT / "inputs/parent.json")
    for name, value in source["members"].items():
        assert sha((PARENT / name).read_bytes()) == value
    assert read(ROOT / "round1/replay.json") == read(
        PARENT / "evidence/verification.json"
    )
    panel = read(ROOT / "round4/panel.json")
    arithmetic = {
        "five_prime_cube_comparisons": check(
            6, "cube_comparison.py", "cube_comparison.json"
        ),
        "degree_five_cubics": check(
            6,
            "cube_degree_five.py",
            "cube_degree_five.json",
            PARENT / "round4/mixed.py",
        ),
        "power_class_controls": check(5, "check.py", "controls.json"),
        "arrival": check(2, "check.py", "control.json"),
        "first_23_move": check(2, "first23.py", "first23.json"),
        "lower_squareclasses": check(
            3,
            "coefficients.py",
            "coefficients.json",
            PARENT / "round4/mixed.py",
            ROOT / "round3/coefficients.gp",
            "1000",
        ),
        "prefix": check(
            4,
            "prefix_order.py",
            "panel.json",
            "--cutoff",
            str(panel[0]["cutoff"]),
            *(str(r["H"]) for r in panel),
        ),
        "independent_prefix": check(
            4,
            "prefix_subsets.py",
            "independent.json",
            input_name="panel.json",
        ),
        "prefix_controls": check(
            4,
            "prefix_controls.py",
            "controls.json",
            input_name="panel.json",
        ),
    }
    for script, outcome in (
        ("cube_independent.gp", "cube_independent.jsonl"),
        ("low-degree.gp", "low-degree.json"),
        ("triple.gp", "triple.json"),
    ):
        path = ROOT / "round6"
        result = run(["gp", "-q", "-f", "-s", "256M", path / script])
        assert result == (path / outcome).read_bytes(), outcome
        arithmetic[outcome] = sha(result)
    with tempfile.TemporaryDirectory(prefix="e366-followup-replay-") as work:
        result = packets(Path(work))
    print(
        json.dumps(
            {"parent": source["commit"], "arithmetic": arithmetic, **result}, indent=2
        )
    )


if __name__ == "__main__":
    main()
