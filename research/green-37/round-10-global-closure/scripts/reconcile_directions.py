#!/usr/bin/env python3
from pathlib import Path
import copy, datetime, json, os, tempfile
import adapter_v2 as v2
from snakemath.core.wire import encode, sha256
ROOT=Path('research/green-37/round-10-global-closure')
DIRECTIONS={
 'primary':{'m1':'d1','m2':'d4','m3':'d7','m4':'d5','m5':'d8','m6':'d9','m7':'d10','m8':'d6','m9':'d11','m10':'d3'},
 'shadow':{'m1':'d3','m2':'d1','m3':'d4','m4':'d2','m5':'d5'},
 'monitor':{'m1':'d1'},
}
SUBMITTED={('primary','m5')}
def read(p): return json.loads(p.read_text())
def replace(p,v):
 fd,name=tempfile.mkstemp(dir=p.parent,prefix=f'.{p.name}-')
 try:
  with os.fdopen(fd,'wb') as f:
   f.write(encode(v));f.flush();os.fsync(f.fileno())
  os.replace(name,p)
 finally:
  if os.path.exists(name):os.unlink(name)
schedule=read(ROOT/'schedule-v1.json');plan=read(ROOT/'plan.json')
roster=read(ROOT/'roster-v2.json');updated=copy.deepcopy(roster)
for entry in updated['launches']:
 role=entry['role']
 for member in entry['actual']['members_detail']:
  member['direction']=DIRECTIONS[role][member['member']]
  member['status']='SUBMITTED' if (role,member['member']) in SUBMITTED else 'RUNNING'
context=v2._launch_context(schedule,updated,plan)
log=v2.GateLog(ROOT/'events.jsonl',ROOT/'head.json',actor='lead')
def operation():
 checked=v2.launch_preflight(schedule,updated,plan,plan,authority=ROOT/'authority')
 replace(ROOT/'roster-v2.json',updated)
 return checked,{'actual_roster':'reconciled','directions':16,'pending_directions':0,'roster_sha256':sha256(encode(updated))}
result=v2.guarded(log,'LAUNCH',updated['attempt'],context,operation)
out={'schema':'green37/round-10-direction-gate-v1','attempt':updated['attempt'],
     'observed_at_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),
     'context_sha256':result,'directions':16,'pending_directions':0,
     'primary_d2':'abandoned before replacement by m4/d5; retained on swarm board'}
print(json.dumps(out,indent=2,sort_keys=True))
