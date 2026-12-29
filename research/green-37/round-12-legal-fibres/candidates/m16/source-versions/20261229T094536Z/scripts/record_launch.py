#!/usr/bin/env python3
"""Record the actual returned Round-12 launch and hash-chain its roster gate."""
from pathlib import Path
import json
import adapter_v2 as v2
from snakemath.core.wire import encode, sha256

ROOT=Path('research/green-37/round-12-legal-fibres')
if (ROOT/'launch-receipts.json').exists():
    raise ValueError('actual launch already recorded; reconcile rather than duplicate')
requested=json.loads((ROOT/'launch-requested.json').read_text())
attempt=requested['attempt']
schedule=json.loads((ROOT/'schedule-v1.json').read_text())
models={**{f'm{i}':'deepseek/deepseek-v4.1-flash' for i in range(1,6)},
        **{f'm{i}':'moonshotai/kimi-k3.1-pro' for i in range(6,8)},
        **{f'm{i}':'z-ai/glm-5.4' for i in range(8,13)},
        **{f'm{i}':'mistralai/mistral-5-flash' for i in range(13,17)}}
role_text={
1:'full-J minimum-bin legal-fibre count',2:'quantitative near-kernel/pencil stability',
3:'middle-degree-bin regularity',4:'nonlinear rational base maps beyond excluded classes',
5:'constructive finite-roster SD proof',6:'high-defect global incidence geometry',
7:'full-premise adversary/global falsification',8:'lane-A legal transversal lead',
9:'simultaneous rational cross-height projections',10:'old-cap/fresh-global-q stability',
11:'legal extremal modification and second-cut transfer',12:'second-projection/reverse-exponent transfer',
13:'exact full-J computational oracle and hostile controls',14:'independent SD obstruction and four-slope adverse search',
15:'independent shadow derivation then review',16:'deterministic custody/replay monitor'}
members=[{'member':f'm{i}','model':models[f'm{i}'],'direction':None,'status':'RUNNING',
          'artifact_root':f'.ultramath/smy8hzmhr/m{i}','logical_role':role_text[i]} for i in range(1,17)]
roster=dict(requested)
roster['launches']=[{
    'role':'primary','requested':requested['launches'][0]['requested'],
    'actual':{'members':16,'minutes':1440,'member_steps':500,'model':'team','swarm':'smy8hzmhr',
              'budget':16000,'reasoning_effort':'max','members_detail':members}}]
roster['actual_roster_state']='directions pending registration; not normalized'
(ROOT/'roster-v2.json').write_text(json.dumps(roster,indent=2)+'\n')
(ROOT/'actual-limits.json').write_text(json.dumps(roster['launches'][0]['actual'],indent=2)+'\n')
(ROOT/'role-assignments.json').write_text(json.dumps({'attempt':attempt,'swarm':'smy8hzmhr','members':members},indent=2)+'\n')
(ROOT/'primary-swarm.txt').write_text('smy8hzmhr\n')
log=v2.GateLog(ROOT/'events.jsonl',ROOT/'head.json',actor='lead-harness')
context=sha256(encode(roster))
def operation():
    receipt={'schema':'green37/round-12-actual-launch-v1','attempt':attempt,
             'requested':requested['launches'][0]['requested'],
             'actual':roster['launches'][0]['actual'],'limits_match':True,
             'team':[{'members':5,'model':'deepseek/deepseek-v4.1-flash'},
                     {'members':2,'model':'moonshotai/kimi-k3.1-pro'},
                     {'members':5,'model':'z-ai/glm-5.4'},
                     {'members':4,'model':'mistralai/mistral-5-flash'}],
             'direction_gate':'PENDING_REGISTRATION'}
    (ROOT/'launch-receipts.json').write_text(json.dumps(receipt,indent=2)+'\n')
    (ROOT/'LAUNCH.md').write_text(
        '# Round-12 actual launch\n\n'
        f'Attempt `{attempt}`. Base commit `c00bc02fe8c6352f38b527e4e6b9ca8bae021820`.\n\n'
        'Swarm `smy8hzmhr` returned the exact requested limits: 16 members, '
        '1440 minutes, 500 model steps/member, budget 16000, maximum reasoning. '
        'Actual models: 5 DeepSeek Flash, 2 Kimi, 5 GLM, 4 Mistral Flash. '
        'Fourteen mathematical lanes plus independent shadow m15 and custody '
        'monitor m16 are inside this single swarm. Directions are pending '
        'registration and no normalization, journal write, admission or release '
        'has occurred. See `roster-v2.json` and `role-assignments.json`.\n')
    return context, {'actual_roster':'recorded','swarm':'smy8hzmhr','limits_match':True,
                     'members':16,'minutes':1440,'member_steps':500,'direction_gate':'PENDING_REGISTRATION'}
result=v2.guarded(log,'LAUNCH',attempt,context,operation)
print(json.dumps({'attempt':attempt,'context_sha256':result,'swarm':'smy8hzmhr','limits_match':True},indent=2))
