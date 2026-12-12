"""Replay degree-23 arithmetic, three reviewed SnakeMath packets and adverse controls."""

import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parent
PYTHON = (sys.executable, "-E", "-B")
ROUNDS = (
    ("local", "round-1.zip"),
    ("square", "round-2.zip"),
    ("scope", "research.zip"),
)
JOBS = (
    (1, "first_reduction.py", "residues.json"),
    (2, "rank_certificate.py", "rank-certificate.json"),
    (2, "abelian_disks.py", "abelian-disks.json"),
    (3, "kernel_sieve.py", "kernel-sieve.json"),
    (3, "least-prime.gp", "least-prime.json"),
    (3, "cover_tests.py", "split-place-results.json"),
    (3, "transfer_controls.py", "transfer-controls.json"),
    (3, "tower_controls.py", "tower-controls.json"),
    (3, "ray_classes.py", "ray-classes.json"),
    (3, "ray_audit.py", "ray-audit.json"),
    (3, "hard_twist.py", "hard-twist.json"),
    (3, "marked_ray_control.py", "marked-ray-control.json"),
    (3, "marked_source_count.py", "marked-source-count.json"),
    (3, "hard_cube_class.py", "hard-cube-class.json"),
    (3, "hard_height.py", "hard-height.json"),
    (3, "hard_height_audit.py", "hard-height-audit.json"),
    (3, "hard_height_binary.py", "hard-height-binary.json"),
    (3, "fixed-kernel-shapes.py", "fixed-kernel-shapes.json"),
)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def output(command, work):
    completed = subprocess.run(command, cwd=work, capture_output=True)
    if completed.returncode or completed.stderr:
        raise RuntimeError(
            f"{command} exited {completed.returncode}\n{completed.stderr.decode()}"
        )
    return completed.stdout


def read(path):
    return json.loads(path.read_bytes())


def replay_arithmetic(work, generators):
    jobs = list(JOBS)
    if generators:
        jobs.append((3, "generate-kernel-table.gp", "kernel-generators.tsv"))
    results = {}
    for number, script, expected in jobs:
        directory = ROOT / f"round{number}"
        command = ("gp", "-q", "-f") if script.endswith(".gp") else PYTHON
        data = output([*command, directory / script], work)
        if data != (directory / expected).read_bytes():
            raise ValueError(f"Output differs from round{number}/{expected}")
        results[f"round{number}/{expected}"] = digest(data)

    first = read(ROOT / "round3/hard-height.json")
    second = read(ROOT / "round3/hard-height-audit.json")
    assert first["singleton_primes"] == second["singleton_primes"]
    assert first["q_cubed_hensel_root"] == int(second["q_Hensel_root_mod_cube"])
    assert first["least_positive_X_in_progression"] == int(
        second["odd_S"]["least_positive_X"]
    )
    assert first["left_defect_least_X"] == int(
        second["left_defect"]["least_positive_X"]
    )
    assert (
        first["lower_bound_N_plus_1_power_of_ten"] + 1
        == second["odd_S"]["upper_digits"]
    )
    assert (
        first["left_defect_N_plus_1_power_of_ten"] + 1
        == second["left_defect"]["upper_digits"]
    )
    kernel = read(ROOT / "round3/kernel-sieve.json")["sieve"]["survivors"]
    split = read(ROOT / "round3/split-place-results.json")["remaining_kernels"]
    assert sorted(row["D"] for row in kernel) == [row["kernel"] for row in split]
    assert all(
        row["dyadic_orientations"] == 11
        and not row["split_prime_checks"][-1]["surviving_orientations"]
        for row in split
    )
    return results


def verify_packets(work):
    command = ["snakemath", "-m", str(ROOT / "Mathfile.yaml")]
    packets = []
    earlier = []
    parent = None
    for n, (lane, name) in enumerate(ROUNDS, 1):
        records = ROOT / "records"
        checkpoint = records / f"checkpoint-{n}.json"
        admissions = records / f"admissions-{n}.json"
        flags = ["--checkpoint", checkpoint, "--admissions", admissions]
        packet = ROOT / "evidence" / name
        receipt = json.loads(
            output(command + ["packet", "verify", packet, *flags], work)
        )
        archive_hash = digest(packet.read_bytes())
        assert receipt["archive_sha256"] == archive_hash
        events = read(checkpoint)["records"]
        assert events[:-3] == earlier
        earlier = events
        reserve, retained, qualified = events[-3:]
        assert [e["action"] for e in events[-3:]] == [
            "reserve",
            "retained",
            "qualified",
        ]
        assert reserve == read(records / f"reserve-{n}.json")["event"]
        assert all(
            (e["attempt"], e["revision"], e["lane"])
            == (f"round{n}", reserve["revision"], reserve["lane"])
            for e in events[-3:]
        )
        card_id = reserve["lane"]
        filename = card_id + ".json"
        submission = read(records / "returns" / filename)
        review = read(records / "reviews" / filename)
        assert retained["return"] == submission and qualified["review"] == review
        assert (
            review["decision"] == "QUALIFIED"
            and review["basis"] == "INDEPENDENT_REVIEW"
        )
        assert submission["artifacts"] == {
            p.name: p.read_bytes().decode("utf-8")
            for p in (ROOT / f"round{n}").iterdir()
            if p.is_file()
        }
        with zipfile.ZipFile(packet) as archive:
            plan = json.loads(archive.read("plan.json"))
            assessment = json.loads(archive.read("assessment.json"))
        (card,) = (c for c in plan["cards"] if c["obligation"] == lane)
        assert (card["id"], card["parent"]) == (card_id, parent)
        parent = card_id
        rebuilt = work / name
        output(command + ["packet", "export", rebuilt, *flags], work)
        assert rebuilt.read_bytes() == packet.read_bytes()
        packets.append(
            {
                "round": n,
                "lane": lane,
                "archive": name,
                "sha256": archive_hash,
                "bytes": packet.stat().st_size,
                "artifacts": len(submission["artifacts"]),
            }
        )
    states = {c["lane"]: c["disposition"] for c in assessment["claims"]}
    assert states == {
        "local": "GROUNDED",
        "square": "GROUNDED",
        "scope": "GROUNDED",
        "catalogue": "OPEN",
    }
    changed = work / "changed.zip"
    with zipfile.ZipFile(packet) as source, zipfile.ZipFile(changed, "w") as dest:
        assert "inputs/366.lean" in source.namelist()
        for item in source.infolist():
            data = source.read(item)
            dest.writestr(
                item, data + b" " if item.filename == "inputs/366.lean" else data
            )
    negative = {}
    for label, archive, cp in (
        ("changed_member", changed, checkpoint),
        ("stale_checkpoint", packet, records / "checkpoint-2.json"),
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
        if not proc.returncode:
            raise ValueError(f"Packet verifier accepted {label}")
        negative[label] = proc.returncode
    return {
        "packets": packets,
        "journal_events": len(earlier),
        "assessed_claims": states,
        "negative_controls_exit_codes": negative,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--rebuild-generators",
        action="store_true",
        help="Regenerate the optional PARI prime generator table as well",
    )
    args = parser.parse_args()
    if not __debug__:
        parser.error("Enable Python assertions")
    with tempfile.TemporaryDirectory(prefix="e366-degree23-") as tmp:
        work = Path(tmp)
        result = {
            "arithmetic_output_sha256": replay_arithmetic(
                work, args.rebuild_generators
            ),
            **verify_packets(work),
            "snakemath": output(["snakemath", "--version"], work).decode().strip(),
            "pari_gp": output(["gp", "--version-short"], work).decode().strip(),
        }
    print(json.dumps(result, indent=2))
