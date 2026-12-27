#!/usr/bin/env python3
"""Read-only transcript/artifact custody capture. Writes only in this member directory."""
from __future__ import annotations
import datetime as dt
import hashlib
import json
import os
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
ULTRA = REPO / ".ultramath"
ROUND = REPO / "research/green-37/round-08-legal-support"
ATTEMPT = "um-e3fa10db8769fa99f7079e9c14bf09686b7be7bab25d4137a7fae669be6054a1"
COHORTS = {
    "smy0d8lw2": {"role": "primary", "members": 6, "minutes": 150, "member_steps": 160, "model": "moonshotai/kimi-k3.1-pro", "reasoning": "maximum", "budget": 1920},
    "smy0d98md": {"role": "shadow", "members": 1, "minutes": 120, "member_steps": 120, "model": "moonshotai/kimi-k3.1-pro", "reasoning": "maximum", "budget": 240},
    "smy0d9pkm": {"role": "monitor", "members": 1, "minutes": 120, "member_steps": 60, "model": "moonshotai/kimi-k3.1-pro", "reasoning": "maximum", "budget": 120},
}
LAUNCH_FILES = [
    "brief.md", "LAUNCH.md", "PRELAUNCH.md", "launch-request.json",
    "launch-requested.json", "primary-swarm.txt", "head.json", "plan.json",
    "schedule-v1.json", "roster-v2.json", "role-policy.json", "events.jsonl",
]

def sha256(p: Path) -> str:
    h = hashlib.sha256()
    with p.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()

def rel(p: Path) -> str:
    return p.relative_to(REPO).as_posix()

def record(p: Path) -> dict:
    st = p.stat()
    return {"path": rel(p), "bytes": st.st_size,
            "mtime_utc": dt.datetime.fromtimestamp(st.st_mtime, dt.timezone.utc).isoformat(),
            "sha256": sha256(p)}

def load_json(p: Path):
    try:
        return json.loads(p.read_text())
    except Exception as e:
        return {"unresolved": f"{type(e).__name__}: {e}"}

def shorten(x, n=16000):
    s = x if isinstance(x, str) else json.dumps(x, ensure_ascii=False)
    return s if len(s) <= n else s[:n] + f"\n[CUSTODY TRUNCATION: {len(s)-n} chars omitted]"

def parse_transcript(p: Path, swarm: str, member: str):
    rows = []
    bad = []
    with p.open(encoding="utf-8") as f:
        for line_no, line in enumerate(f, 1):
            try:
                rows.append((line_no, json.loads(line)))
            except Exception as e:
                bad.append({"line": line_no, "error": f"{type(e).__name__}: {e}"})
    responses = {}
    for line_no, x in rows:
        if x.get("role") == "tool":
            responses[x.get("tool_call_id")] = (line_no, x.get("content", ""))
    events = []
    boards = []
    for line_no, x in rows:
        role = x.get("role")
        if role == "user" and line_no != 1:
            events.append({"kind": "user_or_judge_message", "line": line_no,
                           "text": shorten(x.get("content", ""))})
        if role == "assistant" and x.get("content"):
            events.append({"kind": "member_claim_or_status", "line": line_no,
                           "text": shorten(x["content"])})
        for call in x.get("tool_calls", []):
            name = call.get("name", "")
            cid = call.get("id")
            args = call.get("arguments", {})
            rline, response = responses.get(cid, (None, None))
            is_error = isinstance(response, str) and '"error"' in response[:200]
            keep = name in {"ultramath_register", "ultramath_post", "ultramath_abandon",
                            "ultramath_submit"} or is_error
            if name == "ultramath_board" and response and not is_error:
                try:
                    payload = json.loads(response)
                    boards.append({"call_line": line_no, "response_line": rline,
                                   "arguments": args, "payload": payload})
                    d = payload.get("direction", {})
                    if d.get("verdicts"):
                        events.append({"kind": "board_verdict_observation", "line": line_no,
                                       "response_line": rline, "direction": d.get("id"),
                                       "verdicts": d["verdicts"]})
                except Exception as e:
                    bad.append({"line": rline, "error": f"board parse {type(e).__name__}: {e}"})
            if keep:
                kind = {"ultramath_register": "direction_registration",
                        "ultramath_post": "member_board_finding",
                        "ultramath_abandon": "abandoned_direction",
                        "ultramath_submit": "submission_and_receipt"}.get(name, "denied_or_failed_tool_action")
                events.append({"kind": kind, "tool": name, "call_line": line_no,
                               "response_line": rline, "arguments": args,
                               "receipt": shorten(response) if response is not None else "NO RESPONSE OBSERVED"})
    return {"swarm": swarm, "member": member, "transcript": record(p),
            "events": events, "board_observations": boards, "parse_errors": bad}

def main():
    now = dt.datetime.now(dt.timezone.utc)
    stamp = now.isoformat()
    data = {"schema": "round08-readonly-custody-capture-v1", "captured_at_utc": stamp,
            "attempt": ATTEMPT, "repo_root": str(REPO), "cohorts": COHORTS,
            "launch_records": [], "transcripts": [], "artifacts": [],
            "roster_reconciliation": [], "scope": {
                "mathematical_assessment": "not performed",
                "target": "R(h)=2(h-1)^2/h for 1<h<alpha under Sat(h), not the old h>=alpha endpoint",
                "shift_convention": "Under P_l=a+l*d, d(A_t)=d(A)-t/(r-s); a plus-sign mandate is an issue",
                "independence": "not granted by monitor",
                "cross_member_time_resolution": "Launch events have at_ms. Transcript JSONL rows have no per-row timestamps; ordering is exact only within each transcript and between capture snapshots."}}
    for name in LAUNCH_FILES:
        p = ROUND / name
        if p.exists(): data["launch_records"].append(record(p))
        else: data["launch_records"].append({"path": rel(p), "unresolved": "not observed"})
    roster = load_json(ROUND / "roster-v2.json")
    launch_text = (ROUND / "LAUNCH.md").read_text(encoding="utf-8") if (ROUND / "LAUNCH.md").exists() else ""
    registrations = {}
    submissions = {}
    for swarm in COHORTS:
        tdir = ULTRA / swarm / "transcripts"
        if not tdir.exists():
            data["transcripts"].append({"swarm": swarm, "unresolved": "transcript directory not observed"})
            continue
        for p in sorted(tdir.glob("*.jsonl")):
            parsed = parse_transcript(p, swarm, p.stem)
            data["transcripts"].append(parsed)
            for e in parsed["events"]:
                if e["kind"] == "direction_registration" and e["receipt"] != "NO RESPONSE OBSERVED":
                    try:
                        r = json.loads(e["receipt"])
                        if "direction" in r:
                            registrations[(swarm, parsed["member"])] = {
                                "direction": r["direction"], "call_line": e["call_line"],
                                "receipt": e["receipt"]}
                    except Exception:
                        pass
                if e["kind"] == "submission_and_receipt":
                    submissions[(swarm, parsed["member"])] = {
                        "call_line": e["call_line"], "receipt": e["receipt"],
                        "report": e["arguments"].get("report"), "paths": e["arguments"].get("paths")}
        mroot = ULTRA / swarm
        if swarm == "smy0d9pkm":
            continue  # Monitor outputs are hashed separately; do not recursively inventory captures.
        if mroot.exists():
            for member_dir in sorted(mroot.glob("m*")):
                if not member_dir.is_dir(): continue
                for base, dirs, files in os.walk(member_dir):
                    dirs.sort(); files.sort()
                    for f in files:
                        p = Path(base) / f
                        try: data["artifacts"].append({"swarm": swarm, **record(p)})
                        except Exception as e:
                            data["artifacts"].append({"swarm": swarm, "path": str(p),
                                                      "unresolved": f"{type(e).__name__}: {e}"})
    if isinstance(roster, dict):
        for launch in roster.get("launches", []):
            actual = launch.get("actual", {})
            swarm = actual.get("swarm")
            for m in actual.get("members_detail", []):
                member = m.get("member")
                live = registrations.get((swarm, member))
                submitted = submissions.get((swarm, member))
                issue = ("STALE_PENDING_DIRECTION" if m.get("direction") == "pending-direction" and live else
                         "PENDING_OR_UNRESOLVED" if m.get("direction") == "pending-direction" else None)
                if submitted and m.get("status") == "RUNNING":
                    issue = (issue + "+" if issue else "") + "RUNNING_ROSTER_WITH_SUBMISSION_RECEIPT"
                data["roster_reconciliation"].append({
                    "swarm": swarm, "member": member,
                    "roster_direction": m.get("direction"), "roster_status": m.get("status"),
                    "roster_artifact_root": m.get("artifact_root"),
                    "latest_successful_registration_observed": live,
                    "latest_submission_observed": submitted,
                    "issue": issue})
    else:
        data["roster_reconciliation"].append({"unresolved": roster})
    out = HERE / "captures"
    out.mkdir(exist_ok=True)
    capture_name = now.strftime("%Y%m%dT%H%M%S.%fZ") + ".json"
    (out / capture_name).write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")
    (HERE / "latest-capture.json").write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")
    lines = ["# Round-08 read-only custody ledger", "",
             f"Attempt: `{ATTEMPT}`", f"Latest capture: `{stamp}`", "",
             "**Scope:** custody only. No mathematical assessment/promotion, independence grant, normalization, admission, release, journal write, or shared-file edit.", "",
             "**Target guard:** $R(h)=2(h-1)^2/h$ for $1<h<\\alpha$ under $\\mathrm{Sat}(h)$, not the old $h\\ge\\alpha$ endpoint. Under $P_\\ell=a+\\ell d$, $d(A_t)=d(A)-t/(r-s)$; a plus-sign mandate is an issue.", "",
             "**Time caveat:** launch events carry `at_ms`; transcript rows do not carry timestamps. Row order is chronological only within each transcript. Capture times order snapshots, not individual cross-member events.", "",
             "## Observed launch roster and limits", "",
             "The following values are from `LAUNCH.md`/`roster-v2.json`; maximum reasoning is a launch-record statement, not independently measured by the monitor.", "",
             "| Role | Swarm | Artifact root | Members | Minutes | Steps/member | Model | Reasoning | Budget |",
             "|---|---|---|---:|---:|---:|---|---|---:|"]
    for swarm, c in COHORTS.items():
        lines.append(f"| {c['role']} | `{swarm}` | `.ultramath/{swarm}` | {c['members']} | {c['minutes']} | {c['member_steps']} | `{c['model']}` | {c['reasoning']} | {c['budget']} |")
    lines += ["", "## Verified launch/gate events", ""]
    events_p = ROUND / "events.jsonl"
    if events_p.exists():
        for line in events_p.read_text().splitlines():
            try:
                e = json.loads(line)
                at_utc = dt.datetime.fromtimestamp(e.get('at_ms')/1000, dt.timezone.utc).isoformat() if e.get('at_ms') is not None else None
                lines.append(f"- seq `{e.get('sequence')}`, at_ms `{e.get('at_ms')}` (`{at_utc}`), `{e.get('event_type')}`, source `{e.get('source')}`, state `{e.get('state')}`, role/swarm `{e.get('detail',{}).get('role')}`/`{e.get('detail',{}).get('swarm')}`, event hash `{e.get('event_hash')}`, previous `{e.get('previous_event_hash')}`.")
            except Exception as ex:
                lines.append(f"- Unresolved event parse: {ex}; raw: `{line}`")
    lines += ["", "## Launch-record status transition", "",
              "- Capture `2026-12-23T16:55:29.421643+00:00`: all eight roster entries were `pending-direction`/`RUNNING`; `LAUNCH.md` SHA-256 `989a058c49dc5868f4c91b735fad7b512d02daedce75fc8509e1a124df4a8b4f`, roster SHA-256 `5a8cd85ed0d33227cf0cdd7e321abdf7226c312fe1e1d8cfb9d9a8894a84e1f8`, events SHA-256 `64266234b4a220659e30e1a80bef8c1877b17644a864906e3402d5e361357021`; full actual-roster launch-check was explicitly PENDING.",
              f"- Current capture `{stamp}`: current `LAUNCH.md` " + ("states that all eight directions are reconciled and launch-check passed; see verified gate event 5 above." if "launch-check` passed" in launch_text else "does not contain the observed passed-launch-check wording; current status remains unresolved in this ledger.") + " The earlier pending snapshot is retained in `captures/20261223T165529.421643Z.json`.",
              "", "## Roster and direction reconciliation", "",
              "The roster is an observed launch record, not a live status authority. A successful registration receipt is recorded separately from the roster's stale `pending-direction`.", ""]
    for x in data["roster_reconciliation"]:
        if "unresolved" in x:
            lines.append(f"- UNRESOLVED: {x['unresolved']}")
        else:
            lines.append(f"- `{x['swarm']}/{x['member']}` root `{x['roster_artifact_root']}`: roster `{x['roster_direction']}`/`{x['roster_status']}`; live receipt `{json.dumps(x['latest_successful_registration_observed'],ensure_ascii=False)}`; submission `{json.dumps(x['latest_submission_observed'],ensure_ascii=False)}`; issue `{x['issue']}`.")
    lines += ["", "## Chronological transcript observations", "",
              "Categories are preserved in each event. `member_claim_or_status` is not lead verification. A submission receipt is not acceptance. Tool errors and absent responses are retained.", ""]
    for t in data["transcripts"]:
        if "unresolved" in t:
            lines.append(f"### {t['swarm']}: UNRESOLVED {t['unresolved']}")
            continue
        tr = t["transcript"]
        lines += ["", f"### `{t['swarm']}/{t['member']}`", "",
                  f"Transcript `{tr['path']}`, observed mtime `{tr['mtime_utc']}`, bytes `{tr['bytes']}`, SHA-256 `{tr['sha256']}`.", ""]
        if not t["events"]: lines.append("No custody events extracted.")
        for e in t["events"]:
            if e["kind"] == "member_claim_or_status":
                lines.append(f"- L{e['line']} **MEMBER CLAIM/STATUS** (unverified): {e['text']}")
            elif e["kind"] == "user_or_judge_message":
                lines.append(f"- L{e['line']} **USER/JUDGE MESSAGE**: {e['text']}")
            elif e["kind"] == "board_verdict_observation":
                lines.append(f"- L{e['line']}/response L{e['response_line']} **BOARD VERDICT OBSERVED** direction `{e['direction']}`: `{json.dumps(e['verdicts'],ensure_ascii=False)}`")
            else:
                label = e["kind"].upper().replace("_", " ")
                lines.append(f"- L{e['call_line']}/response L{e['response_line']} **{label}** `{e.get('tool','')}` args `{json.dumps(e['arguments'],ensure_ascii=False)}`")
                lines.append(f"  - Receipt/result: {e['receipt']}")
        for e in t["parse_errors"]:
            lines.append(f"- **UNRESOLVED PARSE**: `{json.dumps(e,ensure_ascii=False)}`")
    lines += ["", "## Observed member artifacts", ""]
    if not data["artifacts"]: lines.append("No files observed in primary/shadow/monitor member artifact directories at this capture.")
    for a in data["artifacts"]:
        if "unresolved" in a: lines.append(f"- UNRESOLVED `{a.get('path')}`: {a['unresolved']}")
        else: lines.append(f"- `{a['path']}`; bytes `{a['bytes']}`; mtime `{a['mtime_utc']}`; SHA-256 `{a['sha256']}`.")
    lines += ["", "## Lead-verified mathematical results", ""]
    seen_verdicts = set()
    for t in data["transcripts"]:
        for e in t.get("events", []):
            if e["kind"] != "board_verdict_observation":
                continue
            for v in e["verdicts"]:
                key = (e.get("direction"), json.dumps(v, sort_keys=True, ensure_ascii=False))
                if key in seen_verdicts:
                    continue
                seen_verdicts.add(key)
                lines.append(f"- Direction `{e.get('direction')}` lead/judge verdict observed via `{t['swarm']}/{t['member']}` transcript L{e['line']}/response L{e['response_line']}: `{json.dumps(v,ensure_ascii=False)}`")
    if not seen_verdicts:
        lines.append("No lead/judge mathematical verdict observed in the captured transcripts.")
    lines += ["", "No mathematical result is inferred by this monitor beyond the explicit verdict text above. Board claims, artifacts, member-reported controls and submission receipts remain separate; acceptance of a bounded obstruction is not below-cubic closure.", "",
              "## Unresolved controls and scope limitations", "",
              "- Live whole-board access for other swarms was not available through this monitor's `ultramath_board` binding; observations rely on their on-disk transcripts and any board responses copied into those transcripts.",
              "- Transcript rows lack per-row timestamps, so no exact cross-member interleaving is claimed.",
              "- A transcript can end before a tool response is captured; these are marked `NO RESPONSE OBSERVED`, not denial or success.",
              "- The initial four-event launch record had full actual-roster `launch-check` PENDING. The current record and gate event 5 are separately reported above; neither is a mathematical verification.",
              "- No independence, mathematical correctness, closure, admission or release is inferred from artifact existence or a submission receipt.",
              "- Hashes are capture-time observations of mutable transcripts/artifacts, not immutable content commitments.", ""]
    (HERE / "custody-ledger.md").write_text("\n".join(lines))
    manifest = []
    for p in [HERE / "capture.py", HERE / "latest-capture.json", HERE / "custody-ledger.md", out / capture_name]:
        manifest.append(f"{sha256(p)}  {p.relative_to(HERE).as_posix()}")
    (HERE / "monitor-manifest.sha256").write_text("\n".join(manifest) + "\n")
    print(json.dumps({"captured_at_utc": stamp, "capture": str((out/capture_name).relative_to(HERE)),
                      "transcripts": len([x for x in data['transcripts'] if 'transcript' in x]),
                      "artifacts": len(data['artifacts']),
                      "registrations": {f"{k[0]}/{k[1]}": v['direction'] for k,v in registrations.items()},
                      "ledger_sha256": sha256(HERE/'custody-ledger.md')}, indent=2))

if __name__ == "__main__":
    main()
