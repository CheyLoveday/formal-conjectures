"""Check manuscript leaf names against the retained, source-bound odProof graph."""

import gzip
import hashlib
import json
from pathlib import Path


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def closure(graph, root):
    reached = set()
    pending = [root]
    while pending:
        name = pending.pop()
        if name in reached:
            continue
        require(name in graph, f"Missing exported unit: {name}")
        reached.add(name)
        pending.extend(graph[name])
    return reached


here = Path(__file__).resolve().parent
evidence = here.parents[1] / "verification/prime-mass/evidence/full"
manifest = json.loads((here / "lamport-leaves.json").read_bytes())
receipt_bytes = (evidence / "result/receipt.json").read_bytes()
receipt = json.loads(receipt_bytes)
expected = json.loads((evidence / "result.expected.json").read_bytes())
require(
    hashlib.sha256(receipt_bytes).hexdigest() == expected["receipt_sha256"]
    and receipt["run_id"] == expected["run_id"] == manifest["run_id"],
    "Leaf map must use the independently acquired receipt",
)
native = receipt["native"]
require(
    receipt["remote_validation"] == "VERIFIED"
    and native["overall"] == "PASS"
    and native["comparison"] == "PASS"
    and native["cleanup"] == expected["vm_cleanup"] == "CONFIRMED",
    "Verified proof, protected comparison and confirmed cleanup required",
)
readback = evidence / "authenticated-readback"
request_bytes = (readback / "native-request.json").read_bytes()
result_bytes = (readback / "native-result.json").read_bytes()
require(
    hashlib.sha256(request_bytes).hexdigest() == native["request_sha256"]
    and hashlib.sha256(result_bytes).hexdigest() == native["result_sha256"],
    "Native request or result changed",
)
request = json.loads(request_bytes)
require(
    request["source_archive_sha256"] == manifest["source_archive_sha256"]
    and request["targets"] == list(manifest["roots"]),
    "Selected source or roots differ",
)
result = json.loads(result_bytes)
audit = next(stage for stage in result["stages"] if stage["name"] == "strict-axiom-audit")
with gzip.open(readback / (audit["inspect.json"]["path"] + ".gz"), "rb") as stream:
    raw = stream.read()
require(
    hashlib.sha256(raw).hexdigest()
    == audit["inspect.json"]["sha256"]
    == manifest["strict_audit_sha256"],
    "Strict audit bytes changed",
)
inventory = json.loads(raw)
allowed = {"propext", "Classical.choice", "Quot.sound"}
require(
    inventory["all_exported_axioms_checked"]
    and set(inventory["used_axioms"]) == allowed == set(inventory["permitted_axioms"]),
    "Unexpected axiom policy or inventory",
)
graph = {unit["name"]: unit["references"] for unit in inventory["units"]}
for target, observation in manifest["roots"].items():
    reached = closure(graph, target)
    require(len(reached) == observation["reachable_units"], f"Coverage differs for {target}")
    require(reached & allowed == set(observation["axioms"]), f"Axioms differ for {target}")

reached = closure(graph, manifest["leaf_root"])
for step, declarations in manifest["steps"].items():
    for name in declarations:
        require(name in reached, f"Missing proof dependency in {step}: {name}")

count = sum(map(len, manifest["steps"].values()))
print(f"Validated {count} named dependencies and both selected roots for {manifest['run_id']}.")
