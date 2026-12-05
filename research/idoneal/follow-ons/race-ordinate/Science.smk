"""Scientific dependencies for the local single-ordinate campaign."""
import subprocess
import sys
from pathlib import Path

HERE = Path(workflow.basedir)
JOBS = ("source", "translations", "arithmetic", "analytic", "concentration", "ordinate", "positive", "order", "atom", "signed")

rule all:
    input: expand("{job}.json", job=JOBS)

def local_inputs(wildcards):
    folder = HERE / {"order": "analytic", "atom": "concentration"}.get(wildcards.job, wildcards.job)
    return [str(p) for p in sorted(folder.glob("*")) if p.suffix in {".py", ".json", ".cpp", ".txt", ".c", ".tsv", ".h", ".cc"}]

rule science:
    input:
        worker=str(HERE / "science.py"),
        campaign=str(HERE / "campaign.py"),
        intake=str(HERE / "Intake.yaml"),
        prior=str(HERE / "inputs/round2.zip"),
        lock=str(HERE / "inputs/modfour.json"),
        checks=local_inputs,
        upstream=lambda w: {"signed": ["ordinate.json", str(HERE / "ordinate/centers256.txt")],
                            "atom": ["concentration.json"]}.get(w.job, [])
    output: "{job}.json"
    wildcard_constraints: job="source|translations|arithmetic|analytic|concentration|ordinate|positive|order|atom|signed"
    run:
        subprocess.run([sys.executable, "-B", input.worker, wildcards.job, output[0],
                        "--repo", config["repo"]], check=True)
