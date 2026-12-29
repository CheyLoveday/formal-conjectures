#!/usr/bin/env python3
"""Requested-only Round-12 preflight; never starts agents or writes a journal."""
from pathlib import Path
import json
import adapter as v1
import adapter_v2 as v2
from snakemath.core.wire import encode, sha256

ROOT = Path('research/green-37/round-12-legal-fibres')
MATHFILE = ROOT / 'campaign/Mathfile.yaml'
AUTHORITY = ROOT / 'authority'
ROLES = json.loads((ROOT / 'role-policy.json').read_text())
if (ROOT / 'launch-request.json').exists():
    raise ValueError('launch request already exists; reconcile instead of regenerating')
schedule, plan = v1.make_schedule(
    MATHFILE, AUTHORITY,
    active_member_cap=16, max_swarms=1,
    members_per_swarm=ROLES['primary']['members'],
    member_steps=ROLES['primary']['member_steps'],
    externally_active_members=0,
)
if len(schedule['assignments']) != 1 or schedule['deferred']:
    raise ValueError('closure card was not uniquely scheduled')
assignment = schedule['assignments'][0]
requested = {
    'schema': 'snakemath-ultramath/launch-roster-v2',
    'schedule_sha256': sha256(encode(schedule)),
    'attempt': assignment['attempt'],
    'active_member_cap': 16,
    'externally_active_members': 0,
    'external_allocations': [],
    'launches': [{'role': 'primary', 'requested': ROLES['primary']}],
}
log = v2.GateLog(ROOT / 'events.jsonl', ROOT / 'head.json', actor='lead-harness')
context = sha256(encode(schedule))

def operation():
    checked_context = v2.requested_launch_preflight(
        schedule, requested, plan, plan, authority=AUTHORITY)
    v2._publish(ROOT / 'schedule-v1.json', schedule)
    v2._publish(ROOT / 'plan.json', plan)
    v2._publish(ROOT / 'launch-requested.json', requested)
    v2._publish(ROOT / 'roster-v2.json', requested)
    safe = v2.make_safe_brief(schedule, assignment['card_id'])
    (ROOT / 'brief.md').write_text(safe, encoding='utf-8')
    task = {
        'schema': 'snakemath-ultramath/lead-launch-request-v2',
        'attempt': assignment['attempt'],
        'card_id': assignment['card_id'],
        'context_sha256': checked_context,
        'task_brief': 'brief.md',
        'controller_skill': '.skill/coordinate-snakemath-ultramath/SKILL.md',
        'runbook': '.skill/coordinate-snakemath-ultramath/runbooks/controlled-ensemble.md',
        'requested_launches': requested['launches'],
        'logical_roles': '14 mathematical lanes plus independent shadow m15 and custody monitor m16 within the same swarm',
        'requested_team': {
            'deepseek/deepseek-v4.1-flash': 5,
            'moonshotai/kimi-k3.1-pro': 2,
            'z-ai/glm-5.4': 5,
            'mistralai/mistral-5-flash': 4,
        },
    }
    v2._publish(ROOT / 'launch-request.json', task)
    return checked_context, {
        'request_sha256': sha256(encode(task)),
        'brief_sha256': sha256(safe.encode('utf-8')),
        'requested_members': 16,
        'requested_minutes': 1440,
        'requested_member_steps': 500,
        'model': 'team',
    }

result = v2.guarded(log, 'LAUNCH', assignment['attempt'], context, operation)
print(json.dumps({
    'schema': 'green37/round-12-requested-preflight-v1',
    'attempt': assignment['attempt'],
    'context_sha256': result,
    'campaign_sha256': schedule['campaign_sha256'],
    'checkpoint_sha256': schedule['checkpoint_sha256'],
    'schedule_sha256': sha256(encode(schedule)),
    'requested_launch': requested['launches'][0],
}, indent=2, sort_keys=True))
