"""Execute one scientific check and emit its deterministic result."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

from campaign import ROOT, digest, encoded, read, verify_source


def source(repo, work):
    lock = verify_source(repo)
    prior = ROOT / "inputs/round2.zip"
    expected = read(ROOT / "Intake.yaml")["members"]["inputs/round2.zip"]["sha256"]
    if digest(prior.read_bytes()) != expected:
        raise ValueError("Prior campaign differs from intake")
    with tempfile.TemporaryDirectory(dir=work) as temp:
        folder = Path(temp) / "previous"
        with zipfile.ZipFile(prior) as packet:
            packet.extractall(folder)
            declaration = json.loads(packet.read("inputs/modfour.json"))
            if declaration != lock:
                raise ValueError("Prior campaign selected another target")
        previous_work = Path(temp) / "scratch"
        result = subprocess.check_output([sys.executable, "-B", folder / "campaign.py",
                                          "replay", "--work", previous_work,
                                          "--formal-conjectures", repo], text=True)
        native = json.loads(result)
        if native["output_digests"]["research.zip"] != expected:
            raise ValueError("Prior pipeline did not reproduce the selected archive")
        return {"signature_sha256": lock["signature_sha256"], "commit": lock["commit"],
                "previous_campaign": native}


def run(args):
    if not __debug__ or os.environ.get("PYTHONOPTIMIZE"):
        raise ValueError("Exact checks require ordinary Python assertions")
    if args.job == "source":
        result = source(args.repo, args.output.resolve().parent)
    elif args.job in {"order", "atom"}:
        entry = {"order": "analytic/at_ordinary.py", "atom": "concentration/check_atom.py"}[args.job]
        result = json.loads(subprocess.check_output([sys.executable, "-B", ROOT / entry]))
    else:
        folder = ROOT / args.job
        script = folder / ("check_forks.py" if args.job == "arithmetic" else "check.py")
        with tempfile.TemporaryDirectory() as tmp:
            cmd = [sys.executable, "-B", script]
            if args.job == "concentration":
                census = Path(tmp) / "census.txt"
                with zipfile.ZipFile(ROOT / "inputs/round2.zip") as packet:
                    census.write_bytes(packet.read("inputs/beta-census-3000.txt"))
                cmd.extend(["--census", census])
            result = json.loads(subprocess.check_output(cmd, cwd=folder))
            receipt = folder / "receipt.json"
            if receipt.exists() and result != read(receipt):
                raise ValueError(f"Published receipt differs for {args.job}")
    args.output.write_bytes(encoded(result))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("job")
    parser.add_argument("output", type=Path)
    parser.add_argument("--repo", required=True, type=Path)
    run(parser.parse_args())
