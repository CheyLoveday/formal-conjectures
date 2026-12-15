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
PACKET_HASH = "80588d69cbe01f7568f23770669c1b241f12940954240a486af977bc33f533d2"
CP = "records/checkpoint3.json"
LANES = {"ram1", "ram2", "ram3", "full1", "full2", "full3"}
ELIGIBLE = LANES - {"full2", "full3"}


def read(filename):
    return json.loads((ROOT / filename).read_bytes())


def digest(path):
    return sha256((ROOT / path).read_bytes()).hexdigest()


def sm(*args, stage=3, policy=None, reject=False):
    policy = policy or f"admissions{stage}"
    command = ["snakemath", "-m", "Mathfile.yaml", *args, "--checkpoint", f"records/checkpoint{stage}.json",
               "--admissions", "records/" + policy + ".json"]
    result = subprocess.run(command, cwd=ROOT, capture_output=True)
    if reject:
        assert result.returncode != 0 and b"archive differs" in result.stderr, result
        return
    if result.returncode:
        raise RuntimeError(result.stderr.decode())
    return json.loads(result.stdout)


def bindings():
    for line in (ROOT / "SHA256SUMS").read_text().splitlines():
        expected, name = line.split("  ", 1)
        assert digest(name) == expected, name
    mf = read("Mathfile.yaml")
    cp = read(CP)
    plan = read("evidence/plan.json")
    sources = read("evidence/sources.json")
    assert digest(CP) == plan["checkpoint_sha256"]
    for name, item in mf["members"].items():
        assert item == dict(sha256=digest(name), bytes=(ROOT / name).stat().st_size)
        if name not in ("PLAN.md", "inputs/targets.json"):
            assert sources[name]["sha256"] == item["sha256"]
            assert sources[name]["rev"] == mf["research"]["source"]["commit"]
    assert len(cp["records"]) == 18
    cards = {c["id"]: c for c in plan["cards"]}
    assert set(cards) == LANES
    admitted = []
    for k in sorted(LANES, key=lambda k: (k[-1], k)):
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
        if k in ELIGIBLE:
            deriv, = ret["derivations"]
            assert deriv["conclusion"]["claim"] == "R367/" + k
            assert deriv["evidence"] == digest(path / "proof.md")
            deps = [p["claim"] for p in deriv["premises"]]
            assert deps == (["R367/ram1"] if k == "ram2" else [])
            assert len(review["derivations"]) == 1
            admitted.extend(review["derivations"])
        else:
            assert ret["kind"] == "residual" and not ret["derivations"] and not review["derivations"]
        if k.startswith("ram"):
            i = int(k[-1])
            assert read(f"records/checkpoint{i}.json")["records"] == cp["records"][:6*i]
            assert read(f"records/admissions{i}.json")["admitted"] == sorted(admitted)
        assert ret["observed"]["native_assurance"] == "NOT_RUN"
        assert review["decision"] == "QUALIFIED" and review["basis"] == "INDEPENDENT_REVIEW"
    assert digest(PACKET) == PACKET_HASH
    with ZipFile(ROOT / PACKET) as archive:
        assert archive.testzip() is None
        research = json.loads(archive.read("research.json"))
        assert research["checkpoint"] == cp and research["admissions"] == read("records/admissions3.json")
        assert research["native_assurance"] == "NOT_RUN"
        for name in ["Mathfile.yaml", *mf["members"]]:
            assert archive.read(name) == (ROOT / name).read_bytes()
        assert archive.read("plan.json") == (ROOT / "evidence/plan.json").read_bytes()
        assert archive.read("assessment.json") == (ROOT / "evidence/assessment.json").read_bytes()
        assert read("evidence/workflow3.json")["outputs"] == {
            name: sha256(archive.read(name)).hexdigest() for name in ("plan.json", "assessment.json")
        } | {"research.zip": PACKET_HASH}


def controls():
    for k, program, expected in [
        ("full2", "check", "checks.json"), ("full3", "split", "split.json"),
        ("full3", "triple", "triple.json"), ("full3", "symmetric", None),
        ("ram3", "check", "checks.json"),
    ]:
        path = ROOT / "proofs" / k
        result = subprocess.check_output([sys.executable, "-E", "-B", program + ".py"], cwd=path)
        if expected:
            assert result == (path / expected).read_bytes()
        else:
            assert result.endswith(b"[4, 1, 1, 3, 1]\n")
        print(k, program, "passed", flush=True)


def replay(work):
    assert sm("packet", "verify", PACKET) == read("evidence/verified.json")
    for i in (1, 2, 3):
        packet = work / f"round{i}.zip"
        sm("packet", "export", packet, stage=i)
        wf = read(f"evidence/workflow{i}.json")
        assert wf["state"] == "VERIFIED" and wf["workflow"] == "campaign"
        with ZipFile(packet) as archive:
            assert wf["outputs"] == {name: sha256(archive.read(name)).hexdigest()
                                    for name in ("plan.json", "assessment.json")} | {
                                        "research.zip": digest(packet)}
            report = json.loads(archive.read("assessment.json"))
            assert {c["lane"] for c in report["claims"] if c["grounded"]} == {
                k for k in ELIGIBLE if int(k[-1]) <= i}
        if i == 3:
            assert packet.read_bytes() == (ROOT / PACKET).read_bytes()
        for target in ("ram" + str(i), "full" + str(i)):
            assert sm("frontier", "--target", "R367/" + target, stage=i) == read(
                f"evidence/frontier-{target}.json")
        print("Round", i, "matched both frontiers, plan, assessment and archive", flush=True)
    for policy, expected in [("none", set()), ("ram3", {"ram3"}), ("ram2-alone", set())]:
        report = sm("assess", policy=policy)
        assert report == read("evidence/assess-" + policy + ".json")
        assert {q["lane"] for q in report["claims"] if q["grounded"]} == expected
    sm("packet", "verify", PACKET, policy="none", reject=True)
    sm("packet", "verify", PACKET, stage=2, reject=True)
    corrupt = work / "changed.zip"
    with ZipFile(ROOT / PACKET) as src, ZipFile(corrupt, "w") as dst:
        for info in src.infolist():
            data = src.read(info)
            if info.filename == "inputs/targets.json":
                data = data.replace(b"7/6", b"7/5")
                assert data != src.read(info)
            dst.writestr(info, data)
    sm("packet", "verify", corrupt, reject=True)
    print("Alternative admissions and three expected verification failures passed")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--checks-only", action="store_true", help="skip SnakeMath CLI replay")
    args = parser.parse_args()
    bindings()
    print("Hashes, 18 events, six reviewed returns and final packet matched", flush=True)
    controls()
    if not args.checks_only:
        with TemporaryDirectory() as tmp:
            replay(Path(tmp))
