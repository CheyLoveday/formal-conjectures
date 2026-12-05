"""Reconstruct and compare the frozen Lean source trees without running Lean."""

import argparse
import importlib.util
import json
import re
import sys
import tempfile
from pathlib import Path


def load_prepare(path):
    spec = importlib.util.spec_from_file_location("prime_mass_prepare", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def tree(path):
    return {file.relative_to(path).as_posix(): file.read_bytes()
            for file in path.rglob("*") if file.is_file()}


def replace_once(source, old, new):
    if source.count(old) != 1:
        raise ValueError(f"Expected one occurrence of {old!r}")
    return source.replace(old, new, 1)


def candidate(prepare, donor, registration, output):
    original_argv = sys.argv
    try:
        sys.argv = ["prepare.py", str(donor), str(registration), str(output)]
        prepare.main()
    finally:
        sys.argv = original_argv
    return tree(output / "candidate")


def reference(candidate_files, registration_module):
    files = candidate_files.copy()
    spec = re.search(r"\ndef IsSumThreeDistinctOddSquares.*?\n\ndef Target : Prop :=\n  (.*?)\n\n",
                     registration_module, re.S)
    if not spec:
        raise ValueError("Independent registration format changed")
    content = spec[0].split("\ndef Target", 1)[0]
    content = re.sub(r"^/-- .*? -/\n", "", content, flags=re.M)
    files["IndependentRegisteredSpec.lean"] = (
        "import Assembly\nimport Mathlib.Tactic.NormNum\n\nnamespace A343099.RegisteredSpec\n"
        + content + "\ndef MainType : Prop :=\n  " + spec[1]
        + "\n\nend A343099.RegisteredSpec\n"
    ).encode()
    files["IndependentRegisteredTarget.lean"] = (
        "import PrimeMassTarget\n\n"
        "theorem A343099.solution : A343099.RegisteredSpec.MainType :=\n"
        "  A343099.ReferenceProof.solution\n"
    ).encode()
    files["StatementAudit.lean"] = ("import IndependentRegisteredSpec\n\nnamespace A343099.StatementAudit"
        + files["StatementAudit.lean"].decode().split("namespace A343099.StatementAudit", 1)[1]).encode()
    files["PrimeMassTarget.lean"] = files["PrimeMassTarget.lean"].replace(
        b"A343099.solution", b"A343099.ReferenceProof.solution"
    )
    files["PrimeMassRegistered.lean"] = (
        "import IndependentRegisteredTarget\n\nnamespace A343099PrimeMassRegistration\n"
        + content + "\ndef Target : Prop :=\n  " + spec[1]
        + "\n\ntheorem «matches» : Target := A343099.solution\n\nend A343099PrimeMassRegistration\n"
    ).encode()
    lake = files["lakefile.toml"].decode()
    roots = re.search(r"^roots = (.+)$", lake, re.M)[1]
    files["lakefile.toml"] = replace_once(lake, f"roots = {roots}", "roots = " + json.dumps(
        [*json.loads(roots), "IndependentRegisteredSpec", "IndependentRegisteredTarget"]
    )).encode()
    return files


def verify(actual, expected, label):
    differing = sorted(name for name in actual.keys() | expected.keys()
                       if actual.get(name) != expected.get(name))
    if differing:
        raise ValueError(f"{label}: missing, additional or different files: {differing}")
    print(f"{label}: all {len(expected)} files match the frozen archive")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("donor", type=Path)
    parser.add_argument("--packet", type=Path, default=Path(__file__).resolve().parents[1])
    args = parser.parse_args()
    packet = args.packet
    proof = packet / "proof/candidate"
    registration = packet / "specification/oeis-a343099-registration.lean.txt"
    prepare = load_prepare(packet / "verification/prime-mass/prepare.py")
    prepare.NATIVE = proof
    prepare.SOURCE_DIRECTORIES = (proof,)
    with tempfile.TemporaryDirectory() as scratch:
        rebuilt = candidate(prepare, args.donor, registration, Path(scratch) / "prepared")
        verify(rebuilt, tree(proof), "Candidate")
        rebuilt_reference = reference(rebuilt, prepare.registered_module(registration))
        verify(rebuilt_reference, tree(packet / "specification/reference"), "Reference")


if __name__ == "__main__":
    main()
