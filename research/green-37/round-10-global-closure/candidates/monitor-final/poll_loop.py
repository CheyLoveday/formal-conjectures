#!/usr/bin/env python3
"""Run the custody poller serially and keep compact observation history."""
import argparse
import collections
import datetime as dt
import json
import pathlib
import subprocess
import sys
import time

OWN = pathlib.Path(__file__).resolve().parent
HISTORY = OWN / "poll-history.jsonl"
FAILURES = OWN / "monitor-failures.jsonl"
IMPORTANT = {
    "LEAD_VERIFIED_RECORD", "LEAD_RECORD_UNMARKED", "SUBMISSION_ATTEMPT",
    "SUBMISSION_RECEIPT", "ABANDON_ATTEMPT", "ABANDON_RECEIPT",
    "MEMBER_BOARD_CLAIM", "BOARD_POST_RECEIPT", "RESTART_OR_EXTERNAL_MESSAGE",
    "SOURCE_MUTATION", "TRANSCRIPT_MUTATION", "INCOMPLETE_OBSERVATION",
    "ARTIFACT_NOT_VISIBLE", "RECORD_CHANGED",
}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--iterations", type=int, required=True)
    ap.add_argument("--interval", type=float, required=True)
    args = ap.parse_args()
    offset = (OWN / "ledger.jsonl").stat().st_size if (OWN / "ledger.jsonl").exists() else 0
    for iteration in range(args.iterations):
        started = dt.datetime.now(dt.timezone.utc).isoformat()
        cp = subprocess.run([sys.executable, str(OWN / "monitor.py")], text=True, capture_output=True)
        if cp.returncode:
            row = {"started_at": started, "returncode": cp.returncode, "stdout": cp.stdout, "stderr": cp.stderr}
            with FAILURES.open("a") as f:
                f.write(json.dumps(row) + "\n")
            print(json.dumps(row), flush=True)
        else:
            summary = json.loads(cp.stdout)
            with (OWN / "ledger.jsonl").open("rb") as f:
                f.seek(offset)
                new_bytes = f.read()
                offset = f.tell()
            new_rows = [json.loads(x) for x in new_bytes.splitlines()]
            counts = dict(sorted(collections.Counter(r["category"] for r in new_rows).items()))
            alerts = []
            for r in new_rows:
                closure = r["category"] == "MEMBER_CLAIM" and r["details"].get("closure_language")
                if r["category"] in IMPORTANT or closure:
                    alerts.append({"category": r["category"], "uid": r["event_uid"], "observed_at": r["observed_at"], "details": r["details"], "closure_language": closure})
            row = {
                "iteration": iteration + 1,
                "observed_at": summary["observed_at"],
                "new_ledger_rows": summary["new_ledger_rows"],
                "category_counts": counts,
                "artifact_counts": summary["artifact_counts"],
                "unresolved": summary["unresolved"],
                "alerts": alerts,
            }
            with HISTORY.open("a") as f:
                f.write(json.dumps(row, ensure_ascii=False) + "\n")
            # Keep console output compact; full alerts are in poll-history.jsonl.
            compact = dict(row)
            compact["alerts"] = [{"category": a["category"], "uid": a["uid"], "closure_language": a["closure_language"]} for a in alerts]
            print(json.dumps(compact, ensure_ascii=False), flush=True)
        if iteration + 1 < args.iterations:
            time.sleep(args.interval)


if __name__ == "__main__":
    main()
