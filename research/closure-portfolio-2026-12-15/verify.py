"""Verify the frozen research campaign with no live authority and no network."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parent
PACKET = "evidence/research.zip"
PACKET_HASH = "1bdac8ea5f48dbcd0ba4ba10a96687936d73e0c7cef1e6bd62d3a57855d1c428"
CP = "records/checkpoint.json"
LANES = {"a113258", "a190969", "e137", "e367", "e936"}


def read(filename):
    return json.loads((ROOT / filename).read_bytes())


def digest(path):
    return sha256((ROOT / path).read_bytes()).hexdigest()


def sm(*args, policy="admissions", reject=False):
    command = ["snakemath", "-m", "Mathfile.yaml", *args, "--checkpoint", CP,
               "--admissions", "records/" + policy + ".json"]
    result = subprocess.run(command, cwd=ROOT, capture_output=True)
    if reject:
        assert result.returncode != 0 and b"archive differs" in result.stderr, result
        return
    if result.returncode:
        raise RuntimeError(result.stderr.decode())
    return json.loads(result.stdout)


def bindings():
    mf = read("Mathfile.yaml")
    cp = read(CP)
    plan = read("evidence/plan.json")
    sources = read("evidence/sources.json")
    assert digest(CP) == plan["checkpoint_sha256"]
    for name, item in mf["members"].items():
        assert item == dict(sha256=digest(name), bytes=(ROOT / name).stat().st_size)
        if name.endswith(".lean"):
            assert sources[name]["sha256"] == item["sha256"]
            assert sources[name]["rev"] == mf["research"]["source"]["commit"]
    assert len(cp["records"]) == 15
    cards = {c["id"]: c for c in plan["cards"]}
    assert set(cards) == LANES
    for k in sorted(LANES):
        events = [e for e in cp["records"] if e["attempt"] == k]
        assert [e["action"] for e in events] == ["reserve", "retained", "qualified"]
        assert events[0] == read("records/reserve-" + k + ".json")["event"]
        f = "records/returns/" + k + ".json"
        ret, review = read(f), read("records/reviews/" + k + ".json")
        assert ret == events[1]["return"] and review == events[2]["review"]
        assert review["return_sha256"] == digest(f)
        assert ret["campaign_sha256"] == plan["campaign_sha256"] == cp["campaign_sha256"]
        assert ret["card_sha256"] == cards[k]["card_sha256"]
        assert ret["scope"] == read("inputs/targets.json")[k]
        assert sha256(ret["scope"].encode()).hexdigest() == cards[k]["claim_revision"]
        path = ROOT / "proofs" / k
        assert ret["artifacts"] == {p.name: p.read_bytes().decode()
                                    for p in path.iterdir() if p.is_file()}
        assert ret["derivations"][0]["evidence"] == digest(path / "proof.md")
        assert ret["observed"]["native_assurance"] == "NOT_RUN"
        assert review["decision"] == "QUALIFIED" and review["basis"] == "INDEPENDENT_REVIEW"
    assert digest(PACKET) == PACKET_HASH
    with ZipFile(ROOT / PACKET) as archive:
        assert archive.testzip() is None
        research = json.loads(archive.read("research.json"))
        assert research["checkpoint"] == cp and research["admissions"] == read("records/admissions.json")
        assert research["native_assurance"] == "NOT_RUN"
        for name in ["Mathfile.yaml", *mf["members"]]:
            assert archive.read(name) == (ROOT / name).read_bytes()
        assert archive.read("plan.json") == (ROOT / "evidence/plan.json").read_bytes()
        assert archive.read("assessment.json") == (ROOT / "evidence/assess-admissions.json").read_bytes()
        assert read("evidence/workflow.json")["outputs"] == {
            name: sha256(archive.read(name)).hexdigest() for name in ("plan.json", "assessment.json")
        } | {"research.zip": PACKET_HASH}


def native(work):
    assert sm("packet", "verify", PACKET) == read("evidence/verified.json")
    rebuilt = work / "rebuilt.zip"
    sm("packet", "export", rebuilt)
    assert rebuilt.read_bytes() == (ROOT / PACKET).read_bytes()
    for policy, expected in [("admissions", LANES), ("no-abc", {"a113258", "a190969"}),
                             ("none", set())]:
        report = sm("assess", policy=policy)
        assert report == read("evidence/assess-" + policy + ".json")
        assert {c["lane"] for c in report["claims"] if c["grounded"]} == expected
        fronts = read("evidence/frontier-" + policy + ".json")
        for k in sorted(LANES):
            assert sm("frontier", "--target", "FC1215/" + k, policy=policy) == fronts[k]
        print(policy, sorted(expected), flush=True)
    sm("packet", "verify", PACKET, policy="none", reject=True)
    corrupt = work / "changed.zip"
    with ZipFile(ROOT / PACKET) as src, ZipFile(corrupt, "w") as dst:
        for info in src.infolist():
            data = src.read(info)
            if info.filename == "inputs/137.lean":
                data = data.replace(b"0 < m", b"0 < n")
                assert data != src.read(info)
            dst.writestr(info, data)
    sm("packet", "verify", corrupt, reject=True)
    print("identical export, 15 frontiers, two expected rejections", flush=True)


def checks(work, full):
    for k in sorted(LANES - {"a113258"}):
        path = ROOT / "proofs" / k
        assert subprocess.check_output([sys.executable, "-E", "-B", "check.py"],
                                       cwd=path) == (path / "checks.json").read_bytes()
        print(k, "arithmetic OK", flush=True)
    path = ROOT / "consequences"
    assert subprocess.check_output([sys.executable, "-E", "-B", "check.py"],
                                   cwd=path) == (path / "checks.json").read_bytes()
    print("supplementary Ramanujan counts OK", flush=True)
    if not full:
        print("A113258 compile and exhaustive verification skipped. Use --full.")
        return
    path = ROOT / "proofs/a113258"
    for program in ("produce", "verify"):
        subprocess.run(["c++", "-std=c++17", "-O3", "-pthread", program + ".cpp",
                        "-o", work / program], cwd=path, check=True)
    panel = subprocess.check_output([work / "produce"], cwd=path)
    assert panel == (path / "panel.tsv").read_bytes()
    result = subprocess.check_output([work / "verify"], cwd=path, input=panel)
    assert result == (path / "report.json").read_bytes()
    controls = subprocess.check_output([sys.executable, "-E", "-B", "controls.py",
                                        work / "verify"], cwd=path)
    assert controls == (path / "controls.json").read_bytes()
    print("A113258", result.decode().strip(), "all controls OK")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--full", action="store_true", help="also compile and redo A113258")
    args = parser.parse_args()
    with TemporaryDirectory() as folder:
        bindings()
        native(Path(folder))
        checks(Path(folder), args.full)
    print("Verified", PACKET_HASH)
