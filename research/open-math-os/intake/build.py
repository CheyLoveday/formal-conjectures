"""Build a deterministic reader archive from the selected project files."""

import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import stat
import subprocess
from tempfile import NamedTemporaryFile
from zipfile import BadZipFile, ZipFile, ZipInfo


INTAKE = Path("research/open-math-os/intake")
HANDOFF = INTAKE.parent
ROOT = Path(__file__).resolve().parents[3]
MANIFEST = "SHA256SUMS"
RECEIVED = INTAKE / "formal-conjectures-pro-review-2026-12-05.zip"
ARCHIVE = INTAKE / "formal-conjectures-open-math-os-intake-2026-12-05.zip"
ROOT_GUIDE = INTAKE / "START-HERE.md"


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def selected_inputs():
    groups = subprocess.check_output(
        ["git", "-C", str(ROOT), "ls-files", "-z", "--",
         "research/idoneal", "research/a223732-a223734"]
    ).decode().split("\0")
    paths = {Path(name) for name in groups if name}
    paths.update({
        HANDOFF / "README.md",
        HANDOFF / "sources.json",
        HANDOFF / "a343099-b217ab0.zip",
        INTAKE / "build.py",
        INTAKE / "verification.json",
        RECEIVED,
        ROOT_GUIDE,
    })
    yield "START-HERE.md", (
        "# Open Math OS intake\n\n"
        f"[Read the results and replay instructions]({ROOT_GUIDE.as_posix()}).\n"
    ).encode()
    for name in sorted(paths):
        if not stat.S_ISREG((ROOT / name).lstat().st_mode):
            raise ValueError(f"Expected a regular source file: {name}")
        yield name.as_posix(), (ROOT / name).read_bytes()


def add(archive, name, data):
    entry = ZipInfo(name, date_time=(2026, 12, 5, 0, 0, 0))
    entry.create_system = 3
    entry.external_attr = 0o100644 << 16
    archive.writestr(entry, data)


def build(destination):
    if destination.resolve() == (ROOT / RECEIVED).resolve():
        raise ValueError("The original intake ZIP is immutable")
    entries = sorted(selected_inputs())
    lines = [f"{sha256(data)}  {name}\n" for name, data in entries]
    with NamedTemporaryFile(dir=destination.parent, delete=False) as temporary:
        candidate = Path(temporary.name)
    try:
        with ZipFile(candidate, "w") as archive:
            for name, data in entries:
                add(archive, name, data)
            add(archive, MANIFEST, "".join(lines).encode())
        verify(candidate)
        candidate.chmod(0o644)
        candidate.replace(destination)
    finally:
        candidate.unlink(missing_ok=True)


def verify(path):
    with ZipFile(path) as archive:
        names = archive.namelist()
        if len(set(names)) != len(names):
            raise ValueError("Duplicate member name")
        for entry in archive.infolist():
            name = entry.filename
            member = PurePosixPath(name)
            if (member.is_absolute() or ".." in member.parts
                    or "\\" in name or member.as_posix() != name
                    or not stat.S_ISREG(entry.external_attr >> 16)):
                raise ValueError(f"Invalid member path: {name}")
        rows = [line.split("  ", 1) for line in archive.read(MANIFEST).decode().splitlines()]
        expected = {name: digest for digest, name in rows}
        if len(rows) != len(expected) or set(expected) != set(names) - {MANIFEST}:
            raise ValueError("Manifest does not cover the entire payload")
        for name, digest in expected.items():
            if sha256(archive.read(name)) != digest:
                raise ValueError(f"Hash mismatch: {name}")

        sources = json.loads(archive.read((HANDOFF / "sources.json").as_posix()))
        for key, name in (("december_5_review", RECEIVED),
                          ("a343099", HANDOFF / "a343099-b217ab0.zip")):
            if expected[name.as_posix()] != sources[key]["sha256"]:
                raise ValueError(f"Source pin differs for {name}")
    return len(expected)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("build", "verify"))
    parser.add_argument("archive", type=Path)
    args = parser.parse_args()
    try:
        if args.action == "build":
            build(args.archive)
        files = verify(args.archive)
    except (BadZipFile, OSError, ValueError, KeyError) as error:
        parser.exit(1, f"{error}\n")
    print(json.dumps({"verified_files": files, "sha256": sha256(args.archive.read_bytes())}))


if __name__ == "__main__":
    main()
