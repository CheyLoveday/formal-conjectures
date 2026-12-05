"""Run the two local Snakemake workflows and bind their verified returns to SnakeMath."""
import argparse
import csv
import json
import os
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
ENGINE_REV = "ebd4ca7a74b3e6739f82da404ded960a776e873d"


def read(path):
    return json.loads(path.read_bytes())


def dump(value):
    return (json.dumps(value, indent=2, sort_keys=True) + "\n").encode()


def native(*args):
    cmd = [sys.executable, "-B", "-m", "snakemath.cli", "-m", ROOT/"Mathfile.yaml", *args]
    return json.loads(subprocess.check_output(cmd))


def journal(work, plan, action):
    directory = work/"operations"
    directory.mkdir(exist_ok=True, parents=True)
    for lane in plan["lanes"]:
        name = lane["lane"]
        event_name = f"{name}-{action}"
        event = {
            "event_id": event_name, "lane": name, "revision": lane["target"]["revision"],
            "attempt": f"{name}-local", "action": action,
            "seconds": plan["budget"]["seconds_per_attempt"] if action == "reserve" else 0,
        }
        path = directory/(event_name+".json")
        path.write_bytes(dump({"schema":"snakemath/attempt-event-v1",
                               "campaign_sha256": plan["campaign_sha256"], "event":event}))
        native("ingest", "--event", path, "--journal", directory/"attempts.sqlite")


def execute(work, cores):
    cache = work/"cache"
    cache.mkdir(parents=True,exist_ok=True)
    for workflow, output in [("Snakefile","run"), ("Followup.smk","late")]:
        directory = work/output
        directory.mkdir(exist_ok=True)
        subprocess.run(["snakemake", "--snakefile", ROOT/workflow, "--directory", directory,
                        "--cores", str(cores), "--profile", "none", "--scheduler", "greedy",
                        "--runtime-source-cache-path", cache], check=True)


def crosscheck(exponent, independent):
    primary = ROOT/f"e{exponent}-arithmetic"/f"traces{exponent}.csv"
    with primary.open() as f:
        original = [[int(r[k]) for k in ("q","max_x","surviving_traces")] for r in csv.DictReader(f)]
    independent = list(independent)
    if original != independent or len(original)!={6:110,7:353}[exponent] or any(r[2] for r in original):
        raise ValueError(f"Trace implementations disagree at exponent {exponent}")
    return {"branches":len(original), "trace_positions":sum(r[1]+1 for r in original),
            "survivors":0, "first_prime":original[0][0], "last_prime":original[-1][0]}


def collect(work, plan, record):
    run, late = work/"run", work/"late"
    seven = crosscheck(7, read(run/"trace-summary.json")["rows"])
    six = crosscheck(6, (list(map(int,row)) for row in csv.reader((late/"traces6.csv").read_text().splitlines())))
    race = read(late/"race.json")
    if (race["positive_lower_log_density"],race["census_count"],race["pair_frequencies"]) != (
        "5954723/6250000",3130,1957201):
        raise ValueError("Unexpected prime-race return")
    if "1,276 discriminants" not in (late/"catalogue.txt").read_text():
        raise ValueError("Missing positive catalogue control")
    intake = read(run/"intake.json")
    if intake["plan"]!=plan or intake["declaration"]["signature_sha256"]!=plan["lanes"][1]["target"]["revision"]:
        raise ValueError("The native source selection differs")
    if read(run/"bands.json")!=read(ROOT/"class-bands/results.json"):
        raise ValueError("Rank restrictions changed")
    journal(work,plan,"qualified")
    status=native("status","--journal",work/"operations/attempts.sqlite")
    if status["recorded_events"]!=4 or any(x["state"]!="qualified" for x in status["attempts"]):
        raise ValueError("Expected two completed local attempts")
    files = {
        "replication/traces7.json":(run/"trace-summary.json").read_bytes(),
        "replication/traces6.csv":(late/"traces6.csv").read_bytes(),
        "evidence/race.json":(late/"race.json").read_bytes(),
        "evidence/sieve-controls.json":(late/"controls.json").read_bytes(),
        "evidence/intake.json":dump(intake), "evidence/attempts.json":dump(status),
        "evidence/comparison.json":dump({"six":six,"seven":seven,"catalogue":(late/"catalogue.txt").read_text().strip(),
             "snakemath_source_revision":ENGINE_REV, "snakemake":subprocess.check_output(
                 ["snakemake","--version"],text=True).strip()}),
    }
    for name, data in files.items():
        dest=ROOT/name
        if record:
            dest.parent.mkdir(exist_ok=True)
            dest.write_bytes(data)
        elif dest.read_bytes()!=data:
            raise ValueError(f"Retained evidence differs: {name}")
    print(json.dumps({"seven":seven, "six":six, "race":race["positive_lower_log_density"]}))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=["replay","record"])
    parser.add_argument("--work",required=True,type=Path)
    parser.add_argument("--cores",type=int,default=4)
    args=parser.parse_args()
    work=args.work.resolve()
    engine=Path(os.environ["SNAKEMATH_SOURCE"]).resolve()
    os.environ["PYTHONPATH"]=str(engine/"src")+os.pathsep+os.environ.get("PYTHONPATH","")
    os.environ["PYTHONDONTWRITEBYTECODE"]="1"
    # Only pinned distribution code actually used by the two workflows is required.
    for name in ("__init__","core/__init__","adapters/__init__","cli","application","packet","adapters/formal_conjectures","core/wire","core/graph","core/attempts"):
        rel=f"src/snakemath/{name}.py"
        expected=subprocess.check_output(["git","-C",engine,"show",f"{ENGINE_REV}:{rel}"])
        if expected!=(engine/rel).read_bytes():
            raise ValueError(f"SnakeMath module differs from pinned revision: {rel}")
    native("validate")
    plan=native("plan")
    journal(work,plan,"reserve")
    execute(work,args.cores)
    collect(work,plan,args.mode=="record")


if __name__=="__main__":
    main()
