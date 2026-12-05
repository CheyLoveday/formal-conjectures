"""Check retained card lineage, original files, qualification scope and native packet."""
import hashlib
import json
import sqlite3
import subprocess
import tempfile
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent
W = ROOT / "workflow"


def check(test, message):
    if not test:
        raise ValueError(message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def wire(x):
    return (json.dumps(x, sort_keys=True, separators=(",", ":"))+"\n").encode()


def main():
    receipt = json.loads((W/"receipt.json").read_bytes())
    snapshot = json.loads((W/"checkpoint.json").read_bytes())
    records = snapshot["records"]
    with sqlite3.connect((W/"attempts.sqlite").as_uri()+"?mode=ro&immutable=1", uri=True) as db:
        check(db.execute("pragma integrity_check").fetchone() == ("ok",), "journal integrity")
        check([json.loads(raw) for raw, in db.execute("select payload from events order by seq")] == records,
              "checkpoint and journal differ")
    archive = W/"research.zip"
    check(digest(archive.read_bytes()) == receipt["packet_sha256"], "receipt digest")
    with zipfile.ZipFile(archive) as z:
        plan = json.loads(z.read("plan.json"))
        assess = json.loads(z.read("assessment.json"))
        research = json.loads(z.read("research.json"))
    check(research["checkpoint"] == snapshot, "checkpoint bytes")
    check(len(records)==9 and len(plan["cards"])==3, "three reviewed rounds required")
    admitted = {c["lane"] for c in assess["claims"] if c["grounded"]}
    check(admitted == {"cross","excursion"}, "scope changed")
    proposals = {p["card"]["id"]:p for p in plan["followups"]}
    previous = None
    checked = 0
    for n in (1,2,3):
        rd = ROOT/"rounds"/str(n)
        reserve, ret, verdict = records[3*n-3:3*n]
        check([r["action"] for r in [reserve,ret,verdict]]==["reserve","retained","qualified"],"event order")
        card = json.loads((rd/"card.json").read_bytes())
        check(reserve == json.loads((rd/"reservation.json").read_bytes())["event"],"reservation")
        check(card["id"]==reserve["lane"] and card["parent"]==previous,"ancestry")
        result = ret["return"]
        check(result["card_sha256"]==card["card_sha256"],"card identity")
        if previous:
            p=proposals[card["id"]]
            f=p["finding"]
            payload=dict(parent=previous,return_sha256=parent_digest,claim=f["claim"],
                         claim_revision=card["claim_revision"],kind=f["kind"],detail=f["detail"])
            check(card["id"]=="child-"+digest(wire(payload)) and parent_digest in card["inputs"],"child identity")
        parent_digest=digest(wire(result))
        check(verdict["review"]["return_sha256"]==parent_digest,"unbound review")
        for name,value in result["artifacts"].items():
            path=rd/name
            check(path.resolve().is_relative_to(rd) and path.read_bytes()==value.encode(),"changed " + name)
            checked+=1
        previous=card["id"]
    cli=["snakemath","-m",str(ROOT/"Mathfile.yaml"),"packet","verify"]
    options=["--checkpoint",str(W/"checkpoint.json"),"--admissions",str(W/"admissions.json")]
    subprocess.run([*cli,str(archive),*options],check=True)
    with tempfile.TemporaryDirectory() as tmp:
        altered=Path(tmp)/"changed.zip"
        with zipfile.ZipFile(archive) as src, zipfile.ZipFile(altered,"w") as dst:
            for item in src.infolist():
                data=src.read(item)
                dst.writestr(item, data+b" " if item.filename=="research.json" else data)
        r=subprocess.run([*cli,str(altered),*options],capture_output=True)
        check(r.returncode!=0,"altered packet accepted")
    print(f"Verified three rounds, {len(records)} journal events and {checked} returned files; changed packet rejected.")


if __name__=="__main__":
    main()
