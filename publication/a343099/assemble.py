"""Build the A343099 v1.0.0 deposit candidate from selected repository inputs."""

import argparse
import gzip
import hashlib
import io
import json
import re
import shutil
import subprocess
import tarfile
import zipfile
from pathlib import Path, PurePosixPath


ROOT = Path(__file__).resolve().parents[2]
RECIPE = Path(__file__).resolve().parent
NAME = "A343099-v1.0.0"
FROZEN = "e63e8dacfef0f8174da1fd636287931c26634dcb"
READERS = "8f751e5ffa906d35a2b4fddbf52af26a2c793a67"
GITHUB = "https://github.com/CheyLoveday/formal-conjectures"
EVIDENCE = "verification/prime-mass/evidence/full"
CERTIFICATE = "A343099_finite_complement_audit_2026-12-01.zip"
HANDOFF = "erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff"
REGISTRATION = "6dfed3675af86c6d6841a2676fbc66831d2e4665"
RUN = "1d349ad6bc204d10af2f657054f0400c"
DEPOSIT_STATUS = "DEPOSIT_CANDIDATE_DOI_PENDING"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def git(*args):
    return subprocess.check_output(["git", *args], cwd=ROOT)


def blob(commit, source):
    return git("show", f"{commit}:{source}")


def put(packet, name, data):
    path = packet / name
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data.encode() if isinstance(data, str) else data)


def put_json(packet, name, value):
    put(packet, name, json.dumps(value, indent=2, ensure_ascii=False) + "\n")


def safe_name(name):
    path = PurePosixPath(name)
    if path.is_absolute() or ".." in path.parts or not path.name or "\\" in name:
        raise ValueError(f"Unsafe archive member: {name}")
    return path


def unpack_source(packet, archive, where, manifest):
    found = {}
    with tarfile.open(fileobj=io.BytesIO(archive), mode="r:gz") as source:
        for member in source:
            path = safe_name(member.name)
            if member.isdir():
                continue
            if not member.isfile() or path.as_posix() in found:
                raise ValueError(f"Unexpected source member: {member.name}")
            found[path.as_posix()] = source.extractfile(member).read()
    if {name: digest(data) for name, data in found.items()} != manifest:
        raise ValueError(f"{where} source archive disagrees with its manifest")
    for name, data in found.items():
        put(packet, f"{where}/{name}", data)
    return sum(name.endswith(".lean") for name in found)


def projection(commit, source, replacements):
    data = blob(commit, source)
    content = data.decode()
    for old, new in replacements.items():
        if old not in content:
            raise ValueError(f"Missing projected link {old!r} in {source}")
        content = content.replace(old, new)
    note = (f"<!-- Generated reading view. Do not edit directly. Source: {source} @ {commit}.\n"
            f"Source SHA-256: {digest(data)}. Generation command: python3 publication/a343099/assemble.py. -->\n\n")
    return note + content


def copy_reader_material(packet, source_commit):
    for name in ("A343099.md", "A343099.pdf"):
        put(packet, f"paper/{name}", blob(source_commit, f"paper/{name}"))
    for name in ("check-leaves.py", "lamport-leaves.json", "paper-coverage.json", "wire.json"):
        path = f"paper/assurance/{name}"
        put(packet, path, blob(READERS, path))
    proof = "../proof/candidate/"
    finite = f"../certificates/{CERTIFICATE}"
    notes = GITHUB + f"/blob/{FROZEN}/research/a343099/"
    verify = "../verification/README.md"
    put(packet, "paper/LAMPORT_PLUS.md", projection(READERS, "paper/LAMPORT_PLUS.md", {
        "(CROSSWALK.md": "(../specification/CROSSWALK.md",
        "../verification/transport/": proof,
        "../verification/prime-mass/PrimeMassFinite.lean": proof + "PrimeMassFinite.lean",
        "../research/a343099/": notes,
    }))
    put(packet, "specification/CROSSWALK.md", projection(READERS, "paper/CROSSWALK.md", {
        "(A343099.md": "(../paper/A343099.md",
        "../verification/prime-mass/README.md": verify,
        "../verification/prime-mass/PrimeMass": proof + "PrimeMass",
        "../verification/transport/": proof,
        f"../{HANDOFF}/candidate/": proof,
        f"../{CERTIFICATE}": finite,
        "../research/a343099/": notes,
    }))
    put(packet, "paper/ASSURANCE.md", projection(READERS, "paper/ASSURANCE.md", {
        "(CROSSWALK.md": "(../specification/CROSSWALK.md",
        "../verification/prime-mass/README.md#full-verification": verify + "#run-results",
        f"../{EVIDENCE}/SELECTION.md": verify + "#replay-on-modal",
    }))
    for name in ("Apache-2.0.txt", "CC-BY-4.0.txt"):
        put(packet, f"LICENSES/{name}", blob(READERS, f"LICENSES/{name}"))
    put(packet, "LICENSES/LegendreThreeSquares.txt", blob(FROZEN, f"{HANDOFF}/LICENSE-LegendreThreeSquares.txt"))


def copy_certificate(packet):
    archive = blob(FROZEN, CERTIFICATE)
    put(packet, f"certificates/{CERTIFICATE}", archive)
    path = "A343099_finite_complement_audit/"
    with zipfile.ZipFile(io.BytesIO(archive)) as source:
        checks = source.read(path + "SHA256SUMS").decode().splitlines()
        for line in checks:
            sha256, name = line.split(maxsplit=1)
            data = source.read(path + safe_name(name).as_posix())
            if digest(data) != sha256:
                raise ValueError(f"Finite artifact digest differs: {name}")
            put(packet, f"certificates/independent-audit/{name}", data)
        put(packet, "certificates/independent-audit/SHA256SUMS", "\n".join(checks) + "\n")


def copy_verification(packet):
    def evidence(name):
        return blob(FROZEN, f"{EVIDENCE}/{name}")

    summary = json.loads(evidence("verification-summary.json"))
    if summary["run_id"] != RUN:
        raise ValueError("Unexpected run in retained summary")
    receipt_bytes = evidence("result/receipt.json")
    expected = json.loads(evidence("result.expected.json"))
    receipt = json.loads(receipt_bytes)
    native = receipt["native"]
    native_result = evidence("authenticated-readback/native-result.json")
    native_request = evidence("authenticated-readback/native-request.json")
    if (digest(receipt_bytes) != expected["receipt_sha256"]
            or expected["run_id"] != receipt["run_id"] or receipt["run_id"] != RUN
            or digest(native_result) != native["result_sha256"]
            or digest(native_request) != native["request_sha256"]):
        raise ValueError("Retained receipt, request or native result does not authenticate")
    stages = {entry["name"]: entry for entry in json.loads(native_result)["stages"]}
    for stage, key in (("coverage", "coverage.json"), ("comparison", "inspect.json"),
                       ("strict-axiom-audit", "inspect.json")):
        record = stages[stage][key]
        name = f"authenticated-readback/{record['path']}"
        data = evidence(name) if stage == "coverage" else gzip.decompress(evidence(name + ".gz"))
        if len(data) != record["bytes"] or digest(data) != record["sha256"]:
            raise ValueError(f"Retained artifact fails its native result digest: {stage}")
    request = json.loads(native_request)
    for role, key in (("candidate", "source_archive_sha256"), ("reference", "reference_archive_sha256")):
        if request[key] != summary[f"{role}_archive_sha256"]:
            raise ValueError(f"Native request and summary bind different {role} archives")
    for name in ("verification-summary.json", "result.expected.json", "result/receipt.json",
                 "authenticated-readback/native-request.json", "authenticated-readback/native-result.json",
                 "authenticated-readback/coverage-coverage.json",
                 "authenticated-readback/strict-axiom-audit-inspect.json.gz",
                 "authenticated-readback/comparison-inspect.json.gz"):
        put(packet, f"{EVIDENCE}/{name}", evidence(name))
    put(packet, "paper/assurance/odproof-paper-coverage.json", blob(READERS, "paper/assurance/odproof-paper-coverage.json"))
    original = evidence("result/intent.json")
    intent = json.loads(original)
    intent.pop("campaign_budget")
    put_json(packet, f"{EVIDENCE}/result/intent.json", intent)
    put(packet, "verification/prime-mass/prepare.py", blob(FROZEN, "verification/prime-mass/prepare.py"))

    sources = {}
    for role, path in (("candidate", "proof/candidate"), ("reference", "specification/reference")):
        archive = evidence(f"result/{role}.tar.gz")
        manifest = evidence(f"{role}-sha256.json")
        archive_digest = digest(gzip.decompress(archive))
        if archive_digest != summary[f"{role}_archive_sha256"]:
            raise ValueError(f"Unexpected frozen {role} archive")
        sources[role] = {"lean_files": unpack_source(packet, archive, path, json.loads(manifest)),
                         "tar_sha256": archive_digest, "gzip_sha256": digest(archive)}
        put(packet, f"{path}.tar.gz", archive)
        put(packet, f"{path}-sha256.json", manifest)
    return summary, sources, digest(original)


def metadata(source_commit):
    return {
        "title": "Three distinct odd squares through a single-circle prime bound",
        "version": "1.0.0",
        "resource_type": {"id": "publication-preprint", "label": "Publication / Preprint"},
        "creators": [{"person_or_org": {"type": "personal", "given_name": "Chey G. A.",
                                        "family_name": "Loveday"},
                      "affiliations": [{"name": "Overdog.ai Ltd, Colchester, England"}]}],
        "description": ("Every natural number congruent to 3 modulo 8 is a sum of three distinct positive odd squares "
                        "apart from thirteen explicit exceptions. This derivation uses quaternion transport, a "
                        "single-circle split-prime bound, an attributed determinant estimate and kernel-checked "
                        "finite certification. The frozen Lean 4.35.0 proof passed all six odProof checkers on "
                        "Modal, strict all-exported axiom auditing and protected comparison against the independently "
                        "frozen registration. An ordinary corollary gives the equivalent triangular-number "
                        "classification. Claim Closure and independent human review are outside the recorded run."),
        "subjects": [{"subject": word} for word in ("additive number theory", "sums of squares", "triangular numbers",
                                                     "quaternions", "formal verification", "Lean 4", "OEIS A343099")],
        "rights": [{"id": "cc-by-4.0"}, {"id": "apache-2.0"}],
        "related_identifiers": [
            {"identifier": f"{GITHUB}/commit/{FROZEN}", "scheme": "url", "relation_type": {"id": "issupplementedby"}},
            {"identifier": "https://oeis.org/A343099", "scheme": "url", "relation_type": {"id": "references"}},
        ],
        "deposit_notes": {"status": DEPOSIT_STATUS, "doi": None, "publication_date": None,
                          "orcid": None, "article_source_commit": source_commit,
                          "license_scope": "Original contributions by component. Upstream material retains its terms. See LICENSE and NOTICE."},
    }


def write_inventory(packet):
    inventory = [{"path": path.relative_to(packet).as_posix(), "bytes": path.stat().st_size,
                  "sha256": digest(path.read_bytes())}
                 for path in sorted(packet.rglob("*")) if path.is_file()]
    put_json(packet, "INVENTORY.json", {"payload": inventory,
        "control_files": ["INVENTORY.json", "SHA256SUMS"]})
    checks = [f'{entry["sha256"]}  {entry["path"]}' for entry in inventory]
    checks.append(f"{digest((packet / 'INVENTORY.json').read_bytes())}  INVENTORY.json")
    put(packet, "SHA256SUMS", "\n".join(checks) + "\n")


def write_zip(packet, output):
    with zipfile.ZipFile(output, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
        for path in sorted(packet.rglob("*")):
            if path.is_file():
                entry = zipfile.ZipInfo(f"{NAME}/{path.relative_to(packet).as_posix()}", (2026, 12, 1, 0, 0, 0))
                entry.create_system = 3
                entry.external_attr = 0o100644 << 16
                archive.writestr(entry, path.read_bytes(), zipfile.ZIP_DEFLATED, compresslevel=9)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--registration", required=True, type=Path, help="independently retrieved pinned OMA source")
    parser.add_argument("--article-commit", default="HEAD", help="repository commit with the revised paper and PDF")
    parser.add_argument("--output", required=True, type=Path, help="fresh output directory")
    args = parser.parse_args()
    source_commit = git("rev-parse", "--verify", f"{args.article_commit}^{{commit}}").decode().strip()
    registration = args.registration.read_bytes()
    if hashlib.sha1(f"blob {len(registration)}\0".encode() + registration).hexdigest() != REGISTRATION:
        raise ValueError("Independent registration differs from the pinned Git blob")

    args.output.mkdir()
    packet = args.output / NAME
    copy_reader_material(packet, source_commit)
    copy_certificate(packet)
    summary, sources, original_intent = copy_verification(packet)
    put(packet, "specification/oeis-a343099-registration.lean.txt", registration)
    for name, destination in {"PACKET.md": "README.md", "NOTICE.md": "NOTICE", "TERMS.md": "LICENSE",
                              "REVIEW.md": "REVIEW.md", "REPRODUCE.md": "verification/README.md",
                              "reconstruct.py": "verification/reconstruct.py"}.items():
        put(packet, destination, blob(source_commit, f"publication/a343099/{name}"))
    citation = blob(READERS, "CITATION.cff").decode().replace("/tree/codex/a343099-completion", f"/tree/{FROZEN}")
    citation = re.sub(r'^  url: .*?\n', '', citation, flags=re.M)
    put(packet, "CITATION.cff", citation)
    put_json(packet, "zenodo-metadata.json", metadata(source_commit))
    lock = json.loads((packet / "proof/candidate/lake-manifest.json").read_bytes())
    if lock != json.loads((packet / "specification/reference/lake-manifest.json").read_bytes()):
        raise ValueError("Candidate and reference dependency locks differ")
    provenance = {
        "version": "1.0.0", "status": DEPOSIT_STATUS,
        "repository": GITHUB, "branch": "codex/a343099-completion", "article_source_commit": source_commit,
        "verified_source_commit": FROZEN, "previous_publication_commit": READERS,
        "registration": {"commit": "67bdb5b869f286a4459acd597ccc87ab04a6f6de", "git_blob_sha1": REGISTRATION},
        "donor": {"commit": "f819bc658afbbdf8af8329decacc6335d1f13c9d",
                  "source_sha256": "06bef3c9cdbe956f4e1f6e138eec6f04f11bbfe3a6ff83bf0ed2e61e6766c22a"},
        "redistribution": {"status": "AUTHOR_CONFIRMED", "confirmed_on": "2026-12-01",
                           "scope": ["A004432 spacing and comparison excerpts", "copied A343099 registration"],
                           "notice": "NOTICE"},
        "lean_toolchain": (packet / "proof/candidate/lean-toolchain").read_text().strip(),
        "dependencies": lock["packages"], "odproof_commit": "cecb980fe7c3c7573418027e3a7b05002fdda442",
        "odskills_commits": {"odskills": "edf858c591df112883948c7121cf79a9cefaa49c",
                             "odskills-public": "6b9dbaa762a27e889798e5a7deefa27144c95f3d"},
        "source_archives": sources, "verification": summary,
        "portable_intent": {"removed_field": "campaign_budget", "original_sha256": original_intent},
    }
    put_json(packet, "PROVENANCE.json", provenance)
    write_inventory(packet)
    zip_path = args.output / f"{NAME}.zip"
    write_zip(packet, zip_path)
    shutil.copyfile(packet / "paper/A343099.pdf", args.output / "A343099.pdf")
    shutil.copyfile(packet / "zenodo-metadata.json", args.output / "zenodo-metadata.json")
    put(args.output, f"{zip_path.name}.sha256", f"{digest(zip_path.read_bytes())}  {zip_path.name}\n")
    print(f"{zip_path}: {sum(path.is_file() for path in packet.rglob('*'))} files")


if __name__ == "__main__":
    main()
