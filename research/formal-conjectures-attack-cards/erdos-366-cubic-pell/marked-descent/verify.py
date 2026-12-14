"""Replay exact arithmetic and all five governed research packets."""

import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parent
PARENT = ROOT.parent / "closure-followup"
OLD = ROOT.parent / "p23/integral-descent"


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
    output = run([sys.executable, "-E", "-B", *launcher, *args], data)
    assert output == (folder / result).read_bytes(), result
    return sha(output)


def packets(work):
    command = ["snakemath", "-m", ROOT / "Mathfile.yaml", "packet"]
    receipts = []
    parent = None
    records = []
    for n in range(1, 6):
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
    assert states["catalogue"] == "OPEN" and len(records) == 15
    assert len(states) == 6 and list(states.values()).count("GROUNDED") == 5
    frontier = json.loads(
        run([*command[:-1], "frontier", "--target", "E366-marked/catalogue", *flags])
    )
    assert (
        frontier["disposition"] == "OPEN"
        and frontier["remaining_budget"]["attempts"] == 0
    )
    assert (
        len(frontier["open_leaves"]) == 1
        and frontier["open_leaves"][0]["claim"] == "E366-marked/catalogue"
    )
    assert read(ROOT / "evidence/frontier.json") == frontier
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
        ("stale_checkpoint", packet, folder / "checkpoint-4.json"),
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


def gpcheck(n, script, result):
    folder = ROOT / f"round{n}"
    output = run(["gp", "-q", "-f", "-s", "256M", folder / script])
    assert output == (folder / result).read_bytes(), result
    return sha(output)


def verify_suppliers():
    source = read(ROOT / "inputs/parent.json")
    for name, value in source["members"].items():
        assert sha((PARENT / name).read_bytes()) == value
    assert (ROOT / "inputs/366.lean").read_bytes() == (
        PARENT / "inputs/366.lean"
    ).read_bytes()
    assert (ROOT / "round1/parent-replay.json").read_bytes() == (
        PARENT / "evidence/verification.json"
    ).read_bytes()
    assert (ROOT / "evidence/integral-replay.json").read_bytes() == (
        OLD / "evidence/verification.json"
    ).read_bytes()
    cp = read(PARENT / "records/checkpoint-6.json")
    assert (
        len(cp["records"]) == 18
        and cp["records"][3] == read(PARENT / "records/reserve-2.json")["event"]
    )
    assert (OLD.parent / "Mathfile.yaml").is_file()
    return source["commit"]


def short_panel():
    r = ROOT / "round2"
    for name in ("ray", "ray_generators", "ray_3_23"):
        yield name, gpcheck(2, name + ".gp", name + ".jsonl")
    yield (
        "common_unit",
        check(2, "joint_variable.py", "joint_variable.json", r / "ray_3_23.jsonl"),
    )
    yield "distribution", check(2, "distribution.py", "distribution.json")
    a, b, c = map(json.loads, (r / "ray.jsonl").read_bytes().splitlines())
    raw = json.loads((r / "ray_generators.jsonl").read_bytes().splitlines()[-1])
    assert a == [565, 271, 294] and raw[4:] == [c, b]
    assert (
        len(
            read(r / "joint_variable.json")[
                "direct_cube_enumeration_controls_at_primes_up_to_59"
            ]
        )
        == 99
    )
    assert (92 * 10**17 - 3) ** 23 > 4 * 10**435
    yield "fast", check(2, "fast.py", "fast.json", OLD / "round4/exhaust.gp")


def main():
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    parent = verify_suppliers()
    arithmetic = dict(short_panel())
    arithmetic["transfer"] = check(1, "transfer.py", "transfer.json")
    arithmetic["gp_transfer"] = gpcheck(
        1, "transfer_check.gp", "independent-transfer.jsonl"
    )
    arithmetic["local"] = check(3, "local.py", "local.json")
    arithmetic["gp_local"] = check(
        3, "local_audit.py", "independent.jsonl", ROOT / "round3/local.json"
    )
    arithmetic["collisions"] = check(4, "collisions.py", "collisions.json")
    arithmetic["indices"] = check(5, "controls.py", "controls.json")
    full = ROOT / "full-check"
    comparison = run([sys.executable, "-E", "-B", full / "verify.py"])
    assert comparison == (full / "agreement.json").read_bytes()
    arithmetic["additional_panel_comparison_only"] = sha(comparison)
    with tempfile.TemporaryDirectory(prefix="e366-marked-") as work:
        result = packets(Path(work))
    print(json.dumps({"parent": parent, "arithmetic": arithmetic, **result}, indent=2))


if __name__ == "__main__":
    main()
