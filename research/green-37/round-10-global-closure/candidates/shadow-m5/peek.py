import json, sys, os
P="/workspace/nucleus/work/projects/p-3518da958f1f49cea9a66daae728c73e/repo/.ultramath/smy7q8r7q/transcripts"
who=sys.argv[1:] or ["m%d"%i for i in range(1,11)]
for m in who:
    p=os.path.join(P,m+".jsonl")
    if not os.path.exists(p): print("==",m,"no transcript"); continue
    reg=None; calls=[]; last_txt=""; last_reason=""; n=0
    with open(p,'rb') as f:
        for raw in f:
            try: j=json.loads(raw)
            except Exception: continue
            if j.get("role")!="assistant": continue
            n+=1
            for tc in j.get("tool_calls") or []:
                fn=tc.get("name"); args=tc.get("arguments") or {}
                if fn=="ultramath_register": reg=args.get("direction","")[:260]
                brief={k:(str(v)[:110]) for k,v in args.items() if k in ("command","path","content","text","report","direction","kind","url","query")}
                calls.append((fn,brief))
            c=j.get("content")
            if isinstance(c,str) and c.strip(): last_txt=c
            r=j.get("reasoning")
            if isinstance(r,str) and r.strip(): last_reason=r
    print("=====",m,"assistant turns:",n,"tool calls:",len(calls))
    print("  DIRECTION:",reg)
    for fn,b in calls[-3:]:
        print("  CALL",fn,b)
    print("  LAST REASONING:",last_reason[-500:].replace("\n"," "))
    print("  LAST CONTENT:",last_txt[-300:].replace("\n"," "))
