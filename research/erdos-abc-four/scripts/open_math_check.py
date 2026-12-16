"""Build and test staged Four projects on the Open Math OS Linux machine."""
import argparse
from hashlib import sha256
import json
import os
from pathlib import Path
import platform
import shutil
import subprocess
import tempfile
from time import monotonic

ROOT = Path(__file__).resolve().parents[1]
SPEC = ROOT / "specification"
LEAN = "eb6cafb7290e8bd5f2937522d8d804f58f02bafc"
HELPER = "c5943cbe96fc791da30fee4e1d3893ad5948f4cf3a1023e7d2e511bb54d95b70"
CONSTANT = "OAI.NumberTheory.ABC.abc.variants.lt_constant_mul"
WEAKER = """import Four

theorem weakConstant (ε : ℝ) (hε : 0 < ε) : ∃ K : ℝ,
    ∀ (a b c : ℕ), 0 < a → 0 < b → 0 < c → ({a, b, c} : Set ℕ).Pairwise Nat.Coprime → a + b = c →
    c ≤ K * (OAI.NumberTheory.ABC.radical <| a * b * c : ℝ)^(1 + ε) := by
  obtain ⟨K, hK⟩ := OAI.NumberTheory.ABC.abc.variants.lt_constant_mul ε hε
  exact ⟨K, fun a b c ha hb hc hp hs => (hK a b c ha hb hc hp hs).le⟩
"""
ALTERED_RADICAL = """import Four

example (n : ℕ) : OAI.NumberTheory.ABC.radical n = n.primeFactors.prod id + 1 := by
  rfl
"""


def run(log, project, *argv, reject=None):
    start = monotonic()
    print(f"{log.stem}  {project.name}  {' '.join(argv)}", flush=True)
    result = subprocess.run(argv, cwd=project, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    log.write_bytes(result.stdout)
    if reject is None and result.returncode == 0:
        return result.stdout, round(monotonic() - start, 2)
    if reject is not None and result.returncode != 0 and reject.encode() in result.stdout:
        return result.stdout, round(monotonic() - start, 2)
    raise SystemExit(f"Unexpected exit {result.returncode}. See {log}")


def identity(project, evidence):
    lock = (project / "lake-manifest.json").read_bytes()
    if lock != (ROOT / "candidate/lake-manifest.json").read_bytes():
        raise SystemExit(f"Dependency lock changed in {project}")
    toolchain = (project / "lean-toolchain").read_text().strip()
    if toolchain != "leanprover/lean4:v4.35.0":
        raise SystemExit(f"Toolchain pin changed in {project}")
    observed = {}
    for package in json.loads(lock)["packages"]:
        name = package["name"]
        path = project / ".lake" / "packages" / name
        raw, _ = run(evidence / f"pin-{name}.log", path, "git", "rev-parse", "HEAD")
        if raw.decode().strip() != package["rev"]:
            raise SystemExit(f"Wrong {name} commit in {project}")
        dirty, _ = run(evidence / f"status-{name}.log", path, "git", "status", "--porcelain", "--untracked-files=no")
        if dirty:
            raise SystemExit(f"Tracked dependency changes in {path}")
        observed[name] = package["rev"]
    raw, _ = run(evidence / "lean-githash.log", project, "lake", "env", "lean", "--githash")
    if raw.decode().strip() != LEAN:
        raise SystemExit(f"Wrong Lean executable in {project}")
    run(evidence / "lake-version.log", project, "lake", "--version")
    return observed


def source_hashes(project):
    files = {}
    for directory, folders, names in os.walk(project):
        folders[:] = sorted(set(folders) - {".lake", ".git"})
        for name in [*folders, *names]:
            if (Path(directory) / name).is_symlink():
                raise SystemExit(f"Unexpected symlink in {project}: {name}")
        for name in sorted(set(names) - {".git"}):
            path = Path(directory) / name
            files[path.relative_to(project).as_posix()] = sha256(path.read_bytes()).hexdigest()
    return files


def verify_role(project, evidence, scratch, checker, selection, run_controls):
    pins = identity(project, evidence)
    before = source_hashes(project)
    _, seconds = run(evidence / "build.log", project, "lake", "--offline", "--no-cache", "--fail-fast",
                     "build", "+Four:olean")
    run(evidence / "audit.log", project, "lake", "env", "lean", "check/Audit.lean")
    raw, _ = run(evidence / "lean-path.log", project, "lake", "env", "printenv", "LEAN_PATH")
    lean_path = str(scratch) + os.pathsep + raw.decode().strip()
    compile_scratch = ("lake", "env", "lean", "-DwarningAsError=true", f"--root={scratch}",
                       "-o", str(scratch / "ODProofScratch.olean"), str(scratch / "ODProofScratch.lean"))
    readback = ("lake", "env", "env", f"LEAN_PATH={lean_path}", "lean", "-j1", "-s16384", "--run", str(checker))
    witness = scratch / "ODProofScratch.lean"
    shutil.copyfile(project / selection["scratch"], witness)
    run(evidence / "statements.log", project, *compile_scratch)
    raw, _ = run(evidence / "readback.ndjson", project, *readback,
                 *(f"{root}={name}" for root, name in selection["type_witnesses"].items()))
    rows = [json.loads(line) for line in raw.splitlines()]
    actual = {row["root"]: sorted(row["axioms"]) for row in rows}
    allowed = selection["axioms"]
    if len(rows) != len(actual) or actual.keys() != allowed.keys():
        raise SystemExit(f"Incomplete axiom account in {project}")
    for name, axioms in actual.items():
        if len(axioms) != len(set(axioms)) or set(axioms) - set(allowed[name]):
            raise SystemExit(f"Disallowed axioms in {name}: {axioms}")
    controls = {}
    if run_controls:
        witness.write_text(WEAKER)
        run(evidence / "weaker-witness-build.log", project, *compile_scratch)
        run(evidence / "weaker-witness-rejected.log", project, *readback, f"{CONSTANT}=weakConstant",
            reject="Declaration statement differs from frozen scratch witness")
        controls["weaker_conclusion"] = "REJECTED"
        witness.write_text(ALTERED_RADICAL)
        run(evidence / "altered-radical-rejected.log", project, *compile_scratch,
            reject="Tactic `rfl` failed")
        controls["altered_radical"] = "REJECTED"
    if before != source_hashes(project):
        raise SystemExit(f"Sources changed during {project.name} checks")
    return {"source_sha256": before, "lean_git": LEAN, "packages": pins, "build_seconds": seconds,
            "axioms": actual, "adverse_controls": controls}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("staged", type=Path, help="Parent of the staged candidate and reference roots")
    parser.add_argument("results", type=Path, help="New directory outside both project roots")
    args = parser.parse_args()
    if platform.system() != "Linux":
        parser.error("Run this on the Open Math OS Linux machine")
    staged, results = args.staged.resolve(), args.results.resolve()
    projects = [staged / role for role in ("candidate", "reference")]
    if any(results.is_relative_to(project) for project in projects):
        parser.error("Keep results outside both project roots")
    results.mkdir()
    raw = (SPEC / "FocusedAxioms-rc1.lean.txt").read_bytes()
    if sha256(raw).hexdigest() != HELPER:
        raise SystemExit("The released odProof readback helper changed")
    selection = json.loads((SPEC / "focused.json").read_bytes())["checks"][1]
    report = {"platform": platform.platform(), "readback_helper_sha256": HELPER, "roles": {}}
    for project in projects:
        evidence = results / project.name
        evidence.mkdir()
        with tempfile.TemporaryDirectory(prefix="four-readback-") as directory:
            scratch = Path(directory)
            checker = scratch / "FocusedAxioms.lean"
            checker.write_bytes(raw)
            report["roles"][project.name] = verify_role(project, evidence, scratch, checker, selection,
                                                        project.name == "candidate")
    (results / "open-math-result.json").write_text(json.dumps(report, indent=2) + "\n")


if __name__ == "__main__":
    main()
