"""Optional, online. Fetch data at full revisions and never execute downloaded files."""
from pathlib import Path
import hashlib
import subprocess
import sys
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
raw = "https://raw.githubusercontent.com/"
fc = raw + "google-deepmind/formal-conjectures/d7374a80e898669310656782dac731c1739a4665/"
project = raw + "lkruer/conjectures/"
ext = project + "d42416ace335b42e05c6f46d250c869bce4b5239/problems/erdos-944/lean/reproducible/"
audit = project + "cae4f9f05dab5b0f78afb1f5b16e5ef828e2d397/problems/erdos-944/lean/reproducible/verification/"
wise = raw + "wiseguy325/formal-conjectures/aa78e815d11fffa90c53ad44c2c85c7ebc3090af/oeis_190969_conj2/"
abc = raw + "openai/math/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean"


def fetch(url, path):
    path.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run(["curl", "--fail", "--silent", "--show-error", "--location",
                    "--output", path, url], check=True)


if not __debug__:
    raise SystemExit("Run without -O")
with TemporaryDirectory() as tmp:
    work = Path(tmp)
    src, other = work / "fc", work / "external"
    for name in ("FormalConjectures/ErdosProblems/944.lean",
                 "FormalConjecturesForMathlib/Combinatorics/SimpleGraph/Coloring/Vertex.lean"):
        fetch(fc + name, src / name)
        fetch(ext + name, other / Path(name).name)
    for name in ("Solutions/Erdos944.lean", "PrizeSubmission.lean"):
        fetch(ext + name, other / Path(name).name)
    for name in ("manifest.json", "axiom-audit.log"):
        fetch(audit + name, other / name)
    for name in ("Solution.lean", "Challenge.lean"):
        fetch(wise + name, other / name)
    fetch(abc, work / "Main.lean")
    assert hashlib.sha256((work / "Main.lean").read_bytes()).hexdigest() == (
        "0a3ea6207427faa73d7a11b4b4a56e72d818c62336975290b7a1f26b3c25926b")
    commands = [(here, ["check_944.py", other, src], "check_944.json"),
                (here.parent / "proofs/a190969", ["check.py", "--external", other], "checks.json")]
    for folder, args, receipt in commands:
        observed = subprocess.check_output([sys.executable, "-E", "-B", *args], cwd=folder)
        assert observed == (folder / receipt).read_bytes()
    print("ABC hash, E944 source comparison and A190969 external match OK. No Lean replay.")
