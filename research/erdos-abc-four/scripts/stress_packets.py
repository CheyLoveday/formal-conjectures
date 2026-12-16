"""Recheck the original campaign's changes of admissions and damaged packets."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile
import zipfile

ARCHIVE = "0ddefed1f2e92ecc185b9967f24319c431ad38df1e46220f5d67a73796a614d9"


def check(archive, executable, tmp):
    if sha256(archive.read_bytes()).hexdigest() != ARCHIVE:
        raise ValueError("Unexpected campaign archive")
    with zipfile.ZipFile(archive) as z:
        z.extractall(tmp / "input")
    root = next((tmp / "input").rglob("replay_saved_campaign.py")).parent

    def invoke(args, rejection=None):
        proc = subprocess.run([executable, *args], cwd=root, capture_output=True, text=True)
        if rejection:
            if proc.returncode != 1 or rejection not in proc.stderr:
                raise ValueError(f"Expected packet rejection: {rejection}")
            return {"exit_code": proc.returncode, "diagnostic": proc.stderr.strip()}
        proc.check_returncode()
        return json.loads(proc.stdout)

    report = {}
    for label, checkpoint, policy, original in [
        ("full", "final", "admissions-final", "assessment-final"),
        ("withdraw", "final", "admissions-without-abc-final", "assessment-without-abc-final"),
        ("base", "base", "admissions", "assessment-base"),
    ]:
        assessment = invoke(["--mathfile", "Mathfile.yaml", "assess",
                             "--admissions", policy + ".json",
                             "--checkpoint", "checkpoint-" + checkpoint + ".json"])
        if assessment != json.loads((root / (original + ".json")).read_bytes()):
            raise ValueError(f"Changed campaign assessment: {label}")
        report[label] = {"grounded": [c["lane"] for c in assessment["claims"] if c["grounded"]],
                         "blocked_count": len(assessment["blocked"])}
    packets = json.loads((root / "packet-index.json").read_bytes())
    report["wrong_digest"] = invoke(["work", "verify", packets["e393"]["file"],
                                     "--sha256", "0" * 64], "differs from the selected SHA-256")
    altered = root / "negative-controls/tampered-inner-blob.work.zip"
    report["changed_member"] = invoke(["work", "verify", str(altered), "--sha256",
                                       sha256(altered.read_bytes()).hexdigest()], "member differs from digest")
    report["unadmitted"] = {}
    for lane, item in packets.items():
        work = ["work", "--store", str(tmp / "stores" / lane)]
        invoke([*work, "import", item["file"], "--sha256", item["sha256"]])
        outcome = invoke([*work, "next", "--prepared", item["prepared_id"],
                          "--target", item["target"], "--review", item["review_id"]])
        if outcome["frontier"]["disposition"] != "OPEN" or not outcome["obligations"]:
            raise ValueError(f"Unadmitted packet did not remain open: {lane}")
        report["unadmitted"][lane] = len(outcome["obligations"])
    return report


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("--snakemath", required=True, type=Path)
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="four-packets-") as directory:
        print(json.dumps(check(args.archive, args.snakemath.absolute(), Path(directory)), indent=2))
