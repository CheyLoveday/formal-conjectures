"""Verify the frozen native packet, controller lineage, and the visible worker files."""

import hashlib
import json
import sqlite3
import subprocess
import tempfile
import zipfile
from pathlib import Path


HERE = Path(__file__).resolve().parent
ROOT = HERE.parent


def require(test, message):
    if not test:
        raise ValueError(message)


def wire(x):
    return (json.dumps(x, sort_keys=True, separators=(",", ":")) + "\n").encode("ascii")


def sha(data):
    return hashlib.sha256(data).hexdigest()


def verify():
    receipt = json.loads((HERE / "receipt.json").read_bytes())
    checkpoint = json.loads((HERE / "checkpoint.json").read_bytes())
    policy = json.loads((HERE / "admissions.json").read_bytes())
    records = checkpoint["records"]
    require(len(records) == 9, "expected three reserved and reviewed rounds")
    archive = HERE / "research.zip"
    require(sha(archive.read_bytes()) == receipt["packet_sha256"], "packet digest differs")
    with zipfile.ZipFile(archive) as z:
        research = json.loads(z.read("research.json"))
        assessment = json.loads(z.read("assessment.json"))
        plan = json.loads(z.read("plan.json"))
    require(research["checkpoint"] == checkpoint, "external checkpoint differs")
    require(research["admissions"] == policy, "external admission selection differs")
    require(set(x["lane"] for x in assessment["claims"] if x["grounded"]) == {"slots", "history"},
            "scope changed")
    cards = {c["id"]: c for c in plan["cards"]}
    require(len(cards) == 3, "card count differs")
    followups = {p["card"]["id"]: p for p in plan["followups"]}
    journal = HERE / "attempts.sqlite"
    require(sha(journal.read_bytes()) == receipt["journal_sha256"], "journal snapshot differs")
    with sqlite3.connect(journal.as_uri() + "?mode=ro&immutable=1", uri=True) as db:
        require(db.execute("PRAGMA integrity_check").fetchone() == ("ok",), "invalid SQLite journal")
        require(db.execute("SELECT selection FROM campaign").fetchone() == (plan["campaign_sha256"],),
                "journal is for a different campaign")
        db_rows = [json.loads(raw) for (raw,) in db.execute("SELECT payload FROM events ORDER BY seq")]
        require(db_rows == records, "events in SQLite and checkpoint differ")
    controller = ROOT / "rounds" / "3" / "controller"
    board = json.loads((controller / "board.json").read_bytes())
    require(sha((controller / "events.jsonl").read_bytes()) == board["controller_event_bytes_sha256"],
            "controller events differ")
    require(len(board["nodes"]) == len(cards), "controller card count differs")
    for name, digest in board["controller_checks"].items():
        require(sha((controller / name).read_bytes()) == digest, f"controller check differs at {name}")
    previous = None
    checked = 0
    for n in range(1, 4):
        rd = ROOT / "rounds" / str(n)
        reservation, retained, qualified = records[3*(n-1):3*n]
        require([r["action"] for r in (reservation, retained, qualified)] ==
                ["reserve", "retained", "qualified"], "incorrect journal order")
        card = cards[reservation["lane"]]
        require(card["parent"] == previous, "unexpected parent")
        require(reservation == json.loads((rd / "reservation.json").read_bytes())["event"],
                "reservation differs from frozen journal")
        saved = json.loads((rd / "card.json").read_bytes())
        require(all(saved[k] == card[k] for k in saved if k != "stop_reason"),
                "reserved card differs from packaged card")
        node = board["nodes"][n-1]
        require((node["card"], node["native_parent"], node["attempt"], node["reservation_event"]) ==
                (card["id"], previous, reservation["attempt"], reservation["event_id"]),
                "controller and native assignments differ")
        require(sha((rd / "card.json").read_bytes()) == node["native_card_file_sha256"] and
                sha((rd / "controller-card.json").read_bytes()) == node["controller_card_sha256"],
                "controller names different native or prospective card bytes")
        for name, digest in node["worker_artifacts"].items():
            require(sha((rd / name).read_bytes()) == digest, f"worker selection differs at {name}")
        returned = retained["return"]
        review = qualified["review"]
        require(review["decision"] == "QUALIFIED" and review["return_sha256"] == sha(wire(returned)),
                "review does not bind return")
        require(returned["card_sha256"] == card["card_sha256"], "return on other card")
        if previous:
            proposal = followups[card["id"]]
            finding = proposal["finding"]
            ident = {"parent": previous, "return_sha256": parent_hash, "kind": finding["kind"],
                     "claim": finding["claim"], "claim_revision": card["claim_revision"],
                     "detail": finding["detail"]}
            require(card["id"] == "child-" + sha(wire(ident)) and parent_hash in card["inputs"],
                    "adaptive identity or input differs")
        for name, value in returned["artifacts"].items():
            member = rd / name
            require(member.resolve().is_relative_to(rd) and member.read_bytes() == value.encode(),
                    f"worker evidence differs at {member}")
            checked += 1
        previous, parent_hash = card["id"], review["return_sha256"]

    cli = ["snakemath", "-m", str(ROOT / "Mathfile.yaml"), "packet", "verify"]
    options = ["--admissions", str(HERE / "admissions.json"), "--checkpoint", str(HERE / "checkpoint.json")]
    verified = json.loads(subprocess.check_output([*cli, str(archive), *options]))
    with tempfile.TemporaryDirectory() as tmp:
        for n, run in enumerate(receipt["runs"][:2], 1):
            selection = dict(checkpoint, records=records[:3*n])
            earlier = Path(tmp) / f"checkpoint{n}.json"
            earlier.write_bytes(wire(selection))
            ids = [d for event in selection["records"] if "review" in event
                   for d in event["review"]["derivations"]]
            admitted = Path(tmp) / f"policy{n}.json"
            admitted.write_bytes(wire(dict(policy, admitted=sorted(ids))))
            replay = Path(tmp) / f"round{n}.zip"
            subprocess.run(["snakemath", "-m", str(ROOT / "Mathfile.yaml"), "packet", "export", str(replay),
                            "--admissions", str(admitted), "--checkpoint", str(earlier)],
                           check=True, stdout=subprocess.PIPE)
            require(sha(replay.read_bytes()) == run["outputs"]["research.zip"], f"round {n} packet differs")
        altered = Path(tmp) / "changed.zip"
        with zipfile.ZipFile(archive) as src, zipfile.ZipFile(altered, "w") as dest:
            for item in src.infolist():
                data = src.read(item)
                if item.filename == "research.json":
                    data = data + b" "
                dest.writestr(item, data)
        refused = subprocess.run([*cli, str(altered), *options], capture_output=True, text=True)
        require(refused.returncode != 0, "changed research member accepted")
    return {"packet": verified, "verified_artifacts": checked, "rounds": 3, "events": len(records),
            "changes_rejected": True, "grounded": ["history", "slots"], "five": "OPEN", "nine": "OPEN"}


if __name__ == "__main__":
    print(json.dumps(verify(), indent=2, sort_keys=True))
