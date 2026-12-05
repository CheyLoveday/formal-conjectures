"""Replay the prime race, catalogue and sieve controls in a separate local directory."""
import json
import subprocess
import sys
from pathlib import Path

HERE = Path(workflow.basedir)
RACE = HERE / "prime-race"
CPP = HERE / "replication/verify.cpp"
primary_sources = [str(HERE / "e7-arithmetic/norm_sieve.cpp"), str(HERE / "e6-arithmetic/crt_trace.cpp")]
primary_receipts = [str(HERE / "e7-arithmetic/traces7.csv"), str(HERE / "e6-arithmetic/traces6.csv")]

rule all:
    input: "race.json", "catalogue.txt", "controls.json", "traces6.csv"

rule race:
    input: [str(f) for f in sorted(RACE.iterdir()) if f.suffix in {".c",".h",".py",".txt"}]
    output: "race.json"
    run:
        with open(output[0], "w") as out:
            subprocess.run([sys.executable, "-B", str(RACE/"replay.py")], stdout=out, check=True)
        json.loads(Path(output[0]).read_bytes())

rule catalogue:
    input: str(HERE/"check_list.py"), str(HERE/"listed-orders.json")
    output: "catalogue.txt"
    run:
        with open(output[0], "w") as out:
            subprocess.run([sys.executable, "-B", input[0]], stdout=out, check=True)

rule controls:
    input: primary_sources + primary_receipts + [str(HERE/"e7-arithmetic/check_receipt.py"), str(HERE/"e7-analytic/review_sieve.cpp")]
    output: "controls.json"
    run:
        logs = []
        for exponent, source, receipt in zip([7,6],input[:2],input[2:4]):
            binary = Path(f"control-{exponent}").resolve()
            subprocess.run(["clang++", "-std=c++17", "-O2", source, "-o", binary],check=True)
            for cmd in ([binary, "--control"], [sys.executable, "-B", input[4], str(exponent), receipt]):
                logs.append(subprocess.check_output(cmd, text=True).strip())
        binary = Path("review-e7").resolve()
        subprocess.run(["clang++", "-std=c++17", "-O2", "-fsanitize=undefined", "-fno-sanitize-recover=all", input[5], "-o", binary],check=True)
        logs.append(subprocess.check_output([binary],text=True).strip())
        Path(output[0]).write_text(json.dumps(logs, indent=2)+"\n")

rule six:
    input: str(CPP)
    output: "traces6.csv"
    run:
        binary = Path("independent-e6").resolve()
        subprocess.run(["clang++","-std=c++17","-O3",input[0],"-o",binary],check=True)
        with open(output[0],"w") as out:
            subprocess.run([binary,"6","2069","2909"],stdout=out,check=True)
