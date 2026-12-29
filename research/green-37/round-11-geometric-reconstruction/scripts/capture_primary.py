#!/usr/bin/env python3
from pathlib import Path
import datetime,json,os,tempfile
import adapter_v2 as v2
from snakemath.core.wire import encode,sha256
ROOT=Path('research/green-37/round-11-geometric-reconstruction')
RECEIPT={'role':'primary','swarm':'smy7zdvbv','budget':5600,'deadline_at_ms':1798519306510,'minutes':240,
 'members':[f'm{i}' for i in range(1,15)],'member_steps':200,'returned_model':'deepseek/deepseek-v4.1-flash',
 'team':[{'members':8,'model':'deepseek/deepseek-v4.1-flash','reasoning_effort':'max'},
         {'members':2,'model':'moonshotai/kimi-k3.1-pro','reasoning_effort':'max'},
         {'members':4,'model':'z-ai/glm-5.4','reasoning_effort':'max'}]}
DIRECTIONS={'m1':'d15','m2':'d6','m3':'d4','m4':'d9','m5':'d3','m6':'d5','m7':'d8','m8':'d1','m9':'d14','m10':'d10','m11':'d2','m12':'d11','m13':'d7','m14':'d13'}
def read(p):return json.loads(p.read_text())
def replace(p,v):
 fd,name=tempfile.mkstemp(dir=p.parent,prefix=f'.{p.name}-')
 try:
  with os.fdopen(fd,'wb') as f:f.write(encode(v));f.flush();os.fsync(f.fileno())
  os.replace(name,p)
 finally:
  if os.path.exists(name):os.unlink(name)
schedule=read(ROOT/'schedule-v1.json');plan=read(ROOT/'plan.json')
roster=read(ROOT/'launch-requested.json')
roster['launches']=[next(x for x in roster['launches'] if x['role']=='primary')]
entry=roster['launches'][0]
supplied={'members':14,'minutes':240,'member_steps':200,'model':'team'}
for k,v in supplied.items():
 if entry['requested'][k]!=v:raise ValueError(f'actual primary {k} differs')
if RECEIPT['budget']!=14*200*2:raise ValueError('primary budget mismatch')
entry['actual']={'swarm':RECEIPT['swarm'],**supplied,'started_at_ms':RECEIPT['deadline_at_ms']-240*60000,
 'members_detail':[{'member':m,'direction':DIRECTIONS[m],'artifact_root':f".ultramath/smy7zdvbv/{m}",'status':'RUNNING'} for m in RECEIPT['members']]}
log=v2.GateLog(ROOT/'events.jsonl',ROOT/'head.json',actor='lead-harness')
context=v2._launch_context(schedule,roster,plan)
replace(ROOT/'roster-v2.json',roster)
v2._publish(ROOT/'launch-receipts.json',{'receipts':[RECEIPT],'requested_model':'team'})
def capture():return entry['actual'],{'role':'primary','swarm':entry['actual']['swarm'],'supplied':supplied,'returned_model':RECEIPT['returned_model'],'team':RECEIPT['team']}
actual=v2.guarded(log,'LAUNCH',roster['attempt'],context,capture)
def full():
 checked=v2.launch_preflight(schedule,roster,plan,plan,authority=ROOT/'authority')
 return checked,{'actual_roster':'reconciled','primary_members':14,'pending_directions':0,'floating_roles':'lead-led; secondary cohorts stopped and excluded'}
context2=v2.guarded(log,'LAUNCH',roster['attempt'],context,full)
(ROOT/'primary-swarm.txt').write_text('smy7zdvbv\n')
out={'schema':'green37/round-11-direction-gate-v1','attempt':roster['attempt'],
 'observed_at_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),
 'actual_limits_context':context,'direction_gate_context':context2,
 'primary_members':14,'pending_directions':0,'abandoned_directions':{'d12':'m1 initial spectral-chain misreading replaced by d15 primary-source frontier'},
 'floating_roles':'lead-led non-author referee and deterministic custody; stopped secondary cohorts excluded'}
(ROOT/'direction-gate.json').write_text(json.dumps(out,indent=2,sort_keys=True)+'\n')
(ROOT/'actual-limits.json').write_text(json.dumps({'schema':'green37/round-11-actual-limits-v1','attempt':roster['attempt'],'context_sha256':context,'actual_active_members':14,'team_totals':{'deepseek/deepseek-v4.1-flash':8,'moonshotai/kimi-k3.1-pro':2,'z-ai/glm-5.4':4},'secondary_cohorts':'stopped and excluded'},indent=2,sort_keys=True)+'\n')
print(json.dumps(out,indent=2,sort_keys=True))
