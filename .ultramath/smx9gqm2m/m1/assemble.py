from pathlib import Path

parts = ["OddIdentity.lean", "Split.lean", "Guards.lean", "Package.lean", "Final.lean"]
out = ["import Mathlib", "",
       "/- Self-contained proof for the r >= 6 existence fragment of Erdos problem 939.",
       "   Nat.Full, Finset.Coprime and Erdos939Sums below are verbatim definitions.",
       "   No canonical theorem is invoked. -/", ""]
for name in parts:
    out.append(f"/- ===== {name} ===== -/")
    for line in Path(name).read_text().splitlines():
        if line.startswith("import ") or line.startswith("#print axioms"):
            continue
        out.append(line)
    out.append("")
out.append("#print axioms Erdos939.main")
Path("Erdos939SixPlus.lean").write_text("\n".join(out) + "\n")
