"""Verify the three frozen SnakeMath records from an independent working directory."""

from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile


ROOT = Path(__file__).resolve().parent


def cli(cwd, *args, failure=False):
    result = subprocess.run(["snakemath", "-m", str(ROOT/"Mathfile.yaml"), *map(str,args)],
                            cwd=cwd, capture_output=True, text=True)
    if failure:
        if result.returncode == 0:
            raise RuntimeError("A negative packet control was accepted.")
        return result.returncode
    result.check_returncode()
    return json.loads(result.stdout)


def verify(work):
    receipts = []
    counts = []
    prior = []
    for n, name in enumerate(("round-1.zip","round-2.zip","research.zip"), 1):
        cp = ROOT/f"records/checkpoint-{n}.json"
        policy = ROOT/f"records/admissions-{n}.json"
        options = ["--admissions", policy, "--checkpoint", cp]
        packet = ROOT/"evidence"/name
        receipt = cli(work, "packet", "verify", packet, *options)
        frozen = json.loads(cp.read_text())["records"]
        assert frozen[:-3] == prior
        reserve, retained, qualified = frozen[-3:]
        assert [row["action"] for row in frozen[-3:]] == ["reserve","retained","qualified"]
        assert reserve == json.loads((ROOT/f"records/reserve-{n}.json").read_text())["event"]
        assert len({row["lane"] for row in frozen[-3:]}) == 1
        assert len({row["revision"] for row in frozen[-3:]}) == 1
        assert {row["attempt"] for row in frozen[-3:]} == {f"round{n}"}
        lane_file = reserve["lane"]+".json"
        returned = json.loads((ROOT/"records/returns"/lane_file).read_text())
        review = json.loads((ROOT/"records/reviews"/lane_file).read_text())
        assert retained["return"] == returned and qualified["review"] == review
        assert review["decision"] == "QUALIFIED" and review["basis"] == "INDEPENDENT_REVIEW"
        for basename, contents in returned["artifacts"].items():
            source = ROOT/f"round{n}"/basename
            if n == 3 and not source.is_file():
                source = ROOT/"round2"/basename
            assert source.read_bytes() == contents.encode(), source
        counts.append(len(returned["artifacts"]))
        # Regenerate from the frozen journal, independently of the live allocation.
        rebuilt = work/f"rebuilt-{n}.zip"
        cli(work, "packet", "export", rebuilt, *options)
        assert packet.read_bytes() == rebuilt.read_bytes()
        assert receipt["archive_sha256"] == sha256(packet.read_bytes()).hexdigest()
        receipts.append({"name":name,"bytes":receipt["bytes"],"sha256":receipt["archive_sha256"],
                         "checkpoint_sha256":sha256(cp.read_bytes()).hexdigest()})
        prior = frozen

    assessment = cli(work,"assess",*options)
    claims = {row["lane"]:row["disposition"] for row in assessment["claims"]}
    assert claims == {"target":"OPEN","baseline":"GROUNDED","large":"GROUNDED","descent":"GROUNDED"}
    damaged = work/"modified.zip"
    with zipfile.ZipFile(packet) as z, zipfile.ZipFile(damaged,"w") as changed:
        for item in z.infolist():
            data = z.read(item)
            if item.filename == "inputs/366.lean":
                data += b" "
            changed.writestr(item,data)
    changed_code = cli(work,"packet","verify",damaged,*options,failure=True)
    stale_code = cli(work,"packet","verify",packet,"--admissions",policy,
                     "--checkpoint",ROOT/"records/checkpoint-2.json",failure=True)
    control = subprocess.check_output([sys.executable, "-B", str(ROOT/"supplement/check_recurrence.py")],
                                      cwd=work)
    assert control == (ROOT/"supplement/recurrence-check.json").read_bytes()
    extras = {p.name:sha256(p.read_bytes()).hexdigest() for p in sorted((ROOT/"supplement").iterdir())
              if p.is_file()}
    direct = json.loads((ROOT/"round2/guarded_thue.json").read_text())
    independent = json.loads((ROOT/"round2/independent.json").read_text())
    assert direct["sorted_guarded_integer_rows_sha256"] == independent["guarded_rows_sha256"]
    assert direct["integer_solutions"] == independent["guarded_rows"] == 1458
    assert not direct["positive_solutions"] and not independent["guarded_positive"]
    return {"engine":subprocess.check_output(["snakemath","--version"],text=True).strip(),
            "agreed_integer_rows_sha256":independent["guarded_rows_sha256"],
            "source_lean_sha256":sha256((ROOT/"inputs/366.lean").read_bytes()).hexdigest(),
            "campaign_sha256":assessment["campaign_sha256"],"source_artifacts_by_round":counts,
            "checkpoint_events":len(prior),"qualified_reviews":len(receipts),"claims":claims,
            "independently_reexported_packets":receipts,
            "negative_control_exit_codes":{"modified_Lean_member":changed_code,"earlier_checkpoint":stale_code},
            "published_recurrence_control":json.loads(control),"post_checkpoint_supplement_sha256":extras}


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="e366-checkpoint-") as work:
        print(json.dumps(verify(Path(work)),indent=2))
