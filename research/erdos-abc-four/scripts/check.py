"""Verify handoff hashes, selections and retained results. Does not execute Lean."""
from decimal import Decimal
import hashlib
import json
import sys
from pathlib import Path

sys.dont_write_bytecode = True
from prepare import BASE, SPEC, checked_selection, digest, sources

EVIDENCE = BASE / "verification"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def read(path):
    return json.loads(path.read_text())


def check_tree():
    lines = (BASE / "SHA256SUMS").read_text().splitlines()
    names = set()
    for line in lines:
        sha, path = line.split("  ", 1)
        file = BASE / path
        require(file.resolve().is_relative_to(BASE) and not file.is_symlink(), path)
        require(path not in names and digest(file) == sha, "Digest mismatch for " + path)
        names.add(path)
    actual = {x.relative_to(BASE).as_posix() for x in BASE.rglob("*")
              if x.is_file() and ".lake" not in x.parts and "__pycache__" not in x.parts}
    require(actual == names | {"SHA256SUMS"}, "Unexpected or missing files")
    print(f"Checked {len(names)} handoff files")


def check_sources():
    cand, ref = sources("candidate"), sources("reference")
    require(cand.keys() == ref.keys(), "Project inventories differ")
    changed = {name for name in cand if digest(cand[name]) != digest(ref[name])}
    require(changed == {"Four/Conclusion.lean", "Four/Factorial.lean", "Four/Pell.lean",
                        "Four/SharpSpan.lean", "JSP324/Direct/Span.lean",
                        "OAI/NumberTheory/ABC/Basic.lean", "OAI/NumberTheory/ABC/Main.lean"},
            "Reference modules")
    records = read(EVIDENCE / "abc-files.json")
    require(set(records) == {k for k in cand if k.startswith("OAI/")}, "abc inventory")
    modified = 0
    for path, row in records.items():
        require(digest(cand[path]) == row["staged"], path)
        if row["upstream"] == row["staged"]:
            b = cand[path].read_bytes()
            git = hashlib.sha1(b"blob " + str(len(b)).encode() + b"\0" + b).hexdigest()
            require(git == row["git_blob"], path)
        else:
            modified += 1
    require((len(records), modified) == (507, 8), "abc port")
    print(f"Checked {len(cand)} files per tree, {len(changed)} reference overlays and {modified} abc edits")


def check_verification():
    selection = checked_selection()
    checks = read(SPEC / "focused.json")["checks"]
    job = checks[-1]
    require(digest(BASE / "candidate" / job["scratch"]) == job["sha256"], "Scratch file")
    goals = set(selection["targets"])
    require(len(goals) == 15 and goals == set(job["axioms"]) == set(job["type_witnesses"]),
            "Inconsistent target names")
    focused = read(EVIDENCE / "formal-abc/focused.preview.json")
    strict = read(EVIDENCE / "formal-abc/strict.preview.json")
    require(focused["focused_checks"] == checks, "Focused preview drift")
    require(digest(SPEC / "ClassicalABC.lean.txt") ==
            "2ce60a2cf1345c89ca95999580db5c51f149a0a5d46548a303efc8de1204b27c", "ClassicalABC challenge")
    campaign = read(SPEC / "campaign.json")
    ceiling = Decimal(campaign["ceiling_usd"])
    reserved = Decimal(0)
    for preview in [focused, strict]:
        require(preview["operation"] == "modal-preview", "Operation")
        require(preview["modal_allocation"]["environment_archive"] == selection["mathlib_environment"],
                "Environment identity")
        quote = preview["campaign_snapshot"]
        require(Decimal(quote["ceiling_usd"]) == ceiling and quote["fits_at_preview"], "Budget preview")
        reserved += Decimal(quote["compute_reserved_usd"]) + Decimal(quote["other_reserved_usd"])
    require(reserved == Decimal("28.166592") and reserved <= ceiling == 30, "Combined budget")
    require(set(strict["source_inventory"]) == {"candidate", "reference"}, "Strict roles")
    require("Build completed successfully" in (EVIDENCE / "lean-build.txt").read_text(), "Build log")
    require((EVIDENCE / "boundaries.txt").read_text().strip() == "Boundaries exit 0", "Boundary log")
    for name, axioms in job["axioms"].items():
        require(set(axioms) == {"propext", "Classical.choice", "Quot.sound"}, name)
    print(f"Checked the {len(goals)} selected targets and expected allowlists. Axiom verification is pending.")
    replay = read(EVIDENCE / "snakemath-replay.json")
    packets = replay["packet_replay"]
    require(len(packets) == 9 and all(v["disposition"] == "GROUNDED" and not v["open_obligations"]
                                      for v in packets.values()), "SnakeMath packet results")
    controls = replay["arithmetic_controls"]
    require(set(controls) == {"e393", "e373", "e977", "e935"}, "Missing suite")
    require(all(v.get("all_passed") or v.get("status", "").startswith("PASS")
                for v in controls.values()), "Arithmetic results")
    print("Checked both offline previews, nine retained packets and four arithmetic reports")


if __name__ == "__main__":
    check_tree()
    check_sources()
    check_verification()
