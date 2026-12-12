"""Replay the arithmetic, source pins and three governed SnakeMath packets."""

import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parent
PYTHON = (sys.executable, "-E", "-B")
GP = ("gp", "-q", "-f")
ROUNDS = ("curve", "descent", "branch")
JOBS = (
    (1, "elliptic_review.py", "elliptic-review.json"),
    (2, "hilbert_units.py", "hilbert-units.json"),
    (2, "hilbert_review.gp", "hilbert-review.json"),
    (3, "cubic_support.py", "cubic-support.json"),
    (3, "audit_cubic_support.py", "support-audit-388.json", "388"),
    (3, "audit_cubic_support.py", "support-audit-389.json", "389"),
    (3, "uniform_unit_signs.py", "uniform-unit-signs.json"),
    (3, "lower_unit_sign.py", "lower-unit-sign.json"),
    (3, "matched_adele.py", "matched-adele.json"),
    (3, "realized_primes.gp", "realized-primes.tsv"),
    (3, "realized_twists.py", "realized-twists.json"),
    (3, "companion_review.gp", "companion-review.json"),
)


def read(path):
    return json.loads(path.read_bytes())


def digest(data):
    return hashlib.sha256(data).hexdigest()


def output(command, cwd):
    result = subprocess.run(command, cwd=cwd, capture_output=True)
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

    hilbert = read(ROOT / "round2/hilbert-units.json")
    hilbert_check = read(ROOT / "round2/hilbert-review.json")
    assert hilbert["gamma_roots_at_alpha_646"] == hilbert_check["gamma_roots"]
    all_roots = set(range(3))
    for main, independent in zip(
        hilbert["units"], hilbert_check["unit_rows"], strict=True
    ):
        norm, traces, residues, signs = independent
        assert (
            main["norm"] == norm == 1
            and sum(traces) % 2 == main["dyadic_hilbert_bit"] == 1
        )
        assert (
            main["residues_at_q"] == residues
            and main["quadratic_nonsquare_bits_at_q"] == signs
        )
        excluded = set(main["excluded_q_root_indices"])
        assert len(excluded) == 2
        all_roots -= excluded
    assert not all_roots

    twists = read(ROOT / "round3/realized-twists.json")
    independent = read(ROOT / "round3/companion-review.json")
    assert [
        (r["reference_h"], r["reference_X"], r["prime_kernel"])
        for r in twists["twists"]
    ] == [tuple(row[:3]) for row in independent["rows"]]
    for r, row in zip(twists["twists"], independent["rows"], strict=True):
        # The cube root generators may interchange the two non-reference roots.
        assert sorted(zip(*r["unit_sign_bits"])) == sorted(zip(*row[5]))
        for n, allowed in zip((2, 3, 4), row[-3:], strict=True):
            assert len(r["roots_for_even_h_by_number_of_units"][str(n)]) == len(allowed)
        if r["reference_h"] % 2:
            assert row[4] == [0] and not row[-1]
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
    assert states == {
        "curve": "GROUNDED",
        "descent": "GROUNDED",
        "branch": "GROUNDED",
        "marks": "OPEN",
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
    controls = {}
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
    with tempfile.TemporaryDirectory(prefix="e366-six-verify-") as tmp:
        work = Path(tmp)
        result = {
            "parent_source_commit": sources(),
            "arithmetic_sha256": arithmetic(work),
            **verify_packets(work),
            "snakemath": output(["snakemath", "--version"], work).decode().strip(),
            "pari_gp": output(["gp", "--version-short"], work).decode().strip(),
        }
    print(json.dumps(result, indent=2))
