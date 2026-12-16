"""Stage the two frozen Lean trees. Optional odProof commands are offline only."""
import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess

BASE = Path(__file__).resolve().parent.parent
SPEC = BASE / "specification"


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def inventory(role):
    records = {}
    for row in (SPEC / (role + ".sha256")).read_text().splitlines():
        sha, name = row.split("  ", 1)
        rel = Path(name)
        if rel.is_absolute() or ".." in rel.parts or name in records or rel.as_posix() != name:
            raise ValueError(f"Unsafe or duplicate source {name}")
        records[name] = sha
    return records


def sources(role):
    pinned = inventory(role)
    found = {}
    for name in (["candidate"] if role == "candidate" else ["candidate", "reference"]):
        root = BASE / name
        for path in root.rglob("*"):
            key = path.relative_to(root)
            if ".lake" in key.parts:
                continue
            if path.is_symlink():
                raise ValueError(f"Unexpected symlink {path}")
            if path.is_file():
                found[key.as_posix()] = path
    if found.keys() != pinned.keys():
        raise ValueError(f"Inventory mismatch for {role}: {found.keys() ^ pinned.keys()}")
    for key, sha in pinned.items():
        if digest(found[key]) != sha:
            raise ValueError(f"{role} source changed: {key}")
    return found


def stage(out, role, files):
    tree = out / role
    tree.mkdir()
    for key, src in files.items():
        dest = tree / key
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(src, dest)
    print(f"Staged {role} in {tree}", flush=True)


def preview(out, exe, mode, selection):
    args = [exe, "verify", str(out / "candidate"), str(out / (mode + "-result")),
            "--check-only", "--modal", "--modal-app", "preview-app",
            "--modal-image", "im-PreviewOnly", "--modal-volume", "preview-volume",
            "--modal-environment", selection["mathlib_environment"],
            "--allocation-profile", str(SPEC / ("allocation-" + mode + ".json"))]
    if mode == "focused":
        args.extend(["--focused-checks", str(SPEC / "focused.json")])
    else:
        args.extend(["--reference", str(out / "reference")])
        for field, flag in [("targets", "--target"),
                            ("protected_definitions", "--protected-definition"),
                            ("dependency_protected_definitions", "--dependency-protected-definition")]:
            for item in selection[field]:
                args.extend([flag, item])
    proc = subprocess.run(args, stdout=subprocess.PIPE, check=True)
    data = json.loads(proc.stdout)
    if data["operation"] != "modal-preview":
        raise ValueError("Unexpected odProof operation")
    frozen = json.loads((BASE / "verification" / (mode + ".preview.json")).read_bytes())
    for key in ("selection_sha256", "source_inventory"):
        if data[key] != frozen[key]:
            raise ValueError(f"{mode} preview changed {key}")
    dest = out / (mode + ".preview.json")
    dest.write_bytes(proc.stdout)
    print(mode, data["selection_sha256"], flush=True)


def checked_selection():
    selection = json.loads((SPEC / "selection.json").read_text())
    check = json.loads((SPEC / "focused.json").read_text())["checks"][1]
    if check["sha256"] != digest(BASE / "candidate" / check["scratch"]):
        raise ValueError("Focused scratch digest mismatch")
    targets = set(selection["targets"])
    if (len(selection["targets"]) != 13 or len(targets) != 13 or
            targets != set(check["axioms"]) or targets != set(check["type_witnesses"])):
        raise ValueError("Target lists differ")
    protected = ["Erdos393.f", "Erdos373.S", "Erdos367.B", "OAI.NumberTheory.ABC.radical"]
    if (sorted(selection["protected_definitions"]) != sorted(protected) or
            selection["dependency_protected_definitions"] != ["Nat.maxPrimeFac"]):
        raise ValueError("Protected definitions differ")
    return selection


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="A fresh directory outside this handoff")
    parser.add_argument("--preview", action="store_true", help="Run odProof RC1 --check-only")
    parser.add_argument("--odproof", default="odproof", help="Path to the RC1 executable")
    options = parser.parse_args()
    out = options.output.resolve()
    if out == BASE or BASE in out.parents:
        parser.error("Choose a fresh destination outside the source folder")
    selection = checked_selection()
    files = {role: sources(role) for role in ("candidate", "reference")}
    out.mkdir(parents=True, exist_ok=False)
    for role, inventory_files in files.items():
        stage(out, role, inventory_files)
    if options.preview:
        for mode in ["focused", "strict"]:
            preview(out, options.odproof, mode, selection)


if __name__ == "__main__":
    main()
