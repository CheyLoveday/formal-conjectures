#!/usr/bin/env python3
"""Build the deterministic v1.0.0 standalone reading package ZIP."""

from __future__ import annotations

import argparse
import hashlib
import io
from pathlib import Path
import zipfile


ROOT = Path(__file__).resolve().parents[1]
PREFIX = "a343099-v1.0.0/"
TIMESTAMP = (2026, 12, 1, 0, 0, 0)
FILE_MAP = (
    ("A343099.md", ROOT / "paper/A343099.md"),
    ("A343099.pdf", ROOT / "paper/A343099.pdf"),
    ("CITATION.cff", ROOT / "CITATION.cff"),
    ("LICENSE.md", ROOT / "LICENSE.md"),
    ("LICENSES/Apache-2.0.txt", ROOT / "LICENSES/Apache-2.0.txt"),
    ("LICENSES/CC-BY-4.0.txt", ROOT / "LICENSES/CC-BY-4.0.txt"),
)


def build_reading_zip(output: Path) -> str:
    """Write deterministic reading ZIP at output and return its SHA-256 hex digest."""
    entries: dict[str, bytes] = {}
    checksum_lines: list[str] = []
    for arcname, src in FILE_MAP:
        data = src.read_bytes()
        entries[PREFIX + arcname] = data
        checksum_lines.append(f"{hashlib.sha256(data).hexdigest()}  {arcname}\n")
    entries[PREFIX + "SHA256SUMS"] = "".join(checksum_lines).encode("utf-8")

    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
        for name in sorted(entries):
            info = zipfile.ZipInfo(name, date_time=TIMESTAMP)
            info.compress_type = zipfile.ZIP_DEFLATED
            info.external_attr = 0o100644 << 16
            zf.writestr(info, entries[name], compress_type=zipfile.ZIP_DEFLATED, compresslevel=9)

    raw = buf.getvalue()
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(raw)
    return hashlib.sha256(raw).hexdigest()


def main() -> None:
    """CLI entrypoint."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "output",
        type=Path,
        nargs="?",
        default=ROOT / ".scratch/a343099-publication-v1.0.0/a343099-v1.0.0-reading.zip",
        help="Destination ZIP path",
    )
    args = parser.parse_args()
    digest = build_reading_zip(args.output)
    print(f"Wrote {args.output} (sha256: {digest})")


if __name__ == "__main__":
    main()
