#!/usr/bin/env python3
"""Derive a hash-resolved custody manifest; does not assess submissions."""
import datetime as dt
import json
from pathlib import Path

OWN = Path(__file__).resolve().parent
rows = [json.loads(x) for x in (OWN / "ledger.jsonl").read_text().splitlines()]
invs = [json.loads(x) for x in (OWN / "inventory.jsonl").read_text().splitlines()]
receipts = {}
for r in rows:
    if r["category"] == "SUBMISSION_RECEIPT":
        receipts[r["details"].get("call_id")] = r
submissions = []
for r in rows:
    if r["category"] != "SUBMISSION_ATTEMPT":
        continue
    d = r["details"]
    artifacts = []
    for raw in d["arguments"].get("paths", []):
        resolved = raw if raw.startswith(".ultramath/") else f".ultramath/{d['swarm']}/{d['member']}/{raw}"
        observations = []
        for inv in invs:
            for f in inv["files"]:
                if f["path"] == resolved:
                    observations.append({"observed_at": inv["observed_at"], "sha256": f["sha256"], "size": f["size"], "stable_during_read": f.get("stable_during_read")})
        at_submission = [x for x in observations if x["observed_at"] == r["observed_at"]]
        artifacts.append({
            "submitted_path": raw,
            "resolved_path": resolved,
            "hash_at_submission_observation": at_submission[-1] if at_submission else None,
            "latest_observation": observations[-1] if observations else None,
            "observation_count": len(observations),
            "hash_transitions": [x for i, x in enumerate(observations) if i == 0 or (x["sha256"], x["size"]) != (observations[i-1]["sha256"], observations[i-1]["size"])],
        })
    receipt = receipts.get(d.get("call_id"))
    submissions.append({
        "observed_at": r["observed_at"],
        "swarm": d["swarm"], "member": d["member"], "role": d["role"],
        "attempt_source": r["event_uid"],
        "receipt_source": receipt["event_uid"] if receipt else None,
        "receipt": receipt["details"].get("result") if receipt else None,
        "report": d["arguments"].get("report"),
        "artifacts": artifacts,
        "lead_mathematical_verdict_reference": None,
        "scope_note": "Custody resolution only. Receipts, artifact hashes, and member review claims are not lead mathematical adjudication.",
    })
manifest = {
    "generated_at": dt.datetime.now(dt.timezone.utc).isoformat(),
    "attempt": "um-1d3f50c14e016013b66de4f99333421af4acb02d59d936190738379cbc8fa4f8",
    "submission_count": len(submissions),
    "submissions": submissions,
}
tmp = OWN / ".submission-manifest.json.tmp"
tmp.write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n")
tmp.replace(OWN / "submission-manifest.json")
print(json.dumps({"generated_at": manifest["generated_at"], "submission_count": len(submissions), "members": [s["member"] for s in submissions]}))
