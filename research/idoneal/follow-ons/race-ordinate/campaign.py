"""Run the single-ordinate campaign locally using the installed SnakeMath CLI."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
JOBS = ("source", "translations", "arithmetic", "analytic", "concentration", "ordinate", "positive", "order", "atom", "signed")


def digest(data):
    return sha256(data).hexdigest()


def encoded(value):
    return (json.dumps(value, sort_keys=True, indent=2) + "\n").encode()


def read(path):
    return json.loads(path.read_bytes())


def native(manifest, *args):
    return json.loads(subprocess.check_output(["snakemath", "-m", ROOT / manifest, *args]))


def save_or_compare(path, data, record):
    if record:
        path.write_bytes(data)
    elif path.read_bytes() != data:
        raise ValueError(f"Replay differs from {path}")


def verify_source(repo):
    source = read(ROOT / "inputs/modfour.json")
    raw = subprocess.check_output(["git", "-C", repo, "show", source["commit"] + ":" + source["path"]])
    start, end = source["signature_bytes_half_open"]
    signature = raw[start:end]
    if (digest(raw) != source["sha256"] or len(raw) != source["bytes"]
            or signature != source["signature_utf8"].encode() or digest(signature) != source["signature_sha256"]):
        raise ValueError("Pinned Formal Conjectures declaration differs")
    return source


def event(work, action):
    status = native("Intake.yaml", "plan")
    for item in status["lanes"]:
        lane = item["lane"]
        stamp = {"event_id": f"{lane}-{action}", "lane": lane, "revision": item["target"]["revision"],
                 "attempt": f"{lane}-a", "action": action, "seconds": 14400 if action == "reserve" else 0}
        path = work / (stamp["event_id"] + ".json")
        path.write_bytes(encoded({"schema": "snakemath/attempt-event-v1",
                                 "campaign_sha256": status["campaign_sha256"], "event": stamp}))
        native("Intake.yaml", "ingest", "--journal", work / "journal.sqlite", "--event", path)
    return native("Intake.yaml", "status", "--journal", work / "journal.sqlite")


def workflow(manifest, directory):
    native(manifest, "validate")
    native(manifest, "run", "--dry-run", "--directory", directory)
    result = native(manifest, "run", "--directory", directory)
    if result["state"] != "VERIFIED":
        raise ValueError(f"Native workflow failed for {manifest}")
    return Path(result["directory"]), result["outputs"]


def intake(work, repo):
    verify_source(repo)
    native("Intake.yaml", "validate")
    event(work, "reserve")
    workflow("Intake.yaml", work / "intake")


def science(work, repo, cores):
    out = work / "science"
    out.mkdir(exist_ok=True)
    cache = work / "cache" / digest((ROOT / "Science.smk").read_bytes())
    cache.mkdir(parents=True, exist_ok=True)
    subprocess.run(["snakemake", "-s", ROOT / "Science.smk", "--directory", out,
                    "--cores", str(cores), "--profile", "none", "--scheduler", "greedy",
                    "--runtime-source-cache-path", cache, "--config", "repo=" + str(repo)], check=True)
    return {name: read(out / (name + ".json")) for name in JOBS}


def selection():
    frozen = read(ROOT / "Intake.yaml")
    target = frozen["claims"][0]
    claims = [target]
    facts = {}
    routes = []
    members = {}
    manifest = read(ROOT / "routes.json")
    paths = ["Intake.yaml", "README.md", "campaign.py", "Science.smk", "science.py", "routes.json"]
    for folder in ("inputs", "translations", "analytic", "arithmetic", "concentration", "ordinate", "positive", "signed", "evidence"):
        paths.extend(p.relative_to(ROOT).as_posix() for p in sorted((ROOT / folder).iterdir()) if p.is_file())
    for name in paths:
        data = (ROOT / name).read_bytes()
        members[name] = {"bytes": len(data), "sha256": digest(data)}
    for item in manifest:
        lane = item["lane"]
        d = {"claim": "modfour-ordinate/" + lane, "revision": digest(item["statement"].encode()),
             "scope": item["scope"]}
        claims.append({"lane": lane, **d})
        facts[lane] = {**d, "witness": None}
        routes.append({"conclusion": facts[lane], "premises": [facts[key] for key in item["premises"]],
                       "kind": item["kind"], "evidence": members[item["evidence"]]["sha256"], "joins": []})
    return {"schema": "snakemath/campaign-v1", "campaign": "Ordinary-mod-four-single-ordinate-return",
            "claims": claims, "derivations": routes, "members": members, "budget": frozen["budget"]}


def run(args):
    work, repo = args.work.resolve(), args.formal_conjectures.resolve()
    work.mkdir(parents=True, exist_ok=True)
    intake(work, repo)
    if args.action == "intake":
        return
    record = args.action == "record"
    science_result = science(work, repo, args.cores)
    history = event(work, "qualified")
    if history["recorded_events"] != 2 * len(read(ROOT / "Intake.yaml")["claims"]) or any(
            attempt["state"] != "qualified" for attempt in history["attempts"]):
        raise ValueError("Incomplete local attempt journal")
    save_or_compare(ROOT / "evidence/science.json", encoded(science_result), record)
    save_or_compare(ROOT / "evidence/attempts.json", encoded(history), record)
    save_or_compare(ROOT / "Mathfile.yaml", encoded(selection()), record)
    result, output_hashes = workflow("Mathfile.yaml", work / "return")
    assessment = read(result / "assessment.json")
    if assessment["supported"] or len(assessment["blocked"]) != len(read(ROOT / "routes.json")):
        raise ValueError("Unexpected assessment under the empty owner-admission policy")
    archive = result / "research.zip"
    native("Mathfile.yaml", "packet", "verify", archive)
    raw = archive.read_bytes()
    with tempfile.TemporaryDirectory(dir=work) as tmp:
        other = Path(tmp) / "second.zip"
        native("Mathfile.yaml", "packet", "export", other)
        if other.read_bytes() != raw:
            raise ValueError("Independent packet export differed")
        damaged = bytearray(raw)
        damaged[len(damaged) // 2] ^= 1
        other.write_bytes(damaged)
        bad = subprocess.run(["snakemath", "-m", ROOT / "Mathfile.yaml", "packet", "verify", other],
                             capture_output=True)
        if bad.returncode != 1 or b"archive differs" not in bad.stderr:
            raise ValueError("Mutation did not produce the expected rejection")
    report = {"output_digests": output_hashes, "assessment": assessment,
              "native_state": "VERIFIED", "science_outputs": list(science_result),
              "independent_export_matches": True, "single_byte_mutation_rejected": True}
    for name, data in (("research.zip", raw), ("verification.json", encoded(report))):
        if record or (ROOT / name).is_file():
            save_or_compare(ROOT / name, data, record)
    print(json.dumps({"outputs": output_hashes, "science": list(science_result), "open": "existence"}))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("intake", "record", "replay"))
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--formal-conjectures", type=Path, required=True)
    parser.add_argument("--cores", type=int, default=3)
    run(parser.parse_args())
