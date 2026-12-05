"""Verify the three governed returns, the retained mathematical files, and the ZIP."""
import hashlib
import json
from pathlib import Path
import sqlite3
import subprocess
import tempfile
import zipfile

BASE = Path(__file__).resolve().parent
WORKFLOW = BASE / "workflow"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def encode(value):
    return (json.dumps(value, sort_keys=True, separators=(",", ":"))+"\n").encode()


def require(ok, message):
    if not ok:
        raise ValueError(message)


def main():
    receipt = json.loads((WORKFLOW/"receipt.json").read_bytes())
    checkpoint = json.loads((WORKFLOW/"checkpoint.json").read_bytes())
    uri = (WORKFLOW/"attempts.sqlite").as_uri()+"?mode=ro&immutable=1"
    with sqlite3.connect(uri,uri=True) as db:
        require(db.execute("pragma integrity_check").fetchone()==("ok",), "journal integrity")
        journal = [json.loads(x) for (x,) in db.execute("select payload from events order by seq")]
    require(journal==checkpoint["records"] and len(journal)==9,"journal differs from the checkpoint")
    packet = WORKFLOW/"research.zip"
    require(sha(packet.read_bytes())==receipt["packet_sha256"],"archive digest")
    with zipfile.ZipFile(packet) as z:
        plan = json.loads(z.read("plan.json"))
        assessment = json.loads(z.read("assessment.json"))
        require(json.loads(z.read("research.json"))["checkpoint"]==checkpoint,"packet checkpoint")
    require({c["lane"] for c in assessment["claims"] if c["grounded"]}=={"births"},"assessment scope")
    require(len(plan["cards"])==3 and len(plan["followups"])==2,"adaptive graph size")
    parent = None
    returned_digest = None
    checked = 0
    for i in range(3):
        directory = BASE/"rounds"/str(i+1)
        reserve,ret,verdict = journal[3*i:3*i+3]
        require([e["action"] for e in (reserve,ret,verdict)]==["reserve","retained","qualified"],"event order")
        card = json.loads((directory/"card.json").read_bytes())
        event = json.loads((directory/"reservation.json").read_bytes())
        require(event["event"]==reserve and event["campaign_sha256"]==plan["campaign_sha256"],"reservation")
        final_card, = (c for c in plan["cards"] if c["id"]==card["id"])
        require(card["stop_reason"] is None and final_card==dict(card,stop_reason="QUALIFIED_RETURN"),"card changed")
        require(reserve["lane"]==card["id"] and card["parent"]==parent,"card lineage")
        if parent is not None:
            proposal, = (p for p in plan["followups"] if p["card"]["id"]==card["id"])
            finding = proposal["finding"]
            identity = dict(parent=parent,return_sha256=returned_digest,claim=finding["claim"],
                            claim_revision=card["claim_revision"],kind=finding["kind"],detail=finding["detail"])
            require(card["id"]=="child-"+sha(encode(identity)) and returned_digest in card["inputs"],"child identity")
        result = ret["return"]
        require(card["card_sha256"]==result["card_sha256"] and result["attempt"]==reserve["attempt"],"return binding")
        returned_digest = sha(encode(result))
        require(verdict["review"]["return_sha256"]==returned_digest,"unbound review")
        artifacts = result["artifacts"]
        actual = {str(p.relative_to(directory)) for p in directory.rglob("*") if p.is_file()
                  and p.suffix in {".md",".json",".py",".cpp",".lean",".txt",".tsv",".jl"}
                  and p not in (directory/"reservation.json",directory/"card.json")}
        require(set(artifacts)==actual,"unbound or absent research files")
        for name,data in artifacts.items():
            path = directory/name
            require(path.resolve().is_relative_to(directory) and path.read_bytes()==data.encode(),"changed "+name)
        checked += len(artifacts)
        parent = card["id"]
    cli = ["snakemath","-m",str(BASE/"Mathfile.yaml"),"packet","verify"]
    flags = ["--checkpoint",str(WORKFLOW/"checkpoint.json"),"--admissions",str(WORKFLOW/"admissions.json")]
    subprocess.run([*cli,str(packet),*flags],check=True)
    with tempfile.TemporaryDirectory() as tmp:
        changed = Path(tmp)/"changed.zip"
        with zipfile.ZipFile(packet) as orig, zipfile.ZipFile(changed,"w") as copy:
            for item in orig.infolist():
                data = orig.read(item)
                copy.writestr(item,data+b" " if item.filename=="research.json" else data)
        result = subprocess.run([*cli,str(changed),*flags],capture_output=True)
        require(result.returncode!=0,"altered research packet passed")
    print(f"Verified three cards, nine events and {checked} returned files. Altered packet rejected.")


if __name__ == "__main__":
    main()
