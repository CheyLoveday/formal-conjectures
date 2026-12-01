"""Prepare the source-only native prime-mass qualification project for odProof."""

import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil


ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
NATIVE = ROOT / (
    "erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate"
)
DONOR_SHA256 = "06bef3c9cdbe956f4e1f6e138eec6f04f11bbfe3a6ff83bf0ed2e61e6766c22a"
REGISTRATION_BLOB = "6dfed3675af86c6d6841a2676fbc66831d2e4665"
MATHLIB = "56a005855ea17e0b0958f73ec801ae140b0a1679"
SOURCE_DIRECTORIES = (
    HERE,
    NATIVE,
    ROOT / "verification/transport",
    ROOT / "verification/root-equality",
    ROOT / "verification/analytic",
    ROOT / "verification/native",
)
IMPORT = re.compile(r"^(?:public )?import\s+(\S+)", re.MULTILINE)


def donor_modules(donor):
    data = donor.read_bytes()
    if hashlib.sha256(data).hexdigest() != DONOR_SHA256:
        raise ValueError("The pinned A004432 source digest does not match.")
    lines = data.decode().splitlines(keepends=True)

    def retain(*parts):
        return "".join("".join(lines[start - 1:end]) for start, end in parts)

    credit = (
        "/- Source qualification copy from proofs/oeis-a004432.lean at\n"
        "f819bc658afbbdf8af8329decacc6335d1f13c9d. Original line ranges "
        "are recorded in prepare.py. -/\n"
    )
    determinant = retain((7589, 9581))
    ordered_product = "exact Finset.one_le_prod (fun i _ => hb1 i)"
    if determinant.count(ordered_product) != 1:
        raise ValueError("Expected exactly one ordered real product port.")
    determinant = determinant.replace(
        ordered_product,
        "-- Real multiplication is monotone here because the factors are at least one.\n"
        "    exact Finset.one_le_prod₀ (fun i _ => hb1 i)",
    )
    return {
        "PrimeMassGeometry": "import Mathlib\n\n" + credit
        + retain((7044, 7142), (7169, 7362), (7379, 7380), (7472, 7549))
        + "\nend A004432Spacing\n",
        "PrimeMassDeterminant": "import Mathlib\n\n" + credit + determinant,
        "PrimeMassComparison": "import Mathlib\n\n" + credit + retain((9661, 10039)),
    }


def registered_module(statement):
    data = statement.read_bytes()
    header = f"blob {len(data)}\0".encode()
    if hashlib.sha1(header + data).hexdigest() != REGISTRATION_BLOB:
        raise ValueError("The pinned A343099 registration blob does not match.")
    source = data.decode()
    # Lift the literal statement type and its definitions into an independent namespace.
    definitions = source[source.index("def IsSumThreeDistinctOddSquares"):]
    definitions = definitions.split("/-- Conjecture in OEIS A343099", 1)[0]
    claim = re.search(r"^theorem main : (.+) := by$", source, re.MULTILINE)[1]
    return (
        "import PrimeMassTarget\n\n"
        "namespace A343099PrimeMassRegistration\n\n"
        + definitions
        + "def Target : Prop :=\n  " + claim + "\n\n"
        + "theorem «matches» : Target := A343099.solution\n\n"
        + "#print axioms «matches»\n\nend A343099PrimeMassRegistration\n"
    )


def transitive_modules(generated, roots):
    selected = {}

    def visit(module, importer):
        if module in selected or module.split(".")[0] in {"Mathlib", "Lean", "Init", "Std"}:
            return
        relative = Path(*module.split(".")).with_suffix(".lean")
        matches = [base / relative for base in SOURCE_DIRECTORIES if (base / relative).is_file()]
        if module in generated:
            source = generated[module]
        elif len(matches) == 1:
            source = matches[0].read_text()
        else:
            raise ValueError(f"{importer}: expected one source for {module}, found {matches}")
        selected[module] = source
        for imported in IMPORT.findall(source):
            visit(imported, module)

    for root in roots:
        visit(root, "qualification root")
    return selected


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("donor", type=Path)
    parser.add_argument("registration", type=Path)
    parser.add_argument("output", type=Path, help="fresh packet directory")
    args = parser.parse_args()
    generated = donor_modules(args.donor)
    generated["PrimeMassRegistered"] = registered_module(args.registration)
    checks = {
        "density": ("PrimeMassDensity", []),
        "finite": ("PrimeMassFinite", []),
        "determinant": ("PrimeMassInputs", []),
        "packing": ("PrimeMassPacking", ["density"]),
        "classification": ("PrimeMassRegistered", ["finite", "determinant", "packing"]),
    }
    modules = transitive_modules(generated, [module for module, _ in checks.values()])
    args.output.mkdir()
    project = args.output / "candidate"
    project.mkdir()
    for module, source in sorted(modules.items()):
        dest = project / Path(*module.split(".")).with_suffix(".lean")
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(source)

    for name in ("lake-manifest.json", "lean-toolchain"):
        shutil.copyfile(NATIVE / name, project / name)
    (project / "lakefile.toml").write_text(
        'name = "a343099Handoff"\n'
        'defaultTargets = ["PrimeMassQualification"]\n\n'
        '[[lean_lib]]\nname = "PrimeMassQualification"\n'
        f'roots = {json.dumps(list(modules))}\n\n'
        '[[require]]\nname = "mathlib"\n'
        'git = "https://github.com/leanprover-community/mathlib4"\n'
        f'rev = "{MATHLIB}"\n'
    )
    plan = [
        {"id": name, "module": module, "requires": requires}
        for name, (module, requires) in checks.items()
    ]
    reporter = project / "scratch" / "RegisteredAudit.lean"
    reporter.parent.mkdir()
    reporter.write_text(
        "import PrimeMassRegistered\n\n"
        "namespace A343099PrimeMassReadback\n\n"
        "theorem frozenType : A343099.RegisteredSpec.MainType :=\n"
        "  A343099PrimeMassRegistration.matches\n\n"
        "end A343099PrimeMassReadback\n\n"
        "#check @A343099.solution\n"
        "#check @A343099PrimeMassRegistration.matches\n"
        "#print axioms A343099.solution\n"
    )
    plan.append({
        "id": "registered-type-and-axioms",
        "requires": ["classification"],
        "scratch": "scratch/RegisteredAudit.lean",
        "sha256": hashlib.sha256(reporter.read_bytes()).hexdigest(),
        "axioms": {"A343099.solution": ["Classical.choice", "Quot.sound", "propext"]},
        "type_witnesses": {"A343099.solution": "A343099PrimeMassReadback.frozenType"},
    })
    (args.output / "focused.json").write_text(json.dumps({"checks": plan}, indent=2) + "\n")
    manifest = {str(p.relative_to(project)): hashlib.sha256(p.read_bytes()).hexdigest()
                for p in sorted(project.rglob("*")) if p.is_file()}
    (args.output / "source-sha256.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(f"Prepared {len(modules)} Lean modules and {len(plan)} odProof checks in {args.output}.")


if __name__ == "__main__":
    main()
