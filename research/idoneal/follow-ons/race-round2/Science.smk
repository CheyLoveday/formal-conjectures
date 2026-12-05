"""Numerical checks whose outputs feed the native SnakeMath return selection."""
import subprocess
import sys
from pathlib import Path

HERE=Path(workflow.basedir)
WORKER=str(HERE/"replay.py")
JOBS=("lattice","variance","moments","reverse","scalar","models","smoothing")

rule all:
    input: expand("{name}.json",name=JOBS)

rule prior:
    input: str(HERE/"inputs/round1.zip"), str(HERE/"inputs/beta-census-3000.txt"), WORKER
    output: "census.txt","prior.json"
    run:
        subprocess.run([sys.executable, "-B", WORKER, "prior", *output],check=True)

def evidence(wildcards):
    category={"models":"existence","scalar":"reverse"}.get(wildcards.name,wildcards.name)
    files=[str(p) for p in sorted((HERE/category).iterdir()) if p.suffix in {".txt",".c",".cpp",".py",".json"}]
    if category=="smoothing":
        files.extend(str(HERE/"lattice"/name) for name in ("bracket.c","certificate.py"))
    if category=="moments":
        files.append(str(HERE/"variance/receipt.json"))
    return files

rule witness:
    input: census="census.txt", worker=WORKER, other=evidence
    output: "{name}.json"
    wildcard_constraints: name="lattice|variance|moments|reverse|scalar|models|smoothing"
    run:
        subprocess.run([sys.executable,"-B",WORKER,wildcards.name,input.census,output[0]],check=True)
