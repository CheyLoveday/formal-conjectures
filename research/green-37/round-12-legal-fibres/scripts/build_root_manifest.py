#!/usr/bin/env python3
"""Hash every commit-eligible regular file except the root manifest."""
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def commit_eligible(path):
    return (not {".scratch", "__pycache__"}.intersection(path.parts)
            and path.suffix != ".pyc")


lines = []
for path in sorted(p for p in ROOT.rglob("*") if p.is_file() and commit_eligible(p)):
    if path == ROOT / "MANIFEST.sha256":
        continue
    digest = hashlib.sha256(path.read_bytes()).hexdigest()
    lines.append(f"{digest}  {path.relative_to(ROOT).as_posix()}")
(ROOT / "MANIFEST.sha256").write_text("\n".join(lines) + "\n")
print(f"wrote {len(lines)} root artifact hashes")
