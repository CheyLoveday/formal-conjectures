"""Exercise the frozen preparation command against damaged copies, without Lean."""
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def run(root, destination):
    return subprocess.run(
        [sys.executable, "-IB", str(root / "scripts/prepare.py"), str(destination)],
        capture_output=True, text=True)


def main():
    results = {}
    with tempfile.TemporaryDirectory(prefix="four-intake-") as scratch:
        tmp = Path(scratch)
        root = tmp / "copy"
        for name in ("candidate", "reference", "specification", "scripts"):
            shutil.copytree(ROOT / name, root / name)
        run(root, tmp / "baseline").check_returncode()

        def reject(label, file, replacement, diagnostic):
            original = file.read_bytes()
            if replacement is None:
                file.unlink()
            else:
                file.write_bytes(replacement)
            output = tmp / "invalid"
            result = run(root, output)
            if result.returncode == 0 or diagnostic not in result.stderr or output.exists():
                raise RuntimeError(f"{label}: preparation did not reject the input cleanly")
            results[label] = diagnostic
            file.write_bytes(original)

        selection = root / "specification/selection.json"
        for label, field, duplicate in [
            ("missing target", "targets", False), ("duplicate target", "targets", True),
            ("missing abc target", "targets", False),
            ("missing project definition", "protected_definitions", False),
            ("missing bridge radical", "protected_definitions", False),
            ("missing dependency definition", "dependency_protected_definitions", False),
        ]:
            full = json.loads(selection.read_bytes())
            if duplicate:
                full[field].append(full[field][0])
            elif label == "missing abc target":
                full[field].remove("OAI.NumberTheory.ABC.abc")
            elif label == "missing bridge radical":
                full[field].remove("OpenAIAbcBridge.naturalRadical")
            else:
                full[field].pop()
            reject(label, selection, json.dumps(full).encode(),
                   "Target lists differ" if field == "targets" else "Protected definitions differ")
        for name, file, diagnostic in [
            ("candidate edit", "candidate/Four/SharpSpan.lean", "candidate source changed"),
            ("reference edit", "reference/Four/SharpSpan.lean", "reference source changed"),
            ("abc reference edit", "reference/OAI/NumberTheory/ABC/Main.lean", "reference source changed"),
            ("statement witness edit", "candidate/check/Boundaries.lean", "Focused scratch digest mismatch"),
        ]:
            path = root / file
            reject(name, path, path.read_bytes() + b"\n", diagnostic)
        reject("missing abc dependency", root / "candidate/OAI/NumberTheory/ABC/Main.lean",
               None, "Inventory mismatch")
    print(json.dumps(results, indent=2))


if __name__ == "__main__":
    main()
