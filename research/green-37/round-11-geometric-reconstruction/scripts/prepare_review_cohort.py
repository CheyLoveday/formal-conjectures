#!/usr/bin/env python3
"""Fresh requested-only preflight for the two-person review/custody cohort."""
from pathlib import Path
import json
import adapter_v2 as v2
from snakemath.core.wire import encode, sha256
ROOT=Path('research/green-37/round-11-geometric-reconstruction')
ROLES=json.loads((ROOT/'role-policy.json').read_text())
schedule=json.loads((ROOT/'schedule-v1.json').read_text())
plan=json.loads((ROOT/'plan.json').read_text())
assignment=schedule['assignments'][0]
requested={
 'schema':'snakemath-ultramath/launch-roster-v2',
 'schedule_sha256':sha256(encode(schedule)),
 'attempt':assignment['attempt'],
 'active_member_cap':16,'externally_active_members':0,'external_allocations':[],
 'launches':[{'role':role,'requested':ROLES[role]} for role in ('primary','shadow')],
}
log=v2.GateLog(ROOT/'events.jsonl',ROOT/'head.json',actor='lead-harness')
context=sha256(encode(schedule))
def operation():
 checked=v2.requested_launch_preflight(schedule,requested,plan,plan,authority=ROOT/'authority')
 v2._publish(ROOT/'launch-requested.json',requested)
 v2._publish(ROOT/'roster-v2.json',requested)
 task={
  'schema':'snakemath-ultramath/lead-launch-request-v2','attempt':assignment['attempt'],
  'card_id':assignment['card_id'],'context_sha256':checked,'task_brief':'brief.md',
  'controller_skill':'.skill/coordinate-snakemath-ultramath/SKILL.md',
  'runbook':'.skill/coordinate-snakemath-ultramath/runbooks/controlled-ensemble.md',
  'requested_launches':requested['launches'],
  'logical_roles':{'shadow/m1':'independent GLM referee','shadow/m2':'Flash custody monitor in same review/custody cohort'},
 }
 v2._publish(ROOT/'launch-request.json',task)
 return checked,{'request_sha256':sha256(encode(task)),'brief_sha256':sha256((ROOT/'brief.md').read_bytes()),'requested_members':16,'model':'team','structure':'two-person review/custody cohort after stopped singleton launches'}
result=v2.guarded(log,'LAUNCH',assignment['attempt'],context,operation)
print(json.dumps({'schema':'green37/round-11-review-cohort-preflight-v1','attempt':assignment['attempt'],'context_sha256':result,'requested_launches':requested['launches'],'logical_roles':json.loads((ROOT/'launch-request.json').read_text())['logical_roles']},indent=2,sort_keys=True))
