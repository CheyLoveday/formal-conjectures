"""Select, replay and verify the local second-round SnakeMath evidence."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import tempfile

ROOT=Path(__file__).resolve().parent
CATEGORIES=("inputs","existence","variance","lattice","moments","reverse","smoothing","evidence")


def encode(value):
    return (json.dumps(value,sort_keys=True,indent=2)+"\n").encode()


def read(path):
    return json.loads(path.read_bytes())


def native(mathfile,*args):
    return json.loads(subprocess.check_output(["snakemath","-m",ROOT/mathfile,*args]))


def source(repo):
    lock=read(ROOT/"inputs/modfour.json")
    blob=subprocess.check_output(["git","-C",repo,"show",f"{lock['commit']}:{lock['path']}"])
    start,stop=lock["signature_bytes_half_open"]
    if (sha256(blob).hexdigest()!=lock["sha256"] or len(blob)!=lock["bytes"] or
            blob[start:stop]!=lock["signature_utf8"].encode() or
            sha256(blob[start:stop]).hexdigest()!=lock["signature_sha256"]):
        raise ValueError("Formal Conjectures source lock does not match the Git object")


def events(work,action):
    operations=work/"operations"
    operations.mkdir(parents=True,exist_ok=True)
    plan=native("Intake.yaml","plan")
    for c in plan["lanes"]:
        lane=c["lane"]
        e={"event_id":lane+"-"+action,"lane":lane,"revision":c["target"]["revision"],
           "attempt":lane+"-a","action":action,"seconds":14400 if action=="reserve" else 0}
        path=operations/(e["event_id"]+".json")
        path.write_bytes(encode({"schema":"snakemath/attempt-event-v1",
                    "campaign_sha256":plan["campaign_sha256"],"event":e}))
        native("Intake.yaml","ingest","--journal",operations/"attempts.sqlite","--event",path)
    return native("Intake.yaml","status","--journal",operations/"attempts.sqlite")


def scientific(work,cores):
    directory=work/"science"
    directory.mkdir(parents=True,exist_ok=True)
    cache=work/"cache"/sha256((ROOT/"Science.smk").read_bytes()).hexdigest()
    cache.mkdir(exist_ok=True,parents=True)
    args=["snakemake","-s",ROOT/"Science.smk","--directory",directory,"--cores",str(cores),
          "--profile","none","--scheduler","greedy","--runtime-source-cache-path",cache]
    subprocess.run(args,check=True)
    result={k:sha256((directory/(k+".json")).read_bytes()).hexdigest() for k in
            ("prior","lattice","variance","moments","reverse","scalar","models","smoothing")}
    return result


def selection():
    intake=read(ROOT/"Intake.yaml")
    target=intake["claims"][0]
    if target["lane"]!="existence":
        raise ValueError("Unexpected intake target")
    statements={
        "analytic":"The cited Dirichlet GRH, explicit formula, Platt low-zero simplicity, and signed zero-count bounds apply to the ordinary conductor-four race.",
        "previous":"The 3130 signed-by-conjugation simple positive beta-zero intervals below 3000 are complete under the analytic inputs of the previous round.",
        "variance":"Under the stated analytic inputs, the ordinary mod-four race variance is strictly less than 0.155570206.",
        "spectral":"The first 32 positive beta-zero ordinates satisfy no nonzero integer relation of coefficient height at most 1453561151 within the certified selection.",
        "lead":"Under the cited Dirichlet GRH and analytic inputs, the ordinary strict mod-four lead has lower logarithmic density at least 0.96561501.",
        "reverse":"Under the cited Dirichlet GRH and analytic inputs, the strict reverse mod-four race has lower logarithmic density greater than 0.00000001.",
        "bridge":"Under the stated explicit-formula hypotheses an ordinate rationally extreme among the signed beta ordinates and zero implies an atom-free limiting law.",
        "stepanov":"Under Dirichlet GRH the normalized ordinary mod-four error agrees essentially uniformly at infinity, up to o(1), with a bilateral Stepanov S2 almost-periodic function.",
        "window":"Under the stated hypotheses the two strict ordinary-race bounds hold for lower logarithmic densities uniformly over translated log windows.",
        "critical-input":"The first 64 certified frequencies have no relation of coefficient height 362678528 or smaller, and the two signed heat minimum endpoint tests pass using the given census and tail bound.",
        "heat-natural":"Under the stated hypotheses the actual smoothed lead is eventually strictly positive at and above the critical time, and both strict signs lack a natural density below it for positive smoothing times.",
        "heat":"Under the stated Dirichlet GRH and analytic inputs each positive heat time yields sign densities and a unique transition time in (0.00133666944130,0.00133666944240).",
    }
    # The original conjecture has no closing derivation.
    defs=[target.copy()]
    for lane,statement in statements.items():
        defs.append(dict(lane=lane,claim="ordinary-mod4/"+lane,revision=sha256(statement.encode()).hexdigest(),
                         scope="finite" if lane in {"previous","spectral","critical-input"} else "universal"))
    facts={d["lane"]:{k:d[k] for k in ("claim","revision","scope")}|{"witness":None} for d in defs}
    members={}
    paths=[ROOT/p for p in ("Intake.yaml","README.md","Science.smk","campaign.py","replay.py")]
    for category in CATEGORIES:
        paths.extend(p for p in sorted((ROOT/category).iterdir()) if p.is_file() and p.suffix in
                     {".md",".json",".py",".cpp",".c",".txt",".zip"})
    for p in paths:
        raw=p.read_bytes()
        members[p.relative_to(ROOT).as_posix()]={"bytes":len(raw),"sha256":sha256(raw).hexdigest()}
    deps=[
        ("analytic","reviewed_argument","variance/README.md",[]),
        ("previous","finite_check","inputs/round1.zip",["analytic"]),
        ("variance","reviewed_argument","variance/README.md",["analytic"]),
        ("spectral","finite_check","lattice/receipt.json",["previous"]),
        ("lead","reviewed_argument","moments/README.md",["previous","analytic","variance"]),
        ("reverse","reviewed_argument","reverse/SCALAR.md",["previous","analytic"]),
        ("bridge","reviewed_argument","existence/RESEARCH.md",["analytic"]),
        ("stepanov","reviewed_argument","smoothing/REVIEW.md",["analytic"]),
        ("window","reviewed_argument","existence/WINDOWS.md",["stepanov","lead","reverse"]),
        ("critical-input","finite_check","smoothing/receipt.json",["previous","analytic"]),
        ("heat","reviewed_argument","smoothing/README.md",["critical-input","variance","analytic"]),
        ("heat-natural","reviewed_argument","smoothing/REVIEW.md",["heat","stepanov"]),
    ]
    routes=[dict(conclusion=facts[lane],premises=[facts[k] for k in needs],joins=[],
                 kind=kind,evidence=members[filename]["sha256"]) for lane,kind,filename,needs in deps]
    return dict(schema="snakemath/campaign-v1",campaign="Ordinary-mod-four-round-2-return",
                claims=defs,derivations=routes,budget=intake["budget"],members=members)


def retained(path,data,record):
    if record:
        path.parent.mkdir(exist_ok=True,parents=True)
        path.write_bytes(data)
    elif path.read_bytes()!=data:
        raise ValueError(f"Retained output differs: {path.name}")


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",choices=["replay","record"])
    parser.add_argument("--work",required=True,type=Path)
    parser.add_argument("--cores",type=int,default=3)
    parser.add_argument("--formal-conjectures",type=Path,default=ROOT.parents[3] if len(ROOT.parents)>3 else None)
    args=parser.parse_args()
    if args.formal_conjectures is None:
        parser.error("supply --formal-conjectures for the pinned source object")
    source(args.formal_conjectures)
    work=args.work.resolve()
    work.mkdir(parents=True,exist_ok=True)
    record=args.mode=="record"
    native("Intake.yaml","validate")
    events(work,"reserve")
    for extra in (["--dry-run"],[]):
        native("Intake.yaml","run",*extra,"--directory",work/"intake")
    evidence=scientific(work,args.cores)
    status=events(work,"qualified")
    if status["recorded_events"]!=8 or any(x["state"]!="qualified" for x in status["attempts"]):
        raise ValueError("Incomplete local attempt history")
    retained(ROOT/"evidence/science.json",encode(evidence),record)
    retained(ROOT/"evidence/attempts.json",encode(status),record)
    retained(ROOT/"Mathfile.yaml",encode(selection()),record)
    native("Mathfile.yaml","validate")
    native("Mathfile.yaml","run","--dry-run","--directory",work/"result")
    run=native("Mathfile.yaml","run","--directory",work/"result")
    run_dir=Path(run["directory"]); packet=run_dir/"research.zip"
    assessment=read(run_dir/"assessment.json")
    if assessment["supported"] or len(assessment["blocked"])!=12:
        raise ValueError("Unexpected owner assessment")
    native("Mathfile.yaml","packet","verify",packet)
    with tempfile.TemporaryDirectory() as tmp:
        copy=Path(tmp)/"independent.zip"
        native("Mathfile.yaml","packet","export",copy)
        raw=packet.read_bytes()
        if copy.read_bytes()!=raw:
            raise ValueError("Different deterministic packet")
        copy.write_bytes(raw[:-1]+bytes([raw[-1]^1]))
        bad=subprocess.run(["snakemath","-m",ROOT/"Mathfile.yaml","packet","verify",copy],capture_output=True)
        if bad.returncode!=1 or b"archive differs" not in bad.stderr:
            raise ValueError("One-byte mutation control failed")
    if record or (ROOT/"research.zip").exists():
        retained(ROOT/"research.zip",raw,record)
    checks={"native_state":run["state"],"output_digests":run["outputs"],
            "byte_identical_exports":True,"mutation_rejected":True,"owner_assessment":assessment,
            "scientific_outputs":len(evidence)}
    if record or (ROOT/"verification.json").exists():
        retained(ROOT/"verification.json",encode(checks),record)
    print(json.dumps({k:v for k,v in checks.items() if k!="owner_assessment"},indent=2))


if __name__=="__main__":
    main()
