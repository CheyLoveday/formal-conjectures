#!/usr/bin/env python3
"""Append-only, non-reasoning transcript follower; writes only in this root."""
import datetime as dt
import hashlib
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
REPO=HERE.parents[2]
PATHS=[*sorted((REPO/'.ultramath/smx9hxdu7/transcripts').glob('*.jsonl')),
       *sorted((REPO/'.ultramath/smx9hydfx/transcripts').glob('*.jsonl'))]
STATE=HERE/'follow-state.json'
OUT=HERE/'transcript-events.jsonl'
state=json.loads(STATE.read_text()) if STATE.exists() else {}
now=dt.datetime.now(dt.timezone.utc).isoformat()
printed=0
for p in PATHS:
 key=str(p.relative_to(REPO)); data=p.read_bytes(); st=state.get(key,{'offset':0,'line':0,'processed_sha256':hashlib.sha256(b'').hexdigest()})
 off=st['offset']
 if len(data)<off or hashlib.sha256(data[:off]).hexdigest()!=st['processed_sha256']:
  event={'observed_utc':now,'source':key,'event_type':'PREFIX_CHANGED_OR_TRUNCATED','old_state':st,'new_bytes':len(data),'new_sha256':hashlib.sha256(data).hexdigest()}
  with OUT.open('ab') as f:f.write(json.dumps(event,ensure_ascii=False).encode()+b'\n')
  print(json.dumps(event)); st={'offset':0,'line':0,'processed_sha256':hashlib.sha256(b'').hexdigest()};off=0
 chunk=data[off:]; complete=chunk.rfind(b'\n')+1
 if not complete:continue
 consumed=chunk[:complete]; lines=consumed.splitlines(); newoff=off+complete
 for delta,raw in enumerate(lines,1):
  line_no=st['line']+delta
  rec={'observed_utc':now,'source':key,'line':line_no,'raw_sha256':hashlib.sha256(raw).hexdigest()}
  try:o=json.loads(raw)
  except Exception as e:
   rec.update(event_type='UNPARSEABLE_COMPLETE_LINE',error=str(e),raw=raw.decode(errors='replace'))
  else:
   role=o.get('role');rec['role']=role
   if role!='user':
    rec['content']=o.get('content','')
    if 'tool_calls' in o:rec['tool_calls']=o['tool_calls']
    if 'tool_call_id' in o:rec['tool_call_id']=o['tool_call_id']
   else:rec['event_type']='INITIAL_USER_OMITTED'
  with OUT.open('ab') as f:f.write(json.dumps(rec,ensure_ascii=False).encode()+b'\n')
  important=False;parts=[]
  if o.get('role')=='assistant' if 'o' in locals() else False:
   if o.get('content'):important=True;parts.append('ASSISTANT '+o['content'][:1200].replace('\n','\\n'))
   for tc in o.get('tool_calls',[]):
    n=tc.get('name');a=tc.get('arguments',{})
    if n in ('ultramath_register','ultramath_post','ultramath_submit','ultramath_abandon','fs_create','fs_edit','fs_append'):
     important=True;parts.append(n+' '+json.dumps(a,ensure_ascii=False)[:1800].replace('\n','\\n'))
    elif n=='shell_exec':
     cmd=a.get('command','');stdin=a.get('stdin')
     parts.append('SHELL '+cmd[:450].replace('\n','\\n')+(f' [stdin bytes={len(stdin.encode())},sha256={hashlib.sha256(stdin.encode()).hexdigest()}]' if stdin else ''))
  elif 'o' in locals() and o.get('role')=='tool':
   c=o.get('content','')
   if any(s in c for s in ('"direction"','submitted','error','refused')):important=True;parts.append('TOOL '+c[:1200].replace('\n','\\n'))
  if parts and printed<24000:
   text=f'{now} {key}:{line_no} '+' | '.join(parts)
   print(text[:3000]);printed+=len(text)
 st={'offset':newoff,'line':st['line']+len(lines),'processed_sha256':hashlib.sha256(data[:newoff]).hexdigest(),'last_observed_utc':now}
 state[key]=st
 tmp=HERE/'follow-state.json.tmp';tmp.write_text(json.dumps(state,indent=2,sort_keys=True)+'\n');tmp.replace(STATE)
print('FOLLOW_UTC',now)
for k,v in state.items():print(k,'line',v['line'],'offset',v['offset'])
