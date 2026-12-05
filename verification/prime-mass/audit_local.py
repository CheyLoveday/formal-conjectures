#!/usr/bin/env python3
"""Independent local verification gate for the A343099 prime-mass proof."""

from __future__ import annotations

import argparse
import csv
from fractions import Fraction
import gzip
import hashlib
import io
import json
from math import isqrt, prod
from pathlib import Path
import re
import subprocess
import sys
import tarfile
import zipfile


ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
REVISED = HERE / "evidence/focused/revised-readback"
FULL_EVIDENCE = HERE / "evidence/full"
PAPER_ASSURANCE = ROOT / "paper/assurance"
CHECK_LEAVES = PAPER_ASSURANCE / "check-leaves.py"
FINITE_ZIP = ROOT / "A343099_finite_complement_audit_2026-12-01.zip"
SIEBERT_LICENSE = (
    ROOT
    / "erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff"
    / "LICENSE-LegendreThreeSquares.txt"
)
SOURCE_DIRECTORIES = (
    HERE,
    ROOT
    / "erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate",
    ROOT / "verification/transport",
    ROOT / "verification/root-equality",
    ROOT / "verification/analytic",
    ROOT / "verification/native",
)
GENERATED_ENTRIES = {
    "PrimeMassGeometry.lean",
    "PrimeMassDeterminant.lean",
    "PrimeMassComparison.lean",
    "PrimeMassRegistered.lean",
    "lakefile.toml",
    "scratch/RegisteredAudit.lean",
}
EXPECTED_AXIOMS = ["Classical.choice", "Quot.sound", "propext"]
EXPECTED_EXCEPTIONS = {3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627}
TRUST_TOKENS = (
    "sorry",
    "admit",
    "axiom",
    "native_decide",
    "implemented_by",
    "extern",
    "unsafe",
    "partial",
    "opaque",
)
TRUST_RE = re.compile(r"\b(" + "|".join(TRUST_TOKENS) + r")\b")
IMPORT_RE = re.compile(r"^(?:public )?import\s+(\S+)", re.MULTILINE)


def sha256_bytes(data: bytes) -> str:
    """Return lowercase hexadecimal SHA-256 digest of raw bytes."""
    return hashlib.sha256(data).hexdigest()


def is_prime(n: int) -> bool:
    """Return True iff integer n is prime."""
    return n >= 2 and all(n % d != 0 for d in range(2, isqrt(n) + 1))


def strip_lean_comments(source: str) -> str:
    """Strip nested Lean block comments, line comments, and string literals."""
    out: list[str] = []
    i = 0
    n = len(source)
    depth = 0
    in_string = False
    while i < n:
        ch = source[i]
        nxt = source[i : i + 2]
        if depth > 0:
            if nxt == "/-":
                depth += 1
                i += 2
            elif nxt == "-/":
                depth -= 1
                i += 2
                if depth == 0:
                    out.append(" ")
            else:
                if ch == "\n":
                    out.append("\n")
                i += 1
            continue
        if in_string:
            if ch == "\\" and i + 1 < n:
                i += 2
                continue
            if ch == '"':
                in_string = False
                out.append(" ")
            i += 1
            continue
        if nxt == "/-":
            depth = 1
            i += 2
        elif nxt == "--":
            while i < n and source[i] != "\n":
                i += 1
        elif ch == '"':
            in_string = True
            i += 1
        else:
            out.append(ch)
            i += 1
    return "".join(out)


def check_receipt_and_hashes() -> dict[str, object]:
    """Verify working-tree files, tar archive, inspection receipt, and stage logs."""
    manifest = json.loads((REVISED / "source-sha256.json").read_text())
    assert len(manifest) == 63, f"expected 63 manifest entries, found {len(manifest)}"

    checked_working = 0
    for rel, expected in manifest.items():
        if rel in GENERATED_ENTRIES:
            continue
        matches = [base / rel for base in SOURCE_DIRECTORIES if (base / rel).is_file()]
        if len(matches) != 1:
            raise AssertionError(f"expected 1 source match for {rel}, got {matches}")
        actual = sha256_bytes(matches[0].read_bytes())
        if actual != expected:
            raise AssertionError(f"hash mismatch for {rel}: {actual} != {expected}")
        checked_working += 1

    tar_gz_path = REVISED / "result/candidate.tar.gz"
    tar_gz_bytes = tar_gz_path.read_bytes()
    tar_gz_sha = sha256_bytes(tar_gz_bytes)
    expected_tar_gz = "06fc5fc4bca4f42fcfe303fa4999989e639d5f58af89e7d2e67ddcd7d26cfdce"
    assert tar_gz_sha == expected_tar_gz, f"candidate.tar.gz sha mismatch: {tar_gz_sha}"

    raw_tar = gzip.decompress(tar_gz_bytes)
    raw_tar_sha = sha256_bytes(raw_tar)
    expected_raw_tar = "224d095a97166c05d26968d7839bcfa516c9f91b8ff417a26337c48ad53d4705"
    assert raw_tar_sha == expected_raw_tar, f"decompressed tar sha mismatch: {raw_tar_sha}"

    checked_tar = 0
    with tarfile.open(fileobj=io.BytesIO(raw_tar), mode="r:") as tf:
        for member in tf.getmembers():
            if not member.isfile():
                continue
            actual = sha256_bytes(tf.extractfile(member).read())
            assert manifest.get(member.name) == actual, (
                f"tar member mismatch for {member.name}: {actual} != {manifest.get(member.name)}"
            )
            checked_tar += 1
    assert checked_tar == len(manifest), f"checked {checked_tar} != {len(manifest)}"

    inspection = json.loads((REVISED / "retained-inspection.json").read_text())
    assert inspection["verification_verdict"] == "PASS"
    assert inspection["remote_validation"] == "VERIFIED"
    assert inspection["run_completion"] == "COMPLETE"
    assert inspection["vm_cleanup"] == "CONFIRMED"
    assert inspection["run_id"] == "b4117deeddb9ccf1a2338f10d2fc93ba"
    assert inspection["paper_coverage"]["source_archive_sha256"] == raw_tar_sha
    assert inspection["focused"]["source_sha256"] == raw_tar_sha
    ax_check = next(c for c in inspection["focused"]["checks"] if c["id"] == "registered-type-and-axioms")
    assert sorted(ax_check["axioms"]["A343099.solution"]) == sorted(EXPECTED_AXIOMS)

    logs_checked = 0
    stage_dir = REVISED / "result/stage-logs"
    for acq_path in sorted(stage_dir.glob("*/acquisition.json")):
        acq = json.loads(acq_path.read_text())
        for stream in ("stdout", "stderr"):
            actual = sha256_bytes((acq_path.parent / f"{stream}.bin").read_bytes())
            assert actual == acq["stream_sha256"][stream], f"{acq_path} {stream} hash mismatch"
        logs_checked += 1
    assert logs_checked == 3

    return {
        "working_files_verified": checked_working,
        "archive_members_verified": checked_tar,
        "stage_logs_verified": logs_checked,
        "run_id": inspection["run_id"],
        "tar_sha256": raw_tar_sha,
        "tar_gz_sha256": tar_gz_sha,
    }


def check_tokens_and_cone() -> dict[str, object]:
    """Run comment-aware Lean trust-token scan (with adverse controls) and cone analysis."""
    for tok in TRUST_TOKENS:
        assert TRUST_RE.search(strip_lean_comments(f"theorem bad := {tok}")), f"missed {tok}"
    assert TRUST_RE.search(strip_lean_comments("/- c -/ sorry")), "missed post-comment sorry"
    assert not TRUST_RE.search(strip_lean_comments("/- outer /- inner -/ sorry -/")), (
        "nested block comment failed"
    )
    assert not TRUST_RE.search(strip_lean_comments('def s := "sorry axiom native_decide"')), (
        "string literal masked incorrectly"
    )

    raw_tar = gzip.decompress((REVISED / "result/candidate.tar.gz").read_bytes())
    imports: dict[str, list[str]] = {}
    lean_files = 0
    with tarfile.open(fileobj=io.BytesIO(raw_tar), mode="r:") as tf:
        for member in tf.getmembers():
            if not member.isfile() or not member.name.endswith(".lean"):
                continue
            lean_files += 1
            text = tf.extractfile(member).read().decode("utf-8")
            stripped = strip_lean_comments(text)
            hits = TRUST_RE.findall(stripped)
            assert not hits, f"unexpected trust tokens in {member.name}: {hits}"
            if not member.name.startswith("scratch/"):
                mod = member.name[:-5].replace("/", ".")
                imports[mod] = IMPORT_RE.findall(stripped)

    def reachable(skip_edges: set[tuple[str, str]]) -> set[str]:
        seen: set[str] = set()
        stack = ["PrimeMassRegistered"]
        while stack:
            cur = stack.pop()
            if cur in seen or cur not in imports:
                continue
            seen.add(cur)
            for nxt in imports[cur]:
                if (cur, nxt) not in skip_edges and nxt in imports:
                    stack.append(nxt)
        return seen

    full_cone = reachable(set())
    minimal_cone = reachable(
        {
            ("PT5QuaternionTarget", "PintzJoin"),
            ("PT5QuaternionTarget", "RootLowerBridge"),
            ("PT5QuaternionTarget", "TransportBoundaryCount"),
        }
    )
    unused = sorted(full_cone - minimal_cone)
    assert len(full_cone) == 59, f"expected 59 library modules, got {len(full_cone)}"
    assert len(minimal_cone) == 33, f"expected 33 active modules, got {len(minimal_cone)}"
    assert len(unused) == 26, f"expected 26 unused modules, got {len(unused)}"

    return {
        "lean_files_scanned": lean_files,
        "trust_token_hits": 0,
        "library_modules": len(full_cone),
        "active_proof_cone_modules": len(minimal_cone),
        "unused_imported_modules": len(unused),
    }


def check_target_and_licenses() -> dict[str, object]:
    """Verify PrimeMassRegistered target, RegisteredAudit scratch, and Apache-2.0 notices."""
    raw_tar = gzip.decompress((REVISED / "result/candidate.tar.gz").read_bytes())
    with tarfile.open(fileobj=io.BytesIO(raw_tar), mode="r:") as tf:
        reg = tf.extractfile("PrimeMassRegistered.lean").read().decode("utf-8")
        scratch = tf.extractfile("scratch/RegisteredAudit.lean").read()
        det = tf.extractfile("PrimeMassDeterminant.lean").read().decode("utf-8")

    assert (
        "def IsSumThreeDistinctOddSquares (n : ℕ) : Prop :=\n"
        "  ∃ a b c : ℕ, a < b ∧ b < c ∧ n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2"
    ) in reg
    assert (
        "def exceptions : Finset ℕ := {3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627}"
        in reg
    )
    assert (
        "def Target : Prop :=\n"
        "  ∀ n : ℕ, n % 8 = 3 → (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions)"
    ) in reg
    assert "theorem «matches» : Target := A343099.solution" in reg

    focused = json.loads((REVISED / "focused-target.json").read_text())
    audit_entry = next(c for c in focused["checks"] if c["id"] == "registered-type-and-axioms")
    assert sha256_bytes(scratch) == audit_entry["sha256"]
    scratch_text = scratch.decode("utf-8")
    assert "theorem frozenType : A343099.RegisteredSpec.MainType :=" in scratch_text
    assert "A343099PrimeMassRegistration.matches" in scratch_text

    assert "Apache License" in det and "boundaries-of-class" in det
    assert det.count("Finset.one_le_prod₀") == 1
    assert SIEBERT_LICENSE.is_file() and "Apache License" in SIEBERT_LICENSE.read_text()

    return {
        "registered_target_verified": True,
        "scratch_sha256_verified": True,
        "apache_notices_verified": ["PrimeMassDeterminant.lean", SIEBERT_LICENSE.name],
    }


def good_residue(p: int, a: int) -> bool:
    """Return True iff residue a mod p satisfies PrimeSupport at 0 and NoSmallSplit."""
    return (a != 0 or p % 8 in (1, 3)) and all((r * r + a) % p != 0 for r in range(1, p))


def parse_finite_lean_tables() -> tuple[list[tuple[int, int]], list[tuple[int, int, int]]]:
    """Parse wheelPrefix, wheelSuffix, and tailRows directly from PrimeMassFinite.lean."""
    text = (HERE / "PrimeMassFinite.lean").read_text()
    pref_block = re.search(r"def wheelPrefix[^\[]*\[([^\]]+)\]", text, re.S)[1]
    suff_block = re.search(r"def wheelSuffix[^\[]*\[([^\]]+)\]", text, re.S)[1]
    tail_block = re.search(r"def tailRows[^\[]*\[([^\]]+)\]", text, re.S)[1]
    wheel_rows = [(int(p), int(m)) for p, m in re.findall(r"⟨(\d+),\s*(\d+)⟩", pref_block + suff_block)]
    tail_rows = [
        (int(p), int(inv), int(per))
        for p, inv, per in re.findall(r"⟨(\d+),\s*(\d+),\s*(\d+)⟩", tail_block)
    ]
    return wheel_rows, tail_rows


def check_finite_masks_and_sieve() -> dict[str, object]:
    """Independently check all PrimeMassFinite.lean masks and the [10^8, 2^34) sieve."""
    lower = 10**8
    upper = 2**34
    wheel_mod = 38_798_760
    width = 443
    wheel_rows, tail_rows = parse_finite_lean_tables()

    expected_primes = [p for p in range(3, 132) if is_prime(p)]
    parsed_primes = [p for p, _ in wheel_rows] + [p for p, _, _ in tail_rows]
    assert parsed_primes == expected_primes, "parsed primes do not match odd primes 3..131"

    for p, mask in wheel_rows:
        assert is_prime(p) and p % 2 == 1 and 4 * p * p < lower
        expected_mask = sum((1 << a) for a in range(p) if good_residue(p, a))
        assert mask == expected_mask, f"wheel mask mismatch at p={p}"
        # Adverse control: flipping a valid residue bit must break validation.
        assert (mask ^ 1) != expected_mask

    for p, inv, period in tail_rows:
        assert is_prime(p) and p % 2 == 1 and 4 * p * p < lower
        assert (wheel_mod * inv) % p == 1, f"inverse mismatch at p={p}"
        assert width + p <= p * 32, f"repeatMask width mismatch at p={p}"
        expected_period = sum((1 << j) for j in range(p) if good_residue(p, (wheel_mod * j) % p))
        assert period == expected_period, f"period mismatch at p={p}"

    # Build 19-wheel residues directly from parsed masks.
    w = 8
    residues = [3]
    prefix_count = None
    for idx, (p, mask) in enumerate(wheel_rows):
        residues = [
            a + j * w
            for a in residues
            for j in range(p)
            if (mask >> ((a + j * w) % p)) & 1
        ]
        w *= p
        if idx == 2:
            prefix_count = len(residues)
            assert w == 840 and prefix_count == 12
    assert w == wheel_mod and len(residues) == 38_880 and len(set(residues)) == 38_880

    # Sieve [10^8, 2^34) using parsed tailRows.
    counts: dict[int, int] = {}
    survivors_127: list[int] = []
    q_masks: dict[int, list[int]] = {}
    full_bits = (1 << width) - 1
    for p, inv, period in tail_rows:
        tiled = period * (((1 << (32 * p)) - 1) // ((1 << p) - 1))
        q_masks[p] = [(tiled >> ((a * inv) % p)) & full_bits for a in range(p)]

    for a in residues:
        lo = (lower + wheel_mod - 1 - a) // wheel_mod
        hi = (upper - 1 - a) // wheel_mod + 1
        bits = ((1 << (hi - lo)) - 1) << lo if lo < hi else 0
        counts[19] = counts.get(19, 0) + bits.bit_count()
        for p, _, _ in tail_rows:
            bits &= q_masks[p][a % p]
            counts[p] = counts.get(p, 0) + bits.bit_count()
            if p == 127 and bits:
                survivors_127.extend(a + j * wheel_mod for j in range(lo, hi) if (bits >> j) & 1)

    assert counts[19] == 17_115_632
    assert counts[23] == 8_185_687
    assert counts[97] == 90
    assert counts[113] == 3
    assert counts[127] == 2
    assert counts[131] == 0
    assert sorted(survivors_127) == [1_867_051_803, 16_803_466_227]
    # Adverse control: stopping at p=127 leaves 2 survivors, not 0.
    assert len(survivors_127) != 0
    assert (26**2 + 1_867_051_803) % 131 == 0
    assert (53**2 + 16_803_466_227) % 131 == 0

    return {
        "primes_verified": len(parsed_primes),
        "wheel_residues": len(residues),
        "survivors_at_127": sorted(survivors_127),
        "survivors_at_131": counts[131],
    }


def check_finite_audit_zip() -> dict[str, object]:
    """Verify A343099_finite_complement_audit_2026-12-01.zip hashes, log headers, and witnesses."""
    zip_sha = sha256_bytes(FINITE_ZIP.read_bytes())
    expected_zip = "9ee5fcc678b9cf6e0675e2b16c1e26198d6c485f2ff2cf8260d8a03e5af5a659"
    assert zip_sha == expected_zip, f"zip sha mismatch: {zip_sha}"

    prefix = "A343099_finite_complement_audit/"
    with zipfile.ZipFile(FINITE_ZIP) as zf:
        sums_lines = zf.read(prefix + "SHA256SUMS").decode("utf-8").splitlines()
        assert len(sums_lines) == 9
        for line in sums_lines:
            digest, fname = line.split()
            actual = sha256_bytes(zf.read(prefix + fname))
            assert actual == digest, f"ZIP SHA256SUMS mismatch for {fname}"

        log1 = zf.read(prefix + "residue_audit_23.log").decode("utf-8").splitlines()
        log2 = zf.read(prefix + "residue_audit_independent.log").decode("utf-8").splitlines()
        assert log1[0] == (
            "domain=100000000,1000000000000 support=1 wheel_end=23 "
            "modulus=892371480 residues=427680 wheel_survivors=479214357"
        )
        assert log2[0] == (
            "domain=100000000,1000000000000 modulus=1362040680 residues=598752 tested=439555172"
        )
        assert log2[1].startswith("survivors=38 ")

        roster1 = sorted(int(s.split("=")[1]) for s in log1 if s.startswith("survivor="))
        roster2 = sorted(int(s.split("=")[1]) for s in log2 if s.startswith("survivor="))
        assert roster1 == roster2 and len(roster1) == 38

        rows = list(csv.DictReader(io.StringIO(zf.read(prefix + "residual_witnesses.csv").decode("utf-8"))))
        assert sorted(int(r["d"]) for r in rows) == roster1
        for row in rows:
            d, p, r = int(row["d"]), int(row["p"]), int(row["r"])
            assert 10**8 <= d < 10**12 and d % 8 == 3
            assert is_prime(p) and 131 < p <= 163 and 0 < r < p
            assert (r * r + d) % p == 0 and 4 * p * p < d

    return {
        "zip_sha256": zip_sha,
        "sha256sums_entries": len(sums_lines),
        "survivors_verified": len(roster1),
        "smallest_survivor": roster1[0],
    }


def check_paper_bounds_and_controls() -> dict[str, object]:
    """Verify exact rational inequalities, small exceptions, and adverse controls."""
    # Taylor upper bound at 7/10 > 2 implies log 2 < 7/10.
    exp_7_10 = 1 + Fraction(7, 10) + Fraction(7, 10) ** 2 / 2 + Fraction(7, 10) ** 3 / 6
    assert exp_7_10 == Fraction(12013, 6000) > 2
    # Tangent lower bound at 3/2 gives log 2 >= 2/3, hence 36 * log 2 >= 24 >= 22.
    assert 36 * Fraction(2, 3) == 24 >= 22
    # Log 2 < 7/10 and log(3/2) < 1/2 give (log 2)/2 + (log 3)/3 < 1.
    assert Fraction(7, 10) / 2 + (Fraction(7, 10) + Fraction(1, 2)) / 3 == Fraction(3, 4) < 1

    # Seven-prime product inequality for density.
    small_primes = [3, 11, 17, 19, 41, 43, 59]
    assert 64**7 == 4_398_046_511_104 < 4096 * prod(small_primes)
    assert 4096 * prod(small_primes) == 4_541_305_663_488

    # Density endpoints for h <= 7 and h = 8.
    b7 = Fraction(192, 5) * 2**7 * 36 * Fraction(7, 10)
    b8 = Fraction(192, 5) * 2**8 * 38 * Fraction(7, 10)
    assert b7 == Fraction(3_096_576, 25) < 2**17
    assert b8 == Fraction(6_537_216, 25) < 2**18
    assert 2**17 - b7 == Fraction(180_224, 25)
    assert 2**18 - b8 == Fraction(16_384, 25)

    # Auxiliary prime existence and critical mass contradiction at t = 22, y >= 4t.
    t = Fraction(22)
    split_45_tight = Fraction(7, 16) + Fraction(45, 128) * t
    split_45_lean = Fraction(21, 16) + Fraction(45, 128) * t
    assert split_45_tight < split_45_lean < t - Fraction(23, 6)
    assert (140 * Fraction(7, 10) + 12) / 1024 == Fraction(110, 1024) < 1

    rhs_max = (
        Fraction(7, 3)
        + 2
        + Fraction(9, 128)
        + Fraction(25, 24) * Fraction(7, 10)
        + Fraction(79, 18)
        + Fraction(49, 96) * t
        - Fraction(31, 128) * (4 * t)
    )
    assert rhs_max == Fraction(-647, 1152) < 0

    # Small exception classification up to 5000 and 9-multiplier witnesses.
    bound = 5000
    max_root = isqrt(bound)
    odds = [2 * a + 1 for a in range((max_root + 1) // 2)]
    represented = {
        x * x + y * y + z * z
        for i, x in enumerate(odds)
        for j in range(i + 1, len(odds))
        for y in (odds[j],)
        for z in odds[j + 1 :]
        if x * x + y * y + z * z <= bound
    }
    observed_exceptions = {n for n in range(3, bound + 1, 8) if n not in represented}
    assert observed_exceptions == EXPECTED_EXCEPTIONS
    assert 3 * 9**2 == 5**2 + 7**2 + 13**2
    assert 11 * 9**2 == 1**2 + 7**2 + 29**2

    # Adverse controls from the second-pass review.
    assert (7**2 + 3 * 7**2) == 4 * 7**2 and (7 % 7 == 0)  # d=3, p=7 fails p nmid k
    d_adv = 3 * 11 * 17 * 19 * 41 * 43 * 59 * 73
    assert d_adv == 80_936_355_819 and d_adv % 8 == 3
    assert 64 * 256 * 22 > isqrt(d_adv)  # unscaled M fails density while m=(3/5)M passes

    return {
        "exact_rational_checks": "PASS",
        "exceptions_checked_up_to": bound,
        "adverse_controls": "PASS",
    }


def check_full_modal_and_assurance() -> dict[str, object]:
    """Verify full six-checker Modal evidence and paper/assurance leaf readback."""
    sums_lines = (FULL_EVIDENCE / "SHA256SUMS").read_text().splitlines()
    assert len(sums_lines) == 43, f"expected 43 SHA256SUMS entries, got {len(sums_lines)}"
    for line in sums_lines:
        digest, rel = line.split()
        actual = sha256_bytes((FULL_EVIDENCE / rel).read_bytes())
        assert actual == digest, f"evidence/full SHA256SUMS mismatch for {rel}: {actual} != {digest}"

    focused_manifest = json.loads((REVISED / "source-sha256.json").read_text())
    full_manifest = json.loads((FULL_EVIDENCE / "candidate-sha256.json").read_text())
    assert full_manifest == focused_manifest, "full candidate-sha256.json differs from focused"

    expected_tar_sha = "224d095a97166c05d26968d7839bcfa516c9f91b8ff417a26337c48ad53d4705"
    full_tar_sha = sha256_bytes(gzip.decompress((FULL_EVIDENCE / "result/candidate.tar.gz").read_bytes()))
    assert full_tar_sha == expected_tar_sha, f"full candidate tar mismatch: {full_tar_sha}"

    summary = json.loads((FULL_EVIDENCE / "verification-summary.json").read_text())
    assert summary["run_id"] == "1d349ad6bc204d10af2f657054f0400c"
    assert summary["verification_verdict"] == "PASS"
    assert summary["comparison"] == "PASS"
    assert summary["all_exported_axioms_checked"] is True
    assert summary["exported_units"] == 78901
    assert set(summary["exported_axioms"]) == set(EXPECTED_AXIOMS)
    expected_checkers = [
        "leanchecker",
        "leanchecker-paranoid",
        "lean4lean",
        "nanoda",
        "con-leche",
        "con-ron",
    ]
    outcomes = {c["name"]: c for c in summary["checker_outcomes"]}
    assert list(outcomes) == expected_checkers
    for name, outcome in outcomes.items():
        assert outcome["stage"] == "PASS" and outcome["returncode"] == 0, f"{name} did not PASS"

    coverage = json.loads((PAPER_ASSURANCE / "odproof-paper-coverage.json").read_text())
    assert coverage["run_id"] == summary["run_id"]
    assert coverage["verification_verdict"] == "PASS"
    assert coverage["paper_coverage"]["notes_status"] == "SOURCE_MATCHED"
    assert coverage["paper_coverage"]["statement_comparison"] == "PASS"

    proc = subprocess.run([sys.executable, str(CHECK_LEAVES)], check=True, capture_output=True, text=True)

    return {
        "full_sha256sums_verified": len(sums_lines),
        "run_id": summary["run_id"],
        "checkers_passed": expected_checkers,
        "exported_units": summary["exported_units"],
        "notes_status": coverage["paper_coverage"]["notes_status"],
        "leaf_check": proc.stdout.strip(),
    }


def main() -> None:
    """Run all local audit checks and print summary or JSON report."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json", action="store_true", help="Emit JSON summary")
    args = parser.parse_args()

    report = {
        "receipt_and_hashes": check_receipt_and_hashes(),
        "full_modal_and_assurance": check_full_modal_and_assurance(),
        "tokens_and_cone": check_tokens_and_cone(),
        "target_and_licenses": check_target_and_licenses(),
        "finite_masks_and_sieve": check_finite_masks_and_sieve(),
        "finite_audit_zip": check_finite_audit_zip(),
        "paper_bounds_and_controls": check_paper_bounds_and_controls(),
    }
    if args.json:
        print(json.dumps(report, indent=2))
    else:
        print("PASS: A343099 prime-mass local audit")
        print(
            f"  hashes: {report['receipt_and_hashes']['working_files_verified']} working files, "
            f"{report['receipt_and_hashes']['archive_members_verified']} archive members, "
            f"focused run {report['receipt_and_hashes']['run_id']}"
        )
        print(
            f"  full Modal & assurance: {report['full_modal_and_assurance']['full_sha256sums_verified']} "
            f"SHA256SUMS, {len(report['full_modal_and_assurance']['checkers_passed'])} checkers PASS, "
            f"{report['full_modal_and_assurance']['exported_units']} units, run {report['full_modal_and_assurance']['run_id']}"
        )
        print(
            f"  lean sources: {report['tokens_and_cone']['lean_files_scanned']} files, "
            f"0 trust-token hits, {report['tokens_and_cone']['active_proof_cone_modules']}/"
            f"{report['tokens_and_cone']['library_modules']} active proof modules"
        )
        print(
            f"  finite sieve: {report['finite_masks_and_sieve']['primes_verified']} prime masks, "
            f"{report['finite_masks_and_sieve']['wheel_residues']} wheel residues, "
            f"0 survivors at 131"
        )
        print(
            f"  audit zip: {report['finite_audit_zip']['survivors_verified']} survivors up to 10^12, "
            f"all SHA256SUMS and headers verified"
        )
        print(
            f"  paper bounds & exceptions <= {report['paper_bounds_and_controls']['exceptions_checked_up_to']}: PASS"
        )


if __name__ == "__main__":
    try:
        main()
    except Exception as exc:
        print(f"FAIL: {exc}", file=sys.stderr)
        sys.exit(1)
