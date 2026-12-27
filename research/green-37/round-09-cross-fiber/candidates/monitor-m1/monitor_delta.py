#!/usr/bin/env python3
"""Append non-reasoning transcript deltas for custody; never writes source swarms."""
from datetime import datetime, timezone
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
STATE_PATH = HERE / "monitor-state.json"
LOG_PATH = HERE / "observed-events.jsonl"
TRANSCRIPTS = [
    *(("primary", f"m{i}", REPO / f".ultramath/smy69ddkf/transcripts/m{i}.jsonl") for i in range(1, 7)),
    ("shadow", "m1", REPO / ".ultramath/smy69dur7/transcripts/m1.jsonl"),
]
KEY_ACTIONS = {"ultramath_register", "ultramath_post", "ultramath_abandon", "ultramath_submit"}
WRITES = {"fs_create", "fs_edit", "fs_append"}
state = json.loads(STATE_PATH.read_text()) if STATE_PATH.exists() else {}
observed_at = datetime.now(timezone.utc).isoformat()
new_events = []
new_state = dict(state)

for role, member, path in TRANSCRIPTS:
    key = f"{role}/{member}"
    lines = path.read_text(encoding="utf-8").splitlines()
    records = [json.loads(line) for line in lines]
    calls = {}
    for index, record in enumerate(records, 1):
        if record.get("role") == "assistant":
            for call in record.get("tool_calls", []):
                calls[call.get("id")] = (index, call)
    start = int(state.get(key, 0))
    for index in range(start + 1, len(records) + 1):
        record = records[index - 1]
        base = {
            "observed_at_utc": observed_at,
            "transcript": path.relative_to(REPO).as_posix(),
            "record": index,
            "cohort": role,
            "member": member,
        }
        if record.get("role") == "user" and index > 1:
            new_events.append(base | {"kind": "judge_or_user_message", "content": record.get("content", "")})
        elif record.get("role") == "assistant":
            if (record.get("content") or "").strip():
                new_events.append(base | {"kind": "member_claim", "content": record["content"]})
            for call in record.get("tool_calls", []):
                name = call.get("name", "")
                if name in KEY_ACTIONS or name in WRITES:
                    new_events.append(base | {
                        "kind": "action_call", "tool": name,
                        "call_id": call.get("id"), "arguments": call.get("arguments"),
                    })
        elif record.get("role") == "tool":
            linked = calls.get(record.get("tool_call_id"))
            if not linked:
                continue
            call_index, call = linked
            name = call.get("name", "")
            content = record.get("content", "")
            failed = False
            try:
                result = json.loads(content)
                failed = isinstance(result, dict) and ("error" in result or result.get("exit_code", 0) != 0)
            except Exception:
                pass
            board_verdict = name == "ultramath_board" and (
                '"verdicts":[{' in content or '"state":"succeeded"' in content
                or '"state":"abandoned"' in content or '"state":"stopped"' in content
            )
            if name in KEY_ACTIONS or failed or board_verdict:
                new_events.append(base | {
                    "kind": "board_state" if board_verdict else ("action_receipt" if name in KEY_ACTIONS else "failed_action"),
                    "tool": name, "call_record": call_index,
                    "call_arguments": call.get("arguments"),
                    "content": content[:12000],
                    "content_truncated": len(content) > 12000,
                })
    new_state[key] = len(records)

with LOG_PATH.open("a", encoding="utf-8") as f:
    for event in new_events:
        f.write(json.dumps(event, ensure_ascii=False, sort_keys=True) + "\n")
STATE_PATH.write_text(json.dumps(new_state, indent=2, sort_keys=True) + "\n", encoding="utf-8")
print(json.dumps({"observed_at_utc": observed_at, "new_events": len(new_events), "record_counts": new_state}, sort_keys=True))
printed_bytes = 0
for event_index, event in enumerate(new_events):
    brief = {
        "kind": event["kind"], "cohort": event["cohort"], "member": event["member"],
        "record": event["record"], "tool": event.get("tool"),
        "content": event.get("content", ""),
        "arguments": event.get("arguments", event.get("call_arguments")),
    }
    encoded = json.dumps(brief, ensure_ascii=False, sort_keys=True)
    line = encoded[:1800] + (" ...[brief truncated]" if len(encoded) > 1800 else "")
    if printed_bytes + len(line) > 45000:
        print(json.dumps({"brief_output_truncated": True, "full_delta_log": str(LOG_PATH), "unprinted_events": len(new_events) - event_index}))
        break
    print(line)
    printed_bytes += len(line)
