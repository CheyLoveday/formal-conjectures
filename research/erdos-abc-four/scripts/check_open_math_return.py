"""Check the source and evidence identities of an extracted Open Math return."""
import argparse
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
from open_math_check import HELPER, LEAN, source_hashes
from prepare import BASE, SPEC, checked_selection, digest, inventory


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("return_root", type=Path, help="Extracted return containing candidate, reference and four-evidence")
    root = parser.parse_args().return_root.resolve(strict=True)
    for path in root.rglob("*"):
        require(not path.is_symlink() and not {".lake", ".git"}.intersection(path.relative_to(root).parts),
                f"Unexpected cache, Git data or symlink: {path}")
    manifest = root / "SHA256SUMS"
    paths = set()
    for row in manifest.read_text().splitlines():
        checksum, name = row.split("  ", 1)
        path = Path(name)
        require(not path.is_absolute() and ".." not in path.parts and path.as_posix() == name
                and name not in paths and name != "SHA256SUMS", f"Unsafe or repeated entry: {name}")
        paths.add(name)
        require((root / path).is_file() and digest(root / path) == checksum, f"Digest mismatch: {name}")
    require(paths == set(source_hashes(root)) - {"SHA256SUMS"}, "Return inventory differs from manifest")
    evidence = root / "four-evidence"
    report = json.loads((evidence / "open-math-result.json").read_bytes())
    require(report["readback_helper_sha256"] == HELPER and report["platform"].startswith("Linux"),
            "Expected the pinned helper on Linux")
    lock = (BASE / "candidate/lake-manifest.json").read_bytes()
    pins = {row["name"]: row["rev"] for row in json.loads(lock)["packages"]}
    selected = set(checked_selection()["targets"])
    allowed = {"propext", "Classical.choice", "Quot.sound"}
    require(set(report["roles"]) == {"candidate", "reference"}, "Wrong role set")
    for role, observation in report["roles"].items():
        project = root / role
        actual = source_hashes(project)
        require(observation["source_sha256"] == actual, f"{role} differs from its observed build inputs")
        require((project / "lake-manifest.json").read_bytes() == lock
                and (project / "lean-toolchain").read_bytes() == (BASE / "candidate/lean-toolchain").read_bytes()
                and observation["packages"] == pins and observation["lean_git"] == LEAN, f"{role} pins changed")
        require((project / "check/Boundaries.lean").read_bytes() ==
                (BASE / "candidate/check/Boundaries.lean").read_bytes(), f"{role} witness changed")
        logs = evidence / role
        for name in ("build.log", "audit.log", "statements.log", "readback.ndjson"):
            require((logs / name).is_file(), f"Missing {role}/{name}")
        rows = [json.loads(line) for line in (logs / "readback.ndjson").read_bytes().splitlines()]
        axioms = {row["root"]: sorted(row["axioms"]) for row in rows}
        require(set(axioms) == selected and len(rows) == len(selected) and axioms == observation["axioms"],
                f"{role} axiom evidence differs from report or target list")
        require(all(set(names) <= allowed and len(set(names)) == len(names) for names in axioms.values()),
                f"{role} uses an unapproved axiom")
        before = inventory(role)
        for path in sorted(actual.keys() | before.keys()):
            if actual.get(path) != before.get(path):
                print(role, "added" if path not in before else "removed" if path not in actual else "changed", path)
    require(report["roles"]["candidate"]["adverse_controls"] ==
            {"weaker_conclusion": "REJECTED", "altered_radical": "REJECTED"}, "Incomplete adverse controls")
    print("Both roles and all 15 returned readbacks are bound to the returned files. Source review is pending.")


if __name__ == "__main__":
    main()
