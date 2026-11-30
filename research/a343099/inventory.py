#!/usr/bin/env python3
"""Index the bounded active source trees; this is not a proof or semantic audit.

Only native, main, and verification sources participate. Historical snapshots,
generated scratch, swarm workspaces and downloaded upstream files are excluded.
Use PROOF_MAP.md for the mathematical reading of the target-facing declarations.
"""
from __future__ import annotations

import csv
import hashlib
import json
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
HEAD = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip()
CANDIDATE = ROOT / "erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate"
DECL = re.compile(
    r"^\s*(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*"
    r"(theorem|lemma|def|abbrev|class|structure|axiom)\s+([A-Za-z_][A-Za-z0-9_'.]*)")
NAMESPACE = re.compile(r"^\s*namespace\s+([A-Za-z_][A-Za-z0-9_.']*)")
END = re.compile(r"^\s*end(?:\s+([A-Za-z_][A-Za-z0-9_.']*))?\s*(?:--.*)?$")


def inputs() -> list[tuple[str, Path]]:
    rows = []
    for file in sorted(CANDIDATE.rglob("*.lean")):
        if "scratch" not in file.relative_to(CANDIDATE).parts:
            rows.append(("native", file))
    for file in sorted((ROOT / "A343099").rglob("*.lean")):
        rows.append(("main", file))
    for file in sorted((ROOT / "verification").rglob("*.lean")):
        rows.append(("verification", file))
    return rows


def declarations(file: Path):
    namespaces: list[str] = []
    for lineno, line in enumerate(file.read_text().splitlines(), 1):
        match = NAMESPACE.match(line)
        if match:
            namespaces.append(match[1])
            continue
        match = END.match(line)
        if match:
            if match[1] and match[1] in namespaces:
                while namespaces:
                    popped = namespaces.pop()
                    if popped == match[1]:
                        break
            continue
        match = DECL.match(line)
        if match:
            qualified = ".".join(namespaces + [match[2]])
            yield lineno, match[1], match[2], qualified


def main() -> None:
    rows = []
    summaries = {}
    for lane, file in inputs():
        relative = file.relative_to(ROOT).as_posix()
        count = 0
        for lineno, kind, name, qualified in declarations(file):
            count += 1
            rows.append({
                "lane": lane,
                "module": relative,
                "line": lineno,
                "kind": kind,
                "declaration": name,
                "qualified_name": qualified,
            })
        summaries[relative] = {
            "lane": lane,
            "sha256": hashlib.sha256(file.read_bytes()).hexdigest(),
            "declaration_sites": count,
        }
    out = ROOT / "research/a343099"
    (out / "DECLARATIONS.json").write_text(json.dumps({
        "baseline": HEAD,
        "scope": ["native candidate (excluding scratch)", "A343099 main", "verification"],
        "exclusions": ["historical snapshots outside the native candidate", ".scratch", ".ultramath", "downloaded upstream"],
        "peer_distinguishing_warning": "Do not equate declarations by matching names. Inspect the module and type. See PROOF_MAP.md.",
        "declaration_sites": len(rows),
        "files": len(summaries),
        "declarations": rows,
    }, indent=2) + "\n")
    with (out / "MODULES.tsv").open("w", newline="") as handle:
        writer = csv.writer(handle, delimiter="\t", lineterminator="\n")
        writer.writerow(["lane", "module", "sha256", "declaration_sites"])
        for module, data in summaries.items():
            writer.writerow([data["lane"], module, data["sha256"], data["declaration_sites"]])
    total = {lane: 0 for lane in ["native", "main", "verification"]}
    for row in rows:
        total[row["lane"]] += 1
    print(f"baseline={HEAD}")
    print(f"files={len(summaries)} declaration_sites={len(rows)}")
    for lane, count in total.items():
        print(f"{lane}={count}")
    print(f"wrote {out / 'DECLARATIONS.json'} and {out / 'MODULES.tsv'}")


if __name__ == "__main__":
    main()
