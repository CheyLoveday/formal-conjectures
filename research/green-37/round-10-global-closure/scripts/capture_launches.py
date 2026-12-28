#!/usr/bin/env python3
"""Capture lead-observed Ultramath receipts; does not launch or normalize."""
from pathlib import Path
import json, os, tempfile
import adapter_v2 as v2
from snakemath.core.wire import encode, sha256

ROOT = Path('research/green-37/round-10-global-closure')
RECEIPTS = [
    {
        'role': 'primary', 'swarm': 'smy7q8r7q', 'budget': 4000,
        'deadline_at_ms': 1798503951354, 'minutes': 240,
        'members': [f'm{i}' for i in range(1, 11)], 'member_steps': 200,
        'returned_model': 'moonshotai/kimi-k3.1-pro',
        'team': [
            {'members': 6, 'model': 'moonshotai/kimi-k3.1-pro', 'reasoning_effort': 'max'},
            {'members': 4, 'model': 'z-ai/glm-5.4', 'reasoning_effort': 'max'},
        ],
    },
    {
        'role': 'shadow', 'swarm': 'smy7q9lom', 'budget': 1800,
        'deadline_at_ms': 1798502190841, 'minutes': 210,
        'members': [f'm{i}' for i in range(1, 6)], 'member_steps': 180,
        'returned_model': 'moonshotai/kimi-k3.1-pro',
        'team': [
            {'members': 3, 'model': 'moonshotai/kimi-k3.1-pro', 'reasoning_effort': 'max'},
            {'members': 2, 'model': 'z-ai/glm-5.4', 'reasoning_effort': 'max'},
        ],
    },
    {
        'role': 'monitor', 'swarm': 'smy7q9lt0', 'budget': 180,
        'deadline_at_ms': 1798500390999, 'minutes': 180,
        'members': ['m1'], 'member_steps': 90,
        'returned_model': 'moonshotai/kimi-k3.1-pro', 'team': [],
    },
]

def read(path):
    return json.loads(path.read_text())

def replace(path, value):
    fd, name = tempfile.mkstemp(dir=path.parent, prefix=f'.{path.name}-')
    try:
        with os.fdopen(fd, 'wb') as stream:
            stream.write(encode(value)); stream.flush(); os.fsync(stream.fileno())
        os.replace(name, path)
    finally:
        if os.path.exists(name): os.unlink(name)

schedule = read(ROOT / 'schedule-v1.json')
plan = read(ROOT / 'plan.json')
roster = read(ROOT / 'roster-v2.json')
log = v2.GateLog(ROOT / 'events.jsonl', ROOT / 'head.json', actor='lead-harness')
if (ROOT / 'launch-receipts.json').exists():
    raise ValueError('launch receipts already captured; reconcile rather than overwrite')
v2._publish(ROOT / 'launch-receipts.json', {'receipts': RECEIPTS, 'requested_model': 'team'})
contexts = {}
for receipt in RECEIPTS:
    role = receipt['role']
    entry = next(row for row in roster['launches'] if row['role'] == role)
    if 'actual' in entry:
        raise ValueError(f'duplicate actual {role} capture')
    supplied = {
        'members': len(receipt['members']),
        'minutes': receipt['minutes'],
        'member_steps': receipt['member_steps'],
        'model': 'team',
    }
    for key, value in supplied.items():
        if entry['requested'][key] != value:
            raise ValueError(f'actual {role} {key} differs from checked request')
    if receipt['budget'] != len(receipt['members']) * receipt['member_steps'] * 2:
        raise ValueError(f'actual {role} budget differs from host convention')

    def operation(entry=entry, receipt=receipt, supplied=supplied):
        entry['actual'] = {
            'swarm': receipt['swarm'], **supplied,
            'started_at_ms': receipt['deadline_at_ms'] - receipt['minutes'] * 60_000,
            'members_detail': [
                {'member': member, 'direction': 'pending-direction',
                 'artifact_root': f".ultramath/{receipt['swarm']}/{member}", 'status': 'RUNNING'}
                for member in receipt['members']
            ],
        }
        replace(ROOT / 'roster-v2.json', roster)
        if role == 'primary':
            (ROOT / 'primary-swarm.txt').write_text(receipt['swarm'] + '\n')
        return entry['actual'], {
            'role': role, 'swarm': receipt['swarm'], 'supplied': supplied,
            'returned_model': receipt['returned_model'], 'team': receipt['team'],
        }

    context = v2._launch_context(schedule, roster, plan)
    actual = v2.guarded(log, 'LAUNCH', roster['attempt'], context, operation)
    contexts[role] = context

v2.reconcile_launch(schedule, roster)
result = {
    'schema': 'green37/round-10-actual-limits-v1',
    'attempt': roster['attempt'], 'contexts': contexts,
    'actual_active_members': sum(len(r['members']) for r in RECEIPTS),
    'team_totals': {'moonshotai/kimi-k3.1-pro': 10, 'z-ai/glm-5.4': 6},
    'direction_gate': 'PENDING_REGISTRATION',
}
print(json.dumps(result, indent=2, sort_keys=True))
